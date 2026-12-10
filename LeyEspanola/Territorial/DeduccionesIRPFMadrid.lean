import LeyEspanola.IRPF.Tipos

/-!
# IRPF: deducciones autonómicas de la Comunidad de Madrid

Catálogo formalizado de las principales deducciones sobre la cuota íntegra autonómica del IRPF
vigentes en la Comunidad de Madrid, con una función agregadora —`totalDeduccionesMadrid`— que devuelve
el importe total en céntimos y las citas de los preceptos aplicados con el importe de cada una.

Se formaliza el Texto Refundido de las Disposiciones Legales de la Comunidad de Madrid en materia de
tributos cedidos por el Estado, aprobado por el Decreto Legislativo 1/2010, de 21 de octubre
(`BOCM-m-2010-90068`), en el texto consolidado del BOE —«Última actualización publicada el 10/07/2026»—,
que no está copiado en `fuentes/`: el contraste se hace contra el texto consolidado del BOE. Las cifras
son las que resultan de las reformas vigentes.

Citas que se abrevian ([Madrid N] es el artículo N del texto refundido):

* [Madrid 3] art. 3, relación de las deducciones sobre la cuota íntegra autonómica, en la redacción de
  la disposición final 1.2 de la Ley 6/2025, de 23 de diciembre (`BOE-A-2026-3218`), que añade la
  letra p) y renumera las anteriores p) a v) como q) a x).
* [Madrid 4] art. 4, deducción por nacimiento o adopción de hijos, en la redacción del art. único.6 de
  la Ley 13/2023, de 15 de diciembre (`BOE-A-2024-5610`), aplicable a los períodos impositivos
  iniciados desde el 1 de enero de 2023.
* [Madrid 6] art. 6, deducción por acogimiento familiar de menores, en la redacción del art. único.8 de
  la Ley 13/2023.
* [Madrid 7] art. 7, deducción por acogimiento no remunerado de mayores de sesenta y cinco años y/o con
  discapacidad, en la redacción del art. único.9 de la Ley 13/2023.
* [Madrid 8] art. 8, deducción por arrendamiento de vivienda habitual, en la redacción del art. único.3
  de la Ley 5/2024, de 20 de noviembre (`BOE-A-2025-3303`), aplicable a los períodos impositivos
  iniciados desde el 1 de enero de 2024.
* [Madrid 11] art. 11, deducción por gastos educativos, en la redacción del art. único.13 de la
  Ley 13/2023.
* [Madrid 11 bis] art. 11 bis, deducción por cuidado de hijos menores de tres años, mayores dependientes
  y personas con discapacidad, en la redacción del art. único.14 de la Ley 13/2023.
* [Madrid 13 bis] art. 13 bis, deducción por la obtención de la condición de familia numerosa, en la
  redacción del art. único.17 de la Ley 13/2023 (añadido por el art. único.8 de la Ley 3/2023, de 16 de
  marzo, `BOE-A-2023-14346`, con efectos desde el 1 de enero de 2023).
* [Madrid 15] art. 15, deducción por inversión en acciones y participaciones sociales de nuevas
  entidades o de reciente creación, en la redacción del art. único.19 de la Ley 13/2023.
* [Madrid 18] art. 18, límites de base imponible y requisitos formales de las deducciones, en la
  redacción del art. único.8 de la Ley 5/2024 y, en su apartado 4, de la disposición final 1.5 de la
  Ley 6/2025.

Formalizado:

* el vocabulario del catálogo: el precepto que regula cada deducción (`Precepto`), la deducción
  aplicada con su importe (`DeduccionAplicada`) y el resultado agregado (`TotalDeduccionesMadrid`);
* los datos que las deducciones toman como requisito: el perfil del contribuyente y de su unidad
  familiar (`PerfilMadrid`), la familia (`FamiliaMadrid`) con el menor acogido (`MenorAcogidoMadrid`),
  la persona acogida (`AcogidoMadrid`) y el gasto educativo por hijo (`GastoEducativoHijo`), los
  gastos satisfechos (`GastosMadrid`), el hogar con empleada de hogar (`CuidadoHogarMadrid`) con la
  persona conviviente por la que se aplican las letras b) y c) del art. 11 bis.2
  (`ConvivienteCuidadoHogarMadrid`) y la inversión en entidades nuevas
  (`InversionEntidadesNuevasMadrid`);
* los límites de base imponible del art. 18 y los requisitos de cada deducción —incluidas las
  condiciones del art. 11 bis.3 sobre qué personas convivientes computan—, con su instancia de
  decisión, de modo que los casos se comprueban con `decide`;
* las ocho deducciones: nacimiento o adopción ([Madrid 4]), acogimiento familiar de menores
  ([Madrid 6]), acogimiento no remunerado de mayores y/o con discapacidad ([Madrid 7]), arrendamiento
  de vivienda habitual ([Madrid 8]), gastos educativos ([Madrid 11]), cuidado de hijos menores de tres
  años, mayores dependientes y personas con discapacidad ([Madrid 11 bis]), familia numerosa
  ([Madrid 13 bis]) e inversión en entidades de nueva creación ([Madrid 15]);
* `totalDeduccionesMadrid`, que suma los importes y devuelve las citas aplicadas, y los teoremas que
  ligan las dos vistas del resultado y acotan cada deducción por el tope que la norma le fija.

No formalizado:

- [Madrid 3] letras b, e, g, h, i, j, k, l, ñ, o, p, q, s, u, v y x no formalizadas: son las deducciones
  por adopción internacional de niños (art. 5), cuidado de ascendientes (art. 7 bis), gastos derivados
  del arrendamiento de viviendas (art. 8 bis), arrendamiento de viviendas vacías (art. 8 ter), donativos
  a fundaciones y clubes deportivos (art. 9), incremento de los costes de financiación de la vivienda
  habitual (art. 10), cambio de residencia y adquisición de vivienda en municipios en riesgo de
  despoblación (arts. 10 bis y 10 ter), pago de intereses de préstamos para la adquisición de vivienda por
  jóvenes menores de treinta años (art. 12) y a estudios de Grado, Máster y Doctorado (art. 12 bis),
  estudios cursados por jóvenes menores de treinta años empleados por cuenta propia o ajena (art. 12 ter),
  adquisición de vivienda habitual por nacimiento o adopción (art. 13), familias con dos o más
  descendientes e ingresos reducidos (art. 14), fomento del autoempleo de jóvenes (art. 16), inversiones
  en entidades cotizadas en el Mercado Alternativo Bursátil (art. 17) e inversiones de nuevos
  contribuyentes procedentes del extranjero (art. 17 bis). El catálogo formalizado cubre las que el
  encargo enumera; las restantes son datos nuevos que `DeduccionAplicada` y `totalDeduccionesMadrid`
  admiten sin cambiar de forma.
- [Madrid 18.4] no formalizado: los requisitos formales de justificación documental (certificado de
  formalización del acogimiento, certificado de ausencia de ayudas, resguardo de la fianza en la Agencia
  de Vivienda Social, justificantes de pago) no cuantifican la deducción: se acreditan ante la
  Administración y el modelo recibe los datos ya acreditados.
- [Madrid 18.3] no formalizado: el límite del 10 % de la base liquidable que el apartado 3 impone a la
  base de la deducción por donativos del art. 9 no alcanza a ninguna de las deducciones formalizadas.
- El cálculo de la cuota íntegra autonómica sobre la que opera la deducción por familia numerosa
  ([Madrid 13 bis]) no se formaliza aquí: lo hace `LeyEspanola.Territorial.IRPFAutonomico` —escala del
  art. 1 del texto refundido y doble operación del art. 74.1.2.º de la LIRPF— y este módulo lo recibe
  como dato en `GastosMadrid.cuotaIntegraAutonomica`.

Interpretación: el art. 11.4 eleva el tope por hijo de 412,40 € a 927,90 € «en el caso de que el
contribuyente tuviese derecho a practicar deducción por gastos de escolaridad», y el art. 11.2 manda
minorar la base en las becas y ayudas que cubran esos gastos: cuando la beca cubre toda la escolaridad la
base de escolaridad queda a cero y el texto no dice si el tope elevado se conserva. Es la bifurcación
`Criterios.topeEducativoElevadoConSoloGastosDeEscolaridad`, con la lectura estricta por defecto.
Caso: un hijo con 6.000 € de escolaridad íntegramente becados y 3.000 € de idiomas: con la lectura
estricta la deducción es 412,40 € (15 % de 3.000 € = 450 €, recortado por el tope de 412,40 €) y con la
lectura amplia 450 €.
Fuente: [Madrid 11] 2, 3 y 4.

Interpretación: el art. 4.2 incrementa en 721,70 € por cada hijo «la cuantía correspondiente al primer
período impositivo» en el caso de partos o adopciones múltiples, sin decir si el incremento alcanza sólo a
los hijos del parto múltiple o a todos los hijos por los que se aplica la deducción en ese período. Es la
bifurcación `Criterios.incrementoMultipleSoloPorLosHijosDelParto`, con la lectura restrictiva por defecto.
Caso: dos gemelos nacidos en el período y un tercer hijo nacido el período anterior: con la lectura
restrictiva la deducción es 3 × 721,70 € + 2 × 721,70 € = 3.608,50 € y con la amplia 3 × 721,70 € +
3 × 721,70 € = 4.330,20 €.
Fuente: [Madrid 4] 1 y 2.

Interpretación: el art. 11 bis.3 dispone que, a efectos de las letras b) y c) del apartado 2, «solo se
tendrán en consideración los ascendientes y descendientes por los que el contribuyente tenga derecho a la
aplicación del mínimo por ascendientes y descendientes, así como el cónyuge y los colaterales hasta el
segundo grado de parentesco por consanguinidad que convivan con el contribuyente durante más de 183 días
del periodo impositivo y no tengan rentas anuales, excluidas las exentas, superiores a 8.000 euros». La
oración de relativo se cuelga sintácticamente del cónyuge y los colaterales; los ascendientes y
descendientes tienen su propia puerta de entrada —el derecho al mínimo estatal—, que ya exige en la LIRPF
rentas anuales excluidas las exentas no superiores a 8.000 € (arts. 58.1 y 59.1) y convivencia de al menos
la mitad del período impositivo para ascendientes (art. 61.5.ª). El modelo comprueba ambas condiciones
(más de 183 días y rentas ≤ 8.000 €) para todas las personas enumeradas, lectura que coincide con la
ceñida al cónyuge y colaterales salvo en la frontera exacta de convivencia (183 días exactos frente a «al
menos la mitad del período impositivo» del art. 61.5.ª LIRPF).
Caso: un ascendiente con derecho al mínimo por ascendientes y 7.000 € de rentas que ha convivido 183 días
exactos: con la lectura del modelo no computa y la deducción del art. 11 bis es cero, y con la lectura
ceñida al cónyuge y a los colaterales computaría, 250 € sobre 1.000 € de cuotas.
Fuente: [Madrid 11 bis] 2 y 3 (`BOCM-m-2010-90068`), y LIRPF arts. 58.1, 59.1 y 61.5.ª
(`BOE-A-2006-20764`).

Simplificación: el prorrateo por partes iguales entre los contribuyentes que declaran individualmente
(arts. 4.3, 6.4, 7.3 y 11.5) se hace con división entera truncada, como el resto de operaciones del
módulo.
Caso: el segundo menor acogido da 773,25 €; entre dos progenitores el modelo reparte 386,62 € a cada uno y
el reparto exacto es 386,625 €, que redondeado al céntimo más próximo son 386,63 €.
Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más
próximo).

Simplificación: las becas y ayudas del art. 11.2 se reciben ya imputadas al concepto que cubren
(`becasEscolaridad`, `becasIdiomas`, `becasVestuario`), porque el precepto no fija el orden de minoración
cuando cubren sólo parte de los gastos y los porcentajes aplicables son distintos.
Caso: 6.000 € de escolaridad con 6.000 € de beca y 3.000 € de idiomas: imputar la beca a la escolaridad
deja la deducción en 412,40 € y no imputarla en 450 €.
Fuente: [Madrid 11] 2 y 3.a).

Simplificación: los «más de ciento ochenta y tres días» de convivencia de los arts. 6.1 y 7.1 son un dato
del modelo (`diasDeConvivencia`), no un cómputo de fechas.
Caso: un menor con 183 días de convivencia no da derecho a la deducción y con 184 días sí (618,60 €).
Fuente: [Madrid 6] 1 y [Madrid 7] 1.

Simplificación: las cotizaciones del Sistema Especial de Empleados de Hogar se reparten por igual entre los
doce meses del período impositivo —la base de la deducción son las cuotas ingresadas multiplicadas por los
meses en los que concurre el supuesto y divididas por doce—, porque el art. 11 bis.2 no dice cómo se
identifican las de cada mes y el modelo recibe el total anual.
Caso: 1.200 € de cuotas anuales con el supuesto concurrente sólo en seis meses: la base son 600 € y la
deducción el 25 %, 150 €, y no los 300 € que daría aplicar el porcentaje a todo el período.
Fuente: [Madrid 11 bis] 2.

Simplificación: el número de orden del menor acogido (arts. 6.1 y 6.2) se asigna en el modelo a los menores
computables del período contando primero, segundo y tercero y siguientes, sin depender de qué menor ocupa
cada orden, porque la suma de las cuantías es la misma; y el art. 6.3 se modela con el campo
`adoptadoEnElPeriodo`, que excluye al menor tanto del cómputo del orden como del derecho a la deducción. No
se modela la elección de ejercicio que el contribuyente puede hacer cuando la adopción se produce en el
período.
Caso: dos menores acogidos de los que uno es adoptado en el período: sólo computa el otro, que ocupa el
primer orden y da 618,60 €, y no 618,60 € + 773,25 €.
Fuente: [Madrid 6] 1, 2 y 3.

Simplificación: la edad del contribuyente y la de las personas acogidas se reciben como dato del período
impositivo; el texto no fija si se miden al inicio o al final del período.
Caso: un contribuyente que cumple cuarenta años el 30 de diciembre: si la edad del dato es 40, la deducción
por arrendamiento es 0 y si es 39, sobre un alquiler de 4.500 € con base imponible de 20.000 €, es
1.237,20 €.
Fuente: [Madrid 8] y [Madrid 7] 1.

Simplificación: la deducción por gastos educativos de los hijos que cursan el primer ciclo de Educación
Infantil tiene como base, como manda el art. 11.2, sólo las cantidades de escolaridad «que no se abonen
mediante precios públicos ni mediante precios privados autorizados», pero el modelo no comprueba esa
condición: el dato `escolaridad` debe contener sólo las cantidades admitidas. La exclusión de los idiomas y
del vestuario sí se comprueba en `GastoEducativoHijo.deduccion`.
Caso: un hijo de primer ciclo con 3.000 € de escolaridad da 450 € y con 8.000 € da 1.031 € (el tope propio
del primer ciclo); y con 3.000 € de escolaridad, 2.000 € de idiomas y 600 € de vestuario da 450 €, no los
780 € que daría si se computaran los tres conceptos.
Fuente: [Madrid 11] 2, 3 y 4.

Duda: el art. 18.1 compara la base imponible con 26.414,22 € (arts. 6, 7 y 8) o con 30.930 € (art. 4) y
además exige, para los arts. 4 y 8, que la suma de las bases de todos los miembros de la unidad familiar no
pase de 61.860 €; el texto no dice qué base se toma cuando el contribuyente forma parte de más de una
unidad familiar, y el modelo recibe una sola suma en `PerfilMadrid.baseImponibleDeLaUnidadFamiliar`.
Caso: casado en gananciales con un hijo y bases de 30.000 € y 30.000 €: la suma de 60.000 € no pasa del
tope y, si se sumaran dos veces por pertenecer a dos unidades familiares, pasaría de 61.860 € y ninguna de
las dos deducciones se aplicaría.
Fuente: [Madrid 18] 1, párrafos primero a tercero.
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFMadrid

open LeyEspanola.IRPF

/-! ## Importes con céntimos

`eurosConCentimos` escribe los importes tal como los publica la norma («1.237,20 euros») en céntimos de
euro, sin convertirlos a mano. La misma función existe en `LeyEspanola.Territorial.IRPFAutonomico`; ver la
sección «Propuestas para el núcleo» al final del módulo.
-/

/-- Importe de `e` euros y `c` céntimos, en céntimos de euro. -/
def eurosConCentimos (e c : Nat) : Centimos :=
  e * 100 + c

example : eurosConCentimos 721 70 = 72170 := by decide
example : eurosConCentimos 1237 20 = 123720 := by decide

/-- El mínimo de dos importes no supera el segundo. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

/-- El mínimo de dos importes no supera el primero. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · exact Nat.le_of_lt (Nat.lt_of_not_le ‹¬a ≤ b›)

/-- Un importe acotado por un tope está acotado por cualquier tope mayor. -/
theorem minCentimos_le_de_unTopeMayor (a b c : Centimos) (h : b ≤ c) : minCentimos a b ≤ c :=
  Nat.le_trans (minCentimos_le_derecha a b) h

/-- Número de contribuyentes entre los que se prorratea una deducción, con un mínimo de uno para que el
prorrateo no se indetermine si faltan datos. -/
def repartos (n : Nat) : Nat :=
  if n = 0 then 1 else n

/-- Prorrateo por partes iguales del importe de una deducción entre los contribuyentes que declaran
individualmente (arts. 4.3, 6.4, 7.3 y 11.5 del texto refundido). -/
def prorratear (n : Nat) (importe : Centimos) : Centimos :=
  importe / repartos n

/-- Prorratear nunca aumenta el importe de la deducción. -/
theorem prorratear_le (n : Nat) (importe : Centimos) : prorratear n importe ≤ importe := by
  unfold prorratear repartos
  split
  · exact Nat.div_le_self importe 1
  · exact Nat.div_le_self importe n

/-! ## Cuantías, porcentajes y topes de la norma -/

/-- [Madrid 4.1] Cuantía por cada hijo nacido o adoptado: 721,70 €. -/
def cuantiaNacimiento : Centimos := eurosConCentimos 721 70

/-- [Madrid 6.1.a)] Cuantía del primer menor en régimen de acogimiento familiar: 618,60 €. -/
def cuantiaPrimerMenorAcogido : Centimos := eurosConCentimos 618 60

/-- [Madrid 6.1.b)] Cuantía del segundo menor en régimen de acogimiento familiar: 773,25 €. -/
def cuantiaSegundoMenorAcogido : Centimos := eurosConCentimos 773 25

/-- [Madrid 6.1.c)] Cuantía del tercer menor y de los sucesivos: 927,90 €. -/
def cuantiaTercerYSucesivosMenoresAcogidos : Centimos := eurosConCentimos 927 90

/-- [Madrid 7.1] Cuantía por cada persona mayor de sesenta y cinco años o con discapacidad acogida sin
contraprestación: 1.546,50 €. -/
def cuantiaAcogidoMayorODiscapacitado : Centimos := eurosConCentimos 1546 50

/-- [Madrid 6.1 y 7.1] Días mínimos de convivencia con la persona acogida: más de ciento ochenta y
tres. -/
def diasMinimosDeConvivencia : Nat := 183

/-- [Madrid 8] Porcentaje de las cantidades satisfechas por el arrendamiento de la vivienda habitual que se
deduce: el 30 %. -/
def porcentajeArrendamiento : PuntosBasicos := 3000

/-- [Madrid 8] Tope de la deducción por arrendamiento de vivienda habitual: 1.237,20 €. -/
def topeArrendamiento : Centimos := eurosConCentimos 1237 20

/-- [Madrid 8] Porcentaje de la base imponible que las cantidades abonadas por el arrendamiento deben
superar: el 20 %. -/
def umbralDeLaBaseDelArrendamiento : PuntosBasicos := 2000

/-- [Madrid 8] Edad a partir de la cual no hay deducción por arrendamiento: la norma la reserva a los
contribuyentes menores de cuarenta años. -/
def edadMaximaDelArrendatario : Nat := 40

/-- [Madrid 11.3.a)] Porcentaje de los gastos de escolaridad y de enseñanza de idiomas: el 15 %. -/
def porcentajeEscolaridadEIdiomas : PuntosBasicos := 1500

/-- [Madrid 11.3.b)] Porcentaje de los gastos de adquisición de vestuario de uso exclusivo escolar: el
5 %. -/
def porcentajeVestuarioEscolar : PuntosBasicos := 500

/-- [Madrid 11.4] Tope por hijo de la deducción por gastos educativos, con carácter general: 412,40 €. -/
def topeEducativoGeneral : Centimos := eurosConCentimos 412 40

/-- [Madrid 11.4] Tope por hijo cuando hay derecho a deducción por gastos de escolaridad: 927,90 €. -/
def topeEducativoConEscolaridad : Centimos := eurosConCentimos 927 90

/-- [Madrid 11.4, párrafo segundo] Tope por hijo que cursa el primer ciclo de Educación Infantil:
1.031 €. -/
def topeEducativoPrimerCicloInfantil : Centimos := eurosConCentimos 1031 00

/-- [Madrid 11 bis.1] Porcentaje de las cuotas del Sistema Especial de Empleados de Hogar: el 25 %. -/
def porcentajeCuotasDeEmpleadosDeHogar : PuntosBasicos := 2500

/-- [Madrid 11 bis.1] Tope de la deducción por cuotas de empleados de hogar: 463,95 € anuales. -/
def topeCuotasDeEmpleadosDeHogar : Centimos := eurosConCentimos 463 95

/-- [Madrid 11 bis.1, párrafo segundo] Porcentaje aplicable a los titulares de una familia numerosa: el
40 %. -/
def porcentajeCuotasDeEmpleadosDeHogarFamiliaNumerosa : PuntosBasicos := 4000

/-- [Madrid 11 bis.1, párrafo segundo] Tope aplicable a los titulares de una familia numerosa: 618,60 €
anuales. -/
def topeCuotasDeEmpleadosDeHogarFamiliaNumerosa : Centimos := eurosConCentimos 618 60

/-- [Madrid 11 bis.4.a)] Horas mensuales mínimas de servicio de las personas contratadas: cuarenta. -/
def horasMensualesMinimasDeServicio : Nat := 40

/-- [Madrid 11 bis.3] Rentas anuales, excluidas las exentas, que la persona conviviente no puede superar
para computar en las letras b) y c) del art. 11 bis.2: 8.000 €. -/
def rentasMaximasDelConviviente : Centimos := eurosConCentimos 8000 00

/-- [Madrid 13 bis.1] Porcentaje de la cuota íntegra autonómica en la familia numerosa de categoría
general: el 50 %. -/
def porcentajeFamiliaNumerosaGeneral : PuntosBasicos := 5000

/-- [Madrid 13 bis.1] Porcentaje de la cuota íntegra autonómica en la familia numerosa de categoría
especial: el 100 %. -/
def porcentajeFamiliaNumerosaEspecial : PuntosBasicos := 10000

/-- [Madrid 13 bis.1] Tope de la deducción por familia numerosa general en tributación individual:
6.186 €. -/
def topeFamiliaNumerosaGeneralIndividual : Centimos := eurosConCentimos 6186 00

/-- [Madrid 13 bis.1] Tope de la deducción por familia numerosa general en tributación conjunta:
12.372 €. -/
def topeFamiliaNumerosaGeneralConjunta : Centimos := eurosConCentimos 12372 00

/-- [Madrid 13 bis.1] Tope de la deducción por familia numerosa especial en tributación individual:
12.372 €. -/
def topeFamiliaNumerosaEspecialIndividual : Centimos := eurosConCentimos 12372 00

/-- [Madrid 13 bis.1] Tope de la deducción por familia numerosa especial en tributación conjunta:
24.744 €. -/
def topeFamiliaNumerosaEspecialConjunta : Centimos := eurosConCentimos 24744 00

/-- [Madrid 15.1] Porcentaje de las cantidades invertidas en entidades nuevas o de reciente creación: el
40 %. -/
def porcentajeInversionEnEntidadesNuevas : PuntosBasicos := 4000

/-- [Madrid 15.2] Tope de la deducción por inversión en entidades nuevas: 9.279 € anuales. -/
def topeInversionEnEntidadesNuevas : Centimos := eurosConCentimos 9279 00

/-- [Madrid 15.4 y 15.5] Porcentaje aplicable cuando la sociedad está creada o participada por
universidades o centros de investigación, o es sociedad laboral o cooperativa: el 50 %. -/
def porcentajeInversionEnEntidadesNuevasConUniversidad : PuntosBasicos := 5000

/-- [Madrid 15.4 y 15.5] Tope aplicable en esos mismos supuestos: 12.372 €. -/
def topeInversionEnEntidadesNuevasConUniversidad : Centimos := eurosConCentimos 12372 00

/-- [Madrid 18.1, párrafo primero] Límite de base imponible de las deducciones de los arts. 6, 7 y 8 en
tributación individual: 26.414,22 €. -/
def limiteBaseIndividualArticulos6a7a8 : Centimos := eurosConCentimos 26414 22

/-- [Madrid 18.1, párrafo primero] Límite de base imponible de esas deducciones en tributación conjunta:
37.322,20 €. -/
def limiteBaseConjuntaArticulos6a7a8 : Centimos := eurosConCentimos 37322 20

/-- [Madrid 18.1, párrafo segundo] Límite de base imponible de la deducción del art. 4 en tributación
individual: 30.930 €. -/
def limiteBaseIndividualArticulo4 : Centimos := eurosConCentimos 30930 00

/-- [Madrid 18.1, párrafo segundo] Límite de base imponible de la deducción del art. 4 en tributación
conjunta: 37.322,20 €. -/
def limiteBaseConjuntaArticulo4 : Centimos := eurosConCentimos 37322 20

/-- [Madrid 18.1, párrafo tercero] Límite de la suma de las bases imponibles de todos los miembros de la
unidad familiar para las deducciones de los arts. 4 y 8: 61.860 €. -/
def limiteBaseUnidadFamiliarArticulos4y8 : Centimos := eurosConCentimos 61860 00

/-- [Madrid 18.2] Cantidad que se multiplica por el número de miembros de la unidad familiar para fijar el
límite de las deducciones de los arts. 10, 10 bis, 10 ter, 11, 11 bis, 13 y 13 bis —de las que este módulo
formaliza las de los arts. 11, 11 bis y 13 bis—: 30.930 €. -/
def limiteBasePorMiembroArticulos11a13bis : Centimos := eurosConCentimos 30930 00

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas del texto refundido que este módulo no resuelve. -/
structure Criterios where
  /-- Art. 4.2: `true` = el incremento de 721,70 € por cada hijo alcanza sólo a los hijos del parto o
  adopción múltiple (lectura adoptada por defecto); `false` = alcanza a todos los hijos por los que se
  aplica la deducción en ese período impositivo, incluidos los nacidos en los dos anteriores.
  Caso: dos gemelos nacidos en el período y un tercer hijo nacido el período anterior: con `true` la
  deducción del período es 3.608,50 € y con `false` 4.330,20 €.
  Fuente: [Madrid 4] 1 y 2. -/
  incrementoMultipleSoloPorLosHijosDelParto : Bool := true
  /-- Art. 11.4: `true` = el tope de 927,90 € por hijo se aplica cuando se han satisfecho gastos de
  escolaridad aunque las becas los cubran por completo; `false` = se exige que la escolaridad quede
  positiva después de minorar las becas del art. 11.2 (lectura adoptada por defecto).
  Caso: un hijo con 6.000 € de escolaridad becados y 3.000 € de idiomas: con `false` la deducción es
  412,40 € y con `true` 450 €.
  Fuente: [Madrid 11] 2 y 4. -/
  topeEducativoElevadoConSoloGastosDeEscolaridad : Bool := false

/-! ## Perfil del contribuyente y límites de base del art. 18 -/

/-- Datos del contribuyente y de su unidad familiar que las deducciones madrileñas toman como requisito.
Todos los importes van en céntimos. -/
structure PerfilMadrid where
  /-- Base imponible general del contribuyente. -/
  baseGeneral : Centimos := 0
  /-- Base imponible del ahorro del contribuyente. -/
  baseAhorro : Centimos := 0
  /-- Edad del contribuyente en el período impositivo (el art. 8 reserva la deducción por arrendamiento a
  los menores de cuarenta años). -/
  edad : Nat := 40
  /-- El contribuyente tributa conjuntamente con los restantes miembros de su unidad familiar. -/
  conjunta : Bool := false
  /-- Número de miembros de la unidad familiar (art. 18.2). -/
  miembrosUnidadFamiliar : Nat := 1
  /-- Suma de las bases imponibles —general y del ahorro— de todos los miembros de la unidad familiar de la
  que el contribuyente pueda formar parte (art. 18.1, párrafo tercero, y art. 18.2). -/
  baseImponibleDeLaUnidadFamiliar : Centimos := 0
  /-- Contribuyentes entre los que la norma prorratea por partes iguales cada deducción (arts. 4.3, 6.4,
  7.3 y 11.5): 1 si no hay prorrateo, 2 si ambos progenitores declaran individualmente. -/
  contribuyentesQueDeclaran : Nat := 1
  deriving Repr, DecidableEq

/-- Base imponible del contribuyente: la suma de la base imponible general y la del ahorro, que es la que
toman los arts. 8 y 18 del texto refundido. -/
def PerfilMadrid.baseImponible (p : PerfilMadrid) : Centimos :=
  p.baseGeneral + p.baseAhorro

/-- [Madrid 18.1, párrafo primero] Límite de base imponible de las deducciones de los arts. 6, 7 y 8:
26.414,22 € en tributación individual o 37.322,20 € en conjunta. -/
def PerfilMadrid.limiteDeLosArticulos6a7a8 (p : PerfilMadrid) : Centimos :=
  if p.conjunta then limiteBaseConjuntaArticulos6a7a8 else limiteBaseIndividualArticulos6a7a8

/-- [Madrid 18.1, párrafo segundo] Límite de base imponible de la deducción del art. 4: 30.930 € en
tributación individual o 37.322,20 € en conjunta. -/
def PerfilMadrid.limiteDelArticulo4 (p : PerfilMadrid) : Centimos :=
  if p.conjunta then limiteBaseConjuntaArticulo4 else limiteBaseIndividualArticulo4

/-- [Madrid 18.2] Límite de base imponible de las deducciones de los arts. 10, 10 bis, 10 ter, 11, 11 bis,
13 y 13 bis —de las que este módulo formaliza las de los arts. 11, 11 bis y 13 bis—: 30.930 €
multiplicados por el número de miembros de la unidad familiar. -/
def PerfilMadrid.limiteDeLosArticulos11a13bis (p : PerfilMadrid) : Centimos :=
  limiteBasePorMiembroArticulos11a13bis * p.miembrosUnidadFamiliar

/-- [Madrid 18.1, párrafo primero] El contribuyente está dentro del límite de base imponible de las
deducciones de los arts. 6, 7 y 8. -/
def PerfilMadrid.dentroDelLimiteDeLosArticulos6a7a8 (p : PerfilMadrid) : Bool :=
  decide (p.baseImponible ≤ p.limiteDeLosArticulos6a7a8)

