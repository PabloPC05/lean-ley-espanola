import LeyEspanola.IRPF.Tipos

/-!
# IRPF: cuota líquida estatal y deducciones estatales

Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas (LIRPF), texto
consolidado de `fuentes/es/BOE-A-2006-20764.md` (BOE-A-2006-20764).

Se formaliza:
* la cuota líquida estatal: qué deducciones del art. 68 se restan íntegras, cuáles al 50 % y el
  suelo no negativo ([LIRPF 67.1], [LIRPF 67.2]);
* la deducción por inversión en empresas de nueva o reciente creación: porcentaje, base máxima,
  forma jurídica, actividad, fondos propios, ventana de suscripción, permanencia, participación y la
  regla de reinversión con la exención del art. 38.2 ([LIRPF 68.1], [LIRPF 68.1.4.º]);
* las deducciones en actividades económicas: remisión al Impuesto sobre Sociedades con su excepción,
  la deducción por inversión de rendimientos netos y el régimen de estimación objetiva
  ([LIRPF 68.2]);
* las deducciones por donativos y otras aportaciones: la remisión a la Ley 49/2002, el 10 % de
  fundaciones y asociaciones de utilidad pública y el 20 % de cuotas y aportaciones a partidos con
  base máxima de 600 € ([LIRPF 68.3]);
* la deducción por rentas obtenidas en Ceuta o Melilla, con el supuesto de residencia previa de
  tres años y el tercio del patrimonio neto, y las rentas excluidas ([LIRPF 68.4]) y su extensión a
  la isla de La Palma ([LIRPF DA57]);
* la deducción del 15 % por actuaciones en favor del Patrimonio Histórico Español y Mundial
  ([LIRPF 68.5]);
* la deducción por alquiler de la vivienda habitual vigente desde 2026, con su base máxima y su
  fórmula de minoración ([LIRPF 68.6]);
* los límites de base del art. 69: el 10 % (15 % para actividades prioritarias de mecenazgo) de los
  apartados 3 y 5 del art. 68 y la remisión al Impuesto sobre Sociedades del apartado 2
  ([LIRPF 69.1], [LIRPF 69.2]);
* la comprobación de la situación patrimonial como requisito de la deducción del art. 68.1
  ([LIRPF 70.1], [LIRPF 70.2]);
* la deducción por maternidad: 100 € al mes por hijo menor de tres años, requisitos de alta y
  cotización —con las dos lecturas de «en este último caso» como criterio—, el derecho del padre o
  tutor por fallecimiento de la madre o guarda y custodia exclusiva, la exclusión mes a mes del
  complemento de ayuda para la infancia, el incremento por gastos de custodia con su límite y el
  efecto del abono anticipado ([LIRPF 81.1], [LIRPF 81.2], [LIRPF 81.3], [LIRPF 81.4]);
* las deducciones por familia numerosa o personas con discapacidad a cargo: los cuatro conceptos del
  apartado 1 —incluido el ascendiente separado legalmente o sin vínculo matrimonial con dos hijos sin
  derecho a anualidades por alimentos y con derecho a la totalidad del mínimo del art. 58—, el
  incremento del 100 % de categoría especial, los 600 € por hijo excedente, el prorrateo entre
  contribuyentes, el abono anticipado y el límite de cotizaciones del apartado 2, aplicado de forma
  independiente por cada persona con discapacidad y sin alcanzar a los perceptores de prestaciones por
  desempleo o pensiones públicas ([LIRPF 81bis]);
* la deducción de las unidades familiares con residentes en otros Estados miembros del EEE, su
  reparto entre cuota estatal y autonómica y la exigencia de traducción de la documentación
  ([LIRPF DA48]);
* las tres modalidades de deducción por obras de mejora de la eficiencia energética, con sus bases
  máximas, el arrastre de cuatro ejercicios —con el límite anual de 5.000 € y el tope acumulado de
  15.000 €—, la incompatibilidad entre modalidades por una misma obra, la exclusión de garajes,
  trasteros y equipos de combustible fósil y la validez de dos años del certificado previo
  ([LIRPF DA50]);
* la deducción por adquisición de vehículos eléctricos enchufables y de pila de combustible —con el
  plazo de matriculación propio de la modalidad de entrega a cuenta— y por puntos de recarga
  ([LIRPF DA58]);
* la deducción por obtención de rendimientos del trabajo ([LIRPF DA61]);
* la deducción por instalación de sistemas de autoconsumo renovable, incluidos el inmueble propio, el
  pago por medios no efectivos y las autorizaciones y el certificado eléctrico ([LIRPF DA62]);
* el orden de cierre de la cuota íntegra estatal: las deducciones de las DAs 50.ª, 58.ª y 62.ª se
  restan después de las de los apartados 1 a 6 del art. 68, y la de la DA 61.ª después de la del
  art. 80 ([LIRPF DA50.6], [LIRPF DA58.5], [LIRPF DA62.6], [LIRPF DA61.2]);
* los regímenes transitorios de la deducción por alquiler de la vivienda habitual ([LIRPF DT15]) y
  por inversión en vivienda habitual ([LIRPF DT18]), incluida la excepción del último párrafo de la
  DT 18.ª.1 para quien no practicó la deducción antes de 2013 pero le resultó de aplicación el
  art. 68.1.2.ª en su redacción vigente a 31 de diciembre de 2012.

No formalizado:
- [LIRPF 80bis] no formalizado: el artículo está suprimido por el art. 1.55 de la Ley 26/2014, de 27
  de noviembre, y el texto consolidado solo conserva la rúbrica «(Suprimido)», sin regla que
  formalizar; la deducción por obtención de rendimientos del trabajo vive hoy en la DA 61.ª, que sí
  se formaliza aquí.
- [LIRPF 81.5] no formalizado: remite al reglamento el procedimiento, las condiciones y las
  obligaciones de información de guarderías y centros infantiles; se formaliza el derecho
  sustantivo de los apartados 1 a 4 y queda fuera el desarrollo reglamentario.
- [LIRPF 81bis.4] no formalizado en su parte organizativa: el procedimiento y los supuestos de
  cesión del derecho a otro contribuyente quedan a lo que establezca el reglamento; se formaliza el
  prorrateo por partes iguales del importe entre los titulares del derecho.
- [LIRPF DA58.6] no formalizado: encomienda al reglamento las obligaciones de información de
  concesionarios y vendedores, sin regla de cuantía.
- [LIRPF DA57.2] no formalizado: fija la aplicación de la extensión de La Palma a los tipos de
  retención, ingresos a cuenta y pagos fraccionados desde la entrada en vigor de cada real
  decreto-ley, sin regla de cuantía que formalizar; se formaliza la deducción en sí ([LIRPF DA57.1]).

Simplificaciones:
* Los importes van en céntimos y las operaciones porcentuales truncan, como en
  `LeyEspanola.IRPF.Tipos`.
  Caso: el 15 % de 333 céntimos da 49 céntimos por truncamiento frente a 50 por redondeo simétrico.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); el truncamiento no altera ningún umbral ni requisito del texto.
* Los plazos que la ley expresa en años se computan en meses cuando el texto fija umbrales abiertos
  («superior a tres años e inferior a doce años»): 36 y 144 meses.
  Caso: una permanencia de tres años y seis meses (42 meses) cumple el art. 68.1.3.º.a); una de doce
  años exactos (144 meses) no cumple, porque el texto exige un plazo inferior a doce años.
  Fuente: LIRPF art. 68.1.3.º.a) (BOE-A-2006-20764, texto consolidado).
* La DA 50.ª.4 enumera los elementos que no dan derecho a las deducciones del 20 % y del 40 % —partes
  afectas a una actividad económica, plazas de garaje, trasteros, jardines, parques, piscinas,
  instalaciones deportivas y otros análogos— y la DA 50.ª.3 asimila a viviendas las plazas de garaje y
  trasteros adquiridos con ella. Se agrupan en un único campo (`enGarajeTrasteroOJardin`) porque todos
  producen el mismo efecto: la pérdida íntegra de la deducción de los apartados 1 y 2.
  Caso: una obra de la DA 50.ª.1 en la piscina de la vivienda no da derecho al 20 %, igual que la
  realizada en una plaza de garaje.
  Fuente: LIRPF DA 50.ª.4 (BOE-A-2006-20764): «No darán derecho a practicar las deducciones previstas en
  los apartados 1 y 2 anteriores, cuando la obra se realice en las partes de las viviendas afectas a una
  actividad económica, plazas de garaje, trasteros, jardines, parques, piscinas e instalaciones
  deportivas y otros elementos análogos».

Interpretaciones:
* La DA 61.ª del texto consolidado de `fuentes/` figura con los importes de la redacción que
  produce efectos desde el 1 de enero de 2027 (art. 5 del Real Decreto-ley 38/2026), no con los de
  la redacción vigente en 2026 (art. 28 del Real Decreto-ley 5/2026): el fichero declara
  `last_updated: 2027-01-01`. Por eso los umbrales y la cuantía de esa deducción son parámetros
  (`ParametrosTrabajo`) con los valores del texto consolidado como valor por defecto, y no
  constantes: corregirlos no obliga a tocar ninguna definición.
  Caso: con los parámetros por defecto, unos rendimientos íntegros del trabajo de 23.171,89 € no dan
  derecho a deducción, porque el texto exige que sean inferiores a esa cifra.
  Fuente: LIRPF DA 61.ª y sus notas de modificación (BOE-A-2026-24120, de 17 de noviembre, con
  efectos desde el 1 de enero de 2027; BOE-A-2026-3810, de 17 de febrero, con efectos desde el 1 de
  enero de 2026).
* Los regímenes transitorios de la DT 15.ª y de la DT 18.ª remiten a la redacción vigente a 31 de
  diciembre de 2014 y a 31 de diciembre de 2012, que el texto consolidado de `fuentes/` no reproduce.
  Las dos redacciones se han comprobado en las versiones del BOE consolidadas por fecha, y sus
  porcentajes, bases máximas y coeficientes se reciben como parámetros (`ParametrosAlquiler2014`,
  `ParametrosVivienda2012`): la estructura del régimen transitorio —a quién alcanza y con qué
  incompatibilidades— sí se formaliza, y las cifras pueden corregirse sin tocar las definiciones.
  Caso: la base máxima de la deducción por alquiler llega a cero justo en la base imponible de
  24.107,20 €, que es el límite subjetivo de la deducción en la redacción a la que remite la DT 15.ª.
  Fuente: LIRPF DT 15.ª.2, que remite a los arts. 67.1, 68.7 y 77.1 en su redacción en vigor a 31 de
  diciembre de 2014: el art. 68.7 de la versión consolidada publicada el 17 de octubre de 2014
  (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20141017&tn=1), la última con el apartado
  en vigor y sin cambios desde el 28 de septiembre de 2013
  (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20130928&tn=1), dice «el 10,05 por ciento»,
  «24.107,20 euros», «9.040 euros» y «1,4125», y el reparto al 50 por ciento entre las dos cuotas está
  en los arts. 67.1.b) y 77.1.a) de esa misma versión. DT 18.ª.2, que remite a los arts. 67.1, 68.1,
  70.1, 77.1 y 78: los arts. 68.1.1.º (el 7,5 por ciento estatal y los 9.040 euros de base máxima) y
  78.2.a) (el 7,5 por ciento autonómico) de la versión publicada el 31 de octubre de 2012
  (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20121031&tn=1), la última en vigor el 31 de
  diciembre de 2012: la supresión del art. 68.1 por la Ley 16/2012, de 27 de diciembre, tiene efectos
  desde el 1 de enero de 2013.

Fricción:
* La deducción por alquiler de la vivienda habitual del art. 68.6, vigente desde 2026, se resta
  íntegra de la cuota íntegra estatal (art. 67.1.a), mientras que la del régimen transitorio de la
  DT 15.ª se rige por la redacción a 31 de diciembre de 2014, que la repartía entre las dos cuotas.
  Además, el art. 68.6 y la DT 15.ª son incompatibles para la misma vivienda y período.
  Caso: quien celebró el contrato en 2014 no puede aplicar el art. 68.6 por esa vivienda, y quien lo
  celebró en 2024 no puede aplicar la DT 15.ª.
  Fuente: LIRPF art. 67.1.a), art. 68.6 y DT 15.ª.3 (BOE-A-2006-20764).
-/

namespace LeyEspanola.IRPF.Deducciones

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 69.1: ¿el 10 % de la base liquidable limita conjuntamente el conjunto de las bases de los
  apartados 3 y 5 del art. 68 o cada una por separado? `false` = por separado, porque el texto dice
  «para cada una de ellas» (lectura adoptada); `true` = conjuntamente.
  Caso: base liquidable de 30.000 €, con base de donativos (art. 68.3) de 4.000 € y base de
  Patrimonio Histórico (art. 68.5) de 4.000 €. Con `false` cada base se reduce a 3.000 € y se
  computan 6.000 €; con `true` el conjunto se reduce a 3.000 €.
  Fuente: LIRPF art. 69.1 (BOE-A-2006-20764): «no podrá exceder para cada una de ellas del 10 por
  ciento de la base liquidable del contribuyente». -/
  limiteBaseConjunto : Bool := false
  /-- DA 48.ª.1.4.º: «el resto minorará la cuota íntegra estatal y autonómica por partes iguales».
  `true` = el céntimo impar de la división por dos se imputa a la cuota estatal (lectura adoptada);
  `false` = a la autonómica. La disposición no fija el redondeo.
  Caso: resto de 5 céntimos: con `true` se minoran 3 céntimos la cuota estatal y 2 la autonómica;
  con `false`, al contrario.
  Fuente: LIRPF DA 48.ª.1.4.º (BOE-A-2006-20764): «se minorará la cuota íntegra estatal del Impuesto
  en la proporción que representen las cuotas del Impuesto sobre la Renta de no Residentes respecto
  de la cuantía total ... y el resto minorará la cuota íntegra estatal y autonómica por partes
  iguales». -/
  redondeoDa48AlEstado : Bool := true
  /-- Art. 81.1: «o que en dicho momento o en cualquier momento posterior estén dadas de alta en el
  régimen correspondiente de la Seguridad Social o mutualidad con un período mínimo, en este último
  caso, de 30 días cotizados». `true` = los 30 días solo se exigen cuando el alta es posterior al
  nacimiento, porque «en este último caso» se refiere a «en cualquier momento posterior» (lectura
  adoptada); `false` = se exigen siempre que el título sea el alta, porque se refiere al alta con su
  período mínimo.
  Caso: alta coetánea al nacimiento con 20 días cotizados y sin prestación por desempleo: con `true`
  la deducción es de 1.200 €; con `false`, de 0 €.
  Fuente: LIRPF art. 81.1 (BOE-A-2006-20764): «que en el momento del nacimiento del menor perciban
  prestaciones contributivas o asistenciales del sistema de protección de desempleo, o que en dicho
  momento o en cualquier momento posterior estén dadas de alta en el régimen correspondiente de la
  Seguridad Social o mutualidad con un período mínimo, en este último caso, de 30 días cotizados». -/
  treintaDiasSoloSiAltaPosterior : Bool := true

/-! ## Utilidades de cálculo -/

/-- Importe expresado en euros y céntimos: `eurosC 23171 89 = 23.171,89 €` (2.317.189 céntimos). -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Aplica un coeficiente expresado en diezmilésimas (`1,4125 = 14125`, `1,163 = 11630`) a una base
en céntimos. Se usa donde el texto fija un multiplicador sobre euros y no un porcentaje. -/
def aplicarCoeficiente (base : Centimos) (diezmilesimas : Nat) : Centimos :=
  (base * diezmilesimas) / 10000

/-- `aplicarPB` es monótona en el tipo: a mayor porcentaje, mayor cuota. -/
theorem aplicarPB_mono (base : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPB base p ≤ aplicarPB base q :=
  Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- `aplicarPB` es monótona en la base. -/
theorem aplicarPB_monoBase {a b : Centimos} (p : PuntosBasicos) (h : a ≤ b) :
    aplicarPB a p ≤ aplicarPB b p :=
  Nat.div_le_div_right (Nat.mul_le_mul_right p h)

theorem minCentimos_le_izq (a b : Centimos) : minCentimos a b ≤ a := by
  by_cases h : a ≤ b
  · have h1 : minCentimos a b = a := by simp [minCentimos, h]
    rw [h1]
    exact Nat.le_refl a
  · have h1 : minCentimos a b = b := by
      simp only [minCentimos]
      rw [ite_eq_right h]
    rw [h1]
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

theorem minCentimos_le_der (a b : Centimos) : minCentimos a b ≤ b := by
  by_cases h : a ≤ b
  · have h1 : minCentimos a b = a := by simp [minCentimos, h]
    rw [h1]
    exact h
  · have h1 : minCentimos a b = b := by
      simp only [minCentimos]
      rw [ite_eq_right h]
    rw [h1]
    exact Nat.le_refl b

theorem minCentimos_izq (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  simp [minCentimos, h]

theorem minCentimos_der (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  by_cases hab : a ≤ b
  · have hEq : a = b := Nat.le_antisymm hab h
    rw [minCentimos_izq a b hab, hEq]
  · simp only [minCentimos]
    rw [ite_eq_right hab]

theorem minCentimos_cero (a : Centimos) : minCentimos a 0 = 0 :=
  minCentimos_der a 0 (Nat.zero_le a)

example : eurosC 23171 89 = 2317189 := by decide
example : aplicarCoeficiente 640000 14125 = 904000 := by decide

/-! ## Cuota líquida estatal (art. 67) -/

/-- Deducciones del art. 68 con el tratamiento que les da el art. 67.1: los apartados 1 y 6 se
restan íntegros y los apartados 2, 3, 4 y 5 al 50 %. -/
structure DeduccionesArt68 where
  /-- [LIRPF 68.1] Empresas de nueva o reciente creación: se resta íntegra (art. 67.1.a). -/
  nuevaEmpresa : Centimos := 0
  /-- [LIRPF 68.2] Deducciones en actividades económicas: se resta el 50 % (art. 67.1.b). -/
  actividadesEconomicas : Centimos := 0
  /-- [LIRPF 68.3] Donativos y otras aportaciones: se resta el 50 % (art. 67.1.b). -/
  donativos : Centimos := 0
  /-- [LIRPF 68.4] Rentas de Ceuta o Melilla: se resta el 50 % (art. 67.1.b). -/
  ceutaMelilla : Centimos := 0
  /-- [LIRPF 68.5] Patrimonio Histórico: se resta el 50 % (art. 67.1.b). -/
  patrimonioHistorico : Centimos := 0
  /-- [LIRPF 68.6] Alquiler de vivienda habitual: se resta íntegra (art. 67.1.a). -/
  alquilerVivienda : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 67.1.a)] Deducciones que disminuyen íntegramente la cuota íntegra estatal. -/
def DeduccionesArt68.parteIntegra (d : DeduccionesArt68) : Centimos :=
  d.nuevaEmpresa + d.alquilerVivienda

/-- [LIRPF 67.1.b)] Deducciones cuyo importe total se minora en un 50 % antes de restarse. -/
def DeduccionesArt68.parteAlCincuenta (d : DeduccionesArt68) : Centimos :=
  d.actividadesEconomicas + d.donativos + d.ceutaMelilla + d.patrimonioHistorico

/-- [LIRPF 67.1] Importe total que se resta de la cuota íntegra estatal. -/
def DeduccionesArt68.totalEstatal (d : DeduccionesArt68) : Centimos :=
  d.parteIntegra + aplicarPB d.parteAlCincuenta 5000

/-- [LIRPF 67.1] Cuota líquida estatal: la cuota íntegra estatal menos las deducciones del art. 68
con el reparto del art. 67.1. -/
def cuotaLiquidaEstatal (cuotaIntegraEstatal : Centimos) (d : DeduccionesArt68) : Centimos :=
  cuotaIntegraEstatal - d.totalEstatal

example : cuotaLiquidaEstatal (euros 10000) { nuevaEmpresa := euros 1000, donativos := euros 2000 } =
    euros 8000 := by decide
example : cuotaLiquidaEstatal (euros 100) { nuevaEmpresa := euros 500 } = 0 := by decide
example : DeduccionesArt68.totalEstatal { donativos := euros 1000 } = euros 500 := by decide
example : DeduccionesArt68.totalEstatal { nuevaEmpresa := euros 1000 } = euros 1000 := by decide

/-- [LIRPF 67.2] La cuota líquida estatal nunca supera la cuota íntegra estatal y, al ser una resta
truncada en cero sobre `Nat`, nunca es negativa. -/
theorem cuotaLiquidaEstatal_le_cuotaIntegra (c : Centimos) (d : DeduccionesArt68) :
    cuotaLiquidaEstatal c d ≤ c :=
  Nat.sub_le c d.totalEstatal

/-- [LIRPF 67.2] La cuota líquida estatal es cero exactamente cuando las deducciones alcanzan la
cuota íntegra estatal. -/
theorem cuotaLiquidaEstatal_eq_cero_iff (c : Centimos) (d : DeduccionesArt68) :
    cuotaLiquidaEstatal c d = 0 ↔ c ≤ d.totalEstatal :=
  ⟨Nat.le_of_sub_eq_zero, Nat.sub_eq_zero_of_le⟩

/-- [LIRPF 67.1.a)] Una cuantía deducible por el art. 68.1 reduce la cuota líquida estatal el doble
que la misma cuantía practicada por el art. 68.3, porque la primera se resta íntegra y la segunda al
50 %. Caso: 1.000 € por el art. 68.1 reducen 1.000 €; los mismos 1.000 € por el art. 68.3, 500 €. -/
theorem deduccionIntegra_reduce_elDoble (c x : Centimos) :
    cuotaLiquidaEstatal c { donativos := x } = c - aplicarPB x 5000 := by
  simp [cuotaLiquidaEstatal, DeduccionesArt68.totalEstatal, DeduccionesArt68.parteIntegra,
    DeduccionesArt68.parteAlCincuenta]

/-- [LIRPF 67.1.a)] La deducción del art. 68.1 se resta íntegra: no se reduce a la mitad como las de
los apartados 2 a 5 del art. 68. -/
theorem deduccionNuevaEmpresa_integra (c x : Centimos) :
    cuotaLiquidaEstatal c { nuevaEmpresa := x } = c - x := by
  simp [cuotaLiquidaEstatal, DeduccionesArt68.totalEstatal, DeduccionesArt68.parteIntegra,
    DeduccionesArt68.parteAlCincuenta, aplicarPB]

/-! ## Art. 68.1. Inversión en empresas de nueva o reciente creación -/

/-- [LIRPF 68.1.1.º] Porcentaje de deducción: 50 %. -/
def porcentajeNuevaEmpresa : PuntosBasicos := 5000

/-- [LIRPF 68.1.1.º] Base máxima de deducción: 100.000 € anuales. -/
def baseMaximaNuevaEmpresa : Centimos := euros 100000

/-- [LIRPF 68.1.2.º.c)] Fondos propios máximos de la entidad: 400.000 €. -/
def fondosPropiosMaximos : Centimos := euros 400000

/-- [LIRPF 68.1.3.º.a)] Plazo general para suscribir en una ampliación de capital: cinco años. -/
def plazoConstitucionGeneral : Nat := 60

/-- [LIRPF 68.1.3.º.a)] Plazo para empresas emergentes del art. 3.1 de la Ley 28/2022: siete años. -/
def plazoConstitucionEmergente : Nat := 84

/-- [LIRPF 68.1.3.º.a)] Permanencia mínima: más de tres años (36 meses). -/
def permanenciaMinimaMeses : Nat := 36

