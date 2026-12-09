import LeyEspanola.IRPF.Liquidacion

/-!
# AEAT: verificación del borrador de Renta Web contra la liquidación formalizada

El borrador que la Agencia Estatal de Administración Tributaria pone a disposición del contribuyente
trae las magnitudes de la liquidación ya calculadas. Este módulo no formaliza preceptos nuevos:
construye un **auditor determinista** que contrasta ese borrador con la liquidación que el motor de
`LeyEspanola/IRPF/` obtiene para los mismos datos y los mismos criterios
(`Liquidacion.liquidacion datos criterios`) y devuelve la lista tipada de hallazgos, cada uno con su
magnitud, su diferencia en céntimos y la cita del precepto que la gobierna.

Las catorce magnitudes que se contrastan son las que el contribuyente ve en el borrador y que el flujo
encadena en el orden de los arts. 15.2 a 15.4 (de la renta a las bases liquidables) y del Título VI (de
la cuota íntegra a la cuota diferencial):

1. Rendimiento neto del trabajo, con los gastos del art. 19.2 y la reducción del art. 20
   (`[LIRPF 19.2]`, `[LIRPF 20]`).
2. Rendimiento neto del capital inmobiliario, con los ingresos del art. 22 y la reducción del art. 23.2
   (`[LIRPF 22]`, `[LIRPF 23]`).
3. Base imponible general y del ahorro, con la división del art. 47.2 y la integración y compensación
   de los arts. 48 y 49.1 (`[LIRPF 47.1]`, `[LIRPF 47.2]`, `[LIRPF 48]`, `[LIRPF 49.1]`).
4. Base liquidable general y del ahorro, con las reducciones del art. 50 (`[LIRPF 50.1]`,
   `[LIRPF 50.2]`).
5. Mínimo personal y familiar estatal y autonómico (`[LIRPF 56.1]`, `[LIRPF 56.3]`, `[LIRPF 57]`,
   `[LIRPF 58]`, `[LIRPF 59]`, `[LIRPF 60]`, `[LIRPF 61]`).
6. Cuotas íntegras estatal y autonómica (`[LIRPF 62]`, `[LIRPF 63]`, `[LIRPF 66]`, `[LIRPF 73]`,
   `[LIRPF 74.1]`, `[LIRPF 76]`).
7. Cuotas líquidas estatal y autonómica (`[LIRPF 67.1]`, `[LIRPF 77.1]`).
8. Cuota líquida total y cuota diferencial del art. 79 (`[LIRPF 79]`).

El precepto que pone el borrador a disposición del contribuyente es el art. 98 (`[LIRPF 98]`): el
auditor contrasta los importes del borrador con la liquidación del art. 97, sin entrar en las
condiciones para suscribirlo ni confirmarlo, que se explican en «Lo que no se audita».

## Qué devuelve el auditor

`hallazgos b d c` recorre las catorce magnitudes y devuelve un `HallazgoBorrador` por cada una en la
que el borrador no coincide exactamente con el motor. Cada hallazgo lleva la magnitud, la diferencia
en céntimos **del borrador menos el motor** (con signo), su clase y la cita del precepto que la
gobierna. La clase (`Clase`) distingue cuatro situaciones:

* `coincide`: la diferencia es cero. No llega a la lista.
* `redondeo`: la diferencia es de un céntimo, la que puede explicar el redondeo al céntimo más próximo
  que separa la truncación del motor del redondeo del borrador, sin que haya discrepancia de criterio.
* `aFavorDelContribuyente`: la diferencia supera el céntimo y hace pagar menos de lo que el motor
  calcula.
* `aFavorDeLaAEAT`: la diferencia supera el céntimo y hace pagar más.

`discrepanciasReales b d c` es la misma lista sin los hallazgos de redondeo. La tolerancia está
declarada en `tolerancia` y vale un céntimo (`tolerancia_es_un_centimo`), que es justo el intervalo
que `redondeo` absorbe y ningún otro (`redondeo_en_los_dos_sentidos`,
`clasifica_dos_centimos_no_es_redondeo`). Los dos predicados que resumen el resultado
—`ReproduceElMotor` y `SoloDifiereEnElRedondeo`— son decidibles, de modo que el auditor se puede
invocar con `decide` sobre cualquier contribuyente concreto.

## Interpretaciones y simplificaciones

Interpretación: el sentido del gravamen de cada magnitud se declara en `agrava`, y de él depende a
quién favorece la diferencia. En las bases, los rendimientos y las cuotas, un borrador más alto hace
pagar más y favorece a la AEAT; en los dos mínimos ocurre lo contrario, porque el mínimo solo puede
minorar la cuota. No es una regla que el texto enuncie: es la lectura de cómo entra cada magnitud en
el art. 79.
Caso: el borrador declara un mínimo estatal de 5.650 euros y el motor calcula 5.550. La diferencia de
10.000 céntimos va a favor del contribuyente, no de la AEAT: con el mínimo más alto la cuota solo
puede bajar.
Fuente: LIRPF arts. 56.2, 63.1.2.º, 66.1.2.º, 74.1.2.º y 76.2.º (BOE-A-2006-20764): el mínimo
personal y familiar «formará parte de la base liquidable general» y no se somete a tributación: el
art. 63.1.2.º minora la cuantía de la escala en el importe de aplicar esa misma escala a la parte de
base correspondiente al mínimo personal y familiar, y el 66.1.2.º, el 74.1.2.º y el 76.2.º hacen lo
propio con las bases del ahorro y con el gravamen autonómico. Ningún precepto lo suma.

Simplificación: la tolerancia es de un céntimo y se aplica igual a las catorce magnitudes, sin
distinguir las que resultan de aplicar un porcentaje a una base de las que son una suma o una resta
exacta. Es la única forma de que el auditor no confunda el redondeo con un criterio distinto: la
aritmética del motor trunca y la del borrador redondea al céntimo más próximo.
Caso: una cuota líquida total de 485.100 céntimos en el motor y de 485.101 en el borrador por el
redondeo de un 9,50 %. La diferencia de un céntimo se clasifica como `redondeo` y no llega a
`discrepanciasReales`.
Fuente: ninguna. Ni la LIRPF, ni el RIRPF ni la LGT fijan una regla general de redondeo al céntimo. El
art. 11 de la Ley 46/1998, de 17 de diciembre, sobre introducción del euro, solo rige el redondeo
posterior a una conversión a la unidad euro, y su apartado dos prohíbe que los redondeos de
operaciones intermedias modifiquen el importe a pagar, liquidar o contabilizar como saldo final, de
modo que no puede invocarse aquí. La tolerancia es un parámetro del auditor, no una cifra legal; la
truncación que la separa del redondeo del borrador la documenta `LeyEspanola/IRPF/Tipos.lean`.

Interpretación: la base imponible general y la base liquidable general se contrastan con signo, tal
como las conserva el motor, y no como las publica el borrador. Un borrador que muestre cero donde el
motor conserva una base negativa genera hallazgo; el auditor lo emite a propósito, porque esa pérdida
es la que los arts. 48 y 50.3 permiten compensar en los cuatro ejercicios siguientes y el borrador no
la está declarando.
Caso: base imponible general de −1.000 euros y base del ahorro de 8.000. El motor conserva −1.000 en
la base general y el borrador publica 0: la diferencia de 100.000 céntimos se clasifica a favor de la
AEAT y remite a los arts. 48 y 50.3, que es donde está la pérdida que el contribuyente puede
arrastrar.
Fuente: LIRPF arts. 48 y 50.3 (BOE-A-2006-20764), y `LeyEspanola/IRPF/Liquidacion.lean`, que documenta
que la base liquidable general es un saldo con signo en el módulo que la calcula y un importe sin
signo en el que la grava.

