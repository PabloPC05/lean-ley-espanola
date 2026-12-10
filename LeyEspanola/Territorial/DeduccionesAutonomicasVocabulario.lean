import LeyEspanola.IRPF.Tipos
import LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA

/-!
# Vocabulario común de las deducciones autonómicas: porcentaje con tope, tramos y límite en la cuota

El art. 46.1.c) de la Ley 22/2009, de 18 de diciembre, por la que se regula el sistema de financiación
de las comunidades autónomas de régimen común y Ciudades con Estatuto de Autonomía
(`BOE-A-2009-20375`), atribuye a cada comunidad autónoma de régimen común la competencia normativa
sobre las **deducciones en la cuota íntegra autonómica** del IRPF por circunstancias personales y
familiares, por inversiones no empresariales y por aplicación de renta, y le reconoce también la
competencia para fijar **los límites de deducción**, la justificación exigible y las reglas especiales
de la tributación conjunta. El apartado 4 del mismo artículo cierra la liquidación con una regla que
vale para todas: «La cuota líquida autonómica no podrá ser negativa».

`LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA` parametriza cuatro familias de deducción
—arrendamiento, nacimiento o adopción, guardería y familia numerosa— con la estructura `Variante`, que
no tiene campos para donaciones, inversiones, gastos de consumo, prorrateos por cotitular ni tramos por
base imponible. Este módulo aporta el vocabulario que necesitan las deducciones que faltan de la
**Región de Murcia** ([Murcia 1]) y de **La Rioja** ([La Rioja 32]) **sin tocar** `Variante`: las diez
instancias ya verificadas de `DeduccionesIRPFRestoCCAA` siguen compilando contra su estructura y cada
módulo nuevo describe las suyas con la de aquí.

Citas que se abrevian en los docstrings:

* [Ley22/2009 46.1.c)] Ley 22/2009, de 18 de diciembre, de financiación de las comunidades autónomas de
  régimen común y Ciudades con Estatuto de Autonomía, art. 46.1.c), y art. 46.4 para la cuota líquida
  no negativa (`BOE-A-2009-20375`).
* [Murcia 1] Decreto Legislativo 1/2010, de 5 de noviembre, por el que se aprueba el Texto Refundido de
  las disposiciones legales vigentes en la Región de Murcia en materia de tributos cedidos
  (`BOE-A-2011-10542`), art. 1, en la redacción del art. 1 de la Ley 3/2025, de 23 de julio, de
  Presupuestos Generales de la Comunidad Autónoma de la Región de Murcia para el ejercicio 2025
  (`BOE-A-2025-16147`), vigente desde el 25 de julio de 2025 y con efectos desde el 1 de enero de 2025.
* [La Rioja 32] Ley 10/2017, de 27 de octubre, por la que se consolidan las disposiciones legales de la
  Comunidad Autónoma de La Rioja en materia de impuestos propios y tributos cedidos
  (`BOE-A-2017-13750`), art. 32.

Formalizado:

* el **gasto acreditable** (`ConceptoDeGasto` y `GastoAcreditable`): los importes anuales que las normas
  comprueban —vivienda, donativos por tipo, inversión no empresarial, gastos de consumo y cuotas de
  empleados de hogar— en céntimos, con el selector `GastoAcreditable.cantidad`, el predicado
  `GastoAcreditable.Acredita` y su instancia `Decidable`;
* la **deducción porcentual** (`DeduccionPorcentual`): porcentaje en puntos básicos, base máxima, tope
  individual, tope de la tributación conjunta y tope por unidad —el tope por hijo del art. 1.Tres
  murciano y el tope por menor del 32.3 riojano—, con `baseAplicable`, `topeDeLaDeclaracion`,
  `topeAplicable` e `importe`, que trunca en céntimos como `LeyEspanola.IRPF.Tipos`, y con el predicado
  `DeduccionPorcentual.CabeEnLaCuota` y su instancia `Decidable`;
* los **tramos por base imponible** (`TramoPorBaseImponible`): la deducción escalonada sobre la suma de
  la base imponible general y la del ahorro de los arts. 1.Cinco y 1.Diecinueve murcianos, con umbrales
  **exclusivos por defecto** —`false` en `incluyeElUmbral`— y el último tramo sin porcentaje para el
  supuesto en que la norma dice «no habrá derecho a la deducción», más `tramoDeLaEscala`,
  `porcentajeEnLaEscala`, `importeDeLaEscala` y el predicado `TramoPorBaseImponible.Cumple` con su
  instancia `Decidable`;
* el **reparto por mitad** (`repartoPorMitad` y `restoDelReparto`): la parte que corresponde a cada uno
  de los dos contribuyentes con derecho a la misma deducción cuando la norma la prorratea «por partes
  iguales» —entre progenitores en el art. 1.Tres.5 murciano y en el 32.3 riojano—;
* el **límite en la cuota** (`CuotaLiquidaAutonomica` y `limitadaALaCuota`): la cuota líquida autonómica
  resultante y el exceso que la cuota no absorbe, que nunca deja la cuota por debajo de cero (art. 32.16
  riojano y art. 46.4 de la Ley 22/2009).

Simplificaciones:

* `GastoAcreditable` recibe los importes del ejercicio **ya sumados y ya calificados**; el modelo no
  comprueba los requisitos documentales ni subjetivos de cada deducción (factura del instalador,
  contrato de compraventa o de arrendamiento, matrícula del vehículo a nombre del beneficiario, alta
  como empleador en el Sistema Especial de Empleados de Hogar, centro inscrito).
  Caso: la deducción murciana por instalaciones de energías renovables exige factura emitida por
  instalador habilitado y pago por tarjeta, transferencia, cheque nominativo o ingreso en cuenta, y la de
  vehículos eléctricos exige que el vehículo se matricule por primera vez en España a nombre del
  beneficiario y contrato de compraventa, leasing o renting; el modelo aplica el porcentaje al importe que
  recibe en `inversion` sin mirar nada de eso.
  Fuente: [Murcia 1.Cinco.4], [Murcia 1.Diecinueve.1.d) y 1.Diecinueve.5], y [La Rioja 32.3] («el menor
  deberá estar matriculado en una escuela o centro infantil de La Rioja, al menos la mitad de la jornada
  establecida»).
