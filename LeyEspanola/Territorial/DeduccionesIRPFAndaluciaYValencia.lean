import LeyEspanola.IRPF.Tipos
import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# IRPF: deducciones autonómicas de Andalucía y de la Comunitat Valenciana

Capa territorial de las deducciones que minoran la cuota íntegra autonómica del IRPF
([LIRPF 77.1.b)]). El motor estatal deja esas deducciones en manos de cada comunidad y aquí se
formaliza el catálogo de las dos que tienen más conceptos y más variedad de técnica normativa.

Ejercicio de referencia: el texto consolidado a 9 de diciembre de 2026. Importa porque la letra n)
valenciana se reescribió por el art. 82.1 de la Ley 3/2026, de 29 de junio, y sus condiciones no son
las de la redacción anterior.

Citas que se abrevian en los docstrings ([LIRPF] es la del repositorio):

* [Andalucía] Ley 5/2021, de 20 de octubre, de Tributos Cedidos de la Comunidad Autónoma de Andalucía
  (`BOE-A-2021-17915`), arts. 10, 11, 14, 15, 19 y 22 bis, en la redacción de la Ley 8/2025, de 22
  de diciembre, del Presupuesto de la Comunidad Autónoma de Andalucía para 2026 (`BOE-A-2026-945`),
  cuyas medidas en el IRPF surten efectos desde el 1 de enero de 2025 por su disposición final 18.b).
* [Valencia] Ley 13/1997, de 23 de diciembre, por la que se regula el tramo autonómico del IRPF y
  restantes tributos cedidos de la Comunitat Valenciana (`BOE-A-1998-8202`), art. 4, apartado Uno,
  letras a), d), e), n), v), ac) y ad), y apartados Cuatro y Cinco.
* [LIRPF] Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas
  (`BOE-A-2006-20764`), arts. 72 y 77.

Formalizado:

* el vocabulario común a las dos normas: la categoría del título de familia numerosa —sin título,
  general y especial— con sus predicados decidibles, y un desglose de conceptos cuyo subtotal suma el
  catálogo ([Andalucía 14], [Valencia 4] 1.d));
* Andalucía: la deducción por alquiler de la vivienda habitual —15 % con tope de 1.200 €, o de 1.500 €
  para personas con discapacidad, solo para menores de 35 años, mayores de 65, víctimas de violencia
  doméstica o del terrorismo y personas con discapacidad— ([Andalucía 10]); la de nacimiento, adopción o
  acogimiento —200 € por hijo, 400 € en municipios con problemas de despoblación, más 200 € por hijo en
  partos múltiples y con la incompatibilidad del art. 11.5— ([Andalucía 11]); la de familia numerosa
  —200 € general y 400 € especial— ([Andalucía 14]); la de gastos educativos —15 % de la enseñanza de
  idiomas o informática con tope de 150 € por hijo— ([Andalucía 15]); la de ayuda doméstica —20 % de la
  cotización anual a la Seguridad Social con tope de 500 €— ([Andalucía 19]); la de ejercicio físico y
  práctica deportiva —15 % con tope de 100 €, añadida por la Ley 8/2025— ([Andalucía 22 bis]); el
  umbral de base imponible de 25.000 € / 30.000 €, que desde la Ley 8/2025 solo condiciona los arts. 10
  y 14 —el art. 11 ya no tiene límite de renta—, el de 80.000 € / 100.000 € del art. 15 y el total
  agregado del catálogo;
* Comunitat Valenciana: la deducción por nacimiento, adopción, delegación de guarda o acogimiento
  —600 € por el primer hijo, 750 € por el segundo y 900 € por el tercero y siguientes, aplicable en el
  ejercicio del hecho y en los dos siguientes— ([Valencia 4] 1.a)); la de familia numerosa o
  monoparental —330 € general y 660 € especial— ([Valencia 4] 1.d)); la de guardería y primer ciclo de
  educación infantil —15 % con tope de 297 € por menor de tres años— ([Valencia 4] 1.e)); la de alquiler
  o cesión en uso de la vivienda habitual con sus tres escalones —20 % con 800 €, 25 % con 950 € y 30 %
  con 1.100 €— según las tres condiciones que reúna el arrendatario ([Valencia 4] 1.n)); la de material
  escolar —110 € por hijo, con el requisito de desempleo e inscripción como demandante de empleo que el
  modelo recibe como dato— ([Valencia 4] 1.v)); la de gastos de salud con sus cinco conceptos —hasta
  100 €, y hasta 150 € para la familia numerosa o monoparental, en enfermedades crónicas de alta
  complejidad y «raras» y en daño cerebral adquirido o alzhéimer, más el 30 % con topes de 150 € en
  salud bucodental, 150 € en salud mental y 100 € en lentes y lentillas— ([Valencia 4] 1.ac)); la de
  práctica del deporte y actividades saludables —30 %, 50 % o 100 % con tope de 150 €— ([Valencia 4]
  1.ad)); la reducción proporcional por base liquidable de los apartados Cuatro y Cinco —que solo
  alcanza a las letras enumeradas en el apartado Cuatro—, la reducción propia de los límites de las
  letras ac) y ad) —60.000 € / 78.000 € con tramo desde 54.000 € / 72.000 €— y el total agregado;
* la comprobación de que cada deducción porcentual respeta su tope, de que crece con el gasto
  acreditado, de que los escalones valencianos del alquiler nunca reducen la deducción al subir de tramo,
  de que la reducción por base deja en cero las letras del apartado Cuatro por encima del tramo
  ([Valencia 4] Cuatro y Cinco) sin tocar las de las letras ac) y ad) hasta sus propios umbrales, y de
  que los totales agregados son el subtotal de su desglose, con casos concretos comprobados por el
  kernel.

Interpretación: [Andalucía 11] 5 declara la deducción por nacimiento incompatible con la de familia
numerosa del art. 14, pero no dice cuál se aplica cuando el contribuyente tiene derecho a las dos. El
modelo, con `Criterios.incompatibilidadComoMaximo = true`, aplica la mayor, que es lo que hace un
contribuyente que puede elegir; con `false` se queda en la del art. 11. La incompatibilidad solo opera
cuando concurren las dos: si no hay nacimiento, adopción o acogimiento en el ejercicio, la deducción del
art. 14 se aplica sola, porque el art. 11.5 prohíbe acumular la deducción del art. 11 con la del art. 14,
no aplicar la del art. 14.
Caso: un hijo nacido en el ejercicio en una familia numerosa de categoría especial: con `true` la
deducción por hijos es de 400 € (art. 14) y con `false` de 200 € (art. 11); sin nacimiento en el
ejercicio, los 400 € del art. 14 se cobran con los dos criterios.
Fuente: [Andalucía 11] 5 y [Andalucía 14], y el Manual práctico de Renta 2025 de la AEAT, ficha de la
deducción por nacimiento, adopción o acogimiento de Andalucía («son incompatibles; se elige la mayor»).

Interpretación: [Valencia 4] Cinco.1 manda multiplicar «el importe o límite de deducción» por el
porcentaje que resulta de la base liquidable, sin decir si el porcentaje se aplica a cada concepto o al
conjunto. `Criterios.reduccionValenciaSobreElTotal = true` lo aplica una sola vez sobre la suma de las
letras reducibles —que es lo que hace la autoliquidación— y `false` lo aplica concepto a concepto; la
diferencia solo aparece por el truncamiento al céntimo.
Caso: base liquidable de 28.500 € (porcentaje del 50 %) y dos deducciones de 1,01 €: concepto a
concepto salen 0,50 € + 0,50 € = 1,00 € y sobre el total 1,01 €.
Fuente: [Valencia 4] Cinco.1 a) y b) y el Manual práctico de Renta 2025 de la AEAT, ficha de la letra n),
que publica la fórmula `100 × (1 − (base − 27.000) / 3.000)` y los umbrales 27.000/44.000 y
30.000/47.000.

Interpretación: [LIRPF 77.2] impide que la cuota líquida autonómica sea negativa, pero no dice que la
deducción no pueda exceder la cuota íntegra autonómica cuando el contribuyente no tiene cuota que
minorar. `Criterios.limitaALaCuotaIntegra = true` aplica el tope de la cuota y `false` deja el total sin
topar, que es la lectura que interesa al comparar catálogos autonómicos entre sí.
Caso: cuota íntegra autonómica de 500 € y un total de deducciones de 1.520 €: con `true` la deducción
efectiva es de 500 € y con `false` de 1.520 €.
Fuente: [LIRPF 77.1.b)] y [LIRPF 77.2] (Ley 35/2006, `BOE-A-2006-20764`): «el resultado de las
operaciones a que se refiere el apartado anterior no podrá ser negativo».

Simplificaciones:

* Los importes van en céntimos y las operaciones porcentuales truncan, como en
  `LeyEspanola.IRPF.Tipos`.
  Caso: el 15 % de 333 céntimos da 49 céntimos por truncamiento frente a 50 por redondeo simétrico.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11.
* La cuantía de la deducción se calcula íntegra para un contribuyente y no se modela el reparto por
  partes iguales que las normas ordenan cuando hay dos titulares del derecho.
  Caso: dos progenitores que declaran por separado por un hijo nacido: el modelo devuelve los 200 € de
  [Andalucía 11] 1 como cuantía de la deducción, y el art. 11.4 reparte esos 200 € en 100 € para cada
  uno.
  Fuente: [Andalucía 11] 4 y [Valencia 4] Uno.a), párrafo que ordena el reparto entre los progenitores.
* No se comprueban los requisitos no cuantitativos de cada letra: la afiliación en Andalucía a la
  Seguridad Social, el NIF del arrendador, la convivencia mínima, el alta de los progenitores o el
  título de familia numerosa; se reciben como datos ya depurados.
  Caso: la deducción andaluza por ayuda doméstica exige ser el titular del hogar familiar que conste como
  tal en la Tesorería General de la Seguridad Social por la afiliación en Andalucía; el modelo aplica el
  20 % de la cotización sin comprobarlo.
  Fuente: [Andalucía 19] 1 y 2 y [Valencia 4] Uno.e) (que exige el alta de los progenitores).
* El porcentaje de la deducción andaluza por práctica deportiva no se modela como variable: la Ley
  8/2025 fija el 15 % sin escalones, a diferencia de la valenciana.
  Caso: 400 € de cuotas dan 60 € en Andalucía ([Andalucía 22 bis]) y 120 € en la Comunitat Valenciana
  ([Valencia 4] Uno.ad), al 30 %).
  Fuente: [Andalucía 22 bis] y [Valencia 4] Uno.ad).
* La deducción valenciana por material escolar se aplica por su cuantía anual íntegra cuando se cumple
  el requisito de desempleo: el precepto prorratea el importe por los días del período impositivo en que
  se cumple ese requisito y, en el acogimiento o la delegación de guarda, por los días efectivos de la
  situación.
  Caso: contribuyente desempleado e inscrito como demandante de empleo desde el 1 de julio: el modelo
  deduce los 110 € de [Valencia 4] Uno.v) y el precepto, la mitad del período, unos 55 €.
  Fuente: [Valencia 4] Uno.v), párrafo final, y su requisito 2.

No formalizado:

- [Andalucía 9] no formalizado: la deducción por inversión en vivienda habitual protegida y por las
  personas jóvenes exige comprobar la calificación de la vivienda como protegida y la edad del
  contribuyente contra el registro autonómico, datos que quedan fuera de un catálogo de cuantías.
- [Andalucía 12] no formalizado: la deducción por adopción internacional exige la inscripción en el
  Registro Civil de la adopción constituida en el extranjero; es un hecho con prueba documental, no una
  regla de cuantía adicional a la del art. 11.
- [Andalucía 13] no formalizado: la deducción para la madre o el padre de familia monoparental y, en su
  caso, con ascendientes mayores de 75 años depende del título de familia monoparental del art. 4 y de la
  convivencia con el ascendiente.
- [Andalucía 16], [Andalucía 17], [Andalucía 18] no formalizados: las deducciones por discapacidad del
  contribuyente, del cónyuge o pareja de hecho y por asistencia a personas con discapacidad giran sobre el
  grado reconocido y la necesidad de ayuda de terceras personas, que ya se formalizan como grado en
  `LeyEspanola.IRPF.Tipos` y no se duplican aquí.
- [Andalucía 20], [Andalucía 21], [Andalucía 22], [Andalucía 22 ter], [Andalucía 22 quater] no
  formalizados: las deducciones por suscripción de acciones, por defensa jurídica de la relación laboral,
  por donativos con finalidad ecológica, por gastos veterinarios y por celiaquía quedan fuera del catálogo
  pedido; las dos últimas (22 ter y 22 quater) son creación de la Ley 8/2025, mientras que el art. 22 y
  el art. 22 bis proceden de la redacción original de 2021 y de la disposición final 9.3 de la propia
  Ley 8/2025.
