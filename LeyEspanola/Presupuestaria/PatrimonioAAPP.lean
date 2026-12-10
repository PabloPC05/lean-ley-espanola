import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Presupuestaria.Tipos

/-!
# Ley 33/2003, del Patrimonio de las Administraciones Públicas

Formalización de las reglas comprobables de la **Ley 33/2003, de 3 de noviembre, del Patrimonio de
las Administraciones Públicas** (`fuentes/es/BOE-A-2003-20254.md`, BOE-A-2003-20254, texto
consolidado a 8/10/2026). El texto se ha leído precepto a precepto en esa fuente.

Se formaliza:

**Clasificación de los bienes y derechos (arts. 4 a 7)**
* la clasificación por razón del régimen jurídico en demaniales y patrimoniales ([LPAAPP 4]);
* son demaniales los de titularidad pública afectados al uso general o al servicio público y aquellos
  a los que una ley otorgue expresamente ese carácter ([LPAAPP 5.1]), los del art. 132.2 de la
  Constitución ([LPAAPP 5.2]) y los inmuebles de la Administración General del Estado o de sus
  organismos públicos en que se alojen servicios, oficinas o dependencias de sus órganos o de los
  órganos constitucionales ([LPAAPP 5.3]);
* son patrimoniales los de titularidad pública que no tengan carácter demanial ([LPAAPP 7.1]) y, en
  todo caso, los derechos de arrendamiento, los valores y participaciones en sociedades mercantiles,
  los contratos de futuros y opciones sobre ellas, la propiedad incorporal y los derechos que deriven
  de la titularidad de bienes patrimoniales ([LPAAPP 7.2]);
* el orden de fuentes: leyes y disposiciones especiales, esta ley a falta de ellas y, como
  supletorio, el derecho administrativo y el privado ([LPAAPP 5.4]); y para los patrimoniales, el
  derecho administrativo en la competencia y el procedimiento y el privado en los restantes aspectos
  ([LPAAPP 7.3]);
* los principios de gestión del dominio público ([LPAAPP 6]) y de los patrimoniales ([LPAAPP 8]), con
  la dedicación preferente al uso común frente al uso privativo ([LPAAPP 6]).

**Régimen de disponibilidad (arts. 6 y 30)**
* los bienes demaniales son inalienables, imprescriptibles e inembargables ([LPAAPP 6], [LPAAPP
  30.1]);
* los patrimoniales pueden enajenarse con el procedimiento y los requisitos legales y son
  prescriptibles por terceros conforme al Código Civil ([LPAAPP 30.2]);
* tampoco se embarga un bien patrimonial materialmente afectado a un servicio o función pública, ni el
  que tiene sus rendimientos o el producto de su enajenación legalmente afectados a fines
  determinados, ni los valores de sociedades estatales que ejecutan políticas públicas o prestan
  servicios de interés económico general ([LPAAPP 30.3]);
* la compensación presupuestaria por la pérdida de un bien embargado, por el valor de tasación y
  dentro del primer trimestre del ejercicio siguiente ([LPAAPP 30.4]);
* en las diligencias de embargo por deudas tributarias solo se acumulan deudas de un único obligado
  tributario ([LPAAPP 30.5]).

**Recuperación posesoria (arts. 55 y 56)**
* la potestad de recuperar por sí misma la posesión indebidamente perdida ([LPAAPP 55.1]), en
  cualquier tiempo si el bien es demanial ([LPAAPP 55.2]) y, si es patrimonial, solo cuando la
  iniciación del procedimiento se notifica antes de que transcurra un año contado desde el día
  siguiente al de la usurpación, pasado el cual hay que acudir a la jurisdicción civil ([LPAAPP
  55.3]);
* el requerimiento para cesar con plazo no superior a ocho días ([LPAAPP 56]) y las multas coercitivas
  de hasta el 5 % del valor de los bienes ocupados, reiterables por períodos de ocho días ([LPAAPP
  56]).

**Autorizaciones demaniales (arts. 90 y 92)**
* el otorgamiento directo a quien reúna las condiciones, en concurrencia si el número está limitado y
  por sorteo si no hay condiciones especiales que valorar ([LPAAPP 92.1]);
* la transmisibilidad, salvo cuando se atiende a circunstancias personales o el número está limitado y
  las condiciones no la admiten ([LPAAPP 92.2]);
* el plazo máximo de cuatro años, incluidas las prórrogas ([LPAAPP 92.3]);
* la revocación unilateral por las cuatro causas tasadas, sin derecho a indemnización ([LPAAPP 92.4]);
* la sujeción a tasa y su exclusión cuando no hay utilidad económica o las condiciones la anulan
  ([LPAAPP 92.5]); el cobro por vía de apremio del exceso sobre la garantía ([LPAAPP 92.6]); las diez
  menciones mínimas del acuerdo de autorización ([LPAAPP 92.7]);
* las autorizaciones especiales de uso por cuatro años prorrogables por igual plazo ([LPAAPP 90.1]),
  las del Consejo de Ministros para fundaciones estatales y organismos internacionales sin sujeción a
  plazo ni destino ([LPAAPP 90.2]), las de menos de treinta días o para eventos ([LPAAPP 90.3]) y la
  aplicación del art. 92 en lo que no sea incompatible ([LPAAPP 92.8]).

**Concesiones demaniales (art. 93)**
* el régimen de concurrencia, con otorgamiento directo en los supuestos del art. 137.4 por
  circunstancias excepcionales justificadas o cuando la ley lo permita ([LPAAPP 93.1]); la formalización en documento administrativo como título
  inscribible ([LPAAPP 93.2]); el plazo máximo de 75 años, incluidas las prórrogas, y sin que una norma
  especial pueda alargarlo ([LPAAPP 93.3]); la tasa ([LPAAPP 93.4]); las menciones del art. 92.7 salvo
  la revocación unilateral ([LPAAPP 93.5]).

**Enajenación (arts. 131 a 135 y 137)**
* solo se enajenan los patrimoniales que no sean necesarios para las competencias y funciones propias
  ([LPAAPP 131.1]), con reserva de uso temporal por razones excepcionales justificadas ([LPAAPP 131.2]);
* por negocio oneroso, y a título gratuito solo mediante cesión ([LPAAPP 132.1]); la aportación a
  sociedades, entes públicos y fundaciones con tasación aprobada e informe de la Abogacía del Estado
  ([LPAAPP 132.2]); el ingreso del producto en el Tesoro ([LPAAPP 133]); el aplazamiento de hasta diez
  años con interés no inferior al legal ([LPAAPP 134]);
* la competencia del Ministro de Hacienda y de los presidentes o directores de los organismos
  públicos ([LPAAPP 135.1], [LPAAPP 135.2]) y la autorización del Consejo de Ministros cuando el valor
  exceda de 20 millones de euros ([LPAAPP 135.3]);
* las tres formas de enajenación ([LPAAPP 137.1]), la adjudicación a la oferta económica más ventajosa
  y la salida cuando la adjudicación falla ([LPAAPP 137.2]), el concurso reservado a bienes calificados
  por el Consejo de Ministros ([LPAAPP 137.3]), los nueve supuestos de adjudicación directa, con el año
  y las condiciones del supuesto de subasta desierta ([LPAAPP 137.4]) y la garantía del 5 % elevable al
  10 %, suprimible y reducible ([LPAAPP 137.6]).

**Infracciones y sanciones (arts. 192 a 195)**
* los diecisiete supuestos de los tres apartados del art. 192 y su calificación como leves, graves o
  muy graves ([LPAAPP 192.1], [LPAAPP 192.2], [LPAAPP 192.3]);
* las multas de hasta 10, 1 y 0,1 millones de euros, la multa diaria de 10 euros por el retraso en
  comunicar saldos y depósitos abandonados y la atenuante del párrafo tercero, que rebaja la multa
  hasta la mitad cuando el infractor corrige la situación en el plazo del requerimiento ([LPAAPP
  193.1]); la inhabilitación de uno a tres años por reincidencia ([LPAAPP 193.2]); la restitución y
  reposición independientes de la multa ([LPAAPP 193.3]);
* la prescripción de las infracciones a los tres años, dos años y seis meses y la de las sanciones a
  los tres, dos y un años ([LPAAPP 194.1], [LPAAPP 194.2]);
* el órgano competente para sancionar ([LPAAPP 195.1], [LPAAPP 195.2], [LPAAPP 195.3]).

No formalizado:
* [LPAAPP 6] no formalizado en sus apartados b), c), e), f) y g): la adecuación y suficiencia de los
  bienes, la aplicación efectiva sin más excepciones que las razones de interés público, el ejercicio
  diligente de las prerrogativas, la identificación por inventarios y la cooperación entre
  Administraciones son mandatos sin umbral, plazo ni competencia; el apartado a) se formaliza con el
  art. 30 y el d) con `usoPreferente`.
* [LPAAPP 8] no formalizado: la eficiencia, economía, eficacia, rentabilidad, publicidad,
  transparencia, concurrencia y objetividad de la gestión de los patrimoniales son principios sin
  umbral ni procedimiento propio; lo que de ellos tiene regla se formaliza en los arts. 131 a 137.
* [LPAAPP 137.5] no formalizado: el desempate entre varios interesados en el mismo supuesto de
  adjudicación directa se remite al «interés general concurrente en el caso concreto», sin criterio
  medible.
* [LPAAPP 193.1] no formalizado en los criterios de graduación de la multa del párrafo tercero —el
  importe de los daños causados, el valor de los bienes o derechos afectados, la reiteración por parte
  del responsable y el grado de culpabilidad de éste—: el precepto manda atender a ellos pero no fija
  peso, escala ni umbral que los haga computables, de modo que la cuantía dentro del máximo de cada
  clase de infracción queda indeterminada; la atenuante del mismo párrafo sí se formaliza, con
  `multaConAtenuante`.
* [LPAAPP 194.2] no formalizado: el cómputo de los plazos de prescripción se remite al art. 132 de la
  Ley 30/1992, que no está en `fuentes/`; los plazos se formalizan como cantidades y unidades, y el
  cómputo día a día queda fuera.

El resto de la ley queda fuera de este módulo: no se formalizan los arts. 9 a 29 (Patrimonio del
Estado, competencias, adquisiciones), 31 a 54 (inventario, registro, deslinde), 57 a 89 (desahucio,
cesión, explotación) ni 94 a 130 y 136 a 191 (uso, enajenación de inmuebles, contratos), salvo los
preceptos citados arriba.

Simplificaciones:
* Los importes se expresan en céntimos de euro (`Centimos := Nat`) y los porcentajes en porcentaje
  entero, con truncamiento al céntimo inferior, igual que `LeyEspanola/Presupuestaria/Tipos.lean`.
  Caso: un 5 % de 33 céntimos (0,33 €) da 1 céntimo en división entera frente a 2 con redondeo al más
  próximo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11.
* Los años se convierten en días con `diasPorAnio` y los meses con `diasPorMes`, que son parámetros y
  no constantes: el texto no fija qué año ni qué mes. Caso: el año del art. 55.3 son 365 días en un
  año común y 366 en uno bisiesto, de modo que una notificación a 366 días de la usurpación está en
  plazo solo en el segundo caso.
  Fuente: [LPAAPP 55.3] («un año, contado desde el día siguiente al de la usurpación»), texto
  consolidado del BOE-A-2003-20254.
* El procedimiento administrativo se modela por sus requisitos decisorios (plazos, umbrales,
  competencias y documentos), no por su tramitación. Caso: dos expedientes con los mismos requisitos
  cumplidos se tratan igual aunque uno haya tenido alegaciones y el otro no.
  Fuente: [LPAAPP 30.2] («siguiendo el procedimiento y previo el cumplimiento de los requisitos
  legalmente establecidos»), texto consolidado del BOE-A-2003-20254.

Bifurcaciones registradas en `Criterios`: la afectación material como necesidad del art. 131.1, la
prórroga de las autorizaciones especiales del art. 90.1 frente al plazo del art. 92.3, el alcance de
la multa diaria del art. 193.1 y si el trigésimo día natural de su párrafo segundo es ya un día de
retraso multado.

Fricción: el art. 90.1 da a las autorizaciones especiales de uso cuatro años «prorrogables por igual
plazo», es decir ocho, mientras que el art. 92.3 fija el máximo de las autorizaciones en cuatro años
«incluidas las prórrogas» y el art. 92.8 declara aplicable el art. 92 a esas mismas autorizaciones
especiales «en lo que no sea incompatible con su objeto y finalidad». Los dos preceptos no pueden
aplicarse a la vez sobre el mismo plazo, de ahí la bifurcación `prorrogaEspecialCuentaAparte`.
Caso: una autorización especial de uso concedida por cuatro años y prorrogada otros cuatro dura ocho
años según el art. 90.1, el doble de los cuatro que permite el art. 92.3 leído solo.
Fuente: [LPAAPP 90.1], [LPAAPP 92.3] y [LPAAPP 92.8], texto consolidado del BOE-A-2003-20254.
-/

namespace LeyEspanola.Presupuestaria.PatrimonioAAPP

open LeyEspanola (Plazo UnidadTiempo)

/-! ## Aritmética y plazos de apoyo -/

/-- Un porcentaje de como mucho el 100 % nunca supera el importe sobre el que se aplica. -/
theorem porcentaje_no_supera_el_importe (importe : Centimos) (p : Porcentaje) (h : p ≤ 100) :
    aplicarPorcentaje importe p ≤ importe := by
  unfold aplicarPorcentaje
  have h1 : importe * p ≤ importe * 100 := Nat.mul_le_mul_left importe h
  have h2 : importe * 100 / 100 = importe := by
    rw [Nat.mul_comm importe 100]
    exact Nat.mul_div_right importe (by decide)
  calc importe * p / 100 ≤ importe * 100 / 100 := Nat.div_le_div_right h1
    _ = importe := h2

/-- Mínimo de dos importes en céntimos. -/
def minCentimos (a b : Centimos) : Centimos := Nat.min a b

/-- Días que dura `p` con la equivalencia que se tome: `diasPorMes` para los meses y `diasPorAnio`
para los años. Es un parámetro porque el texto no fija ninguna de las dos (ver «Simplificaciones»). -/
def diasDePlazo (diasPorMes diasPorAnio : Nat) (p : Plazo) : Nat :=
  match p.unidad with
  | .dias => p.cantidad
  | .meses => p.cantidad * diasPorMes
  | .anios => p.cantidad * diasPorAnio

/-- Los días de un plazo en años. -/
theorem diasDePlazo_anios (diasPorMes diasPorAnio n : Nat) :
    diasDePlazo diasPorMes diasPorAnio (Plazo.anios n) = n * diasPorAnio := rfl

/-- Los días de un plazo en meses. -/
theorem diasDePlazo_meses (diasPorMes diasPorAnio n : Nat) :
    diasDePlazo diasPorMes diasPorAnio (Plazo.meses n) = n * diasPorMes := rfl

/-- Los días de un plazo en días. -/
theorem diasDePlazo_dias (diasPorMes diasPorAnio n : Nat) :
    diasDePlazo diasPorMes diasPorAnio (Plazo.dias n) = n := rfl

/-- El plazo pedido (inicial más prórroga) excede el máximo legal. Se usa para los arts. 92.3 y 93.3,
que cuentan el máximo «incluidas las prórrogas». -/
def ExcedePlazoConProrroga (diasPorMes diasPorAnio : Nat) (maximo inicial prorroga : Plazo) : Prop :=
  diasDePlazo diasPorMes diasPorAnio maximo <
    diasDePlazo diasPorMes diasPorAnio inicial + diasDePlazo diasPorMes diasPorAnio prorroga

instance (diasPorMes diasPorAnio : Nat) (maximo inicial prorroga : Plazo) :
    Decidable (ExcedePlazoConProrroga diasPorMes diasPorAnio maximo inicial prorroga) :=
  inferInstanceAs (Decidable (_ < _))

/-- El plazo pedido excede el máximo legal, sin prórroga. -/
def ExcedePlazo (diasPorMes diasPorAnio : Nat) (maximo pedido : Plazo) : Prop :=
  diasDePlazo diasPorMes diasPorAnio maximo < diasDePlazo diasPorMes diasPorAnio pedido

