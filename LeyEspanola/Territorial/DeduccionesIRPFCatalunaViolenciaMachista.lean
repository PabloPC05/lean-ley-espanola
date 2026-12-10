import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.Deducciones

/-!
# Cataluña: deducción por el alquiler de la vivienda habitual de víctimas de violencia machista

Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el libro sexto del Código tributario
de Catalunya (`BOE-A-2024-6951`), **art. 612-11**, añadido con efectos de 1 de enero de 2025 por el
art. 3.4 del Decreto-ley 5/2025, de 25 de marzo (`BOE-A-2025-10270`). El bloque `a6-134` de la API de
legislación consolidada del BOE tiene una sola versión, con fecha de vigencia 27 de marzo de 2025 y
efectos desde el 1 de enero de 2025, de modo que el texto que se formaliza es el que rige el ejercicio
2025 y los siguientes; en la declaración del impuesto la deducción ocupa la casilla CT11 (código
[2002]).

Citas que se abrevian en los docstrings:

* [Cataluña 612-11] libro sexto del Código tributario de Catalunya (`BOE-A-2024-6951`), art. 612-11,
  «Deducción por alquiler de la vivienda habitual de víctimas de violencia machista»; [Cataluña
  612-11.N] es su apartado N, y la misma forma cita los demás preceptos del libro que se usan de
  contraste ([Cataluña 612-3.3]).
* [Ley 5/2008] Ley 5/2008, de 24 de abril, del derecho de las mujeres a erradicar la violencia machista,
  a la que remite el apartado 2 para acreditar la condición de víctima.

Formalizado:

* la acreditación de la condición de víctima ([Cataluña 612-11.2]): se recibe como dato, junto con el
  grado de discapacidad y la existencia de hijos menores a cargo, y sin ella la deducción es cero;
* la cuantía de la deducción ([Cataluña 612-11.1]): el 20 % de las cantidades satisfechas en el período
  impositivo por el alquiler de la vivienda habitual, hasta un máximo de 1.000 € anuales, que pasa al
  25 % y 1.200 € si la contribuyente tiene una discapacidad igual o superior al 65 % o algún hijo o hija
  menor de edad a cargo, con el límite de 30.000 € de base imponible total menos el mínimo personal y
  familiar y con un máximo de tres ejercicios consecutivos, que en el modelo se cuentan por los
  ejercicios inmediatamente anteriores en que se practicó.

Interpretación: «si tiene algún hijo o hija menor de edad a cargo» describe la existencia de al menos un
hijo menor a cargo, no un importe por cada uno: la elevación del porcentaje y del tope se aplica una sola
vez, por muchos hijos menores que haya, porque el sujeto que se eleva es el porcentaje y el importe
máximo de la deducción, que son únicos en el precepto.
Caso: contribuyente acreditada con tres hijos menores a cargo y 8.000 € de alquiler: la deducción es de
1.200 € —el 25 % con su tope— y no de 3.600 €.
Fuente: [Cataluña 612-11.1] (BOE-A-2024-6951): «El porcentaje y el importe máximo de deducción se elevan
hasta el 25 % y los 1.200 euros, si, además, la persona contribuyente tiene una discapacidad igual o
superior al 65 % o si tiene algún hijo o hija menor de edad a cargo».

Interpretación: «tres ejercicios consecutivos» se cuentan por los ejercicios inmediatamente anteriores en
que la deducción se practicó de verdad: un ejercicio en que no se practicó —por falta de cuota, por no
alquilar o por haber dejado de cumplir los requisitos— interrumpe la serie y el contador vuelve a
empezar, en lugar de acumularse desde el primer ejercicio.
Caso: contribuyente que dedujo en 2022 y 2023, no dedujo en 2024 y vuelve a deducir en 2025: con la
lectura adoptada 2025 es el primer ejercicio de una serie nueva y le quedan tres; contando desde el
primer ejercicio sin reiniciar, 2025 sería el tercero y solo le quedaría uno.
Fuente: [Cataluña 612-11.1] (BOE-A-2024-6951), que exige que los ejercicios sean «consecutivos» y no fija
otro cómputo.