- [Valencia 4] Uno.j), 1.k), 1.l), 1.m) no formalizados: las deducciones por rendimientos de
  arrendamiento de vivienda, por primera adquisición de vivienda habitual por menores de 35 años, por
  adquisición de vivienda habitual por personas con discapacidad y por ayudas públicas a la adquisición o
  rehabilitación de la vivienda habitual exigen comprobar precios de referencia del alquiler, la edad del
  adquirente, el grado de discapacidad y el destino de la ayuda pública.
- [Valencia 4] Uno.b), 1.c), 1.f), 1.g), 1.h), 1.i), 1.ñ), 1.o), 1.p), 1.q), 1.r), 1.s), 1.t), 1.u),
  1.w), 1.x), 1.y), 1.z), 1.aa), 1.ab), 1.ae) y siguientes no formalizados: las deducciones por parto
  múltiple, por hijos con discapacidad, por conciliación, por ascendientes, por empleada de hogar, por
  cambio de municipio, por instalaciones de autoconsumo, por donativos y mecenazgo, por dos o más
  descendientes, por obras en la vivienda, por abonos culturales, por vehículos, por inversión en empresas
  y por residencia en municipios en riesgo de despoblamiento no forman parte del catálogo pedido y se
  añaden al mismo modelo con una `List` de conceptos más.
- [Valencia 4] Cinco.2 no formalizado en el tramo de categoría especial: además del tramo general de
  27.000 a 30.000 € (44.000 a 47.000 € en conjunta) del apartado Cinco.1, la norma fija un tramo propio
  de 31.000 a 35.000 € (54.000 a 58.000 € en conjunta) y un techo de 35.000 € / 58.000 € para la
  deducción por familia numerosa o monoparental de categoría especial; el modelo aplica a esa deducción
  el tramo general del apartado Cinco.1.
- Los requisitos de residencia habitual en la comunidad no formalizados: el art. 72 de la LIRPF y el
  art. 28 de la Ley 22/2009 los fijan y el módulo recibe ya determinada la comunidad.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFAndaluciaYValencia

open LeyEspanola.IRPF
open LeyEspanola.FinanciacionCCAA (ComunidadAutonoma)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Valencia 4] Cinco.1: ¿la reducción por base liquidable de las letras del apartado Cuatro se
  aplica una sola vez sobre la suma de esas letras (`true`, adoptado) o concepto a concepto (`false`)?
  La diferencia solo aparece por el truncamiento al céntimo. Las letras ac) y ad) no entran en el
  criterio: tienen el límite propio de su requisito a) y el porcentaje se aplica a ese límite, no al
  importe.
  Caso: base de 28.500 € (50 %) y dos deducciones de 1,01 €: concepto a concepto 0,50 + 0,50 = 1,00 € y
  sobre el total 1,01 €.
  Fuente: [Valencia 4] Cinco.1 a) y b) y el Manual práctico de Renta 2025 de la AEAT, ficha de la letra
  n), que publica la fórmula del porcentaje y los umbrales 27.000/44.000 y 30.000/47.000. -/
  reduccionValenciaSobreElTotal : Bool := true
  /-- [Andalucía 11] 5: cuando el contribuyente tiene derecho a la deducción por nacimiento y a la de
  familia numerosa, que el precepto declara incompatibles, ¿se aplica la mayor (`true`, adoptado) o se
  aplica siempre la del art. 11 (`false`)?
  Caso: un hijo nacido en una familia numerosa de categoría especial: con `true` son 400 € (art. 14) y
  con `false` 200 € (art. 11).
  Fuente: [Andalucía 11] 5 y [Andalucía 14], y el Manual práctico de Renta 2025 de la AEAT, ficha de la
  deducción por nacimiento, adopción o acogimiento de Andalucía. -/
  incompatibilidadComoMaximo : Bool := true
  /-- [LIRPF 77.2]: ¿se aplica la deducción sin que la cuota líquida autonómica pueda quedar por debajo de
  cero (`true`, adoptado) o se deja el total sin topar (`false`)?
  Caso: cuota íntegra autonómica de 500 € y un total de deducciones de 1.520 €: con `true` la deducción
  efectiva es de 500 € y con `false` de 1.520 €.
  Fuente: [LIRPF 77.1.b)] y [LIRPF 77.2] (Ley 35/2006, `BOE-A-2006-20764`): «el resultado de las
  operaciones a que se refiere el apartado anterior no podrá ser negativo». -/
  limitaALaCuotaIntegra : Bool := true
  deriving Repr, DecidableEq

example : ({} : Criterios).reduccionValenciaSobreElTotal = true := by decide
example : ({} : Criterios).incompatibilidadComoMaximo = true := by decide

/-! ## Vocabulario común a las dos normas -/

/-- Categoría del título de familia numerosa (Ley 40/2003, de 18 de noviembre, art. 4, a la que remiten
[Andalucía 14] y [Valencia 4] Uno.d)): sin título, categoría general y categoría especial. -/
inductive CategoriaFamiliaNumerosa where
  /-- El contribuyente no tiene título de familia numerosa. -/
  | sinTitulo
  /-- Familia numerosa de categoría general. -/
  | general
  /-- Familia numerosa de categoría especial. -/
  | especial
  deriving Repr, DecidableEq

/-- ¿Hay título de familia numerosa? -/
def CategoriaFamiliaNumerosa.hayTitulo : CategoriaFamiliaNumerosa → Bool
  | .sinTitulo => false
  | _ => true

/-- ¿El título es de categoría especial? -/
def CategoriaFamiliaNumerosa.esEspecial : CategoriaFamiliaNumerosa → Bool
  | .especial => true
  | _ => false

/-- [Andalucía 14], [Valencia 4] Uno.d) El contribuyente tiene título de familia numerosa. -/
def TieneTituloDeFamiliaNumerosa (k : CategoriaFamiliaNumerosa) : Prop :=
  k.hayTitulo = true

instance (k : CategoriaFamiliaNumerosa) : Decidable (TieneTituloDeFamiliaNumerosa k) := by
  unfold TieneTituloDeFamiliaNumerosa
  infer_instance

/-- [Andalucía 14], [Valencia 4] Uno.d) El título es de categoría especial. -/
def TieneFamiliaNumerosaEspecial (k : CategoriaFamiliaNumerosa) : Prop :=
  k.esEspecial = true

instance (k : CategoriaFamiliaNumerosa) : Decidable (TieneFamiliaNumerosaEspecial k) := by
  unfold TieneFamiliaNumerosaEspecial
  infer_instance

/-- Un concepto de deducción con su importe, para desglosar el catálogo autonómico. -/
structure Concepto (Nombre : Type) where
  /-- Concepto del catálogo, que identifica el precepto. -/
  nombre : Nombre
  /-- Importe de la deducción en céntimos. -/
  importe : Centimos
  deriving Repr, DecidableEq

/-- Suma de los importes de un desglose: la función agregadora del catálogo. -/
def subtotal {Nombre : Type} (l : List (Concepto Nombre)) : Centimos :=
  l.foldr (fun c acc => c.importe + acc) 0

/-- Sumar dos desgloses da el subtotal de la concatenación. -/
theorem subtotal_append {Nombre : Type} (l₁ l₂ : List (Concepto Nombre)) :
    subtotal (l₁ ++ l₂) = subtotal l₁ + subtotal l₂ := by
  induction l₁ with
  | nil => simp [subtotal]
  | cons x xs ih =>
    show x.importe + subtotal (xs ++ l₂) = x.importe + subtotal xs + subtotal l₂
    rw [ih, Nat.add_assoc]

/-- El desglose vacío suma cero. -/
theorem subtotal_nil {Nombre : Type} : subtotal ([] : List (Concepto Nombre)) = 0 := rfl

example : subtotal ([{ nombre := (), importe := euros 100 }] : List (Concepto Unit)) =
    euros 100 := by decide
example : subtotal (([{ nombre := (), importe := euros 100 }] ++
    [{ nombre := (), importe := euros 250 }]) : List (Concepto Unit)) =
      euros 350 := by decide

/-! ## Aritmética de topes

Las deducciones autonómicas son porcentajes del gasto con un tope: `conTope` es esa forma, y con ella se
demuestra de una vez lo que vale para todas. -/

/-- Tope de una deducción porcentual: el `pct` por ciento del gasto, sin rebasar `tope`. -/
def conTope (gasto : Centimos) (pct : Nat) (tope : Centimos) : Centimos :=
  minCentimos (aplicarPorcentaje gasto pct) tope

/-- El mínimo de dos importes nunca supera el segundo: es la forma del tope de una deducción. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

/-- Con más gasto acreditado, más deducción: el mínimo de dos importes crece con el primero. -/
theorem minCentimos_monotona (a b c : Centimos) (h : a ≤ b) : minCentimos a c ≤ minCentimos b c := by
  unfold minCentimos
  by_cases hac : a ≤ c
  · by_cases hbc : b ≤ c
    · rw [ite_eq_left hac, ite_eq_left hbc]
      exact h
    · rw [ite_eq_left hac, ite_eq_right hbc]
      exact hac
  · have hbc : ¬ b ≤ c := fun hbc => hac (Nat.le_trans h hbc)
    rw [ite_eq_right hac, ite_eq_right hbc]
    exact Nat.le_refl c

/-- El mínimo de dos importes crece cuando crece cualquiera de los dos. -/
theorem minCentimos_monotona_enAmbos (a b c d : Centimos) (h₁ : a ≤ b) (h₂ : c ≤ d) :
    minCentimos a c ≤ minCentimos b d := by
  unfold minCentimos
  by_cases hac : a ≤ c
  · by_cases hbd : b ≤ d
    · rw [ite_eq_left hac, ite_eq_left hbd]
      exact h₁
    · rw [ite_eq_left hac, ite_eq_right hbd]
      exact Nat.le_trans hac h₂
  · by_cases hbd : b ≤ d
    · rw [ite_eq_right hac, ite_eq_left hbd]
      exact Nat.le_trans (Nat.le_of_lt (Nat.lt_of_not_le hac)) h₁
    · rw [ite_eq_right hac, ite_eq_right hbd]
      exact h₂

/-- Un porcentaje mayor sobre una base mayor nunca da una cantidad menor. -/
theorem aplicarPorcentaje_monotono (a b : Centimos) (pct : Nat) (h : a ≤ b) :
    aplicarPorcentaje a pct ≤ aplicarPorcentaje b pct := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pct h)

/-- Un tipo mayor en puntos básicos sobre la misma base nunca da una cantidad menor. -/
theorem aplicarPB_monotono (base : Centimos) (p q : PuntosBasicos) (h : p ≤ q) :
    aplicarPB base p ≤ aplicarPB base q := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- Un tipo inferior al 100 % nunca da más que la base. -/
theorem aplicarPB_le_cien (base p : PuntosBasicos) (h : p ≤ 10000) : aplicarPB base p ≤ base := by
  calc aplicarPB base p ≤ aplicarPB base 10000 := aplicarPB_monotono base p 10000 h
    _ = base := aplicarPB_cien base

/-- La deducción porcentual nunca supera el tope que fija la norma. -/
theorem conTope_le_tope (gasto : Centimos) (pct : Nat) (tope : Centimos) :
    conTope gasto pct tope ≤ tope := by
  unfold conTope
  exact minCentimos_le_derecha _ _

/-- Con más gasto, la deducción topada no disminuye. -/
theorem conTope_monotono (a b : Centimos) (pct : Nat) (tope : Centimos) (h : a ≤ b) :
    conTope a pct tope ≤ conTope b pct tope := by
  unfold conTope
  exact minCentimos_monotona _ _ _ (aplicarPorcentaje_monotono a b pct h)

/-- Cuando el porcentaje del gasto ya alcanza el tope, la deducción es exactamente el tope. -/
theorem conTope_alcanzaElTope (gasto : Centimos) (pct : Nat) (tope : Centimos)
    (h : tope ≤ aplicarPorcentaje gasto pct) : conTope gasto pct tope = tope := by
  unfold conTope minCentimos
  by_cases hx : aplicarPorcentaje gasto pct ≤ tope
  · rw [ite_eq_left hx]
    exact Nat.le_antisymm hx h
  · rw [ite_eq_right hx]

example : conTope (euros 1000) 15 (euros 150) = euros 150 := by decide
example : conTope (euros 500) 15 (euros 150) = euros 75 := by decide
example : conTope (euros 500) 15 (euros 150) ≤ euros 150 := by decide

/-! ## Andalucía: alquiler de la vivienda habitual ([Andalucía 10]) -/