instance (diasPorMes diasPorAnio : Nat) (maximo pedido : Plazo) :
    Decidable (ExcedePlazo diasPorMes diasPorAnio maximo pedido) :=
  inferInstanceAs (Decidable (_ < _))

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LPAAPP 30.3] [LPAAPP 131.1] ¿Un bien patrimonial materialmente afectado a un servicio público o
  a una función pública —al que el art. 30.3 protege del embargo— cuenta como «necesario para el
  ejercicio de las competencias y funciones propias» y por tanto no se enajena? `true` = sí, la
  afectación material lo hace necesario (lectura adoptada); `false` = no, el art. 30.3 solo impide el
  embargo y el art. 131.1 mira únicamente la declaración de necesidad.
  Caso: un edificio patrimonial ocupado por una oficina de la Administración General del Estado: con
  `true` no puede venderse mientras siga ocupado; con `false` puede venderse aunque no se pueda
  embargar.
  Fuente: [LPAAPP 30.3] (prohíbe el embargo de los patrimoniales «materialmente afectados a un
  servicio público o a una función pública») y [LPAAPP 131.1] (permite enajenar los que «no sean
  necesarios para el ejercicio de las competencias y funciones propias»), texto consolidado del
  BOE-A-2003-20254. -/
  afectacionMaterialHaceNecesario : Bool := true
  /-- [LPAAPP 90.1] [LPAAPP 92.3] [LPAAPP 92.8] ¿La prórroga «por igual plazo» de las autorizaciones
  especiales de uso del art. 90.1 se suma a los cuatro años iniciales —ocho en total— o el máximo de
  cuatro años «incluidas las prórrogas» del art. 92.3, aplicable por el art. 92.8, la absorbe? `true` =
  se suma, ocho años (lectura adoptada, porque el art. 90.1 lo dice expresamente y el art. 92.8 solo
  aplica el art. 92 «en lo que no sea incompatible»); `false` = cuatro años en total.
  Caso: una autorización de uso de un salón de actos de un ministerio concedida por cuatro años y
  prorrogada otros cuatro: con `true` la prórroga es válida; con `false` excede el máximo y es nula.
  Fuente: [LPAAPP 90.1] («por cuatro años, prorrogables por igual plazo»), [LPAAPP 92.3] («Su plazo
  máximo de duración, incluidas las prórrogas, será de cuatro años») y [LPAAPP 92.8], texto
  consolidado del BOE-A-2003-20254. -/
  prorrogaEspecialCuentaAparte : Bool := true
  /-- [LPAAPP 193.1] La multa de «hasta 10 euros por cada día de retraso» del incumplimiento del deber
  de comunicar saldos y depósitos abandonados ([LPAAPP 192.2.g]): ¿sustituye a la escala general de la
  infracción grave —hasta un millón de euros— o se acumula a ella? `true` = la sustituye (lectura
  adoptada: el apartado 1 dice «se sancionará con», no «se sancionará además con»); `false` = se
  acumula.
  Caso: treinta días de retraso: con `true` la multa es de 300 euros como máximo; con `false` podría
  llegar además al millón de euros de la infracción grave.
  Fuente: [LPAAPP 193.1], párrafos primero y segundo, texto consolidado del BOE-A-2003-20254. -/
  multaDiariaSustituyeEscala : Bool := true
  /-- [LPAAPP 193.1] La multa de 10 euros por día de retraso corre «a contar desde el trigésimo día
  natural posterior» a aquel en que nace la obligación de comunicar saldos y depósitos abandonados.
  ¿Ese trigésimo día es ya un día de retraso multado? `true` = sí, devenga los primeros 10 euros;
  `false` = no, cierra el plazo y el primero que devenga es el trigésimo primero (lectura adoptada: el
  día desde el que se cuenta el retraso todavía no es un día de retraso).
  Caso: si la obligación nace el 1 de marzo, con `false` el 31 de marzo —trigésimo día natural
  posterior— no se debe nada y el 1 de abril se deben 10 euros; con `true` el 31 de marzo ya son 10
  euros y el 1 de abril, 20.
  Fuente: [LPAAPP 193.1] («una multa de hasta 10 euros por cada día de retraso en el cumplimiento del
  deber de comunicar la existencia de los saldos y depósitos abandonados, a contar desde el trigésimo
  día natural posterior a aquél en que nazca esa obligación»), texto consolidado del
  BOE-A-2003-20254. -/
  diaTriguesimoCuenta : Bool := false

/-! ## Clasificación de los bienes y derechos (arts. 4, 5 y 7) -/

/-- [LPAAPP 4] Por razón del régimen jurídico al que están sujetos, los bienes y derechos que integran
el patrimonio de las Administraciones públicas pueden ser de dominio público o demaniales y de dominio
privado o patrimoniales. -/
inductive ClaseBien where
  /-- De dominio público o demanial. -/
  | demanial
  /-- De dominio privado o patrimonial. -/
  | patrimonial
  deriving DecidableEq, Repr

/-- [LPAAPP 5.1] [LPAAPP 5.3] [LPAAPP 7.1] [LPAAPP 7.2] Los datos del texto que deciden la clase de
un bien o derecho. -/
structure Bien where
  /-- [LPAAPP 5.1] Es de titularidad pública. -/
  titularidadPublica : Bool := true
  /-- [LPAAPP 5.1] Está afectado al uso general o al servicio público. -/
  afectadoAUsoOServicio : Bool := false
  /-- [LPAAPP 5.1] Una ley le otorga expresamente el carácter de demanial. -/
  demanialPorLey : Bool := false
  /-- [LPAAPP 5.3] Inmueble en el que se alojan servicios, oficinas o dependencias de órganos de la
  Administración General del Estado o de sus organismos públicos, o de los órganos constitucionales. -/
  alojaServiciosDelEstado : Bool := false
  /-- [LPAAPP 7.2] Es uno de los derechos que ese apartado califica «en todo caso» de patrimoniales:
  arrendamiento, valores, futuros y opciones, propiedad incorporal o derechos derivados de la
  titularidad de bienes patrimoniales. -/
  patrimonialPorNaturaleza : Bool := false
  /-- [LPAAPP 30.3] Está materialmente afectado a un servicio público o a una función pública. -/
  afectacionMaterial : Bool := false
  /-- [LPAAPP 30.3] Sus rendimientos o el producto de su enajenación están legalmente afectados a fines
  determinados. -/
  rendimientosAfectados : Bool := false
  /-- [LPAAPP 30.3] Es un valor o título representativo del capital de sociedades estatales que
  ejecutan políticas públicas o prestan servicios de interés económico general. -/
  valorDeSociedadEstatal : Bool := false
  deriving Repr

/-- [LPAAPP 5.1] [LPAAPP 5.3] [LPAAPP 7.2] Es demanial el bien de titularidad pública afectado al uso
general o al servicio público, el que una ley declara demanial y el inmueble que aloja servicios del
Estado; nunca lo es el derecho que el art. 7.2 califica en todo caso de patrimonial. -/
def Bien.demanial (b : Bien) : Bool :=
  b.titularidadPublica && (b.afectadoAUsoOServicio || b.demanialPorLey || b.alojaServiciosDelEstado) &&
    !b.patrimonialPorNaturaleza

/-- [LPAAPP 4] [LPAAPP 7.1] La clase del bien: patrimonial si no es demanial. -/
def Bien.clase (b : Bien) : ClaseBien := if b.demanial then .demanial else .patrimonial