* El tope por unidad se aplica como `topePorUnidad × unidades` sobre el **total** del gasto acreditado,
  no unidad a unidad, porque el sujeto lleva un solo importe de gasto. Cuando el gasto se reparte de
  forma desigual entre las unidades, el modelo puede deducir de más.
  Caso: el 20 por 100 murciano con el tope de 1.000 € por hijo, dos hijos y 8.000 € de gasto de
  guardería: el modelo devuelve 1.600 € —el 20 por 100, por debajo de los 2.000 € de tope— y la norma
  devuelve 1.000 € si los 8.000 € los gastó un solo hijo y el otro no generó gasto.
  Fuente: [Murcia 1.Tres.3] («la cantidad a deducir no excederá de 1.000 euros por cada uno de los hijos
  o descendientes que generen el derecho a la deducción»).
* Cuando una deducción fija a la vez un tope por unidad y un tope de la declaración, el modelo toma el
  **menor de los dos**, porque ninguna de las dos normas que fijan topes por unidad fija además un tope
  por declaración y el texto no dice cómo se combinan dos topes que no concurren en la misma norma.
  Caso: una deducción con 600 € por menor y 1.000 € por declaración, con tres menores, da 1.000 € con el
  modelo; aplicar solo el tope por unidad daría 1.800 €.
  Fuente: [Murcia 1.Tres.3] y [La Rioja 32.3], que fijan el tope por unidad, frente a [La Rioja 32.14.c)],
  que fija un límite conjunto de 500 € anuales para dos letras de donativos.
* Las cuantías, los porcentajes y los umbrales se transcriben de la norma consolidada de cada comunidad
  en la redacción vigente para el ejercicio 2025; el modelo comprueba la aritmética y los umbrales, no la
  vigencia temporal de cada cifra ni las reformas anuales de las leyes de medidas fiscales.
  Caso: el art. 1 murciano se reescribió con efectos desde el 1 de enero de 2025 por la Ley 3/2025 y las
  cifras de este módulo son las de esa redacción; el texto consolidado anterior no tenía los apartados
  diecinueve a veinticinco y hacía inclusivo el umbral de 35.000 € de su art. 1.Cinco.5.a) («no supera los
  35.000 euros»), de modo que con 35.000 € de suma de bases daba el 50 por 100 donde la redacción de 2025
  da el 37,50 por 100.
  Fuente: [Murcia 1] en la redacción del art. 1 de la Ley 3/2025 (`BOE-A-2025-16147`), y [La Rioja 32].

Interpretaciones:

* Los umbrales de los tramos son **exclusivos por defecto** (`incluyeElUmbral := false`) y se marcan
  inclusivos solo cuando la norma dice «no supera» o «igual o inferior»; la diferencia se produce en el
  céntimo exacto del umbral, que el modelo compara con importes en céntimos enteros.
  Caso: con 35.000 € de suma de bases, el art. 1.Cinco murciano deja el tipo en el 37,50 por 100 —el tramo
  alto se reserva a quien está «por debajo» de 35.000 €— y el art. 1.Diecinueve lo deja en el 30 por 100,
  porque su primer tramo alcanza a quien «no supera los 35.000 euros».
  Fuente: [Murcia 1.Cinco.5.a).1.º y 2.º] y [Murcia 1.Diecinueve.3.a).1.º y 2.º].
* Una base imponible que no cae en ningún tramo de la escala no tiene derecho a la deducción, porque
  ninguna regla de la norma le atribuye un porcentaje.
  Caso: una escala con tramos que se cierran en 45.000 € y una base de 50.000 € devuelve 0 con el modelo;
  la norma no concede deducción a esa base porque su último tramo es el de «no habrá derecho».
  Fuente: [Murcia 1.Cinco.5.a).4.º] («si la cantidad resultante … es igual o superior a 60.000 euros, no
  habrá derecho a la deducción»).
* `topeConjunto` solo sustituye al individual cuando la norma eleva el tope en la declaración conjunta;
  si no se fija, rige el individual en las dos modalidades, con la misma lectura que
  `Variante.limiteConjunta`.
  Caso: una deducción con 300 € de tope individual y sin tope conjunto da 300 € al contribuyente que
  tributa conjuntamente, porque la norma no le reconoce un tope mayor.
  Fuente: [Ley22/2009 46.1.c)], que remite a las normas de la LIRPF cuando la comunidad no regula las
  reglas especiales de la tributación conjunta.
* El prorrateo «por partes iguales» se trunca en el céntimo inferior: `repartoPorMitad` entrega a cada
  titular la mitad entera y `restoDelReparto` deja a la vista el céntimo impar, que no se asigna a ninguno
  de los dos porque [Murcia 1.Tres.5] y [La Rioja 32.3] solo dicen «por partes iguales».
  Caso: 301,01 € de gasto repartidos entre dos progenitores dan 150,50 € a cada uno y dejan un céntimo sin
  repartir; la otra lectura daría 150,50 € a uno y 150,51 € al otro.
  Fuente: ninguna norma verificable fija el redondeo del prorrateo; ni el art. 1.Tres.5 murciano ni el
  art. 32.3 riojano lo regulan.

Duda:

* [La Rioja 32.3] ordena prorratear «por partes iguales entre los progenitores con derecho a su
  aplicación» el importe y el tope máximo **en declaraciones individuales**, pero no dice qué ocurre
  cuando solo uno de los dos tiene derecho a la deducción. El modelo no decide por su cuenta: ofrece
  `repartoPorMitad` para cuando hay dos titulares con derecho y deja el reparto al módulo que la aplica.
  Caso: un matrimonio riojano que tributa por separado con 3.000 € de escuela infantil de un hijo: con el
  reparto cada uno deduce 300 € —el 30 por 100 de 1.500 € son 450 €, que el tope prorrateado de 300 €
  recorta— y sin reparto el progenitor con derecho deduciría 600 €, el tope por menor.
  Fuente: [La Rioja 32.3] («en caso de declaraciones individuales, el importe de las cantidades abonadas y
  el límite máximo a deducir se prorratearán por partes iguales entre los progenitores con derecho a su
  aplicación»).

No formalizado:

- La prohibición del art. 46.1.c) de que la deducción suponga «directa o indirectamente, una minoración
  del gravamen efectivo de alguna o algunas categorías de renta» no formalizada: comprobarla exige el
  gravamen efectivo por categorías de renta, que este vocabulario no calcula, y las normas autonómicas
  la dan por supuesta en cada deducción.
- El prorrateo **en proporción a la cantidad invertida** del art. 1.Cinco.5 murciano, párrafo final, no
  formalizado: `repartoPorMitad` solo reparte por partes iguales, y las deducciones por inversión de
  cotitulares necesitan además las aportaciones de cada uno, que no caben en `GastoAcreditable`.