/-- [Andalucía 10] 1 y 2 Los colectivos a los que el precepto reserva la deducción por alquiler: los
cuatro del apartado 1 —menores de 35 años, mayores de 65, víctimas de violencia doméstica y víctimas del
terrorismo o personas afectadas— más las personas con discapacidad del apartado 2, que tienen el tope de
1.500 €. -/
structure ColectivoAlquilerAndalucia where
  /-- El contribuyente es menor de 35 años a la fecha de devengo. -/
  menorDe35Anios : Bool := false
  /-- El contribuyente es mayor de 65 años a la fecha de devengo. -/
  mayorDe65Anios : Bool := false
  /-- Tiene la consideración de víctima de violencia doméstica (art. 6). -/
  victimaDeViolenciaDomestica : Bool := false
  /-- Tiene la consideración de víctima del terrorismo o persona afectada (art. 7). -/
  victimaDelTerrorismo : Bool := false
  /-- Tiene la consideración de persona con discapacidad (art. 3). -/
  personaConDiscapacidad : Bool := false
  deriving Repr, DecidableEq

/-- [Andalucía 10] 1 y 2 ¿Reúne el contribuyente alguno de los colectivos con derecho a la deducción? -/
def ColectivoAlquilerAndalucia.tieneDerecho (k : ColectivoAlquilerAndalucia) : Bool :=
  k.menorDe35Anios || k.mayorDe65Anios || k.victimaDeViolenciaDomestica ||
    k.victimaDelTerrorismo || k.personaConDiscapacidad

/-- [Andalucía 10] 1 y 2 El contribuyente pertenece a alguno de los colectivos con derecho. -/
def TieneDerechoAlquilerAndalucia (k : ColectivoAlquilerAndalucia) : Prop :=
  k.tieneDerecho = true

instance (k : ColectivoAlquilerAndalucia) : Decidable (TieneDerechoAlquilerAndalucia k) := by
  unfold TieneDerechoAlquilerAndalucia
  infer_instance

/-- [Andalucía 10] 1 y 2 Tope de la deducción por alquiler: 1.200 € anuales con carácter general y
1.500 € cuando el contribuyente tiene la consideración de persona con discapacidad. La redacción
original de 2021 fijaba 600 € y 900 €; la Ley 8/2025 los elevó con efectos desde el 1 de enero de 2025
(disposición final 18.b)). -/
def limiteAlquilerAndalucia (conDiscapacidad : Bool) : Centimos :=
  if conDiscapacidad then euros 1500 else euros 1200

/-- [Andalucía 10] 1 El 15 % de las cantidades satisfechas por el alquiler de la vivienda habitual, sin
rebasar el tope del apartado 1 o 2. -/
def deduccionAlquilerAndalucia (gasto : Centimos) (conDiscapacidad : Bool) : Centimos :=
  minCentimos (aplicarPorcentaje gasto 15) (limiteAlquilerAndalucia conDiscapacidad)

/-- La deducción andaluza por alquiler nunca rebasa su tope. -/
theorem deduccionAlquilerAndalucia_le_limite (gasto : Centimos) (disc : Bool) :
    deduccionAlquilerAndalucia gasto disc ≤ limiteAlquilerAndalucia disc := by
  unfold deduccionAlquilerAndalucia
  exact minCentimos_le_derecha _ _

/-- Con más alquiler acreditado, la deducción no disminuye. -/
theorem deduccionAlquilerAndalucia_monotona (a b : Centimos) (disc : Bool) (h : a ≤ b) :
    deduccionAlquilerAndalucia a disc ≤ deduccionAlquilerAndalucia b disc := by
  unfold deduccionAlquilerAndalucia
  exact minCentimos_monotona _ _ _ (aplicarPorcentaje_monotono a b 15 h)

/-- La deducción por alquiler con discapacidad nunca es inferior a la general: el porcentaje es el mismo
y el tope es mayor. -/
theorem alquilerAndalucia_discapacidad_noEsMenor (gasto : Centimos) :
    deduccionAlquilerAndalucia gasto false ≤ deduccionAlquilerAndalucia gasto true := by
  unfold deduccionAlquilerAndalucia limiteAlquilerAndalucia
  exact minCentimos_monotona_enAmbos _ _ _ _ (Nat.le_refl _) (by decide)

example : limiteAlquilerAndalucia false = euros 1200 := by decide
example : limiteAlquilerAndalucia true = euros 1500 := by decide
example : deduccionAlquilerAndalucia (euros 4000) false = euros 600 := by decide
example : deduccionAlquilerAndalucia (euros 8000) false = euros 1200 := by decide
example : deduccionAlquilerAndalucia (euros 20000) false = euros 1200 := by decide
example : deduccionAlquilerAndalucia (euros 20000) true = euros 1500 := by decide
example : TieneDerechoAlquilerAndalucia { menorDe35Anios := true } := by decide
example : ¬ TieneDerechoAlquilerAndalucia ({} : ColectivoAlquilerAndalucia) := by decide
example : TieneDerechoAlquilerAndalucia { mayorDe65Anios := true } := by decide
example : TieneDerechoAlquilerAndalucia { personaConDiscapacidad := true } := by decide
example : ¬ TieneDerechoAlquilerAndalucia
    { menorDe35Anios := false, mayorDe65Anios := false, victimaDeViolenciaDomestica := false,
      victimaDelTerrorismo := false, personaConDiscapacidad := false } := by decide

/-! ## Andalucía: nacimiento, adopción o acogimiento ([Andalucía 11]) -/

/-- [Andalucía 11] 1 y 2 Cuantía por hijo nacido, adoptado o menor acogido: 200 € con carácter general
y 400 € cuando el nacimiento, la adopción o el acogimiento se producen en un municipio con problemas de
despoblación (art. 8). -/
def importePorHijoNacimientoAndalucia (despoblacion : Bool) : Centimos :=
  if despoblacion then euros 400 else euros 200

/-- [Andalucía 11] 1 a 3 La cuantía por cada hijo nacido, adoptado o menor acogido, multiplicada por el
número de ellos, más los 200 € por hijo de los partos, adopciones o acogimientos múltiples. -/
def deduccionNacimientoAndalucia (hijos : Nat) (despoblacion multiple : Bool) : Centimos :=
  importePorHijoNacimientoAndalucia despoblacion * hijos +
    (if multiple then euros 200 * hijos else 0)

/-- [Andalucía 11] 2 La cuantía por hijo en municipio con problemas de despoblación dobla la general. -/
theorem importeNacimientoAndalucia_despoblacion :
    importePorHijoNacimientoAndalucia true = 2 * importePorHijoNacimientoAndalucia false := by
  decide

example : importePorHijoNacimientoAndalucia false = euros 200 := by decide
example : importePorHijoNacimientoAndalucia true = euros 400 := by decide
example : deduccionNacimientoAndalucia 1 false false = euros 200 := by decide
example : deduccionNacimientoAndalucia 1 true false = euros 400 := by decide
example : deduccionNacimientoAndalucia 2 true true = euros 1200 := by decide
example : deduccionNacimientoAndalucia 0 true true = 0 := by decide

/-! ## Andalucía: familia numerosa ([Andalucía 14]) -/

/-- [Andalucía 14] Deducción para los ascendientes que forman parte de una familia numerosa: 200 € en la
categoría general y 400 € en la especial. -/
def deduccionFamiliaNumerosaAndalucia (k : CategoriaFamiliaNumerosa) : Centimos :=
  match k with
  | .sinTitulo => 0
  | .general => euros 200
  | .especial => euros 400

/-- [Andalucía 14] La categoría especial dobla la cuantía de la general. -/
theorem familiaNumerosaAndalucia_especial :
    deduccionFamiliaNumerosaAndalucia .especial =
      2 * deduccionFamiliaNumerosaAndalucia .general := by
  decide

/-- [Andalucía 14] Sin título de familia numerosa no hay deducción. -/
theorem familiaNumerosaAndalucia_sinTitulo :
    deduccionFamiliaNumerosaAndalucia .sinTitulo = 0 := rfl

example : deduccionFamiliaNumerosaAndalucia .general = euros 200 := by decide
example : deduccionFamiliaNumerosaAndalucia .especial = euros 400 := by decide
example : ¬ TieneTituloDeFamiliaNumerosa .sinTitulo := by decide
example : TieneFamiliaNumerosaEspecial .especial := by decide
example : ¬ TieneFamiliaNumerosaEspecial .general := by decide

/-- [Andalucía 11] 5 Regla de la incompatibilidad: cuando solo concurre una de las dos deducciones se
aplica esa —el art. 11.5 prohíbe acumular la del art. 11 con la del art. 14, no aplicar la del art. 14—,
y cuando concurren las dos se aplica la mayor con el criterio por defecto y la del art. 11 con `false`. -/
def elegirDeduccionPorHijos (nacimiento numerosa : Centimos) (c : Criterios) : Centimos :=
  if numerosa = 0 then nacimiento
  else if nacimiento = 0 then numerosa
  else if c.incompatibilidadComoMaximo then max nacimiento numerosa else nacimiento

/-- [Andalucía 11] 5 La regla de la incompatibilidad nunca deja al contribuyente por debajo de la
deducción del art. 11, con cualquiera de los dos criterios. -/
theorem le_elegirDeduccionPorHijos (nacimiento numerosa : Centimos) (c : Criterios) :
    nacimiento ≤ elegirDeduccionPorHijos nacimiento numerosa c := by
  unfold elegirDeduccionPorHijos
  by_cases h : numerosa = 0
  · rw [ite_eq_left h]
    exact Nat.le_refl _
  · rw [ite_eq_right h]
    by_cases hn : nacimiento = 0
    · rw [ite_eq_left hn, hn]
      exact Nat.zero_le _
    · rw [ite_eq_right hn]
      by_cases hc : c.incompatibilidadComoMaximo = true
      · rw [ite_eq_left hc]
        exact Nat.le_max_left _ _
      · rw [ite_eq_right hc]
        exact Nat.le_refl _

/-- [Andalucía 11] 5 La deducción por nacimiento, adopción o acogimiento es incompatible con la de
familia numerosa del art. 14. `dentroDelLimiteDelArt14` incorpora el límite de renta del art. 14.3, que
el art. 11 ya no tiene: la disposición final 9.2 de la Ley 8/2025 suprimió su apartado 4 y no hay límite
de base para la deducción del art. 11. -/
def deduccionPorHijosAndalucia (hijos : Nat) (despoblacion multiple : Bool)
    (k : CategoriaFamiliaNumerosa) (dentroDelLimiteDelArt14 : Bool) (c : Criterios := {}) : Centimos :=
  elegirDeduccionPorHijos (deduccionNacimientoAndalucia hijos despoblacion multiple)
    (if dentroDelLimiteDelArt14 then deduccionFamiliaNumerosaAndalucia k else 0) c

/-- La deducción por hijos nunca es menor que la del art. 11. -/
theorem deduccionPorHijosAndalucia_ge_nacimiento (hijos : Nat) (despoblacion multiple : Bool)
    (k : CategoriaFamiliaNumerosa) (limite : Bool) (c : Criterios) :
    deduccionNacimientoAndalucia hijos despoblacion multiple ≤
      deduccionPorHijosAndalucia hijos despoblacion multiple k limite c :=
  le_elegirDeduccionPorHijos _ _ c

/-- [Andalucía 11] 5, [Andalucía 14] Una familia numerosa de categoría especial sin nacimiento en el
ejercicio cobra los 400 € del art. 14, que no es incompatible con nada, se aplique el criterio que se
aplique. -/
theorem deduccionPorHijosAndalucia_especialSinNacimiento (c : Criterios) :
    deduccionPorHijosAndalucia 0 false false .especial true c = euros 400 := rfl

/-- [Andalucía 11] 5 Con el criterio alternativo la incompatibilidad se resuelve siempre a favor del
art. 11. -/
theorem deduccionPorHijosAndalucia_incompatibleEsNacimiento :
    deduccionPorHijosAndalucia 1 false false .especial true
      { incompatibilidadComoMaximo := false } = euros 200 := by decide

/-- [Andalucía 11] 4 y [Andalucía 14] 3 La base imponible por encima de 25.000 € deja sin efecto la
deducción del art. 14, pero no la del art. 11, que no tiene límite de renta. -/
theorem deduccionPorHijosAndalucia_sinLimiteDelArt14 :
    deduccionPorHijosAndalucia 1 false false .especial false = euros 200 := by decide

example : deduccionPorHijosAndalucia 1 false false .general true = euros 200 := by decide
example : deduccionPorHijosAndalucia 1 false false .especial true = euros 400 := by decide
example : deduccionPorHijosAndalucia 2 false false .general true = euros 400 := by decide
example : deduccionPorHijosAndalucia 0 false false .general true = euros 200 := by decide
example : deduccionPorHijosAndalucia 2 false false .especial false = euros 400 := by decide