/-- [Madrid 18.1, párrafo segundo] El contribuyente está dentro del límite de base imponible de la deducción
del art. 4. -/
def PerfilMadrid.dentroDelLimiteDelArticulo4 (p : PerfilMadrid) : Bool :=
  decide (p.baseImponible ≤ p.limiteDelArticulo4)

/-- [Madrid 18.1, párrafo tercero] La suma de las bases imponibles de todos los miembros de la unidad
familiar no pasa de 61.860 €, como exigen las deducciones de los arts. 4 y 8. -/
def PerfilMadrid.dentroDelLimiteDeLaUnidadFamiliarDeLosArticulos4y8 (p : PerfilMadrid) : Bool :=
  decide (p.baseImponibleDeLaUnidadFamiliar ≤ limiteBaseUnidadFamiliarArticulos4y8)

/-- [Madrid 18.2] La base imponible del contribuyente junto con la del resto de los miembros de su unidad
familiar no pasa de 30.930 € por miembro, como exigen las deducciones de los arts. 11, 11 bis y 13 bis. -/
def PerfilMadrid.dentroDelLimiteDeLosArticulos11a13bis (p : PerfilMadrid) : Bool :=
  decide (p.baseImponibleDeLaUnidadFamiliar ≤ p.limiteDeLosArticulos11a13bis)

/-- Predicado, con su instancia de decisión, de que el contribuyente está dentro del límite de base
imponible de las deducciones de los arts. 6, 7 y 8. -/
def DentroDelLimiteDeLosArticulos6a7a8 (p : PerfilMadrid) : Prop :=
  p.dentroDelLimiteDeLosArticulos6a7a8 = true

instance (p : PerfilMadrid) : Decidable (DentroDelLimiteDeLosArticulos6a7a8 p) :=
  inferInstanceAs (Decidable (_ = true))

/-- Predicado, con su instancia de decisión, de que el contribuyente está dentro del límite de base
imponible de la deducción del art. 4. -/
def DentroDelLimiteDelArticulo4 (p : PerfilMadrid) : Prop :=
  p.dentroDelLimiteDelArticulo4 = true

instance (p : PerfilMadrid) : Decidable (DentroDelLimiteDelArticulo4 p) :=
  inferInstanceAs (Decidable (_ = true))

/-- Predicado, con su instancia de decisión, de que la unidad familiar no pasa de 61.860 € de base
imponible. -/
def DentroDelLimiteDeLaUnidadFamiliarDeLosArticulos4y8 (p : PerfilMadrid) : Prop :=
  p.dentroDelLimiteDeLaUnidadFamiliarDeLosArticulos4y8 = true

instance (p : PerfilMadrid) : Decidable (DentroDelLimiteDeLaUnidadFamiliarDeLosArticulos4y8 p) :=
  inferInstanceAs (Decidable (_ = true))

/-- Predicado, con su instancia de decisión, de que la unidad familiar no pasa de 30.930 € por miembro. -/
def DentroDelLimiteDeLosArticulos11a13bis (p : PerfilMadrid) : Prop :=
  p.dentroDelLimiteDeLosArticulos11a13bis = true

instance (p : PerfilMadrid) : Decidable (DentroDelLimiteDeLosArticulos11a13bis p) :=
  inferInstanceAs (Decidable (_ = true))

/-! ## Familia, gastos e inversiones: los datos de cada deducción -/

/-- Un menor en régimen de acogimiento familiar, a efectos de la deducción del art. 6. -/
structure MenorAcogidoMadrid where
  /-- Días de convivencia con el menor en el período impositivo (el art. 6.1 exige más de 183). -/
  diasDeConvivencia : Nat := 0
  /-- El menor ha sido adoptado por el contribuyente durante el período impositivo (arts. 6.2 y 6.3: no
  computa para el orden ni da derecho a la deducción). -/
  adoptadoEnElPeriodo : Bool := false
  deriving Repr, DecidableEq

/-- [Madrid 6.1, 6.2 y 6.3] El menor computa para la deducción por acogimiento familiar: ha convivido más
de ciento ochenta y tres días y no ha sido adoptado en el período impositivo. -/
def MenorAcogidoMadrid.computa (m : MenorAcogidoMadrid) : Bool :=
  decide (diasMinimosDeConvivencia < m.diasDeConvivencia) && !m.adoptadoEnElPeriodo

/-- Predicado, con su instancia de decisión, de que el menor computa para la deducción. -/
def MenorAcogidoMadrid.Computa (m : MenorAcogidoMadrid) : Prop :=
  m.computa = true

instance (m : MenorAcogidoMadrid) : Decidable m.Computa :=
  inferInstanceAs (Decidable (_ = true))

/-- Una persona acogida sin contraprestación a efectos de la deducción del art. 7. -/
structure AcogidoMadrid where
  /-- Edad de la persona acogida (el art. 7.1 da la deducción por mayores de sesenta y cinco años). -/
  edad : Nat := 0
  /-- Grado de discapacidad reconocido (el art. 7.1 exige el 33 % o superior). -/
  discapacidad : GradoDiscapacidad := .ninguna
  /-- Días de convivencia con el contribuyente en el período impositivo (más de 183). -/
  diasDeConvivencia : Nat := 0
  /-- La persona acogida está ligada al contribuyente por consanguinidad o afinidad de grado igual o
  inferior al cuarto (art. 7.2, que sólo excluye el acogimiento de mayores de sesenta y cinco años). -/
  parentescoHastaCuartoGrado : Bool := false
  /-- El acogimiento no ha dado lugar a ayudas o subvenciones de la Comunidad de Madrid (art. 7.1). -/
  sinAyudasDeLaComunidad : Bool := true
  deriving Repr, DecidableEq

/-- [Madrid 7.1 y 7.2] La persona acogida genera el derecho a la deducción: convive más de ciento ochenta y
tres días, es mayor de sesenta y cinco años o tiene una discapacidad del 33 % o superior, no está ligada al
contribuyente por parentesco de grado igual o inferior al cuarto cuando el acogimiento es de mayores de
sesenta y cinco años, y no ha dado lugar a ayudas o subvenciones de la Comunidad de Madrid. -/
def AcogidoMadrid.generaLaDeduccion (a : AcogidoMadrid) : Bool :=
  decide (diasMinimosDeConvivencia < a.diasDeConvivencia) &&
    (decide (65 < a.edad) || a.discapacidad.esDiscapacitado) &&
    !(decide (65 < a.edad) && a.parentescoHastaCuartoGrado) &&
    a.sinAyudasDeLaComunidad

/-- Predicado, con su instancia de decisión, de que la persona acogida genera el derecho a la deducción. -/
def AcogidoMadrid.GeneraLaDeduccion (a : AcogidoMadrid) : Prop :=
  a.generaLaDeduccion = true

instance (a : AcogidoMadrid) : Decidable a.GeneraLaDeduccion :=
  inferInstanceAs (Decidable (_ = true))

/-- Los gastos educativos de un hijo o descendiente con derecho al mínimo por descendientes, a efectos del
art. 11. -/
structure GastoEducativoHijo where
  /-- Cantidades satisfechas por escolaridad en las etapas del art. 11.2. -/
  escolaridad : Centimos := 0
  /-- Cantidades satisfechas por enseñanza de idiomas, extraescolar o de régimen especial. -/
  idiomas : Centimos := 0
  /-- Cantidades satisfechas por vestuario de uso exclusivo escolar. -/
  vestuario : Centimos := 0
  /-- Becas y ayudas de la Comunidad de Madrid o de otra Administración que cubren la escolaridad
  (art. 11.2, párrafo segundo). -/
  becasEscolaridad : Centimos := 0
  /-- Becas y ayudas que cubren la enseñanza de idiomas. -/
  becasIdiomas : Centimos := 0
  /-- Becas y ayudas que cubren el vestuario escolar. -/
  becasVestuario : Centimos := 0
  /-- El hijo o descendiente cursa el primer ciclo de Educación Infantil durante el ejercicio (art. 11.4,
  párrafo segundo). -/
  primerCicloInfantil : Bool := false
  deriving Repr, DecidableEq

/-- [Madrid 11.2] Base de la deducción por escolaridad de un hijo, minorada en las becas que la cubren. -/
def GastoEducativoHijo.escolaridadNeta (h : GastoEducativoHijo) : Centimos :=
  h.escolaridad - h.becasEscolaridad

/-- [Madrid 11.2] Base de la deducción por idiomas de un hijo, minorada en las becas que los cubren. -/
def GastoEducativoHijo.idiomasNetos (h : GastoEducativoHijo) : Centimos :=
  h.idiomas - h.becasIdiomas

/-- [Madrid 11.2] Base de la deducción por vestuario escolar de un hijo, minorada en las becas que lo
cubren. -/
def GastoEducativoHijo.vestuarioNeto (h : GastoEducativoHijo) : Centimos :=
  h.vestuario - h.becasVestuario

/-- [Madrid 11.4] Tope de la deducción por gastos educativos de un hijo: 1.031 € si cursa el primer ciclo
de Educación Infantil, 927,90 € si hay deducción por escolaridad y 412,40 € en los demás casos. -/
def GastoEducativoHijo.tope (h : GastoEducativoHijo) (c : Criterios := {}) : Centimos :=
  if h.primerCicloInfantil then topeEducativoPrimerCicloInfantil
  else if 0 < (if c.topeEducativoElevadoConSoloGastosDeEscolaridad then h.escolaridad else h.escolaridadNeta)
    then topeEducativoConEscolaridad
  else topeEducativoGeneral

/-- [Madrid 11.2, 11.3 y 11.4] Deducción por gastos educativos de un hijo: el 15 % de la escolaridad y de
los idiomas más el 5 % del vestuario, con el tope de cada supuesto. El hijo que cursa el primer ciclo de
Educación Infantil deduce sólo sobre la escolaridad, porque el art. 11.2, párrafo segundo, limita su base de
deducción a las cantidades satisfechas por ese concepto. -/
def GastoEducativoHijo.deduccion (h : GastoEducativoHijo) (c : Criterios := {}) : Centimos :=
  minCentimos
    (if h.primerCicloInfantil then
       aplicarPB h.escolaridadNeta porcentajeEscolaridadEIdiomas
     else
       aplicarPB (h.escolaridadNeta + h.idiomasNetos) porcentajeEscolaridadEIdiomas +
         aplicarPB h.vestuarioNeto porcentajeVestuarioEscolar)
    (h.tope c)

/-- [Madrid 13 bis.1] Categoría de la familia numerosa de la que el contribuyente es titular. -/
inductive CategoriaFamiliaNumerosa where
  /-- Titular de una familia numerosa de categoría general. -/
  | general
  /-- Titular de una familia numerosa de categoría especial. -/
  | especial
  deriving Repr, DecidableEq

/-- Datos de la familia del contribuyente que las deducciones toman como requisito. -/
structure FamiliaMadrid where
  /-- Hijos nacidos o adoptados en el propio período impositivo (art. 4.1). -/
  nacidosEstePeriodo : Nat := 0
  /-- Hijos nacidos o adoptados en el período impositivo anterior, al que el art. 4.1 extiende la
  deducción. -/
  nacidosPeriodoAnterior : Nat := 0
  /-- Hijos nacidos o adoptados dos períodos impositivos antes, el último al que alcanza el art. 4.1. -/
  nacidosDosPeriodosAntes : Nat := 0
  /-- De los hijos nacidos o adoptados en el período, cuántos lo fueron en un parto o adopción múltiple
  (art. 4.2). -/
  hijosDelPartoMultiple : Nat := 0
  /-- El contribuyente convive con los hijos nacidos o adoptados y con los descendientes escolarizados
  (arts. 4.3 y 11.5). -/
  conviveConLosHijos : Bool := true
  /-- Menores en régimen de acogimiento familiar simple, permanente o preadoptivo, administrativo o
  judicial (art. 6.1). -/
  menoresEnAcogimiento : List MenorAcogidoMadrid := []
  /-- Personas mayores de sesenta y cinco años o con discapacidad acogidas sin contraprestación
  (art. 7.1). -/
  acogidos : List AcogidoMadrid := []
  /-- Hijos o descendientes por los que se satisfacen gastos educativos (art. 11.1). -/
  gastosEducativosPorHijo : List GastoEducativoHijo := []
  /-- [Madrid 13 bis.1 y 13 bis.2] Categoría de familia numerosa cuya condición de titular ha surtido
  efectos en el período impositivo o en los dos anteriores —períodos a los que el art. 13 bis.2 extiende la
  deducción—; `none` si no la hay. -/
  familiaNumerosa : Option CategoriaFamiliaNumerosa := none
  deriving Repr, DecidableEq

/-- [Madrid 4.1] Hijos por los que se aplica la deducción por nacimiento o adopción: los nacidos o
adoptados en el período impositivo y en cada uno de los dos siguientes. -/
def FamiliaMadrid.hijosConDerechoALaDeduccion (f : FamiliaMadrid) : Nat :=
  f.nacidosEstePeriodo + f.nacidosPeriodoAnterior + f.nacidosDosPeriodosAntes

/-- [Madrid 6.1, 6.2 y 6.3] Menores acogidos que computan para la deducción: los que han convivido más de
ciento ochenta y tres días y no han sido adoptados en el período impositivo. -/
def FamiliaMadrid.menoresAcogidosComputables (f : FamiliaMadrid) : Nat :=
  (f.menoresEnAcogimiento.filter (fun m => m.computa)).length

/-- [Madrid 7.1 y 7.2] Personas acogidas que generan el derecho a la deducción por acogimiento no
remunerado. -/
def FamiliaMadrid.acogidosComputables (f : FamiliaMadrid) : Nat :=
  (f.acogidos.filter (fun a => a.generaLaDeduccion)).length

/-- Gastos satisfechos en el período impositivo que las deducciones toman como base. -/
structure GastosMadrid where
  /-- Cantidades satisfechas por el arrendamiento de la vivienda habitual (art. 8). -/
  alquilerViviendaHabitual : Centimos := 0
  /-- Cuota íntegra autonómica del contribuyente, sobre la que opera la deducción por familia numerosa
  (art. 13 bis.1). -/
  cuotaIntegraAutonomica : Centimos := 0
  deriving Repr, DecidableEq

/-- Los supuestos del art. 11 bis.2 por los que la deducción por cuotas de empleados de hogar resulta
aplicable. -/
inductive SupuestoEmpleadosDeHogar where
  /-- Ninguno de los supuestos del art. 11 bis.2 concurre. -/
  | ninguno
  /-- Hay al menos un hijo menor de tres años por el que se aplica el mínimo por descendientes
  (art. 11 bis.2.a). -/
  | hijoMenorDeTresAnios
  /-- Se convive con un mayor de sesenta y cinco años con dependencia reconocida (art. 11 bis.2.b). -/
  | mayorDependiente
  /-- Se convive con una persona con discapacidad del 33 % o superior (art. 11 bis.2.c). -/
  | convivienteConDiscapacidad
  /-- El propio contribuyente tiene reconocida la dependencia o la discapacidad (art. 11 bis.2.d). -/
  | contribuyenteDependienteODiscapacitado
  deriving Repr, DecidableEq

/-- Persona distinta del contribuyente por la que concurren los supuestos de las letras b) y c) del
art. 11 bis.2 —un mayor dependiente o un conviviente con discapacidad—, con los datos que el art. 11 bis.3
exige para computarla. -/
structure ConvivienteCuidadoHogarMadrid where
  /-- Es ascendiente o descendiente por el que el contribuyente tiene derecho a la aplicación del mínimo por
  ascendientes y descendientes (art. 11 bis.3). -/
  generaElMinimoPorAscendientesODescendientes : Bool := false
  /-- Es el cónyuge del contribuyente o un colateral por consanguinidad de segundo grado
  (art. 11 bis.3). -/
  conyugeOColateralDeSegundoGrado : Bool := false
  /-- Días de convivencia con el contribuyente en el período impositivo (el art. 11 bis.3 exige más de
  ciento ochenta y tres). -/
  diasDeConvivencia : Nat := 0
  /-- Rentas anuales de la persona, excluidas las exentas (el art. 11 bis.3 exige que no pasen de
  8.000 €). -/
  rentasAnualesExcluidasLasExentas : Centimos := 0
  deriving Repr, DecidableEq