- Los remanentes de las deducciones que no caben en la cuota en ejercicios posteriores (dos ejercicios en
  [Murcia 1.Cinco.6] y tres en [Murcia 1.Diecinueve.6]) no formalizados: `limitadaALaCuota` devuelve el
  exceso del período y el vocabulario no tiene eje temporal para arrastrarlo.
- Las incompatibilidades entre deducciones y con el crédito fiscal de la Ley de Mecenazgo de La Rioja
  ([La Rioja 32.14.f) y 32.16, párrafo segundo]) no formalizadas: se reciben como condición de entrada del
  módulo que aplica cada deducción, porque el vocabulario no conoce el conjunto de deducciones
  concurrentes.
- El tope del 30 por 100 de la cuota íntegra autonómica que [La Rioja 32.14.g)] fija a la suma de las
  deducciones por donaciones del apartado 14 no formalizado: es un límite proporcional sobre la cuota, y
  `limitadaALaCuota` solo comprueba que la cuota líquida no quede por debajo de cero.
- Los topes de importe que las deducciones escalonadas fijan fuera de su escala —los 7.000 € del segundo
  párrafo de [Murcia 1.Cinco.4] y los 7.000 € por vehículo del encabezamiento de [Murcia 1.Diecinueve.3]—
  no formalizados en este módulo: `importeDeLaEscala` devuelve el porcentaje del tramo sin recortarlo y el
  módulo que aplica la escala los introduce con `minCentimos`.
- Las escalas de la tributación conjunta de los arts. 1.Cinco.5.b) y 1.Diecinueve.3.b) murcianos no
  formalizadas en este módulo: son las mismas estructuras con otros umbrales y las transcribe el módulo
  que formaliza cada deducción; aquí se parametriza la individual como ejemplo de trabajo.
-/

namespace LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario

open LeyEspanola.IRPF
open LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA (aplicarPB_monoBase eurosConCentimos
  minCentimos_izq minCentimos_le_izquierda minCentimos_le_derecha minCentimos_mono)

/-! ## Gasto acreditable -/

/-- Conceptos de gasto sobre los que las normas autonómicas aplican un porcentaje. No es una lista
cerrada de conceptos jurídicos: agrupa los importes por la forma en que la norma los comprueba y los
toma como base de la deducción. -/
inductive ConceptoDeGasto where
  /-- Cantidades satisfechas por la vivienda habitual: adquisición, construcción, rehabilitación,
  ampliación o arrendamiento ([Murcia 1.Uno], [Murcia 1.Quince] y [Murcia 1.Trece], [La Rioja 32.2],
  [La Rioja 32.11] y [La Rioja 32.12]). -/
  | vivienda
  /-- Donaciones dinerarias puras y simples en materia de mecenazgo cultural ([Murcia 1.Dos] y
  [La Rioja 32.14, letras a) y d)]). -/
  | donativoCultural
  /-- Donaciones destinadas a bienes del patrimonio histórico de la Comunidad ([Murcia 1.Dos.3] y
  [La Rioja 32.14.b) y 32.15]). -/
  | donativoPatrimonioHistorico
  /-- Inversión no empresarial del contribuyente: dispositivos domésticos de ahorro de agua,
  instalaciones de energías renovables, vehículos eléctricos, bicicletas, acciones y participaciones
  ([Murcia 1.Cuatro a 1.Veinte] y [La Rioja 32.7 y 32.13]). -/
  | inversion
  /-- Gastos de consumo del contribuyente y de su unidad familiar: idiomas, internet, ejercicio físico,
  gafas graduadas, luz y gas ([Murcia 1.Diecisiete, 1.Dieciocho, 1.Veintiuno y 1.Veintidós] y
  [La Rioja 32.9, 32.10 y 32.17]). -/
  | consumo
  /-- Cuotas ingresadas por el Sistema Especial de Empleados de Hogar del Régimen General de la
  Seguridad Social ([Murcia 1.Once]). -/
  | cuotasDeEmpleadosDeHogar
  deriving Repr, DecidableEq

/-- [Ley22/2009 46.1.c)] Importes que las normas de cada comunidad comprueban para reconocer sus
deducciones, en céntimos y referidos al período impositivo. Cada precepto toma el concepto que le sirve
de base de deducción; los campos que no usa quedan a cero. -/
structure GastoAcreditable where
  /-- Cantidades satisfechas por la vivienda habitual. -/
  vivienda : Centimos := 0
  /-- Donaciones dinerarias al mecenazgo cultural de la Comunidad. -/
  donativoCultural : Centimos := 0
  /-- Donaciones destinadas al patrimonio histórico de la Comunidad. -/
  donativoPatrimonioHistorico : Centimos := 0
  /-- Inversión no empresarial del contribuyente. -/
  inversion : Centimos := 0
  /-- Gastos de consumo del contribuyente y de su unidad familiar. -/
  consumo : Centimos := 0
  /-- Cuotas ingresadas por el Sistema Especial de Empleados de Hogar. -/
  cuotasDeEmpleadosDeHogar : Centimos := 0
  deriving Repr, DecidableEq

/-- Importe que el contribuyente acredita en un concepto de gasto. -/
def GastoAcreditable.cantidad (g : GastoAcreditable) : ConceptoDeGasto → Centimos
  | .vivienda => g.vivienda
  | .donativoCultural => g.donativoCultural
  | .donativoPatrimonioHistorico => g.donativoPatrimonioHistorico
  | .inversion => g.inversion
  | .consumo => g.consumo
  | .cuotasDeEmpleadosDeHogar => g.cuotasDeEmpleadosDeHogar

/-- ¿Acredita el contribuyente algún gasto del concepto? Es la puerta que las normas abren antes de
aplicar el porcentaje: sin gasto acreditable no hay deducción ([Murcia 1.Tres.2] y [La Rioja 32.3]). -/
def GastoAcreditable.acredita (g : GastoAcreditable) (c : ConceptoDeGasto) : Bool :=
  decide (0 < g.cantidad c)

/-- Predicado de acreditación del gasto, con la misma lectura que `GastoAcreditable.acredita`. -/
def GastoAcreditable.Acredita (g : GastoAcreditable) (c : ConceptoDeGasto) : Prop :=
  g.acredita c = true

