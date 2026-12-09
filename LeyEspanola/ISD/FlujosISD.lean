import LeyEspanola.ISD.Tipos
import LeyEspanola.ISD.SucesionesYDonaciones

/-!
# Flujos completos del Impuesto sobre Sucesiones y Donaciones: de la base imponible a la cuota

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que ya declaran `LeyEspanola/ISD/Tipos.lean` y
`LeyEspanola/ISD/SucesionesYDonaciones.lean`, para comprobar que la cadena de la liquidación se
sostiene: que el resultado de cada paso alimenta al siguiente sin que ningún módulo lo dé por
cumplido en falso y sin que la conjunción pierda ni invente un céntimo. Cuando un paso no se puede
encadenar con la definición del módulo que lo formaliza, se dice aquí —y no se toca el otro
módulo—.

La cadena que recorre cada flujo es la de los arts. 9 a 22 de la LISD:

1. **Base imponible** ([LISD 9.1]): «el valor neto de la adquisición individual de cada
   causahabiente», esto es, el valor de los bienes y derechos del caudal relicto —o de lo donado—
   minorado por las cargas y deudas que fueren deducibles. `baseImponible`.
2. **Reducciones**: en la sucesión, las del art. 20.2 —parentesco de los grupos I a IV
   ([LISD 20.2.a]), discapacidad ([LISD 20.2.a]), seguro de vida ([LISD 20.2.b]), empresa familiar
   ([LISD 20.2.c]) y vivienda habitual ([LISD 20.2.c])—; en la donación, solo las de los apartados
   6 y 7 ([LISD 20.5]). `reduccionMortisCausa`, `reduccionDonacionEmpresaFamiliar` y
   `reduccionPatrimonioHistorico`.
3. **Base liquidable** ([LISD 20.1]): la base imponible menos las reducciones del Estado y las de
   la Comunidad Autónoma, en ese orden; en la donación «coincidirá, en todo caso, con la
   imponible, salvo lo dispuesto en los siguientes apartados» ([LISD 20.5]). `baseLiquidable` y
   `baseLiquidableEnDonacion`.
4. **Cuota íntegra** ([LISD 21.1]): la escala estatal de dieciséis tramos del art. 21.2 aplicada a
   la base liquidable. `cuotaIntegraEstatal`.
5. **Coeficiente multiplicador** ([LISD 22.2]) del tramo de patrimonio preexistente
   ([LISD 22.3]) y del grupo de parentesco. `coeficienteEstatal`.
6. **Cuota tributaria** ([LISD 22.1]): la cuota íntegra multiplicada por el coeficiente, con la
   corrección del error de salto del art. 22.2. `cuotaTributaria` y `cuotaTributariaCorregida`.

Además de la sucesión «mortis causa» y de la donación, cada flujo se comprueba con escenarios
concretos —un cónyuge supérstite, un hijo menor con discapacidad, un extraño, un sobrino, una
empresa familiar, dos donaciones y dos casos límite— y con los teoremas de la última sección,
«Integración entre flujos», que van de un paso al siguiente y de un flujo al otro.

Simplificación: el flujo recibe el caudal relicto ya valorado: no vuelve a aplicar el art. 9
(`valorBien`, `Comprobacion`) ni el ajuar doméstico del art. 15 (`ajuarDomestico`), que el módulo
calcula por separado. La base imponible del flujo es, así, la del art. 9.1 sobre un valor de los
bienes que ya incorpora, en su caso, el ajuar de la masa hereditaria.
Caso: un caudal relicto de 300.000 € con un ajuar por defecto de 9.000 € entra en el flujo como
309.000 € de `valorDeLosBienes`; si se pasara 300.000 €, la cuota bajaría con el mismo caudal.
Fuente: LISD arts. 9.1 y 15 (BOE-A-1987-28141, texto consolidado de 28/12/2022).

Simplificación: el flujo lleva `Criterios` porque la reducción de la vivienda habitual depende de
`limiteViviendaSobreReduccion` ([LISD 20.2.c]); los otros dos criterios del módulo —el del usufructo
vitalicio del art. 26.a) y el del ajuar del art. 15— no alcanzan a estas magnitudes.
Caso: una vivienda habitual de 400.000 € reduce 122.606,47 € con la lectura adoptada y 116.476,14 €
con la otra; el resto de la cadena cambia en consecuencia.
Fuente: LISD art. 20.2.c), párrafo tercero.

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: `SucesionesYDonaciones.baseLiquidableMortisCausa` resta las reducciones del
art. 20.2 sin preguntar antes si proceden. El art. 20.2, párrafo primero, las reserva a los casos en
que «la Comunidad Autónoma no hubiese regulado las reducciones a que se refiere el apartado anterior
o no resultase aplicable a los sujetos pasivos la normativa propia de la Comunidad», y el módulo
tiene la puerta —`reduccionesEstatalesAplicables`— pero ninguna de sus definiciones la consume. El
flujo la cierra en `reduccionEstatalDeLaSucesion` y no toca el otro módulo.
Caso: base imponible de 400.000 € y Grupo II en una Comunidad que ha regulado y cuya norma se aplica:
`baseLiquidableMortisCausa` da 384.043,13 € y el flujo, sin reducción estatal, 400.000 €.
Fuente: LISD art. 20.2, párrafo primero.

Desajuste del modelo: la escala y los coeficientes de la Comunidad Autónoma no tienen importes.
`NormaAutonomica` es un interruptor —`SeAplica`, `escalaEstatalAplicable`, `tarifaEstatalObligatoria`
y `coeficienteEstatalObligatorio`— y las dos tablas del módulo —la escala del art. 21.2 y los
coeficientes del art. 22.2— son las estatales, de modo que el flujo aplica siempre una y otra y solo
es exacto cuando procede la escala estatal.
La cuota de una Comunidad con escala propia queda, por tanto, fuera del alcance de este módulo.
Caso: 350.000 € de base liquidable, Grupo II y 200.000 € de patrimonio preexistente: el flujo cobra
68.216,81 € con la escala estatal aunque la Comunidad haya aprobado la suya.
Fuente: LISD arts. 21.1, 21.3, 22.1 y 22.4.