/-- [LPAAPP 4] Ser demanial y ser patrimonial son la misma distinción vista por sus dos caras. -/
theorem demanial_iff_clase (b : Bien) : b.demanial = true ↔ b.clase = .demanial := by
  unfold Bien.clase
  by_cases h : b.demanial = true
  · simp [h]
  · have h' : b.demanial = false := by simpa using h
    simp [h']

/-- [LPAAPP 5.1] Un bien de titularidad pública afectado al uso general o al servicio público es
demanial. -/
theorem la_afectacion_hace_demanial (b : Bien) (ht : b.titularidadPublica = true)
    (ha : b.afectadoAUsoOServicio = true) (hp : b.patrimonialPorNaturaleza = false) :
    b.clase = .demanial := by
  rw [← demanial_iff_clase]
  unfold Bien.demanial
  rw [ht, ha, hp]
  simp

/-- [LPAAPP 5.1] Un bien al que una ley otorga expresamente el carácter de demanial es demanial. -/
theorem la_ley_hace_demanial (b : Bien) (ht : b.titularidadPublica = true)
    (hl : b.demanialPorLey = true) (hp : b.patrimonialPorNaturaleza = false) :
    b.clase = .demanial := by
  rw [← demanial_iff_clase]
  unfold Bien.demanial
  rw [ht, hl, hp]
  simp

/-- [LPAAPP 5.3] El inmueble en que se alojan servicios, oficinas o dependencias de los órganos del
Estado o de los órganos constitucionales es demanial «en todo caso», aunque no esté afectado. -/
theorem alojar_servicios_del_estado_hace_demanial (b : Bien) (ht : b.titularidadPublica = true)
    (hs : b.alojaServiciosDelEstado = true) (hp : b.patrimonialPorNaturaleza = false) :
    b.clase = .demanial := by
  rw [← demanial_iff_clase]
  unfold Bien.demanial
  rw [ht, hs, hp]
  simp

/-- [LPAAPP 7.2] Los derechos que ese apartado califica «en todo caso» de patrimoniales lo son aunque
el bien esté afectado a un servicio público: el carácter demanial no se extiende a ellos. -/
theorem el_derecho_patrimonial_por_naturaleza_es_patrimonial (b : Bien)
    (h : b.patrimonialPorNaturaleza = true) : b.clase = .patrimonial := by
  unfold Bien.clase Bien.demanial
  rw [h]
  simp

/-- [LPAAPP 7.1] Un bien patrimonial de titularidad pública no está afectado al uso general ni al
servicio público, ninguna ley lo declara demanial y no aloja servicios del Estado: si lo estuviera,
sería demanial. -/
theorem el_patrimonial_no_esta_afectado_ni_declarado (b : Bien) (h : b.clase = .patrimonial)
    (ht : b.titularidadPublica = true) (hp : b.patrimonialPorNaturaleza = false) :
    b.afectadoAUsoOServicio = false ∧ b.demanialPorLey = false ∧ b.alojaServiciosDelEstado = false := by
  have hd : b.demanial = false := by
    cases hb : b.demanial with
    | false => rfl
    | true =>
      rw [Bien.clase, hb] at h
      exact ClaseBien.noConfusion h
  unfold Bien.demanial at hd
  rw [ht, hp, Bool.true_and, Bool.not_false, Bool.and_true] at hd
  obtain ⟨h1, h3⟩ := Bool.or_eq_false_iff.mp hd
  exact ⟨(Bool.or_eq_false_iff.mp h1).1, (Bool.or_eq_false_iff.mp h1).2, h3⟩

/-- [LPAAPP 5.2] Los bienes que el art. 132.2 de la Constitución declara de dominio público estatal. -/
inductive BienDel132 where
  /-- La zona marítimo-terrestre. -/
  | zonaMaritimoTerrestre
  /-- Las playas. -/
  | playas
  /-- El mar territorial. -/
  | marTerritorial
  /-- Los recursos naturales de la zona económica. -/
  | recursosNaturalesDeLaZonaEconomica
  /-- La plataforma continental. -/
  | plataformaContinental
  deriving DecidableEq, Repr

/-- [LPAAPP 5.2] Los cinco bienes del art. 132.2 de la Constitución, como bienes de titularidad pública
a los que la ley otorga el carácter de demaniales. -/
def BienDel132.aBien : BienDel132 → Bien
  | _ => { titularidadPublica := true, demanialPorLey := true }

/-- [LPAAPP 5.2] Los bienes del art. 132.2 de la Constitución son de dominio público estatal en todo
caso. -/
theorem los_bienes_del_132_son_demaniales (i : BienDel132) : i.aBien.clase = .demanial := by
  cases i <;> decide

/-- [LPAAPP 5.2] Son cinco los bienes que el art. 132.2 de la Constitución enumera. -/
example :
    [BienDel132.zonaMaritimoTerrestre, .playas, .marTerritorial, .recursosNaturalesDeLaZonaEconomica,
      .plataformaContinental].length = 5 := by decide

/-- [LPAAPP 5.4] [LPAAPP 7.3] Normas aplicables a los bienes y derechos, por orden de preferencia. -/
inductive NormaAplicable where
  /-- Las leyes y disposiciones especiales que les sean de aplicación. -/
  | leyEspecial
  /-- Esta ley y las disposiciones que la desarrollan o complementan. -/
  | estaLey
  /-- Las normas generales del derecho administrativo. -/
  | derechoAdministrativo
  /-- Las normas del derecho privado. -/
  | derechoPrivado
  deriving DecidableEq, Repr

/-- [LPAAPP 5.4] Los bienes demaniales se rigen por las leyes y disposiciones especiales y, a falta de
normas especiales, por esta ley. -/
def normaAplicableDemanial (hayNormaEspecial : Bool) : NormaAplicable :=
  if hayNormaEspecial then .leyEspecial else .estaLey

/-- [LPAAPP 5.4] El derecho privado solo entra como supletorio de las normas generales del derecho
administrativo en los bienes demaniales. -/
def ordenSupletorio : List NormaAplicable := [.derechoAdministrativo, .derechoPrivado]

/-- [LPAAPP 5.4] A un bien demanial nunca se le aplica el derecho privado en lugar de la ley especial o
de esta ley: solo supletoriamente y después del derecho administrativo. -/
theorem el_demanial_se_rige_por_ley_especial_o_por_esta_ley (hayNormaEspecial : Bool) :
    normaAplicableDemanial hayNormaEspecial = .leyEspecial ∨
      normaAplicableDemanial hayNormaEspecial = .estaLey := by
  cases hayNormaEspecial <;> decide

/-- [LPAAPP 7.3] Aspectos del régimen de los bienes patrimoniales a los que se aplica una u otra rama
del ordenamiento. -/
inductive AspectoJuridico where
  /-- La competencia para adoptar los actos y el procedimiento que ha de seguirse. -/
  | competenciaYProcedimiento
  /-- Los restantes aspectos del régimen jurídico. -/
  | restantesAspectos
  deriving DecidableEq, Repr

/-- [LPAAPP 7.3] El derecho administrativo rige la competencia y el procedimiento y el derecho privado
los restantes aspectos. -/
def normaAplicablePatrimonial : AspectoJuridico → NormaAplicable
  | .competenciaYProcedimiento => .derechoAdministrativo
  | .restantesAspectos => .derechoPrivado

/-- [LPAAPP 7.3] La competencia para adoptar los actos sobre bienes patrimoniales nunca se rige por el
derecho privado, aunque el resto de su régimen sí. -/
theorem la_competencia_sobre_patrimoniales_es_administrativa :
    normaAplicablePatrimonial .competenciaYProcedimiento = .derechoAdministrativo := rfl

/-- [LPAAPP 6] La dedicación preferente al uso común frente al uso privativo del dominio público.

Interpretación: «preferente» se modela como que, mientras el bien pueda destinarse a uso común, el uso
privativo no se antepone; no se afirma que el uso privativo sea imposible cuando hay uso común, que es
más de lo que dice el texto.
Caso: una plaza porticada solicitada a la vez para una actividad vecinal abierta y para la terraza de
un bar: se atiende primero el uso común.
Fuente: [LPAAPP 6.d] («Dedicación preferente al uso común frente a su uso privativo»), texto
consolidado del BOE-A-2003-20254. -/
def usoPreferente (hayUsoComunPosible : Bool) : Bool := hayUsoComunPosible

/-- [LPAAPP 6] Mientras el bien pueda destinarse a uso común, no se otorga el uso privativo. -/
theorem el_uso_privativo_cede_ante_el_comun (hayUsoComunPosible : Bool)
    (h : hayUsoComunPosible = true) : usoPreferente hayUsoComunPosible = true := h

/-! ## Régimen de disponibilidad (arts. 6 y 30) -/

/-- [LPAAPP 6] [LPAAPP 30.1] Los bienes y derechos de dominio público son inalienables. -/
def Inalienable (b : Bien) : Prop := b.clase = .demanial

instance (b : Bien) : Decidable (Inalienable b) := by
  unfold Inalienable
  infer_instance

/-- [LPAAPP 6] [LPAAPP 30.1] Los bienes y derechos de dominio público son imprescriptibles: nadie los
adquiere por prescripción. -/
def Imprescriptible (b : Bien) : Prop := b.clase = .demanial

instance (b : Bien) : Decidable (Imprescriptible b) := by
  unfold Imprescriptible
  infer_instance

/-- [LPAAPP 6] [LPAAPP 30.1] [LPAAPP 30.3] Son inembargables los demaniales y, entre los patrimoniales,
los materialmente afectados a un servicio público o a una función pública, los que tienen sus
rendimientos o el producto de su enajenación legalmente afectados a fines determinados y los valores de
sociedades estatales que ejecutan políticas públicas o prestan servicios de interés económico general. -/
def Inembargable (b : Bien) : Prop :=
  b.clase = .demanial ∨
    (b.afectacionMaterial = true ∨ b.rendimientosAfectados = true ∨ b.valorDeSociedadEstatal = true)

instance (b : Bien) : Decidable (Inembargable b) := by
  unfold Inembargable
  infer_instance

/-- [LPAAPP 30.2] Un bien o derecho patrimonial puede enajenarse siguiendo el procedimiento y previo el
cumplimiento de los requisitos legalmente establecidos. -/
def Enajenable (b : Bien) (requisitosCumplidos : Bool) : Prop :=
  b.clase = .patrimonial ∧ requisitosCumplidos = true

instance (b : Bien) (requisitosCumplidos : Bool) : Decidable (Enajenable b requisitosCumplidos) := by
  unfold Enajenable
  infer_instance

/-- [LPAAPP 30.2] Los patrimoniales pueden ser objeto de prescripción adquisitiva por terceros de
acuerdo con el Código Civil y las leyes especiales. -/
def PrescriptiblePorTerceros (b : Bien) : Prop := b.clase = .patrimonial

instance (b : Bien) : Decidable (PrescriptiblePorTerceros b) := by
  unfold PrescriptiblePorTerceros
  infer_instance

/-- [LPAAPP 30.1] Un bien demanial no se enajena, cumpla los requisitos que cumpla el expediente. -/
theorem el_demanial_no_se_enajena (b : Bien) (requisitos : Bool) (h : Inalienable b) :
    ¬ Enajenable b requisitos := by
  intro he
  have hp : b.clase = .patrimonial := he.1
  rw [h] at hp
  exact ClaseBien.noConfusion hp

/-- [LPAAPP 30.1] Un bien demanial es imprescriptible: ningún tercero lo adquiere por prescripción. -/
theorem el_demanial_no_prescribe_a_favor_de_terceros (b : Bien) (h : Imprescriptible b) :
    ¬ PrescriptiblePorTerceros b := by
  intro hp
  unfold PrescriptiblePorTerceros at hp
  unfold Imprescriptible at h
  rw [h] at hp
  exact ClaseBien.noConfusion hp

/-- [LPAAPP 30.1] Los tres caracteres del dominio público van juntos: inalienable, imprescriptible e
inembargable. -/
theorem el_demanial_es_inalienable_imprescriptible_e_inembargable (b : Bien) (requisitos : Bool)
    (h : Inalienable b) :
    ¬ Enajenable b requisitos ∧ ¬ PrescriptiblePorTerceros b ∧ Inembargable b :=
  ⟨el_demanial_no_se_enajena b requisitos h, el_demanial_no_prescribe_a_favor_de_terceros b h, Or.inl h⟩

/-- [LPAAPP 30.2] Un bien patrimonial puede enajenarse y puede prescribir a favor de terceros. -/
theorem el_patrimonial_se_enajena_y_prescribe (b : Bien) (h : PrescriptiblePorTerceros b) :
    Enajenable b true ∧ PrescriptiblePorTerceros b :=
  ⟨⟨h, rfl⟩, h⟩

/-- [LPAAPP 30.3] La afectación material a un servicio público no demanializa el bien: sigue siendo
patrimonial y prescriptible por terceros; lo que hace es impedir el embargo. Que además pueda venderse
depende de los requisitos de los arts. 30.2 y 131.1, que se formalizan en su sitio. -/
theorem la_afectacion_material_no_convierte_en_demanial :
    ∃ b : Bien, Inembargable b ∧ ¬ Inalienable b ∧ PrescriptiblePorTerceros b :=
  ⟨{ afectacionMaterial := true }, by decide⟩

/-- [LPAAPP 30.3] La inembargabilidad del apartado 3 no se limita a los bienes demaniales: alcanza a
bienes patrimoniales, que siguen siéndolo. -/
theorem hay_bienes_patrimoniales_inembargables :
    ∃ b : Bien, Inembargable b ∧ b.clase = .patrimonial :=
  ⟨{ rendimientosAfectados := true }, by decide⟩

/-- [LPAAPP 30.4] La pérdida de un bien patrimonial por embargo y realización forzosa se compensa con
cargo a los créditos del departamento responsable por el valor de tasación del bien adjudicado. -/
def compensacionPorPerdida (valorTasacion : Centimos) : Centimos := valorTasacion

/-- [LPAAPP 30.4] La compensación equivale al valor de tasación: no deja pérdida sin cubrir ni
enriquece a la Administración. -/
theorem la_compensacion_cubre_el_valor_de_tasacion (valorTasacion : Centimos) :
    compensacionPorPerdida valorTasacion = valorTasacion := rfl

/-- [LPAAPP 30.4] La compensación se hace efectiva dentro del primer trimestre del ejercicio siguiente
a aquel en que se produjo la pérdida: tres meses.

Simplificación: «el primer trimestre del ejercicio siguiente» es un trimestre natural —del 1 de enero
al 31 de marzo—, no tres meses contados desde la pérdida; aquí se modela como `Plazo.meses 3` desde la
pérdida, porque el módulo no lleva la fecha de la pérdida al calendario.
Caso: una pérdida el 20 de diciembre de 2025 y otra el 2 de enero de 2026 se compensan las dos dentro
del mismo primer trimestre, con hasta tres meses y diez días de margen la primera y casi tres meses la
segunda; el modelo las cuenta igual, tres meses desde cada pérdida.
Fuente: [LPAAPP 30.4] («se hará efectiva dentro del primer trimestre del ejercicio siguiente a aquél en
que se haya producido la pérdida del bien o derecho»), texto consolidado del BOE-A-2003-20254. -/
def plazoCompensacion : Plazo := .meses 3

/-- [LPAAPP 30.4] La compensación no se demora más allá del primer trimestre del ejercicio siguiente. -/
theorem la_compensacion_tiene_plazo_de_un_trimestre (diasPorMes diasPorAnio : Nat) :
    diasDePlazo diasPorMes diasPorAnio plazoCompensacion = 3 * diasPorMes := rfl

/-- [LPAAPP 30.5] Número de identificación fiscal de un obligado tributario, para saber si las deudas
acumuladas en una diligencia de embargo son del mismo obligado. -/
abbrev Nif := Nat

/-- [LPAAPP 30.5] En las diligencias de embargo contra bienes patrimoniales de la Administración
General del Estado por deudas tributarias solo pueden acumularse deudas de un único obligado
tributario. -/
def AcumulacionDeDeudasPermitida (obligados : List Nif) : Bool :=
  match obligados with
  | [] => true
  | x :: xs => xs.all (fun y => x == y)

/-- [LPAAPP 30.5] Deudas de dos obligados distintos no caben en la misma diligencia. -/
theorem no_se_acumulan_deudas_de_dos_obligados (x y : Nif) (h : x ≠ y) :
    AcumulacionDeDeudasPermitida [x, y] = false := by
  simp [AcumulacionDeDeudasPermitida, h]

/-- [LPAAPP 30.5] Las deudas de un solo obligado, repetidas, sí se acumulan. -/
theorem se_acumulan_las_deudas_de_un_solo_obligado (x : Nif) (n : Nat) :
    AcumulacionDeDeudasPermitida (List.replicate (n + 1) x) = true := by
  cases n with
  | zero => simp [AcumulacionDeDeudasPermitida]
  | succ k =>
    simp [AcumulacionDeDeudasPermitida, List.replicate_succ]

/-! ## Recuperación posesoria de oficio (arts. 55 y 56) -/

/-- [LPAAPP 55.1] Vías por las que la Administración recupera la posesión indebidamente perdida. -/
inductive ViaRecuperacion where
  /-- Recuperación por sí misma, en vía administrativa. -/
  | administrativa
  /-- Acciones ante los órganos del orden jurisdiccional civil. -/
  | civil
  deriving DecidableEq, Repr

/-- [LPAAPP 55.1] [LPAAPP 55.2] [LPAAPP 55.3] La vía de recuperación de la posesión según la clase del
bien y los días transcurridos desde la usurpación: en cualquier tiempo si es demanial; si es
patrimonial, solo si la iniciación del procedimiento se notifica antes de que transcurra el año contado
desde el día siguiente al de la usurpación.

Interpretación: el año se cuenta desde el día siguiente al de la usurpación, de modo que el último día
en que cabe notificar la iniciación es el que dista `diasPorAnio` días de la usurpación, y el día
siguiente ya es tarde.
Caso: usurpación el 1 de enero y notificación de la iniciación el 1 de enero del año siguiente (365 días
después): está en plazo; el 2 de enero, no.
Fuente: [LPAAPP 55.3] («antes de que transcurra el plazo de un año, contado desde el día siguiente al de
la usurpación»), texto consolidado del BOE-A-2003-20254. -/
def viaRecuperacion (diasPorAnio : Nat) (clase : ClaseBien) (diasDesdeLaUsurpacion : Nat) :
    ViaRecuperacion :=
  match clase with
  | .demanial => .administrativa
  | .patrimonial => if diasDesdeLaUsurpacion ≤ diasPorAnio then .administrativa else .civil

/-- [LPAAPP 55.2] La posesión de un bien demanial se recupera en vía administrativa en cualquier
tiempo: no hay plazo que la Administración deje pasar. -/
theorem el_demanial_se_recupera_en_cualquier_tiempo (diasPorAnio dias : Nat) :
    viaRecuperacion diasPorAnio .demanial dias = .administrativa := rfl

/-- [LPAAPP 55.3] Pasado el año, la posesión de un bien patrimonial solo se recupera ante la
jurisdicción civil. -/
theorem el_patrimonial_fuera_de_anio_va_a_la_jurisdiccion_civil (diasPorAnio dias : Nat)
    (h : diasPorAnio < dias) : viaRecuperacion diasPorAnio .patrimonial dias = .civil := by
  unfold viaRecuperacion
  simp [Nat.not_le_of_gt h]

/-- [LPAAPP 55.3] Dentro del año, la recuperación de un bien patrimonial es administrativa. -/
theorem el_patrimonial_dentro_de_anio_se_recupera_en_via_administrativa (diasPorAnio dias : Nat)
    (h : dias ≤ diasPorAnio) : viaRecuperacion diasPorAnio .patrimonial dias = .administrativa := by
  unfold viaRecuperacion
  simp [h]

/-- [LPAAPP 55.2] [LPAAPP 55.3] La demanialidad decide la vía: ante la misma ocupación de un día
después del año, el bien demanial se recupera de oficio y el patrimonial obliga a ir a los tribunales
civiles. -/
theorem la_misma_ocupacion_se_resuelve_por_vias_distintas (diasPorAnio : Nat) :
    viaRecuperacion diasPorAnio .demanial (diasPorAnio + 1) = .administrativa ∧
      viaRecuperacion diasPorAnio .patrimonial (diasPorAnio + 1) = .civil :=
  ⟨rfl, el_patrimonial_fuera_de_anio_va_a_la_jurisdiccion_civil diasPorAnio (diasPorAnio + 1)
    (Nat.lt_succ_self diasPorAnio)⟩

/-- [LPAAPP 55.3] Un día antes del año la recuperación sigue siendo administrativa. -/
example : viaRecuperacion 365 .patrimonial 365 = .administrativa := by decide
/-- [LPAAPP 55.3] Un día después, ya no. -/
example : viaRecuperacion 365 .patrimonial 366 = .civil := by decide
/-- [LPAAPP 55.2] Y para un bien demanial da igual el tiempo transcurrido. -/
example : viaRecuperacion 365 .demanial 10000 = .administrativa := by decide

/-- [LPAAPP 56] El requerimiento para que el ocupante cese señala un plazo no superior a ocho días. -/
def plazoRequerimiento : Plazo := .dias 8

/-- [LPAAPP 56] Días concedidos al ocupante para cesar. -/
def requerimientoEnPlazo (diasConcedidos : Nat) : Prop := diasConcedidos ≤ 8

instance (diasConcedidos : Nat) : Decidable (requerimientoEnPlazo diasConcedidos) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : requerimientoEnPlazo 8 := by decide
/-- [LPAAPP 56] Un requerimiento de nueve días excede el plazo del precepto. -/
example : ¬ requerimientoEnPlazo 9 := by decide

/-- [LPAAPP 56] Multa coercitiva por resistencia al desalojo: hasta un 5 % del valor de los bienes
ocupados. -/
def multaCoercitiva (valor : Centimos) : Centimos := aplicarPorcentaje valor 5

/-- [LPAAPP 56] Las multas coercitivas se reiteran por períodos de ocho días hasta que se produce el
desalojo; este es el total acumulado tras `periodos` imposiciones. -/
def multasCoercitivas (valor : Centimos) (periodos : Nat) : Centimos :=
  multaCoercitiva valor * periodos

/-- [LPAAPP 56] El período entre multas coercitivas es de ocho días. -/
def periodoEntreMultas : Plazo := .dias 8

/-- [LPAAPP 56] Cada multa coercitiva respeta el límite del 5 % del valor de los bienes ocupados. -/
theorem la_multa_coercitiva_no_pasa_del_cinco_por_ciento (valor : Centimos) :
    multaCoercitiva valor ≤ valor := by
  unfold multaCoercitiva
  exact porcentaje_no_supera_el_importe valor 5 (by decide)

/-- [LPAAPP 56] El límite del 5 % es de cada multa, no del conjunto: reiterada cada ocho días, la
suma acaba superando el valor de lo ocupado. -/
theorem las_multas_reiteradas_pueden_superar_el_valor (valor : Centimos)
    (h : 0 < multaCoercitiva valor) : ∃ periodos, valor < multasCoercitivas valor periodos := by
  refine ⟨valor + 1, ?_⟩
  unfold multasCoercitivas
  calc valor < valor + 1 := Nat.lt_succ_self valor
    _ = 1 * (valor + 1) := (Nat.one_mul (valor + 1)).symm
    _ ≤ multaCoercitiva valor * (valor + 1) := Nat.mul_le_mul_right (valor + 1) h

/-- [LPAAPP 56] Con un valor de 10 000 euros, la multa coercitiva es de 500 euros. -/
example : multaCoercitiva (euros 10000) = euros 500 := by decide

/-- [LPAAPP 56] Son de cuenta del usurpador los gastos de tramitación y los daños y perjuicios
ocasionados, que se hacen efectivos por el procedimiento de apremio. -/
def gastosACargoDelUsurpador (gastosTramitacion danios perjuicios : Centimos) : Centimos :=
  gastosTramitacion + danios + perjuicios

/-- [LPAAPP 56] El usurpador responde al menos de los daños que causó, además de los gastos. -/
theorem el_usurpador_responde_de_los_danios (gastosTramitacion danios perjuicios : Centimos) :
    danios ≤ gastosACargoDelUsurpador gastosTramitacion danios perjuicios := by
  unfold gastosACargoDelUsurpador
  calc danios ≤ gastosTramitacion + danios := Nat.le_add_left danios gastosTramitacion
    _ ≤ gastosTramitacion + danios + perjuicios := Nat.le_add_right _ perjuicios

/-! ## Autorizaciones demaniales (arts. 90 y 92) -/

/-- [LPAAPP 92.1] Formas de otorgar una autorización demanial. -/
inductive ProcedimientoAutorizacion where
  /-- Directamente a los peticionarios que reúnen las condiciones requeridas. -/
  | directo
  /-- En régimen de concurrencia, cuando el número de autorizaciones está limitado y hay condiciones
  especiales que valorar. -/
  | concurrencia
  /-- Mediante sorteo, cuando el número está limitado y no hay condiciones especiales que valorar. -/
  | sorteo
  deriving DecidableEq, Repr

/-- [LPAAPP 92.1] El procedimiento de otorgamiento según esté limitado el número de autorizaciones y
haya o no condiciones especiales de los solicitantes que valorar. -/
def procedimientoAutorizacion (numeroLimitado condicionesEspeciales : Bool) :
    ProcedimientoAutorizacion :=
  if numeroLimitado = false then .directo
  else if condicionesEspeciales then .concurrencia
  else .sorteo

example : procedimientoAutorizacion false false = .directo := by decide
/-- [LPAAPP 92.1] Con el número limitado y condiciones que valorar, se otorga en concurrencia. -/
example : procedimientoAutorizacion true true = .concurrencia := by decide
/-- [LPAAPP 92.1] Con el número limitado y nada que valorar, por sorteo. -/
example : procedimientoAutorizacion true false = .sorteo := by decide

/-- [LPAAPP 92.1] Si el número no está limitado, la autorización se otorga directamente, haya o no
condiciones especiales. -/
theorem sin_limite_de_numero_se_otorga_directamente (condicionesEspeciales : Bool) :
    procedimientoAutorizacion false condicionesEspeciales = .directo := by
  cases condicionesEspeciales <;> rfl

/-- [LPAAPP 92.1] El sorteo solo cabe cuando el número está limitado y no hay condiciones especiales
que valorar. -/
theorem el_sorteo_exige_numero_limitado (numeroLimitado condicionesEspeciales : Bool)
    (h : procedimientoAutorizacion numeroLimitado condicionesEspeciales = .sorteo) :
    numeroLimitado = true ∧ condicionesEspeciales = false := by
  cases numeroLimitado with
  | false => rw [sin_limite_de_numero_se_otorga_directamente] at h; exact absurd h (by decide)
  | true =>
    cases condicionesEspeciales with
    | false => exact ⟨rfl, rfl⟩
    | true =>
      have : procedimientoAutorizacion true true = ProcedimientoAutorizacion.concurrencia := rfl
      rw [this] at h
      exact absurd h (by decide)

/-- [LPAAPP 92.2] Una autorización es transmisible salvo cuando se atiende a circunstancias personales
del autorizado o su número está limitado, y siempre que las condiciones por las que se rige admitan la
transmisión. -/
def Transmisible (circunstanciasPersonales numeroLimitado condicionesAdmitenTransmision : Bool) : Bool :=
  !(circunstanciasPersonales || numeroLimitado) || condicionesAdmitenTransmision

/-- [LPAAPP 92.2] La autorización otorgada por circunstancias personales no se transmite si las
condiciones no lo admiten. -/
theorem la_autorizacion_personal_no_se_transmite (numeroLimitado : Bool) :
    Transmisible true numeroLimitado false = false := by
  cases numeroLimitado <;> rfl

/-- [LPAAPP 92.2] Aunque concurran circunstancias personales, las condiciones pueden admitir la
transmisión. -/
theorem las_condiciones_pueden_admitir_la_transmision (circunstanciasPersonales numeroLimitado : Bool) :
    Transmisible circunstanciasPersonales numeroLimitado true = true := by
  unfold Transmisible
  rw [Bool.or_true]

/-- [LPAAPP 92.3] El plazo máximo de duración de una autorización, incluidas las prórrogas, es de
cuatro años. -/
def plazoMaximoAutorizacion : Plazo := .anios 4

/-- [LPAAPP 92.3] La duración inicial más la prórroga excede el máximo de cuatro años. -/
def ExcedePlazoAutorizacion (diasPorMes diasPorAnio : Nat) (inicial prorroga : Plazo) : Prop :=
  ExcedePlazoConProrroga diasPorMes diasPorAnio plazoMaximoAutorizacion inicial prorroga

instance (diasPorMes diasPorAnio : Nat) (inicial prorroga : Plazo) :
    Decidable (ExcedePlazoAutorizacion diasPorMes diasPorAnio inicial prorroga) :=
  inferInstanceAs (Decidable (_ < _))

/-- [LPAAPP 92.3] Cuatro años repartidos en dos más dos caben justos. -/
example : ¬ ExcedePlazoAutorizacion 30 365 (Plazo.anios 2) (Plazo.anios 2) := by decide
/-- [LPAAPP 92.3] Un día más de prórroga ya excede el máximo. -/
example : ExcedePlazoAutorizacion 30 365 (Plazo.anios 4) (Plazo.dias 1) := by decide
/-- [LPAAPP 92.3] Cuatro años con prórroga nula caben. -/
example : ¬ ExcedePlazoAutorizacion 30 365 (Plazo.anios 4) (Plazo.dias 0) := by decide

/-- [LPAAPP 92.3] La prórroga cuenta dentro del máximo: una autorización de tres años prorrogada dos
más excede los cuatro años. -/
theorem la_prorroga_cuenta_dentro_del_maximo (diasPorMes diasPorAnio : Nat) (h : 0 < diasPorAnio) :
    ExcedePlazoAutorizacion diasPorMes diasPorAnio (Plazo.anios 3) (Plazo.anios 2) := by
  unfold ExcedePlazoAutorizacion ExcedePlazoConProrroga plazoMaximoAutorizacion
  rw [diasDePlazo_anios, diasDePlazo_anios, diasDePlazo_anios]
  have : 3 * diasPorAnio + 2 * diasPorAnio = (3 + 2) * diasPorAnio :=
    (Nat.add_mul 3 2 diasPorAnio).symm
  rw [this]
  exact Nat.mul_lt_mul_of_pos_right (by decide : 4 < 3 + 2) h

/-- [LPAAPP 92.3] El máximo legal son cuatro años, ni uno más. -/
theorem una_autorizacion_de_cinco_anios_excede_el_maximo (diasPorMes diasPorAnio : Nat)
    (h : 0 < diasPorAnio) : ExcedePlazo diasPorMes diasPorAnio plazoMaximoAutorizacion (.anios 5) := by
  unfold ExcedePlazo plazoMaximoAutorizacion
  rw [diasDePlazo_anios, diasDePlazo_anios]
  exact Nat.mul_lt_mul_of_pos_right (by decide : 4 < 5) h

/-- [LPAAPP 92.4] Causas por las que la Administración puede revocar unilateralmente una autorización.
-/
inductive CausaRevocacion where
  /-- Resulta incompatible con las condiciones generales aprobadas con posterioridad. -/
  | incompatibilidadConCondicionesGenerales
  /-- Produce daños en el dominio público. -/
  | daniosEnElDominioPublico
  /-- Impide su utilización para actividades de mayor interés público. -/
  | impideActividadDeMayorInteresPublico
  /-- Menoscaba el uso general. -/
  | menoscabaElUsoGeneral
  /-- Cualquier otra causa, que el precepto no ampara. -/
  | otraCausa
  deriving DecidableEq, Repr

/-- [LPAAPP 92.4] Las cuatro causas tasadas de revocación unilateral. -/
def esCausaTasada : CausaRevocacion → Bool
  | .otraCausa => false
  | .incompatibilidadConCondicionesGenerales => true
  | .daniosEnElDominioPublico => true
  | .impideActividadDeMayorInteresPublico => true
  | .menoscabaElUsoGeneral => true

/-- [LPAAPP 92.4] La revocación unilateral procede por razón de interés público y por una de las cuatro
causas tasadas. -/
def RevocacionPermitida (porRazonDeInteresPublico : Bool) (c : CausaRevocacion) : Prop :=
  porRazonDeInteresPublico = true ∧ esCausaTasada c = true

instance (porRazonDeInteresPublico : Bool) (c : CausaRevocacion) :
    Decidable (RevocacionPermitida porRazonDeInteresPublico c) := by
  unfold RevocacionPermitida
  infer_instance

/-- [LPAAPP 92.4] La indemnización que la revocación genera: ninguna por las causas tasadas; por
cualquier otra el precepto no dice nada, y por eso no se le atribuye importe. -/
def indemnizacionPorRevocacion : CausaRevocacion → Option Centimos
  | .otraCausa => none
  | .incompatibilidadConCondicionesGenerales => some 0
  | .daniosEnElDominioPublico => some 0
  | .impideActividadDeMayorInteresPublico => some 0
  | .menoscabaElUsoGeneral => some 0

/-- [LPAAPP 92.4] [LPAAPP 92.7.g] Revocar por una de las cuatro causas tasadas no genera derecho a
indemnización. -/
theorem la_revocacion_tasada_no_indemniza (c : CausaRevocacion) (h : esCausaTasada c = true) :
    indemnizacionPorRevocacion c = some 0 := by
  cases c <;> simp_all [indemnizacionPorRevocacion, esCausaTasada]

/-- [LPAAPP 92.4] La revocación por una causa no tasada no está amparada por el precepto, ni siquiera
mediando interés público. -/
theorem la_revocacion_por_otra_causa_no_esta_amparada :
    ¬ RevocacionPermitida true .otraCausa := by
  decide

/-- [LPAAPP 92.4] Sin interés público, tampoco procede la revocación por causa tasada. -/
theorem sin_interes_publico_no_hay_revocacion (c : CausaRevocacion) :
    ¬ RevocacionPermitida false c := by
  intro h
  exact Bool.noConfusion h.1

/-- [LPAAPP 92.5] [LPAAPP 93.4] Sujeción a la tasa por utilización privativa o aprovechamiento especial
del dominio público. El precepto no la impone: la autorización o concesión puede ser gratuita, otorgarse
con contraprestación o con condiciones, o estar sujeta a la tasa. Lo que sí excluye es la tasa cuando no
hay utilidad económica o cuando las condiciones o contraprestaciones la anulan o hacen irrelevante. -/
def SujetaATasa (utilidadEconomica condicionesQueAnulanLaUtilidad : Bool) : Bool :=
  utilidadEconomica && !condicionesQueAnulanLaUtilidad

/-- [LPAAPP 92.5] Sin utilidad económica para el autorizado no hay tasa. -/
theorem sin_utilidad_economica_no_hay_tasa (condiciones : Bool) :
    SujetaATasa false condiciones = false := by
  cases condiciones <;> rfl

/-- [LPAAPP 92.5] Las condiciones o contraprestaciones que anulan la utilidad dejan la autorización sin
tasa. -/
theorem las_contraprestaciones_que_anulan_la_utilidad_eximen_de_la_tasa :
    SujetaATasa true true = false := by
  decide

/-- [LPAAPP 92.6] El exceso de los gastos generados sobre la garantía prestada puede hacerse efectivo
por la vía de apremio. -/
def CobrablePorApremio (gastos garantia : Centimos) : Prop := garantia < gastos

instance (gastos garantia : Centimos) : Decidable (CobrablePorApremio gastos garantia) :=
  inferInstanceAs (Decidable (_ < _))

/-- [LPAAPP 92.6] Lo que cubre la garantía no se cobra por la vía de apremio: solo el exceso. -/
theorem lo_cubierto_por_la_garantia_no_va_a_apremio (gastos garantia : Centimos)
    (h : gastos ≤ garantia) : ¬ CobrablePorApremio gastos garantia :=
  Nat.not_lt.mpr h

/-- [LPAAPP 92.6] El importe que se cobra por la vía de apremio es el exceso sobre la garantía. -/
def importeCobrablePorApremio (gastos garantia : Centimos) : Centimos := gastos - garantia

example : importeCobrablePorApremio (euros 1000) (euros 600) = euros 400 := by decide
/-- [LPAAPP 92.6] Si los gastos no superan la garantía, no hay nada que cobrar. -/
example : importeCobrablePorApremio (euros 600) (euros 600) = 0 := by decide

/-- [LPAAPP 92.7] Las diez menciones que como mínimo incluye el acuerdo de autorización de uso de
bienes y derechos demaniales. -/
inductive MencionDelAcuerdo where
  /-- a) El régimen de uso del bien o derecho. -/
  | regimenDeUso
  /-- b) El régimen económico a que queda sujeta la autorización. -/
  | regimenEconomico
  /-- c) La garantía a prestar, en su caso. -/
  | garantia
  /-- d) La asunción de los gastos de conservación y mantenimiento, impuestos y tasas, y el compromiso
  de utilizar el bien según su naturaleza y de entregarlo en el estado en que se recibe. -/
  | gastosYCompromisoDeUso
  /-- e) El compromiso de obtener a su costa las licencias y permisos que requiera el uso. -/
  | licenciasYPermisos
  /-- f) La asunción de la responsabilidad derivada de la ocupación, con la póliza de seguro o aval si
  procede. -/
  | responsabilidadYSeguro
  /-- g) La aceptación de la revocación unilateral sin derecho a indemnizaciones. -/
  | aceptacionDeRevocacion
  /-- h) La reserva de la facultad de inspeccionar el bien. -/
  | facultadDeInspeccion
  /-- i) El plazo y régimen de prórroga y subrogación. -/
  | plazoYProrroga
  /-- j) Las causas de extinción. -/
  | causasDeExtincion
  deriving DecidableEq, Repr