/-- [LIRPF 68.1.3.º.a)] Permanencia máxima: menos de doce años (144 meses). -/
def permanenciaMaximaMeses : Nat := 144

/-- [LIRPF 68.1.3.º.b)] Participación máxima del contribuyente con su cónyuge y parientes hasta el
segundo grado: 40 % del capital o de los derechos de voto. -/
def participacionMaximaPB : PuntosBasicos := 4000

/-- [LIRPF 68.1.2.º.a)] Formas jurídicas admitidas. -/
inductive FormaJuridica where
  /-- Sociedad Anónima. -/
  | sociedadAnonima
  /-- Sociedad de Responsabilidad Limitada. -/
  | sociedadLimitada
  /-- Sociedad Anónima Laboral. -/
  | sociedadAnonimaLaboral
  /-- Sociedad de Responsabilidad Limitada Laboral. -/
  | sociedadLimitadaLaboral
  /-- Cualquier otra forma (cooperativa, sociedad civil, comunidad de bienes). -/
  | otra
  deriving Repr, DecidableEq

/-- [LIRPF 68.1.2.º.a)] Solo las cuatro formas societarias del precepto dan derecho a la deducción. -/
def FormaJuridica.admitida : FormaJuridica → Bool
  | .sociedadAnonima => true
  | .sociedadLimitada => true
  | .sociedadAnonimaLaboral => true
  | .sociedadLimitadaLaboral => true
  | .otra => false

/-- Datos de una suscripción de acciones o participaciones y de la entidad emisora a efectos del
art. 68.1. -/
structure InversionNuevaEmpresa where
  /-- [LIRPF 68.1.2.º.a)] Forma jurídica de la entidad. -/
  forma : FormaJuridica := .sociedadLimitada
  /-- [LIRPF 68.1.2.º.a)] Admitida a negociación en mercado regulado o en sistema multilateral. -/
  negociadaEnMercadoOrganizado : Bool := false
  /-- [LIRPF 68.1.2.º.b)] Ejerce actividad económica con medios personales y materiales. -/
  actividadEconomicaConMedios : Bool := true
  /-- [LIRPF 68.1.2.º.b)] Su actividad es la gestión de un patrimonio mobiliario o inmobiliario
  (art. 4.8.dos.a de la Ley 19/1991). -/
  esGestionPatrimonio : Bool := false
  /-- [LIRPF 68.1.2.º.c)] Fondos propios al inicio del período impositivo, en céntimos. Si la
  entidad pertenece a un grupo del art. 42 del Código de Comercio, se consigna el del grupo. -/
  fondosPropios : Centimos := 0
  /-- [LIRPF 68.1.3.º.a)] Meses transcurridos desde la constitución cuando se suscribe en una
  ampliación de capital (0 = suscripción en la constitución). -/
  mesesDesdeConstitucion : Nat := 0
  /-- [LIRPF 68.1.3.º.a)] Empresa emergente del art. 3.1 de la Ley 28/2022. -/
  esEmpresaEmergente : Bool := false
  /-- [LIRPF 68.1.3.º.a)] Meses de permanencia de las acciones en el patrimonio del contribuyente. -/
  mesesPermanencia : Nat := 48
  /-- [LIRPF 68.1.3.º.b)] Participación directa o indirecta del contribuyente junto con su cónyuge y
  parientes hasta el segundo grado, en puntos básicos del capital o de los derechos de voto. -/
  participacionPB : PuntosBasicos := 1000
  /-- [LIRPF 68.1.3.º.b)] Socio fundador de una empresa emergente (excepción al límite del 40 %). -/
  esSocioFundadorEmergente : Bool := false
  /-- [LIRPF 68.1.3.º.c)] Ejerce la misma actividad que venía ejerciendo mediante otra titularidad. -/
  mismaActividadAntes : Bool := false
  /-- [LIRPF 68.1.1.º] Valor de adquisición de las acciones o participaciones suscritas. -/
  importeSuscrito : Centimos := 0
  /-- [LIRPF 68.1.1.º] El contribuyente practica una deducción autonómica por esas mismas cantidades,
  que entonces no forman parte de la base estatal. -/
  deduccionAutonomica : Bool := false
  /-- [LIRPF 68.1.5.º] Certificación de la entidad sobre el cumplimiento de los requisitos. -/
  certificacion : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 68.1.2.º] Requisitos de la entidad en el período impositivo de la adquisición. -/
def InversionNuevaEmpresa.cumpleRequisitosEntidad (i : InversionNuevaEmpresa) : Bool :=
  i.forma.admitida && !i.negociadaEnMercadoOrganizado && i.actividadEconomicaConMedios &&
    !i.esGestionPatrimonio && decide (i.fondosPropios ≤ fondosPropiosMaximos)

/-- [LIRPF 68.1.3.º] Condiciones de la suscripción: ventana de cinco años desde la constitución
(siete para empresas emergentes), permanencia superior a tres años e inferior a doce, participación
no superior al 40 % salvo socio fundador de empresa emergente y ausencia de continuación de la misma
actividad mediante otra titularidad. -/
def InversionNuevaEmpresa.cumpleCondiciones (i : InversionNuevaEmpresa) : Bool :=
  let plazo := if i.esEmpresaEmergente then plazoConstitucionEmergente else plazoConstitucionGeneral
  decide (i.mesesDesdeConstitucion ≤ plazo) &&
    decide (permanenciaMinimaMeses < i.mesesPermanencia) &&
    decide (i.mesesPermanencia < permanenciaMaximaMeses) &&
    (i.esSocioFundadorEmergente || decide (i.participacionPB ≤ participacionMaximaPB)) &&
    !i.mismaActividadAntes

/-- [LIRPF 68.1.1.º] Base de la deducción: el valor de adquisición, con el límite de 100.000 €
anuales y sin las cantidades sobre las que se practica una deducción autonómica. -/
def baseNuevaEmpresa (i : InversionNuevaEmpresa) : Centimos :=
  if i.deduccionAutonomica then 0
  else minCentimos i.importeSuscrito baseMaximaNuevaEmpresa

/-- [LIRPF 68.1] Requisitos que condicionan la deducción: los de la entidad, las condiciones de la
suscripción y la certificación del apartado 5.º. -/
def InversionNuevaEmpresa.cumpleTodo (i : InversionNuevaEmpresa) : Bool :=
  i.cumpleRequisitosEntidad && i.cumpleCondiciones && i.certificacion

/-- [LIRPF 68.1] Deducción por inversión en empresas de nueva o reciente creación: 50 % de la base
cuando concurren los requisitos de la entidad, las condiciones de la suscripción y la certificación
del apartado 5.º.

Simplificación: la ventana de suscripción y la permanencia se comprueban como condiciones en el
momento de la deducción; no se modela la pérdida posterior del beneficio si el contribuyente
transmite antes del plazo, que el texto no acompaña de una regla de reintegro con intereses.
Caso: quien suscribe en 2026 y vende en 2028 —dos años— no alcanza la permanencia de más de tres años
y no cumple la condición, sin que el precepto fije una regularización.
Fuente: LIRPF art. 68.1.3.º.a) (BOE-A-2006-20764). -/
def deduccionNuevaEmpresa (i : InversionNuevaEmpresa) : Centimos :=
  if i.cumpleTodo then aplicarPB (baseNuevaEmpresa i) porcentajeNuevaEmpresa else 0

example : deduccionNuevaEmpresa { importeSuscrito := euros 10000 } = euros 5000 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 200000 } = euros 50000 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, deduccionAutonomica := true } = 0 :=
  by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, forma := .otra } = 0 := by decide
example :
    deduccionNuevaEmpresa { importeSuscrito := euros 10000, negociadaEnMercadoOrganizado := true } = 0 :=
  by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, fondosPropios := euros 500000 } = 0 :=
  by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, participacionPB := 4100 } = 0 :=
  by decide
example :
    deduccionNuevaEmpresa
      { importeSuscrito := euros 10000, participacionPB := 5000, esSocioFundadorEmergente := true,
        esEmpresaEmergente := true } = euros 5000 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, mesesPermanencia := 36 } = 0 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, mesesPermanencia := 144 } = 0 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, certificacion := false } = 0 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, mesesDesdeConstitucion := 60 } =
    euros 5000 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, mesesDesdeConstitucion := 61 } = 0 :=
  by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, mesesDesdeConstitucion := 84 } = 0 :=
  by decide
example :
    deduccionNuevaEmpresa
      { importeSuscrito := euros 10000, mesesDesdeConstitucion := 84, esEmpresaEmergente := true } =
      euros 5000 := by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, esGestionPatrimonio := true } = 0 :=
  by decide
example : deduccionNuevaEmpresa { importeSuscrito := euros 10000, mismaActividadAntes := true } = 0 :=
  by decide

/-- [LIRPF 68.1.1.º] La base de la deducción nunca excede de 100.000 €. -/
theorem baseNuevaEmpresa_le (i : InversionNuevaEmpresa) :
    baseNuevaEmpresa i ≤ baseMaximaNuevaEmpresa := by
  unfold baseNuevaEmpresa
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_der _ _

/-- [LIRPF 68.1.1.º] La deducción por empresas de nueva o reciente creación no supera los 50.000 €
(50 % de la base máxima de 100.000 €). -/
theorem deduccionNuevaEmpresa_le (i : InversionNuevaEmpresa) :
    deduccionNuevaEmpresa i ≤ euros 50000 := by
  unfold deduccionNuevaEmpresa porcentajeNuevaEmpresa
  split
  · exact Nat.le_trans (aplicarPB_monoBase 5000 (baseNuevaEmpresa_le i))
      (by decide : aplicarPB baseMaximaNuevaEmpresa 5000 ≤ euros 50000)
  · exact Nat.zero_le _

/-- [LIRPF 68.1.1.º] Si el contribuyente practica una deducción autonómica por las mismas cantidades,
la base estatal es cero. -/
theorem baseNuevaEmpresa_deduccionAutonomica (i : InversionNuevaEmpresa)
    (h : i.deduccionAutonomica = true) : baseNuevaEmpresa i = 0 := by
  simp [baseNuevaEmpresa, h]

/-- [LIRPF 68.1.4.º] Cuando el contribuyente transmite acciones o participaciones y opta por la
exención del art. 38.2, solo forma parte de la base de la deducción por las nuevas acciones la parte
de la reinversión que exceda del importe total obtenido en la transmisión. -/
def baseReinversion (importeTotalObtenido reinversion : Centimos) : Centimos :=
  reinversion - importeTotalObtenido

/-- [LIRPF 68.1.4.º] Si la reinversión no supera el importe total obtenido en la transmisión, no hay
base de deducción por las nuevas acciones o participaciones. -/
theorem baseReinversion_sinExceso (importeTotalObtenido reinversion : Centimos)
    (h : reinversion ≤ importeTotalObtenido) :
    baseReinversion importeTotalObtenido reinversion = 0 :=
  Nat.sub_eq_zero_of_le h

example : baseReinversion (euros 50000) (euros 70000) = euros 20000 := by decide
example : baseReinversion (euros 50000) (euros 40000) = 0 := by decide

/-- [LIRPF 68.1] Con los requisitos de la entidad, las condiciones de la suscripción y la
certificación, la deducción es exactamente el 50 % de la base. -/
theorem deduccionNuevaEmpresa_requisitos (i : InversionNuevaEmpresa)
    (h : i.cumpleTodo = true) :
    deduccionNuevaEmpresa i = aplicarPB (baseNuevaEmpresa i) porcentajeNuevaEmpresa := by
  simp [deduccionNuevaEmpresa, h]

/-! ## Art. 68.2. Deducciones en actividades económicas -/

/-- [LIRPF 68.2.a)] Incentivos y estímulos a la inversión empresarial del Impuesto sobre Sociedades
a los que se remite el precepto. -/
inductive IncentivoSociedades where
  /-- Libertad de amortización. -/
  | libertadAmortizacion
  /-- Deducción del art. 39.2 de la Ley del Impuesto sobre Sociedades, excluida por el art. 68.2.a). -/
  | apartado39_2
  /-- Deducción del art. 39.3 de la Ley del Impuesto sobre Sociedades, excluida por el art. 68.2.a). -/
  | apartado39_3
  /-- Cualquier otro incentivo o estímulo a la inversión empresarial. -/
  | otros
  deriving Repr, DecidableEq

/-- [LIRPF 68.2.a)] La remisión al Impuesto sobre Sociedades se hace con igualdad de porcentajes y
límites, salvo los apartados 2 y 3 del art. 39 de la Ley del Impuesto sobre Sociedades. -/
def IncentivoSociedades.aplicableEnIRPF : IncentivoSociedades → Bool
  | .apartado39_2 => false
  | .apartado39_3 => false
  | _ => true

/-- [LIRPF 68.2.c)] Método de determinación del rendimiento neto de la actividad económica. -/
inductive MetodoEstimacion where
  /-- Estimación directa. -/
  | directa
  /-- Estimación objetiva. -/
  | objetiva
  deriving Repr, DecidableEq

/-- [LIRPF 68.2.c)] En estimación objetiva solo se aplican los incentivos del apartado 2 cuando así
lo establezca el reglamento. -/
def aplicaIncentivosApartado2 (m : MetodoEstimacion) (reglamentariamente : Bool) : Bool :=
  match m with
  | .directa => true
  | .objetiva => reglamentariamente

/-- [LIRPF 68.2.b)] Inversión de los rendimientos netos de actividades económicas en elementos
nuevos del inmovilizado material o en inversiones inmobiliarias afectas. -/
structure InversionActividadEconomica where
  /-- [LIRPF 68.2.b)] Cuantía invertida. -/
  importeInvertido : Centimos := 0
  /-- [LIRPF 68.2.b)] El contribuyente aplicó la reducción del art. 32.3. -/
  reduccionArt32_3 : Bool := false
  /-- [LIRPF 68.2.b)] Rentas obtenidas en Ceuta o Melilla con deducción del art. 68.4 aplicada. -/
  rentasCeutaMelilla : Bool := false
  /-- [LIRPF 68.2.b)] Suma de la cuota íntegra estatal y autonómica del período en que se obtuvieron
  los rendimientos. -/
  sumaCuotasIntegras : Centimos := 0
  /-- [LIRPF 68.2.b)] Años que los elementos permanecen en funcionamiento. -/
  aniosPermanencia : Nat := 5
  /-- [LIRPF 68.2.b)] Vida útil de los elementos, en años. -/
  vidaUtilAnios : Nat := 10
  /-- [LIRPF 68.2.b)] Se aplica la libertad de amortización sobre los mismos elementos. -/
  libertadAmortizacion : Bool := false
  /-- [LIRPF 68.2.b)] En caso de transmisión anticipada, se reinvierte el importe obtenido o el valor
  neto contable. -/
  reinvierteImporteObtenido : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 68.2.b)] Supuesto de porcentaje reducido: el contribuyente aplicó la reducción del
art. 32.3 o se trata de rentas de Ceuta y Melilla con deducción del art. 68.4. -/
def InversionActividadEconomica.tipoReducido (i : InversionActividadEconomica) : Bool :=
  i.reduccionArt32_3 || i.rentasCeutaMelilla

/-- [LIRPF 68.2.b)] Porcentaje de deducción: 5 %, o 2,5 % en el supuesto de porcentaje reducido. -/
def porcentajeInversionActividad (i : InversionActividadEconomica) : PuntosBasicos :=
  if i.tipoReducido then 250 else 500

/-- [LIRPF 68.2.b)] Deducción por inversión de rendimientos netos de actividades económicas, con el
límite de la suma de las cuotas íntegras estatal y autonómica del período y la incompatibilidad con
la libertad de amortización. -/
def deduccionInversionActividad (i : InversionActividadEconomica) : Centimos :=
  if i.libertadAmortizacion then 0
  else
    minCentimos (aplicarPB i.importeInvertido (porcentajeInversionActividad i)) i.sumaCuotasIntegras

/-- [LIRPF 68.2.b)] La deducción se conserva si los elementos permanecen cinco años (o su vida útil,
si es menor) o si, transmitidos antes, se reinvierte el importe obtenido o el valor neto contable. -/
def conservaDeduccionInversion (i : InversionActividadEconomica) : Bool :=
  decide (i.aniosPermanencia ≥ 5) || decide (i.vidaUtilAnios < 5) ||
    i.reinvierteImporteObtenido

example : IncentivoSociedades.aplicableEnIRPF .apartado39_2 = false := by decide
example : IncentivoSociedades.aplicableEnIRPF .apartado39_3 = false := by decide
example : IncentivoSociedades.aplicableEnIRPF .libertadAmortizacion = true := by decide
example : aplicaIncentivosApartado2 .objetiva false = false := by decide
example : aplicaIncentivosApartado2 .objetiva true = true := by decide
example : aplicaIncentivosApartado2 .directa false = true := by decide
example :
    deduccionInversionActividad { importeInvertido := euros 10000, sumaCuotasIntegras := euros 5000 } =
      euros 500 := by decide
example :
    deduccionInversionActividad
      { importeInvertido := euros 10000, sumaCuotasIntegras := euros 5000,
        reduccionArt32_3 := true } = euros 250 := by decide
example :
    deduccionInversionActividad
      { importeInvertido := euros 10000, sumaCuotasIntegras := euros 100,
        rentasCeutaMelilla := true } = euros 100 := by decide
example :
    deduccionInversionActividad
      { importeInvertido := euros 10000, sumaCuotasIntegras := euros 5000,
        libertadAmortizacion := true } = 0 := by decide

/-- [LIRPF 68.2.b)] El porcentaje reducido del 2,5 % es la mitad del 5 % general. -/
theorem porcentajeInversionActividad_reducido (i : InversionActividadEconomica)
    (h : i.tipoReducido = true) : porcentajeInversionActividad i = 250 := by
  simp [porcentajeInversionActividad, h]

/-- [LIRPF 68.2.b)] Fuera del supuesto reducido el porcentaje es el 5 % general. -/
theorem porcentajeInversionActividad_general (i : InversionActividadEconomica)
    (h : i.tipoReducido = false) : porcentajeInversionActividad i = 500 := by
  simp [porcentajeInversionActividad, h]

/-- [LIRPF 68.2.b)] La deducción por inversión de rendimientos netos nunca excede la suma de las
cuotas íntegras estatal y autonómica del período en que se obtuvieron. -/
theorem deduccionInversionActividad_le_cuotas (i : InversionActividadEconomica) :
    deduccionInversionActividad i ≤ i.sumaCuotasIntegras := by
  unfold deduccionInversionActividad
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_der _ _

/-- [LIRPF 68.2.b)] Con libertad de amortización sobre los mismos elementos no hay deducción. -/
theorem deduccionInversionActividad_incompatible (i : InversionActividadEconomica)
    (h : i.libertadAmortizacion = true) : deduccionInversionActividad i = 0 := by
  simp [deduccionInversionActividad, h]

/-- [LIRPF 68.2.b)] Una permanencia de cinco años conserva la deducción. -/
theorem conservaDeduccionInversion_cincoAnios (i : InversionActividadEconomica)
    (h : i.aniosPermanencia = 5) : conservaDeduccionInversion i = true := by
  simp [conservaDeduccionInversion, h]

/-! ## Art. 68.3. Deducciones por donativos y otras aportaciones -/

/-- [LIRPF 68.3.a)] Donativo o aportación con derecho a deducción conforme a la Ley 49/2002, de 23 de
diciembre. El precepto remite a esa ley, que fija sus porcentajes (art. 19) y sus límites (art. 20). -/
structure DonativoLey49 where
  /-- Importe del donativo o aportación. -/
  importe : Centimos := 0
  /-- [Ley 49/2002, art. 19] En los dos períodos impositivos inmediatos anteriores se hicieron
  donativos a la misma entidad por importe igual o superior al del ejercicio inmediato anterior. -/
  recurrente : Bool := false
  deriving Repr, DecidableEq

/-- [Ley 49/2002, art. 19] Porcentaje aplicable al exceso sobre 250 €: 40 %, o 45 % si el donativo es
recurrente en los términos de la ley. -/
def porcentajeDonativoLey49 (d : DonativoLey49) : PuntosBasicos :=
  if d.recurrente then 4500 else 4000

/-- [LIRPF 68.3.a) con remisión a la Ley 49/2002, art. 19] Deducción por donativos: 80 % de los
primeros 250 € y 40 % (45 % si recurrente) del resto. -/
def deduccionDonativoLey49 (d : DonativoLey49) : Centimos :=
  aplicarPB (minCentimos d.importe (euros 250)) 8000 +
    aplicarPB (d.importe - euros 250) (porcentajeDonativoLey49 d)

/-- [LIRPF 68.3.b)] Fundación legalmente reconocida que rinde cuentas al protectorado o asociación
declarada de utilidad pública no comprendida en la Ley 49/2002. -/
structure DonativoFundacion where
  importe : Centimos := 0
  /-- [LIRPF 68.3.b)] Fundación legalmente reconocida que rinde cuentas al órgano del protectorado. -/
  fundacionLegalmenteReconocida : Bool := true
  /-- [LIRPF 68.3.b)] Asociación declarada de utilidad pública. -/
  asociacionUtilidadPublica : Bool := false
  /-- [LIRPF 68.3.b)] Entidad comprendida en la Ley 49/2002, que entonces va por la letra a). -/
  comprendidaEnLey49 : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 68.3.b)] Requisito subjetivo del 10 %: fundación que rinde cuentas al protectorado o
asociación de utilidad pública, y no comprendida en la Ley 49/2002. -/
def DonativoFundacion.cumple (d : DonativoFundacion) : Bool :=
  (d.fundacionLegalmenteReconocida || d.asociacionUtilidadPublica) && !d.comprendidaEnLey49

/-- [LIRPF 68.3.b)] Deducción del 10 % de las cantidades donadas a fundaciones y asociaciones de
utilidad pública no comprendidas en la Ley 49/2002. -/
def deduccionFundaciones (d : DonativoFundacion) : Centimos :=
  if d.cumple then aplicarPB d.importe 1000 else 0

/-- [LIRPF 68.3.c)] Base máxima de la deducción por cuotas de afiliación y aportaciones a partidos
políticos, federaciones, coaliciones o agrupaciones de electores: 600 € anuales. -/
def baseMaximaPartidos : Centimos := euros 600

/-- [LIRPF 68.3.c)] Deducción del 20 % de las cuotas de afiliación y aportaciones a partidos
políticos, con la base máxima de 600 € anuales. -/
def deduccionPartidos (importe : Centimos) : Centimos :=
  aplicarPB (minCentimos importe baseMaximaPartidos) 2000

example : deduccionDonativoLey49 { importe := euros 250 } = euros 200 := by decide
example : deduccionDonativoLey49 { importe := euros 1000 } = euros 500 := by decide
example : deduccionDonativoLey49 { importe := euros 1000, recurrente := true } = eurosC 537 50 := by decide
example : deduccionDonativoLey49 { importe := euros 100 } = euros 80 := by decide
example : deduccionFundaciones { importe := euros 1000 } = euros 100 := by decide
example :
    deduccionFundaciones { importe := euros 1000, comprendidaEnLey49 := true } = 0 := by decide
example :
    deduccionFundaciones
      { importe := euros 1000, fundacionLegalmenteReconocida := false,
        asociacionUtilidadPublica := true } = euros 100 := by decide
example :
    deduccionFundaciones
      { importe := euros 1000, fundacionLegalmenteReconocida := false,
        asociacionUtilidadPublica := false } = 0 := by decide
example : deduccionPartidos (euros 1000) = euros 120 := by decide
example : deduccionPartidos (euros 600) = euros 120 := by decide
example : deduccionPartidos (euros 500) = euros 100 := by decide

