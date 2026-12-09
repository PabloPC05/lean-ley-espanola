import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.BaseImponibleYLiquidable
import LeyEspanola.IRPF.CuotaYEscalas
import LeyEspanola.IRPF.Minimos

/-!
# Título IX de la LIRPF: tributación familiar (arts. 82 a 84)

Formalización del Título IX de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las
Personas Físicas (LIRPF), sobre el texto consolidado del BOE que está en
`fuentes/es/BOE-A-2006-20764.md`, líneas 2858-2923 (arts. 82 a 84).

Se formaliza:

* [LIRPF 82.1] las dos modalidades de unidad familiar: la 1.ª (los cónyuges no separados legalmente y, si
  los hay, los hijos menores que no vivan independientes con consentimiento de los padres y los mayores de
  edad incapacitados judicialmente sujetos a patria potestad prorrogada o rehabilitada) y la 2.ª (en los
  casos de separación legal o cuando no exista vínculo matrimonial, el padre o la madre y todos los hijos
  que convivan con uno u otro y reúnan los requisitos de la regla 1.ª);
* [LIRPF 82.2] la exclusividad: nadie puede formar parte de dos unidades familiares al mismo tiempo;
* [LIRPF 82.3] la fecha de determinación de los miembros: la situación existente a 31 de diciembre;
* [LIRPF 83.1] la opción por la tributación conjunta en cualquier período impositivo, siempre que todos los
  miembros sean contribuyentes, y que no vincula para los períodos sucesivos;
* [LIRPF 83.2] que la opción abarque a la totalidad de los miembros (si uno presenta declaración
  individual, los restantes usan el mismo régimen), que no pueda modificarse respecto del mismo período
  una vez finalizado el plazo reglamentario de declaración y que, en caso de falta de declaración, se
  tribute individualmente salvo opción expresa en el plazo de 10 días desde el requerimiento;
* [LIRPF 84.1] que la tributación conjunta aplique las reglas generales del impuesto (determinación de la
  renta, de las bases imponible y liquidable y de la deuda) con las especialidades de este título;
* [LIRPF 84.2] que los importes y límites cuantitativos de la tributación individual se apliquen en
  idéntica cuantía, sin elevación ni multiplicación por el número de miembros;
* [LIRPF 84.2.1.º] que los límites máximos de reducción de los arts. 52, 53 y 54 y de la disposición
  adicional undécima se apliquen individualmente a cada partícipe o mutualista;
* [LIRPF 84.2.2.º] que el importe del mínimo del contribuyente del art. 57.1 (5.550 €) se aplique una sola
  vez, se cuantifique con las circunstancias personales (edad del art. 57.2 y discapacidad del art. 60.1)
  de cada cónyuge y en ningún caso proceda por los hijos;
* [LIRPF 84.2.3.º] la reducción de 3.400 € anuales de la modalidad 1.ª, aplicada en primer lugar a la base
  imponible general y el remanente a la base imponible del ahorro, sin que ninguna pueda resultar negativa;
* [LIRPF 84.2.4.º] la reducción de 2.150 € anuales de la modalidad 2.ª, con la misma mecánica, y su
  exclusión cuando el contribuyente convive con el padre o la madre de alguno de los hijos que forman
  parte de su unidad familiar;
* [LIRPF 84.3] y [LIRPF 84.4] la compensación en la tributación conjunta de las pérdidas patrimoniales y
  las bases liquidables generales negativas no compensadas en períodos de tributación individual, y su
  atribución en la tributación individual posterior conforme a las reglas de individualización de rentas;
* [LIRPF 84.5] la acumulación de las rentas de todos los miembros que optaron por la tributación conjunta;
* [LIRPF 84.6] la sujeción conjunta y solidaria de todos los miembros y su derecho a prorratear la deuda
  según la parte de renta sujeta de cada uno.

Estructura del modelo: `Persona` recoge los hechos del art. 82.1 que deciden la pertenencia a la unidad
familiar; `Hogar` la compone con los convivientes que no son miembros, que es lo que necesita la exclusión
del art. 84.2.4.º; las bases y los importes van en céntimos (`Centimos` de `Tipos`) para que todo se
compruebe con `decide`.

Interpretación: la regla 1.ª del art. 82.1 no exige comprobar la convivencia de los hijos menores; solo
excluye a «los que, con el consentimiento de los padres, vivan independientes de éstos», y esa exclusión es
la que aplica `Persona.cumpleRequisitosHijo`. La convivencia solo se comprueba en la modalidad 2.ª, donde
el texto la exige expresamente («todos los hijos que convivan con uno u otro»).
Caso: un hijo de 10 años interno en un colegio lejos del domicilio familiar sigue integrando la unidad
familiar del matrimonio; si la regla 1.ª exigiera convivencia, quedaría fuera.
Fuente: LIRPF art. 82.1.1.ª.a y art. 82.1.2.ª, texto consolidado
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764).

Interpretación: el art. 82.1.1.ª.b dice «hijos mayores de edad incapacitados judicialmente sujetos a patria
potestad prorrogada o rehabilitada». El modelo los describe con dos marcas
(`incapacitadoJudicialmente` y `patriaPotestadProrrogada`), que representan igual cualquier otra
terminología con que la ley civil designe el apoyo a la persona mayor que sigue sujeta a la potestad de sus
padres.
Caso: un hijo de 30 años con patria potestad prorrogada integra la unidad familiar del matrimonio; con 30
años y sin ella, no.
Fuente: LIRPF art. 82.1.1.ª.b, texto consolidado (BOE-A-2006-20764).

Simplificación: el ajuste del mínimo personal y familiar para el cálculo del gravamen autonómico que el
art. 84.2.2.º remite al art. 56.3 se recibe como parámetro (`ajusteAutonomico`), porque sus importes los
aprueba cada comunidad autónoma y el texto no fija cifra.
Caso: una comunidad autónoma que incremente el mínimo en 200 € lo pasa como parámetro; el modelo no fija
ninguna cifra por su cuenta.
Fuente: LIRPF art. 84.2.2.º y art. 56.3, que remite a la Ley 22/2009, de 18 de diciembre.

Simplificación: los 10 días del art. 83.2 se cuentan como días transcurridos desde el requerimiento, sin
distinguir naturales o hábiles.
Caso: requerimiento notificado el 20 de junio: en el modelo la opción manifestada el 30 de junio (diez días
después) es válida.
Fuente: LIRPF art. 83.2 («en el plazo de 10 días a partir del requerimiento»); el precepto no precisa el
cómputo, que en el derecho tributario general fija la Ley 58/2003, no incluida en `fuentes/`.

Simplificación: el prorrateo de la deuda del art. 84.6 se calcula con división entera truncada en céntimos,
de modo que los prorrateos pueden sumar algún céntimo menos que la cuota.
Caso: cuota de 100 céntimos entre tres miembros con rentas iguales: 33 céntimos cada uno y 1 céntimo sin
repartir.
Fuente: LIRPF art. 84.6 y, para el redondeo al céntimo, el art. 11 de la Ley 46/1998 que ya cita
`LeyEspanola/IRPF/Tipos.lean`.

No formalizado: ninguno del rango 82 a 84; todos los apartados se citan en las declaraciones que los
formalizan. Lo que el Título IX remite a otros artículos de la misma ley se formaliza en sus módulos
propios, que este importa y usa en vez de copiarlos: `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean`
(arts. 15 y 44 a 55 y disposición adicional undécima, con las reducciones y su orden del art. 50.1),
`LeyEspanola/IRPF/Minimos.lean` (arts. 56 a 61, con las cuantías del mínimo) y
`LeyEspanola/IRPF/CuotaYEscalas.lean` (arts. 62 a 66, con la escala general estatal).

Simplificación: el art. 84.2.3.º y el art. 84.2.4.º sitúan la reducción por tributación conjunta en la base
imponible «con carácter previo a las reducciones previstas en los artículos 51, 53 y 54 y en la disposición
adicional undécima». Este módulo la aplica sobre la base imponible que recibe y no modela el orden frente a
esas otras reducciones, cuyos límites y cuantías están en
`LeyEspanola/IRPF/BaseImponibleYLiquidable.lean`: la prioridad del precepto se traduce en que la reducción
conjunta se calcula sobre la base sin minorar y en que su remanente pasa a la base del ahorro antes de
aquellas.
Caso: base imponible general de 2.000 €, aportación de 1.500 € a un plan de pensiones (art. 51) y reducción
conjunta de 3.400 €: por el orden del precepto los 2.000 € de la base general los absorbe la reducción
conjunta, 1.400 € de remanente minoran la base del ahorro y la aportación al plan ya no reduce nada; con el
orden inverso la aportación absorbería 1.500 €, la reducción conjunta solo 500 € y pasarían 2.900 € al
ahorro.
Fuente: LIRPF arts. 84.2.3.º y 84.2.4.º, texto consolidado (BOE-A-2006-20764): «la base imponible, con
carácter previo a las reducciones previstas en los artículos 51, 53 y 54 y en la disposición adicional
undécima de esta Ley, se reducirá en 3.400 euros anuales».

Simplificación: [LIRPF 83.2] el art. 83.2 prohíbe modificar la opción «una vez finalizado el plazo
reglamentario de declaración», pero no fija ese plazo ni su cómputo: la Ley lo deja al desarrollo reglamentario
y el Reglamento del Impuesto, a su vez, a la orden ministerial que aprueba los modelos y establece «la forma,
lugar y plazos de su presentación». El modelo recibe el dato como hecho
(`Modificacion.trasElPlazoReglamentario`) y no lo calcula; el carácter estricto del precepto se mantiene, sin
margen para una modificación tardía del mismo período.
Caso: opción por la conjunta ejercitada en la declaración de 2025 y declaración individual presentada
después del plazo reglamentario de ese mismo período: no es admisible, porque el precepto no permite
modificar la opción del período una vez vencido el plazo.
Fuente: LIRPF art. 83.2, párrafo segundo, texto consolidado (BOE-A-2006-20764): «La opción ejercitada para
un período impositivo no podrá ser modificada con posterioridad respecto del mismo una vez finalizado el
plazo reglamentario de declaración», y art. 61.5 del Reglamento del Impuesto, aprobado por el Real Decreto
439/2007, de 30 de marzo (BOE-A-2007-6820): «El Ministro de Economía y Hacienda aprobará los modelos de
declaración y establecerá la forma, lugar y plazos de su presentación».