/-- [Madrid 11 bis.3] La persona conviviente computa para las letras b) y c) del art. 11 bis.2: es
ascendiente o descendiente con derecho al mínimo por ascendientes y descendientes, o cónyuge o colateral por
consanguinidad de segundo grado; ha convivido con el contribuyente más de ciento ochenta y tres días del
período impositivo; y sus rentas anuales, excluidas las exentas, no pasan de 8.000 €. -/
def ConvivienteCuidadoHogarMadrid.computa (c : ConvivienteCuidadoHogarMadrid) : Bool :=
  (c.generaElMinimoPorAscendientesODescendientes || c.conyugeOColateralDeSegundoGrado) &&
    decide (diasMinimosDeConvivencia < c.diasDeConvivencia) &&
    decide (c.rentasAnualesExcluidasLasExentas ≤ rentasMaximasDelConviviente)

/-- Predicado, con su instancia de decisión, de que la persona conviviente computa para las letras b) y c)
del art. 11 bis.2. -/
def ConvivienteCuidadoHogarMadrid.Computa (c : ConvivienteCuidadoHogarMadrid) : Prop :=
  c.computa = true

instance (c : ConvivienteCuidadoHogarMadrid) : Decidable c.Computa :=
  inferInstanceAs (Decidable (_ = true))

/-- Datos del hogar familiar con personas empleadas a efectos de la deducción del art. 11 bis. -/
structure CuidadoHogarMadrid where
  /-- Supuesto del art. 11 bis.2 que concurre en el período. -/
  supuesto : SupuestoEmpleadosDeHogar := .ninguno
  /-- Persona conviviente por la que se aplican los supuestos de las letras b) y c) del apartado 2;
  `none` en los demás supuestos (art. 11 bis.3). -/
  conviviente : Option ConvivienteCuidadoHogarMadrid := none
  /-- El contribuyente está de alta en la Seguridad Social como empleador titular de un hogar familiar
  (art. 11 bis.4.a). -/
  altaComoEmpleadorDeHogarFamiliar : Bool := false
  /-- Horas mensuales de servicio de las personas contratadas (art. 11 bis.4.a: al menos cuarenta). -/
  horasMensualesDeServicio : Nat := 0
  /-- El contribuyente empleador y, en su caso, el otro progenitor realizan una actividad por cuenta propia
  o ajena al menos 183 días del período (art. 11 bis.4.b). -/
  actividadDeLosProgenitores183Dias : Bool := false
  /-- El contribuyente empleador está en alguno de los dos supuestos del art. 11 bis.4.c, exigible sólo
  cuando concurren las letras b) o c) del apartado 2. -/
  situacionDelEmpleadorDelApartado4c : Bool := false
  /-- Meses del período impositivo —a lo sumo doce— en los que concurre el supuesto del art. 11 bis.2 y a
  cuyas cotizaciones alcanza la deducción (art. 11 bis.2, párrafo primero). -/
  mesesEnLosQueConcurreElSupuesto : Nat := 0
  /-- Cuotas ingresadas por el Sistema Especial de Empleados de Hogar del Régimen General en el período
  impositivo, que la deducción minora a las de los meses del apartado 2 en
  `cuotasDeLosMesesConcurrentes`. -/
  cuotasIngresadas : Centimos := 0
  /-- El contribuyente es titular de una familia numerosa (art. 11 bis.1, párrafo segundo). -/
  titularDeFamiliaNumerosa : Bool := false
  deriving Repr, DecidableEq

/-- [Madrid 11 bis.2] Base de la deducción por cuotas del Sistema Especial de Empleados de Hogar: las
cotizaciones correspondientes a los meses del período impositivo en los que concurre alguna de las
circunstancias del apartado 2, no las de todo el período (véase la simplificación del módulo sobre el
prorrateo por meses). -/
def CuidadoHogarMadrid.cuotasDeLosMesesConcurrentes (h : CuidadoHogarMadrid) : Centimos :=
  h.cuotasIngresadas * h.mesesEnLosQueConcurreElSupuesto / 12

/-- [Madrid 11 bis.3] Por la persona conviviente por la que se aplican las letras b) y c) del art. 11 bis.2
concurren las condiciones que el apartado 3 exige para computarla. -/
def CuidadoHogarMadrid.computaElConviviente (h : CuidadoHogarMadrid) : Bool :=
  match h.conviviente with
  | none => false
  | some c => c.computa

/-- Predicado, con su instancia de decisión, de que la persona conviviente por la que se aplican las
letras b) y c) del art. 11 bis.2 computa conforme al apartado 3. -/
def CuidadoHogarMadrid.ComputaElConviviente (h : CuidadoHogarMadrid) : Prop :=
  h.computaElConviviente = true

instance (h : CuidadoHogarMadrid) : Decidable h.ComputaElConviviente :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 11 bis.3 y 11 bis.4] El contribuyente cumple los requisitos de la deducción por cuotas de
empleados de hogar: alta como empleador del hogar familiar, servicios de al menos cuarenta horas mensuales
y, según el supuesto del apartado 2, actividad de los progenitores durante 183 días —letra a)—, situación
del empleador del apartado 4.c y condición del apartado 3 en la persona conviviente —letras b) y c), no
exigible en el supuesto de la letra d)—. -/
def CuidadoHogarMadrid.cumpleLosRequisitos (h : CuidadoHogarMadrid) : Bool :=
  h.altaComoEmpleadorDeHogarFamiliar &&
    decide (horasMensualesMinimasDeServicio ≤ h.horasMensualesDeServicio) &&
    (match h.supuesto with
     | .ninguno => false
     | .hijoMenorDeTresAnios => h.actividadDeLosProgenitores183Dias
     | .mayorDependiente => h.situacionDelEmpleadorDelApartado4c && h.computaElConviviente
     | .convivienteConDiscapacidad => h.situacionDelEmpleadorDelApartado4c && h.computaElConviviente
     | .contribuyenteDependienteODiscapacitado => true)

/-- Predicado, con su instancia de decisión, de que el hogar cumple los requisitos del art. 11 bis.4. -/
def CuidadoHogarMadrid.CumpleLosRequisitos (h : CuidadoHogarMadrid) : Prop :=
  h.cumpleLosRequisitos = true

instance (h : CuidadoHogarMadrid) : Decidable h.CumpleLosRequisitos :=
  inferInstanceAs (Decidable (_ = true))

/-- Si la inversión del art. 15 se hace al constituir la sociedad o al ampliar su capital. -/
inductive OrigenDeLaInversion where
  /-- La inversión corresponde a un acuerdo de constitución de la sociedad (art. 15.3.c.3.º). -/
  | constitucion
  /-- La inversión corresponde a una ampliación de capital (art. 15.3.c.4.º). -/
  | ampliacionDeCapital
  deriving Repr, DecidableEq

/-- Datos de la inversión en acciones y participaciones sociales de nuevas entidades o de reciente creación
a efectos de la deducción del art. 15. -/
structure InversionEntidadesNuevasMadrid where
  /-- Cantidades invertidas durante el ejercicio en la adquisición de acciones y participaciones. -/
  cantidadesInvertidas : Centimos := 0
  /-- La inversión se hace al constituir la sociedad o al ampliar su capital. -/
  origen : OrigenDeLaInversion := .constitucion
  /-- La participación adquirida, junto con la del cónyuge y los parientes hasta el tercer grado, no llega
  a superar el 40 % del capital social ni de los derechos de voto durante ningún día del año
  (art. 15.3.a). -/
  participacionNoSuperaElCuarentaPorCiento : Bool := false
  /-- La participación se mantiene un mínimo de tres años (art. 15.3.b). -/
  mantenimientoMinimoDeTresAnios : Bool := false
  /-- La entidad tiene su domicilio social y fiscal en la Comunidad de Madrid (art. 15.3.c.1.º). -/
  domicilioSocialYFiscalEnMadrid : Bool := false
  /-- La entidad desarrolla una actividad económica (art. 15.3.c.2.º). -/
  desarrollaActividadEconomica : Bool := false
  /-- En la constitución, la entidad cuenta desde el primer ejercicio con una persona contratada a jornada
  completa y dada de alta en el Régimen General (art. 15.3.c.3.º). -/
  personaContratadaDesdeElPrimerEjercicio : Bool := false
  /-- En la ampliación de capital, la entidad se constituyó en los tres años anteriores e incrementa su
  plantilla media en los términos del art. 15.3.c.4.º -/
  requisitosDeLaAmpliacion : Bool := false
  /-- La sociedad está creada o participada por universidades o centros de investigación (art. 15.4). -/
  conUniversidadOCentroDeInvestigacion : Bool := false
  /-- La sociedad es anónima laboral, de responsabilidad limitada laboral o cooperativa (art. 15.5). -/
  sociedadLaboralOCooperativa : Bool := false
  deriving Repr, DecidableEq

/-- [Madrid 15.3, 15.4 y 15.5] La inversión cumple los requisitos de la deducción: participación que no
supera el 40 % del capital ni de los votos, mantenimiento de tres años, domicilio y actividad económica en
la Comunidad de Madrid y el requisito de plantilla que corresponda al origen de la inversión —el del
párrafo 3.º no se exige a las sociedades laborales y cooperativas, a las que el art. 15.5 exime de él—. -/
def InversionEntidadesNuevasMadrid.cumpleLosRequisitos (i : InversionEntidadesNuevasMadrid) : Bool :=
  i.participacionNoSuperaElCuarentaPorCiento && i.mantenimientoMinimoDeTresAnios &&
    i.domicilioSocialYFiscalEnMadrid && i.desarrollaActividadEconomica &&
    (if i.sociedadLaboralOCooperativa then
       (match i.origen with
        | .constitucion => true
        | .ampliacionDeCapital => i.requisitosDeLaAmpliacion)
     else
       (match i.origen with
        | .constitucion => i.personaContratadaDesdeElPrimerEjercicio
        | .ampliacionDeCapital => i.requisitosDeLaAmpliacion))

/-- Predicado, con su instancia de decisión, de que la inversión cumple los requisitos del art. 15. -/
def InversionEntidadesNuevasMadrid.CumpleLosRequisitos (i : InversionEntidadesNuevasMadrid) : Prop :=
  i.cumpleLosRequisitos = true

instance (i : InversionEntidadesNuevasMadrid) : Decidable i.CumpleLosRequisitos :=
  inferInstanceAs (Decidable (_ = true))

/-! ## Deducción por nacimiento o adopción de hijos ([Madrid 4]) -/

/-- [Madrid 4.2] Incremento de la deducción en el primer período impositivo de un parto o adopción
múltiple: 721,70 € por cada hijo del parto múltiple o, con la lectura amplia del criterio, por cada hijo por
el que se aplica la deducción en ese período. -/
def incrementoPorPartoMultiple (f : FamiliaMadrid) (c : Criterios := {}) : Centimos :=
  if 2 ≤ f.hijosDelPartoMultiple then
    cuantiaNacimiento *
      (if c.incrementoMultipleSoloPorLosHijosDelParto then f.hijosDelPartoMultiple
       else f.hijosConDerechoALaDeduccion)
  else 0

/-- [Madrid 4 y 18.1] El contribuyente cumple los requisitos de la deducción por nacimiento o adopción:
convive con los hijos y su base imponible está dentro de los límites del art. 18.1 —30.930 € individual o
37.322,20 € conjunta— y de los 61.860 € de la unidad familiar. -/
def cumpleLosRequisitosDelArticulo4 (p : PerfilMadrid) (f : FamiliaMadrid) : Bool :=
  p.dentroDelLimiteDelArticulo4 && p.dentroDelLimiteDeLaUnidadFamiliarDeLosArticulos4y8 &&
    f.conviveConLosHijos

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 4. -/
def CumpleLosRequisitosDelArticulo4 (p : PerfilMadrid) (f : FamiliaMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo4 p f = true

instance (p : PerfilMadrid) (f : FamiliaMadrid) : Decidable (CumpleLosRequisitosDelArticulo4 p f) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 4.1, 4.2 y 4.3] Importe de la deducción por nacimiento o adopción de hijos: 721,70 € por cada
hijo nacido o adoptado en el período impositivo y en cada uno de los dos siguientes, más el incremento del
parto o adopción múltiple, prorrateado por partes iguales entre los progenitores que declaran
individualmente. -/
def importeNacimientoOAdopcion (p : PerfilMadrid) (f : FamiliaMadrid)
    (c : Criterios := {}) : Centimos :=
  if cumpleLosRequisitosDelArticulo4 p f then
    prorratear p.contribuyentesQueDeclaran
      (cuantiaNacimiento * f.hijosConDerechoALaDeduccion + incrementoPorPartoMultiple f c)
  else 0

/-! ## Deducción por acogimiento familiar de menores ([Madrid 6]) -/

/-- [Madrid 6.1] Cuantía de la deducción por el menor acogido que ocupa el orden `n` —1 para el primero—:
618,60 € el primero, 773,25 € el segundo y 927,90 € el tercero y los sucesivos. -/
def cuantiaPorOrdenDeMenorAcogido : Nat → Centimos
  | 0 => 0
  | 1 => cuantiaPrimerMenorAcogido
  | 2 => cuantiaSegundoMenorAcogido
  | _ => cuantiaTercerYSucesivosMenoresAcogidos

/-- [Madrid 6.1] Suma de las cuantías de los `n` primeros menores acogidos. -/
def sumaAcogimientoDeMenores : Nat → Centimos
  | 0 => 0
  | n + 1 => sumaAcogimientoDeMenores n + cuantiaPorOrdenDeMenorAcogido (n + 1)

/-- [Madrid 6 y 18.1] El contribuyente cumple el límite de base imponible de la deducción por acogimiento
familiar de menores: 26.414,22 € en tributación individual o 37.322,20 € en conjunta. -/
def cumpleLosRequisitosDelArticulo6 (p : PerfilMadrid) : Bool :=
  p.dentroDelLimiteDeLosArticulos6a7a8

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 6. -/
def CumpleLosRequisitosDelArticulo6 (p : PerfilMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo6 p = true

instance (p : PerfilMadrid) : Decidable (CumpleLosRequisitosDelArticulo6 p) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 6.1, 6.2, 6.3 y 6.4] Importe de la deducción por acogimiento familiar de menores: las cuantías
del art. 6.1 por cada menor que computa —más de 183 días de convivencia y no adoptado en el período—,
prorrateadas entre los contribuyentes que declaran individualmente. -/
def importeAcogimientoDeMenores (p : PerfilMadrid) (f : FamiliaMadrid) : Centimos :=
  if cumpleLosRequisitosDelArticulo6 p then
    prorratear p.contribuyentesQueDeclaran (sumaAcogimientoDeMenores f.menoresAcogidosComputables)
  else 0

/-! ## Deducción por acogimiento no remunerado de mayores y/o con discapacidad ([Madrid 7]) -/

