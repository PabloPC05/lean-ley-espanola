import LeyEspanola.ISD.SucesionesYDonaciones
import LeyEspanola.Patrimonio.ImpuestoPatrimonio
import LeyEspanola.Patrimonio.GrandesFortunas

/-!
# Capa autonómica del Impuesto sobre Sucesiones y Donaciones y del Impuesto sobre el Patrimonio

Los tributos cedidos no se liquidan solo con la norma estatal: la Comunidad Autónoma donde
reside el contribuyente aprueba reducciones propias en la base, bonificaciones en la cuota, un
mínimo exento distinto y, en su caso, su propia escala. Este módulo formaliza esa **capa
paramétrica** y la instancia para Madrid, Galicia, Cataluña, Andalucía y Comunidad Valenciana,
sobre los módulos estatales ya formalizados ([LISD 20.1], [LISD 20.2], [LISD 21], [LISD 22],
[LIP 28], [LIP 30] y [ITSGF 3.Quince]).

Se formaliza:
* el parentesco relevante a efectos autonómicos, con los seis vínculos que las leyes autonómicas
  separan y su encaje en los grupos del art. 20.2.a) LISD: descendientes menores de veintiún
  años, hijos de veintiún años o más, resto de descendientes de esa edad, cónyuge, ascendientes y
  colaterales de segundo y tercer grado ([LISD 20.2.a]);
* la reducción autonómica de la base imponible, con importe fijo, porcentaje de la base con tope y
  añadido por cada año menos de veintiuno, y la decisión de cada Comunidad de sustituir o de
  acumular la reducción estatal ([LISD 20.1], [LISD 20.2]);
* la bonificación autonómica de la cuota, plana o escalonada por tramos de base imponible
  ([LISD 22.1], [LISD 23.2]);
* la liquidación del ISD hasta la cuota efectiva: base liquidable, cuota íntegra por la escala
  estatal ([LISD 21.2]), cuota tributaria por el coeficiente multiplicador ([LISD 22.2]) y cuota
  efectiva tras la bonificación autonómica;
* el mínimo exento autonómico del Impuesto sobre el Patrimonio, con su escala propia y su
  bonificación de la cuota ([LIP 28.Uno], [LIP 28.Dos], [LIP 28.Tres], [LIP 30]);
* la cuota complementaria del ITSGF, que deduce la cuota del Patrimonio efectivamente satisfecha
  ([ITSGF 3.Quince]), y la carga conjunta de los dos impuestos;
* las cinco instanciaciones, cada una con las cifras de su norma y la fuente de donde se toman.

Las cifras autonómicas **son parámetros**, no constantes del modelo: `fuentes/` solo contiene los
textos estatales, de modo que las cinco instancias transcriben la norma autonómica vigente a la
fecha de su fuente y un cambio de importe se resuelve cambiando el parámetro, sin tocar ninguna
definición ni ningún teorema.

Galicia, Cataluña, Andalucía y la Comunitat Valenciana regulan sus reducciones por parentesco como
análogas a las del Estado y, por tanto, en sustitución de ellas: en las cuatro no se acumula la
reducción del art. 20.2.a) LISD. Madrid carece de reducción por parentesco y toma la estatal
([LISD 20.2], párrafo final).

Simplificaciones:
* Solo se modelan los instrumentos ligados al parentesco: reducciones de la base y bonificaciones
  de la cuota. Quedan fuera las reducciones por vivienda habitual, empresa familiar, discapacidad,
  seguros de vida, patrimonio cultural o donaciones en metálico de cada Comunidad, que son
  regímenes con requisitos propios y no se activan por el grado de parentesco.
  Caso: un hijo que hereda la vivienda habitual del causante en Andalucía reduce además el 99 %
  del valor de la vivienda por el art. 27 de la Ley 5/2021; el modelo solo le aplica la reducción
  por parentesco del art. 28 y la bonificación del art. 39, y su cuota efectiva sale mayor.
  Fuente: Ley 5/2021, arts. 27 a 31 (reducciones propias) frente al art. 28 (parentesco).
* Galicia tiene además una reducción por parentesco del Grupo I —1.000.000 € más 100.000 € por cada
  año menos de veintiuno, con tope de 1.500.000 €— que la instancia gallega no transcribe: el menor
  de veintiún años solo resta la reducción estatal del art. 20.2.a) LISD.
  Caso: una herencia de 500.000 € a un menor de diez años en Galicia deja 965,31 € de cuota en el
  modelo, porque solo descuenta los 47.858,59 € estatales antes de la deducción del 99 por 100; con
  la reducción gallega del Grupo I la base liquidable sería cero y la cuota también.
  Fuente: Decreto Legislativo 1/2011, art. 6.Dos.a) (redacción de la Ley 7/2022, de 27 de
  diciembre), y Axencia Tributaria de Galicia, «Sucesións. Beneficios fiscais».
* La escala aplicada al ISD es siempre la estatal del art. 21.2 LISD: las escalas propias de
  Andalucía (art. 37 de la Ley 5/2021), Galicia (arts. 9 y 10 del texto refundido) y la tarifa
  reducida gallega del 5, 7 y 9 por 100 para donaciones en escritura pública no se transcriben.
  Caso: una donación gallega de 200.000 € a un hijo formalizada en escritura pública tributa al
  5 por 100 con la tarifa propia y con la escala estatal del art. 21.2 en el modelo, que arranca en
  el 7,65 por 100.
  Fuente: Axencia Tributaria de Galicia, «Imposto sobre sucesións e doazóns. Doazóns».
* En el Impuesto sobre el Patrimonio solo se transcribe la escala autonómica valenciana
  (art. 9 de la Ley 13/1997); las demás instancias dejan la escala en `none` y aplican la estatal
  del art. 30.2 LIP. La escala catalana propia no se transcribe.
  Caso: un patrimonio de 3.000.000 € en la Comunitat Valenciana deja 1.000.000 € de base liquidable
  y paga 6.821,31 € con la escala propia, frente a 5.490,36 € con la estatal.
  Fuente: Ley 13/1997, art. 9 (redacción de la Ley 3/2020, de 30 de diciembre, vigente desde el 1 de
  enero de 2021).
* La corrección del error de salto del art. 22.2 LISD no se aplica: la cuota tributaria se toma sin
  corregir, con el coeficiente multiplicador del tramo, y la corrección se formaliza en
  `LeyEspanola.ISD.SucesionesYDonaciones` (`cuotaTributariaCorregida`).
  Caso: con una cuota íntegra de 1.000 € y un patrimonio preexistente de 402.753,11 €, el Grupo IV
  pasa de coeficiente 2,0000 a 2,1000 y la corrección rebaja 25 € la cuota; el modelo cobra los
  2.100 € sin rebaja.
  Fuente: LISD art. 22.2 (BOE-A-1987-28141).
* El límite conjunto de la cuota íntegra del art. 31 LIP no se aplica aquí: se formaliza en
  `LeyEspanola.Patrimonio.ImpuestoPatrimonio`. La carga conjunta que calcula este módulo es la
  suma de la cuota del Patrimonio satisfecha y de la cuota complementaria del ITSGF antes de ese
  límite.
  Caso: un contribuyente cuya suma de cuotas del IRPF, del Patrimonio y del ITSGF supera el 60 por
  100 de las bases imponibles del IRPF ve reducida su cuota por el art. 31 LIP, y el modelo no la
  reduce.
  Fuente: Ley 19/1991, art. 31 (BOE-A-1991-14392); Ley 38/2022, art. 3.Doce.
-/

namespace LeyEspanola.Territorial.ISDyIPAutonomico

open LeyEspanola.ISD (Centimos PuntosBasicos euros eurosC restarTruncado minCentimos
  maxCentimos minCentimos_le_izq minCentimos_le_der aplicarPuntosBasicos
  aplicarPuntosBasicos_le_importe)
open LeyEspanola.ISD.SucesionesYDonaciones (GrupoParentesco cuotaTributaria
  cuotaIntegraEstatal baseLiquidable)
open LeyEspanola.Patrimonio (Saldo Tramo)
open LeyEspanola.Patrimonio.ImpuestoPatrimonio (Obligacion MinimoExentoEstatal)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 22.1 y art. 23.2 LISD: ¿la bonificación autonómica se calcula sobre la cuota
  tributaria, es decir, sobre la cuota íntegra ya multiplicada por el coeficiente del art. 22.2
  (`true`, lectura adoptada, porque el art. 22.1 llama cuota tributaria a ese producto y el
  art. 23.2 ordena aplicar las bonificaciones autonómicas «con posterioridad» a las estatales),
  o sobre la cuota íntegra (`false`)?
  Caso: cuota íntegra de 14.354,41 €, coeficiente 1,5882 del Grupo III en el primer tramo de
  patrimonio preexistente y bonificación del 50 por 100 (Madrid): con `true` la cuota efectiva es
  11.398,84 € y con `false` 7.177,21 €.
  Fuente: LISD arts. 22.1 y 23.2 (BOE-A-1987-28141); el art. 23.2 dice «se aplicarán con
  posterioridad a las reguladas por la normativa del Estado». -/
  bonificacionSobreCuotaTributaria : Bool := true
  /-- Art. 28.Tres LIP y disposición adicional cuarta LIP: ¿se aplica el mínimo exento autonómico al
  sujeto por obligación real cuyos bienes estén mayoritariamente en la Comunidad?
  `false` (lectura adoptada por defecto): el no residente por obligación real aplica siempre los
  700.000 € estatales del art. 28.Dos a los que remite expresamente el art. 28.Tres, en consonancia
  además con las normas autonómicas que reservan su mínimo a la obligación personal (p. ej., art. 8
  de la Ley 13/1997 valenciana, art. 8 del DLeg 1/2014 balear y art. 14.1 del DLeg 1/2018 extremeño).
  `true`: la disposición adicional cuarta extiende también el mínimo exento autonómico al sujeto por
  obligación real cuando el mayor valor de sus bienes radique en la Comunidad (lectura relevante en
  normas como el art. 621-1 del DLeg 1/2024 catalán, que fija 500.000 € sin restringirlo expresamente
  a la obligación personal).
  Caso: un no residente con 800.000 € de bienes, 500.000 € de ellos en Cataluña, tiene una base
  liquidable de 100.000 € con `false` (mínimo estatal de 700.000 €) y de 300.000 € con `true`
  (mínimo catalán de 500.000 €).
  Fuente: LIP art. 28.Dos, art. 28.Tres y disposición adicional cuarta (BOE-A-1991-14392); Ley
  13/1997 de la Comunitat Valenciana, art. 8 (BOE-A-1998-8202); Decret legislatiu 1/2024 de
  Catalunya, art. 621-1 (BOE-A-2024-6951). -/
  minimoAutonomicoParaNoResidentes : Bool := false

