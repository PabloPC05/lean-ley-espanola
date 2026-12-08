import LeyEspanola.IRPF.Tipos

/-!
# IRPF: rendimientos de actividades económicas (arts. 16 y 27 a 32 y DT 32.ª)

Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas (LIRPF),
texto consolidado de `fuentes/es/BOE-A-2006-20764.md` (BOE-A-2006-20764, última actualización
25/11/2026). Las remisiones reglamentarias se verifican en `fuentes/es/BOE-A-2007-6820.md`
(Real Decreto 439/2007, Reglamento del IRPF: RIRPF).

Se formaliza:
* los métodos de determinación de la base imponible: la estimación directa como método general, la
  estimación directa con sus dos modalidades (normal y simplificada), la estimación objetiva y la
  estimación indirecta, con el criterio preferente de los signos, índices o módulos en la indirecta
  de quien renunció a la objetiva ([LIRPF 16.1], [LIRPF 16.2], [LIRPF 16.3]);
* el concepto de rendimiento íntegro de actividad económica: procedencia del trabajo personal, del
  capital o de ambos, ordenación por cuenta propia de medios de producción o de recursos humanos y
  finalidad de intervenir en la producción o distribución de bienes o servicios, con la enumeración
  del párrafo segundo y la regla del socio de actividades de la sección 2.ª de las Tarifas del IAE
  ([LIRPF 27.1]);
* el arrendamiento de inmuebles como actividad económica cuando se emplea al menos una persona con
  contrato laboral y a jornada completa ([LIRPF 27.2]);
* las reglas generales de cálculo: remisión a las normas del Impuesto sobre Sociedades con la cifra
  de negocios del conjunto de actividades, exclusión de las ganancias y pérdidas patrimoniales de
  los elementos afectos, la afectación y desafectación como no alteración patrimonial con la regla
  de los tres años y el valor normal de mercado en las cesiones gratuitas o notoriamente inferiores
  ([LIRPF 28.1], [LIRPF 28.2], [LIRPF 28.3], [LIRPF 28.4]);
* los elementos patrimoniales afectos: los bienes de las letras a), b) y c), la exclusión del
  esparcimiento, del uso particular y de los activos financieros, la afectación parcial limitada a
  la parte utilizada con la indivisibilidad y el uso privado accesorio, y la titularidad común a
  ambos cónyuges ([LIRPF 29.1], [LIRPF 29.2], [LIRPF 29.3]);
* la estimación directa: el umbral de 600.000 € de cifra de negocios, la renuncia y el retorno a la
  modalidad normal durante tres años y los gastos deducibles especiales del apartado 2: mutualidades
  alternativas al RETA con el tope de la cuota máxima por contingencias comunes, retribuciones y
  cesiones del cónyuge y los hijos menores, provisiones y gastos de difícil justificación (5 % con
  tope de 2.000 €), primas de seguro de enfermedad (500 € y 1.500 € con discapacidad), suministros
  de la vivienda parcialmente afecta (30 % sobre la proporción de metros cuadrados) y gastos de
  manutención pagados con medios electrónicos ([LIRPF 30.1], [LIRPF 30.2]);
* la estimación objetiva: renuncia, aplicación conjunta con el IVA y el IGIC, causas de exclusión
  (estimación directa por alguna actividad, volumen de rendimientos íntegros, operaciones con
  obligación de factura, compras y actividades fuera del ámbito), el cómputo de las operaciones del
  grupo familiar con dirección común, la elevación al año y los módulos como base del cálculo
  ([LIRPF 31.1], [LIRPF 31.2]);
* los límites de la DT 32.ª para los ejercicios 2016 a 2027: 250.000 y 125.000 € en lugar de
  150.000 y 75.000 €, y 250.000 € en lugar de 150.000 € en compras, con la selección del ejercicio
  ([LIRPF DT32]);
* las reducciones: el 30 % por rendimientos irregulares con base máxima de 300.000 €, la reducción
  de 2.000 € con los adicionales de 6.498 €, 3.500 € y 7.750 € y los requisitos del número 2.º, la
  reducción de 1.620 € del número 3.º con su límite conjunto de 3.700 € y el saldo no negativo, y
  la reducción del 20 % por inicio de actividad con base máxima de 100.000 €, su ventana de dos
  períodos y su exclusión ([LIRPF 32.1], [LIRPF 32.2], [LIRPF 32.3]).

No formalizado:
- [LIRPF 16.3] no formalizado en su remisión: la estimación indirecta se aplica «de conformidad con
  lo dispuesto en la Ley 58/2003, General Tributaria», cuyos supuestos (art. 53 LGT) la LIRPF no
  reproduce; se recibe como parámetro (`procedeIndirecta`). Se formaliza el criterio preferente de
  los módulos del párrafo segundo.
- [LIRPF 30.2.4ª] no formalizado en la lista de provisiones deducibles: la ley remite al reglamento
  «reglas especiales para la cuantificación de determinados gastos deducibles», y el RIRPF solo fija
  el porcentaje del 5 % y el tope de 2.000 €; el resto de provisiones deducibles es un parámetro.
- [LIRPF 31.1.4ª] no formalizado en la fijación de módulos: el ámbito de aplicación se determina
  reglamentariamente «por la naturaleza de las actividades y cultivos» y por módulos objetivos
  (volumen de operaciones, número de trabajadores, compras, superficie, activos fijos), que la ley
  no cuantifica; se formaliza que el rendimiento se calcula por módulos y no por el rendimiento real.
- [LIRPF 31.2.1ª] no formalizado en la determinación de los signos, índices o módulos: los fija el
  Ministro de Economía y Hacienda y son parámetros del módulo `rendimientoObjetiva`.

Simplificaciones:
* Los importes van en céntimos y las operaciones porcentuales truncan, como en
  `LeyEspanola.IRPF.Tipos`.
  Caso: el 30 % de 33.333 céntimos da 9.999 céntimos por truncamiento frente a 10.000 por redondeo
  simétrico; ningún umbral del texto cambia por esa diferencia de un céntimo.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); LIRPF arts. 30 y 32 (BOE-A-2006-20764), que no fijan regla de redondeo.
* El período de generación de los rendimientos del art. 32.1 se computa en meses: 24 meses para los
  «dos años» del texto.
  Caso: un rendimiento generado en 25 meses se reduce; uno generado en 24 meses exactos, no, porque
  el texto exige un período «superior a dos años».
  Fuente: LIRPF art. 32.1 (BOE-A-2006-20764): «con un período de generación superior a dos años».
* La elevación al año del volumen de ingresos del art. 31.1.3.ª.b) se calcula por extrapolación
  lineal de los días de ejercicio, con año de 365 días, porque el texto no fija la fórmula.
  Caso: 40.000 € de ingresos en 6 meses (180 días) se elevan a 81.111,11 € (40.000 × 365 / 180) y
  superan los 75.000 € de facturación con empresarios, mientras que los 40.000 € sin elevar no los
  superan.
  Fuente: LIRPF art. 31.1.3.ª.b) (BOE-A-2006-20764): «Cuando en el año inmediato anterior se hubiese
  iniciado una actividad, el volumen de ingresos se elevará al año», sin más precisiones.
* El carácter «notoriamente inferior» al valor de mercado del art. 28.4 y la cualificación
  «notoriamente irregular en el tiempo» del art. 32.1 se reciben como parámetros (`Bool`), porque el
  texto no los cuantifica.
  Caso: una cesión de un local por 300 € mensuales cuando el mercado son 1.200 € solo computa por
  1.200 € si el contribuyente marca el parámetro de «notoriamente inferior»; la diferencia no la
  decide la aritmética.
  Fuente: LIRPF arts. 28.4 y 32.1 (BOE-A-2006-20764), que usan «notoriamente» sin umbral.

Interpretaciones:
* El art. 16.3 remite los supuestos de la estimación indirecta a la Ley 58/2003. La LIRPF no
  enumera esos supuestos y el módulo no los inventa: `procedeIndirecta` recibe el juicio de que
  concurre el supuesto legal.
  Caso: una contabilidad con anomalías que la Administración considera sustanciales no pasa a
  estimación indirecta por decisión de este módulo, sino por el juicio del art. 53 LGT que se
  introduce como dato.
  Fuente: LIRPF art. 16.3 y Ley 58/2003, de 17 de diciembre, General Tributaria, art. 53.
* El art. 27.1, párrafo segundo, enumera actividades con las palabras «En particular»: la
  enumeración no añade ni quita requisitos, solo ejemplifica la regla del párrafo primero. Por eso
  la clase de actividad no interviene en la calificación (`clase_no_altera_calificacion`).
  Caso: un abogado por cuenta ajena percibe rendimientos del trabajo aunque su clase sea «profesión
  liberal»; un abogado por cuenta propia, rendimientos de actividad económica.
  Fuente: LIRPF art. 27.1 (BOE-A-2006-20764): «En particular, tienen esta consideración los
  rendimientos de las actividades extractivas ... y el ejercicio de profesiones liberales,
  artísticas y deportivas».
* El art. 28.1 remite a las normas del Impuesto sobre Sociedades y añade las reglas especiales de
  los arts. 28, 30 y 31 «para la estimación directa» y «para la estimación objetiva». Se entiende
  que las reglas generales del art. 28 alcanzan también a la estimación indirecta, que no tiene
  reglas propias de cuantificación en la LIRPF.
  Caso: en una estimación indirecta las ganancias de los elementos afectos siguen cuantificándose
  fuera del rendimiento de la actividad, porque el art. 28.2 no distingue por método.
  Fuente: LIRPF art. 28.1 y 28.2 (BOE-A-2006-20764); art. 16.3 para la remisión a la LGT.
* El art. 31.1.5.ª obliga a determinar el rendimiento «por el método de estimación directa durante
  los tres años siguientes» a la renuncia o exclusión de la objetiva, sin decir la modalidad; el
  RIRPF la concreta en la simplificada (art. 34.3). El módulo formaliza la obligación de estimación
  directa y deja la modalidad a la regla del art. 30.1, que depende de la cifra de negocios.
  Caso: quien renuncia a los módulos con 700.000 € de cifra de negocios pasa a la modalidad normal,
  porque no alcanza el umbral del art. 30.1.
  Fuente: LIRPF art. 31.1.5.ª (BOE-A-2006-20764) y RIRPF art. 34.3 (BOE-A-2007-6820).

Fricción:
* Los límites del art. 31.1.3.ª.b).a´) y c) del texto consolidado de la LIRPF son 150.000, 75.000 y
  150.000 euros, pero la DT 32.ª los fija en 250.000, 125.000 y 250.000 para los ejercicios 2016 a
  2027. El RIRPF, en su art. 32.2, sigue redactado con las cifras legales sin actualizar. El módulo
  aplica la disposición transitoria, que es norma legal posterior y especial.
  Caso: en 2026 un contribuyente con 200.000 € de rendimientos íntegros no agrícolas no está
  excluido de los módulos (200.000 ≤ 250.000), mientras que con el texto del art. 31 sin la DT 32.ª
  sí lo estaría (200.000 > 150.000).
  Fuente: LIRPF art. 31.1.3.ª y DT 32.ª (BOE-A-2006-20764, última actualización 25/11/2026, que
  recoge la modificación del art. 2.3 del Real Decreto-ley 43/2026, de 24 de noviembre) y RIRPF
  art. 32.2 (BOE-A-2007-6820).
* El art. 30.1 limita la modalidad simplificada por la cifra de negocios «del conjunto de
  actividades desarrolladas por el contribuyente», mientras que el art. 31.1.3.ª.b) extiende el
  cómputo de los rendimientos íntegros al cónyuge, descendientes, ascendientes y entidades en
  atribución cuando las actividades son idénticas o similares y hay dirección común. La asimetría
  es del texto: en la simplificada no se computa la cifra de negocios de la familia.
  Caso: dos cónyuges con 400.000 € cada uno en la misma actividad y dirección común: ninguno supera
  los 600.000 € del art. 30.1 y ambos pueden usar la simplificada, aunque para la objetiva sus
  operaciones se sumarían.
  Fuente: LIRPF arts. 30.1 y 31.1.3.ª.b) (BOE-A-2006-20764).

Duda:
* El art. 32.2.1.º dice que, cuando se cumplen los requisitos del número 2.º, se reduce el
  rendimiento neto en 2.000 € y que «Adicionalmente» se minora en las cuantías de las letras a) y
  b). El texto no aclara si esas dos letras se acumulan cuando concurren sus supuestos; el criterio
  `acumulaAdicionales32_2` recoge la bifurcación.
  Caso: persona con discapacidad del 33 % y rendimiento neto de 10.000 €: acumulando, 2.000 + 6.498
  + 3.500 = 11.998 €, que se corta en 10.000 € por el número 4.º; sin acumular, 2.000 + 6.498 =
  8.498 €.
  Fuente: LIRPF art. 32.2.1.º (BOE-A-2006-20764): «Adicionalmente, el rendimiento neto de estas
  actividades económicas se minorará en las siguientes cuantías: a) ... b) ...».
-/

namespace LeyEspanola.IRPF.ActividadesEconomicas

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 30.2.5.ª.c): la ley exige gastos «incurridos en el desarrollo de la actividad económica»
  y remite a «los límites cuantitativos establecidos reglamentariamente para las dietas y
  asignaciones para gastos normales de manutención de los trabajadores», que el RIRPF fija para los
  desplazamientos a municipio distinto del de trabajo y residencia. `false` = solo se toman los
  límites cuantitativos, sin exigir desplazamiento (lectura adoptada, porque la letra remite a los
  límites y no al supuesto); `true` = se exige además el desplazamiento.
  Caso: una comida de 20 € pagada con tarjeta en el restaurante de al lado del despacho, sin
  desplazamiento: con `false` se deduce dentro del límite diario; con `true` no se deduce nada.
  Fuente: LIRPF art. 30.2.5.ª.c) y RIRPF art. 9.3 (BOE-A-2006-20764 y BOE-A-2007-6820). -/
  manutencionExigeDesplazamiento : Bool := false
  /-- Art. 30.2.2.ª: las retribuciones del cónyuge o los hijos menores se deducen «siempre que no
  sean superiores a las de mercado». `true` = si las superan, se deduce hasta el valor de mercado
  (lectura adoptada); `false` = si las superan, no se deduce nada.
  Caso: retribución estipulada de 30.000 € y de mercado de 24.000 €: con `true` se deducen 24.000 €;
  con `false`, 0 €.
  Fuente: LIRPF art. 30.2.2.ª (BOE-A-2006-20764): «se deducirán ... las retribuciones estipuladas con
  cada uno de ellos, siempre que no sean superiores a las de mercado». -/
  retribucionFamiliarSeLimitaAlValorDeMercado : Bool := true
  /-- Art. 27.2: el arrendamiento es actividad económica cuando «para la ordenación de esta se
  utilice, al menos, una persona empleada con contrato laboral y a jornada completa». `true` = la
  persona se computa para la actividad en su conjunto (lectura adoptada); `false` = se exige una
  persona por cada inmueble arrendado.
  Caso: cinco pisos alquilados con una empleada a jornada completa: con `true` hay actividad
  económica; con `false`, no.
  Fuente: LIRPF art. 27.2 (BOE-A-2006-20764): «se entenderá que el arrendamiento de inmuebles se
  realiza como actividad económica, únicamente cuando para la ordenación de esta se utilice, al
  menos, una persona empleada». -/
  personaEmpleadaArrendamientoPorActividad : Bool := true
  /-- Art. 27.2: la persona empleada puede ser un familiar del arrendador. `true` = sí, si hay
  contrato laboral y jornada completa (lectura adoptada, porque el precepto no excluye a nadie);
  `false` = solo se computan personas ajenas a la familia.
  Caso: arrendador que contrata a su hijo con contrato laboral y jornada completa: con `true` el
  arrendamiento es actividad económica; con `false`, no.
  Fuente: LIRPF art. 27.2 (BOE-A-2006-20764), que exige «contrato laboral y a jornada completa» sin
  excluir a los familiares. -/
  personaEmpleadaArrendamientoPuedeSerFamiliar : Bool := true
  /-- Art. 32.2.1.º: ¿se acumulan las letras a) y b) cuando concurren sus supuestos? `true` = sí
  (lectura adoptada, por el «Adicionalmente ... se minorará en las siguientes cuantías»); `false` =
  solo se aplica la de mayor importe.
  Caso: persona con discapacidad del 33 % y rendimiento neto de 10.000 €: con `true`, 2.000 + 6.498 +
  3.500 = 11.998 €, cortados en 10.000 €; con `false`, 2.000 + 6.498 = 8.498 €.
  Fuente: LIRPF art. 32.2.1.º (BOE-A-2006-20764): «Adicionalmente, el rendimiento neto de estas
  actividades económicas se minorará en las siguientes cuantías: a) ... b) ...». -/
  acumulaAdicionales32_2 : Bool := true