Interpretación: los apartados 6 y 7 del art. 20 son reducciones alternativas y no acumulables sobre
la misma donación. El módulo declara `reduccionDonacionEmpresaFamiliar` y
`reduccionPatrimonioHistorico` como dos funciones independientes y `baseLiquidableEnDonacion` recibe
una sola reducción ya sumada, de modo que nada impide sumar las dos; el flujo lo impide con
`ModalidadDeReduccion`, que obliga a elegir. Es la lectura que corresponde a los dos preceptos: cada
uno reduce «la base imponible» de una donación cuyos bienes tienen una naturaleza —empresa o
patrimonio histórico— y no dos.
Caso: donación de 300.000 € cuyos bienes cumplen a la vez los requisitos de los arts. 20.6 y 20.7:
sumando las dos reducciones salen 570.000 €, la base liquidable se trunca a cero y no se paga nada;
eligiendo una modalidad, la reducción es de 285.000 €, la base liquidable de 15.000 € y la cuota
tributaria de 1.207,05 €.
Fuente: LISD arts. 20.5, 20.6 y 20.7.
-/

namespace LeyEspanola.ISD.FlujosISD

open LeyEspanola.ISD
open LeyEspanola.ISD.SucesionesYDonaciones

/-! ## La cadena de la liquidación «mortis causa»

Los seis pasos de los arts. 9, 20, 21 y 22 sobre una adquisición por herencia, legado o cualquier
otro título sucesorio ([LISD 3.1.a]). El escenario es un dato —`Sucesion`— y cada paso, una
definición que toma el anterior: así el encadenamiento es el que se comprueba, no un cálculo escrito
de un tirón. -/

/-- [LISD 3.1.a] [LISD 9.1] [LISD 20.1] [LISD 20.2] [LISD 22.3] Datos de una liquidación por
sucesión: el valor de los bienes y derechos del caudal relicto y sus cargas y deudas deducibles
([LISD 9.1]); los datos de las reducciones estatales del art. 20.2, con el grupo de parentesco, la
edad, la discapacidad, los seguros de vida, la empresa familiar y la vivienda habitual
([LISD 20.2]); la norma propia de la Comunidad Autónoma y su reducción ([LISD 20.1]); y el
patrimonio preexistente del contribuyente ([LISD 22.3]). -/
structure Sucesion where
  /-- [LISD 9.1] Valor de los bienes y derechos que integran el caudal relicto. -/
  valorDeLosBienes : Centimos := 0
  /-- [LISD 9.1] Cargas y deudas que fueren deducibles. -/
  cargasYDeudasDeducibles : Centimos := 0
  /-- [LISD 20.2] Datos de las reducciones estatales del apartado 2. -/
  causahabiente : MortisCausa := {}
  /-- [LISD 20.1] [LISD 20.2] Norma propia de la Comunidad Autónoma. -/
  normaAutonomica : NormaAutonomica := {}
  /-- [LISD 20.1] Reducciones de la Comunidad Autónoma, que se aplican después de las del Estado. -/
  reduccionDeLaComunidad : Centimos := 0
  /-- [LISD 22.3] Reglas de valoración del patrimonio preexistente. -/
  patrimonio : PatrimonioPreexistente := {}
  /-- [LISD 22.3] Valor del patrimonio del contribuyente según el Impuesto sobre el Patrimonio. -/
  valorSegunElPatrimonio : Centimos := 0
  deriving DecidableEq, Repr

/-- [LISD 9.1] Paso primero: la base imponible es el valor neto de la adquisición, el valor de los
bienes y derechos minorado por las cargas y deudas deducibles. -/
def baseImponibleDeLaSucesion (s : Sucesion) : Centimos :=
  baseImponible s.valorDeLosBienes s.cargasYDeudasDeducibles

/-- [LISD 20.2] Paso segundo: las reducciones estatales del apartado 2, que solo se practican «si la
Comunidad Autónoma no hubiese regulado las reducciones a que se refiere el apartado anterior o no
resultase aplicable a los sujetos pasivos la normativa propia de la Comunidad». -/
def reduccionEstatalDeLaSucesion (s : Sucesion) (c : Criterios := {}) : Centimos :=
  if reduccionesEstatalesAplicables s.normaAutonomica then reduccionMortisCausa s.causahabiente c
  else 0

/-- [LISD 20.1] Paso tercero: la base liquidable se obtiene aplicando «en primer lugar, las del
Estado y, a continuación, las de las Comunidades Autónomas». -/
def baseLiquidableDeLaSucesion (s : Sucesion) (c : Criterios := {}) : Centimos :=
  baseLiquidable (baseImponibleDeLaSucesion s) (reduccionEstatalDeLaSucesion s c)
    s.reduccionDeLaComunidad

/-- [LISD 21.1] [LISD 21.2] Paso cuarto: la cuota íntegra es la escala estatal aplicada a la base
liquidable. -/
def cuotaIntegraDeLaSucesion (s : Sucesion) (c : Criterios := {}) : Centimos :=
  cuotaIntegraEstatal (baseLiquidableDeLaSucesion s c)

/-- [LISD 22.3] Valor del patrimonio preexistente del contribuyente, con las exclusiones y adiciones
del art. 22.3. -/
def patrimonioPreexistenteDeLaSucesion (s : Sucesion) : Centimos :=
  s.patrimonio.valor s.valorSegunElPatrimonio

/-- [LISD 22.1] [LISD 22.2] Paso sexto: la cuota tributaria es la cuota íntegra multiplicada por el
coeficiente del tramo de patrimonio preexistente y del grupo de parentesco. -/
def cuotaTributariaDeLaSucesion (s : Sucesion) (c : Criterios := {}) : Centimos :=
  cuotaTributaria (cuotaIntegraDeLaSucesion s c) (patrimonioPreexistenteDeLaSucesion s)
    s.causahabiente.grupo

/-- [LISD 22.2] La misma cuota con la corrección del error de salto del art. 22.2: cuando el salto de
coeficiente cuesta más que el patrimonio que lo provoca, la cuota se reduce en el exceso. -/
def cuotaTributariaCorregidaDeLaSucesion (s : Sucesion) (c : Criterios := {}) : Centimos :=
  cuotaTributariaCorregida (cuotaIntegraDeLaSucesion s c) (patrimonioPreexistenteDeLaSucesion s)
    s.causahabiente.grupo