/-! ## Andalucía: gastos educativos, ayuda doméstica y deporte -/

/-- [Andalucía 15] 1 Tope de la deducción por gastos educativos: 150 € anuales por hijo o menor acogido
que dé derecho al mínimo por descendientes. -/
def limiteGastosEducativosAndalucia : Centimos := euros 150

/-- [Andalucía 15] 1 El 15 % de las cantidades satisfechas por la enseñanza escolar o extraescolar de
idiomas, de informática o de ambas, sin rebasar los 150 € por hijo. -/
def deduccionGastosEducativosAndalucia (gastoPorHijo : Centimos) : Centimos :=
  minCentimos (aplicarPorcentaje gastoPorHijo 15) limiteGastosEducativosAndalucia

/-- [Andalucía 19] 1 Tope de la deducción por ayuda doméstica: 500 € anuales. -/
def limiteAyudaDomesticaAndalucia : Centimos := euros 500

/-- [Andalucía 19] 1 El 20 % del importe satisfecho a la Seguridad Social por la cotización anual de un
empleado o empleada del hogar, sin rebasar los 500 €. -/
def deduccionAyudaDomesticaAndalucia (cotizacion : Centimos) : Centimos :=
  minCentimos (aplicarPorcentaje cotizacion 20) limiteAyudaDomesticaAndalucia

/-- [Andalucía 22 bis] Tope de la deducción por ejercicio físico y práctica deportiva: 100 € anuales. -/
def limiteDeporteAndalucia : Centimos := euros 100

/-- [Andalucía 22 bis] El 15 % de las cuotas de gimnasios, centros deportivos, clubes y federaciones,
sin rebasar los 100 €. -/
def deduccionDeporteAndalucia (cuotas : Centimos) : Centimos :=
  minCentimos (aplicarPorcentaje cuotas 15) limiteDeporteAndalucia

/-- [Andalucía 15] La deducción por gastos educativos se topa en 150 € por hijo. -/
theorem gastosEducativosAndalucia_le_150 (gasto : Centimos) :
    deduccionGastosEducativosAndalucia gasto ≤ euros 150 := by
  unfold deduccionGastosEducativosAndalucia limiteGastosEducativosAndalucia
  exact minCentimos_le_derecha _ _

/-- [Andalucía 15] Con 1.000 € de gasto por hijo el tope de 150 € ya se alcanza. -/
theorem gastosEducativosAndalucia_tope :
    deduccionGastosEducativosAndalucia (euros 1000) = euros 150 := by decide

/-- [Andalucía 19] La deducción por ayuda doméstica se topa en 500 €. -/
theorem ayudaDomesticaAndalucia_le_500 (cotizacion : Centimos) :
    deduccionAyudaDomesticaAndalucia cotizacion ≤ euros 500 := by
  unfold deduccionAyudaDomesticaAndalucia
  exact minCentimos_le_derecha _ _

/-- [Andalucía 22 bis] La deducción por práctica deportiva se topa en 100 €. -/
theorem deporteAndalucia_le_100 (cuotas : Centimos) :
    deduccionDeporteAndalucia cuotas ≤ euros 100 := by
  unfold deduccionDeporteAndalucia
  exact minCentimos_le_derecha _ _

example : deduccionGastosEducativosAndalucia (euros 500) = euros 75 := by decide
example : deduccionGastosEducativosAndalucia (euros 5000) = euros 150 := by decide
example : deduccionAyudaDomesticaAndalucia (euros 1200) = euros 240 := by decide
example : deduccionAyudaDomesticaAndalucia (euros 3000) = euros 500 := by decide
example : deduccionDeporteAndalucia (euros 400) = euros 60 := by decide
example : deduccionDeporteAndalucia (euros 1000) = euros 100 := by decide

/-! ## Andalucía: límites de base imponible y total agregado -/

/-- [Andalucía 10], [Andalucía 14] Límite de la suma de las bases imponibles general y del ahorro para
las deducciones por alquiler y por familia numerosa: 25.000 € en tributación individual y 30.000 € en
conjunta. La deducción del art. 11 no lo tiene desde la disposición final 9.2 de la Ley 8/2025, que
suprimió el apartado 4 de ese artículo. -/
def limiteBaseVeinticincoMilAndalucia (individual : Bool) : Centimos :=
  if individual then euros 25000 else euros 30000

/-- [Andalucía 15] Límite de base para la deducción por gastos educativos: 80.000 € en tributación
individual y 100.000 € en conjunta. -/
def limiteBaseOchentaMilAndalucia (individual : Bool) : Centimos :=
  if individual then euros 80000 else euros 100000

/-- [Andalucía 10], [Andalucía 15], [Andalucía 14] ¿La base del contribuyente respeta el límite de la
deducción? -/
def DentroDelLimiteDeBase (base limite : Centimos) : Prop :=
  base ≤ limite

instance (base limite : Centimos) : Decidable (DentroDelLimiteDeBase base limite) := by
  unfold DentroDelLimiteDeBase
  infer_instance

/-- Versión calculable del límite de base, para poder componerla con `if`. -/
def cumpleLimiteDeBase (base limite : Centimos) : Bool :=
  decide (base ≤ limite)

example : cumpleLimiteDeBase (euros 25000) (limiteBaseVeinticincoMilAndalucia true) = true := by
  decide
example : cumpleLimiteDeBase (euros 25001) (limiteBaseVeinticincoMilAndalucia true) = false := by
  decide
example : DentroDelLimiteDeBase (euros 30000) (limiteBaseVeinticincoMilAndalucia false) := by decide
example : ¬ DentroDelLimiteDeBase (euros 30001) (limiteBaseVeinticincoMilAndalucia false) := by decide

/-- Los datos que el catálogo andaluz necesita de una declaración. -/
structure DatosAndalucia where
  /-- Suma de las bases imponibles general y del ahorro, en céntimos. -/
  baseImponible : Centimos := 0
  /-- La declaración es individual (`true`) o conjunta (`false`). -/
  declaracionIndividual : Bool := true
  /-- Cantidades satisfechas por el alquiler de la vivienda habitual. -/
  gastoAlquiler : Centimos := 0
  /-- El contribuyente es persona con discapacidad a efectos del art. 3. -/
  conDiscapacidad : Bool := false
  /-- Hijos nacidos, adoptados o menores acogidos en el período impositivo. -/
  hijosNacidos : Nat := 0
  /-- El nacimiento se produjo en un municipio con problemas de despoblación. -/
  municipioConProblemasDeDespoblacion : Bool := false
  /-- Hubo parto, adopción o acogimiento múltiple. -/
  partoMultiple : Bool := false
  /-- Categoría del título de familia numerosa. -/
  familiaNumerosa : CategoriaFamiliaNumerosa := .sinTitulo
  /-- Gasto en enseñanza de idiomas o informática por cada hijo con derecho al mínimo. -/
  gastoEducativoPorHijo : Centimos := 0
  /-- Hijos con gasto educativo acreditado. -/
  hijosConGastosEducativos : Nat := 0
  /-- Cotización anual satisfecha a la Seguridad Social por la empleada de hogar. -/
  cotizacionEmpleadaDeHogar : Centimos := 0
  /-- Cuotas satisfechas a gimnasios, centros, clubes o federaciones deportivas. -/
  cuotasDeportivas : Centimos := 0
  deriving Repr, DecidableEq

/-- Conceptos del catálogo andaluz. -/
inductive NombreConceptoAndalucia where
  /-- Art. 10: alquiler de la vivienda habitual. -/
  | alquiler
  /-- Arts. 11 y 14: nacimiento, adopción o acogimiento y familia numerosa, incompatibles entre sí. -/
  | hijos
  /-- Art. 15: gastos educativos. -/
  | gastosEducativos
  /-- Art. 19: ayuda doméstica. -/
  | ayudaDomestica
  /-- Art. 22 bis: ejercicio físico y práctica deportiva. -/
  | deporte
  deriving Repr, DecidableEq

/-- [Andalucía 10], [Andalucía 11], [Andalucía 14], [Andalucía 15], [Andalucía 19], [Andalucía 22 bis]
El desglose del catálogo andaluz: cada concepto con su importe y el límite de base que le corresponde. El
de 25.000 € / 30.000 € alcanza a los arts. 10 y 14 —el 11 no lo tiene— y el de 80.000 € / 100.000 € al
art. 15. -/
def desgloseAndalucia (d : DatosAndalucia) (c : Criterios := {}) :
    List (Concepto NombreConceptoAndalucia) :=
  let base25 := cumpleLimiteDeBase d.baseImponible
    (limiteBaseVeinticincoMilAndalucia d.declaracionIndividual)
  let base80 := cumpleLimiteDeBase d.baseImponible
    (limiteBaseOchentaMilAndalucia d.declaracionIndividual)
  [ { nombre := .alquiler
      importe := if base25 then deduccionAlquilerAndalucia d.gastoAlquiler d.conDiscapacidad else 0 }
  , { nombre := .hijos
      importe := deduccionPorHijosAndalucia d.hijosNacidos d.municipioConProblemasDeDespoblacion
        d.partoMultiple d.familiaNumerosa base25 c }
  , { nombre := .gastosEducativos
      importe := if base80 then
        deduccionGastosEducativosAndalucia d.gastoEducativoPorHijo * d.hijosConGastosEducativos
        else 0 }
  , { nombre := .ayudaDomestica
      importe := deduccionAyudaDomesticaAndalucia d.cotizacionEmpleadaDeHogar }
  , { nombre := .deporte
      importe := deduccionDeporteAndalucia d.cuotasDeportivas } ]

/-- [Andalucía 10], [Andalucía 11], [Andalucía 14], [Andalucía 15], [Andalucía 19], [Andalucía 22 bis]
Total de las deducciones autonómicas andaluzas: el subtotal de su desglose. -/
def totalAndalucia (d : DatosAndalucia) (c : Criterios := {}) : Centimos :=
  subtotal (desgloseAndalucia d c)

/-- [LIRPF 77.1.b)] y [LIRPF 77.2] La deducción autonómica se resta de la cuota íntegra autonómica sin
que el resultado pueda ser negativo, de modo que la deducción efectiva no supera esa cuota. -/
def aplicarLimiteDeCuota (total cuota : Centimos) (c : Criterios := {}) : Centimos :=
  if c.limitaALaCuotaIntegra then minCentimos total cuota else total

/-- [LIRPF 77.2] El límite de cuota nunca permite deducir más que la cuota íntegra autonómica. -/
theorem aplicarLimiteDeCuota_le_cuota (total cuota : Centimos) (c : Criterios)
    (h : c.limitaALaCuotaIntegra = true) : aplicarLimiteDeCuota total cuota c ≤ cuota := by
  unfold aplicarLimiteDeCuota
  rw [ite_eq_left h]
  exact minCentimos_le_derecha _ _

/-- [LIRPF 77.1.b)] Sin el límite de cuota, la deducción se aplica íntegra. -/
theorem aplicarLimiteDeCuota_sinLimite (total cuota : Centimos) (c : Criterios)
    (h : c.limitaALaCuotaIntegra = false) : aplicarLimiteDeCuota total cuota c = total := by
  unfold aplicarLimiteDeCuota
  rw [ite_eq_right (by rw [h]; decide)]

/-- [Andalucía 10], [Andalucía 11], [Andalucía 14], [Andalucía 15], [Andalucía 19], [Andalucía 22 bis]
Datos de un contribuyente andaluz de 34 años, con un hijo nacido en el ejercicio, familia numerosa de
categoría general, un hijo con gastos educativos, empleada de hogar y cuotas deportivas. -/
def casoAndalucia : DatosAndalucia :=
  { baseImponible := euros 20000
    declaracionIndividual := true
    gastoAlquiler := euros 6000
    conDiscapacidad := false
    hijosNacidos := 1
    municipioConProblemasDeDespoblacion := false
    partoMultiple := false
    familiaNumerosa := .general
    gastoEducativoPorHijo := euros 800
    hijosConGastosEducativos := 1
    cotizacionEmpleadaDeHogar := euros 1200
    cuotasDeportivas := euros 400 }

/-- [Andalucía 10], [Andalucía 11], [Andalucía 15], [Andalucía 19], [Andalucía 22 bis] El total andaluz
del caso comprobado: 900 € de alquiler, 200 € por hijos, 120 € de gastos educativos, 240 € de ayuda
doméstica y 60 € de deporte. -/
theorem totalAndalucia_caso : totalAndalucia casoAndalucia = euros 1520 := by decide