/-! ## Utilidades de cálculo -/

/-- Importe en euros y céntimos: `eurosC 19747 50 = 19.747,50 €` (1.974.750 céntimos). -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Aplica un coeficiente en milésimas (`1,14 = 1140`, `0,405 = 405`) a una base en céntimos. Se usa
donde el texto fija un multiplicador decimal y no un porcentaje. -/
def aplicarMilesimas (base : Centimos) (milesimas : Nat) : Centimos :=
  (base * milesimas) / 1000

/-- Mínimo de dos importes, en la forma que usa este módulo. -/
theorem minCentimos_le_izq (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · exact Nat.le_of_not_le ‹¬a ≤ b›

theorem minCentimos_le_der (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

theorem minCentimos_conmutativo (a b : Centimos) : minCentimos a b = minCentimos b a := by
  unfold minCentimos
  split <;> split
  · exact Nat.le_antisymm ‹a ≤ b› ‹b ≤ a›
  · rfl
  · rfl
  · exact absurd (Nat.le_of_not_le ‹¬a ≤ b›) ‹¬b ≤ a›

theorem aplicarMilesimas_mono (base : Centimos) {m n : Nat} (h : m ≤ n) :
    aplicarMilesimas base m ≤ aplicarMilesimas base n :=
  Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- `aplicarPorcentaje` es monótona en el tipo: a mayor porcentaje, mayor resultado. -/
theorem aplicarPorcentaje_mono (base : Centimos) {p q : Nat} (h : p ≤ q) :
    aplicarPorcentaje base p ≤ aplicarPorcentaje base q :=
  Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- `aplicarPorcentaje` es monótona en la base. -/
theorem aplicarPorcentaje_monoBase {a b : Centimos} (p : Nat) (h : a ≤ b) :
    aplicarPorcentaje a p ≤ aplicarPorcentaje b p :=
  Nat.div_le_div_right (Nat.mul_le_mul_right p h)

example : eurosC 19747 50 = 1974750 := by decide
example : eurosC 14047 50 = 1404750 := by decide
example : aplicarMilesimas (euros 1000) 1140 = euros 1140 := by decide
example : aplicarMilesimas (euros 1000) 405 = euros 405 := by decide
example : minCentimos (euros 500) (euros 800) = euros 500 := by decide
example : minCentimos (euros 800) (euros 500) = euros 500 := by decide

/-! ## Art. 16. Métodos de determinación de la base imponible -/

/-- [LIRPF 16.2] Métodos de determinación de los rendimientos de actividades económicas: estimación
directa (con dos modalidades, [LIRPF 16.2.a)), estimación objetiva ([LIRPF 16.2.b)) y estimación
indirecta ([LIRPF 16.3]), esta última en los términos de la Ley General Tributaria. -/
inductive MetodoDeterminacion where
  /-- [LIRPF 16.2.a)] Modalidad normal de la estimación directa. -/
  | estimacionDirectaNormal
  /-- [LIRPF 16.2.a)] Modalidad simplificada de la estimación directa. -/
  | estimacionDirectaSimplificada
  /-- [LIRPF 16.2.b)] Estimación objetiva de rendimientos para determinadas actividades. -/
  | estimacionObjetiva
  /-- [LIRPF 16.3] Estimación indirecta, conforme a la Ley 58/2003. -/
  | estimacionIndirecta
  deriving Repr, DecidableEq

/-- [LIRPF 16.2.a)] La estimación directa admite dos modalidades, la normal y la simplificada. -/
def MetodoDeterminacion.esEstimacionDirecta : MetodoDeterminacion → Bool
  | .estimacionDirectaNormal => true
  | .estimacionDirectaSimplificada => true
  | _ => false

/-- [LIRPF 16.1] y [LIRPF 16.2.a)] La estimación directa es el método general de determinación de
la base imponible y de los rendimientos de actividades económicas. -/
def MetodoDeterminacion.esMetodoGeneral (m : MetodoDeterminacion) : Bool :=
  m.esEstimacionDirecta

/-- [LIRPF 16.2] Métodos admisibles para determinar los rendimientos de actividades económicas, que
se llevan a cabo «en los términos previstos en el artículo 28». -/
def metodosAdmisibles : List MetodoDeterminacion :=
  [.estimacionDirectaNormal, .estimacionDirectaSimplificada, .estimacionObjetiva,
    .estimacionIndirecta]

/-- Es método general del art. 16.1. -/
def EsMetodoGeneral (m : MetodoDeterminacion) : Prop := m.esMetodoGeneral = true

instance (m : MetodoDeterminacion) : Decidable (EsMetodoGeneral m) := by
  unfold EsMetodoGeneral
  infer_instance

example : MetodoDeterminacion.estimacionDirectaSimplificada.esEstimacionDirecta = true := by
  decide
example : MetodoDeterminacion.estimacionObjetiva.esEstimacionDirecta = false := by decide
example : EsMetodoGeneral .estimacionDirectaNormal := by decide
example : ¬ EsMetodoGeneral .estimacionIndirecta := by decide

/-- [LIRPF 16.2] Todo método enumerado en el precepto figura en la lista de métodos admisibles. -/
theorem metodo_admisible (m : MetodoDeterminacion) : metodosAdmisibles.contains m = true := by
  cases m <;> rfl

/-- [LIRPF 16.2.a)] El método general es exactamente la estimación directa. -/
theorem metodoGeneral_iff (m : MetodoDeterminacion) :
    m.esMetodoGeneral = true ↔ m.esEstimacionDirecta = true := Iff.rfl

/-- [LIRPF 16.3] En la estimación indirecta de rendimientos de actividades económicas se atiende
preferentemente a los signos, índices o módulos de la estimación objetiva cuando el contribuyente
había renunciado a ese método. -/
def usaModulosEnIndirecta (renuncioAEstimacionObjetiva : Bool) : Bool :=
  renuncioAEstimacionObjetiva

/-- [LIRPF 16.3] ¿Procede la estimación indirecta? La LIRPF remite a la Ley 58/2003, General
Tributaria (art. 53), cuyos supuestos no reproduce: se reciben como dato. -/
def procedeIndirecta (concurreSupuestoLeyGeneralTributaria : Bool) : Bool :=
  concurreSupuestoLeyGeneralTributaria

example : usaModulosEnIndirecta true = true := by decide
example : usaModulosEnIndirecta false = false := by decide
example : procedeIndirecta true = true := by decide

/-- [LIRPF 16.3] Los módulos son criterio preferente precisamente en el caso de la renuncia. -/
theorem modulos_iff_renuncia (b : Bool) : usaModulosEnIndirecta b = true ↔ b = true := Iff.rfl

/-! ## Art. 27. Concepto de rendimientos de actividades económicas -/

/-- [LIRPF 27.1] Clases de actividad enumeradas en el párrafo segundo del precepto. -/
inductive ClaseActividad where
  /-- Actividades extractivas. -/
  | extractiva
  /-- Actividades de fabricación. -/
  | fabricacion
  /-- Actividades de comercio. -/
  | comercio
  /-- Prestación de servicios. -/
  | prestacionDeServicios
  /-- Artesanía. -/
  | artesania
  /-- Actividades agrícolas. -/
  | agricola
  /-- Actividades forestales. -/
  | forestal
  /-- Actividades ganaderas. -/
  | ganadera
  /-- Actividades pesqueras. -/
  | pesquera
  /-- Actividades de construcción. -/
  | construccion
  /-- Actividades mineras. -/
  | minera
  /-- Ejercicio de profesiones liberales. -/
  | profesionLiberal
  /-- Ejercicio de profesiones artísticas. -/
  | artistica
  /-- Ejercicio de profesiones deportivas. -/
  | deportiva
  /-- Cualquier otra actividad no enumerada. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIRPF 27.1] Datos del supuesto de hecho: de qué factores procede el rendimiento, si hay
ordenación por cuenta propia de medios de producción o de recursos humanos y si concurre la
finalidad de intervenir en la producción o distribución de bienes o servicios. -/
structure SupuestoActividad where
  /-- El rendimiento procede del trabajo personal. -/
  trabajoPersonal : Bool := false
  /-- El rendimiento procede del capital. -/
  capital : Bool := false
  /-- Ordenación por cuenta propia de medios de producción. -/
  ordenacionMediosProduccion : Bool := false
  /-- Ordenación por cuenta propia de recursos humanos. -/
  ordenacionRecursosHumanos : Bool := false
  /-- Finalidad de intervenir en la producción o distribución de bienes o servicios. -/
  finalidadProductivaODistributiva : Bool := false
  /-- [LIRPF 27.1] Clase de actividad del párrafo segundo. -/
  clase : ClaseActividad := .otra
  deriving Repr, DecidableEq

/-- [LIRPF 27.1] Calificación como rendimiento íntegro de actividad económica: procede del trabajo
personal y del capital conjuntamente o de uno solo de estos factores, supone la ordenación por
cuenta propia de medios de producción y de recursos humanos o de uno de ambos, y tiene la finalidad
de intervenir en la producción o distribución de bienes o servicios. -/
def esActividadEconomica (s : SupuestoActividad) : Bool :=
  (s.trabajoPersonal || s.capital) &&
  (s.ordenacionMediosProduccion || s.ordenacionRecursosHumanos) &&
  s.finalidadProductivaODistributiva

/-- [LIRPF 27.1] La enumeración del párrafo segundo es enunciativa («En particular»): la clase de
actividad no altera la calificación, que depende de los requisitos del párrafo primero. -/
theorem clase_no_altera_calificacion (s : SupuestoActividad) (c : ClaseActividad) :
    esActividadEconomica { s with clase := c } = esActividadEconomica s := rfl

/-- [LIRPF 27.1] Sin ordenación por cuenta propia no hay rendimiento de actividad económica. -/
theorem sin_ordenacion_no_es_actividad (s : SupuestoActividad)
    (h1 : s.ordenacionMediosProduccion = false) (h2 : s.ordenacionRecursosHumanos = false) :
    esActividadEconomica s = false := by
  simp [esActividadEconomica, h1, h2]

example :
    esActividadEconomica
      { trabajoPersonal := true, ordenacionRecursosHumanos := true,
        finalidadProductivaODistributiva := true } = true := by decide
example :
    esActividadEconomica
      { trabajoPersonal := true, capital := true, ordenacionMediosProduccion := true,
        finalidadProductivaODistributiva := true, clase := .comercio } = true := by decide
example :
    esActividadEconomica
      { trabajoPersonal := true, clase := .profesionLiberal } = false := by decide
example :
    esActividadEconomica
      { capital := true, ordenacionMediosProduccion := true } = false := by decide

/-- [LIRPF 27.1] Párrafo tercero: rendimientos obtenidos del contribuyente procedentes de una
entidad en cuyo capital participe, derivados de actividades incluidas en la sección 2.ª de las
Tarifas del IAE (Real Decreto Legislativo 1175/1990). -/
structure RendimientoDeSocio where
  /-- La actividad de la entidad está en la sección 2.ª de las Tarifas del IAE. -/
  actividadSeccion2Tarifas : Bool := true
  /-- El contribuyente está en el régimen especial de trabajadores por cuenta propia o autónomos. -/
  regimenEspecialRETA : Bool := false
  /-- Mutualidad de previsión social que actúa como alternativa al RETA (DA 15.ª Ley 30/1995). -/
  mutualidadAlternativaDA15Ley30_1995 : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 27.1] Los rendimientos del socio de una entidad con actividades de la sección 2.ª de las
Tarifas del IAE son de actividad económica solo si el contribuyente está en el RETA o en una
mutualidad alternativa (DA 15.ª de la Ley 30/1995). -/
def socioTieneActividadEconomica (r : RendimientoDeSocio) : Bool :=
  !r.actividadSeccion2Tarifas || r.regimenEspecialRETA || r.mutualidadAlternativaDA15Ley30_1995

example :
    socioTieneActividadEconomica { regimenEspecialRETA := true } = true := by decide
example : socioTieneActividadEconomica {} = false := by decide
example :
    socioTieneActividadEconomica { mutualidadAlternativaDA15Ley30_1995 := true } = true := by decide
example :
    socioTieneActividadEconomica { actividadSeccion2Tarifas := false } = true := by decide

/-- [LIRPF 27.1] Fuera de la sección 2.ª de las Tarifas del IAE no se exige integración en el RETA
ni en mutualidad alternativa. -/
theorem socio_fuera_seccion2 (r : RendimientoDeSocio)
    (h : r.actividadSeccion2Tarifas = false) : socioTieneActividadEconomica r = true := by
  unfold socioTieneActividadEconomica
  rw [h]
  rfl

/-- [LIRPF 27.1] El socio de la sección 2.ª sin RETA ni mutualidad alternativa no obtiene
rendimientos de actividad económica. -/
theorem socio_sin_cobertura (r : RendimientoDeSocio) (h1 : r.actividadSeccion2Tarifas = true)
    (h2 : r.regimenEspecialRETA = false) (h3 : r.mutualidadAlternativaDA15Ley30_1995 = false) :
    socioTieneActividadEconomica r = false := by
  unfold socioTieneActividadEconomica
  rw [h1, h2, h3]
  rfl

/-- [LIRPF 27.2] Datos del arrendamiento de inmuebles. -/
structure Arrendamiento where
  /-- Personas empleadas con contrato laboral y a jornada completa para la ordenación. -/
  personasEmpleadasJornadaCompleta : Nat := 0
  /-- Las personas empleadas son el cónyuge o hijos del arrendador. -/
  empleadoFamiliar : Bool := false
  /-- Inmuebles arrendados. -/
  inmuebles : Nat := 1
  deriving Repr, DecidableEq

/-- [LIRPF 27.2] Personas empleadas que se computan, según el criterio sobre los familiares. -/
def personasComputables (c : Criterios) (a : Arrendamiento) : Nat :=
  if a.empleadoFamiliar then
    if c.personaEmpleadaArrendamientoPuedeSerFamiliar then a.personasEmpleadasJornadaCompleta else 0
  else a.personasEmpleadasJornadaCompleta

/-- [LIRPF 27.2] El arrendamiento de inmuebles es actividad económica «únicamente cuando» para su
ordenación se utilice al menos una persona empleada con contrato laboral y a jornada completa. -/
def esActividadEconomicaArrendamiento (c : Criterios) (a : Arrendamiento) : Bool :=
  if c.personaEmpleadaArrendamientoPorActividad then
    decide (1 ≤ personasComputables c a)
  else decide (1 ≤ personasComputables c a ∧ a.inmuebles ≤ personasComputables c a)

example :
    esActividadEconomicaArrendamiento {} { personasEmpleadasJornadaCompleta := 1 } = true := by
  decide
example : esActividadEconomicaArrendamiento {} {} = false := by decide
example :
    esActividadEconomicaArrendamiento {} { personasEmpleadasJornadaCompleta := 1, inmuebles := 5 } =
      true := by
  decide
example : esActividadEconomicaArrendamiento { personaEmpleadaArrendamientoPorActividad := false }
    { personasEmpleadasJornadaCompleta := 1, inmuebles := 5 } = false := by decide
example : esActividadEconomicaArrendamiento {}
    { personasEmpleadasJornadaCompleta := 1, empleadoFamiliar := true } = true := by decide
example : esActividadEconomicaArrendamiento
    { personaEmpleadaArrendamientoPuedeSerFamiliar := false }
    { personasEmpleadasJornadaCompleta := 1, empleadoFamiliar := true } = false := by decide

/-- [LIRPF 27.2] Sin persona empleada con contrato laboral y jornada completa no hay actividad
económica de arrendamiento. -/
theorem arrendamiento_sin_empleado (c : Criterios) (a : Arrendamiento)
    (h : personasComputables c a = 0) : esActividadEconomicaArrendamiento c a = false := by
  unfold esActividadEconomicaArrendamiento
  rw [h]
  split
  · rfl
  · exact decide_eq_false (fun hc => Nat.not_succ_le_zero 0 hc.1)

/-- [LIRPF 27.2] Con una persona empleada a jornada completa y el criterio de la actividad en su
conjunto, el arrendamiento es actividad económica. -/
theorem arrendamiento_con_empleado (c : Criterios) (a : Arrendamiento)
    (hc : c.personaEmpleadaArrendamientoPorActividad = true)
    (h : 1 ≤ personasComputables c a) : esActividadEconomicaArrendamiento c a = true := by
  unfold esActividadEconomicaArrendamiento
  rw [ite_eq_left hc]
  exact decide_eq_true h

/-! ## Art. 28. Reglas generales de cálculo del rendimiento neto -/

/-- [LIRPF 28.1] Bloques de reglas que se aplican junto a las del Impuesto sobre Sociedades. -/
inductive BloqueReglas where
  /-- Reglas generales de este artículo. -/
  | generalesArt28
  /-- Reglas especiales de la estimación directa. -/
  | especialesArt30
  /-- Reglas especiales de la estimación objetiva. -/
  | especialesArt31
  deriving Repr, DecidableEq