/-! ## La cadena de la liquidación en las donaciones

En la donación el recorrido es más corto y no es el mismo: el art. 20.5 cierra el paso de la base
liquidable a las reducciones de los apartados 6 y 7 y deja fuera las del apartado 2, de modo que ni
el parentesco, ni la edad, ni la discapacidad, ni el seguro de vida reducen lo donado ([LISD 20.5]).
Las dos reducciones que quedan son alternativas ([LISD 20.6], [LISD 20.7]) y el flujo lo hace
explícito. -/

/-- [LISD 20.5] [LISD 20.6] [LISD 20.7] Reducción que se practica en la donación: la del 95 por 100
de la empresa familiar o de las participaciones ([LISD 20.6]), la del 95 por 100 de los bienes del
Patrimonio Histórico ([LISD 20.7]) o ninguna. Son alternativas, no acumulables: ver la
«Interpretación» del docstring del módulo.
Caso: una donación que cumpla los requisitos de los dos apartados reduce 285.000 € de 300.000 € con
la modalidad de empresa familiar y no 570.000 €.
Fuente: LISD arts. 20.5, 20.6 y 20.7. -/
inductive ModalidadDeReduccion where
  /-- [LISD 20.6] Reducción del 95 por 100 del valor de adquisición de la empresa individual, negocio
  profesional o participaciones. -/
  | empresaFamiliar
  /-- [LISD 20.7] Reducción del 95 por 100 del valor de adquisición de los bienes del Patrimonio
  Histórico Español o de las Comunidades Autónomas. -/
  | patrimonioHistorico
  /-- [LISD 20.5] Sin reducción: la base liquidable coincide con la imponible. -/
  | ninguna
  deriving DecidableEq, Repr

/-- [LISD 3.1.b] [LISD 9.1] [LISD 20.5] [LISD 22.2] Datos de una liquidación por donación: el valor
de lo donado y sus cargas y deudas deducibles ([LISD 9.1]), la modalidad de reducción de los
apartados 6 y 7 con sus datos ([LISD 20.5]), el grupo de parentesco del donatario ([LISD 22.2]) y el
patrimonio preexistente ([LISD 22.3]). -/
structure Donacion where
  /-- [LISD 9.1] Valor de los bienes y derechos donados. -/
  valorDeLosBienes : Centimos := 0
  /-- [LISD 9.1] Cargas y deudas que fueren deducibles. -/
  cargasYDeudasDeducibles : Centimos := 0
  /-- [LISD 20.5] [LISD 20.6] [LISD 20.7] Modalidad de reducción que se practica. -/
  modalidad : ModalidadDeReduccion := .ninguna
  /-- [LISD 20.6] Datos de la reducción por donación de empresa familiar. -/
  empresaFamiliar : DonacionEmpresaFamiliar := {}
  /-- [LISD 20.7] Datos de la reducción por donación de bienes del Patrimonio Histórico. -/
  patrimonioHistorico : DonacionPatrimonioHistorico := {}
  /-- [LISD 22.2] Grupo de parentesco del donatario, que fija el coeficiente multiplicador. -/
  grupo : GrupoParentesco := .iv
  /-- [LISD 22.3] Reglas de valoración del patrimonio preexistente. -/
  patrimonio : PatrimonioPreexistente := {}
  /-- [LISD 22.3] Valor del patrimonio del donatario según el Impuesto sobre el Patrimonio. -/
  valorSegunElPatrimonio : Centimos := 0
  deriving DecidableEq, Repr

/-- [LISD 9.1] Paso primero de la donación: el valor de lo donado menos las cargas y deudas
deducibles. -/
def baseImponibleDeLaDonacion (d : Donacion) : Centimos :=
  baseImponible d.valorDeLosBienes d.cargasYDeudasDeducibles

/-- [LISD 20.5] [LISD 20.6] [LISD 20.7] Paso segundo: la reducción de la modalidad elegida y ninguna
otra. -/
def reduccionDeLaDonacion (d : Donacion) : Centimos :=
  match d.modalidad with
  | .empresaFamiliar => reduccionDonacionEmpresaFamiliar d.empresaFamiliar
  | .patrimonioHistorico => reduccionPatrimonioHistorico d.patrimonioHistorico
  | .ninguna => 0

/-- [LISD 20.5] Paso tercero: en la donación «la base liquidable coincidirá, en todo caso, con la
imponible, salvo lo dispuesto en los siguientes apartados», de modo que solo la reducen los
apartados 6 y 7. -/
def baseLiquidableDeLaDonacion (d : Donacion) : Centimos :=
  baseLiquidableEnDonacion (baseImponibleDeLaDonacion d) (reduccionDeLaDonacion d)

/-- [LISD 21.1] [LISD 21.2] Paso cuarto: la escala estatal aplicada a la base liquidable de la
donación. -/
def cuotaIntegraDeLaDonacion (d : Donacion) : Centimos :=
  cuotaIntegraEstatal (baseLiquidableDeLaDonacion d)

/-- [LISD 22.3] Valor del patrimonio preexistente del donatario. -/
def patrimonioPreexistenteDeLaDonacion (d : Donacion) : Centimos :=
  d.patrimonio.valor d.valorSegunElPatrimonio

/-- [LISD 22.1] [LISD 22.2] Paso sexto de la donación: la cuota íntegra multiplicada por el
coeficiente del tramo de patrimonio preexistente y del grupo de parentesco. -/
def cuotaTributariaDeLaDonacion (d : Donacion) : Centimos :=
  cuotaTributaria (cuotaIntegraDeLaDonacion d) (patrimonioPreexistenteDeLaDonacion d) d.grupo

/-! ## Escenario 1. Cónyuge supérstite (Grupo II) sobre un caudal de 400.000 € con 40.000 € de deudas -/