Simplificación: las cuantías del mínimo que el Título IX remite —los 5.550 € del art. 57.1, los incrementos
por edad del art. 57.2, el mínimo por discapacidad del art. 60.1 y la tabla del mínimo por descendientes del
art. 58.1— se toman de `LeyEspanola/IRPF/Minimos.lean`, que las formaliza, pero el art. 84.2.2.º necesita
el mínimo del contribuyente sin la edad incorporada: este módulo conserva `minimoDelContribuyente` como la
cuantía suelta del art. 57.1 (`Minimos.importeGeneralArt57`) y suma el incremento por edad de cada cónyuge
con `Minimos.incrementoPorEdad`, mientras que `Minimos.minimoDelContribuyente` recibe la edad como argumento
y da el mínimo de un contribuyente individual.
Caso: `TributacionConjunta.minimoDelContribuyente` vale 5.550 € y se aplica una sola vez por la unidad
familiar, mientras que `Minimos.minimoDelContribuyente 66` vale 6.700 € porque ya suma el incremento por
edad.
Fuente: LIRPF arts. 57.1, 57.2, 58.1 y 60.1, texto consolidado (BOE-A-2006-20764).
-/

namespace LeyEspanola.IRPF.TributacionConjunta

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 82.1.1.ª.a: ¿queda fuera de la unidad familiar el hijo menor que vive independiente de los
  padres **sin** su consentimiento? `false` = no queda fuera (lectura literal, adoptada), porque el
  precepto solo exceptúa a los que viven independientes «con el consentimiento de los padres»; `true` = sí
  queda fuera, porque la independencia de hecho excluye igual que la consentida.
  Caso: un hijo de 17 años que vive con su pareja desde marzo sin consentimiento de los padres: con `false`
  sigue integrando la unidad familiar y cuenta para la modalidad 1.ª; con `true`, no.
  Fuente: LIRPF art. 82.1.1.ª.a, texto consolidado (BOE-A-2006-20764). -/
  excluirMenorIndependienteSinConsentimiento : Bool := false

/-! ## Personas y modalidades de unidad familiar (art. 82.1) -/

/-- Hechos de una persona física que el art. 82.1 toma en consideración para decidir si forma parte de una
unidad familiar, más la marca de contribuyente del art. 83.1 y la de progenitor conviviente del
art. 84.2.4.º. -/
structure Persona where
  /-- Identificación de la persona (su número de identificación fiscal). -/
  id : Nat
  /-- [LIRPF 82.1.1.ª] Es cónyuge no separado legalmente del otro cónyuge de la unidad familiar. Un cónyuge
  separado legalmente no lo es y solo puede integrar la modalidad 2.ª. -/
  conyugeNoSeparado : Bool := false
  /-- [LIRPF 82.1.1.ª] Es hijo de un miembro de la unidad familiar. -/
  hijo : Bool := false
  /-- [LIRPF 82.1.1.ª.a] El hijo es menor de edad. -/
  menorDeEdad : Bool := false
  /-- [LIRPF 82.1.1.ª.a] El hijo menor vive independiente de sus padres con el consentimiento de éstos. -/
  viveIndependienteConConsentimiento : Bool := false
  /-- [LIRPF 82.1.1.ª.a] El hijo menor vive independiente de sus padres sin su consentimiento. -/
  viveIndependienteSinConsentimiento : Bool := false
  /-- [LIRPF 82.1.1.ª.b] El hijo, mayor de edad, está incapacitado judicialmente. -/
  incapacitadoJudicialmente : Bool := false
  /-- [LIRPF 82.1.1.ª.b] El hijo incapacitado está sujeto a patria potestad prorrogada o rehabilitada. -/
  patriaPotestadProrrogada : Bool := false
  /-- [LIRPF 82.1.2.ª] Es el padre o la madre de los hijos de la unidad familiar; en la modalidad 1.ª son
  los cónyuges y en la 2.ª el miembro que la encabeza. Marca también al conviviente que es el otro
  progenitor a efectos del art. 84.2.4.º. -/
  progenitor : Bool := false
  /-- [LIRPF 82.1.2.ª] El hijo convive con el progenitor de la unidad familiar. -/
  convive : Bool := false
  /-- [LIRPF 83.1] Es contribuyente del impuesto. -/
  contribuyente : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 82.1.1.ª] Requisitos que un hijo debe reunir para integrar la unidad familiar: ser menor de edad
y no vivir independiente con el consentimiento de los padres, o ser mayor de edad, estar incapacitado
judicialmente y sujeto a patria potestad prorrogada o rehabilitada. -/
def Persona.cumpleRequisitosHijo (p : Persona) (c : Criterios := {}) : Bool :=
  p.hijo &&
    ((p.menorDeEdad && !p.viveIndependienteConConsentimiento &&
        (!p.viveIndependienteSinConsentimiento || !c.excluirMenorIndependienteSinConsentimiento)) ||
      (!p.menorDeEdad && p.incapacitadoJudicialmente && p.patriaPotestadProrrogada))

/-- [LIRPF 82.1] Modalidades de unidad familiar. -/
inductive Modalidad where
  /-- [LIRPF 82.1.1.ª] Los cónyuges no separados legalmente y, si los hay, los hijos que reúnen los
  requisitos de la regla 1.ª. -/
  | primera
  /-- [LIRPF 82.1.2.ª] Separación legal o ausencia de vínculo matrimonial: el padre o la madre y todos los
  hijos que convivan con uno u otro y reúnan los requisitos de la regla 1.ª. -/
  | segunda
  deriving Repr, DecidableEq

/-- Miembros de la lista que son cónyuges no separados legalmente. -/
def conyuges (miembros : List Persona) : List Persona :=
  miembros.filter (·.conyugeNoSeparado)

/-- [LIRPF 82.1.1.ª] ¿Componen los miembros una unidad familiar de la modalidad 1.ª? Exige exactamente dos
cónyuges no separados legalmente y que los demás miembros sean hijos que reúnan los requisitos de la regla
1.ª. -/
def esModalidad1 (miembros : List Persona) (c : Criterios := {}) : Bool :=
  ((conyuges miembros).length == 2) &&
    miembros.all (fun p => p.conyugeNoSeparado || p.cumpleRequisitosHijo c)

/-- [LIRPF 82.1.2.ª] ¿Componen los miembros una unidad familiar de la modalidad 2.ª? No puede haber cónyuges
no separados legalmente, hay un solo progenitor y todos los demás miembros son hijos que reúnen los
requisitos de la regla 1.ª y conviven con él; la unidad exige al menos un hijo. -/
def esModalidad2 (miembros : List Persona) (c : Criterios := {}) : Bool :=
  ((conyuges miembros).length == 0) &&
    ((miembros.filter (·.progenitor)).length == 1) &&
    miembros.any (fun p => p.cumpleRequisitosHijo c && p.convive) &&
    miembros.all (fun p => p.progenitor || (p.cumpleRequisitosHijo c && p.convive))

/-- [LIRPF 82.1] Modalidad de unidad familiar que corresponde a una composición: `none` si la lista no forma
ninguna de las dos modalidades. -/
def modalidadDe (miembros : List Persona) (c : Criterios := {}) : Option Modalidad :=
  if esModalidad1 miembros c then some .primera
  else if esModalidad2 miembros c then some .segunda
  else none

/-- Composición de un hogar: los miembros de la unidad familiar y las demás personas que conviven con el
contribuyente sin formar parte de ella. -/
structure Hogar where
  /-- Miembros de la unidad familiar (art. 82.1). -/
  miembros : List Persona
  /-- Personas que conviven con el contribuyente sin integrar la unidad familiar; es el dato que necesita
  la exclusión del art. 84.2.4.º. -/
  convivientes : List Persona := []
  deriving Repr, DecidableEq

/-! ### Personas de ejemplo -/

/-- Cónyuge no separado legalmente. -/
def conyuge (id : Nat) : Persona :=
  { id := id, conyugeNoSeparado := true, progenitor := true }

/-- Hijo menor que convive con el progenitor. -/
def hijoMenor (id : Nat) : Persona :=
  { id := id, hijo := true, menorDeEdad := true, convive := true }

/-- Hijo mayor de edad incapacitado judicialmente y sujeto a patria potestad prorrogada. -/
def hijoMayorIncapacitado (id : Nat) : Persona :=
  { id := id, hijo := true, incapacitadoJudicialmente := true, patriaPotestadProrrogada := true,
    convive := true }

/-- Hijo mayor de edad sin incapacitación ni patria potestad prorrogada. -/
def hijoMayorDeEdad (id : Nat) : Persona :=
  { id := id, hijo := true, convive := true }

/-- Hijo menor que vive independiente con el consentimiento de los padres. -/
def hijoIndependienteConConsentimiento (id : Nat) : Persona :=
  { id := id, hijo := true, menorDeEdad := true, viveIndependienteConConsentimiento := true }

/-- Hijo menor que vive independiente sin el consentimiento de los padres. -/
def hijoIndependienteSinConsentimiento (id : Nat) : Persona :=
  { id := id, hijo := true, menorDeEdad := true, viveIndependienteSinConsentimiento := true }

/-- Progenitor que encabeza una unidad familiar de la modalidad 2.ª. -/
def progenitorSeparado (id : Nat) : Persona :=
  { id := id, progenitor := true }

/-- Matrimonio con dos hijos menores. -/
def matrimonioConDosHijos : List Persona :=
  [conyuge 1, conyuge 2, hijoMenor 3, hijoMenor 4]