/-- [LIRPF 28.1] Las normas del Impuesto sobre Sociedades se aplican «sin perjuicio de las reglas
especiales» de este artículo, del art. 30 para la estimación directa y del art. 31 para la
estimación objetiva. -/
def bloquesEspeciales : MetodoDeterminacion → List BloqueReglas
  | .estimacionDirectaNormal => [.generalesArt28, .especialesArt30]
  | .estimacionDirectaSimplificada => [.generalesArt28, .especialesArt30]
  | .estimacionObjetiva => [.generalesArt28, .especialesArt31]
  | .estimacionIndirecta => [.generalesArt28]

example : bloquesEspeciales .estimacionObjetiva = [.generalesArt28, .especialesArt31] := rfl
example : (bloquesEspeciales .estimacionDirectaNormal).contains .especialesArt30 = true := by
  decide
example : (bloquesEspeciales .estimacionObjetiva).contains .especialesArt30 = false := by decide

/-- [LIRPF 28.1] Las reglas especiales del art. 30 solo acompañan a la estimación directa. -/
theorem art30_solo_estimacionDirecta (m : MetodoDeterminacion)
    (h : (bloquesEspeciales m).contains .especialesArt30 = true) : m.esEstimacionDirecta = true := by
  cases m <;> simp_all [bloquesEspeciales, MetodoDeterminacion.esEstimacionDirecta]

/-- [LIRPF 28.1] Las reglas especiales del art. 31 solo acompañan a la estimación objetiva. -/
theorem art31_solo_estimacionObjetiva (m : MetodoDeterminacion)
    (h : (bloquesEspeciales m).contains .especialesArt31 = true) : m = .estimacionObjetiva := by
  cases m <;> simp_all [bloquesEspeciales]

/-- [LIRPF 28.1] Párrafo segundo: el importe neto de la cifra de negocios (art. 108 del texto
refundido del Impuesto sobre Sociedades) se calcula por el conjunto de las actividades económicas
ejercidas por el contribuyente. -/
def cifraNegociosConjunto (actividades : List Centimos) : Centimos :=
  actividades.sum

example : cifraNegociosConjunto [euros 400000, euros 200000] = euros 600000 := by decide

/-- [LIRPF 28.1] Fraccionar la cifra de negocios en varias actividades no la reduce: el umbral se
compara con el conjunto. -/
theorem cifraNegociosConjunto_dos (a b : Centimos) : cifraNegociosConjunto [a, b] = a + b := by
  unfold cifraNegociosConjunto
  rfl

/-- [LIRPF 28.2] Resultado del ejercicio de la actividad: el rendimiento neto de la actividad y las
ganancias o pérdidas patrimoniales de los elementos afectos, que se cuantifican aparte, conforme a
la sección 4.ª del capítulo. -/
structure ResultadoActividad where
  /-- Rendimiento neto de la actividad económica. -/
  rendimientoNetoActividad : Saldo := 0
  /-- Ganancias o pérdidas patrimoniales derivadas de los elementos afectos. -/
  gananciasPerdidasElementosAfectos : Saldo := 0
  deriving Repr, DecidableEq

/-- [LIRPF 28.2] El rendimiento neto de la actividad no incluye las ganancias o pérdidas
patrimoniales de los elementos afectos. -/
def rendimientoNetoActividad (r : ResultadoActividad) : Saldo := r.rendimientoNetoActividad

/-- [LIRPF 28.2] Las ganancias o pérdidas de los elementos afectos se cuantifican conforme a la
sección 4.ª, fuera del rendimiento de la actividad. -/
def gananciaPatrimonialAfecta (r : ResultadoActividad) : Saldo :=
  r.gananciasPerdidasElementosAfectos

/-- [LIRPF 28.2] Dos ejercicios con el mismo rendimiento de actividad dan el mismo rendimiento neto
aunque difieran sus ganancias o pérdidas por elementos afectos. -/
theorem rendimientoNeto_independiente_de_afectos (r s : ResultadoActividad)
    (h : r.rendimientoNetoActividad = s.rendimientoNetoActividad) :
    rendimientoNetoActividad r = rendimientoNetoActividad s := h

/-- [LIRPF 28.3] Afectación o desafectación de activos fijos por el contribuyente. -/
structure MovimientoAfectacion where
  /-- Los bienes o derechos continúan formando parte de su patrimonio. -/
  continuaEnElPatrimonio : Bool := true
  /-- Se enajenan los bienes o derechos después de la afectación. -/
  seEnajenan : Bool := false
  /-- Años transcurridos desde la afectación hasta la enajenación. -/
  aniosHastaLaEnajenacion : Nat := 0
  deriving Repr, DecidableEq

/-- [LIRPF 28.3] La afectación o desafectación no constituye alteración patrimonial mientras los
bienes continúen en el patrimonio del contribuyente. -/
def hayAlteracionPorAfectacion (m : MovimientoAfectacion) : Bool :=
  !m.continuaEnElPatrimonio

/-- [LIRPF 28.3] Se entiende que no ha existido afectación si se enajenan los bienes antes de
transcurridos tres años desde aquella. -/
def afectacionConsolidada (m : MovimientoAfectacion) : Bool :=
  if m.seEnajenan then decide (3 ≤ m.aniosHastaLaEnajenacion) else true

example : afectacionConsolidada { seEnajenan := true, aniosHastaLaEnajenacion := 2 } = false := by
  decide
example : afectacionConsolidada { seEnajenan := true, aniosHastaLaEnajenacion := 3 } = true := by
  decide
example : afectacionConsolidada {} = true := by decide
example : hayAlteracionPorAfectacion { continuaEnElPatrimonio := false } = true := by decide

/-- [LIRPF 28.3] Mientras los bienes sigan en el patrimonio no hay alteración patrimonial por la
afectación o la desafectación. -/
theorem afectacion_sin_alteracion (m : MovimientoAfectacion)
    (h : m.continuaEnElPatrimonio = true) : hayAlteracionPorAfectacion m = false := by
  unfold hayAlteracionPorAfectacion
  rw [h]
  rfl

/-- [LIRPF 28.3] La enajenación antes de tres años deja sin efecto la afectación. -/
theorem afectacion_no_consolidada (m : MovimientoAfectacion) (h : m.seEnajenan = true)
    (h3 : m.aniosHastaLaEnajenacion < 3) : afectacionConsolidada m = false := by
  unfold afectacionConsolidada
  rw [ite_eq_left h]
  exact decide_eq_false (Nat.not_le_of_gt h3)

/-- [LIRPF 28.4] Cesión de bienes o servicios a terceros de forma gratuita o por contraprestación
notoriamente inferior al valor normal de mercado. -/
structure Cesion where
  /-- La cesión o prestación es gratuita. -/
  gratuita : Bool := false
  /-- La contraprestación es notoriamente inferior al valor normal de mercado. -/
  notoriamenteInferiorAlMercado : Bool := false
  /-- Contraprestación pactada. -/
  contraprestacion : Centimos := 0
  /-- Valor normal en el mercado. -/
  valorDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 28.4] Se atiende al valor normal en el mercado cuando la cesión es gratuita o la
contraprestación es notoriamente inferior. -/
def importeComputable (c : Cesion) : Centimos :=
  if c.gratuita || c.notoriamenteInferiorAlMercado then c.valorDeMercado else c.contraprestacion

example : importeComputable { gratuita := true, valorDeMercado := euros 1200 } = euros 1200 := by
  decide
example : importeComputable
    { notoriamenteInferiorAlMercado := true, contraprestacion := euros 300,
      valorDeMercado := euros 1200 } = euros 1200 := by decide
example : importeComputable { contraprestacion := euros 1100, valorDeMercado := euros 1200 } =
    euros 1100 := by decide

/-- [LIRPF 28.4] En la cesión gratuita se computa siempre el valor de mercado. -/
theorem cesion_gratuita_valorMercado (c : Cesion) (h : c.gratuita = true) :
    importeComputable c = c.valorDeMercado := by
  simp [importeComputable, h]

/-! ## Art. 29. Elementos patrimoniales afectos -/

/-- [LIRPF 29.1] Clases de elementos patrimoniales a efectos de afectación. -/
inductive TipoElemento where
  /-- [LIRPF 29.1.a)] Bienes inmuebles en los que se desarrolla la actividad. -/
  | inmuebleDeLaActividad
  /-- [LIRPF 29.1.b)] Bienes destinados a los servicios económicos y socioculturales del personal. -/
  | serviciosDelPersonal
  /-- [LIRPF 29.1.c)] Cualesquiera otros elementos necesarios para obtener los rendimientos. -/
  | otroNecesario
  /-- [LIRPF 29.1.b)] Bienes de esparcimiento y recreo. -/
  | esparcimientoORecreo
  /-- [LIRPF 29.1.b)] Bienes de uso particular del titular de la actividad. -/
  | usoParticularDelTitular
  /-- [LIRPF 29.1.c)] Activos representativos de la participación en fondos propios de una entidad. -/
  | participacionEnFondosPropios
  /-- [LIRPF 29.1.c)] Activos representativos de la cesión de capitales a terceros. -/
  | cesionDeCapitalesATerceros
  deriving Repr, DecidableEq

/-- [LIRPF 29.1] ¿Es el elemento afecto por su naturaleza? Lo son los de las letras a), b) y c),
salvo el esparcimiento, el uso particular y los activos financieros, que el precepto excluye. -/
def TipoElemento.esAfectoPorNaturaleza : TipoElemento → Bool
  | .inmuebleDeLaActividad => true
  | .serviciosDelPersonal => true
  | .otroNecesario => true
  | .esparcimientoORecreo => false
  | .usoParticularDelTitular => false
  | .participacionEnFondosPropios => false
  | .cesionDeCapitalesATerceros => false

/-- Es afecto por naturaleza (predicado proposicional del art. 29.1). -/
def AfectoPorNaturaleza (t : TipoElemento) : Prop := t.esAfectoPorNaturaleza = true

instance (t : TipoElemento) : Decidable (AfectoPorNaturaleza t) := by
  unfold AfectoPorNaturaleza
  infer_instance

example : AfectoPorNaturaleza .inmuebleDeLaActividad := by decide
example : AfectoPorNaturaleza .serviciosDelPersonal := by decide
example : ¬ AfectoPorNaturaleza .esparcimientoORecreo := by decide
example : ¬ AfectoPorNaturaleza .participacionEnFondosPropios := by decide
example : ¬ AfectoPorNaturaleza .cesionDeCapitalesATerceros := by decide

/-- [LIRPF 29.1.c)] Ningún activo representativo de la participación en fondos propios ni de la
cesión de capitales a terceros es elemento afecto. -/
theorem activosFinancieros_no_afectos (t : TipoElemento)
    (h : t = .participacionEnFondosPropios ∨ t = .cesionDeCapitalesATerceros) :
    t.esAfectoPorNaturaleza = false := by
  rcases h with h | h <;> rw [h] <;> rfl

/-- [LIRPF 29.2] Elemento patrimonial con su uso en la actividad. -/
structure ElementoPatrimonial where
  /-- [LIRPF 29.1] Clase de elemento. -/
  tipo : TipoElemento := .inmuebleDeLaActividad
  /-- [LIRPF 29.2] El elemento es indivisible. -/
  indivisible : Bool := false
  /-- [LIRPF 29.2] Parte realmente utilizada en la actividad, en puntos básicos. -/
  usoEnLaActividadPB : PuntosBasicos := 10000
  /-- [LIRPF 29.2] Uso privado accesorio y notoriamente irrelevante (art. 22.4 RIRPF). -/
  usoPrivadoAccesorioIrrelevante : Bool := false
  /-- [LIRPF 29.3] Titularidad común a ambos cónyuges. -/
  titularidadComunAConyuges : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 29.2] Parte del elemento realmente utilizada en la actividad, sin pasar del 100 %. -/
def usoEnLaActividad (e : ElementoPatrimonial) : PuntosBasicos :=
  min e.usoEnLaActividadPB 10000

/-- [LIRPF 29.2] Porcentaje del elemento afecto: la afectación se limita a la parte realmente
utilizada, el uso privado accesorio y notoriamente irrelevante no la reduce (art. 22.4 RIRPF) y en
ningún caso hay afectación parcial de elementos indivisibles. -/
def porcentajeAfecto (e : ElementoPatrimonial) : PuntosBasicos :=
  if !e.tipo.esAfectoPorNaturaleza then 0
  else if usoEnLaActividad e = 10000 then 10000
  else if e.usoPrivadoAccesorioIrrelevante then 10000
  else if e.indivisible then 0
  else usoEnLaActividad e

/-- [LIRPF 29.2] Ecuación de desglose de la afectación, para razonar por casos. -/
theorem porcentajeAfecto_def (e : ElementoPatrimonial) :
    porcentajeAfecto e =
      (if !e.tipo.esAfectoPorNaturaleza then 0
       else if usoEnLaActividad e = 10000 then 10000
       else if e.usoPrivadoAccesorioIrrelevante then 10000
       else if e.indivisible then 0
       else usoEnLaActividad e) := rfl

/-- Está afecto en algún grado (predicado proposicional del art. 29). -/
def EstaAfecto (e : ElementoPatrimonial) : Prop := 0 < porcentajeAfecto e

instance (e : ElementoPatrimonial) : Decidable (EstaAfecto e) := by
  unfold EstaAfecto
  infer_instance

example : porcentajeAfecto {} = 10000 := by decide
example : porcentajeAfecto { usoEnLaActividadPB := 4000 } = 4000 := by decide
example : porcentajeAfecto { usoEnLaActividadPB := 4000, indivisible := true } = 0 := by decide
example : porcentajeAfecto
    { usoEnLaActividadPB := 9500, usoPrivadoAccesorioIrrelevante := true } = 10000 := by decide
example : porcentajeAfecto { tipo := .participacionEnFondosPropios } = 0 := by decide
example : porcentajeAfecto { tipo := .esparcimientoORecreo } = 0 := by decide
example : EstaAfecto { usoEnLaActividadPB := 4000 } := by decide
example : ¬ EstaAfecto { usoEnLaActividadPB := 0 } := by decide

/-- [LIRPF 29.3] La titularidad común a ambos cónyuges no altera la afectación. -/
theorem titularidad_no_altera (e : ElementoPatrimonial) (b : Bool) :
    porcentajeAfecto { e with titularidadComunAConyuges := b } = porcentajeAfecto e := rfl

/-- [LIRPF 29.2] Un elemento indivisible no admite afectación parcial: o se afecta entero o no se
afecta. -/
theorem indivisible_sin_afectacion_parcial (e : ElementoPatrimonial)
    (hi : e.indivisible = true) (ha : e.usoPrivadoAccesorioIrrelevante = false)
    (ht : e.tipo.esAfectoPorNaturaleza = true)
    (h1 : e.usoEnLaActividadPB < 10000) : porcentajeAfecto e = 0 := by
  have huso : usoEnLaActividad e = e.usoEnLaActividadPB := Nat.min_eq_left (Nat.le_of_lt h1)
  have hne : ¬usoEnLaActividad e = 10000 := by
    rw [huso]
    exact Nat.ne_of_lt h1
  rw [porcentajeAfecto_def, ite_eq_right (by simp [ht]), ite_eq_right hne, ite_eq_right (by simp [ha]), ite_eq_left hi]

/-- [LIRPF 29.2] En un elemento divisible, la afectación alcanza exactamente la parte utilizada. -/
theorem divisible_afectacion_parcial (e : ElementoPatrimonial)
    (hi : e.indivisible = false) (ha : e.usoPrivadoAccesorioIrrelevante = false)
    (ht : e.tipo.esAfectoPorNaturaleza = true)
    (h1 : e.usoEnLaActividadPB < 10000) : porcentajeAfecto e = e.usoEnLaActividadPB := by
  have huso : usoEnLaActividad e = e.usoEnLaActividadPB := Nat.min_eq_left (Nat.le_of_lt h1)
  have hne : ¬usoEnLaActividad e = 10000 := by
    rw [huso]
    exact Nat.ne_of_lt h1
  rw [porcentajeAfecto_def, ite_eq_right (by simp [ht]), ite_eq_right hne, ite_eq_right (by simp [ha]),
    ite_eq_right (by simp [hi]), huso]

/-- [LIRPF 29.1] Solo los elementos afectos por naturaleza pueden estar afectados. -/
theorem no_afecto_por_naturaleza (e : ElementoPatrimonial)
    (h : e.tipo.esAfectoPorNaturaleza = false) : porcentajeAfecto e = 0 := by
  unfold porcentajeAfecto
  rw [h]
  rfl

/-! ## Art. 30. Normas para la determinación del rendimiento neto en estimación directa -/

/-- [LIRPF 30.1] Umbral legal de la cifra de negocios para la modalidad simplificada: 600.000 euros
en el año inmediato anterior, para el conjunto de actividades del contribuyente. -/
def umbralModalidadSimplificada : Centimos := euros 600000