/-! ## Comunidades, modalidades y parentesco -/

/-- Comunidades Autónomas de régimen común que este módulo instancia. -/
inductive Comunidad where
  | madrid
  | galicia
  | cataluna
  | andalucia
  | valenciana
  deriving DecidableEq, Repr, Inhabited

/-- Modalidad del Impuesto sobre Sucesiones y Donaciones: las dos que tienen instrumentos propios
por razón de parentesco. -/
inductive Modalidad where
  | sucesiones
  | donaciones
  deriving DecidableEq, Repr, Inhabited

/-- Vínculo de parentesco que las leyes autonómicas distinguen al graduar sus reducciones y
bonificaciones. El Grupo II del art. 20.2.a) LISD mezcla descendientes de veintiún años o más,
cónyuges y ascendientes, pero las normas autonómicas los separan: Cataluña da 100.000 € al cónyuge
y al hijo de veintiún años o más, 50.000 € al resto de descendientes y 30.000 € a los ascendientes
(Llibre sisè del Codi tributari, art. 631-2), y Galicia bonifica al Grupo I y reduce un millón al
Grupo II. -/
inductive Parentesco where
  /-- [LISD 20.2.a] Descendientes y adoptados menores de veintiún años, de cualquier grado: Grupo I. -/
  | descendienteMenor21
  /-- [LISD 20.2.a] Hijos y adoptados de veintiún años o más: Grupo II. -/
  | descendienteMayor21
  /-- [LISD 20.2.a] Nietos, bisnietos y demás descendientes de grado segundo o ulterior de
  veintiún años o más: Grupo II. El art. 20.2.a) LISD los une a los hijos, pero varias Comunidades
  los separan (Cataluña: 50.000 € frente a los 100.000 € del hijo). -/
  | restoDescendientes
  /-- [LISD 20.2.a] Cónyuge: Grupo II. -/
  | conyuge
  /-- [LISD 20.2.a] Ascendientes y adoptantes: Grupo II. -/
  | ascendiente
  /-- [LISD 20.2.a] Colaterales de segundo y tercer grado, y ascendientes y descendientes por
  afinidad: Grupo III. -/
  | colateralSegundoOTercerGrado
  deriving DecidableEq, Repr, Inhabited

/-- [LISD 20.2.a] Grupo de parentesco en que cae cada vínculo. -/
def Parentesco.grupo : Parentesco → GrupoParentesco
  | .descendienteMenor21 => .i
  | .descendienteMayor21 => .ii
  | .restoDescendientes => .ii
  | .conyuge => .ii
  | .ascendiente => .ii
  | .colateralSegundoOTercerGrado => .iii

/-- [LISD 20.2.a] Los cuatro vínculos del Grupo II comparten grupo: la separación es autonómica, no
estatal, y por eso el coeficiente multiplicador del art. 22.2 es el mismo para los cuatro. -/
theorem los_cuatro_vinculos_del_grupo_ii_comparten_grupo :
    Parentesco.descendienteMayor21.grupo = .ii ∧ Parentesco.restoDescendientes.grupo = .ii ∧
      Parentesco.conyuge.grupo = .ii ∧ Parentesco.ascendiente.grupo = .ii := by decide

/-- [LISD 20.2.a] El colateral de segundo y tercer grado es el único vínculo de este módulo que cae
en el Grupo III y, por tanto, el único que soporta el coeficiente del 1,5882 en el primer tramo. -/
theorem el_colateral_es_el_unico_del_grupo_iii :
    Parentesco.colateralSegundoOTercerGrado.grupo = .iii ∧
      Parentesco.descendienteMenor21.grupo = .i := by decide

/-! ## Reducciones autonómicas de la base imponible -/

/-- Reducción propia de una Comunidad en la base del ISD. Las leyes autonómicas la escriben como un
importe fijo, como un porcentaje de la base con un tope, como un importe que crece por cada año
menos de veintiuno del causahabiente o como una combinación de las tres cosas. Ninguna de las cinco
instancias de este módulo usa el porcentaje —las cinco reducen por importe—, pero el parámetro lo
necesitan las Comunidades que gradúan la reducción en proporción a la base. -/
structure Reduccion where
  /-- Importe fijo en céntimos. -/
  importe : Centimos := 0
  /-- Porcentaje de la base imponible que se reduce, en puntos básicos. -/
  porcentajePB : PuntosBasicos := 0
  /-- Importe que se añade por cada año menos de veintiuno del causahabiente. -/
  porAnioMenor21 : Centimos := 0
  /-- Tope de la reducción resultante; `none` si la ley no lo fija. -/
  tope : Option Centimos := none
  /-- La Comunidad sustituye con esta reducción la del Estado en lugar de acumularla. -/
  sustituyeALaEstatal : Bool := false
  deriving DecidableEq, Repr

/-- Reducción antes de aplicar el tope: el importe fijo, más el añadido por edad, más el porcentaje
de la base imponible. -/
def Reduccion.bruta (r : Reduccion) (edad : Nat) (base : Centimos) : Centimos :=
  r.importe + r.porAnioMenor21 * (21 - edad) + aplicarPuntosBasicos base r.porcentajePB

/-- [LISD 20.1] [LISD 20.2] Reducción autonómica aplicable a una base imponible: la bruta, recortada
en el tope que fije la Comunidad. -/
def Reduccion.aplicar (r : Reduccion) (edad : Nat) (base : Centimos) : Centimos :=
  match r.tope with
  | some t => minCentimos (r.bruta edad base) t
  | none => r.bruta edad base

/-- El tope de la reducción nunca se supera. -/
theorem Reduccion.aplicar_le_tope (r : Reduccion) (edad : Nat) (base t : Centimos)
    (h : r.tope = some t) : r.aplicar edad base ≤ t := by
  unfold Reduccion.aplicar
  rw [h]
  exact minCentimos_le_der _ _

/-- Sin tope, la reducción aplicable es la bruta. -/
theorem Reduccion.aplicar_sin_tope (r : Reduccion) (edad : Nat) (base : Centimos)
    (h : r.tope = none) : r.aplicar edad base = r.bruta edad base := by
  unfold Reduccion.aplicar
  rw [h]

/-- El tope solo puede rebajar la reducción, nunca aumentarla. -/
theorem Reduccion.aplicar_le_bruta (r : Reduccion) (edad : Nat) (base : Centimos) :
    r.aplicar edad base ≤ r.bruta edad base := by
  unfold Reduccion.aplicar
  split
  · exact minCentimos_le_izq _ _
  · exact Nat.le_refl _

/-- Una reducción sin importe, sin porcentaje ni añadido por edad no reduce nada: es la posición de
las Comunidades que no tienen reducción propia por parentesco (Madrid en sucesiones, por ejemplo). -/
theorem Reduccion.neutra (edad : Nat) (base : Centimos) :
    ({} : Reduccion).aplicar edad base = 0 := by
  simp [Reduccion.aplicar, Reduccion.bruta, aplicarPuntosBasicos]

/-- La reducción catalana del Grupo I del art. 631-2 del Llibre sisè del Codi tributari (Decret
legislatiu 1/2024, de 12 de març): 100.000 € más 12.000 € por cada año menos de veintiuno, con un
tope de 196.000 €. Sustituye a la reducción estatal del art. 20.2.a) LISD, que no se acumula. -/
def reduccionCatalanaGrupoI : Reduccion :=
  { importe := euros 100000, porAnioMenor21 := euros 12000, tope := some (euros 196000),
    sustituyeALaEstatal := true }

example : ({} : Reduccion).aplicar 30 (euros 100000) = 0 := by decide
/-- La reducción valenciana del Grupo II no se acumula a la estatal: el importe de 100.000 € es el que
se resta de una base de 400.000 €, sin sumarle los 15.956,87 € estatales. -/
example : ({ importe := euros 100000, sustituyeALaEstatal := true } : Reduccion).aplicar 30
    (euros 400000) = euros 100000 := by decide

/-- El tope del Grupo I catalán se alcanza antes de los veintiún años: a los cero años la reducción
sería 100.000 € más 12.000 € por cada año, y el tope la deja en 196.000 €; a los veintiún años, en
cambio, la reducción es el importe fijo. -/
example : reduccionCatalanaGrupoI.aplicar 0 (euros 1000000) = euros 196000 ∧
    reduccionCatalanaGrupoI.aplicar 21 (euros 1000000) = euros 100000 := by
  decide