/-- [LPAAPP 92.7] Las diez menciones mínimas del acuerdo de autorización. -/
def mencionesExigidas : List MencionDelAcuerdo :=
  [.regimenDeUso, .regimenEconomico, .garantia, .gastosYCompromisoDeUso, .licenciasYPermisos,
    .responsabilidadYSeguro, .aceptacionDeRevocacion, .facultadDeInspeccion, .plazoYProrroga,
    .causasDeExtincion]

/-- [LPAAPP 92.7] Son diez las menciones que el acuerdo de autorización incluye como mínimo. -/
example : mencionesExigidas.length = 10 := by decide

/-- [LPAAPP 92.7] El acuerdo de autorización contiene todas las menciones exigidas; las demás que
puedan incluir las condiciones generales o particulares no estorban. -/
def AcuerdoCompleto (menciones : List MencionDelAcuerdo) : Bool :=
  mencionesExigidas.all (fun m => menciones.contains m)

/-- [LPAAPP 92.7] Un acuerdo completo incluye cada una de las diez menciones exigidas. -/
theorem todo_acuerdo_completo_incluye_las_menciones (menciones : List MencionDelAcuerdo)
    (h : AcuerdoCompleto menciones = true) :
    ∀ m ∈ mencionesExigidas, m ∈ menciones := by
  intro m hm
  unfold AcuerdoCompleto at h
  exact List.contains_iff_mem.mp (List.all_eq_true.mp h m hm)

/-- [LPAAPP 92.7] Un acuerdo al que le falta el plazo y régimen de prórroga no es completo. -/
theorem un_acuerdo_sin_plazo_no_es_completo :
    AcuerdoCompleto (mencionesExigidas.filter (fun m => m != .plazoYProrroga)) = false := by
  decide

/-- [LPAAPP 92.8] Plazo máximo de cada tipo de autorización. -/
inductive TipoAutorizacion where
  /-- Autorización ordinaria del art. 92. -/
  | ordinaria
  /-- Autorización especial de uso de bienes afectados o adscritos ([LPAAPP 90.1]). -/
  | especialDeUso
  /-- Autorización a fundaciones estatales y organismos internacionales ([LPAAPP 90.2]). -/
  | deFundacionEstatalUOrganismoInternacional
  /-- Autorización por plazo inferior a treinta días o para eventos ([LPAAPP 90.3]). -/
  | menorDeTreintaDiasOEvento
  deriving DecidableEq, Repr

/-- [LPAAPP 90.1] [LPAAPP 90.2] [LPAAPP 90.3] [LPAAPP 92.3] [LPAAPP 92.8] El plazo máximo de cada
tipo de autorización; `none` cuando el texto no lo fija. La autorización especial de uso se otorga por
cuatro años prorrogables por igual plazo y la del Consejo de Ministros a fundaciones estatales y
organismos internacionales no se sujeta a las limitaciones de plazo ni de destino.

Simplificación: el art. 90.3 exceptúa por igual las autorizaciones de menos de treinta días y las
destinadas a conferencias, seminarios, presentaciones u otros eventos, pero solo fija el límite en las
primeras; aquí se toma el plazo de 29 días de la primera rama y los eventos se quedan con ese mismo
máximo.
Caso: un seminario de dos días y una autorización de 29 días se tratan igual, aunque para el seminario
el texto no fija plazo.
Fuente: [LPAAPP 90.3], texto consolidado del BOE-A-2003-20254. -/
def plazoMaximoDeAutorizacion (c : Criterios) : TipoAutorizacion → Option Plazo
  | .ordinaria => some (Plazo.anios 4)
  | .especialDeUso =>
    if c.prorrogaEspecialCuentaAparte then some (Plazo.anios 8) else some (Plazo.anios 4)
  | .deFundacionEstatalUOrganismoInternacional => none
  | .menorDeTreintaDiasOEvento => some (Plazo.dias 29)

/-- [LPAAPP 90.3] La autorización de menos de treinta días no llega a ese plazo. -/
theorem la_autorizacion_corta_dura_menos_de_treinta_dias :
    ∃ p, plazoMaximoDeAutorizacion {} .menorDeTreintaDiasOEvento = some p ∧
      diasDePlazo 30 365 p = 29 :=
  ⟨Plazo.dias 29, rfl, rfl⟩

/-- [LPAAPP 90.2] La autorización a fundaciones estatales y organismos internacionales no tiene plazo
máximo: el texto la exime de las limitaciones de plazo y destino. -/
theorem la_autorizacion_a_fundaciones_estatales_no_tiene_plazo :
    plazoMaximoDeAutorizacion {} .deFundacionEstatalUOrganismoInternacional = none := rfl

/-- [LPAAPP 90.1] [LPAAPP 92.3] La autorización especial de uso dura el doble que la ordinaria: cuatro
años prorrogables por igual plazo frente al máximo de cuatro años incluidas las prórrogas. -/
theorem la_autorizacion_especial_duplica_el_maximo_ordinario :
    plazoMaximoDeAutorizacion {} .especialDeUso = some (Plazo.anios 8) ∧
      plazoMaximoDeAutorizacion {} .ordinaria = some (Plazo.anios 4) := by
  decide