/-- [Madrid 7 y 18.1] El contribuyente cumple el límite de base imponible de la deducción por acogimiento no
remunerado de mayores de sesenta y cinco años y/o con discapacidad: 26.414,22 € en tributación individual o
37.322,20 € en conjunta. -/
def cumpleLosRequisitosDelArticulo7 (p : PerfilMadrid) : Bool :=
  p.dentroDelLimiteDeLosArticulos6a7a8

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 7. -/
def CumpleLosRequisitosDelArticulo7 (p : PerfilMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo7 p = true

instance (p : PerfilMadrid) : Decidable (CumpleLosRequisitosDelArticulo7 p) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 7.1 y 7.3] Importe de la deducción por acogimiento no remunerado de mayores de sesenta y cinco
años y/o con discapacidad: 1.546,50 € por cada persona acogida que genera el derecho, prorrateados entre los
contribuyentes que declaran individualmente. -/
def importeAcogimientoDeMayores (p : PerfilMadrid) (f : FamiliaMadrid) : Centimos :=
  if cumpleLosRequisitosDelArticulo7 p then
    prorratear p.contribuyentesQueDeclaran
      (cuantiaAcogidoMayorODiscapacitado * f.acogidosComputables)
  else 0

/-! ## Deducción por arrendamiento de vivienda habitual ([Madrid 8]) -/

/-- [Madrid 8 y 18.1] El contribuyente cumple los requisitos de la deducción por arrendamiento de vivienda
habitual: es menor de cuarenta años, su base imponible no pasa de 26.414,22 € en tributación individual o
37.322,20 € en conjunta, la suma de las bases de la unidad familiar no pasa de 61.860 € y las cantidades
abonadas por el arrendamiento superan el 20 % de su base imponible. La comparación del 20 % se hace
multiplicando en cruz —base por 20 frente al alquiler por 100—, sin dividir, para no perder céntimos. -/
def cumpleLosRequisitosDelArticulo8 (p : PerfilMadrid) (g : GastosMadrid) : Bool :=
  decide (p.edad < edadMaximaDelArrendatario) &&
    p.dentroDelLimiteDeLosArticulos6a7a8 &&
    p.dentroDelLimiteDeLaUnidadFamiliarDeLosArticulos4y8 &&
    decide (p.baseImponible * (umbralDeLaBaseDelArrendamiento / 100) <
      g.alquilerViviendaHabitual * 100)

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 8. -/
def CumpleLosRequisitosDelArticulo8 (p : PerfilMadrid) (g : GastosMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo8 p g = true

instance (p : PerfilMadrid) (g : GastosMadrid) : Decidable (CumpleLosRequisitosDelArticulo8 p g) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 8] Importe de la deducción por arrendamiento de vivienda habitual: el 30 % de las cantidades
satisfechas, con el tope de 1.237,20 €. -/
def importeArrendamiento (p : PerfilMadrid) (g : GastosMadrid) : Centimos :=
  if cumpleLosRequisitosDelArticulo8 p g then
    minCentimos (aplicarPB g.alquilerViviendaHabitual porcentajeArrendamiento) topeArrendamiento
  else 0

/-! ## Deducción por gastos educativos ([Madrid 11]) -/

/-- [Madrid 11 y 18.2] El contribuyente cumple los requisitos de la deducción por gastos educativos: la
unidad familiar no pasa de 30.930 € de base imponible por miembro y convive con los descendientes
escolarizados. -/
def cumpleLosRequisitosDelArticulo11 (p : PerfilMadrid) (f : FamiliaMadrid) : Bool :=
  p.dentroDelLimiteDeLosArticulos11a13bis && f.conviveConLosHijos

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 11. -/
def CumpleLosRequisitosDelArticulo11 (p : PerfilMadrid) (f : FamiliaMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo11 p f = true

instance (p : PerfilMadrid) (f : FamiliaMadrid) : Decidable (CumpleLosRequisitosDelArticulo11 p f) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 11.1, 11.2, 11.3, 11.4 y 11.5] Importe de la deducción por gastos educativos: la suma de las
deducciones por hijo —15 % de la escolaridad y de los idiomas más 5 % del vestuario, con los topes del
art. 11.4—, prorrateada entre los contribuyentes que declaran individualmente. -/
def importeGastosEducativos (p : PerfilMadrid) (f : FamiliaMadrid) (c : Criterios := {}) : Centimos :=
  if cumpleLosRequisitosDelArticulo11 p f then
    prorratear p.contribuyentesQueDeclaran
      ((f.gastosEducativosPorHijo.map (fun h => h.deduccion c)).sum)
  else 0

/-! ## Deducción por cuidado de hijos menores de tres años, mayores dependientes y personas con
discapacidad ([Madrid 11 bis]) -/

/-- [Madrid 11 bis y 18.2] El contribuyente cumple los requisitos de la deducción por cuotas del Sistema
Especial de Empleados de Hogar: los del art. 11 bis.4 y el límite de 30.930 € de base imponible por miembro
de la unidad familiar. -/
def cumpleLosRequisitosDelArticulo11bis (p : PerfilMadrid) (h : CuidadoHogarMadrid) : Bool :=
  h.cumpleLosRequisitos && p.dentroDelLimiteDeLosArticulos11a13bis

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 11 bis. -/
def CumpleLosRequisitosDelArticulo11bis (p : PerfilMadrid) (h : CuidadoHogarMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo11bis p h = true

instance (p : PerfilMadrid) (h : CuidadoHogarMadrid) :
    Decidable (CumpleLosRequisitosDelArticulo11bis p h) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 11 bis.1, 11 bis.2 y 11 bis.4] Importe de la deducción por cuotas del Sistema Especial de
Empleados de Hogar: el 25 % de las cuotas de los meses en los que concurre el supuesto del apartado 2, con
el tope de 463,95 €, o el 40 % con el tope de 618,60 € si el contribuyente es titular de una familia
numerosa. -/
def importeCuidadoDeMenoresDeTresAnios (p : PerfilMadrid) (h : CuidadoHogarMadrid) : Centimos :=
  if cumpleLosRequisitosDelArticulo11bis p h then
    if h.titularDeFamiliaNumerosa then
      minCentimos (aplicarPB h.cuotasDeLosMesesConcurrentes porcentajeCuotasDeEmpleadosDeHogarFamiliaNumerosa)
        topeCuotasDeEmpleadosDeHogarFamiliaNumerosa
    else
      minCentimos (aplicarPB h.cuotasDeLosMesesConcurrentes porcentajeCuotasDeEmpleadosDeHogar)
        topeCuotasDeEmpleadosDeHogar
  else 0

/-! ## Deducción por familia numerosa ([Madrid 13 bis]) -/

/-- [Madrid 13 bis y 18.2] El contribuyente cumple el límite de base imponible de la deducción por familia
numerosa: 30.930 € por miembro de la unidad familiar. -/
def cumpleLosRequisitosDelArticulo13bis (p : PerfilMadrid) : Bool :=
  p.dentroDelLimiteDeLosArticulos11a13bis

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 13 bis. -/
def CumpleLosRequisitosDelArticulo13bis (p : PerfilMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo13bis p = true

instance (p : PerfilMadrid) : Decidable (CumpleLosRequisitosDelArticulo13bis p) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 13 bis.1] Importe de la deducción por la obtención de la condición de familia numerosa: el 50 %
de la cuota íntegra autonómica con el tope de 6.186 € individual o 12.372 € conjunta en la categoría general,
y el 100 % con el tope de 12.372 € individual o 24.744 € conjunta en la especial. -/
def importeFamiliaNumerosa (p : PerfilMadrid) (f : FamiliaMadrid) (g : GastosMadrid) : Centimos :=
  if cumpleLosRequisitosDelArticulo13bis p then
    match f.familiaNumerosa with
    | none => 0
    | some .general =>
      minCentimos (aplicarPB g.cuotaIntegraAutonomica porcentajeFamiliaNumerosaGeneral)
        (if p.conjunta then topeFamiliaNumerosaGeneralConjunta
         else topeFamiliaNumerosaGeneralIndividual)
    | some .especial =>
      minCentimos (aplicarPB g.cuotaIntegraAutonomica porcentajeFamiliaNumerosaEspecial)
        (if p.conjunta then topeFamiliaNumerosaEspecialConjunta
         else topeFamiliaNumerosaEspecialIndividual)
  else 0

/-! ## Deducción por inversión en entidades de nueva creación ([Madrid 15]) -/

/-- [Madrid 15.3] La inversión cumple los requisitos del art. 15.3, que se detallan en
`InversionEntidadesNuevasMadrid.cumpleLosRequisitos`. -/
def cumpleLosRequisitosDelArticulo15 (i : InversionEntidadesNuevasMadrid) : Bool :=
  i.cumpleLosRequisitos

/-- Predicado, con su instancia de decisión, de que se cumplen los requisitos del art. 15. -/
def CumpleLosRequisitosDelArticulo15 (i : InversionEntidadesNuevasMadrid) : Prop :=
  cumpleLosRequisitosDelArticulo15 i = true

instance (i : InversionEntidadesNuevasMadrid) : Decidable (CumpleLosRequisitosDelArticulo15 i) :=
  inferInstanceAs (Decidable (_ = true))

/-- [Madrid 15.1, 15.2, 15.4 y 15.5] Importe de la deducción por inversión en acciones y participaciones
sociales de nuevas entidades o de reciente creación: el 40 % de las cantidades invertidas con el tope de
9.279 € anuales, o el 50 % con el tope de 12.372 € si la sociedad está creada o participada por universidades
o centros de investigación, o es sociedad laboral o cooperativa. El art. 18 no le impone límite de base
imponible. -/
def importeInversionEnEntidadesNuevas (i : InversionEntidadesNuevasMadrid) : Centimos :=
  if cumpleLosRequisitosDelArticulo15 i then
    if i.conUniversidadOCentroDeInvestigacion || i.sociedadLaboralOCooperativa then
      minCentimos (aplicarPB i.cantidadesInvertidas porcentajeInversionEnEntidadesNuevasConUniversidad)
        topeInversionEnEntidadesNuevasConUniversidad
    else
      minCentimos (aplicarPB i.cantidadesInvertidas porcentajeInversionEnEntidadesNuevas)
        topeInversionEnEntidadesNuevas
  else 0


/-! ## El catálogo y la función agregadora -/

/-- Precepto del texto refundido que regula cada deducción formalizada en este módulo. -/
inductive Precepto where
  /-- [Madrid 4] Deducción por nacimiento o adopción de hijos. -/
  | nacimientoOAdopcion
  /-- [Madrid 6] Deducción por acogimiento familiar de menores. -/
  | acogimientoDeMenores
  /-- [Madrid 7] Deducción por acogimiento no remunerado de mayores de sesenta y cinco años y/o con
  discapacidad. -/
  | acogimientoDeMayores
  /-- [Madrid 8] Deducción por arrendamiento de vivienda habitual. -/
  | arrendamientoDeViviendaHabitual
  /-- [Madrid 11] Deducción por gastos educativos. -/
  | gastosEducativos
  /-- [Madrid 11 bis] Deducción por cuidado de hijos menores de tres años, mayores dependientes y personas
  con discapacidad. -/
  | cuidadoDeMenoresDeTresAnios
  /-- [Madrid 13 bis] Deducción por la obtención de la condición de familia numerosa. -/
  | familiaNumerosa
  /-- [Madrid 15] Deducción por inversión en entidades de nueva creación. -/
  | inversionEnEntidadesNuevas
  deriving Repr, DecidableEq

/-- Cita con la que este módulo identifica cada precepto, la misma que usan los docstrings. -/
def Precepto.cita : Precepto → String
  | .nacimientoOAdopcion => "[Madrid 4]"
  | .acogimientoDeMenores => "[Madrid 6]"
  | .acogimientoDeMayores => "[Madrid 7]"
  | .arrendamientoDeViviendaHabitual => "[Madrid 8]"
  | .gastosEducativos => "[Madrid 11]"
  | .cuidadoDeMenoresDeTresAnios => "[Madrid 11 bis]"
  | .familiaNumerosa => "[Madrid 13 bis]"
  | .inversionEnEntidadesNuevas => "[Madrid 15]"

/-- Una deducción autonómica madrileña aplicada: el precepto que la regula y su importe en céntimos. -/
structure DeduccionAplicada where
  /-- Precepto del texto refundido que regula la deducción. -/
  precepto : Precepto
  /-- Importe de la deducción en céntimos de euro. -/
  importe : Centimos
  deriving Repr, DecidableEq

/-- Una deducción se aplica cuando su importe es positivo. -/
def DeduccionAplicada.esAplicable (d : DeduccionAplicada) : Bool :=
  decide (0 < d.importe)

/-- Predicado, con su instancia de decisión, de que la deducción se aplica. -/
def DeduccionAplicada.EsAplicable (d : DeduccionAplicada) : Prop :=
  d.esAplicable = true

instance (d : DeduccionAplicada) : Decidable d.EsAplicable :=
  inferInstanceAs (Decidable (_ = true))

/-- Todas las deducciones autonómicas madrileñas formalizadas, con su importe —también las de importe cero,
que no se aplican—. -/
def deduccionesMadrid (p : PerfilMadrid) (f : FamiliaMadrid) (g : GastosMadrid) (h : CuidadoHogarMadrid)
    (i : InversionEntidadesNuevasMadrid) (c : Criterios := {}) : List DeduccionAplicada :=
  [ ⟨.nacimientoOAdopcion, importeNacimientoOAdopcion p f c⟩
  , ⟨.acogimientoDeMenores, importeAcogimientoDeMenores p f⟩
  , ⟨.acogimientoDeMayores, importeAcogimientoDeMayores p f⟩
  , ⟨.arrendamientoDeViviendaHabitual, importeArrendamiento p g⟩
  , ⟨.gastosEducativos, importeGastosEducativos p f c⟩
  , ⟨.cuidadoDeMenoresDeTresAnios, importeCuidadoDeMenoresDeTresAnios p h⟩
  , ⟨.familiaNumerosa, importeFamiliaNumerosa p f g⟩
  , ⟨.inversionEnEntidadesNuevas, importeInversionEnEntidadesNuevas i⟩
  ]

/-- Resultado agregado del catálogo madrileño: el importe total en céntimos y las citas aplicadas, con el
importe de cada una. -/
structure TotalDeduccionesMadrid where
  /-- Suma de los importes de todas las deducciones, en céntimos de euro. -/
  importe : Centimos
  /-- Deducciones aplicadas —las de importe positivo—, con el precepto que regula cada una. -/
  citasAplicadas : List DeduccionAplicada
  deriving Repr, DecidableEq

/-- Las deducciones aplicadas de una lista: las de importe positivo. -/
def deduccionesAplicadas (l : List DeduccionAplicada) : List DeduccionAplicada :=
  l.filter (fun d => d.esAplicable)

/-- Preceptos de las deducciones aplicadas, en el orden del catálogo. -/
def TotalDeduccionesMadrid.preceptosAplicados (t : TotalDeduccionesMadrid) : List Precepto :=
  t.citasAplicadas.map (·.precepto)

/-- Citas —el identificador `[Madrid N]`— de las deducciones aplicadas. -/
def TotalDeduccionesMadrid.citas (t : TotalDeduccionesMadrid) : List String :=
  t.citasAplicadas.map (fun d => d.precepto.cita)

/-- [Madrid 3, 4, 6, 7, 8, 11, 11 bis, 13 bis y 15] Total de las deducciones autonómicas madrileñas
aplicables a un contribuyente: la suma de los importes de las ocho deducciones formalizadas y las citas de
las que resultan positivas. -/
def totalDeduccionesMadrid (p : PerfilMadrid) (f : FamiliaMadrid) (g : GastosMadrid) (h : CuidadoHogarMadrid)
    (i : InversionEntidadesNuevasMadrid) (c : Criterios := {}) : TotalDeduccionesMadrid :=
  let todas := deduccionesMadrid p f g h i c
  { importe := (todas.map (·.importe)).sum
    citasAplicadas := deduccionesAplicadas todas }

