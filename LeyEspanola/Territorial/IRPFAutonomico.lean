import LeyEspanola.IRPF.Minimos
import LeyEspanola.IRPF.CuotaYEscalas
import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# IRPF: capa paramétrica del gravamen autonómico (escalas, mínimos y deducciones por CCAA)

El motor estatal (`LeyEspanola.IRPF.CuotaYEscalas`) deja la escala autonómica general como un
parámetro, porque el art. 74.1.1.º de la LIRPF remite a las escalas «que, conforme a lo previsto en
la Ley 22/2009, … hayan sido aprobadas por la Comunidad Autónoma», y el art. 46.1.a) de la Ley
22/2009 permite a cada comunidad fijar la escala, los mínimos y sus propias deducciones. Este módulo
formaliza esa capa: un registro de parámetros por comunidad autónoma, las cinco parametrizaciones
reales y el comparador entre comunidades, todo conectado a `TramoEscala` y `aplicarEscala` de
`LeyEspanola.IRPF`.

Citas que se abrevian en los docstrings ([LIRPF] y [Ley22/2009] son las del repositorio):

* [Madrid] Decreto Legislativo 1/2010, de 21 de octubre, del Consejo de Gobierno, por el que se
  aprueba el Texto Refundido de las Disposiciones Legales de la Comunidad de Madrid en materia de
  tributos cedidos por el Estado (`BOCM-m-2010-90068`), arts. 1, 2, 2 bis, 2 ter, 2 quáter y 4, en la
  redacción de la Ley 13/2023, de 15 de diciembre (`BOCM` de 21 de diciembre de 2023; `BOE-A-2024-5610`
  para los arts. 2 ter y 2 quáter), aplicable a los períodos impositivos iniciados desde el 1 de enero
  de 2023.
* [Galicia] Decreto Legislativo 1/2011, de 28 de julio, por el que se aprueba el texto refundido de
  las disposiciones legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por el
  Estado (`BOE-A-2011-18161`), arts. 4, 4 bis y 5, el 4 bis en la redacción de la Ley 7/2022
  (`BOE-A-2023-6382`).
* [Cataluña] Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del
  Código tributario de Cataluña (`BOE-A-2024-6951`), arts. 611-1, 611-2 y 612-1; la escala vigente es
  la del art. 3.1 del Decreto-ley 5/2025, de 25 de marzo (`BOE-A-2025-10270`), con efectos de 1 de
  enero de 2025.
* [Andalucía] Ley 5/2021, de 20 de octubre, de Tributos Cedidos de la Comunidad Autónoma de Andalucía
  (`BOE-A-2021-17915`), arts. 11, 23 y 23 bis; la escala y los mínimos vigentes son los del
  Decreto-ley 7/2022, de 20 de septiembre (`BOJA-b-2022-90287`), con efectos de 1 de enero de 2022.
* [Valencia] Ley 13/1997, de 23 de diciembre, por la que se regula el tramo autonómico del IRPF y
  restantes tributos cedidos (`BOE-A-1998-8202`), arts. 2, 2 bis y 4; el 2 en la redacción de la
  disposición final 1.1 de la Ley 9/2022, de 30 de diciembre (`BOE-A-2023-5483`), vigente desde el 1 de
  enero de 2023 y aplicable a los ejercicios 2023, 2024 y 2025, y el 2 bis en la redacción del art. 3
  del Decreto-ley 14/2022, de 24 de octubre (`BOE-A-2022-90328`).

Formalizado:

* el vocabulario de la capa autonómica: la clase de deducción autonómica (`ClaseDeduccion`) y la
  deducción parametrizada (`DeduccionAutonomica`) con cuantía por unidad, número de unidades,
  porcentaje sobre el gasto y límite;
* la estructura `ParametrosIRPFAutonomico`: comunidad, ejercicio, escala autonómica general
  (una `List TramoEscala`), mínimo del contribuyente, incrementos por edad, mínimos por descendientes
  por orden, incremento por menor de tres años, mínimo por ascendientes con su incremento por edad,
  mínimos por discapacidad del contribuyente y de los familiares con sus dos incrementos por gastos de
  asistencia y deducciones típicas. Los incrementos por edad entran con la regla de edad compartida con
  el gravamen estatal (`Minimos.edadDelIncrementoCon`), porque el art. 46.2.e) de la Ley 22/2009 veda a
  la comunidad regular los conceptos ni las normas de aplicación de los mínimos del art. 61 de la
  LIRPF: solo puede mover las cuantías, y con el límite del 10 por ciento de cada una (art. 46.1.a);
* los mínimos por ascendientes ([LIRPF 59]) y por discapacidad ([LIRPF 60]) del gravamen autonómico
  con las cuantías de cada comunidad (`minimoPorAscendientesAutonomico`,
  `minimoPorDiscapacidadAutonomico`, `ascendientesMayoresDe75`), con el incremento por gastos de
  asistencia del contribuyente y con el que corresponde a cada ascendiente o descendiente que los
  acredita, y su entrada en el mínimo personal y familiar a través de
  `DatosFamiliaresAutonomicos`, cuya instancia vacía deja el mínimo como estaba;
* el límite del 10 por ciento que el art. 46.1.a) de la Ley 22/2009 pone a cada una de las cuantías de
  los mínimos que la comunidad sustituye: `dentroDelLimiteDelDiezPorCiento` compara la cuantía
  autonómica con la estatal y `respetaElLimiteDelDiezPorCiento` lo comprueba en las cinco
  parametrizaciones, con la Comunidad Valenciana exactamente en el tope en todas ellas;
* el mínimo personal y familiar autonómico que resulta de esos parámetros —el del contribuyente, el
  de descendientes, el de ascendientes y los de discapacidad— y la cuota íntegra autonómica en la
  doble operación del art. 74.1.2.º de la LIRPF —escala sobre la base y escala sobre la parte de la
  base que corresponde al mínimo—, con la escala del ahorro del art. 76;
* las cinco parametrizaciones verificadas: Madrid ([Madrid 1], [Madrid 2], [Madrid 2 bis],
  [Madrid 2 ter], [Madrid 2 quáter], [Madrid 4]), Galicia ([Galicia 4], [Galicia 4 bis], [Galicia 5]),
  Cataluña ([Cataluña 611-1], [Cataluña 611-2], [Cataluña 612-1]), Andalucía ([Andalucía 11],
  [Andalucía 23], [Andalucía 23 bis]) y Comunidad Valenciana ([Valencia 2], [Valencia 2 bis],
  [Valencia 4]), con la comunidad y el ejercicio 2025 y con los cuatro mínimos del art. 46.1.a) de la
  Ley 22/2009 allí donde la comunidad los sustituye, gastos de asistencia incluidos;
* la escala valenciana del ejercicio 2025 (art. 2.1 de la Ley 13/1997 en la redacción de la Ley 9/2022)
  y su comparación tramo a tramo con la redacción posterior, la de 2026, que el módulo transcribía antes
  de esta corrección (`MasGravosaQue`, `aplicarEscala_go_masGravosa`): cada tipo de la de 2025 supera
  al de su tramo homólogo de la de 2026 y, desde el segundo, la cuota es mayor en toda base;
* la comprobación de que las cuotas íntegras acumuladas que publica cada tabla son las que resulta de
  aplicar los tipos de los tramos anteriores (`desviacionesDeLaTabla`, `desviacionMaxima`) y la
  comparación entre comunidades autónomas para una misma base (`comparaCuotaGeneral`,
  `comunidadConLaCuotaMenor`), con teoremas comprobados por el kernel.

Interpretación: la comparación entre comunidades aplica a cada una **su propio** mínimo personal y
familiar, no un mínimo común, porque el art. 74.1.2.º de la LIRPF manda minorar la escala autonómica
con el mínimo «que corresponda» al contribuyente en ese gravamen y el art. 46.1.a) de la Ley 22/2009
permite a cada comunidad sustituir los importes estatales.
Caso: base liquidable general de 30.000 € y un descendiente: Cataluña no eleva el mínimo (5.550 € más
2.400 €) y Madrid sí (5.956,65 € más 2.575,85 €), de modo que la cuota catalana es 2.899,75 € y la
madrileña 2.421,67 €; con un mínimo común de 7.950 € para las dos, Cataluña seguiría en 2.899,75 € y
Madrid subiría a 2.471,18 €.
Fuente: LIRPF art. 74.1.2.º (`BOE-A-2006-20764`), Ley 22/2009 art. 46.1.a) (`BOE-A-2009-20375`) y las
normas autonómicas de mínimos citadas en cada instancia.

Simplificaciones:

* Los importes van en céntimos y las operaciones porcentuales truncan, como en
  `LeyEspanola.IRPF.Tipos`; las tablas autonómicas, en cambio, publican la cuota íntegra acumulada
  redondeada al céntimo más próximo, de modo que en Madrid y en Galicia la cuota acumulada publicada
  difiere en un céntimo de la que resulta de la aritmética de los tramos. El modelo transcribe la
  cuota publicada y comprueba que la desviación no pasa de un céntimo (`desviacionMaximaDeLaTabla`).
  Caso: en Madrid, 5.642,41 € al 10,70 % son 603,7378… €, que la tabla acumula como 1.739,53 €
  (603,74 € redondeados) y el truncamiento daría 1.739,52 €; en Cataluña, Andalucía y la Comunidad
  Valenciana la desviación es cero.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo) y las tablas publicadas en [Madrid 1], [Galicia 4], [Cataluña 611-1], [Andalucía 23] y
  [Valencia 2].
* Los requisitos del mínimo por ascendientes y del mínimo por discapacidad —convivencia al menos la
  mitad del período, rentas del ascendiente, prorrateo entre contribuyentes, fallecimiento e
  internamiento en centro especializado, grado acreditado y necesidad de ayuda— no se rehacen aquí: el
  art. 46.2.e) de la Ley 22/2009 los hace comunes a las dos capas y los formaliza
  `LeyEspanola.IRPF.Minimos` con las normas del art. 61 de la LIRPF, de modo que estas funciones reciben
  ya contados los ascendientes y los familiares que generan derecho, cuántos superan la edad del
  incremento, cuántos alcanzan el grado del 65 por ciento y cuántos acreditan los gastos de asistencia.
  Caso: un ascendiente con 9.000 € de rentas no genera mínimo por ascendientes y este módulo no puede
  sumarlo, porque la función recibe el número de los que sí lo generan; y un hijo con el grado del 33
  por ciento y movilidad reducida cuenta en `familiaresConGastosDeAsistencia` aunque no cuente en
  `familiaresConDiscapacidad65`.
  Fuente: LIRPF arts. 59.1, 60.2 y 61 (`BOE-A-2006-20764`), y Ley 22/2009, art. 46.2.e)
  (`BOE-A-2009-20375`).
* Las deducciones autonómicas se reciben como cuantía por unidad (o porcentaje con límite) y no se
  comprueban sus requisitos de renta, patrimonio, edad o empadronamiento, ni el prorrateo entre los
  dos progenitores que las normas ordenan cuando los hijos conviven con ambos.
  Caso: la deducción gallega por nacimiento del art. 5.Dos exige «base imponible total menos los
  mínimos … menor o igual a 22.000 euros» para la cuantía de 360 €; el modelo aplica la cuantía que
  se le pasa en `importePorUnidad` sin comprobar ese umbral.
  Fuente: [Galicia 5] Dos.1 y Tres.3, [Madrid 4] 3, [Cataluña 612-1] 1 y [Andalucía 11] 4.
* La escala del ahorro del gravamen autonómico no es un parámetro: el art. 76 de la LIRPF la fija
  igual a la estatal y el módulo usa `escalaAhorroAutonomica` de `LeyEspanola.IRPF.CuotaYEscalas`.
  Caso: una base liquidable del ahorro de 20.000 € tributa igual en las cinco comunidades; solo cambia
  la parte general.
  Fuente: LIRPF art. 76 (`BOE-A-2006-20764`).

No formalizado:

- Los requisitos no cuantitativos de las deducciones autonómicas (límites de base imponible y de
  patrimonio, umbrales de renta, edad máxima, municipio de residencia, prorrateo entre progenitores)
  no formalizados: cada norma los regula en el mismo artículo de la deducción y el modelo recibe la
  deducción ya parametrizada.
- Las comunidades autónomas de régimen común distintas de las cinco parametrizadas no formalizadas:
  el módulo no afirma nada sobre ellas y `ParametrosIRPFAutonomico` las admite como dato nuevo.
- Las comunidades forales no formalizadas: el IRPF del País Vasco y de Navarra no es un tributo cedido
  con escala autonómica sobre la base estatal, sino un impuesto propio regulado por el Concierto
  Económico (Ley 12/2002, de 23 de mayo) y el Convenio Económico (Ley 28/1990, de 26 de diciembre),
  ya formalizados en `LeyEspanola.FinanciacionCCAA`, de modo que las instancias de este módulo no les
  alcanzan.
- Las reglas de residencia habitual en una comunidad autónoma no formalizadas aquí: el art. 72 de la
  LIRPF y el art. 28 de la Ley 22/2009 las fijan y el módulo recibe ya determinada la comunidad.
-/

namespace LeyEspanola.Territorial.IRPFAutonomico

open LeyEspanola.IRPF
open LeyEspanola.IRPF.CuotaYEscalas
  (BasesLiquidables cuotaEscala escalaAhorroAutonomica minCentimos_cero_derecha
    minimoEnGeneral minimoEnAhorro tiposMarginales)
open LeyEspanola.FinanciacionCCAA (ComunidadAutonoma)

/-! ## Importes con céntimos

`eurosConCentimos` escribe los importes de las tablas autonómicas tal como los publican las normas
(«13.362,22 euros»), sin convertirlos a mano a céntimos. -/

/-- Importe de `e` euros y `c` céntimos, en céntimos de euro. -/
def eurosConCentimos (e c : Nat) : Centimos :=
  e * 100 + c

example : eurosConCentimos 13362 22 = 1336222 := by decide
example : eurosConCentimos 0 65 = 65 := by decide

/-! ## Deducciones autonómicas parametrizadas -/

/-- Clases de deducción autonómica que las cinco normas reguladas cuantifican con una cifra por hijo,
menor acogido o unidad familiar. No es una lista cerrada de las leyes: cada comunidad usa las que su
norma recoge. -/
inductive ClaseDeduccion where
  /-- Deducción por nacimiento, adopción o acogimiento familiar de un hijo ([Madrid 4],
  [Cataluña 612-1], [Galicia 5] Dos, [Andalucía 11], [Valencia 4] 1.a).1)). -/
  | nacimientoOAdopcion
  /-- Deducción por familia numerosa ([Galicia 5] Tres.2). -/
  | familiaNumerosa
  /-- Deducción por viudedad ([Cataluña 612-2]). -/
  | viudedad
  /-- Deducción por alquiler de la vivienda habitual, que las normas cuantifican en porcentaje de lo
  satisfecho con un límite anual. -/
  | alquilerViviendaHabitual
  /-- Deducción por donativos con finalidad ecológica o social. -/
  | donativos
  deriving Repr, DecidableEq

/-- Una deducción autonómica parametrizada: la cuantía por unidad (hijo, menor acogido) y el número de
unidades, el porcentaje sobre el gasto acreditado si la deducción es porcentual y el límite máximo de
la deducción. `limite := none` significa que la norma no fija tope. -/
structure DeduccionAutonomica where
  /-- Clase de deducción, que identifica el precepto autonómico. -/
  clase : ClaseDeduccion
  /-- Cuantía en céntimos por unidad (por hijo, por menor acogido). -/
  importePorUnidad : Centimos := 0
  /-- Número de unidades a las que se aplica la cuantía. -/
  unidades : Nat := 1
  /-- Porcentaje sobre el gasto acreditado, en puntos básicos, si la deducción es porcentual. -/
  porcentajePB : PuntosBasicos := 0
  /-- Tope máximo de la deducción, en céntimos; `none` si la norma no lo fija. -/
  limite : Option Centimos := none
  deriving Repr, DecidableEq