/-- [LPAAPP 92.3] [LPAAPP 92.8] Si se aplica el máximo del art. 92.3 a las autorizaciones especiales,
la prórroga del art. 90.1 ya no cabe. -/
theorem sin_la_prorroga_especial_el_maximo_es_cuatro (c : Criterios)
    (h : c.prorrogaEspecialCuentaAparte = false) :
    plazoMaximoDeAutorizacion c .especialDeUso = some (Plazo.anios 4) := by
  simp [plazoMaximoDeAutorizacion, h]

/-! ## Concesiones demaniales (art. 93) -/

/-- [LPAAPP 93.1] Formas de otorgar una concesión demanial. -/
inductive ProcedimientoConcesion where
  /-- En régimen de concurrencia, que es la regla general. -/
  | concurrencia
  /-- Otorgamiento directo en los supuestos del art. 137.4 por circunstancias excepcionales justificadas,
  o en otros supuestos establecidos en las leyes. -/
  | directo
  deriving DecidableEq, Repr

/-- [LPAAPP 93.1] El otorgamiento es directo solo si concurre un supuesto del art. 137.4 con
circunstancias excepcionales justificadas, o si otra ley lo establece. -/
def procedimientoConcesion (supuestoDel1374 circunstanciasExcepcionalesJustificadas leyLoEstablece :
    Bool) : ProcedimientoConcesion :=
  if (supuestoDel1374 && circunstanciasExcepcionalesJustificadas) || leyLoEstablece then .directo
  else .concurrencia

/-- [LPAAPP 93.1] Sin supuesto del art. 137.4 ni ley que lo permita, la concesión se otorga siempre en
concurrencia. -/
theorem sin_supuesto_ni_ley_la_concesion_es_concurrente (circunstancias : Bool) :
    procedimientoConcesion false circunstancias false = .concurrencia := by
  cases circunstancias <;> rfl

/-- [LPAAPP 93.1] Las circunstancias excepcionales solo permiten el otorgamiento directo dentro de un
supuesto del art. 137.4. -/
theorem las_circunstancias_excepcionales_no_bastan_por_si_solas :
    procedimientoConcesion false true false = .concurrencia := by
  decide

/-- [LPAAPP 93.1] Con el supuesto del art. 137.4 y circunstancias excepcionales justificadas, el
otorgamiento es directo. -/
theorem el_supuesto_justificado_permite_el_otorgamiento_directo :
    procedimientoConcesion true true false = .directo := by
  decide

/-- [LPAAPP 93.2] La concesión, una vez otorgada, se formaliza en documento administrativo, que es
título suficiente para inscribirla en el Registro de la Propiedad. -/
def Inscribible (documentoAdministrativo : Bool) : Prop := documentoAdministrativo = true

instance (documentoAdministrativo : Bool) : Decidable (Inscribible documentoAdministrativo) := by
  unfold Inscribible
  infer_instance

/-- [LPAAPP 93.2] Sin documento administrativo no hay título para inscribir la concesión. -/
theorem sin_documento_administrativo_no_hay_inscripcion : ¬ Inscribible false := by
  decide

/-- [LPAAPP 93.3] El plazo máximo de una concesión es de 75 años, incluidas las prórrogas, salvo que
una norma especial establezca otro menor. -/
def plazoMaximoConcesion (diasPorMes diasPorAnio : Nat) (normaEspecial : Option Plazo) : Plazo :=
  match normaEspecial with
  | none => Plazo.anios 75
  | some p =>
    if diasDePlazo diasPorMes diasPorAnio p < diasDePlazo diasPorMes diasPorAnio (Plazo.anios 75) then p
    else Plazo.anios 75

/-- [LPAAPP 93.3] Una norma especial solo puede acortar el plazo: la concesión nunca pasa de 75 años. -/
theorem la_concesion_no_pasa_de_setenta_y_cinco_anios (diasPorMes diasPorAnio : Nat)
    (normaEspecial : Option Plazo) :
    diasDePlazo diasPorMes diasPorAnio (plazoMaximoConcesion diasPorMes diasPorAnio normaEspecial) ≤
      diasDePlazo diasPorMes diasPorAnio (Plazo.anios 75) := by
  cases normaEspecial with
  | none => simp [plazoMaximoConcesion]
  | some p =>
    unfold plazoMaximoConcesion
    by_cases h : diasDePlazo diasPorMes diasPorAnio p <
        diasDePlazo diasPorMes diasPorAnio (Plazo.anios 75)
    · simp [h, Nat.le_of_lt h]
    · simp [h]

/-- [LPAAPP 93.3] Sin norma especial, la concesión puede durar 75 años: casi diecinueve veces el máximo
de una autorización. -/
theorem la_concesion_es_mucho_mas_larga_que_la_autorizacion :
    diasDePlazo 30 365 (plazoMaximoConcesion 30 365 none) = 75 * 365 ∧
      diasDePlazo 30 365 plazoMaximoAutorizacion = 4 * 365 := by
  decide

/-- [LPAAPP 93.3] Una concesión de 80 años excede el máximo, aunque su norma especial lo pretenda. -/
theorem una_concesion_de_ochenta_anios_excede_el_maximo :
    ExcedePlazo 30 365 (plazoMaximoConcesion 30 365 (some (Plazo.anios 80))) (Plazo.anios 80) := by
  decide

/-- [LPAAPP 93.3] Una norma especial de 30 años sí acorta el plazo y se aplica. -/
theorem la_norma_especial_que_acorta_se_aplica :
    plazoMaximoConcesion 30 365 (some (Plazo.anios 30)) = Plazo.anios 30 := by
  decide

/-- [LPAAPP 93.4] La concesión se sujeta a la tasa con el mismo criterio que la autorización: sin
utilidad económica no hay tasa. -/
theorem la_concesion_sin_utilidad_economica_no_tributa (condiciones : Bool) :
    SujetaATasa false condiciones = false :=
  sin_utilidad_economica_no_hay_tasa condiciones

/-- [LPAAPP 93.5] Las menciones del acuerdo de concesión: las del art. 92.7 salvo la aceptación de la
revocación unilateral sin derecho a indemnización. -/
def mencionesDeLaConcesion : List MencionDelAcuerdo :=
  mencionesExigidas.filter (fun m => m != .aceptacionDeRevocacion)

/-- [LPAAPP 93.5] La concesión exige nueve de las diez menciones de la autorización. -/
example : mencionesDeLaConcesion.length = 9 := by decide

/-- [LPAAPP 93.5] El acuerdo de concesión no incluye la aceptación de la revocación unilateral: esa
mención es exclusiva de las autorizaciones. -/
theorem la_concesion_no_exige_aceptar_la_revocacion :
    .aceptacionDeRevocacion ∉ mencionesDeLaConcesion := by
  decide

/-- [LPAAPP 93.5] Las nueve restantes sí se exigen en la concesión. -/
theorem las_demas_menciones_siguen_siendo_exigidas (m : MencionDelAcuerdo) (h : m ≠ .aceptacionDeRevocacion)
    (hm : m ∈ mencionesExigidas) : m ∈ mencionesDeLaConcesion := by
  unfold mencionesDeLaConcesion
  exact List.mem_filter.mpr ⟨hm, by simp [h]⟩

/-! ## Enajenación (arts. 131 a 135 y 137) -/

/-- [LPAAPP 137.1] Formas de enajenación de los inmuebles. -/
inductive FormaEnajenacion where
  /-- Subasta, al alza o a la baja. -/
  | subasta
  /-- Concurso, para los bienes calificados por el Consejo de Ministros. -/
  | concurso
  /-- Adjudicación directa, en los supuestos del art. 137.4. -/
  | adjudicacionDirecta
  deriving DecidableEq, Repr

/-- [LPAAPP 137.4] Los supuestos en que puede acordarse la adjudicación directa. -/
inductive SupuestoAdjudicacionDirecta where
  /-- a) Que el adquirente sea otra Administración pública o una persona jurídica del sector público. -/
  | adquirenteDelSectorPublico
  /-- b) Que el adquirente sea una entidad sin ánimo de lucro declarada de utilidad pública o una
  iglesia, confesión o comunidad religiosa legalmente reconocida. -/
  | entidadSinAnimoDeLucroOConfesion
  /-- c) Que el inmueble sea necesario para una función de servicio público o un fin de interés general
  por persona distinta de las anteriores. -/
  | necesarioParaServicioPublicoOFunDeInteresGeneral
  /-- d) Que la subasta o el concurso hayan quedado desiertos o fallidos por incumplimiento del
  adjudicatario. -/
  | subastaDesiertaOFallida
  /-- e) Solares inedificables por su forma o pequeña extensión vendidos a un propietario colindante. -/
  | solaresInedificablesAColindante
  /-- f) Fincas rústicas no explotables económicamente vendidas a un propietario colindante. -/
  | fincasRusticasNoExplotablesAColindante
  /-- g) Bienes en copropiedad vendidos a uno o más copropietarios. -/
  | copropietarios
  /-- h) Venta a favor de quien ostente un derecho de adquisición preferente reconocido por ley. -/
  | derechoDeAdquisicionPreferente
  /-- i) Venta al ocupante del inmueble por razones excepcionales. -/
  | ocupantePorRazonesExcepcionales
  deriving DecidableEq, Repr

/-- [LPAAPP 137.4] Los nueve supuestos de adjudicación directa. -/
def supuestosDeAdjudicacionDirecta : List SupuestoAdjudicacionDirecta :=
  [.adquirenteDelSectorPublico, .entidadSinAnimoDeLucroOConfesion,
    .necesarioParaServicioPublicoOFunDeInteresGeneral, .subastaDesiertaOFallida,
    .solaresInedificablesAColindante, .fincasRusticasNoExplotablesAColindante, .copropietarios,
    .derechoDeAdquisicionPreferente, .ocupantePorRazonesExcepcionales]

/-- [LPAAPP 137.4] Son nueve los supuestos de adjudicación directa, de la letra a) a la i). -/
example : supuestosDeAdjudicacionDirecta.length = 9 := by decide

/-- [LPAAPP 131.1] [LPAAPP 131.2] [LPAAPP 132.1] Los datos del texto que deciden si un bien puede
enajenarse. -/
structure Enajenacion where
  /-- [LPAAPP 131.1] Clase del bien. -/
  clase : ClaseBien := .patrimonial
  /-- [LPAAPP 131.1] Es necesario para el ejercicio de las competencias y funciones propias. -/
  necesarioParaFunciones : Bool := false
  /-- [LPAAPP 30.3] Está materialmente afectado a un servicio público o a una función pública. -/
  afectacionMaterial : Bool := false
  /-- [LPAAPP 131.2] Se enajena con reserva del uso temporal del bien. -/
  conReservaDeUso : Bool := false
  /-- [LPAAPP 131.2] Concurren razones excepcionales, debidamente justificadas, que lo hacen
  conveniente para el interés público. -/
  razonesExcepcionales : Bool := false
  /-- [LPAAPP 132.1] El negocio jurídico de enajenación es oneroso. -/
  onerosa : Bool := true
  /-- [LPAAPP 132.1] Se acuerda la cesión de la sección 5.ª, única vía de enajenación gratuita. -/
  cesion : Bool := false
  /-- [LPAAPP 137.1] Forma de enajenación. -/
  forma : FormaEnajenacion := .subasta
  /-- [LPAAPP 137.3] El bien ha sido expresamente calificado por el Consejo de Ministros como adecuado
  para ser enajenado por concurso. -/
  calificadoParaConcurso : Bool := false
  /-- [LPAAPP 137.4] Supuesto de adjudicación directa invocado. -/
  supuesto : Option SupuestoAdjudicacionDirecta := none
  /-- [LPAAPP 137.4.d] Días transcurridos desde la celebración de la subasta o el concurso. -/
  diasDesdeLaSubasta : Nat := 0
  /-- [LPAAPP 137.4.d] Las condiciones de la enajenación no son inferiores a las anunciadas o a las de
  la adjudicación fallida. -/
  condicionesNoInferiores : Bool := true
  /-- [LPAAPP 135.3] Valor del bien o derecho según tasación. -/
  valor : Centimos := 0
  /-- [LPAAPP 137.6] Tipo de salida de la subasta o valor de tasación para la venta directa. -/
  tipoSalida : Centimos := 0
  deriving Repr

/-- [LPAAPP 131.1] El bien es necesario para las competencias y funciones propias. Cuando el criterio
`afectacionMaterialHaceNecesario` está activo, la afectación material del art. 30.3 también lo hace
necesario. -/
def Necesario (c : Criterios) (e : Enajenacion) : Bool :=
  e.necesarioParaFunciones || (c.afectacionMaterialHaceNecesario && e.afectacionMaterial)

/-- [LPAAPP 137.4.d] El supuesto de adjudicación directa está bien aplicado: tras una subasta desierta o
fallida hace falta que no haya transcurrido más de un año y que las condiciones no sean inferiores. -/
def SupuestoBienAplicado (diasPorAnio : Nat) (e : Enajenacion) : Bool :=
  match e.supuesto with
  | none => false
  | some .subastaDesiertaOFallida =>
    decide (e.diasDesdeLaSubasta ≤ diasPorAnio) && e.condicionesNoInferiores
  | some _ => true

/-- [LPAAPP 137.1] [LPAAPP 137.3] [LPAAPP 137.4] La forma de enajenación se ajusta al texto: la subasta
no exige requisito previo, el concurso solo procede para bienes calificados por el Consejo de Ministros
y la adjudicación directa solo dentro de un supuesto de los nueve del apartado 4. -/
def FormaProcedente (diasPorAnio : Nat) (e : Enajenacion) : Bool :=
  match e.forma with
  | .subasta => true
  | .concurso => e.calificadoParaConcurso
  | .adjudicacionDirecta => SupuestoBienAplicado diasPorAnio e

/-- [LPAAPP 131.1] [LPAAPP 131.2] [LPAAPP 132.1] [LPAAPP 137.1] [LPAAPP 137.3] [LPAAPP 137.4] La
enajenación es conforme a los arts. 131, 132 y 137: bien patrimonial, no necesario, negocio oneroso o
cesión, reserva de uso solo por razones excepcionales y forma de las del art. 137. -/
def PuedeEnajenarse (c : Criterios) (diasPorAnio : Nat) (e : Enajenacion) : Prop :=
  e.clase = .patrimonial ∧ Necesario c e = false ∧ (e.onerosa = true ∨ e.cesion = true) ∧
    (e.conReservaDeUso = false ∨ e.razonesExcepcionales = true) ∧
      FormaProcedente diasPorAnio e = true

instance (c : Criterios) (diasPorAnio : Nat) (e : Enajenacion) : Decidable (PuedeEnajenarse c diasPorAnio e) := by
  unfold PuedeEnajenarse
  infer_instance

/-- [LPAAPP 30.1] [LPAAPP 131.1] Un bien demanial no se enajena por la vía del art. 131: la enajenación
es de los patrimoniales. -/
theorem el_demanial_no_puede_enajenarse (c : Criterios) (diasPorAnio : Nat) (e : Enajenacion)
    (h : e.clase = .demanial) : ¬ PuedeEnajenarse c diasPorAnio e := by
  intro he
  have hp : e.clase = .patrimonial := he.1
  rw [h] at hp
  exact ClaseBien.noConfusion hp

/-- [LPAAPP 131.1] Un bien necesario para el ejercicio de las competencias y funciones propias no se
enajena. -/
theorem el_bien_necesario_no_se_vende (c : Criterios) (diasPorAnio : Nat) (e : Enajenacion)
    (h : Necesario c e = true) : ¬ PuedeEnajenarse c diasPorAnio e := by
  intro he
  have hn : Necesario c e = false := he.2.1
  rw [h] at hn
  exact Bool.noConfusion hn

/-- [LPAAPP 132.1] La enajenación a título gratuito solo es admisible como cesión: sin negocio oneroso
y sin cesión no hay enajenación. -/
theorem la_venta_gratuita_exige_cesion (c : Criterios) (diasPorAnio : Nat) (e : Enajenacion)
    (h : e.onerosa = false) (hc : e.cesion = false) : ¬ PuedeEnajenarse c diasPorAnio e := by
  intro he
  rcases he.2.2.1 with ho | hce
  · rw [h] at ho
    exact Bool.noConfusion ho
  · rw [hc] at hce
    exact Bool.noConfusion hce