/-- Una reducción puramente porcentual, con un porcentaje que no supera el 100 por 100, nunca supera
la base imponible: no puede dejar base liquidable negativa por sí sola. -/
theorem Reduccion.porcentual_no_supera_la_base (pb : PuntosBasicos) (hpb : pb ≤ 10000)
    (edad : Nat) (base : Centimos) :
    ({ porcentajePB := pb } : Reduccion).aplicar edad base ≤ base := by
  simp only [Reduccion.aplicar, Reduccion.bruta, Nat.zero_add, Nat.zero_mul]
  exact aplicarPuntosBasicos_le_importe base pb hpb

/-! ## Bonificaciones autonómicas de la cuota -/

/-- Bonificación autonómica de la cuota. Puede ser un porcentaje único de la cuota o una escala
decreciente por tramos de base imponible, que es como la regula Cataluña para los grupos I y II
([LISD 23.2]). -/
structure Bonificacion where
  /-- Porcentaje único aplicado a toda la cuota cuando no hay escalones. -/
  pb : PuntosBasicos := 0
  /-- Escalones sobre la base imponible: cada par es el límite superior del escalón (`none` en el
  último) y el porcentaje que se bonifica de la parte de cuota que le corresponde. -/
  escalones : List (Option Centimos × PuntosBasicos) := []
  deriving DecidableEq, Repr

/-- Bonificación escalonada: cada escalón bonifica el porcentaje que le corresponde de la parte de
cuota proporcional a su tramo de base imponible. La proporción se calcula con división entera
truncada, como el resto del repositorio. -/
def bonificacionEscalonada (escalones : List (Option Centimos × PuntosBasicos))
    (base cuota : Centimos) : Centimos :=
  let rec aux : List (Option Centimos × PuntosBasicos) → Centimos → Centimos
    | [], _ => 0
    | (fin, pb) :: resto, inicio =>
      let finEfectivo := match fin with
        | some f => minCentimos f base
        | none => base
      let porcion := if base = 0 then 0 else cuota * (finEfectivo - inicio) / base
      aplicarPuntosBasicos porcion pb + aux resto (maxCentimos finEfectivo inicio)
  aux escalones 0

/-- Importe de la bonificación autonómica sobre una cuota, con la base imponible que sirve de
referencia a los escalones. -/
def Bonificacion.importe (b : Bonificacion) (base cuota : Centimos) : Centimos :=
  match b.escalones with
  | [] => aplicarPuntosBasicos cuota b.pb
  | escalones => bonificacionEscalonada escalones base cuota

/-- El porcentaje del 100 por 100 deja la cuota en cero. -/
theorem Bonificacion.cien_por_cien (b : Bonificacion) (base cuota : Centimos)
    (hEscalones : b.escalones = []) (hPb : b.pb = 10000) : b.importe base cuota = cuota := by
  have hCien : aplicarPuntosBasicos cuota 10000 = cuota := by
    unfold aplicarPuntosBasicos
    exact Nat.mul_div_cancel _ (by decide : 0 < 10000)
  simp [Bonificacion.importe, hEscalones, hPb, hCien]

example : ({ pb := 10000 } : Bonificacion).importe (euros 100000) (euros 5000) = euros 5000 := by
  decide
example : ({} : Bonificacion).importe (euros 100000) (euros 5000) = 0 := by decide

/-- Una bonificación sin porcentaje ni escalones no bonifica nada. -/
theorem Bonificacion.neutra (base cuota : Centimos) :
    ({} : Bonificacion).importe base cuota = 0 := by
  simp [Bonificacion.importe, aplicarPuntosBasicos]

/-! ## Parámetros y liquidación del Impuesto sobre Sucesiones y Donaciones -/

/-- Instrumentos propios de una Comunidad en el ISD para una modalidad y unos vínculos de
parentesco. -/
structure ParametrosISD where
  /-- Comunidad que aprueba el régimen. -/
  comunidad : Comunidad := .madrid
  /-- Modalidad a la que se aplica. -/
  modalidad : Modalidad := .sucesiones
  /-- Reducción para descendientes menores de veintiún años. -/
  reduccionMenor21 : Reduccion := {}
  /-- Reducción para hijos y adoptados de veintiún años o más. -/
  reduccionMayor21 : Reduccion := {}
  /-- Reducción para nietos y demás descendientes de grado segundo o ulterior de veintiún años o
  más. -/
  reduccionRestoDescendientes : Reduccion := {}
  /-- Reducción para el cónyuge. -/
  reduccionConyuge : Reduccion := {}
  /-- Reducción para ascendientes. -/
  reduccionAscendiente : Reduccion := {}
  /-- Reducción para colaterales de segundo y tercer grado. -/
  reduccionColateral : Reduccion := {}
  /-- Bonificación de la cuota para descendientes menores de veintiún años. -/
  bonificacionMenor21 : Bonificacion := {}
  /-- Bonificación de la cuota para hijos y adoptados de veintiún años o más. -/
  bonificacionMayor21 : Bonificacion := {}
  /-- Bonificación de la cuota para nietos y demás descendientes de grado segundo o ulterior de
  veintiún años o más. -/
  bonificacionRestoDescendientes : Bonificacion := {}
  /-- Bonificación de la cuota para el cónyuge. -/
  bonificacionConyuge : Bonificacion := {}
  /-- Bonificación de la cuota para ascendientes. -/
  bonificacionAscendiente : Bonificacion := {}
  /-- Bonificación de la cuota para colaterales de segundo y tercer grado. -/
  bonificacionColateral : Bonificacion := {}
  deriving DecidableEq, Repr

/-- Reducción que la Comunidad aprueba para cada vínculo. -/
def ParametrosISD.reduccionDe (p : ParametrosISD) : Parentesco → Reduccion
  | .descendienteMenor21 => p.reduccionMenor21
  | .descendienteMayor21 => p.reduccionMayor21
  | .restoDescendientes => p.reduccionRestoDescendientes
  | .conyuge => p.reduccionConyuge
  | .ascendiente => p.reduccionAscendiente
  | .colateralSegundoOTercerGrado => p.reduccionColateral

/-- Bonificación que la Comunidad aprueba para cada vínculo. -/
def ParametrosISD.bonificacionDe (p : ParametrosISD) : Parentesco → Bonificacion
  | .descendienteMenor21 => p.bonificacionMenor21
  | .descendienteMayor21 => p.bonificacionMayor21
  | .restoDescendientes => p.bonificacionRestoDescendientes
  | .conyuge => p.bonificacionConyuge
  | .ascendiente => p.bonificacionAscendiente
  | .colateralSegundoOTercerGrado => p.bonificacionColateral

/-- Datos de una adquisición a efectos de la liquidación autonómica. -/
structure AdquisicionISD where
  /-- Base imponible antes de reducciones ([LISD 9.1]). -/
  baseImponible : Centimos := 0
  /-- Edad del causahabiente, que solo usan las reducciones que crecen por año menos de veintiuno. -/
  edadDelCausahabiente : Nat := 21
  /-- Patrimonio preexistente del contribuyente ([LISD 22.2]). -/
  patrimonioPreexistente : Centimos := 0
  /-- Reducción estatal del art. 20.2 LISD que ya corresponda a la adquisición. -/
  reduccionEstatal : Centimos := 0
  deriving DecidableEq, Repr

/-- [LISD 20.1] [LISD 20.2] Reducción autonómica de la base imponible. -/
def reduccionAutonomica (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD) : Centimos :=
  (p.reduccionDe r).aplicar a.edadDelCausahabiente a.baseImponible

/-- [LISD 20.1] Reducción estatal que la liquidación toma: la del art. 20.2 LISD salvo que la
Comunidad la sustituya por la suya propia, en cuyo caso no se acumula. -/
def reduccionEstatalDe (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD) : Centimos :=
  if (p.reduccionDe r).sustituyeALaEstatal then 0 else a.reduccionEstatal

/-- [LISD 20.1] Base liquidable: la base imponible menos la reducción estatal aplicable y menos la
reducción autonómica, en el orden que impone el art. 20.1. -/
def baseLiquidableISD (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD) : Centimos :=
  baseLiquidable a.baseImponible (reduccionEstatalDe p r a) (reduccionAutonomica p r a)

/-- [LISD 21.2] Cuota íntegra: la escala estatal aplicada a la base liquidable. -/
def cuotaIntegraISD (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD) : Centimos :=
  cuotaIntegraEstatal (baseLiquidableISD p r a)

/-- [LISD 22.1] [LISD 22.2] Cuota tributaria: la cuota íntegra multiplicada por el coeficiente del
art. 22.2 o, si el criterio lo fija así, la cuota íntegra sin coeficiente. -/
def cuotaTributariaISD (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD)
    (c : Criterios := {}) : Centimos :=
  if c.bonificacionSobreCuotaTributaria then
    cuotaTributaria (cuotaIntegraISD p r a) a.patrimonioPreexistente r.grupo
  else cuotaIntegraISD p r a

/-- [LISD 23.2] Bonificación autonómica que procede sobre la cuota tributaria. -/
def bonificacionISD (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD)
    (c : Criterios := {}) : Centimos :=
  (p.bonificacionDe r).importe a.baseImponible (cuotaTributariaISD p r a c)

/-- Cuota efectiva del ISD tras la bonificación autonómica: lo que ingresa el contribuyente. -/
def cuotaEfectivaISD (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD)
    (c : Criterios := {}) : Centimos :=
  restarTruncado (cuotaTributariaISD p r a c) (bonificacionISD p r a c)