/-- La acreditación del gasto es decidible: compara un importe en céntimos con cero. -/
instance GastoAcreditable.instDecidableAcredita (g : GastoAcreditable) (c : ConceptoDeGasto) :
    Decidable (g.Acredita c) :=
  inferInstanceAs (Decidable (g.acredita c = true))

/-- Acreditar un gasto es equivalente a que su importe sea positivo. -/
theorem GastoAcreditable.acredita_iff (g : GastoAcreditable) (c : ConceptoDeGasto) :
    g.Acredita c ↔ 0 < g.cantidad c := by
  simp [GastoAcreditable.Acredita, GastoAcreditable.acredita]

example : ({} : GastoAcreditable).acredita .vivienda = false := by decide
example : ({ vivienda := euros 6000 } : GastoAcreditable).acredita .vivienda = true := by decide
example : ({ vivienda := euros 6000 } : GastoAcreditable).acredita .inversion = false := by decide
example : ({ donativoCultural := euros 1000, donativoPatrimonioHistorico := euros 200 } :
    GastoAcreditable).cantidad .donativoPatrimonioHistorico = euros 200 := by decide
example : GastoAcreditable.Acredita ({ cuotasDeEmpleadosDeHogar := euros 640 } : GastoAcreditable)
    .cuotasDeEmpleadosDeHogar := by decide

/-! ## Aritmética de la base de deducción -/

/-- Aplica la base máxima que la norma fija a las cantidades sobre las que se calcula la deducción:
`minCentimos gasto m` cuando hay base máxima y el gasto íntegro cuando no la hay. -/
def limitarBase (gasto : Centimos) : Option Centimos → Centimos
  | some m => minCentimos gasto m
  | none => gasto

/-- Aumentar el gasto no rebaja la base de deducción: el límite de base es monótono. -/
theorem limitarBase_monotona (m : Option Centimos) {g h : Centimos} (hgh : g ≤ h) :
    limitarBase g m ≤ limitarBase h m := by
  cases m with
  | none => exact hgh
  | some c => exact minCentimos_mono hgh (Nat.le_refl c)

/-- La base limitada nunca supera el gasto acreditado. -/
theorem limitarBase_le (gasto : Centimos) (m : Option Centimos) : limitarBase gasto m ≤ gasto := by
  cases m with
  | none => exact Nat.le_refl gasto
  | some c => exact minCentimos_le_izquierda gasto c

/-- Con gasto nulo la base limitada es nula, tenga o no la norma una base máxima. -/
theorem limitarBase_cero (m : Option Centimos) : limitarBase 0 m = 0 := by
  cases m with
  | none => rfl
  | some c => exact minCentimos_izq 0 c (Nat.zero_le c)

/-! ## Deducción porcentual con topes -/

/-- [Ley22/2009 46.1.c)] Una deducción autonómica que consiste en aplicar un porcentaje a un gasto
acreditado, con los límites que el art. 46.1.c) deja a la comunidad: la base de deducción máxima, el
tope de la deducción —con el tope propio de la tributación conjunta cuando la norma lo eleva— y el tope
por unidad, que es el tope por hijo o por menor de [Murcia 1.Tres.3] y [La Rioja 32.3]. Los campos sin
fijar (`none`) son los topes que la deducción no tiene. -/
structure DeduccionPorcentual where
  /-- Porcentaje sobre la base de deducción, en puntos básicos (`20 % = 2000`, `22,50 % = 2250`). -/
  porcentajePB : PuntosBasicos
  /-- Base de deducción máxima, en céntimos; `none` = sin tope de base. -/
  baseMaxima : Option Centimos := none
  /-- Tope de la deducción en tributación individual, en céntimos. -/
  topeIndividual : Option Centimos := none
  /-- Tope de la deducción en tributación conjunta, si la norma lo eleva; `none` = rige
  `topeIndividual`. -/
  topeConjunto : Option Centimos := none
  /-- Tope de la deducción por unidad —por hijo, por menor— cuando la norma lo fija así; `none` = el
  tope es único para la deducción. -/
  topePorUnidad : Option Centimos := none
  deriving Repr, DecidableEq

/-- Base sobre la que se aplica el porcentaje: el gasto acreditado, sin rebasar la base máxima que la
norma fija ([Murcia 1.Cuatro.4], [Murcia 1.Diecinueve.2], [La Rioja 32.2] y la DA 2.ª riojana). -/
def DeduccionPorcentual.baseAplicable (d : DeduccionPorcentual) (gasto : Centimos) : Centimos :=
  limitarBase gasto d.baseMaxima

/-- La base de deducción nunca supera el gasto acreditado: el porcentaje no se aplica a más de lo que el
contribuyente justifica. -/
theorem DeduccionPorcentual.baseAplicable_le (d : DeduccionPorcentual) (gasto : Centimos) :
    d.baseAplicable gasto ≤ gasto :=
  limitarBase_le gasto d.baseMaxima

/-- Tope de la deducción que corresponde a la declaración: el de la conjunta cuando la norma lo eleva y
el contribuyente tributa conjuntamente, y el individual en otro caso. -/
def DeduccionPorcentual.topeDeLaDeclaracion (d : DeduccionPorcentual) (conjunta : Bool) :
    Option Centimos :=
  if conjunta then
    match d.topeConjunto with
    | some t => some t
    | none => d.topeIndividual
  else d.topeIndividual

/-- Tope de la deducción teniendo en cuenta las unidades: `topePorUnidad` se multiplica por el número de
hijos o menores con derecho y el resultado no rebasa el tope de la declaración cuando la deducción fija
los dos. -/
def DeduccionPorcentual.topeAplicable (d : DeduccionPorcentual) (unidades : Nat)
    (conjunta : Bool) : Option Centimos :=
  match d.topePorUnidad, d.topeDeLaDeclaracion conjunta with
  | none, t => t
  | some u, none => some (u * unidades)
  | some u, some t => some (minCentimos (u * unidades) t)

/-- [Ley22/2009 46.1.c)] Importe de la deducción porcentual: el porcentaje —en puntos básicos— sobre la
base de deducción, truncado en céntimos como `aplicarPB` de `LeyEspanola.IRPF.Tipos`, sin rebasar el
tope que corresponda a las unidades y a la modalidad de declaración. -/
def DeduccionPorcentual.importe (d : DeduccionPorcentual) (gasto : Centimos) (unidades : Nat)
    (conjunta : Bool) : Centimos :=
  match d.topeAplicable unidades conjunta with
  | some t => minCentimos (aplicarPB (d.baseAplicable gasto) d.porcentajePB) t
  | none => aplicarPB (d.baseAplicable gasto) d.porcentajePB