/-- [LIRPF 30.1] Datos para decidir la modalidad de la estimación directa. -/
structure DatosModalidadDirecta where
  /-- Importe neto de la cifra de negocios del conjunto de actividades, en el año inmediato
  anterior ([LIRPF 28.1] párrafo segundo). -/
  cifraNegociosConjunto : Centimos := 0
  /-- El contribuyente renuncia a la modalidad simplificada. -/
  renuncia : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 30.1] La modalidad simplificada se aplica cuando la cifra de negocios del conjunto de
actividades no supera 600.000 euros en el año inmediato anterior, salvo renuncia. -/
def procedeSimplificada (d : DatosModalidadDirecta) : Bool :=
  if d.cifraNegociosConjunto ≤ umbralModalidadSimplificada then !d.renuncia else false

/-- Procede la modalidad simplificada (predicado proposicional del art. 30.1). -/
def ProcedeSimplificada (d : DatosModalidadDirecta) : Prop := procedeSimplificada d = true

instance (d : DatosModalidadDirecta) : Decidable (ProcedeSimplificada d) := by
  unfold ProcedeSimplificada
  infer_instance

example : procedeSimplificada { cifraNegociosConjunto := euros 600000 } = true := by decide
example : procedeSimplificada { cifraNegociosConjunto := euros 600001 } = false := by decide
example : procedeSimplificada { cifraNegociosConjunto := euros 600000, renuncia := true } = false := by
  decide
example : ProcedeSimplificada { cifraNegociosConjunto := euros 500000 } := by decide
example : ¬ ProcedeSimplificada { cifraNegociosConjunto := euros 700000 } := by decide

/-- [LIRPF 30.1] Quien supera el umbral de 600.000 euros no puede usar la modalidad simplificada. -/
theorem simplificada_no_procede_por_umbral (d : DatosModalidadDirecta)
    (h : umbralModalidadSimplificada < d.cifraNegociosConjunto) : procedeSimplificada d = false := by
  unfold procedeSimplificada
  rw [ite_eq_right (fun hle => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hle))]

/-- [LIRPF 30.1] La renuncia excluye la modalidad simplificada aunque no se supere el umbral. -/
theorem simplificada_no_procede_por_renuncia (d : DatosModalidadDirecta)
    (h : d.renuncia = true) : procedeSimplificada d = false := by
  unfold procedeSimplificada
  split
  · rw [h]
    rfl
  · rfl

/-- [LIRPF 30.1] y [LIRPF 31.1.5.ª] Años siguientes a la renuncia o a la exclusión. -/
structure AniosPosteriores where
  /-- Año en que se renuncia o se es excluido. -/
  anioRenunciaOExclusion : Nat := 0
  /-- Año consultado. -/
  anioConsultado : Nat := 0
  deriving Repr, DecidableEq

/-- [LIRPF 30.1] y [LIRPF 31.1.5.ª] En los supuestos de renuncia o exclusión, el contribuyente
determina el rendimiento por el método de estimación directa (modalidad normal en el art. 30.1)
«durante los tres años siguientes». -/
def enLosTresAniosSiguientes (a : AniosPosteriores) : Bool :=
  decide (a.anioRenunciaOExclusion < a.anioConsultado ∧
    a.anioConsultado ≤ a.anioRenunciaOExclusion + 3)

example : enLosTresAniosSiguientes { anioRenunciaOExclusion := 2026, anioConsultado := 2027 } =
    true := by decide
example : enLosTresAniosSiguientes { anioRenunciaOExclusion := 2026, anioConsultado := 2029 } =
    true := by decide
example : enLosTresAniosSiguientes { anioRenunciaOExclusion := 2026, anioConsultado := 2030 } =
    false := by decide
example : enLosTresAniosSiguientes { anioRenunciaOExclusion := 2026, anioConsultado := 2026 } =
    false := by decide

/-- [LIRPF 30.1] Al cuarto año cesa la obligación de la modalidad normal por la renuncia o
exclusión del año de referencia. -/
theorem tresAnios_alcanzan_hasta_elTercero (a : AniosPosteriores)
    (h : enLosTresAniosSiguientes a = true) :
    a.anioConsultado ≤ a.anioRenunciaOExclusion + 3 := by
  unfold enLosTresAniosSiguientes at h
  exact (of_decide_eq_true h).2

/-! ### Art. 30.2.1.ª Mutualidades de previsión social -/

/-- [LIRPF 30.2.1.ª] Aportaciones a mutualidades de previsión social del propio empresario o
profesional, con la excepción de los profesionales no integrados en el RETA cuyos contratos actúan
como alternativa al régimen especial (DA 15.ª de la Ley 30/1995). -/
structure AportacionMutualidad where
  /-- El contribuyente es profesional no integrado en el RETA. -/
  profesionalNoIntegradoRETA : Bool := true
  /-- La mutualidad actúa como alternativa al RETA (DA 15.ª de la Ley 30/1995). -/
  mutualidadAlternativaDA15 : Bool := true
  /-- La parte del contrato cubre contingencias atendidas por el RETA. -/
  cubreContingenciasDelRETA : Bool := true
  /-- Importe abonado. -/
  importe : Centimos := 0
  /-- Cuota máxima por contingencias comunes del ejercicio en el RETA. -/
  cuotaMaximaContingenciasComunes : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.1.ª] Las aportaciones a mutualidades del propio empresario no son gasto deducible
(sin perjuicio del art. 51); solo lo son las de los profesionales no integrados en el RETA, en la
parte que cubre contingencias del RETA y con el límite de la cuota máxima por contingencias
comunes. -/
def gastoAportacionMutualidad (a : AportacionMutualidad) : Centimos :=
  if a.profesionalNoIntegradoRETA && a.mutualidadAlternativaDA15 && a.cubreContingenciasDelRETA
  then minCentimos a.importe a.cuotaMaximaContingenciasComunes
  else 0

example : gastoAportacionMutualidad
    { importe := euros 4000, cuotaMaximaContingenciasComunes := euros 3000 } = euros 3000 := by
  decide
example : gastoAportacionMutualidad
    { profesionalNoIntegradoRETA := false, importe := euros 4000,
      cuotaMaximaContingenciasComunes := euros 3000 } = 0 := by decide
example : gastoAportacionMutualidad
    { importe := euros 2000, cuotaMaximaContingenciasComunes := euros 3000 } = euros 2000 := by
  decide

/-- [LIRPF 30.2.1.ª] El gasto por aportaciones nunca supera la cuota máxima por contingencias
comunes vigente en el ejercicio. -/
theorem gastoMutualidad_le_cuotaMaxima (a : AportacionMutualidad) :
    gastoAportacionMutualidad a ≤ a.cuotaMaximaContingenciasComunes := by
  unfold gastoAportacionMutualidad
  split
  · exact minCentimos_le_der _ _
  · exact Nat.zero_le _

/-- [LIRPF 30.2.1.ª] Fuera de la excepción, la aportación del propio empresario no es gasto
deducible. -/
theorem mutualidad_propia_no_deducible (a : AportacionMutualidad)
    (h : a.profesionalNoIntegradoRETA = false) : gastoAportacionMutualidad a = 0 := by
  simp [gastoAportacionMutualidad, h]

/-! ### Art. 30.2.2.ª Retribuciones del cónyuge y de los hijos menores -/

/-- [LIRPF 30.2.2.ª] Retribuciones estipuladas con el cónyuge o los hijos menores del contribuyente
que convivan con él y trabajen habitualmente y con continuidad en la actividad. -/
structure RetribucionFamiliar where
  /-- El perceptor es el cónyuge o un hijo menor del contribuyente. -/
  conyugeOHijoMenor : Bool := true
  /-- Convive con el contribuyente. -/
  convive : Bool := true
  /-- Contrato laboral y afiliación al régimen correspondiente de la Seguridad Social. -/
  contratoLaboralYAfilacion : Bool := true
  /-- Trabajo habitual y con continuidad. -/
  habitualYConContinuidad : Bool := true
  /-- Retribución estipulada. -/
  retribucionEstipulada : Centimos := 0
  /-- Retribución de mercado correspondiente a su cualificación y trabajo. -/
  retribucionDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.2.ª] Gasto deducible por las retribuciones del cónyuge o los hijos menores, que
exige convivencia, contrato laboral con afiliación y habitualidad, y que no puede superar el valor
de mercado. -/
def gastoRetribucionFamiliar (c : Criterios) (r : RetribucionFamiliar) : Centimos :=
  if r.conyugeOHijoMenor && r.convive && r.contratoLaboralYAfilacion && r.habitualYConContinuidad
  then
    if r.retribucionEstipulada ≤ r.retribucionDeMercado then r.retribucionEstipulada
    else if c.retribucionFamiliarSeLimitaAlValorDeMercado then r.retribucionDeMercado else 0
  else 0

example : gastoRetribucionFamiliar {}
    { retribucionEstipulada := euros 20000, retribucionDeMercado := euros 24000 } =
    euros 20000 := by decide
example : gastoRetribucionFamiliar {}
    { retribucionEstipulada := euros 30000, retribucionDeMercado := euros 24000 } =
    euros 24000 := by decide
example : gastoRetribucionFamiliar { retribucionFamiliarSeLimitaAlValorDeMercado := false }
    { retribucionEstipulada := euros 30000, retribucionDeMercado := euros 24000 } = 0 := by decide
example : gastoRetribucionFamiliar {}
    { contratoLaboralYAfilacion := false, retribucionEstipulada := euros 20000,
      retribucionDeMercado := euros 24000 } = 0 := by decide
example : gastoRetribucionFamiliar {}
    { convive := false, retribucionEstipulada := euros 20000,
      retribucionDeMercado := euros 24000 } = 0 := by decide

/-- [LIRPF 30.2.2.ª] Sin contrato laboral y afiliación a la Seguridad Social no hay retribución
deducible, aunque el trabajo sea habitual. -/
theorem retribucionFamiliar_sin_contrato (c : Criterios) (r : RetribucionFamiliar)
    (h : r.contratoLaboralYAfilacion = false) : gastoRetribucionFamiliar c r = 0 := by
  simp [gastoRetribucionFamiliar, h]

/-- [LIRPF 30.2.2.ª] Con el criterio del valor de mercado, la retribución deducible nunca supera la
retribución de mercado. -/
theorem retribucionFamiliar_le_mercado (c : Criterios) (r : RetribucionFamiliar)
    (hc : c.retribucionFamiliarSeLimitaAlValorDeMercado = true) :
    gastoRetribucionFamiliar c r ≤ r.retribucionDeMercado := by
  by_cases hent : (r.conyugeOHijoMenor && r.convive && r.contratoLaboralYAfilacion &&
    r.habitualYConContinuidad) = true
  · by_cases hmerc : r.retribucionEstipulada ≤ r.retribucionDeMercado
    · simp [gastoRetribucionFamiliar, hent, hmerc]
    · simp [gastoRetribucionFamiliar, hent, hmerc, hc]
  · simp [gastoRetribucionFamiliar, hent]

/-- [LIRPF 30.2.2.ª] Si la retribución estipulada no supera la de mercado, se deduce íntegra y se
considera rendimiento del trabajo del familiar a todos los efectos tributarios. -/
theorem retribucionFamiliar_integro (c : Criterios) (r : RetribucionFamiliar)
    (h : r.retribucionEstipulada ≤ r.retribucionDeMercado)
    (hc : (r.conyugeOHijoMenor && r.convive && r.contratoLaboralYAfilacion &&
      r.habitualYConContinuidad) = true) :
    gastoRetribucionFamiliar c r = r.retribucionEstipulada := by
  simp [gastoRetribucionFamiliar, hc, h]

/-! ### Art. 30.2.3.ª Cesiones de bienes del cónyuge y de los hijos menores -/

/-- [LIRPF 30.2.3.ª] Cesión de bienes o derechos del cónyuge o de los hijos menores que sirven al
objeto de la actividad. -/
structure CesionFamiliar where
  /-- El cedente es el cónyuge o un hijo menor del contribuyente. -/
  conyugeOHijoMenor : Bool := true
  /-- Convive con el contribuyente. -/
  convive : Bool := true
  /-- Los bienes o derechos son comunes a ambos cónyuges. -/
  bienesComunesAConyuges : Bool := false
  /-- Contraprestación estipulada, si existe. -/
  contraprestacionEstipulada : Option Centimos := none
  /-- Valor de mercado de la cesión. -/
  valorDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.3.ª] Se deduce la contraprestación estipulada sin exceder del valor de mercado y, a
falta de aquella, el valor de mercado; la regla no se aplica a los bienes comunes a ambos
cónyuges. -/
def gastoCesionFamiliar (c : CesionFamiliar) : Centimos :=
  if c.conyugeOHijoMenor && c.convive && !c.bienesComunesAConyuges then
    match c.contraprestacionEstipulada with
    | none => c.valorDeMercado
    | some v => minCentimos v c.valorDeMercado
  else 0

example : gastoCesionFamiliar { valorDeMercado := euros 6000 } = euros 6000 := by decide
example : gastoCesionFamiliar
    { contraprestacionEstipulada := some (euros 4000), valorDeMercado := euros 6000 } =
    euros 4000 := by decide
example : gastoCesionFamiliar
    { contraprestacionEstipulada := some (euros 9000), valorDeMercado := euros 6000 } =
    euros 6000 := by decide
example : gastoCesionFamiliar
    { bienesComunesAConyuges := true, valorDeMercado := euros 6000 } = 0 := by decide

/-- [LIRPF 30.2.3.ª] La regla no se aplica a los bienes y derechos comunes a ambos cónyuges. -/
theorem cesionFamiliar_bienesComunes (c : CesionFamiliar)
    (h : c.bienesComunesAConyuges = true) : gastoCesionFamiliar c = 0 := by
  simp [gastoCesionFamiliar, h]

/-- [LIRPF 30.2.3.ª] A falta de contraprestación estipulada se deduce el valor de mercado. -/
theorem cesionFamiliar_sin_contraprestacion (c : CesionFamiliar)
    (h : c.contraprestacionEstipulada = none)
    (hc : (c.conyugeOHijoMenor && c.convive && !c.bienesComunesAConyuges) = true) :
    gastoCesionFamiliar c = c.valorDeMercado := by
  simp [gastoCesionFamiliar, hc, h]

/-! ### Art. 30.2.4.ª Provisiones deducibles y gastos de difícil justificación -/

/-- [LIRPF 30.2.4.ª] Tope conjunto anual de las provisiones deducibles y los gastos de difícil
justificación: 2.000 euros. -/
def topeProvisionesYDificilJustificacion : Centimos := euros 2000

/-- [RIRPF 30.2.ª] Porcentaje de los gastos de difícil justificación sobre el rendimiento neto,
excluido este concepto: 5 por ciento. -/
def porcentajeDificilJustificacion : Nat := 5

/-- [LIRPF 30.2.4.ª] y [RIRPF 30.2.ª] Provisiones deducibles y gastos de difícil justificación: el
5 por ciento del rendimiento neto excluido este concepto, con el tope de 2.000 euros anuales, y
solo en la modalidad simplificada de la estimación directa (el RIRPF lo regula en el artículo
dedicado a esa modalidad). -/
def provisionesYDificilJustificacion (m : MetodoDeterminacion)
    (rendimientoNetoPrevio : Centimos) : Centimos :=
  match m with
  | .estimacionDirectaSimplificada =>
    minCentimos (aplicarPorcentaje rendimientoNetoPrevio porcentajeDificilJustificacion)
      topeProvisionesYDificilJustificacion
  | _ => 0

example : provisionesYDificilJustificacion .estimacionDirectaSimplificada (euros 20000) =
    euros 1000 := by decide
example : provisionesYDificilJustificacion .estimacionDirectaSimplificada (euros 40000) =
    euros 2000 := by decide
example : provisionesYDificilJustificacion .estimacionDirectaSimplificada (euros 80000) =
    euros 2000 := by decide
example : provisionesYDificilJustificacion .estimacionDirectaNormal (euros 80000) = 0 := by decide
example : provisionesYDificilJustificacion .estimacionObjetiva (euros 80000) = 0 := by decide

/-- [LIRPF 30.2.4.ª] El conjunto de provisiones y gastos de difícil justificación nunca supera los
2.000 euros anuales. -/
theorem dificilJustificacion_le_tope (m : MetodoDeterminacion) (rendimientoNetoPrevio : Centimos) :
    provisionesYDificilJustificacion m rendimientoNetoPrevio ≤
      topeProvisionesYDificilJustificacion := by
  unfold provisionesYDificilJustificacion
  cases m with
  | estimacionDirectaNormal => exact Nat.zero_le _
  | estimacionDirectaSimplificada => exact minCentimos_le_der _ _
  | estimacionObjetiva => exact Nat.zero_le _
  | estimacionIndirecta => exact Nat.zero_le _