/-- Todos los datos que necesita el catálogo madrileño, en un solo registro, como en los demás módulos de
deducciones autonómicas. -/
structure DatosMadrid where
  /-- Perfil del contribuyente y de su unidad familiar. -/
  perfil : PerfilMadrid := {}
  /-- Datos de la familia: hijos, acogimientos, gastos educativos y familia numerosa. -/
  familia : FamiliaMadrid := {}
  /-- Gastos satisfechos en el período. -/
  gastos : GastosMadrid := {}
  /-- Hogar familiar con personas empleadas. -/
  hogar : CuidadoHogarMadrid := {}
  /-- Inversión en entidades nuevas o de reciente creación. -/
  inversion : InversionEntidadesNuevasMadrid := {}
  deriving Repr, DecidableEq

/-- [Madrid 3] El total de las deducciones autonómicas madrileñas a partir de un único registro de
datos. -/
def totalDeduccionesMadridDe (d : DatosMadrid) (c : Criterios := {}) : TotalDeduccionesMadrid :=
  totalDeduccionesMadrid d.perfil d.familia d.gastos d.hogar d.inversion c

/-- Las dos formas de llamar al agregado —con los cinco registros sueltos o con `DatosMadrid`— coinciden. -/
theorem totalDeduccionesMadridDe_esElMismo (d : DatosMadrid) (c : Criterios := {}) :
    totalDeduccionesMadridDe d c =
      totalDeduccionesMadrid d.perfil d.familia d.gastos d.hogar d.inversion c :=
  rfl

/-! ## Datos de ejemplo -/

/-- Contribuyente tipo: 20.000 € de base imponible general, sin rentas del ahorro, 35 años, tributación
individual, unidad familiar de un miembro y un solo contribuyente que declara. -/
def perfilBasico : PerfilMadrid :=
  { baseGeneral := euros 20000
    baseImponibleDeLaUnidadFamiliar := euros 20000
    edad := 35 }

/-- Familia sin hijos ni acogimientos. -/
def familiaSinHijos : FamiliaMadrid := {}

/-- Gastos nulos. -/
def gastosNulos : GastosMadrid := {}

/-- Hogar con una persona empleada: alta como empleador, cuarenta horas mensuales, actividad de los dos
progenitores durante 183 días, un hijo menor de tres años, el supuesto concurrente en los doce meses del
período y 1.000 € de cuotas ingresadas. -/
def hogarConHijoMenorDeTresAnios : CuidadoHogarMadrid :=
  { supuesto := .hijoMenorDeTresAnios
    altaComoEmpleadorDeHogarFamiliar := true
    horasMensualesDeServicio := 40
    actividadDeLosProgenitores183Dias := true
    mesesEnLosQueConcurreElSupuesto := 12
    cuotasIngresadas := euros 1000 }

/-- Colateral por consanguinidad de segundo grado de 70 años con dependencia reconocida, que convive con el
contribuyente todo el período y tiene 8.000 € de rentas anuales: computa para la letra b) del art. 11 bis.2
(art. 11 bis.3). -/
def colateralDependienteComputable : ConvivienteCuidadoHogarMadrid :=
  { conyugeOColateralDeSegundoGrado := true
    diasDeConvivencia := 200
    rentasAnualesExcluidasLasExentas := euros 8000 }

/-- Hogar del supuesto de la letra b) del art. 11 bis.2 —mayor de sesenta y cinco años con dependencia
reconocida—: alta como empleador, cuarenta horas mensuales, la situación del art. 11 bis.4.c, el colateral
computable, el supuesto concurrente en los doce meses y 1.000 € de cuotas ingresadas. -/
def hogarConMayorDependiente : CuidadoHogarMadrid :=
  { supuesto := .mayorDependiente
    conviviente := some colateralDependienteComputable
    altaComoEmpleadorDeHogarFamiliar := true
    horasMensualesDeServicio := 40
    situacionDelEmpleadorDelApartado4c := true
    mesesEnLosQueConcurreElSupuesto := 12
    cuotasIngresadas := euros 1000 }

/-- Inversión de 10.000 € que cumple todos los requisitos del art. 15.3 en una sociedad constituida. -/
def inversionConRequisitos : InversionEntidadesNuevasMadrid :=
  { cantidadesInvertidas := euros 10000
    participacionNoSuperaElCuarentaPorCiento := true
    mantenimientoMinimoDeTresAnios := true
    domicilioSocialYFiscalEnMadrid := true
    desarrollaActividadEconomica := true
    personaContratadaDesdeElPrimerEjercicio := true }

/-- Menor acogido con 184 días de convivencia y sin adopción en el período. -/
def menorAcogidoComputable : MenorAcogidoMadrid := { diasDeConvivencia := 184 }

/-- Persona de 80 años acogida sin contraprestación, sin parentesco y sin ayudas de la Comunidad. -/
def acogidoMayor : AcogidoMadrid := { edad := 80, diasDeConvivencia := 200 }

/-- Contribuyente de 40 años: no es menor de cuarenta, de modo que no tiene la deducción por
arrendamiento. -/
def perfilSinDerechoAlArrendamiento : PerfilMadrid := { perfilBasico with edad := 40 }

/-! ## Comprobaciones: nacimiento o adopción ([Madrid 4]) -/

/-- [Madrid 4.1] Un hijo nacido en el período da 721,70 €. -/
example :
    importeNacimientoOAdopcion perfilBasico { familiaSinHijos with nacidosEstePeriodo := 1 } =
      eurosConCentimos 721 70 := by decide

/-- [Madrid 4.1] El hijo nacido el período anterior sigue dando 721,70 €. -/
example :
    importeNacimientoOAdopcion perfilBasico { familiaSinHijos with nacidosPeriodoAnterior := 1 } =
      eurosConCentimos 721 70 := by decide

/-- [Madrid 4.1] El hijo nacido dos períodos antes sigue dando 721,70 €: la deducción alcanza tres períodos
impositivos. -/
example :
    importeNacimientoOAdopcion perfilBasico { familiaSinHijos with nacidosDosPeriodosAntes := 1 } =
      eurosConCentimos 721 70 := by decide

/-- [Madrid 4.1] Pasados los dos períodos siguientes al del nacimiento no hay deducción. -/
example : importeNacimientoOAdopcion perfilBasico familiaSinHijos = 0 := by decide

/-- [Madrid 4.1 y 4.2] Dos gemelos en el período dan 2 × 721,70 € más el incremento de otros 2 × 721,70 €:
2.886,80 €. -/
example :
    importeNacimientoOAdopcion perfilBasico
        { familiaSinHijos with nacidosEstePeriodo := 2, hijosDelPartoMultiple := 2 } =
      eurosConCentimos 2886 80 := by decide

/-- [Madrid 4.3] Cuando los dos progenitores declaran individualmente, cada uno deduce la mitad: 360,85 €. -/
example :
    importeNacimientoOAdopcion { perfilBasico with contribuyentesQueDeclaran := 2 }
        { familiaSinHijos with nacidosEstePeriodo := 1 } = eurosConCentimos 360 85 := by decide

/-- [Madrid 4.3] Sin convivencia con el hijo nacido no hay deducción. -/
example :
    importeNacimientoOAdopcion perfilBasico
        { familiaSinHijos with nacidosEstePeriodo := 1, conviveConLosHijos := false } = 0 := by decide

/-- [Madrid 18.1] Con 30.930 € de base imponible la deducción por nacimiento se aplica. -/
example :
    importeNacimientoOAdopcion { perfilBasico with baseGeneral := eurosConCentimos 30930 00 }
        { familiaSinHijos with nacidosEstePeriodo := 1 } = eurosConCentimos 721 70 := by decide

/-- [Madrid 18.1] Un céntimo más de base imponible (30.930,01 €) la anula. -/
example :
    importeNacimientoOAdopcion { perfilBasico with baseGeneral := 3093001 }
        { familiaSinHijos with nacidosEstePeriodo := 1 } = 0 := by decide

/-- [Madrid 4.2] Con la lectura amplia del criterio, el incremento del parto múltiple alcanza también al hijo
nacido el período anterior: 4.330,20 € en vez de 3.608,50 €. -/
example :
    importeNacimientoOAdopcion perfilBasico
        { familiaSinHijos with
          nacidosEstePeriodo := 2
          nacidosPeriodoAnterior := 1
          hijosDelPartoMultiple := 2 }
        { incrementoMultipleSoloPorLosHijosDelParto := false } = eurosConCentimos 4330 20 := by decide

/-- [Madrid 4.2] Con la lectura restrictiva —la adoptada por defecto— los mismos datos dan 3.608,50 €. -/
example :
    importeNacimientoOAdopcion perfilBasico
        { familiaSinHijos with
          nacidosEstePeriodo := 2
          nacidosPeriodoAnterior := 1
          hijosDelPartoMultiple := 2 } = eurosConCentimos 3608 50 := by decide

/-! ## Comprobaciones: acogimiento familiar de menores ([Madrid 6]) -/

/-- [Madrid 6.1.a)] El primer menor acogido da 618,60 €. -/
example :
    importeAcogimientoDeMenores perfilBasico
        { familiaSinHijos with menoresEnAcogimiento := [menorAcogidoComputable] } =
      eurosConCentimos 618 60 := by decide

/-- [Madrid 6.1] Con 183 días exactos de convivencia —no «más de ciento ochenta y tres»— no hay deducción. -/
example :
    importeAcogimientoDeMenores perfilBasico
        { familiaSinHijos with menoresEnAcogimiento := [{ diasDeConvivencia := 183 }] } = 0 := by decide

/-- [Madrid 6.1.a) y b)] Dos menores acogidos dan 618,60 € más 773,25 €: 1.391,85 €. -/
example :
    importeAcogimientoDeMenores perfilBasico
        { familiaSinHijos with
          menoresEnAcogimiento := [menorAcogidoComputable, menorAcogidoComputable] } =
      eurosConCentimos 1391 85 := by decide

/-- [Madrid 6.1.c)] El tercero y los sucesivos dan 927,90 € cada uno: cuatro menores, 3.247,65 €. -/
example :
    importeAcogimientoDeMenores perfilBasico
        { familiaSinHijos with
          menoresEnAcogimiento :=
            [menorAcogidoComputable, menorAcogidoComputable, menorAcogidoComputable,
              menorAcogidoComputable] } = eurosConCentimos 3247 65 := by decide

/-- [Madrid 6.2 y 6.3] El menor adoptado en el período no computa: sólo queda el primero, 618,60 €. -/
example :
    importeAcogimientoDeMenores perfilBasico
        { familiaSinHijos with
          menoresEnAcogimiento :=
            [menorAcogidoComputable, { diasDeConvivencia := 200, adoptadoEnElPeriodo := true }] } =
      eurosConCentimos 618 60 := by decide

/-- [Madrid 18.1] Con 26.415 € de base imponible no hay deducción por acogimiento de menores. -/
example :
    importeAcogimientoDeMenores { perfilBasico with baseGeneral := euros 26415 }
        { familiaSinHijos with menoresEnAcogimiento := [menorAcogidoComputable] } = 0 := by decide

/-- [Madrid 18.1] Con 26.414,22 € —el límite exacto— sí la hay. -/
example :
    importeAcogimientoDeMenores { perfilBasico with baseGeneral := eurosConCentimos 26414 22 }
        { familiaSinHijos with menoresEnAcogimiento := [menorAcogidoComputable] } =
      eurosConCentimos 618 60 := by decide

/-! ## Comprobaciones: acogimiento de mayores y/o con discapacidad ([Madrid 7]) -/

/-- [Madrid 7.1] Una persona de 80 años acogida da 1.546,50 €. -/
example :
    importeAcogimientoDeMayores perfilBasico { familiaSinHijos with acogidos := [acogidoMayor] } =
      eurosConCentimos 1546 50 := by decide

/-- [Madrid 7.2] El parentesco de cuarto grado excluye la deducción por el mayor de sesenta y cinco años. -/
example :
    importeAcogimientoDeMayores perfilBasico
        { familiaSinHijos with
          acogidos := [{ acogidoMayor with parentescoHastaCuartoGrado := true }] } = 0 := by decide

/-- [Madrid 7.2] El mismo parentesco no excluye la deducción por una persona con discapacidad de 40 años: el
precepto sólo excluye el acogimiento de mayores de sesenta y cinco años. -/
example :
    importeAcogimientoDeMayores perfilBasico
        { familiaSinHijos with
          acogidos :=
            [{ edad := 40, discapacidad := .grado65OMas, diasDeConvivencia := 200,
                parentescoHastaCuartoGrado := true }] } = eurosConCentimos 1546 50 := by decide

/-- [Madrid 7.1] El acogimiento que ha dado lugar a ayudas de la Comunidad de Madrid no da deducción. -/
example :
    importeAcogimientoDeMayores perfilBasico
        { familiaSinHijos with
          acogidos := [{ acogidoMayor with sinAyudasDeLaComunidad := false }] } = 0 := by decide

/-- [Madrid 7.1] Dos personas acogidas dan 2 × 1.546,50 €: 3.093 €. -/
example :
    importeAcogimientoDeMayores perfilBasico
        { familiaSinHijos with acogidos := [acogidoMayor, acogidoMayor] } =
      eurosConCentimos 3093 00 := by decide

/-- [Madrid 7.1] Una persona de 65 años no es «mayor de sesenta y cinco años»: sin discapacidad, no da
derecho a la deducción. -/
example :
    importeAcogimientoDeMayores perfilBasico
        { familiaSinHijos with acogidos := [{ edad := 65, diasDeConvivencia := 200 }] } = 0 := by decide

/-! ## Comprobaciones: arrendamiento de vivienda habitual ([Madrid 8]) -/

/-- [Madrid 8] Con 4.100 € de alquiler y 20.000 € de base imponible, el 30 % son 1.230 €. -/
example :
    importeArrendamiento perfilBasico { gastosNulos with alquilerViviendaHabitual := euros 4100 } =
      eurosConCentimos 1230 00 := by decide

/-- [Madrid 8] Con 5.000 € de alquiler el 30 % (1.500 €) rebasa el tope: la deducción es 1.237,20 €. -/
example :
    importeArrendamiento perfilBasico { gastosNulos with alquilerViviendaHabitual := euros 5000 } =
      eurosConCentimos 1237 20 := by decide

/-- [Madrid 8] Con 3.000 € de alquiler no se supera el 20 % de la base imponible (4.000 €) y no hay
deducción. -/
example :
    importeArrendamiento perfilBasico { gastosNulos with alquilerViviendaHabitual := euros 3000 } =
      0 := by decide

/-- [Madrid 8] El alquiler que iguala el 20 % de la base imponible (4.000 €) no la supera y la deducción es
cero, pero un euro más ya da derecho a ella: 1.200,30 €. -/
example :
    importeArrendamiento perfilBasico { gastosNulos with alquilerViviendaHabitual := euros 4000 } = 0
      ∧ importeArrendamiento perfilBasico
          { gastosNulos with alquilerViviendaHabitual := euros 4001 } =
        eurosConCentimos 1200 30 := by decide

/-- [Madrid 8] Un céntimo por debajo del umbral del 20 % de la base imponible la deducción es cero. -/
example :
    importeArrendamiento perfilBasico
        { gastosNulos with alquilerViviendaHabitual := euros 4000 - 1 } = 0 := by decide

/-- [Madrid 8] Con cuarenta años cumplidos no hay deducción por arrendamiento. -/
example :
    importeArrendamiento perfilSinDerechoAlArrendamiento
        { gastosNulos with alquilerViviendaHabitual := euros 4500 } = 0 := by decide