Simplificación: la base imponible total menos el mínimo personal y familiar se recibe como un dato en
céntimos, ya calculado; el módulo no la forma a partir de la base imponible general y la del ahorro ni
del mínimo personal y familiar, que es el del título V de la LIRPF (arts. 56 a 61) y que formaliza
`LeyEspanola.IRPF.Minimos`. El art. 611-2 no define ese mínimo: solo fija el mínimo personal del
contribuyente en los 5.550 € del art. 57.1 de la LIRPF, y Cataluña no sustituye los mínimos por
descendientes, ascendientes ni discapacidad (`LeyEspanola.Territorial.IRPFAutonomico`), de modo que el
mínimo personal y familiar del precepto es el estatal.
Caso: contribuyente con 6.000 € de alquiler y una base imponible menos el mínimo de 29.999 € deduce
1.000 €, y con 30.001 € deduce 0 €; el módulo no reconstruye de dónde sale esa base.
Fuente: [Cataluña 612-11.1] (BOE-A-2024-6951): «siempre que su base imponible total, menos el mínimo
personal y familiar no sea superior a 30.000 euros anuales».

Simplificación: los medios de prueba del apartado 2 se reciben acreditados; el módulo registra la
condición de víctima como un dato y no reproduce el catálogo de la Ley 5/2008 ni la valoración de la
prueba.
Caso: una mujer con sentencia que declara la violencia machista y otra con el informe de un servicio de
acogida llegan al modelo como el mismo dato `acreditadaComoVictima := true` y cobran la misma deducción.
Fuente: [Cataluña 612-11.2] (BOE-A-2024-6951) y [Ley 5/2008].

Laguna: el precepto no dice si los tres ejercicios se cuentan por contribuyente o por vivienda, ni si el
traslado a otra vivienda reinicia el cómputo, ni qué ocurre si la contribuyente deja de tener la
condición de víctima a mitad de la serie. El modelo cuenta los ejercicios de la propia contribuyente con
independencia de la vivienda.

Laguna: el apartado 1 no dice cómo se aplican el límite de 30.000 € ni los topes de 1.000 € y 1.200 € en
la tributación conjunta, a diferencia de [Cataluña 612-3.3], que eleva a 45.000 € la base de la unidad
familiar y a 1.000 € el tope cuando alguno de los declarantes está en las circunstancias de la letra a)
del apartado 1 o del apartado 2 del art. 612-3. El modelo recibe la base imponible menos el mínimo ya
calculada y no decide si es la de la unidad familiar o la de cada contribuyente.
Caso: matrimonio que declara conjuntamente, con una base imponible menos el mínimo de 40.000 €, en el que
solo una de las cónyuges es víctima acreditada y satisface 6.000 € de alquiler: el modelo deduce 1.000 €
si la base que recibe es la de ella y 0 € si es la de la unidad familiar, y el precepto no dice cuál.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFCatalunaViolenciaMachista

open LeyEspanola.IRPF
open LeyEspanola.IRPF.Deducciones (aplicarPB_mono minCentimos_le_der minCentimos_le_izq)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Cataluña 612-11.1] «El porcentaje y el importe máximo de deducción se elevan hasta el 25 % y los
  1.200 euros, si, además, la persona contribuyente tiene una discapacidad igual o superior al 65 % o si
  tiene algún hijo o hija menor de edad a cargo»: `false` = los dos supuestos son alternativos y basta
  que concurra uno (lectura adoptada por defecto, la que sigue la «o» del texto); `true` = la elevación
  exige que concurran los dos. En ninguna de las dos lecturas se suman dos elevaciones: la deducción es
  una sola y su tope, el de su modalidad, 1.200 € como máximo.
  Caso: contribuyente con discapacidad del 70 %, sin hijos a cargo y 6.000 € de alquiler: con `false`
  deduce 1.200 € —el 25 % con su tope— y con `true` se queda en los 1.000 € del 20 %.
  Fuente: [Cataluña 612-11.1] (BOE-A-2024-6951), cuya partícula entre los dos supuestos es «o»; el texto
  no menciona una elevación por cada supuesto ni un importe de 2.400 €. -/
  elevacionExigeAmbasCircunstancias : Bool := false
  deriving Repr, DecidableEq

/-! ## Cifras del art. 612-11 -/

/-- [Cataluña 612-11.1] Grado de discapacidad que eleva el porcentaje y el tope: igual o superior al
65 %, que en `GradoDiscapacidad` es el nivel `grado65OMas`. Los grados inferiores —el 33 % y el 33 % con
movilidad reducida o ayuda de terceras personas— no elevan la deducción. -/
def gradoDeDiscapacidadQueEleva : GradoDiscapacidad := .grado65OMas

/-- [Cataluña 612-11.1] Cifras del art. 612-11: el 20 % con un tope de 1.000 € anuales, el 25 % con un
tope de 1.200 € cuando procede la elevación, el límite de 30.000 € de base imponible total menos el
mínimo personal y familiar y los tres ejercicios consecutivos como máximo. -/
structure ParametrosMachista where
  /-- [Cataluña 612-11.1] Porcentaje de deducción sin elevación, en puntos básicos. -/
  porcentajePB : PuntosBasicos := 2000
  /-- [Cataluña 612-11.1] Tope anual de la deducción sin elevación. -/
  topeAnual : Centimos := euros 1000
  /-- [Cataluña 612-11.1] Porcentaje de deducción con elevación, en puntos básicos. -/
  porcentajeElevadoPB : PuntosBasicos := 2500
  /-- [Cataluña 612-11.1] Tope anual de la deducción con elevación. -/
  topeAnualElevado : Centimos := euros 1200
  /-- [Cataluña 612-11.1] Límite de la base imponible total menos el mínimo personal y familiar. -/
  limiteBaseImponibleMenosMinimo : Centimos := euros 30000
  /-- [Cataluña 612-11.1] Número máximo de ejercicios consecutivos en que se puede disfrutar. -/
  ejerciciosMaximosConsecutivos : Nat := 3
  deriving Repr, DecidableEq

/-- [Cataluña 612-11.1] El porcentaje general es el 20 % y el elevado el 25 %. -/
theorem porcentajes_valor :
    ({ } : ParametrosMachista).porcentajePB = 2000 ∧
      ({ } : ParametrosMachista).porcentajeElevadoPB = 2500 := by decide

/-- [Cataluña 612-11.1] Los topes son de 1.000 € y de 1.200 € anuales. -/
theorem topes_valor :
    ({ } : ParametrosMachista).topeAnual = euros 1000 ∧
      ({ } : ParametrosMachista).topeAnualElevado = euros 1200 := by decide

/-- [Cataluña 612-11.1] El límite de base es de 30.000 € y el número de ejercicios, tres. -/
theorem limites_valor :
    ({ } : ParametrosMachista).limiteBaseImponibleMenosMinimo = euros 30000 ∧
      ({ } : ParametrosMachista).ejerciciosMaximosConsecutivos = 3 := by decide

/-! ## Datos de la contribuyente -/

/-- [Cataluña 612-11] Datos de la contribuyente y de su alquiler a efectos de la deducción. -/
structure DatosMachista where
  /-- [Cataluña 612-11.1] Cantidades satisfechas en el período impositivo en concepto de alquiler de la
  vivienda habitual, en céntimos. -/
  alquilerSatisfecho : Centimos := 0
  /-- [Cataluña 612-11.2] La condición de víctima de violencia machista está acreditada por alguno de
  los medios de prueba de la Ley 5/2008, de 24 de abril. Por defecto se supone acreditada. -/
  acreditadaComoVictima : Bool := true
  /-- [Cataluña 612-11.1] Grado de discapacidad reconocido a la contribuyente. -/
  gradoDiscapacidad : GradoDiscapacidad := .ninguna
  /-- [Cataluña 612-11.1] Tiene algún hijo o hija menor de edad a cargo. -/
  hijoMenorACargo : Bool := false
  /-- [Cataluña 612-11.1] Base imponible total menos el mínimo personal y familiar del período, en
  céntimos. -/
  baseImponibleMenosMinimo : Centimos := 0
  /-- [Cataluña 612-11.1] Ejercicios inmediatamente anteriores, consecutivos, en que ya se practicó la
  deducción: 0 el primer ejercicio, 1 el segundo y 2 el tercero. -/
  ejerciciosPreviosConsecutivos : Nat := 0
  deriving Repr, DecidableEq

/-- [Cataluña 612-11.1] ¿Tiene la contribuyente una discapacidad igual o superior al 65 %? -/
def DatosMachista.tieneDiscapacidadQueEleva (d : DatosMachista) : Bool :=
  decide (d.gradoDiscapacidad = gradoDeDiscapacidadQueEleva)

/-- [Cataluña 612-11.1] ¿Concurre el supuesto que eleva el porcentaje al 25 % y el tope a 1.200 €: la
discapacidad igual o superior al 65 % o un hijo menor de edad a cargo? La «o» del texto se resuelve con
`Criterios.elevacionExigeAmbasCircunstancias`. -/
def elevacionProcede (d : DatosMachista) (c : Criterios := {}) : Bool :=
  if c.elevacionExigeAmbasCircunstancias then
    d.tieneDiscapacidadQueEleva && d.hijoMenorACargo
  else d.tieneDiscapacidadQueEleva || d.hijoMenorACargo

/-- [Cataluña 612-11.1] Predicado de la elevación, con la misma lectura que `elevacionProcede`. -/
def ElevacionProcede (d : DatosMachista) (c : Criterios := {}) : Prop :=
  elevacionProcede d c = true

/-- La elevación es decidible: es una disyunción (o una conjunción) de datos finitos. -/
instance instDecidableElevacionProcede (d : DatosMachista) (c : Criterios) :
    Decidable (ElevacionProcede d c) := by
  unfold ElevacionProcede
  infer_instance

/-- [Cataluña 612-11.1] [Cataluña 612-11.2] ¿Tiene derecho a la deducción: víctima acreditada, base
imponible total menos el mínimo personal y familiar que no supera los 30.000 € anuales y menos de tres
ejercicios consecutivos de disfrute? -/
def DatosMachista.TieneDerecho (d : DatosMachista) (p : ParametrosMachista := {}) : Prop :=
  d.acreditadaComoVictima = true ∧
    d.baseImponibleMenosMinimo ≤ p.limiteBaseImponibleMenosMinimo ∧
      d.ejerciciosPreviosConsecutivos < p.ejerciciosMaximosConsecutivos

/-- El derecho a la deducción es decidible: son tres comparaciones sobre datos finitos. -/
instance DatosMachista.instDecidableTieneDerecho (d : DatosMachista) (p : ParametrosMachista) :
    Decidable (d.TieneDerecho p) := by
  unfold DatosMachista.TieneDerecho
  infer_instance

/-! ## Porcentaje, tope y cuantía -/

/-- [Cataluña 612-11.1] Porcentaje que corresponde a la contribuyente: el 25 % si procede la elevación y
el 20 % en otro caso. -/
def porcentajeMachista (d : DatosMachista) (c : Criterios := {}) (p : ParametrosMachista := {}) :
    PuntosBasicos :=
  if elevacionProcede d c then p.porcentajeElevadoPB else p.porcentajePB

/-- [Cataluña 612-11.1] Tope anual que corresponde a la contribuyente: 1.200 € si procede la elevación y
1.000 € en otro caso. El tope es uno solo, el de la modalidad aplicable. -/
def topeMachista (d : DatosMachista) (c : Criterios := {}) (p : ParametrosMachista := {}) : Centimos :=
  if elevacionProcede d c then p.topeAnualElevado else p.topeAnual

/-- [Cataluña 612-11.1] [Cataluña 612-11.2] Deducción por el alquiler de la vivienda habitual de las
víctimas de violencia machista: el porcentaje de las cantidades satisfechas en el período impositivo,
con el tope de la modalidad que corresponda. Es cero si no está acreditada la condición de víctima, si la
base imponible total menos el mínimo personal y familiar supera los 30.000 € anuales o si ya se ha
disfrutado durante tres ejercicios consecutivos.

La elevación de la segunda frase del apartado 1 se resuelve con `Criterios.elevacionExigeAmbasCircunstancias`
y no suma dos elevaciones: el 25 % y los 1.200 € son el techo de la deducción.
Interpretación: la deducción es única, de modo que quien reúne la discapacidad del 65 % y un hijo menor a
cargo no acumula dos elevaciones.
Caso: 8.000 € de alquiler con discapacidad del 70 % y un hijo menor a cargo dan 1.200 € y no 2.400 €.
Fuente: [Cataluña 612-11.1] (BOE-A-2024-6951), que fija un solo porcentaje y un solo importe máximo. -/
def importeMachista (d : DatosMachista) (c : Criterios := {}) (p : ParametrosMachista := {}) :
    Centimos :=
  if d.acreditadaComoVictima = false then 0
  else if p.limiteBaseImponibleMenosMinimo < d.baseImponibleMenosMinimo then 0
  else if p.ejerciciosMaximosConsecutivos ≤ d.ejerciciosPreviosConsecutivos then 0
  else minCentimos (aplicarPB d.alquilerSatisfecho (porcentajeMachista d c p)) (topeMachista d c p)

/-! ## Comprobaciones -/

/-- [Cataluña 612-11.1] Con 6.000 € de alquiler el 20 % son 1.200 € y el tope los reduce a 1.000 €. -/
example : importeMachista { alquilerSatisfecho := euros 6000 } = euros 1000 := by decide

/-- [Cataluña 612-11.1] Con 2.000 € de alquiler el 20 % son 400 € y el tope no llega a aplicarse. -/
example : importeMachista { alquilerSatisfecho := euros 2000 } = euros 400 := by decide

/-- [Cataluña 612-11.1] Con discapacidad igual o superior al 65 % y 6.000 € de alquiler, el 25 % son
1.500 € y el tope elevado deja 1.200 €. -/
example :
    importeMachista { alquilerSatisfecho := euros 6000, gradoDiscapacidad := .grado65OMas } =
      euros 1200 := by decide

/-- [Cataluña 612-11.1] Un grado de discapacidad del 33 % no eleva el porcentaje ni el tope. -/
example :
    importeMachista { alquilerSatisfecho := euros 6000, gradoDiscapacidad := .grado33 } =
      euros 1000 := by decide

/-- [Cataluña 612-11.1] Con un hijo menor a cargo y 4.000 € de alquiler, el 25 % son 1.000 € y no se
llega al tope elevado. -/
example :
    importeMachista { alquilerSatisfecho := euros 4000, hijoMenorACargo := true } = euros 1000 := by
  decide

/-- [Cataluña 612-11.1] Con las dos circunstancias a la vez el tope sigue siendo uno: 1.200 € y no
2.400 €. -/
example :
    importeMachista
        { alquilerSatisfecho := euros 8000, gradoDiscapacidad := .grado65OMas,
          hijoMenorACargo := true } =
      euros 1200 := by decide

/-- [Cataluña 612-11.1] Con la lectura de que la elevación exige las dos circunstancias, la sola
discapacidad del 65 % deja la deducción en el 20 % con el tope de 1.000 €. -/
example :
    importeMachista { alquilerSatisfecho := euros 6000, gradoDiscapacidad := .grado65OMas }
        { elevacionExigeAmbasCircunstancias := true } = euros 1000 := by decide

/-- [Cataluña 612-11.1] En el tercer ejercicio consecutivo todavía se deduce, con dos ejercicios
anteriores. -/
example :
    importeMachista { alquilerSatisfecho := euros 6000, ejerciciosPreviosConsecutivos := 2 } =
      euros 1000 := by decide

/-- [Cataluña 612-11.1] El cuarto ejercicio consecutivo ya no da derecho a la deducción. -/
example :
    importeMachista { alquilerSatisfecho := euros 6000, ejerciciosPreviosConsecutivos := 3 } = 0 := by
  decide

/-- [Cataluña 612-11.2] Sin acreditación de la condición de víctima por los medios de la Ley 5/2008 no
hay deducción, por mucho que se pague alquiler. -/
example :
    importeMachista { alquilerSatisfecho := euros 6000, acreditadaComoVictima := false } = 0 := by
  decide

/-- [Cataluña 612-11.1] La base imponible total menos el mínimo personal y familiar puede llegar a los
30.000 € y no puede pasarlos. -/
example :
    importeMachista { alquilerSatisfecho := euros 6000, baseImponibleMenosMinimo := euros 30000 } =
      euros 1000 := by decide

example :
    importeMachista { alquilerSatisfecho := euros 6000, baseImponibleMenosMinimo := euros 30001 } =
      0 := by decide

/-- [Cataluña 612-11.1] La elevación es decidible y se comprueba con `decide`: basta la discapacidad y,
en la lectura acumulativa, hacen falta las dos circunstancias. -/
example : ElevacionProcede { gradoDiscapacidad := .grado65OMas } {} := by decide
example : ¬ElevacionProcede { gradoDiscapacidad := .grado33 } {} := by decide
example : ¬ElevacionProcede { gradoDiscapacidad := .grado65OMas }
    { elevacionExigeAmbasCircunstancias := true } := by decide

/-- [Cataluña 612-11.1] [Cataluña 612-11.2] Los tres requisitos del derecho a la deducción, cada uno con
su comprobación. -/
example : ({ alquilerSatisfecho := euros 6000 } : DatosMachista).TieneDerecho {} := by decide
example : ¬({ alquilerSatisfecho := euros 6000, acreditadaComoVictima := false } :
    DatosMachista).TieneDerecho {} := by decide
example : ¬({ alquilerSatisfecho := euros 6000, baseImponibleMenosMinimo := euros 30001 } :
    DatosMachista).TieneDerecho {} := by decide
example : ¬({ alquilerSatisfecho := euros 6000, ejerciciosPreviosConsecutivos := 3 } :
    DatosMachista).TieneDerecho {} := by decide

/-! ## Teoremas -/

/-- [Cataluña 612-11.1] La deducción nunca supera el tope de su modalidad: 1.000 € con el 20 % y 1.200 €
con el 25 %. -/
theorem importeMachista_le_tope (d : DatosMachista) (c : Criterios) (p : ParametrosMachista) :
    importeMachista d c p ≤ topeMachista d c p := by
  unfold importeMachista
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · exact minCentimos_le_der _ _

/-- [Cataluña 612-11.1] El porcentaje que aplica el modelo nunca pasa del 25 % del precepto: es el 20 %
o el 25 % del texto. -/
theorem porcentajeMachista_le_25 (d : DatosMachista) (c : Criterios) (p : ParametrosMachista)
    (h1 : p.porcentajePB ≤ 2500) (h2 : p.porcentajeElevadoPB ≤ 2500) :
    porcentajeMachista d c p ≤ 2500 := by
  unfold porcentajeMachista
  split
  · exact h2
  · exact h1

/-- [Cataluña 612-11.1] La deducción nunca supera el 25 % de las cantidades satisfechas en el alquiler,
que es el porcentaje máximo del precepto. -/
theorem importeMachista_le_25 (d : DatosMachista) (c : Criterios) :
    importeMachista d c {} ≤ aplicarPB d.alquilerSatisfecho 2500 := by
  unfold importeMachista
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.zero_le _
      · exact Nat.le_trans (minCentimos_le_izq _ _)
          (aplicarPB_mono d.alquilerSatisfecho
            (porcentajeMachista_le_25 d c {} (by decide) (by decide)))

/-- [Cataluña 612-11.1] El tope de la modalidad aplicable es el de 1.200 € como máximo, coincida o no la
elevación con la del texto. -/
theorem topeMachista_le_1200 (d : DatosMachista) (c : Criterios) :
    topeMachista d c {} ≤ euros 1200 := by
  unfold topeMachista
  split
  · exact Nat.le_refl _
  · decide

/-- [Cataluña 612-11.1] Las dos circunstancias de elevación no se suman: la deducción de quien reúne la
discapacidad del 65 % y un hijo menor a cargo nunca pasa de los 1.200 € del tope elevado. -/
theorem importeMachista_le_1200 (d : DatosMachista) (c : Criterios) :
    importeMachista d c {} ≤ euros 1200 :=
  Nat.le_trans (importeMachista_le_tope d c {}) (topeMachista_le_1200 d c)

/-- [Cataluña 612-11.2] Sin acreditación de la condición de víctima por los medios de la Ley 5/2008 no
hay deducción, aunque se paguen 6.000 € de alquiler. -/
theorem importeMachista_eq_cero_sinAcreditacion (d : DatosMachista) (c : Criterios)
    (p : ParametrosMachista) (h : d.acreditadaComoVictima = false) : importeMachista d c p = 0 := by
  simp [importeMachista, h]

/-- [Cataluña 612-11.1] Superado el límite de 30.000 € de base imponible total menos el mínimo personal y
familiar no hay deducción, sea cual sea el alquiler satisfecho. -/
theorem importeMachista_eq_cero_baseSuperada (d : DatosMachista) (c : Criterios)
    (p : ParametrosMachista) (h : p.limiteBaseImponibleMenosMinimo < d.baseImponibleMenosMinimo) :
    importeMachista d c p = 0 := by
  simp [importeMachista, h]

/-- [Cataluña 612-11.1] Agotados los tres ejercicios consecutivos no hay deducción: el cuarto queda
fuera. -/
theorem importeMachista_eq_cero_cuartoEjercicio (d : DatosMachista) (c : Criterios)
    (p : ParametrosMachista) (h : p.ejerciciosMaximosConsecutivos ≤ d.ejerciciosPreviosConsecutivos) :
    importeMachista d c p = 0 := by
  simp [importeMachista, h]

end LeyEspanola.Territorial.DeduccionesIRPFCatalunaViolenciaMachista