/-- [Andalucía 10], [Andalucía 14] Si la base imponible supera los 25.000 € en declaración individual, las
deducciones del art. 10 y del art. 14 no se aplican, pero los 200 € del art. 11 por el hijo nacido y las
que no tienen límite de base se mantienen: 200 € de nacimiento, 120 € de gastos educativos, 240 € de
ayuda doméstica y 60 € de deporte. -/
theorem totalAndalucia_sinLimiteDeBase : totalAndalucia
    { casoAndalucia with baseImponible := euros 30000 } = euros 620 := by decide

/-- [Andalucía 11] y [Andalucía 15] Por encima de los 80.000 € se pierden también los gastos educativos,
pero el art. 11 sigue dando los 200 € del hijo nacido, que se suman a los 240 € de ayuda doméstica y a
los 60 € de deporte: 500 €. -/
theorem totalAndalucia_sinGastosEducativos : totalAndalucia
    { casoAndalucia with baseImponible := euros 90000 } = euros 500 := by decide

/-- [Andalucía 10], [Andalucía 11], [Andalucía 14], [Andalucía 15], [Andalucía 19],
[Andalucía 22 bis] El total andaluz es exactamente el subtotal de su desglose. -/
theorem totalAndalucia_esElSubtotal (d : DatosAndalucia) (c : Criterios) :
    totalAndalucia d c = subtotal (desgloseAndalucia d c) := rfl

example : (desgloseAndalucia casoAndalucia).length = 5 := by decide
example : totalAndalucia casoAndalucia = subtotal (desgloseAndalucia casoAndalucia) := rfl
example : aplicarLimiteDeCuota (euros 1520) (euros 500) = euros 500 := by decide
example : aplicarLimiteDeCuota (euros 1520) (euros 3000) = euros 1520 := by decide

/-! ## Comunitat Valenciana: nacimiento, adopción y guarda ([Valencia 4] Uno.a)) -/

/-- [Valencia 4] Uno.a) Cuantía por orden del hijo: 600 € por el primero, 750 € por el segundo y 900 € por
el tercero y siguientes. -/
def importeNacimientoValencia (orden : Nat) : Centimos :=
  match orden with
  | 0 => 0
  | 1 => euros 600
  | 2 => euros 750
  | _ => euros 900

/-- [Valencia 4] Uno.a) La deducción se aplica en el ejercicio del hecho y en los dos posteriores. -/
def aniosConDerechoNacimientoValencia : Nat := 3

/-- [Valencia 4] Uno.a) ¿Está el hecho dentro de los tres ejercicios con derecho? -/
def tieneDerechoPorNacimientoValencia (aniosDesdeElHecho : Nat) : Prop :=
  aniosDesdeElHecho < aniosConDerechoNacimientoValencia

instance (aniosDesdeElHecho : Nat) :
    Decidable (tieneDerechoPorNacimientoValencia aniosDesdeElHecho) := by
  unfold tieneDerechoPorNacimientoValencia aniosConDerechoNacimientoValencia
  infer_instance

/-- [Valencia 4] Uno.a) La cuantía que corresponde según el orden del hijo, siempre dentro de los tres
ejercicios con derecho. -/
def deduccionNacimientoValencia (orden aniosDesdeElHecho : Nat) : Centimos :=
  if tieneDerechoPorNacimientoValencia aniosDesdeElHecho then importeNacimientoValencia orden else 0

/-- [Valencia 4] Uno.a) Las cuantías valencianas por orden del hijo son crecientes. -/
theorem nacimientoValencia_creciente :
    importeNacimientoValencia 1 ≤ importeNacimientoValencia 2 ∧
      importeNacimientoValencia 2 ≤ importeNacimientoValencia 3 ∧
      importeNacimientoValencia 3 ≤ importeNacimientoValencia 4 := by decide

example : importeNacimientoValencia 1 = euros 600 := by decide
example : importeNacimientoValencia 2 = euros 750 := by decide
example : importeNacimientoValencia 3 = euros 900 := by decide
example : importeNacimientoValencia 7 = euros 900 := by decide
example : deduccionNacimientoValencia 1 0 = euros 600 := by decide
example : deduccionNacimientoValencia 1 2 = euros 600 := by decide
example : deduccionNacimientoValencia 1 3 = 0 := by decide
example : tieneDerechoPorNacimientoValencia 2 := by decide
example : ¬ tieneDerechoPorNacimientoValencia 3 := by decide

/-- [Valencia 4] Uno.d) Deducción por familia numerosa o monoparental: 330 € en la categoría general y
660 € en la especial. -/
def deduccionFamiliaNumerosaValencia (k : CategoriaFamiliaNumerosa) : Centimos :=
  match k with
  | .sinTitulo => 0
  | .general => euros 330
  | .especial => euros 660

/-- [Valencia 4] Uno.d) La categoría especial dobla la cuantía de la general. -/
theorem familiaNumerosaValencia_especial :
    deduccionFamiliaNumerosaValencia .especial =
      2 * deduccionFamiliaNumerosaValencia .general := by
  decide

/-- [Valencia 4] Uno.e) Tope de la deducción por guardería: 297 € por cada menor de tres años. -/
def limiteGuarderiaValencia : Centimos := euros 297

/-- [Valencia 4] Uno.e) El 15 % de las cantidades destinadas a la custodia no ocasional en guarderías y
centros de primer ciclo de educación infantil, sin rebasar los 297 € por menor. -/
def deduccionGuarderiaValencia (gastoPorMenor : Centimos) : Centimos :=
  minCentimos (aplicarPorcentaje gastoPorMenor 15) limiteGuarderiaValencia

/-- [Valencia 4] Uno.e) La deducción por guardería nunca rebasa los 297 € por menor. -/
theorem deduccionGuarderiaValencia_le_297 (gasto : Centimos) :
    deduccionGuarderiaValencia gasto ≤ euros 297 := by
  unfold deduccionGuarderiaValencia
  exact minCentimos_le_derecha _ _

example : deduccionFamiliaNumerosaValencia .general = euros 330 := by decide
example : deduccionFamiliaNumerosaValencia .especial = euros 660 := by decide
example : deduccionFamiliaNumerosaValencia .sinTitulo = 0 := by decide
example : deduccionGuarderiaValencia (euros 1000) = euros 150 := by decide
example : deduccionGuarderiaValencia (euros 3000) = euros 297 := by decide

/-! ## Comunitat Valenciana: alquiler o cesión en uso ([Valencia 4] Uno.n)) -/

/-- [Valencia 4] Uno.n) Las tres condiciones personales que hacen subir el porcentaje y el tope del
alquiler: edad igual o inferior a 35 años, grado de discapacidad igual o superior al 65 % —o del 33 % si
es intelectual o mental reconocido de manera permanente— y ser víctima de violencia de género. El título
de familia numerosa no computa aquí; solo eleva la cuantía en la letra d) y en los puntos 1 y 2 de la
letra ac). -/
structure CondicionesAlquilerValencia where
  /-- El arrendatario tiene una edad igual o inferior a 35 años. -/
  menorDe35Anios : Bool := false
  /-- Grado de discapacidad igual o superior al 65 %, o del 33 % si es intelectual o mental reconocido de
  manera permanente. -/
  discapacidadSesentaYCinco : Bool := false
  /-- El arrendatario es víctima de violencia de género. -/
  victimaDeViolenciaDeGenero : Bool := false
  deriving Repr, DecidableEq

/-- [Valencia 4] Uno.n) Número de condiciones personales que reúne el arrendatario. -/
def CondicionesAlquilerValencia.numeroCumplidas (k : CondicionesAlquilerValencia) : Nat :=
  (if k.menorDe35Anios then 1 else 0) + (if k.discapacidadSesentaYCinco then 1 else 0) +
    (if k.victimaDeViolenciaDeGenero then 1 else 0)

/-- [Valencia 4] Uno.n) ¿Reúne el arrendatario dos o más condiciones, que es lo que lleva al 30 % y al
tope de 1.100 €? -/
def CumpleDosOMasCondiciones (k : CondicionesAlquilerValencia) : Prop :=
  2 ≤ k.numeroCumplidas

instance (k : CondicionesAlquilerValencia) : Decidable (CumpleDosOMasCondiciones k) := by
  unfold CumpleDosOMasCondiciones
  infer_instance

/-- [Valencia 4] Uno.n) Porcentaje de la deducción: 20 % sin condiciones, 25 % con una y 30 % con dos o
más. -/
def CondicionesAlquilerValencia.porcentaje (k : CondicionesAlquilerValencia) : PuntosBasicos :=
  match k.numeroCumplidas with
  | 0 => 2000
  | 1 => 2500
  | _ => 3000

/-- [Valencia 4] Uno.n) Tope de la deducción: 800 € sin condiciones, 950 € con una y 1.100 € con dos o
más. -/
def CondicionesAlquilerValencia.limite (k : CondicionesAlquilerValencia) : Centimos :=
  match k.numeroCumplidas with
  | 0 => euros 800
  | 1 => euros 950
  | _ => euros 1100

/-- [Valencia 4] Uno.n) El porcentaje del alquiler o del pago por la cesión en uso de la vivienda
habitual, sin rebasar el tope del escalón que corresponda. -/
def deduccionAlquilerValencia (gasto : Centimos) (k : CondicionesAlquilerValencia) : Centimos :=
  minCentimos (aplicarPB gasto (k.porcentaje)) k.limite

/-- [Valencia 4] Uno.n) Los tres topes del alquiler valenciano no pasan de 1.100 €. -/
theorem limiteAlquilerValencia_le_1100 (k : CondicionesAlquilerValencia) :
    k.limite ≤ euros 1100 := by
  unfold CondicionesAlquilerValencia.limite
  split <;> decide

/-- [Valencia 4] Uno.n) Ningún escalón del alquiler valenciano permite deducir más de 1.100 €. -/
theorem deduccionAlquilerValencia_le_1100 (gasto : Centimos) (k : CondicionesAlquilerValencia) :
    deduccionAlquilerValencia gasto k ≤ euros 1100 := by
  unfold deduccionAlquilerValencia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (limiteAlquilerValencia_le_1100 k)

/-- [Valencia 4] Uno.n) El escalón superior domina al inferior: a igual gasto, más porcentaje y más tope. -/
theorem alquilerValencia_escalonSuperiorDomina (gasto : Centimos) :
    deduccionAlquilerValencia gasto {} ≤
      deduccionAlquilerValencia gasto { menorDe35Anios := true } ∧
    deduccionAlquilerValencia gasto { menorDe35Anios := true } ≤
      deduccionAlquilerValencia gasto
        { menorDe35Anios := true, discapacidadSesentaYCinco := true } := by
  constructor
  · unfold deduccionAlquilerValencia CondicionesAlquilerValencia.limite
      CondicionesAlquilerValencia.porcentaje CondicionesAlquilerValencia.numeroCumplidas
    exact minCentimos_monotona_enAmbos _ _ _ _
      (aplicarPB_monotono gasto 2000 2500 (by decide)) (by decide)
  · unfold deduccionAlquilerValencia CondicionesAlquilerValencia.limite
      CondicionesAlquilerValencia.porcentaje CondicionesAlquilerValencia.numeroCumplidas
    exact minCentimos_monotona_enAmbos _ _ _ _
      (aplicarPB_monotono gasto 2500 3000 (by decide)) (by decide)

example : ({} : CondicionesAlquilerValencia).numeroCumplidas = 0 := by decide
example : ({ menorDe35Anios := true } : CondicionesAlquilerValencia).numeroCumplidas = 1 := by decide
example : ¬ CumpleDosOMasCondiciones { menorDe35Anios := true } := by decide
example : CumpleDosOMasCondiciones
    { menorDe35Anios := true, discapacidadSesentaYCinco := true } := by decide
example : ¬ CumpleDosOMasCondiciones
    { victimaDeViolenciaDeGenero := true } := by decide
example : ({} : CondicionesAlquilerValencia).porcentaje = 2000 := by decide
example : deduccionAlquilerValencia (euros 4000) {} = euros 800 := by decide
example : deduccionAlquilerValencia (euros 4000) { menorDe35Anios := true } = euros 950 := by decide
example : deduccionAlquilerValencia (euros 4000)
    { menorDe35Anios := true, discapacidadSesentaYCinco := true } = euros 1100 := by decide
example : deduccionAlquilerValencia (euros 2000) {} = euros 400 := by decide

/-! ## Comunitat Valenciana: material escolar, salud y deporte -/

/-- [Valencia 4] Uno.v) Deducción por material escolar: 110 € por hijo en enseñanza primaria, ESO o
educación especial en centro público o concertado, siempre que el contribuyente —o su pareja, si viven
juntos— esté en situación de desempleo e inscrito como demandante de empleo. -/
def deduccionMaterialEscolarValencia (hijos : Nat) (enDesempleoInscrito : Bool) : Centimos :=
  if enDesempleoInscrito then euros 110 * hijos else 0