/-- Tipo efectivo del ISD en puntos básicos sobre la base imponible: la cuota efectiva dividida por
la base imponible. -/
def tipoEfectivoISD (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD)
    (c : Criterios := {}) : PuntosBasicos :=
  if a.baseImponible = 0 then 0 else cuotaEfectivaISD p r a c * 10000 / a.baseImponible

/-- La bonificación autonómica nunca deja una cuota efectiva superior a la cuota tributaria. -/
theorem la_bonificacion_no_aumenta_la_cuota (p : ParametrosISD) (r : Parentesco)
    (a : AdquisicionISD) (c : Criterios) :
    cuotaEfectivaISD p r a c ≤ cuotaTributariaISD p r a c := by
  unfold cuotaEfectivaISD restarTruncado
  exact Nat.sub_le _ _

/-- La base liquidable no supera la base imponible. -/
theorem la_base_liquidable_no_supera_la_imponible (p : ParametrosISD) (r : Parentesco)
    (a : AdquisicionISD) : baseLiquidableISD p r a ≤ a.baseImponible := by
  unfold baseLiquidableISD baseLiquidable restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- Cuando la Comunidad sustituye la reducción estatal, el modelo no suma las dos: la estatal deja
de restarse. -/
theorem la_sustitucion_ignora_la_reduccion_estatal (p : ParametrosISD) (r : Parentesco)
    (a : AdquisicionISD) (h : (p.reduccionDe r).sustituyeALaEstatal = true) :
    reduccionEstatalDe p r a = 0 := by
  simp [reduccionEstatalDe, h]

/-! ## Mínimo exento, escala y bonificación del Impuesto sobre el Patrimonio -/

/-- Instrumentos propios de una Comunidad en el Impuesto sobre el Patrimonio. -/
structure ParametrosIP where
  /-- Comunidad que aprueba el régimen. -/
  comunidad : Comunidad := .madrid
  /-- Mínimo exento aprobado por la Comunidad; `none` si no lo ha regulado. -/
  minimoExento : Option Centimos := none
  /-- Bonificación autonómica de la cuota, en puntos básicos. -/
  bonificacionPB : PuntosBasicos := 0
  /-- Escala autonómica; `none` si la Comunidad no la ha aprobado. -/
  escalaAutonomica : Option (List Tramo) := none
  deriving DecidableEq, Repr

/-- [LIP 28.Uno] [LIP 28.Dos] [LIP 28.Tres] Mínimo exento aplicable: el autonómico para el sujeto
por obligación personal residente en la Comunidad y, con el criterio de la disposición adicional
cuarta, para el sujeto por obligación real cuyos bienes estén mayoritariamente en ella; en los demás
casos, los 700.000 € estatales. -/
def minimoExentoDe (p : ParametrosIP) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (c : Criterios := {}) : Centimos :=
  match p.minimoExento with
  | none => MinimoExentoEstatal
  | some m =>
    if o = .real then
      if c.minimoAutonomicoParaNoResidentes && mayoriaDeBienesEnLaComunidad then m
      else MinimoExentoEstatal
    else if residenteHabitual then m else MinimoExentoEstatal

/-- [LIP 28] Base liquidable del Patrimonio: la base imponible menos el mínimo exento aplicable. -/
def baseLiquidableIP (p : ParametrosIP) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo) (c : Criterios := {}) : Centimos :=
  LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable baseImponible
    (minimoExentoDe p o residenteHabitual mayoriaDeBienesEnLaComunidad c)

/-- [LIP 30] Escala aplicable: la autonómica o, en su defecto, la estatal; en la obligación real,
siempre la estatal. -/
def escalaIPDe (p : ParametrosIP) (o : Obligacion) : List Tramo :=
  LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaAplicablePorObligacion o p.escalaAutonomica

/-- [LIP 30] Cuota íntegra del Patrimonio. -/
def cuotaIntegraIP (p : ParametrosIP) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo) (c : Criterios := {}) : Centimos :=
  LeyEspanola.Patrimonio.ImpuestoPatrimonio.cuotaIntegra (escalaIPDe p o)
    (baseLiquidableIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c)

/-- Bonificación autonómica de la cuota del Patrimonio. -/
def bonificacionIP (p : ParametrosIP) (cuota : Centimos) : Centimos :=
  aplicarPuntosBasicos cuota p.bonificacionPB

/-- Cuota del Patrimonio efectivamente satisfecha: la íntegra menos la bonificación autonómica. -/
def cuotaSatisfechaIP (p : ParametrosIP) (o : Obligacion) (residenteHabitual : Bool)
    (mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo) (c : Criterios := {}) : Centimos :=
  restarTruncado
    (cuotaIntegraIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c)
    (bonificacionIP p
      (cuotaIntegraIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c))

/-- Un mínimo exento autonómico más alto deja una base liquidable menor o igual. -/
theorem el_minimo_autonomico_rebaja_la_base (b : Saldo) {m1 m2 : Centimos} (h : m1 ≤ m2) :
    LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable b m2 ≤
      LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable b m1 := by
  unfold LeyEspanola.Patrimonio.ImpuestoPatrimonio.baseLiquidable
  have h' : Int.ofNat m1 ≤ Int.ofNat m2 := Int.ofNat_le.mpr h
  exact Int.toNat_le_toNat (by omega)

/-- La cuota satisfecha nunca supera la cuota íntegra: la bonificación autonómica solo resta. -/
theorem la_bonificacion_no_aumenta_la_cuota_del_patrimonio (p : ParametrosIP) (o : Obligacion)
    (residenteHabitual mayoriaDeBienesEnLaComunidad : Bool) (baseImponible : Saldo)
    (c : Criterios) :
    cuotaSatisfechaIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c ≤
      cuotaIntegraIP p o residenteHabitual mayoriaDeBienesEnLaComunidad baseImponible c := by
  unfold cuotaSatisfechaIP restarTruncado
  exact Nat.sub_le _ _

/-- ¿Bonifica la Comunidad por completo la cuota del Patrimonio? -/
def ParametrosIP.bonificaTodaLaCuota (p : ParametrosIP) : Prop := p.bonificacionPB = 10000

instance (p : ParametrosIP) : Decidable p.bonificaTodaLaCuota := by
  unfold ParametrosIP.bonificaTodaLaCuota
  infer_instance

/-- ¿La liquidación del ISD no ingresa nada? -/
def SinCuotaISD (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD)
    (c : Criterios := {}) : Prop := cuotaEfectivaISD p r a c = 0

instance (p : ParametrosISD) (r : Parentesco) (a : AdquisicionISD) (c : Criterios) :
    Decidable (SinCuotaISD p r a c) := by
  unfold SinCuotaISD
  infer_instance

/-! ## Cuota complementaria del ITSGF y carga conjunta -/

/-- [ITSGF 3.Nueve] [ITSGF 3.Once] Cuota íntegra del ITSGF sobre la base imponible, con su mínimo
exento estatal de 700.000 € y su tarifa. El mínimo exento del ITSGF no depende de la Comunidad. -/
def cuotaITSGF (baseImponible : Centimos) : Centimos :=
  LeyEspanola.Patrimonio.GrandesFortunas.cuotaIntegraDeLaBaseImponible baseImponible

/-- [ITSGF 3.Quince] Cuota complementaria: la del ITSGF menos la cuota del Patrimonio efectivamente
satisfecha, sin bajar de cero. -/
def cuotaComplementariaGF (cuotaDelITSGF cuotaSatisfechaDelPatrimonio : Centimos) : Centimos :=
  restarTruncado cuotaDelITSGF cuotaSatisfechaDelPatrimonio

/-- Carga conjunta de los dos impuestos: lo que se ingresa por el Patrimonio más lo que se ingresa
por el ITSGF. -/
def cargaConjunta (cuotaSatisfechaDelPatrimonio cuotaDelITSGF : Centimos) : Centimos :=
  cuotaSatisfechaDelPatrimonio + cuotaComplementariaGF cuotaDelITSGF cuotaSatisfechaDelPatrimonio

/-- [ITSGF 3.Quince] La carga conjunta es el mayor de los dos impuestos: el ITSGF completa al
Patrimonio hasta su propia cuota y no se suma a ella. -/
theorem la_carga_conjunta_es_el_mayor_de_los_dos (cuotaPatrimonio cuotaGF : Centimos) :
    cargaConjunta cuotaPatrimonio cuotaGF = maxCentimos cuotaPatrimonio cuotaGF := by
  show cuotaPatrimonio + (cuotaGF - cuotaPatrimonio) = maxCentimos cuotaPatrimonio cuotaGF
  unfold maxCentimos
  by_cases h : cuotaPatrimonio ≤ cuotaGF
  · rw [ite_eq_left h, Nat.add_sub_of_le h]
  · rw [ite_eq_right h, Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.lt_of_not_ge h)), Nat.add_zero]