/-- [LISD 9.1] [LISD 20.2.a] [LISD 22.3] Un cónyuge de 55 años hereda 400.000 € con 40.000 € de deudas
deducibles y tiene un patrimonio preexistente de 200.000 €: el causahabiente del Grupo II, el primer
tramo de patrimonio y el coeficiente 1,0000. -/
def escenarioConyuge : Sucesion :=
  { valorDeLosBienes := euros 400000
    cargasYDeudasDeducibles := euros 40000
    causahabiente := { grupo := .ii, edadDelCausahabiente := 55 }
    valorSegunElPatrimonio := euros 200000 }

/-- [LISD 9.1] 400.000 € menos 40.000 € de deudas: 360.000 € de base imponible. -/
example : baseImponibleDeLaSucesion escenarioConyuge = euros 360000 := by decide

/-- [LISD 20.2.a] El Grupo II reduce 15.956,87 € y nada más: sin discapacidad, sin seguro de vida y
sin empresa familiar ni vivienda habitual no hay otras reducciones. -/
example : reduccionEstatalDeLaSucesion escenarioConyuge = eurosC 15956 87 := by decide

/-- [LISD 20.1] 360.000 € menos 15.956,87 €: 344.043,13 € de base liquidable. -/
example : baseLiquidableDeLaSucesion escenarioConyuge = eurosC 344043 13 := by decide

/-- [LISD 21.2] La base liquidable cae en el tramo que empieza en 239.389,13 €: 40.011,04 € más el
25,50 por 100 de lo que excede, 26.686,77 €; la cuota íntegra es de 66.697,81 €. -/
example : cuotaIntegraDeLaSucesion escenarioConyuge = eurosC 66697 81 := by decide

/-- [LISD 22.2] [LISD 22.3] Con 200.000 € de patrimonio preexistente el coeficiente es 1,0000 y la
cuota tributaria es la íntegra. -/
example : cuotaTributariaDeLaSucesion escenarioConyuge = eurosC 66697 81 := by decide

/-! ## Escenario 2. Hijo de diez años con discapacidad del 65 por 100 y la vivienda habitual -/

/-- [LISD 20.2.a] [LISD 20.2.c] Un hijo de diez años con una discapacidad del 65 por 100 hereda
500.000 €, entre ellos la vivienda habitual de 200.000 € que se mantiene los diez años, con
500.000 € de patrimonio preexistente: acumula el tope del Grupo I, la reducción por discapacidad y
la de la vivienda habitual. -/
def escenarioHijoDiscapacitado : Sucesion :=
  { valorDeLosBienes := euros 500000
    causahabiente :=
      { grupo := .i
        edadDelCausahabiente := 10
        gradoDeDiscapacidad := 65
        viviendaHabitual :=
          { valorDeLaVivienda := euros 200000
            causahabienteCualificado := true
            permanencia := ⟨10, false⟩ } }
    valorSegunElPatrimonio := euros 500000 }

/-- [LISD 20.2.a] [LISD 20.2.c] Las tres reducciones se acumulan: 47.858,59 € del Grupo I —el tope—,
150.253,03 € por la discapacidad del 65 por 100 y 122.606,47 € —el límite— por la vivienda habitual,
en total 320.718,09 €. -/
example : reduccionEstatalDeLaSucesion escenarioHijoDiscapacitado = eurosC 320718 9 := by decide

/-- [LISD 20.1] 500.000 € menos 320.718,09 €: 179.281,91 € de base liquidable. -/
example : baseLiquidableDeLaSucesion escenarioHijoDiscapacitado = eurosC 179281 91 := by decide

/-- [LISD 21.2] La base liquidable cae en el tramo que empieza en 159.634,83 €: 23.063,25 € más el
21,25 por 100 de 19.647,08 €, 4.175,00 €; la cuota íntegra es de 27.238,25 €. -/
example : cuotaIntegraDeLaSucesion escenarioHijoDiscapacitado = eurosC 27238 25 := by decide

/-- [LISD 22.2] Con 500.000 € de patrimonio preexistente el Grupo I pasa al coeficiente 1,0500:
27.238,25 € por 1,05 son 28.600,16 €. -/
example : cuotaTributariaDeLaSucesion escenarioHijoDiscapacitado = eurosC 28600 16 := by decide

/-! ## Escenario 3. Un extraño (Grupo IV) sobre 90.000 € de base imponible -/

/-- [LISD 20.2.a] [LISD 22.2] Un extraño de 40 años hereda 100.000 € con 10.000 € de deudas y tiene
100.000 € de patrimonio preexistente: no tiene reducción por parentesco y su coeficiente duplica la
cuota desde el primer tramo. -/
def escenarioExtrano : Sucesion :=
  { valorDeLosBienes := euros 100000
    cargasYDeudasDeducibles := euros 10000
    causahabiente := { grupo := .iv, edadDelCausahabiente := 40 }
    valorSegunElPatrimonio := euros 100000 }

/-- [LISD 20.2.a] «En las adquisiciones por colaterales de cuarto grado, grados más distantes y
extraños, no habrá lugar a reducción»: la base liquidable es la imponible, 90.000 €. -/
example : reduccionEstatalDeLaSucesion escenarioExtrano = 0 ∧
    baseLiquidableDeLaSucesion escenarioExtrano = euros 90000 := by decide

/-- [LISD 20.2.a] Con el mismo caudal, un hermano (Grupo III) tiene la reducción de su grupo —
7.993,46 €— y no la del extraño, que es ninguna: lo que decide es el grupo y no la relación familiar
concreta. -/
example :
    reduccionEstatalDeLaSucesion
        { escenarioExtrano with causahabiente := { grupo := .iii, edadDelCausahabiente := 40 } } =
      eurosC 7993 46 := by decide

/-- [LISD 21.2] 90.000 € de base liquidable: 9.166,06 € del tramo que empieza en 79.880,52 € más el
16,15 por 100 de 10.119,48 €, 1.634,29 €; la cuota íntegra es de 10.800,35 €. -/
example : cuotaIntegraDeLaSucesion escenarioExtrano = eurosC 10800 35 := by decide

/-- [LISD 22.2] El Grupo IV paga el coeficiente 2,0000 en el primer tramo: 21.600,70 €, justo el doble
de la cuota íntegra. -/
example : cuotaTributariaDeLaSucesion escenarioExtrano = eurosC 21600 70 := by decide