/-- [LIRPF 30.2.4.ª] y [RIRPF 30.2.ª] El tope de 2.000 euros se alcanza a partir de un rendimiento
neto previo de 40.000 euros. -/
theorem dificilJustificacion_tope_desde_cuarentaMil :
    provisionesYDificilJustificacion .estimacionDirectaSimplificada (euros 40000) =
      topeProvisionesYDificilJustificacion := by
  decide

/-! ### Art. 30.2.5.ª.a) Primas de seguro de enfermedad -/

/-- [LIRPF 30.2.5.ª.a)] Personas cuya cobertura de enfermedad es gasto deducible. -/
inductive CoberturaSeguro where
  /-- Cobertura del propio contribuyente. -/
  | propia
  /-- Cobertura del cónyuge. -/
  | conyuge
  /-- Cobertura de los hijos menores de veinticinco años. -/
  | hijoMenorDeVeinticinco
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.5.ª.a)] Datos de la prima de seguro de enfermedad. -/
structure PrimaSeguroEnfermedad where
  /-- Persona asegurada. -/
  cobertura : CoberturaSeguro := .propia
  /-- Edad del hijo asegurado. -/
  edad : Nat := 0
  /-- Convive con el contribuyente. -/
  convive : Bool := true
  /-- La persona asegurada tiene discapacidad. -/
  discapacidad : Bool := false
  /-- Prima satisfecha. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.5.ª.a)] Límite máximo de deducción: 500 euros por persona y 1.500 euros por persona
con discapacidad. -/
def limitePrimaSeguro (p : PrimaSeguroEnfermedad) : Centimos :=
  if p.discapacidad then euros 1500 else euros 500

/-- [LIRPF 30.2.5.ª.a)] La convivencia se exige solo para el cónyuge y los hijos. -/
def requiereConviviencia : CoberturaSeguro → Bool
  | .propia => false
  | _ => true

/-- [LIRPF 30.2.5.ª.a)] El hijo asegurado debe ser menor de veinticinco años. -/
def hijoComputable (p : PrimaSeguroEnfermedad) : Bool :=
  if p.cobertura == .hijoMenorDeVeinticinco then decide (p.edad < 25) else true

/-- [LIRPF 30.2.5.ª.a)] Gasto deducible por primas de seguro de enfermedad: la parte de la propia
cobertura y de la del cónyuge e hijos menores de veinticinco años que convivan, con el límite de
500 euros o de 1.500 euros con discapacidad por cada persona. -/
def gastoPrimaSeguro (p : PrimaSeguroEnfermedad) : Centimos :=
  if !hijoComputable p || (requiereConviviencia p.cobertura && !p.convive) then 0
  else minCentimos p.importe (limitePrimaSeguro p)

example : gastoPrimaSeguro { importe := euros 700 } = euros 500 := by decide
example : gastoPrimaSeguro { importe := euros 700, discapacidad := true } = euros 700 := by decide
example : gastoPrimaSeguro { importe := euros 1800, discapacidad := true } = euros 1500 := by decide
example : gastoPrimaSeguro { cobertura := .conyuge, convive := false, importe := euros 700 } = 0 := by
  decide
example : gastoPrimaSeguro { cobertura := .propia, convive := false, importe := euros 700 } =
    euros 500 := by decide
example : gastoPrimaSeguro
    { cobertura := .hijoMenorDeVeinticinco, edad := 25, importe := euros 700 } = 0 := by decide
example : gastoPrimaSeguro
    { cobertura := .hijoMenorDeVeinticinco, edad := 24, importe := euros 700 } = euros 500 := by
  decide

/-- [LIRPF 30.2.5.ª.a)] La prima deducible nunca supera el límite de 500 euros, o de 1.500 euros
con discapacidad. -/
theorem gastoPrimaSeguro_le_limite (p : PrimaSeguroEnfermedad) :
    gastoPrimaSeguro p ≤ limitePrimaSeguro p := by
  unfold gastoPrimaSeguro
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_der _ _

/-- [LIRPF 30.2.5.ª.a)] Un hijo de veinticinco años o más no da derecho a la deducción de la prima
como gasto de la actividad. -/
theorem prima_hijo_mayor_de_veinticinco (p : PrimaSeguroEnfermedad)
    (h : p.cobertura = .hijoMenorDeVeinticinco) (he : 25 ≤ p.edad) : gastoPrimaSeguro p = 0 := by
  have hnot : ¬p.edad < 25 := Nat.not_lt_of_le he
  simp [gastoPrimaSeguro, hijoComputable, h, hnot]

/-! ### Art. 30.2.5.ª.b) Suministros de la vivienda parcialmente afecta -/

/-- [LIRPF 30.2.5.ª.b)] Vivienda habitual afecta parcialmente a la actividad. -/
structure ViviendaParcialmenteAfecta where
  /-- Metros cuadrados de la vivienda destinados a la actividad. -/
  metrosActividad : Nat := 0
  /-- Superficie total de la vivienda. -/
  metrosTotales : Nat := 1
  /-- Porcentaje probado, superior o inferior al que resulta de los metros cuadrados. -/
  porcentajeProbadoPB : Option PuntosBasicos := none
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.5.ª.b)] Porcentaje de los gastos de suministros deducible: el 30 por ciento de la
proporción entre los metros cuadrados destinados a la actividad y la superficie total, salvo que se
pruebe un porcentaje superior o inferior. -/
def porcentajeSuministros (v : ViviendaParcialmenteAfecta) : PuntosBasicos :=
  match v.porcentajeProbadoPB with
  | some p => if p ≤ 10000 then p else 10000
  | none =>
    if v.metrosTotales = 0 then 0
    else v.metrosActividad * 10000 / v.metrosTotales * 30 / 100

/-- [LIRPF 30.2.5.ª.b)] Gastos de suministros deducibles: agua, gas, electricidad, telefonía e
Internet, aplicando el porcentaje del precepto. -/
def gastosSuministros (v : ViviendaParcialmenteAfecta) (suministros : Centimos) : Centimos :=
  aplicarPB suministros (porcentajeSuministros v)

example : porcentajeSuministros { metrosActividad := 30, metrosTotales := 100 } = 900 := by decide
example : porcentajeSuministros { metrosActividad := 50, metrosTotales := 100 } = 1500 := by decide
example : porcentajeSuministros { metrosActividad := 100, metrosTotales := 100 } = 3000 := by
  decide
example : porcentajeSuministros
    { metrosActividad := 30, metrosTotales := 100, porcentajeProbadoPB := some 2000 } = 2000 := by
  decide
example : gastosSuministros { metrosActividad := 30, metrosTotales := 100 } (euros 2000) =
    euros 180 := by decide
example : gastosSuministros { metrosActividad := 0, metrosTotales := 100 } (euros 2000) = 0 := by
  decide

/-- [LIRPF 30.2.5.ª.b)] El porcentaje de los suministros que resulta de los metros cuadrados nunca
supera el 30 por ciento. -/
theorem porcentajeSuministros_le_30 (v : ViviendaParcialmenteAfecta)
    (hp : v.porcentajeProbadoPB = none) (ht : 0 < v.metrosTotales)
    (hm : v.metrosActividad ≤ v.metrosTotales) : porcentajeSuministros v ≤ 3000 := by
  have hne : v.metrosTotales ≠ 0 := Nat.pos_iff_ne_zero.mp ht
  have h10000 : v.metrosActividad * 10000 / v.metrosTotales ≤ 10000 := by
    have hle : v.metrosActividad * 10000 ≤ v.metrosTotales * 10000 :=
      Nat.mul_le_mul_right 10000 hm
    have h2 : v.metrosActividad * 10000 / v.metrosTotales ≤
        v.metrosTotales * 10000 / v.metrosTotales := Nat.div_le_div_right hle
    rwa [Nat.mul_div_right 10000 ht] at h2
  have h3 : v.metrosActividad * 10000 / v.metrosTotales * 30 / 100 ≤ 10000 * 30 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right 30 h10000)
  unfold porcentajeSuministros
  rw [hp]
  rw [ite_eq_right (by simp [hne])]
  exact Nat.le_trans h3 (by decide)

/-- [LIRPF 30.2.5.ª.b)] Con la vivienda entera afecta, el porcentaje de suministros es exactamente
el 30 por ciento. -/
theorem porcentajeSuministros_viviendaEntera :
    porcentajeSuministros { metrosActividad := 100, metrosTotales := 100 } = 3000 := by decide

/-! ### Art. 30.2.5.ª.c) Gastos de manutención -/

/-- [LIRPF 30.2.5.ª.c)] Ámbito del desplazamiento. -/
inductive AmbitoManutencion where
  /-- Territorio español. -/
  | espana
  /-- Territorio extranjero. -/
  | extranjero
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.5.ª.c)] y [RIRPF 9.3.a)] Límite diario de los gastos de manutención tomado de las
dietas de los trabajadores: 26,67 euros en España y 48,08 en el extranjero sin pernocta; 53,34 y
91,35 euros con pernocta. -/
def limiteManutencion (ambito : AmbitoManutencion) (pernocta : Bool) : Centimos :=
  match ambito, pernocta with
  | .espana, false => eurosC 26 67
  | .extranjero, false => eurosC 48 8
  | .espana, true => eurosC 53 34
  | .extranjero, true => eurosC 91 35

/-- [LIRPF 30.2.5.ª.c)] Gasto de manutención del propio contribuyente incurrido en el desarrollo de
la actividad económica. -/
structure GastoManutencion where
  /-- Territorio del desplazamiento. -/
  ambito : AmbitoManutencion := .espana
  /-- Se pernocta en municipio distinto. -/
  pernocta : Bool := false
  /-- El gasto se produce en establecimientos de restauración y hostelería. -/
  establecimientoRestauracionUHosteleria : Bool := true
  /-- El gasto se abona con medio electrónico de pago. -/
  pagoConMedioElectronico : Bool := true
  /-- El desplazamiento es a municipio distinto del de trabajo y residencia. -/
  municipioDistinto : Bool := true
  /-- Días de desplazamiento. -/
  dias : Nat := 0
  /-- Importe satisfecho. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 30.2.5.ª.c)] Los gastos de manutención del propio contribuyente son deducibles si se
producen en establecimientos de restauración y hostelería, se abonan con medio electrónico de pago y
respetan los límites reglamentarios de las dietas. -/
def gastoManutencion (c : Criterios) (g : GastoManutencion) : Centimos :=
  if !g.establecimientoRestauracionUHosteleria || !g.pagoConMedioElectronico then 0
  else if c.manutencionExigeDesplazamiento && !g.municipioDistinto then 0
  else minCentimos g.importe (limiteManutencion g.ambito g.pernocta * g.dias)

example : limiteManutencion .espana false = 2667 := by decide
example : limiteManutencion .extranjero false = 4808 := by decide
example : limiteManutencion .espana true = 5334 := by decide
example : limiteManutencion .extranjero true = 9135 := by decide
example : gastoManutencion {} { dias := 3, importe := euros 100 } = eurosC 80 1 := by decide
example : gastoManutencion {} { dias := 3, importe := euros 60 } = euros 60 := by decide
example : gastoManutencion {}
    { pagoConMedioElectronico := false, dias := 3, importe := euros 60 } = 0 := by decide
example : gastoManutencion {}
    { establecimientoRestauracionUHosteleria := false, dias := 3, importe := euros 60 } = 0 := by
  decide
example : gastoManutencion { manutencionExigeDesplazamiento := true }
    { municipioDistinto := false, dias := 3, importe := euros 60 } = 0 := by decide

/-- [LIRPF 30.2.5.ª.c)] Sin pago por medio electrónico no hay gasto de manutención deducible. -/
theorem manutencion_sin_medioElectronico (c : Criterios) (g : GastoManutencion)
    (h : g.pagoConMedioElectronico = false) : gastoManutencion c g = 0 := by
  simp [gastoManutencion, h]

/-- [LIRPF 30.2.5.ª.c)] La deducción por manutención nunca supera el límite diario multiplicado por
los días de desplazamiento. -/
theorem gastoManutencion_le_limite (c : Criterios) (g : GastoManutencion) :
    gastoManutencion c g ≤ limiteManutencion g.ambito g.pernocta * g.dias := by
  unfold gastoManutencion
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · exact minCentimos_le_der _ _
/-! ## Art. 31. Normas para la determinación del rendimiento neto en estimación objetiva -/

/-- [LIRPF 31.1.3.ª.b)] Límites del artículo 31 tal como los escribe su texto. -/
structure LimitesObjetiva where
  /-- [LIRPF 31.1.3.ª.b).a´)] Conjunto de actividades, excepto las agrícolas, ganaderas y
  forestales. -/
  noAgricolasGanaderasForestales : Centimos := euros 150000
  /-- [LIRPF 31.1.3.ª.b).a´)] Operaciones con obligación de expedir factura al empresario o
  profesional. -/
  conObligacionDeFacturaAEmpresario : Centimos := euros 75000
  /-- [LIRPF 31.1.3.ª.b).b´)] Conjunto de actividades agrícolas, ganaderas y forestales. -/
  agricolasGanaderasForestales : Centimos := euros 250000
  /-- [LIRPF 31.1.3.ª.c)] Compras en bienes y servicios, excluidas las adquisiciones de
  inmovilizado. -/
  comprasBienesYServicios : Centimos := euros 150000
  deriving Repr, DecidableEq

/-- [LIRPF 31.1.3.ª] Límites del texto del artículo 31. -/
def limitesArt31 : LimitesObjetiva := {}

/-- [LIRPF DT32] Límites de los ejercicios 2016 a 2027: 250.000 y 125.000 euros en lugar de
150.000 y 75.000, y 250.000 euros en lugar de 150.000 en compras. -/
def limitesDT32 : LimitesObjetiva :=
  { noAgricolasGanaderasForestales := euros 250000
    conObligacionDeFacturaAEmpresario := euros 125000
    agricolasGanaderasForestales := euros 250000
    comprasBienesYServicios := euros 250000 }

/-- [LIRPF DT32] El precepto alcanza a los ejercicios 2016 a 2027, ambos inclusive. -/
def dt32Vigente (anio : Nat) : Bool := decide (2016 ≤ anio ∧ anio ≤ 2027)

/-- [LIRPF 31.1.3.ª.b)] y [LIRPF DT32] Límites aplicables en un ejercicio. -/
def limitesVigentes (anio : Nat) : LimitesObjetiva :=
  if dt32Vigente anio then limitesDT32 else limitesArt31

example : limitesVigentes 2026 = limitesDT32 := by decide
example : limitesVigentes 2016 = limitesDT32 := by decide
example : limitesVigentes 2027 = limitesDT32 := by decide
example : limitesVigentes 2028 = limitesArt31 := by decide
example : limitesVigentes 2015 = limitesArt31 := by decide
example : (limitesVigentes 2026).noAgricolasGanaderasForestales = euros 250000 := by decide
example : (limitesVigentes 2026).comprasBienesYServicios = euros 250000 := by decide
example : (limitesVigentes 2028).noAgricolasGanaderasForestales = euros 150000 := by decide

/-- [LIRPF DT32] En los ejercicios que la disposición cubre, el límite de rendimientos íntegros no
agrícolas es de 250.000 euros y no el del texto del art. 31. -/
theorem dt32_limite_250000 (anio : Nat) (h : dt32Vigente anio = true) :
    (limitesVigentes anio).noAgricolasGanaderasForestales = euros 250000 := by
  unfold limitesVigentes
  rw [ite_eq_left h]
  rfl

/-- [LIRPF DT32] Fuera de los ejercicios cubiertos rige el texto del art. 31. -/
theorem fuera_dt32_limite_150000 (anio : Nat) (h : dt32Vigente anio = false) :
    (limitesVigentes anio).noAgricolasGanaderasForestales = euros 150000 := by
  unfold limitesVigentes
  rw [ite_eq_right (by rw [h]; exact Bool.false_ne_true)]
  rfl

/-- [LIRPF 31.1.3.ª] Volúmenes del año inmediato anterior. -/
structure VolumenesObjetiva where
  /-- [LIRPF 31.1.3.ª.b)] Rendimientos íntegros de las actividades no agrícolas, ganaderas ni
  forestales. -/
  rendimientosNoAgricolas : Centimos := 0
  /-- [LIRPF 31.1.3.ª.b).a´)] Rendimientos íntegros de operaciones con obligación de factura al
  empresario o profesional. -/
  rendimientosConFacturaAEmpresario : Centimos := 0
  /-- [LIRPF 31.1.3.ª.b).b´)] Rendimientos íntegros de las actividades agrícolas, ganaderas y
  forestales. -/
  rendimientosAgricolas : Centimos := 0
  /-- [LIRPF 31.1.3.ª.c)] Compras en bienes y servicios del ejercicio, excluido el inmovilizado y
  con las obras y servicios subcontratados. -/
  comprasBienesYServicios : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 31.1.3.ª] Se supera un límite cuando el volumen es estrictamente mayor: el precepto dice