/-- Unidad familiar monoparental: madre separada legalmente con un hijo menor. -/
def monoparental : List Persona := [progenitorSeparado 10, hijoMenor 11]

/-- Unidad familiar monoparental incompleta: la madre separada declara como miembros a ella y a un hijo
menor, y deja fuera de la lista a otro hijo menor que convive con ella. -/
def monoparentalConUnHijoFueraDeLaUnidad : Hogar :=
  { miembros := [progenitorSeparado 10, hijoMenor 11], convivientes := [hijoMenor 12] }

/-- [LIRPF 82.1.1.ª] Un matrimonio con dos hijos menores forma una unidad familiar de la modalidad 1.ª. -/
example : esModalidad1 matrimonioConDosHijos = true := by decide

/-- [LIRPF 82.1.1.ª] Un matrimonio sin hijos también: la regla 1.ª no exige hijos. -/
example : esModalidad1 [conyuge 1, conyuge 2] = true := by decide

/-- [LIRPF 82.1.1.ª] Un matrimonio con un hijo menor que vive independiente con consentimiento de los
padres es una unidad familiar de los dos cónyuges: si el hijo se computa como miembro, no lo es. -/
example : esModalidad1 [conyuge 1, conyuge 2, hijoIndependienteConConsentimiento 5] = false := by decide

/-- [LIRPF 82.1.1.ª.b] Un hijo mayor de edad incapacitado y sujeto a patria potestad prorrogada sí forma
parte de la unidad familiar del matrimonio; uno mayor de edad sin incapacitación, no. -/
example : esModalidad1 [conyuge 1, conyuge 2, hijoMayorIncapacitado 6] = true ∧
    esModalidad1 [conyuge 1, conyuge 2, hijoMayorDeEdad 7] = false := by decide

/-- [LIRPF 82.1.1.ª.a] Con la lectura literal, el hijo menor que vive independiente sin consentimiento de
los padres sigue integrando la unidad familiar; con el criterio contrario, no. -/
example : esModalidad1 [conyuge 1, conyuge 2, hijoIndependienteSinConsentimiento 8] = true ∧
    esModalidad1 [conyuge 1, conyuge 2, hijoIndependienteSinConsentimiento 8]
      { excluirMenorIndependienteSinConsentimiento := true } = false := by decide

/-- [LIRPF 82.1.2.ª] La madre separada legalmente con su hijo menor forma una unidad familiar de la
modalidad 2.ª, y no de la 1.ª. -/
example : esModalidad2 monoparental = true ∧ esModalidad1 monoparental = false := by decide

/-- [LIRPF 82.1.2.ª] Sin convivencia del hijo no hay unidad familiar de la modalidad 2.ª, y una persona sola
no forma ninguna unidad familiar. -/
example : esModalidad2 [progenitorSeparado 10, hijoMayorDeEdad 12] = false ∧
    esModalidad2 [progenitorSeparado 10] = false := by decide

/-- [LIRPF 82.1.2.ª] Con dos progenitores en la lista no hay modalidad 2.ª: la unidad solo admite uno. -/
example : esModalidad2 [progenitorSeparado 10, progenitorSeparado 13, hijoMenor 11] = false := by decide

/-- [LIRPF 82.1] La modalidad se deduce de la composición de la unidad familiar. -/
example : modalidadDe matrimonioConDosHijos = some .primera ∧
    modalidadDe monoparental = some .segunda ∧ modalidadDe [] = none := by decide

/-- [LIRPF 82.1] Las dos modalidades son excluyentes: la 1.ª exige dos cónyuges no separados legalmente y
la 2.ª ninguno, de modo que una composición no puede ser de las dos a la vez. -/
theorem lasModalidadesSonExcluyentes (miembros : List Persona) (c : Criterios)
    (h : esModalidad1 miembros c = true) : esModalidad2 miembros c = false := by
  unfold esModalidad1 at h
  rw [Bool.and_eq_true] at h
  obtain ⟨hconyuges, _⟩ := h
  have hlen : (conyuges miembros).length = 2 := by simpa using hconyuges
  unfold esModalidad2
  rw [hlen]
  rfl

/-- [LIRPF 82.1] Una unidad familiar de la modalidad 1.ª tiene exactamente dos cónyuges no separados
legalmente; ninguna otra composición produce esa modalidad. -/
theorem modalidadPrimeraExigeDosConyuges (miembros : List Persona) (c : Criterios)
    (h : modalidadDe miembros c = some .primera) : (conyuges miembros).length = 2 := by
  unfold modalidadDe at h
  by_cases h1 : esModalidad1 miembros c
  · unfold esModalidad1 at h1
    rw [Bool.and_eq_true] at h1
    simpa using h1.1
  · simp [h1] at h

/-! ## Exclusividad de la unidad familiar (art. 82.2) -/

/-- ¿Figura la persona en la lista de miembros? -/
def contiene (miembros : List Persona) (p : Persona) : Bool :=
  miembros.any (fun q => decide (q = p))

/-- ¿Comparten las dos composiciones algún miembro? -/
def hayMiembroCompartido (a b : List Persona) : Bool :=
  a.any (fun p => contiene b p)

/-- [LIRPF 82.2] Nadie puede formar parte de dos unidades familiares al mismo tiempo: dos composiciones del
mismo período impositivo son compatibles solo si no comparten ningún miembro. -/
def Compatibles (a b : List Persona) : Prop :=
  hayMiembroCompartido a b = false

instance (a b : List Persona) : Decidable (Compatibles a b) :=
  inferInstanceAs (Decidable (_ = false))

/-- [LIRPF 82.2] Compatibilidad de todas las unidades familiares de un mismo período impositivo. -/
def todasCompatibles : List (List Persona) → Bool
  | [] => true
  | u :: us => us.all (fun v => !hayMiembroCompartido u v) && todasCompatibles us

/-- [LIRPF 82.2] Dos matrimonios con hijos distintos son compatibles: ninguna persona está en las dos. -/
example : todasCompatibles [[conyuge 1, hijoMenor 2], [conyuge 3, hijoMenor 4]] = true := by decide

/-- [LIRPF 82.2] Si el mismo hijo figura en las dos unidades familiares, son incompatibles. -/
example : todasCompatibles [[conyuge 1, hijoMenor 2], [conyuge 3, hijoMenor 2]] = false := by decide

/-- [LIRPF 82.2] La comprobación de compatibilidad entre dos composiciones concretas. -/
example : Compatibles [conyuge 1, hijoMenor 2] [conyuge 3, hijoMenor 4] ∧
    ¬ Compatibles [conyuge 1, hijoMenor 2] [conyuge 1] := by decide

/-- Si la persona figura en la lista, la búsqueda la encuentra. -/
theorem contiene_de_mem (l : List Persona) (p : Persona) (h : p ∈ l) : contiene l p = true := by
  unfold contiene
  rw [List.any_eq_true]
  exact ⟨p, h, by simp⟩

/-- Un miembro común hace que las dos composiciones compartan miembro. -/
theorem hayMiembroCompartido_de_mem (p : Persona) (a b : List Persona) (ha : p ∈ a) (hb : p ∈ b) :
    hayMiembroCompartido a b = true := by
  unfold hayMiembroCompartido
  rw [List.any_eq_true]
  exact ⟨p, ha, contiene_de_mem b p hb⟩

/-- [LIRPF 82.2] Nadie puede formar parte de dos unidades familiares al mismo tiempo: dos composiciones con
un miembro común no son compatibles, sea cual sea el resto de su composición. -/
theorem nadieFormaParteDeDosUnidades (p : Persona) (a b : List Persona) (ha : p ∈ a) (hb : p ∈ b) :
    ¬ Compatibles a b := by
  unfold Compatibles
  rw [hayMiembroCompartido_de_mem p a b ha hb]
  exact Bool.noConfusion

/-- [LIRPF 82.2] Con dos unidades familiares, la comprobación `todasCompatibles` reproduce la regla: es
falsa en cuanto comparten un miembro. -/
theorem dosUnidadesConMiembroComunSonIncompatibles (p : Persona) (a b : List Persona)
    (ha : p ∈ a) (hb : p ∈ b) : todasCompatibles [a, b] = false := by
  unfold todasCompatibles
  simp [hayMiembroCompartido_de_mem p a b ha hb]

/-! ## Fecha de determinación de los miembros (art. 82.3) -/

/-- [LIRPF 82.3] Fecha a la que se atiende para determinar los miembros de la unidad familiar: el 31 de
diciembre del año del período impositivo. -/
def fechaDeDeterminacion (anio : Nat) : Fecha :=
  ⟨anio, 12, 31⟩

/-- [LIRPF 82.3] Situación de la unidad familiar a lo largo del año: los miembros que la integran en cada
fecha. -/
structure EvolucionAnual where
  /-- Miembros de la unidad familiar en cada fecha. -/
  miembrosEn : Fecha → List Persona

/-- [LIRPF 82.3] Miembros de la unidad familiar del período impositivo: los de la situación existente a 31 de
diciembre de ese año. -/
def miembrosDelPeriodo (e : EvolucionAnual) (anio : Nat) : List Persona :=
  e.miembrosEn (fechaDeDeterminacion anio)

/-- [LIRPF 82.3] Sólo cuenta la situación a 31 de diciembre: dos años con la misma situación en esa fecha
tienen los mismos miembros, cambie lo que cambie antes. -/
theorem soloCuentaLaSituacionA31DeDiciembre (e1 e2 : EvolucionAnual) (anio : Nat)
    (h : e1.miembrosEn (fechaDeDeterminacion anio) = e2.miembrosEn (fechaDeDeterminacion anio)) :
    miembrosDelPeriodo e1 anio = miembrosDelPeriodo e2 anio :=
  h

/-- Un hijo que alcanza la independencia con consentimiento de los padres el 1 de julio: el 31 de diciembre
ya no integra la unidad familiar. -/
def hijoQueSeIndependizaEnJulio : EvolucionAnual where
  miembrosEn := fun f =>
    if Fecha.le ⟨2025, 7, 1⟩ f then [conyuge 1, conyuge 2] else [conyuge 1, conyuge 2, hijoMenor 3]