/-- [Valencia 4] Uno.ac) Gastos de la letra ac): los cinco conceptos numerados del precepto y la
condición de familia numerosa o monoparental, que eleva el límite de los dos primeros. -/
structure GastosDeSaludValencia where
  /-- Punto 1: tratamiento y cuidado de enfermedades crónicas de alta complejidad y «raras». -/
  cronicasComplejas : Centimos := 0
  /-- Punto 2: tratamiento y cuidado del daño cerebral adquirido y de la enfermedad de alzhéimer. -/
  danioCerebralOAlzheimer : Centimos := 0
  /-- Punto 3: salud bucodental de carácter no estético. -/
  bucodental : Centimos := 0
  /-- Punto 4: patologías relacionadas con la salud mental. -/
  saludMental : Centimos := 0
  /-- Punto 5: lentes graduadas, lentes de contacto y soluciones de mantenimiento. -/
  optica : Centimos := 0
  /-- El contribuyente forma parte de una familia numerosa o monoparental. Es un dato distinto del
  título de la letra d): la consideración de familia monoparental no exige título de familia numerosa y
  solo aquí eleva el límite de los puntos 1 y 2. -/
  familiaNumerosaOMonoparental : Bool := false
  deriving Repr, DecidableEq

/-- [Valencia 4] Uno.ac) 1 y 2 Límite de los dos primeros conceptos: 100 €, o 150 € si el contribuyente
forma parte de una familia numerosa o monoparental. -/
def limiteCronicasYDanioCerebralValencia (familiaNumerosaOMonoparental : Bool) : Centimos :=
  if familiaNumerosaOMonoparental then euros 150 else euros 100

/-- [Valencia 4] Uno.ac) 3 Tope de la deducción por salud bucodental no estética: 150 €. -/
def limiteSaludBucodentalValencia : Centimos := euros 150

/-- [Valencia 4] Uno.ac) 4 Tope de la deducción por atención a la salud mental: 150 €. -/
def limiteSaludMentalValencia : Centimos := euros 150

/-- [Valencia 4] Uno.ac) 5 Tope de la deducción por lentes graduadas, lentillas y soluciones: 100 €. -/
def limiteOpticaValencia : Centimos := euros 100

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) Base liquidable a partir de la cual se reducen los límites de las
letras ac) y ad): 54.000 € en tributación individual y 72.000 € en conjunta. Son umbrales propios, ajenos
a los 30.000 € / 47.000 € del apartado Cuatro. -/
def umbralDelLimiteSaludYDeporteValencia (individual : Bool) : Centimos :=
  if individual then euros 54000 else euros 72000

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) El tramo de reducción del límite es de 6.000 €: de 54.000 a
60.000 € en individual y de 72.000 a 78.000 € en conjunta. -/
def tramoDelLimiteSaludYDeporteValencia : Centimos := euros 6000

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) Porcentaje que se aplica al límite de las letras ac) y ad): el
100 % hasta 54.000 € (72.000 € en conjunta), la minoración lineal `100 × (1 − exceso / 6.000)` en el
tramo y el 0 % desde 60.000 € (78.000 €). -/
def porcentajeDelLimiteSaludYDeporteValencia (base : Centimos) (individual : Bool) : PuntosBasicos :=
  let u := umbralDelLimiteSaludYDeporteValencia individual
  if base ≤ u then 10000
  else if base ≤ u + tramoDelLimiteSaludYDeporteValencia then
    10000 - ((base - u) * 10000 / tramoDelLimiteSaludYDeporteValencia)
  else 0

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) Límite de la deducción ya reducido por la base liquidable. El
precepto multiplica «los límites de deducción» —en la letra ac)— y «el límite de deducción» —en la letra
ad)— por el porcentaje, de modo que lo que se reduce es el tope y no el importe ya calculado. -/
def limiteConBaseLiquidable (limite base : Centimos) (individual : Bool) : Centimos :=
  aplicarPB limite (porcentajeDelLimiteSaludYDeporteValencia base individual)

/-- [Valencia 4] Uno.ac) 1 Las cantidades satisfechas por el tratamiento y cuidado de las enfermedades
crónicas de alta complejidad y las «raras», sin rebasar el límite del punto, que el requisito a) reduce
con la base liquidable. -/
def deduccionCronicasComplejasValencia (gasto : Centimos) (familiaNumerosaOMonoparental : Bool)
    (base : Centimos) (individual : Bool) : Centimos :=
  minCentimos gasto
    (limiteConBaseLiquidable (limiteCronicasYDanioCerebralValencia familiaNumerosaOMonoparental)
      base individual)

/-- [Valencia 4] Uno.ac) 2 Las cantidades satisfechas por el tratamiento y cuidado del daño cerebral
adquirido o de la enfermedad de alzhéimer, sin rebasar el límite del punto. -/
def deduccionDanioCerebralOAlzheimerValencia (gasto : Centimos)
    (familiaNumerosaOMonoparental : Bool) (base : Centimos) (individual : Bool) : Centimos :=
  minCentimos gasto
    (limiteConBaseLiquidable (limiteCronicasYDanioCerebralValencia familiaNumerosaOMonoparental)
      base individual)

/-- [Valencia 4] Uno.ac) 3 El 30 % de los gastos de salud bucodental de carácter no estético, sin rebasar
el límite del punto. -/
def deduccionSaludBucodentalValencia (gasto base : Centimos) (individual : Bool) : Centimos :=
  minCentimos (aplicarPorcentaje gasto 30)
    (limiteConBaseLiquidable limiteSaludBucodentalValencia base individual)

/-- [Valencia 4] Uno.ac) 4 El 30 % de los gastos de atención a patologías de salud mental, sin rebasar el
límite del punto. -/
def deduccionSaludMentalValencia (gasto base : Centimos) (individual : Bool) : Centimos :=
  minCentimos (aplicarPorcentaje gasto 30)
    (limiteConBaseLiquidable limiteSaludMentalValencia base individual)

/-- [Valencia 4] Uno.ac) 5 El 30 % de los gastos de lentes graduadas, lentes de contacto y soluciones de
mantenimiento, sin rebasar el límite del punto. -/
def deduccionOpticaValencia (gasto base : Centimos) (individual : Bool) : Centimos :=
  minCentimos (aplicarPorcentaje gasto 30)
    (limiteConBaseLiquidable limiteOpticaValencia base individual)

/-- [Valencia 4] Uno.ac) La suma de los cinco conceptos de la letra ac): el precepto los declara
compatibles entre sí y no fija un tope conjunto, de modo que cada uno conserva su límite y 700 € es solo
la suma aritmética de los cinco topes en su versión más alta (150 + 150 + 150 + 150 + 100). -/
def deduccionGastosDeSaludValencia (g : GastosDeSaludValencia) (base : Centimos)
    (individual : Bool) : Centimos :=
  deduccionCronicasComplejasValencia g.cronicasComplejas g.familiaNumerosaOMonoparental base
      individual +
    deduccionDanioCerebralOAlzheimerValencia g.danioCerebralOAlzheimer g.familiaNumerosaOMonoparental
        base individual +
    deduccionSaludBucodentalValencia g.bucodental base individual +
    deduccionSaludMentalValencia g.saludMental base individual +
    deduccionOpticaValencia g.optica base individual

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) El porcentaje que reduce los límites queda entre el 0 % y el
100 %. -/
theorem porcentajeDelLimiteSaludYDeporteValencia_le_cien (base : Centimos) (individual : Bool) :
    porcentajeDelLimiteSaludYDeporteValencia base individual ≤ 10000 := by
  unfold porcentajeDelLimiteSaludYDeporteValencia
  dsimp only
  split
  · exact Nat.le_refl 10000
  · split
    · exact Nat.sub_le _ _
    · exact Nat.zero_le 10000

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) La reducción por base liquidable nunca eleva el límite que fija
el precepto. -/
theorem limiteConBaseLiquidable_le (limite base : Centimos) (individual : Bool) :
    limiteConBaseLiquidable limite base individual ≤ limite :=
  aplicarPB_le_cien limite _ (porcentajeDelLimiteSaludYDeporteValencia_le_cien base individual)

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) Desde 60.000 € de base liquidable —78.000 € en conjunta— el
límite de las letras ac) y ad) queda en cero. -/
theorem porcentajeDelLimiteSaludYDeporteValencia_cero (base : Centimos) (individual : Bool)
    (h : umbralDelLimiteSaludYDeporteValencia individual + tramoDelLimiteSaludYDeporteValencia < base) :
    porcentajeDelLimiteSaludYDeporteValencia base individual = 0 := by
  unfold porcentajeDelLimiteSaludYDeporteValencia
  dsimp only
  have h₁ : ¬ base ≤ umbralDelLimiteSaludYDeporteValencia individual :=
    Nat.not_le_of_gt (Nat.lt_of_le_of_lt (Nat.le_add_right _ _) h)
  have h₂ : ¬ base ≤ umbralDelLimiteSaludYDeporteValencia individual + tramoDelLimiteSaludYDeporteValencia :=
    Nat.not_le_of_gt h
  rw [ite_eq_right h₁, ite_eq_right h₂]

/-- [Valencia 4] Uno.ac) 1 La deducción por enfermedades crónicas de alta complejidad y «raras» nunca
rebasa el límite del punto. -/
theorem deduccionCronicasComplejasValencia_le_limite (gasto : Centimos)
    (familiaNumerosaOMonoparental : Bool) (base : Centimos) (individual : Bool) :
    deduccionCronicasComplejasValencia gasto familiaNumerosaOMonoparental base individual ≤
      limiteCronicasYDanioCerebralValencia familiaNumerosaOMonoparental := by
  unfold deduccionCronicasComplejasValencia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (limiteConBaseLiquidable_le _ _ _)

/-- [Valencia 4] Uno.ac) 2 La deducción por daño cerebral adquirido o alzhéimer nunca rebasa el límite
del punto. -/
theorem deduccionDanioCerebralOAlzheimerValencia_le_limite (gasto : Centimos)
    (familiaNumerosaOMonoparental : Bool) (base : Centimos) (individual : Bool) :
    deduccionDanioCerebralOAlzheimerValencia gasto familiaNumerosaOMonoparental base individual ≤
      limiteCronicasYDanioCerebralValencia familiaNumerosaOMonoparental := by
  unfold deduccionDanioCerebralOAlzheimerValencia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (limiteConBaseLiquidable_le _ _ _)

/-- [Valencia 4] Uno.ac) 3 La deducción por salud bucodental no rebasa su límite. -/
theorem deduccionSaludBucodentalValencia_le_limite (gasto base : Centimos) (individual : Bool) :
    deduccionSaludBucodentalValencia gasto base individual ≤ limiteSaludBucodentalValencia := by
  unfold deduccionSaludBucodentalValencia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (limiteConBaseLiquidable_le _ _ _)

/-- [Valencia 4] Uno.ac) 4 La deducción por salud mental no rebasa su límite. -/
theorem deduccionSaludMentalValencia_le_limite (gasto base : Centimos) (individual : Bool) :
    deduccionSaludMentalValencia gasto base individual ≤ limiteSaludMentalValencia := by
  unfold deduccionSaludMentalValencia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (limiteConBaseLiquidable_le _ _ _)

/-- [Valencia 4] Uno.ac) 5 La deducción por lentes y lentillas no rebasa su límite. -/
theorem deduccionOpticaValencia_le_limite (gasto base : Centimos) (individual : Bool) :
    deduccionOpticaValencia gasto base individual ≤ limiteOpticaValencia := by
  unfold deduccionOpticaValencia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (limiteConBaseLiquidable_le _ _ _)

/-- [Valencia 4] Uno.ac) 3 La deducción por salud bucodental no pasa de 150 €. -/
theorem deduccionSaludBucodentalValencia_le_150 (gasto base : Centimos) (individual : Bool) :
    deduccionSaludBucodentalValencia gasto base individual ≤ euros 150 :=
  deduccionSaludBucodentalValencia_le_limite gasto base individual

/-- [Valencia 4] Uno.ac) 4 La deducción por salud mental no pasa de 150 €. -/
theorem deduccionSaludMentalValencia_le_150 (gasto base : Centimos) (individual : Bool) :
    deduccionSaludMentalValencia gasto base individual ≤ euros 150 :=
  deduccionSaludMentalValencia_le_limite gasto base individual