/-- [Madrid 8] Con 39 años y 4.500 € de alquiler la deducción llega al tope de 1.237,20 €. -/
example :
    importeArrendamiento { perfilBasico with edad := 39 }
        { gastosNulos with alquilerViviendaHabitual := euros 4500 } = eurosConCentimos 1237 20 := by decide

/-- [Madrid 18.1] Con 26.415 € de base imponible no hay deducción por arrendamiento. -/
example :
    importeArrendamiento { perfilBasico with baseGeneral := euros 26415 }
        { gastosNulos with alquilerViviendaHabitual := euros 5000 } = 0 := by decide

/-- [Madrid 18.1, párrafo tercero] Con 61.861 € de base imponible en la unidad familiar no hay deducción por
arrendamiento aunque el contribuyente esté por debajo de 26.414,22 €. -/
example :
    importeArrendamiento { perfilBasico with baseImponibleDeLaUnidadFamiliar := euros 61861 }
        { gastosNulos with alquilerViviendaHabitual := euros 5000 } = 0 := by decide

/-! ## Comprobaciones: gastos educativos ([Madrid 11]) -/

/-- [Madrid 11.3.a)] El 15 % de 6.000 € de escolaridad son 900 € y no llegan al tope de 927,90 €. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with gastosEducativosPorHijo := [{ escolaridad := euros 6000 }] } =
      eurosConCentimos 900 00 := by decide

/-- [Madrid 11.4] Con 7.000 € de escolaridad el 15 % (1.050 €) rebasa el tope: 927,90 €. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with gastosEducativosPorHijo := [{ escolaridad := euros 7000 }] } =
      eurosConCentimos 927 90 := by decide

/-- [Madrid 11.3.a) y 11.4] Sólo idiomas: el 15 % de 2.000 € son 300 € y el tope es el general de 412,40 €. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with gastosEducativosPorHijo := [{ idiomas := euros 2000 }] } =
      eurosConCentimos 300 00 := by decide

/-- [Madrid 11.3.b)] Sólo vestuario: el 5 % de 600 € son 30 €. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with gastosEducativosPorHijo := [{ vestuario := euros 600 }] } =
      eurosConCentimos 30 00 := by decide

/-- [Madrid 11.4] Idiomas y vestuario sin escolaridad: 500 € antes del tope, que los recorta a 412,40 €. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with
          gastosEducativosPorHijo := [{ idiomas := euros 3000, vestuario := euros 1000 }] } =
      eurosConCentimos 412 40 := by decide

/-- [Madrid 11.4, párrafo segundo] El primer ciclo de Educación Infantil tiene el tope de 1.031 €: con
8.000 € de escolaridad la deducción es el tope. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with
          gastosEducativosPorHijo := [{ escolaridad := euros 8000, primerCicloInfantil := true }] } =
      eurosConCentimos 1031 00 := by decide

/-- [Madrid 11.2, párrafo segundo] La base del primer ciclo de Educación Infantil es exclusivamente la
escolaridad: 3.000 € de escolaridad, 2.000 € de idiomas y 600 € de vestuario dan los 450 € del 15 % de la
escolaridad y no los 780 € que saldrían de computar los tres conceptos. -/
example :
    (importeGastosEducativos perfilBasico
        { familiaSinHijos with
          gastosEducativosPorHijo :=
            [{ escolaridad := euros 3000, idiomas := euros 2000, vestuario := euros 600,
                primerCicloInfantil := true }] } = eurosConCentimos 450 00)
      ∧ (importeGastosEducativos perfilBasico
          { familiaSinHijos with
            gastosEducativosPorHijo :=
              [{ escolaridad := euros 3000, idiomas := euros 2000, vestuario := euros 600 }] } =
          eurosConCentimos 780 00) := by decide

/-- [Madrid 11.2, párrafo segundo] La exclusión de idiomas y vestuario del primer ciclo se mantiene aunque
las becas no cubran nada: 6.000 € de escolaridad con idiomas y vestuario dan 900 €, el 15 % de la
escolaridad, y no los 1.050 € del conjunto, que además rebasarían el tope de 1.031 €. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with
          gastosEducativosPorHijo :=
            [{ escolaridad := euros 6000, idiomas := euros 1000, vestuario := euros 2000,
                primerCicloInfantil := true }] } = eurosConCentimos 900 00 := by decide

/-- [Madrid 11.2 y 11.4] Una beca que cubre toda la escolaridad deja la base de escolaridad a cero: el tope
baja al general y los 450 € de idiomas se recortan a 412,40 €. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with
          gastosEducativosPorHijo :=
            [{ escolaridad := euros 6000, becasEscolaridad := euros 6000, idiomas := euros 3000 }] } =
      eurosConCentimos 412 40 := by decide

/-- [Madrid 11.2 y 11.4] Con la lectura amplia del criterio, el tope elevado sobrevive a la beca y la
deducción son los 450 € de idiomas. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with
          gastosEducativosPorHijo :=
            [{ escolaridad := euros 6000, becasEscolaridad := euros 6000, idiomas := euros 3000 }] }
        { topeEducativoElevadoConSoloGastosDeEscolaridad := true } =
      eurosConCentimos 450 00 := by decide

/-- [Madrid 11.4 y 11.5] Dos hijos: 900 € del primero y 30 € del segundo, sin prorrateo. -/
example :
    importeGastosEducativos perfilBasico
        { familiaSinHijos with
          gastosEducativosPorHijo := [{ escolaridad := euros 6000 }, { vestuario := euros 600 }] } =
      eurosConCentimos 930 00 := by decide

/-- [Madrid 18.2] Con dos miembros en la unidad familiar el límite es 61.860 € de base imponible; con
61.861 € no hay deducción por gastos educativos. -/
example :
    importeGastosEducativos
        { perfilBasico with
          miembrosUnidadFamiliar := 2
          baseImponibleDeLaUnidadFamiliar := euros 61861 }
        { familiaSinHijos with gastosEducativosPorHijo := [{ escolaridad := euros 6000 }] } =
      0 := by decide

/-! ## Comprobaciones: cuidado de hijos menores de tres años ([Madrid 11 bis]) -/

/-- [Madrid 11 bis.1] El 25 % de 1.000 € de cuotas son 250 €. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico hogarConHijoMenorDeTresAnios =
      eurosConCentimos 250 00 := by decide

/-- [Madrid 11 bis.1] El 25 % de 3.000 € (750 €) rebasa el tope: 463,95 €. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConHijoMenorDeTresAnios with cuotasIngresadas := euros 3000 } =
      eurosConCentimos 463 95 := by decide

/-- [Madrid 11 bis.1, párrafo segundo] El titular de una familia numerosa deduce el 40 % con el tope de
618,60 €. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConHijoMenorDeTresAnios with
          cuotasIngresadas := euros 3000
          titularDeFamiliaNumerosa := true } = eurosConCentimos 618 60 := by decide

/-- [Madrid 11 bis.4.a)] Con treinta y nueve horas mensuales de servicio no hay deducción. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConHijoMenorDeTresAnios with horasMensualesDeServicio := 39 } = 0 := by decide

/-- [Madrid 11 bis.4.b)] Sin actividad de los progenitores durante 183 días no hay deducción en el supuesto
del hijo menor de tres años. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConHijoMenorDeTresAnios with actividadDeLosProgenitores183Dias := false } =
      0 := by decide

/-- [Madrid 11 bis.2] La deducción sólo alcanza a las cotizaciones de los meses en los que concurre el
supuesto: con 1.200 € de cuotas anuales y el supuesto concurrente en seis meses, la base son 600 € y la
deducción el 25 %, 150 €, no los 300 € de todo el período. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConHijoMenorDeTresAnios with
          cuotasIngresadas := euros 1200
          mesesEnLosQueConcurreElSupuesto := 6 } = eurosConCentimos 150 00 := by decide

/-- [Madrid 11 bis.1 y 11 bis.2] La misma proporción con el tope del titular de familia numerosa: 1.200 €
anuales con el supuesto en seis meses dan el 40 % de 600 €, 240 €. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConHijoMenorDeTresAnios with
          cuotasIngresadas := euros 1200
          mesesEnLosQueConcurreElSupuesto := 6
          titularDeFamiliaNumerosa := true } = eurosConCentimos 240 00 := by decide

/-- [Madrid 11 bis.2] Sin ningún mes en el que concurra el supuesto del apartado 2 no hay cotización sobre
la que aplicar el porcentaje y la deducción es cero. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConHijoMenorDeTresAnios with mesesEnLosQueConcurreElSupuesto := 0 } = 0 := by decide

/-- [Madrid 11 bis.2 y 11 bis.3] Un colateral por consanguinidad de segundo grado de 70 años con dependencia
reconocida, 200 días de convivencia y 8.000 € de rentas computa: el 25 % de 1.000 € son 250 €. -/
example : importeCuidadoDeMenoresDeTresAnios perfilBasico hogarConMayorDependiente =
    eurosConCentimos 250 00 := by decide

/-- [Madrid 11 bis.3] Un ascendiente con derecho al mínimo por ascendientes, 200 días de convivencia y
7.000 € de rentas computa: el 25 % de 1.000 € son 250 €. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConMayorDependiente with
          conviviente :=
            some { generaElMinimoPorAscendientesODescendientes := true, diasDeConvivencia := 200,
                   rentasAnualesExcluidasLasExentas := euros 7000 } } =
      eurosConCentimos 250 00 := by decide

/-- [Madrid 11 bis.3] El mismo colateral con 12.000 € de rentas anuales —más de los 8.000 € que el precepto
admite— no computa y la deducción es cero. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConMayorDependiente with
          conviviente := some { colateralDependienteComputable with
                                rentasAnualesExcluidasLasExentas := euros 12000 } } =
      0 := by decide

/-- [Madrid 11 bis.3] Con 183 días exactos de convivencia —no «más de 183»— el colateral no computa. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConMayorDependiente with
          conviviente := some { colateralDependienteComputable with diasDeConvivencia := 183 } } =
      0 := by decide

/-- [Madrid 11 bis.3] Quien no es ascendiente ni descendiente con derecho al mínimo, ni cónyuge, ni colateral
de segundo grado —aquí un vecino conviviente— no computa. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConMayorDependiente with
          conviviente :=
            some { diasDeConvivencia := 300, rentasAnualesExcluidasLasExentas := euros 3000 } } =
      0 := by decide

/-- [Madrid 11 bis.3] Falta la persona conviviente: el supuesto de la letra b) no computa y no hay
deducción. -/
example :
    importeCuidadoDeMenoresDeTresAnios perfilBasico
        { hogarConMayorDependiente with conviviente := none } = 0 := by decide

/-! ## Comprobaciones: familia numerosa ([Madrid 13 bis]) -/

/-- [Madrid 13 bis.1] Categoría general con 4.000 € de cuota íntegra autonómica: el 50 % son 2.000 €. -/
example :
    importeFamiliaNumerosa perfilBasico
        { familiaSinHijos with familiaNumerosa := some .general }
        { gastosNulos with cuotaIntegraAutonomica := euros 4000 } =
      eurosConCentimos 2000 00 := by decide

/-- [Madrid 13 bis.1] Categoría general con 15.000 € de cuota: el 50 % (7.500 €) rebasa el tope individual
de 6.186 €. -/
example :
    importeFamiliaNumerosa perfilBasico
        { familiaSinHijos with familiaNumerosa := some .general }
        { gastosNulos with cuotaIntegraAutonomica := euros 15000 } =
      eurosConCentimos 6186 00 := by decide

/-- [Madrid 13 bis.1] Categoría especial: el 100 % de 15.000 € rebasa el tope individual de 12.372 €. -/
example :
    importeFamiliaNumerosa perfilBasico
        { familiaSinHijos with familiaNumerosa := some .especial }
        { gastosNulos with cuotaIntegraAutonomica := euros 15000 } =
      eurosConCentimos 12372 00 := by decide

/-- [Madrid 13 bis.1] Categoría especial en tributación conjunta: el tope es 24.744 €. -/
example :
    importeFamiliaNumerosa
        { perfilBasico with
          conjunta := true
          baseGeneral := euros 15000
          baseImponibleDeLaUnidadFamiliar := euros 30000 }
        { familiaSinHijos with familiaNumerosa := some .especial }
        { gastosNulos with cuotaIntegraAutonomica := euros 30000 } =
      eurosConCentimos 24744 00 := by decide

/-- [Madrid 13 bis.1] Categoría general en tributación conjunta: el 50 % de 15.000 € son 7.500 € y no llegan
al tope de 12.372 €. -/
example :
    importeFamiliaNumerosa
        { perfilBasico with
          conjunta := true
          baseGeneral := euros 15000
          baseImponibleDeLaUnidadFamiliar := euros 15000 }
        { familiaSinHijos with familiaNumerosa := some .general }
        { gastosNulos with cuotaIntegraAutonomica := euros 15000 } =
      eurosConCentimos 7500 00 := by decide

/-- [Madrid 13 bis] Sin condición de familia numerosa no hay deducción. -/
example :
    importeFamiliaNumerosa perfilBasico familiaSinHijos
        { gastosNulos with cuotaIntegraAutonomica := euros 15000 } = 0 := by decide

/-! ## Comprobaciones: inversión en entidades de nueva creación ([Madrid 15]) -/

/-- [Madrid 15.1] El 40 % de 10.000 € son 4.000 €. -/
example :
    importeInversionEnEntidadesNuevas inversionConRequisitos = eurosConCentimos 4000 00 := by decide

/-- [Madrid 15.2] El 40 % de 30.000 € (12.000 €) rebasa el tope de 9.279 €. -/
example :
    importeInversionEnEntidadesNuevas { inversionConRequisitos with cantidadesInvertidas := euros 30000 } =
      eurosConCentimos 9279 00 := by decide

/-- [Madrid 15.4] Con universidad o centro de investigación, el 50 % de 30.000 € rebasa el tope de
12.372 €. -/
example :
    importeInversionEnEntidadesNuevas
        { inversionConRequisitos with
          cantidadesInvertidas := euros 30000
          conUniversidadOCentroDeInvestigacion := true } = eurosConCentimos 12372 00 := by decide

/-- [Madrid 15.5] La sociedad cooperativa también aplica el 50 %, aquí sin llegar al tope: 10.000 €. -/
example :
    importeInversionEnEntidadesNuevas
        { inversionConRequisitos with
          cantidadesInvertidas := euros 20000
          sociedadLaboralOCooperativa := true } = eurosConCentimos 10000 00 := by decide

/-- [Madrid 15.3.b)] Sin mantenimiento de la participación durante tres años no hay deducción. -/
example :
    importeInversionEnEntidadesNuevas
        { inversionConRequisitos with mantenimientoMinimoDeTresAnios := false } = 0 := by decide

/-- [Madrid 15.3.c.4.º)] En una ampliación de capital sin los requisitos de plantilla no hay deducción. -/
example :
    importeInversionEnEntidadesNuevas { inversionConRequisitos with origen := .ampliacionDeCapital } =
      0 := by decide

/-- [Madrid 15.5] La sociedad laboral está exenta del requisito de la persona contratada desde el primer
ejercicio, de modo que la constitución le da el 50 % de 10.000 €: 5.000 €. -/
example :
    importeInversionEnEntidadesNuevas
        { inversionConRequisitos with
          personaContratadaDesdeElPrimerEjercicio := false
          sociedadLaboralOCooperativa := true } = eurosConCentimos 5000 00 := by decide

/-! ## Comprobaciones del total agregado -/