/-- [LISD 22.2] La cuota del extraño es exactamente el doble de la íntegra, sin corrección de error de
salto que la rebaje: en el primer tramo no hay coeficiente inmediato inferior. -/
example : cuotaTributariaCorregidaDeLaSucesion escenarioExtrano =
    cuotaIntegraDeLaSucesion escenarioExtrano + cuotaIntegraDeLaSucesion escenarioExtrano := by decide

/-! ## Escenario 4. Empresa familiar «mortis causa» con patrimonio preexistente alto -/

/-- [LISD 20.2.c] [LISD 22.2] Un hijo de 50 años hereda 1.000.000 €, del que 600.000 € es una empresa
familiar que consolida el pleno dominio y se mantiene diez años, con 3.000.000 € de patrimonio
preexistente: reducción del 95 por 100 de la empresa y coeficiente 1,1000. -/
def escenarioEmpresaFamiliar : Sucesion :=
  { valorDeLosBienes := euros 1000000
    causahabiente :=
      { grupo := .ii
        edadDelCausahabiente := 50
        empresaFamiliar :=
          { valor := euros 600000
            causahabienteCualificado := true
            seConsolidaElPlenoDominio := true
            permanencia := ⟨10, false⟩ } }
    valorSegunElPatrimonio := euros 3000000 }

/-- [LISD 20.2.a] [LISD 20.2.c] La reducción del 95 por 100 de 600.000 € —570.000 €— más los
15.956,87 € del Grupo II: 585.956,87 €. -/
example : reduccionEstatalDeLaSucesion escenarioEmpresaFamiliar = eurosC 585956 87 := by decide

/-- [LISD 20.1] 1.000.000 € menos 585.956,87 €: 414.043,13 € de base liquidable. -/
example : baseLiquidableDeLaSucesion escenarioEmpresaFamiliar = eurosC 414043 13 := by decide

/-- [LISD 21.2] La base liquidable cae en el tramo que empieza en 398.777,54 €: 80.655,08 € más el
29,75 por 100 de 15.265,59 €, 4.541,51 €; la cuota íntegra es de 85.196,59 €. -/
example : cuotaIntegraDeLaSucesion escenarioEmpresaFamiliar = eurosC 85196 59 := by decide

/-- [LISD 22.2] [LISD 22.3] Con 3.000.000 € de patrimonio preexistente el tramo es el tercero y el
coeficiente del Grupo II 1,1000: 85.196,59 € por 1,1 son 93.716,24 €. -/
example : cuotaTributariaDeLaSucesion escenarioEmpresaFamiliar = eurosC 93716 24 := by decide

/-- [LISD 22.2] El cambio de tramo no genera error de salto que corregir: el incremento de cuota,
4.259,83 €, es muy inferior al de patrimonio que lo provoca, 992.619,57 €. -/
example : cuotaTributariaCorregidaDeLaSucesion escenarioEmpresaFamiliar =
    cuotaTributariaDeLaSucesion escenarioEmpresaFamiliar := by decide

/-! ## Escenario 5. Donación de una empresa familiar -/

/-- [LISD 20.6] [LISD 22.2] Un padre de 70 años dona a su hijo una empresa familiar de 300.000 € que
se mantiene diez años; el donatario tiene 100.000 € de patrimonio preexistente: reducción del 95 por
100 de lo donado y coeficiente 1,0000 del Grupo II. -/
def escenarioDonacionEmpresa : Donacion :=
  { valorDeLosBienes := euros 300000
    modalidad := .empresaFamiliar
    empresaFamiliar :=
      { valorDeAdquisicion := euros 300000
        donante := ⟨70, false⟩
        permanencia := ⟨10, false⟩ }
    grupo := .ii
    valorSegunElPatrimonio := euros 100000 }

/-- [LISD 20.5] [LISD 20.6] La donación reduce el 95 por 100 de 300.000 €: 285.000 €. -/
example : reduccionDeLaDonacion escenarioDonacionEmpresa = euros 285000 := by decide

/-- [LISD 20.5] La base liquidable coincide con la imponible menos esa reducción: 15.000 €. -/
example : baseLiquidableDeLaDonacion escenarioDonacionEmpresa = euros 15000 := by decide

/-- [LISD 21.2] 15.000 € caen en el segundo tramo: 611,50 € más el 8,50 por 100 de 7.006,54 €,
595,55 €; la cuota íntegra es de 1.207,05 €. -/
example : cuotaIntegraDeLaDonacion escenarioDonacionEmpresa = eurosC 1207 5 := by decide

/-- [LISD 22.2] Con 100.000 € de patrimonio preexistente el coeficiente del Grupo II es 1,0000 y la
cuota tributaria es la íntegra. -/
example : cuotaTributariaDeLaDonacion escenarioDonacionEmpresa = eurosC 1207 5 := by decide

/-! ## Escenario 6. Donación de bienes del Patrimonio Histórico a un sobrino (Grupo III) -/

/-- [LISD 20.7] [LISD 22.2] Un tío de 70 años dona a su sobrino bienes del Patrimonio Histórico por
200.000 € que se mantienen diez años; el sobrino, Grupo III, tiene 3.000.000 € de patrimonio
preexistente. -/
def escenarioDonacionHistorico : Donacion :=
  { valorDeLosBienes := euros 200000
    modalidad := .patrimonioHistorico
    patrimonioHistorico :=
      { valorDeAdquisicion := euros 200000
        donante := ⟨70, false⟩
        permanencia := ⟨10, false⟩ }
    grupo := .iii
    valorSegunElPatrimonio := euros 3000000 }

/-- [LISD 20.5] [LISD 20.7] La reducción del 95 por 100 de 200.000 € es de 190.000 € y la base
liquidable de 10.000 €. -/
example : reduccionDeLaDonacion escenarioDonacionHistorico = euros 190000 ∧
    baseLiquidableDeLaDonacion escenarioDonacionHistorico = euros 10000 := by decide

/-- [LISD 21.2] 10.000 € caen en el segundo tramo: 611,50 € más el 8,50 por 100 de 2.006,54 €,
170,55 €; la cuota íntegra es de 782,05 €. -/
example : cuotaIntegraDeLaDonacion escenarioDonacionHistorico = eurosC 782 5 := by decide