/-- [LPAAPP 131.2] La reserva del uso temporal del bien enajenado exige razones excepcionales
debidamente justificadas. -/
theorem la_reserva_de_uso_exige_razones_excepcionales (c : Criterios) (diasPorAnio : Nat)
    (e : Enajenacion) (hr : e.conReservaDeUso = true) (he' : e.razonesExcepcionales = false) :
    ¬ PuedeEnajenarse c diasPorAnio e := by
  intro he
  rcases he.2.2.2.1 with hc | hrex
  · rw [hr] at hc
    exact Bool.noConfusion hc
  · rw [he'] at hrex
    exact Bool.noConfusion hrex

/-- [LPAAPP 137.3] El concurso exige que el Consejo de Ministros haya calificado expresamente el bien
como adecuado para esa forma de enajenación. -/
theorem el_concurso_exige_calificacion_del_consejo (c : Criterios) (diasPorAnio : Nat)
    (e : Enajenacion) (hf : e.forma = .concurso) (hc : e.calificadoParaConcurso = false) :
    ¬ PuedeEnajenarse c diasPorAnio e := by
  intro he
  have hp : FormaProcedente diasPorAnio e = true := he.2.2.2.2
  unfold FormaProcedente at hp
  rw [hf, hc] at hp
  exact Bool.noConfusion hp

/-- [LPAAPP 137.4] La adjudicación directa exige invocar uno de los nueve supuestos del apartado 4. -/
theorem la_adjudicacion_directa_exige_supuesto (c : Criterios) (diasPorAnio : Nat) (e : Enajenacion)
    (hf : e.forma = .adjudicacionDirecta) (hs : e.supuesto = none) :
    ¬ PuedeEnajenarse c diasPorAnio e := by
  intro he
  have hp : FormaProcedente diasPorAnio e = true := he.2.2.2.2
  unfold FormaProcedente at hp
  rw [hf] at hp
  unfold SupuestoBienAplicado at hp
  rw [hs] at hp
  exact Bool.noConfusion hp

/-- [LPAAPP 137.4.d] Pasado más de un año desde la subasta desierta, ya no cabe la adjudicación
directa por ese supuesto. -/
theorem la_adjudicacion_directa_tras_subasta_caduca_al_anio (diasPorAnio : Nat) :
    ¬ PuedeEnajenarse {} diasPorAnio
      { forma := .adjudicacionDirecta, supuesto := some .subastaDesiertaOFallida,
        diasDesdeLaSubasta := diasPorAnio + 1 } := by
  intro he
  have hp : FormaProcedente diasPorAnio _ = true := he.2.2.2.2
  unfold FormaProcedente SupuestoBienAplicado at hp
  simp [Nat.not_succ_le_self diasPorAnio] at hp

/-- [LPAAPP 137.4.d] Dentro del año, y con condiciones no inferiores, sí cabe. -/
example :
    PuedeEnajenarse {} 365
      { forma := .adjudicacionDirecta, supuesto := some .subastaDesiertaOFallida,
        diasDesdeLaSubasta := 365 } := by
  decide

/-- [LPAAPP 137.4.d] Con condiciones inferiores a las anunciadas no cabe la adjudicación directa,
aunque la subasta se acabe de declarar desierta. -/
example :
    ¬ PuedeEnajenarse {} 365
      { forma := .adjudicacionDirecta, supuesto := some .subastaDesiertaOFallida,
        condicionesNoInferiores := false, diasDesdeLaSubasta := 0 } := by
  decide

/-- [LPAAPP 30.3] [LPAAPP 131.1] Con el criterio por defecto, la afectación material hace necesario el
bien para las funciones propias. -/
theorem la_afectacion_material_hace_necesario_el_bien (e : Enajenacion)
    (h : e.afectacionMaterial = true) : Necesario {} e = true := by
  unfold Necesario
  rw [h]
  cases e.necesarioParaFunciones <;> rfl

/-- [LPAAPP 30.3] [LPAAPP 131.1] Con la otra lectura, la afectación material no entra en la necesidad
del art. 131.1: el bien sigue siendo enajenable. -/
theorem sin_el_criterio_la_afectacion_no_hace_necesario (e : Enajenacion)
    (ha : e.afectacionMaterial = true) (hn : e.necesarioParaFunciones = false) :
    Necesario { afectacionMaterialHaceNecesario := false } e = false := by
  unfold Necesario
  rw [ha, hn]
  rfl

/-- [LPAAPP 30.3] [LPAAPP 131.1] El criterio cambia el resultado: con la lectura adoptada, el bien
patrimonial afectado a un servicio público no se vende; con la otra, sí. -/
theorem la_afectacion_material_decide_la_venta :
    ¬ PuedeEnajenarse {} 365 { afectacionMaterial := true } ∧
      PuedeEnajenarse { afectacionMaterialHaceNecesario := false } 365
        { afectacionMaterial := true } := by
  decide

/-- [LPAAPP 135.1] [LPAAPP 135.2] Órgano competente para acordar la enajenación de un inmueble. -/
inductive OrganoCompetenteParaEnajenar where
  /-- El Ministro de Hacienda, para los inmuebles de la Administración General del Estado. -/
  | ministroDeHacienda
  /-- El presidente o director del organismo público titular. -/
  | presidenteODirectorDelOrganismo
  /-- El órgano colegiado de dirección del organismo, si sus normas de creación o estatutos lo prevén. -/
  | organoColegiadoDeDireccion
  deriving DecidableEq, Repr

/-- [LPAAPP 135.1] [LPAAPP 135.2] El órgano que acuerda la enajenación: el Ministro de Hacienda para
los bienes de la Administración General del Estado y, para los de los organismos públicos, su presidente
o director o, si sus normas lo prevén, el órgano colegiado de dirección. -/
def organoCompetenteParaEnajenar (deLaAdministracionGeneralDelEstado previstoEnLosEstatutos : Bool) :
    OrganoCompetenteParaEnajenar :=
  if deLaAdministracionGeneralDelEstado then .ministroDeHacienda
  else if previstoEnLosEstatutos then .organoColegiadoDeDireccion
  else .presidenteODirectorDelOrganismo

/-- [LPAAPP 135.1] Los inmuebles de la Administración General del Estado los enajena el Ministro de
Hacienda. -/
theorem los_inmuebles_del_estado_los_enajena_hacienda (previsto : Bool) :
    organoCompetenteParaEnajenar true previsto = .ministroDeHacienda := rfl

/-- [LPAAPP 135.2] El órgano colegiado de un organismo público solo puede enajenar si sus normas de
creación o estatutos se lo atribuyen. -/
theorem el_organo_colegiado_exige_prevision_estatutaria :
    organoCompetenteParaEnajenar false false = .presidenteODirectorDelOrganismo := rfl

/-- [LPAAPP 135.3] El umbral de 20 millones de euros a partir del cual la enajenación necesita
autorización del Consejo de Ministros. -/
def umbralConsejoDeMinistros : Centimos := euros 20000000

/-- [LPAAPP 135.3] La enajenación de un bien o derecho cuyo valor, según tasación, exceda de 20 millones
de euros debe ser autorizada por el Consejo de Ministros, a propuesta del Ministro de Hacienda. -/
def RequiereAcuerdoDelConsejo (valor : Centimos) : Prop := umbralConsejoDeMinistros < valor

instance (valor : Centimos) : Decidable (RequiereAcuerdoDelConsejo valor) :=
  inferInstanceAs (Decidable (_ < _))

/-- [LPAAPP 135.3] Con 25 millones de euros hace falta el Consejo de Ministros. -/
example : RequiereAcuerdoDelConsejo (euros 25000000) := by decide
/-- [LPAAPP 135.3] Con exactamente 20 millones, no: el precepto dice «exceda». -/
example : ¬ RequiereAcuerdoDelConsejo (euros 20000000) := by decide
/-- [LPAAPP 135.3] Un céntimo más ya lo exige. -/
example : RequiereAcuerdoDelConsejo (euros 20000000 + 1) := by decide

/-- [LPAAPP 135.3] El umbral es estricto: una enajenación de exactamente 20 millones de euros no
necesita autorización del Consejo de Ministros. -/
theorem el_umbral_del_consejo_es_estricto : ¬ RequiereAcuerdoDelConsejo umbralConsejoDeMinistros :=
  Nat.lt_irrefl umbralConsejoDeMinistros

/-- [LPAAPP 135.3] Por debajo del umbral basta el órgano ordinario: no hay autorización del Consejo. -/
theorem por_debajo_del_umbral_no_hace_falta_el_consejo (valor : Centimos)
    (h : valor < umbralConsejoDeMinistros) : ¬ RequiereAcuerdoDelConsejo valor :=
  Nat.not_lt.mpr (Nat.le_of_lt h)

/-- [LPAAPP 132.2] La aportación de bienes o derechos a sociedades mercantiles, entes públicos o
fundaciones públicas estatales. -/
structure AportacionASociedad where
  /-- Se ha aprobado la tasación del bien o derecho. -/
  tasacionAprobada : Bool := false
  /-- Hay informe de la Abogacía del Estado. -/
  informeDeLaAbogaciaDelEstado : Bool := false
  /-- La acuerda el Ministro de Hacienda. -/
  acordadaPorElMinistroDeHacienda : Bool := false
  deriving DecidableEq, Repr

/-- [LPAAPP 132.2] La aportación está bien acordada con tasación aprobada, informe de la Abogacía del
Estado y acuerdo del Ministro de Hacienda. -/
def AportacionBienAcordada (a : AportacionASociedad) : Prop :=
  a.tasacionAprobada = true ∧ a.informeDeLaAbogaciaDelEstado = true ∧
    a.acordadaPorElMinistroDeHacienda = true

instance (a : AportacionASociedad) : Decidable (AportacionBienAcordada a) := by
  unfold AportacionBienAcordada
  infer_instance

/-- [LPAAPP 132.2] Sin tasación aprobada no hay aportación válida, aunque haya informe y acuerdo. -/
theorem sin_tasacion_no_hay_aportacion :
    ¬ AportacionBienAcordada
      { tasacionAprobada := false, informeDeLaAbogaciaDelEstado := true,
        acordadaPorElMinistroDeHacienda := true } := by
  decide

/-- [LPAAPP 133] Destino del producto de la enajenación de los bienes y derechos patrimoniales de la
Administración General del Estado. -/
inductive DestinoDelProducto where
  /-- El Tesoro. -/
  | tesoro
  deriving DecidableEq, Repr

/-- [LPAAPP 133] El producto de la enajenación se ingresa en el Tesoro; de conformidad con el art. 71
del Real Decreto Legislativo 1091/1988, puede generar crédito en los correspondientes estados de gastos
de la Dirección General del Patrimonio del Estado.

Simplificación: el precepto tiene dos ramas —el ingreso en el Tesoro y la posibilidad de generar
crédito en los estados de gastos de la Dirección General del Patrimonio del Estado— y se modela solo la
primera, porque la segunda se remite al art. 71 del texto refundido de la Ley General Presupuestaria de
1988, que no está en `fuentes/`; de ahí que `DestinoDelProducto` tenga un único constructor.
Caso: el producto de un millón de euros de una enajenación puede generar crédito en los estados de
gastos de la Dirección General del Patrimonio del Estado según esa remisión, pero el modelo solo sabe
decir que el dinero se ingresa en el Tesoro.
Fuente: [LPAAPP 133] («se ingresará en el Tesoro y, de conformidad con lo previsto en el artículo 71
del Real Decreto Legislativo 1091/1988 ... podrá generar crédito en los correspondientes estados de
gastos de la Dirección General del Patrimonio del Estado»), texto consolidado del
BOE-A-2003-20254. -/
def destinoDelProducto (_importe : Centimos) : DestinoDelProducto := .tesoro

/-- [LPAAPP 133] El producto no se queda en el órgano que enajena: va al Tesoro. -/
theorem el_producto_de_la_enajenacion_va_al_tesoro (importe : Centimos) :
    destinoDelProducto importe = .tesoro := rfl

/-- [LPAAPP 134] El aplazamiento del precio de venta no puede superar los diez años.

No formalizado: el precepto exige además que el pago aplazado se garantice suficientemente mediante
condición resolutoria explícita, hipoteca, aval bancario, seguro de caución u otra garantía suficiente
usual en el mercado; la suficiencia de la garantía es un juicio sin umbral y no se modela. -/
def plazoMaximoAplazamiento : Plazo := .anios 10

/-- [LPAAPP 134] El aplazamiento pedido excede el máximo de diez años. -/
def ExcedePlazoDeAplazamiento (diasPorMes diasPorAnio : Nat) (plazo : Plazo) : Prop :=
  ExcedePlazo diasPorMes diasPorAnio plazoMaximoAplazamiento plazo

instance (diasPorMes diasPorAnio : Nat) (plazo : Plazo) :
    Decidable (ExcedePlazoDeAplazamiento diasPorMes diasPorAnio plazo) :=
  inferInstanceAs (Decidable (_ < _))

example : ¬ ExcedePlazoDeAplazamiento 30 365 (Plazo.anios 10) := by decide
/-- [LPAAPP 134] Once años de aplazamiento exceden el máximo. -/
example : ExcedePlazoDeAplazamiento 30 365 (Plazo.anios 11) := by decide
/-- [LPAAPP 134] Ciento veinte meses son diez años: caben. -/
example : ¬ ExcedePlazoDeAplazamiento 30 365 (Plazo.meses 120) := by decide

/-- [LPAAPP 134] El interés de aplazamiento no puede ser inferior al interés legal del dinero. -/
def InteresDeAplazamientoSuficiente (interesLegal interes : PuntosBasicos) : Prop :=
  interesLegal ≤ interes

instance (interesLegal interes : PuntosBasicos) :
    Decidable (InteresDeAplazamientoSuficiente interesLegal interes) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LPAAPP 134] Un interés por debajo del legal no vale para aplazar el precio. -/
theorem un_interes_bajo_el_legal_no_vale (interesLegal interes : PuntosBasicos)
    (h : interes < interesLegal) : ¬ InteresDeAplazamientoSuficiente interesLegal interes :=
  Nat.not_le_of_gt h

/-- [LPAAPP 137.2] Oferta económica presentada en la subasta. -/
structure Oferta where
  /-- Importe ofrecido. -/
  importe : Centimos
  deriving DecidableEq, Repr

/-- [LPAAPP 137.2] Modalidad de la subasta. -/
inductive ModalidadSubasta where
  /-- Al alza: gana la oferta de mayor importe. -/
  | alAlza
  /-- A la baja: gana la oferta de menor importe. -/
  | aLaBaja
  deriving DecidableEq, Repr

/-- [LPAAPP 137.2] La adjudicación se efectúa a favor de quien presente la oferta económica más
ventajosa: la mayor en la subasta al alza y la menor en la subasta a la baja. -/
def OfertaMasVentajosa (m : ModalidadSubasta) (ganadora : Oferta) (ofertas : List Oferta) : Bool :=
  ofertas.all (fun o =>
    match m with
    | .alAlza => o.importe ≤ ganadora.importe
    | .aLaBaja => ganadora.importe ≤ o.importe)

/-- [LPAAPP 137.2] En la subasta al alza, la oferta ganadora no es superada por ninguna otra. -/
theorem la_oferta_mas_ventajosa_al_alza_no_es_superada (ganadora : Oferta) (ofertas : List Oferta)
    (h : OfertaMasVentajosa .alAlza ganadora ofertas = true) :
    ∀ o ∈ ofertas, o.importe ≤ ganadora.importe := by
  intro o ho
  simpa using List.all_eq_true.mp h o ho

/-- [LPAAPP 137.2] En la subasta a la baja, ninguna otra oferta es inferior a la ganadora. -/
theorem la_oferta_mas_ventajosa_a_la_baja_no_es_mejorada (ganadora : Oferta) (ofertas : List Oferta)
    (h : OfertaMasVentajosa .aLaBaja ganadora ofertas = true) :
    ∀ o ∈ ofertas, ganadora.importe ≤ o.importe := by
  intro o ho
  simpa using List.all_eq_true.mp h o ho

/-- [LPAAPP 137.2] Con 100 000 euros, 120 000 y 90 000, gana la de 120 000 al alza y la de 90 000 a la
baja. -/
example :
    OfertaMasVentajosa .alAlza ⟨euros 120000⟩ [⟨euros 100000⟩, ⟨euros 90000⟩] = true ∧
      OfertaMasVentajosa .aLaBaja ⟨euros 90000⟩ [⟨euros 100000⟩, ⟨euros 120000⟩] = true := by
  decide

/-- [LPAAPP 137.2] Si la adjudicación falla por causa imputable al adjudicatario, solo caben la
siguiente oferta más ventajosa o la enajenación directa. -/
inductive SalidaTrasFallo where
  /-- A favor del licitador con la siguiente oferta más ventajosa. -/
  | siguienteMejorOferta
  /-- Enajenación directa del bien. -/
  | adjudicacionDirecta
  deriving DecidableEq, Repr

/-- [LPAAPP 137.2] Las dos salidas que el precepto admite cuando la adjudicación falla. -/
def salidasTrasFallo : List SalidaTrasFallo := [.siguienteMejorOferta, .adjudicacionDirecta]

/-- [LPAAPP 137.2] Tras el fallo no cabe volver a adjudicar al mismo postor: solo hay dos salidas. -/
theorem tras_el_fallo_solo_hay_dos_salidas : salidasTrasFallo.length = 2 := by decide

/-- [LPAAPP 137.6] Garantía ordinaria: el 5 % del valor de tasación o del tipo de salida. -/
def garantiaOrdinaria (base : Centimos) : Centimos := aplicarPorcentaje base 5

/-- [LPAAPP 137.6] Garantía máxima: el 10 % del valor de tasación, que el órgano puede exigir en casos
especiales atendidas las características del inmueble y la forma o circunstancias de la enajenación.

Simplificación: el texto mide este tope sobre el valor de tasación y lo reserva a los casos especiales;
aquí se mide sobre la misma base que la garantía ordinaria —el tipo de salida en los procedimientos
concurrentes— y se aplica siempre, de modo que el modelo es más estricto en esos supuestos.
Caso: en una subasta de un inmueble tasado en un millón con tipo de salida de 600 000 euros, el modelo
admite hasta 60 000 euros de garantía por este tope, mientras que el texto permitiría hasta 100 000 si
concurriera un caso especial.
Fuente: [LPAAPP 137.6], párrafos primero y segundo, texto consolidado del BOE-A-2003-20254. -/
def garantiaMaxima (base : Centimos) : Centimos := aplicarPorcentaje base 10

/-- [LPAAPP 137.6] Garantía mínima admisible: la ordinaria del 5 % y, cuando el tipo de salida supera los
dos millones de euros, puede establecerse por debajo del 5 % del valor de tasación, con un mínimo de
100 000 euros. -/
def garantiaMinimaPermitida (tipoSalida : Centimos) : Centimos :=
  if euros 2000000 < tipoSalida then
    Nat.min (garantiaOrdinaria tipoSalida) (euros 100000)
  else garantiaOrdinaria tipoSalida

/-- [LPAAPP 137.6] La garantía exigible en un procedimiento de adjudicación: nunca por encima del 10 %
del valor, nunca por debajo del mínimo admisible y, en la subasta pública de un tipo de salida de hasta
10 000 euros, suprimible. -/
def GarantiaPermitida (tipoSalida : Centimos) (subastaPublica : Bool) (garantia : Centimos) : Prop :=
  garantia ≤ garantiaMaxima tipoSalida ∧
    (garantiaMinimaPermitida tipoSalida ≤ garantia ∨
      (subastaPublica = true ∧ tipoSalida ≤ euros 10000 ∧ garantia = 0))

instance (tipoSalida : Centimos) (subastaPublica : Bool) (garantia : Centimos) :
    Decidable (GarantiaPermitida tipoSalida subastaPublica garantia) := by
  unfold GarantiaPermitida
  infer_instance

/-- [LPAAPP 137.6] La garantía ordinaria de una venta de 100 000 euros es de 5 000 euros. -/
example : garantiaOrdinaria (euros 100000) = euros 5000 := by decide
/-- [LPAAPP 137.6] Con un tipo de salida de tres millones, la garantía puede bajar a 100 000 euros. -/
example : garantiaMinimaPermitida (euros 3000000) = euros 100000 := by decide
/-- [LPAAPP 137.6] Con un tipo de salida de un millón, el mínimo sigue siendo el 5 %. -/
example : garantiaMinimaPermitida (euros 1000000) = euros 50000 := by decide
/-- [LPAAPP 137.6] En la subasta pública de un bien de 8 000 euros se puede suprimir la garantía. -/
example : GarantiaPermitida (euros 8000) true 0 := by decide
/-- [LPAAPP 137.6] En la venta directa del mismo bien, no. -/
example : ¬ GarantiaPermitida (euros 8000) false 0 := by decide

/-- [LPAAPP 137.6] La garantía nunca pasa del 10 % del valor de tasación. -/
theorem la_garantia_no_pasa_del_diez_por_ciento (tipoSalida : Centimos) (subastaPublica : Bool)
    (garantia : Centimos) (h : GarantiaPermitida tipoSalida subastaPublica garantia) :
    garantia ≤ garantiaMaxima tipoSalida := h.1

/-- [LPAAPP 137.6] El 10 % de un millón de euros son 100 000 euros: el tope de la garantía. -/
theorem el_tope_de_la_garantia_es_el_diez_por_ciento :
    garantiaMaxima (euros 1000000) = euros 100000 := by decide

/-! ## Infracciones y sanciones (arts. 192 a 195) -/

/-- [LPAAPP 192.1] [LPAAPP 192.2] [LPAAPP 192.3] Calificación de las infracciones. -/
inductive CalificacionInfraccion where
  /-- Leve. -/
  | leve
  /-- Grave. -/
  | grave
  /-- Muy grave. -/
  | muyGrave
  deriving DecidableEq, Repr

/-- [LPAAPP 192.1] [LPAAPP 192.2] [LPAAPP 192.3] Los supuestos de infracción del art. 192. Los daños en
bienes de dominio público son tres supuestos —uno por cada apartado— que se distinguen solo por el
importe, de ahí que vayan en un constructor con el importe. -/
inductive TipoInfraccion where
  /-- a) de los tres apartados: la producción de daños en bienes de dominio público. -/
  | daniosEnBienesDeDominioPublico (importe : Centimos)
  /-- [LPAAPP 192.1.b] La usurpación de bienes de dominio público. -/
  | usurpacionDeBienesDeDominioPublico
  /-- [LPAAPP 192.2.b] Obras, trabajos u otras actuaciones no autorizadas que produzcan alteraciones
  irreversibles. -/
  | obrasOActuacionesNoAutorizadasIrreversibles
  /-- [LPAAPP 192.2.c] La retención de bienes de dominio público una vez extinguido el título. -/
  | retencionSinTitulo
  /-- [LPAAPP 192.2.d] El uso común especial o privativo sin autorización o concesión. -/
  | usoSinAutorizacionNiConcesion
  /-- [LPAAPP 192.2.e] El uso de bienes objeto de concesión o autorización sin sujetarse a su contenido o
  para fines distintos. -/
  | usoFueraDelContenido
  /-- [LPAAPP 192.2.f] Las actuaciones sobre bienes afectos a un servicio público que impidan o dificulten
  gravemente su prestación. -/
  | actuacionesQueImpidenElServicioPublico
  /-- [LPAAPP 192.2.g] El incumplimiento del deber de comunicar saldos y depósitos abandonados (art. 18).
  -/
  | saldosYDepositosAbandonadosNoComunicados
  /-- [LPAAPP 192.2.h] El incumplimiento de los deberes de colaboración de los arts. 61 y 63. -/
  | incumplimientoDeColaboracionDeLosArts61y63
  /-- [LPAAPP 192.2.i] La utilización de bienes cedidos gratuitamente para fines distintos. -/
  | usoDeBienCedidoParaFinesDistintos
  /-- [LPAAPP 192.3.b] El incumplimiento de las disposiciones sobre el uso de los bienes destinados a un
  servicio público por sus usuarios. -/
  | incumplimientoDeLasNormasDeUsoDelServicioPublico
  /-- [LPAAPP 192.3.c] El incumplimiento de las disposiciones que regulan el uso común general. -/
  | incumplimientoDelUsoComunGeneral
  /-- [LPAAPP 192.3.d] El incumplimiento del deber de los concesionarios y autorizados de conservar en
  buen estado los bienes de dominio público. -/
  | incumplimientoDelDeberDeConservacion
  /-- [LPAAPP 192.3.e] El incumplimiento de los deberes de colaboración del art. 62. -/
  | incumplimientoDeColaboracionDel62
  /-- [LPAAPP 192.3.f] Cualquier otro incumplimiento de las obligaciones de la ley. -/
  | otroIncumplimiento
  deriving DecidableEq, Repr