/-- [Valencia 4] Uno.ac) 5 La deducción por lentes y lentillas no pasa de 100 €. -/
theorem deduccionOpticaValencia_le_100 (gasto base : Centimos) (individual : Bool) :
    deduccionOpticaValencia gasto base individual ≤ euros 100 :=
  deduccionOpticaValencia_le_limite gasto base individual

/-- [Valencia 4] Uno.ac) La suma de los cinco conceptos se queda en la suma de sus topes; como el
precepto los declara compatibles entre sí y no fija un tope conjunto, no hay una cota legal única que
pueda enunciarse aparte de la aritmética de los topes. -/
theorem deduccionGastosDeSaludValencia_le_sumaDeTopes (g : GastosDeSaludValencia) (base : Centimos)
    (individual : Bool) :
    deduccionGastosDeSaludValencia g base individual ≤
      limiteCronicasYDanioCerebralValencia g.familiaNumerosaOMonoparental +
        limiteCronicasYDanioCerebralValencia g.familiaNumerosaOMonoparental +
        limiteSaludBucodentalValencia + limiteSaludMentalValencia + limiteOpticaValencia := by
  unfold deduccionGastosDeSaludValencia
  have h₁ := deduccionCronicasComplejasValencia_le_limite g.cronicasComplejas
    g.familiaNumerosaOMonoparental base individual
  have h₂ := deduccionDanioCerebralOAlzheimerValencia_le_limite g.danioCerebralOAlzheimer
    g.familiaNumerosaOMonoparental base individual
  have h₃ := deduccionSaludBucodentalValencia_le_limite g.bucodental base individual
  have h₄ := deduccionSaludMentalValencia_le_limite g.saludMental base individual
  have h₅ := deduccionOpticaValencia_le_limite g.optica base individual
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add h₁ h₂) h₃) h₄) h₅

/-- [Valencia 4] Uno.ad) Perfil del contribuyente a efectos de la deducción por deporte y actividades
saludables. -/
inductive PerfilDeportistaValencia where
  /-- Sin edad ni discapacidad que eleven el porcentaje. -/
  | general
  /-- Mayor de 65 años o discapacidad igual o superior al 33 %. -/
  | mayorDe65ODiscapacidad33
  /-- Mayor de 75 años o discapacidad igual o superior al 65 %. -/
  | mayorDe75ODiscapacidad65
  deriving Repr, DecidableEq

/-- [Valencia 4] Uno.ad) Porcentaje de la deducción por deporte: 30 %, 50 % o 100 % según el perfil. -/
def porcentajeDeporteValencia : PerfilDeportistaValencia → Nat
  | .general => 30
  | .mayorDe65ODiscapacidad33 => 50
  | .mayorDe75ODiscapacidad65 => 100

/-- [Valencia 4] Uno.ad) Tope de la deducción por deporte y actividades saludables: 150 €. -/
def limiteDeporteValencia : Centimos := euros 150

/-- [Valencia 4] Uno.ad) El porcentaje de las cuotas deportivas y de actividades saludables que
corresponda al perfil, sin rebasar el límite del precepto, que el requisito a) reduce con la base
liquidable. -/
def deduccionDeporteValencia (cuotas base : Centimos) (individual : Bool)
    (p : PerfilDeportistaValencia) : Centimos :=
  minCentimos (aplicarPorcentaje cuotas (porcentajeDeporteValencia p))
    (limiteConBaseLiquidable limiteDeporteValencia base individual)

/-- [Valencia 4] Uno.ad) La deducción valenciana por deporte nunca rebasa los 150 €. -/
theorem deduccionDeporteValencia_le_150 (cuotas base : Centimos) (individual : Bool)
    (p : PerfilDeportistaValencia) :
    deduccionDeporteValencia cuotas base individual p ≤ euros 150 := by
  unfold deduccionDeporteValencia limiteDeporteValencia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (limiteConBaseLiquidable_le _ _ _)

/-- [Valencia 4] Uno.ad) a) Por encima de los 60.000 € de base liquidable —78.000 € en conjunta— no queda
deducción por deporte, porque el límite del precepto se reduce a cero. -/
theorem deduccionDeporteValencia_cero (cuotas base : Centimos) (individual : Bool)
    (p : PerfilDeportistaValencia)
    (h : umbralDelLimiteSaludYDeporteValencia individual + tramoDelLimiteSaludYDeporteValencia < base) :
    deduccionDeporteValencia cuotas base individual p = 0 := by
  have hlimite : limiteConBaseLiquidable limiteDeporteValencia base individual = 0 := by
    unfold limiteConBaseLiquidable
    rw [porcentajeDelLimiteSaludYDeporteValencia_cero base individual h]
    simp [aplicarPB]
  have hmin : minCentimos (aplicarPorcentaje cuotas (porcentajeDeporteValencia p)) 0 = 0 := by
    unfold minCentimos
    split
    · rename_i hle
      exact Nat.le_antisymm hle (Nat.zero_le _)
    · rfl
  unfold deduccionDeporteValencia
  rw [hlimite]
  exact hmin

/-- [Valencia 4] Uno.ad) Los porcentajes del deporte valenciano son el 30 %, el 50 % y el 100 %. -/
theorem porcentajesDeporteValencia :
    porcentajeDeporteValencia .general = 30 ∧
      porcentajeDeporteValencia .mayorDe65ODiscapacidad33 = 50 ∧
      porcentajeDeporteValencia .mayorDe75ODiscapacidad65 = 100 := by decide

example : deduccionMaterialEscolarValencia 1 true = euros 110 := by decide
example : deduccionMaterialEscolarValencia 3 true = euros 330 := by decide
example : deduccionMaterialEscolarValencia 2 false = 0 := by decide
example : deduccionSaludBucodentalValencia (euros 200) (euros 25000) true = euros 60 := by decide
example : deduccionSaludBucodentalValencia (euros 1000) (euros 25000) true = euros 150 := by decide
example : deduccionSaludMentalValencia (euros 1000) (euros 25000) true = euros 150 := by decide
example : deduccionOpticaValencia (euros 1000) (euros 25000) true = euros 100 := by decide
example : deduccionSaludBucodentalValencia (euros 1000) (euros 57000) true = euros 75 := by decide
example : deduccionSaludBucodentalValencia (euros 200) (euros 57000) true = euros 60 := by decide
example : deduccionSaludBucodentalValencia (euros 1000) (euros 60000) true = 0 := by decide
example : deduccionGastosDeSaludValencia
    { bucodental := euros 1000, saludMental := euros 1000, optica := euros 1000 } (euros 25000) true =
  euros 400 := by decide
example : deduccionGastosDeSaludValencia
    { cronicasComplejas := euros 1000, danioCerebralOAlzheimer := euros 1000 } (euros 25000) true =
  euros 200 := by decide
example : deduccionGastosDeSaludValencia
    { cronicasComplejas := euros 1000, danioCerebralOAlzheimer := euros 1000,
      familiaNumerosaOMonoparental := true } (euros 25000) true = euros 300 := by decide
example : deduccionDeporteValencia (euros 1000) (euros 25000) true .general = euros 150 := by decide
example : deduccionDeporteValencia (euros 100) (euros 25000) true .mayorDe75ODiscapacidad65 =
  euros 100 := by decide
example : deduccionDeporteValencia (euros 300) (euros 25000) true .mayorDe65ODiscapacidad33 =
  euros 150 := by decide
example : deduccionDeporteValencia (euros 1000) (euros 57000) true .general = euros 75 := by decide

/-! ## Comunitat Valenciana: reducción por base liquidable ([Valencia 4] Cuatro y Cinco) -/

/-- [Valencia 4] Cinco.1 Base liquidable a partir de la cual empieza a reducirse la deducción de las
letras enumeradas en el apartado Cuatro —cuyo techo es de 30.000 € en individual y 47.000 € en conjunta—:
27.000 € en tributación individual y 44.000 € en conjunta. -/
def umbralDeReduccionValencia (individual : Bool) : Centimos :=
  if individual then euros 27000 else euros 44000

/-- [Valencia 4] Cinco.1 El tramo de reducción es de 3.000 € en las dos modalidades: de 27.000 a 30.000 en
individual y de 44.000 a 47.000 en conjunta. -/
def tramoDeReduccionValencia : Centimos := euros 3000

/-- [Valencia 4] Cinco.1 Porcentaje de la deducción según la base liquidable: el 100 % hasta el umbral, la
minoración lineal `100 × (1 − exceso / 3.000)` dentro del tramo y el 0 % desde el techo del apartado
Cuatro. -/
def porcentajeDeReduccionValencia (base : Centimos) (individual : Bool) : PuntosBasicos :=
  let u := umbralDeReduccionValencia individual
  if base ≤ u then 10000
  else if base ≤ u + tramoDeReduccionValencia then
    10000 - ((base - u) * 10000 / tramoDeReduccionValencia)
  else 0

/-- [Valencia 4] Cinco.1 El porcentaje de la reducción valenciana siempre queda entre el 0 % y el 100 %. -/
theorem porcentajeDeReduccionValencia_le_cien (base : Centimos) (individual : Bool) :
    porcentajeDeReduccionValencia base individual ≤ 10000 := by
  unfold porcentajeDeReduccionValencia
  dsimp only
  split
  · exact Nat.le_refl 10000
  · split
    · exact Nat.sub_le _ _
    · exact Nat.zero_le 10000

/-- [Valencia 4] Cinco.1 a) y b) Aplica el porcentaje de reducción al importe de la deducción. -/
def aplicarReduccionValencia (importe base : Centimos) (individual : Bool) : Centimos :=
  aplicarPB importe (porcentajeDeReduccionValencia base individual)

/-- [Valencia 4] Cinco.1 La reducción por base liquidable nunca aumenta la deducción. -/
theorem aplicarReduccionValencia_le (importe base : Centimos) (individual : Bool) :
    aplicarReduccionValencia importe base individual ≤ importe := by
  unfold aplicarReduccionValencia
  exact aplicarPB_le_cien importe _ (porcentajeDeReduccionValencia_le_cien base individual)

/-- [Valencia 4] Cinco.1 y Cuatro Por encima del umbral más el tramo —es decir, desde el techo del
apartado Cuatro— la deducción queda en cero. -/
theorem porcentajeDeReduccionValencia_cero (base : Centimos) (individual : Bool)
    (h : umbralDeReduccionValencia individual + tramoDeReduccionValencia < base) :
    porcentajeDeReduccionValencia base individual = 0 := by
  unfold porcentajeDeReduccionValencia
  dsimp only
  have h₁ : ¬ base ≤ umbralDeReduccionValencia individual :=
    Nat.not_le_of_gt (Nat.lt_of_le_of_lt (Nat.le_add_right _ _) h)
  have h₂ : ¬ base ≤ umbralDeReduccionValencia individual + tramoDeReduccionValencia :=
    Nat.not_le_of_gt h
  rw [ite_eq_right h₁, ite_eq_right h₂]

/-- [Valencia 4] Cinco.1 En el umbral exacto la deducción se aplica íntegra. -/
theorem porcentajeDeReduccionValencia_integro (individual : Bool) :
    porcentajeDeReduccionValencia (umbralDeReduccionValencia individual) individual = 10000 := by
  unfold porcentajeDeReduccionValencia
  dsimp only
  rw [ite_eq_left (Nat.le_refl _)]

/-- [Valencia 4] Cinco.1 La reducción sobre el total y la reducción concepto a concepto solo difieren por
el truncamiento al céntimo: con dos deducciones de 1,01 € al 50 % salen 1,01 € por el total y 1,00 € por
conceptos. -/
theorem reduccionValencia_difierePorTruncamiento :
    aplicarReduccionValencia (101 + 101) (euros 28500) true = 101 ∧
      aplicarReduccionValencia 101 (euros 28500) true +
        aplicarReduccionValencia 101 (euros 28500) true = 100 := by decide

example : umbralDeReduccionValencia true = euros 27000 := by decide
example : umbralDeReduccionValencia false = euros 44000 := by decide
example : porcentajeDeReduccionValencia (euros 27000) true = 10000 := by decide
example : porcentajeDeReduccionValencia (euros 28500) true = 5000 := by decide
example : porcentajeDeReduccionValencia (euros 30000) true = 0 := by decide
example : porcentajeDeReduccionValencia (euros 30500) true = 0 := by decide
example : porcentajeDeReduccionValencia (euros 47000) false = 0 := by decide
example : porcentajeDeReduccionValencia (euros 45500) false = 5000 := by decide
example : aplicarReduccionValencia (euros 297) (euros 28500) true = 14850 := by decide
example : aplicarReduccionValencia (euros 297) (euros 25000) true = euros 297 := by decide

/-! ## Comunitat Valenciana: total agregado -/