/-- [LIRPF 82.3] El 31 de diciembre la unidad familiar es la de los dos cónyuges: lo que importa es la
situación de ese día, no la del resto del año. -/
example : miembrosDelPeriodo hijoQueSeIndependizaEnJulio 2025 = [conyuge 1, conyuge 2] := by decide

/-- [LIRPF 82.3] La fecha de determinación es el 31 de diciembre del año del período impositivo. -/
example : fechaDeDeterminacion 2026 = ⟨2026, 12, 31⟩ := by decide

/-- [LIRPF 82.3] Un período impositivo anterior a la independencia del hijo conserva al hijo en la unidad
familiar. -/
example : miembrosDelPeriodo hijoQueSeIndependizaEnJulio 2024 = [conyuge 1, conyuge 2, hijoMenor 3] := by
  decide

/-! ## Opción por la tributación conjunta (art. 83) -/

/-- [LIRPF 83.1] Todos los miembros de la unidad familiar son contribuyentes del impuesto. -/
def todosSonContribuyentes (miembros : List Persona) : Bool :=
  miembros.all (·.contribuyente)

/-- [LIRPF 82.1] [LIRPF 83.2] Personas que conviven en el hogar sin figurar entre los `miembros` de la
unidad familiar y que, sin embargo, el art. 82.1 integra en ella: los hijos que reúnen los requisitos de la
regla 1.ª —con la convivencia que exige la modalidad 2.ª— y, en la modalidad 1.ª, el cónyuge no separado
legalmente. Una lista de miembros que las deja fuera no es la unidad familiar del precepto, que comprende a
todos los hijos, sino parte de ella. -/
def excluidosDeLaUnidad (h : Hogar) (c : Criterios := {}) : List Persona :=
  match modalidadDe h.miembros c with
  | none => []
  | some .primera =>
    h.convivientes.filter
      (fun p => (!contiene h.miembros p) && (p.conyugeNoSeparado || p.cumpleRequisitosHijo c))
  | some .segunda =>
    h.convivientes.filter
      (fun p => (!contiene h.miembros p) && p.cumpleRequisitosHijo c && p.convive)

/-- [LIRPF 83.1] [LIRPF 83.2] Puede optarse por la tributación conjunta en un período impositivo si las
personas están integradas en una unidad familiar completa del art. 82.1 y todos sus miembros son
contribuyentes del impuesto: la opción abarca a la totalidad de los miembros, de modo que no cabe dejar
fuera a ninguno de los que el art. 82.1 integra en la unidad familiar. -/
def PuedeOptar (h : Hogar) (c : Criterios := {}) : Prop :=
  modalidadDe h.miembros c ≠ none ∧ todosSonContribuyentes h.miembros = true ∧
    excluidosDeLaUnidad h c = []

instance (h : Hogar) (c : Criterios) : Decidable (PuedeOptar h c) :=
  inferInstanceAs
    (Decidable (modalidadDe h.miembros c ≠ none ∧ todosSonContribuyentes h.miembros = true ∧
      excluidosDeLaUnidad h c = []))

/-- [LIRPF 83.1] Un matrimonio con dos hijos menores, todos contribuyentes, puede optar por la conjunta. -/
example : PuedeOptar { miembros := matrimonioConDosHijos } := by decide

/-- [LIRPF 83.1] Una persona sola no puede optar: no forma unidad familiar de ninguna de las dos
modalidades. -/
example : ¬ PuedeOptar { miembros := [progenitorSeparado 10] } := by decide

/-- [LIRPF 83.1] Un hijo que no es contribuyente impide la opción por la conjunta de toda la unidad. -/
example : ¬ PuedeOptar { miembros := matrimonioConDosHijos ++ [{ id := 20, hijo := true, contribuyente := false }] } := by
  decide

/-- [LIRPF 82.1] [LIRPF 83.2] La unidad familiar comprende a todos los hijos y la opción debe abarcarlos a
todos: una unidad monoparental que deja fuera a un hijo menor que convive con el progenitor está incompleta
y no puede optar. -/
example : ¬ PuedeOptar monoparentalConUnHijoFueraDeLaUnidad := by decide

/-- [LIRPF 82.1] [LIRPF 83.2] El impedimento no está en la composición —el hogar es de la modalidad 2.ª—
sino en el hijo que falta: reúne los requisitos de la regla 1.ª y convive con el progenitor. -/
example : modalidadDe monoparentalConUnHijoFueraDeLaUnidad.miembros = some .segunda ∧
    excluidosDeLaUnidad monoparentalConUnHijoFueraDeLaUnidad = [hijoMenor 12] := by decide

/-- [LIRPF 83.2] Con ese mismo hijo dentro de los miembros, la unidad está completa y sí puede optar. -/
example : PuedeOptar { miembros := [progenitorSeparado 10, hijoMenor 11, hijoMenor 12] } := by decide

/-- [LIRPF 82.1] Quien convive sin formar parte de la unidad familiar —el otro progenitor del hijo, un
ascendiente— no la incompleta: el matrimonio con dos hijos y un progenitor conviviente puede optar. -/
example : PuedeOptar { miembros := matrimonioConDosHijos, convivientes := [{ id := 13, progenitor := true }] } := by
  decide

/-- [LIRPF 83.2] La opción por la conjunta exige la totalidad de los miembros: si alguien a quien el
art. 82.1 integra en la unidad familiar se ha quedado fuera de ella, no cabe optar. -/
theorem nadiePuedeQuedarFueraDeLaUnidad (h : Hogar) (c : Criterios) (p : Persona)
    (hp : p ∈ excluidosDeLaUnidad h c) : ¬ PuedeOptar h c := by
  unfold PuedeOptar
  rintro ⟨_, _, hcompleta⟩
  rw [hcompleta] at hp
  cases hp

/-- [LIRPF 83.1] La opción se ejerce en un período impositivo y no vincula para los sucesivos: cualquier
combinación de opciones de dos años consecutivos es posible. -/
theorem cualquierCombinacionDeDosAnios (op2024 op2025 : Bool) :
    ∃ f : Nat → Bool, f 2024 = op2024 ∧ f 2025 = op2025 :=
  ⟨fun n => if n = 2024 then op2024 else op2025, by simp, by simp [show (2025 : Nat) ≠ 2024 by decide]⟩

/-- [LIRPF 83.1] Tributar conjuntamente en 2024 y optar por la individual en 2025 es conforme al precepto:
la opción no vincula para los períodos sucesivos. -/
def opcion2024Conjunta2025Individual : Nat → Bool :=
  fun n => n = 2024

example : opcion2024Conjunta2025Individual 2024 = true ∧
    opcion2024Conjunta2025Individual 2025 = false := by decide

/-- [LIRPF 83.2] Régimen de declaración de cada miembro de la unidad familiar. -/
inductive Regimen where
  /-- Declaración individual. -/
  | individual
  /-- Declaración conjunta. -/
  | conjunta
  deriving Repr, DecidableEq

/-- `true` si el régimen es la tributación conjunta. -/
def Regimen.esConjunta : Regimen → Bool
  | .individual => false
  | .conjunta => true

/-- Declaraciones presentadas por los miembros de la unidad familiar, en el mismo orden que `miembros`. -/
structure Declaraciones where
  /-- Régimen de la declaración de cada miembro. -/
  regimenes : List Regimen
  deriving Repr, DecidableEq

/-- [LIRPF 83.2] Todas las declaraciones de la unidad son conjuntas. -/
def Declaraciones.todasConjuntas (d : Declaraciones) : Bool :=
  d.regimenes.all (fun r => r.esConjunta)

/-- [LIRPF 83.2] Todas las declaraciones de la unidad son individuales. -/
def Declaraciones.todasIndividuales (d : Declaraciones) : Bool :=
  d.regimenes.all (fun r => !r.esConjunta)

/-- [LIRPF 83.2] La opción abarca a la totalidad de los miembros: las declaraciones de la unidad son
conformes si hay una por miembro y todas usan el mismo régimen (conjunta o individual). -/
def Declaraciones.conformes (d : Declaraciones) (h : Hogar) : Prop :=
  d.regimenes.length = h.miembros.length ∧
    (d.todasConjuntas = true ∨ d.todasIndividuales = true)

instance (d : Declaraciones) (h : Hogar) : Decidable (d.conformes h) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 83.2] Cuatro declaraciones conjuntas para una unidad de cuatro miembros son conformes. -/
example : Declaraciones.conformes { regimenes := [.conjunta, .conjunta, .conjunta, .conjunta] }
    { miembros := matrimonioConDosHijos } := by decide

/-- [LIRPF 83.2] Si uno de los miembros presenta declaración individual, los restantes no pueden usar la
conjunta: la mezcla no es conforme. -/
example : ¬ Declaraciones.conformes { regimenes := [.conjunta, .individual, .conjunta, .conjunta] }
    { miembros := matrimonioConDosHijos } := by
  decide

/-- [LIRPF 83.2] Que falte la declaración de un miembro tampoco es conforme: la opción tiene que abarcar a
la totalidad. -/
example : ¬ Declaraciones.conformes { regimenes := [.conjunta, .conjunta] }
    { miembros := matrimonioConDosHijos } := by decide

/-- [LIRPF 83.2] Si todas las declaraciones son individuales, la unidad también es conforme: es el otro
régimen admitido. -/
example : Declaraciones.conformes
    { regimenes := [.individual, .individual, .individual, .individual] }
    { miembros := matrimonioConDosHijos } := by
  decide

/-- [LIRPF 83.2] Una sola declaración individual impide la tributación conjunta del resto. -/
theorem conUnIndividualNoHayConjunta (d : Declaraciones)
    (h : d.regimenes.any (fun r => !r.esConjunta) = true) : d.todasConjuntas = false := by
  cases hc : d.todasConjuntas
  · rfl
  · exfalso
    unfold Declaraciones.todasConjuntas at hc
    rw [List.any_eq_true] at h
    obtain ⟨r, hr, hnr⟩ := h
    have hall : r.esConjunta = true := (List.all_eq_true.mp hc) r hr
    rw [hall] at hnr
    exact Bool.noConfusion hnr