/-- [LPAAPP 192.1] [LPAAPP 192.2] [LPAAPP 192.3] Calificación de los daños en bienes de dominio público
por su importe: leves hasta 10 000 euros, graves hasta un millón y muy graves por encima del millón. -/
def calificacionDeDanios (importe : Centimos) : CalificacionInfraccion :=
  if importe ≤ euros 10000 then .leve
  else if importe ≤ euros 1000000 then .grave
  else .muyGrave

/-- [LPAAPP 192.1] [LPAAPP 192.2] [LPAAPP 192.3] La calificación de cada supuesto de infracción. -/
def calificacionDe : TipoInfraccion → CalificacionInfraccion
  | .daniosEnBienesDeDominioPublico importe => calificacionDeDanios importe
  | .usurpacionDeBienesDeDominioPublico => .muyGrave
  | .obrasOActuacionesNoAutorizadasIrreversibles => .grave
  | .retencionSinTitulo => .grave
  | .usoSinAutorizacionNiConcesion => .grave
  | .usoFueraDelContenido => .grave
  | .actuacionesQueImpidenElServicioPublico => .grave
  | .saldosYDepositosAbandonadosNoComunicados => .grave
  | .incumplimientoDeColaboracionDeLosArts61y63 => .grave
  | .usoDeBienCedidoParaFinesDistintos => .grave
  | .incumplimientoDeLasNormasDeUsoDelServicioPublico => .leve
  | .incumplimientoDelUsoComunGeneral => .leve
  | .incumplimientoDelDeberDeConservacion => .leve
  | .incumplimientoDeColaboracionDel62 => .leve
  | .otroIncumplimiento => .leve

/-- [LPAAPP 192.3.a] Diez mil euros exactos de daños son infracción leve: el precepto dice «no exceda de
10 000 euros». -/
example : calificacionDeDanios (euros 10000) = .leve := by decide
/-- [LPAAPP 192.2.a] Un céntimo más ya es infracción grave. -/
example : calificacionDeDanios (euros 10000 + 1) = .grave := by decide
/-- [LPAAPP 192.2.a] Un millón de euros exactos sigue siendo grave. -/
example : calificacionDeDanios (euros 1000000) = .grave := by decide
/-- [LPAAPP 192.1.a] Por encima del millón, muy grave. -/
example : calificacionDeDanios (euros 1000000 + 1) = .muyGrave := by decide

/-- [LPAAPP 192.3.a] Los daños calificados de leves no exceden de 10 000 euros. -/
theorem los_danios_leves_no_pasan_de_diez_mil (importe : Centimos)
    (h : calificacionDeDanios importe = .leve) : importe ≤ euros 10000 := by
  unfold calificacionDeDanios at h
  by_cases hc : importe ≤ euros 10000
  · exact hc
  · by_cases h2 : importe ≤ euros 1000000 <;> simp [hc, h2] at h

/-- [LPAAPP 192.1.a] Los daños muy graves superan el millón de euros. -/
theorem los_danios_muy_graves_superan_el_millon (importe : Centimos)
    (h : calificacionDeDanios importe = .muyGrave) : euros 1000000 < importe := by
  unfold calificacionDeDanios at h
  by_cases h1 : importe ≤ euros 10000
  · simp [h1] at h
  · by_cases h2 : importe ≤ euros 1000000
    · simp [h1, h2] at h
    · exact Nat.lt_of_not_ge h2

/-- [LPAAPP 192.1.b] La usurpación de bienes de dominio público es infracción muy grave. -/
theorem la_usurpacion_es_muy_grave :
    calificacionDe .usurpacionDeBienesDeDominioPublico = .muyGrave := rfl

/-- [LPAAPP 192.2.d] El uso sin autorización ni concesión es infracción grave. -/
theorem el_uso_sin_titulo_es_grave :
    calificacionDe .usoSinAutorizacionNiConcesion = .grave := rfl

/-- [LPAAPP 192.3.d] No conservar el bien es infracción leve, no grave. -/
theorem la_falta_de_conservacion_es_leve :
    calificacionDe .incumplimientoDelDeberDeConservacion = .leve := rfl

/-- [LPAAPP 192.3.f] El cajón de sastre del apartado 3 es leve: cualquier incumplimiento no tipificado
como grave o muy grave no se eleva de calificación. -/
theorem el_otro_incumplimiento_es_leve : calificacionDe .otroIncumplimiento = .leve := rfl

/-- [LPAAPP 193.1] Multa máxima de cada clase de infracción: 100 000 euros las leves, un millón las
graves y diez millones las muy graves. -/
def multaMaxima : CalificacionInfraccion → Centimos
  | .leve => euros 100000
  | .grave => euros 1000000
  | .muyGrave => euros 10000000

/-- [LPAAPP 193.1] La multa máxima de la infracción muy grave es de diez millones de euros. -/
theorem la_multa_muy_grave_llega_a_diez_millones : multaMaxima .muyGrave = euros 10000000 := rfl

/-- [LPAAPP 193.1] Cada clase de infracción tiene su tope, y crecen con la gravedad. -/
theorem la_multa_crece_con_la_gravedad :
    multaMaxima .leve ≤ multaMaxima .grave ∧ multaMaxima .grave ≤ multaMaxima .muyGrave := by
  decide

/-- [LPAAPP 193.1] Multa diaria por el retraso en comunicar la existencia de saldos y depósitos
abandonados: hasta 10 euros por cada día de retraso. -/
def multaDiariaSaldosAbandonados : Centimos := euros 10

/-- [LPAAPP 193.1] Días de retraso que se multan a razón de 10 euros cada uno por no comunicar la
existencia de saldos y depósitos abandonados: los transcurridos a partir del trigésimo día natural
posterior a aquel en que nace la obligación.

Interpretación: el párrafo segundo manda contar la multa «desde el trigésimo día natural posterior»
aquel en que nace la obligación, de modo que ese día cierra el plazo y todavía no devenga multa; el
primero que cuenta es el trigésimo primero. La elección entre contar o no el trigésimo día se deja en
`Criterios.diaTriguesimoCuenta`.
Caso: si la obligación nace el 1 de marzo, el 31 de marzo no hay multa y el 1 de abril se debe un día,
es decir 10 euros.
Fuente: [LPAAPP 193.1], párrafo segundo, texto consolidado del BOE-A-2003-20254. -/
def diasDeRetrasoComputables (c : Criterios := {}) (diasDesdeQueNaceLaObligacion : Nat) : Nat :=
  if c.diaTriguesimoCuenta then diasDesdeQueNaceLaObligacion - 29
  else diasDesdeQueNaceLaObligacion - 30

/-- [LPAAPP 193.1] Multa por el retraso en comunicar saldos y depósitos abandonados. -/
def multaPorSaldosAbandonados (c : Criterios := {}) (diasDesdeQueNaceLaObligacion : Nat) : Centimos :=
  multaDiariaSaldosAbandonados * diasDeRetrasoComputables c diasDesdeQueNaceLaObligacion

/-- [LPAAPP 193.1] El día trigésimo todavía no se multa: el retraso arranca en él, pero el primer día
que devenga multa es el trigésimo primero. -/
example : multaPorSaldosAbandonados {} 30 = 0 := by decide
/-- [LPAAPP 193.1] Al día siguiente, 10 euros. -/
example : multaPorSaldosAbandonados {} 31 = euros 10 := by decide
/-- [LPAAPP 193.1] A los cuarenta días, 100 euros. -/
example : multaPorSaldosAbandonados {} 40 = euros 100 := by decide
/-- [LPAAPP 193.1] Con la otra lectura, contar ya el trigésimo día adelanta una multa de 10 euros. -/
example : multaPorSaldosAbandonados { diaTriguesimoCuenta := true } 30 = euros 10 := by decide

/-- [LPAAPP 195.1] El umbral del millón de euros a partir del cual la sanción pecuniaria la impone el
Consejo de Ministros. -/
def umbralConsejoSancionador : Centimos := euros 1000000

/-- [LPAAPP 195.1] Las sanciones pecuniarias de importe superior a un millón de euros las impone el
Consejo de Ministros. -/
def RequiereConsejoParaSancionar (importe : Centimos) : Prop := umbralConsejoSancionador < importe

instance (importe : Centimos) : Decidable (RequiereConsejoParaSancionar importe) :=
  inferInstanceAs (Decidable (_ < _))

/-- [LPAAPP 193.1] Sanción por el incumplimiento del deber de comunicar saldos y depósitos abandonados,
según el criterio sobre si la multa diaria sustituye o no a la escala general de la infracción grave. -/
def sancionPorSaldosAbandonados (c : Criterios) (diasDesdeQueNaceLaObligacion : Nat) : Centimos :=
  if c.multaDiariaSustituyeEscala then multaPorSaldosAbandonados c diasDesdeQueNaceLaObligacion
  else multaMaxima .grave + multaPorSaldosAbandonados c diasDesdeQueNaceLaObligacion