/-- ¿Cabe el importe de la deducción en la cuota íntegra autonómica del contribuyente? -/
def DeduccionPorcentual.CabeEnLaCuota (d : DeduccionPorcentual) (gasto : Centimos)
    (unidades : Nat) (conjunta : Bool) (cuota : Centimos) : Prop :=
  d.importe gasto unidades conjunta ≤ cuota

/-- La comprobación de si la deducción cabe en la cuota es decidible: compara dos importes en céntimos. -/
instance DeduccionPorcentual.instDecidableCabeEnLaCuota (d : DeduccionPorcentual) (gasto : Centimos)
    (unidades : Nat) (conjunta : Bool) (cuota : Centimos) :
    Decidable (d.CabeEnLaCuota gasto unidades conjunta cuota) :=
  inferInstanceAs (Decidable (d.importe gasto unidades conjunta ≤ cuota))

/-- Una deducción porcentual nunca deduce por encima del tope que le corresponde. -/
theorem DeduccionPorcentual.importe_le_tope (d : DeduccionPorcentual) (gasto : Centimos)
    (unidades : Nat) (conjunta : Bool) (t : Centimos)
    (h : d.topeAplicable unidades conjunta = some t) : d.importe gasto unidades conjunta ≤ t := by
  simp only [DeduccionPorcentual.importe, h]
  exact minCentimos_le_derecha _ t

/-- Aumentar el gasto acreditado no rebaja la deducción: el porcentaje crece con la base y el tope
amortigua el exceso sin recortarlo. -/
theorem DeduccionPorcentual.importe_monotono (d : DeduccionPorcentual) (unidades : Nat)
    (conjunta : Bool) {g h : Centimos} (hgh : g ≤ h) :
    d.importe g unidades conjunta ≤ d.importe h unidades conjunta := by
  have hbase : d.baseAplicable g ≤ d.baseAplicable h := limitarBase_monotona d.baseMaxima hgh
  have hbruto : aplicarPB (d.baseAplicable g) d.porcentajePB ≤
      aplicarPB (d.baseAplicable h) d.porcentajePB := aplicarPB_monoBase d.porcentajePB hbase
  cases ht : d.topeAplicable unidades conjunta with
  | none =>
      simp only [DeduccionPorcentual.importe, ht]
      exact hbruto
  | some t =>
      simp only [DeduccionPorcentual.importe, ht]
      exact minCentimos_mono hbruto (Nat.le_refl t)

/-- Sin gasto acreditado no hay deducción porcentual, sea cual sea el porcentaje y el tope: la base de
deducción es cero. -/
theorem DeduccionPorcentual.importe_sinGasto (d : DeduccionPorcentual) (unidades : Nat)
    (conjunta : Bool) : d.importe 0 unidades conjunta = 0 := by
  have hbase : d.baseAplicable 0 = 0 := limitarBase_cero d.baseMaxima
  cases ht : d.topeAplicable unidades conjunta with
  | none => simp [DeduccionPorcentual.importe, ht, hbase, aplicarPB_base_cero]
  | some t => simp [DeduccionPorcentual.importe, ht, hbase, aplicarPB_base_cero, minCentimos]

/-- Un porcentaje nulo no deduce nada por mucho gasto que se acredite: el porcentaje es la única fuente
del importe de esta deducción. -/
theorem DeduccionPorcentual.importe_porcentajeCero (d : DeduccionPorcentual) (gasto : Centimos)
    (unidades : Nat) (conjunta : Bool) (h : d.porcentajePB = 0) :
    d.importe gasto unidades conjunta = 0 := by
  have hb : aplicarPB (d.baseAplicable gasto) d.porcentajePB = 0 := by
    rw [h]
    exact aplicarPB_cero _
  cases ht : d.topeAplicable unidades conjunta with
  | none => simp [DeduccionPorcentual.importe, ht, hb]
  | some t =>
      simp only [DeduccionPorcentual.importe, ht, hb]
      exact minCentimos_izq 0 t (Nat.zero_le t)

/-- El tope por unidad se multiplica por el número de unidades cuando la deducción no fija además un tope
por declaración: el tope por hijo de [Murcia 1.Tres.3] y el tope por menor de [La Rioja 32.3]. -/
theorem DeduccionPorcentual.topeAplicable_porUnidad (d : DeduccionPorcentual) (u : Centimos)
    (unidades : Nat) (conjunta : Bool) (h : d.topePorUnidad = some u)
    (hc : d.topeDeLaDeclaracion conjunta = none) :
    d.topeAplicable unidades conjunta = some (u * unidades) := by
  simp [DeduccionPorcentual.topeAplicable, h, hc]

example : ({ porcentajePB := 2000 } : DeduccionPorcentual).topeAplicable 3 false = none := by decide
example : DeduccionPorcentual.importe ({ porcentajePB := 2000 } : DeduccionPorcentual)
    (euros 3000) 1 false = euros 600 := by decide
example : DeduccionPorcentual.importe
    ({ porcentajePB := 2000, topeIndividual := some (euros 400) } : DeduccionPorcentual)
    (euros 3000) 1 false = euros 400 := by decide
example : DeduccionPorcentual.importe ({ porcentajePB := 1000 } : DeduccionPorcentual)
    (euros 300) 1 false = euros 30 := by decide
example : DeduccionPorcentual.importe
    ({ porcentajePB := 2000, topePorUnidad := some (euros 1000) } : DeduccionPorcentual)
    (euros 5000) 2 false = euros 1000 := by decide
example : DeduccionPorcentual.importe
    ({ porcentajePB := 500, baseMaxima := some (euros 9040), topeIndividual := some (euros 452) } :
      DeduccionPorcentual) (euros 12000) 1 false = euros 452 := by decide
example : DeduccionPorcentual.importe
    ({ porcentajePB := 1500, topeIndividual := some (euros 300), topeConjunto := some (euros 600) } :
      DeduccionPorcentual) (euros 10000) 1 true = euros 600 := by decide
example : DeduccionPorcentual.CabeEnLaCuota
    ({ porcentajePB := 1500 } : DeduccionPorcentual) (euros 10000) 1 false (euros 2000) := by decide

/-! ## Tramos por base imponible -/