/-- [ITSGF 3.Quince] Mientras la cuota del Patrimonio no supere la del ITSGF, la bonificación
autonómica del Patrimonio no ahorra nada: la cuota complementaria sube exactamente lo que baja la
del Patrimonio. Es la interacción que neutraliza las bonificaciones del 100 por 100. -/
theorem la_bonificacion_autonomica_no_ahorra_si_el_itsgf_la_cubre (cuotaDelPatrimonio
    bonificacion cuotaDelITSGF : Centimos) (hCubre : cuotaDelPatrimonio ≤ cuotaDelITSGF) :
    cargaConjunta (cuotaDelPatrimonio - bonificacion) cuotaDelITSGF =
      cargaConjunta cuotaDelPatrimonio cuotaDelITSGF := by
  have hMenor : cuotaDelPatrimonio - bonificacion ≤ cuotaDelITSGF :=
    Nat.le_trans (Nat.sub_le _ _) hCubre
  show (cuotaDelPatrimonio - bonificacion) +
      (cuotaDelITSGF - (cuotaDelPatrimonio - bonificacion)) =
    cuotaDelPatrimonio + (cuotaDelITSGF - cuotaDelPatrimonio)
  rw [Nat.add_sub_of_le hMenor, Nat.add_sub_of_le hCubre]

/-- [ITSGF 3.Quince] Si, en cambio, el ITSGF no llega a la cuota del Patrimonio, la bonificación
autonómica se convierte en ahorro íntegro: la carga conjunta baja exactamente en su importe. -/
theorem la_bonificacion_ahorra_si_el_itsgf_no_llega (cuotaDelPatrimonio bonificacion
    cuotaDelITSGF : Centimos) (hb : bonificacion ≤ cuotaDelPatrimonio)
    (hNoLlega : cuotaDelITSGF ≤ cuotaDelPatrimonio - bonificacion) :
    cargaConjunta (cuotaDelPatrimonio - bonificacion) cuotaDelITSGF + bonificacion =
      cuotaDelPatrimonio := by
  show (cuotaDelPatrimonio - bonificacion) +
      (cuotaDelITSGF - (cuotaDelPatrimonio - bonificacion)) + bonificacion = cuotaDelPatrimonio
  rw [Nat.sub_eq_zero_of_le hNoLlega, Nat.add_zero, Nat.sub_add_cancel hb]

/-! ## Instanciaciones del Impuesto sobre Sucesiones y Donaciones -/

/-- Madrid, sucesiones. Bonificación del 99 por 100 de la cuota para los Grupos I y II y del 50 por
100 para el Grupo III desde el 1 de julio de 2025 (Ley 2/2025, de 26 de junio), sin reducciones
propias por parentesco.
Fuente: Ley 2/2025 de la Comunidad de Madrid (BOCM núm. 152, de 27 de junio de 2025,
https://www.bocm.es/boletin/CM_Orden_BOCM/2025/06/27/BOCM-20250627-1.PDF) y la información de la
Comunidad de Madrid sobre el impuesto (https://www.comunidad.madrid/atencion-contribuyente/donaciones). -/
def madridSucesiones : ParametrosISD where
  comunidad := .madrid
  modalidad := .sucesiones
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }
  bonificacionColateral := { pb := 5000 }

/-- Madrid, donaciones. La misma bonificación del 99 por 100 para los Grupos I y II y del 50 por 100
para el Grupo III en las adquisiciones «inter vivos».
Fuente: Ley 2/2025 y la página de donaciones de la Comunidad de Madrid; el texto refundido vigente es
el aprobado por Decreto Legislativo 1/2010, de 21 de octubre. -/
def madridDonaciones : ParametrosISD :=
  { madridSucesiones with modalidad := .donaciones }

/-- Galicia, sucesiones. Reducción propia por parentesco del Grupo II de 1.000.000 € por cada
causahabiente —la cobran los cuatro vínculos del grupo: hijos, nietos y demás descendientes de
veintiún años o más, cónyuge y ascendientes—, fijada por la Ley 7/2022 sobre el art. 6.Dos.b) del
texto refundido aprobado por Decreto Legislativo 1/2011, y deducción del 99 por 100 de la cuota para
el Grupo I (art. 11 del texto refundido). El Grupo III no tiene instrumento propio.
La reducción del Grupo II es una mejora de la reducción estatal del art. 20.2.a) LISD, que la
Comunidad sustituye: el millón se resta solo, sin acumularle los 15.956,87 € de la reducción estatal.
El Grupo I no tiene aquí reducción gallega —solo actúa la estatal de 47.858,59 €—, que es la
simplificación anotada en la cabecera del módulo.
Fuente: Axencia Tributaria de Galicia, «Sucesións. Beneficios fiscais aprobados por Galicia»
(https://www.atriga.gal/es_ES/informacion-tributaria/tributos/sucesions-e-doazons/informacion-practica/beneficios-fiscais-aprobados-por-galicia/sucesions) y LISD art. 20.2, párrafo final. -/
def galiciaSucesiones : ParametrosISD where
  comunidad := .galicia
  modalidad := .sucesiones
  reduccionMayor21 := { importe := euros 1000000, sustituyeALaEstatal := true }
  reduccionRestoDescendientes := { importe := euros 1000000, sustituyeALaEstatal := true }
  reduccionConyuge := { importe := euros 1000000, sustituyeALaEstatal := true }
  reduccionAscendiente := { importe := euros 1000000, sustituyeALaEstatal := true }
  bonificacionMenor21 := { pb := 9900 }

/-- Galicia, donaciones. La ley gallega no bonifica por parentesco: usa una tarifa reducida del 5, 7
y 9 por 100 condicionada a que la donación se formalice en escritura pública (art. 9.b del texto
refundido), que este módulo no transcribe por la simplificación de la escala.
Fuente: Axencia Tributaria de Galicia, «Doazóns» (misma sede, sección de donaciones). -/
def galiciaDonaciones : ParametrosISD where
  comunidad := .galicia
  modalidad := .donaciones

/-- Cataluña, sucesiones. Reducciones del art. 631-2 del Llibre sisè del Codi tributari (Decret
legislatiu 1/2024, de 12 de març, que integra el texto refundido de los tributos cedidos y sustituye
al art. 2 de la Llei 19/2010): Grupo I, 100.000 € más 12.000 € por cada año menos de veintiuno, con
tope de 196.000 €; Grupo II, 100.000 € para el cónyuge, 100.000 € para el hijo o hija, 50.000 € para
el resto de descendientes y 30.000 € para los ascendientes; Grupo III, 8.000 €. Las cuatro
reducciones del Grupo II son análogas a la estatal y la sustituyen, de modo que no se acumulan a los
15.956,87 € del art. 20.2.a) LISD. Bonificación del art. 58 bis de la Llei 19/2010, integrado en el
libro sexto: 99 por 100 para el cónyuge y, para los demás miembros de los grupos I y II, el
porcentaje medio ponderado que resulta de aplicar el 60, 55, 50 y 45 por 100 a cada tramo de base
imponible de 100.000 €.
Fuente: Llibre sisè del Codi tributari de Catalunya, art. 631-2 (Decret legislatiu 1/2024,
de 12 de març, DOGC núm. 9122, de 14 de marzo de 2024), y Agència Tributària de Catalunya,
«Reduccions i base liquidable»
(https://atc.gencat.cat/ca/tributs/isd/herencies/reduccions/). -/
def catalunaSucesiones : ParametrosISD where
  comunidad := .cataluna
  modalidad := .sucesiones
  reduccionMenor21 := reduccionCatalanaGrupoI
  reduccionMayor21 := { importe := euros 100000, sustituyeALaEstatal := true }
  reduccionRestoDescendientes := { importe := euros 50000, sustituyeALaEstatal := true }
  reduccionConyuge := { importe := euros 100000, sustituyeALaEstatal := true }
  reduccionAscendiente := { importe := euros 30000, sustituyeALaEstatal := true }
  reduccionColateral := { importe := euros 8000, sustituyeALaEstatal := true }
  bonificacionMenor21 := { escalones := [(some (euros 100000), 6000),
                                         (some (euros 200000), 5500), (some (euros 300000), 5000),
                                         (none, 4500)] }
  bonificacionMayor21 := { escalones := [(some (euros 100000), 6000),
                                         (some (euros 200000), 5500), (some (euros 300000), 5000),
                                         (none, 4500)] }
  bonificacionRestoDescendientes := { escalones := [(some (euros 100000), 6000),
                                                    (some (euros 200000), 5500),
                                                    (some (euros 300000), 5000), (none, 4500)] }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { escalones := [(some (euros 100000), 6000),
                                             (some (euros 200000), 5500), (some (euros 300000), 5000),
                                             (none, 4500)] }

/-- Cataluña, donaciones. El Llibre sisè no bonifica la cuota por razón de parentesco en las
adquisiciones «inter vivos»: las reducciones del capítulo de donaciones son por vivienda, empresa
familiar, patrimonio cultural y demás supuestos, no por grado, y la reducción por parentesco del
art. 631-2 solo rige «en les adquisicions per causa de mort». Al no haber reducción catalana, la
estatal del art. 20.2.a) LISD sigue aplicándose.
Fuente: Llibre sisè del Codi tributari de Catalunya, art. 631-2 y capítulo de las adquisiciones por
donación (Decret legislatiu 1/2024, de 12 de març, DOGC núm. 9122, de 14 de marzo de 2024). -/
def catalunaDonaciones : ParametrosISD where
  comunidad := .cataluna
  modalidad := .donaciones