«supere». -/
def superaLimite (limite importe : Centimos) : Bool :=
  decide (limite < importe)

/-- [LIRPF 31.1.3.ª] Causas de exclusión de la estimación objetiva: determinar alguna actividad por
estimación directa, superar el volumen de rendimientos íntegros (con su límite de facturación),
superar el volumen de compras o desarrollar la actividad fuera del ámbito del Impuesto. -/
def exclusionObjetiva (l : LimitesObjetiva) (v : VolumenesObjetiva)
    (determinaAlgunaPorEstimacionDirecta desarrollaFueraDelAmbito : Bool) : Bool :=
  determinaAlgunaPorEstimacionDirecta || desarrollaFueraDelAmbito ||
  superaLimite l.noAgricolasGanaderasForestales v.rendimientosNoAgricolas ||
  superaLimite l.conObligacionDeFacturaAEmpresario v.rendimientosConFacturaAEmpresario ||
  superaLimite l.agricolasGanaderasForestales v.rendimientosAgricolas ||
  superaLimite l.comprasBienesYServicios v.comprasBienesYServicios

/-- Predicado proposicional de la exclusión de la estimación objetiva (art. 31.1.3.ª). -/
def ExcluidaDeObjetiva (l : LimitesObjetiva) (v : VolumenesObjetiva)
    (determinaAlgunaPorEstimacionDirecta desarrollaFueraDelAmbito : Bool) : Prop :=
  exclusionObjetiva l v determinaAlgunaPorEstimacionDirecta desarrollaFueraDelAmbito = true

instance (l : LimitesObjetiva) (v : VolumenesObjetiva)
    (determinaAlgunaPorEstimacionDirecta desarrollaFueraDelAmbito : Bool) :
    Decidable (ExcluidaDeObjetiva l v determinaAlgunaPorEstimacionDirecta
      desarrollaFueraDelAmbito) := by
  unfold ExcluidaDeObjetiva
  infer_instance

example : exclusionObjetiva (limitesVigentes 2026)
    { rendimientosNoAgricolas := euros 250000 } false false = false := by decide
example : exclusionObjetiva (limitesVigentes 2026)
    { rendimientosNoAgricolas := euros 250001 } false false = true := by decide
example : exclusionObjetiva (limitesVigentes 2026)
    { rendimientosConFacturaAEmpresario := euros 125001 } false false = true := by decide
example : exclusionObjetiva (limitesVigentes 2026)
    { rendimientosAgricolas := euros 250001 } false false = true := by decide
example : exclusionObjetiva (limitesVigentes 2026)
    { comprasBienesYServicios := euros 250001 } false false = true := by decide
example : exclusionObjetiva (limitesVigentes 2026)
    { rendimientosNoAgricolas := euros 200000 } false false = false := by decide
example : exclusionObjetiva limitesArt31
    { rendimientosNoAgricolas := euros 200000 } false false = true := by decide
example : exclusionObjetiva (limitesVigentes 2026) {} true false = true := by decide
example : exclusionObjetiva (limitesVigentes 2026) {} false true = true := by decide
example : ExcluidaDeObjetiva (limitesVigentes 2026)
    { rendimientosNoAgricolas := euros 260000 } false false := by decide
example : ¬ ExcluidaDeObjetiva (limitesVigentes 2026)
    { rendimientosNoAgricolas := euros 249999 } false false := by decide

/-- [LIRPF 31.1.3.ª] Los límites se entienden superados solo si el volumen es estrictamente mayor:
un volumen igual o inferior al límite no excluye. -/
theorem limite_no_excluye_por_igualdad (l : LimitesObjetiva) (v : VolumenesObjetiva)
    (h1 : ¬l.noAgricolasGanaderasForestales < v.rendimientosNoAgricolas)
    (h2 : ¬l.conObligacionDeFacturaAEmpresario < v.rendimientosConFacturaAEmpresario)
    (h3 : ¬l.agricolasGanaderasForestales < v.rendimientosAgricolas)
    (h4 : ¬l.comprasBienesYServicios < v.comprasBienesYServicios) :
    exclusionObjetiva l v false false = false := by
  simp [exclusionObjetiva, superaLimite, h1, h2, h3, h4]

/-- [LIRPF 31.1.3.ª.a)] Determinar el rendimiento de alguna actividad por estimación directa excluye
de la objetiva. -/
theorem exclusion_por_estimacionDirecta (l : LimitesObjetiva) (v : VolumenesObjetiva)
    (fuera : Bool) : exclusionObjetiva l v true fuera = true := by
  simp [exclusionObjetiva]

/-- [LIRPF DT32] La disposición transitoria permite en 2026 los 250.000 euros de rendimientos
íntegros no agrícolas que el texto del art. 31 no permitiría. -/
theorem dt32_amplia_el_limite_en_2026 :
    exclusionObjetiva (limitesVigentes 2026) { rendimientosNoAgricolas := euros 200000 } false
        false = false ∧
      exclusionObjetiva limitesArt31 { rendimientosNoAgricolas := euros 200000 } false false =
        true := by
  decide

/-- [LIRPF 31.1.3.ª.b)] Operaciones del cónyuge, descendientes, ascendientes y entidades en
atribución que se computan con las del contribuyente. -/
structure OperacionesDelGrupo where
  /-- Importe de las operaciones. -/
  importe : Centimos := 0
  /-- Actividades idénticas o similares: mismo grupo en el Impuesto sobre Actividades Económicas. -/
  identicaOSimilarMismoGrupoIAE : Bool := false
  /-- Dirección común compartiendo medios personales o materiales. -/
  direccionComun : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 31.1.3.ª.b)] Solo se computan las operaciones que sean de actividades idénticas o
similares y con dirección común. -/
def computaConLasPropias (o : OperacionesDelGrupo) : Bool :=
  o.identicaOSimilarMismoGrupoIAE && o.direccionComun

/-- [LIRPF 31.1.3.ª.b)] Volumen de rendimientos íntegros de la actividad más el de las operaciones
del grupo familiar que se computan. -/
def volumenConGrupo (propias : Centimos) (grupo : List OperacionesDelGrupo) : Centimos :=
  grupo.foldl (fun acc o => if computaConLasPropias o then acc + o.importe else acc) propias

example : volumenConGrupo (euros 100000) [] = euros 100000 := by decide
example : volumenConGrupo (euros 100000)
    [{ importe := euros 200000, identicaOSimilarMismoGrupoIAE := true, direccionComun := true }] =
    euros 300000 := by decide
example : volumenConGrupo (euros 100000)
    [{ importe := euros 200000, identicaOSimilarMismoGrupoIAE := true, direccionComun := false }] =
    euros 100000 := by decide

/-- [LIRPF 31.1.3.ª.b)] Sin lista de operaciones del grupo, el volumen es el propio. -/
theorem volumenConGrupo_nil (propias : Centimos) : volumenConGrupo propias [] = propias := rfl

/-- [LIRPF 31.1.3.ª.b)] Sin dirección común, las operaciones del grupo no elevan el volumen
computable y no pueden provocar la exclusión. -/
theorem grupo_sin_direccionComun (propias : Centimos) (o : OperacionesDelGrupo)
    (h : o.direccionComun = false) : volumenConGrupo propias [o] = propias := by
  simp [volumenConGrupo, computaConLasPropias, h]

/-- [LIRPF 31.1.3.ª.b)] La elevación al año se aplica al volumen de ingresos de una actividad
iniciada en el año inmediato anterior; el texto no fija la fórmula y aquí se extrapola linealmente
con un año de 365 días. -/
def elevarAlAnio (importe : Centimos) (diasEjercicio : Nat) : Centimos :=
  if diasEjercicio = 0 then importe else importe * 365 / diasEjercicio

example : elevarAlAnio (euros 40000) 365 = euros 40000 := by decide
example : elevarAlAnio (euros 40000) 180 = eurosC 81111 11 := by decide
example : elevarAlAnio (euros 10000) 0 = euros 10000 := by decide

/-- [LIRPF 31.1.3.ª.b)] Si la actividad duró el año completo, no hay nada que elevar. -/
theorem elevarAlAnio_anioCompleto (i : Centimos) : elevarAlAnio i 365 = i := by
  unfold elevarAlAnio
  rw [ite_eq_right (by decide)]
  simp

/-- [LIRPF 31.1.1.ª] Los contribuyentes que reúnen las circunstancias de la estimación objetiva
determinan sus rendimientos conforme al método, salvo que renuncien. -/
def aplicaObjetivaSalvoRenuncia (reuneLasCircunstancias renuncia : Bool) : Bool :=
  reuneLasCircunstancias && !renuncia

/-- [LIRPF 31.1.2.ª] La estimación objetiva se aplica conjuntamente con los regímenes especiales del
IVA o del IGIC cuando así lo determine el reglamento. -/
def aplicaConjuntaConIVA (loDeterminaElReglamento : Bool) : Bool :=
  loDeterminaElReglamento

/-- [LIRPF 31.1.5.ª] La renuncia o exclusión obliga a determinar el rendimiento por estimación
directa durante los tres años siguientes. -/
def obligaEstimacionDirecta (anioRenunciaOExclusion anioConsultado : Nat) : Bool :=
  enLosTresAniosSiguientes
    { anioRenunciaOExclusion := anioRenunciaOExclusion, anioConsultado := anioConsultado }

example : aplicaObjetivaSalvoRenuncia true false = true := by decide
example : aplicaObjetivaSalvoRenuncia true true = false := by decide
example : aplicaConjuntaConIVA false = false := by decide
example : obligaEstimacionDirecta 2026 2027 = true := by decide
example : obligaEstimacionDirecta 2026 2029 = true := by decide
example : obligaEstimacionDirecta 2026 2030 = false := by decide

/-- [LIRPF 31.1.5.ª] La obligación de estimación directa alcanza hasta el tercer año siguiente. -/
theorem renuncia_obliga_tresAnios (a b : Nat) (h : obligaEstimacionDirecta a b = true) :
    b ≤ a + 3 :=
  tresAnios_alcanzan_hasta_elTercero _ h

/-- [LIRPF 31.2] y [LIRPF 31.2.2.ª] El rendimiento neto en estimación objetiva se calcula con los
signos, índices o módulos, y la diferencia con el rendimiento real no se grava. -/
def rendimientoObjetiva (modulos _rendimientoReal : Centimos) : Centimos :=
  modulos

/-- [LIRPF 31.2.2.ª] La aplicación del método no puede dar lugar al gravamen de las ganancias
patrimoniales que resultarían de la diferencia entre el rendimiento real y el de los módulos. -/
theorem objetiva_independiente_delRendimientoReal (m r s : Centimos) :
    rendimientoObjetiva m r = rendimientoObjetiva m s := rfl

/-- [LIRPF 31.2.2.ª] El rendimiento gravado coincide con el de los módulos, sea cual sea el real. -/
theorem objetiva_es_elModulo (m r : Centimos) : rendimientoObjetiva m r = m := rfl

/-! ## Art. 32. Reducciones -/

/-- [LIRPF 32.1] Rendimiento neto con período de generación superior a dos años o calificado
reglamentariamente como obtenido de forma notoriamente irregular en el tiempo. -/
structure RendimientoIrregular where
  /-- [LIRPF 32.1] Período de generación, en meses. -/
  periodoGeneracionMeses : Nat := 0
  /-- [LIRPF 32.1] y [RIRPF 25] Calificación reglamentaria como notoriamente irregular. -/
  notoriamenteIrregular : Bool := false
  /-- [LIRPF 32.1] Se imputa en un único período impositivo. -/
  imputadoEnUnicoPeriodoImpositivo : Bool := true
  /-- [LIRPF 32.1] Procede de una actividad que de forma regular o habitual obtiene este tipo de
  rendimientos. -/
  procedeDeActividadHabitual : Bool := false
  /-- Rendimiento neto. -/
  rendimientoNeto : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 32.1] Base máxima de la reducción: 300.000 euros anuales. -/
def baseMaximaReduccion32_1 : Centimos := euros 300000

/-- [LIRPF 32.1] Porcentaje de reducción: 30 por ciento. -/
def porcentajeReduccion32_1 : Nat := 30

/-- [LIRPF 32.1] «Dos años» en meses: 24. -/
def mesesDosAnios : Nat := 24

/-- [LIRPF 32.1] Se cumple el supuesto cuando el período de generación supera dos años o el
rendimiento es notoriamente irregular, se imputa en un único período y no procede de una actividad
que habitualmente obtiene este tipo de rendimientos. -/
def cumpleReduccion32_1 (r : RendimientoIrregular) : Bool :=
  (decide (mesesDosAnios < r.periodoGeneracionMeses) || r.notoriamenteIrregular) &&
  r.imputadoEnUnicoPeriodoImpositivo && !r.procedeDeActividadHabitual

/-- [LIRPF 32.1] Base sobre la que se aplica la reducción: el rendimiento neto con el tope de
300.000 euros anuales. -/
def baseReduccion32_1 (r : RendimientoIrregular) : Centimos :=
  if cumpleReduccion32_1 r then minCentimos r.rendimientoNeto baseMaximaReduccion32_1 else 0

/-- [LIRPF 32.1] Reducción del 30 por ciento sobre la base máxima de 300.000 euros. -/
def reduccion32_1 (r : RendimientoIrregular) : Centimos :=
  aplicarPorcentaje (baseReduccion32_1 r) porcentajeReduccion32_1

example : reduccion32_1 { periodoGeneracionMeses := 36, rendimientoNeto := euros 100000 } =
    euros 30000 := by decide
example : reduccion32_1 { periodoGeneracionMeses := 36, rendimientoNeto := euros 400000 } =
    euros 90000 := by decide
example : reduccion32_1 { periodoGeneracionMeses := 24, rendimientoNeto := euros 100000 } = 0 := by
  decide
example : reduccion32_1 { notoriamenteIrregular := true, rendimientoNeto := euros 100000 } =
    euros 30000 := by decide
example :
    reduccion32_1
      { periodoGeneracionMeses := 36, procedeDeActividadHabitual := true,
        rendimientoNeto := euros 100000 } = 0 := by decide
example :
    reduccion32_1
      { periodoGeneracionMeses := 36, imputadoEnUnicoPeriodoImpositivo := false,
        rendimientoNeto := euros 100000 } = 0 := by decide

/-- [LIRPF 32.1] La reducción por rendimientos irregulares nunca supera los 90.000 euros, que es el
30 por ciento de la base máxima de 300.000. -/
theorem reduccion32_1_le (r : RendimientoIrregular) : reduccion32_1 r ≤ euros 90000 := by
  unfold reduccion32_1 baseReduccion32_1
  split
  · exact Nat.le_trans (aplicarPorcentaje_monoBase 30 (minCentimos_le_der _ _)) (by decide)
  · exact Nat.zero_le _

/-- [LIRPF 32.1] Un rendimiento de una actividad que habitualmente obtiene rendimientos irregulares
no se reduce. -/
theorem reduccion32_1_habitual (r : RendimientoIrregular)
    (h : r.procedeDeActividadHabitual = true) : reduccion32_1 r = 0 := by
  simp [reduccion32_1, baseReduccion32_1, cumpleReduccion32_1, aplicarPorcentaje, h]

/-- [LIRPF 32.1] Un período de generación de dos años exactos no da derecho a la reducción por esa
sola vía: el texto exige que el período sea superior a dos años. La calificación reglamentaria como
notoriamente irregular en el tiempo es un título distinto y se excluye aquí. -/
theorem reduccion32_1_dosAniosExactos (r : RendimientoIrregular)
    (h : r.periodoGeneracionMeses = 24) (hn : r.notoriamenteIrregular = false) :
    cumpleReduccion32_1 r = false := by
  simp [cumpleReduccion32_1, h, hn, mesesDosAnios]

/-! ### Art. 32.2. Reducciones para los rendimientos netos de actividades económicas -/

/-- [LIRPF 32.2.1.º] Reducción básica: 2.000 euros. -/
def reduccionBasica32_2 : Centimos := euros 2000

/-- [LIRPF 32.2.1.º.a)] Umbral superior de rendimientos netos: 19.747,5 euros. -/
def umbralRendimientos32_2 : Centimos := eurosC 19747 50

/-- [LIRPF 32.2.1.º.a).a)] Umbral inferior de rendimientos netos: 14.047,5 euros. -/
def umbralInferior32_2 : Centimos := eurosC 14047 50

/-- [LIRPF 32.2.1.º.a).a)] Cuantía: 6.498 euros anuales. -/
def cuantia32_2A : Centimos := euros 6498

/-- [LIRPF 32.2.1.º.a).b)] Coeficiente de minoración: 1,14, en milésimas (`1140`). -/
def coeficiente32_2A : Nat := 1140