/-- [Ley22/2009 46.1.c)] Un tramo de una deducción escalonada por la **suma de la base imponible general
y la del ahorro**, que es la magnitud de los arts. 1.Cinco.5 y 1.Diecinueve.3 murcianos. `hasta` es el
umbral superior del tramo y `porcentajePB` el porcentaje que el tramo aplica a la base de deducción. -/
structure TramoPorBaseImponible where
  /-- Umbral superior de la base imponible del tramo, en céntimos; `none` = tramo abierto por arriba,
  que es el último de la escala. -/
  hasta : Option Centimos := none
  /-- ¿Entra en el tramo la base que coincide exactamente con `hasta`? `false` —el valor por defecto—
  deja el umbral exclusivo, como en «inferior a 35.000 euros»; `true` lo deja inclusivo, como en «no
  supera los 35.000 euros». -/
  incluyeElUmbral : Bool := false
  /-- Porcentaje que el tramo aplica a la base de deducción; `none` = el tramo del supuesto en que la
  norma dice «no habrá derecho a la deducción». -/
  porcentajePB : Option PuntosBasicos := none
  deriving Repr, DecidableEq

/-- ¿Admite el tramo esta base imponible? El último tramo, sin umbral, admite cualquier base. -/
def TramoPorBaseImponible.cumple (t : TramoPorBaseImponible) (base : Centimos) : Bool :=
  match t.hasta with
  | some h => if t.incluyeElUmbral then decide (base ≤ h) else decide (base < h)
  | none => true

/-- Predicado de admisión del tramo, con la misma lectura que `TramoPorBaseImponible.cumple`. -/
def TramoPorBaseImponible.Cumple (t : TramoPorBaseImponible) (base : Centimos) : Prop :=
  t.cumple base = true

/-- La admisión de una base en un tramo es decidible: compara dos importes en céntimos. -/
instance TramoPorBaseImponible.instDecidableCumple (t : TramoPorBaseImponible) (base : Centimos) :
    Decidable (t.Cumple base) :=
  inferInstanceAs (Decidable (t.cumple base = true))

/-- Un umbral es exclusivo por defecto: la base que coincide con `hasta` no entra en el tramo. -/
theorem TramoPorBaseImponible.cumple_umbralExclusivo (h : Centimos) (pb : Option PuntosBasicos) :
    ({ hasta := some h, porcentajePB := pb } : TramoPorBaseImponible).cumple h = false := by
  simp [TramoPorBaseImponible.cumple]

/-- Marcado `incluyeElUmbral`, la base que coincide con `hasta` sí entra en el tramo. -/
theorem TramoPorBaseImponible.cumple_umbralInclusivo (h : Centimos) (pb : Option PuntosBasicos) :
    ({ hasta := some h, incluyeElUmbral := true, porcentajePB := pb } :
      TramoPorBaseImponible).cumple h = true := by
  simp [TramoPorBaseImponible.cumple]

/-- El último tramo de la escala, sin umbral, admite cualquier base. -/
theorem TramoPorBaseImponible.cumple_sinUmbral (base : Centimos) (pb : Option PuntosBasicos) :
    ({ hasta := none, porcentajePB := pb } : TramoPorBaseImponible).cumple base = true := by
  simp [TramoPorBaseImponible.cumple]

/-- Primer tramo de la escala que admite la base; `none` si ninguno la admite. -/
def tramoDeLaEscala : List TramoPorBaseImponible → Centimos → Option TramoPorBaseImponible
  | [], _ => none
  | t :: ts, base => if t.cumple base then some t else tramoDeLaEscala ts base

/-- Porcentaje que la escala fija para esta base: el del tramo que la admite, y `none` cuando ese tramo
es el de «no habrá derecho a la deducción». -/
def porcentajeEnLaEscala (escala : List TramoPorBaseImponible) (base : Centimos) :
    Option PuntosBasicos :=
  match tramoDeLaEscala escala base with
  | some t => t.porcentajePB
  | none => none

/-- Importe de una deducción escalonada: el porcentaje que la escala fija para la base imponible,
aplicado a la base de deducción con el truncado en céntimos de `aplicarPB`. No recorta el importe con los
topes que la deducción fija fuera de la escala —los 7.000 € de [Murcia 1.Cinco.4] y los 7.000 € por
vehículo de [Murcia 1.Diecinueve.3]—: los introduce el módulo que aplica la escala con `minCentimos`. -/
def importeDeLaEscala (escala : List TramoPorBaseImponible) (baseDeduccion : Centimos)
    (base : Centimos) : Centimos :=
  match porcentajeEnLaEscala escala base with
  | some pb => aplicarPB baseDeduccion pb
  | none => 0

/-- Si el primer tramo admite la base, es el tramo que decide la escala. -/
theorem tramoDeLaEscala_cabeza (t : TramoPorBaseImponible) (ts : List TramoPorBaseImponible)
    (base : Centimos) (hc : t.cumple base = true) :
    tramoDeLaEscala (t :: ts) base = some t := by
  simp [tramoDeLaEscala, hc]

/-- Si el primer tramo no admite la base, la escala sigue con los siguientes. -/
theorem tramoDeLaEscala_resto (t : TramoPorBaseImponible) (ts : List TramoPorBaseImponible)
    (base : Centimos) (hc : t.cumple base = false) :
    tramoDeLaEscala (t :: ts) base = tramoDeLaEscala ts base := by
  simp [tramoDeLaEscala, hc]

/-- Si el primer tramo admite la base, es el que decide el porcentaje. -/
theorem porcentajeEnLaEscala_cabeza (t : TramoPorBaseImponible) (ts : List TramoPorBaseImponible)
    (base : Centimos) (hc : t.cumple base = true) :
    porcentajeEnLaEscala (t :: ts) base = t.porcentajePB := by
  simp [porcentajeEnLaEscala, tramoDeLaEscala_cabeza t ts base hc]

/-- El importe de la escala es el del primer tramo que admite la base, aplicado a la base de deducción. -/
theorem importeDeLaEscala_cabeza (t : TramoPorBaseImponible) (ts : List TramoPorBaseImponible)
    (baseDeduccion base : Centimos) (pb : PuntosBasicos) (hc : t.cumple base = true)
    (hp : t.porcentajePB = some pb) :
    importeDeLaEscala (t :: ts) baseDeduccion base = aplicarPB baseDeduccion pb := by
  have hpc : porcentajeEnLaEscala (t :: ts) base = some pb := by
    rw [porcentajeEnLaEscala_cabeza t ts base hc, hp]
  simp only [importeDeLaEscala, hpc]