/-- [LISD 22.2] Con 3.000.000 € de patrimonio preexistente el Grupo III paga el coeficiente 1,7471:
782,05 € por 1,7471 son 1.366,31 €. -/
example : cuotaTributariaDeLaDonacion escenarioDonacionHistorico = eurosC 1366 31 := by decide

/-! ## Escenario 7. La norma autonómica desplaza las reducciones estatales -/

/-- [LISD 20.1] [LISD 20.2] [LISD 22.2] El mismo cónyuge del escenario 1, en una Comunidad que ha
regulado sus propias reducciones y cuya norma le resulta aplicable, con 50.000 € de reducción
autonómica: la estatal del art. 20.2 no se practica. -/
def escenarioAutonomico : Sucesion :=
  { valorDeLosBienes := euros 400000
    causahabiente := { grupo := .ii, edadDelCausahabiente := 55 }
    normaAutonomica := NormaAutonomica.mk true true
    reduccionDeLaComunidad := euros 50000
    valorSegunElPatrimonio := euros 200000 }

/-- [LISD 20.2] Con la norma autonómica aplicable la reducción estatal es cero: los 15.956,87 € del
Grupo II no se practican. -/
example : reduccionEstatalDeLaSucesion escenarioAutonomico = 0 := by decide

/-- [LISD 20.1] [LISD 20.2] La misma sucesión sin norma autonómica que la desplace: el contraescenario
con el que se mide el efecto del art. 20.2, párrafo primero. -/
def escenarioConyugeSinNormaAutonomica : Sucesion :=
  { valorDeLosBienes := euros 400000
    causahabiente := { grupo := .ii, edadDelCausahabiente := 55 }
    normaAutonomica := NormaAutonomica.mk false true
    valorSegunElPatrimonio := euros 200000 }

/-- [LISD 20.1] 400.000 € menos 50.000 € de la Comunidad: 350.000 € de base liquidable. -/
example : baseLiquidableDeLaSucesion escenarioAutonomico = euros 350000 := by decide

/-- [LISD 20.1] [LISD 20.2] Sin la reducción autonómica, los 400.000 € del caudal menos los 15.956,87 €
del art. 20.2.a) dejan la base liquidable en 384.043,13 €: el flujo separa los dos casos por 34.043,13 €. -/
example : baseLiquidableDeLaSucesion escenarioConyugeSinNormaAutonomica = eurosC 384043 13 := by decide

/-- [LISD 21.2] 350.000 € de base liquidable: 40.011,04 € del tramo que empieza en 239.389,13 € más el
25,50 por 100 de 110.610,87 €, 28.205,77 €; la cuota íntegra es de 68.216,81 €. -/
example : cuotaIntegraDeLaSucesion escenarioAutonomico = eurosC 68216 81 := by decide

/-- [LISD 22.2] Con 200.000 € de patrimonio preexistente y el coeficiente 1,0000 del Grupo II, la
cuota tributaria es de 68.216,81 €. -/
example : cuotaTributariaDeLaSucesion escenarioAutonomico = eurosC 68216 81 := by decide

/-! ## Escenario 8. Las reducciones agotan la base: la cadena termina en cero -/

/-- [LISD 20.1] [LISD 20.2.a] Un hijo de cinco años hereda 20.000 € sin patrimonio preexistente: la
reducción del Grupo I, 47.858,59 €, supera la base imponible y la deja en cero. -/
def escenarioSinBaseLiquidable : Sucesion :=
  { valorDeLosBienes := euros 20000
    causahabiente := { grupo := .i, edadDelCausahabiente := 5 } }

/-- [LISD 20.1] La base liquidable se trunca al cero, no baja de él. -/
example : baseLiquidableDeLaSucesion escenarioSinBaseLiquidable = 0 := by decide

/-- [LISD 21.2] Sobre una base liquidable de cero la escala no cobra nada. -/
example : cuotaIntegraDeLaSucesion escenarioSinBaseLiquidable = 0 := by decide

/-- [LISD 22.1] [LISD 22.2] Y el coeficiente, sea cual sea el tramo y el grupo, multiplica un cero: la
cuota tributaria de los seis pasos es cero. -/
example : cuotaTributariaDeLaSucesion escenarioSinBaseLiquidable = 0 := by decide

/-! ## Integración entre flujos

Los teoremas de esta sección van de un paso al siguiente y de un flujo al otro: que la reducción
estatal que aplica el flujo es exactamente la del art. 20.2 descompuesta en sus cinco conceptos; que
la base liquidable del flujo reproduce la de `baseLiquidableMortisCausa` cuando la norma autonómica
no desplaza la estatal, y que no la supera nunca; que la cuota tributaria es la del art. 22.2 y no
otra; y que un flujo agotado en la base liquidable termina en cero en cualquiera de las dos
liquidaciones. -/

/-- [LISD 20.2] Si la norma de la Comunidad resulta aplicable, las reducciones estatales del apartado
2 no se practican: la reducción que aplica el flujo es cero. -/
theorem la_norma_autonomica_apaga_la_reduccion_estatal (s : Sucesion) (c : Criterios)
    (h : s.normaAutonomica.SeAplica) : reduccionEstatalDeLaSucesion s c = 0 := by
  unfold reduccionEstatalDeLaSucesion
  exact ite_eq_right (la_norma_autonomica_desplaza_la_estatal s.normaAutonomica h)

/-- [LISD 20.2] Sin norma autonómica aplicable, la reducción del flujo es la del art. 20.2 tal como la
calcula `reduccionMortisCausa`. -/
theorem la_reduccion_estatal_es_la_del_art_20_2 (s : Sucesion) (c : Criterios)
    (h : reduccionesEstatalesAplicables s.normaAutonomica) :
    reduccionEstatalDeLaSucesion s c = reduccionMortisCausa s.causahabiente c := by
  unfold reduccionEstatalDeLaSucesion
  exact ite_eq_left h

/-- [LISD 20.2] [LISD 20.2.a] [LISD 20.2.b] [LISD 20.2.c] La reducción que aplica el flujo es la suma
de las cinco reducciones estatales del art. 20.2 y no tiene ningún otro sumando: parentesco,
discapacidad, seguro de vida, empresa familiar y vivienda habitual. -/
theorem la_reduccion_estatal_descompuesta (s : Sucesion) (c : Criterios)
    (h : reduccionesEstatalesAplicables s.normaAutonomica) :
    reduccionEstatalDeLaSucesion s c =
      reduccionPorParentesco s.causahabiente.grupo s.causahabiente.edadDelCausahabiente +
        reduccionPorDiscapacidad s.causahabiente.gradoDeDiscapacidad +
          reduccionSeguroVidaUnica s.causahabiente.seguroConParentescoComputable
            s.causahabiente.cantidadesDeSeguroVida +
            reduccionEmpresaFamiliar s.causahabiente.empresaFamiliar +
              reduccionViviendaHabitual s.causahabiente.viviendaHabitual c := by
  rw [la_reduccion_estatal_es_la_del_art_20_2 s c h]
  rfl

/-- [LISD 20.1] La base liquidable del flujo nunca supera la base imponible: el orden de las
reducciones del art. 20.1 resta, y la resta se trunca al cero. -/
theorem la_base_liquidable_de_la_sucesion_no_supera_la_imponible (s : Sucesion) (c : Criterios) :
    baseLiquidableDeLaSucesion s c ≤ baseImponibleDeLaSucesion s := by
  unfold baseLiquidableDeLaSucesion baseLiquidable restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [LISD 20.1] [LISD 20.2] Con la reducción estatal del art. 20.2 y sin reducción de la Comunidad, la
base liquidable del flujo es exactamente la de `baseLiquidableMortisCausa`: los dos módulos no
discrepan cuando la norma autonómica no entra en juego. -/
theorem el_flujo_reproduce_la_base_liquidable_del_art_20_2 (s : Sucesion) (c : Criterios)
    (h : reduccionesEstatalesAplicables s.normaAutonomica)
    (hComunidad : s.reduccionDeLaComunidad = 0) :
    baseLiquidableDeLaSucesion s c = baseLiquidableMortisCausa s.causahabiente
      (baseImponibleDeLaSucesion s) c := by
  unfold baseLiquidableDeLaSucesion reduccionEstatalDeLaSucesion
  rw [ite_eq_left h]
  unfold baseLiquidable baseLiquidableMortisCausa restarTruncado
  simp [hComunidad]

/-- [LISD 9.1] [LISD 20.1] [LISD 21.2] [LISD 22.2] La cuota tributaria del flujo, escrita de un tirón:
coeficiente del art. 22.2 por la escala del art. 21.2 sobre la base imponible del art. 9.1 menos las
reducciones del art. 20. La cadena no tiene ningún paso más. -/
theorem la_cadena_completa_de_la_sucesion (s : Sucesion) (c : Criterios) :
    cuotaTributariaDeLaSucesion s c =
      aplicarCoeficiente
        (aplicarTarifa tramosTarifaEstatal
          (restarTruncado
            (restarTruncado (baseImponible s.valorDeLosBienes s.cargasYDeudasDeducibles)
              (reduccionEstatalDeLaSucesion s c))
            s.reduccionDeLaComunidad))
        (coeficienteEstatal (tramoPatrimonio (patrimonioPreexistenteDeLaSucesion s))
          s.causahabiente.grupo) := by
  unfold cuotaTributariaDeLaSucesion cuotaIntegraDeLaSucesion baseLiquidableDeLaSucesion
    baseImponibleDeLaSucesion cuotaIntegraEstatal cuotaTributaria baseLiquidable
  rfl

/-- [LISD 22.2] El paso del quinto al sexto es el del art. 22.2: la cuota tributaria del flujo es la
cuota íntegra multiplicada por el coeficiente del tramo de patrimonio preexistente y del grupo de
parentesco. -/
theorem el_coeficiente_del_flujo_es_el_del_art_22_2 (s : Sucesion) (c : Criterios) :
    cuotaTributariaDeLaSucesion s c =
      aplicarCoeficiente (cuotaIntegraDeLaSucesion s c)
        (coeficienteEstatal (tramoPatrimonio (patrimonioPreexistenteDeLaSucesion s))
          s.causahabiente.grupo) := rfl

/-- [LISD 22.2] La corrección del error de salto nunca aumenta la cuota: la cuota tributaria corregida
del flujo es la del art. 22.1 o menos. -/
theorem el_error_de_salto_no_aumenta_la_cuota_del_flujo (s : Sucesion) (c : Criterios) :
    cuotaTributariaCorregidaDeLaSucesion s c ≤ cuotaTributariaDeLaSucesion s c := by
  unfold cuotaTributariaCorregidaDeLaSucesion cuotaTributariaDeLaSucesion
  exact el_error_de_salto_solo_reduce_la_cuota _ _ _

/-- [LISD 9.1] [LISD 20.1] [LISD 20.2] [LISD 21.2] [LISD 22.2] La cuota del flujo es la
`cuotaTributaria` del módulo sobre la `cuotaIntegraEstatal` de la `baseLiquidableMortisCausa`: la
cadena del flujo y la del módulo son la misma cuando la norma autonómica no la desvía. -/
theorem la_cuota_del_flujo_sin_norma_autonomica (s : Sucesion) (c : Criterios)
    (h : reduccionesEstatalesAplicables s.normaAutonomica)
    (hComunidad : s.reduccionDeLaComunidad = 0) :
    cuotaTributariaDeLaSucesion s c =
      cuotaTributaria
        (cuotaIntegraEstatal
          (baseLiquidableMortisCausa s.causahabiente (baseImponibleDeLaSucesion s) c))
        (patrimonioPreexistenteDeLaSucesion s) s.causahabiente.grupo := by
  unfold cuotaTributariaDeLaSucesion
  rw [show cuotaIntegraDeLaSucesion s c =
      cuotaIntegraEstatal
        (baseLiquidableMortisCausa s.causahabiente (baseImponibleDeLaSucesion s) c) from by
    unfold cuotaIntegraDeLaSucesion
    rw [el_flujo_reproduce_la_base_liquidable_del_art_20_2 s c h hComunidad]]

