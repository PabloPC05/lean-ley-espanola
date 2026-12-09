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
  tributos cedidos por el Estado (`BOCM-m-2010-90068`), arts. 1, 2, 2 bis y 4, en la redacción de la
  Ley 13/2023, de 15 de diciembre (`BOCM` de 21 de diciembre de 2023), aplicable a los períodos
  impositivos iniciados desde el 1 de enero de 2023.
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
  restantes tributos cedidos (`BOE-A-1998-8202`), arts. 2, 2 bis y 4.

Formalizado:

* el vocabulario de la capa autonómica: la clase de deducción autonómica (`ClaseDeduccion`) y la
  deducción parametrizada (`DeduccionAutonomica`) con cuantía por unidad, número de unidades,
  porcentaje sobre el gasto y límite;
* la estructura `ParametrosIRPFAutonomico`: comunidad, ejercicio, escala autonómica general
  (una `List TramoEscala`), mínimo del contribuyente, incrementos por edad, mínimos por descendientes
  por orden, incremento por menor de tres años y deducciones típicas. Los incrementos por edad entran
  con la regla de edad compartida con el gravamen estatal (`Minimos.edadDelIncrementoCon`), porque el
  art. 46.2.e) de la Ley 22/2009 veda a la comunidad regular los conceptos ni las normas de aplicación
  de los mínimos del art. 61 de la LIRPF: solo puede mover las cuantías (art. 46.1.a);
* el mínimo personal y familiar autonómico que resulta de esos parámetros y la cuota íntegra
  autonómica en la doble operación del art. 74.1.2.º de la LIRPF —escala sobre la base y escala sobre
  la parte de la base que corresponde al mínimo—, con la escala del ahorro del art. 76;
* las cinco parametrizaciones verificadas: Madrid ([Madrid 1], [Madrid 2], [Madrid 2 bis], [Madrid 4]),
  Galicia ([Galicia 4], [Galicia 4 bis], [Galicia 5]), Cataluña ([Cataluña 611-1], [Cataluña 611-2],
  [Cataluña 612-1]), Andalucía ([Andalucía 11], [Andalucía 23], [Andalucía 23 bis]) y Comunidad
  Valenciana ([Valencia 2], [Valencia 2 bis], [Valencia 4]), con la comunidad y el ejercicio 2025;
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
* Los mínimos por ascendientes y por discapacidad que Madrid ([Madrid 2 ter] y [Madrid 2 quáter]) y la
  Comunidad Valenciana ([Valencia 2 bis] 3 y 4) también sustituyen no se parametrizan: el mínimo
  personal y familiar autonómico de este módulo es el del contribuyente más el de descendientes.
  Caso: un contribuyente de 80 años con un ascendiente a su cargo se modela con el incremento por
  edad (no con el mínimo por ascendientes valenciano de 1.265 € más 1.540 €).
  Fuente: [Madrid 2 ter] y [Madrid 2 quáter], que regulan esos dos mínimos en el texto refundido
  madrileño, y [Valencia 2 bis], apartados 3 y 4.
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

- [Madrid 2 ter], [Madrid 2 quáter], [Valencia 2 bis] 3 y 4 no formalizados: los mínimos por
  ascendientes y por discapacidad autonómicos se citan en la simplificación anterior y quedan fuera
  del mínimo personal y familiar que aquí se calcula.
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
escala autonómica general del art. 74.1.1.º de la LIRPF, los mínimos con los que el art. 46.1.a) de la
Ley 22/2009 permite sustituir los estatales y las deducciones típicas de la comunidad. -/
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

/-- Mínimo personal y familiar del gravamen autonómico: el del contribuyente más el de descendientes,
con el que el art. 74.1.2.º de la LIRPF minora la escala aplicada a la base. -/
def ParametrosIRPFAutonomico.minimoPersonalYFamiliarAutonomico (p : ParametrosIRPFAutonomico)
    (descendientes menoresDeTres : Nat) : Centimos :=
  p.minimoContribuyente + p.minimoPorDescendientesAutonomico descendientes menoresDeTres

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