/-- El tramo del supuesto «no habrá derecho a la deducción» deja el importe en cero: cuando todos los
tramos que admiten la base carecen de porcentaje, la escala no deduce nada. -/
theorem importeDeLaEscala_sinDerecho :
    ∀ (escala : List TramoPorBaseImponible) (baseDeduccion base : Centimos),
      (∀ t ∈ escala, t.cumple base = true → t.porcentajePB = none) →
        importeDeLaEscala escala baseDeduccion base = 0
  | [], _, _, _ => rfl
  | t :: ts, bd, base, h => by
      have ht : t.cumple base = true → t.porcentajePB = none := h t List.mem_cons_self
      have hts : ∀ w ∈ ts, w.cumple base = true → w.porcentajePB = none :=
        fun w hw => h w (List.mem_cons_of_mem t hw)
      cases hc : t.cumple base with
      | true =>
          have hp : t.porcentajePB = none := ht hc
          have hpc : porcentajeEnLaEscala (t :: ts) base = none := by
            rw [porcentajeEnLaEscala_cabeza t ts base hc, hp]
          simp only [importeDeLaEscala, hpc]
      | false =>
          have hpp : porcentajeEnLaEscala (t :: ts) base = porcentajeEnLaEscala ts base := by
            simp [porcentajeEnLaEscala, tramoDeLaEscala_resto t ts base hc]
          have hrec := importeDeLaEscala_sinDerecho ts bd base hts
          simpa only [importeDeLaEscala, hpp] using hrec

/-- Escala individual de [Murcia 1.Cinco.5.a)] para la deducción por instalaciones de recursos
energéticos renovables: el 50 por 100 de la base de deducción si la suma de la base imponible general y
la del ahorro es inferior a 35.000 €, el 37,50 por 100 desde 35.000 € y por debajo de 45.000 €, el 25 por
100 desde 45.000 € y por debajo de 60.000 € y, desde 60.000 €, «no habrá derecho a la deducción». Los
umbrales son los del texto —inferiores por arriba— y por eso quedan exclusivos. El tope de 7.000 € del
segundo párrafo de [Murcia 1.Cinco.4] se aplica aparte, porque no escalona por base. -/
def escalaIndividualRenovablesMurcia : List TramoPorBaseImponible :=
  [{ hasta := some (euros 35000), porcentajePB := some 5000 },
   { hasta := some (euros 45000), porcentajePB := some 3750 },
   { hasta := some (euros 60000), porcentajePB := some 2500 },
   { hasta := none, porcentajePB := none }]

/-- Escala individual de [Murcia 1.Diecinueve.3.a)] para la deducción por adquisición de vehículos
eléctricos: el 30 por 100 si la suma de bases **no supera** los 35.000 €, el 22,50 por 100 desde 35.000 €
y por debajo de 45.000 €, el 15 por 100 desde 45.000 € y por debajo de 60.000 € y, desde 60.000 €, «no
habrá derecho a la deducción». El primer umbral es inclusivo porque el texto dice «no supera», y por eso
la base de 35.000 € cae en el 30 por 100 y no en el 22,50 por 100. El tope de 7.000 € por vehículo del
encabezamiento del mismo apartado se aplica aparte, porque no escalona por base. -/
def escalaIndividualVehiculosMurcia : List TramoPorBaseImponible :=
  [{ hasta := some (euros 35000), incluyeElUmbral := true, porcentajePB := some 3000 },
   { hasta := some (euros 45000), porcentajePB := some 2250 },
   { hasta := some (euros 60000), porcentajePB := some 1500 },
   { hasta := none, porcentajePB := none }]

/-- Con 35.000 € de suma de bases el tramo es el segundo de la escala de renovables y con 34.999 € es el
primero: el umbral exclusivo de [Murcia 1.Cinco.5.a).1.º]. -/
theorem escalaRenovables_tramoDeLos35000 :
    tramoDeLaEscala escalaIndividualRenovablesMurcia (euros 35000) =
        some { hasta := some (euros 45000), porcentajePB := some 3750 } ∧
      tramoDeLaEscala escalaIndividualRenovablesMurcia (euros 34999) =
        some { hasta := some (euros 35000), porcentajePB := some 5000 } := by
  decide

/-- Los dos preceptos murcianos no coinciden en el céntimo del umbral de 35.000 €: el art. 1.Cinco deja el
37,50 por 100, porque reserva su tipo alto a quien está por debajo, y el art. 1.Diecinueve deja el 30 por
100, porque lo concede a quien «no supera» la cifra. -/
theorem umbralDeLos35000_discrepaEntrePreceptos :
    porcentajeEnLaEscala escalaIndividualRenovablesMurcia (euros 35000) = some 3750 ∧
      porcentajeEnLaEscala escalaIndividualVehiculosMurcia (euros 35000) = some 3000 ∧
        porcentajeEnLaEscala escalaIndividualRenovablesMurcia (euros 34999) = some 5000 := by
  decide

example : porcentajeEnLaEscala escalaIndividualRenovablesMurcia (euros 60000) = none := by decide
example : porcentajeEnLaEscala escalaIndividualRenovablesMurcia (euros 30000) = some 5000 := by decide
example : TramoPorBaseImponible.cumple
    ({ hasta := some (euros 35000) } : TramoPorBaseImponible) (euros 35000) = false := by decide
example : TramoPorBaseImponible.Cumple
    ({ hasta := some (euros 35000), porcentajePB := some 5000 } : TramoPorBaseImponible)
      (euros 34999) := by decide
example : importeDeLaEscala escalaIndividualRenovablesMurcia (euros 10000) (euros 30000) =
    euros 5000 := by decide
example : importeDeLaEscala escalaIndividualVehiculosMurcia (euros 30000) (euros 60000) = 0 :=
  by decide

/-! ## Reparto por mitad -/

/-- [Murcia 1.Tres.5] [Murcia 1.Trece.4] [La Rioja 32.3] Importe que corresponde a cada uno de los dos
contribuyentes con derecho a la misma deducción cuando la norma la reparte **por partes iguales**: el
prorrateo entre progenitores o entre los dos cotitulares de la misma persona en declaración individual.
Trunca el céntimo impar, que recoge `restoDelReparto`. -/
def repartoPorMitad (importe : Centimos) : Centimos :=
  importe / 2

/-- Céntimo que la división por mitad no reparte cuando el importe es impar. -/
def restoDelReparto (importe : Centimos) : Centimos :=
  importe % 2