/-- [LIRPF 68.3.c)] La deducción por cuotas y aportaciones a partidos no supera los 120 € (20 % de la
base máxima de 600 €). -/
theorem deduccionPartidos_le (importe : Centimos) : deduccionPartidos importe ≤ euros 120 :=
  Nat.le_trans (aplicarPB_monoBase 2000 (minCentimos_le_der _ _))
    (by decide : aplicarPB baseMaximaPartidos 2000 ≤ euros 120)

/-- [Ley 49/2002, art. 19] El porcentaje del tramo que excede de 250 € es mayor cuando el donativo es
recurrente: 45 % frente a 40 %. -/
theorem porcentajeDonativoLey49_recurrente (x : Centimos) :
    aplicarPB x 4000 ≤ aplicarPB x 4500 :=
  aplicarPB_mono x (by decide : 4000 ≤ 4500)

/-- [LIRPF 68.3.a) con remisión a la Ley 49/2002, art. 19] Si el donativo no excede de 250 €, la
deducción es el 80 % del importe y la recurrencia no cambia nada. -/
theorem deduccionDonativoLey49_hasta250 (d : DonativoLey49) (h : d.importe ≤ euros 250) :
    deduccionDonativoLey49 d = aplicarPB d.importe 8000 := by
  unfold deduccionDonativoLey49
  rw [minCentimos_izq _ _ h, Nat.sub_eq_zero_of_le h]
  simp [aplicarPB]

/-- [LIRPF 68.3.b)] Sin los requisitos subjetivos de la letra b) no hay deducción del 10 %. -/
theorem deduccionFundaciones_sinRequisito (d : DonativoFundacion) (h : d.cumple = false) :
    deduccionFundaciones d = 0 := by
  simp [deduccionFundaciones, h]

/-! ## Art. 68.4. Rentas obtenidas en Ceuta o Melilla, y DA 57.ª (La Palma) -/

/-- [LIRPF 68.4] Territorio whose rentas dan derecho a la deducción: Ceuta, Melilla, y la isla de La
Palma por obra de la DA 57.ª. -/
inductive TerritorioEspecial where
  /-- Ceuta. -/
  | ceuta
  /-- Melilla. -/
  | melilla
  /-- Isla de La Palma (DA 57.ª). -/
  | laPalma
  /-- Fuera del ámbito de la deducción. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LIRPF DA57.1] Períodos impositivos en que la deducción del art. 68.4.1.º se extiende a la isla de
La Palma: 2022 a 2026. -/
def anioLaPalma (anio : Nat) : Bool :=
  decide (2022 ≤ anio ∧ anio ≤ 2026)

/-- [LIRPF 68.4 y DA57.1] Ámbito territorial de la deducción en un período impositivo. -/
def TerritorioEspecial.habilitado (t : TerritorioEspecial) (anio : Nat) : Bool :=
  match t with
  | .ceuta => true
  | .melilla => true
  | .laPalma => anioLaPalma anio
  | .ninguno => false

/-- [LIRPF 68.4.1.º] Porcentaje de la deducción: 60 %. -/
def porcentajeCeutaMelilla : PuntosBasicos := 6000

/-- [LIRPF 68.4.1.º.b)] Años de residencia habitual y efectiva que abren la deducción por rentas
obtenidas fuera de las ciudades: tres. -/
def aniosResidenciaCeutaMelilla : Nat := 3

/-- [LIRPF 68.4.1.º.b)] Fracción del patrimonio neto que debe estar situada en el territorio: una
tercera parte (`10000 = 100 %`, de modo que `3 × parte ≥ 10000`). -/
def tercioPatrimonioPB : PuntosBasicos := 10000

/-- Datos de la deducción por rentas obtenidas en Ceuta o Melilla. -/
structure RentasCeutaMelilla where
  /-- [LIRPF 68.4 y DA57] Territorio de residencia. -/
  territorio : TerritorioEspecial := .ninguno
  /-- [LIRPF 68.4.1.º.a)] Residencia habitual y efectiva en el territorio. -/
  residenciaHabitualYElectiva : Bool := true
  /-- [LIRPF 68.4.1.º.b)] Años de residencia habitual y efectiva en el territorio. -/
  aniosResidencia : Nat := 0
  /-- [LIRPF 68.4.1.º.b)] Parte del patrimonio neto situada en el territorio, en puntos básicos. -/
  patrimonioEnTerritorioPB : PuntosBasicos := 0
  /-- [LIRPF 68.4.1.º] Parte de la suma de las cuotas íntegras estatal y autonómica que
  proporcionalmente corresponde a las rentas obtenidas en el territorio. -/
  cuotaImputable : Centimos := 0
  /-- [LIRPF 68.4.1.º.b)] Importe neto de los rendimientos y ganancias y pérdidas patrimoniales
  obtenidos en el territorio: tope de las rentas de fuera que se acogen a la deducción. -/
  importeNetoRentasTerritorio : Centimos := 0
  /-- [LIRPF 68.4.1.º.b)] Cuota imputable a las rentas obtenidas fuera del territorio. -/
  cuotaImputableRentasFuera : Centimos := 0
  /-- [LIRPF 68.4.2.º] Cuota imputable a rentas excluidas para quien no reside en el territorio: las
  procedentes de instituciones de inversión colectiva y las de las letras a), e) e i) del apartado
  3.º. -/
  cuotaImputableExcluida : Centimos := 0
  /-- Período impositivo. -/
  anio : Nat := 2026
  deriving Repr, DecidableEq

/-- [LIRPF 68.4.1.º.a) y DA57.1] El contribuyente tiene su residencia habitual y efectiva en un
territorio con derecho a la deducción en el período impositivo. -/
def RentasCeutaMelilla.enTerritorio (r : RentasCeutaMelilla) : Bool :=
  r.residenciaHabitualYElectiva && r.territorio.habilitado r.anio

/-- [LIRPF 68.4.1.º.b)] Requisitos para deducir también las rentas obtenidas fuera del territorio:
tres años de residencia y al menos un tercio del patrimonio neto situado en él. -/
def RentasCeutaMelilla.cumpleResidenciaPrevia (r : RentasCeutaMelilla) : Bool :=
  decide (aniosResidenciaCeutaMelilla ≤ r.aniosResidencia) &&
    decide (tercioPatrimonioPB ≤ 3 * r.patrimonioEnTerritorioPB)

/-- [LIRPF 68.4.2.º] Cuota imputable a las rentas que dan derecho a la deducción: para quien no
reside en el territorio se descuentan las rentas excluidas (instituciones de inversión colectiva y
letras a), e) e i) del apartado 3.º). -/
def RentasCeutaMelilla.cuotaComputable (r : RentasCeutaMelilla) : Centimos :=
  if r.residenciaHabitualYElectiva then r.cuotaImputable
  else r.cuotaImputable - minCentimos r.cuotaImputableExcluida r.cuotaImputable

/-- [LIRPF 68.4 y DA57.1] Deducción del 60 % de la parte de la suma de las cuotas íntegras estatal y
autonómica que corresponda a las rentas obtenidas en Ceuta, Melilla o La Palma, más el 60 % de las
rentas obtenidas fuera cuando se cumple el requisito de residencia previa y con el tope del importe
neto de las rentas obtenidas en el territorio. -/
def deduccionCeutaMelilla (r : RentasCeutaMelilla) : Centimos :=
  if r.enTerritorio then
    aplicarPB r.cuotaComputable porcentajeCeutaMelilla +
      (if r.cumpleResidenciaPrevia then
        aplicarPB
          (minCentimos r.cuotaImputableRentasFuera r.importeNetoRentasTerritorio)
          porcentajeCeutaMelilla
      else 0)
  else 0

example : anioLaPalma 2026 = true := by decide
example : anioLaPalma 2027 = false := by decide
example : anioLaPalma 2021 = false := by decide
example : TerritorioEspecial.ceuta.habilitado 2030 = true := by decide
example : TerritorioEspecial.ninguno.habilitado 2026 = false := by decide
example : deduccionCeutaMelilla { territorio := .ceuta, cuotaImputable := euros 1000 } = euros 600 :=
  by decide
example :
    deduccionCeutaMelilla
      { territorio := .melilla, residenciaHabitualYElectiva := false,
        cuotaImputable := euros 1000 } = 0 := by decide
example :
    deduccionCeutaMelilla { territorio := .laPalma, cuotaImputable := euros 1000 } = euros 600 :=
  by decide
example :
    deduccionCeutaMelilla { territorio := .laPalma, anio := 2027, cuotaImputable := euros 1000 } = 0 :=
  by decide
example :
    deduccionCeutaMelilla
      { territorio := .ceuta, cuotaImputable := euros 1000, cuotaImputableRentasFuera := euros 500,
        importeNetoRentasTerritorio := euros 400, aniosResidencia := 3,
        patrimonioEnTerritorioPB := 5000 } = euros 840 := by decide
example :
    deduccionCeutaMelilla
      { territorio := .ceuta, cuotaImputable := euros 1000, cuotaImputableRentasFuera := euros 500,
        importeNetoRentasTerritorio := euros 400, aniosResidencia := 2,
        patrimonioEnTerritorioPB := 5000 } = euros 600 := by decide
example :
    deduccionCeutaMelilla
      { territorio := .ceuta, cuotaImputable := euros 1000, cuotaImputableRentasFuera := euros 500,
        importeNetoRentasTerritorio := euros 400, aniosResidencia := 3,
        patrimonioEnTerritorioPB := 3000 } = euros 600 := by decide
example :
    deduccionCeutaMelilla
      { territorio := .ninguno, cuotaImputable := euros 1000,
        cuotaImputableExcluida := euros 300, residenciaHabitualYElectiva := false } = 0 := by decide

/-- [LIRPF 68.4 y DA57.1] Ceuta y Melilla están en el ámbito de la deducción en cualquier período
impositivo; La Palma solo de 2022 a 2026. -/
theorem ceuta_habilitada (anio : Nat) : TerritorioEspecial.ceuta.habilitado anio = true := by
  simp [TerritorioEspecial.habilitado]

/-- [LIRPF DA57.1] La extensión a La Palma está en vigor en el período impositivo 2026. -/
theorem laPalma_vigente_2026 : anioLaPalma 2026 = true := by decide

/-- [LIRPF DA57.1] Fuera de los períodos impositivos 2022 a 2026 la deducción no alcanza a La Palma:
en 2027 la extensión ya no está en vigor, de modo que la deducción es cero. -/
theorem deduccionCeutaMelilla_laPalma_2027 (r : RentasCeutaMelilla) (h : r.anio = 2027) :
    deduccionCeutaMelilla { r with territorio := TerritorioEspecial.laPalma } = 0 := by
  have hH :
      ({ r with territorio := TerritorioEspecial.laPalma } : RentasCeutaMelilla).enTerritorio =
        false := by
    simp [RentasCeutaMelilla.enTerritorio, TerritorioEspecial.habilitado, anioLaPalma, h]
  simp [deduccionCeutaMelilla, hH]

/-- [LIRPF 68.4.1.º.a)] Sin residencia habitual y efectiva en el territorio no hay deducción. -/
theorem deduccionCeutaMelilla_sinResidencia (r : RentasCeutaMelilla)
    (h : r.residenciaHabitualYElectiva = false) : deduccionCeutaMelilla r = 0 := by
  simp [deduccionCeutaMelilla, RentasCeutaMelilla.enTerritorio, h]

/-- [LIRPF 68.4.1.º.b)] El requisito de residencia previa exige a la vez tres años y un tercio del
patrimonio neto: con dos años no basta. -/
theorem residenciaPrevia_dosAnios (r : RentasCeutaMelilla) (h : r.aniosResidencia = 2) :
    r.cumpleResidenciaPrevia = false := by
  simp [RentasCeutaMelilla.cumpleResidenciaPrevia, aniosResidenciaCeutaMelilla, h]

/-! ## Art. 68.5. Protección y difusión del Patrimonio Histórico Español y Mundial -/

/-- [LIRPF 68.5] Tipo de actuación que da derecho a la deducción del 15 %. -/
inductive ActuacionPatrimonio where
  /-- [LIRPF 68.5.a)] Adquisición de bienes del Patrimonio Histórico Español fuera del territorio
  español para su introducción en él. -/
  | adquisicionFueraDeEspana
  /-- [LIRPF 68.5.b)] Conservación, reparación, restauración, difusión y exposición de bienes
  declarados de interés cultural. -/
  | conservacionBienCultural
  /-- [LIRPF 68.5.c)] Rehabilitación de edificios y mejora de infraestructuras en el entorno
  protegido de ciudades, conjuntos y bienes declarados Patrimonio Mundial. -/
  | rehabilitacionEntorno
  deriving Repr, DecidableEq

/-- [LIRPF 68.5] Porcentaje de la deducción: 15 %. -/
def porcentajePatrimonioHistorico : PuntosBasicos := 1500

/-- [LIRPF 68.5] Inversión o gasto en actuaciones de protección y difusión del Patrimonio Histórico
Español y de los bienes declarados Patrimonio Mundial. -/
structure InversionPatrimonioHistorico where
  /-- [LIRPF 68.5] Actuación realizada. -/
  actuacion : ActuacionPatrimonio := .conservacionBienCultural
  /-- Importe de la inversión o gasto. En la letra a) es la valoración de la Junta de calificación,
  valoración y exportación de bienes del patrimonio histórico español. -/
  importe : Centimos := 0
  /-- [LIRPF 68.5.a) y b)] Bien declarado de interés cultural. -/
  declaradoBienInteresCultural : Bool := false
  /-- [LIRPF 68.5.a)] Bien incluido en el Inventario general de bienes muebles. -/
  incluidoInventarioGeneral : Bool := false
  /-- [LIRPF 68.5.a)] Años que el bien permanece en territorio español y en el patrimonio del
  titular: al menos cuatro. -/
  aniosPermanencia : Nat := 4
  /-- [LIRPF 68.5.b)] Cumple los deberes de visita y exposición pública de la normativa de
  patrimonio histórico. -/
  cumpleDeberesVisitaYExposicion : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 68.5] Requisitos de cada modalidad: en la adquisición fuera de España, declaración de
interés cultural o inclusión en el Inventario y permanencia de cuatro años; en la conservación,
declaración de interés cultural y deberes de visita y exposición. -/
def InversionPatrimonioHistorico.cumple (a : InversionPatrimonioHistorico) : Bool :=
  match a.actuacion with
  | .adquisicionFueraDeEspana =>
    (a.declaradoBienInteresCultural || a.incluidoInventarioGeneral) &&
      decide (4 ≤ a.aniosPermanencia)
  | .conservacionBienCultural =>
    a.declaradoBienInteresCultural && a.cumpleDeberesVisitaYExposicion
  | .rehabilitacionEntorno => true

/-- [LIRPF 68.5] Deducción del 15 % del importe de las inversiones o gastos en protección y difusión
del Patrimonio Histórico Español y de los bienes declarados Patrimonio Mundial. -/
def deduccionPatrimonioHistorico (a : InversionPatrimonioHistorico) : Centimos :=
  if a.cumple then aplicarPB a.importe porcentajePatrimonioHistorico else 0

example : deduccionPatrimonioHistorico { importe := euros 10000 } = 0 := by decide
example :
    deduccionPatrimonioHistorico
      { importe := euros 10000, declaradoBienInteresCultural := true } = euros 1500 := by decide
example :
    deduccionPatrimonioHistorico
      { actuacion := .adquisicionFueraDeEspana, importe := euros 10000,
        incluidoInventarioGeneral := true } = euros 1500 := by decide
example :
    deduccionPatrimonioHistorico
      { actuacion := .adquisicionFueraDeEspana, importe := euros 10000,
        incluidoInventarioGeneral := true, aniosPermanencia := 3 } = 0 := by decide
example :
    deduccionPatrimonioHistorico
      { actuacion := .rehabilitacionEntorno, importe := euros 10000 } = euros 1500 := by decide

/-- [LIRPF 68.5] La deducción es el 15 % del importe de la actuación. -/
theorem deduccionPatrimonioHistorico_le (a : InversionPatrimonioHistorico) :
    deduccionPatrimonioHistorico a ≤ aplicarPB a.importe porcentajePatrimonioHistorico := by
  by_cases h : a.cumple
  · simp [deduccionPatrimonioHistorico, h]
  · simp [deduccionPatrimonioHistorico, h]

/-- [LIRPF 68.5] Sin los requisitos de la actuación —declaración de interés cultural o inclusión en
el Inventario y permanencia de cuatro años, en la adquisición fuera de España— no hay deducción. -/
theorem deduccionPatrimonioHistorico_sinRequisitos (a : InversionPatrimonioHistorico)
    (h : a.cumple = false) : deduccionPatrimonioHistorico a = 0 := by
  simp [deduccionPatrimonioHistorico, h]

/-! ## Art. 68.6. Deducción por alquiler de la vivienda habitual -/

/-- [LIRPF 68.6] Límite de base imponible de la deducción: 33.007,20 € anuales. -/
def limiteBaseImponibleAlquiler : Centimos := eurosC 33007 20

/-- [LIRPF 68.6] Umbral de la base máxima: 23.007,20 € anuales. -/
def umbralBaseMaximaAlquiler : Centimos := eurosC 23007 20

/-- [LIRPF 68.6] Base máxima de la deducción con base imponible igual o inferior al umbral:
11.630 € anuales. -/
def baseMaximaAlquiler : Centimos := euros 11630

/-- [LIRPF 68.6] Porcentaje de la deducción: 10 %. -/
def porcentajeAlquiler686 : PuntosBasicos := 1000

/-- [LIRPF 68.6] Base máxima de la deducción: 11.630 € si la base imponible no supera 23.007,20 €, y
11.630 € menos 1,163 por cada euro de exceso, de modo que se anula en 33.007,20 €. -/
def baseMaximaAlquiler686 (baseImponible : Centimos) : Centimos :=
  if baseImponible ≤ umbralBaseMaximaAlquiler then baseMaximaAlquiler
  else baseMaximaAlquiler - aplicarCoeficiente (baseImponible - umbralBaseMaximaAlquiler) 11630

/-- [LIRPF 68.6] Datos de la deducción por alquiler de la vivienda habitual vigente desde 2026. -/
structure AlquilerVivienda where
  /-- Base imponible del contribuyente. -/
  baseImponible : Centimos := 0
  /-- Cantidades satisfechas por el alquiler de la vivienda habitual. -/
  importeAlquiler : Centimos := 0
  /-- [LIRPF 68.6] Meses del período (de doce) en que ni el contribuyente ni su unidad familiar son
  titulares de otra vivienda a menos de cincuenta kilómetros, salvo resolución administrativa o
  judicial que impida su uso como residencia. -/
  mesesSinOtraViviendaCercana : Nat := 12
  deriving Repr, DecidableEq

/-- [LIRPF 68.6] El requisito de no disponer de otra vivienda a menos de cincuenta kilómetros debe
cumplirse durante al menos la mitad del período impositivo. -/
def AlquilerVivienda.cumpleRequisito (a : AlquilerVivienda) : Bool :=
  decide (6 ≤ a.mesesSinOtraViviendaCercana)

/-- [LIRPF 68.6] Deducción del 10 % de las cantidades satisfechas por el alquiler de la vivienda
habitual, con la base máxima del precepto y el límite de base imponible. -/
def deduccionAlquiler686 (a : AlquilerVivienda) : Centimos :=
  if decide (a.baseImponible < limiteBaseImponibleAlquiler) && a.cumpleRequisito then
    aplicarPB (minCentimos a.importeAlquiler (baseMaximaAlquiler686 a.baseImponible))
      porcentajeAlquiler686
  else 0

example : baseMaximaAlquiler686 (eurosC 23007 20) = euros 11630 := by decide
example : baseMaximaAlquiler686 (eurosC 33007 20) = 0 := by decide
example : baseMaximaAlquiler686 (euros 10000) = euros 11630 := by decide
example : deduccionAlquiler686 { baseImponible := euros 20000, importeAlquiler := euros 12000 } =
    euros 1163 := by decide
example : deduccionAlquiler686 { baseImponible := euros 20000, importeAlquiler := euros 5000 } =
    euros 500 := by decide
example : deduccionAlquiler686 { baseImponible := euros 34000, importeAlquiler := euros 12000 } = 0 :=
  by decide
example :
    deduccionAlquiler686
      { baseImponible := euros 20000, importeAlquiler := euros 12000,
        mesesSinOtraViviendaCercana := 5 } = 0 := by decide
example : deduccionAlquiler686 { baseImponible := euros 30000, importeAlquiler := euros 6000 } =
    34973 := by decide

/-- [LIRPF 68.6] La base máxima se anula exactamente en la base imponible de 33.007,20 €: los dos
umbrales del precepto son coherentes entre sí. -/
theorem baseMaximaAlquiler686_enLimite : baseMaximaAlquiler686 limiteBaseImponibleAlquiler = 0 := by
  decide

/-- [LIRPF 68.6] La base máxima de la deducción nunca excede de 11.630 €. -/
theorem baseMaximaAlquiler686_le (baseImponible : Centimos) :
    baseMaximaAlquiler686 baseImponible ≤ baseMaximaAlquiler := by
  unfold baseMaximaAlquiler686
  split
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

/-- [LIRPF 68.6] Con base imponible igual o superior a 33.007,20 € no hay deducción. -/
theorem deduccionAlquiler686_sinBase (a : AlquilerVivienda)
    (h : limiteBaseImponibleAlquiler ≤ a.baseImponible) : deduccionAlquiler686 a = 0 := by
  have hn : ¬ a.baseImponible < limiteBaseImponibleAlquiler := Nat.not_lt.mpr h
  simp [deduccionAlquiler686, hn]

/-- [LIRPF 68.6] La deducción por alquiler no supera el 10 % de la base máxima de 11.630 €, es decir
1.163 € anuales. -/
theorem deduccionAlquiler686_le (a : AlquilerVivienda) :
    deduccionAlquiler686 a ≤ euros 1163 := by
  by_cases h : decide (a.baseImponible < limiteBaseImponibleAlquiler) && a.cumpleRequisito
  · simp only [deduccionAlquiler686, h, ite_true]
    exact Nat.le_trans
      (aplicarPB_monoBase 1000
        (Nat.le_trans (minCentimos_le_der _ _) (baseMaximaAlquiler686_le a.baseImponible)))
      (by decide : aplicarPB baseMaximaAlquiler 1000 ≤ euros 1163)
  · simp [deduccionAlquiler686, h]

/-! ## Art. 69. Límites de determinadas deducciones -/

/-- [LIRPF 69.1] Límite de la base de las deducciones de los apartados 3 y 5 del art. 68: el 10 % de
la base liquidable, para cada una de ellas. -/
def limiteBase69 (baseLiquidable : Centimos) : Centimos :=
  aplicarPB baseLiquidable 1000

/-- [LIRPF 68.3.a) con remisión a la Ley 49/2002, arts. 20 y 22] Límite de la base de los donativos
destinados a actividades prioritarias de mecenazgo: el 15 % de la base liquidable, cinco puntos más
que el límite general. -/
def limiteBase69Mecenazgo (baseLiquidable : Centimos) : Centimos :=
  aplicarPB baseLiquidable 1500

/-- [LIRPF 69.1] Base computable de una deducción de los apartados 3 y 5 del art. 68 tras aplicar el
límite del 10 % de la base liquidable. -/
def baseComputable69 (baseLiquidable baseDeduccion : Centimos) : Centimos :=
  minCentimos baseDeduccion (limiteBase69 baseLiquidable)