/-- [Madrid 3] Un contribuyente de 35 años con un hijo nacido en el período, 4.100 € de alquiler y una
inversión en entidades nuevas suma las deducciones de los arts. 4, 8 y 15. -/
example :
    (totalDeduccionesMadrid perfilBasico { familiaSinHijos with nacidosEstePeriodo := 1 }
        { gastosNulos with alquilerViviendaHabitual := euros 4100 } {} inversionConRequisitos).importe =
      eurosConCentimos 721 70 + eurosConCentimos 1230 00 + eurosConCentimos 4000 00 := by decide

/-- [Madrid 3] El mismo contribuyente aplica tres preceptos: los arts. 4, 8 y 15. -/
example :
    (totalDeduccionesMadrid perfilBasico { familiaSinHijos with nacidosEstePeriodo := 1 }
        { gastosNulos with alquilerViviendaHabitual := euros 4100 } {} inversionConRequisitos).citas = ["[Madrid 4]", "[Madrid 8]", "[Madrid 15]"] := by decide

/-- [Madrid 3] Sin datos no hay ninguna deducción aplicable ni ninguna cita. -/
example :
    (totalDeduccionesMadrid { baseGeneral := 0, edad := 50 } familiaSinHijos gastosNulos {} {}).importe = 0
      ∧ (totalDeduccionesMadrid { baseGeneral := 0, edad := 50 } familiaSinHijos gastosNulos {} {}).citas =
        [] := by decide

/-- [Madrid 3] Con un solo registro de datos, un contribuyente de 35 años con un hijo nacido en el período y
4.100 € de alquiler suma las deducciones de los arts. 4 y 8. -/
example :
    (totalDeduccionesMadridDe
        { perfil := perfilBasico
          familia := { familiaSinHijos with nacidosEstePeriodo := 1 }
          gastos := { gastosNulos with alquilerViviendaHabitual := euros 4100 } }).importe =
      eurosConCentimos 721 70 + eurosConCentimos 1230 00 := by decide

/-- [Madrid 3] Cita de un precepto concreto. -/
example : Precepto.cita .arrendamientoDeViviendaHabitual = "[Madrid 8]" := by decide

/-- [Madrid 3] Las ocho deducciones formalizadas son las de los arts. 4, 6, 7, 8, 11, 11 bis, 13 bis y 15. -/
example :
    (deduccionesMadrid perfilBasico familiaSinHijos gastosNulos {} {}).map (·.precepto) =
      [.nacimientoOAdopcion, .acogimientoDeMenores, .acogimientoDeMayores,
        .arrendamientoDeViviendaHabitual, .gastosEducativos, .cuidadoDeMenoresDeTresAnios,
        .familiaNumerosa, .inversionEnEntidadesNuevas] := by decide

/-- [Madrid 6.1] El orden de las cuantías por menor acogido y la igualdad del tercero con los sucesivos. -/
example :
    cuantiaPorOrdenDeMenorAcogido 1 = eurosConCentimos 618 60
      ∧ cuantiaPorOrdenDeMenorAcogido 2 = eurosConCentimos 773 25
      ∧ cuantiaPorOrdenDeMenorAcogido 3 = eurosConCentimos 927 90
      ∧ cuantiaPorOrdenDeMenorAcogido 4 = cuantiaPorOrdenDeMenorAcogido 3 := by decide

/-! ## Teoremas -/

/-- [Madrid 4] El prorrateo entre progenitores no aumenta la deducción por nacimiento o adopción: su importe
no pasa de la cuantía que resulta de sumar 721,70 € por hijo y el incremento del parto múltiple. -/
theorem importeNacimientoOAdopcion_le_laCuantiaDeLaNorma (p : PerfilMadrid) (f : FamiliaMadrid)
    (c : Criterios := {}) :
    importeNacimientoOAdopcion p f c ≤
      cuantiaNacimiento * f.hijosConDerechoALaDeduccion + incrementoPorPartoMultiple f c := by
  unfold importeNacimientoOAdopcion
  split
  · exact prorratear_le _ _
  · exact Nat.zero_le _

/-- [Madrid 6] El prorrateo entre progenitores no aumenta la deducción por acogimiento de menores: su importe
no pasa de la suma de las cuantías del art. 6.1 por los menores computables. -/
theorem importeAcogimientoDeMenores_le_laCuantiaDeLaNorma (p : PerfilMadrid) (f : FamiliaMadrid) :
    importeAcogimientoDeMenores p f ≤ sumaAcogimientoDeMenores f.menoresAcogidosComputables := by
  unfold importeAcogimientoDeMenores
  split
  · exact prorratear_le _ _
  · exact Nat.zero_le _

/-- [Madrid 7] El prorrateo entre contribuyentes no aumenta la deducción por acogimiento de mayores y/o con
discapacidad: su importe no pasa de 1.546,50 € por persona acogida que genera el derecho. -/
theorem importeAcogimientoDeMayores_le_laCuantiaDeLaNorma (p : PerfilMadrid) (f : FamiliaMadrid) :
    importeAcogimientoDeMayores p f ≤ cuantiaAcogidoMayorODiscapacitado * f.acogidosComputables := by
  unfold importeAcogimientoDeMayores
  split
  · exact prorratear_le _ _
  · exact Nat.zero_le _

/-- [Madrid 8] La deducción por arrendamiento de vivienda habitual nunca pasa de su tope de 1.237,20 €. -/
theorem importeArrendamiento_le_tope (p : PerfilMadrid) (g : GastosMadrid) :
    importeArrendamiento p g ≤ topeArrendamiento := by
  unfold importeArrendamiento
  split
  · exact minCentimos_le_derecha _ _
  · exact Nat.zero_le _

/-- [Madrid 11] La deducción por gastos educativos nunca pasa de la suma de las deducciones por hijo: el
límite de base del art. 18.2 y el prorrateo entre progenitores sólo pueden reducirla. -/
theorem importeGastosEducativos_le_laSumaPorHijo (p : PerfilMadrid) (f : FamiliaMadrid)
    (c : Criterios := {}) :
    importeGastosEducativos p f c ≤ (f.gastosEducativosPorHijo.map (fun h => h.deduccion c)).sum := by
  unfold importeGastosEducativos
  split
  · exact prorratear_le _ _
  · exact Nat.zero_le _

/-- [Madrid 11.4] El tope por hijo de la deducción por gastos educativos nunca pasa del tope mayor de la
norma: 1.031 €, el del primer ciclo de Educación Infantil. -/
theorem topePorHijo_le_topeMaximo (h : GastoEducativoHijo) (c : Criterios := {}) :
    h.tope c ≤ topeEducativoPrimerCicloInfantil := by
  unfold GastoEducativoHijo.tope
  split
  · decide
  · split <;> (split <;> decide)

/-- [Madrid 11.4] La deducción por gastos educativos de un hijo nunca pasa del tope mayor de la norma,
1.031 €, que es el del primer ciclo de Educación Infantil. -/
theorem deduccionPorHijo_le_topeMaximo (h : GastoEducativoHijo) (c : Criterios := {}) :
    h.deduccion c ≤ topeEducativoPrimerCicloInfantil := by
  unfold GastoEducativoHijo.deduccion
  exact Nat.le_trans (minCentimos_le_derecha _ _) (topePorHijo_le_topeMaximo h c)

/-- [Madrid 11.2, párrafo segundo] La deducción por gastos educativos del hijo que cursa el primer ciclo de
Educación Infantil no computa los idiomas ni el vestuario: nunca pasa del 15 % de su escolaridad neta. -/
theorem deduccionDelPrimerCiclo_soloEscolaridad (h : GastoEducativoHijo) (c : Criterios := {})
    (hp : h.primerCicloInfantil = true) :
    h.deduccion c ≤ aplicarPB h.escolaridadNeta porcentajeEscolaridadEIdiomas := by
  unfold GastoEducativoHijo.deduccion
  split
  · exact minCentimos_le_izquierda _ _
  · exact absurd hp ‹¬h.primerCicloInfantil = true›

/-- [Madrid 11 bis.2] La deducción por cuotas de empleados de hogar nunca pasa del tope mayor de la norma,
618,60 €, el del titular de una familia numerosa. -/
theorem importeCuidadoDeMenoresDeTresAnios_le_tope (p : PerfilMadrid) (h : CuidadoHogarMadrid) :
    importeCuidadoDeMenoresDeTresAnios p h ≤ topeCuotasDeEmpleadosDeHogarFamiliaNumerosa := by
  unfold importeCuidadoDeMenoresDeTresAnios
  repeat' split
  all_goals first
    | exact minCentimos_le_derecha _ _
    | exact Nat.le_trans (minCentimos_le_derecha _ _) (by decide)
    | exact Nat.zero_le _

/-- [Madrid 11 bis.2] La base de la deducción por cuotas de empleados de hogar son las cotizaciones de los
meses en los que concurre el supuesto del apartado 2, de modo que nunca pasan de las cuotas ingresadas en el
período: los meses del período impositivo son, a lo sumo, doce. -/
theorem cuotasDeLosMesesConcurrentes_le_lasIngresadas (h : CuidadoHogarMadrid)
    (hm : h.mesesEnLosQueConcurreElSupuesto ≤ 12) :
    h.cuotasDeLosMesesConcurrentes ≤ h.cuotasIngresadas := by
  unfold CuidadoHogarMadrid.cuotasDeLosMesesConcurrentes
  have h1 : h.cuotasIngresadas * h.mesesEnLosQueConcurreElSupuesto ≤ h.cuotasIngresadas * 12 :=
    Nat.mul_le_mul_left _ hm
  have h2 : h.cuotasIngresadas * h.mesesEnLosQueConcurreElSupuesto / 12 ≤
      h.cuotasIngresadas * 12 / 12 := Nat.div_le_div_right h1
  rwa [Nat.mul_div_left _ (by decide : 0 < 12)] at h2

/-- [Madrid 11 bis.2] Con el supuesto del apartado 2 concurrente en los doce meses del período impositivo, la
base de la deducción por cuotas de empleados de hogar son todas las cuotas ingresadas. -/
theorem cuotasDeLosMesesConcurrentes_deTodoElPeriodo (h : CuidadoHogarMadrid)
    (hm : h.mesesEnLosQueConcurreElSupuesto = 12) :
    h.cuotasDeLosMesesConcurrentes = h.cuotasIngresadas := by
  unfold CuidadoHogarMadrid.cuotasDeLosMesesConcurrentes
  rw [hm]
  exact Nat.mul_div_left _ (by decide : 0 < 12)

/-- [Madrid 13 bis] La deducción por familia numerosa nunca pasa del tope mayor de la norma, 24.744 €, el de
la categoría especial en tributación conjunta. -/
theorem importeFamiliaNumerosa_le_tope (p : PerfilMadrid) (f : FamiliaMadrid) (g : GastosMadrid) :
    importeFamiliaNumerosa p f g ≤ topeFamiliaNumerosaEspecialConjunta := by
  unfold importeFamiliaNumerosa
  repeat' split
  all_goals first
    | exact minCentimos_le_derecha _ _
    | exact Nat.le_trans (minCentimos_le_derecha _ _) (by decide)
    | exact Nat.zero_le _

/-- [Madrid 15] La deducción por inversión en entidades de nueva creación nunca pasa de su tope mayor,
12.372 €. -/
theorem importeInversionEnEntidadesNuevas_le_tope (i : InversionEntidadesNuevasMadrid) :
    importeInversionEnEntidadesNuevas i ≤ topeInversionEnEntidadesNuevasConUniversidad := by
  unfold importeInversionEnEntidadesNuevas
  repeat' split
  all_goals first
    | exact minCentimos_le_derecha _ _
    | exact Nat.le_trans (minCentimos_le_derecha _ _) (by decide)
    | exact Nat.zero_le _

/-- [Madrid 6.1] Las cuantías por menor acogido crecen con el orden y el tercero vale lo mismo que los
sucesivos: acoger un cuarto menor aporta exactamente lo mismo que el tercero. -/
theorem cuantiasDelAcogimientoFamiliarDeMenores :
    cuantiaPorOrdenDeMenorAcogido 1 < cuantiaPorOrdenDeMenorAcogido 2
      ∧ cuantiaPorOrdenDeMenorAcogido 2 < cuantiaPorOrdenDeMenorAcogido 3
      ∧ cuantiaPorOrdenDeMenorAcogido 3 = cuantiaPorOrdenDeMenorAcogido 4 := by
  decide

/-- [Madrid 8] La deducción por arrendamiento es nula en cuanto el contribuyente alcanza los cuarenta años,
cualquiera que sea el alquiler satisfecho. -/
theorem arrendamiento_ceroALosCuarenta (p : PerfilMadrid) (g : GastosMadrid)
    (h : p.edad = edadMaximaDelArrendatario) : importeArrendamiento p g = 0 := by
  unfold importeArrendamiento cumpleLosRequisitosDelArticulo8
  have hb : decide (p.edad < edadMaximaDelArrendatario) = false := by
    rw [h]; decide
  rw [hb]
  rfl

/-- [Madrid 3] La suma de los importes de las deducciones no cambia al descartar las de importe cero: el
total del catálogo coincide con la suma de las citas aplicadas. -/
theorem sumaDeImportesAlDescartarCeros (l : List DeduccionAplicada) :
    ((deduccionesAplicadas l).map (·.importe)).sum = (l.map (·.importe)).sum := by
  induction l with
  | nil => rfl
  | cons d ds ih =>
    unfold deduccionesAplicadas DeduccionAplicada.esAplicable at *
    by_cases h : 0 < d.importe
    · have hb : decide (0 < d.importe) = true := by simpa using h
      simp [hb, ih]
    · have hz : d.importe = 0 := Nat.eq_zero_of_le_zero (Nat.le_of_not_lt h)
      simp [hz, ih]

/-- [Madrid 3] El importe total del catálogo es exactamente la suma de los importes de las citas aplicadas:
el agregado no pierde ni cuenta dos veces ninguna deducción. -/
theorem totalDeduccionesMadrid_importe_citas (p : PerfilMadrid) (f : FamiliaMadrid) (g : GastosMadrid)
    (h : CuidadoHogarMadrid) (i : InversionEntidadesNuevasMadrid) (c : Criterios := {}) :
    (totalDeduccionesMadrid p f g h i c).importe =
      ((totalDeduccionesMadrid p f g h i c).citasAplicadas.map (·.importe)).sum :=
  (sumaDeImportesAlDescartarCeros (deduccionesMadrid p f g h i c)).symm

/-- [Madrid 3] Toda cita aplicada lleva un importe positivo: el agregado no incluye deducciones que la norma
no permita aplicar. -/
theorem totalDeduccionesMadrid_citas_positivas (p : PerfilMadrid) (f : FamiliaMadrid) (g : GastosMadrid)
    (h : CuidadoHogarMadrid) (i : InversionEntidadesNuevasMadrid) (c : Criterios := {}) :
    ∀ d ∈ (totalDeduccionesMadrid p f g h i c).citasAplicadas, 0 < d.importe := by
  intro d hd
  unfold totalDeduccionesMadrid deduccionesAplicadas at hd
  obtain ⟨-, hp⟩ := List.mem_filter.mp hd
  unfold DeduccionAplicada.esAplicable at hp
  simpa using hp

/-! ## Propuestas para el núcleo

`eurosConCentimos` y `minCentimos_le_derecha` están definidos aquí y en
`LeyEspanola.Territorial.IRPFAutonomico` con el mismo cuerpo, y los usan también los demás módulos de
`LeyEspanola/Territorial/`. Deberían subir a `LeyEspanola/IRPF/Tipos.lean`, junto a `euros` y
`minCentimos`, para que los módulos autonómicos no repitan la definición. Se dejan en este fichero, como
manda la regla 8 de `AGENTS.md`, porque moverlos exige editar un módulo que este encargo no autoriza a
tocar.
-/

end LeyEspanola.Territorial.DeduccionesIRPFMadrid