/-- Andalucía, sucesiones. Reducción propia por parentesco de 1.000.000 € por cada causahabiente de
los Grupos I y II (art. 28 de la Ley 5/2021) y bonificación del 99 por 100 de la cuota para esos
mismos grupos (art. 39). La reducción autonómica es una mejora de la estatal y la sustituye: el
millón se resta solo, sin acumularle la reducción del art. 20.2.a) LISD.
Fuente: Ley 5/2021, de 20 de octubre, de Tributos Cedidos de la Comunidad Autónoma de Andalucía, y
Junta de Andalucía, «Impuesto sobre Sucesiones y Donaciones»
(https://www.juntadeandalucia.es/organismos/economiahaciendayfondoseuropeos/areas/tributos-juego/tributos/paginas/impuestos-cedidos-sucesiones.html). -/
def andaluciaSucesiones : ParametrosISD where
  comunidad := .andalucia
  modalidad := .sucesiones
  reduccionMenor21 := { importe := euros 1000000, sustituyeALaEstatal := true }
  reduccionMayor21 := { importe := euros 1000000, sustituyeALaEstatal := true }
  reduccionRestoDescendientes := { importe := euros 1000000, sustituyeALaEstatal := true }
  reduccionConyuge := { importe := euros 1000000, sustituyeALaEstatal := true }
  reduccionAscendiente := { importe := euros 1000000, sustituyeALaEstatal := true }
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }

/-- Andalucía, donaciones. La reducción del art. 28 y la bonificación del art. 39 alcanzan también
las adquisiciones «inter vivos» formalizadas en documento público.
Fuente: Ley 5/2021, arts. 28 y 39, y la página de la Junta de Andalucía citada en
`andaluciaSucesiones`. -/
def andaluciaDonaciones : ParametrosISD :=
  { andaluciaSucesiones with modalidad := .donaciones }

/-- Comunitat Valenciana, sucesiones. Reducciones del art. 10 de la Ley 13/1997, con el carácter de
análogas a las estatales y, por tanto, en sustitución de ellas: Grupo I, 100.000 € más 8.000 € por
cada año menos de veintiuno, con tope de 156.000 €; Grupo II, 100.000 €. Bonificación del art. 12 bis:
99 por 100 para los Grupos I y II y 25 por 100 para los colaterales de segundo y tercer grado desde
el 1 de junio de 2026 (Ley 5/2025).
Fuente: Ley 13/1997, de 23 de diciembre (BOE-A-1998-8202), arts. 10 y 12 bis, y Generalitat
Valenciana, «Beneficios fiscales 2025» (https://hisenda.gva.es/es/web/tributos/beneficis-fiscals-2025). -/
def valencianaSucesiones : ParametrosISD where
  comunidad := .valenciana
  modalidad := .sucesiones
  reduccionMenor21 := { importe := euros 100000, porAnioMenor21 := euros 8000,
                        tope := some (euros 156000), sustituyeALaEstatal := true }
  reduccionMayor21 := { importe := euros 100000, sustituyeALaEstatal := true }
  reduccionConyuge := { importe := euros 100000, sustituyeALaEstatal := true }
  reduccionAscendiente := { importe := euros 100000, sustituyeALaEstatal := true }
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }
  bonificacionColateral := { pb := 2500 }

/-- Comunitat Valenciana, donaciones. La reducción de 100.000 € de los Grupos I y II y la bonificación
del 99 por 100 (25 por 100 para el Grupo III desde el 1 de junio de 2026) se aplican también a las
adquisiciones «inter vivos».
Fuente: Ley 13/1997, art. 12 bis, y Ley 5/2025, de 30 de mayo (BOE-A-2025-11959), que introduce la
bonificación del Grupo III. -/
def valencianaDonaciones : ParametrosISD where
  comunidad := .valenciana
  modalidad := .donaciones
  reduccionMenor21 := { importe := euros 100000, sustituyeALaEstatal := true }
  reduccionMayor21 := { importe := euros 100000, sustituyeALaEstatal := true }
  reduccionConyuge := { importe := euros 100000, sustituyeALaEstatal := true }
  reduccionAscendiente := { importe := euros 100000, sustituyeALaEstatal := true }
  bonificacionMenor21 := { pb := 9900 }
  bonificacionMayor21 := { pb := 9900 }
  bonificacionConyuge := { pb := 9900 }
  bonificacionAscendiente := { pb := 9900 }
  bonificacionColateral := { pb := 2500 }

/-- Instrumentos del ISD de cada Comunidad y modalidad. -/
def parametrosISD : Comunidad → Modalidad → ParametrosISD
  | .madrid, .sucesiones => madridSucesiones
  | .madrid, .donaciones => madridDonaciones
  | .galicia, .sucesiones => galiciaSucesiones
  | .galicia, .donaciones => galiciaDonaciones
  | .cataluna, .sucesiones => catalunaSucesiones
  | .cataluna, .donaciones => catalunaDonaciones
  | .andalucia, .sucesiones => andaluciaSucesiones
  | .andalucia, .donaciones => andaluciaDonaciones
  | .valenciana, .sucesiones => valencianaSucesiones
  | .valenciana, .donaciones => valencianaDonaciones

/-! ## Instanciaciones del Impuesto sobre el Patrimonio -/

/-- Madrid: bonificación del 100 por 100 de la cuota, sin mínimo exento propio (rige el estatal de
700.000 €) y sin escala autonómica.
Fuente: Decreto Legislativo 1/2010, de 21 de octubre, texto refundido de las disposiciones legales de
la Comunidad de Madrid en materia de tributos cedidos, y Ley 19/1991, art. 28.Dos. -/
def parametrosIPMadrid : ParametrosIP where
  comunidad := .madrid
  minimoExento := none
  bonificacionPB := 10000
  escalaAutonomica := none

/-- Galicia: bonificación general del 50 por 100 de la cuota íntegra, con el mínimo exento estatal de
700.000 € (art. 14 del texto refundido) y sin escala propia vigente.
Fuente: Axencia Tributaria de Galicia, «Imposto sobre o patrimonio»
(https://www.atriga.gal/es_ES/preguntas-frecuentes/imposto-sobre-o-patrimonio). -/
def parametrosIPGalicia : ParametrosIP where
  comunidad := .galicia
  minimoExento := none
  bonificacionPB := 5000
  escalaAutonomica := none

/-- Cataluña: mínimo exento propio de 500.000 €, sin bonificación autonómica de la cuota.
Fuente: Llei 5/2020, de 29 de abril, de medidas fiscales, y Manual práctico de Patrimonio 2025 de la
AEAT (capítulo 2), que fija en 500.000 € el mínimo exento catalán. -/
def parametrosIPCataluna : ParametrosIP where
  comunidad := .cataluna
  minimoExento := some (euros 500000)
  bonificacionPB := 0
  escalaAutonomica := none

/-- Andalucía: bonificación del 100 por 100 de la cuota, con el mínimo exento estatal.
Fuente: Ley 5/2021, de 20 de octubre, de Tributos Cedidos de la Comunidad Autónoma de Andalucía. -/
def parametrosIPAndalucia : ParametrosIP where
  comunidad := .andalucia
  minimoExento := none
  bonificacionPB := 10000
  escalaAutonomica := none

/-- Escala autonómica valenciana del art. 9 de la Ley 13/1997, con los tipos del 0,25 al 3,50 por
100 y las cuotas acumuladas que publica el precepto.
Fuente: Ley 13/1997, art. 9 (redacción de la Ley 3/2020, vigente desde el 1 de enero de 2021). -/
def escalaValenciana : List Tramo :=
  [ { hasta := euros 0, cuotaAcumulada := 0, tipoRestoPB := 25 },
    { hasta := eurosC 167129 45, cuotaAcumulada := eurosC 417 82, tipoRestoPB := 37 },
    { hasta := eurosC 334252 88, cuotaAcumulada := eurosC 1036 18, tipoRestoPB := 62 },
    { hasta := eurosC 668499 75, cuotaAcumulada := eurosC 3108 51, tipoRestoPB := 112 },
    { hasta := eurosC 1336999 51, cuotaAcumulada := eurosC 10595 71, tipoRestoPB := 162 },
    { hasta := eurosC 2673999 01, cuotaAcumulada := eurosC 32255 10, tipoRestoPB := 212 },
    { hasta := eurosC 5347998 03, cuotaAcumulada := eurosC 88943 88, tipoRestoPB := 262 },
    { hasta := eurosC 10695996 06, cuotaAcumulada := eurosC 229061 43, tipoRestoPB := 350 } ]

/-- La escala valenciana tiene ocho tramos y arranca en el 0,25 por 100, más alto que el 0,20 por 100
estatal. -/
theorem la_escala_valenciana_tiene_ocho_tramos : escalaValenciana.length = 8 := by decide

/-- Comunitat Valenciana: mínimo exento propio de 2.000.000 € desde el 11 de agosto de 2026 (art. 8
de la Ley 13/1997, en la redacción de la Ley 5/2026), sin bonificación autonómica de la cuota y con
la escala propia del art. 9.
Fuente: Ley 13/1997, art. 8 (redacción de la Ley 5/2026, de 31 de julio, DOGV de 10 de agosto de
2026) y art. 9 (redacción de la Ley 3/2020, de 30 de diciembre, vigente desde el 1 de enero de 2021),
consultados en el texto consolidado (BOE-A-1998-8202). -/
def parametrosIPValenciana : ParametrosIP where
  comunidad := .valenciana
  minimoExento := some (euros 2000000)
  bonificacionPB := 0
  escalaAutonomica := some escalaValenciana

/-- Instrumentos del Impuesto sobre el Patrimonio de cada Comunidad. -/
def parametrosIP : Comunidad → ParametrosIP
  | .madrid => parametrosIPMadrid
  | .galicia => parametrosIPGalicia
  | .cataluna => parametrosIPCataluna
  | .andalucia => parametrosIPAndalucia
  | .valenciana => parametrosIPValenciana

/-! ## Comprobaciones del Impuesto sobre Sucesiones y Donaciones -/

/-- Madrid: un hijo de 30 años que hereda 500.000 € (con la reducción estatal de 15.956,87 €) tiene
una cuota íntegra de 106.021,59 € y, tras la bonificación del 99 por 100, paga 1.060,22 €. -/
theorem madrid_hijo_de_30_anios :
    cuotaIntegraISD madridSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = eurosC 106021 59 ∧
      cuotaEfectivaISD madridSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } ({} : Criterios) = eurosC 1060 22 := by
  decide