/-- [LIRPF 32.2.1.º.a)] Límite de las rentas distintas de las de actividades económicas: 6.500
euros, excluidas las exentas. -/
def limiteOtrasRentas32_2 : Centimos := euros 6500

/-- [LIRPF 32.2.1.º.b)] Reducción por discapacidad: 3.500 euros anuales. -/
def cuantiaDiscapacidad32_2 : Centimos := euros 3500

/-- [LIRPF 32.2.1.º.b)] Reducción con ayuda de terceras personas, movilidad reducida o grado igual o
superior al 65 por ciento: 7.750 euros anuales. -/
def cuantiaDiscapacidadAgravable32_2 : Centimos := euros 7750

/-- [LIRPF 32.2.1.º] Datos del contribuyente para los adicionales. -/
structure DatosReduccion32_2 where
  /-- Rendimiento neto de actividades económicas. -/
  rendimientoNetoAE : Centimos := 0
  /-- Rentas no exentas distintas de las de actividades económicas. -/
  otrasRentasNoExentasDistintas : Centimos := 0
  /-- Grado de discapacidad reconocido. -/
  discapacidad : GradoDiscapacidad := .ninguna
  /-- Acredita necesitar ayuda de terceras personas o movilidad reducida. -/
  necesitaAyudaOMovilidadReducida : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 32.2.1.º.a)] Adicional de la letra a): 6.498 euros, o 6.498 menos 1,14 por la diferencia
sobre 14.047,5 euros, si los rendimientos netos son inferiores a 19.747,5 euros y no hay rentas
distintas de las de actividades económicas superiores a 6.500 euros. -/
def adicional32_2A (d : DatosReduccion32_2) : Centimos :=
  if decide (d.rendimientoNetoAE < umbralRendimientos32_2) &&
      decide (d.otrasRentasNoExentasDistintas ≤ limiteOtrasRentas32_2) then
    if d.rendimientoNetoAE ≤ umbralInferior32_2 then cuantia32_2A
    else cuantia32_2A - aplicarMilesimas (d.rendimientoNetoAE - umbralInferior32_2) coeficiente32_2A
  else 0

/-- [LIRPF 32.2.1.º.b)] Adicional de la letra b): 3.500 euros, o 7.750 euros si acredita necesitar
ayuda de terceras personas o movilidad reducida o tiene un grado igual o superior al 65 por
ciento. -/
def adicional32_2B (d : DatosReduccion32_2) : Centimos :=
  if !d.discapacidad.esDiscapacitado then 0
  else if d.discapacidad = .grado65OMas then cuantiaDiscapacidadAgravable32_2
  else if d.necesitaAyudaOMovilidadReducida then cuantiaDiscapacidadAgravable32_2
  else cuantiaDiscapacidad32_2

/-- [LIRPF 32.2.1.º] Adicionales del apartado 2, acumulados o no según el criterio. -/
def adicional32_2 (c : Criterios) (d : DatosReduccion32_2) : Centimos :=
  if c.acumulaAdicionales32_2 then adicional32_2A d + adicional32_2B d
  else max (adicional32_2A d) (adicional32_2B d)

example : adicional32_2A { rendimientoNetoAE := euros 10000 } = euros 6498 := by decide
example : adicional32_2A { rendimientoNetoAE := euros 20000 } = 0 := by decide
example :
    adicional32_2A
      { rendimientoNetoAE := euros 10000, otrasRentasNoExentasDistintas := euros 8000 } = 0 := by
  decide
example : adicional32_2A { rendimientoNetoAE := euros 15000 } = eurosC 5412 15 := by decide
example : adicional32_2A { rendimientoNetoAE := eurosC 19747 49 } = 2 := by decide
example : adicional32_2B { discapacidad := .grado33 } = euros 3500 := by decide
example : adicional32_2B { discapacidad := .grado65OMas } = euros 7750 := by decide
example :
    adicional32_2B { discapacidad := .grado33, necesitaAyudaOMovilidadReducida := true } =
      euros 7750 := by decide
example : adicional32_2B {} = 0 := by decide
example : adicional32_2 {} { rendimientoNetoAE := euros 10000, discapacidad := .grado33 } =
    euros 9998 := by decide
example : adicional32_2 { acumulaAdicionales32_2 := false }
    { rendimientoNetoAE := euros 10000, discapacidad := .grado33 } = euros 6498 := by decide

/-- [LIRPF 32.2.1.º.a)] El adicional de la letra a) se anula en el umbral de 19.747,5 euros, que el
texto excluye al exigir rendimientos «inferiores», y justo por debajo la fórmula deja 2 céntimos por
el truncamiento del producto (1,14 × 5.699,99 = 6.497,9886 euros).
Caso: 19.747,49 euros de rendimiento neto dan 0,02 euros de adicional; 19.747,50 euros, nada.
Fuente: LIRPF art. 32.2.1.º.a).b) (BOE-A-2006-20764): «comprendidos entre 14.047,5 y 19.747,5
euros». -/
theorem adicional32_2A_umbral :
    adicional32_2A { rendimientoNetoAE := eurosC 19747 49 } = 2 := by decide

/-- [LIRPF 32.2.1.º.a)] En el umbral exacto de 19.747,5 euros el adicional es cero, porque el
precepto lo reserva a los rendimientos «inferiores». -/
theorem adicional32_2A_en_el_umbral :
    adicional32_2A { rendimientoNetoAE := eurosC 19747 50 } = 0 := by decide

/-- [LIRPF 32.2.1.º.a)] Con rentas distintas de las de actividades económicas por encima de 6.500
euros no hay adicional de la letra a), aunque el rendimiento neto sea bajo. -/
theorem adicional32_2A_otrasRentas (d : DatosReduccion32_2)
    (h : limiteOtrasRentas32_2 < d.otrasRentasNoExentasDistintas) : adicional32_2A d = 0 := by
  have hnot : ¬d.otrasRentasNoExentasDistintas ≤ limiteOtrasRentas32_2 :=
    Nat.not_le_of_gt h
  simp [adicional32_2A, hnot]

/-- [LIRPF 32.2.1.º.b)] Sin discapacidad no hay adicional de la letra b). -/
theorem adicional32_2B_sin_discapacidad (d : DatosReduccion32_2)
    (h : d.discapacidad.esDiscapacitado = false) : adicional32_2B d = 0 := by
  simp [adicional32_2B, h]

/-- [LIRPF 32.2.1.º.b)] Con grado igual o superior al 65 por ciento el adicional es de 7.750 euros,
sin necesidad de acreditar ayuda ni movilidad reducida. -/
theorem adicional32_2B_grado65 (d : DatosReduccion32_2) (h : d.discapacidad = .grado65OMas) :
    adicional32_2B d = cuantiaDiscapacidadAgravable32_2 := by
  simp [adicional32_2B, h, GradoDiscapacidad.esDiscapacitado]

/-! #### Art. 32.2.2.º Requisitos -/

/-- [LIRPF 32.2.2.º] Supuesto del contribuyente a efectos de los requisitos. -/
structure SupuestoReduccion32_2 where
  /-- [LIRPF 32.2.2.º.a)] Método de determinación del rendimiento neto. -/
  metodo : MetodoDeterminacion := .estimacionDirectaNormal
  /-- [LIRPF 32.2.2.º.a)] Aplica la regla 4.ª del art. 30.2 (gastos de difícil justificación). -/
  aplicaRegla4Art30_2 : Bool := false
  /-- [LIRPF 32.2.2.º.b)] Todas las entregas y prestaciones se hacen a una única persona no
  vinculada. -/
  unicoClienteNoVinculado : Bool := false
  /-- [LIRPF 32.2.2.º.b)] Es trabajador autónomo económicamente dependiente y su cliente no es una
  entidad vinculada. -/
  tradeConClienteNoVinculado : Bool := false
  /-- [LIRPF 32.2.2.º.c)] Conjunto de gastos deducibles de todas las actividades. -/
  gastosDeducibles : Centimos := 0
  /-- [LIRPF 32.2.2.º.c)] Rendimientos íntegros declarados. -/
  rendimientosIntegrosDeclarados : Centimos := 0
  /-- [LIRPF 32.2.2.º.d)] Cumple las obligaciones formales, de información, control y verificación. -/
  obligacionesFormalesCumplidas : Bool := true
  /-- [LIRPF 32.2.2.º.e)] Rendimientos del trabajo distintos de las prestaciones. -/
  rendimientosTrabajoDistintosDePrestaciones : Centimos := 0
  /-- [LIRPF 32.2.2.º.e)] Prestaciones por desempleo o del art. 17.2.a). -/
  prestacionesDesempleoOArt17_2a : Centimos := 0
  /-- [LIRPF 32.2.2.º.f)] Ingresos sujetos a retención o ingreso a cuenta. -/
  ingresosConRetencion : Centimos := 0
  /-- [LIRPF 32.2.2.º.f)] Ingresos del período impositivo. -/
  ingresosTotales : Centimos := 0
  /-- [LIRPF 32.2.2.º.g)] Realiza actividad económica a través de una entidad en régimen de
  atribución de rentas. -/
  actividadPorEntidadEnAtribucion : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 32.2.2.º.a)] Métodos que permiten la reducción: la estimación directa en sus dos
modalidades. -/
def admiteReduccion32_2 : MetodoDeterminacion → Bool
  | .estimacionDirectaNormal => true
  | .estimacionDirectaSimplificada => true
  | _ => false

/-- [LIRPF 32.2.2.º.a)] La reducción es incompatible con la regla 4.ª del art. 30.2 cuando el
rendimiento se determina por la modalidad simplificada. -/
def incompatibleConRegla4 (m : MetodoDeterminacion) (aplicaRegla4 : Bool) : Bool :=
  match m with
  | .estimacionDirectaSimplificada => aplicaRegla4
  | _ => false

/-- [LIRPF 32.2.2.º.a)] Requisito de método: estimación directa y, en la simplificada,
incompatibilidad con los gastos de difícil justificación. -/
def cumpleRequisitoA (s : SupuestoReduccion32_2) : Bool :=
  admiteReduccion32_2 s.metodo && !incompatibleConRegla4 s.metodo s.aplicaRegla4Art30_2

/-- [LIRPF 32.2.2.º.b)] Requisito de cliente único no vinculado o de trabajador autónomo
económicamente dependiente con cliente no vinculado. -/
def cumpleRequisitoB (s : SupuestoReduccion32_2) : Bool :=
  s.unicoClienteNoVinculado || s.tradeConClienteNoVinculado

/-- [LIRPF 32.2.2.º.c)] El conjunto de gastos deducibles no puede exceder del 30 por ciento de los
rendimientos íntegros declarados. -/
def cumpleRequisitoC (s : SupuestoReduccion32_2) : Bool :=
  decide (s.gastosDeducibles ≤ aplicarPorcentaje s.rendimientosIntegrosDeclarados 30)

/-- [LIRPF 32.2.2.º.e)] Sin rendimientos del trabajo, salvo prestaciones por desempleo o del art.
17.2.a) que no superen 4.000 euros anuales. -/
def cumpleRequisitoE (s : SupuestoReduccion32_2) : Bool :=
  decide (s.rendimientosTrabajoDistintosDePrestaciones = 0) &&
  decide (s.prestacionesDesempleoOArt17_2a ≤ euros 4000)

/-- [LIRPF 32.2.2.º.f)] Al menos el 70 por ciento de los ingresos deben estar sujetos a retención o
ingreso a cuenta. -/
def cumpleRequisitoF (s : SupuestoReduccion32_2) : Bool :=
  decide (aplicarPorcentaje s.ingresosTotales 70 ≤ s.ingresosConRetencion)

/-- [LIRPF 32.2.2.º] Concurrencia de todos los requisitos del número 2.º -/
def CumpleRequisitos32_2 (s : SupuestoReduccion32_2) : Prop :=
  cumpleRequisitoA s = true ∧ cumpleRequisitoB s = true ∧ cumpleRequisitoC s = true ∧
    s.obligacionesFormalesCumplidas = true ∧ cumpleRequisitoE s = true ∧
      cumpleRequisitoF s = true ∧ s.actividadPorEntidadEnAtribucion = false

instance (s : SupuestoReduccion32_2) : Decidable (CumpleRequisitos32_2 s) := by
  unfold CumpleRequisitos32_2
  infer_instance

/-- [LIRPF 32.2.2.º] Versión decidible de la concurrencia de requisitos. -/
def cumpleRequisitos32_2 (s : SupuestoReduccion32_2) : Bool :=
  decide (CumpleRequisitos32_2 s)

/-- [LIRPF 32.2.2.º] Supuesto que cumple todos los requisitos, para los casos de prueba. -/
def supuestoQueCumple : SupuestoReduccion32_2 :=
  { metodo := .estimacionDirectaSimplificada
    unicoClienteNoVinculado := true
    gastosDeducibles := euros 2000
    rendimientosIntegrosDeclarados := euros 20000
    ingresosConRetencion := euros 20000
    ingresosTotales := euros 20000 }

example : cumpleRequisitos32_2 supuestoQueCumple = true := by decide
example : CumpleRequisitos32_2 supuestoQueCumple := by decide
example : cumpleRequisitoA { metodo := .estimacionObjetiva } = false := by decide
example : cumpleRequisitoA { metodo := .estimacionIndirecta } = false := by decide
example : cumpleRequisitoA
    { metodo := .estimacionDirectaNormal, aplicaRegla4Art30_2 := true } = true := by decide
example : cumpleRequisitoA
    { metodo := .estimacionDirectaSimplificada, aplicaRegla4Art30_2 := true } = false := by decide
example : cumpleRequisitoB { tradeConClienteNoVinculado := true } = true := by decide
example : cumpleRequisitoC
    { gastosDeducibles := euros 3000, rendimientosIntegrosDeclarados := euros 10000 } = true := by
  decide
example : cumpleRequisitoC
    { gastosDeducibles := euros 3001, rendimientosIntegrosDeclarados := euros 10000 } = false := by
  decide
example : cumpleRequisitoE { prestacionesDesempleoOArt17_2a := euros 4000 } = true := by decide
example : cumpleRequisitoE { prestacionesDesempleoOArt17_2a := euros 4001 } = false := by decide
example : cumpleRequisitoE { rendimientosTrabajoDistintosDePrestaciones := euros 1 } = false := by
  decide
example : cumpleRequisitoF
    { ingresosConRetencion := euros 7000, ingresosTotales := euros 10000 } = true := by decide
example : cumpleRequisitoF
    { ingresosConRetencion := euros 6999, ingresosTotales := euros 10000 } = false := by decide
example : cumpleRequisitos32_2 { supuestoQueCumple with actividadPorEntidadEnAtribucion := true } =
    false := by decide
example : cumpleRequisitos32_2 { supuestoQueCumple with metodo := .estimacionObjetiva } = false := by
  decide

/-- [LIRPF 32.2.2.º.a)] Los requisitos del número 2.º solo se cumplen en la estimación directa. -/
theorem requisitos_exigen_estimacionDirecta (s : SupuestoReduccion32_2)
    (h : CumpleRequisitos32_2 s) : s.metodo.esEstimacionDirecta = true := by
  have hA : cumpleRequisitoA s = true := h.1
  unfold cumpleRequisitoA at hA
  cases hm : s.metodo <;>
    simp_all [admiteReduccion32_2, incompatibleConRegla4, MetodoDeterminacion.esEstimacionDirecta]

/-- [LIRPF 32.2.2.º.a)] En la modalidad simplificada, quien cumple los requisitos no aplica la
regla 4.ª del art. 30.2: no se acumulan la reducción y los gastos de difícil justificación. -/
theorem requisitos_excluyen_regla4 (s : SupuestoReduccion32_2)
    (h : CumpleRequisitos32_2 s) (hm : s.metodo = .estimacionDirectaSimplificada) :
    s.aplicaRegla4Art30_2 = false := by
  have hA : cumpleRequisitoA s = true := h.1
  unfold cumpleRequisitoA at hA
  rw [hm] at hA
  simpa [admiteReduccion32_2, incompatibleConRegla4] using hA

/-- [LIRPF 32.2.2.º.g)] Quien realiza la actividad a través de una entidad en atribución de rentas no
cumple los requisitos. -/
theorem requisitos_excluyen_entidadEnAtribucion (s : SupuestoReduccion32_2)
    (h : s.actividadPorEntidadEnAtribucion = true) : ¬CumpleRequisitos32_2 s := by
  intro hc
  have hg : s.actividadPorEntidadEnAtribucion = false := hc.2.2.2.2.2.2
  rw [h] at hg
  exact Bool.noConfusion hg

/-! #### Art. 32.2.3.º Reducción para rentas no exentas inferiores a 12.000 euros -/

/-- [LIRPF 32.2.3.º] Límite de rentas no exentas: 12.000 euros, incluidas las de la propia
actividad. -/
def limiteRentas32_2_3 : Centimos := euros 12000