/-- [Ley22/2009 46.2.e)] [LIRPF 57.2] El umbral de edad es el mismo en las dos capas: el que da la regla
compartida de `Minimos`, sin que la comunidad pueda desplazarlo, porque el art. 46.2.e) de la Ley 22/2009
le veda regular las normas de aplicación del art. 61. -/
theorem elUmbralDeEdadEsElMismoEnLasDosCapas (umbral : Nat) (c : Minimos.Criterios := {}) :
    Minimos.edadDelIncremento umbral c =
      Minimos.edadDelIncrementoCon c.incrementoDesdeEdadCumplida umbral :=
  rfl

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

/-- [Valencia 2] Escala autonómica de la Comunidad Valenciana aplicable a la base liquidable general
(art. 2 de la Ley 13/1997, vigente desde el ejercicio 2003): once tramos del 8,80 % al 29,35 %, que es
la escala autonómica con el tipo marginal máximo más alto de las cinco.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0 | 0 | 12.000 | 8,80 |
| 12.000 | 1.056 | 10.000 | 11,70 |
| 22.000 | 2.226 | 10.000 | 14,60 |
| 32.000 | 3.686 | 10.000 | 17,00 |
| 42.000 | 5.386 | 10.000 | 19,40 |
| 52.000 | 7.326 | 10.000 | 21,90 |
| 62.000 | 9.516 | 10.000 | 24,40 |
| 72.000 | 11.956 | 28.000 | 26,10 |
| 100.000 | 19.264 | 50.000 | 27,35 |
| 150.000 | 32.939 | 50.000 | 28,35 |
| 200.000 | 47.114 | En adelante | 29,35 | -/
def escalaAutonomicaValencia : List TramoEscala :=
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

/-! ## Parametrizaciones verificadas (ejercicio 2025) -/

/-- [Madrid 1], [Madrid 2], [Madrid 2 bis], [Madrid 4] Parámetros de la Comunidad de Madrid para 2025,
con el texto refundido madrileño en la redacción de la Ley 13/2023, de 15 de diciembre: escala del
8,50 % al 20,50 %, mínimo del contribuyente de 5.956,65 € (1.234,26 € más a partir de 65 años y otros
1.502,58 € a partir de 75), mínimos por descendientes de 2.575,85 €, 2.897,83 €, 4.400 € y 4.950 €, con
3.005,16 € más por menor de tres años, y deducción por nacimiento o adopción de 721,70 € por hijo
durante el período impositivo y los dos siguientes. -/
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
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := eurosConCentimos 721 70 } ] }

/-- [Galicia 4], [Galicia 4 bis], [Galicia 5] Parámetros de Galicia para 2025: escala del 9 % al
22,50 %, mínimo del contribuyente de 5.789 € (1.199 € más a partir de 65 años y otros 1.460 € a partir
de 75), mínimos por descendientes de 2.503 €, 2.816 €, 4.172 € y 4.694 €, con 2.920 € más por menor de
tres años, y deducción por nacimiento o adopción de 300 € (360 € si la base imponible menos los mínimos
no pasa de 22.000 €, 1.200 € por el segundo hijo y 2.400 € por el tercero y siguientes) más la deducción
de 250 € por dos descendientes o por familia numerosa de hasta dos hijos. -/
def parametrosGalicia : ParametrosIRPFAutonomico :=
  { comunidad := .galicia
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaGalicia
    minimoContribuyente := euros 5789
    incrementoMayorDe65 := euros 1199
    incrementoMayorDe75 := euros 1460
    minimoPorDescendientesPorOrden := [euros 2503, euros 2816, euros 4172, euros 4694]
    incrementoMenorDeTres := euros 2920
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 300 }
      , { clase := .familiaNumerosa, importePorUnidad := euros 250 } ] }

/-- [Cataluña 611-1], [Cataluña 611-2], [Cataluña 612-1], [Cataluña 612-2] Parámetros de Cataluña para
2025: escala del 9,50 % al 25,50 %, mínimo del contribuyente de 5.550 € —el art. 611-2 no lo eleva—,
mínimos por descendientes del art. 58 de la LIRPF sin especialidad, deducción por nacimiento o adopción
de 300 € en declaración conjunta o de familia monoparental y 150 € por progenitor en individual, y
deducción por viudedad de 150 €. -/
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
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 300 }
      , { clase := .viudedad, importePorUnidad := euros 150 } ] }