Interpretación: el auditor hereda los `Criterios` del flujo y los recibe como parámetro, de modo que
la verificación del art. 68 se hace con el mismo reparto del céntimo impar que la liquidación auditada.
Si el borrador se genera con otro reparto, la diferencia de un céntimo aparece como `redondeo` y no
como discrepancia: el auditor no puede decidir por su cuenta cuál de las dos lecturas vale.
Caso: 5 céntimos de base de donativos del art. 68.3. Con el reparto del flujo se deducen los 5; con el
reparto por defecto de `CuotaYEscalas` se deducen 4 y la cuota líquida total del borrador sale un
céntimo más alta: hallazgo de redondeo, no discrepancia real.
Fuente: LIRPF arts. 67.1.b) y 77.1.a) (BOE-A-2006-20764), que fijan el porcentaje pero no el redondeo
del céntimo impar: el 50 por ciento de las deducciones de los apartados 2 a 5 del art. 68 es la letra
b) del 67.1 en la cuota estatal —la letra a) son las deducciones de los apartados 1 y 6, que se restan
íntegras— y la letra a) del 77.1 en la autonómica.

## Lo que no se audita

`Liquidacion.Liquidacion` calcula además `capitalMobiliarioGeneral`, `gananciaNoTransmision`,
`minimoSinBase`, `bases`, `cuotaIntegraTotal`, `aIngresar` y `aDevolver`. No se contrastan: los tres
primeros son pasos intermedios del motor que no se comparan aquí porque el borrador no los expone con
ese nombre, `bases` es la base liquidable ya truncada en cero y las tres últimas se derivan de
magnitudes que sí se auditan (arts. 62, 73 y 79), de modo que un hallazgo en ellas duplicaría el de su
origen.

Laguna: el borrador puede traer un mínimo personal y familiar que el motor no logra imputar a ninguna
base (`minimoSinBase`). El auditor no lo contrasta porque el art. 56.2 no dice qué ocurre con esa
parte y el flujo la expone sin trasladarla a ningún sitio; contrastarla obligaría a decidir aquí lo
que el texto no decide.
Caso: base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de 5.550: sobran 2.852
euros de mínimo que ninguna línea del borrador recoge.
Fuente: LIRPF art. 56.2 frente a los arts. 63.1.1.º y 74.1.1.º (BOE-A-2006-20764), y la laguna que
documenta `LeyEspanola/IRPF/Liquidacion.lean`.

Precepto: [LIRPF 98]. El borrador se pone a disposición del contribuyente «a efectos meramente
informativos» (98.1) y no pueden suscribirlo ni confirmarlo quienes compensen partidas negativas de
ejercicios anteriores (98.2.b), pretendan regularizar situaciones tributarias procedentes de
declaraciones anteriormente presentadas (98.2.c) o tengan derecho a la deducción por doble imposición
internacional y ejerciten tal derecho (98.2.d). Un hallazgo del auditor sobre una base general negativa
—la interpretación de más arriba— no puede desembocar en la confirmación del borrador: o se insta la
rectificación del art. 98.5 o se presenta la declaración del art. 97. El auditor no modela esa
frontera, que `LeyEspanola/IRPF/Gestion.lean` sí formaliza.
Caso: un contribuyente con 1.000 euros de pérdidas pendientes de compensar de 2023 no puede suscribir
el borrador aunque sus catorce magnitudes coincidan con el motor; el auditor devuelve la lista vacía y
no informa de esa prohibición.
Fuente: LIRPF art. 98.1, 98.2.b) a 98.2.d) y 98.5, y art. 97.1 (BOE-A-2006-20764).
-/

namespace LeyEspanola.AEAT.VerificacionBorradorRenta

open LeyEspanola.IRPF

/-! ## Las magnitudes del borrador -/

/-- Cada línea del borrador de Renta Web que el auditor contrasta contra
`LeyEspanola.IRPF.Liquidacion.liquidacion`. Las catorce se recorren en el orden legal de la
liquidación, de la renta a la cuota diferencial. -/
inductive Magnitud where
  /-- [LIRPF 19.2] [LIRPF 20] Rendimiento neto del trabajo tras la reducción por obtención de
  rendimientos del trabajo. -/
  | rendimientoTrabajo
  /-- [LIRPF 22] [LIRPF 23] Rendimiento neto del capital inmobiliario tras la reducción por
  arrendamiento de vivienda. -/
  | rendimientoInmobiliario
  /-- [LIRPF 47.1] [LIRPF 47.2] [LIRPF 48] Base imponible general. -/
  | baseImponibleGeneral
  /-- [LIRPF 47.1] [LIRPF 47.2] [LIRPF 49.1] Base imponible del ahorro. -/
  | baseImponibleAhorro
  /-- [LIRPF 50.1] Base liquidable general. -/
  | baseLiquidableGeneral
  /-- [LIRPF 50.2] Base liquidable del ahorro. -/
  | baseLiquidableAhorro
  /-- [LIRPF 56.1] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61] Mínimo personal y familiar
  del gravamen estatal. -/
  | minimoEstatal
  /-- [LIRPF 56.3] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61] Mínimo personal y familiar
  del gravamen autonómico. -/
  | minimoAutonomico
  /-- [LIRPF 62] [LIRPF 63] [LIRPF 66] Cuota íntegra estatal. -/
  | cuotaIntegraEstatal
  /-- [LIRPF 73] [LIRPF 74.1] [LIRPF 76] Cuota íntegra autonómica. -/
  | cuotaIntegraAutonomica
  /-- [LIRPF 67.1] Cuota líquida estatal. -/
  | cuotaLiquidaEstatal
  /-- [LIRPF 77.1] Cuota líquida autonómica. -/
  | cuotaLiquidaAutonomica
  /-- [LIRPF 79] Cuota líquida total. -/
  | cuotaLiquidaTotal
  /-- [LIRPF 79] Cuota diferencial, con signo. -/
  | cuotaDiferencial
  deriving Repr, DecidableEq, BEq

/-- [LIRPF 19.2] [LIRPF 20] [LIRPF 22] [LIRPF 23] [LIRPF 47.1] [LIRPF 47.2] [LIRPF 48] [LIRPF 49.1]
[LIRPF 50.1] [LIRPF 50.2] [LIRPF 56.1] [LIRPF 56.3] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60]
[LIRPF 61] [LIRPF 62] [LIRPF 63] [LIRPF 66] [LIRPF 67.1] [LIRPF 73] [LIRPF 74.1] [LIRPF 76]
[LIRPF 77.1] [LIRPF 79] Cita del precepto que gobierna cada magnitud, con el formato con
el que la usan los módulos de `LeyEspanola/IRPF/`. -/
def citaDe : Magnitud → String
  | .rendimientoTrabajo => "[LIRPF 19.2] [LIRPF 20]"
  | .rendimientoInmobiliario => "[LIRPF 22] [LIRPF 23]"
  | .baseImponibleGeneral => "[LIRPF 47.1] [LIRPF 47.2] [LIRPF 48]"
  | .baseImponibleAhorro => "[LIRPF 47.1] [LIRPF 47.2] [LIRPF 49.1]"
  | .baseLiquidableGeneral => "[LIRPF 50.1]"
  | .baseLiquidableAhorro => "[LIRPF 50.2]"
  | .minimoEstatal => "[LIRPF 56.1] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61]"
  | .minimoAutonomico => "[LIRPF 56.3] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61]"
  | .cuotaIntegraEstatal => "[LIRPF 62] [LIRPF 63] [LIRPF 66]"
  | .cuotaIntegraAutonomica => "[LIRPF 73] [LIRPF 74.1] [LIRPF 76]"
  | .cuotaLiquidaEstatal => "[LIRPF 67.1]"
  | .cuotaLiquidaAutonomica => "[LIRPF 77.1]"
  | .cuotaLiquidaTotal => "[LIRPF 79]"
  | .cuotaDiferencial => "[LIRPF 79]"

/-- [LIRPF 19.2] [LIRPF 20] [LIRPF 22] [LIRPF 23] [LIRPF 48] [LIRPF 49.1] [LIRPF 50.1] [LIRPF 50.2]
[LIRPF 56.2] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61] [LIRPF 63] [LIRPF 66]
[LIRPF 74.1] [LIRPF 76] [LIRPF 79] Sentido del gravamen: `true` si un aumento de la magnitud
aumenta lo que el contribuyente paga. Las rentas, las bases y las cuotas agravan; el mínimo personal y
familiar no, porque los arts. 63.1.2.º, 66.1.2.º, 74.1.2.º y 76.2.º solo gravan la parte de base que
excede del mínimo. -/
def agrava : Magnitud → Bool
  | .rendimientoTrabajo => true
  | .rendimientoInmobiliario => true
  | .baseImponibleGeneral => true
  | .baseImponibleAhorro => true
  | .baseLiquidableGeneral => true
  | .baseLiquidableAhorro => true
  | .minimoEstatal => false
  | .minimoAutonomico => false
  | .cuotaIntegraEstatal => true
  | .cuotaIntegraAutonomica => true
  | .cuotaLiquidaEstatal => true
  | .cuotaLiquidaAutonomica => true
  | .cuotaLiquidaTotal => true
  | .cuotaDiferencial => true

/-- [LIRPF 19.2] [LIRPF 20] [LIRPF 22] [LIRPF 23] [LIRPF 47.1] [LIRPF 47.2] [LIRPF 48] [LIRPF 49.1]
[LIRPF 50.1] [LIRPF 50.2] [LIRPF 56.1] [LIRPF 56.3] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60]
[LIRPF 61] [LIRPF 63] [LIRPF 66] [LIRPF 67.1] [LIRPF 74.1] [LIRPF 76]
[LIRPF 77.1] [LIRPF 79] Las magnitudes clave que el contribuyente lee en el borrador de Renta Web,
en céntimos de euro y con la misma unidad y el mismo signo que el motor. `borradorDelMotor` las
proyecta de una liquidación dada, de modo que un borrador construido así no puede tener hallazgos
(`sin_hallazgos_si_reproduceElMotor`).
Simplificación: el borrador se reduce a estas magnitudes; no se modelan sus casillas, sus
agrupaciones ni los textos que las acompañan, solo los importes que el auditor compara.
Caso: un asalariado con 30.000 euros de sueldo declara 2.580.000 céntimos de rendimiento neto del
trabajo y el motor calcula lo mismo: la magnitud coincide y no hay hallazgo.
Fuente: LIRPF arts. 19.2, 20, 23.2, 47 a 50, 56 a 63, 67, 73, 74, 77 y 79 (BOE-A-2006-20764). -/
structure BorradorAEAT where
  /-- [LIRPF 19.2] [LIRPF 20] Rendimiento neto del trabajo. -/
  rendimientoTrabajo : Saldo := 0
  /-- [LIRPF 23] Rendimiento neto del capital inmobiliario ya reducido. -/
  rendimientoInmobiliario : Saldo := 0
  /-- [LIRPF 47.1] [LIRPF 47.2] [LIRPF 48] Base imponible general. -/
  baseImponibleGeneral : Saldo := 0
  /-- [LIRPF 47.1] [LIRPF 47.2] [LIRPF 49.1] Base imponible del ahorro. -/
  baseImponibleAhorro : Centimos := 0
  /-- [LIRPF 50.1] Base liquidable general. -/
  baseLiquidableGeneral : Saldo := 0
  /-- [LIRPF 50.2] Base liquidable del ahorro. -/
  baseLiquidableAhorro : Centimos := 0
  /-- [LIRPF 56.1] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61] Mínimo personal y familiar
  estatal. -/
  minimoEstatal : Centimos := 0
  /-- [LIRPF 56.3] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61] Mínimo personal y familiar
  autonómico. -/
  minimoAutonomico : Centimos := 0
  /-- [LIRPF 62] [LIRPF 63] [LIRPF 66] Cuota íntegra estatal. -/
  cuotaIntegraEstatal : Centimos := 0
  /-- [LIRPF 73] [LIRPF 74.1] [LIRPF 76] Cuota íntegra autonómica. -/
  cuotaIntegraAutonomica : Centimos := 0
  /-- [LIRPF 67.1] Cuota líquida estatal. -/
  cuotaLiquidaEstatal : Centimos := 0
  /-- [LIRPF 77.1] Cuota líquida autonómica. -/
  cuotaLiquidaAutonomica : Centimos := 0
  /-- [LIRPF 79] Cuota líquida total. -/
  cuotaLiquidaTotal : Centimos := 0
  /-- [LIRPF 79] Cuota diferencial, con signo. -/
  cuotaDiferencial : Saldo := 0
  deriving Repr, DecidableEq

/-! ## La clasificación de la diferencia -/

/-- La clase de una diferencia entre el borrador y el motor. -/
inductive Clase where
  /-- La magnitud coincide exactamente. -/
  | coincide
  /-- La diferencia es de un céntimo: el céntimo que separa la truncación del motor del redondeo del
  borrador la explica sin que haya discrepancia de criterio. -/
  | redondeo
  /-- La diferencia supera el céntimo y hace pagar menos de lo que el motor calcula. -/
  | aFavorDelContribuyente
  /-- La diferencia supera el céntimo y hace pagar más de lo que el motor calcula. -/
  | aFavorDeLaAEAT
  deriving Repr, DecidableEq, BEq

/-- ¿Es la clase una discrepancia real, es decir, algo más que el céntimo de redondeo? -/
def Clase.esDiscrepanciaReal : Clase → Bool
  | .coincide => false
  | .redondeo => false
  | .aFavorDelContribuyente => true
  | .aFavorDeLaAEAT => true

/-- La tolerancia del auditor, en céntimos: el céntimo que separa la truncación del motor del redondeo
del borrador. Es la única diferencia que el auditor absorbe, y es un parámetro suyo: ningún precepto
fija una regla general de redondeo al céntimo. -/
def tolerancia : Centimos := 1

/-- La tolerancia es de un céntimo: no es un parámetro que el auditor pueda ensanchar a su gusto. -/
theorem tolerancia_es_un_centimo : tolerancia = 1 := rfl

/-- Clasificación determinista de una diferencia en céntimos entre el borrador y el motor: exacta, de
`tolerancia` céntimos o real, y en ese caso a favor de una de las dos partes según el sentido del
gravamen de la magnitud (`agrava`). -/
def clasifica (m : Magnitud) (desviacion : Saldo) : Clase :=
  if desviacion = 0 then .coincide
  else if desviacion = 1 ∨ desviacion = -1 then .redondeo
  else if 0 < desviacion then
    (if agrava m then .aFavorDeLaAEAT else .aFavorDelContribuyente)
  else (if agrava m then .aFavorDelContribuyente else .aFavorDeLaAEAT)

/-! ## El hallazgo -/

/-- Un hallazgo del auditor: la magnitud que no cuadra, la diferencia en céntimos del borrador menos
el motor, la clase que la califica y la cita del precepto que la gobierna. -/
structure HallazgoBorrador where
  /-- La magnitud del borrador que no coincide con el motor. -/
  magnitud : Magnitud
  /-- La diferencia en céntimos, del borrador menos el motor, con signo. -/
  diferencia : Saldo
  /-- La clase de la diferencia: redondeo o discrepancia real a favor de una de las partes. -/
  clase : Clase
  /-- La cita del precepto que gobierna la magnitud. -/
  cita : String
  deriving Repr, DecidableEq

/-! ## El contraste con el motor -/

/-- El importe de la magnitud tal como lo declara el borrador. -/
def valorDelBorrador (b : BorradorAEAT) : Magnitud → Saldo
  | .rendimientoTrabajo => b.rendimientoTrabajo
  | .rendimientoInmobiliario => b.rendimientoInmobiliario
  | .baseImponibleGeneral => b.baseImponibleGeneral
  | .baseImponibleAhorro => (b.baseImponibleAhorro : Saldo)
  | .baseLiquidableGeneral => b.baseLiquidableGeneral
  | .baseLiquidableAhorro => (b.baseLiquidableAhorro : Saldo)
  | .minimoEstatal => (b.minimoEstatal : Saldo)
  | .minimoAutonomico => (b.minimoAutonomico : Saldo)
  | .cuotaIntegraEstatal => (b.cuotaIntegraEstatal : Saldo)
  | .cuotaIntegraAutonomica => (b.cuotaIntegraAutonomica : Saldo)
  | .cuotaLiquidaEstatal => (b.cuotaLiquidaEstatal : Saldo)
  | .cuotaLiquidaAutonomica => (b.cuotaLiquidaAutonomica : Saldo)
  | .cuotaLiquidaTotal => (b.cuotaLiquidaTotal : Saldo)
  | .cuotaDiferencial => b.cuotaDiferencial

/-- El importe de la magnitud tal como lo calcula el motor. -/
def valorDelMotor (l : Liquidacion.Liquidacion) : Magnitud → Saldo
  | .rendimientoTrabajo => l.rendimientoTrabajo
  | .rendimientoInmobiliario => l.rendimientoInmobiliario
  | .baseImponibleGeneral => l.baseImponible.general
  | .baseImponibleAhorro => (l.baseImponible.ahorro : Saldo)
  | .baseLiquidableGeneral => l.baseLiquidable.general
  | .baseLiquidableAhorro => (l.baseLiquidable.ahorro : Saldo)
  | .minimoEstatal => (l.minimo : Saldo)
  | .minimoAutonomico => (l.minimoAutonomico : Saldo)
  | .cuotaIntegraEstatal => (l.cuotaIntegraEstatal : Saldo)
  | .cuotaIntegraAutonomica => (l.cuotaIntegraAutonomica : Saldo)
  | .cuotaLiquidaEstatal => (l.cuotaLiquidaEstatal : Saldo)
  | .cuotaLiquidaAutonomica => (l.cuotaLiquidaAutonomica : Saldo)
  | .cuotaLiquidaTotal => (l.cuotaLiquidaTotal : Saldo)
  | .cuotaDiferencial => l.cuotaDiferencial

/-- La liquidación completa del motor, proyectada a las magnitudes del borrador. -/
def borradorDelMotor (l : Liquidacion.Liquidacion) : BorradorAEAT where
  rendimientoTrabajo := l.rendimientoTrabajo
  rendimientoInmobiliario := l.rendimientoInmobiliario
  baseImponibleGeneral := l.baseImponible.general
  baseImponibleAhorro := l.baseImponible.ahorro
  baseLiquidableGeneral := l.baseLiquidable.general
  baseLiquidableAhorro := l.baseLiquidable.ahorro
  minimoEstatal := l.minimo
  minimoAutonomico := l.minimoAutonomico
  cuotaIntegraEstatal := l.cuotaIntegraEstatal
  cuotaIntegraAutonomica := l.cuotaIntegraAutonomica
  cuotaLiquidaEstatal := l.cuotaLiquidaEstatal
  cuotaLiquidaAutonomica := l.cuotaLiquidaAutonomica
  cuotaLiquidaTotal := l.cuotaLiquidaTotal
  cuotaDiferencial := l.cuotaDiferencial

/-- El borrador que reproduce exactamente el motor para unos datos y unos criterios: es el patrón con
el que se comprueba que el auditor no inventa hallazgos. -/
def borradorCoincidente (d : Liquidacion.Datos) (c : Liquidacion.Criterios := {}) : BorradorAEAT :=
  borradorDelMotor (Liquidacion.liquidacion d c)

/-- [LIRPF 19.2] [LIRPF 20] [LIRPF 22] [LIRPF 23] [LIRPF 47.1] [LIRPF 47.2] [LIRPF 48] [LIRPF 49.1]
[LIRPF 50.1] [LIRPF 50.2] [LIRPF 56.1] [LIRPF 56.3] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60]
[LIRPF 61] [LIRPF 63] [LIRPF 66] [LIRPF 67.1] [LIRPF 74.1] [LIRPF 76]
[LIRPF 77.1] [LIRPF 79] Diferencia en céntimos entre el borrador y el motor: el valor del borrador
menos el de `Liquidacion.liquidacion datos criterios`. -/
def diferencia (m : Magnitud) (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios := {}) : Saldo :=
  valorDelBorrador b m - valorDelMotor (Liquidacion.liquidacion d c) m

/-- La proyección del motor sobre el borrador conserva el importe de cada magnitud. -/
theorem valorDelBorrador_borradorDelMotor (l : Liquidacion.Liquidacion) (m : Magnitud) :
    valorDelBorrador (borradorDelMotor l) m = valorDelMotor l m := by
  cases m <;> rfl

/-- El borrador que reproduce el motor no se aparta en ninguna magnitud. -/
theorem diferencia_del_borradorCoincidente (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) (m : Magnitud) : diferencia m (borradorCoincidente d c) d c = 0 := by
  unfold diferencia borradorCoincidente
  rw [valorDelBorrador_borradorDelMotor]
  exact Int.sub_self _

/-! ## La lista de hallazgos -/

/-- El hallazgo de una magnitud, si la hay: ninguno si la diferencia es cero y, si no, el hallazgo con
su clase y su cita. -/
def hallazgo (m : Magnitud) (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) : Option HallazgoBorrador :=
  if diferencia m b d c = 0 then none
  else
    some
      { magnitud := m
        diferencia := diferencia m b d c
        clase := clasifica m (diferencia m b d c)
        cita := citaDe m }

/-- Las catorce magnitudes que el auditor recorre, en el orden legal de la liquidación. -/
def magnitudes : List Magnitud :=
  [ .rendimientoTrabajo, .rendimientoInmobiliario, .baseImponibleGeneral, .baseImponibleAhorro,
    .baseLiquidableGeneral, .baseLiquidableAhorro, .minimoEstatal, .minimoAutonomico,
    .cuotaIntegraEstatal, .cuotaIntegraAutonomica, .cuotaLiquidaEstatal, .cuotaLiquidaAutonomica,
    .cuotaLiquidaTotal, .cuotaDiferencial ]

/-- La lista recorre las catorce magnitudes: ninguna se queda fuera del contraste. -/
theorem mem_magnitudes (m : Magnitud) : m ∈ magnitudes := by
  cases m <;> simp [magnitudes]

/-- El auditor: recorre las catorce magnitudes y devuelve un hallazgo por cada una en la que el
borrador no coincide con el motor. -/
def hallazgos (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios := {}) : List HallazgoBorrador :=
  magnitudes.filterMap (fun m => hallazgo m b d c)

/-- La lista de discrepancias reales: los hallazgos de `hallazgos` que no son un simple redondeo. -/
def discrepanciasReales (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios := {}) : List HallazgoBorrador :=
  (hallazgos b d c).filter (fun h => h.clase.esDiscrepanciaReal)

/-- El borrador coincide con el motor en las catorce magnitudes: predicado decidible. -/
def ReproduceElMotor (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios := {}) : Prop :=
  hallazgos b d c = []

/-- El borrador solo se aparta del motor en el céntimo de redondeo: predicado decidible. -/
def SoloDifiereEnElRedondeo (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios := {}) : Prop :=
  discrepanciasReales b d c = []

instance (b : BorradorAEAT) (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    Decidable (ReproduceElMotor b d c) :=
  decidable_of_iff (hallazgos b d c = []) Iff.rfl

instance (b : BorradorAEAT) (d : Liquidacion.Datos) (c : Liquidacion.Criterios) :
    Decidable (SoloDifiereEnElRedondeo b d c) :=
  decidable_of_iff (discrepanciasReales b d c = []) Iff.rfl

/-! ## Propiedades de la clasificación -/

/-- Una diferencia nula es una coincidencia, no un redondeo. -/
theorem clasifica_cero (m : Magnitud) : clasifica m 0 = .coincide := by
  unfold clasifica
  rw [ite_eq_left rfl]

/-- Un céntimo de más es redondeo. -/
theorem clasifica_un_centimo (m : Magnitud) : clasifica m 1 = .redondeo := by
  unfold clasifica
  rw [ite_eq_right (by decide)]
  rw [ite_eq_left (Or.inl rfl)]

/-- Un céntimo de menos también es redondeo. -/
theorem clasifica_menos_un_centimo (m : Magnitud) : clasifica m (-1) = .redondeo := by
  unfold clasifica
  rw [ite_eq_right (by decide)]
  rw [ite_eq_left (Or.inr rfl)]

/-- `redondeo` cubre exactamente la tolerancia declarada, en los dos sentidos: ni un céntimo más. -/
theorem redondeo_en_los_dos_sentidos (m : Magnitud) :
    clasifica m (tolerancia : Saldo) = .redondeo ∧
      clasifica m (-((tolerancia : Saldo))) = .redondeo := by
  rw [tolerancia_es_un_centimo]
  exact ⟨clasifica_un_centimo m, clasifica_menos_un_centimo m⟩

/-- La tolerancia se limita al céntimo: una diferencia de dos céntimos o más ya es una discrepancia real
y el auditor la clasifica, no la absorbe. -/
theorem clasifica_dos_centimos_no_es_redondeo (m : Magnitud) :
    clasifica m 2 ≠ .redondeo ∧ clasifica m (-2) ≠ .redondeo := by
  cases m <;> decide

/-- Con una desviación positiva fuera de la tolerancia, el sentido del gravamen decide a quién
favorece la diferencia: al que grava, si la magnitud agrava; al contribuyente, si la magnitud es un
mínimo que resta de la cuota. -/
theorem clasifica_con_desviacionPositiva (m : Magnitud) (desviacion : Saldo)
    (h : 1 < desviacion) :
    clasifica m desviacion =
      (if agrava m then .aFavorDeLaAEAT else .aFavorDelContribuyente) := by
  have hcero : ¬(desviacion = 0) := by
    intro h0
    rw [h0] at h
    exact absurd h (by decide)
  have huno : ¬(desviacion = 1 ∨ desviacion = -1) := by
    rintro (h1 | h1) <;> rw [h1] at h <;> exact absurd h (by decide)
  have hpos : 0 < desviacion := Int.lt_trans (by decide : (0 : Saldo) < 1) h
  unfold clasifica
  rw [ite_eq_right hcero, ite_eq_right huno, ite_eq_left hpos]

/-- Con una desviación negativa fuera de la tolerancia, el sentido del gravamen se invierte: la
diferencia favorece al contribuyente en las magnitudes que agravan y a la AEAT en los mínimos. -/
theorem clasifica_con_desviacionNegativa (m : Magnitud) (desviacion : Saldo)
    (h : desviacion < -1) :
    clasifica m desviacion =
      (if agrava m then .aFavorDelContribuyente else .aFavorDeLaAEAT) := by
  have hcero : ¬(desviacion = 0) := by
    intro h0
    rw [h0] at h
    exact absurd h (by decide)
  have huno : ¬(desviacion = 1 ∨ desviacion = -1) := by
    rintro (h1 | h1) <;> rw [h1] at h <;> exact absurd h (by decide)
  have hnoPos : ¬(0 < desviacion) := fun hpos => absurd (Int.lt_trans hpos h) (by decide)
  unfold clasifica
  rw [ite_eq_right hcero, ite_eq_right huno, ite_eq_right hnoPos]

/-- `coincide` solo sale de una diferencia nula: ninguna otra clase se confunde con la exactitud. -/
theorem clasifica_ne_coincide (m : Magnitud) (desviacion : Saldo) (h : desviacion ≠ 0) :
    clasifica m desviacion ≠ .coincide := by
  unfold clasifica
  rw [ite_eq_right h]
  split
  · simp
  · split
    · split <;> simp
    · split <;> simp

/-- Un céntimo, en cualquier sentido, nunca es una discrepancia real. -/
theorem el_redondeo_no_es_discrepancia (m : Magnitud) (desviacion : Saldo)
    (h : desviacion = 1 ∨ desviacion = -1) :
    (clasifica m desviacion).esDiscrepanciaReal = false := by
  rcases h with h | h <;> rw [h]
  · rw [clasifica_un_centimo]
    rfl
  · rw [clasifica_menos_un_centimo]
    rfl

/-- Fuera de la tolerancia, la clase siempre es una discrepancia real. -/
theorem fuera_de_la_tolerancia_es_discrepancia (m : Magnitud) (desviacion : Saldo)
    (h : 1 < desviacion) : (clasifica m desviacion).esDiscrepanciaReal = true := by
  rw [clasifica_con_desviacionPositiva m desviacion h]
  cases agrava m <;> rfl

/-! ## Propiedades del auditor -/

/-- Una magnitud que coincide no llega a la lista de hallazgos. -/
theorem hallazgo_none (m : Magnitud) (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) (h : diferencia m b d c = 0) : hallazgo m b d c = none := by
  unfold hallazgo
  rw [ite_eq_left h]

/-- Una magnitud que no coincide sí llega, con su diferencia, su clase y su cita. -/
theorem hallazgo_some (m : Magnitud) (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) (h : diferencia m b d c ≠ 0) :
    hallazgo m b d c =
      some
        { magnitud := m
          diferencia := diferencia m b d c
          clase := clasifica m (diferencia m b d c)
          cita := citaDe m } := by
  unfold hallazgo
  rw [ite_eq_right h]

/-- Sin ninguna desviación, el auditor no devuelve ni un hallazgo. -/
theorem hallazgos_eq_nil (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) (h : ∀ m : Magnitud, diferencia m b d c = 0) :
    hallazgos b d c = [] := by
  unfold hallazgos
  rw [List.filterMap_eq_nil_iff]
  intro m _
  exact hallazgo_none m b d c (h m)

/-- Si alguna magnitud se aparta del motor, el auditor devuelve al menos un hallazgo: no hay
desviación que se le escape. -/
theorem hallazgos_ne_nil (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) (h : ∃ m : Magnitud, diferencia m b d c ≠ 0) :
    hallazgos b d c ≠ [] := by
  obtain ⟨m, hm⟩ := h
  let encontrado : HallazgoBorrador :=
    { magnitud := m
      diferencia := diferencia m b d c
      clase := clasifica m (diferencia m b d c)
      cita := citaDe m }
  have hsome : hallazgo m b d c = some encontrado := hallazgo_some m b d c hm
  have hmem : encontrado ∈ hallazgos b d c := by
    unfold hallazgos
    rw [List.mem_filterMap]
    exact ⟨m, mem_magnitudes m, hsome⟩
  intro hnil
  rw [hnil] at hmem
  exact List.not_mem_nil hmem

/-- La lista de hallazgos está vacía exactamente cuando el borrador reproduce el motor en las catorce
magnitudes: el auditor no perdona ninguna y no inventa ninguna. -/
theorem hallazgos_eq_nil_iff (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    hallazgos b d c = [] ↔ ∀ m : Magnitud, diferencia m b d c = 0 := by
  refine ⟨fun hnil m => ?_, hallazgos_eq_nil b d c⟩
  by_cases h : diferencia m b d c = 0
  · exact h
  · exact absurd hnil (hallazgos_ne_nil b d c ⟨m, h⟩)

/-- Si el borrador coincide con el motor, no hay ningún hallazgo que revisar. -/
theorem sin_hallazgos_si_reproduceElMotor (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) : hallazgos (borradorCoincidente d c) d c = [] :=
  hallazgos_eq_nil _ _ _ (fun m => diferencia_del_borradorCoincidente d c m)

/-- Si el borrador coincide con el motor, tampoco hay discrepancias reales. -/
theorem sin_discrepancias_si_reproduceElMotor (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) :
    discrepanciasReales (borradorCoincidente d c) d c = [] := by
  unfold discrepanciasReales
  rw [sin_hallazgos_si_reproduceElMotor d c]
  rfl

/-- Todo hallazgo pertenece a una magnitud en la que el borrador se aparta del motor: la diferencia
del hallazgo es la de esa magnitud y no es cero. -/
theorem hallazgo_no_es_una_coincidencia (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) {h : HallazgoBorrador} (hh : h ∈ hallazgos b d c) :
    h.diferencia ≠ 0 := by
  unfold hallazgos at hh
  rw [List.mem_filterMap] at hh
  obtain ⟨m, _, hsome⟩ := hh
  by_cases hcero : diferencia m b d c = 0
  · rw [hallazgo_none m b d c hcero] at hsome
    exact absurd hsome (by simp)
  · rw [hallazgo_some m b d c hcero] at hsome
    simp only [Option.some.injEq] at hsome
    rw [← hsome]
    exact hcero

/-- Todo hallazgo lleva la cita del precepto de su propia magnitud. -/
theorem hallazgo_lleva_su_cita (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) {h : HallazgoBorrador} (hh : h ∈ hallazgos b d c) :
    h.cita = citaDe h.magnitud := by
  unfold hallazgos at hh
  rw [List.mem_filterMap] at hh
  obtain ⟨m, _, hsome⟩ := hh
  by_cases hcero : diferencia m b d c = 0
  · rw [hallazgo_none m b d c hcero] at hsome
    exact absurd hsome (by simp)
  · rw [hallazgo_some m b d c hcero] at hsome
    simp only [Option.some.injEq] at hsome
    rw [← hsome]

/-- Ningún hallazgo se queda en coincidencia: la lista solo contiene desviaciones. -/
theorem hallazgo_no_es_coincidencia (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) {h : HallazgoBorrador} (hh : h ∈ hallazgos b d c) :
    h.clase ≠ .coincide := by
  unfold hallazgos at hh
  rw [List.mem_filterMap] at hh
  obtain ⟨m, _, hsome⟩ := hh
  by_cases hcero : diferencia m b d c = 0
  · rw [hallazgo_none m b d c hcero] at hsome
    exact absurd hsome (by simp)
  · rw [hallazgo_some m b d c hcero] at hsome
    simp only [Option.some.injEq] at hsome
    rw [← hsome]
    exact clasifica_ne_coincide m (diferencia m b d c) hcero

/-- Las discrepancias reales son un subconjunto de los hallazgos: el auditor no añade nada al filtrar
el céntimo de redondeo. -/
theorem discrepanciasReales_mem (b : BorradorAEAT) (d : Liquidacion.Datos)
    (c : Liquidacion.Criterios) {h : HallazgoBorrador} (hh : h ∈ discrepanciasReales b d c) :
    h ∈ hallazgos b d c :=
  (List.mem_filter.mp hh).1

/-! ## Comprobaciones sobre contribuyentes concretos

Los escenarios son los de `LeyEspanola/IRPF/Liquidacion.lean`, que ya trae sus magnitudes comprobadas
una a una: aquí se comprueba lo que el auditor hace con ellas. Los dos primeros se construyen sobre
esos mismos escenarios porque el motor no los trae: uno para el céntimo impar del art. 68 y otro para
la base general negativa. -/

/-- [LIRPF 68.3] Los datos de `Liquidacion.conDeduccionesDelArt68` con las deducciones del art. 68
reducidas a 5 céntimos de donativos: es la base del reparto del céntimo impar de la mitad de la
letra b) del art. 67.1. -/
def datosDelCentimoImpar : Liquidacion.Datos :=
  { Liquidacion.conDeduccionesDelArt68 with deduccionesArt68 := { donativos := 5 } }

/-- [LIRPF 48] Unos tributos de 1.000 euros sobre un inmueble que no da rendimientos íntegros dejan el
rendimiento del capital inmobiliario en −1.000 euros —el art. 23.1.a.2.º no los limita a los ingresos,
como sí hace el 23.1.a.1.º con los intereses—, y con 8.000 euros de capital mobiliario del ahorro la
base imponible general queda en negativo. -/
def datosConBaseGeneralNegativa : Liquidacion.Datos :=
  { inmobiliarioGastos := [.tributosTasasYRecargos 100000 true false]
    capitalMobiliarioIntegros := 800000 }

/-- Un borrador copiado del motor no produce hallazgos. -/
example :
    hallazgos (borradorCoincidente Liquidacion.asalariadoSimple {})
      Liquidacion.asalariadoSimple {} = [] := by
  decide

/-- Y el auditor lo certifica por el predicado decidible. -/
example : ReproduceElMotor (borradorCoincidente Liquidacion.asalariadoSimple {})
    Liquidacion.asalariadoSimple {} := by
  decide

/-- Un borrador copiado del motor tampoco produce discrepancias reales en el caso con deducciones de
los arts. 67, 68 y 77. -/
example : SoloDifiereEnElRedondeo (borradorCoincidente Liquidacion.conDeduccionesDelArt68 {})
    Liquidacion.conDeduccionesDelArt68 {} := by
  decide

/-- [LIRPF 67.1.b)] El céntimo impar de la mitad de las deducciones de los apartados 2 a 5 del art. 68:
con 5 céntimos de donativos del art. 68.3, el borrador que toma el reparto del flujo deduce los 5 y el
motor, con el reparto por defecto de `CuotaYEscalas`, solo 4. La diferencia de un céntimo es redondeo y
no discrepancia real. -/
example :
    clasifica .cuotaLiquidaTotal
      (diferencia .cuotaLiquidaTotal (borradorCoincidente datosDelCentimoImpar {})
        datosDelCentimoImpar { centimoImparDelArt68ALaComunidad := false }) = .redondeo := by
  decide

/-- Con el mínimo por encima de la base general, el borrador copiado del motor sigue coincidiendo. -/
example :
    hallazgos (borradorCoincidente Liquidacion.minimoQueNoEncuentraBase {})
      Liquidacion.minimoQueNoEncuentraBase {} = [] := by
  decide

/-- Las citas de los preceptos que el auditor devuelve son las del texto. -/
example : citaDe .rendimientoTrabajo = "[LIRPF 19.2] [LIRPF 20]" := by decide

/-- La cita del rendimiento inmobiliario son los ingresos del art. 22 y el neto del art. 23, que
contiene los gastos y la reducción del apartado 2. -/
example : citaDe .rendimientoInmobiliario = "[LIRPF 22] [LIRPF 23]" := by decide

/-- La base imponible general añade la división del art. 47.2 a la integración del 47.1 y del 48. -/
example : citaDe .baseImponibleGeneral = "[LIRPF 47.1] [LIRPF 47.2] [LIRPF 48]" := by decide

/-- Los mínimos citan los arts. 57 a 61, que son los que los cuantifican. -/
example : citaDe .minimoEstatal = "[LIRPF 56.1] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61]" := by decide

/-- El mínimo autonómico cambia el 56.1 por el 56.3 y no la lista de los arts. 57 a 61. -/
example : citaDe .minimoAutonomico = "[LIRPF 56.3] [LIRPF 57] [LIRPF 58] [LIRPF 59] [LIRPF 60] [LIRPF 61]" := by decide

/-- La cuota íntegra estatal cita el art. 63, que es su escala, y el 66, que es la del ahorro: el
art. 62 remite a los tipos de gravamen «a los que se refieren los artículos 63 y 66». -/
example : citaDe .cuotaIntegraEstatal = "[LIRPF 62] [LIRPF 63] [LIRPF 66]" := by decide

/-- Y la autonómica, el 74.1 y el 76: el art. 73 remite a «los artículos 74 y 76». -/
example : citaDe .cuotaIntegraAutonomica = "[LIRPF 73] [LIRPF 74.1] [LIRPF 76]" := by decide

/-- La cuota diferencial cita el art. 79. -/
example : citaDe .cuotaDiferencial = "[LIRPF 79]" := by decide

/-- El mínimo no agrava: no se somete a tributación. -/
example : agrava .minimoEstatal = false := by decide

/-- La base imponible general sí agrava. -/
example : agrava .baseImponibleGeneral = true := by decide

/-- [LIRPF 63.1.2.º] El mínimo no se resta como importe de la cuota: la cuota íntegra estatal del
asalariado simple es la escala de los 25.800 euros menos la escala de los 5.550 euros del mínimo del
art. 57.1, es decir 295.275 − 52.725. -/
example : (Liquidacion.liquidacion Liquidacion.asalariadoSimple {}).cuotaIntegraEstatal
    = 295275 - 52725 := by decide

/-- Y por eso no coincide con la escala de los 20.250 euros que restan de base: eso sería restar el
mínimo a la base y no minorar la cuota en la escala del mínimo. -/
example : (Liquidacion.liquidacion Liquidacion.asalariadoSimple {}).cuotaIntegraEstatal ≠ 212025 := by
  decide

/-- Una diferencia nula se clasifica como coincidencia. -/
example : clasifica .cuotaLiquidaTotal 0 = .coincide := by decide

/-- Un céntimo de más en la cuota líquida total es redondeo. -/
example : clasifica .cuotaLiquidaTotal 1 = .redondeo := by decide

/-- Un céntimo de menos también es redondeo. -/
example : clasifica .cuotaLiquidaTotal (-1) = .redondeo := by decide

/-- Veinticinco euros de más en la cuota líquida total van a favor de la AEAT. -/
example : clasifica .cuotaLiquidaTotal 2500 = .aFavorDeLaAEAT := by decide

/-- Veinticinco euros de menos van a favor del contribuyente. -/
example : clasifica .cuotaLiquidaTotal (-2500) = .aFavorDelContribuyente := by decide

/-- Un mínimo más alto que el del motor favorece al contribuyente. -/
example : clasifica .minimoEstatal 2500 = .aFavorDelContribuyente := by decide

/-- Un mínimo más bajo que el del motor favorece a la AEAT. -/
example : clasifica .minimoAutonomico (-2500) = .aFavorDeLaAEAT := by decide

/-- El redondeo no es una discrepancia real. -/
example : (clasifica .baseLiquidableGeneral 1).esDiscrepanciaReal = false := by decide

/-- Una diferencia de dos céntimos en la base liquidable general ya es una discrepancia real. -/
example : (clasifica .baseLiquidableGeneral 2).esDiscrepanciaReal = true := by decide

/-- El asalariado simple: el motor calcula 2.580.000 céntimos de rendimiento del trabajo y el borrador
coincide. -/
example : diferencia .rendimientoTrabajo (borradorCoincidente Liquidacion.asalariadoSimple {})
    Liquidacion.asalariadoSimple {} = 0 := by decide

/-- El mismo contribuyente con la cuota líquida total 100 céntimos por encima del motor: una
discrepancia real a favor de la AEAT. -/
example :
    diferencia .cuotaLiquidaTotal
      { (borradorCoincidente Liquidacion.asalariadoSimple {}) with cuotaLiquidaTotal := 485200 }
      Liquidacion.asalariadoSimple {} = 100 := by decide

/-- Y ese euro de más genera un solo hallazgo, con la cita del art. 79. -/
example :
    hallazgos
      { (borradorCoincidente Liquidacion.asalariadoSimple {}) with cuotaLiquidaTotal := 485200 }
      Liquidacion.asalariadoSimple {}
      = [{ magnitud := .cuotaLiquidaTotal, diferencia := 100, clase := .aFavorDeLaAEAT,
           cita := "[LIRPF 79]" }] := by decide

/-- Un céntimo de más en la cuota líquida total es un hallazgo de redondeo... -/
example :
    hallazgos
      { (borradorCoincidente Liquidacion.asalariadoSimple {}) with cuotaLiquidaTotal := 485101 }
      Liquidacion.asalariadoSimple {}
      = [{ magnitud := .cuotaLiquidaTotal, diferencia := 1, clase := .redondeo,
           cita := "[LIRPF 79]" }] := by decide

/-- ...que no llega a discrepancia real. -/
example :
    discrepanciasReales
      { (borradorCoincidente Liquidacion.asalariadoSimple {}) with cuotaLiquidaTotal := 485101 }
      Liquidacion.asalariadoSimple {} = [] := by decide

/-- Un mínimo declarado 10 euros por encima del motor en el caso con deducciones: la diferencia va a
favor del contribuyente aunque el importe sea mayor. -/
example :
    (hallazgos
      { (borradorCoincidente Liquidacion.conDeduccionesDelArt68 {}) with minimoEstatal := 556000 }
      Liquidacion.conDeduccionesDelArt68 {}).map (fun h => h.clase)
      = [.aFavorDelContribuyente] := by decide

/-- Dos magnitudes desviadas a la vez: dos hallazgos, en el orden legal de la liquidación. -/
example :
    (hallazgos
      { (borradorCoincidente Liquidacion.asalariadoConAlquilerDeVivienda {}) with
        rendimientoInmobiliario := 370000, cuotaLiquidaTotal := 427600 }
      Liquidacion.asalariadoConAlquilerDeVivienda {}).map (fun h => h.magnitud)
      = [.rendimientoInmobiliario, .cuotaLiquidaTotal] := by decide

/-- Y sus diferencias, en céntimos y con signo: 5.000 de más en el rendimiento inmobiliario y 1.000 de
más en la cuota líquida total. -/
example :
    (hallazgos
      { (borradorCoincidente Liquidacion.asalariadoConAlquilerDeVivienda {}) with
        rendimientoInmobiliario := 370000, cuotaLiquidaTotal := 427600 }
      Liquidacion.asalariadoConAlquilerDeVivienda {}).map (fun h => h.diferencia)
      = [5000, 1000] := by decide

/-- La cuota diferencial del asalariado con alquiler es 126.600 céntimos a ingresar; un borrador que
declare 1.000 céntimos menos hace pagar menos y va a favor del contribuyente. -/
example :
    clasifica .cuotaDiferencial
      (diferencia .cuotaDiferencial
        { (borradorCoincidente Liquidacion.asalariadoConAlquilerDeVivienda {}) with
          cuotaDiferencial := 125600 }
        Liquidacion.asalariadoConAlquilerDeVivienda {})
      = .aFavorDelContribuyente := by decide

/-- El mínimo autonómico del borrador 1 céntimo por debajo del motor es solo redondeo. -/
example :
    discrepanciasReales
      { (borradorCoincidente Liquidacion.asalariadoSimple {}) with minimoAutonomico := 554999 }
      Liquidacion.asalariadoSimple {} = [] := by decide

/-- Una base imponible del ahorro declarada 200 euros por debajo: discrepancia real a favor del
contribuyente, con la cita de los arts. 47.1, 47.2 y 49.1. -/
example :
    (hallazgos
      { (borradorCoincidente Liquidacion.inversorConCompensacionDelAhorro {}) with
        baseImponibleAhorro := 2998000 }
      Liquidacion.inversorConCompensacionDelAhorro {}).map (fun h => (h.magnitud, h.cita))
      = [(.baseImponibleAhorro, "[LIRPF 47.1] [LIRPF 47.2] [LIRPF 49.1]")] := by decide

/-- La base liquidable general del caso límite es 169.800 céntimos para el motor y el borrador
coincide; un borrador que publique 0 se aparta en 169.800 céntimos y hace pagar menos. -/
example :
    diferencia .baseLiquidableGeneral
      { (borradorCoincidente Liquidacion.minimoQueNoEncuentraBase {}) with
        baseLiquidableGeneral := 0 }
      Liquidacion.minimoQueNoEncuentraBase {} = -169800 := by decide

/-- Y se clasifica a favor del contribuyente. -/
example :
    clasifica .baseLiquidableGeneral
      (diferencia .baseLiquidableGeneral
        { (borradorCoincidente Liquidacion.minimoQueNoEncuentraBase {}) with
          baseLiquidableGeneral := 0 }
        Liquidacion.minimoQueNoEncuentraBase {}) = .aFavorDelContribuyente := by decide

/-- Al revés, un borrador que sume 100 euros a la base imponible general se aparta 10.000 céntimos y
lo hace a favor de la AEAT. -/
example :
    clasifica .baseImponibleGeneral
      (diferencia .baseImponibleGeneral
        { (borradorCoincidente Liquidacion.minimoQueNoEncuentraBase {}) with
          baseImponibleGeneral := 179800 }
        Liquidacion.minimoQueNoEncuentraBase {}) = .aFavorDeLaAEAT := by decide

/-- [LIRPF 48] [LIRPF 50.3] La base imponible general negativa se conserva con signo en el motor:
1.000 euros de pérdida en el capital inmobiliario no se truncan a cero. -/
example : (Liquidacion.liquidacion datosConBaseGeneralNegativa {}).baseImponible.general = -100000 := by
  decide

/-- Y un borrador que publique cero se aparta en los 100.000 céntimos de esa pérdida, a favor de la
AEAT, con la cita de los arts. 47.1, 47.2 y 48: es la pérdida que el contribuyente arrastra por los
arts. 48 y 50.3. -/
example :
    (hallazgos { (borradorCoincidente datosConBaseGeneralNegativa {}) with baseImponibleGeneral := 0 }
      datosConBaseGeneralNegativa {}).map (fun h => (h.magnitud, h.diferencia, h.clase, h.cita))
      = [(.baseImponibleGeneral, 100000, .aFavorDeLaAEAT, "[LIRPF 47.1] [LIRPF 47.2] [LIRPF 48]")] := by
  decide

/-- Ninguna de las catorce magnitudes se queda fuera de la lista. -/
example : magnitudes.length = 14 := by decide

/-- Si solo falla la cuota líquida autonómica, la lista tiene un elemento y es esa, con su diferencia,
su clase y la cita del art. 77.1. -/
example :
    (hallazgos
      { (borradorCoincidente Liquidacion.asalariadoSimple {}) with cuotaLiquidaAutonomica := 242650 }
      Liquidacion.asalariadoSimple {}).map (fun h => (h.magnitud, h.diferencia, h.clase, h.cita))
      = [(.cuotaLiquidaAutonomica, 100, .aFavorDeLaAEAT, "[LIRPF 77.1]")] := by decide

end LeyEspanola.AEAT.VerificacionBorradorRenta