/-- [LIRPF 69.1] Base computable conjunta de las deducciones de los apartados 3 y 5 del art. 68 según
la lectura que adopte `Criterios.limiteBaseConjunto`. -/
def totalComputable69 (baseLiquidable base68_3 base68_5 : Centimos) (c : Criterios := {}) :
    Centimos :=
  if c.limiteBaseConjunto then minCentimos (base68_3 + base68_5) (limiteBase69 baseLiquidable)
  else
    minCentimos base68_3 (limiteBase69 baseLiquidable) +
      minCentimos base68_5 (limiteBase69 baseLiquidable)

/-- [LIRPF 69.2] Límite de la deducción del art. 68.2: se aplica sobre la cuota que resulte de minorar
la suma de las cuotas íntegras estatal y autonómica en las deducciones de los arts. 68.1 y 68.5. -/
def baseLimite69_2 (sumaCuotasIntegras nuevaEmpresa patrimonioHistorico : Centimos) : Centimos :=
  sumaCuotasIntegras - (nuevaEmpresa + patrimonioHistorico)

/-- [LIRPF 69.2 y DT18.3] La misma base cuando el contribuyente aplica además la deducción por
inversión en vivienda habitual del régimen transitorio, que minora la suma de cuotas íntegras a
efectos de este límite. -/
def baseLimite69_2ConVivienda (sumaCuotasIntegras nuevaEmpresa patrimonioHistorico vivienda : Centimos) :
    Centimos :=
  sumaCuotasIntegras - (nuevaEmpresa + patrimonioHistorico + vivienda)

example : limiteBase69 (euros 30000) = euros 3000 := by decide
example : limiteBase69Mecenazgo (euros 30000) = euros 4500 := by decide
example : baseComputable69 (euros 30000) (euros 4000) = euros 3000 := by decide
example : totalComputable69 (euros 30000) (euros 4000) (euros 4000) = euros 6000 := by decide
example :
    totalComputable69 (euros 30000) (euros 4000) (euros 4000) { limiteBaseConjunto := true } =
      euros 3000 := by decide
example : baseLimite69_2 (euros 10000) (euros 2000) (euros 1000) = euros 7000 := by decide
example : baseLimite69_2ConVivienda (euros 10000) (euros 2000) (euros 1000) (euros 904) =
    euros 6096 := by decide

/-- [LIRPF 69.1] La base computable de cada deducción no excede del 10 % de la base liquidable. -/
theorem baseComputable69_le (baseLiquidable baseDeduccion : Centimos) :
    baseComputable69 baseLiquidable baseDeduccion ≤ limiteBase69 baseLiquidable :=
  minCentimos_le_der _ _

/-- [LIRPF 69.1] En la lectura conjunta, el total de las bases de los apartados 3 y 5 del art. 68 no
excede del 10 % de la base liquidable; en la lectura separada puede llegar al doble, una vez por
cada deducción. -/
theorem totalComputable69_conjunto (baseLiquidable base68_3 base68_5 : Centimos) :
    totalComputable69 baseLiquidable base68_3 base68_5 { limiteBaseConjunto := true } ≤
      limiteBase69 baseLiquidable := by
  simp [totalComputable69, minCentimos_le_der]

/-- [LIRPF 69.1] El límite del 15 % para actividades prioritarias de mecenazgo es superior al 10 %
general, de modo que la misma base liquidable admite una base de donativos mayor. -/
theorem limiteBase69Mecenazgo_mayor (baseLiquidable : Centimos) :
    limiteBase69 baseLiquidable ≤ limiteBase69Mecenazgo baseLiquidable :=
  aplicarPB_mono baseLiquidable (by decide : 1000 ≤ 1500)

/-- [LIRPF 69.2] La base sobre la que se aplican los límites del art. 68.2 no excede la suma de las
cuotas íntegras estatal y autonómica. -/
theorem baseLimite69_2_le (suma nuevaEmpresa patrimonioHistorico : Centimos) :
    baseLimite69_2 suma nuevaEmpresa patrimonioHistorico ≤ suma :=
  Nat.sub_le _ _

/-- [LIRPF 69.2 y DT18.3] La deducción por vivienda habitual del régimen transitorio reduce también
la base del límite del art. 68.2: con 904 € de deducción, la base baja en esa misma cuantía. -/
theorem baseLimite69_2ConVivienda_le (suma a b v : Centimos) :
    baseLimite69_2ConVivienda suma a b v ≤ baseLimite69_2 suma a b := by
  unfold baseLimite69_2ConVivienda baseLimite69_2
  exact Nat.sub_le_sub_left (Nat.le_add_right (a + b) v) suma

/-! ## Art. 70. Comprobación de la situación patrimonial -/

/-- [LIRPF 70.1 y 70.2] Situación patrimonial del contribuyente al inicio y al final del período
impositivo, con la inversión realizada en empresas de nueva o reciente creación. -/
structure SituacionPatrimonial where
  /-- [LIRPF 70.1] Valor comprobado del patrimonio al comienzo del período. -/
  patrimonioInicial : Saldo := 0
  /-- [LIRPF 70.1] Valor comprobado del patrimonio al finalizar el período. -/
  patrimonioFinal : Saldo := 0
  /-- [LIRPF 70.2] Incrementos o disminuciones de valor experimentados durante el período por
  elementos patrimoniales que al final siguen formando parte del patrimonio del contribuyente. -/
  variacionNoComputable : Saldo := 0
  /-- [LIRPF 70.1] Cuantía de la inversión realizada en empresas de nueva o reciente creación. -/
  inversion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 70.1 y 70.2] Incremento comprobado del patrimonio computable: el patrimonio final, sin
las variaciones de valor de los elementos que siguen en el patrimonio, menos el inicial. -/
def incrementoComprobado (s : SituacionPatrimonial) : Saldo :=
  s.patrimonioFinal - s.variacionNoComputable - s.patrimonioInicial

/-- [LIRPF 70.1] La deducción del art. 68.1 exige que el incremento comprobado del patrimonio alcance
al menos la cuantía de la inversión realizada. -/
def cumpleSituacionPatrimonial (s : SituacionPatrimonial) : Bool :=
  decide ((s.inversion : Saldo) ≤ incrementoComprobado s)

example :
    cumpleSituacionPatrimonial
      { patrimonioInicial := 100000, patrimonioFinal := 110000, inversion := 10000 } = true :=
  by decide
example :
    cumpleSituacionPatrimonial
      { patrimonioInicial := 100000, patrimonioFinal := 110000, inversion := 10001 } = false :=
  by decide
example :
    cumpleSituacionPatrimonial
      { patrimonioInicial := 100000, patrimonioFinal := 110000, variacionNoComputable := 5000,
        inversion := 10000 } = false := by decide
example :
    cumpleSituacionPatrimonial
      { patrimonioInicial := 100000, patrimonioFinal := 110000, variacionNoComputable := 5000,
        inversion := 5000 } = true := by decide

/-- [LIRPF 70.2] Un incremento de valor de 5.000 € en elementos que siguen en el patrimonio reduce en
esa misma cuantía el incremento comprobado, y por tanto puede dejar sin efecto la deducción del
art. 68.1 aunque el patrimonio haya crecido. -/
theorem incrementoComprobado_variacion (patrimonioInicial patrimonioFinal variacion : Int) :
    incrementoComprobado ⟨patrimonioInicial, patrimonioFinal, variacion, 0⟩ =
      incrementoComprobado ⟨patrimonioInicial, patrimonioFinal, 0, 0⟩ - variacion := by
  show patrimonioFinal - variacion - patrimonioInicial =
    patrimonioFinal - 0 - patrimonioInicial - variacion
  omega

/-- [LIRPF 70.1] El requisito de situación patrimonial es exactamente que el incremento comprobado
alcance la inversión. -/
theorem cumpleSituacionPatrimonial_iff (s : SituacionPatrimonial) :
    cumpleSituacionPatrimonial s = true ↔ (s.inversion : Saldo) ≤ incrementoComprobado s := by
  simp [cumpleSituacionPatrimonial]

/-- [LIRPF 70.1] Si la inversión supera el incremento comprobado del patrimonio, la deducción del
art. 68.1 no procede aunque se hayan suscrito las acciones. -/
theorem situacionPatrimonial_noAlcanza (s : SituacionPatrimonial)
    (h : incrementoComprobado s < (s.inversion : Saldo)) :
    cumpleSituacionPatrimonial s = false := by
  have h' : ¬ (s.inversion : Saldo) ≤ incrementoComprobado s := Int.not_le.mpr h
  simpa [cumpleSituacionPatrimonial] using h'

/-! ## Art. 81. Deducción por maternidad -/

/-- [LIRPF 81.1] Importe mensual de la deducción por maternidad: 100 €. -/
def importeMensualMaternidad : Centimos := euros 100

/-- [LIRPF 81.1] Límite anual por cada hijo menor de tres años: 1.200 €. -/
def limiteAnualMaternidad : Centimos := euros 1200

/-- [LIRPF 81.2] Incremento máximo por gastos de custodia en guarderías o centros de educación
infantil autorizados: 1.000 € adicionales. -/
def incrementoMaximoGuarderia : Centimos := euros 1000

/-- [LIRPF 81.3] Incremento de la deducción correspondiente al mes en que se cumplen los 30 días de
cotización: 150 €. -/
def incrementoMesCotizacion : Centimos := euros 150

/-- [LIRPF 81.1] Período mínimo de cotización cuando el alta es posterior al nacimiento: 30 días. -/
def diasCotizacionMinimos : Nat := 30

/-- [LIRPF 81.1] Edad a la que el menor deja de dar derecho a la deducción: tres años (36 meses). -/
def mesesMenorTresAnios : Nat := 36

/-- [LIRPF 81.1] Meses del período impositivo susceptibles de deducción: doce. -/
def mesesPeriodoImpositivo : Nat := 12

/-- Datos de la deducción por maternidad. -/
structure Maternidad where
  /-- [LIRPF 81.1] El hijo menor de tres años da derecho al mínimo por descendientes del art. 58. -/
  derechoMinimoDescendientes : Bool := true
  /-- [LIRPF 81.1] Edad del menor en meses al inicio del período impositivo. -/
  mesesEdad : Nat := 0
  /-- [LIRPF 81.1] La deducción deriva de una adopción o de un acogimiento, preadoptivo o permanente,
  supuesto en que se practica con independencia de la edad del menor. -/
  derivadaDeAdopcion : Bool := false
  /-- [LIRPF 81.1] Meses transcurridos desde la inscripción en el Registro Civil o, cuando no sea
  necesaria, desde la resolución judicial o administrativa que la declare. -/
  mesesDesdeInscripcion : Nat := 0
  /-- [LIRPF 81.1] En el momento del nacimiento percibe prestaciones contributivas o asistenciales del
  sistema de protección del desempleo. -/
  prestacionDesempleoAlNacer : Bool := false
  /-- [LIRPF 81.1] Está dada de alta en el régimen correspondiente de la Seguridad Social o
  mutualidad. -/
  altaSeguridadSocial : Bool := true
  /-- [LIRPF 81.1] El alta es posterior al nacimiento del menor, supuesto en que se exigen 30 días
  cotizados según la lectura de `Criterios.treintaDiasSoloSiAltaPosterior`. -/
  altaPosteriorAlNacimiento : Bool := false
  /-- [LIRPF 81.1] Días cotizados en el régimen o mutualidad. -/
  diasCotizados : Nat := 30
  /-- [LIRPF 81.1, párrafo 3.º] La madre ha fallecido. -/
  fallecimientoMadre : Bool := false
  /-- [LIRPF 81.1, párrafo 3.º] La guarda y custodia del menor se atribuye de forma exclusiva al padre
  o, en su caso, a un tutor. -/
  guardaCustodiaExclusivaPadreOTutor : Bool := false
  /-- [LIRPF 81.1, párrafo 3.º] La deducción la practica el padre o el tutor en lugar de la madre. -/
  practicaPadreOTutor : Bool := false
  /-- [LIRPF 81.3] Meses del período impositivo con derecho al mínimo por descendientes por ese menor. -/
  mesesConDerecho : Nat := 12
  /-- [LIRPF 81.3] Meses, de entre los anteriores, en que alguno de los progenitores percibe por ese
  descendiente el complemento de ayuda para la infancia de la Ley 19/2021. El complemento excluye la
  deducción solo respecto de esos meses: «siempre que durante dichos meses no se perciba». -/
  mesesComplementoInfancia : Nat := 0
  /-- [LIRPF 81.1, párrafo 3.º] Meses de la deducción ya practicados por la madre, que el padre o el
  tutor no pueden volver a practicar porque solo les corresponde «la deducción pendiente». -/
  mesesYaPracticadosPorLaMadre : Nat := 0
  /-- [LIRPF 81.2] Meses con gastos de custodia del menor en guardería o centro de educación infantil
  autorizados. En el período en que el menor cumple tres años alcanza a los gastos posteriores hasta
  el mes anterior al comienzo del segundo ciclo de educación infantil. -/
  mesesCustodia : Nat := 0
  /-- [LIRPF 81.2] Gastos de custodia efectivos no subvencionados satisfechos en el período. -/
  gastoEfectivoCustodia : Centimos := 0
  /-- [LIRPF 81.4] Se solicita el abono anticipado del importe de la deducción. -/
  abonoAnticipado : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 81.1, párrafo 3.º] El padre o el tutor solo practican la deducción cuando ha fallecido la
madre o cuando la guarda y custodia se le ha atribuido de forma exclusiva. -/
def Maternidad.titularidadValida (m : Maternidad) : Bool :=
  !m.practicaPadreOTutor || m.fallecimientoMadre || m.guardaCustodiaExclusivaPadreOTutor

/-- [LIRPF 81.1 y 81.3] Requisitos subjetivos: menor de tres años con derecho al mínimo por
descendientes —o, en adopción y acogimiento, dentro de los tres años siguientes a la inscripción—,
prestación de desempleo al nacer o alta en la Seguridad Social —con 30 días cotizados si el alta es
posterior, según la lectura de `Criterios.treintaDiasSoloSiAltaPosterior`— y titularidad de la
deducción por la madre o, en los supuestos del párrafo 3.º del apartado 1, por el padre o el tutor.
El complemento de ayuda para la infancia no se exige aquí porque el apartado 3 lo computa mes a mes
(`Maternidad.mesesComputables`). -/
def Maternidad.cumpleRequisitos (m : Maternidad) (c : Criterios := {}) : Bool :=
  m.derechoMinimoDescendientes &&
    (decide (m.mesesEdad < mesesMenorTresAnios) ||
      (m.derivadaDeAdopcion && decide (m.mesesDesdeInscripcion < mesesMenorTresAnios))) &&
    (m.prestacionDesempleoAlNacer ||
      (m.altaSeguridadSocial &&
        ((c.treintaDiasSoloSiAltaPosterior && !m.altaPosteriorAlNacimiento) ||
          decide (diasCotizacionMinimos ≤ m.diasCotizados)))) &&
    m.titularidadValida

/-- [LIRPF 81.3] Meses del período impositivo con derecho a la deducción: los que tienen derecho al
mínimo por descendientes por ese menor y en los que no se percibe el complemento de ayuda para la
infancia, sin pasar de doce. En el supuesto del párrafo 3.º del apartado 1 se descuentan además los
meses ya practicados por la madre, porque al padre o al tutor solo le corresponde «la deducción
pendiente». -/
def Maternidad.mesesComputables (m : Maternidad) : Nat :=
  if m.practicaPadreOTutor then
    minCentimos (m.mesesConDerecho - m.mesesComplementoInfancia) mesesPeriodoImpositivo -
      m.mesesYaPracticadosPorLaMadre
  else minCentimos (m.mesesConDerecho - m.mesesComplementoInfancia) mesesPeriodoImpositivo

/-- [LIRPF 81.3] Los meses computables nunca exceden de los doce del período impositivo. -/
theorem Maternidad.mesesComputables_le (m : Maternidad) :
    m.mesesComputables ≤ mesesPeriodoImpositivo := by
  unfold Maternidad.mesesComputables
  split
  · exact Nat.le_trans (Nat.sub_le _ _) (minCentimos_le_der _ _)
  · exact minCentimos_le_der _ _

/-- [LIRPF 81.1 y 81.3] Deducción por maternidad: 100 € por cada mes con derecho, hasta 1.200 € al
año. -/
def deduccionMaternidad (m : Maternidad) (c : Criterios := {}) : Centimos :=
  if m.cumpleRequisitos c then importeMensualMaternidad * m.mesesComputables else 0

/-- [LIRPF 81.2 y 81.3] Incremento por gastos de custodia: proporcional a los meses con gasto, con el
límite del gasto efectivo no subvencionado y el máximo de 1.000 € anuales. -/
def incrementoGuarderia (m : Maternidad) (c : Criterios := {}) : Centimos :=
  if m.cumpleRequisitos c then
    minCentimos
      (incrementoMaximoGuarderia * minCentimos m.mesesCustodia mesesPeriodoImpositivo /
        mesesPeriodoImpositivo)
      m.gastoEfectivoCustodia
  else 0

/-- [LIRPF 81.3] Incremento de 150 € en el mes en que se cumplen los 30 días de cotización, cuando el
alta en la Seguridad Social es posterior al nacimiento. -/
def incrementoCotizacion (m : Maternidad) (c : Criterios := {}) : Centimos :=
  if m.cumpleRequisitos c && m.altaPosteriorAlNacimiento &&
      decide (diasCotizacionMinimos ≤ m.diasCotizados) then
    incrementoMesCotizacion
  else 0

/-- [LIRPF 81.1 a 81.3] Importe total de la deducción por maternidad: la cuantía mensual, el
incremento por gastos de custodia y el incremento del mes de cotización. -/
def deduccionMaternidadTotal (m : Maternidad) (c : Criterios := {}) : Centimos :=
  deduccionMaternidad m c + incrementoGuarderia m c + incrementoCotizacion m c

/-- [LIRPF 81.4] Con abono anticipado no se minora la cuota diferencial del impuesto. -/
def Maternidad.minoraCuotaDiferencial (m : Maternidad) : Bool :=
  !m.abonoAnticipado

example : deduccionMaternidad {} = euros 1200 := by decide
example : deduccionMaternidad { mesesConDerecho := 6 } = euros 600 := by decide
example : deduccionMaternidad { mesesEdad := 40 } = 0 := by decide
example :
    deduccionMaternidad
      { mesesEdad := 40, derivadaDeAdopcion := true, mesesDesdeInscripcion := 10 } = euros 1200 :=
  by decide
example :
    deduccionMaternidad
      { mesesEdad := 40, derivadaDeAdopcion := true, mesesDesdeInscripcion := 40 } = 0 := by decide
example : deduccionMaternidad { derechoMinimoDescendientes := false } = 0 := by decide
example : deduccionMaternidad { altaSeguridadSocial := false } = 0 := by decide
example : deduccionMaternidad { altaSeguridadSocial := false, prestacionDesempleoAlNacer := true } =
    euros 1200 := by decide
example :
    deduccionMaternidad
      { altaPosteriorAlNacimiento := true, diasCotizados := 29 } = 0 := by decide
example :
    deduccionMaternidad
      { altaPosteriorAlNacimiento := true, diasCotizados := 30 } = euros 1200 := by decide
example : deduccionMaternidad { mesesComplementoInfancia := 12 } = 0 := by decide
example : deduccionMaternidad { mesesComplementoInfancia := 3 } = euros 900 := by decide
example : deduccionMaternidad { mesesConDerecho := 6, mesesComplementoInfancia := 2 } = euros 400 :=
  by decide
example : deduccionMaternidad { practicaPadreOTutor := true } = 0 := by decide
example :
    deduccionMaternidad { practicaPadreOTutor := true, fallecimientoMadre := true } = euros 1200 :=
  by decide
example :
    deduccionMaternidad
      { practicaPadreOTutor := true, guardaCustodiaExclusivaPadreOTutor := true } = euros 1200 :=
  by decide
example :
    deduccionMaternidad
      { practicaPadreOTutor := true, fallecimientoMadre := true,
        mesesYaPracticadosPorLaMadre := 3 } = euros 900 := by decide
example :
    deduccionMaternidad
      { altaPosteriorAlNacimiento := false, diasCotizados := 20 } = euros 1200 := by decide
example :
    deduccionMaternidad
      { altaPosteriorAlNacimiento := false, diasCotizados := 20,
        prestacionDesempleoAlNacer := false } { treintaDiasSoloSiAltaPosterior := false } =
      0 := by decide
example : incrementoGuarderia { gastoEfectivoCustodia := euros 1000, mesesCustodia := 12 } = euros 1000 := by decide
example :
    incrementoGuarderia { gastoEfectivoCustodia := euros 1500, mesesCustodia := 12 } = euros 1000 := by decide
example : incrementoGuarderia { gastoEfectivoCustodia := euros 800, mesesCustodia := 12 } = euros 800 := by decide
example :
    incrementoGuarderia
      { gastoEfectivoCustodia := euros 900, mesesCustodia := 6 } = euros 500 := by decide
example : deduccionMaternidadTotal { gastoEfectivoCustodia := euros 1000, mesesCustodia := 12 } = euros 2200 := by decide
example :
    deduccionMaternidadTotal
      { altaPosteriorAlNacimiento := true, diasCotizados := 30 } = euros 1350 := by decide
example : Maternidad.minoraCuotaDiferencial { abonoAnticipado := true } = false := by decide
example : Maternidad.minoraCuotaDiferencial {} = true := by decide

/-- [LIRPF 81.1] La deducción por maternidad no supera los 1.200 € anuales por cada hijo menor de tres
años: 100 € por mes, con el período impositivo limitado a doce meses. -/
theorem deduccionMaternidad_le (m : Maternidad) :
    deduccionMaternidad m ≤ limiteAnualMaternidad := by
  by_cases h : m.cumpleRequisitos
  · simp only [deduccionMaternidad, h, ite_true]
    calc importeMensualMaternidad * m.mesesComputables
        ≤ importeMensualMaternidad * mesesPeriodoImpositivo :=
          Nat.mul_le_mul_left _ m.mesesComputables_le
      _ = limiteAnualMaternidad := by decide
  · simp [deduccionMaternidad, h]

/-- [LIRPF 81.2 y 81.3] El incremento por gastos de custodia no supera 1.000 € ni el gasto efectivo
satisfecho. -/
theorem incrementoGuarderia_le (m : Maternidad) :
    incrementoGuarderia m ≤ incrementoMaximoGuarderia := by
  by_cases h : m.cumpleRequisitos
  · simp only [incrementoGuarderia, h, ite_true]
    refine Nat.le_trans (minCentimos_le_izq _ _) ?_
    calc incrementoMaximoGuarderia * minCentimos m.mesesCustodia mesesPeriodoImpositivo /
          mesesPeriodoImpositivo
        ≤ incrementoMaximoGuarderia * mesesPeriodoImpositivo / mesesPeriodoImpositivo :=
          Nat.div_le_div_right (Nat.mul_le_mul_left _ (minCentimos_le_der _ _))
      _ = incrementoMaximoGuarderia := by decide
  · simp [incrementoGuarderia, h]

/-- [LIRPF 81.3] El incremento del mes de cotización es cero o 150 €. -/
theorem incrementoCotizacion_le (m : Maternidad) :
    incrementoCotizacion m ≤ incrementoMesCotizacion := by
  by_cases h : m.cumpleRequisitos && m.altaPosteriorAlNacimiento &&
      decide (diasCotizacionMinimos ≤ m.diasCotizados)
  · simp [incrementoCotizacion, h]
  · simp [incrementoCotizacion, h]

/-- [LIRPF 81.4] Con abono anticipado la deducción no minora la cuota diferencial. -/
theorem maternidad_abonoAnticipado (m : Maternidad) (h : m.abonoAnticipado = true) :
    m.minoraCuotaDiferencial = false := by
  simp [Maternidad.minoraCuotaDiferencial, h]

/-- [LIRPF 81.1] El menor deja de dar derecho a la deducción al cumplir tres años: con 36 meses de
edad ya no procede, salvo en adopción o acogimiento dentro de los tres años siguientes a la
inscripción. -/
theorem maternidad_tresAnios (m : Maternidad) (h : m.mesesEdad = 36)
    (ha : m.derivadaDeAdopcion = false) : m.cumpleRequisitos = false := by
  simp [Maternidad.cumpleRequisitos, mesesMenorTresAnios, h, ha]

/-- [LIRPF 81.3] La exclusión del complemento de ayuda para la infancia opera mes a mes: si se percibe
en todos los meses con derecho al mínimo por descendientes, la deducción es cero. -/
theorem maternidad_complementoTodosLosMeses (m : Maternidad)
    (h : m.mesesConDerecho ≤ m.mesesComplementoInfancia) : deduccionMaternidad m = 0 := by
  have h0 : minCentimos (m.mesesConDerecho - m.mesesComplementoInfancia) mesesPeriodoImpositivo =
      0 := by
    rw [Nat.sub_eq_zero_of_le h, minCentimos_izq 0 mesesPeriodoImpositivo (Nat.zero_le _)]
  have hm : m.mesesComputables = 0 := by
    unfold Maternidad.mesesComputables
    rw [h0]
    split
    · exact Nat.zero_sub _
    · rfl
  by_cases hc : m.cumpleRequisitos
  · simp [deduccionMaternidad, hc, hm]
  · simp [deduccionMaternidad, hc]

/-- [LIRPF 81.1, párrafo 3.º] El padre o el tutor no pueden practicar la deducción si la madre no ha
fallecido y la guarda y custodia no se le ha atribuido de forma exclusiva. -/
theorem maternidad_padreOTutor_sinSupuesto (m : Maternidad) (hp : m.practicaPadreOTutor = true)
    (hf : m.fallecimientoMadre = false) (hg : m.guardaCustodiaExclusivaPadreOTutor = false) :
    deduccionMaternidad m = 0 := by
  have ht : m.titularidadValida = false := by
    simp [Maternidad.titularidadValida, hp, hf, hg]
  have hc : m.cumpleRequisitos = false := by
    simp [Maternidad.cumpleRequisitos, ht]
  simp [deduccionMaternidad, hc]

/-- [LIRPF 81.1] Si el alta es coetánea al nacimiento y no media prestación por desempleo, la lectura
alternativa de «en este último caso» exige los 30 días cotizados y deja sin derecho a la deducción. -/
theorem maternidad_criterioTreintaDias (m : Maternidad) (h : m.altaPosteriorAlNacimiento = false)
    (hp : m.prestacionDesempleoAlNacer = false) (hd : m.diasCotizados < diasCotizacionMinimos) :
    m.cumpleRequisitos { treintaDiasSoloSiAltaPosterior := false } = false := by
  have hd' : decide (diasCotizacionMinimos ≤ m.diasCotizados) = false := by
    rw [decide_eq_false_iff_not]
    exact Nat.not_le.mpr hd
  simp [Maternidad.cumpleRequisitos, h, hp, hd']

/-! ## Art. 81 bis. Familia numerosa y personas con discapacidad a cargo -/

/-- [LIRPF 81bis.1.a) y b)] Importe anual por cada descendiente o ascendiente con discapacidad:
1.200 €. -/
def importeAnualDiscapacidadCargo : Centimos := euros 1200

/-- [LIRPF 81bis.1.c)] Importe anual por familia numerosa o por ascendiente separado legalmente con
dos hijos: 1.200 €. -/
def importeAnualFamiliaNumerosa : Centimos := euros 1200

/-- [LIRPF 81bis.1.c)] Incremento por cada hijo que exceda del número mínimo exigido para la
categoría: 600 € anuales. -/
def importeHijoExcedente : Centimos := euros 600

/-- [LIRPF 81bis.1.d)] Límite de rentas anuales del cónyuge con discapacidad, excluidas las exentas:
8.000 €. -/
def limiteRentasConyuge : Centimos := euros 8000

/-- Datos de las deducciones por familia numerosa o personas con discapacidad a cargo. -/
structure AyudasFamilia where
  /-- [LIRPF 81bis.1] Realiza una actividad por cuenta propia o ajena con alta en la Seguridad Social o
  mutualidad, o percibe prestaciones o pensiones en los términos del segundo párrafo del apartado 1. -/
  altaOPrestacionProtegida : Bool := true
  /-- [LIRPF 81bis.1.a)] Descendientes con discapacidad con derecho al mínimo por descendientes. -/
  descendientesConDiscapacidad : Nat := 0
  /-- [LIRPF 81bis.1.b)] Ascendientes con discapacidad con derecho al mínimo por ascendientes. -/
  ascendientesConDiscapacidad : Nat := 0
  /-- [LIRPF 81bis.1.c)] Forma parte de una familia numerosa conforme a la Ley 40/2003, como
  ascendiente o como hermano huérfano de padre y madre. -/
  familiaNumerosa : Bool := false
  /-- [LIRPF 81bis.1.c)] Es un ascendiente separado legalmente, o sin vínculo matrimonial, con dos
  hijos, supuesto que da derecho a la deducción aunque no forme parte de una familia numerosa. -/
  ascendienteSeparadoConDosHijos : Bool := false
  /-- [LIRPF 81bis.1.c)] Esos dos hijos no tienen derecho a percibir anualidades por alimentos. -/
  hijosSinDerechoAAnualidades : Bool := true
  /-- [LIRPF 81bis.1.c)] Tiene derecho a la totalidad del mínimo por descendientes del art. 58 respecto
  de esos dos hijos. -/
  derechoTotalMinimoDescendientes58 : Bool := true
  /-- [LIRPF 81bis.1.c)] Familia numerosa de categoría especial. -/
  categoriaEspecial : Bool := false
  /-- [LIRPF 81bis.1.c)] Hijos que forman parte de la familia numerosa. -/
  hijosFamiliaNumerosa : Nat := 0
  /-- [LIRPF 81bis.1.c)] Número mínimo de hijos exigido para la categoría que corresponda. -/
  minimoHijosCategoria : Nat := 0
  /-- [LIRPF 81bis.1.d)] Cónyuge no separado legalmente con discapacidad. -/
  conyugeConDiscapacidad : Bool := false
  /-- [LIRPF 81bis.1.d)] Rentas anuales del cónyuge, excluidas las exentas. -/
  rentasConyuge : Centimos := 0
  /-- [LIRPF 81bis.1.d)] El cónyuge genera el derecho a las deducciones de las letras a) y b). -/
  conyugeGeneraDeduccionAyB : Bool := false
  /-- [LIRPF 81bis.2] Meses en que se cumplen de forma simultánea los requisitos del apartado 1. -/
  mesesSimultaneos : Nat := 12
  /-- [LIRPF 81bis.2] Cotizaciones y cuotas totales a la Seguridad Social y mutualidades devengadas en
  el período, por sus importes íntegros y sin las bonificaciones. -/
  cotizacionesSeguridadSocial : Centimos := 0
  /-- [LIRPF 81bis.2] El contribuyente percibe prestaciones contributivas o asistenciales del sistema
  de protección del desempleo, pensiones públicas o prestaciones análogas de las mutualidades de
  previsión social: es el contribuyente del segundo párrafo del apartado 1, a quien el apartado 2 no
  somete al límite de cotizaciones, que solo rige «en el caso de los contribuyentes a que se refiere
  el primer párrafo del apartado 1». -/
  exentoLimiteCotizaciones : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 81bis.1.c)] Supuestos subjetivos de la deducción de la letra c): formar parte de una familia
numerosa, o ser ascendiente separado legalmente —o sin vínculo matrimonial— con dos hijos sin derecho
a anualidades por alimentos y con derecho a la totalidad del mínimo del art. 58. -/
def AyudasFamilia.supuestoLetraC (a : AyudasFamilia) : Bool :=
  a.familiaNumerosa ||
    (a.ascendienteSeparadoConDosHijos && a.hijosSinDerechoAAnualidades &&
      a.derechoTotalMinimoDescendientes58)

/-- [LIRPF 81bis.2] Límite de cotizaciones aplicable al importe de cada deducción: solo alcanza a los
contribuyentes del primer párrafo del apartado 1; los del segundo párrafo están exentos de él. -/
def AyudasFamilia.conLimiteCotizaciones (a : AyudasFamilia) (importe : Centimos) : Centimos :=
  if a.exentoLimiteCotizaciones then importe else minCentimos importe a.cotizacionesSeguridadSocial

/-- [LIRPF 81bis.2] Meses computables: los de requisitos simultáneos, sin pasar de doce. -/
def AyudasFamilia.mesesComputables (a : AyudasFamilia) : Nat :=
  minCentimos a.mesesSimultaneos mesesPeriodoImpositivo

/-- [LIRPF 81bis.2] Importe de cada deducción del apartado 1 proporcional al número de meses en que se
cumplen de forma simultánea los requisitos. -/
def importeProporcional81bis (importe : Centimos) (a : AyudasFamilia) : Centimos :=
  importe * a.mesesComputables / mesesPeriodoImpositivo

/-- [LIRPF 81bis.2] La proporción por meses nunca hace crecer la deducción por encima de su importe
anual. -/
theorem importeProporcional81bis_le (importe : Centimos) (a : AyudasFamilia) :
    importeProporcional81bis importe a ≤ importe := by
  unfold importeProporcional81bis
  calc importe * a.mesesComputables / mesesPeriodoImpositivo
      ≤ importe * mesesPeriodoImpositivo / mesesPeriodoImpositivo :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ (minCentimos_le_der _ _))
    _ = importe := Nat.mul_div_cancel importe (by decide : 0 < mesesPeriodoImpositivo)

/-- [LIRPF 81bis.1.a) y b), con el límite del 81bis.2] Descendientes y ascendientes con discapacidad:
1.200 € anuales por cada uno, con el límite de cotizaciones aplicado de forma independiente respecto
de cada uno de ellos y sin alcanzar a los contribuyentes del segundo párrafo del apartado 1. -/
def deduccionDiscapacidadCargo (a : AyudasFamilia) : Centimos :=
  (a.descendientesConDiscapacidad + a.ascendientesConDiscapacidad) *
    a.conLimiteCotizaciones (importeProporcional81bis importeAnualDiscapacidadCargo a)

/-- [LIRPF 81bis.1.c)] Importe base por familia numerosa o por ascendiente separado legalmente con dos
hijos, sin los incrementos: 1.200 €. -/
def importeFamiliaNumerosa (a : AyudasFamilia) : Centimos :=
  if a.supuestoLetraC then importeAnualFamiliaNumerosa else 0

/-- [LIRPF 81bis.1.c) y 81bis.2] Deducción por familia numerosa sujeta al límite de cotizaciones, sin
computar los incrementos, salvo para los contribuyentes exentos de ese límite. -/
def deduccionFamiliaNumerosa (a : AyudasFamilia) : Centimos :=
  if a.supuestoLetraC then
    a.conLimiteCotizaciones (importeProporcional81bis importeAnualFamiliaNumerosa a)
  else 0

/-- [LIRPF 81bis.1.c)] Incrementos de la familia numerosa: el 100 % en la categoría especial y 600 €
por cada hijo que exceda del mínimo de la categoría. -/
def incrementosFamiliaNumerosa (a : AyudasFamilia) : Centimos :=
  if a.familiaNumerosa then
    (if a.categoriaEspecial then importeAnualFamiliaNumerosa else 0) +
      importeHijoExcedente * (a.hijosFamiliaNumerosa - a.minimoHijosCategoria)
  else 0

/-- [LIRPF 81bis.1.d)] Requisito del cónyuge con discapacidad: rentas anuales no superiores a 8.000 €
y que no genere el derecho a las deducciones de las letras a) y b). -/
def AyudasFamilia.conyugeComputa (a : AyudasFamilia) : Bool :=
  a.conyugeConDiscapacidad && !a.conyugeGeneraDeduccionAyB &&
    decide (a.rentasConyuge ≤ limiteRentasConyuge)

/-- [LIRPF 81bis.1.d) y 81bis.2] Deducción por el cónyuge no separado legalmente con discapacidad sujeta
al límite de cotizaciones, salvo para los contribuyentes exentos de él: 1.200 € anuales. -/
def deduccionConyuge (a : AyudasFamilia) : Centimos :=
  if a.conyugeComputa then
    a.conLimiteCotizaciones (importeProporcional81bis importeAnualDiscapacidadCargo a)
  else 0

/-- [LIRPF 81bis.2, segundo inciso] Los incrementos de la familia numerosa no se tienen en cuenta a
efectos del límite de cotizaciones, pero sí se prorratean por meses. -/
def incrementosFueraDelLimite (a : AyudasFamilia) : Centimos :=
  incrementosFamiliaNumerosa a * a.mesesComputables / mesesPeriodoImpositivo

/-- [LIRPF 81bis.1 y 81bis.2] Importe de las deducciones por familia numerosa o personas con
discapacidad a cargo: cada concepto con su propio límite de cotizaciones y, además, los incrementos de
la familia numerosa, que la ley excluye de ese límite. -/
def deduccion81bis (a : AyudasFamilia) : Centimos :=
  if a.altaOPrestacionProtegida then
    deduccionDiscapacidadCargo a + deduccionFamiliaNumerosa a + deduccionConyuge a +
      incrementosFueraDelLimite a
  else 0

/-- [LIRPF 81bis.3] Con abono anticipado no se minora la cuota diferencial del impuesto. -/
def abonoAnticipado81bis (solicitado : Bool) (importe : Centimos) : Centimos :=
  if solicitado then 0 else importe

/-- [LIRPF 81bis.4] Prorrateo por partes iguales entre los contribuyentes que tengan derecho a la
deducción respecto del mismo descendiente, ascendiente o familia numerosa. -/
def prorrateo81bis (importe : Centimos) (contribuyentes : Nat) : Centimos :=
  if contribuyentes = 0 then importe else importe / contribuyentes

example :
    deduccionDiscapacidadCargo
      { descendientesConDiscapacidad := 2, cotizacionesSeguridadSocial := euros 5000 } =
      euros 2400 := by decide
example :
    deduccionDiscapacidadCargo
      { descendientesConDiscapacidad := 2, cotizacionesSeguridadSocial := euros 1000 } =
      euros 2000 := by decide
example : importeFamiliaNumerosa { familiaNumerosa := true } = euros 1200 := by decide
example :
    importeFamiliaNumerosa { ascendienteSeparadoConDosHijos := true } = euros 1200 := by decide
example :
    importeFamiliaNumerosa
      { ascendienteSeparadoConDosHijos := true, hijosSinDerechoAAnualidades := false } = 0 :=
  by decide
example :
    importeFamiliaNumerosa
      { ascendienteSeparadoConDosHijos := true, derechoTotalMinimoDescendientes58 := false } = 0 :=
  by decide
example : importeFamiliaNumerosa {} = 0 := by decide
example : incrementosFamiliaNumerosa { familiaNumerosa := true, categoriaEspecial := true } =
    euros 1200 := by decide
example :
    incrementosFamiliaNumerosa
      { familiaNumerosa := true, hijosFamiliaNumerosa := 4, minimoHijosCategoria := 3 } =
      euros 600 := by decide
example :
    incrementosFamiliaNumerosa
      { familiaNumerosa := true, hijosFamiliaNumerosa := 2, minimoHijosCategoria := 2 } = 0 :=
  by decide
example : deduccionConyuge { conyugeConDiscapacidad := true } = 0 := by decide
example :
    deduccionConyuge { conyugeConDiscapacidad := true, cotizacionesSeguridadSocial := euros 5000 } =
      euros 1200 := by decide
example :
    deduccionConyuge
      { conyugeConDiscapacidad := true, cotizacionesSeguridadSocial := euros 5000,
        rentasConyuge := euros 8000 } = euros 1200 := by decide
example :
    deduccionConyuge
      { conyugeConDiscapacidad := true, cotizacionesSeguridadSocial := euros 5000,
        rentasConyuge := euros 8001 } = 0 := by decide
example :
    deduccionConyuge
      { conyugeConDiscapacidad := true, cotizacionesSeguridadSocial := euros 5000,
        conyugeGeneraDeduccionAyB := true } = 0 := by decide
example :
    deduccion81bis { familiaNumerosa := true, cotizacionesSeguridadSocial := euros 5000 } =
      euros 1200 := by decide
example :
    deduccion81bis
      { familiaNumerosa := true, categoriaEspecial := true,
        cotizacionesSeguridadSocial := euros 5000 } = euros 2400 := by decide
example :
    deduccion81bis
      { familiaNumerosa := true, hijosFamiliaNumerosa := 4, minimoHijosCategoria := 3,
        cotizacionesSeguridadSocial := euros 5000 } = euros 1800 := by decide
/-- [LIRPF 81bis.2] Un pensionista del segundo párrafo del apartado 1 con familia numerosa cobra los
1.200 € íntegros aunque sus cotizaciones sean cero: el límite no le alcanza. -/
example :
    deduccion81bis
      { familiaNumerosa := true, exentoLimiteCotizaciones := true } = euros 1200 := by decide
example :
    deduccion81bis
      { familiaNumerosa := true, exentoLimiteCotizaciones := true,
        cotizacionesSeguridadSocial := euros 300 } = euros 1200 := by decide
example :
    deduccion81bis
      { descendientesConDiscapacidad := 1, exentoLimiteCotizaciones := true } = euros 1200 :=
  by decide
example :
    deduccion81bis
      { familiaNumerosa := true, categoriaEspecial := true, exentoLimiteCotizaciones := true } =
      euros 2400 := by decide
/-- [LIRPF 81bis.2] Sin la exención, las mismas cotizaciones nulas dejan la deducción en cero: el
límite de cotizaciones sí alcanza al contribuyente del primer párrafo del apartado 1. -/
example : deduccion81bis { familiaNumerosa := true } = 0 := by decide
example :
    deduccion81bis { ascendienteSeparadoConDosHijos := true } = 0 := by decide
example :
    deduccion81bis
      { ascendienteSeparadoConDosHijos := true, cotizacionesSeguridadSocial := euros 5000 } =
      euros 1200 := by decide
example :
    deduccion81bis { descendientesConDiscapacidad := 1, cotizacionesSeguridadSocial := euros 500 } =
      euros 500 := by decide
example :
    deduccion81bis
      { descendientesConDiscapacidad := 1, mesesSimultaneos := 6,
        cotizacionesSeguridadSocial := euros 5000 } = euros 600 := by decide
example :
    deduccion81bis { familiaNumerosa := true, altaOPrestacionProtegida := false } = 0 := by decide
example : abonoAnticipado81bis true (euros 1200) = 0 := by decide
example : abonoAnticipado81bis false (euros 1200) = euros 1200 := by decide
example : prorrateo81bis (euros 1200) 2 = euros 600 := by decide
example : prorrateo81bis (euros 1200) 3 = euros 400 := by decide

/-- [LIRPF 81bis.2] El límite se aplica de forma independiente respecto de cada descendiente o
ascendiente con discapacidad: con dos personas y 1.000 € de cotizaciones, cada una se deduce hasta
1.000 € y no 1.000 € entre las dos. -/
theorem deduccionDiscapacidadCargo_independiente (a : AyudasFamilia) :
    deduccionDiscapacidadCargo a =
      a.descendientesConDiscapacidad *
          a.conLimiteCotizaciones (importeProporcional81bis importeAnualDiscapacidadCargo a) +
        a.ascendientesConDiscapacidad *
          a.conLimiteCotizaciones (importeProporcional81bis importeAnualDiscapacidadCargo a) := by
  unfold deduccionDiscapacidadCargo
  rw [Nat.add_mul]

/-- [LIRPF 81bis.1.a) y b)] La deducción por descendientes y ascendientes con discapacidad no supera
1.200 € por cada persona. -/
theorem deduccionDiscapacidadCargo_le (a : AyudasFamilia) :
    deduccionDiscapacidadCargo a ≤
      (a.descendientesConDiscapacidad + a.ascendientesConDiscapacidad) *
        importeAnualDiscapacidadCargo := by
  refine Nat.mul_le_mul_left _ (Nat.le_trans ?_ (importeProporcional81bis_le _ a))
  unfold AyudasFamilia.conLimiteCotizaciones
  split
  · exact Nat.le_refl _
  · exact minCentimos_le_izq _ _

/-- [LIRPF 81bis.2] Para el contribuyente del primer párrafo del apartado 1, la deducción por familia
numerosa computable al límite nunca supera las cotizaciones y cuotas totales devengadas. -/
theorem deduccionFamiliaNumerosa_le_cotizaciones (a : AyudasFamilia)
    (he : a.exentoLimiteCotizaciones = false) :
    deduccionFamiliaNumerosa a ≤ a.cotizacionesSeguridadSocial := by
  unfold deduccionFamiliaNumerosa AyudasFamilia.conLimiteCotizaciones
  simp only [he, Bool.false_eq_true, ite_false]
  split
  · exact minCentimos_le_der _ _
  · exact Nat.zero_le _

/-- [LIRPF 81bis.2] El incremento del 100 % de la categoría especial y el de 600 € por hijo excedente
no se tienen en cuenta a efectos del límite de cotizaciones: con cotizaciones nulas, la deducción es
exactamente el incremento. -/
theorem incrementosFamiliaNumerosa_fueraDelLimite (a : AyudasFamilia)
    (ha : a.altaOPrestacionProtegida = true) (he : a.exentoLimiteCotizaciones = false)
    (h : a.cotizacionesSeguridadSocial = 0) :
    deduccion81bis a =
      incrementosFamiliaNumerosa a * a.mesesComputables / mesesPeriodoImpositivo := by
  unfold deduccion81bis deduccionDiscapacidadCargo deduccionFamiliaNumerosa deduccionConyuge
    incrementosFueraDelLimite AyudasFamilia.conLimiteCotizaciones
  rw [ite_eq_left ha, he, h]
  simp [minCentimos_cero, importeProporcional81bis]

/-- [LIRPF 81bis.1.c)] La familia numerosa de categoría especial duplica el importe base: 2.400 €. -/
theorem familiaNumerosa_especial_duplica (a : AyudasFamilia) (h : a.familiaNumerosa = true)
    (he : a.categoriaEspecial = true) (hh : a.hijosFamiliaNumerosa = a.minimoHijosCategoria) :
    importeFamiliaNumerosa a + incrementosFamiliaNumerosa a = euros 2400 := by
  have hsub : a.hijosFamiliaNumerosa - a.minimoHijosCategoria = 0 := by omega
  have hs : a.supuestoLetraC = true := by simp [AyudasFamilia.supuestoLetraC, h]
  unfold importeFamiliaNumerosa incrementosFamiliaNumerosa
  rw [ite_eq_left hs, ite_eq_left h, ite_eq_left he, hsub]
  decide

/-- [LIRPF 81bis.1] Sin alta ni prestación protegida no hay deducción. -/
theorem deduccion81bis_sinAlta (a : AyudasFamilia) (h : a.altaOPrestacionProtegida = false) :
    deduccion81bis a = 0 := by
  simp [deduccion81bis, h]

/-- [LIRPF 81bis.3] El abono anticipado no minora la cuota diferencial: su importe es cero. -/
theorem abonoAnticipado81bis_noMinora (importe : Centimos) :
    abonoAnticipado81bis true importe = 0 := by
  simp [abonoAnticipado81bis]

/-! ## DA 48.ª. Unidades familiares con residentes en otros Estados miembros -/

/-- Datos de la deducción de la DA 48.ª para una unidad familiar con contribuyentes del IRPF y
residentes en otro Estado miembro del EEE. -/
structure UnidadFamiliarMixta where
  /-- [LIRPF DA48.1.1.º] Cuotas íntegras estatal y autonómica de los miembros contribuyentes por este
  impuesto, minoradas en las deducciones de los arts. 67 y 77. -/
  cuotasContribuyentesIRPF : Centimos := 0
  /-- [LIRPF DA48.1.1.º] Cuotas del Impuesto sobre la Renta de no Residentes de los demás miembros de
  la unidad familiar por rentas obtenidas en territorio español. -/
  cuotasNoResidentes : Centimos := 0
  /-- [LIRPF DA48.1.2.º] Cuota líquida total del impuesto que hubiera resultado de tributar
  conjuntamente toda la unidad familiar. -/
  cuotaLiquidaConjunta : Centimos := 0
  /-- [LIRPF DA48.2] Algún miembro optó por el régimen del art. 93 (trabajadores desplazados). -/
  optaRegimen93 : Bool := false
  /-- [LIRPF DA48.2] Algún miembro optó por el régimen del art. 46 del texto refundido de la Ley del
  Impuesto sobre la Renta de no Residentes. -/
  optaArt46NoResidentes : Bool := false
  /-- [LIRPF DA48.2] Todos los miembros disponen de número de identificación fiscal. -/
  disponeNIF : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF DA48.2] La deducción no se aplica si algún miembro optó por el régimen del art. 93 o del
art. 46 de la Ley del Impuesto sobre la Renta de no Residentes, o no dispone de NIF. -/
def UnidadFamiliarMixta.aplicable (u : UnidadFamiliarMixta) : Bool :=
  !u.optaRegimen93 && !u.optaArt46NoResidentes && u.disponeNIF

/-- [LIRPF DA48.1.1.º] Cuantía total de partida: las cuotas de los contribuyentes del IRPF más las
cuotas del Impuesto sobre la Renta de no Residentes de los demás miembros. -/
def cuantiaTotalDa48 (u : UnidadFamiliarMixta) : Centimos :=
  u.cuotasContribuyentesIRPF + u.cuotasNoResidentes

/-- [LIRPF DA48.1.3.º] Cuantía de la deducción: la diferencia entre la cuantía total y la cuota
líquida conjunta, computando cero cuando la diferencia es negativa. -/
def importeDa48 (u : UnidadFamiliarMixta) : Centimos :=
  if u.aplicable then
    cuantiaTotalDa48 u - minCentimos u.cuotaLiquidaConjunta (cuantiaTotalDa48 u)
  else 0

/-- [LIRPF DA48.1.4.º] Reparto de la deducción: primero minora la cuota íntegra estatal en la
proporción que representan las cuotas del Impuesto sobre la Renta de no Residentes respecto de la
cuantía total, y el resto minora la estatal y la autonómica por partes iguales. -/
def repartoDa48 (u : UnidadFamiliarMixta) (c : Criterios := {}) : Centimos × Centimos :=
  let importe := importeDa48 u
  let total := cuantiaTotalDa48 u
  if total = 0 then (0, 0)
  else
    let parteNoResidentes := importe * u.cuotasNoResidentes / total
    let resto := importe - parteNoResidentes
    let mitad := resto / 2
    let restoEstatal := if c.redondeoDa48AlEstado then resto - mitad else mitad
    (parteNoResidentes + restoEstatal, resto - restoEstatal)

example :
    importeDa48
      { cuotasContribuyentesIRPF := euros 6000, cuotasNoResidentes := euros 1000,
        cuotaLiquidaConjunta := euros 5000 } = euros 2000 := by decide
example :
    importeDa48
      { cuotasContribuyentesIRPF := euros 6000, cuotasNoResidentes := euros 1000,
        cuotaLiquidaConjunta := euros 8000 } = 0 := by decide
example :
    importeDa48
      { cuotasContribuyentesIRPF := euros 6000, optaRegimen93 := true,
        cuotaLiquidaConjunta := euros 5000 } = 0 := by decide
example :
    importeDa48
      { cuotasContribuyentesIRPF := euros 6000, disponeNIF := false,
        cuotaLiquidaConjunta := euros 5000 } = 0 := by decide
example :
    repartoDa48
      { cuotasContribuyentesIRPF := euros 6000, cuotasNoResidentes := euros 1000,
        cuotaLiquidaConjunta := euros 5000 } = (114286, 85714) := by decide
example :
    repartoDa48
      { cuotasContribuyentesIRPF := euros 6000, cuotasNoResidentes := euros 1000,
        cuotaLiquidaConjunta := euros 5000 } { redondeoDa48AlEstado := false } =
      (114285, 85715) := by decide
example : repartoDa48 {} = (0, 0) := by decide

/-- [LIRPF DA48.1.3.º] La deducción no supera la cuantía total de partida. -/
theorem importeDa48_le (u : UnidadFamiliarMixta) :
    importeDa48 u ≤ cuantiaTotalDa48 u := by
  by_cases h : u.aplicable
  · simp only [importeDa48, h, ite_true]
    exact Nat.sub_le _ _
  · simp [importeDa48, h]

/-- [LIRPF DA48.1.3.º] Cuando la cuota líquida conjunta alcanza la cuantía total, la diferencia es
negativa y se computa cero: no hay deducción. -/
theorem importeDa48_cero (u : UnidadFamiliarMixta)
    (h : cuantiaTotalDa48 u ≤ u.cuotaLiquidaConjunta) : importeDa48 u = 0 := by
  have hmin : minCentimos u.cuotaLiquidaConjunta (cuantiaTotalDa48 u) = cuantiaTotalDa48 u :=
    minCentimos_der _ _ h
  by_cases ha : u.aplicable
  · simp [importeDa48, ha, hmin]
  · simp [importeDa48, ha]

/-- [LIRPF DA48.2] Con opción por el régimen del art. 93, sin NIF o con opción por el art. 46 de la
Ley del Impuesto sobre la Renta de no Residentes, la deducción no se aplica. -/
theorem importeDa48_noAplicable (u : UnidadFamiliarMixta)
    (h : u.aplicable = false) : importeDa48 u = 0 := by
  simp [importeDa48, h]

/-- [LIRPF DA48.3] Documentación justificativa de la deducción: si está redactada en una lengua no
oficial en territorio español debe presentarse acompañada de su traducción. -/
def documentacionDa48 (lenguaOficial : Bool) (traduccionAportada : Bool) : Bool :=
  lenguaOficial || traduccionAportada

example : documentacionDa48 true false = true := by decide
example : documentacionDa48 false true = true := by decide

/-- [LIRPF DA48.3] Una documentación en lengua no oficial sin traducción no cumple el requisito de
acreditación. -/
theorem documentacionDa48_sinTraduccion : documentacionDa48 false false = false := by decide

/-! ## DA 50.ª. Obras de mejora de la eficiencia energética de viviendas -/

/-- [LIRPF DA50.1] Porcentaje por reducción de la demanda de calefacción y refrigeración: 20 %. -/
def porcentajeDa50Demanda : PuntosBasicos := 2000

/-- [LIRPF DA50.2] Porcentaje por mejora del consumo de energía primaria no renovable: 40 %. -/
def porcentajeDa50Consumo : PuntosBasicos := 4000

/-- [LIRPF DA50.3] Porcentaje por obras de rehabilitación energética del edificio: 60 %. -/
def porcentajeDa50Edificio : PuntosBasicos := 6000

/-- [LIRPF DA50.1] Base máxima anual de la modalidad de demanda: 5.000 €. -/
def baseMaximaDa50Demanda : Centimos := euros 5000

/-- [LIRPF DA50.2] Base máxima anual de la modalidad de consumo: 7.500 €. -/
def baseMaximaDa50Consumo : Centimos := euros 7500

/-- [LIRPF DA50.3] Base máxima anual de la modalidad de edificio: 5.000 €. -/
def baseMaximaDa50Edificio : Centimos := euros 5000

/-- [LIRPF DA50.3] Base acumulada máxima de la modalidad de edificio: 15.000 €. -/
def baseAcumuladaMaximaDa50 : Centimos := euros 15000

/-- [LIRPF DA50.1] Reducción mínima de la suma de los indicadores de demanda: 7 %. -/
def reduccionDemandaMinimaPB : PuntosBasicos := 700

/-- [LIRPF DA50.2 y DA50.3] Reducción mínima del consumo de energía primaria no renovable: 30 %. -/
def reduccionConsumoMinimaPB : PuntosBasicos := 3000

/-- [LIRPF DA50.3] Coeficiente de participación íntegro (`10000 = 100 %`). -/
def coeficienteParticipacionPleno : PuntosBasicos := 10000

/-- [LIRPF DA50] Obra de mejora de la eficiencia energética de una vivienda o de un edificio
residencial. -/
structure ObraEficiencia where
  /-- [LIRPF DA50.4] Cantidades satisfechas por las obras y por los certificados, por los medios de pago
  admitidos. -/
  importeSatisfecho : Centimos := 0
  /-- [LIRPF DA50.4] Cuantías subvencionadas a través de un programa de ayudas públicas. -/
  importeSubvencionado : Centimos := 0
  /-- [LIRPF DA50.4] Costes de instalación o sustitución de equipos que utilizan combustibles de origen
  fósil, que no forman parte de la base de la deducción. -/
  importeEquiposFosiles : Centimos := 0
  /-- [LIRPF DA50.1] Reducción de la suma de los indicadores de demanda de calefacción y refrigeración,
  en puntos básicos. -/
  reduccionDemandaPB : PuntosBasicos := 0
  /-- [LIRPF DA50.2] Reducción del indicador de consumo de energía primaria no renovable, en puntos
  básicos. -/
  reduccionConsumoPB : PuntosBasicos := 0
  /-- [LIRPF DA50.2 y DA50.3] Mejora de la calificación energética hasta clase «A» o «B». -/
  claseEnergeticaAB : Bool := false
  /-- [LIRPF DA50.5] Certificado de eficiencia energética expedido y registrado conforme al Real
  Decreto 390/2021 antes de la fecha límite. -/
  certificadoRegistrado : Bool := true
  /-- [LIRPF DA50.5] El certificado expedido antes del inicio de las obras no lleva más de dos años
  transcurridos entre su expedición y ese inicio. -/
  certificadoPrevioVigente : Bool := true
  /-- [LIRPF DA50.4] Las cantidades se pagaron por medios distintos de la entrega de dinero de curso
  legal. -/
  medioDePagoAdmitido : Bool := true
  /-- [LIRPF DA50.4] La obra se realiza en una parte de la vivienda afecta a una actividad económica. -/
  afectaAActividadEconomica : Bool := false
  /-- [LIRPF DA50.4] La obra se realiza en plazas de garaje, trasteros, jardines, parques, piscinas,
  instalaciones deportivas u otros elementos análogos, que no dan derecho a las deducciones de los
  apartados 1 y 2. Las plazas de garaje y trasteros adquiridos con la vivienda se asimilan a esta a
  efectos de la deducción del apartado 3. -/
  enGarajeTrasteroOJardin : Bool := false
  /-- [LIRPF DA50.3] Cantidades satisfechas que corresponden a la parte de la vivienda afecta a una
  actividad económica, que no dan derecho a la deducción del 60 %. -/
  importeParteAfecta : Centimos := 0
  /-- [LIRPF DA50.4] Coeficiente de participación del contribuyente en la comunidad de propietarios. -/
  coeficienteParticipacionPB : PuntosBasicos := coeficienteParticipacionPleno
  /-- [LIRPF DA50.4] La misma obra realizada en una vivienda da ya derecho a otra de las modalidades:
  ninguna obra da derecho a la vez a las deducciones de los apartados 1 y 2, y estas no se aplican
  cuando la mejora y las cuantías corresponden a actuaciones en el conjunto del edificio y procede la
  deducción del apartado 3. -/
  obraConOtraModalidad : Bool := false
  /-- Período impositivo en que se practica la deducción. -/
  anio : Nat := 2026
  deriving Repr, DecidableEq

/-- [LIRPF DA50.4] Base de las deducciones de los apartados 1 y 2: cantidades satisfechas menos las
subvencionadas y menos los costes de los equipos que utilizan combustibles de origen fósil. -/
def ObraEficiencia.base (o : ObraEficiencia) : Centimos :=
  o.importeSatisfecho - o.importeSubvencionado - o.importeEquiposFosiles

/-- [LIRPF DA50.3 y DA50.4] Base de la deducción del 60 %: cantidades satisfechas menos las
subvencionadas, sin los equipos de combustible fósil y sin la parte de la vivienda afecta a una
actividad económica. -/
def ObraEficiencia.baseEdificio (o : ObraEficiencia) : Centimos :=
  o.base - o.importeParteAfecta

/-- [LIRPF DA50.4 y DA50.5] Requisitos comunes: certificado expedido y registrado conforme al Real
Decreto 390/2021 —con la validez de dos años del expedido antes del inicio de las obras—, pago por
medios distintos del dinero de curso legal y que la misma obra no se acoja a otra modalidad. -/
def ObraEficiencia.requisitosComunes (o : ObraEficiencia) : Bool :=
  o.certificadoRegistrado && o.certificadoPrevioVigente && o.medioDePagoAdmitido &&
    !o.obraConOtraModalidad

/-- [LIRPF DA50.2 y DA50.3] Mejora del consumo de energía primaria no renovable: reducción de al menos
el 30 % o salto a clase energética «A» o «B». -/
def ObraEficiencia.mejoraConsumo (o : ObraEficiencia) : Bool :=
  decide (reduccionConsumoMinimaPB ≤ o.reduccionConsumoPB) || o.claseEnergeticaAB

/-- [LIRPF DA50.1] Deducción del 20 % por obras de reducción de la demanda de calefacción y
refrigeración de al menos el 7 %, con base máxima de 5.000 € anuales, certificado expedido antes de
1 de enero de 2027 y sin que la obra se realice en garajes, trasteros, jardines y elementos análogos. -/
def deduccionDa50Demanda (o : ObraEficiencia) : Centimos :=
  if o.requisitosComunes && !o.afectaAActividadEconomica && !o.enGarajeTrasteroOJardin &&
      decide (reduccionDemandaMinimaPB ≤ o.reduccionDemandaPB) && decide (o.anio ≤ 2026) then
    aplicarPB (minCentimos o.base baseMaximaDa50Demanda) porcentajeDa50Demanda
  else 0

/-- [LIRPF DA50.2] Deducción del 40 % por obras de mejora del consumo de energía primaria no renovable
de al menos el 30 % o salto a clase «A» o «B», con base máxima de 7.500 € anuales y sin que la obra se
realice en garajes, trasteros, jardines y elementos análogos. -/
def deduccionDa50Consumo (o : ObraEficiencia) : Centimos :=
  if o.requisitosComunes && !o.afectaAActividadEconomica && !o.enGarajeTrasteroOJardin &&
      o.mejoraConsumo && decide (o.anio ≤ 2026) then
    aplicarPB (minCentimos o.base baseMaximaDa50Consumo) porcentajeDa50Consumo
  else 0

/-- [LIRPF DA50.3] Base de la modalidad de edificio aplicable en el ejercicio: la del ejercicio —con el
límite anual de 5.000 €— más el arrastre de los cuatro ejercicios siguientes, también con el límite
anual de 5.000 €, y sin que la base acumulada de la deducción, sumada la ya practicada por esa misma
obra en ejercicios anteriores, exceda de 15.000 €.

Interpretación: el límite de 5.000 € es anual y el de 15.000 € es el tope acumulado de la deducción
por la obra, de modo que el margen de cada ejercicio es lo que reste hasta 15.000 €; el texto no
reparte ese tope entre ejercicios.
Caso: 4.000 € de base del ejercicio y 3.000 € de arrastre solo permiten deducir 5.000 € ese año; si en
los ejercicios anteriores ya se dedujeron 14.000 €, ese año solo caben 1.000 €.
Fuente: LIRPF DA 50.ª.3 (BOE-A-2006-20764): «Las cantidades satisfechas no deducidas por exceder de la
base máxima anual de deducción podrán deducirse, con el mismo límite, en los cuatro ejercicios
siguientes, sin que en ningún caso la base acumulada de la deducción pueda exceder de 15.000 euros». -/
def baseDa50EdificioAplicable (o : ObraEficiencia) (arrastre : Centimos := 0)
    (yaDeducido : Centimos := 0) : Centimos :=
  minCentimos
    (minCentimos
        (minCentimos (aplicarPB o.baseEdificio o.coeficienteParticipacionPB) baseMaximaDa50Edificio +
          arrastre)
        baseMaximaDa50Edificio)
    (baseAcumuladaMaximaDa50 - yaDeducido)

/-- [LIRPF DA50.3] Deducción del 60 % por obras de rehabilitación energética del edificio de uso
predominante residencial, con base máxima de 5.000 € anuales, certificado expedido antes de 1 de enero
de 2028 y sin computar la parte de la vivienda afecta a una actividad económica. Con el arrastre de los
cuatro ejercicios siguientes, la base del ejercicio nunca excede de 5.000 € ni la acumulada de
15.000 €. -/
def deduccionDa50Edificio (o : ObraEficiencia) (arrastre : Centimos := 0)
    (yaDeducido : Centimos := 0) : Centimos :=
  if o.requisitosComunes && o.mejoraConsumo && decide (o.anio ≤ 2027) then
    aplicarPB (baseDa50EdificioAplicable o arrastre yaDeducido) porcentajeDa50Edificio
  else 0

example : deduccionDa50Demanda { importeSatisfecho := euros 10000, reduccionDemandaPB := 700 } =
    euros 1000 := by decide
example : deduccionDa50Demanda { importeSatisfecho := euros 10000, reduccionDemandaPB := 699 } = 0 :=
  by decide
example :
    deduccionDa50Demanda
      { importeSatisfecho := euros 10000, reduccionDemandaPB := 700, anio := 2027 } = 0 := by decide
example :
    deduccionDa50Demanda
      { importeSatisfecho := euros 10000, reduccionDemandaPB := 700,
        afectaAActividadEconomica := true } = 0 := by decide
example :
    deduccionDa50Demanda
      { importeSatisfecho := euros 10000, reduccionDemandaPB := 700,
        importeSubvencionado := euros 8000 } = euros 400 := by decide
example : deduccionDa50Consumo { importeSatisfecho := euros 10000, reduccionConsumoPB := 3000 } =
    euros 3000 := by decide
example : deduccionDa50Consumo { importeSatisfecho := euros 10000, claseEnergeticaAB := true } =
    euros 3000 := by decide
example : deduccionDa50Consumo { importeSatisfecho := euros 10000, reduccionConsumoPB := 2999 } = 0 :=
  by decide
example : deduccionDa50Edificio { importeSatisfecho := euros 10000, claseEnergeticaAB := true } =
    euros 3000 := by decide
example :
    deduccionDa50Edificio
      { importeSatisfecho := euros 10000, claseEnergeticaAB := true, anio := 2027 } = euros 3000 :=
  by decide
example :
    deduccionDa50Edificio
      { importeSatisfecho := euros 10000, claseEnergeticaAB := true, anio := 2028 } = 0 := by decide
example :
    deduccionDa50Edificio
      { importeSatisfecho := euros 10000, claseEnergeticaAB := true,
        coeficienteParticipacionPB := 2500 } = euros 1500 := by decide
example : baseDa50EdificioAplicable { importeSatisfecho := euros 10000 } = euros 5000 := by decide
example :
    baseDa50EdificioAplicable { importeSatisfecho := euros 10000 } (euros 3000) = euros 5000 :=
  by decide
example :
    baseDa50EdificioAplicable { importeSatisfecho := euros 10000 } (euros 3000) (euros 14000) =
      euros 1000 := by decide
example :
    baseDa50EdificioAplicable { importeSatisfecho := euros 10000 } 0 (euros 15000) = 0 := by decide
example :
    deduccionDa50Edificio { importeSatisfecho := euros 10000, claseEnergeticaAB := true } 0
      (euros 14000) = euros 600 := by decide
/-- [LIRPF DA50.4] Una misma obra no da derecho a la vez a dos modalidades de la disposición. -/
example :
    deduccionDa50Demanda
      { importeSatisfecho := euros 10000, reduccionDemandaPB := 700,
        obraConOtraModalidad := true } = 0 := by decide
example :
    deduccionDa50Consumo
      { importeSatisfecho := euros 10000, reduccionConsumoPB := 3000,
        obraConOtraModalidad := true } = 0 := by decide
/-- [LIRPF DA50.4] Las obras en garajes, trasteros, jardines y elementos análogos no dan derecho a las
deducciones del 20 % y del 40 %. -/
example :
    deduccionDa50Demanda
      { importeSatisfecho := euros 10000, reduccionDemandaPB := 700,
        enGarajeTrasteroOJardin := true } = 0 := by decide
/-- [LIRPF DA50.5] El certificado previo caducado —más de dos años entre su expedición y el inicio de
las obras— no acredita el requisito. -/
example :
    deduccionDa50Demanda
      { importeSatisfecho := euros 10000, reduccionDemandaPB := 700,
        certificadoPrevioVigente := false } = 0 := by decide

/-- [LIRPF DA50.3] La base acumulada de la modalidad de edificio no excede nunca de 15.000 €. -/
theorem baseDa50EdificioAplicable_le (o : ObraEficiencia) (arrastre yaDeducido : Centimos) :
    baseDa50EdificioAplicable o arrastre yaDeducido ≤ baseAcumuladaMaximaDa50 := by
  unfold baseDa50EdificioAplicable
  exact Nat.le_trans (minCentimos_le_der _ _) (Nat.sub_le _ _)

/-- [LIRPF DA50.3] La base de la modalidad de edificio aplicable en el ejercicio no excede nunca de los
5.000 € anuales, ni siquiera sumando el arrastre de los cuatro ejercicios siguientes. -/
theorem baseDa50EdificioAplicable_anual (o : ObraEficiencia) (arrastre yaDeducido : Centimos) :
    baseDa50EdificioAplicable o arrastre yaDeducido ≤ baseMaximaDa50Edificio := by
  unfold baseDa50EdificioAplicable
  exact Nat.le_trans (minCentimos_le_izq _ _) (minCentimos_le_der _ _)

/-- [LIRPF DA50.1] Sin reducción de la demanda de al menos el 7 % no hay deducción del 20 %. -/
theorem deduccionDa50Demanda_sinReduccion (o : ObraEficiencia)
    (h : o.reduccionDemandaPB < reduccionDemandaMinimaPB) : deduccionDa50Demanda o = 0 := by
  have hn : ¬ reduccionDemandaMinimaPB ≤ o.reduccionDemandaPB := Nat.not_le.mpr h
  simp [deduccionDa50Demanda, hn]

/-- [LIRPF DA50.3] La parte de la vivienda afecta a una actividad económica queda fuera de la base de
la deducción del 60 %: si absorbe todas las cantidades satisfechas, la base es cero. -/
theorem baseEdificio_parteAfecta (o : ObraEficiencia) (h : o.base ≤ o.importeParteAfecta) :
    o.baseEdificio = 0 :=
  Nat.sub_eq_zero_of_le h

/-! ## DA 58.ª. Vehículos eléctricos enchufables y puntos de recarga -/

/-- [LIRPF DA58.1] Porcentaje de la deducción por vehículos y por puntos de recarga: 15 %. -/
def porcentajeDa58 : PuntosBasicos := 1500

/-- [LIRPF DA58.1] Base máxima de la deducción por adquisición de vehículo: 20.000 €. -/
def baseMaximaVehiculo : Centimos := euros 20000

/-- [LIRPF DA58.3] Base máxima anual de la deducción por puntos de recarga: 4.000 €. -/
def baseMaximaPuntoRecarga : Centimos := euros 4000

/-- [LIRPF DA58.1.b)] Porcentaje mínimo del valor de adquisición que debe abonarse a cuenta: 25 %. -/
def porcentajeACuentaMinimoPB : PuntosBasicos := 2500

/-- [LIRPF DA58.2.a)] Categorías de vehículo que dan derecho a la deducción. -/
inductive CategoriaVehiculo where
  /-- Turismo M1. -/
  | turismoM1
  /-- Cuadriciclo ligero L6e. -/
  | cuadricicloLigeroL6e
  /-- Cuadriciclo pesado L7e. -/
  | cuadricicloPesadoL7e
  /-- Motocicleta L3e, L4e o L5e. -/
  | motocicleta
  /-- Cualquier otra categoría. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIRPF DA58.2.a)] Solo las categorías M1, L6e, L7e y L3e-L5e dan derecho a la deducción. -/
def CategoriaVehiculo.admitida : CategoriaVehiculo → Bool
  | .otra => false
  | _ => true

/-- [LIRPF DA58.1] Momento de la deducción por adquisición de vehículo. -/
inductive OpcionVehiculo where
  /-- [LIRPF DA58.1.a)] El vehículo se adquiere y se matricula en el período. -/
  | matriculacion
  /-- [LIRPF DA58.1.b)] Se abona una cantidad a cuenta de al menos el 25 % del valor de adquisición. -/
  | cantidadACuenta
  deriving Repr, DecidableEq

/-- [LIRPF DA58] Adquisición de un vehículo eléctrico enchufable o de pila de combustible. -/
structure AdquisicionVehiculo where
  /-- [LIRPF DA58.1] Valor de adquisición, incluidos gastos y tributos inherentes. -/
  valorAdquisicion : Centimos := 0
  /-- [LIRPF DA58.1] Cuantías subvencionadas a través de un programa de ayudas públicas. -/
  importeSubvencionado : Centimos := 0
  /-- [LIRPF DA58.2.a)] Categoría del vehículo. -/
  categoria : CategoriaVehiculo := .turismoM1
  /-- [LIRPF DA58.2.b)] El modelo es subvencionable conforme a la normativa estatal de ayudas a la
  movilidad eléctrica. -/
  modeloSubvencionable : Bool := true
  /-- [LIRPF DA58.2.c)] El vehículo está afecto a una actividad económica. -/
  afectoAActividadEconomica : Bool := false
  /-- [LIRPF DA58.2.d)] Matriculado por primera vez en España a nombre del contribuyente antes de 31 de
  diciembre de 2026. Solo se exige en la modalidad de la letra a) del apartado 1: en la letra b) basta
  con que la matriculación se produzca antes de que finalice el segundo período impositivo inmediato
  posterior a aquel en que se pagó la cantidad a cuenta. -/
  matriculadoEnEspanaAntes2027 : Bool := true
  /-- [LIRPF DA58.2.d) y DA58.1.b)] Matriculado por primera vez en España a nombre del contribuyente
  antes de que finalice el segundo período impositivo inmediato posterior a aquel en que se abonó la
  cantidad a cuenta, que es el plazo de la modalidad de la letra b) del apartado 1. -/
  matriculadoEnPlazoDeLaLetraB : Bool := true
  /-- [LIRPF DA58.2.e)] El precio de venta no supera el máximo del programa de ayudas. -/
  precioPermitido : Bool := true
  /-- [LIRPF DA58.1] Opción elegida para practicar la deducción. -/
  opcion : OpcionVehiculo := .matriculacion
  /-- [LIRPF DA58.1.b)] Cantidad abonada a cuenta del vehículo. -/
  cantidadACuenta : Centimos := 0
  /-- Período impositivo. -/
  anio : Nat := 2026
  deriving Repr, DecidableEq

/-- [LIRPF DA58.1] Base de la deducción por vehículo: valor de adquisición menos subvenciones, con el
límite de 20.000 €. -/
def baseVehiculo (a : AdquisicionVehiculo) : Centimos :=
  minCentimos (a.valorAdquisicion - a.importeSubvencionado) baseMaximaVehiculo

/-- [LIRPF DA58.1 y DA58.2] Deducción del 15 % por adquisición de un vehículo eléctrico enchufable o de
pila de combustible, con los requisitos de categoría, modelo, no afectación a actividad económica y
precio de venta. En la modalidad de la letra a) se exige además la matriculación antes de 2027 y en la
de la letra b) que la cantidad a cuenta represente al menos el 25 % del valor de adquisición y que el
resto se abone y el vehículo se matricule antes de que finalice el segundo período impositivo
inmediato posterior a aquel en que se pagó la cantidad a cuenta.

Simplificación: la función calcula la deducción de una adquisición; el límite de «una única compra»
del precepto —con la opción, para esa misma compra, entre las letras a) y b)— se comprueba fuera.
Caso: dos vehículos adquiridos en el mismo período: la función devuelve la deducción de cada uno y el
límite de una sola compra debe aplicarse al conjunto.
Fuente: LIRPF DA 58.ª.1, último inciso del primer párrafo (BOE-A-2006-20764). -/
def deduccionVehiculo (a : AdquisicionVehiculo) : Centimos :=
  if a.categoria.admitida && a.modeloSubvencionable && !a.afectoAActividadEconomica &&
      a.precioPermitido && decide (a.anio ≤ 2026) then
    match a.opcion with
    | .matriculacion =>
      if a.matriculadoEnEspanaAntes2027 then aplicarPB (baseVehiculo a) porcentajeDa58 else 0
    | .cantidadACuenta =>
      if decide (4 * a.cantidadACuenta ≥ a.valorAdquisicion) && a.matriculadoEnPlazoDeLaLetraB then
        aplicarPB (baseVehiculo a) porcentajeDa58
      else 0
  else 0

/-- [LIRPF DA58.3] Instalación de sistemas de recarga de baterías para vehículos eléctricos en un
inmueble de su propiedad no afecto a una actividad económica. -/
structure PuntoRecarga where
  /-- [LIRPF DA58.3] Cantidades satisfechas por la instalación. -/
  importeSatisfecho : Centimos := 0
  /-- [LIRPF DA58.3] Cuantías subvencionadas a través de un programa de ayudas públicas. -/
  importeSubvencionado : Centimos := 0
  /-- [LIRPF DA58.3] La instalación está afecta a una actividad económica. -/
  afectoAActividadEconomica : Bool := false
  /-- [LIRPF DA58.3] El inmueble en que se realiza la instalación es de su propiedad. -/
  inmuebleDeSuPropiedad : Bool := true
  /-- [LIRPF DA58.3] Las cantidades se satisfacen mediante tarjeta de crédito o débito, transferencia
  bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito, y no mediante entregas de
  dinero de curso legal. -/
  pagoNoEfectivo : Bool := true
  /-- [LIRPF DA58.3] Cuenta con las autorizaciones y permisos establecidos en la legislación vigente
  para la instalación. -/
  autorizacionesYCertificado : Bool := true
  /-- [LIRPF DA58.3] Período impositivo en que finaliza la instalación. -/
  anioFinalizacion : Nat := 2026
  deriving Repr, DecidableEq

/-- [LIRPF DA58.3] Deducción del 15 % de las cantidades satisfechas por la instalación de puntos de
recarga en un inmueble de su propiedad, pagadas por medios distintos del dinero de curso legal y con
las autorizaciones y permisos exigidos, con base máxima de 4.000 € anuales y sin afectación a una
actividad económica. -/
def deduccionPuntoRecarga (p : PuntoRecarga) : Centimos :=
  if !p.afectoAActividadEconomica && p.inmuebleDeSuPropiedad && p.pagoNoEfectivo &&
      p.autorizacionesYCertificado && decide (p.anioFinalizacion ≤ 2026) then
    aplicarPB (minCentimos (p.importeSatisfecho - p.importeSubvencionado) baseMaximaPuntoRecarga)
      porcentajeDa58
  else 0

example : deduccionVehiculo { valorAdquisicion := euros 30000 } = euros 3000 := by decide
example : deduccionVehiculo { valorAdquisicion := euros 10000 } = euros 1500 := by decide
example : deduccionVehiculo { valorAdquisicion := euros 10000, categoria := .otra } = 0 := by decide
example : deduccionVehiculo { valorAdquisicion := euros 10000, afectoAActividadEconomica := true } = 0 :=
  by decide
example : deduccionVehiculo { valorAdquisicion := euros 10000, precioPermitido := false } = 0 := by decide
example :
    deduccionVehiculo
      { valorAdquisicion := euros 10000, opcion := .cantidadACuenta, cantidadACuenta := euros 2500 } =
      euros 1500 := by decide
example :
    deduccionVehiculo
      { valorAdquisicion := euros 10000, opcion := .cantidadACuenta, cantidadACuenta := euros 2499 } =
      0 := by decide
example : deduccionVehiculo { valorAdquisicion := euros 10000, importeSubvencionado := euros 2000 } =
    euros 1200 := by decide
example :
    deduccionVehiculo { valorAdquisicion := euros 10000, matriculadoEnEspanaAntes2027 := false } = 0 :=
  by decide
/-- [LIRPF DA58.1.b) y DA58.2.d)] En la modalidad de entrega a cuenta el vehículo puede matricularse
después de 2026: basta con que lo haga antes de que finalice el segundo período impositivo inmediato
posterior al pago de la cantidad a cuenta. -/
example :
    deduccionVehiculo
      { valorAdquisicion := euros 10000, opcion := .cantidadACuenta, cantidadACuenta := euros 2500,
        matriculadoEnEspanaAntes2027 := false } = euros 1500 := by decide
example :
    deduccionVehiculo
      { valorAdquisicion := euros 10000, opcion := .cantidadACuenta, cantidadACuenta := euros 2500,
        matriculadoEnPlazoDeLaLetraB := false } = 0 := by decide
example : deduccionPuntoRecarga { importeSatisfecho := euros 5000 } = euros 600 := by decide
example : deduccionPuntoRecarga { importeSatisfecho := euros 2000 } = euros 300 := by decide
example : deduccionPuntoRecarga { importeSatisfecho := euros 2000, afectoAActividadEconomica := true } =
    0 := by decide
example : deduccionPuntoRecarga { importeSatisfecho := euros 2000, anioFinalizacion := 2027 } = 0 :=
  by decide
/-- [LIRPF DA58.3] Las cantidades satisfechas en efectivo no dan derecho a la deducción: 2.000 € en
metálico dejan la deducción en cero. -/
example : deduccionPuntoRecarga { importeSatisfecho := euros 2000, pagoNoEfectivo := false } = 0 :=
  by decide
example : deduccionPuntoRecarga { importeSatisfecho := euros 2000, inmuebleDeSuPropiedad := false } = 0 :=
  by decide
example :
    deduccionPuntoRecarga { importeSatisfecho := euros 2000, autorizacionesYCertificado := false } = 0 :=
  by decide

/-- [LIRPF DA58.1] La deducción por vehículo no supera los 3.000 € (15 % de la base máxima de
20.000 €). -/
theorem deduccionVehiculo_le (a : AdquisicionVehiculo) :
    deduccionVehiculo a ≤ euros 3000 := by
  have hb : aplicarPB (baseVehiculo a) porcentajeDa58 ≤ euros 3000 :=
    Nat.le_trans (aplicarPB_monoBase 1500 (minCentimos_le_der _ _))
      (by decide : aplicarPB baseMaximaVehiculo 1500 ≤ euros 3000)
  unfold deduccionVehiculo porcentajeDa58
  split
  · split
    · split
      · exact hb
      · exact Nat.zero_le _
    · split
      · exact hb
      · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- [LIRPF DA58.3] La deducción por puntos de recarga no supera los 600 € (15 % de la base máxima de
4.000 €). -/
theorem deduccionPuntoRecarga_le (p : PuntoRecarga) :
    deduccionPuntoRecarga p ≤ euros 600 := by
  unfold deduccionPuntoRecarga porcentajeDa58
  split
  · exact Nat.le_trans (aplicarPB_monoBase 1500 (minCentimos_le_der _ _))
      (by decide : aplicarPB baseMaximaPuntoRecarga 1500 ≤ euros 600)
  · exact Nat.zero_le _

/-- [LIRPF DA58.4] Si el vehículo o la instalación se afectan después a una actividad económica, se
pierde el derecho a la deducción practicada. -/
def pierdeDeduccionDa58 (afectacionPosterior : Bool) (importePracticado : Centimos) : Centimos :=
  if afectacionPosterior then 0 else importePracticado

/-- [LIRPF DA58.4] La afectación posterior a una actividad económica anula la deducción practicada. -/
theorem pierdeDeduccionDa58_afectacion (importe : Centimos) :
    pierdeDeduccionDa58 true importe = 0 := by
  simp [pierdeDeduccionDa58]

/-! ## Cierre de la cuota íntegra estatal: DAs 50.ª, 58.ª y 62.ª -/

/-- [LIRPF DA50.6, DA58.5 y DA62.6] Las deducciones por obras de eficiencia energética, por vehículos y
puntos de recarga y por autoconsumo renovable se restan de la cuota íntegra estatal después de las
deducciones de los apartados 1 a 6 del art. 68. -/
def cuotaLiquidaEstatalConEficiencia (cuotaIntegraEstatal : Centimos) (d : DeduccionesArt68)
    (da50 da58 da62 : Centimos) : Centimos :=
  cuotaLiquidaEstatal cuotaIntegraEstatal d - (da50 + da58 + da62)

example :
    cuotaLiquidaEstatalConEficiencia (euros 10000) { nuevaEmpresa := euros 1000 } (euros 500) 0 0 =
      euros 8500 := by decide

/-- [LIRPF DA50.6, DA58.5 y DA62.6] Practicadas después del art. 68, estas deducciones no pueden
devolver una cuota líquida superior a la que resulta del art. 67. -/
theorem cuotaLiquidaEstatalConEficiencia_le (c : Centimos) (d : DeduccionesArt68)
    (da50 da58 da62 : Centimos) :
    cuotaLiquidaEstatalConEficiencia c d da50 da58 da62 ≤ cuotaLiquidaEstatal c d :=
  Nat.sub_le _ _

/-! ## DA 61.ª. Deducción por obtención de rendimientos del trabajo -/

/-- Parámetros de la deducción por obtención de rendimientos del trabajo. Los valores por defecto son
los que imprime el texto consolidado de `fuentes/`, que corresponden a la redacción con efectos desde
el 1 de enero de 2027 (art. 5 del Real Decreto-ley 38/2026). -/
structure ParametrosTrabajo where
  /-- [LIRPF DA61.1] Rendimientos íntegros del trabajo que deben quedar por debajo del umbral. -/
  rendimientosMaximos : Centimos := eurosC 23171 89
  /-- [LIRPF DA61.1] Rentas distintas del trabajo, excluidas las exentas, no superiores a 6.500 €. -/
  otrasRentasMaximas : Centimos := euros 6500
  /-- [LIRPF DA61.1.a)] Umbral de la cuantía máxima: 18.004 €. -/
  umbralCuantiaMaxima : Centimos := euros 18004
  /-- [LIRPF DA61.1.a)] Cuantía máxima de la deducción: 1.033,58 €. -/
  cuantiaMaxima : Centimos := eurosC 1033 58
  /-- [LIRPF DA61.1.b)] Coeficiente de minoración por cada euro de exceso: 20 %. -/
  coeficientePB : PuntosBasicos := 2000
  deriving Repr, DecidableEq

/-- [LIRPF DA61.1] Deducción por obtención de rendimientos del trabajo: cuantía fija cuando los
rendimientos no superan el umbral y cuantía decreciente, al 20 % del exceso, hasta el límite de
rendimientos que abre el derecho. -/
def deduccionTrabajo (p : ParametrosTrabajo) (rendimientos : Centimos)
    (otrasRentas : Centimos) : Centimos :=
  if decide (rendimientos < p.rendimientosMaximos) then
    if decide (otrasRentas ≤ p.otrasRentasMaximas) then
      if decide (rendimientos ≤ p.umbralCuantiaMaxima) then p.cuantiaMaxima
      else p.cuantiaMaxima - aplicarPB (rendimientos - p.umbralCuantiaMaxima) p.coeficientePB
    else 0
  else 0

/-- [LIRPF DA61.1, último párrafo] Límite: la deducción no puede exceder de la parte de la suma de las
cuotas íntegras estatal y autonómica que proporcionalmente corresponda a los rendimientos netos del
trabajo. -/
def deduccionTrabajoAplicable (p : ParametrosTrabajo) (rendimientos otrasRentas
    cuotaImputable : Centimos) : Centimos :=
  minCentimos (deduccionTrabajo p rendimientos otrasRentas) cuotaImputable

example : deduccionTrabajo {} (euros 18004) (euros 0) = eurosC 1033 58 := by decide
example : deduccionTrabajo {} (euros 10000) (euros 0) = eurosC 1033 58 := by decide
example : deduccionTrabajo {} (euros 18004) (euros 6500) = eurosC 1033 58 := by decide
example : deduccionTrabajo {} (euros 18004) (euros 6501) = 0 := by decide
example : deduccionTrabajo {} (eurosC 23171 89) (euros 0) = 0 := by decide
example : deduccionTrabajo {} (eurosC 23171 88) (euros 0) = 1 := by decide
example : deduccionTrabajo {} (euros 20000) (euros 0) = eurosC 634 38 := by decide
example : deduccionTrabajoAplicable {} (euros 10000) (euros 0) (euros 500) = euros 500 := by decide

/-- [LIRPF DA61.1] La deducción por obtención de rendimientos del trabajo no supera su cuantía máxima:
1.033,58 € con los parámetros del texto consolidado. -/
theorem deduccionTrabajo_le (p : ParametrosTrabajo) (r o : Centimos) :
    deduccionTrabajo p r o ≤ p.cuantiaMaxima := by
  unfold deduccionTrabajo
  split
  · split
    · split
      · exact Nat.le_refl _
      · exact Nat.sub_le _ _
    · exact Nat.zero_le _
  · exact Nat.zero_le _

/-- [LIRPF DA61.1] Con rendimientos íntegros del trabajo iguales o superiores al umbral no hay
deducción: el texto exige que sean inferiores a 23.171,89 €. -/
theorem deduccionTrabajo_sinDerecho (p : ParametrosTrabajo) (r o : Centimos)
    (h : p.rendimientosMaximos ≤ r) : deduccionTrabajo p r o = 0 := by
  have hn : ¬ r < p.rendimientosMaximos := Nat.not_lt.mpr h
  simp [deduccionTrabajo, hn]

/-- [LIRPF DA61.1] Con rentas distintas del trabajo superiores a 6.500 € no hay deducción. -/
theorem deduccionTrabajo_otrasRentas (p : ParametrosTrabajo) (r o : Centimos)
    (h : p.otrasRentasMaximas < o) : deduccionTrabajo p r o = 0 := by
  have hn : ¬ o ≤ p.otrasRentasMaximas := Nat.not_le.mpr h
  simp [deduccionTrabajo, hn]

/-- [LIRPF DA61.1, último párrafo] La deducción aplicable nunca excede la cuota imputable a los
rendimientos del trabajo. -/
theorem deduccionTrabajoAplicable_le_cuota (p : ParametrosTrabajo) (r o cuota : Centimos) :
    deduccionTrabajoAplicable p r o cuota ≤ cuota :=
  minCentimos_le_der _ _

/-- [LIRPF DA61.2] La deducción se resta de la cuota líquida total del art. 79, una vez practicada la
deducción por doble imposición internacional del art. 80. -/
def cuotaLiquidaTotalConDa61 (cuotaLiquidaTotal deduccionAnual : Centimos) : Centimos :=
  cuotaLiquidaTotal - deduccionAnual

/-- [LIRPF DA61.2] La deducción por rendimientos del trabajo minora la cuota líquida total sin poder
hacerla negativa. -/
theorem cuotaLiquidaTotalConDa61_le (c d : Centimos) :
    cuotaLiquidaTotalConDa61 c d ≤ c :=
  Nat.sub_le _ _

example : cuotaLiquidaTotalConDa61 (euros 1000) (euros 103) = euros 897 := by decide
example : cuotaLiquidaTotalConDa61 (euros 100) (euros 103) = 0 := by decide

/-! ## DA 62.ª. Instalación de sistemas de autoconsumo renovable -/

/-- [LIRPF DA62.1] Porcentaje general de la deducción por autoconsumo renovable: 10 %. -/
def porcentajeDa62General : PuntosBasicos := 1000

/-- [LIRPF DA62.2] Porcentaje cuando la instalación se realiza en un edificio de uso predominante
residencial: 20 %. -/
def porcentajeDa62Edificio : PuntosBasicos := 2000

/-- [LIRPF DA62.3] Base máxima anual de la deducción por autoconsumo renovable: 5.000 €. -/
def baseMaximaDa62 : Centimos := euros 5000

/-- [LIRPF DA62] Instalación de sistemas de autoconsumo de energía eléctrica procedente de fuentes
renovables. -/
structure InstalacionAutoconsumo where
  /-- [LIRPF DA62.3] Cantidades satisfechas por la instalación. -/
  importeSatisfecho : Centimos := 0
  /-- [LIRPF DA62.3] Cuantías subvencionadas a través de un programa de ayudas públicas. -/
  importeSubvencionado : Centimos := 0
  /-- [LIRPF DA62.2] La instalación se realiza en un edificio de uso predominante residencial. -/
  enEdificioResidencial : Bool := false
  /-- [LIRPF DA62.4] La instalación está afecta a una actividad económica. -/
  afectaAActividadEconomica : Bool := false
  /-- [LIRPF DA62.1 y DA62.2] La instalación se realiza en un inmueble de su propiedad. -/
  inmuebleDeSuPropiedad : Bool := true
  /-- [LIRPF DA62.3] Las cantidades se satisfacen mediante tarjeta de crédito o débito, transferencia
  bancaria, cheque nominativo o ingreso en cuentas de entidades de crédito, y no mediante entregas de
  dinero de curso legal. -/
  pagoNoEfectivo : Bool := true
  /-- [LIRPF DA62.3] Cuenta con las autorizaciones y permisos establecidos en la legislación vigente y,
  en particular, con el Certificado de Instalaciones Eléctricas (CIE) del Reglamento Electrotécnico de
  Baja Tensión. -/
  autorizacionesYCertificado : Bool := true
  /-- [LIRPF DA62.3] Período impositivo en que finaliza la instalación. -/
  anioFinalizacion : Nat := 2026
  /-- [LIRPF DA62.5] La misma instalación en el mismo inmueble se ha acogido a la deducción de la
  DA 50.ª. -/
  mismaInstalacionQueDa50 : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF DA62.1 y DA62.2] Deducción del 10 % (20 % si la instalación es en un edificio de uso
predominante residencial) de las cantidades satisfechas en 2026, con base máxima de 5.000 € anuales, en
un inmueble de su propiedad, sin afectación a una actividad económica, pagadas por medios distintos del
dinero de curso legal, con las autorizaciones, permisos y certificado eléctrico exigidos e incompatible
con la DA 50.ª para la misma instalación. -/
def deduccionAutoconsumo (i : InstalacionAutoconsumo) : Centimos :=
  if !i.afectaAActividadEconomica && i.inmuebleDeSuPropiedad && i.pagoNoEfectivo &&
      i.autorizacionesYCertificado && !i.mismaInstalacionQueDa50 && (i.anioFinalizacion = 2026) then
    aplicarPB (minCentimos (i.importeSatisfecho - i.importeSubvencionado) baseMaximaDa62)
      (if i.enEdificioResidencial then porcentajeDa62Edificio else porcentajeDa62General)
  else 0