/-- Madrid: un hermano (Grupo III) que recibe 300.000 € paga 42.427,55 €, el 14,14 por 100 de la
base imponible: la bonificación del 50 por 100 no basta para acercarlo a los grupos I y II. -/
theorem madrid_hermano :
    cuotaEfectivaISD madridSucesiones Parentesco.colateralSegundoOTercerGrado
        { baseImponible := euros 300000, reduccionEstatal := eurosC 7993 46,
          edadDelCausahabiente := 40 } ({} : Criterios) = eurosC 42427 55 ∧
      tipoEfectivoISD madridSucesiones Parentesco.colateralSegundoOTercerGrado
        { baseImponible := euros 300000, reduccionEstatal := eurosC 7993 46,
          edadDelCausahabiente := 40 } ({} : Criterios) = 1414 := by
  decide

/-- Galicia, Cataluña y Andalucía sustituyen la reducción estatal del art. 20.2.a) LISD por la suya
propia y no la acumulan: las tres dan cero al descontar los 15.956,87 € estatales, mientras Madrid,
que no tiene reducción por parentesco, los toma íntegros. -/
theorem tres_comunidades_sustituyen_la_reduccion_estatal :
    reduccionEstatalDe galiciaSucesiones Parentesco.descendienteMayor21
        { reduccionEstatal := eurosC 15956 87 } = 0 ∧
      reduccionEstatalDe catalunaSucesiones Parentesco.conyuge
          { reduccionEstatal := eurosC 15956 87 } = 0 ∧
        reduccionEstatalDe andaluciaSucesiones Parentesco.descendienteMenor21
            { reduccionEstatal := eurosC 47858 59 } = 0 ∧
          reduccionEstatalDe madridSucesiones Parentesco.descendienteMayor21
              { reduccionEstatal := eurosC 15956 87 } = eurosC 15956 87 := by
  decide

/-- Galicia: la reducción de un millón deja la base liquidable de una herencia de 1.200.000 € en
200.000 € y la cuota efectiva en 31.640,84 €; el Grupo II no tiene bonificación de la cuota y la
reducción estatal de 15.956,87 € no se acumula al millón. -/
theorem galicia_reduccion_del_millon :
    baseLiquidableISD galiciaSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 1200000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = euros 200000 ∧
      cuotaEfectivaISD galiciaSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 1200000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } ({} : Criterios) = eurosC 31640 84 := by
  decide

/-- Galicia: el modelo no recoge reducción gallega del Grupo I —solo la estatal de 47.858,59 €—, y la
deducción del 99 por 100 de la cuota deja 965,31 € sobre una herencia de 500.000 € a un menor de diez
años. -/
theorem galicia_grupo_i :
    baseLiquidableISD galiciaSucesiones Parentesco.descendienteMenor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 47858 59,
          edadDelCausahabiente := 10 } = eurosC 452141 41 ∧
      cuotaEfectivaISD galiciaSucesiones Parentesco.descendienteMenor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 47858 59,
          edadDelCausahabiente := 10 } ({} : Criterios) = eurosC 965 31 := by
  decide

/-- Cataluña: el cónyuge resta los 100.000 € del art. 631-2, que sustituyen a los 15.956,87 €
estatales en lugar de acumularse, y con la bonificación del 99 por 100 paga 1.107,69 €
por una herencia de 600.000 €. -/
theorem cataluna_conyuge :
    baseLiquidableISD catalunaSucesiones Parentesco.conyuge
        { baseImponible := euros 600000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 50 } = euros 500000 ∧
      cuotaEfectivaISD catalunaSucesiones Parentesco.conyuge
        { baseImponible := euros 600000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 50 } ({} : Criterios) = eurosC 1107 69 := by
  decide

/-- Cataluña: la bonificación escalonada del Grupo II deja 14.238,40 € a un hijo de 40 años que
hereda 300.000 €, muy por encima del cónyuge con la misma base, porque su bonificación es
decreciente. -/
theorem cataluna_hijo_con_bonificacion_decreciente :
    cuotaEfectivaISD catalunaSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 300000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 40 } ({} : Criterios) = eurosC 14238 40 := by
  decide

/-- Cataluña: con la misma base imponible, el cónyuge paga menos que el hijo, porque su bonificación
es del 99 por 100 fijo y la del hijo es decreciente. -/
theorem en_cataluna_el_conyuge_paga_menos_que_el_hijo :
    cuotaEfectivaISD catalunaSucesiones Parentesco.conyuge
        { baseImponible := euros 300000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 50 } ({} : Criterios) <
      cuotaEfectivaISD catalunaSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 300000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 40 } ({} : Criterios) := by
  decide

/-- Cataluña: la bonificación escalonada sobre una base imponible de 500.000 € bonifica el 51 por
100 de una cuota de 100.000 €, que es la media ponderada del 60, 55, 50 y 45 por 100 de cada tramo. -/
theorem la_bonificacion_catalana_escala_del_cincuenta_y_uno :
    bonificacionEscalonada
        [(some (euros 100000), 6000), (some (euros 200000), 5500), (some (euros 300000), 5000),
         (none, 4500)] (euros 500000) (euros 100000) = euros 51000 := by
  decide

/-- Cataluña: el hermano de 150.000 € tiene los 8.000 € del art. 631-2.c) en lugar de los 7.993,46 €
estatales, no tiene bonificación y paga 31.391,61 € con el coeficiente del Grupo III. -/
theorem cataluna_hermano :
    cuotaEfectivaISD catalunaSucesiones Parentesco.colateralSegundoOTercerGrado
        { baseImponible := euros 150000, reduccionEstatal := eurosC 7993 46,
          edadDelCausahabiente := 40 } ({} : Criterios) = eurosC 31391 61 := by
  decide

/-- Cataluña: el hijo de 40 años cobra 100.000 € de reducción por parentesco y el nieto de la misma
edad solo 50.000 €, que es la separación que introduce el art. 631-2.b) dentro del Grupo II. -/
theorem en_cataluna_el_nieto_cobra_la_mitad_de_reduccion_que_el_hijo :
    reduccionAutonomica catalunaSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 300000 } = euros 100000 ∧
      reduccionAutonomica catalunaSucesiones Parentesco.restoDescendientes
        { baseImponible := euros 300000 } = euros 50000 := by
  decide

/-- Cataluña: con la misma herencia de 300.000 €, el nieto de 40 años paga 19.222,59 € y el hijo
14.238,40 €, porque su reducción de 50.000 € deja 50.000 € más de base liquidable. -/
theorem en_cataluna_el_nieto_paga_mas_que_el_hijo :
    cuotaEfectivaISD catalunaSucesiones Parentesco.restoDescendientes
        { baseImponible := euros 300000, edadDelCausahabiente := 40 } ({} : Criterios) =
        eurosC 19222 59 ∧
      cuotaEfectivaISD catalunaSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 300000, edadDelCausahabiente := 40 } ({} : Criterios) =
        eurosC 14238 40 := by
  decide

/-- Cataluña: el menor de diez años toca el tope del Grupo I —100.000 € más 12.000 € por cada año
menos de veintiuno serían 232.000 €, y el art. 631-2.a) lo deja en 196.000 €—, de modo que una
herencia de 500.000 € deja 304.000 € de base liquidable y 27.678,56 € de cuota efectiva. -/
theorem cataluna_menor_de_21_toca_el_tope :
    baseLiquidableISD catalunaSucesiones Parentesco.descendienteMenor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 47858 59,
          edadDelCausahabiente := 10 } = euros 304000 ∧
      cuotaEfectivaISD catalunaSucesiones Parentesco.descendienteMenor21
        { baseImponible := euros 500000, reduccionEstatal := eurosC 47858 59,
          edadDelCausahabiente := 10 } ({} : Criterios) = eurosC 27678 56 := by
  decide

/-- Andalucía: el millón de reducción —que sustituye al de 15.956,87 € estatal— y el 99 por 100 de
bonificación dejan 2.681,23 € sobre una herencia de 2.000.000 €. -/
theorem andalucia_reduccion_y_bonificacion :
    cuotaEfectivaISD andaluciaSucesiones Parentesco.descendienteMayor21
        { baseImponible := euros 2000000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 40 } ({} : Criterios) = eurosC 2681 23 := by
  decide

/-- Comunitat Valenciana: en donaciones, la reducción de 100.000 € sustituye a la estatal y deja la
base liquidable en 300.000 € sobre una donación de 400.000 €; la bonificación del 99 por 100 deja
554,67 €. -/
theorem valenciana_donacion :
    baseLiquidableISD valencianaDonaciones Parentesco.descendienteMayor21
        { baseImponible := euros 400000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } = euros 300000 ∧
      cuotaEfectivaISD valencianaDonaciones Parentesco.descendienteMayor21
        { baseImponible := euros 400000, reduccionEstatal := eurosC 15956 87,
          edadDelCausahabiente := 30 } ({} : Criterios) = eurosC 554 67 := by
  decide