/-- [Andalucía 11], [Andalucía 23], [Andalucía 23 bis] Parámetros de Andalucía para 2025, con la escala
y los mínimos del Decreto-ley 7/2022: escala del 9,50 % al 22,50 %, mínimo del contribuyente de
5.790 € (1.200 € más a partir de 65 años y otros 1.460 € a partir de 75), mínimos por descendientes de
2.510 €, 2.820 €, 4.170 € y 4.700 €, con 2.920 € más por menor de tres años, y deducción por nacimiento
o adopción de 200 € por hijo (400 € en municipios con problemas de despoblación). -/
def parametrosAndalucia : ParametrosIRPFAutonomico :=
  { comunidad := .andalucia
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaAndalucia
    minimoContribuyente := euros 5790
    incrementoMayorDe65 := euros 1200
    incrementoMayorDe75 := euros 1460
    minimoPorDescendientesPorOrden := [euros 2510, euros 2820, euros 4170, euros 4700]
    incrementoMenorDeTres := euros 2920
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 200 } ] }

/-- [Valencia 2], [Valencia 2 bis], [Valencia 4] Parámetros de la Comunidad Valenciana para 2025:
escala del 8,80 % al 29,35 %, mínimo del contribuyente de 6.105 € (1.265 € más a partir de 65 años y
otros 1.540 € a partir de 75), mínimos por descendientes de 2.640 €, 2.970 €, 4.400 € y 4.950 €, con
3.080 € más por menor de tres años, y deducción por nacimiento o adopción de 600 € por el primer hijo,
750 € por el segundo y 900 € por el tercero y siguientes. -/
def parametrosValencia : ParametrosIRPFAutonomico :=
  { comunidad := .comunitatValenciana
    ejercicio := 2025
    escalaGeneral := escalaAutonomicaValencia
    minimoContribuyente := euros 6105
    incrementoMayorDe65 := euros 1265
    incrementoMayorDe75 := euros 1540
    minimoPorDescendientesPorOrden := [euros 2640, euros 2970, euros 4400, euros 4950]
    incrementoMenorDeTres := euros 3080
    deducciones :=
      [ { clase := .nacimientoOAdopcion, importePorUnidad := euros 600 } ] }

/-- Las cinco comunidades parametrizadas, en el orden en que las compara el módulo. -/
def lasCincoComunidades : List ParametrosIRPFAutonomico :=
  [parametrosMadrid, parametrosGalicia, parametrosCataluna, parametrosAndalucia, parametrosValencia]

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
el de sus descendientes. -/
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

/-- [Valencia 2] La tabla valenciana coincide exactamente con la aritmética de sus tramos. -/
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

/-- [Valencia 2] Los tipos marginales de la escala valenciana son el 8,80 %, el 11,70 %, el 14,60 %, el
17 %, el 19,40 %, el 21,90 %, el 24,40 %, el 26,10 %, el 27,35 %, el 28,35 % y el 29,35 %. -/
theorem tiposDeLaEscalaValencia :
    tiposMarginales escalaAutonomicaValencia = [880, 1170, 1460, 1700, 1940, 2190, 2440, 2610, 2735, 2835, 2935] := by
  decide

/-- Madrid tiene el tipo marginal mínimo más bajo de las cinco escalas (8,50 %) y también el máximo
más bajo (20,50 %), mientras que la Comunidad Valenciana tiene el más alto (29,35 %); Andalucía y
Cataluña comparten el 9,50 % de su primer tramo. -/
theorem maximosMarginales :
    (tiposMarginales escalaAutonomicaMadrid).getLast? = some 2050
      ∧ (tiposMarginales escalaAutonomicaValencia).getLast? = some 2935
      ∧ (tiposMarginales escalaAutonomicaMadrid).head? = some 850 := by decide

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
sobre el importe del mínimo personal y familiar. -/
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
tributa menos que la Comunidad Valenciana, cuya escala llega al 29,35 %. -/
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
cinco sigue siendo Madrid, con 25.925,15 €, y la más cara es la Comunidad Valenciana. -/
theorem madridEsLaMasBarataYValenciaLaMasCara :
    comunidadConLaCuotaMenor lasCincoComunidades (euros 150000) 1 0 =
        some (ComunidadAutonoma.madrid, eurosConCentimos 25925 15)
      ∧ cuotaGeneralDeLaUnidadFamiliar parametrosValencia (euros 150000) 1 0 =
          eurosConCentimos 32169 44 := by decide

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
-/

end LeyEspanola.Territorial.IRPFAutonomico