/-- [LIRPF 83.2] La opción por la conjunta abarca a la totalidad de los miembros: si las declaraciones son
conjuntas, cada miembro la usa. -/
theorem laOpcionAbarcaATodosLosMiembros (d : Declaraciones) (h : d.todasConjuntas = true) :
    ∀ r ∈ d.regimenes, r.esConjunta = true := by
  unfold Declaraciones.todasConjuntas at h
  exact List.all_eq_true.mp h

/-- [LIRPF 83.2] Intento de modificar la opción ejercitada en un período impositivo. -/
structure Modificacion where
  /-- Se presenta una vez finalizado el plazo reglamentario de declaración. -/
  trasElPlazoReglamentario : Bool
  /-- Afecta al mismo período impositivo respecto del que se ejercitó la opción. -/
  delMismoPeriodo : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 83.2] La opción no puede modificarse respecto del mismo período impositivo una vez finalizado el
plazo reglamentario de declaración; fuera de ese supuesto, la modificación es admisible. -/
def Modificacion.Admisible (m : Modificacion) : Prop :=
  ¬ (m.delMismoPeriodo = true ∧ m.trasElPlazoReglamentario = true)

instance (m : Modificacion) : Decidable m.Admisible :=
  inferInstanceAs (Decidable (¬ _))

/-- [LIRPF 83.2] Lo que se presenta dentro del plazo reglamentario es admisible aunque afecte al mismo
período. -/
example : Modificacion.Admisible { trasElPlazoReglamentario := false, delMismoPeriodo := true } := by decide

/-- [LIRPF 83.2] Lo presentado tras el plazo reglamentario no puede cambiar la opción del mismo período. -/
example : ¬ Modificacion.Admisible { trasElPlazoReglamentario := true, delMismoPeriodo := true } := by decide

/-- [LIRPF 83.2] Tras el plazo reglamentario solo cabe ejercer la opción de un período distinto, que no es
una modificación de la ya ejercitada. -/
example : Modificacion.Admisible { trasElPlazoReglamentario := true, delMismoPeriodo := false } := by decide

/-- [LIRPF 83.2] Falta de declaración: días transcurridos desde el requerimiento de la Administración
tributaria y si los contribuyentes manifiestan expresamente su opción por la conjunta. -/
structure TrasRequerimiento where
  /-- Días transcurridos desde el requerimiento. -/
  dias : Nat
  /-- Los contribuyentes manifiestan expresamente su opción por la tributación conjunta. -/
  opcionExpresa : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 83.2] Sin declaración, los contribuyentes tributan individualmente salvo que manifiesten
expresamente su opción por la conjunta en el plazo de 10 días a partir del requerimiento. -/
def TributaConjuntaSinDeclaracion (r : TrasRequerimiento) : Prop :=
  r.opcionExpresa = true ∧ r.dias ≤ 10

instance (r : TrasRequerimiento) : Decidable (TributaConjuntaSinDeclaracion r) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 83.2] La opción manifestada el décimo día desde el requerimiento vale. -/
example : TributaConjuntaSinDeclaracion { dias := 10, opcionExpresa := true } := by decide

/-- [LIRPF 83.2] La opción manifestada el undécimo día no vale: sin declaración se tributa individualmente. -/
example : ¬ TributaConjuntaSinDeclaracion { dias := 11, opcionExpresa := true } := by decide

/-- [LIRPF 83.2] Dentro del plazo pero sin manifestación expresa tampoco hay tributación conjunta: la regla
de la falta de declaración es la individual. -/
example : ¬ TributaConjuntaSinDeclaracion { dias := 3, opcionExpresa := false } := by decide

/-- [LIRPF 83.2] Sin requerimiento tampoco hay conjunta por silencio: o hay declaración, o hay manifestación
expresa, o se tributa individualmente. -/
theorem sinManifestacionExpresaTributaIndividual (r : TrasRequerimiento) (h : r.opcionExpresa = false) :
    ¬ TributaConjuntaSinDeclaracion r := by
  unfold TributaConjuntaSinDeclaracion
  simp [h]

/-- [LIRPF 83.2] Fuera del plazo de diez días no hay conjunta, aunque se manifieste la opción. -/
theorem fueraDePlazoNoHayConjunta (r : TrasRequerimiento) (h : 10 < r.dias) :
    ¬ TributaConjuntaSinDeclaracion r := by
  unfold TributaConjuntaSinDeclaracion
  intro hr
  exact absurd hr.2 (Nat.not_le.mpr h)

/-! ## Normas aplicables en la tributación conjunta (art. 84) -/

/-- `minCentimos a b = a` cuando `a ≤ b`. -/
theorem minCentimos_izquierda {a b : Centimos} (h : a ≤ b) : minCentimos a b = a := by
  simp [minCentimos, h]

/-- `minCentimos a b = b` cuando `b ≤ a`. -/
theorem minCentimos_derecha {a b : Centimos} (h : b ≤ a) : minCentimos a b = b := by
  by_cases hab : a ≤ b
  · rw [minCentimos_izquierda hab, Nat.le_antisymm hab h]
  · simp [minCentimos, hab]

/-- Bases imponibles general y del ahorro de la declaración conjunta (arts. 45 y 46 LIRPF).

[LIRPF 84.1] En la tributación conjunta se aplican las reglas generales del impuesto sobre determinación de
la renta, de las bases imponible y liquidable y de la deuda tributaria, con las especialidades de los
apartados 2 a 6 del art. 84: la unidad familiar no tiene un impuesto distinto, sino el general con esas
especialidades, que son las que este módulo formaliza. -/
structure BasesImponibles where
  /-- Base imponible general del art. 45 LIRPF. -/
  general : Centimos
  /-- Base imponible del ahorro del art. 46 LIRPF. -/
  ahorro : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 84.5] Las rentas de todos los miembros que optaron por la conjunta se gravan acumuladamente: las
bases de la unidad son la suma de las de sus miembros. -/
def acumular (bases : List BasesImponibles) : BasesImponibles :=
  { general := (bases.map (·.general)).sum
    ahorro := (bases.map (·.ahorro)).sum }

/-- [LIRPF 84.5] Las rentas de los dos cónyuges se suman en una sola base: 20.000 € y 5.000 € de renta
general se gravan sobre 25.000 €. -/
example : acumular [{ general := euros 20000, ahorro := 0 },
    { general := euros 5000, ahorro := euros 1000 }] =
    { general := euros 25000, ahorro := euros 1000 } := by decide

/-- [LIRPF 84.5] La acumulación no altera la renta de la unidad: la base conjunta es la suma exacta de las
bases de sus miembros. -/
theorem acumularDosMiembros (b1 b2 : BasesImponibles) :
    acumular [b1, b2] = { general := b1.general + b2.general, ahorro := b1.ahorro + b2.ahorro } := by
  unfold acumular
  simp [List.map, List.sum]

/-- [LIRPF 84.5] Con un único miembro no hay nada que acumular. -/
theorem acumularUnSoloMiembro (b : BasesImponibles) : acumular [b] = b := by
  unfold acumular
  simp [List.map, List.sum]

/-- [LIRPF 84.2] Los importes y límites cuantitativos establecidos a efectos de la tributación individual se
aplican en idéntica cuantía en la conjunta: no procede elevarlos ni multiplicarlos por el número de
miembros de la unidad familiar. -/
def importeConjunto (importeIndividual : Centimos) (_numeroDeMiembros : Nat) : Centimos :=
  importeIndividual

/-- [LIRPF 84.2] El importe aplicable no depende del número de miembros: es el mismo para una unidad de dos
que para una de cinco. -/
theorem elImporteNoDependeDelNumeroDeMiembros (i : Centimos) (n m : Nat) :
    importeConjunto i n = importeConjunto i m :=
  rfl

/-- [LIRPF 84.2.1.º] Reducción por aportaciones a sistemas de previsión social de un partícipe o mutualista:
se aplica su límite máximo individual, sea cual sea el número de miembros de la unidad familiar.

El art. 84.2.1.º no fija cuantía alguna: manda que los «límites máximos de reducción» de los arts. 52, 53 y
54 y de la disposición adicional undécima se apliquen «individualmente a cada partícipe o mutualista». Cada
límite es el que formaliza `LeyEspanola/IRPF/BaseImponibleYLiquidable.lean`, que este módulo importa y con
cuyo `limiteArt52` se compone unas líneas más abajo; aquí entra como parámetro porque depende de los
rendimientos del partícipe, que el Título IX no da: lo que este módulo modela es la individualidad del
límite. -/
def reduccionDeUnParticipe (aportacion limiteIndividual : Centimos) : Centimos :=
  minCentimos aportacion limiteIndividual

/-- [LIRPF 84.2.1.º] Total reducible por aportaciones en la unidad familiar: la suma de lo que corresponde a
cada partícipe o mutualista según su propio límite individual. -/
def reduccionTotalAportaciones (limiteIndividual : Centimos) (aportaciones : List Centimos) : Centimos :=
  (aportaciones.map (fun a => reduccionDeUnParticipe a limiteIndividual)).sum

/-- [LIRPF 84.2.1.º] Cada partícipe tiene su límite: dos partícipes que aportan por encima del suyo reducen
el doble del límite, pero uno solo no puede reducir más que el suyo. -/
example : reduccionTotalAportaciones (euros 1500) [euros 2000, euros 2000] = euros 3000 ∧
    reduccionTotalAportaciones (euros 1500) [euros 5000, 0] = euros 1500 := by decide

/-- [LIRPF 84.2.1.º] El límite es individual y no se transfiere: el cónyuge que no aporta no libera su límite
a favor del que aporta. -/
theorem elLimiteNoSeTransfiereEntreConyuges (limite aportacion : Centimos) (h : limite ≤ aportacion) :
    reduccionTotalAportaciones limite [aportacion, 0] = limite := by
  unfold reduccionTotalAportaciones reduccionDeUnParticipe
  rw [List.map_cons, List.map_cons, List.map_nil, List.sum_cons, List.sum_cons, List.sum_nil]
  rw [minCentimos_derecha h, minCentimos_izquierda (Nat.zero_le _)]
  rw [Nat.zero_add, Nat.add_zero]

/-- [LIRPF 84.2.1.º] [LIRPF 52.1] Composición con el límite del art. 52 que formaliza
`LeyEspanola/IRPF/BaseImponibleYLiquidable.lean`: dos partícipes con 20.000 € de rendimientos netos del
trabajo tienen cada uno el límite de 1.500 € y reducen 3.000 € entre los dos, no 1.500 €. -/
example : reduccionTotalAportaciones
    (BaseImponibleYLiquidable.limiteArt52 (eurosInt 20000) 0 { aportacionesPropias := euros 3000 })
    [euros 3000, euros 3000] = euros 3000 := by decide

/-- [LIRPF 84.2.1.º] [LIRPF 52.1] Cada partícipe aporta contra su propio límite del art. 52: la reducción de
la unidad no pasa de ese límite una vez por aportante, porque el límite se aplica a cada partícipe y no se
reparte entre ellos ni se computa una sola vez para todos. -/
theorem elLimiteDelArt52EsPorCadaParticipes (rnt rnae : Saldo)
    (a : BaseImponibleYLiquidable.AportacionesPrevisionSocial) (aportaciones : List Centimos) :
    reduccionTotalAportaciones (BaseImponibleYLiquidable.limiteArt52 rnt rnae a) aportaciones ≤
      aportaciones.length * BaseImponibleYLiquidable.limiteArt52 rnt rnae a := by
  show (aportaciones.map (fun x => minCentimos x (BaseImponibleYLiquidable.limiteArt52 rnt rnae a))).sum ≤
    aportaciones.length * BaseImponibleYLiquidable.limiteArt52 rnt rnae a
  induction aportaciones with
  | nil => simp
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul,
      Nat.add_comm (minCentimos x (BaseImponibleYLiquidable.limiteArt52 rnt rnae a))]
    exact Nat.add_le_add ih (Minimos.minCentimos_le_derecha _ _)

/-- [LIRPF 84.2.2.º] [LIRPF 57.1] Mínimo del contribuyente con carácter general: 5.550 € anuales, la cuantía
que formaliza `LeyEspanola/IRPF/Minimos.lean` (`importeGeneralArt57`). Se toma sin la edad incorporada porque
el art. 84.2.2.º la aplica una sola vez por la unidad familiar y suma aparte el incremento de cada cónyuge. -/
def minimoDelContribuyente : Centimos :=
  Minimos.importeGeneralArt57

/-- Circunstancias personales de cada cónyuge que el art. 84.2.2.º manda tener en cuenta para cuantificar el
mínimo del contribuyente: la edad (art. 57.2) y el grado de discapacidad (art. 60.1). -/
structure Conyuge where
  /-- Edad a 31 de diciembre del período impositivo. -/
  edad : Nat
  /-- Grado de discapacidad reconocido. -/
  grado : GradoDiscapacidad := .ninguna
  deriving Repr, DecidableEq

/-- [LIRPF 57.2] Incremento del mínimo del contribuyente por edad: 1.150 € anuales si tiene más de 65 años y
1.400 € anuales más si tiene más de 75, en la formalización del art. 57.2 de
`LeyEspanola/IRPF/Minimos.lean` (`incrementoPorEdad`). -/
def incrementoPorEdad (edad : Nat) : Centimos :=
  Minimos.incrementoPorEdad edad

/-- [LIRPF 60.1] Mínimo por discapacidad del contribuyente: 3.000 € anuales y 9.000 € si el grado es igual o
superior al 65 %, más 3.000 € en concepto de gastos de asistencia cuando acredite necesitar ayuda de
terceras personas, movilidad reducida o un grado igual o superior al 65 %. Se toma de la formalización del
art. 60.1 de `LeyEspanola/IRPF/Minimos.lean` (`minimoPorDiscapacidadDelContribuyente`, sobre la estructura
`Discapacidad`) para el grado acreditado que ya usa `LeyEspanola/IRPF/Tipos.lean`. -/
def minimoPorDiscapacidadDelContribuyente (grado : GradoDiscapacidad) : Centimos :=
  Minimos.minimoPorDiscapacidadDelContribuyente { grado := grado }

/-- [LIRPF 84.2.2.º] Mínimo del contribuyente de la declaración conjunta: el importe del art. 57.1 (5.550 €)
se aplica una sola vez, con independencia del número de miembros, y se completa con el incremento por edad
del art. 57.2 y el mínimo por discapacidad del art. 60.1 que correspondan a cada cónyuge según sus
circunstancias personales. El parámetro `ajusteAutonomico` recoge el incremento o disminución del art. 56.3
para el cálculo del gravamen autonómico. -/
def minimoDelContribuyenteConjunto (conyuges : List Conyuge) (ajusteAutonomico : Centimos := 0) : Centimos :=
  importeConjunto minimoDelContribuyente conyuges.length + ajusteAutonomico +
    (conyuges.map (fun c => incrementoPorEdad c.edad +
      minimoPorDiscapacidadDelContribuyente c.grado)).sum

/-- [LIRPF 84.2.2.º] Dos cónyuges de 40 años sin discapacidad tienen el mínimo del contribuyente una sola vez:
5.550 €, no 11.100 €. -/
example : minimoDelContribuyenteConjunto [{ edad := 40 }, { edad := 40 }] = euros 5550 ∧ (euros 11100 : Centimos) ≠ euros 5550 :=
  by decide

/-- [LIRPF 84.2.2.º] [LIRPF 57.2] El mínimo se cuantifica con la edad de cada cónyuge: con uno de 40 y otro de
66 años son 5.550 € + 1.150 €. -/
example : minimoDelContribuyenteConjunto [{ edad := 40 }, { edad := 66 }] = euros 6700 := by decide

/-- [LIRPF 84.2.2.º] [LIRPF 57.2] Con más de 75 años el incremento es de 1.150 € más 1.400 €. -/
example : minimoDelContribuyenteConjunto [{ edad := 76 }] = euros 8100 := by decide

/-- [LIRPF 84.2.2.º] [LIRPF 60.1] La discapacidad de un cónyuge se computa con su propio grado: grado igual o
superior al 65 % son 9.000 € más 3.000 € de gastos de asistencia. -/
example : minimoDelContribuyenteConjunto [{ edad := 40 }, { edad := 40, grado := .grado65OMas }] = euros 17550 := by decide

/-- [LIRPF 58.1] Mínimo por descendientes: 2.400 € por el primero, 2.700 € por el segundo, 4.000 € por el
tercero y 4.500 € por el cuarto y siguientes (`orden` = 0 si no hay descendiente), en la tabla del art. 58.1
que formaliza `LeyEspanola/IRPF/Minimos.lean` (`importePorOrdenDescendiente`). No se aplica aquí el aumento
del art. 58.2 (menor de tres años y adopción o acogimiento) ni la cuantía del art. 61, norma 4.ª, por
fallecimiento del descendiente, que el art. 84.2.2.º no altera. -/
def minimoPorDescendiente (orden : Nat) : Centimos :=
  Minimos.importePorOrdenDescendiente orden

/-- [LIRPF 84.2.2.º] En ningún caso procede la aplicación del mínimo del contribuyente por los hijos: lo que
los hijos generan es el mínimo por descendientes del art. 58.1 (y, en su caso, el mínimo por discapacidad
de descendientes). -/
def minimoDelContribuyentePorLosHijos : Centimos :=
  0

/-- [LIRPF 84.2.2.º] Por los hijos no se aplica el mínimo del contribuyente, sino el mínimo por
descendientes: con cuatro hijos, 2.400 € + 2.700 € + 4.000 € + 4.500 €, y nada por el mínimo del
contribuyente. -/
example : minimoDelContribuyentePorLosHijos = 0 ∧
    (List.range 4).map (fun n => minimoPorDescendiente (n + 1)) =
      [euros 2400, euros 2700, euros 4000, euros 4500] := by decide

/-- [LIRPF 84.2.2.º] Por muchos hijos que tenga la unidad familiar, el mínimo del contribuyente no cambia: solo
crecen los mínimos por descendientes y por discapacidad de los descendientes. -/
theorem losHijosNoElevanElMinimoDelContribuyente :
    minimoDelContribuyentePorLosHijos = 0 ∧ minimoPorDescendiente 0 = 0 :=
  ⟨rfl, rfl⟩

/-- [LIRPF 84.2.3.º] [LIRPF 84.2.4.º] Importe anual de la reducción de la base imponible por tributación
conjunta: 3.400 € en la primera modalidad de unidad familiar del art. 82 y 2.150 € en la segunda. -/
def importeReduccion : Modalidad → Centimos
  | .primera => euros 3400
  | .segunda => euros 2150

/-- [LIRPF 84.2.4.º] ¿Convive el contribuyente con el padre o la madre de alguno de los hijos que forman parte
de su unidad familiar? El conviviente no es miembro de la unidad: es el otro progenitor del hijo. -/
def conviveConElOtroProgenitor (h : Hogar) : Bool :=
  h.convivientes.any (·.progenitor)

/-- [LIRPF 84.2.3.º] [LIRPF 84.2.4.º] Reducción de la base imponible por tributación conjunta que corresponde
según la modalidad de la unidad familiar, con la exclusión de la modalidad 2.ª cuando el contribuyente
convive con el padre o la madre de alguno de los hijos de su unidad familiar. -/
def reduccionPorTributacionConjunta (m : Modalidad) (conviveConElOtroProgenitor : Bool) : Centimos :=
  match m with
  | .primera => importeReduccion .primera
  | .segunda => if conviveConElOtroProgenitor then 0 else importeReduccion .segunda

/-- [LIRPF 84.2.3.º] [LIRPF 84.2.4.º] Reducción que corresponde a un hogar según la modalidad de su unidad
familiar; si la composición no forma ninguna unidad familiar del art. 82.1, no hay reducción. -/
def reduccionDeLaUnidad (h : Hogar) (c : Criterios := {}) : Centimos :=
  match modalidadDe h.miembros c with
  | some m => reduccionPorTributacionConjunta m (conviveConElOtroProgenitor h)
  | none => 0

/-- [LIRPF 84.2.4.º] Madre no casada con un hijo menor que convive con el padre del hijo, que no forma parte de
la unidad familiar. -/
def hogarConLosDosProgenitoresNoCasados : Hogar :=
  { miembros := [progenitorSeparado 10, hijoMenor 11],
    convivientes := [{ id := 13, progenitor := true }] }

/-- [LIRPF 84.2.4.º] Si conviven los dos progenitores no casados, la reducción monoparental de 2.150 € es cero. -/
theorem convivenLosProgenitoresNoCasadosSinReduccionMonoparental :
    reduccionDeLaUnidad hogarConLosDosProgenitoresNoCasados = 0 ∧
      importeReduccion .segunda = euros 2150 := by decide

/-- [LIRPF 84.2.4.º] Sin el otro progenitor en el hogar, la unidad monoparental reduce 2.150 €. -/
example : reduccionDeLaUnidad { miembros := monoparental } = euros 2150 := by decide

/-- [LIRPF 84.2.3.º] Matrimonio con dos hijos y un progenitor conviviente. -/
def hogarMatrimonioConProgenitorConviviente : Hogar :=
  { miembros := matrimonioConDosHijos, convivientes := [{ id := 13, progenitor := true }] }

/-- [LIRPF 84.2.3.º] La modalidad 1.ª reduce 3.400 €, viva quien viva en el hogar. -/
example : reduccionDeLaUnidad hogarMatrimonioConProgenitorConviviente = euros 3400 := by decide

/-- [LIRPF 84.2.4.º] La reducción de la modalidad 2.ª se anula cuando el contribuyente convive con el padre o
la madre de alguno de los hijos de la unidad familiar. -/
theorem laConvivenciaConElOtroProgenitorAnulaLaReduccionMonoparental (h : Hogar) (c : Criterios)
    (hm : modalidadDe h.miembros c = some .segunda) (hc : conviveConElOtroProgenitor h = true) :
    reduccionDeLaUnidad h c = 0 := by
  unfold reduccionDeLaUnidad
  rw [hm, hc]
  rfl

/-- [LIRPF 84.2.4.º] Sin convivencia con el otro progenitor, la modalidad 2.ª reduce los 2.150 € íntegros. -/
theorem laUnidadMonoparentalSinElOtroProgenitorReduceDosMilCientoCincuenta (h : Hogar) (c : Criterios)
    (hm : modalidadDe h.miembros c = some .segunda) (hc : conviveConElOtroProgenitor h = false) :
    reduccionDeLaUnidad h c = euros 2150 := by
  unfold reduccionDeLaUnidad
  rw [hm, hc]
  rfl

/-- [LIRPF 84.2.3.º] La modalidad 1.ª reduce los 3.400 € íntegros, conviva o no el otro progenitor: la
exclusión del art. 84.2.4.º es solo de la modalidad 2.ª. -/
theorem laModalidadPrimeraReduceTresMilCuatrocientos (h : Hogar) (c : Criterios)
    (hm : modalidadDe h.miembros c = some .primera) :
    reduccionDeLaUnidad h c = euros 3400 := by
  unfold reduccionDeLaUnidad
  rw [hm]
  rfl

/-- [LIRPF 84.2.3.º] Minoración de la base imponible general: la reducción se aplica en primer lugar a la base
imponible general, sin que pueda resultar negativa como consecuencia de tal minoración. -/
def minorarBaseGeneral (reduccion general : Centimos) : Centimos :=
  restarSinNegativo general (minCentimos reduccion general)

/-- [LIRPF 84.2.3.º] Remanente de la reducción que no ha cabido en la base imponible general y que minora la
base imponible del ahorro. -/
def remanenteDeLaReduccion (reduccion general : Centimos) : Centimos :=
  restarSinNegativo reduccion (minCentimos reduccion general)

/-- [LIRPF 84.2.3.º] [LIRPF 84.2.4.º] Aplicación de la reducción por tributación conjunta: primero a la base
imponible general, sin que pueda resultar negativa, y el remanente a la base imponible del ahorro, que
tampoco puede resultar negativa.

Se aplica «con carácter previo a las reducciones previstas en los artículos 51, 53 y 54 y en la disposición
adicional undécima», de modo que recibe la base imponible sin minorar por ellas y su remanente minora la
base del ahorro antes de que operen. Esas reducciones, con sus importes y su orden, son las que formaliza
`LeyEspanola/IRPF/BaseImponibleYLiquidable.lean` (`Reducciones` y `Reducciones.enOrdenArt50`); este módulo
solo fija el lugar de la reducción conjunta respecto de ellas. -/
def aplicarReduccion (reduccion : Centimos) (b : BasesImponibles) : BasesImponibles :=
  { general := minorarBaseGeneral reduccion b.general
    ahorro :=
      restarSinNegativo b.ahorro
        (minCentimos (remanenteDeLaReduccion reduccion b.general) b.ahorro) }

/-- [LIRPF 84.2.3.º] Los 3.400 € de la modalidad 1.ª sobre una base general de 1.000 €: los 1.000 € quedan en
cero y los 2.400 € restantes minoran la base del ahorro. -/
example : aplicarReduccion (euros 3400) { general := euros 1000, ahorro := euros 5000 } =
    { general := 0, ahorro := euros 2600 } := by decide

/-- [LIRPF 84.2.3.º] Si las dos bases suman menos que la reducción, ninguna resulta negativa: ambas quedan en
cero y la reducción no se aplica en exceso. -/
example : aplicarReduccion (euros 3400) { general := euros 1000, ahorro := euros 1000 } =
    { general := 0, ahorro := 0 } := by decide

/-- [LIRPF 84.2.3.º] La reducción no aumenta ninguna base y la suma de las dos bases nunca crece: la
minoración se limita a lo que cabe, de modo que ninguna base puede resultar negativa. -/
theorem laReduccionNoGeneraBasesNegativas (r : Centimos) (b : BasesImponibles) :
    (aplicarReduccion r b).general ≤ b.general ∧
      (aplicarReduccion r b).general + (aplicarReduccion r b).ahorro ≤ b.general + b.ahorro :=
  ⟨Nat.sub_le _ _, Nat.add_le_add (Nat.sub_le _ _) (Nat.sub_le _ _)⟩

/-- [LIRPF 84.2.3.º] Si la reducción cabe en la base imponible general, se aplica solo a ella y la base del
ahorro queda intacta: es el orden que impone el precepto. -/
theorem laReduccionSeAplicaPrimeroALaBaseGeneral (r : Centimos) (b : BasesImponibles)
    (h : r ≤ b.general) :
    (aplicarReduccion r b).general = b.general - r ∧ (aplicarReduccion r b).ahorro = b.ahorro := by
  refine ⟨?_, ?_⟩
  · unfold aplicarReduccion minorarBaseGeneral restarSinNegativo
    rw [minCentimos_izquierda h]
  · unfold aplicarReduccion remanenteDeLaReduccion restarSinNegativo
    rw [minCentimos_izquierda h, Nat.sub_self, minCentimos_izquierda (Nat.zero_le _), Nat.sub_zero]

/-- [LIRPF 84.2.3.º] Cuando las dos bases no llegan a cubrir la reducción, las dos quedan en cero y no se aplica
más de lo que cabe. -/
theorem loQueExcedeDeLasBasesNoSeAplica (r : Centimos) (b : BasesImponibles)
    (h : b.general + b.ahorro ≤ r) : aplicarReduccion r b = { general := 0, ahorro := 0 } := by
  have hg : b.general ≤ r := Nat.le_trans (Nat.le_add_right _ _) h
  have h' : b.ahorro + b.general ≤ r := by rw [Nat.add_comm]; exact h
  have ha : b.ahorro ≤ r - b.general := Nat.le_sub_of_add_le h'
  unfold aplicarReduccion minorarBaseGeneral remanenteDeLaReduccion restarSinNegativo
  rw [minCentimos_derecha hg, Nat.sub_self, minCentimos_derecha ha, Nat.sub_self]

/-- [LIRPF 84.2.3.º] Una reducción de cero no altera las bases. -/
theorem laReduccionCeroNoAlteraLasBases (b : BasesImponibles) : aplicarReduccion 0 b = b := by
  unfold aplicarReduccion minorarBaseGeneral remanenteDeLaReduccion restarSinNegativo
  simp [minCentimos, Nat.sub_zero]

/-- [LIRPF 84.2.3.º] [LIRPF 50.1] La reducción conjunta se practica antes que las de los arts. 51, 53 y 54 y
la disposición adicional undécima, cuyos importes y orden formaliza
`LeyEspanola/IRPF/BaseImponibleYLiquidable.lean` (`Reducciones.enOrdenArt50`): puesta la primera en la lista
del art. 50.1, nunca deja una base general mayor que si no se practicara, que es lo que prohíbe el precepto
al ordenarla «con carácter previo». -/
theorem laConjuntaSeRestaAntesQueElArt50 (reduccion baseGeneral : Centimos)
    (r : BaseImponibleYLiquidable.Reducciones) :
    BaseImponibleYLiquidable.descontarEnOrden baseGeneral (reduccion :: r.enOrdenArt50) ≤
      BaseImponibleYLiquidable.descontarEnOrden baseGeneral r.enOrdenArt50 :=
  BaseImponibleYLiquidable.descontarEnOrden_monotona _ (Nat.sub_le _ _)