/-- El reparto por mitad y el céntimo impar reponen el importe: el prorrateo no crea ni destruye
céntimos. -/
theorem repartoPorMitad_suma (importe : Centimos) :
    2 * repartoPorMitad importe + restoDelReparto importe = importe := by
  unfold repartoPorMitad restoDelReparto
  exact Nat.div_add_mod importe 2

/-- Con un importe par, las dos mitades lo reponen entero. -/
theorem repartoPorMitad_doble (importe : Centimos) (h : importe % 2 = 0) :
    2 * repartoPorMitad importe = importe := by
  have hs := repartoPorMitad_suma importe
  unfold restoDelReparto at hs
  rw [h, Nat.add_zero] at hs
  exact hs

/-- Ninguna de las dos mitades supera el importe repartido. -/
theorem repartoPorMitad_le (importe : Centimos) : repartoPorMitad importe ≤ importe :=
  Nat.div_le_self importe 2

example : repartoPorMitad (euros 303) = eurosConCentimos 151 50 := by decide
example : repartoPorMitad (eurosConCentimos 301 1) = eurosConCentimos 150 50 := by decide
example : repartoPorMitad (euros 300) = euros 150 := by decide
example : repartoPorMitad (euros 303) + repartoPorMitad (euros 303) = euros 303 := by decide
example : restoDelReparto (euros 303) = 0 := by decide
example : restoDelReparto (eurosConCentimos 301 1) = 1 := by decide
example : 2 * repartoPorMitad (eurosConCentimos 301 1) + restoDelReparto (eurosConCentimos 301 1) =
    eurosConCentimos 301 1 := by decide

/-! ## Límite en la cuota -/

/-- Resultado de aplicar una deducción a la cuota íntegra autonómica: la cuota líquida que queda y la
parte de la deducción que la cuota no absorbe. -/
structure CuotaLiquidaAutonomica where
  /-- Cuota líquida autonómica resultante, nunca negativa ([Ley22/2009 46.4]). -/
  cuota : Centimos
  /-- Deducción que la cuota no absorbe y que la norma no aplica en el período. -/
  exceso : Centimos
  deriving Repr, DecidableEq

/-- [La Rioja 32] [Ley22/2009 46.4] Aplica una deducción a la cuota íntegra autonómica sin dejar la cuota
líquida por debajo de cero: la cuota absorbe lo que puede y el resto se devuelve como exceso, que es el
límite del art. 32.16 riojano para las deducciones por mecenazgo. -/
def limitadaALaCuota (cuotaIntegra : Centimos) (deduccion : Centimos) : CuotaLiquidaAutonomica :=
  { cuota := restarSinNegativo cuotaIntegra deduccion
    exceso := restarSinNegativo deduccion cuotaIntegra }

/-- La cuota líquida resultante nunca supera la cuota íntegra de partida. -/
theorem limitadaALaCuota_le (cuotaIntegra deduccion : Centimos) :
    (limitadaALaCuota cuotaIntegra deduccion).cuota ≤ cuotaIntegra :=
  Nat.sub_le cuotaIntegra deduccion

/-- Si la deducción cabe en la cuota, la absorbe entera y no hay exceso. -/
theorem limitadaALaCuota_absorbe (cuotaIntegra deduccion : Centimos) (h : deduccion ≤ cuotaIntegra) :
    (limitadaALaCuota cuotaIntegra deduccion).cuota = cuotaIntegra - deduccion ∧
      (limitadaALaCuota cuotaIntegra deduccion).exceso = 0 := by
  constructor
  · rfl
  · simpa only [limitadaALaCuota, restarSinNegativo] using Nat.sub_eq_zero_of_le h

/-- Si la deducción supera la cuota, la deja en cero y el resto queda como exceso: la cuota líquida
autonómica no puede ser negativa. -/
theorem limitadaALaCuota_excede (cuotaIntegra deduccion : Centimos) (h : cuotaIntegra ≤ deduccion) :
    (limitadaALaCuota cuotaIntegra deduccion).cuota = 0 ∧
      (limitadaALaCuota cuotaIntegra deduccion).exceso = deduccion - cuotaIntegra := by
  constructor
  · simpa only [limitadaALaCuota, restarSinNegativo] using Nat.sub_eq_zero_of_le h
  · rfl

/-- Una deducción nula deja la cuota íntegra intacta y sin exceso. -/
theorem limitadaALaCuota_cero (cuotaIntegra : Centimos) :
    (limitadaALaCuota cuotaIntegra 0).cuota = cuotaIntegra ∧
      (limitadaALaCuota cuotaIntegra 0).exceso = 0 := by
  constructor
  · exact Nat.sub_zero cuotaIntegra
  · exact Nat.zero_sub cuotaIntegra

example : limitadaALaCuota (euros 100) (euros 250) = { cuota := 0, exceso := euros 150 } := by decide
example : (limitadaALaCuota (euros 100) (euros 250)).cuota = 0 := by decide
example : (limitadaALaCuota (euros 100) (euros 250)).exceso = euros 150 := by decide
example : limitadaALaCuota (euros 1000) (euros 250) = { cuota := euros 750, exceso := 0 } :=
  by decide
example : (limitadaALaCuota 500 500).cuota = 0 := by decide
example : (limitadaALaCuota 500 500).exceso = 0 := by decide

/-! ## Propuestas para el núcleo

`repartoPorMitad`, `restoDelReparto` y `limitadaALaCuota` no son vocabulario autonómico: el reparto por
partes iguales entre dos contribuyentes con derecho a la misma deducción y el cierre a cero de la cuota
líquida se usan también en la capa estatal de `LeyEspanola/IRPF/`, que hoy resuelve lo segundo con
`restarSinNegativo` y `cuotaTrasDeducciones` sin devolver el exceso. Si otro título los necesita, su
sitio es `LeyEspanola/Nucleo/`; se han definido aquí porque en este módulo describen preceptos
autonómicos ([Murcia 1.Tres.5], [La Rioja 32.3] y [La Rioja 32.16]) y moverlos a `Nucleo/` obligaría a
tocar `LeyEspanola/IRPF/`, fuera del alcance de esta tarea.

Lo mismo vale para `TramoPorBaseImponible`: la escala del art. 1.Cinco murciano y la tarifa del IRPF
comparten la forma —umbrales con `incluyeElUmbral` y porcentaje opcional— y solo difieren en que la
segunda es progresiva por escalones, que aquí no se modela.
-/

end LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario
