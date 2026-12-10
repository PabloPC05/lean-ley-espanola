import LeyEspanola.Territorial.ISDyIPAutonomico

/-!
# Capa autonómica del ISD y del Impuesto sobre el Patrimonio: las diez Comunidades restantes

`LeyEspanola.Territorial.ISDyIPAutonomico` formaliza la capa paramétrica del Impuesto sobre
Sucesiones y Donaciones (ISD) y del Impuesto sobre el Patrimonio (IP) y la instancia para Madrid,
Galicia, Cataluña, Andalucía y Comunitat Valenciana. Este módulo cierra el mapa de régimen común con
las diez Comunidades que faltan —**Aragón, Principado de Asturias, Illes Balears, Canarias,
Cantabria, Castilla-La Mancha, Castilla y León, Extremadura, Región de Murcia y La Rioja**— y añade
las piezas que esas diez obligan a modelar y que las cinco primeras no necesitaban: el **límite
conjunto** de la reducción (Aragón, Castilla y León), los **topes por edad** del Grupo I (Canarias),
el **requisito de edad del colateral** (Cantabria) y la **bonificación de nivelación con el ITSGF**
(Cantabria, Región de Murcia y La Rioja), además de la bonificación plana del 100 por 100
(Extremadura).

Se formaliza:

* el vínculo de parentesco con el Grupo III partido en tres, como lo parten estas diez normas: el
  hermano (colateral de segundo grado por consanguinidad) se separa del resto, porque Aragón le da
  15.000 € y Cantabria 25.000 € y una bonificación del 50 por 100 que no alcanzan a tíos y sobrinos
  ([LISD 20.2.a]); y los colaterales de tercer grado por consanguinidad se separan de los parientes
  por afinidad, porque el art. 36 bis balear bonifica el 60 por 100 a los primeros y el 35 por 100 a
  los segundos;
* el **carácter** de cada reducción autonómica —propia o acumulable a la estatal, mejora o
  sustitutiva, y complemento hasta un tope conjunto—, con su predicado decidible;
* la reducción con **topes por edad** (Canarias: el tope del Grupo I baja de 138.650 € a 92.150 €,
  57.650 € y 40.400 € al cumplir diez, quince y dieciocho años) y con **requisito de edad del
  causahabiente** (Cantabria: el colateral solo reduce si es mayor de sesenta y cinco años);
* la reducción con **límite conjunto** (Aragón: 100 por 100 de la base con el tope de 500.000 €
  computando el resto de reducciones; Castilla y León: la reducción variable de la letra c) del
  art. 13.1, que completa 400.000 € por diferencia con las demás, que en el modelo absorbe las letras
  a) y b) —60.000 € y 60.000 € más 6.000 € por año menor de veintiuno— porque la suma reducida
  coincide);
* la bonificación autonómica **por escalón de base liquidable**, con los escalones en intervalos
  semiabiertos tal como los escribe el precepto (Castilla-La Mancha: 100, 95, 90, 85 y 80 por 100
  según la base liquidable, aplicada al conjunto de la cuota y no por tramos);
* la liquidación del ISD hasta la cuota efectiva, reutilizando la escala estatal ([LISD 21.2]) y el
  coeficiente multiplicador ([LISD 22.1], [LISD 22.2]) del módulo estatal;
* el mínimo exento autonómico del IP y sus dos diseños de bonificación: el porcentaje plano
  (Extremadura, 100 por 100) y la **nivelación con el ITSGF** (Cantabria, Región de Murcia y
  La Rioja), que bonifica la diferencia entre la cuota del Patrimonio y la del ITSGF;
* la interacción con el ITSGF: con la nivelación, la carga conjunta de los dos impuestos queda
  **exactamente en la cuota del ITSGF**, y con la bonificación plana del 100 por 100 también, de modo
  que los dos diseños solo cambian quién recauda;
* las diez instanciaciones de cada impuesto, con la norma autonómica citada en el docstring.

Normas que se citan ([LISD] y [LIP] son las del repositorio):

* Aragón: Decreto Legislativo 1/2005, de 26 de septiembre, texto refundido de tributos cedidos,
  arts. 131-5 (reducción del 100 por 100 con límite conjunto de 500.000 €, con «el carácter de
  propia» del apartado 1.c), 131-9 (mejora de 15.000 € para hermanos) y 131-12 (bonificación del
  99 por 100 de la cuota para los descendientes del Grupo I).
* Principado de Asturias: Decreto Legislativo 2/2014, de 22 de octubre, art. 17 (mejora de la
  reducción de los grupos I y II hasta 300.000 €).
* Illes Balears: Decreto Legislativo 1/2014, de 6 de junio, arts. 20.2 y 21 (reducciones de 25.000 €,
  25.000 € más 6.250 € por año menor de veintiuno con tope de 50.000 € y 8.000 €, declaradas
  mejoras de las estatales), art. 34 (cuota íntegra corregida, sobre la que se calculan las
  bonificaciones), art. 36 (bonificación del 100 por 100 de la cuota para los grupos I y II) y
  art. 36 bis (bonificación del 60 por 100 para los colaterales de segundo y tercer grado por
  consanguinidad y del 35 por 100 para el resto del Grupo III, añadido por el Decreto-ley 4/2023 y
  con el apartado 1 en la redacción de la disposición final 2.9 de la Ley 6/2025).
* Canarias: Decreto Legislativo 1/2009, de 21 de abril, art. 20 (reducción por parentesco, que
  sustituye a la estatal, con topes por edad en el Grupo I) y art. 24 ter (bonificación del 99,9 por
  100 para los grupos I, II y III, añadido por el Decreto-ley 5/2023, de 4 de septiembre).
* Cantabria: Decreto Legislativo 62/2008, de 19 de junio, art. 5 (mejora de la reducción por
  parentesco: 50.000 € más 5.000 € por año menor de veintiuno en el Grupo I, 50.000 € en el Grupo II,
  25.000 € para el colateral de segundo grado por consanguinidad y 8.000 € para el resto del Grupo
  III, con el párrafo final del apartado 5 del art. 5.A) exigiendo al colateral ser mayor de sesenta
  y cinco años y haber convivido dos años con el causante) y art. 8 (bonificación del 100 por 100 para
  los grupos I y II y del 50 por 100 para los colaterales de segundo grado por consanguinidad desde el
  1 de enero de 2024, por la Ley 3/2023).
* Castilla-La Mancha: Ley 8/2013, de 21 de noviembre, de Medidas Tributarias, art. 17.1 (bonificación
  del 100, 95, 90, 85 y 80 por 100 de la cuota para los grupos I y II según la base liquidable, con
  los escalones en intervalos semiabiertos).
* Castilla y León: Decreto Legislativo 1/2013, de 12 de septiembre, art. 13.1 (60.000 € en la letra
  a), 60.000 € más 6.000 € por año menor de veintiuno en la letra b) y la reducción variable de la
  letra c) que completa 400.000 € por diferencia con el resto de reducciones) y art. 17 bis
  (bonificación del 99 por 100 para los grupos I y II, de la Ley 3/2021).
* Extremadura: Decreto Legislativo 1/2018, de 10 de abril, art. 17 (mejora de 500.000 € para los
  causahabientes de los grupos I y II, en la redacción de la disposición final 1.5 de la Ley 1/2024,
  de 5 de febrero, vigente desde el 1 de enero de 2024) y art. 20 (bonificación del 99 por 100 para
  los grupos I y II).
* Región de Murcia: Decreto Legislativo 1/2010, de 5 de noviembre, art. 3 (deducción autonómica del
  99 por 100 de la cuota para los grupos I y II, sin reducción propia por parentesco).
* La Rioja: Ley 10/2017, de 27 de octubre, art. 37.2 (deducción del 99 por 100 de la cuota para los
  grupos I y II en las adquisiciones «mortis causa»).

Impuesto sobre el Patrimonio: el mínimo exento se toma del Manual práctico de Patrimonio 2025 de la
AEAT, que lo fija en 700.000 € salvo en Illes Balears (3.000.000 €, disposición final 2.13 de la
Ley 12/2023, de 29 de diciembre) y Extremadura (500.000 €, art. 14 del Decreto Legislativo 1/2018);
la bonificación, de la misma fuente y de la norma autonómica de cada Comunidad (art. 15 bis del
texto refundido extremeño; art. 4 bis y disposición adicional tercera del cántabro; disposición
transitoria segunda del murciano; arts. 33 bis y disposición adicional cuarta de la Ley 10/2017
riojana).

Simplificaciones:

* Solo se modela el parentesco con el causante: quedan fuera las reducciones por vivienda habitual,
  empresa familiar, discapacidad, seguros de vida, patrimonio cultural y donaciones en metálico de
  cada Comunidad, que tienen requisitos propios.
  Caso: en Cantabria un hijo que hereda la vivienda habitual del causante suma a los 50.000 € del
  art. 5 una reducción del 95 por 100 del valor del inmueble; el modelo solo aplica los 50.000 €.
  Fuente: Decreto Legislativo 62/2008, art. 5.
* El límite conjunto de Aragón y la reducción por diferencia de Castilla y León se calculan con la
  reducción estatal del art. 20.2.a) LISD como único «resto de reducciones»; las demás reducciones
  del contribuyente (vivienda, empresa, seguros) no se computan.
  Caso: en Aragón una herencia de 600.000 € a un hijo con una reducción de vivienda de 100.000 € reduce
  384.043,13 € por el art. 131-5 y no 484.043,13 €, porque el resto de reducciones ya son 115.956,87 €;
  el modelo reduce 484.043,13 €.
  Fuente: Decreto Legislativo 1/2005, art. 131-5.1.a) y b).
* Las escalas propias no se transcriben: el ISD se liquida siempre con la tarifa estatal del
  art. 21.2 LISD y el IP con la del art. 30.2 LIP. Quedan fuera las de Asturias (art. 21 del
  Decreto Legislativo 2/2014), Illes Balears (art. 9 del Decreto Legislativo 1/2014) y Extremadura
  (art. 15 del Decreto Legislativo 1/2018), y también las dos que reproducen exactamente la estatal y
  por eso no cambian ningún resultado: la del ISD de Cantabria (art. 6.1 del Decreto Legislativo
  62/2008) y la del IP de la Región de Murcia (art. 13 del Decreto Legislativo 1/2010).
  Caso: un patrimonio de 3.500.000 € en Extremadura tributa con la tarifa estatal, cuyo tipo máximo
  es el 3,5 por 100, y no con la extremeña, que llega al 3,75 por 100.
  Fuente: Decreto Legislativo 1/2018, art. 15; Decreto Legislativo 62/2008, art. 6.1;
  Decreto Legislativo 1/2010, art. 13, y Ley 19/1991, art. 30.2.
* Las reducciones del art. 13.1.a) y b) de Castilla y León no se transcriben por separado: el modelo
  las suma a la reducción variable de la letra c) en un único importe de 400.000 € que se completa con
  la reducción estatal. La suma reducida coincide con la del texto, porque la letra c) se define
  precisamente como 400.000 € menos las letras a) y b) y menos las reducciones estatales.
  Caso: un hijo de treinta años que hereda 500.000 € aplica 60.000 € por la letra a) y 324.043,13 € por
  la letra c); el modelo aplica 384.043,13 € de una sola vez y deja la misma base liquidable de
  100.000 €.
  Fuente: Decreto Legislativo 1/2013, art. 13.1.a) y c).
* El art. 36 bis balear exige, para la bonificación del 60 por 100, que el colateral de segundo o
  tercer grado por consanguinidad no concurra con descendientes o adoptados del causante —salvo que
  concurra con ellos desheredados—; el modelo no lleva la concurrencia como dato de la adquisición y
  aplica el 60 por 100 a los colaterales por consanguinidad en todo caso.
  Caso: un hermano que hereda junto a un hijo no desheredado del causante baja al 35 por 100; el modelo
  le sigue dando el 60 por 100.
  Fuente: Decreto Legislativo 1/2014, art. 36 bis.1.
* El párrafo final del art. 5.A) cántabro exige al colateral, además de ser mayor de sesenta y cinco
  años, haber convivido con el causante como mínimo los dos años anteriores a su muerte, sin contar el
  tiempo que el causante hubiera residido en un centro de atención a personas mayores inmediatamente
  antes del fallecimiento. El modelo solo lleva la edad, porque la convivencia es un hecho de la
  adquisición que `AdquisicionISD` no recoge, igual que la permanencia de la vivienda habitual.
  Caso: un hermano de setenta años que no convivió con el causante solo tiene la reducción estatal; el
  modelo le aplica los 25.000 € del art. 5.A).1.c) y la bonificación del 50 por 100 del art. 8.
  Fuente: Decreto Legislativo 62/2008, art. 5.A).5.
* El mínimo exento autonómico del IP en obligación real se gobierna por el criterio
  `minimoAutonomicoParaNoResidentes` del módulo anterior, fijado en `false` por defecto (art. 28.Tres
  LIP: los 700.000 € estatales del art. 28.Dos). Además, las dos normas autonómicas con mínimo propio
  que este módulo instancia limitan expresamente su mínimo a la obligación personal: el art. 8 balear,
  a «los sujetos pasivos por obligación personal de contribuir que residen habitualmente en las Illes
  Balears», y el art. 14.1 extremeño, que se abre con «en el supuesto de obligación personal». Con el
  criterio en `true` (disposición adicional cuarta LIP), se aplica el mínimo autonómico cuando la
  mayoría de los bienes radica en la Comunidad.
  Caso: un no residente con 800.000 € de bienes, 500.000 € de ellos en Extremadura, tiene una base
  liquidable de 100.000 € con el criterio por defecto (`false`) y de 300.000 € con el criterio en
  `true`.
  Fuente: Ley 19/1991, arts. 28.Dos, 28.Tres y disposición adicional cuarta; Decreto Legislativo
  1/2014, art. 8, y Decreto Legislativo 1/2018, art. 14.1.
* La corrección del error de salto del art. 22.2 LISD no se aplica, igual que en el módulo de las
  cinco primeras Comunidades: la cuota se toma sin corregir.
  Caso: con una cuota íntegra de 1.000 € y 402.753,11 € de patrimonio preexistente, el Grupo III pasa
  de coeficiente 2,0000 a 2,1000 y la corrección rebaja 25 €; el modelo cobra los 2.100 €.
  Fuente: LISD art. 22.2.
* En el Impuesto sobre el Patrimonio, la nivelación con el ITSGF se calcula con las cuotas íntegras
  de los dos impuestos antes del límite conjunto del art. 31 LIP y del art. 3.Doce de la Ley 38/2022,
  que el módulo estatal deja fuera de su ámbito.
  Caso: un contribuyente cuya suma de cuotas del IRPF, del Patrimonio y del ITSGF supera el 60 por 100
  de las bases imponibles del IRPF ve reducidas ambas cuotas por esos límites y la nivelación se
  calcula aquí sobre las cuotas sin limitar.
  Fuente: Ley 19/1991, art. 31; Ley 38/2022, art. 3.Doce.
* La nivelación de Cantabria se modela con la fórmula general de diferencia entre cuotas, que es
  equivalente a la regla del art. 4 bis (100 por 100 si el patrimonio neto, descontado el mínimo, no
  supera 3.000.000 €, y diferencia de cuotas en otro caso) porque por debajo de ese umbral la cuota
  del ITSGF es cero.
  Caso: un patrimonio de 3.500.000 € deja una base liquidable de 2.800.000 € y el ITSGF no devenga
  cuota, de modo que la diferencia bonifica todo el Patrimonio y el contribuyente no paga nada.
  Fuente: Decreto Legislativo 62/2008, art. 4 bis y disposición adicional tercera; Ley 38/2022,
  art. 3.Nueve y 3.Once.

No formalizado:

- Las tarifas propias de Asturias, Illes Balears y Extremadura en el ISD y de sus Impuestos sobre el
  Patrimonio no se formalizan: son tablas de tramos que sustituyen a las estatales y este módulo
  liquida con las estatales, como se explica en las simplificaciones.
- La bonificación del art. 17.2 de la Ley 8/2013 manchega, del 95 por 100 para los sujetos pasivos con
  un grado de discapacidad igual o superior al 65 por 100, no se formaliza: depende de la discapacidad
  y no del parentesco.
- Las deducciones autonómicas de la cuota del IP por patrimonio protegido de personas con
  discapacidad (Aragón, 99 por 100 con límite de 300.000 €), por bienes de consumo cultural (Illes
  Balears, 90 por 100) y por patrimonio protegido en Asturias no se formalizan: dependen de la
  titularidad de bienes concretos y no del nivel de patrimonio ni del parentesco.
- Las reducciones de los arts. 131-5.2, 131-5.3, 131-5.5, 131-5.6 y 131-5.7 del texto refundido
  aragonés —el incremento de 150.000 € por cada hijo menor del cónyuge, el cómputo conjunto por línea
  recta descendente, el límite de 575.000 € por discapacidad y las minoraciones por donaciones previas—
  no se formalizan: son especialidades del límite conjunto que dependen de hechos de la adquisición
  que este módulo no recoge.
- Las bonificaciones del ISD en las adquisiciones «inter vivos» de cada Comunidad quedan fuera del
  módulo, que se limita a las adquisiciones «mortis causa», que son las que gradúan las reducciones
  por parentesco que se comparan aquí.
-/

namespace LeyEspanola.Territorial.ISDyIPAutonomicoResto

open LeyEspanola.ISD (Centimos PuntosBasicos euros eurosC restarTruncado minCentimos maxCentimos
  aplicarPuntosBasicos minCentimos_le_izq minCentimos_le_der)
open LeyEspanola.ISD.SucesionesYDonaciones (GrupoParentesco cuotaTributaria cuotaIntegraEstatal
  baseLiquidable)
open LeyEspanola.Territorial.ISDyIPAutonomico (Reduccion Bonificacion Criterios Parentesco
  AdquisicionISD cuotaITSGF cuotaComplementariaGF cargaConjunta)
open LeyEspanola.Patrimonio (Saldo Tramo)
open LeyEspanola.Patrimonio.ImpuestoPatrimonio (Obligacion MinimoExentoEstatal)

/-! ## Comunidades y vínculos de parentesco -/

/-- Las diez Comunidades Autónomas de régimen común que este módulo instancia, además de las cinco
que ya instancia `LeyEspanola.Territorial.ISDyIPAutonomico`. -/
inductive ComunidadResto where
  | aragon
  | asturias
  | balears
  | canarias
  | cantabria
  | castillaLaMancha
  | castillaYLeon
  | extremadura
  | murcia
  | rioja
  deriving DecidableEq, Repr, Inhabited

/-- Lista de las diez Comunidades, para contar y recorrer el mapa sin depender del orden de las
declaraciones. -/
def comunidadesDelResto : List ComunidadResto :=
  [.aragon, .asturias, .balears, .canarias, .cantabria, .castillaLaMancha, .castillaYLeon,
   .extremadura, .murcia, .rioja]

/-- Las Comunidades de este módulo son diez, que sumadas a las cinco del módulo anterior completan
las quince de régimen común. -/
theorem las_comunidades_del_resto_son_diez : comunidadesDelResto.length = 10 := by decide

/-- No hay Comunidad repetida en la lista: cada una aparece una sola vez. -/
theorem las_comunidades_del_resto_no_se_repiten : comunidadesDelResto.Nodup := by decide

/-- Vínculo de parentesco con el causante, con el Grupo III partido en tres. Las diez normas de este
módulo distinguen dentro del Grupo III: el hermano —colateral de segundo grado por consanguinidad—
recibe una mejora de 15.000 € en Aragón (art. 131-9 del Decreto Legislativo 1/2005) y 25.000 € de
reducción más una bonificación del 50 por 100 en Cantabria (arts. 5 y 8 del Decreto Legislativo
62/2008), mejoras que no alcanzan a tíos y sobrinos; y el art. 36 bis del texto refundido de Illes
Balears bonifica el 60 por 100 a los colaterales de segundo y tercer grado **por consanguinidad** del
causante y el 35 por 100 a los parientes por afinidad del mismo grupo. -/
inductive ParentescoResto where
  /-- [LISD 20.2.a] Descendientes y adoptados menores de veintiún años: Grupo I. -/
  | descendienteMenor21
  /-- [LISD 20.2.a] Hijos y adoptados de veintiún años o más: Grupo II. -/
  | descendienteMayor21
  /-- [LISD 20.2.a] Nietos y demás descendientes de grado segundo o ulterior de veintiún años o más:
  Grupo II. -/
  | restoDescendientes
  /-- [LISD 20.2.a] Cónyuge: Grupo II. -/
  | conyuge
  /-- [LISD 20.2.a] Ascendientes y adoptantes: Grupo II. -/
  | ascendiente
  /-- [LISD 20.2.a] Hermanos: colaterales de segundo grado por consanguinidad, Grupo III. -/
  | hermano
  /-- [LISD 20.2.a] Tíos, sobrinos y demás colaterales de tercer grado por consanguinidad: Grupo III.
  -/
  | colateralTercerGrado
  /-- [LISD 20.2.a] Parientes por afinidad del Grupo III: suegros, yernos, nueras y cuñados. -/
  | afin
  deriving DecidableEq, Repr, Inhabited

/-- [LISD 20.2.a] Vínculo del módulo anterior en que cae cada vínculo refinado. -/
def ParentescoResto.aParentesco : ParentescoResto → Parentesco
  | .descendienteMenor21 => .descendienteMenor21
  | .descendienteMayor21 => .descendienteMayor21
  | .restoDescendientes => .restoDescendientes
  | .conyuge => .conyuge
  | .ascendiente => .ascendiente
  | .hermano => .colateralSegundoOTercerGrado
  | .colateralTercerGrado => .colateralSegundoOTercerGrado
  | .afin => .colateralSegundoOTercerGrado

/-- [LISD 20.2.a] Grupo de parentesco que determina el coeficiente multiplicador del art. 22.2. -/
def ParentescoResto.grupo (v : ParentescoResto) : GrupoParentesco := v.aParentesco.grupo

/-- [LISD 20.2.a] Los tres vínculos del Grupo III comparten grupo y, por tanto, coeficiente: la
separación entre hermanos, colaterales de tercer grado y parientes por afinidad es autonómica y no
altera el multiplicador estatal. -/
theorem los_tres_vinculos_del_grupo_iii_comparten_grupo :
    ParentescoResto.hermano.grupo = .iii ∧ ParentescoResto.colateralTercerGrado.grupo = .iii ∧
      ParentescoResto.afin.grupo = .iii := by
  decide

/-- [LISD 20.2.a] El cónyuge, el hijo de veintiún años o más, el nieto y el ascendiente son los cuatro
vínculos del Grupo II de este módulo. -/
theorem los_cuatro_vinculos_del_grupo_ii :
    ParentescoResto.descendienteMayor21.grupo = .ii ∧
      ParentescoResto.restoDescendientes.grupo = .ii ∧
        ParentescoResto.conyuge.grupo = .ii ∧ ParentescoResto.ascendiente.grupo = .ii := by
  decide

/-! ## Reducciones: propias, mejoras y límites conjuntos -/

/-- Tope de la reducción según la edad del causahabiente: primer par cuyo límite de edad supera la
edad del adquirente. Canarias gradúa así el Grupo I (art. 20.a del Decreto Legislativo 1/2009). -/
def topePorEdad : List (Nat × Centimos) → Nat → Option Centimos
  | [], _ => none
  | (hasta, tope) :: resto, edad => if edad < hasta then some tope else topePorEdad resto edad

/-- Reducción autonómica de la base del ISD. Envuelve la `Reduccion` del módulo anterior —importe
fijo, porcentaje de la base, añadido por año menor de veintiuno y tope— y le añade las tres piezas que
solo usan estas diez Comunidades: el tope que baja con la edad del causahabiente, la edad mínima que
la norma exige al causahabiente y el tope conjunto que la reducción comparte con el resto de
reducciones de la adquisición. -/
structure ReduccionResto where
  /-- Importe, porcentaje, añadido por edad y tope de la reducción propiamente dicha. -/
  importes : Reduccion := {}
  /-- Topes que dependen de la edad del causahabiente, de menor a mayor edad. -/
  topesPorEdad : List (Nat × Centimos) := []
  /-- Edad mínima del causahabiente para que la reducción se aplique; `none` si la norma no la exige.
  Cantabria exige que el pariente colateral sea mayor de sesenta y cinco años (art. 5.A del Decreto
  Legislativo 62/2008). -/
  requisitoDeEdad : Option Nat := none
  /-- Tope de la suma de esta reducción y del resto de reducciones de la adquisición. -/
  topeConjunto : Option Centimos := none
  deriving DecidableEq, Repr

/-- Reducción aplicable a una edad y una base antes del requisito de edad: la de la `Reduccion`
envuelta, recortada por el tope que corresponda a la edad. -/
def ReduccionResto.aplicarTope (x : ReduccionResto) (edad : Nat) (base : Centimos) : Centimos :=
  match topePorEdad x.topesPorEdad edad with
  | none => x.importes.aplicar edad base
  | some t => minCentimos (x.importes.aplicar edad base) t

/-- Reducción aplicable a una edad y una base: nada si el causahabiente no alcanza la edad mínima que
la norma exige, y en otro caso la reducción recortada por el tope que corresponda a la edad. -/
def ReduccionResto.aplicar (x : ReduccionResto) (edad : Nat) (base : Centimos) : Centimos :=
  match x.requisitoDeEdad with
  | some minimo => if edad < minimo then 0 else x.aplicarTope edad base
  | none => x.aplicarTope edad base

/-- [LISD 20.1] Reducción aplicable cuando la Comunidad fija un tope conjunto: la reducción se recorta
para que, sumada al resto de reducciones de la adquisición, no pase del tope, y no se aplica si el
resto ya lo alcanza. -/
def ReduccionResto.aplicarCon (x : ReduccionResto) (resto edad base : Centimos) : Centimos :=
  match x.topeConjunto with
  | some t => if resto < t then minCentimos (x.aplicar edad base) (t - resto) else 0
  | none => x.aplicar edad base

/-- Sin requisito de edad ni topes por edad, la reducción es la de la `Reduccion` envuelta. -/
theorem ReduccionResto.aplicar_sin_requisitos (x : ReduccionResto) (h : x.topesPorEdad = [])
    (hr : x.requisitoDeEdad = none) (edad : Nat) (base : Centimos) :
    x.aplicar edad base = x.importes.aplicar edad base := by
  unfold ReduccionResto.aplicar
  rw [hr]
  unfold ReduccionResto.aplicarTope
  rw [h]
  simp [topePorEdad]

/-- Por debajo de la edad mínima que la norma exige al causahabiente, la reducción no se aplica. -/
theorem ReduccionResto.aplicar_cero_bajo_el_requisito (x : ReduccionResto) (minimo edad : Nat)
    (base : Centimos) (h : x.requisitoDeEdad = some minimo) (he : edad < minimo) :
    x.aplicar edad base = 0 := by
  unfold ReduccionResto.aplicar
  rw [h]
  dsimp only
  rw [ite_eq_left he]

/-- Alcanzada la edad mínima que la norma exige al causahabiente, el requisito no altera la reducción. -/
theorem ReduccionResto.aplicar_sobre_el_requisito (x : ReduccionResto) (minimo edad : Nat)
    (base : Centimos) (h : x.requisitoDeEdad = some minimo) (he : minimo ≤ edad) :
    x.aplicar edad base = x.aplicarTope edad base := by
  unfold ReduccionResto.aplicar
  rw [h]
  dsimp only
  rw [ite_eq_right (Nat.not_lt.mpr he)]

/-- El tope por edad y el requisito de edad solo pueden rebajar la reducción, nunca aumentarla. -/
theorem ReduccionResto.aplicar_le_importes (x : ReduccionResto) (edad : Nat) (base : Centimos) :
    x.aplicar edad base ≤ x.importes.aplicar edad base := by
  unfold ReduccionResto.aplicar
  split
  · split
    · exact Nat.zero_le _
    · unfold ReduccionResto.aplicarTope
      split
      · exact Nat.le_refl _
      · exact minCentimos_le_izq _ _
  · unfold ReduccionResto.aplicarTope
    split
    · exact Nat.le_refl _
    · exact minCentimos_le_izq _ _

/-- Sin tope conjunto, la reducción no mira el resto de reducciones de la adquisición. -/
theorem ReduccionResto.aplicarCon_sin_tope (x : ReduccionResto) (h : x.topeConjunto = none)
    (resto edad : Nat) (base : Centimos) : x.aplicarCon resto edad base = x.aplicar edad base := by
  unfold ReduccionResto.aplicarCon
  rw [h]

/-- El tope conjunto no se supera: si el resto de reducciones no llega al tope, la suma del resto y de
la reducción autonómica se queda en el tope o por debajo. -/
theorem ReduccionResto.resto_mas_aplicarCon_le_tope (x : ReduccionResto) (resto edad base t : Centimos)
    (h : x.topeConjunto = some t) (hr : resto < t) :
    resto + x.aplicarCon resto edad base ≤ t := by
  unfold ReduccionResto.aplicarCon
  rw [h]
  dsimp only
  rw [ite_eq_left hr]
  calc resto + minCentimos (x.aplicar edad base) (t - resto)
      ≤ resto + (t - resto) := Nat.add_le_add_left (minCentimos_le_der _ _) _
    _ = t := Nat.add_sub_cancel' (Nat.le_of_lt hr)

/-- Con el tope conjunto ya alcanzado por el resto de reducciones, la Comunidad no reduce nada. -/
theorem ReduccionResto.aplicarCon_cero_si_el_resto_alcanza_el_tope (x : ReduccionResto)
    (resto edad base t : Centimos) (h : x.topeConjunto = some t) (hr : t ≤ resto) :
    x.aplicarCon resto edad base = 0 := by
  unfold ReduccionResto.aplicarCon
  rw [h]
  dsimp only
  rw [ite_eq_right (Nat.not_lt.mpr hr)]

/-- Carácter de la reducción autonómica respecto de la estatal: no hay reducción, se acumula a la
estatal (reducción propia), la sustituye (mejora) o completa hasta un tope conjunto. -/
inductive CaracterReduccion where
  /-- La Comunidad no aprueba reducción propia por parentesco. -/
  | ninguna
  /-- Reducción propia: se suma a la estatal ([LISD 20.2], párrafo final). -/
  | acumulable
  /-- Mejora: sustituye a la reducción estatal, que deja de restarse. -/
  | sustitutiva
  /-- La Comunidad fija un tope conjunto y reduce lo que falta para alcanzarlo. -/
  | complementoHastaUnTope
  deriving DecidableEq, Repr, Inhabited

/-- Carácter que la norma de cada Comunidad da a su reducción. -/
def ReduccionResto.caracter (x : ReduccionResto) : CaracterReduccion :=
  if x.topeConjunto.isSome then .complementoHastaUnTope
  else if x.importes = ({} : Reduccion) then .ninguna
  else if x.importes.sustituyeALaEstatal then .sustitutiva
  else .acumulable

/-- ¿La Comunidad deja que se reste también la reducción estatal? Es la distinción entre una
reducción **acumulable** —la estatal se computa y la autonómica se suma a ella, aunque un tope conjunto
pueda limitar el total— y una **sustitutiva** o mejora, en la que la estatal deja de restarse. -/
def ReduccionResto.acumulaLaEstatal (x : ReduccionResto) : Bool :=
  match x.importes.sustituyeALaEstatal with
  | true => false
  | false => if x.importes = ({} : Reduccion) then false else true

/-- Una reducción solo es sustitutiva si la Comunidad lo declara y no hay tope conjunto. -/
theorem ReduccionResto.sustitutiva_sin_topeConjunto (x : ReduccionResto)
    (h : x.caracter = .sustitutiva) : x.topeConjunto = none ∧ x.importes.sustituyeALaEstatal = true := by
  unfold ReduccionResto.caracter at h
  by_cases hc : x.topeConjunto.isSome
  · rw [ite_eq_left hc] at h; exact absurd h (by decide)
  · rw [ite_eq_right hc] at h
    by_cases hv : x.importes = ({} : Reduccion)
    · rw [ite_eq_left hv] at h; exact absurd h (by decide)
    · rw [ite_eq_right hv] at h
      by_cases hs : x.importes.sustituyeALaEstatal
      · exact ⟨Option.not_isSome_iff_eq_none.mp hc, hs⟩
      · rw [ite_eq_right hs] at h; exact absurd h (by decide)

/-- Una reducción sin importe ni topes es la posición de las Comunidades que no reducen por parentesco
en el vínculo: Región de Murcia, La Rioja y Castilla-La Mancha en todos ellos. -/
theorem ReduccionResto.caracter_neutra : ({} : ReduccionResto).caracter = .ninguna := by decide

/-- El carácter es decidible, para poder comprobarlo con `decide`. -/
instance (x : ReduccionResto) (c : CaracterReduccion) : Decidable (x.caracter = c) :=
  inferInstanceAs (Decidable (x.caracter = c))

/-! ## Bonificaciones: porcentaje único y escalón por base liquidable -/

/-- Bonificación por escalón de base liquidable: se toma el porcentaje del primer escalón cuyo límite
superior no alcanza la base liquidable, sin ponderar por tramos. Los escalones son intervalos
semiabiertos —«inferior a» el límite, y «igual o superior» a él para el siguiente—, de modo que la
base que coincide exactamente con un límite cae en el escalón siguiente. Es la técnica de
Castilla-La Mancha (art. 17.1 de la Ley 8/2013), que aplica un porcentaje único a toda la cuota según
el escalón en que cae la base liquidable. -/
def bonificacionPorTramo : List (Option Centimos × PuntosBasicos) → Centimos → PuntosBasicos
  | [], _ => 0
  | (fin, pb) :: resto, base =>
    match fin with
    | none => pb
    | some f => if base < f then pb else bonificacionPorTramo resto base

/-- Bonificación autonómica de la cuota del ISD: porcentaje único o escalón por base liquidable. -/
structure BonificacionResto where
  /-- Porcentaje único cuando no hay escalones. -/
  pb : PuntosBasicos := 0
  /-- Escalones de porcentaje según la base liquidable. -/
  tramos : List (Option Centimos × PuntosBasicos) := []
  deriving DecidableEq, Repr

/-- Porcentaje de bonificación que corresponde a una base liquidable. -/
def BonificacionResto.porcentaje (b : BonificacionResto) (base : Centimos) : PuntosBasicos :=
  match b.tramos with
  | [] => b.pb
  | tramos => bonificacionPorTramo tramos base

/-- Importe de la bonificación sobre la cuota, con la base liquidable que fija el escalón. -/
def BonificacionResto.importe (b : BonificacionResto) (base cuota : Centimos) : Centimos :=
  aplicarPuntosBasicos cuota (b.porcentaje base)

/-- Una bonificación sin porcentaje ni escalones no bonifica nada. -/
theorem BonificacionResto.neutra (base cuota : Centimos) :
    ({} : BonificacionResto).importe base cuota = 0 := by
  simp [BonificacionResto.importe, BonificacionResto.porcentaje, aplicarPuntosBasicos]

/-- El 100 por 100 deja la cuota en cero. -/
theorem BonificacionResto.cien_por_cien (base cuota : Centimos) :
    ({ pb := 10000 } : BonificacionResto).importe base cuota = cuota := by
  have hCien : aplicarPuntosBasicos cuota 10000 = cuota := by
    unfold aplicarPuntosBasicos
    exact Nat.mul_div_cancel _ (by decide : 0 < 10000)
  simp [BonificacionResto.importe, BonificacionResto.porcentaje, hCien]

/-- El escalón de base liquidable se elige por el límite superior del tramo y el límite queda fuera del
escalón: la bonificación no se pondera por tramos, a diferencia de la escala decreciente catalana del
módulo anterior, y la base que coincide con el límite entra en el escalón siguiente. -/
theorem bonificacionPorTramo_primer_tramo (resto : List (Option Centimos × PuntosBasicos))
    (base f : Centimos) (pb : PuntosBasicos) (hb : base < f) :
    bonificacionPorTramo ((some f, pb) :: resto) base = pb := by
  simp [bonificacionPorTramo, hb]

/-! ## Parámetros y liquidación del Impuesto sobre Sucesiones y Donaciones -/

/-- Instrumentos propios de una de las diez Comunidades en el ISD, por vínculo de parentesco. -/
structure ParametrosISDResto where
  /-- Comunidad que aprueba el régimen. -/
  comunidad : ComunidadResto := .aragon
  /-- Reducción para descendientes menores de veintiún años. -/
  reduccionMenor21 : ReduccionResto := {}
  /-- Reducción para hijos y adoptados de veintiún años o más. -/
  reduccionMayor21 : ReduccionResto := {}
  /-- Reducción para nietos y demás descendientes de grado segundo o ulterior. -/
  reduccionRestoDescendientes : ReduccionResto := {}
  /-- Reducción para el cónyuge. -/
  reduccionConyuge : ReduccionResto := {}
  /-- Reducción para ascendientes y adoptantes. -/
  reduccionAscendiente : ReduccionResto := {}
  /-- Reducción para hermanos, colaterales de segundo grado por consanguinidad. -/
  reduccionHermano : ReduccionResto := {}
  /-- Reducción para tíos, sobrinos y demás colaterales de tercer grado por consanguinidad. -/
  reduccionColateralTercerGrado : ReduccionResto := {}
  /-- Reducción para los parientes por afinidad del Grupo III. -/
  reduccionAfin : ReduccionResto := {}
  /-- Bonificación de la cuota para descendientes menores de veintiún años. -/
  bonificacionMenor21 : BonificacionResto := {}
  /-- Bonificación de la cuota para hijos y adoptados de veintiún años o más. -/
  bonificacionMayor21 : BonificacionResto := {}
  /-- Bonificación de la cuota para nietos y demás descendientes. -/
  bonificacionRestoDescendientes : BonificacionResto := {}
  /-- Bonificación de la cuota para el cónyuge. -/
  bonificacionConyuge : BonificacionResto := {}
  /-- Bonificación de la cuota para ascendientes. -/
  bonificacionAscendiente : BonificacionResto := {}
  /-- Bonificación de la cuota para hermanos, colaterales de segundo grado por consanguinidad. -/
  bonificacionHermano : BonificacionResto := {}
  /-- Bonificación de la cuota para tíos, sobrinos y demás colaterales de tercer grado por
  consanguinidad. -/
  bonificacionColateralTercerGrado : BonificacionResto := {}
  /-- Bonificación de la cuota para los parientes por afinidad del Grupo III. -/
  bonificacionAfin : BonificacionResto := {}
  deriving DecidableEq, Repr

/-- Reducción que la Comunidad aprueba para cada vínculo. -/
def ParametrosISDResto.reduccionDe (p : ParametrosISDResto) : ParentescoResto → ReduccionResto
  | .descendienteMenor21 => p.reduccionMenor21
  | .descendienteMayor21 => p.reduccionMayor21
  | .restoDescendientes => p.reduccionRestoDescendientes
  | .conyuge => p.reduccionConyuge
  | .ascendiente => p.reduccionAscendiente
  | .hermano => p.reduccionHermano
  | .colateralTercerGrado => p.reduccionColateralTercerGrado
  | .afin => p.reduccionAfin

/-- Bonificación que la Comunidad aprueba para cada vínculo. -/
def ParametrosISDResto.bonificacionDe (p : ParametrosISDResto) : ParentescoResto → BonificacionResto
  | .descendienteMenor21 => p.bonificacionMenor21
  | .descendienteMayor21 => p.bonificacionMayor21
  | .restoDescendientes => p.bonificacionRestoDescendientes
  | .conyuge => p.bonificacionConyuge
  | .ascendiente => p.bonificacionAscendiente
  | .hermano => p.bonificacionHermano
  | .colateralTercerGrado => p.bonificacionColateralTercerGrado
  | .afin => p.bonificacionAfin

/-- Carácter de la reducción que la Comunidad aprueba para un vínculo. -/
def ParametrosISDResto.caracterDe (p : ParametrosISDResto) (v : ParentescoResto) :
    CaracterReduccion := (p.reduccionDe v).caracter

/-- [LISD 20.1] [LISD 20.2] Reducción autonómica de la base imponible para un vínculo, con el resto
de reducciones —la estatal del art. 20.2.a) LISD— a efectos del tope conjunto. -/
def reduccionAutonomica (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) : Centimos :=
  (p.reduccionDe v).aplicarCon a.reduccionEstatal a.edadDelCausahabiente a.baseImponible

/-- [LISD 20.1] Reducción estatal que la liquidación toma: la del art. 20.2 LISD salvo que la
Comunidad la sustituya por la suya, en cuyo caso no se acumula. -/
def reduccionEstatalDe (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) : Centimos :=
  if (p.reduccionDe v).importes.sustituyeALaEstatal then 0 else a.reduccionEstatal

theorem ReduccionResto.reduccionEstatalDe_positiva (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) (h : (p.reduccionDe v).acumulaLaEstatal = true) :
    reduccionEstatalDe p v a = a.reduccionEstatal := by
  cases hs : (p.reduccionDe v).importes.sustituyeALaEstatal with
  | false => simp [reduccionEstatalDe, hs]
  | true =>
    unfold ReduccionResto.acumulaLaEstatal at h
    rw [hs] at h
    simp at h

/-- [LISD 20.1] Base liquidable: la base imponible menos la reducción estatal aplicable y menos la
reducción autonómica. -/
def baseLiquidableISD (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) : Centimos :=
  baseLiquidable a.baseImponible (reduccionEstatalDe p v a) (reduccionAutonomica p v a)

/-- [LISD 21.2] Cuota íntegra con la escala estatal. -/
def cuotaIntegraISD (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) : Centimos :=
  cuotaIntegraEstatal (baseLiquidableISD p v a)

/-- [LISD 22.1] [LISD 22.2] Cuota tributaria: la cuota íntegra multiplicada por el coeficiente del
art. 22.2 o, si el criterio lo fija así, la cuota íntegra sin coeficiente. -/
def cuotaTributariaISD (p : ParametrosISDResto) (v : ParentescoResto) (a : AdquisicionISD)
    (c : Criterios := {}) : Centimos :=
  if c.bonificacionSobreCuotaTributaria then
    cuotaTributaria (cuotaIntegraISD p v a) a.patrimonioPreexistente v.grupo
  else cuotaIntegraISD p v a

/-- Bonificación autonómica que procede sobre la cuota tributaria, con la base liquidable como
referencia del escalón. -/
def bonificacionISD (p : ParametrosISDResto) (v : ParentescoResto) (a : AdquisicionISD)
    (c : Criterios := {}) : Centimos :=
  (p.bonificacionDe v).importe (baseLiquidableISD p v a) (cuotaTributariaISD p v a c)

/-- Cuota efectiva del ISD tras la bonificación autonómica: lo que ingresa el contribuyente. -/
def cuotaEfectivaISD (p : ParametrosISDResto) (v : ParentescoResto) (a : AdquisicionISD)
    (c : Criterios := {}) : Centimos :=
  restarTruncado (cuotaTributariaISD p v a c) (bonificacionISD p v a c)

/-- Tipo efectivo del ISD en puntos básicos sobre la base imponible. -/
def tipoEfectivoISD (p : ParametrosISDResto) (v : ParentescoResto) (a : AdquisicionISD)
    (c : Criterios := {}) : PuntosBasicos :=
  if a.baseImponible = 0 then 0 else cuotaEfectivaISD p v a c * 10000 / a.baseImponible

/-- La base liquidable no supera la base imponible. -/
theorem la_base_liquidable_no_supera_la_imponible (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) : baseLiquidableISD p v a ≤ a.baseImponible := by
  unfold baseLiquidableISD baseLiquidable restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- La bonificación autonómica nunca deja una cuota efectiva superior a la cuota tributaria. -/
theorem la_bonificacion_no_aumenta_la_cuota (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) (c : Criterios) :
    cuotaEfectivaISD p v a c ≤ cuotaTributariaISD p v a c := by
  unfold cuotaEfectivaISD restarTruncado
  exact Nat.sub_le _ _

/-- Cuando la Comunidad sustituye la reducción estatal, el modelo no suma las dos: la estatal deja de
restarse. -/
theorem la_sustitucion_ignora_la_reduccion_estatal (p : ParametrosISDResto) (v : ParentescoResto)
    (a : AdquisicionISD) (h : (p.reduccionDe v).importes.sustituyeALaEstatal = true) :
    reduccionEstatalDe p v a = 0 := by
  simp [reduccionEstatalDe, h]

/-- En las reducciones con tope conjunto, la Comunidad no reduce más de lo que falta para llegar al
tope: la suma con el resto de reducciones se queda en el tope. -/
theorem la_reduccion_conjunta_no_supera_el_tope (p : ParametrosISDResto) (v : ParentescoResto)
    (t : Centimos) (a : AdquisicionISD) (h : (p.reduccionDe v).topeConjunto = some t)
    (ha : a.reduccionEstatal < t) :
    a.reduccionEstatal + reduccionAutonomica p v a ≤ t :=
  ReduccionResto.resto_mas_aplicarCon_le_tope _ _ _ _ _ h ha

/-- ¿La liquidación del ISD no ingresa nada? -/
def SinCuotaISD (p : ParametrosISDResto) (v : ParentescoResto) (a : AdquisicionISD)
    (c : Criterios := {}) : Prop := cuotaEfectivaISD p v a c = 0

instance (p : ParametrosISDResto) (v : ParentescoResto) (a : AdquisicionISD) (c : Criterios) :
    Decidable (SinCuotaISD p v a c) := by
  unfold SinCuotaISD
  infer_instance

/-! ## Mínimo exento y bonificación del Impuesto sobre el Patrimonio -/

/-- Forma en que la Comunidad bonifica la cuota del Patrimonio. -/
inductive RegimenBonificacionIP where
  /-- Sin bonificación autonómica: se ingresa la cuota íntegra. -/
  | ninguna
  /-- Bonificación de un porcentaje plano de la cuota. -/
  | porcentaje (pb : PuntosBasicos)
  /-- Bonificación de nivelación: la diferencia entre la cuota del Patrimonio y la del ITSGF. -/
  | nivelacionConITSGF
  deriving DecidableEq, Repr, Inhabited

/-- Instrumentos propios de una de las diez Comunidades en el Impuesto sobre el Patrimonio. -/
structure ParametrosIPResto where
  /-- Comunidad que aprueba el régimen. -/
  comunidad : ComunidadResto := .aragon
  /-- Mínimo exento aprobado por la Comunidad; `none` si rige el estatal. -/
  minimoExento : Option Centimos := none
  /-- Forma de bonificar la cuota. -/
  regimen : RegimenBonificacionIP := .ninguna
  deriving DecidableEq, Repr

/-- [LIP 28.Uno] [LIP 28.Dos] [LIP 28.Tres] Mínimo exento aplicable: el autonómico para el residente
y, con el criterio de la disposición adicional cuarta, para el sujeto por obligación real cuyos bienes
estén mayoritariamente en la Comunidad; en los demás casos, los 700.000 € estatales. -/
def minimoExentoDe (p : ParametrosIPResto) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (c : Criterios := {}) : Centimos :=
  match p.minimoExento with
  | none => MinimoExentoEstatal
  | some m =>
    if o = .real then
      if c.minimoAutonomicoParaNoResidentes && mayoriaDeBienesEnLaComunidad then m
      else MinimoExentoEstatal
    else if residenteHabitual then m else MinimoExentoEstatal

/-- [LIP 28] Base liquidable del Patrimonio: la base imponible menos el mínimo exento aplicable. -/
def baseLiquidableIP (p : ParametrosIPResto) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo) (c : Criterios := {}) : Centimos :=
  LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable baseImponible
    (minimoExentoDe p o residenteHabitual mayoriaDeBienesEnLaComunidad c)

/-- [LIP 30] Cuota íntegra del Patrimonio con la escala estatal: las diez Comunidades de este módulo
tienen escala estatal en el modelo (las propias de Asturias, Illes Balears y Extremadura quedan fuera). -/
def cuotaIntegraIP (p : ParametrosIPResto) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo) (c : Criterios := {}) : Centimos :=
  LeyEspanola.Patrimonio.ImpuestoPatrimonio.cuotaIntegra
    (LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaAplicablePorObligacion o none)
    (baseLiquidableIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c)

/-- Bonificación autonómica de la cuota del Patrimonio, con la cuota del ITSGF como referencia para la
nivelación. -/
def bonificacionIP (p : ParametrosIPResto) (cuota cuotaDelITSGF : Centimos) : Centimos :=
  match p.regimen with
  | .ninguna => 0
  | .porcentaje pb => aplicarPuntosBasicos cuota pb
  | .nivelacionConITSGF => restarTruncado cuota cuotaDelITSGF

/-- Cuota del Patrimonio efectivamente satisfecha: la íntegra menos la bonificación autonómica. -/
def cuotaSatisfechaIP (p : ParametrosIPResto) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo) (cuotaDelITSGF : Centimos)
    (c : Criterios := {}) : Centimos :=
  restarTruncado (cuotaIntegraIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c)
    (bonificacionIP p
      (cuotaIntegraIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c)
      cuotaDelITSGF)

/-- Carga conjunta de los dos impuestos patrimoniales: lo ingresado por el Patrimonio más la cuota
complementaria del ITSGF. -/
def cargaConjuntaIP (p : ParametrosIPResto) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo) (cuotaDelITSGF : Centimos)
    (c : Criterios := {}) : Centimos :=
  cargaConjunta
    (cuotaSatisfechaIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible cuotaDelITSGF c)
    cuotaDelITSGF

/-- ¿Bonifica la Comunidad por completo la cuota del Patrimonio? -/
def bonificaTodaLaCuota (p : ParametrosIPResto) : Prop := p.regimen = .porcentaje 10000

instance (p : ParametrosIPResto) : Decidable (bonificaTodaLaCuota p) := by
  unfold bonificaTodaLaCuota
  infer_instance

/-- ¿Nivela la Comunidad su bonificación con la cuota del ITSGF? -/
def nivelaConITSGF (p : ParametrosIPResto) : Prop := p.regimen = .nivelacionConITSGF

instance (p : ParametrosIPResto) : Decidable (nivelaConITSGF p) := by
  unfold nivelaConITSGF
  infer_instance

/-- La cuota satisfecha nunca supera la cuota íntegra: la bonificación autonómica solo resta. -/
theorem la_bonificacion_no_aumenta_la_cuota_del_patrimonio (p : ParametrosIPResto) (o : Obligacion)
    (residenteHabitual mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo)
    (cuotaDelITSGF : Centimos) (c : Criterios) :
    cuotaSatisfechaIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible cuotaDelITSGF c ≤
      cuotaIntegraIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c := by
  unfold cuotaSatisfechaIP restarTruncado
  exact Nat.sub_le _ _

/-- [ITSGF 3.Quince] La nivelación deja la carga conjunta exactamente en la cuota del ITSGF: lo que el
contribuyente ahorra en el Patrimonio lo recupera el Estado por la cuota complementaria, de modo que
la Comunidad no regala nada por encima del tributo estatal. -/
theorem la_nivelacion_deja_la_carga_en_el_itsgf (cuotaDelPatrimonio cuotaDelITSGF : Centimos) :
    cargaConjunta (restarTruncado cuotaDelPatrimonio
      (restarTruncado cuotaDelPatrimonio cuotaDelITSGF)) cuotaDelITSGF = cuotaDelITSGF := by
  unfold cargaConjunta cuotaComplementariaGF restarTruncado
  by_cases h : cuotaDelPatrimonio ≤ cuotaDelITSGF
  · have h1 : cuotaDelPatrimonio - cuotaDelITSGF = 0 := Nat.sub_eq_zero_of_le h
    rw [h1, Nat.sub_zero]
    exact Nat.add_sub_of_le h
  · have hle : cuotaDelITSGF ≤ cuotaDelPatrimonio := Nat.le_of_not_ge h
    rw [Nat.sub_sub_self hle, Nat.sub_self, Nat.add_zero]

/-- La bonificación del 100 por 100 deja la cuota del Patrimonio en cero. -/
theorem el_cien_por_cien_deja_la_cuota_en_cero (cuota : Centimos) :
    restarTruncado cuota (aplicarPuntosBasicos cuota 10000) = 0 := by
  have h : aplicarPuntosBasicos cuota 10000 = cuota := by
    unfold aplicarPuntosBasicos
    exact Nat.mul_div_cancel _ (by decide : 0 < 10000)
  simp [restarTruncado, h]

/-- [ITSGF 3.Quince] Los dos diseños de bonificación del 100 por 100 —el plano de Extremadura y el de
nivelación de Cantabria, Murcia y La Rioja— dejan la misma carga conjunta: en los dos casos el
contribuyente acaba pagando la cuota del ITSGF, y solo cambia quién la recauda. -/
theorem los_dos_disenos_dejan_la_misma_carga (cuotaDelPatrimonio cuotaDelITSGF : Centimos) :
    cargaConjunta (restarTruncado cuotaDelPatrimonio (aplicarPuntosBasicos cuotaDelPatrimonio 10000))
        cuotaDelITSGF =
      cargaConjunta (restarTruncado cuotaDelPatrimonio
        (restarTruncado cuotaDelPatrimonio cuotaDelITSGF)) cuotaDelITSGF := by
  have hPlano : restarTruncado cuotaDelPatrimonio (aplicarPuntosBasicos cuotaDelPatrimonio 10000) = 0 :=
    el_cien_por_cien_deja_la_cuota_en_cero cuotaDelPatrimonio
  rw [hPlano, la_nivelacion_deja_la_carga_en_el_itsgf]
  show cargaConjunta 0 cuotaDelITSGF = cuotaDelITSGF
  unfold cargaConjunta cuotaComplementariaGF restarTruncado
  rw [Nat.sub_zero, Nat.zero_add]

/-- La bonificación plana del 100 por 100 no ingresa nada por el Patrimonio, mientras que la nivelación
ingresa la cuota del ITSGF mientras no la supere: los dos diseños difieren en la recaudación autonómica
aunque coincidan en la carga conjunta. -/
theorem la_recaudacion_autonomica_distingue_los_disenos (cuotaDelPatrimonio cuotaDelITSGF : Centimos)
    (h : cuotaDelITSGF ≤ cuotaDelPatrimonio) :
    restarTruncado cuotaDelPatrimonio (aplicarPuntosBasicos cuotaDelPatrimonio 10000) = 0 ∧
      restarTruncado cuotaDelPatrimonio (restarTruncado cuotaDelPatrimonio cuotaDelITSGF) =
        cuotaDelITSGF := by
  refine ⟨el_cien_por_cien_deja_la_cuota_en_cero _, ?_⟩
  exact Nat.sub_sub_self h

/-- Un mínimo exento autonómico más alto deja una base liquidable menor o igual. -/
theorem el_minimo_autonomico_rebaja_la_base (b : Saldo) {m1 m2 : Centimos} (h : m1 ≤ m2) :
    LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable b m2 ≤
      LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable b m1 := by
  unfold LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable
  have h' : Int.ofNat m1 ≤ Int.ofNat m2 := Int.ofNat_le.mpr h
  exact Int.toNat_le_toNat (by omega)

/-! ## Instanciaciones del Impuesto sobre Sucesiones y Donaciones -/

/-- Reducción aragonesa del art. 131-5 del Decreto Legislativo 1/2005: el 100 por 100 de la base
imponible del cónyuge, los ascendientes y los descendientes, con un límite conjunto de 500.000 € que
se computa con el resto de reducciones. Es una reducción propia —el precepto la aplica «sin perjuicio
de las reducciones» de la Ley 29/1987—, de modo que se acumula a la estatal del art. 20.2.a) LISD. -/
def reduccionAragonesa : ReduccionResto :=
  { importes := { porcentajePB := 10000 }, topeConjunto := some (euros 500000) }

/-- Aragón, sucesiones. Reducción propia del 100 por 100 de la base con límite conjunto de 500.000 €
para cónyuge, ascendientes y descendientes (art. 131-5), mejora de 15.000 € para los hermanos
(art. 131-9) y bonificación del 99 por 100 de la cuota para los descendientes menores de veintiún años
del Grupo I (art. 131-12).
Fuente: Decreto Legislativo 1/2005, de 26 de septiembre, arts. 131-5, 131-9 y 131-12 (texto
consolidado del Boletín Oficial de Aragón). -/
def aragonSucesiones : ParametrosISDResto where
  comunidad := .aragon
  reduccionMenor21 := reduccionAragonesa
  reduccionMayor21 := reduccionAragonesa
  reduccionRestoDescendientes := reduccionAragonesa
  reduccionConyuge := reduccionAragonesa
  reduccionAscendiente := reduccionAragonesa
  reduccionHermano := { importes := { importe := euros 15000, sustituyeALaEstatal := true } }
  bonificacionMenor21 := { pb := 9900 }

/-- Reducción asturiana del art. 17 del Decreto Legislativo 2/2014: la reducción de los grupos I y II
se mejora hasta 300.000 € y sustituye —no se acumula— a la del art. 20.2.a) LISD. -/
def reduccionAsturiana : ReduccionResto :=
  { importes := { importe := euros 300000, sustituyeALaEstatal := true } }

/-- Principado de Asturias, sucesiones. Mejora de 300.000 € para los cinco vínculos de los grupos I
y II (art. 17), sin reducción propia para el Grupo III y sin bonificación de la cuota.
Fuente: Decreto Legislativo 2/2014, de 22 de octubre, art. 17 (texto consolidado del BOPA). -/
def asturiasSucesiones : ParametrosISDResto where
  comunidad := .asturias
  reduccionMenor21 := reduccionAsturiana
  reduccionMayor21 := reduccionAsturiana
  reduccionRestoDescendientes := reduccionAsturiana
  reduccionConyuge := reduccionAsturiana
  reduccionAscendiente := reduccionAsturiana

/-- Illes Balears, sucesiones. Reducciones del art. 21 del Decreto Legislativo 1/2014, declaradas
mejoras de las estatales por el art. 20.2: Grupo I, 25.000 € más 6.250 € por cada año menor de
veintiuno con tope de 50.000 €; Grupo II, 25.000 €; Grupo III, 8.000 €. Bonificación del 100 por 100
de la cuota para los grupos I y II (art. 36) y bonificación del Grupo III del art. 36 bis, añadido por
el Decreto-ley 4/2023 y vigente desde el 18 de julio de 2023: 60 por 100 para los colaterales de
segundo y tercer grado por consanguinidad y 35 por 100 para el resto del grupo. Las dos bonificaciones
se calculan sobre la «cuota íntegra corregida» del art. 34, que es la cuota íntegra multiplicada por
el coeficiente del art. 22.2 LISD, y el apartado 1 de cada una de ellas se reescribió por las
disposiciones finales 2.8 y 2.9 de la Ley 6/2025.
Fuente: Decreto Legislativo 1/2014, de 6 de junio, arts. 20.2, 21, 34, 36 y 36 bis (texto consolidado
del BOIB), y Agència Tributària de les Illes Balears. -/
def balearsSucesiones : ParametrosISDResto where
  comunidad := .balears
  reduccionMenor21 :=
    { importes := { importe := euros 25000, porAnioMenor21 := euros 6250,
                    tope := some (euros 50000), sustituyeALaEstatal := true } }
  reduccionMayor21 := { importes := { importe := euros 25000, sustituyeALaEstatal := true } }
  reduccionRestoDescendientes := { importes := { importe := euros 25000, sustituyeALaEstatal := true } }
  reduccionConyuge := { importes := { importe := euros 25000, sustituyeALaEstatal := true } }
  reduccionAscendiente := { importes := { importe := euros 25000, sustituyeALaEstatal := true } }
  reduccionHermano := { importes := { importe := euros 8000, sustituyeALaEstatal := true } }
  reduccionColateralTercerGrado :=
    { importes := { importe := euros 8000, sustituyeALaEstatal := true } }
  reduccionAfin := { importes := { importe := euros 8000, sustituyeALaEstatal := true } }
  bonificacionMenor21 := { pb := 10000 }
  bonificacionMayor21 := { pb := 10000 }
  bonificacionRestoDescendientes := { pb := 10000 }
  bonificacionConyuge := { pb := 10000 }
  bonificacionAscendiente := { pb := 10000 }
  bonificacionHermano := { pb := 6000 }
  bonificacionColateralTercerGrado := { pb := 6000 }
  bonificacionAfin := { pb := 3500 }

/-- Canarias, sucesiones. Reducciones del art. 20 del Decreto Legislativo 1/2009, que sustituyen a la
estatal: en el Grupo I, el 100 por 100 de la base con tope de 138.650 € por debajo de diez años,
92.150 € de diez a catorce, 57.650 € de quince a diecisiete y 40.400 € de dieciocho a veinte; en el
Grupo II, 40.400 € para el cónyuge, 23.125 € para los hijos, 18.500 € para el resto de descendientes
y 18.500 € para los ascendientes; en el Grupo III, 9.300 €. Bonificación del 99,9 por 100 de la cuota
para los grupos I, II y III (art. 24 ter, del Decreto-ley 5/2023).
Fuente: Decreto Legislativo 1/2009, de 21 de abril, arts. 20 y 24 ter (BOC de 23 de abril de 2009 y
Decreto-ley 5/2023, de 4 de septiembre). -/
def canariasSucesiones : ParametrosISDResto where
  comunidad := .canarias
  reduccionMenor21 :=
    { importes := { porcentajePB := 10000, sustituyeALaEstatal := true }
      topesPorEdad := [(10, euros 138650), (15, euros 92150), (18, euros 57650), (21, euros 40400)] }
  reduccionMayor21 := { importes := { importe := euros 23125, sustituyeALaEstatal := true } }
  reduccionRestoDescendientes := { importes := { importe := euros 18500, sustituyeALaEstatal := true } }
  reduccionConyuge := { importes := { importe := euros 40400, sustituyeALaEstatal := true } }
  reduccionAscendiente := { importes := { importe := euros 18500, sustituyeALaEstatal := true } }
  reduccionHermano := { importes := { importe := euros 9300, sustituyeALaEstatal := true } }
  reduccionColateralTercerGrado := { importes := { importe := euros 9300, sustituyeALaEstatal := true } }
  reduccionAfin := { importes := { importe := euros 9300, sustituyeALaEstatal := true } }
  bonificacionMenor21 := { pb := 9990 }
  bonificacionMayor21 := { pb := 9990 }
  bonificacionRestoDescendientes := { pb := 9990 }
  bonificacionConyuge := { pb := 9990 }
  bonificacionAscendiente := { pb := 9990 }
  bonificacionHermano := { pb := 9990 }
  bonificacionColateralTercerGrado := { pb := 9990 }
  bonificacionAfin := { pb := 9990 }

/-- Cantabria, sucesiones. Reducciones del art. 5 del Decreto Legislativo 62/2008, que son mejoras de
las estatales: Grupo I, 50.000 € más 5.000 € por cada año menor de veintiuno; Grupo II, 50.000 €;
Grupo III, 25.000 € para el colateral de segundo grado por consanguinidad y 8.000 € para el resto. El
párrafo final del apartado 5 del art. 5.A) condiciona la reducción del apartado 1, para los parientes
colaterales, a que sean mayores de sesenta y cinco años y hayan convivido con el causante como mínimo
los dos años anteriores a su muerte —sin contar el tiempo que el causante hubiera residido en un centro
de atención a personas mayores inmediatamente antes del fallecimiento—, de modo que la reducción de los
hermanos, tíos y sobrinos se modela con `requisitoDeEdad := some 66` («mayores de sesenta y cinco»).
Bonificaciones del art. 8: 100 por 100 para los grupos I y II y 50 por 100 para los colaterales de
segundo grado por consanguinidad desde el 1 de enero de 2024 (Ley 3/2023), sin el requisito de edad.
Fuente: Decreto Legislativo 62/2008, de 19 de junio, arts. 5 y 8 (texto consolidado del BOC), y
Ley de Cantabria 3/2023. -/
def cantabriaSucesiones : ParametrosISDResto where
  comunidad := .cantabria
  reduccionMenor21 :=
    { importes := { importe := euros 50000, porAnioMenor21 := euros 5000, sustituyeALaEstatal := true } }
  reduccionMayor21 := { importes := { importe := euros 50000, sustituyeALaEstatal := true } }
  reduccionRestoDescendientes := { importes := { importe := euros 50000, sustituyeALaEstatal := true } }
  reduccionConyuge := { importes := { importe := euros 50000, sustituyeALaEstatal := true } }
  reduccionAscendiente := { importes := { importe := euros 50000, sustituyeALaEstatal := true } }
  reduccionHermano :=
    { importes := { importe := euros 25000, sustituyeALaEstatal := true }, requisitoDeEdad := some 66 }
  reduccionColateralTercerGrado :=
    { importes := { importe := euros 8000, sustituyeALaEstatal := true }, requisitoDeEdad := some 66 }
  reduccionAfin := { importes := { importe := euros 8000, sustituyeALaEstatal := true } }
  bonificacionMenor21 := { pb := 10000 }
  bonificacionMayor21 := { pb := 10000 }
  bonificacionRestoDescendientes := { pb := 10000 }
  bonificacionConyuge := { pb := 10000 }
  bonificacionAscendiente := { pb := 10000 }
  bonificacionHermano := { pb := 5000 }

/-- Bonificación escalonada de Castilla-La Mancha del art. 17.1 de la Ley 8/2013, con los escalones en
intervalos semiabiertos tal como los escribe el precepto: 100 por 100 de la cuota si la base liquidable
es **inferior a** 175.000 €, 95 por 100 si es **igual o superior a** 175.000 € e inferior a 225.000 €,
90 por 100 desde 225.000 €, 85 por 100 desde 275.000 € y 80 por 100 desde 300.000 €. El porcentaje se
aplica al conjunto de la cuota y no se pondera por tramos. -/
def bonificacionCastellanoManchega : BonificacionResto :=
  { tramos := [(some (euros 175000), 10000), (some (euros 225000), 9500), (some (euros 275000), 9000),
               (some (euros 300000), 8500), (none, 8000)] }

/-- Castilla-La Mancha, sucesiones. No hay reducción autonómica por parentesco —se aplica la estatal
del art. 20.2.a) LISD— y los grupos I y II bonifican la cuota según el escalón del art. 17.1 de la
Ley 8/2013; el Grupo III no tiene bonificación. La bonificación del art. 17.2 para los sujetos pasivos
con un grado de discapacidad igual o superior al 65 por 100, compatible con la anterior, queda fuera
del modelo porque depende de la discapacidad y no del parentesco.
Fuente: Ley 8/2013, de 21 de noviembre, de Medidas Tributarias, art. 17.1 y 17.2. -/
def castillaLaManchaSucesiones : ParametrosISDResto where
  comunidad := .castillaLaMancha
  bonificacionMenor21 := bonificacionCastellanoManchega
  bonificacionMayor21 := bonificacionCastellanoManchega
  bonificacionRestoDescendientes := bonificacionCastellanoManchega
  bonificacionConyuge := bonificacionCastellanoManchega
  bonificacionAscendiente := bonificacionCastellanoManchega

/-- Reducción de Castilla y León del art. 13.1.c) del Decreto Legislativo 1/2013: la reducción
variable que completa 400.000 € por diferencia con el resto de reducciones de la adquisición, de modo
que el total nunca pasa de esa cifra y la reducción se acumula —computa— con la estatal. -/
def reduccionCastellanoLeonesa : ReduccionResto :=
  { importes := { importe := euros 400000 }, topeConjunto := some (euros 400000) }

/-- Castilla y León, sucesiones. El art. 13.1 del Decreto Legislativo 1/2013 tiene tres reducciones
para descendientes, cónyuges y ascendientes: a) 60.000 € para mayores de veintiuno, cónyuges y
ascendientes; b) 60.000 € más 6.000 € por cada año menor de veintiuno para los menores de veintiuno; y
c) la reducción variable que completa 400.000 € por diferencia con las anteriores y con la estatal. El
modelo no transcribe a) y b) por separado, sino que las suma en la variable —que aquí es
400.000 € − reducción estatal—: el total reducido coincide con el del texto, porque
estatal + a) + b) + c) = 400.000 €. El Grupo III queda con la reducción estatal y sin bonificación.
Fuente: Decreto Legislativo 1/2013, de 12 de septiembre, arts. 13.1 y 17 bis (este último de la
Ley 3/2021, de 3 de mayo), y Junta de Castilla y León, «Reducciones aplicables». -/
def castillaYLeonSucesiones : ParametrosISDResto where
  comunidad := .castillaYLeon
  reduccionMenor21 := reduccionCastellanoLeonesa
  reduccionMayor21 := reduccionCastellanoLeonesa
  reduccionRestoDescendientes := reduccionCastellanoLeonesa
  reduccionConyuge := reduccionCastellanoLeonesa
  reduccionAscendiente := reduccionCastellanoLeonesa
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionRestoDescendientes := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }

/-- Reducción extremeña del art. 17 del Decreto Legislativo 1/2018, en la redacción de la disposición
final 1.5 de la Ley 1/2024, de 5 de febrero, vigente desde el 1 de enero de 2024: 500.000 € para todos
los causahabientes de los grupos I y II, sin tramo por año menor de veintiuno, sin tope de 70.000 € y
sin limitación al Grupo I. Es una mejora —el art. 17 se rotula «mejora de la reducción personal» y el
art. 16 remite al art. 20.2 LISD— y, por tanto, sustituye a la estatal del art. 20.2.a). -/
def reduccionExtremenia : ReduccionResto :=
  { importes := { importe := euros 500000, sustituyeALaEstatal := true } }

/-- Extremadura, sucesiones. Mejora del art. 17 del Decreto Legislativo 1/2018 para los grupos I y II:
500.000 € que sustituyen a la reducción estatal (redacción de la disposición final 1.5 de la
Ley 1/2024, en vigor desde el 1 de enero de 2024). Los grupos I y II bonifican el 99 por 100 de la
cuota (art. 20) y el Grupo III queda con la reducción estatal y sin bonificación.
Fuente: Decreto Legislativo 1/2018, de 10 de abril, arts. 17 y 20 (texto consolidado del DOE), y
Ley 1/2024, de 5 de febrero, disposición final 1.5. -/
def extremaduraSucesiones : ParametrosISDResto where
  comunidad := .extremadura
  reduccionMenor21 := reduccionExtremenia
  reduccionMayor21 := reduccionExtremenia
  reduccionRestoDescendientes := reduccionExtremenia
  reduccionConyuge := reduccionExtremenia
  reduccionAscendiente := reduccionExtremenia
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionRestoDescendientes := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }

/-- Región de Murcia, sucesiones. No hay reducción propia por parentesco —el art. 3 del Decreto
Legislativo 1/2010 mantiene las cuantías estatales del art. 20.2.a) LISD— y los grupos I y II aplican
una deducción autonómica del 99 por 100 de la cuota. El Grupo III no tiene beneficio autonómico.
Fuente: Decreto Legislativo 1/2010, de 5 de noviembre, art. 3, y Agencia Tributaria de la Región de
Murcia, «Sucesiones». -/
def murciaSucesiones : ParametrosISDResto where
  comunidad := .murcia
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionRestoDescendientes := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }

/-- La Rioja, sucesiones. Los grupos I y II aplican una deducción del 99 por 100 de la cuota que
resulta después de las deducciones estatales y autonómicas (art. 37.2 de la Ley 10/2017); no hay
reducción propia por parentesco y el Grupo III no tiene beneficio autonómico.
Fuente: Ley 10/2017, de 27 de octubre, art. 37.2 (texto consolidado del BOR), y Gobierno de La Rioja,
«Tributos». -/
def riojaSucesiones : ParametrosISDResto where
  comunidad := .rioja
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionRestoDescendientes := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }

/-- Instrumentos del ISD de cada una de las diez Comunidades. -/
def parametrosISD : ComunidadResto → ParametrosISDResto
  | .aragon => aragonSucesiones
  | .asturias => asturiasSucesiones
  | .balears => balearsSucesiones
  | .canarias => canariasSucesiones
  | .cantabria => cantabriaSucesiones
  | .castillaLaMancha => castillaLaManchaSucesiones
  | .castillaYLeon => castillaYLeonSucesiones
  | .extremadura => extremaduraSucesiones
  | .murcia => murciaSucesiones
  | .rioja => riojaSucesiones

/-! ## Instanciaciones del Impuesto sobre el Patrimonio -/

/-- Aragón: mínimo exento estatal de 700.000 € y ninguna bonificación autonómica de la cuota.
Fuente: Manual práctico de Patrimonio 2025 de la AEAT, que no incluye a Aragón entre las Comunidades
con mínimo exento propio ni con bonificación. -/
def parametrosIPAragon : ParametrosIPResto where
  comunidad := .aragon

/-- Principado de Asturias: mínimo exento estatal de 700.000 € y sin bonificación general; la única
bonificación autonómica es la de los patrimonios protegidos de personas con discapacidad (art. 16 del
Decreto Legislativo 2/2014), que no se modela.
Fuente: Manual práctico de Patrimonio 2025 de la AEAT y Decreto Legislativo 2/2014, art. 16. -/
def parametrosIPAsturias : ParametrosIPResto where
  comunidad := .asturias

/-- Illes Balears: mínimo exento de 3.000.000 € (art. 8, en la redacción de la disposición final 2.13
de la Ley 12/2023) y sin bonificación general de la cuota; la Comunidad reduce el impuesto por la vía
del mínimo, que anula la base liquidable de la inmensa mayoría de los patrimonios. El precepto limita
el mínimo a los sujetos por obligación personal que residen habitualmente en las islas.
Fuente: Manual práctico de Patrimonio 2025 de la AEAT y Ley 12/2023, de 29 de diciembre, disposición
final 2.13, y Decreto Legislativo 1/2014, art. 8. -/
def parametrosIPBalears : ParametrosIPResto where
  comunidad := .balears
  minimoExento := some (euros 3000000)

/-- Canarias: mínimo exento de 700.000 € (art. 29 del Decreto Legislativo 1/2009) y sin bonificación
general de la cuota.
Fuente: Decreto Legislativo 1/2009, art. 29, y Manual práctico de Patrimonio 2025 de la AEAT. -/
def parametrosIPCanarias : ParametrosIPResto where
  comunidad := .canarias

/-- Cantabria: mínimo exento estatal de 700.000 € y bonificación del 100 por 100 de la cuota para los
patrimonios cuyo neto, descontado el mínimo, no supera 3.000.000 €, con la bonificación de diferencia
de cuotas en otro caso (art. 4 bis y disposición adicional tercera del Decreto Legislativo 62/2008).
En el modelo, la nivelación con el ITSGF reproduce las dos ramas.
Fuente: Decreto Legislativo 62/2008, art. 4 bis y disposición adicional tercera, y Manual práctico de
Patrimonio 2025 de la AEAT. -/
def parametrosIPCantabria : ParametrosIPResto where
  comunidad := .cantabria
  regimen := .nivelacionConITSGF

/-- Castilla-La Mancha: mínimo exento estatal de 700.000 € y sin bonificación autonómica de la cuota.
Fuente: Manual práctico de Patrimonio 2025 de la AEAT. -/
def parametrosIPCastillaLaMancha : ParametrosIPResto where
  comunidad := .castillaLaMancha

/-- Castilla y León: mínimo exento estatal de 700.000 € y sin bonificación general de la cuota.
Fuente: Manual práctico de Patrimonio 2025 de la AEAT. -/
def parametrosIPCastillaYLeon : ParametrosIPResto where
  comunidad := .castillaYLeon

/-- Extremadura: mínimo exento de 500.000 € (art. 14 del Decreto Legislativo 1/2018, que lo limita a
los sujetos por obligación personal) y bonificación del 100 por 100 de la cuota (art. 15 bis). El
mínimo sube a 600.000, 700.000 y 800.000 € según el grado de discapacidad, que no se modela.
Fuente: Decreto Legislativo 1/2018, arts. 14 y 15 bis, y Manual práctico de Patrimonio 2025 de la
AEAT. -/
def parametrosIPExtremadura : ParametrosIPResto where
  comunidad := .extremadura
  minimoExento := some (euros 500000)
  regimen := .porcentaje 10000

/-- Región de Murcia: mínimo exento estatal de 700.000 € y, mientras esté vigente el ITSGF,
bonificación igual a la diferencia entre la cuota del Patrimonio y la del ITSGF (disposición
transitoria segunda del Decreto Legislativo 1/2010).
Fuente: Decreto Legislativo 1/2010, disposición transitoria segunda, y Manual práctico de Patrimonio
2025 de la AEAT. -/
def parametrosIPMurcia : ParametrosIPResto where
  comunidad := .murcia
  regimen := .nivelacionConITSGF

/-- La Rioja: mínimo exento de 700.000 € (art. 33 de la Ley 10/2017) y, mientras esté vigente el
ITSGF, bonificación de diferencia de cuotas en lugar de la bonificación general del 100 por 100 del
art. 33 bis (disposición adicional cuarta).
Fuente: Ley 10/2017, arts. 33 y 33 bis y disposición adicional cuarta, y Manual práctico de Patrimonio
2025 de la AEAT. -/
def parametrosIPRioja : ParametrosIPResto where
  comunidad := .rioja
  regimen := .nivelacionConITSGF

/-- Instrumentos del Impuesto sobre el Patrimonio de cada una de las diez Comunidades. -/
def parametrosIP : ComunidadResto → ParametrosIPResto
  | .aragon => parametrosIPAragon
  | .asturias => parametrosIPAsturias
  | .balears => parametrosIPBalears
  | .canarias => parametrosIPCanarias
  | .cantabria => parametrosIPCantabria
  | .castillaLaMancha => parametrosIPCastillaLaMancha
  | .castillaYLeon => parametrosIPCastillaYLeon
  | .extremadura => parametrosIPExtremadura
  | .murcia => parametrosIPMurcia
  | .rioja => parametrosIPRioja

/-! ## Comprobaciones -/

/-- Carácter de la reducción de cada Comunidad para el hijo de veintiún años o más: la columna que
distingue las reducciones acumulables, las sustitutivas y las que completan un tope conjunto. -/
def caracteresGrupoII : List (ComunidadResto × CaracterReduccion) :=
  comunidadesDelResto.map (fun c => (c, (parametrosISD c).caracterDe .descendienteMayor21))

/-- Mínimo exento del Patrimonio de cada Comunidad para el sujeto por obligación personal residente. -/
def minimosExentos : List (ComunidadResto × Centimos) :=
  comunidadesDelResto.map (fun c => (c, minimoExentoDe (parametrosIP c) .personal true true))

/-- Porcentaje de bonificación del ISD que cada Comunidad aprueba para el hijo de veintiún años o más,
con la base liquidable en cero para fijar el escalón cuando lo hay. -/
def bonificacionesGrupoII : List (ComunidadResto × PuntosBasicos) :=
  comunidadesDelResto.map (fun c =>
    (c, ((parametrosISD c).bonificacionDe .descendienteMayor21).porcentaje 0))

/-- El carácter de la reducción del Grupo II en las diez Comunidades: Aragón y Castilla y León
completan un tope conjunto; Asturias, Illes Balears, Canarias, Cantabria y Extremadura sustituyen la
reducción estatal; Castilla-La Mancha, Región de Murcia y La Rioja no tienen reducción autonómica para
ese vínculo. La de Extremadura es sustitutiva desde la Ley 1/2024, que la fija en 500.000 € para los
grupos I y II (art. 17 del Decreto Legislativo 1/2018). -/
theorem el_caracter_de_cada_reduccion :
    (parametrosISD .aragon).caracterDe .descendienteMayor21 = .complementoHastaUnTope ∧
      (parametrosISD .asturias).caracterDe .descendienteMayor21 = .sustitutiva ∧
        (parametrosISD .balears).caracterDe .descendienteMayor21 = .sustitutiva ∧
          (parametrosISD .canarias).caracterDe .descendienteMayor21 = .sustitutiva ∧
            (parametrosISD .cantabria).caracterDe .descendienteMayor21 = .sustitutiva ∧
              (parametrosISD .castillaLaMancha).caracterDe .descendienteMayor21 = .ninguna ∧
                (parametrosISD .castillaYLeon).caracterDe .descendienteMayor21 =
                    .complementoHastaUnTope ∧
                  (parametrosISD .extremadura).caracterDe .descendienteMayor21 = .sustitutiva ∧
                    (parametrosISD .murcia).caracterDe .descendienteMayor21 = .ninguna ∧
                      (parametrosISD .rioja).caracterDe .descendienteMayor21 = .ninguna := by
  decide

/-- Ninguna de las diez Comunidades tiene como carácter el de reducción acumulable: o sustituye a la
estatal, o completa un tope conjunto, o no tiene reducción. Sí acumulan en cambio el importe de la
estatal —lo computan— las dos que completan un tope conjunto, Aragón (art. 131-5.1.c del Decreto
Legislativo 1/2005, que le da expresamente «el carácter de propia») y Castilla y León (art. 13.1.c del
Decreto Legislativo 1/2013). -/
theorem ninguna_reduccion_es_acumulable :
    (caracteresGrupoII.map Prod.snd).all (fun c => c ≠ .acumulable) = true := by decide

/-- Solo Illes Balears y Extremadura aprueban un mínimo exento distinto del estatal de 700.000 €: la
primera lo sube a 3.000.000 € y la segunda lo baja a 500.000 €. -/
theorem solo_balears_y_extremadura_cambian_el_minimo :
    (minimosExentos.filter (fun p => p.2 ≠ euros 700000)).map Prod.fst = [.balears, .extremadura] := by
  decide

/-- El mínimo exento de Illes Balears es el mayor de las diez Comunidades y el de Extremadura, el
menor. -/
theorem balears_tiene_el_minimo_mas_alto :
    (minimosExentos.map Prod.snd).all (fun m => m ≤ euros 3000000) = true ∧
      minimoExentoDe parametrosIPExtremadura .personal true true = euros 500000 := by
  decide

/-- El hermano solo tiene reducción autonómica en cuatro Comunidades —Aragón, 15.000 €; Cantabria,
25.000 €; Canarias, 9.300 €; Illes Balears, 8.000 €—; en las otras seis se le aplica la estatal del
art. 20.2.a) LISD. El hermano se toma con setenta años, porque en Cantabria la reducción exige ser
mayor de sesenta y cinco (art. 5.A del Decreto Legislativo 62/2008). -/
theorem el_hermano_solo_reduce_en_cuatro_comunidades :
    reduccionAutonomica aragonSucesiones .hermano
        { baseImponible := euros 200000, edadDelCausahabiente := 70 } = euros 15000 ∧
      reduccionAutonomica cantabriaSucesiones .hermano
          { baseImponible := euros 200000, edadDelCausahabiente := 70 } = euros 25000 ∧
        reduccionAutonomica canariasSucesiones .hermano
            { baseImponible := euros 200000, edadDelCausahabiente := 70 } = euros 9300 ∧
          reduccionAutonomica balearsSucesiones .hermano
              { baseImponible := euros 200000, edadDelCausahabiente := 70 } = euros 8000 ∧
            reduccionAutonomica murciaSucesiones .hermano
              { baseImponible := euros 200000, edadDelCausahabiente := 70 } = 0 := by
  decide

/-- El requisito de edad que Cantabria exige al colateral decide la reducción: el hermano de sesenta y
cinco años no la tiene y el de sesenta y seis sí, y al tío y al sobrino les pasa lo mismo; el pariente
por afinidad no está sujeto al requisito, porque el párrafo final del art. 5.A) habla de «parientes
colaterales» y el suegro no lo es. -/
theorem el_requisito_de_edad_cantabro_del_colateral :
    reduccionAutonomica cantabriaSucesiones .hermano
        { baseImponible := euros 200000, edadDelCausahabiente := 65 } = 0 ∧
      reduccionAutonomica cantabriaSucesiones .hermano
          { baseImponible := euros 200000, edadDelCausahabiente := 66 } = euros 25000 ∧
        reduccionAutonomica cantabriaSucesiones .colateralTercerGrado
            { baseImponible := euros 200000, edadDelCausahabiente := 40 } = 0 ∧
          reduccionAutonomica cantabriaSucesiones .colateralTercerGrado
              { baseImponible := euros 200000, edadDelCausahabiente := 70 } = euros 8000 ∧
            reduccionAutonomica cantabriaSucesiones .afin
              { baseImponible := euros 200000, edadDelCausahabiente := 40 } = euros 8000 := by
  decide

/-- El requisito de edad no toca a los vínculos de los grupos I y II: el hijo de cuarenta años sigue
reduciendo los 50.000 € cántabros. -/
theorem el_requisito_de_edad_no_alcanza_al_hijo :
    reduccionAutonomica cantabriaSucesiones .descendienteMayor21
        { baseImponible := euros 200000, edadDelCausahabiente := 40 } = euros 50000 ∧
      reduccionAutonomica cantabriaSucesiones .descendienteMenor21
        { baseImponible := euros 200000, edadDelCausahabiente := 10 } = euros 105000 := by
  decide

/-- El tope canario del Grupo I baja con la edad: 138.650 € por debajo de diez años, 92.150 € de diez
a catorce, 57.650 € de quince a diecisiete y 40.400 € de dieciocho a veinte. -/
theorem el_tope_canario_baja_con_la_edad :
    topePorEdad [(10, euros 138650), (15, euros 92150), (18, euros 57650), (21, euros 40400)] 0 =
        some (euros 138650) ∧
      topePorEdad [(10, euros 138650), (15, euros 92150), (18, euros 57650), (21, euros 40400)] 12 =
        some (euros 92150) ∧
        topePorEdad [(10, euros 138650), (15, euros 92150), (18, euros 57650), (21, euros 40400)] 17 =
          some (euros 57650) ∧
          topePorEdad [(10, euros 138650), (15, euros 92150), (18, euros 57650), (21, euros 40400)] 20 =
            some (euros 40400) ∧
            topePorEdad [(10, euros 138650), (15, euros 92150), (18, euros 57650), (21, euros 40400)] 21 =
              none := by
  decide

/-- La bonificación manchega baja por escalones de base liquidable, sin ponderar por tramos, con los
límites fuera del escalón: 100 por 100 si la base es inferior a 175.000 €, 95 por 100 a partir de
175.000 €, 90 por 100 a partir de 225.000 €, 85 por 100 a partir de 275.000 € y 80 por 100 a partir de
300.000 €. La base que coincide exactamente con un límite cae en el escalón siguiente. -/
theorem la_bonificacion_manchega_baja_por_escalones :
    (bonificacionesGrupoII.map Prod.snd).all (fun pb => pb ≤ 10000) = true ∧
      BonificacionResto.porcentaje bonificacionCastellanoManchega (euros 174999) = 10000 ∧
        BonificacionResto.porcentaje bonificacionCastellanoManchega (euros 175000) = 9500 ∧
          BonificacionResto.porcentaje bonificacionCastellanoManchega (euros 225000) = 9000 ∧
            BonificacionResto.porcentaje bonificacionCastellanoManchega (euros 275000) = 8500 ∧
              BonificacionResto.porcentaje bonificacionCastellanoManchega (euros 300000) = 8000 ∧
                BonificacionResto.porcentaje bonificacionCastellanoManchega (euros 300001) = 8000 := by
  decide

/-- En la frontera manchega, una base liquidable de 175.000 € exactos cae en el escalón del 95 por 100 y
deja cuota a ingresar, mientras que un céntimo menos cae en el del 100 por 100 y no deja nada: el
límite no se computa en el escalón que se cierra. -/
theorem la_frontera_manchega_no_concede_el_escalon_cerrado :
    cuotaEfectivaISD castillaLaManchaSucesiones .descendienteMayor21
        { baseImponible := eurosC 190956 87, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 45 } ≠ 0 ∧
      cuotaEfectivaISD castillaLaManchaSucesiones .descendienteMayor21
        { baseImponible := eurosC 190956 86, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 45 } = 0 := by
  decide

/-- En Aragón la reducción estatal se acumula a la autonómica, pero el límite de 500.000 € es conjunto:
una herencia de 600.000 € a un hijo deja 100.000 € de base liquidable, y no los 584.043,13 € que
resultarían de restar solo la estatal. -/
theorem en_aragon_el_limite_es_conjunto :
    reduccionEstatalDe aragonSucesiones .descendienteMayor21 { reduccionEstatal := eurosC 15956 87 } =
        eurosC 15956 87 ∧
      baseLiquidableISD aragonSucesiones .descendienteMayor21
        { baseImponible := euros 600000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = euros 100000 ∧
        reduccionAutonomica aragonSucesiones .descendienteMayor21
          { baseImponible := euros 1000000, reduccionEstatal := eurosC 15956 87 } =
          eurosC 484043 13 := by
  decide

/-- En Castilla y León la reducción variable completa 400.000 € por diferencia con la estatal, de modo
que una herencia de 500.000 € a un hijo deja 100.000 € de base liquidable y la reducción autonómica es
de 384.043,13 €. -/
theorem en_castilla_y_leon_la_reduccion_completa_los_400_000 :
    baseLiquidableISD castillaYLeonSucesiones .descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = euros 100000 ∧
      reduccionAutonomica castillaYLeonSucesiones .descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87 } = eurosC 384043 13 := by
  decide

/-- Con el mismo hecho —un hijo de treinta años que recibe 500.000 €— Asturias sustituye la reducción
estatal por 300.000 € y deja 200.000 € de base liquidable, mientras Canarias sustituye la estatal por
los 23.125 € del hijo y deja 476.875 €, y Murcia, sin reducción propia, deja 484.043,13 €. -/
theorem la_sustitucion_puede_dejar_mas_base_que_la_estatal :
    baseLiquidableISD asturiasSucesiones .descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = euros 200000 ∧
      baseLiquidableISD canariasSucesiones .descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = euros 476875 ∧
        baseLiquidableISD murciaSucesiones .descendienteMayor21
          { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
            edadDelCausahabiente := 30 } = eurosC 484043 13 := by
  decide

/-- Illes Balears y Cantabria bonifican el 100 por 100 de la cuota al hijo de treinta años: no paga
nada. -/
example : SinCuotaISD balearsSucesiones .descendienteMayor21
    { baseImponible := euros 500000, edadDelCausahabiente := 30 } := by decide
example : SinCuotaISD cantabriaSucesiones .descendienteMayor21
    { baseImponible := euros 500000, edadDelCausahabiente := 30 } := by decide

/-- El hermano de 200.000 € y setenta años paga 20.907,33 € en Cantabria, donde se le bonifica la
mitad de la cuota, y más en Murcia, cuya deducción del 99 por 100 solo alcanza a los grupos I y II: el
Grupo III queda con la cuota íntegra y el coeficiente del art. 22.2. -/
theorem el_hermano_paga_menos_en_cantabria_que_en_murcia :
    cuotaEfectivaISD cantabriaSucesiones .hermano
        { baseImponible := euros 200000, edadDelCausahabiente := 70 } = eurosC 20907 33 ∧
      cuotaEfectivaISD cantabriaSucesiones .hermano
          { baseImponible := euros 200000, edadDelCausahabiente := 70 } <
        cuotaEfectivaISD murciaSucesiones .hermano
          { baseImponible := euros 200000, edadDelCausahabiente := 70 } := by
  decide

/-- Al hermano de cuarenta años no se le aplica la reducción cántabra, porque no es mayor de sesenta y
cinco, de modo que paga más que el hermano de setenta años, que además reduce 25.000 €; la bonificación
del 50 por 100 del art. 8, que no lleva requisito de edad, sigue dejándole por debajo del hermano de
cuarenta años de Murcia, cuyo Grupo III no tiene bonificación. -/
theorem el_hermano_joven_no_reduce_pero_si_bonifica :
    cuotaEfectivaISD cantabriaSucesiones .hermano
        { baseImponible := euros 200000, edadDelCausahabiente := 70 } <
      cuotaEfectivaISD cantabriaSucesiones .hermano
          { baseImponible := euros 200000, edadDelCausahabiente := 40 } ∧
      cuotaEfectivaISD cantabriaSucesiones .hermano
          { baseImponible := euros 200000, edadDelCausahabiente := 40 } <
        cuotaEfectivaISD murciaSucesiones .hermano
          { baseImponible := euros 200000, edadDelCausahabiente := 40 } := by
  decide

/-- Illes Balears bonifica el Grupo III del art. 36 bis: el 60 por 100 para el hermano y para el tío o
sobrino, que son colaterales de segundo y tercer grado por consanguinidad, y el 35 por 100 para el
pariente por afinidad, que es el resto del grupo. Cantabria solo bonifica el segundo grado, y Canarias,
el 99,9 por 100 del grupo entero. -/
theorem la_bonificacion_balear_del_grupo_iii :
    (balearsSucesiones.bonificacionDe .hermano).porcentaje 0 = 6000 ∧
      (balearsSucesiones.bonificacionDe .colateralTercerGrado).porcentaje 0 = 6000 ∧
        (balearsSucesiones.bonificacionDe .afin).porcentaje 0 = 3500 ∧
          (cantabriaSucesiones.bonificacionDe .hermano).porcentaje 0 = 5000 ∧
            (cantabriaSucesiones.bonificacionDe .colateralTercerGrado).porcentaje 0 = 0 ∧
              (canariasSucesiones.bonificacionDe .afin).porcentaje 0 = 9990 := by
  decide

/-- El hermano y el tío baleares, bonificados los dos al 60 por 100, liquidan la misma cuota y pagan
menos que el pariente por afinidad, bonificado al 35 por 100, sobre la misma adquisición de 200.000 €.
-/
theorem el_colateral_consanguineo_balear_paga_menos_que_el_afin :
    cuotaEfectivaISD balearsSucesiones .hermano
        { baseImponible := euros 200000, edadDelCausahabiente := 40 } =
      cuotaEfectivaISD balearsSucesiones .colateralTercerGrado
        { baseImponible := euros 200000, edadDelCausahabiente := 40 } ∧
      cuotaEfectivaISD balearsSucesiones .colateralTercerGrado
          { baseImponible := euros 200000, edadDelCausahabiente := 40 } <
        cuotaEfectivaISD balearsSucesiones .afin
          { baseImponible := euros 200000, edadDelCausahabiente := 40 } := by
  decide

/-- Aragón bonifica además el 99 por 100 de la cuota a los descendientes del Grupo I, que son los
menores de veintiuno (art. 131-12 del Decreto Legislativo 1/2005), de modo que el beneficio no va
íntegro a la base como en los otros vínculos aragoneses: con la misma base y la misma reducción, el
descendiente de diez años paga el uno por ciento de la cuota y el de treinta, la cuota entera. -/
theorem aragon_bonifica_el_grupo_i :
    (aragonSucesiones.bonificacionDe .descendienteMenor21).porcentaje 0 = 9900 ∧
      (aragonSucesiones.bonificacionDe .descendienteMayor21).porcentaje 0 = 0 ∧
        cuotaEfectivaISD aragonSucesiones .descendienteMenor21
            { baseImponible := euros 900000, edadDelCausahabiente := 10 } <
          cuotaEfectivaISD aragonSucesiones .descendienteMayor21
            { baseImponible := euros 900000, edadDelCausahabiente := 30 } := by
  decide

/-- Castilla-La Mancha bonifica el 95 por 100 de una cuota tributaria de 28.250,01 € y deja 1.412,51 €:
el escalón se aplica al conjunto de la cuota. -/
theorem el_escalon_manchego_sobre_el_conjunto_de_la_cuota :
    cuotaTributariaISD castillaLaManchaSucesiones .descendienteMayor21
        { baseImponible := euros 200000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = eurosC 28250 01 ∧
      cuotaEfectivaISD castillaLaManchaSucesiones .descendienteMayor21
        { baseImponible := euros 200000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = eurosC 1412 51 := by
  decide

/-- La deducción riojana del 99 por 100 del art. 37.2 deja la misma cuota que la murciana: 513,98 €
sobre una herencia de 300.000 € a un hijo de cuarenta años. -/
theorem la_deduccion_riojana_igual_a_la_murciana :
    cuotaEfectivaISD riojaSucesiones .descendienteMayor21
        { baseImponible := euros 300000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 40 } = eurosC 513 98 ∧
      cuotaEfectivaISD murciaSucesiones .descendienteMayor21
        { baseImponible := euros 300000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 40 } = eurosC 513 98 := by
  decide

/-- Solo Aragón y Castilla y León acumulan la reducción estatal: el tope de 500.000 € y los 400.000 €,
respectivamente, se computan con ella. Las otras ocho Comunidades no la acumulan, porque la sustituyen
—Asturias, Illes Balears, Canarias, Cantabria y Extremadura— o porque no tienen reducción por
parentesco —Castilla-La Mancha, Región de Murcia y La Rioja—. -/
theorem quien_acumula_la_reduccion_estatal :
    ((parametrosISD .aragon).reduccionDe .descendienteMayor21).acumulaLaEstatal = true ∧
      ((parametrosISD .castillaYLeon).reduccionDe .descendienteMayor21).acumulaLaEstatal = true ∧
        ((parametrosISD .asturias).reduccionDe .descendienteMayor21).acumulaLaEstatal = false ∧
          ((parametrosISD .balears).reduccionDe .descendienteMayor21).acumulaLaEstatal = false ∧
            ((parametrosISD .canarias).reduccionDe .descendienteMayor21).acumulaLaEstatal = false ∧
              ((parametrosISD .cantabria).reduccionDe .descendienteMayor21).acumulaLaEstatal =
                  false ∧
                ((parametrosISD .castillaLaMancha).reduccionDe .descendienteMayor21).acumulaLaEstatal =
                    false ∧
                  ((parametrosISD .extremadura).reduccionDe .descendienteMayor21).acumulaLaEstatal =
                      false ∧
                    ((parametrosISD .murcia).reduccionDe .descendienteMayor21).acumulaLaEstatal =
                        false ∧
                      ((parametrosISD .rioja).reduccionDe .descendienteMayor21).acumulaLaEstatal =
                          false := by
  decide

/-- En Aragón, el límite de 500.000 € no impide que la reducción estatal se reste: lo que hace es
computarla para que el total no pase del tope. -/
example : ((parametrosISD .aragon).reduccionDe .descendienteMayor21).acumulaLaEstatal = true ∧
    reduccionEstatalDe aragonSucesiones .descendienteMayor21 { reduccionEstatal := eurosC 15956 87 } =
      eurosC 15956 87 := by
  decide

/-- En Asturias, en cambio, la mejora de 300.000 € deja sin efecto la reducción estatal. -/
example : ((parametrosISD .asturias).reduccionDe .descendienteMayor21).acumulaLaEstatal = false ∧
    reduccionEstatalDe asturiasSucesiones .descendienteMayor21
      { reduccionEstatal := eurosC 15956 87 } = 0 := by
  decide

/-- El mínimo exento balear de 3.000.000 € anula la base liquidable de un patrimonio de esa cuantía y
deja 500.000 € de base a quien tiene 3.500.000 €. -/
example : baseLiquidableIP parametrosIPBalears .personal true true (euros 3000000) = 0 := by decide
example : baseLiquidableIP parametrosIPBalears .personal true true (euros 3500000) = euros 500000 := by
  decide

/-- El mínimo extremeño de 500.000 € deja 500.000 € de base liquidable sobre un patrimonio de
1.000.000 €, y la bonificación del 100 por 100 del art. 15 bis la deja en cero. -/
theorem extremadura_no_paga_patrimonio :
    baseLiquidableIP parametrosIPExtremadura .personal true true (euros 1000000) = euros 500000 ∧
      cuotaIntegraIP parametrosIPExtremadura .personal true true (euros 1000000) = eurosC 1664 36 ∧
        cuotaSatisfechaIP parametrosIPExtremadura .personal true true (euros 1000000) (euros 0) = 0 := by
  decide

/-- Aragón no bonifica el Patrimonio: un patrimonio de 5.000.000 € paga la cuota íntegra de
53.546,36 €, la misma que pagaría en Madrid antes de su bonificación. -/
theorem aragon_paga_la_cuota_integra :
    cuotaIntegraIP parametrosIPAragon .personal true true (euros 5000000) = eurosC 53546 36 ∧
      cuotaSatisfechaIP parametrosIPAragon .personal true true (euros 5000000) (euros 0) =
        eurosC 53546 36 := by
  decide

/-- [ITSGF 3.Quince] Región de Murcia, La Rioja y Cantabria nivelan con el ITSGF: con un patrimonio de
5.000.000 €, la carga conjunta de los dos impuestos es la cuota del ITSGF, 22.100 €, y no la del
Patrimonio. -/
theorem las_tres_nivelaciones_dejan_la_carga_en_el_itsgf :
    cargaConjuntaIP parametrosIPMurcia .personal true true (euros 5000000)
        (cuotaITSGF (euros 5000000)) = euros 22100 ∧
      cargaConjuntaIP parametrosIPRioja .personal true true (euros 5000000)
          (cuotaITSGF (euros 5000000)) = euros 22100 ∧
        cargaConjuntaIP parametrosIPCantabria .personal true true (euros 5000000)
            (cuotaITSGF (euros 5000000)) = euros 22100 := by
  decide

/-- [ITSGF 3.Quince] Extremadura llega a la misma carga conjunta con la bonificación plana del 100 por
100: 22.100 € por un patrimonio de 5.000.000 €, aunque en este caso no ingresa nada por el Patrimonio
y todo lo recauda el Estado. -/
theorem extremadura_y_murcia_pagan_lo_mismo :
    cargaConjuntaIP parametrosIPExtremadura .personal true true (euros 5000000)
        (cuotaITSGF (euros 5000000)) =
      cargaConjuntaIP parametrosIPMurcia .personal true true (euros 5000000)
        (cuotaITSGF (euros 5000000)) ∧
      cuotaSatisfechaIP parametrosIPExtremadura .personal true true (euros 5000000)
          (cuotaITSGF (euros 5000000)) = 0 ∧
        cuotaSatisfechaIP parametrosIPMurcia .personal true true (euros 5000000)
            (cuotaITSGF (euros 5000000)) = euros 22100 := by
  decide

/-- Solo Extremadura bonifica por completo la cuota del Patrimonio con un porcentaje plano; Aragón,
Canarias, Castilla-La Mancha y Castilla y León no bonifican. -/
example : bonificaTodaLaCuota parametrosIPExtremadura := by decide
example : ¬ bonificaTodaLaCuota parametrosIPAragon := by decide
example : ¬ bonificaTodaLaCuota parametrosIPCanarias := by decide
example : ¬ bonificaTodaLaCuota parametrosIPCastillaYLeon := by decide

/-- Las tres Comunidades que nivelan con el ITSGF y las siete que no. -/
example : nivelaConITSGF parametrosIPMurcia := by decide
example : nivelaConITSGF parametrosIPRioja := by decide
example : nivelaConITSGF parametrosIPCantabria := by decide
example : ¬ nivelaConITSGF parametrosIPBalears := by decide
example : ¬ nivelaConITSGF parametrosIPAsturias := by decide

/-- Por defecto (`minimoAutonomicoParaNoResidentes := false`), el sujeto por obligación real aplica
los 700.000 € estatales del art. 28.Tres LIP incluso cuando la mayoría de sus bienes están en
Extremadura; con el criterio en `true`, aplica los 500.000 € extremeños. -/
example : minimoExentoDe parametrosIPExtremadura .real false false = euros 700000 := by decide
example : minimoExentoDe parametrosIPExtremadura .real false true = euros 700000 := by decide
example : minimoExentoDe parametrosIPExtremadura .real false true
    { minimoAutonomicoParaNoResidentes := true } = euros 500000 := by decide
example : minimoExentoDe parametrosIPBalears .personal true true = euros 3000000 := by decide
example : minimoExentoDe parametrosIPAragon .personal true true = euros 700000 := by decide

/-- El mínimo exento autonómico de Extremadura y de Illes Balears solo alcanza al sujeto por
obligación real si se adopta el criterio `minimoAutonomicoParaNoResidentes` del módulo anterior: el
art. 14.1 extremeño se abre con «en el supuesto de obligación personal» y el art. 8 balear exige
residencia habitual, de modo que con el criterio en `false` los dos sujetos vuelven a los 700.000 €
estatales del art. 28.Dos LIP. -/
theorem el_minimo_autonomico_del_no_residente_depende_del_criterio :
    minimoExentoDe parametrosIPExtremadura .real false true
        { minimoAutonomicoParaNoResidentes := false } = euros 700000 ∧
      minimoExentoDe parametrosIPBalears .real false true
          { minimoAutonomicoParaNoResidentes := false } = euros 700000 ∧
        minimoExentoDe parametrosIPExtremadura .real false true
            { minimoAutonomicoParaNoResidentes := true } = euros 500000 := by
  decide

/-- La residencia habitual distingue también al sujeto por obligación personal: quien no reside en
Illes Balears no aplica el mínimo balear de 3.000.000 € aunque tribute por obligación personal. -/
theorem el_minimo_balear_exige_residencia_habitual :
    minimoExentoDe parametrosIPBalears .personal true true = euros 3000000 ∧
      minimoExentoDe parametrosIPBalears .personal false true = euros 700000 := by
  decide

/-- El mínimo exento de cada Comunidad es el que publica el Manual práctico de Patrimonio 2025 de la
AEAT: 700.000 € salvo en Illes Balears y Extremadura. -/
example : minimosExentos.length = 10 := by decide
example : (minimosExentos.map Prod.snd).all (fun m => euros 500000 ≤ m) = true := by decide

/-- Las diez Comunidades aplican la escala estatal del art. 30.2 LIP en el modelo —las tarifas propias
de Asturias, Illes Balears y Extremadura no se transcriben—, de modo que dos Comunidades con el mismo
mínimo exento liquidan la misma cuota íntegra. -/
example : cuotaIntegraIP parametrosIPCanarias .personal true true (euros 3500000) =
    cuotaIntegraIP parametrosIPAragon .personal true true (euros 3500000) := by decide
example : cuotaIntegraIP parametrosIPCastillaYLeon .personal true true (euros 3500000) =
    cuotaIntegraIP parametrosIPMurcia .personal true true (euros 3500000) := by decide

/-- La reducción canaria del Grupo I de un menor de doce años es de 92.150 € sobre una base de
200.000 €, y la base liquidable queda en 107.850 €. -/
example : reduccionAutonomica canariasSucesiones .descendienteMenor21
    { baseImponible := euros 200000, edadDelCausahabiente := 12 } = euros 92150 := by decide
example : baseLiquidableISD canariasSucesiones .descendienteMenor21
    { baseImponible := euros 200000, edadDelCausahabiente := 12 } = euros 107850 := by decide

/-- El tope de 50.000 € de Illes Balears se alcanza ya en el menor de diez años. -/
example : reduccionAutonomica balearsSucesiones .descendienteMenor21
    { baseImponible := euros 500000, edadDelCausahabiente := 10 } = euros 50000 := by decide

/-- La reducción extremeña del art. 17 es de 500.000 € para todos los causahabientes de los grupos I y
II, sin tramo por año menor de veintiuno: el menor de diez años y el de veinte reducen lo mismo, y el
cónyuge también. -/
theorem la_reduccion_extremenia_no_depende_de_la_edad :
    reduccionAutonomica extremaduraSucesiones .descendienteMenor21
        { baseImponible := euros 500000, edadDelCausahabiente := 10 } = euros 500000 ∧
      reduccionAutonomica extremaduraSucesiones .descendienteMenor21
          { baseImponible := euros 500000, edadDelCausahabiente := 20 } = euros 500000 ∧
        reduccionAutonomica extremaduraSucesiones .conyuge
          { baseImponible := euros 500000 } = euros 500000 := by
  decide

/-- El hijo de treinta años de Extremadura no paga nada sobre una herencia de 500.000 €: la reducción
de 500.000 € del art. 17 sustituye a la estatal y anula la base liquidable, que antes de la Ley 1/2024
era de 484.043,13 €. -/
theorem en_extremadura_el_hijo_de_500_000_no_paga :
    baseLiquidableISD extremaduraSucesiones .descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = 0 ∧
      SinCuotaISD extremaduraSucesiones .descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } := by
  decide

/-- [LISD 20.2] La reducción extremeña deja de acumular la estatal, como las otras cuatro mejoras: el
Grupo II de Extremadura computa 500.000 € y no 500.000 € más los 15.956,87 € estatales. -/
theorem extremadura_ya_no_acumula_la_estatal :
    reduccionEstatalDe extremaduraSucesiones .descendienteMayor21
        { reduccionEstatal := eurosC 15956 87 } = 0 ∧
      ((parametrosISD .extremadura).reduccionDe .descendienteMayor21).acumulaLaEstatal = false := by
  decide

/-- El hijo de treinta años de Asturias paga 31.640,84 € sobre una herencia de 500.000 €: la reducción
de 300.000 € sustituye a la estatal y no hay bonificación. -/
example : cuotaEfectivaISD asturiasSucesiones .descendienteMayor21
    { baseImponible := euros 500000, edadDelCausahabiente := 30 } = eurosC 31640 84 := by decide

/-- En Castilla y León la cuota efectiva del hijo es la cuota tributaria menos el 99 por 100 de ella
misma: la reducción variable deja 100.000 € de base liquidable y la bonificación del art. 17 bis solo
deja a ingresar el uno por 100 de la cuota. -/
theorem castilla_y_leon_bonifica_el_99 :
    cuotaEfectivaISD castillaYLeonSucesiones .descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } =
      cuotaTributariaISD castillaYLeonSucesiones .descendienteMayor21
          { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
            edadDelCausahabiente := 30 } -
        aplicarPuntosBasicos (cuotaTributariaISD castillaYLeonSucesiones .descendienteMayor21
          { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
            edadDelCausahabiente := 30 }) 9900 := by
  decide

/-- Los parámetros de cada Comunidad llevan su propia Comunidad: la instanciación no se cruza. -/
example : (parametrosISD .aragon).comunidad = .aragon := by decide
example : (parametrosISD .rioja).comunidad = .rioja := by decide
example : (parametrosIP .balears).comunidad = .balears := by decide
example : (parametrosIP .castillaYLeon).comunidad = .castillaYLeon := by decide

/-- Con una base liquidable inferior al mínimo exento no hay cuota del Patrimonio en ninguna de las
diez Comunidades. -/
example : cuotaIntegraIP parametrosIPBalears .personal true true (euros 2800000) = 0 := by decide
example : cuotaIntegraIP parametrosIPExtremadura .personal true true (euros 480000) = 0 := by decide

/-- Una reducción sin importe ni topes no reduce: es la posición de Región de Murcia, La Rioja y
Castilla-La Mancha en el Grupo II. -/
example : reduccionAutonomica murciaSucesiones .descendienteMayor21
    { baseImponible := euros 200000 } = 0 := by decide
example : reduccionAutonomica riojaSucesiones .conyuge { baseImponible := euros 200000 } = 0 := by
  decide
example : reduccionAutonomica castillaLaManchaSucesiones .ascendiente
    { baseImponible := euros 200000 } = 0 := by decide

/-- El importe de la bonificación nunca supera la cuota: en Canarias el 99,9 por 100 deja siempre algo
a ingresar. -/
example : bonificacionISD canariasSucesiones .descendienteMayor21
    { baseImponible := euros 200000, edadDelCausahabiente := 40 } <
    cuotaTributariaISD canariasSucesiones .descendienteMayor21
      { baseImponible := euros 200000, edadDelCausahabiente := 40 } := by decide

/-- La reducción asturiana de 300.000 € anula la base de una herencia de 200.000 €, de modo que un
hijo de cuarenta años no paga nada en Asturias y sí paga en Murcia, donde la reducción es la estatal y
la bonificación del 99 por 100 no llega a cero. -/
theorem la_reduccion_asturiana_anula_la_base_pequenia :
    tipoEfectivoISD asturiasSucesiones .descendienteMayor21
        { baseImponible := euros 200000, edadDelCausahabiente := 40 } = 0 ∧
      0 < tipoEfectivoISD murciaSucesiones .descendienteMayor21
        { baseImponible := euros 200000, edadDelCausahabiente := 40 } := by
  decide

/-! ## Propuestas para el núcleo

Este módulo repite a mano dos piezas que ya existen dos veces en el repositorio y que deberían vivir en
`Nucleo/` si se sigue ampliando la capa territorial:

* **Importes y porcentajes.** `LeyEspanola.ISD.Tipos` y `LeyEspanola.Patrimonio.Tipos` declaran por
  separado `Centimos`, `PuntosBasicos`, `euros`, `eurosC`, `restarTruncado`, `minCentimos`,
  `maxCentimos` y `aplicarPuntosBasicos`, con la misma definición. Un `Nucleo/Importes.lean` los
  unificaría; el coste hoy es que cada módulo territorial elige uno de los dos juegos al abrir
  nombres y que una comparación entre la cuota del ISD y la del Patrimonio exige cuidar de qué
  `Centimos` se habla, aunque los dos sean `Nat`.
* **Vocabulario de la capa autonómica.** `Reduccion`, `Bonificacion`, `Criterios`, `Comunidad` y
  `Parentesco` viven en `LeyEspanola.Territorial.ISDyIPAutonomico`, que es un módulo de contenido y no
  de vocabulario. Si el ITP y el AJD o el IRPF autonómicos necesitan el mismo vocabulario, conviene
  un `Nucleo/Autonomico.lean` con esos tipos y con el par `Comunidad`/`ComunidadResto` unificado en una
  sola enumeración de las quince Comunidades de régimen común; el `ComunidadResto` de este módulo
  existe solo porque el del módulo anterior tiene cinco constructores y no se podía ampliar sin
  editarlo.
-/

end LeyEspanola.Territorial.ISDyIPAutonomicoResto