/-- [LISD 20.1] [LISD 21.2] [LISD 22.2] La cadena se agota en cero: si las reducciones dejan la base
liquidable en cero, la escala no cobra y el coeficiente multiplica un cero, de modo que la cuota
tributaria del flujo es cero. -/
theorem sin_base_liquidable_no_hay_cuota_en_la_sucesion (s : Sucesion) (c : Criterios)
    (h : baseLiquidableDeLaSucesion s c = 0) : cuotaTributariaDeLaSucesion s c = 0 := by
  unfold cuotaTributariaDeLaSucesion cuotaIntegraDeLaSucesion at *
  rw [h, show cuotaIntegraEstatal 0 = 0 from by decide]
  unfold cuotaTributaria aplicarCoeficiente
  rw [Nat.zero_mul, Nat.zero_div]

/-- [LISD 20.5] La base liquidable de la donación nunca supera la imponible: el único paso que las
separa es una reducción, y se resta truncando al cero. -/
theorem la_base_liquidable_de_la_donacion_no_supera_la_imponible (d : Donacion) :
    baseLiquidableDeLaDonacion d ≤ baseImponibleDeLaDonacion d := by
  unfold baseLiquidableDeLaDonacion baseLiquidableEnDonacion baseImponibleDeLaDonacion
    restarTruncado
  exact Nat.sub_le _ _

/-- [LISD 20.5] Sin reducción de los apartados 6 y 7, la donación paga sobre toda la base imponible:
«la base liquidable coincidirá, en todo caso, con la imponible». -/
theorem sin_reduccion_la_donacion_paga_sobre_toda_la_base (d : Donacion)
    (h : reduccionDeLaDonacion d = 0) :
    baseLiquidableDeLaDonacion d = baseImponibleDeLaDonacion d := by
  unfold baseLiquidableDeLaDonacion baseLiquidableEnDonacion restarTruncado
  rw [h, Nat.sub_zero]

/-- [LISD 20.5] [LISD 21.2] [LISD 22.2] La cadena de la donación también se agota en cero: sin base
liquidable no hay cuota íntegra ni cuota tributaria. -/
theorem sin_base_liquidable_no_hay_cuota_en_la_donacion (d : Donacion)
    (h : baseLiquidableDeLaDonacion d = 0) : cuotaTributariaDeLaDonacion d = 0 := by
  unfold cuotaTributariaDeLaDonacion cuotaIntegraDeLaDonacion at *
  rw [h, show cuotaIntegraEstatal 0 = 0 from by decide]
  unfold cuotaTributaria aplicarCoeficiente
  rw [Nat.zero_mul, Nat.zero_div]

/-- [LISD 20.5] [LISD 20.6] [LISD 20.7] La modalidad elige una sola reducción: la donación de empresa
familiar aplica la del apartado 6 y nunca la del 7. -/
theorem la_modalidad_elige_una_sola_reduccion (d : Donacion) :
    reduccionDeLaDonacion { d with modalidad := .empresaFamiliar } =
        reduccionDonacionEmpresaFamiliar d.empresaFamiliar ∧
      reduccionDeLaDonacion { d with modalidad := .patrimonioHistorico } =
        reduccionPatrimonioHistorico d.patrimonioHistorico ∧
      reduccionDeLaDonacion { d with modalidad := .ninguna } = 0 := ⟨rfl, rfl, rfl⟩

/-- [LISD 22.2] La tabla de coeficientes no distingue el título de la adquisición: dos liquidaciones del
flujo que llegan con la misma cuota íntegra, el mismo patrimonio preexistente y el mismo grupo de
parentesco pagan lo mismo, una por sucesión y otra por donación. -/
theorem el_mismo_coeficiente_en_los_dos_flujos (s : Sucesion) (d : Donacion) (c : Criterios)
    (hCuota : cuotaIntegraDeLaSucesion s c = cuotaIntegraDeLaDonacion d)
    (hPatrimonio : patrimonioPreexistenteDeLaSucesion s = patrimonioPreexistenteDeLaDonacion d)
    (hGrupo : s.causahabiente.grupo = d.grupo) :
    cuotaTributariaDeLaSucesion s c = cuotaTributariaDeLaDonacion d := by
  unfold cuotaTributariaDeLaSucesion cuotaTributariaDeLaDonacion
  rw [hCuota, hPatrimonio, hGrupo]

/-- [LISD 22.2] El coeficiente de los grupos I y II nunca es inferior a 1,0000: la cuota tributaria no
rebaja la cuota íntegra en ninguno de los cuatro tramos de patrimonio preexistente. -/
theorem el_coeficiente_no_rebaja_la_cuota (cuota patrimonio : Centimos) (g : GrupoParentesco)
    (h : 10000 ≤ coeficienteEstatal (tramoPatrimonio patrimonio) g) :
    cuota ≤ cuotaTributaria cuota patrimonio g := by
  unfold cuotaTributaria aplicarCoeficiente
  have h1 : cuota * 10000 ≤ cuota * coeficienteEstatal (tramoPatrimonio patrimonio) g :=
    Nat.mul_le_mul_left _ h
  have h2 : cuota * 10000 / 10000 ≤
      cuota * coeficienteEstatal (tramoPatrimonio patrimonio) g / 10000 :=
    Nat.div_le_div_right h1
  rwa [Nat.mul_div_cancel _ (by decide : 0 < 10000)] at h2

/-- [LISD 22.2] En el primer tramo de patrimonio preexistente los grupos I y II tienen el coeficiente
1,0000, de modo que su cuota tributaria es exactamente la cuota íntegra. -/
theorem en_el_primer_tramo_los_grupos_i_y_ii_no_pagan_coeficiente (cuota patrimonio : Centimos)
    (g : GrupoParentesco) (h : patrimonio ≤ eurosC 402678 11) (hg : g = .i ∨ g = .ii) :
    cuotaTributaria cuota patrimonio g = cuota := by
  have ht : tramoPatrimonio patrimonio = .hasta402678 := by
    unfold tramoPatrimonio
    rw [ite_eq_left h]
  unfold cuotaTributaria aplicarCoeficiente
  rw [ht]
  rcases hg with rfl | rfl <;>
    · unfold coeficienteEstatal
      exact Nat.mul_div_cancel cuota (by decide : 0 < 10000)

end LeyEspanola.ISD.FlujosISD