/-- [LIRPF 84.1] La cuota íntegra de la declaración conjunta se obtiene con las reglas generales del impuesto:
se aplica la misma escala del art. 63.1 a la base liquidable acumulada del art. 84.5 y se deduce la cuota
correspondiente al mínimo personal y familiar de los arts. 56 a 60, sin que la deducción supere la cuota. La
escala es la que formaliza `LeyEspanola/IRPF/CuotaYEscalas.lean` (`escalaGeneralEstatal` para el art. 63.1 y
las autonómicas del art. 66), y entra como parámetro porque cada año la fija la ley de presupuestos y el
art. 84.1 no la reproduce. -/
def cuotaIntegra (escala : List TramoEscala) (baseLiquidable minimo : Centimos) : Centimos :=
  restarSinNegativo (aplicarEscala escala baseLiquidable)
    (minCentimos (aplicarEscala escala minimo) (aplicarEscala escala baseLiquidable))

/-- [LIRPF 84.1] Con la escala general estatal del art. 63.1, una base liquidable de 30.000 € y un mínimo de
5.550 € dan una cuota íntegra de 3.055,50 €: 3.582,75 € de la escala menos 527,25 € del mínimo. -/
example : cuotaIntegra CuotaYEscalas.escalaGeneralEstatal (euros 30000) (euros 5550) = 305550 := by decide

/-- [LIRPF 84.1] La cuota del mínimo personal y familiar no puede superar la cuota íntegra: la deducción del
art. 63.1 se limita a lo que hay. -/
theorem laCuotaDelMinimoNoSuperaLaCuotaIntegra (escala : List TramoEscala) (bl minimo : Centimos) :
    cuotaIntegra escala bl minimo ≤ aplicarEscala escala bl :=
  Nat.sub_le _ _

/-- [LIRPF 84.3] Saldos pendientes de compensación de un contribuyente: bases liquidables generales negativas
y pérdidas patrimoniales realizadas y no compensadas en períodos impositivos anteriores. -/
structure SaldoPendiente where
  /-- Bases liquidables generales negativas pendientes de compensación (art. 50.3 LIRPF). -/
  baseLiquidableGeneralNegativa : Centimos
  /-- Pérdidas patrimoniales pendientes de compensación. -/
  perdidasPatrimoniales : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 84.3] Son compensables en la tributación conjunta las pérdidas patrimoniales y las bases
liquidables generales negativas realizadas y no compensadas por los miembros de la unidad familiar en los
períodos impositivos anteriores en que hayan tributado individualmente. -/
def saldosCompensables (saldos : List SaldoPendiente) : SaldoPendiente :=
  { baseLiquidableGeneralNegativa := (saldos.map (·.baseLiquidableGeneralNegativa)).sum
    perdidasPatrimoniales := (saldos.map (·.perdidasPatrimoniales)).sum }

/-- [LIRPF 84.3] Los saldos de los dos cónyuges de períodos individuales se compensan juntos en la conjunta. -/
example : saldosCompensables
      [{ baseLiquidableGeneralNegativa := euros 1000, perdidasPatrimoniales := euros 500 },
       { baseLiquidableGeneralNegativa := 0, perdidasPatrimoniales := euros 1500 }] =
    { baseLiquidableGeneralNegativa := euros 1000, perdidasPatrimoniales := euros 2000 } := by decide

/-- [LIRPF 84.3] Sin saldos pendientes no hay nada que compensar. -/
theorem sinSaldosNoHayCompensacion :
    saldosCompensables [] = { baseLiquidableGeneralNegativa := 0, perdidasPatrimoniales := 0 } :=
  rfl

/-- [LIRPF 84.3] La compensación en la conjunta no crea saldos: se limita a sumar los pendientes de los
períodos individuales de los miembros. -/
theorem unSoloSaldoPendiente (s : SaldoPendiente) : saldosCompensables [s] = s := by
  unfold saldosCompensables
  cases s
  simp [List.map, List.sum]

/-- [LIRPF 84.4] Los conceptos determinados en tributación conjunta solo son compensables, en una tributación
individual posterior, por los contribuyentes a quienes correspondan según las reglas sobre individualización
de rentas del art. 11 LIRPF. -/
def saldoAtribuibleEnIndividual (saldo : SaldoPendiente) (leCorresponde : Bool) : SaldoPendiente :=
  if leCorresponde then saldo
  else { baseLiquidableGeneralNegativa := 0, perdidasPatrimoniales := 0 }

/-- [LIRPF 84.4] El miembro al que no corresponde la renta según el art. 11 no puede compensar en su declaración
individual el saldo determinado en la conjunta. -/
example : saldoAtribuibleEnIndividual
      { baseLiquidableGeneralNegativa := euros 3000, perdidasPatrimoniales := 0 } false =
    { baseLiquidableGeneralNegativa := 0, perdidasPatrimoniales := 0 } := by decide

/-- [LIRPF 84.4] La atribución es todo o nada: o el saldo corresponde al contribuyente y lo compensa entero, o
no le corresponde y no compensa nada. -/
theorem elSaldoSeAtribuyePorEntero (s : SaldoPendiente) :
    saldoAtribuibleEnIndividual s true = s ∧
      saldoAtribuibleEnIndividual s false =
        { baseLiquidableGeneralNegativa := 0, perdidasPatrimoniales := 0 } :=
  ⟨rfl, rfl⟩

/-- [LIRPF 84.6] Cuota de la declaración conjunta y renta sujeta de cada miembro, que es lo que hace falta para
la responsabilidad solidaria y para el prorrateo entre los miembros. -/
structure CuotaConjunta where
  /-- Cuota líquida de la declaración conjunta. -/
  cuota : Centimos
  /-- Renta sujeta que corresponde a cada miembro. -/
  rentasPorMiembro : List Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 84.6] Todos los miembros de la unidad familiar quedan conjunta y solidariamente sometidos al
impuesto: la Administración puede exigir la totalidad de la cuota a cualquiera de ellos. -/
def cuotaExigibleA (c : CuotaConjunta) (_miembro : Nat) : Centimos :=
  c.cuota

/-- [LIRPF 84.6] Renta sujeta del miembro que ocupa la posición indicada (0 si no hay tal miembro). -/
def rentaDelMiembro (c : CuotaConjunta) (i : Nat) : Centimos :=
  c.rentasPorMiembro.getD i 0

/-- [LIRPF 84.6] Derecho de los miembros a prorratear entre sí la deuda tributaria según la parte de renta
sujeta que corresponda a cada uno. -/
def prorrateoInterno (c : CuotaConjunta) (i : Nat) : Centimos :=
  if c.rentasPorMiembro.sum = 0 then 0
  else c.cuota * rentaDelMiembro c i / c.rentasPorMiembro.sum

/-- [LIRPF 84.6] La solidaridad alcanza a todos por igual: cualquiera de los miembros responde de la cuota
íntegra, con independencia de la renta que haya aportado. -/
theorem laSolidaridadAlcanzaATodosPorIgual (c : CuotaConjunta) (i j : Nat) :
    cuotaExigibleA c i = cuotaExigibleA c j :=
  rfl

/-- [LIRPF 84.6] El prorrateo interno reparte la cuota según la renta de cada miembro: con una única renta
sujeta, el prorrateo atribuye la cuota entera a su titular. -/
theorem prorrateoDelContribuyenteUnico (cuota renta : Centimos) (h : 0 < renta) :
    prorrateoInterno { cuota := cuota, rentasPorMiembro := [renta] } 0 = cuota := by
  unfold prorrateoInterno rentaDelMiembro
  simp [Nat.ne_of_gt h, Nat.mul_div_left cuota h]

/-- [LIRPF 84.6] Una unidad familiar sin rentas sujetas no tiene nada que prorratear. -/
theorem sinRentaNoHayProrrateo (cuota : Centimos) :
    prorrateoInterno { cuota := cuota, rentasPorMiembro := [] } 0 = 0 := by
  unfold prorrateoInterno rentaDelMiembro
  simp

/-- [LIRPF 84.6] Cuota de 3.000 € y rentas de 10.000 € y 20.000 €: la solidaridad permite exigir los 3.000 €
a cualquiera de los dos, mientras que el prorrateo interno reparte 1.000 € y 2.000 €. -/
example :
    cuotaExigibleA { cuota := euros 3000, rentasPorMiembro := [euros 10000, euros 20000] } 1 = euros 3000 ∧
      prorrateoInterno { cuota := euros 3000, rentasPorMiembro := [euros 10000, euros 20000] } 0 =
        euros 1000 ∧
      prorrateoInterno { cuota := euros 3000, rentasPorMiembro := [euros 10000, euros 20000] } 1 =
        euros 2000 := by decide

/-- [LIRPF 84.6] Quien no figura entre los miembros no tiene renta sujeta y no le corresponde prorrateo. -/
example : prorrateoInterno { cuota := euros 3000, rentasPorMiembro := [euros 10000] } 5 = 0 := by decide

/-- [LIRPF 84.6] El prorrateo nunca atribuye a un miembro más que la cuota total: la parte de quien tiene
una renta que no supera la suma de todas no puede pasar del total. -/
theorem elProrrateoNoExcedeLaCuota (c : CuotaConjunta) (i : Nat)
    (h : rentaDelMiembro c i ≤ c.rentasPorMiembro.sum) : prorrateoInterno c i ≤ c.cuota := by
  unfold prorrateoInterno
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul
      (by rw [Nat.mul_comm c.rentasPorMiembro.sum c.cuota]; exact Nat.mul_le_mul_left c.cuota h)

/-! ## Propuestas para el núcleo -/

/-! Las dos leyes de `minCentimos` que usa este módulo son vocabulario común del IRPF y deberían vivir en
`LeyEspanola/IRPF/Tipos.lean` junto a la definición:

* `minCentimos_izquierda : a ≤ b → minCentimos a b = a`;
* `minCentimos_derecha : b ≤ a → minCentimos a b = b`.

También `BasesImponibles` (base imponible general y del ahorro, arts. 45 y 46 LIRPF) lo van a necesitar los
módulos de determinación de la base y de cálculo del impuesto, y el art. 84.6 lo usa con la cuota conjunta. -/