example : deduccionAutoconsumo { importeSatisfecho := euros 10000 } = euros 500 := by decide
example :
    deduccionAutoconsumo { importeSatisfecho := euros 10000, enEdificioResidencial := true } =
      euros 1000 := by decide
example : deduccionAutoconsumo { importeSatisfecho := euros 2000 } = euros 200 := by decide
example : deduccionAutoconsumo { importeSatisfecho := euros 2000, afectaAActividadEconomica := true } =
    0 := by decide
example : deduccionAutoconsumo { importeSatisfecho := euros 2000, anioFinalizacion := 2027 } = 0 :=
  by decide
example : deduccionAutoconsumo { importeSatisfecho := euros 2000, mismaInstalacionQueDa50 := true } = 0 :=
  by decide
/-- [LIRPF DA62.3] Las cantidades satisfechas en efectivo no dan derecho a la deducción. -/
example : deduccionAutoconsumo { importeSatisfecho := euros 2000, pagoNoEfectivo := false } = 0 :=
  by decide
example :
    deduccionAutoconsumo { importeSatisfecho := euros 2000, inmuebleDeSuPropiedad := false } = 0 :=
  by decide
example :
    deduccionAutoconsumo
      { importeSatisfecho := euros 2000, autorizacionesYCertificado := false } = 0 := by decide

/-- [LIRPF DA62.1 y DA62.2] La deducción por autoconsumo no supera el 20 % de la base máxima de
5.000 €, es decir 1.000 € anuales. -/
theorem deduccionAutoconsumo_le (i : InstalacionAutoconsumo) :
    deduccionAutoconsumo i ≤ euros 1000 := by
  unfold deduccionAutoconsumo porcentajeDa62Edificio porcentajeDa62General
  split
  · split
    · exact Nat.le_trans (aplicarPB_monoBase 2000 (minCentimos_le_der _ _))
        (by decide : aplicarPB baseMaximaDa62 2000 ≤ euros 1000)
    · exact Nat.le_trans (aplicarPB_monoBase 1000 (minCentimos_le_der _ _))
        (by decide : aplicarPB baseMaximaDa62 1000 ≤ euros 1000)
  · exact Nat.zero_le _

/-- [LIRPF DA62.5] Una misma instalación en un mismo inmueble no puede acogerse a la vez a la DA 62.ª
y a la DA 50.ª. -/
theorem deduccionAutoconsumo_incompatible (i : InstalacionAutoconsumo)
    (h : i.mismaInstalacionQueDa50 = true) : deduccionAutoconsumo i = 0 := by
  simp [deduccionAutoconsumo, h]

/-! ## DT 15.ª. Régimen transitorio de la deducción por alquiler de la vivienda habitual -/

/-- Parámetros de la redacción a 31 de diciembre de 2014 del art. 68.7, a la que remite la DT 15.ª.2.
El texto consolidado no reproduce esa redacción, de modo que sus cifras se reciben como parámetros.
Fuente: art. 68.7 de la versión consolidada publicada el 17 de octubre de 2014
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20141017&tn=1), idéntica a la de 28 de
septiembre de 2013 (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20130928&tn=1):
«Los contribuyentes cuya base imponible sea inferior a 24.107,20 euros anuales podrán deducirse el
10,05 por ciento ... a) cuando la base imponible sea igual o inferior a 17.707,20 euros anuales: 9.040
euros anuales, b) cuando la base imponible esté comprendida entre 17.707,20 y 24.107,20 euros
anuales: 9.040 euros menos el resultado de multiplicar por 1,4125 la diferencia entre la base
imponible y 17.707,20 euros anuales». El 50 por ciento de reparto está en el art. 67.1.b) de esa
misma versión: «El 50 por ciento del importe total de las deducciones previstas en los apartados 2,
3, 4, 5, 6 y 7 del artículo 68 de esta Ley». -/
structure ParametrosAlquiler2014 where
  /-- [LIRPF DT15.2, art. 68.7 en la redacción a 31-12-2014] Límite de base imponible: 24.107,20 €. -/
  limiteBaseImponible : Centimos := eurosC 24107 20
  /-- [LIRPF DT15.2, art. 68.7 en la redacción a 31-12-2014] Porcentaje de la deducción: 10,05 %. -/
  porcentaje : PuntosBasicos := 1005
  /-- [LIRPF DT15.2, art. 68.7 en la redacción a 31-12-2014] Base máxima: 9.040 €. -/
  baseMaxima : Centimos := euros 9040
  /-- [LIRPF DT15.2, art. 68.7 en la redacción a 31-12-2014] Base imponible a partir de la cual la base
  máxima empieza a reducirse: 17.707,20 €. -/
  umbralReduccion : Centimos := eurosC 17707 20
  /-- [LIRPF DT15.2, art. 68.7 en la redacción a 31-12-2014] Coeficiente de reducción de la base máxima
  por cada euro de exceso sobre el umbral, en diezmilésimas: 1,4125. -/
  coeficienteReduccion : Nat := 14125
  /-- [LIRPF DT15.2, art. 67.1 en la redacción a 31-12-2014] Parte de la deducción que minoraba la cuota
  íntegra estatal, en puntos básicos. -/
  parteEstatalPB : PuntosBasicos := 5000
  deriving Repr, DecidableEq

/-- [LIRPF DT15.2, art. 68.7 en la redacción a 31-12-2014] Base máxima de la deducción por alquiler:
9.040 €, reducida en 1,4125 por cada euro de base imponible que exceda de 17.707,20 €, de modo que se
anula en el límite de 24.107,20 €. -/
def baseMaximaAlquiler2014 (p : ParametrosAlquiler2014) (baseImponible : Centimos) : Centimos :=
  if baseImponible ≤ p.umbralReduccion then p.baseMaxima
  else p.baseMaxima - aplicarCoeficiente (baseImponible - p.umbralReduccion) p.coeficienteReduccion

/-- [LIRPF DT15.1] Datos del régimen transitorio de la deducción por alquiler de la vivienda habitual. -/
structure AlquilerTransitorio where
  /-- [LIRPF DT15.1] Contrato de arrendamiento celebrado con anterioridad a 1 de enero de 2015. -/
  contratoAntes2015 : Bool := true
  /-- [LIRPF DT15.1] Cantidades satisfechas por el alquiler antes de 1 de enero de 2015. -/
  cantidadesAntes2015 : Bool := true
  /-- [LIRPF DT15.1] Tuvo derecho a la deducción por alquiler en un período devengado antes de 1 de
  enero de 2015. -/
  tuvoDerechoAntes2015 : Bool := true
  /-- [LIRPF DT15.3] Aplica la deducción del art. 68.6 por esa misma vivienda en el mismo período. -/
  aplicaDeduccion686 : Bool := false
  /-- Base imponible del contribuyente. -/
  baseImponible : Centimos := 0
  /-- Cantidades satisfechas por el alquiler de la vivienda habitual. -/
  importeAlquiler : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF DT15.1 y DT15.3] Requisitos del régimen transitorio: contrato y cantidades anteriores a
2015, derecho ejercitado antes de esa fecha y no aplicar la deducción del art. 68.6 por la misma
vivienda. -/
def AlquilerTransitorio.cumple (a : AlquilerTransitorio) : Bool :=
  a.contratoAntes2015 && a.cantidadesAntes2015 && a.tuvoDerechoAntes2015 && !a.aplicaDeduccion686

/-- [LIRPF DT15.2] Deducción por alquiler del régimen transitorio: el porcentaje del art. 68.7 en la
redacción a 31 de diciembre de 2014 sobre las cantidades satisfechas, con su base máxima y el límite
de base imponible. -/
def deduccionAlquilerTransitorio (a : AlquilerTransitorio)
    (p : ParametrosAlquiler2014 := {}) : Centimos :=
  if a.cumple && decide (a.baseImponible < p.limiteBaseImponible) then
    aplicarPB (minCentimos a.importeAlquiler (baseMaximaAlquiler2014 p a.baseImponible)) p.porcentaje
  else 0

/-- [LIRPF DT15.2, art. 67.1 en la redacción a 31-12-2014] Parte de la deducción transitoria que
minoraba la cuota íntegra estatal. -/
def deduccionAlquilerTransitorioEstatal (a : AlquilerTransitorio)
    (p : ParametrosAlquiler2014 := {}) : Centimos :=
  aplicarPB (deduccionAlquilerTransitorio a p) p.parteEstatalPB

example : baseMaximaAlquiler2014 {} (eurosC 17707 20) = euros 9040 := by decide
example : baseMaximaAlquiler2014 {} (eurosC 24107 20) = 0 := by decide
example : baseMaximaAlquiler2014 {} (euros 20000) = 580142 := by decide
example : deduccionAlquilerTransitorio { importeAlquiler := euros 10000, baseImponible := euros 15000 } =
    eurosC 908 52 := by decide
example :
    deduccionAlquilerTransitorio
      { importeAlquiler := euros 10000, baseImponible := euros 15000,
        aplicaDeduccion686 := true } = 0 := by decide
example :
    deduccionAlquilerTransitorio
      { importeAlquiler := euros 10000, baseImponible := euros 15000,
        contratoAntes2015 := false } = 0 := by decide
example :
    deduccionAlquilerTransitorio
      { importeAlquiler := euros 10000, baseImponible := eurosC 24107 20 } = 0 := by decide

/-- [LIRPF DT15.2, art. 68.7 en la redacción a 31-12-2014] La base máxima llega a cero justo en el
límite de base imponible: los dos umbrales de la redacción a la que remite la DT 15.ª son coherentes
entre sí. -/
theorem baseMaximaAlquiler2014_enLimite :
    baseMaximaAlquiler2014 {} (eurosC 24107 20) = 0 := by
  decide

/-- [LIRPF DT15.3] Quien aplica la deducción del art. 68.6 por la misma vivienda no puede aplicar el
régimen transitorio: las dos deducciones son incompatibles. -/
theorem alquilerTransitorio_incompatible (a : AlquilerTransitorio)
    (h : a.aplicaDeduccion686 = true) (p : ParametrosAlquiler2014) :
    deduccionAlquilerTransitorio a p = 0 := by
  have hc : a.cumple = false := by
    simp [AlquilerTransitorio.cumple, h]
  simp [deduccionAlquilerTransitorio, hc]

/-- [LIRPF DT15.1] Sin contrato anterior a 1 de enero de 2015 no hay régimen transitorio. -/
theorem alquilerTransitorio_contrato (a : AlquilerTransitorio)
    (h : a.contratoAntes2015 = false) (p : ParametrosAlquiler2014) :
    deduccionAlquilerTransitorio a p = 0 := by
  have hc : a.cumple = false := by
    simp [AlquilerTransitorio.cumple, h]
  simp [deduccionAlquilerTransitorio, hc]

/-! ## DT 18.ª. Régimen transitorio de la deducción por inversión en vivienda habitual -/

/-- Parámetros de la redacción a 31 de diciembre de 2012 de los arts. 68.1 y 78, a la que remite la
DT 18.ª.2: base máxima de 9.040 € y un 15 % repartido al 50 % entre las dos cuotas.
El art. 77.1 que cita la disposición es el que resta el tramo autonómico de la cuota íntegra
autonómica; el porcentaje que lo fija está en el art. 78.2.a), y el art. 78.1 lo deja en manos de la
Comunidad Autónoma, que es por lo que se recibe como parámetro.
Fuente: arts. 68.1.1.º, 77.1.a), 78.1 y 78.2.a) de la versión consolidada publicada el 31 de octubre
de 2012 (https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20121031&tn=1), la última en vigor el
31 de diciembre de 2012: «Los contribuyentes podrán deducirse el 7,5 por ciento ... La base máxima de
esta deducción será de 9.040 euros anuales» (68.1.1.º) y, para el tramo autonómico, «si la Comunidad
Autónoma no hubiese aprobado los porcentajes ... serán de aplicación los siguientes: a) Con carácter
general el 7,5 por ciento» (78.2.a). La supresión del art. 68.1 por la Ley 16/2012, de 27 de
diciembre, tiene efectos desde el 1 de enero de 2013, de modo que la redacción del 31 de diciembre de
2012 es la anterior. -/
structure ParametrosVivienda2012 where
  /-- [LIRPF DT18.2, art. 68.1 en la redacción a 31-12-2012] Base máxima de la deducción: 9.040 €. -/
  baseMaxima : Centimos := euros 9040
  /-- [LIRPF DT18.2, art. 68.1 en la redacción a 31-12-2012] Porcentaje que minoraba la cuota íntegra
  estatal: 7,5 %. -/
  porcentajeEstatal : PuntosBasicos := 750
  /-- [LIRPF DT18.2, art. 78.2.a) en la redacción a 31-12-2012] Porcentaje que minoraba la cuota
  íntegra autonómica: 7,5 %, salvo que la Comunidad Autónoma hubiera aprobado otro (art. 78.1). -/
  porcentajeAutonomico : PuntosBasicos := 750
  deriving Repr, DecidableEq

/-- [LIRPF DT18.1] Datos del régimen transitorio de la deducción por inversión en vivienda habitual. -/
structure InversionViviendaHabitual where
  /-- [LIRPF DT18.1.a)] Vivienda habitual adquirida con anterioridad a 1 de enero de 2013. -/
  adquisicionAntes2013 : Bool := true
  /-- [LIRPF DT18.1.a)] Cantidades satisfechas antes de 1 de enero de 2013 para su construcción. -/
  cantidadesAntes2013 : Bool := true
  /-- [LIRPF DT18.1, último párrafo] Practicó la deducción por inversión en vivienda habitual en un
  período devengado antes de 1 de enero de 2013. -/
  practicoDeduccionAntes2013 : Bool := true
  /-- [LIRPF DT18.1, último párrafo] Le resultó de aplicación el art. 68.1.2.ª en su redacción vigente a
  31 de diciembre de 2012 —las cantidades depositadas en cuentas vivienda destinadas a la primera
  adquisición o rehabilitación de la vivienda habitual—, supuesto en que no se exige haber practicado
  la deducción antes de 2013.
  Interpretación: el art. 68.1.2.ª en la redacción a 31-12-2012 es la regla de las cuentas vivienda.
  Caso: quien abrió una cuenta vivienda en 2010, depositó cantidades hasta 2012 y no practicó la
  deducción antes de 2013 accede al régimen transitorio; sin esa excepción quedaría fuera.
  Fuente: LIRPF DT 18.ª.1, último párrafo, y DT 18.ª.4 (BOE-A-2006-20764), que regula la regularización
  de las cantidades depositadas en cuentas vivienda y presupone esa correspondencia. -/
  aplicoCuentaViviendaAnterior : Bool := false
  /-- [LIRPF DT18.1.b) y c)] Las cantidades se destinaron a obras de rehabilitación, ampliación o
  adecuación por discapacidad. -/
  obrasORehabilitacion : Bool := false
  /-- [LIRPF DT18.1.b) y c)] Las obras están terminadas antes de 1 de enero de 2017. -/
  obrasTerminadasAntes2017 : Bool := false
  /-- Cantidades satisfechas en el período por la adquisición, construcción o obras. -/
  importeSatisfecho : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF DT18.1] Requisitos del régimen transitorio, incluido que las obras de rehabilitación,
ampliación o adecuación por discapacidad estén terminadas antes de 1 de enero de 2017 y la excepción del
último párrafo: no hace falta haber practicado la deducción antes de 2013 cuando resultó de aplicación
el art. 68.1.2.ª en su redacción a 31 de diciembre de 2012. -/
def InversionViviendaHabitual.cumple (a : InversionViviendaHabitual) : Bool :=
  (a.adquisicionAntes2013 || a.cantidadesAntes2013) &&
    (a.practicoDeduccionAntes2013 || a.aplicoCuentaViviendaAnterior) &&
    (!a.obrasORehabilitacion || a.obrasTerminadasAntes2017)

/-- [LIRPF DT18.2] Base de la deducción por inversión en vivienda habitual del régimen transitorio, con
el límite de 9.040 €. -/
def baseInversionVivienda (a : InversionViviendaHabitual)
    (p : ParametrosVivienda2012 := {}) : Centimos :=
  minCentimos a.importeSatisfecho p.baseMaxima

/-- [LIRPF DT18.2, art. 68.1 en la redacción a 31-12-2012] Deducción que minoraba la cuota íntegra
estatal: el 7,5 % de la base. -/
def deduccionViviendaEstatal (a : InversionViviendaHabitual)
    (p : ParametrosVivienda2012 := {}) : Centimos :=
  if a.cumple then aplicarPB (baseInversionVivienda a p) p.porcentajeEstatal else 0

/-- [LIRPF DT18.2, art. 77.1 en la redacción a 31-12-2012] Deducción que minoraba la cuota íntegra
autonómica: el 7,5 % de la base. -/
def deduccionViviendaAutonomica (a : InversionViviendaHabitual)
    (p : ParametrosVivienda2012 := {}) : Centimos :=
  if a.cumple then aplicarPB (baseInversionVivienda a p) p.porcentajeAutonomico else 0

/-- [LIRPF DT18.2] Deducción total del régimen transitorio por inversión en vivienda habitual: el 15 %
de la base, repartido entre las dos cuotas. -/
def deduccionViviendaTotal (a : InversionViviendaHabitual) (p : ParametrosVivienda2012 := {}) :
    Centimos :=
  deduccionViviendaEstatal a p + deduccionViviendaAutonomica a p

/-- [LIRPF DT18.4] Las cantidades depositadas en cuentas vivienda antes de 2013, con el plazo de cuatro
años abierto, se suman a la cuota líquida del ejercicio 2012. -/
def regularizacionCuentaVivienda (deduccionesPracticadas : Centimos) (plazoAbierto : Bool) : Centimos :=
  if plazoAbierto then deduccionesPracticadas else 0

example : deduccionViviendaEstatal { importeSatisfecho := euros 20000 } = euros 678 := by decide
example : deduccionViviendaAutonomica { importeSatisfecho := euros 20000 } = euros 678 := by decide
example : deduccionViviendaTotal { importeSatisfecho := euros 20000 } = euros 1356 := by decide
example : deduccionViviendaTotal { importeSatisfecho := euros 4000 } = euros 600 := by decide
example : deduccionViviendaTotal { importeSatisfecho := euros 4000, practicoDeduccionAntes2013 := false } =
    0 := by decide
/-- [LIRPF DT18.1, último párrafo] Quien no practicó la deducción antes de 2013 sí accede al régimen
transitorio si le resultó de aplicación el art. 68.1.2.ª en su redacción a 31-12-2012 (cuenta vivienda). -/
example :
    deduccionViviendaTotal
      { importeSatisfecho := euros 4000, practicoDeduccionAntes2013 := false,
        aplicoCuentaViviendaAnterior := true } = euros 600 := by decide
example :
    deduccionViviendaTotal
      { importeSatisfecho := euros 4000, obrasORehabilitacion := true,
        obrasTerminadasAntes2017 := false } = 0 := by decide
example :
    deduccionViviendaTotal
      { importeSatisfecho := euros 4000, obrasORehabilitacion := true,
        obrasTerminadasAntes2017 := true } = euros 600 := by decide
example : regularizacionCuentaVivienda (euros 1000) true = euros 1000 := by decide
example : regularizacionCuentaVivienda (euros 1000) false = 0 := by decide

/-- [LIRPF DT18.2, arts. 68.1 y 77.1 en la redacción a 31-12-2012] La deducción total del régimen
transitorio es el 15 % de la base: 1.356 € como máximo sobre los 9.040 € de base máxima. -/
theorem deduccionViviendaEstatal_le (a : InversionViviendaHabitual) :
    deduccionViviendaEstatal a ≤ euros 678 := by
  unfold deduccionViviendaEstatal baseInversionVivienda
  split
  · exact Nat.le_trans (aplicarPB_monoBase 750 (minCentimos_le_der _ _))
      (by decide : aplicarPB (euros 9040) 750 ≤ euros 678)
  · exact Nat.zero_le _

/-- [LIRPF DT18.2, art. 77.1 en la redacción a 31-12-2012] La parte autonómica no supera el 7,5 % de
la base máxima: 678 €. -/
theorem deduccionViviendaAutonomica_le (a : InversionViviendaHabitual) :
    deduccionViviendaAutonomica a ≤ euros 678 := by
  unfold deduccionViviendaAutonomica baseInversionVivienda
  split
  · exact Nat.le_trans (aplicarPB_monoBase 750 (minCentimos_le_der _ _))
      (by decide : aplicarPB (euros 9040) 750 ≤ euros 678)
  · exact Nat.zero_le _

/-- [LIRPF DT18.2] La deducción total del régimen transitorio no supera el 15 % de la base máxima:
1.356 € anuales. -/
theorem deduccionViviendaTotal_le (a : InversionViviendaHabitual) :
    deduccionViviendaTotal a ≤ euros 1356 := by
  unfold deduccionViviendaTotal
  exact Nat.le_trans
    (Nat.add_le_add (deduccionViviendaEstatal_le a) (deduccionViviendaAutonomica_le a))
    (by decide : euros 678 + euros 678 ≤ euros 1356)

/-- [LIRPF DT18.1] Sin haber practicado la deducción antes de 2013 y sin la excepción del art. 68.1.2.ª
en su redacción a 31-12-2012 no se accede al régimen transitorio. -/
theorem inversionVivienda_sinDeduccionPrevia (a : InversionViviendaHabitual)
    (h : a.practicoDeduccionAntes2013 = false) (hc : a.aplicoCuentaViviendaAnterior = false) :
    deduccionViviendaTotal a = 0 := by
  have hcumple : a.cumple = false := by
    simp [InversionViviendaHabitual.cumple, h, hc]
  simp [deduccionViviendaTotal, deduccionViviendaEstatal, deduccionViviendaAutonomica, hcumple]

/-! ## Propuestas para el núcleo -/

/-- Propuestas para el núcleo.

* `eurosC` (importe en euros y céntimos) y `aplicarCoeficiente` (multiplicador en diezmilésimas en
  lugar de porcentaje) son utilidades aritméticas que necesitarán los módulos de IRPF que traten
  umbrales con céntimos —base máxima de la deducción por alquiler de los arts. 68.6 y DT 15.ª—, igual
  que `LeyEspanola.IRPF.Tipos` alberga `euros` y `aplicarPB`. Deberían subir a `Tipos` cuando un
  segundo módulo las necesite.
* `pierdeDeduccionDa58` no es específico de la DA 58.ª: expresa la pérdida de una deducción
  practicada por afectación posterior a una actividad económica, regla que comparten la DA 58.ª.4 y
  la DA 62.ª.4. Si aparece una tercera, conviene un `DeduccionPerdidaPorAfectacion` común.
* Los `Criterios` de este módulo (límite conjunto del art. 69.1, redondeo de la DA 48.ª y los 30 días
  cotizados del art. 81.1) son decisiones de cálculo, no bifurcaciones de la CE: no hay nada que
  subir a `Nucleo/` mientras no se formalicen más normas tributarias. -/
def propuestasNucleo : String :=
  "eurosC, aplicarCoeficiente y pierdeDeduccionDa58 son candidatos a Nucleo/"