/-- Comunitat Valenciana: el hermano de 200.000 € tiene desde el 1 de junio de 2026 una bonificación
del 25 por 100 que deja la cuota efectiva en 35.665,68 €. -/
theorem valenciana_grupo_iii :
    cuotaEfectivaISD valencianaSucesiones Parentesco.colateralSegundoOTercerGrado
        { baseImponible := euros 200000, reduccionEstatal := eurosC 7993 46,
          edadDelCausahabiente := 40 } ({} : Criterios) = eurosC 35665 68 := by
  decide

/-- Cataluña: la misma herencia de 600.000 € al cónyuge paga 1.107,69 € por sucesiones, pero como
donación no tiene reducción por parentesco ni bonificación y paga 135.771,59 €. -/
example : cuotaEfectivaISD catalunaDonaciones Parentesco.conyuge
      { baseImponible := euros 600000, reduccionEstatal := eurosC 15956 87,
        edadDelCausahabiente := 50 } ({} : Criterios) >
    cuotaEfectivaISD catalunaSucesiones Parentesco.conyuge
      { baseImponible := euros 600000, reduccionEstatal := eurosC 15956 87,
        edadDelCausahabiente := 50 } ({} : Criterios) := by
  decide

/-- Galicia: una herencia de un millón de euros a un hijo no paga nada, porque el millón de la
reducción autonómica deja la base liquidable en cero sin contar con la estatal. -/
example : SinCuotaISD galiciaSucesiones Parentesco.descendienteMayor21
    { baseImponible := euros 1000000, reduccionEstatal := eurosC 15956 87,
      edadDelCausahabiente := 30 } ({} : Criterios) := by
  decide

/-- Madrid: la donación de 120.000 € a un hermano no queda exenta, pero sí reducida al 50 por 100. -/
theorem madrid_donacion_a_un_hermano :
    ¬ SinCuotaISD madridDonaciones Parentesco.colateralSegundoOTercerGrado
        { baseImponible := euros 120000, reduccionEstatal := eurosC 7993 46,
          edadDelCausahabiente := 30 } ({} : Criterios) := by
  decide

/-- El orden importa: bonificar la cuota tributaria (después del coeficiente del art. 22.2) no es lo
mismo que bonificar la cuota íntegra (antes del coeficiente). Con una base imponible de 120.000 € y
la reducción estatal de 7.993,46 €, la cuota íntegra es 14.354,41 €, el coeficiente del Grupo III la
eleva a 22.797,67 € y la bonificación madrileña del 50 por 100 deja 11.398,84 €; si se bonificara
antes del coeficiente, la cuota efectiva bajaría a 7.177,21 €. -/
theorem el_orden_de_la_bonificacion_cambia_la_cuota :
    cuotaEfectivaISD madridDonaciones Parentesco.colateralSegundoOTercerGrado
        { baseImponible := euros 120000, reduccionEstatal := eurosC 7993 46,
          edadDelCausahabiente := 30 } ({} : Criterios) = eurosC 11398 84 ∧
      cuotaEfectivaISD madridDonaciones Parentesco.colateralSegundoOTercerGrado
        { baseImponible := euros 120000, reduccionEstatal := eurosC 7993 46,
          edadDelCausahabiente := 30 } ({ bonificacionSobreCuotaTributaria := false } : Criterios) =
        eurosC 7177 21 := by
  decide

/-! ## Comprobaciones del Impuesto sobre el Patrimonio y del ITSGF -/

/-- Madrid bonifica por completo la cuota del Patrimonio y Andalucía también; Galicia, no. -/
theorem quien_bonifica_toda_la_cuota_del_patrimonio :
    parametrosIPMadrid.bonificaTodaLaCuota ∧ parametrosIPAndalucia.bonificaTodaLaCuota ∧
      ¬ parametrosIPGalicia.bonificaTodaLaCuota := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- El mínimo exento valenciano de 2.000.000 € anula la base liquidable de un patrimonio de
1.800.000 €, mientras el catalán de 500.000 € deja 500.000 € de base liquidable sobre un patrimonio
de 1.000.000 €. -/
theorem los_minimos_autonomicos_cambian_la_base :
    baseLiquidableIP parametrosIPValenciana .personal true true (euros 1800000) ({} : Criterios) = 0 ∧
      baseLiquidableIP parametrosIPCataluna .personal true true (euros 1000000) ({} : Criterios) =
        euros 500000 := by
  decide

/-- Madrid: un patrimonio de 5.000.000 € tiene una cuota íntegra de 53.546,36 € que la bonificación
del 100 por 100 deja en cero. -/
theorem madrid_no_paga_patrimonio :
    cuotaIntegraIP parametrosIPMadrid .personal true true (euros 5000000) ({} : Criterios) =
        eurosC 53546 36 ∧
      cuotaSatisfechaIP parametrosIPMadrid .personal true true (euros 5000000) ({} : Criterios) = 0 := by
  decide

/-- [ITSGF 3.Quince] En Madrid la bonificación total del Patrimonio deja la carga conjunta en la
cuota del ITSGF: 22.100 € por un patrimonio de 5.000.000 €, sin nada que deducir. -/
theorem madrid_paga_solo_el_itsgf :
    cuotaITSGF (euros 5000000) = euros 22100 ∧
      cargaConjunta
          (cuotaSatisfechaIP parametrosIPMadrid .personal true true (euros 5000000) ({} : Criterios))
          (cuotaITSGF (euros 5000000)) = euros 22100 := by
  decide

/-- Cataluña: con un mínimo exento de 500.000 € la base liquidable de 5.000.000 € es 4.500.000 €, la
cuota del Patrimonio 56.946,36 € y el ITSGF no añade nada: la carga conjunta es la del Patrimonio. -/
theorem cataluna_paga_solo_el_patrimonio :
    baseLiquidableIP parametrosIPCataluna .personal true true (euros 5000000) ({} : Criterios) =
        euros 4500000 ∧
      cuotaSatisfechaIP parametrosIPCataluna .personal true true (euros 5000000) ({} : Criterios) =
        eurosC 56946 36 ∧
        cargaConjunta
            (cuotaSatisfechaIP parametrosIPCataluna .personal true true (euros 5000000)
              ({} : Criterios))
            (cuotaITSGF (euros 5000000)) = eurosC 56946 36 := by
  decide

/-- Galicia: la bonificación del 50 por 100 deja la cuota del Patrimonio en 26.773,18 €, por encima de
los 22.100 € del ITSGF, que por eso no añade nada a la carga conjunta. -/
theorem galicia_bonificacion_del_cincuenta :
    cuotaSatisfechaIP parametrosIPGalicia .personal true true (euros 5000000) ({} : Criterios) =
        eurosC 26773 18 ∧
      cargaConjunta
          (cuotaSatisfechaIP parametrosIPGalicia .personal true true (euros 5000000)
            ({} : Criterios)) (cuotaITSGF (euros 5000000)) = eurosC 26773 18 := by
  decide

/-- Comunitat Valenciana: el mínimo exento de 2.000.000 € deja 1.000.000 € de base liquidable sobre
un patrimonio de 3.000.000 €, que la escala propia grava con 6.821,31 €. -/
theorem valenciana_minimo_y_escala :
    baseLiquidableIP parametrosIPValenciana .personal true true (euros 3000000) ({} : Criterios) =
        euros 1000000 ∧
      cuotaIntegraIP parametrosIPValenciana .personal true true (euros 3000000) ({} : Criterios) =
        eurosC 6821 31 := by
  decide

/-- [ITSGF 3.Once] El ITSGF de un patrimonio de 4.000.000 € es 5.100 €: el 1,7 por 100 del exceso
sobre 3.000.000 € de base liquidable, porque el primer tramo de la tarifa está al 0 por 100. -/
theorem itsgf_de_cuatro_millones : cuotaITSGF (euros 4000000) = euros 5100 := by
  decide

/-- [ITSGF 3.Quince] Cuando la cuota del Patrimonio satisfecha supera la del ITSGF, la cuota
complementaria es cero. -/
theorem sin_cuota_complementaria_si_el_patrimonio_supera_al_itsgf :
    cuotaComplementariaGF (cuotaITSGF (euros 5000000))
      (cuotaSatisfechaIP parametrosIPGalicia .personal true true (euros 5000000)
        ({} : Criterios)) = 0 := by
  decide

/-- Por defecto (`minimoAutonomicoParaNoResidentes := false`, regla del art. 28.Tres LIP), el sujeto
por obligación real aplica los 700.000 € estatales aunque sus bienes estén mayoritariamente en
Cataluña (base liquidable de 300.000 € sobre 1.000.000 €); si se activa el criterio de la disposición
adicional cuarta (`minimoAutonomicoParaNoResidentes := true`), el mínimo pasa a los 500.000 €
catalanes solo cuando los bienes radican mayoritariamente en la Comunidad (base liquidable de
500.000 €). -/
theorem el_no_residente_sin_bienes_en_la_comunidad_toma_el_minimo_estatal :
    baseLiquidableIP parametrosIPCataluna .real false false (euros 1000000) ({} : Criterios) =
        euros 300000 ∧
      baseLiquidableIP parametrosIPCataluna .real false true (euros 1000000) ({} : Criterios) =
        euros 300000 ∧
      baseLiquidableIP parametrosIPCataluna .real false false (euros 1000000)
          ({ minimoAutonomicoParaNoResidentes := true } : Criterios) = euros 300000 ∧
      baseLiquidableIP parametrosIPCataluna .real false true (euros 1000000)
          ({ minimoAutonomicoParaNoResidentes := true } : Criterios) = euros 500000 := by
  decide

end LeyEspanola.Territorial.ISDyIPAutonomico