/-- El mínimo de dos importes nunca supera el segundo. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

/-- Importe de la deducción por su parte fija: la cuantía por unidad multiplicada por las unidades,
sin rebasar el límite. -/
def DeduccionAutonomica.importe (d : DeduccionAutonomica) : Centimos :=
  match d.limite with
  | none => d.importePorUnidad * d.unidades
  | some l => minCentimos (d.importePorUnidad * d.unidades) l

/-- Importe de la deducción cuando la norma la cuantifica además en un porcentaje del gasto acreditado
(el alquiler de la vivienda habitual): la parte fija más el porcentaje sobre el gasto, sin rebasar el
límite. -/
def DeduccionAutonomica.importeSobreGasto (d : DeduccionAutonomica) (gasto : Centimos) : Centimos :=
  match d.limite with
  | none => d.importePorUnidad * d.unidades + aplicarPB gasto d.porcentajePB
  | some l => minCentimos (d.importePorUnidad * d.unidades + aplicarPB gasto d.porcentajePB) l

/-- La deducción porcentual nunca supera el límite que fija la norma. -/
theorem DeduccionAutonomica.importeSobreGasto_le_limite (d : DeduccionAutonomica)
    (gasto : Centimos) (l : Centimos) (h : d.limite = some l) :
    d.importeSobreGasto gasto ≤ l := by
  simp only [DeduccionAutonomica.importeSobreGasto, h]
  exact minCentimos_le_derecha _ l

example :
    ({ clase := .nacimientoOAdopcion
       importePorUnidad := eurosConCentimos 721 70 } : DeduccionAutonomica).importe =
      eurosConCentimos 721 70 := by decide
example :
    ({ clase := .nacimientoOAdopcion
       importePorUnidad := eurosConCentimos 721 70
       unidades := 2 } : DeduccionAutonomica).importe = eurosConCentimos 1443 40 := by decide
example :
    ({ clase := .nacimientoOAdopcion
       importePorUnidad := euros 300 } : DeduccionAutonomica).importeSobreGasto (euros 11000) =
        euros 300 := by decide
example :
    ({ clase := .alquilerViviendaHabitual
       porcentajePB := 3000
       limite := some (euros 300) } : DeduccionAutonomica).importeSobreGasto (euros 10000) =
        euros 300 := by decide

/-! ## Parámetros autonómicos del IRPF -/

/-- Capa paramétrica del gravamen autonómico del IRPF para una comunidad autónoma y un ejercicio: la
escala autonómica general del art. 74.1.1.º de la LIRPF, los cuatro mínimos de los arts. 57 a 60 de la
LIRPF con los que el art. 46.1.a) de la Ley 22/2009 permite sustituir los estatales —con el límite del
10 por ciento de cada cuantía que fija ese mismo precepto— y las deducciones típicas de la comunidad. Todos los importes de mínimos tienen cero por defecto, de modo que una
parametrización solo escribe los que su norma fija o, cuando la comunidad no sustituye los estatales,
los transcribe; la capa no inventa cuantías. -/
structure ParametrosIRPFAutonomico where
  /-- Comunidad autónoma cuyos parámetros se recogen. -/
  comunidad : ComunidadAutonoma
  /-- Ejercicio a que se refieren los parámetros (período impositivo). -/
  ejercicio : Nat
  /-- Escala autonómica aplicable a la base liquidable general (art. 74.1.1.º LIRPF), de menor a mayor
  base de arranque, con el último tramo «en adelante». -/
  escalaGeneral : List TramoEscala
  /-- Mínimo del contribuyente con carácter general, en sustitución del art. 57.1 de la LIRPF. -/
  minimoContribuyente : Centimos := 0
  /-- Incremento del mínimo del contribuyente por edad superior a 65 años (art. 57.2 LIRPF). -/
  incrementoMayorDe65 : Centimos := 0
  /-- Incremento adicional del mínimo del contribuyente por edad superior a 75 años (art. 57.2). -/
  incrementoMayorDe75 : Centimos := 0
  /-- Mínimos por descendientes por orden —primero, segundo, tercero y cuarto y siguientes—, en
  sustitución de los del art. 58.1 de la LIRPF. -/
  minimoPorDescendientesPorOrden : List Centimos := []
  /-- Aumento del mínimo por descendiente menor de tres años (art. 58.2 LIRPF). -/
  incrementoMenorDeTres : Centimos := 0
  /-- Mínimo por ascendientes con carácter general, en sustitución del del art. 59.1 de la LIRPF; el
  concepto y los requisitos de quién genera derecho no son de la comunidad (art. 46.2.e de la Ley
  22/2009). -/
  minimoPorAscendientes : Centimos := 0
  /-- Incremento del mínimo por ascendientes por edad superior a 75 años (art. 59.2 LIRPF), en la
  cuantía que fija la comunidad. -/
  incrementoAscendienteMayorDe75 : Centimos := 0
  /-- Mínimo por discapacidad del contribuyente que no alcanza el grado igual o superior al 65 por
  ciento, en sustitución del del art. 60.1 de la LIRPF. -/
  minimoDiscapacidadContribuyente : Centimos := 0
  /-- Mínimo por discapacidad del contribuyente con grado igual o superior al 65 por ciento
  (art. 60.1 LIRPF). -/
  minimoDiscapacidadContribuyente65 : Centimos := 0
  /-- Incremento del mínimo por discapacidad del contribuyente en concepto de gastos de asistencia
  (art. 60.1, párrafo segundo, LIRPF). -/
  incrementoGastosDeAsistencia : Centimos := 0
  /-- Incremento del mínimo por discapacidad de cada ascendiente o descendiente en concepto de gastos de
  asistencia (art. 60.2, párrafo segundo, LIRPF). -/
  incrementoGastosDeAsistenciaFamiliar : Centimos := 0
  /-- Mínimo por discapacidad de cada ascendiente o descendiente que no alcanza el grado igual o
  superior al 65 por ciento (art. 60.2 LIRPF). -/
  minimoDiscapacidadFamiliar : Centimos := 0
  /-- Mínimo por discapacidad de cada ascendiente o descendiente con grado igual o superior al 65 por
  ciento (art. 60.2 LIRPF). -/
  minimoDiscapacidadFamiliar65 : Centimos := 0
  /-- Deducciones autonómicas típicas de la comunidad, parametrizadas. -/
  deducciones : List DeduccionAutonomica := []
  deriving Repr, DecidableEq

/-- Mínimo autonómico por el descendiente que ocupa el orden `orden` (1 para el primero): se toma la
cuantía de ese orden y, a partir del cuarto, la del cuarto y siguientes, que es la última de la lista. -/
def ParametrosIRPFAutonomico.minimoDescendienteDeOrden (p : ParametrosIRPFAutonomico)
    (orden : Nat) : Centimos :=
  match orden with
  | 0 => 0
  | n + 1 => p.minimoPorDescendientesPorOrden.getD
      (min n (p.minimoPorDescendientesPorOrden.length - 1)) 0

/-- Suma de los mínimos de los `n` primeros descendientes por orden. -/
def ParametrosIRPFAutonomico.sumaPorOrden (p : ParametrosIRPFAutonomico) : Nat → Centimos
  | 0 => 0
  | n + 1 => p.sumaPorOrden n + p.minimoDescendienteDeOrden (n + 1)

/-- Mínimo por descendientes autonómico para `descendientes` descendientes, de los que `menoresDeTres`
son menores de tres años. -/
def ParametrosIRPFAutonomico.minimoPorDescendientesAutonomico (p : ParametrosIRPFAutonomico)
    (descendientes menoresDeTres : Nat) : Centimos :=
  p.sumaPorOrden descendientes + p.incrementoMenorDeTres * menoresDeTres

/-! ## Mínimos por ascendientes y por discapacidad (arts. 59 y 60 LIRPF)

Los arts. 46.1.a) y 46.2.e) de la Ley 22/2009 dejan a la comunidad mover las cuantías de los cuatro
mínimos —contribuyente, descendientes, ascendientes y discapacidad—, pero no los conceptos, las
situaciones personales y familiares ni las normas de aplicación del art. 61 de la LIRPF. Las dos
funciones siguientes parametrizan las cuantías de los arts. 59 y 60 y reciben ya contados los sujetos
que generan derecho. -/

/-- [LIRPF 59.2] [LIRPF 61] [Ley22/2009 46.2.e)] Número de ascendientes a los que la comunidad suma el
incremento por edad: los que superan la edad del art. 59.2 de la LIRPF, contada con la misma regla que
el gravamen estatal. El umbral no es una constante de este módulo: sale de
`Minimos.edadDelIncrementoCon`, y con la lectura literal que `Minimos.importePorAscendiente` aplica al
art. 59.2 —el ascendiente de 75 años justos no suma el incremento y el de 76 sí—, porque el art. 46.2.e)
de la Ley 22/2009 veda a la comunidad cambiar las normas de aplicación de los mínimos.

Interpretación: se hereda la frontera del gravamen estatal en vez de fijar una propia, porque la
comunidad no puede desplazarla; el criterio de la edad cumplida que la AEAT aplica al art. 57.2
(`Minimos.Criterios.incrementoDesdeEdadCumplida`) no se extiende al art. 59.2, como tampoco lo extiende
`LeyEspanola.IRPF.Minimos`.
Caso: un ascendiente de 75 años justos no suma el incremento ni en Madrid ni en el mínimo estatal; uno
de 76 suma 1.502,58 € en Madrid y 1.400 € en el estatal.
Fuente: LIRPF arts. 59.2 y 61 norma 3.ª (`BOE-A-2006-20764`); Ley 22/2009, art. 46.2.e)
(`BOE-A-2009-20375`); [Madrid 2 ter] b) y [Galicia 4 bis] 3.b). -/
def ascendientesMayoresDe75 (edades : List Nat) : Nat :=
  (edades.filter (fun edad => Minimos.edadDelIncrementoCon false 75 ≤ edad)).length

example : ascendientesMayoresDe75 [] = 0 := by decide
example : ascendientesMayoresDe75 [80] = 1 := by decide
example : ascendientesMayoresDe75 [80, 70] = 1 := by decide
example : ascendientesMayoresDe75 [75] = 0 := by decide
example : ascendientesMayoresDe75 [76] = 1 := by decide

/-- [LIRPF 59.1] [LIRPF 59.2] [Ley22/2009 46.1.a)] [Ley22/2009 46.2.e)] Mínimo por ascendientes
autonómico: la cuantía que la comunidad fija por cada ascendiente que genera derecho más el incremento
por cada uno de los que superan la edad del art. 59.2, contados con `ascendientesMayoresDe75`.

La comunidad mueve la cuantía, no el concepto: qué ascendiente genera derecho —mayor de 65 años o con
discapacidad cualquiera que sea su edad, convivencia al menos la mitad del período y rentas anuales no
superiores a 8.000 €— y cómo se cuenta lo fijan los arts. 59 y 61 de la LIRPF y lo formaliza
`LeyEspanola.IRPF.Minimos`, de modo que la función recibe ya el número de ascendientes y el de los que
superan la edad.
Caso: un contribuyente madrileño con su madre de 80 años a cargo suma 1.234,26 € más 1.502,58 €, y con
una de 70 años solo los 1.234,26 €.
Fuente: LIRPF arts. 59.1, 59.2 y 61 (`BOE-A-2006-20764`); Ley 22/2009, arts. 46.1.a) y 46.2.e)
(`BOE-A-2009-20375`); [Madrid 2 ter] y [Galicia 4 bis] 3. -/
def ParametrosIRPFAutonomico.minimoPorAscendientesAutonomico (p : ParametrosIRPFAutonomico)
    (ascendientes mayoresDe75 : Nat) : Centimos :=
  ascendientes * p.minimoPorAscendientes + mayoresDe75 * p.incrementoAscendienteMayorDe75

/-- [LIRPF 60.1] [LIRPF 60.2] [LIRPF 60.3] [Ley22/2009 46.1.a)] [Ley22/2009 46.2.e)] Mínimo por
discapacidad autonómico: el del contribuyente —con la cuantía del grado igual o superior al 65 por
ciento si lo acredita— más el incremento por gastos de asistencia, más el de cada ascendiente o
descendiente con discapacidad, también con la cuantía del 65 por ciento para los que lo acreditan y con
su incremento por gastos de asistencia por cada uno de los que lo acreditan.

Los hechos que dan derecho son los del art. 60.3 y las cuantías se eligen con las mismas pruebas que
el gravamen estatal (`Minimos.Discapacidad.esPersonaConDiscapacidad`, `alcanzaElSesentaYCinco` y
`gastosDeAsistencia`), porque el art. 46.2.e) de la Ley 22/2009 no deja a la comunidad redefinir quién
es persona con discapacidad ni cuándo proceden los gastos de asistencia: solo mover las cuantías.

Interpretación: el número de familiares se parte en dos —los que acreditan el grado del 65 por ciento y
el resto—, de modo que cada uno aporta la cuantía que le corresponde; la cuenta del resto usa la
diferencia, que en `Nat` se queda en cero si el número de los del 65 supera al total. Los gastos de
asistencia se cuentan aparte del grado, porque el párrafo segundo de los apartados 1 y 2 del art. 60 los
reconoce también a quien solo acredita ayuda de terceras personas o movilidad reducida.
Caso: en Galicia dos hijos con discapacidad —uno con el grado del 70 por ciento y otro con el del 40—
suman 9.387 € más 3.129 €; con solo el total, sin saber cuántos alcanzan el 65 por ciento, no se podría
repartir. Y en Madrid un hijo con el grado del 33 por ciento y movilidad reducida aporta 3.219,81 € más
los 3.219,81 € de gastos de asistencia.
Fuente: LIRPF arts. 60.1, 60.2 y 60.3 (`BOE-A-2006-20764`); Ley 22/2009, arts. 46.1.a) y 46.2.e)
(`BOE-A-2009-20375`); [Galicia 4 bis] 4, [Madrid 2 quáter] letras c) y d), [Andalucía 23 bis] 4 y
[Valencia 2 bis] 4. -/
def ParametrosIRPFAutonomico.minimoPorDiscapacidadAutonomico (p : ParametrosIRPFAutonomico)
    (contribuyente : Minimos.Discapacidad)
    (familiaresConDiscapacidad familiaresConDiscapacidad65 : Nat)
    (familiaresConGastosDeAsistencia : Nat := 0) : Centimos :=
  (if contribuyente.esPersonaConDiscapacidad then
      (if contribuyente.alcanzaElSesentaYCinco then p.minimoDiscapacidadContribuyente65
        else p.minimoDiscapacidadContribuyente) +
        (if contribuyente.gastosDeAsistencia then p.incrementoGastosDeAsistencia else 0)
    else 0) +
    familiaresConDiscapacidad65 * p.minimoDiscapacidadFamiliar65 +
    (familiaresConDiscapacidad - familiaresConDiscapacidad65) * p.minimoDiscapacidadFamiliar +
    familiaresConGastosDeAsistencia * p.incrementoGastosDeAsistenciaFamiliar

/-- Datos familiares que entran en el mínimo personal y familiar autonómico además del número de
descendientes y de los menores de tres años. La instancia vacía no añade nada: sin ascendientes ni
discapacidad el mínimo sigue siendo el del contribuyente más el de descendientes, como antes de
parametrizar los arts. 59 y 60 de la LIRPF. -/
structure DatosFamiliaresAutonomicos where
  /-- Ascendientes a cargo que generan derecho al mínimo por ascendientes (art. 59.1 LIRPF). -/
  ascendientes : Nat := 0
  /-- De ellos, los que superan la edad del incremento del art. 59.2, contados como en
  `ascendientesMayoresDe75`. -/
  ascendientesMayoresDe75 : Nat := 0
  /-- Discapacidad acreditada del contribuyente (arts. 60.1 y 60.3 LIRPF). -/
  discapacidadDelContribuyente : Minimos.Discapacidad := {}
  /-- Ascendientes o descendientes con discapacidad que generan derecho al mínimo del art. 60.2. -/
  familiaresConDiscapacidad : Nat := 0
  /-- De ellos, los que acreditan un grado igual o superior al 65 por ciento (art. 60.2). -/
  familiaresConDiscapacidad65 : Nat := 0
  /-- De ellos, los que acreditan necesitar ayuda de terceras personas, movilidad reducida o el grado
  igual o superior al 65 por ciento y generan el incremento por gastos de asistencia del art. 60.2,
  párrafo segundo. -/
  familiaresConGastosDeAsistencia : Nat := 0
  deriving Repr, DecidableEq

/-- [LIRPF 56.3] [LIRPF 74.1.2.º] [Ley22/2009 46.1.a)] Mínimo personal y familiar del gravamen
autonómico: el del contribuyente más el de descendientes, el de ascendientes y los de discapacidad, con
el que el art. 74.1.2.º de la LIRPF minora la escala aplicada a la base. Los datos familiares distintos
de los descendientes entran por `datos`, cuya instancia vacía deja el mínimo como estaba.

Interpretación: el mínimo se compone con las cuantías autonómicas de los cuatro mínimos que el
art. 46.1.a) de la Ley 22/2009 deja mover a la comunidad y con los conceptos y las normas del art. 61 de
la LIRPF, que no puede mover (art. 46.2.e); el ajuste autonómico del art. 56.3 que ya formaliza
`LeyEspanola.IRPF.Minimos` no se suma aquí porque este módulo sustituye los importes, no los añade.
Caso: un contribuyente madrileño con su madre de 80 años a cargo tiene un mínimo de 5.956,65 € más
2.736,84 €, y no los 5.956,65 € que daba el modelo antes de parametrizar el art. 2 ter.
Fuente: LIRPF arts. 56.3 y 74.1.2.º (`BOE-A-2006-20764`); Ley 22/2009, arts. 46.1.a) y 46.2.e)
(`BOE-A-2009-20375`); [Madrid 2 ter] y [Galicia 4 bis] 3. -/
def ParametrosIRPFAutonomico.minimoPersonalYFamiliarAutonomico (p : ParametrosIRPFAutonomico)
    (descendientes menoresDeTres : Nat) (datos : DatosFamiliaresAutonomicos := {}) : Centimos :=
  p.minimoContribuyente + p.minimoPorDescendientesAutonomico descendientes menoresDeTres
    + p.minimoPorAscendientesAutonomico datos.ascendientes datos.ascendientesMayoresDe75
    + p.minimoPorDiscapacidadAutonomico datos.discapacidadDelContribuyente
        datos.familiaresConDiscapacidad datos.familiaresConDiscapacidad65
        datos.familiaresConGastosDeAsistencia

/-- [LIRPF 59.2] El umbral del incremento por ascendiente es el del gravamen estatal: 76 años. -/
theorem elUmbralDelAscendienteEsElDelGravamenEstatal :
    Minimos.edadDelIncrementoCon false 75 = 76 := by decide

/-- [LIRPF 59.2] [LIRPF 61] La frontera de los 75 años del ascendiente es la misma en las dos capas: el
ascendiente de 75 años justos no suma el incremento ni en el gravamen autonómico ni en el estatal, y el
de 76 lo suma en los dos. -/
theorem elAscendienteDeSetentaYCincoNoSuma :
    ascendientesMayoresDe75 [75] = 0 ∧ ascendientesMayoresDe75 [76] = 1
      ∧ Minimos.importePorAscendiente { edad := 75 } = Minimos.importeGeneralArt59
      ∧ Minimos.importePorAscendiente { edad := 76 } =
          Minimos.importeGeneralArt59 + Minimos.incrementoMayorDe75Art592 := by decide

/-- [LIRPF 56.3] Sin cargas familiares el mínimo personal y familiar autonómico es el del contribuyente,
sea cual sea la comunidad: las cuantías por ascendientes y por discapacidad solo suman si hay
ascendientes o discapacidad que las generen. -/
theorem sinCargasElMinimoEsElDelContribuyente (p : ParametrosIRPFAutonomico) :
    p.minimoPersonalYFamiliarAutonomico 0 0 = p.minimoContribuyente := by
  have hsinDiscapacidad : ({} : Minimos.Discapacidad).esPersonaConDiscapacidad = false := by decide
  simp [ParametrosIRPFAutonomico.minimoPersonalYFamiliarAutonomico,
    ParametrosIRPFAutonomico.minimoPorDescendientesAutonomico,
    ParametrosIRPFAutonomico.sumaPorOrden,
    ParametrosIRPFAutonomico.minimoPorAscendientesAutonomico,
    ParametrosIRPFAutonomico.minimoPorDiscapacidadAutonomico, hsinDiscapacidad]

/-- [LIRPF 59.1] Un ascendiente más nunca rebaja el mínimo por ascendientes autonómico. -/
theorem elMinimoPorAscendientesNoDisminuye (p : ParametrosIRPFAutonomico) (m n n' : Nat)
    (h : n ≤ n') :
    p.minimoPorAscendientesAutonomico n m ≤ p.minimoPorAscendientesAutonomico n' m := by
  unfold ParametrosIRPFAutonomico.minimoPorAscendientesAutonomico
  exact Nat.add_le_add_right (Nat.mul_le_mul_right p.minimoPorAscendientes h)
    (m * p.incrementoAscendienteMayorDe75)

/-- [LIRPF 60.1] [LIRPF 60.2] Un familiar con discapacidad más nunca rebaja el mínimo por discapacidad
autonómico, porque las dos cuantías —la del grado del 65 por ciento y la del resto— se suman. -/
theorem elMinimoPorDiscapacidadCreceConLosFamiliares (p : ParametrosIRPFAutonomico)
    (d : Minimos.Discapacidad) (f f65 : Nat) :
    p.minimoPorDiscapacidadAutonomico d f f65 ≤
      p.minimoPorDiscapacidadAutonomico d (f + 1) f65 := by
  unfold ParametrosIRPFAutonomico.minimoPorDiscapacidadAutonomico
  simp only [Nat.zero_mul, Nat.add_zero]
  exact Nat.add_le_add_left
    (Nat.mul_le_mul_right p.minimoDiscapacidadFamiliar
      (Nat.sub_le_sub_right (Nat.le_succ f) f65)) _

/-- Mínimo del contribuyente autonómico de una persona de `edad` años —los cumplidos en la fecha de
devengo, art. 61 norma 3.ª de la LIRPF— con los incrementos del art. 57.2 en las cuantías que fija la
comunidad autónoma y con la misma regla de edad que el gravamen estatal, `Minimos.incrementoPorEdadCon`.

[Ley22/2009 46.1.a)] [Ley22/2009 46.2.e)] [LIRPF 57.2] La comunidad solo puede mover las cuantías del
mínimo (art. 46.1.a): no puede regular «los conceptos ni las situaciones personales y familiares
comprendidos en cada uno de los mínimos … ni las normas para su aplicación previstas en el artículo 61»
(art. 46.2.e). Por eso la edad con que entran los incrementos no es un parámetro autonómico: es la regla
de `Minimos`, que este módulo reutiliza en vez de repetirla.

Interpretación: se adopta la lectura de la AEAT —65 y 75 años cumplidos a 31 de diciembre—, que es el
criterio por defecto de `Minimos.Criterios.incrementoDesdeEdadCumplida`; con `false` el modelo reproduce
la literalidad del precepto y los incrementos entran a los 66 y a los 76.
Caso: quien nace el 31 de diciembre de 1960 tiene 65 años al devengo de 2025 y en Madrid suma 1.234,26
euros al mínimo del contribuyente; quien nace el 1 de enero de 1961 tiene 64 y no suma nada.
Fuente: LIRPF arts. 57.2 y 61 norma 3.ª, texto consolidado (BOE-A-2006-20764), consultado en la API de
legislación consolidada del BOE
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2006-20764/texto/bloque/a57 y
…/texto/bloque/a61); Ley 22/2009, art. 46.1.a) y 46.2.e), en la misma API
(https://www.boe.es/datosabiertos/api/legislacion-consolidada/id/BOE-A-2009-20375/texto/bloque/a46);
Manual práctico de Renta 2025 de la AEAT, «Mínimo del contribuyente»
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-contribuyente.html). -/
def ParametrosIRPFAutonomico.minimoDelContribuyenteDeEdad (p : ParametrosIRPFAutonomico)
    (edad : Nat) (c : Minimos.Criterios := {}) : Centimos :=
  p.minimoContribuyente +
    Minimos.incrementoPorEdadCon p.incrementoMayorDe65 p.incrementoMayorDe75
      c.incrementoDesdeEdadCumplida edad

/-! ## Escalas autonómicas generales (art. 74.1.1.º LIRPF) -/

/-- [Madrid 1] Escala autonómica de la Comunidad de Madrid aplicable a la base liquidable general
(art. 1 del texto refundido, en la redacción de la Ley 13/2023, de 15 de diciembre, aplicable desde el
1 de enero de 2023): cinco tramos del 8,50 % al 20,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 13.362,22 | 8,50 |
| 13.362,22 | 1.135,79 | 5.642,41 | 10,70 |
| 19.004,63 | 1.739,53 | 16.421,05 | 12,80 |
| 35.425,68 | 3.841,42 | 21.894,72 | 17,40 |
| 57.320,40 | 7.651,10 | En adelante | 20,50 | -/
def escalaAutonomicaMadrid : List TramoEscala :=
  [ ⟨euros 0, euros 0, 850⟩
  , ⟨eurosConCentimos 13362 22, eurosConCentimos 1135 79, 1070⟩
  , ⟨eurosConCentimos 19004 63, eurosConCentimos 1739 53, 1280⟩
  , ⟨eurosConCentimos 35425 68, eurosConCentimos 3841 42, 1740⟩
  , ⟨eurosConCentimos 57320 40, eurosConCentimos 7651 10, 2050⟩
  ]

/-- [Galicia 4] Escala autonómica de Galicia aplicable a la base liquidable general (art. 4 del texto
refundido de 2011, en la redacción vigente para 2025): cinco tramos del 9 % al 22,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.985,35 | 9,00 |
| 12.985,35 | 1.168,68 | 8.083,25 | 11,65 |
| 21.068,60 | 2.110,38 | 14.131,40 | 14,90 |
| 35.200,00 | 4.215,96 | 24.800,00 | 18,40 |
| 60.000,00 | 8.779,16 | En adelante | 22,50 | -/
def escalaAutonomicaGalicia : List TramoEscala :=
  [ ⟨euros 0, euros 0, 900⟩
  , ⟨eurosConCentimos 12985 35, eurosConCentimos 1168 68, 1165⟩
  , ⟨eurosConCentimos 21068 60, eurosConCentimos 2110 38, 1490⟩
  , ⟨eurosConCentimos 35200 00, eurosConCentimos 4215 96, 1840⟩
  , ⟨eurosConCentimos 60000 00, eurosConCentimos 8779 16, 2250⟩
  ]

/-- [Cataluña 611-1] Escala autonómica de Cataluña aplicable a la base liquidable general (art. 611-1
del libro sexto del Código tributario, en la redacción del Decreto-ley 5/2025, con efectos de 1 de
enero de 2025): ocho tramos del 9,50 % al 25,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.500,00 | 9,50 |
| 12.500,00 | 1.187,50 | 9.500,00 | 12,50 |
| 22.000,00 | 2.375,00 | 11.000,00 | 16,00 |
| 33.000,00 | 4.135,00 | 20.000,00 | 19,00 |
| 53.000,00 | 7.935,00 | 37.000,00 | 21,50 |
| 90.000,00 | 15.890,00 | 30.000,00 | 23,50 |
| 120.000,00 | 22.940,00 | 55.000,00 | 24,50 |
| 175.000,00 | 36.415,00 | En adelante | 25,50 | -/
def escalaAutonomicaCataluna : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨euros 12500, eurosConCentimos 1187 50, 1250⟩
  , ⟨euros 22000, eurosConCentimos 2375 00, 1600⟩
  , ⟨euros 33000, eurosConCentimos 4135 00, 1900⟩
  , ⟨euros 53000, eurosConCentimos 7935 00, 2150⟩
  , ⟨euros 90000, eurosConCentimos 15890 00, 2350⟩
  , ⟨euros 120000, eurosConCentimos 22940 00, 2450⟩
  , ⟨euros 175000, eurosConCentimos 36415 00, 2550⟩
  ]

/-- [Andalucía 23] Escala autonómica de Andalucía aplicable a la base liquidable general (art. 23 de
la Ley 5/2021, en la redacción del Decreto-ley 7/2022, con efectos de 1 de enero de 2022): cinco tramos
del 9,50 % al 22,50 %.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 13.000,00 | 9,50 |
| 13.000,00 | 1.235,00 | 8.100,00 | 12,00 |
| 21.100,00 | 2.207,00 | 14.100,00 | 15,00 |
| 35.200,00 | 4.322,00 | 24.800,00 | 18,50 |
| 60.000,00 | 8.910,00 | En adelante | 22,50 | -/
def escalaAutonomicaAndalucia : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨eurosConCentimos 13000 00, eurosConCentimos 1235 00, 1200⟩
  , ⟨eurosConCentimos 21100 00, eurosConCentimos 2207 00, 1500⟩
  , ⟨eurosConCentimos 35200 00, eurosConCentimos 4322 00, 1850⟩
  , ⟨eurosConCentimos 60000 00, eurosConCentimos 8910 00, 2250⟩
  ]

/-- [Valencia 2] Escala autonómica de la Comunidad Valenciana aplicable a la base liquidable general en
el ejercicio 2025 (art. 2.1 de la Ley 13/1997, en la redacción de la disposición final 1.1 de la Ley
9/2022, de 30 de diciembre, vigente desde el 1 de enero de 2023): once tramos del 9,00 % al 29,50 %, que
es la escala autonómica con el tipo marginal máximo más alto de las cinco.

El apartado 2 del artículo ordena minorar la cuota que resulta de la escala en la que resulta de aplicar
la misma escala a la parte de la base liquidable general que corresponde al mínimo personal y familiar:
es la doble operación del art. 74.1.2.º de la LIRPF que aplica `cuotaIntegraGeneralAutonomicaCCAA`.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0 | 0 | 12.000 | 9,00 |
| 12.000 | 1.080,00 | 10.000 | 12,00 |
| 22.000 | 2.280,00 | 10.000 | 15,00 |
| 32.000 | 3.780,00 | 10.000 | 17,50 |
| 42.000 | 5.530,00 | 10.000 | 20,00 |
| 52.000 | 7.530,00 | 10.000 | 22,50 |
| 62.000 | 9.780,00 | 10.000 | 25,00 |
| 72.000 | 12.280,00 | 28.000 | 26,50 |
| 100.000 | 19.700,00 | 50.000 | 27,50 |
| 150.000 | 33.450,00 | 50.000 | 28,50 |
| 200.000 | 47.700,00 | En adelante | 29,50 | -/
def escalaAutonomicaValencia : List TramoEscala :=
  [ ⟨euros 0, euros 0, 900⟩
  , ⟨euros 12000, euros 1080, 1200⟩
  , ⟨euros 22000, euros 2280, 1500⟩
  , ⟨euros 32000, euros 3780, 1750⟩
  , ⟨euros 42000, euros 5530, 2000⟩
  , ⟨euros 52000, euros 7530, 2250⟩
  , ⟨euros 62000, euros 9780, 2500⟩
  , ⟨euros 72000, euros 12280, 2650⟩
  , ⟨euros 100000, euros 19700, 2750⟩
  , ⟨euros 150000, euros 33450, 2850⟩
  , ⟨euros 200000, euros 47700, 2950⟩
  ]

/-! ## Parametrizaciones verificadas (ejercicio 2025) -/

/-- [Madrid 1], [Madrid 2], [Madrid 2 bis], [Madrid 2 ter], [Madrid 2 quáter], [Madrid 4] Parámetros de
la Comunidad de Madrid para 2025, con el texto refundido madrileño en la redacción de la Ley 13/2023, de
15 de diciembre: escala del 8,50 % al 20,50 %, mínimo del contribuyente de 5.956,65 € (1.234,26 € más a
partir de 65 años y otros 1.502,58 € a partir de 75), mínimos por descendientes de 2.575,85 €,
2.897,83 €, 4.400 € y 4.950 €, con 3.005,16 € más por menor de tres años, mínimo por ascendientes de
1.234,26 € más 1.502,58 € si el ascendiente es mayor de 75 años, mínimo por discapacidad de 3.219,81 €
—9.659,44 € con grado igual o superior al 65 por ciento— más 3.219,81 € en concepto de gastos de
asistencia, también para cada ascendiente o descendiente que los acredite, y deducción por nacimiento o
adopción de 721,70 € por hijo durante el período impositivo y los dos siguientes.

[LIRPF 59] [LIRPF 60] [Ley22/2009 46.1.a)] El art. 2 ter sustituye la cuantía del mínimo por
ascendientes del art. 59 de la LIRPF y el art. 2 quáter las del art. 60, contribuyente y familiares; son
las mismas cuantías para el contribuyente y para sus ascendientes y descendientes. La comunidad mueve
los importes, no los conceptos ni las normas del art. 61 (art. 46.2.e) de la Ley 22/2009), de modo que
las edades, el grado y los requisitos siguen siendo los del gravamen estatal. -/
def parametrosMadrid : ParametrosIRPFAutonomico :=
  { comunidad := .madrid
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaMadrid
    minimoContribuyente := eurosConCentimos 5956 65
    incrementoMayorDe65 := eurosConCentimos 1234 26
    incrementoMayorDe75 := eurosConCentimos 1502 58
    minimoPorDescendientesPorOrden :=
      [ eurosConCentimos 2575 85, eurosConCentimos 2897 83, euros 4400, euros 4950 ]
    incrementoMenorDeTres := eurosConCentimos 3005 16
    minimoPorAscendientes := eurosConCentimos 1234 26
    incrementoAscendienteMayorDe75 := eurosConCentimos 1502 58
    minimoDiscapacidadContribuyente := eurosConCentimos 3219 81
    minimoDiscapacidadContribuyente65 := eurosConCentimos 9659 44
    incrementoGastosDeAsistencia := eurosConCentimos 3219 81
    incrementoGastosDeAsistenciaFamiliar := eurosConCentimos 3219 81
    minimoDiscapacidadFamiliar := eurosConCentimos 3219 81
    minimoDiscapacidadFamiliar65 := eurosConCentimos 9659 44
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := eurosConCentimos 721 70 } ] }

/-- [Galicia 4], [Galicia 4 bis], [Galicia 5] Parámetros de Galicia para 2025: escala del 9 % al
22,50 %, mínimo del contribuyente de 5.789 € (1.199 € más a partir de 65 años y otros 1.460 € a partir
de 75), mínimos por descendientes de 2.503 €, 2.816 €, 4.172 € y 4.694 €, con 2.920 € más por menor de
tres años, mínimo por ascendientes de 1.199 € más 1.460 € si el ascendiente es mayor de 75 años, mínimo
por discapacidad de 3.129 € —9.387 € con grado igual o superior al 65 por ciento— más 3.129 € en
concepto de gastos de asistencia, también para cada ascendiente o descendiente que los acredite, y
deducción por nacimiento o adopción de 300 € (360 € si la base imponible menos los mínimos no pasa de
22.000 €, 1.200 € por el segundo hijo y 2.400 € por el tercero y siguientes) más la deducción de 250 €
por dos descendientes o por familia numerosa de hasta dos hijos.

[LIRPF 59] [LIRPF 60] [Ley22/2009 46.1.a)] Los apartados 3 y 4 del art. 4 bis fijan las cuantías de los
mínimos por ascendientes y por discapacidad en sustitución de las de los arts. 59 y 60 de la LIRPF, con
las mismas cuantías para el contribuyente y para los familiares con discapacidad. -/
def parametrosGalicia : ParametrosIRPFAutonomico :=
  { comunidad := .galicia
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaGalicia
    minimoContribuyente := euros 5789
    incrementoMayorDe65 := euros 1199
    incrementoMayorDe75 := euros 1460
    minimoPorDescendientesPorOrden := [euros 2503, euros 2816, euros 4172, euros 4694]
    incrementoMenorDeTres := euros 2920
    minimoPorAscendientes := euros 1199
    incrementoAscendienteMayorDe75 := euros 1460
    minimoDiscapacidadContribuyente := euros 3129
    minimoDiscapacidadContribuyente65 := euros 9387
    incrementoGastosDeAsistencia := euros 3129
    incrementoGastosDeAsistenciaFamiliar := euros 3129
    minimoDiscapacidadFamiliar := euros 3129
    minimoDiscapacidadFamiliar65 := euros 9387
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 300 }
      , { clase := .familiaNumerosa, importePorUnidad := euros 250 } ] }

/-- [Cataluña 611-1], [Cataluña 611-2], [Cataluña 612-1], [Cataluña 612-2] Parámetros de Cataluña para
2025: escala del 9,50 % al 25,50 %, mínimo del contribuyente de 5.550 € —el art. 611-2 no lo eleva—,
mínimos por descendientes del art. 58 de la LIRPF sin especialidad, deducción por nacimiento o adopción
de 300 € en declaración conjunta o de familia monoparental y 150 € por progenitor en individual, y
deducción por viudedad de 150 €.

[LIRPF 59] [LIRPF 60] [Ley22/2009 46.1.a)] El libro sexto solo fija la escala (art. 611-1) y el mínimo
del contribuyente (art. 611-2): no sustituye los mínimos por ascendientes ni por discapacidad, de modo
que el modelo aplica los importes del gravamen estatal —3.000 €, 9.000 € con el grado del 65 por ciento
y 3.000 € de gastos de asistencia, también por cada familiar—, como ya hacía con los descendientes y
con los incrementos por edad. -/
def parametrosCataluna : ParametrosIRPFAutonomico :=
  { comunidad := .cataluna
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaCataluna
    minimoContribuyente := euros 5550
    incrementoMayorDe65 := LeyEspanola.IRPF.Minimos.incrementoMayorDe65
    incrementoMayorDe75 := LeyEspanola.IRPF.Minimos.incrementoMayorDe75
    minimoPorDescendientesPorOrden :=
      [ LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 1
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 2
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 3
      , LeyEspanola.IRPF.Minimos.importePorOrdenDescendiente 4 ]
    incrementoMenorDeTres := LeyEspanola.IRPF.Minimos.incrementoMenorDeTres
    minimoPorAscendientes := Minimos.importeGeneralArt59
    incrementoAscendienteMayorDe75 := Minimos.incrementoMayorDe75Art592
    minimoDiscapacidadContribuyente := euros 3000
    minimoDiscapacidadContribuyente65 := euros 9000
    incrementoGastosDeAsistencia := Minimos.importeGastosDeAsistencia
    incrementoGastosDeAsistenciaFamiliar := Minimos.importeGastosDeAsistencia
    minimoDiscapacidadFamiliar := euros 3000
    minimoDiscapacidadFamiliar65 := euros 9000
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 300 }
      , { clase := .viudedad, importePorUnidad := euros 150 } ] }

/-- [Andalucía 11], [Andalucía 23], [Andalucía 23 bis] Parámetros de Andalucía para 2025, con la escala
y los mínimos del Decreto-ley 7/2022: escala del 9,50 % al 22,50 %, mínimo del contribuyente de
5.790 € (1.200 € más a partir de 65 años y otros 1.460 € a partir de 75), mínimos por descendientes de
2.510 €, 2.820 €, 4.170 € y 4.700 €, con 2.920 € más por menor de tres años, mínimo por ascendientes de
1.200 € más 1.460 € si es mayor de 75 años, mínimo por discapacidad de 3.130 € —9.390 € con grado igual
o superior al 65 por ciento— más 3.130 € en concepto de gastos de asistencia, también para cada
ascendiente o descendiente que los acredite, y deducción por nacimiento o adopción de 200 € por hijo
(400 € en municipios con problemas de despoblación).

[LIRPF 59] [LIRPF 60] [Ley22/2009 46.1.a)] Los apartados 3 y 4 del art. 23 bis fijan las cuantías de los
mínimos por ascendientes y por discapacidad en sustitución de las de los arts. 59 y 60 de la LIRPF. -/
def parametrosAndalucia : ParametrosIRPFAutonomico :=
  { comunidad := .andalucia
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaAndalucia
    minimoContribuyente := euros 5790
    incrementoMayorDe65 := euros 1200
    incrementoMayorDe75 := euros 1460
    minimoPorDescendientesPorOrden := [euros 2510, euros 2820, euros 4170, euros 4700]
    incrementoMenorDeTres := euros 2920
    minimoPorAscendientes := euros 1200
    incrementoAscendienteMayorDe75 := euros 1460
    minimoDiscapacidadContribuyente := euros 3130
    minimoDiscapacidadContribuyente65 := euros 9390
    incrementoGastosDeAsistencia := euros 3130
    incrementoGastosDeAsistenciaFamiliar := euros 3130
    minimoDiscapacidadFamiliar := euros 3130
    minimoDiscapacidadFamiliar65 := euros 9390
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 200 } ] }

/-- [Valencia 2], [Valencia 2 bis], [Valencia 4] Parámetros de la Comunidad Valenciana para 2025:
escala del 9,00 % al 29,50 % (art. 2 en la redacción de la Ley 9/2022), mínimo del contribuyente de
6.105 € (1.265 € más a partir de 65 años y otros 1.540 € a partir de 75), mínimos por descendientes de
2.640 €, 2.970 €, 4.400 € y 4.950 €, con 3.080 € más por menor de tres años, mínimo por ascendientes de
1.265 € más 1.540 € si es mayor de 75 años, mínimo por discapacidad de 3.300 € —9.900 € con grado igual
o superior al 65 por ciento— más 3.300 € en concepto de gastos de asistencia, también para cada
ascendiente o descendiente que los acredite, y deducción por nacimiento o adopción de 600 € por el primer
hijo, 750 € por el segundo y 900 € por el tercero y siguientes.

[LIRPF 59] [LIRPF 60] [Ley22/2009 46.1.a)] Los apartados 3 y 4 del art. 2 bis fijan las cuantías de los
mínimos por ascendientes y por discapacidad en sustitución de las de los arts. 59 y 60 de la LIRPF, con
las mismas cuantías para el contribuyente y para los familiares con discapacidad. -/
def parametrosValencia : ParametrosIRPFAutonomico :=
  { comunidad := .comunitatValenciana
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaValencia
    minimoContribuyente := euros 6105
    incrementoMayorDe65 := euros 1265
    incrementoMayorDe75 := euros 1540
    minimoPorDescendientesPorOrden := [euros 2640, euros 2970, euros 4400, euros 4950]
    incrementoMenorDeTres := euros 3080
    minimoPorAscendientes := euros 1265
    incrementoAscendienteMayorDe75 := euros 1540
    minimoDiscapacidadContribuyente := euros 3300
    minimoDiscapacidadContribuyente65 := euros 9900
    incrementoGastosDeAsistencia := euros 3300
    incrementoGastosDeAsistenciaFamiliar := euros 3300
    minimoDiscapacidadFamiliar := euros 3300
    minimoDiscapacidadFamiliar65 := euros 9900
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 600 } ] }

/-- Las cinco comunidades parametrizadas, en el orden en que las compara el módulo. -/
def lasCincoComunidades : List ParametrosIRPFAutonomico :=
  [parametrosMadrid, parametrosGalicia, parametrosCataluna, parametrosAndalucia, parametrosValencia]

/-! ## El límite del 10 por ciento de cada cuantía (art. 46.1.a) de la Ley 22/2009)

El art. 46.1.a) de la Ley 22/2009 deja a la comunidad establecer incrementos o disminuciones en las
cuantías del mínimo del contribuyente y de los mínimos por descendientes, ascendientes y discapacidad
«con el límite del 10 por ciento para cada una de las cuantías», de modo que la competencia no alcanza
a fijar un mínimo de cualquier importe. Las definiciones siguientes comparan cuantía por cuantía la
parametrización de cada comunidad con el importe estatal que sustituye. -/

/-- [Ley22/2009 46.1.a)] Una cuantía autonómica respeta el límite del 10 por ciento sobre la estatal
cuando no baja de nueve décimas ni pasa de once décimas de ella. Se compara multiplicando, para no
perder céntimos con una división. -/
def dentroDelLimiteDelDiezPorCiento (autonomica estatal : Centimos) : Bool :=
  estatal * 9 ≤ autonomica * 10 && autonomica * 10 ≤ estatal * 11

/-- [Ley22/2009 46.1.a)] Cada cuantía del mínimo personal y familiar de la parametrización emparejada
con el importe estatal que sustituye, en el orden de los arts. 57 a 60 de la LIRPF: el mínimo del
contribuyente, sus dos incrementos por edad, los cuatro mínimos por descendientes y el del menor de tres
años, los dos del mínimo por ascendientes y los seis del mínimo por discapacidad. -/
def cuantiasDelMinimoConSuImporteEstatal (p : ParametrosIRPFAutonomico) :
    List (Centimos × Centimos) :=
  [ (p.minimoContribuyente, Minimos.importeGeneralArt57)
  , (p.incrementoMayorDe65, Minimos.incrementoMayorDe65)
  , (p.incrementoMayorDe75, Minimos.incrementoMayorDe75)
  , (p.minimoDescendienteDeOrden 1, Minimos.importePorOrdenDescendiente 1)
  , (p.minimoDescendienteDeOrden 2, Minimos.importePorOrdenDescendiente 2)
  , (p.minimoDescendienteDeOrden 3, Minimos.importePorOrdenDescendiente 3)
  , (p.minimoDescendienteDeOrden 4, Minimos.importePorOrdenDescendiente 4)
  , (p.incrementoMenorDeTres, Minimos.incrementoMenorDeTres)
  , (p.minimoPorAscendientes, Minimos.importeGeneralArt59)
  , (p.incrementoAscendienteMayorDe75, Minimos.incrementoMayorDe75Art592)
  , (p.minimoDiscapacidadContribuyente, Minimos.importeBasicoDiscapacidad { grado := .grado33 })
  , (p.minimoDiscapacidadContribuyente65, Minimos.importeBasicoDiscapacidad { grado := .grado65OMas })
  , (p.incrementoGastosDeAsistencia, Minimos.importeGastosDeAsistencia)
  , (p.minimoDiscapacidadFamiliar, Minimos.importeBasicoDiscapacidad { grado := .grado33 })
  , (p.minimoDiscapacidadFamiliar65, Minimos.importeBasicoDiscapacidad { grado := .grado65OMas })
  , (p.incrementoGastosDeAsistenciaFamiliar, Minimos.importeGastosDeAsistencia)
  ]

/-- [Ley22/2009 46.1.a)] La parametrización respeta el límite del 10 por ciento en las dieciséis
cuantías de los mínimos que sustituye. -/
def respetaElLimiteDelDiezPorCiento (p : ParametrosIRPFAutonomico) : Bool :=
  (cuantiasDelMinimoConSuImporteEstatal p).all (fun (autonomica, estatal) =>
    dentroDelLimiteDelDiezPorCiento autonomica estatal)

/-- [Ley22/2009 46.1.a)] Las cinco parametrizaciones se quedan dentro del límite del 10 por ciento en
las dieciséis cuantías: la competencia del art. 46.1.a) está bien ejercida en las cinco normas. -/
theorem lasCincoRespetanElLimiteDelDiezPorCiento :
    lasCincoComunidades.all respetaElLimiteDelDiezPorCiento = true := by decide

/-- [Ley22/2009 46.1.a)] [Valencia 2 bis] La Comunidad Valenciana llega justo al tope —sus cuantías son
el 110 por ciento de las estatales— y un euro más la saca del límite: 1.266 € por ascendiente frente a
los 1.150 € del art. 59.1 de la LIRPF rebasa el 10 por ciento. -/
theorem valenciaEstaEnElTopeDelDiezPorCiento :
    respetaElLimiteDelDiezPorCiento parametrosValencia = true
      ∧ (cuantiasDelMinimoConSuImporteEstatal parametrosValencia).all
          (fun (autonomica, estatal) => autonomica * 10 == estatal * 11) = true
      ∧ respetaElLimiteDelDiezPorCiento
          { parametrosValencia with minimoPorAscendientes := euros 1266 } = false := by decide

/-- [Ley22/2009 46.1.a)] [Madrid 2 bis] Madrid toca el tope en el cuarto descendiente —4.950 € sobre
los 4.500 € del art. 58.1 de la LIRPF— y un céntimo más lo rebasa, mientras que en los tres primeros
órdenes se queda en el 7,33 por ciento. -/
theorem madridTocaElTopeEnElCuartoDescendiente :
    respetaElLimiteDelDiezPorCiento parametrosMadrid = true
      ∧ respetaElLimiteDelDiezPorCiento
          { parametrosMadrid with
              minimoPorDescendientesPorOrden := [eurosConCentimos 2575 85, eurosConCentimos 2897 83,
                euros 4400, eurosConCentimos 4950 01] } = false := by decide

/-- [Ley22/2009 46.1.a)] [Cataluña 611-2] Cataluña no mueve ninguna cuantía, de modo que el límite se
cumple con holgura: sus importes son los estatales. -/
theorem catalunaEstaHolgadaEnElLimite :
    respetaElLimiteDelDiezPorCiento parametrosCataluna = true
      ∧ cuantiasDelMinimoConSuImporteEstatal parametrosCataluna =
          (cuantiasDelMinimoConSuImporteEstatal parametrosCataluna).map (fun (_, e) => (e, e)) := by
  decide

/-! ## Cuota íntegra autonómica (arts. 73, 74 y 76 LIRPF) -/

/-- [LIRPF 74.1.1.º] Cuota íntegra de la base liquidable general en el gravamen autonómico: la escala
autonómica de la comunidad aplicada a la base, minorada en la escala aplicada a la parte de la base que
corresponde al mínimo personal y familiar. -/
def cuotaIntegraGeneralAutonomicaCCAA (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (minimoAutonomico : Centimos) : Centimos :=
  cuotaEscala p.escalaGeneral blg (minimoEnGeneral minimoAutonomico blg)

/-- [LIRPF 76] Cuota íntegra de la base liquidable del ahorro en el gravamen autonómico: la escala del
ahorro del art. 76, que la ley fija igual a la estatal, aplicada a la base y minorada en la escala
aplicada al resto del mínimo personal y familiar. -/
def cuotaIntegraAhorroAutonomicaCCAA (blg bla minimoAutonomico : Centimos) : Centimos :=
  cuotaEscala escalaAhorroAutonomica bla (minimoEnAhorro minimoAutonomico blg bla)

/-- [LIRPF 73], [LIRPF 74.1], [LIRPF 76] Cuota íntegra autonómica de una comunidad autónoma: la suma de
las cuantías de las bases liquidables general y del ahorro. -/
def cuotaIntegraAutonomicaCCAA (p : ParametrosIRPFAutonomico) (bl : BasesLiquidables)
    (minimoAutonomico : Centimos) : Centimos :=
  cuotaIntegraGeneralAutonomicaCCAA p bl.general minimoAutonomico
    + cuotaIntegraAhorroAutonomicaCCAA bl.general bl.ahorro minimoAutonomico

/-- [LIRPF 74.1.2.º] Cuota íntegra autonómica de la base liquidable general de una unidad familiar, con
el mínimo personal y familiar que resulta de los parámetros de la comunidad: el del contribuyente más
el de sus descendientes. Es la unidad familiar sin ascendientes ni discapacidad —la instancia vacía de
`DatosFamiliaresAutonomicos`—; con esas cargas, el mínimo se construye con
`minimoPersonalYFamiliarAutonomico`, que recibe los datos familiares, y se pasa a
`cuotaIntegraGeneralAutonomicaCCAA`. -/
def cuotaGeneralDeLaUnidadFamiliar (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) : Centimos :=
  cuotaIntegraGeneralAutonomicaCCAA p blg
    (p.minimoPersonalYFamiliarAutonomico descendientes menoresDeTres)

/-- [LIRPF 73] La cuota íntegra autonómica es exactamente la suma de las cuotas de las dos bases. -/
theorem cuotaIntegraAutonomicaCCAA_suma (p : ParametrosIRPFAutonomico) (bl : BasesLiquidables)
    (minimoAutonomico : Centimos) :
    cuotaIntegraAutonomicaCCAA p bl minimoAutonomico =
      cuotaIntegraGeneralAutonomicaCCAA p bl.general minimoAutonomico
        + cuotaIntegraAhorroAutonomicaCCAA bl.general bl.ahorro minimoAutonomico := rfl

/-- [LIRPF 74.1.2.º] La cuota íntegra general autonómica nunca supera la que la escala de la comunidad
arroja sobre la base liquidable general: la minoración del mínimo solo puede rebajarla. -/
theorem cuotaIntegraGeneralAutonomicaCCAA_le_escala (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (minimoAutonomico : Centimos) :
    cuotaIntegraGeneralAutonomicaCCAA p blg minimoAutonomico ≤ aplicarEscala p.escalaGeneral blg := by
  unfold cuotaIntegraGeneralAutonomicaCCAA cuotaEscala
  exact Nat.sub_le _ _

/-- [LIRPF 74.1.2.º] Una base liquidable general de 0 € no devenga cuota íntegra autonómica en ninguna
de las cinco comunidades: la escala arranca en 0 con cuota 0. -/
theorem lasCinco_noDevenganCuotaConBaseCero :
    lasCincoComunidades.all (fun p => cuotaGeneralDeLaUnidadFamiliar p 0 1 0 = 0) = true := by
  decide

/-! ## Fidelidad de las tablas publicadas

Las normas publican la cuota íntegra acumulada de cada tramo redondeada al céntimo. La comprobación
siguiente recalcula esa cuota a partir del tramo anterior y mide cuánto se aparta la cifra publicada:
cero en Cataluña, Andalucía y la Comunidad Valenciana, y un céntimo en Madrid y Galicia por el
redondeo. -/

/-- Diferencia en céntimos entre dos importes, en valor absoluto. -/
def diferenciaEnCentimos (a b : Centimos) : Nat :=
  if a ≤ b then b - a else a - b

/-- Cuota íntegra acumulada que resulta del tramo anterior, `prev`, al llegar a la base en la que
arranca `t`: la acumulada de `prev` más su tipo marginal sobre el resto de base. -/
def cuotaAcumuladaSegunElTramoAnterior (prev t : TramoEscala) : Centimos :=
  prev.cuotaPrevia + aplicarPB (t.hasta - prev.hasta) prev.tipoPB

/-- Desviación de cada tramo respecto de la cuota que resulta del tramo anterior. -/
def desviacionesDeLaTabla : List TramoEscala → List Nat
  | [] => []
  | [_] => []
  | t :: u :: ts =>
      diferenciaEnCentimos u.cuotaPrevia (cuotaAcumuladaSegunElTramoAnterior t u) ::
        desviacionesDeLaTabla (u :: ts)

/-- Mayor desviación de una lista de desviaciones. -/
def desviacionMaxima : List Nat → Nat
  | [] => 0
  | [x] => x
  | x :: y :: ts => max x (desviacionMaxima (y :: ts))

/-- Mayor desviación entre las cuotas íntegras publicadas por la comunidad y las que resultan de aplicar
los tipos de los tramos anteriores. -/
def desviacionMaximaDeLaTabla (p : ParametrosIRPFAutonomico) : Nat :=
  desviacionMaxima (desviacionesDeLaTabla p.escalaGeneral)

/-- La tabla de la comunidad coincide con la aritmética de sus tramos, admitiendo el céntimo de
redondeo de la cuota publicada. -/
def TablaCoherenteConRedondeo (p : ParametrosIRPFAutonomico) : Prop :=
  desviacionMaximaDeLaTabla p ≤ 1

instance (p : ParametrosIRPFAutonomico) : Decidable (TablaCoherenteConRedondeo p) := by
  unfold TablaCoherenteConRedondeo
  infer_instance

/-- La tabla de la comunidad coincide exactamente con la aritmética de sus tramos, sin céntimo de
redondeo. -/
def TablaExacta (p : ParametrosIRPFAutonomico) : Prop :=
  desviacionMaximaDeLaTabla p = 0

instance (p : ParametrosIRPFAutonomico) : Decidable (TablaExacta p) := by
  unfold TablaExacta
  infer_instance

/-- [Madrid 1] La tabla madrileña se aparta un céntimo como mucho de la aritmética de sus tramos: la
cuota publicada de 1.739,53 € sale de redondear 603,74 € sobre 5.642,41 € al 10,70 %. -/
theorem desviacionDeLaEscalaMadrid :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaMadrid) = 1 := by decide

/-- [Galicia 4] La tabla gallega se aparta un céntimo como mucho de la aritmética de sus tramos: la
cuota publicada de 2.110,38 € sale de redondear 941,70 € sobre 8.083,25 € al 11,65 %. -/
theorem desviacionDeLaEscalaGalicia :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaGalicia) = 1 := by decide

/-- [Cataluña 611-1] La tabla catalana coincide exactamente con la aritmética de sus tramos. -/
theorem desviacionDeLaEscalaCataluna :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaCataluna) = 0 := by decide

/-- [Andalucía 23] La tabla andaluza coincide exactamente con la aritmética de sus tramos. -/
theorem desviacionDeLaEscalaAndalucia :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaAndalucia) = 0 := by decide

/-- [Valencia 2] La tabla valenciana coincide exactamente con la aritmética de sus tramos: las once
cuotas íntegras acumuladas que publica el art. 2.1 son las que resultan de aplicar los tipos de los
tramos anteriores, sin céntimo de redondeo. -/
theorem desviacionDeLaEscalaValencia :
    desviacionMaxima (desviacionesDeLaTabla escalaAutonomicaValencia) = 0 := by decide

/-- Las cinco tablas publicadas coinciden con la aritmética de sus tramos salvo, como mucho, un
céntimo. -/
theorem lasCincoTablas_coherentesConRedondeo :
    lasCincoComunidades.all (fun p => desviacionMaximaDeLaTabla p ≤ 1) = true := by decide

/-- En las cinco comunidades la escala está ordenada de menor a mayor base de arranque: sin ese orden
`aplicarEscala` no describe el art. 74.1.1.º de la LIRPF. -/
theorem lasCincoEscalas_ordenadas :
    lasCincoComunidades.all
      (fun p => (p.escalaGeneral.map (·.hasta)).zip (p.escalaGeneral.map (·.hasta)).tail |>.all
        (fun (a, b) => a < b)) = true := by decide

/-! ## Tipos marginales de cada escala -/

/-- [Madrid 1] Los tipos marginales de la escala madrileña son el 8,50 %, el 10,70 %, el 12,80 %, el
17,40 % y el 20,50 %. -/
theorem tiposDeLaEscalaMadrid :
    tiposMarginales escalaAutonomicaMadrid = [850, 1070, 1280, 1740, 2050] := by decide

/-- [Galicia 4] Los tipos marginales de la escala gallega son el 9 %, el 11,65 %, el 14,90 %, el
18,40 % y el 22,50 %. -/
theorem tiposDeLaEscalaGalicia : tiposMarginales escalaAutonomicaGalicia = [900, 1165, 1490, 1840, 2250] := by
  decide

/-- [Cataluña 611-1] Los tipos marginales de la escala catalana son el 9,50 %, el 12,50 %, el 16 %, el
19 %, el 21,50 %, el 23,50 %, el 24,50 % y el 25,50 %. -/
theorem tiposDeLaEscalaCataluna :
    tiposMarginales escalaAutonomicaCataluna = [950, 1250, 1600, 1900, 2150, 2350, 2450, 2550] := by
  decide

/-- [Andalucía 23] Los tipos marginales de la escala andaluza son el 9,50 %, el 12 %, el 15 %, el
18,50 % y el 22,50 %. -/
theorem tiposDeLaEscalaAndalucia :
    tiposMarginales escalaAutonomicaAndalucia = [950, 1200, 1500, 1850, 2250] := by decide

/-- [Valencia 2] Los tipos marginales de la escala valenciana de 2025 son el 9,00 %, el 12,00 %, el
15,00 %, el 17,50 %, el 20,00 %, el 22,50 %, el 25,00 %, el 26,50 %, el 27,50 %, el 28,50 % y el
29,50 %. -/
theorem tiposDeLaEscalaValencia :
    tiposMarginales escalaAutonomicaValencia =
      [900, 1200, 1500, 1750, 2000, 2250, 2500, 2650, 2750, 2850, 2950] := by
  decide

/-- Madrid tiene el tipo marginal mínimo más bajo de las cinco escalas (8,50 %) y también el máximo
más bajo (20,50 %), mientras que la Comunidad Valenciana tiene el más alto (29,50 %); Andalucía y
Cataluña comparten el 9,50 % de su primer tramo. -/
theorem maximosMarginales :
    (tiposMarginales escalaAutonomicaMadrid).getLast? = some 2050
      ∧ (tiposMarginales escalaAutonomicaValencia).getLast? = some 2950
      ∧ (tiposMarginales escalaAutonomicaMadrid).head? = some 850 := by decide

/-! ## La escala valenciana de 2025 y la redacción posterior de 2026

La tabla que este módulo transcribía antes de esta corrección no era la de 2025: era la redacción que el
art. 18 de la Ley 5/2026, de 31 de julio (`BOE-A-2026-19331`), dio al art. 2, vigente desde el 11 de
agosto de 2026 y con efectos para los hechos imponibles devengados desde el 1 de enero de 2026, con cada
tipo entre quince y sesenta centésimas de punto por debajo del de 2025. Se conserva aquí como tabla de
contraste, solo para comparar, y el teorema
`laCuotaValencianaDeUnaBasePositivaSuperaLaDeLaTablaSustituida` comprueba que la de 2025 grava más desde
el segundo tramo. -/

/-- Tabla de contraste: la escala valenciana que el módulo transcribía antes de esta corrección, es
decir, la redacción del art. 2 de la Ley 13/1997 por la Ley 5/2026 (`BOE-A-2026-19331`), con tipos del
8,80 % al 29,35 %, que no se aplica al ejercicio 2025. Ninguna parametrización la usa: solo contrasta
con `escalaAutonomicaValencia`. -/
def escalaValenciaDeLaTablaSustituida : List TramoEscala :=
  [ ⟨euros 0, euros 0, 880⟩
  , ⟨euros 12000, euros 1056, 1170⟩
  , ⟨euros 22000, euros 2226, 1460⟩
  , ⟨euros 32000, euros 3686, 1700⟩
  , ⟨euros 42000, euros 5386, 1940⟩
  , ⟨euros 52000, euros 7326, 2190⟩
  , ⟨euros 62000, euros 9516, 2440⟩
  , ⟨euros 72000, euros 11956, 2610⟩
  , ⟨euros 100000, euros 19264, 2735⟩
  , ⟨euros 150000, euros 32939, 2835⟩
  , ⟨euros 200000, euros 47114, 2935⟩
  ]

/-- [Valencia 2] Con una base liquidable general de 12.000 € la escala de 2025 da 1.080,00 €: el 9,00 %
del primer tramo. -/
example : cuotaEscala escalaAutonomicaValencia (euros 12000) 0 = euros 1080 := by decide

/-- [Valencia 2] Con 30.000 € la cuota son 3.480,00 €: los 1.080,00 € del primer tramo, el 12,00 % de
10.000 € y el 15,00 % de los 8.000 € que quedan. -/
example : cuotaEscala escalaAutonomicaValencia (euros 30000) 0 = euros 3480 := by decide

/-- [Valencia 2] Con 250.000 € la cuota son 62.450,00 €: los 47.700,00 € acumulados hasta 200.000 €
más el 29,50 % de los 50.000 € que quedan. -/
example : cuotaEscala escalaAutonomicaValencia (euros 250000) 0 = euros 62450 := by decide

/-- [Valencia 2] [Valencia 2 bis] [LIRPF 74.1.2.º] Con un mínimo personal y familiar autonómico de
6.105 € —el del art. 2 bis— y una base liquidable general igual al mínimo, la cuota es cero: la
escala aplicada a la base y la aplicada al mínimo coinciden. -/
example : cuotaIntegraGeneralAutonomicaCCAA parametrosValencia (euros 6105) (euros 6105) = 0 := by decide

/-- Relación tramo a tramo entre dos tablas escalonadas con las mismas bases de arranque: cada tramo de
la primera arranca en la misma base que su homólogo de la segunda, acumula una cuota estrictamente mayor
y aplica un tipo no menor. -/
inductive MasGravosaQue : List TramoEscala → List TramoEscala → Prop
  | /-- Dos tablas vacías se comparan trivialmente. -/
    nulas : MasGravosaQue [] []
  | /-- La relación pasa del primer tramo al resto de la tabla. -/
    paso (nueva anterior : TramoEscala) (ns as : List TramoEscala) :
      anterior.hasta = nueva.hasta →
      anterior.cuotaPrevia < nueva.cuotaPrevia →
      anterior.tipoPB ≤ nueva.tipoPB →
      MasGravosaQue ns as → MasGravosaQue (nueva :: ns) (anterior :: as)

/-- Si una tabla es tramo a tramo más gravosa que otra, su cuota supera la de la otra en toda base que
alcance el tramo en que se detiene el recorrido: las dos se detienen en el mismo tramo —las bases de
arranque coinciden— y la cuota acumulada de ese tramo es estrictamente mayor en la primera, con un tipo
que no es menor. -/
theorem aplicarEscala_go_masGravosa (b : Centimos) :
    ∀ (ns as : List TramoEscala) (n a : TramoEscala), MasGravosaQue ns as →
      a.hasta = n.hasta → a.cuotaPrevia < n.cuotaPrevia → a.tipoPB ≤ n.tipoPB →
      aplicarEscala.go b (some a) as < aplicarEscala.go b (some n) ns := by
  intro ns
  induction ns with
  | nil =>
    intro as n a hmas hh hcuota htipo
    cases hmas with
    | nulas =>
      rw [aplicarEscala.go]
      rw [aplicarEscala.go]
      rw [← hh]
      have hpb : aplicarPB (b - a.hasta) a.tipoPB ≤ aplicarPB (b - a.hasta) n.tipoPB :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ htipo)
      exact Nat.add_lt_add_of_lt_of_le hcuota hpb
  | cons n' ns' ih =>
    intro as n a hmas hh hcuota htipo
    cases hmas with
    | paso _nv an _nr arest h1 h2 h3 htail =>
      rw [aplicarEscala.go]
      rw [aplicarEscala.go]
      rw [← h1]
      by_cases hcond : an.hasta ≤ b
      · rw [ite_eq_left hcond, ite_eq_left hcond]
        exact ih arest n' an htail h1 h2 h3
      · rw [ite_eq_right hcond, ite_eq_right hcond]
        rw [← hh]
        have hpb : aplicarPB (b - a.hasta) a.tipoPB ≤ aplicarPB (b - a.hasta) n.tipoPB :=
          Nat.div_le_div_right (Nat.mul_le_mul_left _ htipo)
        exact Nat.add_lt_add_of_lt_of_le hcuota hpb

/-- Reducción de `aplicarEscala` cuando la base alcanza el segundo tramo: el recorrido deja atrás el
primer tramo y arranca del segundo con su cuota acumulada. -/
theorem aplicarEscala_desdeElSegundoTramo (e : List TramoEscala) (b : Centimos)
    (t u : TramoEscala) (r : List TramoEscala) (he : e = t :: u :: r) (ht : t.hasta = 0)
    (hu : u.hasta = euros 12000) (hb : euros 12000 ≤ b) :
    aplicarEscala e b = aplicarEscala.go b (some u) r := by
  rw [he]
  show aplicarEscala.go b none (t :: u :: r) = aplicarEscala.go b (some u) r
  rw [aplicarEscala.go]
  rw [ite_eq_left (by rw [ht]; exact Nat.zero_le b)]
  rw [aplicarEscala.go]
  rw [ite_eq_left (by rw [hu]; exact hb)]

/-- [Valencia 2] La escala de 2025 es tramo a tramo más gravosa que la de la tabla sustituida desde el
segundo tramo: cada cuota íntegra acumulada supera la suya —2.280,00 € frente a 2.226 € en el segundo
tramo, 47.700,00 € frente a 47.114 € en el último— y los tipos de esos nueve tramos también son
mayores, que es lo que necesita `laCuotaValencianaDeUnaBasePositivaSuperaLaDeLaTablaSustituida`. -/
theorem tramosComparadosDeValencia :
    MasGravosaQue
      [ ⟨euros 22000, euros 2280, 1500⟩, ⟨euros 32000, euros 3780, 1750⟩
      , ⟨euros 42000, euros 5530, 2000⟩, ⟨euros 52000, euros 7530, 2250⟩
      , ⟨euros 62000, euros 9780, 2500⟩, ⟨euros 72000, euros 12280, 2650⟩
      , ⟨euros 100000, euros 19700, 2750⟩, ⟨euros 150000, euros 33450, 2850⟩
      , ⟨euros 200000, euros 47700, 2950⟩ ]
      [ ⟨euros 22000, euros 2226, 1460⟩, ⟨euros 32000, euros 3686, 1700⟩
      , ⟨euros 42000, euros 5386, 1940⟩, ⟨euros 52000, euros 7326, 2190⟩
      , ⟨euros 62000, euros 9516, 2440⟩, ⟨euros 72000, euros 11956, 2610⟩
      , ⟨euros 100000, euros 19264, 2735⟩, ⟨euros 150000, euros 32939, 2835⟩
      , ⟨euros 200000, euros 47114, 2935⟩ ] := by
  refine .paso _ _ _ _ (by decide) (by decide) (by decide)
    (.paso _ _ _ _ (by decide) (by decide) (by decide)
      (.paso _ _ _ _ (by decide) (by decide) (by decide)
        (.paso _ _ _ _ (by decide) (by decide) (by decide)
          (.paso _ _ _ _ (by decide) (by decide) (by decide)
            (.paso _ _ _ _ (by decide) (by decide) (by decide)
              (.paso _ _ _ _ (by decide) (by decide) (by decide)
                (.paso _ _ _ _ (by decide) (by decide) (by decide)
                  (.paso _ _ _ _ (by decide) (by decide) (by decide) .nulas))))))))

/-- [Valencia 2] Los once tipos de la escala de 2025 superan a los de la tabla sustituida: 900 frente a
880 en el primer tramo y 2950 frente a 2935 en el último, con diferencias de quince a sesenta centésimas
de punto. Es la comparación que `MasGravosaQue` no alcanza en el primer tramo, donde las dos cuotas
íntegras previas son cero y la relación exige que una supere a la otra. -/
example : (escalaAutonomicaValencia.zip escalaValenciaDeLaTablaSustituida).all
    (fun (n, a) => a.tipoPB < n.tipoPB) = true := by decide

/-- [Valencia 2] La cuota valenciana de una base liquidable general de al menos 12.000 € es estrictamente
mayor con la escala de 2025 que con la tabla de contraste de 2026 que el módulo transcribía: la reforma
de la Ley 9/2022 sube la cuota en todos los tramos a partir del segundo, que es donde se detiene el
recorrido de una base de 12.000 € o más.

La hipótesis de los 12.000 € no es un límite de la norma, sino del truncamiento al céntimo del modelo:
en el primer tramo la diferencia es de veinte centésimas de punto y puede no llegar a un céntimo. Caso:
una base de 1,50 € da 13 céntimos con las dos tablas —150 × 900 y 150 × 880, los dos divididos por
10.000 dan 13—, mientras que una base de 6.000 € da 540,00 € con la escala de 2025 y 528,00 € con la de
contraste. -/
theorem laCuotaValencianaDeUnaBasePositivaSuperaLaDeLaTablaSustituida (b : Centimos)
    (h : euros 12000 ≤ b) :
    cuotaEscala escalaValenciaDeLaTablaSustituida b 0 < cuotaEscala escalaAutonomicaValencia b 0 := by
  have hSustituida : aplicarEscala escalaValenciaDeLaTablaSustituida 0 = 0 := by decide
  have hVigente : aplicarEscala escalaAutonomicaValencia 0 = 0 := by decide
  have hSustituida' := aplicarEscala_desdeElSegundoTramo escalaValenciaDeLaTablaSustituida b
    ⟨euros 0, euros 0, 880⟩ ⟨euros 12000, euros 1056, 1170⟩ _ rfl rfl rfl h
  have hVigente' := aplicarEscala_desdeElSegundoTramo escalaAutonomicaValencia b
    ⟨euros 0, euros 0, 900⟩ ⟨euros 12000, euros 1080, 1200⟩ _ rfl rfl rfl h
  unfold cuotaEscala
  rw [hSustituida, hVigente, Nat.sub_zero, Nat.sub_zero]
  rw [hSustituida', hVigente']
  exact aplicarEscala_go_masGravosa b _ _ _ _ tramosComparadosDeValencia
    (by decide) (by decide) (by decide)

/-- [Valencia 2] El truncamiento al céntimo deja las dos tablas iguales en una base de 1,50 €: 13
céntimos con el 9,00 % y con el 8,80 %. Es el caso que obliga a la hipótesis del teorema anterior y
no una diferencia de la norma. -/
example : cuotaEscala escalaValenciaDeLaTablaSustituida (eurosConCentimos 1 50) 0 =
    cuotaEscala escalaAutonomicaValencia (eurosConCentimos 1 50) 0 := by decide

/-! ## Mínimos y deducciones de las parametrizaciones -/

/-- [Madrid 2], [Madrid 2 bis] El mínimo del contribuyente madrileño es 5.956,65 € y los mínimos por
descendientes son 2.575,85 €, 2.897,83 €, 4.400 € y 4.950 €, con 3.005,16 € más por menor de tres
años. -/
theorem minimosDeMadrid :
    parametrosMadrid.minimoContribuyente = eurosConCentimos 5956 65
      ∧ parametrosMadrid.minimoPorDescendientesPorOrden =
          [eurosConCentimos 2575 85, eurosConCentimos 2897 83, euros 4400, euros 4950]
      ∧ parametrosMadrid.incrementoMenorDeTres = eurosConCentimos 3005 16 := by decide

/-- [Cataluña 611-2] El mínimo del contribuyente catalán es el estatal de 5.550 €: Cataluña no lo
eleva. -/
theorem minimoDeCatalunaIgualAlEstatal :
    parametrosCataluna.minimoContribuyente = LeyEspanola.IRPF.Minimos.importeGeneralArt57 := by decide

/-- [Galicia 4 bis] Galicia sustituye los mínimos estatales por los propios: 5.789 € por el
contribuyente, 1.199 € más desde los 65 años y otros 1.460 € desde los 75, y mínimos por descendientes
de 2.503 €, 2.816 €, 4.172 € y 4.694 €, con 2.920 € más por menor de tres años. -/
theorem minimosDeGalicia_art4bis :
    parametrosGalicia.minimoContribuyente = euros 5789
      ∧ parametrosGalicia.incrementoMayorDe65 = euros 1199
      ∧ parametrosGalicia.incrementoMayorDe75 = euros 1460
      ∧ parametrosGalicia.minimoPorDescendientesPorOrden = [euros 2503, euros 2816, euros 4172,
          euros 4694]
      ∧ parametrosGalicia.incrementoMenorDeTres = euros 2920 := by decide

/-- [Andalucía 23 bis] El mínimo del contribuyente andaluz es 5.790 €, con 1.200 € más desde los 65
años y 2.920 € más por cada descendiente menor de tres años. -/
theorem minimosDeAndalucia :
    parametrosAndalucia.minimoContribuyente = euros 5790
      ∧ parametrosAndalucia.incrementoMayorDe65 = euros 1200
      ∧ parametrosAndalucia.incrementoMenorDeTres = euros 2920 := by decide

/-- [Valencia 2 bis] El mínimo del contribuyente valenciano es 6.105 €, un 10 % sobre el mínimo estatal
de 5.550 €, en uso de la competencia que el art. 46.1.a) de la Ley 22/2009 atribuye a las comunidades
sobre el importe del mínimo personal y familiar. El importe no sale de la escala del art. 2 —que cambió
en 2023— sino del art. 2 bis, añadido por el Decreto-ley 14/2022, de modo que la reforma de la escala no
lo altera. -/
theorem minimoDeValencia :
    parametrosValencia.minimoContribuyente = euros 6105
      ∧ parametrosValencia.minimoContribuyente = euros 5550 + euros 555 := by decide

/-- El mínimo por descendientes autonómico aplica la cuantía de cada orden y, a partir del cuarto,
repite la del cuarto y siguientes: con cuatro hijos Madrid da 2.575,85 + 2.897,83 + 4.400 + 4.950. -/
theorem minimoPorDescendientesDeCuatroEnMadrid :
    parametrosMadrid.minimoPorDescendientesAutonomico 4 0 = eurosConCentimos 14823 68 := by decide

/-- El incremento por menor de tres años se suma una vez por cada descendiente menor de tres años. -/
theorem incrementoPorMenoresDeTresEnValencia :
    parametrosValencia.minimoPorDescendientesAutonomico 2 2 =
      euros 2640 + euros 2970 + euros 3080 + euros 3080 := by decide

/-- El mínimo personal y familiar autonómico de una familia con un descendiente es, en Madrid, de
5.956,65 € más 2.575,85 €. -/
theorem minimoFamiliarDeUnDescendienteEnMadrid :
    parametrosMadrid.minimoPersonalYFamiliarAutonomico 1 0 = eurosConCentimos 8532 50 := by decide

/-- [LIRPF 57.2] Los incrementos por edad del mínimo del contribuyente se aplican a partir de los 65 y de
los 75 años cumplidos, y se acumulan: 5.956,65 €, 7.190,91 € y 8.693,49 €. -/
theorem minimoPorEdadEnMadrid :
    parametrosMadrid.minimoDelContribuyenteDeEdad 64 = eurosConCentimos 5956 65
      ∧ parametrosMadrid.minimoDelContribuyenteDeEdad 65 =
          eurosConCentimos 5956 65 + eurosConCentimos 1234 26
      ∧ parametrosMadrid.minimoDelContribuyenteDeEdad 70 =
          eurosConCentimos 5956 65 + eurosConCentimos 1234 26
      ∧ parametrosMadrid.minimoDelContribuyenteDeEdad 75 =
          eurosConCentimos 5956 65 + eurosConCentimos 1234 26 + eurosConCentimos 1502 58
      ∧ parametrosMadrid.minimoDelContribuyenteDeEdad 80 =
          eurosConCentimos 5956 65 + eurosConCentimos 1234 26 + eurosConCentimos 1502 58 := by
  decide

/-- [LIRPF 57.2] [LIRPF 61] [Ley22/2009 46.2.e)] La frontera de los 65 años del gravamen autonómico es la
misma que la del estatal, con la fecha de devengo delante: quien nace el 31 de diciembre de 1960 cumple 65
años el 31 de diciembre de 2025, los tiene al devengo y en Madrid suma los 1.234,26 euros del incremento;
quien nace el 1 de enero de 1961 tiene 64 al devengo y no suma nada. -/
example :
    parametrosMadrid.minimoDelContribuyenteDeEdad (Minimos.edadAlDevengo 1960 2025) =
        eurosConCentimos 5956 65 + eurosConCentimos 1234 26
      ∧ parametrosMadrid.minimoDelContribuyenteDeEdad (Minimos.edadAlDevengo 1961 2025) =
          eurosConCentimos 5956 65 := by
  decide

/-- [LIRPF 57.2] Con la lectura literal del precepto autonómico la comunidad retrasa el incremento al año
siguiente: 5.956,65 € a los 65 años y 7.190,91 € a los 66. Es la misma bifurcación que la del mínimo
estatal, no una segunda regla de la comunidad. -/
example :
    parametrosMadrid.minimoDelContribuyenteDeEdad 65 { incrementoDesdeEdadCumplida := false } =
        eurosConCentimos 5956 65
      ∧ parametrosMadrid.minimoDelContribuyenteDeEdad 66 { incrementoDesdeEdadCumplida := false } =
          eurosConCentimos 5956 65 + eurosConCentimos 1234 26 := by
  decide

/-- [Madrid 4] La deducción madrileña por nacimiento o adopción es de 721,70 € por hijo. -/
theorem deduccionDeMadrid : (parametrosMadrid.deducciones.map (·.importe)).sum = eurosConCentimos 721 70 := by
  decide

/-- [Valencia 4] La deducción valenciana por nacimiento es de 600 € por el primer hijo, 750 € por el
segundo y 900 € por el tercero y siguientes; con tres hijos el parámetro da 600 €. -/
theorem deduccionDeValencia :
    (parametrosValencia.deducciones.map (·.importe)).sum = euros 600 := by decide

/-- [Galicia 5] Galicia acumula la deducción por nacimiento de 300 € y la de familia numerosa de
250 €. -/
theorem deduccionesDeGalicia :
    (parametrosGalicia.deducciones.map (·.importe)).sum = euros 550 := by decide

/-! ### Mínimos por ascendientes y por discapacidad de las cinco parametrizaciones

Los casos siguientes comprueban con el kernel las cuantías autonómicas de los arts. 59 y 60 de la LIRPF
en las cinco comunidades: las que los sustituyen y las que no. -/

/-- [LIRPF 59] [Ley22/2009 46.1.a)] [Madrid 2 ter] Madrid suma 1.234,26 € por cada ascendiente a cargo y
1.502,58 € más por cada uno que supera los 75 años: con una madre de 80 años son 2.736,84 €, con una de
70 años solo 1.234,26 € y sin ascendientes no suma nada. -/
theorem ascendientesDeMadrid :
    parametrosMadrid.minimoPorAscendientesAutonomico 1 (ascendientesMayoresDe75 [80]) =
        eurosConCentimos 2736 84
      ∧ parametrosMadrid.minimoPorAscendientesAutonomico 1 (ascendientesMayoresDe75 [70]) =
          eurosConCentimos 1234 26
      ∧ parametrosMadrid.minimoPorAscendientesAutonomico 0 0 = 0 := by decide

/-- [LIRPF 59] [LIRPF 74.1.2.º] La madre de 80 años entra en el mínimo personal y familiar con sus
2.736,84 €, de modo que el mínimo madrileño pasa de 5.956,65 € a 8.693,49 €. -/
theorem laMadreDeOchentaEnMadrid :
    parametrosMadrid.minimoPersonalYFamiliarAutonomico 0 0
        { ascendientes := 1, ascendientesMayoresDe75 := ascendientesMayoresDe75 [80] } =
      eurosConCentimos 8693 49 := by decide

/-- [LIRPF 60] [Ley22/2009 46.1.a)] [Galicia 4 bis] Galicia con un contribuyente de discapacidad del 70
por ciento —grado igual o superior al 65— y ayuda de terceras personas suma 9.387 € más 3.129 €, es
decir 12.516 €. -/
theorem discapacidadDelContribuyenteEnGalicia :
    parametrosGalicia.minimoPorDiscapacidadAutonomico
        { grado := .grado65OMas, ayudaDeTercerasPersonas := true } 0 0 = euros 12516 := by decide

/-- [LIRPF 60.2] [Galicia 4 bis] Los familiares con discapacidad se cuentan aparte del contribuyente: en
Galicia dos ascendientes o descendientes con discapacidad, uno de ellos con el grado del 65 por ciento,
suman 9.387 € más 3.129 €. -/
theorem familiaresConDiscapacidadEnGalicia :
    parametrosGalicia.minimoPorDiscapacidadAutonomico {} 2 1 = euros 9387 + euros 3129 := by decide

/-- [LIRPF 60.1] [LIRPF 60.3] [Ley22/2009 46.2.e)] [Madrid 2 quáter] La condición de persona con
discapacidad y el grado del 65 por ciento son los del gravamen estatal: sin discapacidad Madrid no suma
nada, con el grado del 33 por ciento suma 3.219,81 € y con el del 70, 9.659,44 € más los 3.219,81 € de
gastos de asistencia. -/
theorem laDiscapacidadSeMideConLaReglaEstatal :
    parametrosMadrid.minimoPorDiscapacidadAutonomico {} 0 0 = 0
      ∧ parametrosMadrid.minimoPorDiscapacidadAutonomico { grado := .grado33 } 0 0 =
          eurosConCentimos 3219 81
      ∧ parametrosMadrid.minimoPorDiscapacidadAutonomico { grado := .grado65OMas } 0 0 =
          eurosConCentimos 12879 25 := by decide

/-- [LIRPF 56.3] El mínimo de un contribuyente sin cargas familiares no cambia respecto de las
parametrizaciones anteriores a este cambio: 5.956,65 € en Madrid y 5.789 € en Galicia, con la instancia
vacía de `DatosFamiliaresAutonomicos` implícita y explícita. -/
theorem elMinimoSinCargasNoCambia :
    parametrosMadrid.minimoPersonalYFamiliarAutonomico 0 0 = eurosConCentimos 5956 65
      ∧ parametrosGalicia.minimoPersonalYFamiliarAutonomico 0 0 = euros 5789
      ∧ parametrosMadrid.minimoPersonalYFamiliarAutonomico 0 0 (datos := {}) =
          eurosConCentimos 5956 65 := by decide

/-- [LIRPF 59] [LIRPF 60] [Ley22/2009 46.1.a)] [Valencia 2 bis] La Comunidad Valenciana también sustituye
los dos mínimos: 1.265 € por ascendiente con 1.540 € más si supera los 75 años y 3.300 € por
discapacidad, 9.900 € con el grado del 65 por ciento más los 3.300 € de gastos de asistencia. -/
theorem ascendientesYDiscapacidadEnValencia :
    parametrosValencia.minimoPorAscendientesAutonomico 1 1 = euros 1265 + euros 1540
      ∧ parametrosValencia.minimoPorAscendientesAutonomico 1 (ascendientesMayoresDe75 [75]) =
          euros 1265
      ∧ parametrosValencia.minimoPorDiscapacidadAutonomico { grado := .grado65OMas } 0 0 =
          euros 9900 + euros 3300 := by decide

/-- [LIRPF 59] [LIRPF 60] [Ley22/2009 46.1.a)] [Andalucía 23 bis] Andalucía sustituye los dos mínimos con
1.200 € por ascendiente —1.460 € más si supera los 75 años— y 3.130 € por discapacidad, también para
cada familiar. -/
theorem ascendientesYDiscapacidadEnAndalucia :
    parametrosAndalucia.minimoPorAscendientesAutonomico 1 1 = euros 1200 + euros 1460
      ∧ parametrosAndalucia.minimoPorDiscapacidadAutonomico { grado := .grado33 } 1 0 =
          euros 3130 + euros 3130 := by decide

/-- [Ley22/2009 46.1.a)] [LIRPF 59] [LIRPF 60] [Cataluña 611-2] Cataluña no sustituye los mínimos por
ascendientes ni por discapacidad, de modo que el modelo aplica los importes del gravamen estatal. -/
theorem catalunaAplicaLosMinimosEstatales :
    parametrosCataluna.minimoPorAscendientesAutonomico 2 1 =
        Minimos.minimoPorAscendientes [{ edad := 70 }, { edad := 80 }]
      ∧ parametrosCataluna.minimoPorDiscapacidadAutonomico { grado := .grado65OMas } 0 0 =
          Minimos.minimoPorDiscapacidadDelContribuyente { grado := .grado65OMas } := by decide

/-- [LIRPF 60.2] [Ley22/2009 46.1.a)] [Madrid 2 quáter] El incremento por gastos de asistencia de los
familiares se suma por cada uno que lo acredita, con la misma cuantía que el del contribuyente: en Madrid
un hijo con el grado del 70 por ciento y ayuda de terceras personas aporta 9.659,44 € más 3.219,81 €, y
sin ayuda de terceras personas los 9.659,44 €. -/
theorem losGastosDeAsistenciaDeLosFamiliaresEnMadrid :
    parametrosMadrid.minimoPorDiscapacidadAutonomico {} 1 1 1 = eurosConCentimos 12879 25
      ∧ parametrosMadrid.minimoPorDiscapacidadAutonomico {} 1 1 0 = eurosConCentimos 9659 44 := by
  decide

/-- [LIRPF 60.2] [Ley22/2009 46.1.a)] [Galicia 4 bis] El gasto de asistencia de los familiares no depende
del grado del 65 por ciento: en Galicia dos hijos con discapacidad —uno con el grado del 70 por ciento y
ayuda de terceras personas, otro con el grado del 40 por ciento y movilidad reducida— suman 9.387 € más
3.129 € del primero y 3.129 € más 3.129 € del segundo. -/
theorem losGastosDeAsistenciaDeLosFamiliaresEnGalicia :
    parametrosGalicia.minimoPorDiscapacidadAutonomico {} 2 1 2 = euros 18774 := by decide

/-- [LIRPF 60.2] [Andalucía 23 bis] Un familiar con el grado del 33 por ciento y movilidad reducida
aporta su mínima de 3.130 € más los 3.130 € de gastos de asistencia, sin llegar a la cuantía del 65 por
ciento. -/
theorem elGradoDelTreintaYTresConMovilidadSumaElGasto :
    parametrosAndalucia.minimoPorDiscapacidadAutonomico {} 1 0 1 = euros 6260
      ∧ parametrosAndalucia.minimoPorDiscapacidadAutonomico {} 1 0 0 = euros 3130 := by decide

/-- [LIRPF 60.1] [LIRPF 60.2] [LIRPF 74.1.2.º] [Madrid 2 quáter] Los gastos de asistencia de los
familiares entran en el mínimo personal y familiar: un contribuyente madrileño con un hijo con
discapacidad del 33 por ciento y movilidad reducida suma 5.956,65 € del mínimo del contribuyente, más
2.575,85 € por el hijo, más 3.219,81 € de su mínimo por discapacidad y 3.219,81 € de gastos de
asistencia. -/
theorem elHijoConMovilidadEnElMinimoMadrileno :
    parametrosMadrid.minimoPersonalYFamiliarAutonomico 1 0
        { familiaresConDiscapacidad := 1, familiaresConGastosDeAsistencia := 1 } =
      eurosConCentimos 14972 12 := by decide

/-- [Ley22/2009 46.2.e)] [LIRPF 57.2] [LIRPF 61] El umbral de edad es el mismo en las dos capas: la
edad que fija la regla compartida de `Minimos` es la que enciende el incremento del mínimo del
contribuyente en las cinco comunidades —65 años, y 75 para el segundo— y un año antes no lo enciende, sin
que ninguna parametrización pueda desplazarlo, porque el art. 46.2.e) de la Ley 22/2009 veda a la
comunidad regular las normas de aplicación del art. 61. -/
theorem elUmbralDeEdadEsElMismoEnLasDosCapas :
    lasCincoComunidades.all (fun p =>
      (p.minimoDelContribuyenteDeEdad (Minimos.edadDelIncremento 65) ==
          p.minimoContribuyente + p.incrementoMayorDe65) &&
      (p.minimoDelContribuyenteDeEdad (Minimos.edadDelIncremento 65 - 1) ==
        p.minimoContribuyente) &&
      (p.minimoDelContribuyenteDeEdad (Minimos.edadDelIncremento 75) ==
          p.minimoContribuyente + p.incrementoMayorDe65 + p.incrementoMayorDe75)) = true := by
  decide

/-- [LIRPF 60.2] Un familiar más que acredita gastos de asistencia nunca rebaja el mínimo por
discapacidad autonómico. -/
theorem elGastoDeAsistenciaNoRebajaElMinimo (p : ParametrosIRPFAutonomico)
    (d : Minimos.Discapacidad) (f f65 g : Nat) :
    p.minimoPorDiscapacidadAutonomico d f f65 g
      ≤ p.minimoPorDiscapacidadAutonomico d f f65 (g + 1) := by
  unfold ParametrosIRPFAutonomico.minimoPorDiscapacidadAutonomico
  exact Nat.add_le_add_left
    (Nat.mul_le_mul (Nat.le_succ g) (Nat.le_refl p.incrementoGastosDeAsistenciaFamiliar)) _

example : parametrosMadrid.ejercicio = 2025 := by decide
example : parametrosValencia.comunidad = ComunidadAutonoma.comunitatValenciana := by decide
example : (lasCincoComunidades.map (·.ejercicio)).all (· = 2025) = true := by decide

/-! ## Comparador entre comunidades autónomas -/

/-- Resultado de comparar la cuota íntegra general autonómica de dos comunidades para la misma base y
la misma unidad familiar. -/
inductive ComparacionCuota where
  /-- La primera comunidad tributa menos. -/
  | primeraMenor
  /-- Las dos comunidades tributan lo mismo. -/
  | iguales
  /-- La segunda comunidad tributa menos. -/
  | segundaMenor
  deriving Repr, DecidableEq

/-- [LIRPF 74.1.2.º] Comparación de la cuota íntegra general autonómica de dos comunidades para una
base liquidable general, aplicando a cada una su propio mínimo personal y familiar. -/
def comparaCuotaGeneral (p q : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) : ComparacionCuota :=
  if cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres <
      cuotaGeneralDeLaUnidadFamiliar q blg descendientes menoresDeTres then
    .primeraMenor
  else if cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres =
      cuotaGeneralDeLaUnidadFamiliar q blg descendientes menoresDeTres then
    .iguales
  else .segundaMenor

/-- La primera comunidad de la comparación tributa menos por su cuota íntegra general autonómica. -/
def LaCuotaEsMenorQue (p q : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) : Prop :=
  comparaCuotaGeneral p q blg descendientes menoresDeTres = .primeraMenor

instance (p q : ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat) :
    Decidable (LaCuotaEsMenorQue p q blg descendientes menoresDeTres) := by
  unfold LaCuotaEsMenorQue
  infer_instance

/-- La comparación devuelve «la primera tributa menos» exactamente cuando su cuota es menor. -/
theorem comparaCuotaGeneral_primeraMenor (p q : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) :
    comparaCuotaGeneral p q blg descendientes menoresDeTres = .primeraMenor ↔
      cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres <
        cuotaGeneralDeLaUnidadFamiliar q blg descendientes menoresDeTres := by
  unfold comparaCuotaGeneral
  split
  next h => exact iff_of_true rfl h
  next h1 =>
    split
    next h2 => exact iff_of_false (by simp) (Nat.not_lt.mpr (Nat.le_of_eq h2.symm))
    next _ => exact iff_of_false (by simp) h1

/-- La comparación devuelve «iguales» exactamente cuando las dos cuotas coinciden. -/
theorem comparaCuotaGeneral_iguales (p q : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) :
    comparaCuotaGeneral p q blg descendientes menoresDeTres = .iguales ↔
      cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres =
        cuotaGeneralDeLaUnidadFamiliar q blg descendientes menoresDeTres := by
  unfold comparaCuotaGeneral
  split
  next h => exact iff_of_false (by simp) (Nat.ne_of_lt h)
  next _ =>
    split
    next h2 => exact iff_of_true rfl h2
    next h2 => exact iff_of_false (by simp) h2

/-- La comparación de una comunidad consigo misma da «iguales», sea cual sea la base. -/
theorem comparaCuotaGeneral_refl (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) :
    comparaCuotaGeneral p p blg descendientes menoresDeTres = .iguales := by
  simp [comparaCuotaGeneral]

/-- La comparación es antisimétrica: si la primera tributa menos que la segunda, la segunda no tributa
menos que la primera. -/
theorem comparaCuotaGeneral_antisimetrica (p q : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat)
    (h : comparaCuotaGeneral p q blg descendientes menoresDeTres = .primeraMenor) :
    comparaCuotaGeneral q p blg descendientes menoresDeTres = .segundaMenor := by
  have hlt := (comparaCuotaGeneral_primeraMenor p q blg descendientes menoresDeTres).mp h
  have hnlt : ¬ cuotaGeneralDeLaUnidadFamiliar q blg descendientes menoresDeTres <
      cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres :=
    Nat.not_lt.mpr (Nat.le_of_lt hlt)
  have hne : ¬ (cuotaGeneralDeLaUnidadFamiliar q blg descendientes menoresDeTres =
      cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres) := Nat.ne_of_gt hlt
  simp [comparaCuotaGeneral, hnlt, hne]

/-- Mejor de dos candidatos para la lista de comunidades: se queda con el de menor cuota y, en caso de
empate, con el que ya estaba en el acumulador. -/
def mejorDe (actual : Option (ComunidadAutonoma × Centimos)) (p : ParametrosIRPFAutonomico)
    (blg : Centimos) (descendientes menoresDeTres : Nat) :
    Option (ComunidadAutonoma × Centimos) :=
  match actual with
  | none => some (p.comunidad, cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres)
  | some (c, q) =>
      if cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres < q then
        some (p.comunidad, cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres)
      else some (c, q)

/-- Comunidad de la lista con la cuota íntegra general autonómica más baja para una base y una unidad
familiar, con el importe de esa cuota. -/
def comunidadConLaCuotaMenor : List ParametrosIRPFAutonomico → Centimos → Nat → Nat →
    Option (ComunidadAutonoma × Centimos)
  | [], _, _, _ => none
  | p :: ps, blg, descendientes, menoresDeTres =>
      let cuotaP := cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres
      match comunidadConLaCuotaMenor ps blg descendientes menoresDeTres with
      | none => some (p.comunidad, cuotaP)
      | some (c, q) => if cuotaP ≤ q then some (p.comunidad, cuotaP) else some (c, q)

/-- La comunidad que devuelve el comparador es una de las comparadas: el mínimo se elige entre los
miembros de la lista y no se inventa ninguno. -/
theorem comunidadConLaCuotaMenor_esDeLaLista (ps : List ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) :
    ∀ (c : ComunidadAutonoma) (q : Centimos),
      comunidadConLaCuotaMenor ps blg descendientes menoresDeTres = some (c, q) →
        ∃ p ∈ ps, p.comunidad = c := by
  induction ps with
  | nil =>
    intro c q h
    simp [comunidadConLaCuotaMenor] at h
  | cons p ps ih =>
    intro c q h
    cases hcola : comunidadConLaCuotaMenor ps blg descendientes menoresDeTres with
    | none =>
      simp only [comunidadConLaCuotaMenor, hcola, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, _⟩ := h
      exact ⟨p, List.mem_cons_self, rfl⟩
    | some x =>
      obtain ⟨c', q'⟩ := x
      simp only [comunidadConLaCuotaMenor, hcola] at h
      split at h
      · simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, _⟩ := h
        exact ⟨p, List.mem_cons_self, rfl⟩
      · simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        obtain ⟨p', hp', hcomunidad⟩ := ih c' q' hcola
        exact ⟨p', List.mem_cons_of_mem p hp', hcomunidad⟩

/-- Si el comparador no devuelve ninguna comunidad es porque la lista está vacía. -/
theorem comunidadConLaCuotaMenor_none_deListaVacia :
    ∀ (ps : List ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat),
      comunidadConLaCuotaMenor ps blg descendientes menoresDeTres = none → ps = [] := by
  intro ps
  induction ps with
  | nil => intro blg descendientes menoresDeTres _; rfl
  | cons p ps ih =>
    intro blg descendientes menoresDeTres h
    cases hcola : comunidadConLaCuotaMenor ps blg descendientes menoresDeTres with
    | none => simp [comunidadConLaCuotaMenor, hcola] at h
    | some x =>
      obtain ⟨c', q'⟩ := x
      simp only [comunidadConLaCuotaMenor, hcola] at h
      split at h <;> simp at h

/-- [LIRPF 74.1.2.º] La comunidad que devuelve el comparador es la que menos tributa de la lista:
ninguna otra de las comparadas tiene una cuota íntegra general autonómica menor, cada una con su propio
mínimo personal y familiar. -/
theorem comunidadConLaCuotaMenor_esLaDeMenorCuota :
    ∀ (ps : List ParametrosIRPFAutonomico) (blg : Centimos) (descendientes menoresDeTres : Nat)
      (c : ComunidadAutonoma) (q : Centimos),
      comunidadConLaCuotaMenor ps blg descendientes menoresDeTres = some (c, q) →
        ∀ p ∈ ps, q ≤ cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres := by
  intro ps
  induction ps with
  | nil =>
    intro blg descendientes menoresDeTres c q h
    simp [comunidadConLaCuotaMenor] at h
  | cons p ps ih =>
    intro blg descendientes menoresDeTres c q h p' hp'
    cases hcola : comunidadConLaCuotaMenor ps blg descendientes menoresDeTres with
    | none =>
      have hps : ps = [] :=
        comunidadConLaCuotaMenor_none_deListaVacia ps blg descendientes menoresDeTres hcola
      subst hps
      simp only [comunidadConLaCuotaMenor, Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      simp only [List.mem_singleton] at hp'
      rw [hp']
      exact Nat.le_refl _
    | some x =>
      obtain ⟨c', q'⟩ := x
      simp only [comunidadConLaCuotaMenor, hcola] at h
      split at h
      next hle =>
        simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        rcases List.mem_cons.mp hp' with rfl | hmem
        · exact Nat.le_refl _
        · exact Nat.le_trans hle (ih blg descendientes menoresDeTres c' q' hcola p' hmem)
      next hle =>
        simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨rfl, rfl⟩ := h
        rcases List.mem_cons.mp hp' with rfl | hmem
        · exact Nat.le_of_lt (Nat.lt_of_not_le hle)
        · exact ih blg descendientes menoresDeTres c' q' hcola p' hmem

/-- El comparador sobre la lista vacía no devuelve ninguna comunidad. -/
theorem comunidadConLaCuotaMenor_vacia (blg : Centimos) (descendientes menoresDeTres : Nat) :
    comunidadConLaCuotaMenor [] blg descendientes menoresDeTres = none := rfl

/-- El comparador sobre una sola comunidad devuelve esa comunidad con su cuota. -/
theorem comunidadConLaCuotaMenor_deUna (p : ParametrosIRPFAutonomico) (blg : Centimos)
    (descendientes menoresDeTres : Nat) :
    comunidadConLaCuotaMenor [p] blg descendientes menoresDeTres =
      some (p.comunidad, cuotaGeneralDeLaUnidadFamiliar p blg descendientes menoresDeTres) := by
  simp [comunidadConLaCuotaMenor]

/-! ## La comparación de las cinco comunidades

Los casos siguientes fijan resultados concretos del comparador para las cinco parametrizaciones, con
un descendiente y con dos descendientes —uno de ellos menor de tres años—, de modo que el kernel
comprueba la comparación y no solo la aritmética. -/

/-- [LIRPF 74.1.2.º], [Madrid 1], [Cataluña 611-1] Con 30.000 € de base liquidable general y un
descendiente, Madrid tributa 2.421,67 € y Cataluña 2.899,75 €: Madrid tributa menos. -/
theorem madridTributaMenosQueCataluna :
    LaCuotaEsMenorQue parametrosMadrid parametrosCataluna (euros 30000) 1 0 := by decide

/-- [LIRPF 74.1.2.º], [Madrid 1], [Valencia 2] Con 30.000 € de base general y un descendiente, Madrid
tributa menos que la Comunidad Valenciana, cuya escala llega al 29,50 %: 2.421,67 € frente a 2.692,95 €. -/
theorem madridTributaMenosQueValencia :
    LaCuotaEsMenorQue parametrosMadrid parametrosValencia (euros 30000) 1 0 := by decide

/-- [LIRPF 74.1.2.º], [Galicia 4], [Galicia 4 bis], [Andalucía 23] Con 30.000 € y un descendiente,
Galicia tributa menos que Andalucía: con el mínimo gallego del art. 4 bis —5.789 € más los 2.503 € del
primer descendiente, 8.292 €— la cuota es 2.694,87 €, frente a los 2.753,50 € de Andalucía. -/
theorem galiciaTributaMenosQueAndalucia :
    LaCuotaEsMenorQue parametrosGalicia parametrosAndalucia (euros 30000) 1 0 := by decide

/-- [Galicia 4 bis] El mínimo personal y familiar gallego de un contribuyente con un descendiente es
8.292 €: los 5.789 € del mínimo del contribuyente más los 2.503 € del primer descendiente. -/
theorem minimoFamiliarDeUnDescendienteEnGalicia :
    parametrosGalicia.minimoPersonalYFamiliarAutonomico 1 0 = euros 8292 := by decide

/-- [LIRPF 74.1.2.º], [Galicia 4], [Galicia 4 bis] Con 30.000 € de base liquidable general y un
descendiente, la cuota íntegra general autonómica gallega con ese mínimo legal de 8.292 € es
2.694,87 €. -/
theorem cuotaGallegaConUnDescendiente :
    cuotaGeneralDeLaUnidadFamiliar parametrosGalicia (euros 30000) 1 0 = eurosConCentimos 2694 87 := by
  decide

/-- [LIRPF 74.1.2.º] La cuota íntegra general autonómica de Madrid con 30.000 € y un descendiente es
2.421,67 €, y la de Cataluña 2.899,75 €. -/
theorem cuotasConUnDescendiente :
    cuotaGeneralDeLaUnidadFamiliar parametrosMadrid (euros 30000) 1 0 = eurosConCentimos 2421 67
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosCataluna (euros 30000) 1 0 =
          eurosConCentimos 2899 75 := by decide

/-- [LIRPF 74.1.2.º] La cuota catalana es mayor que la madrileña porque Cataluña no eleva el mínimo
del contribuyente y su escala arranca en el 9,50 % con un primer tramo más corto. -/
theorem laDiferenciaConCatalunaEsElMinimoYLaEscala :
    cuotaGeneralDeLaUnidadFamiliar parametrosCataluna (euros 30000) 1 0 -
        cuotaGeneralDeLaUnidadFamiliar parametrosMadrid (euros 30000) 1 0 =
      eurosConCentimos 478 08 := by decide

/-- [LIRPF 74.1.2.º] Con 24.000 € de base general y un descendiente, Madrid es la comunidad más barata
de las cinco y su cuota es 1.653,67 €. -/
theorem madridEsLaMasBarataConUnDescendiente :
    comunidadConLaCuotaMenor lasCincoComunidades (euros 24000) 1 0 =
      some (ComunidadAutonoma.madrid, eurosConCentimos 1653 67) := by decide

/-- [LIRPF 74.1.2.º] Con 30.000 € de base general y dos descendientes, uno de ellos menor de tres años,
Madrid sigue siendo la comunidad más barata de las cinco. -/
theorem madridEsLaMasBarataConDosDescendientes :
    comunidadConLaCuotaMenor lasCincoComunidades (euros 30000) 2 1 =
      some (ComunidadAutonoma.madrid, eurosConCentimos 1896 31) := by decide

/-- [LIRPF 74.1.2.º] Con 60.000 € de base general y un descendiente, Madrid es la más barata y su cuota
es 7.475,15 €. -/
theorem madridEsLaMasBarataConSesentaMil :
    comunidadConLaCuotaMenor lasCincoComunidades (euros 60000) 1 0 =
      some (ComunidadAutonoma.madrid, eurosConCentimos 7475 15) := by decide

/-- [LIRPF 74.1.2.º] Con 150.000 € de base general y un descendiente, la comunidad más barata de las
cinco sigue siendo Madrid, con 25.925,15 €, y la más cara es la Comunidad Valenciana, con 32.662,95 €. -/
theorem madridEsLaMasBarataYValenciaLaMasCara :
    comunidadConLaCuotaMenor lasCincoComunidades (euros 150000) 1 0 =
        some (ComunidadAutonoma.madrid, eurosConCentimos 25925 15)
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosValencia (euros 150000) 1 0 =
          eurosConCentimos 32662 95 := by decide

/-- [LIRPF 74.1.2.º] La comunidad más barata de las cinco no cambia al aumentar de un descendiente a
dos: el orden de las cuotas es el mismo con las dos unidades familiares. -/
theorem elOrdenSeMantieneConDosDescendientes :
    (comunidadConLaCuotaMenor lasCincoComunidades (euros 30000) 1 0).map (·.1) =
      (comunidadConLaCuotaMenor lasCincoComunidades (euros 30000) 2 0).map (·.1) := by decide

example : comparaCuotaGeneral parametrosMadrid parametrosCataluna (euros 30000) 0 0 =
    ComparacionCuota.primeraMenor := by decide
example : comparaCuotaGeneral parametrosMadrid parametrosMadrid (euros 30000) 0 0 =
    ComparacionCuota.iguales := by decide
example : ¬ LaCuotaEsMenorQue parametrosCataluna parametrosMadrid (euros 30000) 0 0 := by decide
example : (comunidadConLaCuotaMenor lasCincoComunidades (euros 12000) 0 0) =
    some (ComunidadAutonoma.madrid, eurosConCentimos 513 69) := by decide
example : TablaCoherenteConRedondeo parametrosMadrid := by decide
example : TablaCoherenteConRedondeo parametrosGalicia := by decide
example : TablaExacta parametrosCataluna := by decide
example : TablaExacta parametrosAndalucia := by decide
example : TablaExacta parametrosValencia := by decide
example : ¬ TablaExacta parametrosMadrid := by decide

/-! ## Propuestas para el núcleo

`ComunidadAutonoma` vive hoy en `LeyEspanola/FinanciacionCCAA/Tipos.lean`. Este módulo lo importa y lo
usa tal cual, porque duplicar la lista de comunidades en `Territorial/` rompería la comparación entre
módulos. Como ya lo usan dos árboles (`FinanciacionCCAA/` y `Territorial/`), el sitio que le
corresponde según la regla 7 de `AGENTS.md` es `Nucleo/`: conviene moverlo a un `Nucleo/CCAA.lean` del
que importen los dos. Mientras no se haga, este módulo mantiene la dependencia de
`LeyEspanola.FinanciacionCCAA.Tipos`, que no crea ciclo de imports.

`MasGravosaQue` y `aplicarEscala_go_masGravosa` no dicen nada de una comunidad concreta: comparan dos
tablas escalonadas cualesquiera y son, por tanto, lemas sobre `aplicarEscala`. Su sitio es
`LeyEspanola/IRPF/CuotaYEscalas.lean`, junto a `aplicarEscala_en_tramo` y `escalaCoherente`, del que este
módulo ya importa. Se dejan aquí porque la regla 1 de `AGENTS.md` no permite editar ese árbol desde esta
tarea; cuando se muevan, la comparación de la escala valenciana los importará sin cambiar de significado.
-/

end LeyEspanola.Territorial.IRPFAutonomico