/-- [LPAAPP 193.1] Con la lectura adoptada, la multa diaria es toda la sanción. -/
theorem la_multa_diaria_es_la_sancion (dias : Nat) :
    sancionPorSaldosAbandonados {} dias = multaPorSaldosAbandonados {} dias := rfl

/-- [LPAAPP 193.1] Si la multa diaria se acumulara a la escala general, la sanción pasaría del millón de
euros y la impondría el Consejo de Ministros ([LPAAPP 195.1]); con la lectura adoptada no llega. -/
theorem la_multa_diaria_decide_el_organo :
    ¬ RequiereConsejoParaSancionar (sancionPorSaldosAbandonados {} 40) ∧
      RequiereConsejoParaSancionar (sancionPorSaldosAbandonados { multaDiariaSustituyeEscala := false } 40) := by
  decide

/-- [LPAAPP 193.1] Circunstancias del párrafo tercero que rebajan la multa: la corrección por el
infractor de la situación creada por la infracción, hecha en el plazo que se señale en el
correspondiente requerimiento. -/
structure Atenuante where
  /-- El infractor ha corregido la situación creada por la infracción dentro del plazo señalado en el
  requerimiento. -/
  correccionEnElPlazoDelRequerimiento : Bool := false
  deriving DecidableEq, Repr

/-- [LPAAPP 193.1] La atenuante concurre cuando el infractor corrige la situación creada por la
infracción en el plazo del requerimiento. -/
def AtenuanteConcurrente (a : Atenuante) : Prop := a.correccionEnElPlazoDelRequerimiento = true

instance (a : Atenuante) : Decidable (AtenuanteConcurrente a) := by
  unfold AtenuanteConcurrente
  infer_instance

/-- [LPAAPP 193.1] Cuantía máxima de la multa cuando concurre la atenuante del párrafo tercero: la
corrección en el plazo del requerimiento permite reducirla hasta la mitad, de modo que el tope pasa a
ser la mitad de la multa máxima de la infracción; sin atenuante el tope no se mueve.

Interpretación: «reducir la cuantía de la multa hasta la mitad» se modela como un tope nuevo —la mitad
de la multa máxima— y no como un margen de reducción sobre la multa que se impondría sin atenuante; el
texto no escalona la reducción ni dice cómo se elige el importe dentro del margen.
Caso: una infracción muy grave corregida en plazo se queda en cinco millones de euros, la mitad de los
diez del apartado 1; la misma infracción sin corregir llega a los diez.
Fuente: [LPAAPP 193.1], párrafo tercero, texto consolidado del BOE-A-2003-20254. -/
def multaConAtenuante (c : CalificacionInfraccion) (a : Atenuante) : Centimos :=
  if a.correccionEnElPlazoDelRequerimiento then aplicarPorcentaje (multaMaxima c) 50
  else multaMaxima c

/-- [LPAAPP 193.1] La atenuante concurre solo si se corrigió en el plazo del requerimiento. -/
example : AtenuanteConcurrente { correccionEnElPlazoDelRequerimiento := true } := by decide
/-- [LPAAPP 193.1] Sin corrección en plazo no hay atenuante que aplicar. -/
example : ¬ AtenuanteConcurrente {} := by decide
/-- [LPAAPP 193.1] Corregir en plazo deja la multa muy grave en cinco millones de euros. -/
example : multaConAtenuante .muyGrave { correccionEnElPlazoDelRequerimiento := true } = euros 5000000 := by
  decide
/-- [LPAAPP 193.1] Sin corregir, la multa muy grave sigue llegando a diez millones. -/
example : multaConAtenuante .muyGrave {} = euros 10000000 := by decide

/-- [LPAAPP 193.1] Con la atenuante, la multa no supera la mitad de la multa máxima de la infracción.
-/
theorem la_atenuante_deja_la_multa_en_la_mitad (c : CalificacionInfraccion) (a : Atenuante)
    (h : AtenuanteConcurrente a) : multaConAtenuante c a ≤ aplicarPorcentaje (multaMaxima c) 50 := by
  unfold AtenuanteConcurrente at h
  simp [multaConAtenuante, h]

/-- [LPAAPP 193.1] Y nunca supera la multa máxima del apartado 1, concurra o no la atenuante. -/
theorem la_multa_con_atenuante_no_supera_la_maxima (c : CalificacionInfraccion) (a : Atenuante) :
    multaConAtenuante c a ≤ multaMaxima c := by
  unfold multaConAtenuante
  split
  · exact porcentaje_no_supera_el_importe (multaMaxima c) 50 (by decide)
  · exact Nat.le_refl _

/-- [LPAAPP 193.2] Inhabilitación para ser titular de autorizaciones y concesiones. -/
structure Inhabilitacion where
  /-- Hay reincidencia en infracciones graves o muy graves. -/
  reincidenciaEnGraveOMuyGrave : Bool := false
  /-- Duración en años. -/
  anios : Nat := 0
  deriving DecidableEq, Repr

/-- [LPAAPP 193.2] La inhabilitación solo procede por reincidencia en infracciones graves o muy graves y
dura de uno a tres años. -/
def InhabilitacionProcede (i : Inhabilitacion) : Prop :=
  i.reincidenciaEnGraveOMuyGrave = true ∧ 1 ≤ i.anios ∧ i.anios ≤ 3

instance (i : Inhabilitacion) : Decidable (InhabilitacionProcede i) := by
  unfold InhabilitacionProcede
  infer_instance

example : InhabilitacionProcede { reincidenciaEnGraveOMuyGrave := true, anios := 2 } := by decide
/-- [LPAAPP 193.2] Cuatro años de inhabilitación exceden el máximo. -/
example : ¬ InhabilitacionProcede { reincidenciaEnGraveOMuyGrave := true, anios := 4 } := by decide
/-- [LPAAPP 193.2] Sin reincidencia no hay inhabilitación, por grave que sea la infracción. -/
example : ¬ InhabilitacionProcede { reincidenciaEnGraveOMuyGrave := false, anios := 3 } := by decide

/-- [LPAAPP 193.2] La inhabilitación no pasa de tres años. -/
theorem la_inhabilitacion_no_pasa_de_tres_anios (i : Inhabilitacion) (h : InhabilitacionProcede i) :
    i.anios ≤ 3 := h.2.2

/-- [LPAAPP 193.3] Restitución y reposición de los bienes a su estado anterior, con indemnización de los
daños irreparables y perjuicios, independientemente de la sanción. -/
structure Reposicion where
  /-- Importe de los daños y perjuicios que se indemnizan. -/
  indemnizacion : Centimos := 0
  /-- Multa impuesta por la infracción. -/
  multa : Centimos := 0
  deriving DecidableEq, Repr

/-- [LPAAPP 193.3] Lo que el infractor debe pagar en total: la multa y, además, la indemnización. -/
def CargaTotal (r : Reposicion) : Centimos := r.indemnizacion + r.multa

/-- [LPAAPP 193.3] La indemnización no absorbe la multa: el infractor paga las dos cosas. -/
theorem la_indemnizacion_no_absorbe_la_multa (r : Reposicion) : r.multa ≤ CargaTotal r :=
  Nat.le_add_left r.multa r.indemnizacion

/-- [LPAAPP 193.3] Ni la multa cubre la indemnización: también se paga entera. -/
theorem la_multa_no_cubre_la_indemnizacion (r : Reposicion) : r.indemnizacion ≤ CargaTotal r :=
  Nat.le_add_right r.indemnizacion r.multa

/-- [LPAAPP 194.1] Plazo de prescripción de las infracciones: tres años las muy graves, dos las graves y
seis meses las leves.

Duda: el art. 194.2 remite el cómputo de estos plazos al art. 132 de la Ley 30/1992, que no está entre
las fuentes de este repositorio; se formalizan los plazos y no el cómputo día a día.
Caso: una infracción grave cometida el 1 de marzo prescribe dos años después según el apartado 1, pero
si el cómputo se interrumpe o suspende por el procedimiento sancionador la fecha cambia, y esa regla no
está en el texto de esta ley.
Fuente: [LPAAPP 194.2], texto consolidado del BOE-A-2003-20254. -/
def plazoPrescripcionInfraccion : CalificacionInfraccion → Plazo
  | .leve => Plazo.meses 6
  | .grave => Plazo.anios 2
  | .muyGrave => Plazo.anios 3

/-- [LPAAPP 194.1] Plazo de prescripción de las sanciones: tres años las muy graves, dos las graves y uno
las leves. -/
def plazoPrescripcionSancion : CalificacionInfraccion → Plazo
  | .leve => Plazo.anios 1
  | .grave => Plazo.anios 2
  | .muyGrave => Plazo.anios 3

/-- [LPAAPP 194.1] Las infracciones leves prescriben a los seis meses. -/
example : plazoPrescripcionInfraccion .leve = Plazo.meses 6 := by decide
/-- [LPAAPP 194.1] Las sanciones leves prescriben al año. -/
example : plazoPrescripcionSancion .leve = Plazo.anios 1 := by decide
/-- [LPAAPP 194.1] Las graves prescriben a los dos años, infracción y sanción. -/
theorem las_graves_prescriben_a_la_vez :
    plazoPrescripcionInfraccion .grave = plazoPrescripcionSancion .grave := rfl
/-- [LPAAPP 194.1] Las muy graves, a los tres años. -/
theorem las_muy_graves_prescriben_a_la_vez :
    plazoPrescripcionInfraccion .muyGrave = plazoPrescripcionSancion .muyGrave := rfl

/-- [LPAAPP 194.1] La infracción leve prescribe antes que su propia sanción: seis meses frente a un año.
-/
theorem la_infraccion_leve_prescribe_antes_que_su_sancion (diasPorMes diasPorAnio : Nat)
    (h : 6 * diasPorMes < diasPorAnio) :
    diasDePlazo diasPorMes diasPorAnio (plazoPrescripcionInfraccion .leve) <
      diasDePlazo diasPorMes diasPorAnio (plazoPrescripcionSancion .leve) := by
  show 6 * diasPorMes < 1 * diasPorAnio
  rw [Nat.one_mul]
  exact h

/-- [LPAAPP 194.1] Solo las leves distinguen el plazo de la infracción del de la sanción. -/
theorem solo_las_leves_distinguen_los_plazos (c : CalificacionInfraccion) :
    c = .leve ∨ plazoPrescripcionInfraccion c = plazoPrescripcionSancion c := by
  cases c with
  | leve => exact Or.inl rfl
  | grave => exact Or.inr rfl
  | muyGrave => exact Or.inr rfl

/-- [LPAAPP 195.1] Con un millón y un euro, la sanción va al Consejo de Ministros. -/
example : RequiereConsejoParaSancionar (euros 1000000 + 1) := by decide
/-- [LPAAPP 195.1] Con exactamente un millón, no: el precepto dice «supere». -/
example : ¬ RequiereConsejoParaSancionar (euros 1000000) := by decide

/-- [LPAAPP 195.1] Ámbito de competencia de cada órgano sancionador. -/
inductive OrganoSancionador where
  /-- El Consejo de Ministros. -/
  | consejoDeMinistros
  /-- El Ministro de Hacienda. -/
  | ministroDeHacienda
  /-- El ministro titular del departamento al que están afectados los bienes. -/
  | ministroDelDepartamento
  /-- El presidente o director del organismo público titular o al que están adscritos. -/
  | presidenteDelOrganismo
  deriving DecidableEq, Repr

/-- [LPAAPP 195.1] [LPAAPP 195.2] [LPAAPP 195.3] Los datos que deciden qué órgano impone la sanción. -/
structure Sancion where
  /-- Importe de la sanción pecuniaria. -/
  importe : Centimos := 0
  /-- Es una de las infracciones de los párrafos g), h) e i) del apartado 2 del art. 192 o del párrafo e)
  del apartado 3. -/
  esDeLasDel1922g_h_i_o1923e : Bool := false
  /-- Los bienes o derechos son de la Administración General del Estado. -/
  bienesDeLaAdministracionGeneralDelEstado : Bool := true
  /-- Los bienes están afectados a un departamento ministerial; si no, están adscritos a un organismo. -/
  afectadosADepartamentoMinisterial : Bool := true
  deriving Repr

/-- [LPAAPP 195.1] [LPAAPP 195.2] [LPAAPP 195.3] El órgano que impone la sanción: el Consejo de Ministros
si supera el millón de euros; el Ministro de Hacienda para las infracciones tasadas sobre bienes de la
Administración General del Estado; en los demás casos, el ministro del departamento o el presidente o
director del organismo titular o al que están adscritos los bienes. -/
def organoSancionador (s : Sancion) : OrganoSancionador :=
  if umbralConsejoSancionador < s.importe then .consejoDeMinistros
  else if s.esDeLasDel1922g_h_i_o1923e && s.bienesDeLaAdministracionGeneralDelEstado then
    .ministroDeHacienda
  else if s.afectadosADepartamentoMinisterial then .ministroDelDepartamento
  else .presidenteDelOrganismo

/-- [LPAAPP 195.1] Superado el millón de euros, la impone el Consejo de Ministros. -/
theorem el_consejo_sanciona_lo_que_supera_el_millon (s : Sancion)
    (h : RequiereConsejoParaSancionar s.importe) : organoSancionador s = .consejoDeMinistros := by
  unfold organoSancionador
  by_cases hc : umbralConsejoSancionador < s.importe
  · simp [hc]
  · exact absurd h hc

/-- [LPAAPP 195.1] Una multa de dos millones de euros la impone el Consejo de Ministros. -/
example : organoSancionador { importe := euros 2000000 } = .consejoDeMinistros := by decide
/-- [LPAAPP 195.2] Las infracciones tasadas sobre bienes de la Administración General del Estado las
impone el Ministro de Hacienda. -/
example :
    organoSancionador { importe := euros 500000, esDeLasDel1922g_h_i_o1923e := true } =
      .ministroDeHacienda := by
  decide
/-- [LPAAPP 195.3] Las demás sobre bienes afectados a un departamento, el ministro titular. -/
example : organoSancionador { importe := euros 500000 } = .ministroDelDepartamento := by decide
/-- [LPAAPP 195.3] Y si los bienes están adscritos a un organismo, su presidente o director. -/
example :
    organoSancionador { importe := euros 500000, afectadosADepartamentoMinisterial := false } =
      .presidenteDelOrganismo := by
  decide

/-- [LPAAPP 193.1] [LPAAPP 195.1] Ni las infracciones leves ni las graves pueden llegar al Consejo de
Ministros: su multa máxima no supera el millón de euros, que es el umbral del art. 195.1. -/
theorem las_multas_leves_y_graves_no_llegan_al_consejo (c : CalificacionInfraccion)
    (hc : c ≠ .muyGrave) (importe : Centimos) (h : importe ≤ multaMaxima c) :
    ¬ RequiereConsejoParaSancionar importe := by
  cases c with
  | muyGrave => exact absurd rfl hc
  | leve =>
    exact Nat.not_lt.mpr (Nat.le_trans h (by decide : multaMaxima .leve ≤ umbralConsejoSancionador))
  | grave =>
    exact Nat.not_lt.mpr (Nat.le_trans h (by decide : multaMaxima .grave ≤ umbralConsejoSancionador))

/-- [LPAAPP 195.1] Solo la sanción de una infracción muy grave, y no todas —porque la multa máxima es de
diez millones y el umbral de uno—, se decide en el Consejo de Ministros. -/
theorem solo_la_muy_grave_puede_llegar_al_consejo :
    RequiereConsejoParaSancionar (euros 5000000) ∧ ¬ RequiereConsejoParaSancionar (multaMaxima .grave) :=
  ⟨by decide, by decide⟩

/-! ## Propuestas para el núcleo

`diasDePlazo` y `ExcedePlazoConProrroga` (con su instancia `Decidable`) son vocabulario de plazos que
comparten todas las normas que fijan máximos «incluidas las prórrogas»: esta ley en los arts. 92.3 y
93.3, y la Ley 47/2003 (General Presupuestaria) en los gastos plurianuales. `LeyEspanola/Nucleo/Tiempo.lean`
ya tiene `Plazo` y `UnidadTiempo`; allí encajarían, junto a una nota de que la equivalencia en días es
parámetro y no constante.

`Nif` y `AcumulacionDeDeudasPermitida` se definen aquí porque solo los usa el art. 30.5; si otro módulo
necesita identificar obligados tributarios, deberían pasar a `Nucleo/`.
-/

end LeyEspanola.Presupuestaria.PatrimonioAAPP