/-- [LIRPF 32.2.3.º.a)] Umbral de 8.000 euros anuales. -/
def umbralRentas32_2_3 : Centimos := euros 8000

/-- [LIRPF 32.2.3.º.a)] Cuantía: 1.620 euros anuales. -/
def cuantia32_2_3 : Centimos := euros 1620

/-- [LIRPF 32.2.3.º.b)] Coeficiente de minoración: 0,405, en milésimas (`405`). -/
def coeficiente32_2_3 : Nat := 405

/-- [LIRPF 32.2.3.º] Límite conjunto con la reducción del art. 20: 3.700 euros. -/
def limiteConjuntoArt20 : Centimos := euros 3700

/-- [LIRPF 32.2.3.º] Cuando no se cumplen los requisitos del número 2.º, los contribuyentes con
rentas no exentas inferiores a 12.000 euros reducen 1.620 euros, o 1.620 menos 0,405 por la
diferencia sobre 8.000 euros, con el límite conjunto de 3.700 euros junto con el art. 20. -/
def reduccion32_2_3 (rentasNoExentas reduccionArt20 : Centimos) : Centimos :=
  if limiteRentas32_2_3 ≤ rentasNoExentas then 0
  else if rentasNoExentas ≤ umbralRentas32_2_3 then
    minCentimos cuantia32_2_3 (limiteConjuntoArt20 - reduccionArt20)
  else
    minCentimos
      (cuantia32_2_3 - aplicarMilesimas (rentasNoExentas - umbralRentas32_2_3) coeficiente32_2_3)
      (limiteConjuntoArt20 - reduccionArt20)

example : reduccion32_2_3 (euros 7000) 0 = euros 1620 := by decide
example : reduccion32_2_3 (euros 8000) 0 = euros 1620 := by decide
example : reduccion32_2_3 (euros 10000) 0 = euros 810 := by decide
example : reduccion32_2_3 (euros 12000) 0 = 0 := by decide
example : reduccion32_2_3 (euros 12001) 0 = 0 := by decide
example : reduccion32_2_3 (euros 7000) (euros 3000) = euros 700 := by decide
example : reduccion32_2_3 (euros 7000) (euros 3700) = 0 := by decide

/-- [LIRPF 32.2.3.º] La reducción del número 3.º nunca supera los 1.620 euros. -/
theorem reduccion32_2_3_le (re art20 : Centimos) : reduccion32_2_3 re art20 ≤ euros 1620 := by
  unfold reduccion32_2_3
  split
  · exact Nat.zero_le _
  · split
    · exact minCentimos_le_izq _ _
    · exact Nat.le_trans (minCentimos_le_izq _ _) (Nat.sub_le _ _)

/-- [LIRPF 32.2.3.º] Con rentas no exentas de 12.000 euros o más no hay reducción del número 3.º -/
theorem reduccion32_2_3_sin_derecho (re art20 : Centimos) (h : limiteRentas32_2_3 ≤ re) :
    reduccion32_2_3 re art20 = 0 := by
  unfold reduccion32_2_3
  rw [ite_eq_left h]

/-- [LIRPF 32.2.3.º] La reducción del número 3.º, sumada a la del art. 20, no supera los 3.700
euros. El límite se enuncia sobre la reducción del art. 20 cuando esta no agota por sí sola los
3.700 euros, que es el único caso en que queda margen para la del número 3.º; si ya los alcanza, la
del número 3.º es cero (`reduccion32_2_3_sin_margen`) y nada hay que sumar.
Caso: rentas no exentas de 7.000 euros y reducción del art. 20 de 3.000 euros: la del número 3.º se
corta en 700 euros y la suma queda en 3.700; con 4.000 euros de art. 20 —por encima de los 3.700,
como permite el art. 20, que llega a 7.302— el número 3.º no reduce nada.
Fuente: LIRPF art. 32.2.3.º (BOE-A-2006-20764): «La reducción prevista en este número 3.º
conjuntamente con la reducción prevista en el artículo 20 de esta Ley no podrá exceder de 3.700
euros», y art. 20 (cuantías de hasta 7.302 euros). -/
theorem reduccion32_2_3_limiteConjunto (re art20 : Centimos) (h : art20 ≤ limiteConjuntoArt20) :
    reduccion32_2_3 re art20 + art20 ≤ limiteConjuntoArt20 := by
  have hmin : ∀ x : Centimos,
      minCentimos x (limiteConjuntoArt20 - art20) + art20 ≤ limiteConjuntoArt20 := by
    intro x
    exact Nat.le_trans (Nat.add_le_add_right (minCentimos_le_der x _) art20)
      (Nat.le_of_eq (Nat.sub_add_cancel h))
  unfold reduccion32_2_3
  split
  · simpa using h
  · split
    · exact hmin _
    · exact hmin _

/-- [LIRPF 32.2.3.º] Si la reducción del art. 20 ya alcanza los 3.700 euros no queda margen: la del
número 3.º es cero. -/
theorem reduccion32_2_3_sin_margen (re art20 : Centimos)
    (h20 : limiteConjuntoArt20 ≤ art20) : reduccion32_2_3 re art20 = 0 := by
  unfold reduccion32_2_3
  split
  · rfl
  · split
    · rw [Nat.sub_eq_zero_of_le h20]
      exact Nat.le_zero.mp (minCentimos_le_der _ _)
    · rw [Nat.sub_eq_zero_of_le h20]
      exact Nat.le_zero.mp (minCentimos_le_der _ _)

/-- [LIRPF 32.2] Reducción del apartado 2: la del número 1.º cuando se cumplen sus requisitos, con
los adicionales, o la del número 3.º cuando no; el saldo no puede ser negativo ([LIRPF 32.2.4.º]). -/
def reduccion32_2 (c : Criterios) (s : SupuestoReduccion32_2) (d : DatosReduccion32_2)
    (rentasNoExentas reduccionArt20 : Centimos) : Centimos :=
  minCentimos
    (if cumpleRequisitos32_2 s then reduccionBasica32_2 + adicional32_2 c d
     else reduccion32_2_3 rentasNoExentas reduccionArt20)
    d.rendimientoNetoAE

/-- [LIRPF 32.2.4.º] El saldo resultante de aplicar las reducciones del apartado 2 no puede ser
negativo: la reducción se corta en el rendimiento neto. -/
theorem reduccion32_2_no_negativa (c : Criterios) (s : SupuestoReduccion32_2)
    (d : DatosReduccion32_2) (re art20 : Centimos) :
    reduccion32_2 c s d re art20 ≤ d.rendimientoNetoAE := by
  unfold reduccion32_2
  exact minCentimos_le_der _ _

example : reduccion32_2 {} supuestoQueCumple { rendimientoNetoAE := euros 10000 } 0 0 =
    euros 8498 := by decide
example : reduccion32_2 {} { metodo := .estimacionObjetiva }
    { rendimientoNetoAE := euros 10000 } (euros 7000) 0 = euros 1620 := by decide
example : reduccion32_2 {} supuestoQueCumple { rendimientoNetoAE := euros 1500 } 0 0 =
    euros 1500 := by decide
example : reduccion32_2 {} supuestoQueCumple
    { rendimientoNetoAE := euros 10000, discapacidad := .grado33 } 0 0 = euros 10000 := by decide

/-! #### Art. 32.3. Reducción por inicio de actividad económica -/

/-- [LIRPF 32.3] Actividad económica ejercida con anterioridad. -/
structure ActividadPrevia where
  /-- Se cesó en ella sin haber llegado a obtener rendimientos netos positivos desde su inicio. -/
  cesadaSinRendimientosNetosPositivos : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 32.3] Datos del inicio de actividad. -/
structure InicioDeActividad where
  /-- [LIRPF 32.3] Método de determinación del rendimiento. -/
  metodo : MetodoDeterminacion := .estimacionDirectaNormal
  /-- [LIRPF 32.3] Actividades económicas ejercidas antes del inicio. -/
  actividadesPrevias : List ActividadPrevia := []
  /-- [LIRPF 32.3] Período impositivo en que el rendimiento neto es positivo por primera vez. -/
  anioPrimerPeriodoPositivo : Nat := 0
  /-- [LIRPF 32.3] Período impositivo consultado. -/
  anioConsultado : Nat := 0
  /-- [LIRPF 32.3] Ingresos procedentes de la persona o entidad de la que se obtuvieron rendimientos
  del trabajo el año anterior al inicio. -/
  ingresosDelAntiguoEmpleador : Centimos := 0
  /-- [LIRPF 32.3] Ingresos totales del período impositivo. -/
  ingresosTotales : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 32.3] Porcentaje de reducción: 20 por ciento. -/
def porcentajeReduccion32_3 : Nat := 20

/-- [LIRPF 32.3] Base máxima de la reducción: 100.000 euros anuales. -/
def baseMaximaReduccion32_3 : Centimos := euros 100000

/-- [LIRPF 32.3] Solo cuenta como actividad previa la que no cesó sin rendimientos netos
positivos. -/
def cuentaComoActividadPrevia (a : ActividadPrevia) : Bool :=
  !a.cesadaSinRendimientosNetosPositivos

/-- [LIRPF 32.3] Se inicia una actividad económica cuando no se ejerció actividad económica alguna
en el año anterior al inicio, sin considerar las actividades cesadas sin rendimientos netos
positivos. -/
def esInicioDeActividad (previas : List ActividadPrevia) : Bool :=
  !previas.any cuentaComoActividadPrevia

/-- [LIRPF 32.3] La reducción se aplica en el primer período en que el rendimiento es positivo y en
el período impositivo siguiente. -/
def enVentanaDeInicio (i : InicioDeActividad) : Bool :=
  decide (i.anioConsultado = i.anioPrimerPeriodoPositivo ∨
    i.anioConsultado = i.anioPrimerPeriodoPositivo + 1)

/-- [LIRPF 32.3] La reducción no se aplica en el período en que más del 50 por ciento de los
ingresos proceden de una persona o entidad de la que se obtuvieron rendimientos del trabajo el año
anterior al inicio. -/
def excluidaPorAntiguoEmpleador (i : InicioDeActividad) : Bool :=
  decide (aplicarPB i.ingresosTotales 5000 < i.ingresosDelAntiguoEmpleador)

/-- [LIRPF 32.3] Reducción del 20 por ciento del rendimiento neto positivo, minorado por las
reducciones de los apartados 1 y 2, con base máxima de 100.000 euros, en el primer período positivo
y el siguiente, con las exclusiones del precepto. -/
def reduccion32_3 (i : InicioDeActividad) (rendimientoNetoPositivo reducciones32_1y2 : Centimos) :
    Centimos :=
  if !admiteReduccion32_2 i.metodo then 0
  else if !esInicioDeActividad i.actividadesPrevias then 0
  else if !enVentanaDeInicio i then 0
  else if excluidaPorAntiguoEmpleador i then 0
  else
    aplicarPorcentaje
      (minCentimos (rendimientoNetoPositivo - reducciones32_1y2) baseMaximaReduccion32_3)
      porcentajeReduccion32_3

example : reduccion32_3 { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026 }
    (euros 50000) 0 = euros 10000 := by decide
example : reduccion32_3 { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2027 }
    (euros 50000) 0 = euros 10000 := by decide
example : reduccion32_3 { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2028 }
    (euros 50000) 0 = 0 := by decide
example : reduccion32_3 { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026 }
    (euros 200000) 0 = euros 20000 := by decide
example : reduccion32_3 { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026 }
    (euros 50000) (euros 20000) = euros 6000 := by decide
example :
    reduccion32_3
      { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026,
        actividadesPrevias := [{ cesadaSinRendimientosNetosPositivos := false }] } (euros 50000) 0 =
      0 := by decide
example :
    reduccion32_3
      { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026,
        actividadesPrevias := [{ cesadaSinRendimientosNetosPositivos := true }] } (euros 50000) 0 =
      euros 10000 := by decide
example :
    reduccion32_3
      { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026,
        ingresosDelAntiguoEmpleador := euros 60000, ingresosTotales := euros 100000 } (euros 50000) 0 =
      0 := by decide
example :
    reduccion32_3
      { anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026,
        ingresosDelAntiguoEmpleador := euros 40000, ingresosTotales := euros 100000 } (euros 50000) 0 =
      euros 10000 := by decide
example :
    reduccion32_3
      { metodo := .estimacionObjetiva, anioPrimerPeriodoPositivo := 2026, anioConsultado := 2026 }
      (euros 50000) 0 = 0 := by decide

/-- [LIRPF 32.3] La reducción por inicio de actividad nunca supera los 20.000 euros, que es el 20 por
ciento de la base máxima de 100.000. -/
theorem reduccion32_3_le (i : InicioDeActividad) (r r12 : Centimos) :
    reduccion32_3 i r r12 ≤ euros 20000 := by
  have hbase : minCentimos (r - r12) baseMaximaReduccion32_3 ≤ euros 100000 := by
    refine Nat.le_trans (minCentimos_le_der _ _) ?_
    exact Nat.le_of_eq rfl
  unfold reduccion32_3
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · split
        · exact Nat.zero_le _
        · exact Nat.le_trans (aplicarPorcentaje_monoBase porcentajeReduccion32_3 hbase) (by decide)

/-- [LIRPF 32.3] Si en el año anterior al inicio se ejerció otra actividad económica que no cesó sin
rendimientos positivos, no hay inicio de actividad y no procede la reducción. -/
theorem sin_inicio_no_hay_reduccion (i : InicioDeActividad) (r r12 : Centimos)
    (hm : admiteReduccion32_2 i.metodo = true)
    (h : esInicioDeActividad i.actividadesPrevias = false) : reduccion32_3 i r r12 = 0 := by
  simp [reduccion32_3, hm, h]

/-- [LIRPF 32.3] Fuera de la ventana del primer período positivo y el siguiente no hay reducción. -/
theorem fuera_de_ventana_no_hay_reduccion (i : InicioDeActividad) (r r12 : Centimos)
    (hm : admiteReduccion32_2 i.metodo = true)
    (hi : esInicioDeActividad i.actividadesPrevias = true)
    (hv : enVentanaDeInicio i = false) : reduccion32_3 i r r12 = 0 := by
  simp [reduccion32_3, hm, hi, hv]

/-- [LIRPF 32.3] Si más del 50 por ciento de los ingresos proceden del antiguo empleador, no se
aplica la reducción por inicio de actividad. -/
theorem antiguo_empleador_excluye (i : InicioDeActividad) (r r12 : Centimos)
    (hm : admiteReduccion32_2 i.metodo = true)
    (hi : esInicioDeActividad i.actividadesPrevias = true)
    (hv : enVentanaDeInicio i = true)
    (he : excluidaPorAntiguoEmpleador i = true) : reduccion32_3 i r r12 = 0 := by
  simp [reduccion32_3, hm, hi, hv, he]

/-- [LIRPF 32.3] Tampoco procede en la estimación objetiva, porque la reducción exige determinar el
rendimiento con arreglo al método de estimación directa. -/
theorem objetiva_no_reduccion32_3 (i : InicioDeActividad) (r r12 : Centimos)
    (hm : i.metodo = .estimacionObjetiva) : reduccion32_3 i r r12 = 0 := by
  simp [reduccion32_3, hm, admiteReduccion32_2]

/-! ## Art. 32. Acumulación de las reducciones -/

/-- [LIRPF 32.2.4.º] Saldo del rendimiento neto tras las reducciones de los apartados 1 y 2, sin que
pueda resultar negativo. -/
def saldoTrasApartado2 (rendimientoNeto reduccion1 reduccion2 : Centimos) : Centimos :=
  rendimientoNeto - (reduccion1 + reduccion2)

/-- [LIRPF 32.2.4.º] Con reducciones que no excedan del rendimiento neto, el saldo más las
reducciones reconstruye el rendimiento neto y no hay saldo negativo. -/
theorem saldo_no_negativo (rendimientoNeto r1 r2 : Centimos) (h : r1 + r2 ≤ rendimientoNeto) :
    saldoTrasApartado2 rendimientoNeto r1 r2 + (r1 + r2) = rendimientoNeto := by
  unfold saldoTrasApartado2
  exact Nat.sub_add_cancel h

/-- [LIRPF 32] Reducciones acumuladas del artículo 32 sobre el rendimiento neto de la actividad. -/
def reduccionTotal (r1 r2 r3 : Centimos) : Centimos :=
  r1 + r2 + r3

/-- [LIRPF 32] Si las tres reducciones caben en el rendimiento neto, el resultado no es negativo. -/
theorem reduccionTotal_aplicable (rendimientoNeto r1 r2 r3 : Centimos)
    (h : r1 + r2 + r3 ≤ rendimientoNeto) :
    rendimientoNeto - reduccionTotal r1 r2 r3 + reduccionTotal r1 r2 r3 = rendimientoNeto := by
  unfold reduccionTotal
  exact Nat.sub_add_cancel h

end LeyEspanola.IRPF.ActividadesEconomicas