/-- Conceptos del catálogo valenciano formalizados. -/
inductive NombreConceptoValencia where
  /-- Art. 4.Uno.a): nacimiento, adopción, delegación de guarda o acogimiento. -/
  | nacimiento
  /-- Art. 4.Uno.d): familia numerosa o monoparental. -/
  | familiaNumerosa
  /-- Art. 4.Uno.e): guardería y primer ciclo de educación infantil. -/
  | guarderia
  /-- Art. 4.Uno.n): alquiler o cesión en uso de la vivienda habitual. -/
  | alquiler
  /-- Art. 4.Uno.v): material escolar. -/
  | materialEscolar
  /-- Art. 4.Uno.ac): gastos de salud. -/
  | gastosDeSalud
  /-- Art. 4.Uno.ad): deporte y actividades saludables. -/
  | deporte
  deriving Repr, DecidableEq

/-- Los datos que el catálogo valenciano necesita de una declaración. -/
structure DatosValencia where
  /-- Orden del hijo nacido, adoptado o acogido en el ejercicio (0 si no hay hecho). -/
  ordenDelHijo : Nat := 0
  /-- Ejercicios transcurridos desde el hecho (0 en el propio ejercicio). -/
  aniosDesdeElNacimiento : Nat := 0
  /-- Categoría del título de familia numerosa o monoparental. -/
  familiaNumerosa : CategoriaFamiliaNumerosa := .sinTitulo
  /-- Gasto en guardería por cada menor de tres años. -/
  gastoGuarderiaPorMenor : Centimos := 0
  /-- Menores de tres años en guardería o primer ciclo. -/
  menoresEnGuarderia : Nat := 0
  /-- Cantidades satisfechas por el alquiler o la cesión en uso de la vivienda habitual. -/
  gastoAlquiler : Centimos := 0
  /-- Condiciones personales del arrendatario. -/
  condicionesAlquiler : CondicionesAlquilerValencia := {}
  /-- Hijos en primaria, ESO o educación especial en centro público o concertado. -/
  hijosConMaterialEscolar : Nat := 0
  /-- El contribuyente, o su pareja si viven juntos, está en situación de desempleo e inscrito como
  demandante de empleo en un servicio público de empleo ([Valencia 4] Uno.v).2). -/
  desempleoInscrito : Bool := false
  /-- Gastos de salud de la letra ac) y su condición de familia numerosa o monoparental. -/
  gastosDeSalud : GastosDeSaludValencia := {}
  /-- Cuotas deportivas y de actividades saludables. -/
  cuotasDeportivas : Centimos := 0
  /-- Perfil del contribuyente a efectos del deporte. -/
  perfilDeportista : PerfilDeportistaValencia := .general
  /-- Suma de la base liquidable general y de la del ahorro. -/
  baseLiquidable : Centimos := 0
  /-- La declaración es individual (`true`) o conjunta (`false`). -/
  declaracionIndividual : Bool := true
  deriving Repr, DecidableEq

/-- [Valencia 4] Cuatro ¿Está la letra de este concepto en la enumeración del apartado Cuatro, cuyos
«importes y límites de deducción» reduce el porcentaje del apartado Cinco.1? Las letras ac) y ad) no están
en esa enumeración: su requisito a) fija umbrales propios y reduce el límite, no el importe. -/
def esReduciblePorBaseValencia : NombreConceptoValencia → Bool
  | .nacimiento | .familiaNumerosa | .guarderia | .alquiler | .materialEscolar => true
  | .gastosDeSalud | .deporte => false

/-- [Valencia 4] Uno.a), 1.d), 1.e), 1.n), 1.v), 1.ac) y 1.ad) El desglose del catálogo valenciano: cada
concepto con su importe, todavía sin la reducción por base liquidable del apartado Cinco.1 —que solo
alcanza a las letras del apartado Cuatro— y con el límite propio de las letras ac) y ad) ya aplicado. -/
def desgloseValencia (d : DatosValencia) : List (Concepto NombreConceptoValencia) :=
  [ { nombre := .nacimiento
      importe := deduccionNacimientoValencia d.ordenDelHijo d.aniosDesdeElNacimiento }
  , { nombre := .familiaNumerosa
      importe := deduccionFamiliaNumerosaValencia d.familiaNumerosa }
  , { nombre := .guarderia
      importe := deduccionGuarderiaValencia d.gastoGuarderiaPorMenor * d.menoresEnGuarderia }
  , { nombre := .alquiler
      importe := deduccionAlquilerValencia d.gastoAlquiler d.condicionesAlquiler }
  , { nombre := .materialEscolar
      importe := deduccionMaterialEscolarValencia d.hijosConMaterialEscolar d.desempleoInscrito }
  , { nombre := .gastosDeSalud
      importe := deduccionGastosDeSaludValencia d.gastosDeSalud d.baseLiquidable
        d.declaracionIndividual }
  , { nombre := .deporte
      importe := deduccionDeporteValencia d.cuotasDeportivas d.baseLiquidable d.declaracionIndividual
        d.perfilDeportista } ]

/-- [Valencia 4] Cuatro Los conceptos del desglose cuya deducción se reduce por la base liquidable. -/
def desgloseReducibleValencia (d : DatosValencia) : List (Concepto NombreConceptoValencia) :=
  (desgloseValencia d).filter (fun x => esReduciblePorBaseValencia x.nombre)

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) Los conceptos del desglose que no se reducen por la base
liquidable del apartado Cinco.1 porque ya llevan el límite propio de su letra. -/
def desgloseNoReducibleValencia (d : DatosValencia) : List (Concepto NombreConceptoValencia) :=
  (desgloseValencia d).filter (fun x => !esReduciblePorBaseValencia x.nombre)

/-- [Valencia 4] Uno El total valenciano antes de la reducción por base liquidable. -/
def totalValenciaBruto (d : DatosValencia) : Centimos :=
  subtotal (desgloseValencia d)

/-- [Valencia 4] Cinco.1 Total valenciano aplicando la reducción por base liquidable concepto a concepto,
solo a las letras del apartado Cuatro. -/
def totalValenciaPorConceptos (d : DatosValencia) : Centimos :=
  (desgloseReducibleValencia d).foldr
    (fun x acc => aplicarReduccionValencia x.importe d.baseLiquidable d.declaracionIndividual + acc) 0 +
  subtotal (desgloseNoReducibleValencia d)

/-- [Valencia 4] Uno, Cuatro y Cinco.1 Total de las deducciones autonómicas valencianas. La reducción por
base liquidable alcanza solo a las letras enumeradas en el apartado Cuatro —a) nacimiento, d) familia
numerosa, e) guardería, n) alquiler y v) material escolar— y se aplica según el criterio del módulo; las
letras ac) y ad) entran con el límite que les reduce su propio requisito a), que no depende de ese
criterio. -/
def totalValencia (d : DatosValencia) (c : Criterios := {}) : Centimos :=
  if c.reduccionValenciaSobreElTotal then
    aplicarReduccionValencia (subtotal (desgloseReducibleValencia d)) d.baseLiquidable
        d.declaracionIndividual +
      subtotal (desgloseNoReducibleValencia d)
  else totalValenciaPorConceptos d

/-- [Valencia 4] Uno.a), 1.d), 1.e), 1.n), 1.v), 1.ac) y 1.ad) Datos de una familia valenciana con un hijo
nacido en el ejercicio, familia numerosa general, un menor en guardería, inquilino sin condiciones
especiales, un hijo con material escolar, el contribuyente en desempleo inscrito y gastos de salud y
deporte hasta el tope. -/
def casoValencia : DatosValencia :=
  { ordenDelHijo := 1
    aniosDesdeElNacimiento := 0
    familiaNumerosa := .general
    gastoGuarderiaPorMenor := euros 2000
    menoresEnGuarderia := 1
    gastoAlquiler := euros 4000
    condicionesAlquiler := {}
    hijosConMaterialEscolar := 1
    desempleoInscrito := true
    gastosDeSalud :=
      { bucodental := euros 1000, saludMental := euros 1000, optica := euros 1000 }
    cuotasDeportivas := euros 1000
    perfilDeportista := .general
    baseLiquidable := euros 25000
    declaracionIndividual := true }

/-- [Valencia 4] Uno El total valenciano del caso comprobado: 600 € de nacimiento, 330 € de familia
numerosa, 297 € de guardería, 800 € de alquiler, 110 € de material escolar, 400 € de salud y 150 € de
deporte. -/
theorem totalValencia_caso : totalValencia casoValencia = euros 2687 := by decide

/-- [Valencia 4] Cinco.1 Con la base liquidable por debajo del umbral, la reducción no recorta nada. -/
theorem totalValencia_enElUmbral :
    totalValencia { casoValencia with baseLiquidable := euros 27000 } = euros 2687 := by decide

/-- [Valencia 4] Cinco.1 Con la base liquidable a mitad del tramo se reduce a la mitad lo que está en el
apartado Cuatro —2.137 € que quedan en 1.068,50 €—, mientras que la salud y el deporte conservan su límite
propio: 400 € + 150 €. -/
theorem totalValencia_enLaMitadDelTramo :
    totalValencia { casoValencia with baseLiquidable := euros 28500 } = 161850 := by decide

/-- [Valencia 4] Cuatro y Cinco.1 Por encima del tramo del apartado Cinco.1 se anulan las letras del
apartado Cuatro, pero no la salud y el deporte, que tienen umbrales propios de 60.000 € / 78.000 €: quedan
los 400 € y los 150 €. -/
theorem totalValencia_porEncimaDelTramo :
    totalValencia { casoValencia with baseLiquidable := euros 31000 } = euros 550 := by decide

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) A mitad del tramo propio de la salud y el deporte, el límite se
reduce a la mitad —75 € + 75 € + 50 € de una parte y 75 € de otra— y el total no depende del criterio de
reducción, que solo rige para el apartado Cuatro. -/
theorem totalValencia_saludYDeporteConLimitePropio :
    totalValencia { casoValencia with baseLiquidable := euros 57000 } = euros 275 ∧
      totalValencia { casoValencia with baseLiquidable := euros 57000 }
        { reduccionValenciaSobreElTotal := false } = euros 275 := by decide

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) La reducción de la base liquidable recae sobre el límite y no sobre
el importe: con 200 € de gasto bucodental y 57.000 € de base, la deducción son los 60 € del 30 % del gasto y
no la mitad de esos 60 €. -/
theorem totalValencia_saludPorDebajoDelLimiteNoSeReduce :
    totalValencia
      { casoValencia with
        baseLiquidable := euros 57000
        cuotasDeportivas := 0
        gastosDeSalud := { bucodental := euros 200 } } = euros 60 := by
  decide

/-- [Valencia 4] Uno.ac) a) y Uno.ad) a) Por encima de los 60.000 € de base liquidable no queda deducción de
salud ni de deporte, y por encima del tramo del apartado Cuatro tampoco las demás. -/
theorem totalValencia_sinDeduccionPorEncimaDelTecho :
    totalValencia { casoValencia with baseLiquidable := euros 60001 } = 0 := by decide

/-- [Valencia 4] Cinco.1 La reducción concepto a concepto coincide con la del total cuando los importes son
pares. -/
theorem totalValencia_losDosCriteriosCoincidenEnElCaso :
    totalValencia casoValencia { reduccionValenciaSobreElTotal := false } =
      totalValencia casoValencia := by decide

example : (desgloseValencia casoValencia).length = 7 := by decide
example : (desgloseReducibleValencia casoValencia).length = 5 := by decide
example : (desgloseNoReducibleValencia casoValencia).length = 2 := by decide
example : totalValenciaBruto casoValencia = euros 2687 := by decide
example : totalValencia casoValencia = subtotal (desgloseValencia casoValencia) := by decide
example : totalValencia { casoValencia with baseLiquidable := euros 57000 } = 27500 := by decide
example : totalValencia { casoValencia with desempleoInscrito := false } = euros 2577 := by decide

/-! ## Cierre: las dos comunidades del módulo -/

/-- Las comunidades autónomas cuyo catálogo de deducciones formaliza este módulo. -/
def comunidadesFormalizadas : List ComunidadAutonoma :=
  [.andalucia, .comunitatValenciana]

/-- Las dos comunidades del módulo son de régimen común: sus deducciones se aprueban al amparo de la
Ley 22/2009 y no de un concierto o convenio foral. -/
theorem comunidadesFormalizadas_sonDeRegimenComun :
    comunidadesFormalizadas.all (fun c => c.esRegimenComun) = true := by decide

example : comunidadesFormalizadas.length = 2 := by decide
example : comunidadesFormalizadas.head? = some ComunidadAutonoma.andalucia := by decide
example : ComunidadAutonoma.paisVasco.esRegimenComun = false := by decide

end LeyEspanola.Territorial.DeduccionesIRPFAndaluciaYValencia
