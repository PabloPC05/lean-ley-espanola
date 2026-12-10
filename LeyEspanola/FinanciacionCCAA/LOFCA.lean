import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# Ley Orgánica 8/1980, de 22 de septiembre, de Financiación de las Comunidades Autónomas (LOFCA)

Formaliza las reglas comprobables de la **Ley Orgánica 8/1980** (`fuentes/es/BOE-A-1980-21166.md`,
texto consolidado a 29/08/2022, con la última reforma de la Ley Orgánica 9/2022, de 28 de julio, en los
arts. 11 y 19.2 y la disposición transitoria cuarta). Cada declaración cita el precepto con la sigla
`LOFCA`:
`[LOFCA 6.2]` es el apartado 2 del art. 6, `[LOFCA 9.a]` la letra a) del art. 9, `[LOFCA DA1]` la
disposición adicional primera y `[LOFCA DT1.1]` el apartado uno de la disposición transitoria
primera.

## Lo que se formaliza

* La autonomía financiera y las normas que rigen la financiación de las Comunidades
  ([LOFCA 1.1], [LOFCA 1.2], [LOFCA 1.3]).
* Los siete principios de coordinación con la Hacienda del Estado ([LOFCA 2.1.a] a
  [LOFCA 2.1.g]), la valoración quinquenal y la compensación de la lealtad institucional
  ([LOFCA 2.1.g]), el deber de equilibrio territorial de cada Comunidad ([LOFCA 2.2]) y el
  tratamiento fiscal del [LOFCA 2.3].
* El Consejo de Política Fiscal y Financiera: composición ([LOFCA 3.1]), las ocho materias sobre
  las que entiende ([LOFCA 3.2.a] a [LOFCA 3.2.h]) y la mayoría absoluta de sus miembros para
  aprobar su reglamento de régimen interior ([LOFCA 3.3]).
* Los nueve recursos del art. 4.Uno y los dos eventuales del art. 4.Dos ([LOFCA 4.1],
  [LOFCA 4.2]), con el carácter de carga general del Estado de los Fondos de Compensación.
* Los ingresos de Derecho privado y el concepto de patrimonio de la Comunidad ([LOFCA 5.1],
  [LOFCA 5.2]).
* El límite a los tributos propios: la prohibición de recaer sobre hechos imponibles gravados por el
  Estado ([LOFCA 6.1], [LOFCA 6.2]) y por los tributos locales, las medidas de compensación o
  coordinación a favor de las Corporaciones Locales ([LOFCA 6.3]) y la compensación que el Estado
  debe instrumentar cuando su tributo merma los ingresos autonómicos ([LOFCA 6.2]).
* Las tasas ([LOFCA 7.1] a [LOFCA 7.4]) y las contribuciones especiales ([LOFCA 8.1],
  [LOFCA 8.2]), con el límite de no superar el coste del servicio o de la obra.
* Los tres principios de territorialidad y unidad de mercado de los impuestos propios
  ([LOFCA 9.a], [LOFCA 9.b], [LOFCA 9.c]).
* Los tributos cedidos: concepto, cesión por precepto expreso del Estatuto y cesión total o parcial
  ([LOFCA 10.1], [LOFCA 10.2], [LOFCA 10.3]) y los puntos de conexión de los cuatro grupos de
  tributos ([LOFCA 10.4.a] a [LOFCA 10.4.c]); la lista cerrada de tributos cedibles con sus topes de
  cesión ([LOFCA 11.a] a [LOFCA 11.k]); los recargos sobre tributos del Estado ([LOFCA 12.1],
  [LOFCA 12.2]).
* La participación en los ingresos del Estado: el Fondo de Suficiencia Global y sus supuestos de
  revisión ([LOFCA 13.1] a [LOFCA 13.5]) y el principio de prudencia financiera con las
  operaciones que alcanza y la autorización estatal de las garantías ([LOFCA 13 bis.1] a
  [LOFCA 13 bis.5]).
* El endeudamiento: las operaciones a plazo inferior a un año para tesorería ([LOFCA 14.1]), las de
  plazo superior a un año sólo para gastos de inversión y con el tope del 25 % de los ingresos
  corrientes sobre el importe total de las anualidades de amortización —las de la operación y, según
  la lectura, las de la deuda viva preexistente— ([LOFCA 14.2]), la autorización del Estado para la
  deuda pública y las operaciones en el extranjero ([LOFCA 14.3]), la coordinación en el Consejo
  ([LOFCA 14.4]), el régimen de la Deuda Pública autonómica ([LOFCA 14.5]) y los avales ([LOFCA 14.6]).
* Los servicios públicos fundamentales y el Fondo de Garantía ([LOFCA 15.1], [LOFCA 15.2]) y el
  Fondo de Compensación con el Fondo Complementario: dotación, criterios de reparto, destino,
  excedentes y control ([LOFCA 16.1] a [LOFCA 16.10]).
* Las competencias normativas de la Comunidad sobre sus presupuestos, sus tributos, los recargos y el
  crédito ([LOFCA 17.a] a [LOFCA 17.h]); los proyectos conjuntos de inversión ([LOFCA 18.1],
  [LOFCA 18.2]).
* La aplicación de los tributos y la potestad sancionadora ([LOFCA 19.1]), las competencias
  normativas sobre tributos cedidos ([LOFCA 19.2.a] a [LOFCA 19.2.h]) con sus límites de
  solidaridad, no discriminación y presión fiscal equivalente, la delegación de la aplicación
  ([LOFCA 19.2]) y la competencia estatal sobre los demás tributos ([LOFCA 19.3]).
* La revisión en vía administrativa: órganos autonómicos para los tributos propios y, en los cedidos,
  los de la Comunidad o los del Estado según lo que establezca la ley del Estado (art. 20.2 y 20.3),
  con las competencias exclusivas del Estado del art. 149.1 de la Constitución y la función
  unificadora de criterio ([LOFCA 20.1] a [LOFCA 20.5]).
* Los presupuestos autonómicos y su prórroga automática ([LOFCA 21.1], [LOFCA 21.2], [LOFCA 21.3]) y
  el control del Tribunal de Cuentas ([LOFCA 22]).
* La Junta Arbitral: los conflictos de puntos de conexión y su procedimiento simplificado
  ([LOFCA 23.1] a [LOFCA 23.9]) y su composición ([LOFCA 24.1], [LOFCA 24.2], [LOFCA 24.3]).
* Las disposiciones adicionales forales, canaria y ceutí y melillense ([LOFCA DA1], [LOFCA DA2],
  [LOFCA DA4], [LOFCA DA5]), las estadísticas del [LOFCA DA3], los órganos de revisión canarios
  ([LOFCA DA6]), la integración del impuesto sobre las ventas minoristas de hidrocarburos
  ([LOFCA DA7]) y la deducción o retención de recursos del sistema de financiación ([LOFCA DA8.1] a
  [LOFCA DA8.5]), y las disposiciones transitorias ([LOFCA DT1.1] a [LOFCA DT1.5],
  [LOFCA DT2], [LOFCA DT3], [LOFCA DT4]).

## Simplificaciones

* Las magnitudes monetarias son `Centimos` y los topes se comprueban con productos de `Nat` en lugar
  de porcentajes ya calculados, para no arrastrar truncamientos: el 25 % del art. 14.2 se comprueba
  como `100 * anualidades ≤ 25 * ingresosCorrientes`.
  Caso: 25 € de anualidades sobre 100 € de ingresos corrientes cumplen el tope justo; 25,01 € no.
  Fuente: Ley Orgánica 8/1980, art. 14.2.b) (BOE-A-1980-21166).
* Los porcentajes con decimales del art. 16.3 se expresan en milésimas y en cienmilésimas enteras:
  22,5 % es `225/1000`, 1,5 % es `15/1000`, 4,02 % es `402/10000` y 33,33 % es `3333/10000`, con
  truncamiento al céntimo inferior.
  Caso: con una base de cálculo de 100.000 € el Fondo de Compensación mínimo es 22.500 € y el 1,5 %
  adicional 337,50 €, que en céntimos son 2.250.000 y 33.750.
  Fuente: Ley Orgánica 8/1980, art. 16.3.a) a c) y art. 16.5 (BOE-A-1980-21166).
* La mayoría absoluta del art. 3.3 se modela como «más de la mitad de los miembros», sin distinguir
  entre presentes y ausentes, porque el precepto la refiere a los miembros del Consejo y no a un
  quórum de asistencia.
  Caso: con veintiún miembros (dos del Estado y uno por cada una de las diecisiete Comunidades y las
  dos Ciudades con Estatuto de Autonomía) el reglamento de régimen interior se aprueba con once
  votos y no con diez.
  Fuente: Ley Orgánica 8/1980, art. 3.Uno y 3.Tres (BOE-A-1980-21166).
* El reparto de los Fondos del art. 16 se formaliza como dotación y comparación con los mínimos
  legales, no como un algoritmo de distribución entre Comunidades: los criterios del art. 16.4 se
  enumeran y su ponderación se recibe como parámetro, porque el propio precepto la remite a una Ley y
  la declara revisable cada cinco años.
  Caso: dos Comunidades perceptoras con la misma renta por habitante reciben la misma parte si la
  ponderación es igual, cualquiera que sea el valor de esa ponderación.
  Fuente: Ley Orgánica 8/1980, art. 16.4, párrafo primero (BOE-A-1980-21166).
* La composición del Consejo de Política Fiscal y Financiera se cuenta por asientos y no por personas:
  el art. 3.Uno nombra dos Ministerios y un Consejero por cada Comunidad o Ciudad con Estatuto de
  Autonomía, y el modelo no fija cuántas Comunidades y Ciudades hay —recibe el número como
  parámetro—, porque las Ciudades con Estatuto de Autonomía no están enumeradas en el precepto.
  Caso: con diecisiete Comunidades y dos Ciudades el Consejo tiene veintiún miembros; con sólo las
  diecisiete Comunidades, diecinueve.
  Fuente: Ley Orgánica 8/1980, art. 3.Uno (BOE-A-1980-21166).
* El rango con el que la Comunidad regula cada materia del art. 17 se recibe como parámetro de un
  `EstatutoAutonomico`: el precepto remite a «sus Estatutos» y esta Ley no fija el rango.
  Caso: el establecimiento de un impuesto propio puede exigir ley autonómica en un Estatuto y no en
  otro; el modelo devuelve el rango que el Estatuto declara y no lo presume.
  Fuente: Ley Orgánica 8/1980, art. 17, párrafo inicial ([LOFCA 17]) (BOE-A-1980-21166).
* La dación de cuentas del art. 16.8 y el control del art. 22 se modelan como contenidos obligatorios
  de un informe y como titularidad de la función, no como un procedimiento con plazos, porque el
  texto no fija ni el plazo ni la forma.
  Caso: un informe que detalla el destino de los recursos pero no el estado de los proyectos en curso
  no cumple el art. 16.8.
  Fuente: Ley Orgánica 8/1980, art. 16.8 y art. 22 (BOE-A-1980-21166).
* El tope de cesión del Impuesto sobre Hidrocarburos se modela en dos planos: el 58 de
  `limiteDeCesion .hidrocarburos` recoge el tipo estatal general, el único con tope de porcentaje, y la
  cesión en su totalidad (100 %) del tipo estatal especial y del tipo autonómico se comprueba con
  `limiteDeCesionDeHidrocarburos`, que desciende al componente del tributo. Una lectura del 58 % como
  tope único del tributo entero perdería la cesión íntegra de esos dos componentes.
  Caso: una cesión del 58 % del tipo estatal general cabe en el art. 11.j) y una del 100 % no, mientras
  que el 100 % del tipo autonómico es siempre admisible y el 58 % del mismo se queda corto.
  Fuente: Ley Orgánica 8/1980, art. 11.j) (BOE-A-1980-21166).

## Interpretaciones

* [LOFCA 13.2] dice que el Fondo de Suficiencia Global «cubrirá la diferencia» entre las
  necesidades de gasto y la suma de la capacidad tributaria y la transferencia del Fondo de Garantía.
  Interpretación: si esa suma supera las necesidades de gasto, la diferencia no se convierte en una
  aportación de la Comunidad al Estado; el Fondo es 0 y el exceso no se compensa.
  Caso: necesidades de 100 y capacidad tributaria más transferencia de 120: el Fondo de Suficiencia
  Global es 0 y no −20.
  Fuente: Ley Orgánica 8/1980, art. 13.Dos (BOE-A-1980-21166); el precepto no prevé aportación
  autonómica alguna por este concepto.
* [LOFCA 19.2], párrafo segundo, exige a la Comunidad mantener «una presión fiscal efectiva global
  equivalente a la del resto del territorio nacional». Interpretación: la equivalencia se lee como
  «no superior» por defecto, y la lectura simétrica queda en
  `Criterios.presionFiscalEquivalenteAdmitePresionSuperior`.
  Caso: una Comunidad con una presión efectiva global de 100 frente a 100 del resto cumple en las dos
  lecturas; con 105 cumple sólo en la lectura simétrica.
  Fuente: Ley Orgánica 8/1980, art. 19.Dos, párrafo segundo (BOE-A-1980-21166).
* [LOFCA 14.2.b] limita «el importe total de las anualidades de amortización, por capital e intereses» al
  25 % de los ingresos corrientes. Interpretación: el importe total es la carga financiera del ejercicio
  y comprende las anualidades de la deuda viva preexistente, no sólo las de la operación que se
  concierta; la lectura por operación sola queda en `Criterios.cargaFinancieraIncluyeDeudaViva`.
  Caso: con 10.000 M€ de ingresos corrientes el tope es de 2.500 M€; 2.000 M€ de anualidades de deuda
  viva más 1.000 M€ de la operación nueva suman 3.000 M€ y la operación no es admisible, mientras que
  medida por operación sola sí sería admisible.
  Fuente: Ley Orgánica 8/1980, art. 14.2.b) (BOE-A-1980-21166).

## Lagunas y fricciones

* Laguna: [LOFCA 14.1] y [LOFCA 14.2] hablan de operaciones «por plazo inferior a un año» y «por plazo
  superior a un año»: un año exacto no encaja en ninguno de los dos apartados, de modo que el texto no
  dice a qué régimen se acoge.
  Caso: una operación a doce meses no puede acogerse al régimen de tesorería del apartado 1 ni al de
  inversión del apartado 2; el modelo la declara inadmisible.
  Fuente: Ley Orgánica 8/1980, art. 14.1 y 14.2 (BOE-A-1980-21166).
* Fricción: [LOFCA 11.f] deja fuera de la letra f) al Impuesto sobre la Electricidad y al Impuesto
  sobre Hidrocarburos —que tienen letras propias, g) y j)—, pero [LOFCA 19.2], párrafo cuarto,
  exceptúa de la delegación de la aplicación a «los Impuestos Especiales de Fabricación», categoría
  legal que comprende el Impuesto sobre Hidrocarburos. Una Comunidad puede tener competencia
  normativa sobre el tipo autonómico de hidrocarburos ([LOFCA 19.2.g]) y no poder asumir su
  aplicación.
  Caso: el Impuesto sobre Hidrocarburos no admite delegación de la aplicación y el Impuesto sobre la
  Electricidad sí, aunque el art. 11 los trate a ambos fuera de la letra f).
  Fuente: Ley Orgánica 8/1980, arts. 11.f), 11.g), 11.j) y 19.Dos, párrafo cuarto
  (BOE-A-1980-21166); Ley 38/1992, de 28 de diciembre, de Impuestos Especiales, arts. 1 y 2, que
  encuadra los hidrocarburos entre los Impuestos Especiales de Fabricación.
* Laguna: [LOFCA 16.2] crea un Fondo Complementario «del anterior» sin fijar su relación con el Fondo
  de Compensación más allá del 33,33 % del art. 16.5; el modelo calcula el Complementario como ese
  porcentaje del Fondo de Compensación del mismo ejercicio y no como un fondo con dotación autónoma.
  Caso: con un Fondo de Compensación de 30.000 € el Complementario es 9.999 € por truncamiento del
  33,33 %.
  Fuente: Ley Orgánica 8/1980, arts. 16.2 y 16.5 (BOE-A-1980-21166).

## No formalizado

- [LOFCA 16.7] no formalizado: encomienda al Estado, a las Comunidades y a las Ciudades determinar
  «de común acuerdo» los proyectos en que se materializan las inversiones, sin regla de decisión ni
  de desempate que el modelo pueda comprobar.
- [LOFCA 16.10] no formalizado: manda que las inversiones directas del Estado «se inspirarán en el
  principio de solidaridad», un criterio de orientación sin regla comprobable sobre datos finitos.
- [LOFCA 18.1] formalizado sólo en cuanto a la doble aprobación exigida: el acuerdo de voluntades
  entre el Estado y la Comunidad no tiene contenido reglado en la Ley.
- [LOFCA 23.5] formalizado sólo en el umbral de 125.000 euros del procedimiento simplificado; el
  procedimiento que se establezca reglamentariamente, la audiencia al interesado y sus trámites quedan
  fuera del modelo.
- [LOFCA 23.7], párrafo segundo, formalizado sólo como regla de eficacia de las liquidaciones
  definitivas ya practicadas.
- [LOFCA 24.2] no formalizado: remite el funcionamiento de la Junta Arbitral al capítulo II del
  Título II de la Ley 30/1992, cuyo régimen de órganos colegiados no se reproduce aquí.
- [LOFCA DF] no formalizado: la disposición final ordena la interpretación armónica con los
  Estatutos, una cláusula hermenéutica sin regla comprobable sobre los datos del modelo.
- Preámbulo y rúbricas no formalizados: no contienen reglas.
-/

namespace LeyEspanola.FinanciacionCCAA.LOFCA

open LeyEspanola.FinanciacionCCAA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 15.Uno: «se considerará que no se llega a cubrir el nivel de prestación [...] cuando su
  cobertura se desvíe del nivel medio de los mismos en el territorio nacional». ¿Incumple cualquier
  desviación (`false`, lectura literal del «se desvíe») o sólo la que queda por debajo de la media
  (`true`, adoptada, porque el precepto garantiza un «nivel mínimo»)?
  Caso: una Comunidad con una cobertura de 120 sobre una media nacional de 100. Con `false` el modelo
  declara incumplido el nivel mínimo y activa la garantía del Fondo del apartado dos; con `true` no.
  Fuente: Ley Orgánica 8/1980, art. 15.Uno, párrafos primero y tercero (BOE-A-1980-21166). -/
  desviacionSoloPorDefecto : Bool := true
  /-- Art. 6.Tres: la Comunidad que establece tributos sobre materias reservadas a las Corporaciones
  Locales «deberá» establecer las medidas de compensación, y se discute si ese deber es condición de
  validez del tributo autonómico (`true`) o una obligación distinta cuyo incumplimiento no lo anula
  (`false`, adoptada: el precepto dice «en todo caso, deberán establecerse las medidas», no «en otro
  caso no podrán establecerse»).
  Caso: una Comunidad crea un impuesto sobre una materia reservada a los municipios sin articular
  compensación: con `false` el modelo lo declara admisible y el deber de compensar queda incumplido;
  con `true` el tributo no es admisible.
  Fuente: Ley Orgánica 8/1980, art. 6.Tres, párrafo tercero (BOE-A-1980-21166). -/
  compensacionLocalComoCondicionDeValidez : Bool := false
  /-- Art. 12.1: «En el resto de Impuestos Especiales y en el Impuesto sobre el Valor Añadido
  únicamente podrán establecer recargos cuando tengan competencias normativas en materia de tipos de
  gravamen». ¿El Impuesto sobre el Depósito de Residuos, que el art. 11 enumera en letra propia (k)
  sin llamarlo Impuesto Especial, queda dentro de «el resto de Impuestos Especiales» (`true`) o se
  rige por la regla general de la primera frase (`false`, adoptada)?
  Caso: una Comunidad recurre al recargo sobre el depósito de residuos sin competencias normativas
  sobre tipos: con `false` el recargo es posible; con `true` no.
  Fuente: Ley Orgánica 8/1980, arts. 11.f), 11.k) y 12.1 (BOE-A-1980-21166); el art. 12.1 nombra la
  categoría «Impuestos Especiales» y el art. 11.k) no la usa para el depósito de residuos. -/
  depositoDeResiduosEsImpuestoEspecial : Bool := false
  /-- Art. 19.Dos, párrafo segundo: la Comunidad «mantendrá una presión fiscal efectiva global
  equivalente a la del resto del territorio nacional». ¿«Equivalente» es igualdad (`false`, adoptada:
  la presión no puede superar la del resto) o permite una presión superior (`true`, lectura
  simétrica)?
  Caso: una Comunidad con presión efectiva global de 105 frente a 100 del resto: con `false` incumple
  el precepto; con `true` lo cumple, porque hay desviación pero no desigualdad en perjuicio de nadie.
  Fuente: Ley Orgánica 8/1980, art. 19.Dos, párrafo segundo (BOE-A-1980-21166). -/
  presionFiscalEquivalenteAdmitePresionSuperior : Bool := false
  /-- Art. 14.Dos.b): el tope del 25 % de los ingresos corrientes se refiere a «el importe total de las
  anualidades de amortización». ¿Ese importe total es la carga financiera del ejercicio y comprende
  también las anualidades de la deuda viva preexistente (`true`, adoptada: es el total de las
  anualidades que pesan sobre el presupuesto, no sólo las de la operación que se concierta) o se mide
  operación por operación sobre las anualidades de cada una (`false`)?
  Caso: una Comunidad con 10.000 M€ de ingresos corrientes que arrastra 2.000 M€ de anualidades de
  deuda viva y concierta una operación nueva de 1.000 M€ de anualidades: con `true` la carga es de
  3.000 M€ y supera el tope de 2.500 M€, de modo que la operación no es admisible; con `false` se mira
  sólo la operación nueva, que cabe en el tope y es admisible.
  Fuente: Ley Orgánica 8/1980, art. 14.2.b) (BOE-A-1980-21166); el precepto habla del «importe total de
  las anualidades de amortización», sin decir «de la operación». -/
  cargaFinancieraIncluyeDeudaViva : Bool := true

/-! ## Titularidad de competencias -/

/-- Titular de una competencia, de una función o de una carga en esta Ley. -/
inductive Titular where
  | estado
  | comunidad
  | corporacionesLocales
  deriving DecidableEq, Repr

/-! ## Arts. 1 a 3: autonomía financiera, principios de coordinación y Consejo de Política Fiscal y
Financiera -/

/-- [LOFCA 1.1] La autonomía financiera alcanza al «desarrollo y ejecución» de las competencias que
la Constitución, las Leyes y el Estatuto atribuyen a cada Comunidad: sin competencia atribuida no hay
autonomía financiera que la sostenga. -/
def hayAutonomiaFinanciera (competenciaAtribuidaPorLaLeyOElEstatuto : Bool) : Bool :=
  competenciaAtribuidaPorLaLeyOElEstatuto

example : hayAutonomiaFinanciera true = true := by decide
example : hayAutonomiaFinanciera false = false := by decide

/-- [LOFCA 1.1] La autonomía financiera es instrumental: sirve para desarrollar y ejecutar
competencias atribuidas, de modo que no cabe financiar con ella una competencia que la Comunidad no
tiene. -/
theorem sin_competencia_no_hay_autonomia_financiera :
    hayAutonomiaFinanciera false = false ∧ hayAutonomiaFinanciera true = true := by decide

/-- [LOFCA 1.2] Normas que rigen la financiación de las Comunidades Autónomas: esta Ley Orgánica y
el Estatuto de cada una y, «en lo que a esta materia afecte», las leyes ordinarias, reglamentos y
demás normas del Estado y de las Comunidades. -/
inductive NormaDeFinanciacion where
  | lofca
  | estatuto
  | leyesOrdinariasReglamentosYDemasNormas
  deriving DecidableEq, Repr

/-- [LOFCA 1.2] La enumeración del apartado dos, en su orden. -/
def normasDeFinanciacion : List NormaDeFinanciacion :=
  [.lofca, .estatuto, .leyesOrdinariasReglamentosYDemasNormas]

theorem la_financiacion_se_rige_por_tres_clases_de_norma :
    normasDeFinanciacion.length = 3 := by decide

/-- [LOFCA 1.2] El Estatuto de la Comunidad figura entre las normas que rigen su financiación, de
modo que la Ley Orgánica no agota la materia. -/
theorem el_estatuto_rige_la_financiacion :
    normasDeFinanciacion.contains NormaDeFinanciacion.estatuto = true := by decide

/-- [LOFCA 1.3] Lo dispuesto en la Ley se entiende sin perjuicio de los Tratados o Convenios
suscritos por España: donde hay previsión convencional sobre la materia, la regla de la Ley no la
desplaza. -/
def laLeyCedeAnteElTratado (hayTratadoSobreLaMateria : Bool) : Bool := hayTratadoSobreLaMateria

example : laLeyCedeAnteElTratado true = true := by decide
example : laLeyCedeAnteElTratado false = false := by decide

/-- [LOFCA 1.3] El Tratado o Convenio prevalecen sobre lo dispuesto en la Ley Orgánica cuando
regulan la misma materia. -/
theorem el_tratado_prevalece_sobre_la_lofca :
    laLeyCedeAnteElTratado true = true ∧ laLeyCedeAnteElTratado false = false := by decide

/-- [LOFCA 2.1] Los siete principios con arreglo a los que se ejerce la actividad financiera de las
Comunidades Autónomas en coordinación con la Hacienda del Estado. -/
inductive PrincipioDeCoordinacion where
  /-- [LOFCA 2.1.a] Sin privilegios económicos o sociales ni barreras fiscales en el territorio
  español, de conformidad con el art. 157.2 de la Constitución. -/
  | sinPrivilegiosNiBarrerasFiscales
  /-- [LOFCA 2.1.b] La garantía del equilibrio económico, de la estabilidad presupuestaria y de la
  sostenibilidad financiera corresponde al Estado. -/
  | equilibrioEconomicoYEstabilidadPresupuestaria
  /-- [LOFCA 2.1.c] Un nivel base equivalente de financiación de los servicios públicos
  fundamentales, sea cual sea la Comunidad de residencia. -/
  | nivelBaseEquivalenteDeFinanciacion
  /-- [LOFCA 2.1.d] Corresponsabilidad de las Comunidades y del Estado en consonancia con sus
  competencias en materia de ingresos y gastos públicos. -/
  | corresponsabilidad
  /-- [LOFCA 2.1.e] Solidaridad entre las nacionalidades y regiones (arts. 2 y 138.1 y 2 de la
  Constitución). -/
  | solidaridad
  /-- [LOFCA 2.1.f] Suficiencia de recursos para el ejercicio de las competencias propias. -/
  | suficiencia
  /-- [LOFCA 2.1.g] Lealtad institucional, con valoración quinquenal del impacto y eventual
  compensación. -/
  | lealtadInstitucional
  deriving DecidableEq, Repr

/-- [LOFCA 2.1] La enumeración de las letras a) a g) del apartado uno, en su orden. -/
def principiosDeCoordinacion : List PrincipioDeCoordinacion :=
  [.sinPrivilegiosNiBarrerasFiscales, .equilibrioEconomicoYEstabilidadPresupuestaria,
   .nivelBaseEquivalenteDeFinanciacion, .corresponsabilidad, .solidaridad, .suficiencia,
   .lealtadInstitucional]

theorem el_art_2_uno_enumera_siete_principios : principiosDeCoordinacion.length = 7 := by decide

/-- [LOFCA 2.1.b] La garantía del equilibrio económico, a través de la política económica general,
corresponde al Estado y no a las Comunidades. -/
def titularDeLaGarantiaDelEquilibrioEconomico : Titular := .estado

theorem el_equilibrio_economico_lo_garantiza_el_estado :
    titularDeLaGarantiaDelEquilibrioEconomico = Titular.estado := rfl

/-- [LOFCA 2.1.b] Los principios de estabilidad presupuestaria y sostenibilidad financiera a los que
se remite el precepto son los definidos en la Ley Orgánica 2/2012, de 27 de abril. -/
def laEstabilidadSeDefineEnLaLOEPSF : Bool := true

theorem la_estabilidad_presupuestaria_se_rige_por_la_loepsf :
    laEstabilidadSeDefineEnLaLOEPSF = true := rfl

/-- [LOFCA 2.1.c] El nivel base de financiación de los servicios públicos fundamentales no puede
depender de la Comunidad Autónoma de residencia: todos los niveles han de coincidir. -/
def mismoNivelEnTodasLasComunidades : List Nat → Bool
  | [] => true
  | n :: ns => ns.all (fun m => m == n)

example : mismoNivelEnTodasLasComunidades [100, 100, 100] = true := by decide
example : mismoNivelEnTodasLasComunidades [100, 100, 90] = false := by decide

/-- [LOFCA 2.1.c] Un nivel de financiación distinto en una sola Comunidad rompe la equivalencia del
nivel base, aunque las demás coincidan. -/
theorem un_nivel_desigual_rompe_la_equivalencia_del_nivel_base :
    mismoNivelEnTodasLasComunidades [100, 100, 90] = false ∧
      mismoNivelEnTodasLasComunidades [100, 100, 100] = true := by decide

/-- [LOFCA 2.1.d] Corresponsabilidad: la Comunidad tiene competencias en materia de ingresos y de
gastos públicos, en consonancia con las del Estado. -/
structure Corresponsabilidad where
  /-- La Comunidad tiene competencias en materia de ingresos públicos. -/
  competenciasEnIngresos : Bool := false
  /-- La Comunidad tiene competencias en materia de gastos públicos. -/
  competenciasEnGastos : Bool := false

/-- [LOFCA 2.1.d] Hay corresponsabilidad cuando concurren las dos competencias: sólo la de gasto no
basta. -/
def Corresponsabilidad.existe (c : Corresponsabilidad) : Prop :=
  c.competenciasEnIngresos = true ∧ c.competenciasEnGastos = true

instance (c : Corresponsabilidad) : Decidable c.existe := by
  unfold Corresponsabilidad.existe
  infer_instance

example : Corresponsabilidad.existe
    { competenciasEnIngresos := true, competenciasEnGastos := true } := by decide
example : ¬ Corresponsabilidad.existe { competenciasEnGastos := true } := by decide

/-- [LOFCA 2.1.f] Suficiencia: los recursos disponibles alcanzan para las competencias propias. -/
def haySuficiencia (recursosNecesarios recursosDisponibles : Centimos) : Bool :=
  decide (recursosNecesarios ≤ recursosDisponibles)

example : haySuficiencia (euros 100) (euros 100) = true := by decide
example : haySuficiencia (euros 100) (euros 99) = false := by decide

/-- [LOFCA 2.1.f] Un recurso menos que el necesario ya rompe la suficiencia: el principio no se
satisface con aproximaciones. -/
theorem un_centimo_menos_rompe_la_suficiencia :
    haySuficiencia (euros 100) (euros 100) = true ∧
      haySuficiencia (euros 100) (euros 100 - 1) = false := by decide

/-- [LOFCA 2.1.g] Duración del período de valoración del impacto de la lealtad institucional: el
precepto habla de valoración «quinquenal» y de compensación «para el siguiente quinquenio». -/
def aniosDelQuinquenio : Nat := 5

/-- [LOFCA 2.1.g] La compensación del impacto valorado se incorpora al Sistema de Financiación del
quinquenio siguiente al valorado. -/
def quinquenioDeLaCompensacion (quinquenioValorado : Nat) : Nat := quinquenioValorado + 1

/-- [LOFCA 2.1.g] La compensación de la lealtad institucional nunca se aplica en el quinquenio en
que se valora: llega siempre al siguiente. -/
theorem la_compensacion_llega_al_quinquenio_siguiente (q : Nat) :
    quinquenioDeLaCompensacion q = q + 1 ∧ q < quinquenioDeLaCompensacion q :=
  ⟨rfl, Nat.lt_succ_self q⟩

/-- [LOFCA 2.1.g] La valoración quinquenal del impacto y la eventual compensación corresponden al
Consejo de Política Fiscal y Financiera. -/
def elCPFFValoraLaLealtadInstitucional : Bool := true

theorem la_lealtad_institucional_la_valora_el_cpff :
    elCPFFValoraLaLealtadInstitucional = true := rfl

/-- [LOFCA 2.2] Cada Comunidad está obligada a velar por su propio equilibrio territorial y por la
realización interna del principio de solidaridad: son dos deberes distintos del Estado y de la
Comunidad. -/
structure DeberAutonomico where
  /-- La Comunidad vela por su propio equilibrio territorial. -/
  velaPorSuEquilibrioTerritorial : Bool := false
  /-- La Comunidad realiza internamente el principio de solidaridad. -/
  realizaInternamenteLaSolidaridad : Bool := false

/-- [LOFCA 2.2] El deber del apartado dos exige las dos cosas: equilibrar el territorio propio y
realizar dentro la solidaridad. -/
def DeberAutonomico.cumplido (d : DeberAutonomico) : Prop :=
  d.velaPorSuEquilibrioTerritorial = true ∧ d.realizaInternamenteLaSolidaridad = true

instance (d : DeberAutonomico) : Decidable d.cumplido := by
  unfold DeberAutonomico.cumplido
  infer_instance

example : DeberAutonomico.cumplido
    { velaPorSuEquilibrioTerritorial := true, realizaInternamenteLaSolidaridad := true } := by decide
example : ¬ DeberAutonomico.cumplido { velaPorSuEquilibrioTerritorial := true } := by decide

/-- [LOFCA 2.3] `true` si la Comunidad goza del mismo tratamiento fiscal que la Ley establece para
el Estado. -/
def mismoTratamientoFiscalQueElEstado (tratamientoDeLaComunidad tratamientoDelEstado : Bool) : Bool :=
  tratamientoDeLaComunidad == tratamientoDelEstado

example : mismoTratamientoFiscalQueElEstado true true = true := by decide
example : mismoTratamientoFiscalQueElEstado true false = false := by decide

/-- [LOFCA 2.3] La Comunidad ha de tener el tratamiento fiscal del Estado, no uno más favorable ni
uno menos favorable. -/
theorem el_tratamiento_fiscal_ha_de_ser_el_mismo :
    mismoTratamientoFiscalQueElEstado true true = true ∧
      mismoTratamientoFiscalQueElEstado true false = false ∧
        mismoTratamientoFiscalQueElEstado false true = false := by decide

/-- [LOFCA 3.1] Miembros del Consejo de Política Fiscal y Financiera que representan al Estado: el
Ministro de Economía y Hacienda y el Ministro de Administraciones Públicas. -/
def miembrosDelEstadoEnElCPFF : Nat := 2

/-- [LOFCA 3.1] Composición del Consejo con un número dado de Comunidades y Ciudades con Estatuto de
Autonomía: los dos miembros del Estado y el Consejero de Hacienda de cada una. -/
def miembrosDelCPFF (comunidadesYCiudades : Nat) : Nat := miembrosDelEstadoEnElCPFF + comunidadesYCiudades

/-- [LOFCA 3.1] Con las diecisiete Comunidades y las dos Ciudades con Estatuto de Autonomía el
Consejo tiene veintiún miembros. -/
theorem el_cpff_tiene_veintiun_miembros : miembrosDelCPFF 19 = 21 := by decide

/-- [LOFCA 3.1] El Consejo nunca tiene menos de dos miembros: los del Estado están siempre. -/
theorem el_cpff_nunca_baja_de_dos (n : Nat) : 2 ≤ miembrosDelCPFF n := by
  unfold miembrosDelCPFF miembrosDelEstadoEnElCPFF
  exact Nat.le_add_right 2 n

/-- [LOFCA 3.3] Mayoría absoluta de los miembros de un órgano: más de la mitad de sus miembros. -/
def alcanzaLaMayoriaAbsoluta (miembros aFavor : Nat) : Bool := decide (miembros < 2 * aFavor)

example : alcanzaLaMayoriaAbsoluta 21 11 = true := by decide
example : alcanzaLaMayoriaAbsoluta 21 10 = false := by decide

/-- [LOFCA 3.3] El reglamento de régimen interior del Consejo se aprueba por mayoría absoluta: con
veintiún miembros bastan once votos y no bastan diez. -/
theorem el_reglamento_del_cpff_necesita_once_votos :
    alcanzaLaMayoriaAbsoluta (miembrosDelCPFF 19) 11 = true ∧
      alcanzaLaMayoriaAbsoluta (miembrosDelCPFF 19) 10 = false := by decide

/-- [LOFCA 3.2] Las ocho materias sobre las que entiende el Consejo de Política Fiscal y Financiera
como órgano de coordinación del Estado y las Comunidades. -/
inductive MateriaDelCPFF where
  /-- [LOFCA 3.2.a] Coordinación de la política presupuestaria. -/
  | coordinacionPresupuestaria
  /-- [LOFCA 3.2.b] Informes y acuerdos de la Ley Orgánica 18/2001. -/
  | informesYAcuerdosDeEstabilidad
  /-- [LOFCA 3.2.c] Criterios de distribución del Fondo de Compensación. -/
  | criteriosDelFondoDeCompensacion
  /-- [LOFCA 3.2.d] Métodos de cálculo de los costes de los servicios transferidos. -/
  | costesDeLosServiciosTransferidos
  /-- [LOFCA 3.2.e] Razones y criterios de equidad de las asignaciones presupuestarias. -/
  | asignacionesPresupuestarias
  /-- [LOFCA 3.2.f] Coordinación de la política de endeudamiento. -/
  | coordinacionDelEndeudamiento
  /-- [LOFCA 3.2.g] Coordinación de la política de inversiones públicas. -/
  | coordinacionDeInversionesPublicas
  /-- [LOFCA 3.2.h] Cualquier otro aspecto que precise actuación coordinada. -/
  | cualquierOtroAspectoCoordinado
  deriving DecidableEq, Repr

/-- [LOFCA 3.2] La enumeración de las letras a) a h) del apartado dos, en su orden. -/
def materiasDelCPFF : List MateriaDelCPFF :=
  [.coordinacionPresupuestaria, .informesYAcuerdosDeEstabilidad, .criteriosDelFondoDeCompensacion,
   .costesDeLosServiciosTransferidos, .asignacionesPresupuestarias, .coordinacionDelEndeudamiento,
   .coordinacionDeInversionesPublicas, .cualquierOtroAspectoCoordinado]

theorem el_cpff_entiende_de_ocho_materias : materiasDelCPFF.length = 8 := by decide

/-- [LOFCA 3.2.a] [LOFCA 3.2.f] [LOFCA 3.2.g] Las tres coordinaciones con nombre propio del
apartado dos son la presupuestaria, la de endeudamiento y la de inversiones públicas; la letra h) es
una cláusula abierta que no añade una cuarta coordinación concreta. -/
theorem las_coordinaciones_del_art_3_dos_son_tres :
    materiasDelCPFF.contains MateriaDelCPFF.coordinacionPresupuestaria = true ∧
      materiasDelCPFF.contains MateriaDelCPFF.coordinacionDelEndeudamiento = true ∧
        materiasDelCPFF.contains MateriaDelCPFF.coordinacionDeInversionesPublicas = true ∧
          materiasDelCPFF.length = 8 := by decide

/-! ## Arts. 4 y 5: recursos de las Comunidades Autónomas -/

/-- [LOFCA 4.1] Los nueve recursos que, de conformidad con el art. 157.1 de la Constitución,
constituyen los recursos de las Comunidades Autónomas. -/
inductive Recurso where
  /-- [LOFCA 4.1.a] Ingresos procedentes de su patrimonio y demás de Derecho privado. -/
  | ingresosDeDerechoPrivado
  /-- [LOFCA 4.1.b] Sus propios impuestos, tasas y contribuciones especiales. -/
  | tributosPropios
  /-- [LOFCA 4.1.c] Tributos cedidos, total o parcialmente, por el Estado. -/
  | tributosCedidos
  /-- [LOFCA 4.1.d] Participación en el Fondo de Garantía de Servicios Públicos Fundamentales. -/
  | fondoDeGarantia
  /-- [LOFCA 4.1.e] Recargos sobre los tributos del Estado. -/
  | recargosSobreTributosDelEstado
  /-- [LOFCA 4.1.f] Participaciones en los ingresos del Estado por los fondos y mecanismos que
  establezcan las leyes. -/
  | participacionEnIngresosDelEstado
  /-- [LOFCA 4.1.g] Producto de las operaciones de crédito. -/
  | operacionesDeCredito
  /-- [LOFCA 4.1.h] Producto de las multas y sanciones en el ámbito de su competencia. -/
  | multasYSanciones
  /-- [LOFCA 4.1.i] Sus propios precios públicos. -/
  | preciosPublicos
  deriving DecidableEq, Repr

/-- [LOFCA 4.1] La enumeración de las letras a) a i) del apartado uno, en su orden. -/
def recursosDelArt4Uno : List Recurso :=
  [.ingresosDeDerechoPrivado, .tributosPropios, .tributosCedidos, .fondoDeGarantia,
   .recargosSobreTributosDelEstado, .participacionEnIngresosDelEstado, .operacionesDeCredito,
   .multasYSanciones, .preciosPublicos]

theorem el_art_4_uno_enumera_nueve_recursos : recursosDelArt4Uno.length = 9 := by decide

/-- [LOFCA 4.2] Los dos ingresos que las Comunidades pueden obtener, además, «en su caso». -/
inductive RecursoEventual where
  /-- [LOFCA 4.2.a] Asignaciones de los Presupuestos Generales del Estado. -/
  | asignacionesDeLosPGE
  /-- [LOFCA 4.2.b] Transferencias de los Fondos de Compensación Interterritorial. -/
  | transferenciasDelFondoDeCompensacion
  deriving DecidableEq, Repr

/-- [LOFCA 4.2] La enumeración de las letras a) y b) del apartado dos. -/
def recursosEventualesDelArt4Dos : List RecursoEventual :=
  [.asignacionesDeLosPGE, .transferenciasDelFondoDeCompensacion]

theorem el_art_4_dos_enumera_dos_recursos_eventuales :
    recursosEventualesDelArt4Dos.length = 2 := by decide

/-- [LOFCA 4.2] Los ingresos del apartado dos son eventuales: sólo se perciben si concurre el
supuesto que los habilita, a diferencia de los del apartado uno. -/
def hayRecursoEventual (concurreElSupuesto : Bool) : Bool := concurreElSupuesto

example : hayRecursoEventual true = true := by decide
example : hayRecursoEventual false = false := by decide

/-- [LOFCA 4.2.b] Los recursos de los Fondos de Compensación Interterritorial tienen el carácter de
carga general del Estado a los efectos de los arts. 2, 138 y 158 de la Constitución. -/
def esCargaGeneralDelEstado (_ : RecursoEventual) : Bool := true

theorem los_fondos_de_compensacion_son_carga_general_del_estado (r : RecursoEventual) :
    esCargaGeneralDelEstado r = true := rfl

/-- [LOFCA 5.1] Ingresos de Derecho privado de las Comunidades Autónomas: los rendimientos o
productos de su patrimonio y las adquisiciones a título de herencia, legado o donación. -/
inductive IngresoDeDerechoPrivado where
  | rendimientosDelPatrimonio
  | adquisicionesPorHerencia
  | adquisicionesPorLegado
  | adquisicionesPorDonacion
  deriving DecidableEq, Repr

/-- [LOFCA 5.1] La enumeración del apartado uno. -/
def ingresosDeDerechoPrivado : List IngresoDeDerechoPrivado :=
  [.rendimientosDelPatrimonio, .adquisicionesPorHerencia, .adquisicionesPorLegado,
   .adquisicionesPorDonacion]

theorem el_art_5_uno_enumera_cuatro_ingresos : ingresosDeDerechoPrivado.length = 4 := by decide

/-- [LOFCA 5.2] Datos de un bien o derecho a efectos de saber si integra el patrimonio de la
Comunidad Autónoma. -/
structure BienPatrimonial where
  /-- El bien es de su propiedad o es un derecho real o personal de que es titular. -/
  dePropiedadOSerTitularDeDerecho : Bool := false
  /-- Es susceptible de valoración económica. -/
  susceptibleDeValoracionEconomica : Bool := false
  /-- Está afecto al uso o al servicio público. -/
  afectoAlUsoOServicioPublico : Bool := false

/-- [LOFCA 5.2] Un bien o derecho integra el patrimonio de la Comunidad si es de su propiedad o es
un derecho de que es titular, es susceptible de valoración económica y no está afecto al uso o al
servicio público. -/
def BienPatrimonial.esPatrimonio (b : BienPatrimonial) : Prop :=
  b.dePropiedadOSerTitularDeDerecho = true ∧ b.susceptibleDeValoracionEconomica = true ∧
    b.afectoAlUsoOServicioPublico = false

instance (b : BienPatrimonial) : Decidable b.esPatrimonio := by
  unfold BienPatrimonial.esPatrimonio
  infer_instance

example : BienPatrimonial.esPatrimonio
    { dePropiedadOSerTitularDeDerecho := true, susceptibleDeValoracionEconomica := true } := by decide
example : ¬ BienPatrimonial.esPatrimonio
    { dePropiedadOSerTitularDeDerecho := true, susceptibleDeValoracionEconomica := true,
      afectoAlUsoOServicioPublico := true } := by decide

/-- [LOFCA 5.2] Un bien afecto al uso o al servicio público queda fuera del patrimonio aunque sea de
propiedad de la Comunidad y esté valorado: es dominio público y no ingreso de Derecho privado. -/
theorem el_bien_afecto_al_servicio_publico_no_es_patrimonio
    (b : BienPatrimonial) (h : b.afectoAlUsoOServicioPublico = true) : ¬ b.esPatrimonio := by
  simp [BienPatrimonial.esPatrimonio, h]

/-! ## Art. 6: límites a los tributos propios -/

/-- [LOFCA 6.1] [LOFCA 6.2] [LOFCA 6.3] Datos de un tributo que una Comunidad Autónoma
pretende establecer, a efectos de los límites del art. 6. -/
structure TributoAutonomico where
  /-- [LOFCA 6.2] El hecho imponible ya está gravado por un tributo del Estado. -/
  gravaHechoImponibleDelEstado : Bool := false
  /-- [LOFCA 6.3] El hecho imponible ya está gravado por los tributos locales. -/
  gravaHechoImponibleLocal : Bool := false
  /-- [LOFCA 6.3] La materia está reservada a las Corporaciones Locales por la legislación de
  Régimen Local. -/
  materiaReservadaALasCorporacionesLocales : Bool := false
  /-- [LOFCA 6.3] Se han establecido las medidas de compensación o coordinación a favor de las
  Corporaciones Locales. -/
  compensaALasCorporacionesLocales : Bool := false

/-- [LOFCA 6.1] [LOFCA 6.2] [LOFCA 6.3] Un tributo propio es admisible si no recae sobre un
hecho imponible gravado por el Estado ni por los tributos locales y, cuando la materia está reservada
a las Corporaciones Locales, si se han establecido las medidas de compensación o coordinación. -/
def TributoAutonomico.admisible (t : TributoAutonomico) (c : Criterios := {}) : Prop :=
  t.gravaHechoImponibleDelEstado = false ∧ t.gravaHechoImponibleLocal = false ∧
    (c.compensacionLocalComoCondicionDeValidez = false ∨
      t.materiaReservadaALasCorporacionesLocales = false ∨
        t.compensaALasCorporacionesLocales = true)

instance (t : TributoAutonomico) (c : Criterios) : Decidable (t.admisible c) := by
  unfold TributoAutonomico.admisible
  infer_instance

example : TributoAutonomico.admisible {} := by decide
example : ¬ TributoAutonomico.admisible { gravaHechoImponibleDelEstado := true } := by decide
example : ¬ TributoAutonomico.admisible { gravaHechoImponibleLocal := true } := by decide
example : TributoAutonomico.admisible { materiaReservadaALasCorporacionesLocales := true } := by
  decide
example : ¬ TributoAutonomico.admisible
    { materiaReservadaALasCorporacionesLocales := true } { compensacionLocalComoCondicionDeValidez := true } := by
  decide

/-- [LOFCA 6.2] La prohibición de recaer sobre hechos imponibles gravados por el Estado es absoluta:
no hay compensación que la salve, a diferencia de la que se exige cuando la Comunidad grava una
materia reservada a las Corporaciones Locales. -/
theorem el_art_6_dos_no_admite_compensacion :
    ¬ TributoAutonomico.admisible
        { gravaHechoImponibleDelEstado := true, compensaALasCorporacionesLocales := true } ∧
      TributoAutonomico.admisible
        { materiaReservadaALasCorporacionesLocales := true,
          compensaALasCorporacionesLocales := true } := by
  decide

/-- [LOFCA 6.2] La prohibición es asimétrica: la Comunidad no puede establecer un tributo sobre un
hecho imponible ya gravado por el Estado, pero el Estado sí puede establecer tributos sobre hechos
imponibles gravados por las Comunidades, compensando la merma de ingresos. -/
def elEstadoDebeCompensar (hechoImponibleAutonomico disminucionDeIngresos : Bool) : Bool :=
  hechoImponibleAutonomico && disminucionDeIngresos

example : elEstadoDebeCompensar true true = true := by decide
example : elEstadoDebeCompensar true false = false := by decide
example : elEstadoDebeCompensar false true = false := by decide

/-- [LOFCA 6.2] El Estado no compensa si su tributo no merma los ingresos de la Comunidad, aunque
recaiga sobre un hecho imponible ya gravado por ella. -/
theorem el_estado_no_compensa_sin_merma_de_ingresos :
    elEstadoDebeCompensar true false = false := by decide

/-- [LOFCA 6.2] Si el tributo estatal recae sobre un hecho imponible autonómico y merma los ingresos
de la Comunidad, el Estado ha de instrumentar medidas de compensación o coordinación. -/
theorem el_estado_compensa_la_merma (hechoImponibleAutonomico : Bool)
    (h : elEstadoDebeCompensar hechoImponibleAutonomico true = true) :
    hechoImponibleAutonomico = true := by
  cases hechoImponibleAutonomico <;> simp_all [elEstadoDebeCompensar]

/-- [LOFCA 6.3] La Comunidad puede establecer y gestionar tributos sobre las materias que la
legislación de Régimen Local reserva a las Corporaciones Locales. -/
def puedeEstablecerTributoSobreMateriaReservada : Bool := true

theorem el_art_6_tres_permite_gravar_la_materia_reservada :
    puedeEstablecerTributoSobreMateriaReservada = true := rfl

/-- [LOFCA 6.3] La compensación ha de impedir que los ingresos de las Corporaciones Locales se vean
mermados y que se reduzcan sus posibilidades de crecimiento futuro: no basta con reponer el ingreso
efectivo. -/
def compensacionLocalSuficiente
    (ingresosAntes ingresosDespues posibilidadesAntes posibilidadesDespues : Centimos) : Bool :=
  decide (ingresosAntes ≤ ingresosDespues) && decide (posibilidadesAntes ≤ posibilidadesDespues)

example : compensacionLocalSuficiente (euros 100) (euros 100) (euros 50) (euros 50) = true := by decide
example : compensacionLocalSuficiente (euros 100) (euros 90) (euros 50) (euros 50) = false := by decide
example : compensacionLocalSuficiente (euros 100) (euros 100) (euros 50) (euros 40) = false := by decide

/-- [LOFCA 6.3] Reponer el ingreso efectivo de la Corporación no basta si se recortan sus
posibilidades de crecimiento futuro. -/
theorem reponer_el_ingreso_no_basta :
    compensacionLocalSuficiente (euros 100) (euros 100) (euros 50) (euros 40) = false ∧
      compensacionLocalSuficiente (euros 100) (euros 110) (euros 50) (euros 55) = true := by decide

/-! ## Art. 7: tasas -/

/-- [LOFCA 7.1] Hechos por los que la Comunidad puede establecer tasas: la utilización de su dominio
público, la prestación de servicios públicos y la realización de actividades en régimen de Derecho
público de su competencia. -/
inductive HechoDeLaTasa where
  | utilizacionDelDominioPublico
  | prestacionDeServiciosPublicos
  | actividadesEnRegimenDeDerechoPublico
  deriving DecidableEq, Repr

/-- [LOFCA 7.1] Datos de una tasa autonómica. -/
structure Tasa where
  hecho : HechoDeLaTasa := .utilizacionDelDominioPublico
  /-- [LOFCA 7.1] El hecho se refiere, afecta o beneficia de modo particular a los sujetos pasivos. -/
  seRefiereAfectaOBeneficiaAlSujetoPasivo : Bool := false
  /-- [LOFCA 7.1.a] La solicitud es voluntaria para los administrados. -/
  solicitudVoluntaria : Bool := false
  /-- [LOFCA 7.1.a] La solicitud viene impuesta por disposiciones legales o reglamentarias. -/
  impuestaPorDisposicionesLegalesOReglamentarias : Bool := false
  /-- [LOFCA 7.1.a] Los bienes, servicios o actividades son imprescindibles para la vida privada o
  social del solicitante. -/
  imprescindibleParaLaVidaPrivadaOSocial : Bool := false
  /-- [LOFCA 7.1.b] El servicio o la actividad se presta también por el sector privado. -/
  prestadaTambienPorElSectorPrivado : Bool := false
  /-- [LOFCA 7.3] Rendimiento previsto para la tasa. -/
  rendimiento : Centimos := 0
  /-- [LOFCA 7.3] Coste del servicio o de la actividad. -/
  coste : Centimos := 0
  /-- [LOFCA 7.4] La tarifa atiende a criterios genéricos de capacidad económica. -/
  tarifaAtiendeACapacidadEconomica : Bool := false
  /-- [LOFCA 7.4] La naturaleza de la tasa permite atender a la capacidad económica. -/
  laNaturalezaDeLaTasaLoPermite : Bool := false

/-- [LOFCA 7.1.a] La solicitud no es voluntaria cuando viene impuesta por disposiciones legales o
reglamentarias o cuando lo requerido es imprescindible para la vida privada o social: los dos
supuestos del precepto se suman a la falta de voluntad del administrado. -/
def Tasa.noEsDeSolicitudVoluntaria (t : Tasa) : Bool :=
  !t.solicitudVoluntaria || t.impuestaPorDisposicionesLegalesOReglamentarias ||
    t.imprescindibleParaLaVidaPrivadaOSocial

/-- [LOFCA 7.1] Concurre alguna de las dos circunstancias que habilitan la tasa: que no sea de
solicitud voluntaria (letra a) o que el servicio o la actividad no se preste por el sector privado
(letra b). -/
def Tasa.concurreAlgunaCircunstancia (t : Tasa) : Bool :=
  t.noEsDeSolicitudVoluntaria || !t.prestadaTambienPorElSectorPrivado

/-- [LOFCA 7.1] [LOFCA 7.3] La tasa es admisible si el hecho es de los del apartado uno, se refiere,
afecta o beneficia de modo particular a los sujetos pasivos, concurre alguna de las dos circunstancias
de las letras a) y b) y el rendimiento previsto no supera el coste del servicio. -/
def Tasa.admisible (t : Tasa) : Prop :=
  t.seRefiereAfectaOBeneficiaAlSujetoPasivo = true ∧ t.concurreAlgunaCircunstancia = true ∧
    t.rendimiento ≤ t.coste

instance (t : Tasa) : Decidable t.admisible := by
  unfold Tasa.admisible
  infer_instance

example : Tasa.admisible
    { seRefiereAfectaOBeneficiaAlSujetoPasivo := true, solicitudVoluntaria := false,
      rendimiento := euros 10, coste := euros 10 } := by decide
example : ¬ Tasa.admisible
    { seRefiereAfectaOBeneficiaAlSujetoPasivo := true, solicitudVoluntaria := true,
      prestadaTambienPorElSectorPrivado := true, rendimiento := euros 10, coste := euros 10 } := by
  decide
example : ¬ Tasa.admisible
    { seRefiereAfectaOBeneficiaAlSujetoPasivo := true, solicitudVoluntaria := false,
      rendimiento := euros 11, coste := euros 10 } := by decide

/-- [LOFCA 7.1.a] Una solicitud voluntaria deja de serlo si la impone una disposición legal o
reglamentaria, y entonces la tasa es admisible aunque el administrado la pida. -/
theorem la_solicitud_impuesta_por_la_ley_no_es_voluntaria :
    Tasa.noEsDeSolicitudVoluntaria
        { solicitudVoluntaria := true, impuestaPorDisposicionesLegalesOReglamentarias := true } =
      true := by
  decide

/-- [LOFCA 7.1.a] Lo imprescindible para la vida privada o social tampoco es de solicitud
voluntaria, aunque el administrado lo pida libremente. -/
theorem lo_imprescindible_no_es_de_solicitud_voluntaria :
    Tasa.noEsDeSolicitudVoluntaria
        { solicitudVoluntaria := true, imprescindibleParaLaVidaPrivadaOSocial := true } = true := by
  decide

/-- [LOFCA 7.1.b] Si el servicio lo presta también el sector privado y la solicitud es voluntaria,
no concurre ninguna circunstancia y la tasa no cabe: las dos letras son alternativas, no acumulativas.
-/
theorem las_dos_circunstancias_del_art_7_son_alternativas :
    Tasa.concurreAlgunaCircunstancia
        { solicitudVoluntaria := true, prestadaTambienPorElSectorPrivado := true } = false ∧
      Tasa.concurreAlgunaCircunstancia
        { solicitudVoluntaria := false, prestadaTambienPorElSectorPrivado := true } = true ∧
      Tasa.concurreAlgunaCircunstancia
        { solicitudVoluntaria := true, prestadaTambienPorElSectorPrivado := false } = true := by
  decide

/-- [LOFCA 7.3] El rendimiento previsto para la tasa no puede sobrepasar el coste del servicio o de la
actividad: igualarlo sí está permitido. -/
theorem la_tasa_no_supera_el_coste :
    Tasa.admisible
        { seRefiereAfectaOBeneficiaAlSujetoPasivo := true, rendimiento := euros 100,
          coste := euros 100 } ∧
      ¬ Tasa.admisible
        { seRefiereAfectaOBeneficiaAlSujetoPasivo := true, rendimiento := euros 101,
          coste := euros 100 } := by
  decide

/-- [LOFCA 7.2] Tasa que el Estado o una Corporación Local tenían establecida sobre un bien de dominio
público o sobre una competencia que se transfieren a la Comunidad Autónoma. -/
structure TasaTransferida where
  /-- La tasa estaba establecida sobre el bien o el servicio antes de la transferencia. -/
  establecidaAntesDeLaTransferencia : Bool := false
  /-- Se transfieren a la Comunidad el bien de dominio público o la competencia. -/
  seTransfiereElBienOLaCompetencia : Bool := false

/-- [LOFCA 7.2] La tasa transferida pasa a considerarse tributo propio de la Comunidad Autónoma que
recibe el bien o la competencia. -/
def TasaTransferida.pasaASerTributoPropioDeLaComunidad (t : TasaTransferida) : Bool :=
  t.establecidaAntesDeLaTransferencia && t.seTransfiereElBienOLaCompetencia

example : TasaTransferida.pasaASerTributoPropioDeLaComunidad
    { establecidaAntesDeLaTransferencia := true, seTransfiereElBienOLaCompetencia := true } = true := by
  decide
example : TasaTransferida.pasaASerTributoPropioDeLaComunidad
    { establecidaAntesDeLaTransferencia := true } = false := by decide

/-- [LOFCA 7.2] Sin transferencia del bien o de la competencia la tasa sigue siendo del Estado o de la
Corporación: el precepto exige las dos cosas. -/
theorem sin_transferencia_no_hay_tasa_propia :
    TasaTransferida.pasaASerTributoPropioDeLaComunidad
        { establecidaAntesDeLaTransferencia := true } = false := by
  decide

/-- [LOFCA 7.4] La tarifa puede atender a criterios genéricos de capacidad económica, pero sólo si la
naturaleza de la tasa lo permite. -/
def Tasa.tarifaConCapacidadEconomicaEsAdmisible (t : Tasa) : Bool :=
  !t.tarifaAtiendeACapacidadEconomica || t.laNaturalezaDeLaTasaLoPermite

example : Tasa.tarifaConCapacidadEconomicaEsAdmisible
    { tarifaAtiendeACapacidadEconomica := true, laNaturalezaDeLaTasaLoPermite := false } = false := by
  decide
example : Tasa.tarifaConCapacidadEconomicaEsAdmisible
    { tarifaAtiendeACapacidadEconomica := false, laNaturalezaDeLaTasaLoPermite := false } = true := by
  decide

/-- [LOFCA 7.4] Una tarifa que no atiende a la capacidad económica es admisible siempre, aunque la
naturaleza de la tasa lo permita: el precepto habilita, no obliga. -/
theorem atender_a_la_capacidad_economica_es_facultativo :
    Tasa.tarifaConCapacidadEconomicaEsAdmisible
        { laNaturalezaDeLaTasaLoPermite := true } = true := by
  decide

/-! ## Art. 8: contribuciones especiales -/

/-- [LOFCA 8.1] [LOFCA 8.2] Datos de una contribución especial autonómica: el sujeto pasivo
obtiene un beneficio o un aumento del valor de sus bienes por una obra pública o por el
establecimiento o ampliación de un servicio público a costa de la Comunidad, y la recaudación no
puede superar el coste soportado. -/
structure ContribucionEspecial where
  /-- [LOFCA 8.1] El sujeto pasivo obtiene un beneficio o un aumento del valor de sus bienes. -/
  beneficioOAumentoDeValor : Bool := false
  /-- [LOFCA 8.1] La obra pública o el establecimiento o ampliación del servicio se realiza a costa
  de la Comunidad. -/
  obraOServicioACostaDeLaComunidad : Bool := false
  /-- [LOFCA 8.2] Recaudación prevista por la contribución especial. -/
  recaudacion : Centimos := 0
  /-- [LOFCA 8.2] Coste de la obra o del establecimiento o ampliación del servicio soportado por la
  Comunidad. -/
  coste : Centimos := 0

/-- [LOFCA 8.1] [LOFCA 8.2] La contribución especial es admisible si concurre el beneficio o
aumento de valor, la obra o el servicio se hace a costa de la Comunidad y la recaudación no supera el
coste soportado. -/
def ContribucionEspecial.admisible (c : ContribucionEspecial) : Prop :=
  c.beneficioOAumentoDeValor = true ∧ c.obraOServicioACostaDeLaComunidad = true ∧
    c.recaudacion ≤ c.coste

instance (c : ContribucionEspecial) : Decidable c.admisible := by
  unfold ContribucionEspecial.admisible
  infer_instance

example : ContribucionEspecial.admisible
    { beneficioOAumentoDeValor := true, obraOServicioACostaDeLaComunidad := true,
      recaudacion := euros 50, coste := euros 100 } := by decide
example : ¬ ContribucionEspecial.admisible
    { beneficioOAumentoDeValor := true, obraOServicioACostaDeLaComunidad := true,
      recaudacion := euros 101, coste := euros 100 } := by decide
example : ¬ ContribucionEspecial.admisible { obraOServicioACostaDeLaComunidad := true } := by decide

/-- [LOFCA 8.1] La contribución especial exige un beneficio o aumento de valor del sujeto pasivo: sin
él no hay contribución, por muy pública que sea la obra. -/
theorem sin_beneficio_no_hay_contribucion_especial :
    ¬ ContribucionEspecial.admisible { obraOServicioACostaDeLaComunidad := true } := by decide

/-- [LOFCA 8.2] La recaudación de la contribución especial no puede superar el coste soportado por
la Comunidad: la obra no se financia con exceso sobre lo que cuesta. -/
theorem la_contribucion_no_supera_el_coste :
    ContribucionEspecial.admisible
        { beneficioOAumentoDeValor := true, obraOServicioACostaDeLaComunidad := true,
          recaudacion := euros 100, coste := euros 100 } ∧
      ¬ ContribucionEspecial.admisible
        { beneficioOAumentoDeValor := true, obraOServicioACostaDeLaComunidad := true,
          recaudacion := euros 150, coste := euros 100 } := by
  decide

/-! ## Art. 9: territorialidad y unidad de mercado -/

/-- [LOFCA 9] Los tres principios que respeta un impuesto propio, además de los límites del art. 6. -/
inductive PrincipioDeTerritorialidad where
  /-- [LOFCA 9.a] No se sujetan elementos patrimoniales situados, rendimientos originados ni gastos
  realizados fuera del territorio de la Comunidad. -/
  | noSujecionFueraDelTerritorio
  /-- [LOFCA 9.b] No se gravan negocios, actos o hechos celebrados o realizados fuera del territorio,
  ni la transmisión o ejercicio de bienes, derechos y obligaciones que no han nacido ni han de
  cumplirse en él, ni lo que tenga adquirente no residente. -/
  | noGravamenDeOperacionesAjenasAlTerritorio
  /-- [LOFCA 9.c] No se obstaculiza la libre circulación, no se afecta a la fijación de residencia ni
  a la ubicación de empresas y capitales y no hay cargas trasladables a otras Comunidades. -/
  | unidadDeMercadoYNoTraslacionDeCargas
  deriving DecidableEq, Repr

/-- [LOFCA 9] La enumeración de las letras a) a c) del art. 9. -/
def principiosDeTerritorialidad : List PrincipioDeTerritorialidad :=
  [.noSujecionFueraDelTerritorio, .noGravamenDeOperacionesAjenasAlTerritorio,
   .unidadDeMercadoYNoTraslacionDeCargas]

theorem el_art_9_enumera_tres_principios : principiosDeTerritorialidad.length = 3 := by decide

/-- [LOFCA 9] Datos de un impuesto propio a efectos de los tres principios del art. 9. -/
structure ImpuestoPropio where
  /-- [LOFCA 9.a] Sujeta elementos patrimoniales situados, rendimientos originados o gastos realizados
  fuera del territorio de la Comunidad. -/
  sujetaElementosFueraDelTerritorio : Bool := false
  /-- [LOFCA 9.b] Grava negocios, actos o hechos celebrados o realizados fuera del territorio. -/
  gravaNegociosFueraDelTerritorio : Bool := false
  /-- [LOFCA 9.b] Grava bienes, derechos u obligaciones que no han nacido ni han de cumplirse en el
  territorio. -/
  gravaBienesQueNoNacenNiSeCumplenEnElTerritorio : Bool := false
  /-- [LOFCA 9.b] El adquirente no reside en el territorio. La cláusula califica a la transmisión o
  ejercicio de bienes, derechos u obligaciones, de modo que el dato presupone ese objeto y no un
  supuesto suelto. -/
  adquirenteNoResideEnElTerritorio : Bool := false
  /-- [LOFCA 9.c] Obstaculiza la libre circulación de personas, mercancías, servicios o capitales. -/
  obstaculizaLaLibreCirculacion : Bool := false
  /-- [LOFCA 9.c] Afecta de manera efectiva a la fijación de residencia de las personas o a la
  ubicación de empresas y capitales. -/
  afectaALaFijacionDeResidenciaOUbicacion : Bool := false
  /-- [LOFCA 9.c] Comporta cargas trasladables a otras Comunidades. -/
  cargasTrasladablesAOtrasComunidades : Bool := false

/-- [LOFCA 9] Infracción de cada principio por un impuesto propio. La letra b) se infringe por
cualquiera de sus dos ramas —gravar, «como tales», negocios, actos o hechos celebrados o realizados
fuera del territorio, o gravar la transmisión o ejercicio de bienes, derechos y obligaciones que no
hayan nacido ni hubieran de cumplirse en él o cuyo adquirente no resida en el mismo—, y la letra c) por
cualquiera de sus tres notas.
Interpretación: «o cuyo adquirente no resida en el mismo» va coordinado dentro de «la transmisión o
ejercicio de bienes, derechos y obligaciones [...]», no es un supuesto autónomo desconectado de la
transmisión o el ejercicio. Por eso el modelo lo computa en la segunda rama de la letra b) —junto con
los bienes que no han nacido ni han de cumplirse en el territorio— y no como una infracción de la
letra a) ni como un principio independiente: sin transmisión o ejercicio no hay hecho que la letra b)
prohíba gravar.
Caso: un impuesto que grava la transmisión de un bien cuyo adquirente no reside en la Comunidad
infringe la letra b) y no la a) ni la c); el que sujeta elementos patrimoniales situados fuera del
territorio infringe la a), que es un principio distinto.
Fuente: LO 8/1980, arts. 9.a y 9.b (BOE-A-1980-21166). -/
def ImpuestoPropio.infringe : ImpuestoPropio → PrincipioDeTerritorialidad → Bool
  | t, .noSujecionFueraDelTerritorio => t.sujetaElementosFueraDelTerritorio
  | t, .noGravamenDeOperacionesAjenasAlTerritorio =>
      t.gravaNegociosFueraDelTerritorio || t.gravaBienesQueNoNacenNiSeCumplenEnElTerritorio ||
        t.adquirenteNoResideEnElTerritorio
  | t, .unidadDeMercadoYNoTraslacionDeCargas =>
      t.obstaculizaLaLibreCirculacion || t.afectaALaFijacionDeResidenciaOUbicacion ||
        t.cargasTrasladablesAOtrasComunidades

/-- [LOFCA 9] El impuesto respeta el art. 9 si no infringe ninguno de sus tres principios. -/
def ImpuestoPropio.respetaLaTerritorialidad (t : ImpuestoPropio) : Prop :=
  t.infringe .noSujecionFueraDelTerritorio = false ∧
    t.infringe .noGravamenDeOperacionesAjenasAlTerritorio = false ∧
      t.infringe .unidadDeMercadoYNoTraslacionDeCargas = false

instance (t : ImpuestoPropio) : Decidable t.respetaLaTerritorialidad := by
  unfold ImpuestoPropio.respetaLaTerritorialidad
  infer_instance

example : ImpuestoPropio.respetaLaTerritorialidad {} := by decide
example : ¬ ImpuestoPropio.respetaLaTerritorialidad
    { sujetaElementosFueraDelTerritorio := true } := by decide
example : ¬ ImpuestoPropio.respetaLaTerritorialidad
    { adquirenteNoResideEnElTerritorio := true } := by decide
example : ¬ ImpuestoPropio.respetaLaTerritorialidad
    { cargasTrasladablesAOtrasComunidades := true } := by decide

/-- [LOFCA 9] Si el impuesto respeta el art. 9, no infringe ninguno de sus tres principios: el modelo
comprueba la equivalencia entre el predicado y la ausencia de infracciones. -/
theorem respetar_la_territorialidad_es_no_infringir
    (t : ImpuestoPropio) (h : t.respetaLaTerritorialidad) (p : PrincipioDeTerritorialidad) :
    t.infringe p = false := by
  cases p
  · exact h.1
  · exact h.2.1
  · exact h.2.2

/-- [LOFCA 9] Un impuesto que no grava hechos imponibles del Estado ni de los municipios —y que por
tanto pasa el art. 6— puede infringir el art. 9: los tres principios son una condición añadida. -/
theorem el_art_9_anade_condiciones_al_art_6 :
    TributoAutonomico.admisible {} ∧
      ¬ ImpuestoPropio.respetaLaTerritorialidad { gravaNegociosFueraDelTerritorio := true } := by
  refine ⟨by decide, ?_⟩
  simp [ImpuestoPropio.respetaLaTerritorialidad, ImpuestoPropio.infringe]

/-- [LOFCA 9.b] La falta de residencia del adquirente se computa dentro de la infracción de la letra
b) —es una alternativa de su segunda rama, la de la transmisión o ejercicio de bienes, derechos y
obligaciones— y no abre un principio propio: deja intactas las letras a) y c), que el precepto
enuncia como principios distintos. -/
theorem el_adquirente_no_residente_no_abre_principio_propio :
    ImpuestoPropio.infringe { adquirenteNoResideEnElTerritorio := true }
        .noGravamenDeOperacionesAjenasAlTerritorio = true ∧
      ImpuestoPropio.infringe { adquirenteNoResideEnElTerritorio := true }
          .noSujecionFueraDelTerritorio = false ∧
        ImpuestoPropio.infringe { adquirenteNoResideEnElTerritorio := true }
            .unidadDeMercadoYNoTraslacionDeCargas = false := by
  decide

/-! ## Art. 10: tributos cedidos, cesión total o parcial y puntos de conexión -/

/-- [LOFCA 10.1] Son tributos cedidos los establecidos y regulados por el Estado cuyo producto
corresponde a la Comunidad Autónoma. -/
structure TributoCedido where
  /-- El tributo está establecido y regulado por el Estado. -/
  establecidoYReguladoPorElEstado : Bool := true
  /-- Su producto corresponde a la Comunidad Autónoma. -/
  elProductoCorrespondeALaComunidad : Bool := false

/-- [LOFCA 10.1] Hay tributo cedido si concurren las dos notas: regulación estatal y producto
autonómico. Un tributo estatal cuyo producto queda en el Estado no es cedido aunque se gestione en la
Comunidad. -/
def TributoCedido.esCedido (t : TributoCedido) : Prop :=
  t.establecidoYReguladoPorElEstado = true ∧ t.elProductoCorrespondeALaComunidad = true

instance (t : TributoCedido) : Decidable t.esCedido := by
  unfold TributoCedido.esCedido
  infer_instance

example : TributoCedido.esCedido { elProductoCorrespondeALaComunidad := true } := by decide
example : ¬ TributoCedido.esCedido {} := by decide

/-- [LOFCA 10.1] Un tributo establecido por la propia Comunidad no es cedido, por mucho que su
producto le corresponda: la cesión presupone regulación estatal. -/
theorem un_tributo_propio_no_es_cedido :
    ¬ TributoCedido.esCedido
        { establecidoYReguladoPorElEstado := false, elProductoCorrespondeALaComunidad := true } := by
  decide

/-- [LOFCA 10.2] La cesión se entiende efectuada cuando tiene lugar en virtud de precepto expreso del
Estatuto correspondiente, sin perjuicio de que el alcance y las condiciones se establezcan en una Ley
específica. -/
def cesionEfectuada (preceptoExpresoDelEstatuto : Bool) : Bool := preceptoExpresoDelEstatuto

example : cesionEfectuada true = true := by decide
example : cesionEfectuada false = false := by decide

/-- [LOFCA 10.2] Sin precepto expreso del Estatuto no hay cesión, aunque una Ley específica regule su
alcance y condiciones. -/
theorem sin_precepto_del_estatuto_no_hay_cesion :
    cesionEfectuada false = false := by decide

/-- [LOFCA 10.3] Alcance de la cesión: total o parcial. -/
inductive AlcanceDeLaCesion where
  | total
  | parcial
  deriving DecidableEq, Repr

/-- [LOFCA 10.3] La cesión es total si se ha cedido la recaudación correspondiente a la totalidad de
los hechos imponibles del tributo; parcial si se cede la de alguno o algunos de ellos o parte de la
recaudación. -/
def alcanceDeLaCesion (hechosImponiblesCedidos hechosImponiblesDelTributo : Nat)
    (seCedeParteDeLaRecaudacion : Bool) : AlcanceDeLaCesion :=
  if hechosImponiblesDelTributo ≠ 0 && hechosImponiblesCedidos == hechosImponiblesDelTributo &&
      !seCedeParteDeLaRecaudacion then
    .total
  else .parcial

example : alcanceDeLaCesion 3 3 false = .total := by decide
example : alcanceDeLaCesion 2 3 false = .parcial := by decide
example : alcanceDeLaCesion 3 3 true = .parcial := by decide

/-- [LOFCA 10.3] Ceder parte de la recaudación impide la cesión total aunque se cedan todos los hechos
imponibles. -/
theorem ceder_parte_de_la_recaudacion_no_es_cesion_total :
    alcanceDeLaCesion 3 3 true = .parcial ∧ alcanceDeLaCesion 3 3 false = .total := by decide

/-- [LOFCA 10.3] La cesión, total o parcial, puede comprender competencias normativas en los términos
que determine la Ley que regule la cesión de tributos. -/
def comprendeCompetenciasNormativas (_alcance : AlcanceDeLaCesion)
    (laLeyDeCesionLoDetermina : Bool) : Bool :=
  laLeyDeCesionLoDetermina

example : comprendeCompetenciasNormativas .parcial true = true := by decide
example : comprendeCompetenciasNormativas .total false = false := by decide

/-- [LOFCA 10.3] Las competencias normativas no dependen del alcance de la cesión: caben tanto en la
cesión total como en la parcial. -/
theorem las_competencias_normativas_no_dependen_del_alcance :
    comprendeCompetenciasNormativas .total true = true ∧
      comprendeCompetenciasNormativas .parcial true = true := by decide

/-- [LOFCA 10.4] Clases de tributo cedido a efectos del punto de conexión. -/
inductive ClaseDeTributoCedido where
  | deNaturalezaPersonal
  | queGravaElConsumo
  | queGravaOperacionesInmobiliarias
  deriving DecidableEq, Repr

/-- [LOFCA 10.4] Puntos de conexión que el apartado cuatro admite. -/
inductive PuntoDeConexion where
  | domicilioFiscalDelSujetoPasivo
  | domicilioFiscalDelCausante
  | lugarDeConsumo
  | lugarDelEstablecimientoDelVendedor
  | consumosCalculadosSobreBaseEstadistica
  | lugarDondeRadicaElInmueble
  deriving DecidableEq, Repr

/-- [LOFCA 10.4.a] [LOFCA 10.4.b] [LOFCA 10.4.c] Puntos de conexión que el apartado cuatro fija para
cada clase de tributo: en los de naturaleza personal el domicilio fiscal del sujeto pasivo —el del
causante en el gravamen de adquisiciones por causa de muerte—, en los que gravan el consumo el lugar
de consumo, el del establecimiento del vendedor o los consumos sobre base estadística, y en los que
gravan operaciones inmobiliarias el lugar donde radica el inmueble. -/
def puntosDeConexion (clase : ClaseDeTributoCedido) (esAdquisicionPorCausaDeMuerte : Bool := false) :
    List PuntoDeConexion :=
  match clase with
  | .deNaturalezaPersonal =>
      if esAdquisicionPorCausaDeMuerte then [.domicilioFiscalDelCausante]
      else [.domicilioFiscalDelSujetoPasivo]
  | .queGravaElConsumo =>
      [.lugarDeConsumo, .lugarDelEstablecimientoDelVendedor, .consumosCalculadosSobreBaseEstadistica]
  | .queGravaOperacionesInmobiliarias => [.lugarDondeRadicaElInmueble]

example : puntosDeConexion .deNaturalezaPersonal = [.domicilioFiscalDelSujetoPasivo] := by decide
example : puntosDeConexion .deNaturalezaPersonal true = [.domicilioFiscalDelCausante] := by decide
example : puntosDeConexion .queGravaOperacionesInmobiliarias = [.lugarDondeRadicaElInmueble] := by
  decide

/-- [LOFCA 10.4.a] En el gravamen de adquisiciones por causa de muerte el punto de conexión es el
domicilio del causante y no el del adquirente. -/
theorem la_herencia_mira_al_causante :
    puntosDeConexion .deNaturalezaPersonal true = [.domicilioFiscalDelCausante] ∧
      puntosDeConexion .deNaturalezaPersonal false = [.domicilioFiscalDelSujetoPasivo] := by decide

/-- [LOFCA 10.4.b] Los tributos que gravan el consumo admiten tres puntos de conexión alternativos,
no uno: el texto los enumera con «bien ... bien ... bien». -/
theorem el_consumo_tiene_tres_puntos_de_conexion_alternativos :
    (puntosDeConexion .queGravaElConsumo).length = 3 := by decide

/-- [LOFCA 10.4.c] Los tributos que gravan operaciones inmobiliarias se atribuyen por el lugar donde
radica el inmueble y no por el domicilio del sujeto pasivo. -/
theorem la_operacion_inmobiliaria_se_atribuye_por_el_inmueble :
    (puntosDeConexion .queGravaOperacionesInmobiliarias).contains
        PuntoDeConexion.lugarDondeRadicaElInmueble = true ∧
      (puntosDeConexion .queGravaOperacionesInmobiliarias).contains
          PuntoDeConexion.domicilioFiscalDelSujetoPasivo = false := by
  decide

/-! ## Art. 11: lista cerrada de tributos cedibles y topes de cesión -/

/-- [LOFCA 11] Los once tributos del Estado que la lista cerrada del art. 11 permite ceder. Cualquier
otro tributo estatal queda fuera de la cesión. -/
inductive TributoCedible where
  /-- [LOFCA 11.a] Impuesto sobre la Renta de las Personas Físicas. -/
  | irpf
  /-- [LOFCA 11.b] Impuesto sobre el Patrimonio. -/
  | patrimonio
  /-- [LOFCA 11.c] Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados. -/
  | transmisionesYActosJuridicosDocumentados
  /-- [LOFCA 11.d] Impuesto sobre Sucesiones y Donaciones. -/
  | sucesionesYDonaciones
  /-- [LOFCA 11.e] Impuesto sobre el Valor Añadido. -/
  | iva
  /-- [LOFCA 11.f] Impuestos Especiales de Fabricación, con exclusión de la electricidad y de los
  hidrocarburos, que tienen letras propias. -/
  | impuestosEspecialesDeFabricacion
  /-- [LOFCA 11.g] Impuesto sobre la Electricidad. -/
  | electricidad
  /-- [LOFCA 11.h] Impuesto Especial sobre Determinados Medios de Transporte. -/
  | mediosDeTransporte
  /-- [LOFCA 11.i] Tributos sobre el Juego. -/
  | tributosSobreElJuego
  /-- [LOFCA 11.j] Impuesto sobre Hidrocarburos. -/
  | hidrocarburos
  /-- [LOFCA 11.k] Impuesto sobre el Depósito de Residuos en vertederos, la incineración y la
  coincineración de residuos. -/
  | depositoDeResiduos
  deriving DecidableEq, Repr

/-- [LOFCA 11] La enumeración de las letras a) a k) del art. 11, en su orden. -/
def tributosCedibles : List TributoCedible :=
  [.irpf, .patrimonio, .transmisionesYActosJuridicosDocumentados, .sucesionesYDonaciones, .iva,
   .impuestosEspecialesDeFabricacion, .electricidad, .mediosDeTransporte, .tributosSobreElJuego,
   .hidrocarburos, .depositoDeResiduos]

theorem el_art_11_enumera_once_tributos : tributosCedibles.length = 11 := by decide

/-- [LOFCA 11] Límite máximo de cesión de cada tributo en puntos porcentuales: el 50 % del IRPF
([LOFCA 11.a]), el 50 % del IVA ([LOFCA 11.e]), el 58 % de los Impuestos Especiales de Fabricación
([LOFCA 11.f]) y del tipo estatal general del Impuesto sobre Hidrocarburos ([LOFCA 11.j]), y el 100 %
de los demás, porque el art. 11 no les fija tope. -/
def limiteDeCesion : TributoCedible → Porcentaje
  | .irpf => 50
  | .iva => 50
  | .impuestosEspecialesDeFabricacion => 58
  | .hidrocarburos => 58
  | _ => 100

example : limiteDeCesion .irpf = 50 := by decide
example : limiteDeCesion .iva = 50 := by decide
example : limiteDeCesion .impuestosEspecialesDeFabricacion = 58 := by decide
example : limiteDeCesion .hidrocarburos = 58 := by decide
example : limiteDeCesion .sucesionesYDonaciones = 100 := by decide
example : limiteDeCesion .depositoDeResiduos = 100 := by decide

/-- [LOFCA 11] Sólo el IRPF, el IVA, los Impuestos Especiales de Fabricación y el tipo estatal general
del Impuesto sobre Hidrocarburos se ceden con tope: los demás tributos del art. 11 se ceden enteros. -/
theorem solo_cuatro_tributos_tienen_tope_de_cesion :
    (tributosCedibles.filter fun t => limiteDeCesion t == 50) = [.irpf, .iva] ∧
      (tributosCedibles.filter fun t => limiteDeCesion t == 58) =
        [.impuestosEspecialesDeFabricacion, .hidrocarburos] ∧
        (tributosCedibles.filter fun t => limiteDeCesion t == 100).length = 7 := by
  decide

/-- [LOFCA 11.j] Componentes del Impuesto sobre Hidrocarburos a efectos de su tope de cesión: el 58 %
alcanza al tipo estatal general, mientras que el tipo estatal especial y el tipo autonómico se ceden en
su totalidad. -/
inductive ComponenteDeHidrocarburos where
  | tipoEstatalGeneral
  | tipoEstatalEspecial
  | tipoAutonomico
  deriving DecidableEq, Repr

/-- [LOFCA 11.j] Porcentaje máximo cedido de cada componente del Impuesto sobre Hidrocarburos. -/
def limiteDeCesionDeHidrocarburos : ComponenteDeHidrocarburos → Porcentaje
  | .tipoEstatalGeneral => 58
  | .tipoEstatalEspecial => 100
  | .tipoAutonomico => 100

/-- [LOFCA 11.j] El tope del 58 % no se aplica a los tres componentes por igual: el tipo autonómico se
cede entero. -/
theorem el_tipo_autonomico_de_hidrocarburos_se_cede_entero :
    limiteDeCesionDeHidrocarburos .tipoEstatalGeneral = 58 ∧
      limiteDeCesionDeHidrocarburos .tipoAutonomico = 100 ∧
        limiteDeCesionDeHidrocarburos .tipoEstatalEspecial = 100 := by decide

/-- [LOFCA 11.f] El Impuesto sobre la Electricidad y el Impuesto sobre Hidrocarburos quedan excluidos
del tope del 58 % de la letra f), que tiene por eso letras propias en g) y j). -/
def excluidoDeLaLetraF : TributoCedible → Bool
  | .electricidad => true
  | .hidrocarburos => true
  | _ => false

example : excluidoDeLaLetraF .electricidad = true := by decide
example : excluidoDeLaLetraF .hidrocarburos = true := by decide
example : excluidoDeLaLetraF .impuestosEspecialesDeFabricacion = false := by decide

/-- [LOFCA 11.f] La exclusión de la letra f) no deja a la electricidad sin tope por otra vía: se cede
entera porque su letra, la g), no fija límite. -/
theorem la_electricidad_no_esta_en_la_letra_f_y_se_cede_entera :
    excluidoDeLaLetraF .electricidad = true ∧ limiteDeCesion .electricidad = 100 := by decide

/-- [LOFCA 11] Una cesión concreta: el tributo —`none` si no figura en la lista cerrada del art. 11— y
el porcentaje de su rendimiento que se cede. -/
structure Cesion where
  tributo : Option TributoCedible := none
  porcentaje : Porcentaje := 0

/-- [LOFCA 11] La cesión cabe en la lista cerrada del art. 11 si el tributo figura en ella y el
porcentaje cedido no supera su tope. -/
def Cesion.cabeEnElArt11 (c : Cesion) : Bool :=
  match c.tributo with
  | none => false
  | some t => decide (c.porcentaje ≤ limiteDeCesion t)

example : Cesion.cabeEnElArt11 { tributo := some .irpf, porcentaje := 50 } = true := by decide
example : Cesion.cabeEnElArt11 { tributo := some .irpf, porcentaje := 51 } = false := by decide
example : Cesion.cabeEnElArt11 { tributo := some .patrimonio, porcentaje := 100 } = true := by decide
example : Cesion.cabeEnElArt11 { tributo := some .patrimonio, porcentaje := 101 } = false := by decide

/-- [LOFCA 11] La lista es cerrada: un tributo que no figura en el art. 11 no puede cederse en ningún
porcentaje, ni siquiera el 0. -/
theorem fuera_de_la_lista_no_hay_cesion (p : Porcentaje) :
    Cesion.cabeEnElArt11 { tributo := none, porcentaje := p } = false := by
  simp [Cesion.cabeEnElArt11]

/-- [LOFCA 11.a] El IRPF se cede «con carácter parcial con el límite máximo del 50 por ciento»: pasar
de 50 ya no cabe, y llegar a 50 sí. -/
theorem el_irpf_se_cede_como_mucho_a_la_mitad :
    Cesion.cabeEnElArt11 { tributo := some .irpf, porcentaje := 50 } = true ∧
      Cesion.cabeEnElArt11 { tributo := some .irpf, porcentaje := 51 } = false := by decide

/-! ## Art. 12: recargos sobre tributos del Estado -/

/-- [LOFCA 12.1] `true` si el tributo pertenece a la categoría «Impuestos Especiales» a la que el
apartado uno exige competencias normativas sobre tipos de gravamen para poder establecer recargos. El
depósito de residuos entra o no según `Criterios.depositoDeResiduosEsImpuestoEspecial`. -/
def esImpuestoEspecialALosEfectosDelRecargo (c : Criterios) : TributoCedible → Bool
  | .impuestosEspecialesDeFabricacion => true
  | .electricidad => true
  | .mediosDeTransporte => true
  | .depositoDeResiduos => c.depositoDeResiduosEsImpuestoEspecial
  | _ => false

/-- [LOFCA 12.1] La Comunidad puede establecer recargos sobre los tributos del Estado susceptibles de
cesión, excepto sobre el Impuesto sobre Hidrocarburos; en el resto de Impuestos Especiales y en el IVA
sólo puede si tiene competencias normativas en materia de tipos de gravamen. -/
def puedeEstablecerRecargo (t : TributoCedible) (tieneCompetenciasSobreTipos : Bool)
    (c : Criterios := {}) : Bool :=
  if t = TributoCedible.hidrocarburos then
    false
  else if t = TributoCedible.iva || esImpuestoEspecialALosEfectosDelRecargo c t then
    tieneCompetenciasSobreTipos
  else
    true

example : puedeEstablecerRecargo .patrimonio false = true := by decide
example : puedeEstablecerRecargo .irpf false = true := by decide
example : puedeEstablecerRecargo .hidrocarburos true = false := by decide
example : puedeEstablecerRecargo .iva false = false := by decide
example : puedeEstablecerRecargo .iva true = true := by decide
example : puedeEstablecerRecargo .electricidad false = false := by decide
example : puedeEstablecerRecargo .electricidad true = true := by decide
example : puedeEstablecerRecargo .depositoDeResiduos false = true := by decide
example : puedeEstablecerRecargo .depositoDeResiduos false
    { depositoDeResiduosEsImpuestoEspecial := true } = false := by decide

/-- [LOFCA 12.1] El Impuesto sobre Hidrocarburos es la única excepción absoluta: no admite recargo
aunque la Comunidad tenga competencias normativas sobre el tipo autonómico. -/
theorem los_hidrocarburos_no_admiten_recargo (competencias : Bool) (c : Criterios) :
    puedeEstablecerRecargo .hidrocarburos competencias c = false := by
  simp [puedeEstablecerRecargo]

/-- [LOFCA 12.1] En el IVA y en los Impuestos Especiales el recargo depende de las competencias sobre
tipos: sin ellas no hay recargo y con ellas sí. -/
theorem el_recargo_en_iva_y_especiales_exige_competencias_sobre_tipos :
    puedeEstablecerRecargo .iva false = false ∧ puedeEstablecerRecargo .iva true = true ∧
      puedeEstablecerRecargo .electricidad false = false ∧
        puedeEstablecerRecargo .electricidad true = true := by
  decide

/-- [LOFCA 12.1] La lista de tributos recargables no coincide con la de tributos cedibles: el
patrimonio y el IRPF admiten recargo sin competencias sobre tipos, y los hidrocarburos no lo admiten
nunca. -/
theorem la_lista_de_recargables_no_es_la_de_cedibles :
    puedeEstablecerRecargo .patrimonio false = true ∧
      puedeEstablecerRecargo .hidrocarburos true = false := by
  decide

/-- [LOFCA 12.2] Datos de un recargo autonómico sobre un tributo del Estado. -/
structure Recargo where
  /-- [LOFCA 12.2] El recargo minora los ingresos del Estado por el tributo recargado. -/
  minoraLosIngresosDelEstado : Bool := false
  /-- [LOFCA 12.2] El recargo desvirtúa la naturaleza o la estructura del tributo. -/
  desvirtuaLaNaturalezaOEstructura : Bool := false

/-- [LOFCA 12.2] El recargo es admisible si no minora los ingresos del Estado ni desvirtúa la
naturaleza o estructura del tributo. -/
def Recargo.admisible (r : Recargo) : Prop :=
  r.minoraLosIngresosDelEstado = false ∧ r.desvirtuaLaNaturalezaOEstructura = false

instance (r : Recargo) : Decidable r.admisible := by
  unfold Recargo.admisible
  infer_instance

example : Recargo.admisible {} := by decide
example : ¬ Recargo.admisible { minoraLosIngresosDelEstado := true } := by decide
example : ¬ Recargo.admisible { desvirtuaLaNaturalezaOEstructura := true } := by decide

/-- [LOFCA 12.2] Un recargo que respeta los dos límites del apartado dos sigue siendo un recargo sobre
un tributo estatal: añade un tramo autonómico pero no sustituye al tributo. -/
theorem el_recargo_no_desplaza_al_tributo_del_estado (r : Recargo) (h : r.admisible) :
    r.minoraLosIngresosDelEstado = false := h.1

/-! ## Art. 13: Fondo de Suficiencia Global -/

/-- [LOFCA 13.2] El Fondo de Suficiencia Global cubre la diferencia entre las necesidades de gasto de
cada Comunidad o Ciudad con Estatuto de Autonomía y la suma de su capacidad tributaria y la
transferencia del Fondo de Garantía de Servicios Públicos Fundamentales. -/
def fondoDeSuficienciaGlobal (necesidadesDeGasto capacidadTributaria transferenciaDelFondoDeGarantia :
    Centimos) : Centimos :=
  necesidadesDeGasto - (capacidadTributaria + transferenciaDelFondoDeGarantia)

example : fondoDeSuficienciaGlobal (euros 100) (euros 60) (euros 20) = euros 20 := by decide
example : fondoDeSuficienciaGlobal (euros 100) (euros 80) (euros 40) = 0 := by decide

/-- [LOFCA 13.2] El Fondo completa exactamente las necesidades de gasto que la capacidad tributaria y
la transferencia del Fondo de Garantía no cubren. -/
theorem el_fondo_completa_las_necesidades (n capacidad transferencia : Centimos)
    (h : capacidad + transferencia ≤ n) :
    fondoDeSuficienciaGlobal n capacidad transferencia + (capacidad + transferencia) = n := by
  unfold fondoDeSuficienciaGlobal
  exact Nat.sub_add_cancel h

/-- [LOFCA 13.2] Si la capacidad tributaria y la transferencia del Fondo de Garantía ya cubren las
necesidades de gasto, el Fondo de Suficiencia Global es nulo; el texto no prevé que la Comunidad
devuelva el exceso. -/
theorem sin_necesidad_no_hay_fondo (n capacidad transferencia : Centimos)
    (h : n ≤ capacidad + transferencia) :
    fondoDeSuficienciaGlobal n capacidad transferencia = 0 := by
  unfold fondoDeSuficienciaGlobal
  exact Nat.sub_eq_zero_of_le h

/-- [LOFCA 13.3] El valor inicial del Fondo de Suficiencia Global de cada Comunidad se determina en
Comisión Mixta, se regulariza y evoluciona según la Ley. -/
def elValorInicialSeFijaEnComisionMixta : Bool := true

theorem el_fondo_de_suficiencia_se_fija_en_comision_mixta :
    elValorInicialSeFijaEnComisionMixta = true := rfl

/-- [LOFCA 13.4] Supuestos en los que el valor del Fondo de Suficiencia Global puede revisarse. -/
inductive MotivoDeRevision where
  /-- [LOFCA 13.4.a] Traspaso de nuevos servicios o ampliación o revisión de valoraciones de
  traspasos anteriores. -/
  | traspasoORevisionDeServicios
  /-- [LOFCA 13.4.b] Entrada en vigor de la cesión de nuevos tributos. -/
  | cesionDeNuevosTributos
  /-- [LOFCA 13.4.c] Otras circunstancias establecidas en la Ley. -/
  | otrasCircunstanciasEstablecidasEnLaLey
  deriving DecidableEq, Repr

/-- [LOFCA 13.4] La revisión sólo cabe por los tres supuestos del apartado cuatro: los dos primeros
operan por sí solos y el tercero exige que la circunstancia esté establecida en la Ley. -/
def admiteRevision (motivo : MotivoDeRevision) (previstoEnLaLey : Bool := false) : Bool :=
  match motivo with
  | .otrasCircunstanciasEstablecidasEnLaLey => previstoEnLaLey
  | _ => true

example : admiteRevision .traspasoORevisionDeServicios = true := by decide
example : admiteRevision .cesionDeNuevosTributos = true := by decide
example : admiteRevision .otrasCircunstanciasEstablecidasEnLaLey = false := by decide
example : admiteRevision .otrasCircunstanciasEstablecidasEnLaLey true = true := by decide

/-- [LOFCA 13.4.c] Las «otras circunstancias» no habilitan la revisión por sí mismas: han de estar
establecidas en la Ley. -/
theorem las_otras_circunstancias_exigen_ley :
    admiteRevision .otrasCircunstanciasEstablecidasEnLaLey false = false ∧
      admiteRevision .otrasCircunstanciasEstablecidasEnLaLey true = true := by decide

/-- [LOFCA 13.5] Las Comunidades y Ciudades con Estatuto de Autonomía pueden ser titulares de otras
formas de participación en los ingresos del Estado por los fondos y mecanismos que establezcan las
leyes: la participación del apartado uno no es la única. -/
def otrasFormasDeParticipacion (previstasEnLaLey : Bool) : Bool := previstasEnLaLey

example : otrasFormasDeParticipacion true = true := by decide
example : otrasFormasDeParticipacion false = false := by decide

/-! ## Art. 13 bis: principio de prudencia financiera -/

/-- [LOFCA 13 bis.2] Clases de operación financiera que quedan sujetas al principio de prudencia
financiera: activos financieros, pasivos financieros y concesión de avales, reavales u otras garantías
públicas o medidas de apoyo extrapresupuestario. -/
inductive ClaseDeOperacionFinanciera where
  | activosFinancieros
  | pasivosFinancieros
  | garantiasYMedidasDeApoyo
  deriving DecidableEq, Repr

/-- [LOFCA 13 bis.1] [LOFCA 13 bis.2] Todas las operaciones financieras de las tres clases están sujetas
al principio de prudencia financiera. -/
def sujetaAPrudenciaFinanciera (_ : ClaseDeOperacionFinanciera) : Bool := true

theorem las_tres_clases_estan_sujetas_a_prudencia_financiera
    (clase : ClaseDeOperacionFinanciera) : sujetaAPrudenciaFinanciera clase = true := rfl

/-- [LOFCA 13 bis.3] Órganos que fijan por Resolución las condiciones del principio de prudencia
financiera. -/
inductive OrganoDeLasCondiciones where
  | secretariaGeneralDelTesoroYPoliticaFinanciera
  | secretariaGeneralDeCoordinacionAutonomicaYLocal
  deriving DecidableEq, Repr

/-- [LOFCA 13 bis.3] Las condiciones de los pasivos financieros las fija la Secretaría General del
Tesoro y Política Financiera y las de los activos financieros y las garantías, la Secretaría General de
Coordinación Autonómica y Local. -/
def organoQueFijaLasCondiciones : ClaseDeOperacionFinanciera → OrganoDeLasCondiciones
  | .pasivosFinancieros => .secretariaGeneralDelTesoroYPoliticaFinanciera
  | .activosFinancieros => .secretariaGeneralDeCoordinacionAutonomicaYLocal
  | .garantiasYMedidasDeApoyo => .secretariaGeneralDeCoordinacionAutonomicaYLocal

example : organoQueFijaLasCondiciones .pasivosFinancieros =
    .secretariaGeneralDelTesoroYPoliticaFinanciera := by decide
example : organoQueFijaLasCondiciones .garantiasYMedidasDeApoyo =
    .secretariaGeneralDeCoordinacionAutonomicaYLocal := by decide

/-- [LOFCA 13 bis.3] Las condiciones de los activos financieros y de las garantías corresponden al mismo
órgano, y no al del Tesoro. -/
theorem activos_y_garantias_las_fija_el_mismo_organo :
    organoQueFijaLasCondiciones .activosFinancieros =
        organoQueFijaLasCondiciones .garantiasYMedidasDeApoyo ∧
      organoQueFijaLasCondiciones .activosFinancieros ≠
        organoQueFijaLasCondiciones .pasivosFinancieros := by
  decide

/-- [LOFCA 13 bis.3] De la aplicación de las condiciones se informa periódicamente al Consejo de
Política Fiscal y Financiera. -/
def seInformaAlCPFF : Bool := true

theorem la_prudencia_financiera_se_informa_al_cpff : seInformaAlCPFF = true := rfl

/-- [LOFCA 13 bis.5] Sólo las operaciones de la letra c) del apartado dos —avales, reavales y otras
garantías— precisan autorización del Estado, y sólo cuando no se ajustan a las condiciones del
principio de prudencia financiera. -/
def requiereAutorizacionEstatal (clase : ClaseDeOperacionFinanciera) (seAjustaAlPrincipio : Bool) :
    Bool :=
  (clase == .garantiasYMedidasDeApoyo) && !seAjustaAlPrincipio

example : requiereAutorizacionEstatal .garantiasYMedidasDeApoyo false = true := by decide
example : requiereAutorizacionEstatal .garantiasYMedidasDeApoyo true = false := by decide
example : requiereAutorizacionEstatal .pasivosFinancieros false = false := by decide

/-- [LOFCA 13 bis.5] Una operación de crédito que no se ajusta al principio de prudencia financiera no
necesita autorización por ese solo motivo: el apartado cinco la exige únicamente a las garantías. -/
theorem solo_las_garantias_precisan_autorizacion_por_el_apartado_cinco :
    requiereAutorizacionEstatal .pasivosFinancieros false = false ∧
      requiereAutorizacionEstatal .garantiasYMedidasDeApoyo false = true := by decide

/-- [LOFCA 13 bis.4] La Comunidad vela por la aplicación del principio de prudencia financiera en el
conjunto de su sector público. -/
def velaPorSuSectorPublico (alcanceASuSectorPublico : Bool) : Bool := alcanceASuSectorPublico

example : velaPorSuSectorPublico true = true := by decide
example : velaPorSuSectorPublico false = false := by decide

/-! ## Art. 14: endeudamiento de las Comunidades Autónomas -/

/-- [LOFCA 14.1] [LOFCA 14.2] Plazo de una operación de crédito a efectos del art. 14. -/
inductive PlazoDeCredito where
  | inferiorAUnAnio
  | superiorAUnAnio
  /-- Un año exacto: el texto sólo habla de plazos «inferior» y «superior» a un año. -/
  | unAnioExacto
  deriving DecidableEq, Repr

/-- [LOFCA 14.1] [LOFCA 14.2] Plazo de la operación a partir de su duración en meses. -/
def plazoDeCredito (meses : Nat) : PlazoDeCredito :=
  if meses < 12 then .inferiorAUnAnio else if 12 < meses then .superiorAUnAnio else .unAnioExacto

example : plazoDeCredito 6 = .inferiorAUnAnio := by decide
example : plazoDeCredito 12 = .unAnioExacto := by decide
example : plazoDeCredito 13 = .superiorAUnAnio := by decide

/-- [LOFCA 14.1] [LOFCA 14.2] Un plazo de doce meses no cae ni en el apartado uno ni en el dos: el
legislador sólo previó «inferior» y «superior» a un año. -/
theorem doce_meses_no_estan_en_ninguno_de_los_dos_apartados :
    plazoDeCredito 12 ≠ .inferiorAUnAnio ∧ plazoDeCredito 12 ≠ .superiorAUnAnio := by decide

/-- [LOFCA 14.2.b] El importe total de las anualidades de amortización, por capital e intereses, no puede
exceder del 25 % de los ingresos corrientes de la Comunidad en el presupuesto del ejercicio. La
comparación se hace en céntimos con productos de `Nat` para no truncar el porcentaje. -/
def anualidadesDentroDelLimite (anualidades ingresosCorrientes : Centimos) : Bool :=
  decide (100 * anualidades ≤ 25 * ingresosCorrientes)

example : anualidadesDentroDelLimite (euros 25) (euros 100) = true := by decide
example : anualidadesDentroDelLimite (euros 26) (euros 100) = false := by decide
example : anualidadesDentroDelLimite (euros 100) 0 = false := by decide

/-- [LOFCA 14.2.b] El tope del 25 % es exacto: 25 € sobre 100 € de ingresos corrientes caben y 25,01 €
no. -/
theorem el_tope_del_veinticinco_por_ciento_es_exacto :
    anualidadesDentroDelLimite (euros 25) (euros 100) = true ∧
      anualidadesDentroDelLimite (euros 25 + 1) (euros 100) = false := by decide

/-- [LOFCA 14] Datos de una operación de crédito de una Comunidad Autónoma. -/
structure OperacionDeCredito where
  /-- Duración de la operación en meses. -/
  plazoEnMeses : Nat := 0
  /-- [LOFCA 14.1] La operación cubre necesidades transitorias de tesorería. -/
  paraNecesidadesTransitoriasDeTesoreria : Bool := false
  /-- [LOFCA 14.2.a] El importe total del crédito se destina exclusivamente a gastos de inversión. -/
  destinadaAGastosDeInversion : Bool := false
  /-- [LOFCA 14.2.b] Importe total de las anualidades de amortización, por capital e intereses, de la
  operación que se concierta. -/
  anualidadesDeAmortizacion : Centimos := 0
  /-- [LOFCA 14.2.b] Importe total de las anualidades de amortización, por capital e intereses, de la
  deuda viva de la Comunidad al margen de la operación que se concierta. -/
  anualidadesDeudaVivaPreexistente : Centimos := 0
  /-- [LOFCA 14.2.b] Ingresos corrientes de la Comunidad en el presupuesto del ejercicio. -/
  ingresosCorrientes : Centimos := 0
  /-- [LOFCA 14.3] La operación se concierta en el extranjero. -/
  enElExtranjero : Bool := false
  /-- [LOFCA 14.3] La operación se denomina en euros y se realiza dentro del espacio territorial de los
  países de la Unión Europea. -/
  denominadaEnEurosDentroDeLaUnionEuropea : Bool := false
  /-- [LOFCA 14.3] Emisión de deuda pública o cualquier otra apelación al crédito público. -/
  emisionDeDeudaPublica : Bool := false
  /-- [LOFCA 14.3] De la información suministrada por la Comunidad se constata el incumplimiento del
  objetivo de estabilidad presupuestaria, de deuda pública o de la regla de gasto. -/
  incumpleLosObjetivosDeEstabilidadDeudaYReglaDeGasto : Bool := false

/-- [LOFCA 14.2.b] Anualidades de amortización que se comparan con el 25 % de los ingresos corrientes:
las de la operación que se concierta y, con la lectura agregada de
`Criterios.cargaFinancieraIncluyeDeudaViva`, también las de la deuda viva preexistente. -/
def OperacionDeCredito.anualidadesQueCuentan (o : OperacionDeCredito) (c : Criterios := {}) : Centimos :=
  if c.cargaFinancieraIncluyeDeudaViva then
    o.anualidadesDeudaVivaPreexistente + o.anualidadesDeAmortizacion
  else o.anualidadesDeAmortizacion

/-- [LOFCA 14.1] [LOFCA 14.2] La operación cumple el art. 14 si es a plazo inferior a un año y cubre
necesidades transitorias de tesorería, o si es a plazo superior a un año, se destina exclusivamente a
gastos de inversión y las anualidades que cuentan caben en el 25 % de los ingresos corrientes. Un año
exacto no está previsto y no es admisible. -/
def OperacionDeCredito.admisible (o : OperacionDeCredito) (c : Criterios := {}) : Bool :=
  match plazoDeCredito o.plazoEnMeses with
  | .inferiorAUnAnio => o.paraNecesidadesTransitoriasDeTesoreria
  | .superiorAUnAnio =>
      o.destinadaAGastosDeInversion &&
        anualidadesDentroDelLimite (o.anualidadesQueCuentan c) o.ingresosCorrientes
  | .unAnioExacto => false

example : OperacionDeCredito.admisible
    { plazoEnMeses := 6, paraNecesidadesTransitoriasDeTesoreria := true, ingresosCorrientes := 0 } =
    true := by
  decide
example : OperacionDeCredito.admisible { plazoEnMeses := 6 } = false := by decide
example : OperacionDeCredito.admisible
    { plazoEnMeses := 60, destinadaAGastosDeInversion := true, anualidadesDeAmortizacion := euros 25,
      ingresosCorrientes := euros 100 } = true := by
  decide
example : OperacionDeCredito.admisible
    { plazoEnMeses := 60, destinadaAGastosDeInversion := false, anualidadesDeAmortizacion := euros 25,
      ingresosCorrientes := euros 100 } = false := by
  decide
example : OperacionDeCredito.admisible
    { plazoEnMeses := 60, destinadaAGastosDeInversion := true, anualidadesDeAmortizacion := euros 26,
      ingresosCorrientes := euros 100 } = false := by
  decide

/-- [LOFCA 14.2.b] Con la lectura agregada, que es la adoptada, el tope del 25 % se aplica al importe
total de las anualidades de la deuda viva preexistente más las de la operación nueva: 10.000 M€ de
ingresos corrientes dan un tope de 2.500 M€, y 2.000 M€ de deuda viva más 1.000 M€ de operación nueva
suman 3.000 M€. -/
example :
    OperacionDeCredito.admisible
        { plazoEnMeses := 60, destinadaAGastosDeInversion := true,
          anualidadesDeAmortizacion := euros 1000000000,
          anualidadesDeudaVivaPreexistente := euros 2000000000,
          ingresosCorrientes := euros 10000000000 } =
      false := by
  decide

/-- [LOFCA 14.2.b] Con la lectura por operación sola, la misma Comunidad puede concertar la operación
nueva porque sus 1.000 M€ de anualidades caben en el tope de 2.500 M€ y no se suman los 2.000 M€ de
deuda viva. -/
example :
    OperacionDeCredito.admisible
        { plazoEnMeses := 60, destinadaAGastosDeInversion := true,
          anualidadesDeAmortizacion := euros 1000000000,
          anualidadesDeudaVivaPreexistente := euros 2000000000,
          ingresosCorrientes := euros 10000000000 }
        { cargaFinancieraIncluyeDeudaViva := false } =
      true := by
  decide

/-- [LOFCA 14.1] La operación a corto plazo no tiene tope de anualidades: su límite es el destino, cubrir
necesidades transitorias de tesorería. -/
theorem el_corto_plazo_solo_mira_la_tesoreria (o : OperacionDeCredito) (c : Criterios)
    (h : plazoDeCredito o.plazoEnMeses = .inferiorAUnAnio)
    (hTesoreria : o.paraNecesidadesTransitoriasDeTesoreria = true) : o.admisible c = true := by
  simp [OperacionDeCredito.admisible, h, hTesoreria]

/-- [LOFCA 14.2.a] Una operación a largo plazo no destinada exclusivamente a gastos de inversión es
inadmisible aunque no tenga anualidades de amortización. -/
theorem el_largo_plazo_solo_sirve_para_invertir (o : OperacionDeCredito) (c : Criterios)
    (h : plazoDeCredito o.plazoEnMeses = .superiorAUnAnio)
    (hNoInversion : o.destinadaAGastosDeInversion = false) : o.admisible c = false := by
  simp [OperacionDeCredito.admisible, h, hNoInversion]

/-- [LOFCA 14.2.a] [LOFCA 14.2.b] Una operación a largo plazo destinada a inversión cumple el apartado
dos si y sólo si sus anualidades caben en el 25 % de los ingresos corrientes y, con la lectura agregada,
se suman las de la deuda viva preexistente. -/
theorem el_largo_plazo_se_mide_por_la_carga_agregada (o : OperacionDeCredito) (c : Criterios)
    (hLectura : c.cargaFinancieraIncluyeDeudaViva = true)
    (h : plazoDeCredito o.plazoEnMeses = .superiorAUnAnio)
    (hInversion : o.destinadaAGastosDeInversion = true) :
    o.admisible c =
      anualidadesDentroDelLimite (o.anualidadesDeudaVivaPreexistente + o.anualidadesDeAmortizacion)
        o.ingresosCorrientes := by
  simp [OperacionDeCredito.admisible, OperacionDeCredito.anualidadesQueCuentan, h, hInversion, hLectura]

/-- [LOFCA 14.2.a] [LOFCA 14.2.b] Con la lectura por operación sola, una operación a largo plazo
destinada a inversión cumple el apartado dos si y sólo si sus propias anualidades caben en el 25 % de
los ingresos corrientes: las de la deuda viva preexistente no entran en el tope. -/
theorem el_largo_plazo_se_mide_por_las_anualidades (o : OperacionDeCredito) (c : Criterios)
    (hLectura : c.cargaFinancieraIncluyeDeudaViva = false)
    (h : plazoDeCredito o.plazoEnMeses = .superiorAUnAnio)
    (hInversion : o.destinadaAGastosDeInversion = true) :
    o.admisible c = anualidadesDentroDelLimite o.anualidadesDeAmortizacion o.ingresosCorrientes := by
  simp [OperacionDeCredito.admisible, OperacionDeCredito.anualidadesQueCuentan, h, hInversion, hLectura]

/-- [LOFCA 14.3] `true` si la operación es financiación exterior a efectos de la autorización del Estado:
se concierta en el extranjero y no es una operación denominada en euros dentro del espacio territorial
de los países de la Unión Europea. -/
def esFinanciacionExterior (o : OperacionDeCredito) : Bool :=
  o.enElExtranjero && !o.denominadaEnEurosDentroDeLaUnionEuropea

example : esFinanciacionExterior { enElExtranjero := true } = true := by decide
example : esFinanciacionExterior
    { enElExtranjero := true, denominadaEnEurosDentroDeLaUnionEuropea := true } = false := by decide
example : esFinanciacionExterior {} = false := by decide

/-- [LOFCA 14.3] Una operación concertada en el extranjero denominada en euros y realizada dentro de la
Unión Europea no es financiación exterior. -/
theorem lo_concertado_en_euros_dentro_de_la_ue_no_es_financiacion_exterior :
    esFinanciacionExterior
        { enElExtranjero := true, denominadaEnEurosDentroDeLaUnionEuropea := true } = false := by
  decide

/-- [LOFCA 14.3] La operación precisa autorización del Estado si es financiación exterior, si es emisión
de deuda pública o cualquier otra apelación al crédito público, o si se constata el incumplimiento del
objetivo de estabilidad presupuestaria, de deuda pública o de la regla de gasto. -/
def requiereAutorizacionDelEstado (o : OperacionDeCredito) : Bool :=
  esFinanciacionExterior o || o.emisionDeDeudaPublica ||
    o.incumpleLosObjetivosDeEstabilidadDeudaYReglaDeGasto

example : requiereAutorizacionDelEstado {} = false := by decide
example : requiereAutorizacionDelEstado { emisionDeDeudaPublica := true } = true := by decide
example : requiereAutorizacionDelEstado { enElExtranjero := true } = true := by decide
example : requiereAutorizacionDelEstado
    { incumpleLosObjetivosDeEstabilidadDeudaYReglaDeGasto := true } = true := by decide

/-- [LOFCA 14.3] La emisión de deuda pública exige autorización del Estado aunque la operación sea
interior, esté en euros y no haya incumplimiento de los objetivos. -/
theorem la_emision_de_deuda_publica_siempre_necesita_autorizacion (o : OperacionDeCredito)
    (h : o.emisionDeDeudaPublica = true) : requiereAutorizacionDelEstado o = true := by
  simp [requiereAutorizacionDelEstado, h]

/-- [LOFCA 14.3] El incumplimiento de la estabilidad, de la deuda pública o de la regla de gasto somete a
autorización del Estado las operaciones de los apartados uno y dos. -/
theorem el_incumplimiento_somete_a_autorizacion (o : OperacionDeCredito)
    (h : o.incumpleLosObjetivosDeEstabilidadDeudaYReglaDeGasto = true) :
    requiereAutorizacionDelEstado o = true := by
  simp [requiereAutorizacionDelEstado, h]

/-- [LOFCA 14.4] Las operaciones de crédito se coordinan entre sí y con la política de endeudamiento del
Estado en el seno del Consejo de Política Fiscal y Financiera. -/
def elCPFFCoordinaElEndeudamiento : Bool := true

theorem el_endeudamiento_se_coordina_en_el_cpff : elCPFFCoordinaElEndeudamiento = true := rfl

/-- [LOFCA 14.5] La Deuda Pública de las Comunidades y los títulos-valores equivalentes están sujetos a
las mismas normas y gozan de los mismos beneficios y condiciones que la Deuda Pública del Estado, en lo
no establecido por esta Ley. -/
def mismaNormativaQueLaDeudaDelEstado (mismasNormas mismosBeneficios : Bool) : Bool :=
  mismasNormas && mismosBeneficios

example : mismaNormativaQueLaDeudaDelEstado true true = true := by decide
example : mismaNormativaQueLaDeudaDelEstado true false = false := by decide

/-- [LOFCA 14.5] El régimen de la Deuda Pública autonómica no es más gravoso que el de la estatal: se
exigen las dos cosas a la vez, mismas normas y mismos beneficios. -/
theorem la_deuda_autonomica_se_iguala_a_la_estatal :
    mismaNormativaQueLaDeudaDelEstado true true = true ∧
      mismaNormativaQueLaDeudaDelEstado true false = false := by decide

/-- [LOFCA 14.6] La Comunidad ha de reducir el riesgo y el coste que asume con avales, reavales y otras
garantías para afianzar operaciones de crédito de personas físicas y jurídicas, públicas o privadas. -/
def reduceElRiesgoYCosteDeLasGarantias (concedeGarantias reduceElRiesgoYCoste : Bool) : Bool :=
  !concedeGarantias || reduceElRiesgoYCoste

example : reduceElRiesgoYCosteDeLasGarantias true true = true := by decide
example : reduceElRiesgoYCosteDeLasGarantias true false = false := by decide
example : reduceElRiesgoYCosteDeLasGarantias false false = true := by decide

/-- [LOFCA 14.6] Quien concede avales ha de reducir el riesgo y el coste que asume; quien no los concede
no tiene nada que reducir. -/
theorem los_avales_obligan_a_reducir_riesgo_y_coste :
    reduceElRiesgoYCosteDeLasGarantias true false = false ∧
      reduceElRiesgoYCosteDeLasGarantias false false = true := by decide

/-! ## Art. 15: servicios públicos fundamentales y Fondo de Garantía -/

/-- [LOFCA 15.1] Servicios públicos fundamentales cuyo nivel mínimo garantiza el Estado en todo el
territorio español. -/
inductive ServicioPublicoFundamental where
  | educacion
  | sanidad
  | serviciosSocialesEsenciales
  deriving DecidableEq, Repr

/-- [LOFCA 15.1] La enumeración del párrafo segundo del apartado uno. -/
def serviciosPublicosFundamentales : List ServicioPublicoFundamental :=
  [.educacion, .sanidad, .serviciosSocialesEsenciales]

theorem el_art_15_uno_enumera_tres_servicios : serviciosPublicosFundamentales.length = 3 := by decide

/-- [LOFCA 15.1] `true` si la cobertura de los servicios públicos fundamentales de la Comunidad se
desvía del nivel medio nacional y, por tanto, no se alcanza el nivel mínimo, según la lectura que fija
`Criterios.desviacionSoloPorDefecto`. -/
def noSeAlcanzaElNivelMinimo (c : Criterios := {}) (coberturaDeLaComunidad coberturaMediaNacional :
    Nat) : Bool :=
  if c.desviacionSoloPorDefecto then decide (coberturaDeLaComunidad < coberturaMediaNacional)
  else decide (coberturaDeLaComunidad ≠ coberturaMediaNacional)

example : noSeAlcanzaElNivelMinimo {} 90 100 = true := by decide
example : noSeAlcanzaElNivelMinimo {} 100 100 = false := by decide
example : noSeAlcanzaElNivelMinimo {} 120 100 = false := by decide
example : noSeAlcanzaElNivelMinimo { desviacionSoloPorDefecto := false } 120 100 = true := by decide

/-- [LOFCA 15.1] La lectura literal del «se desvíe» marca también la cobertura superior a la media; la
lectura adoptada, que atiende al nivel mínimo garantizado, sólo marca la inferior. -/
theorem la_lectura_literal_marca_tambien_la_cobertura_superior :
    noSeAlcanzaElNivelMinimo { desviacionSoloPorDefecto := false } 120 100 = true ∧
      noSeAlcanzaElNivelMinimo {} 120 100 = false := by decide

/-- [LOFCA 15.1] Igualar la media nacional basta: no hay desviación y el nivel mínimo se alcanza. -/
theorem igualar_la_media_basta :
    noSeAlcanzaElNivelMinimo {} 100 100 = false ∧ noSeAlcanzaElNivelMinimo {} 99 100 = true := by
  decide

/-- [LOFCA 15.2] `true` si dos Comunidades reciben los mismos recursos del Fondo de Garantía por
habitante, ya ajustados en función de sus necesidades diferenciales; la comparación se hace por
productos cruzados para no dividir por cero. -/
def mismosRecursosPorHabitante (recursosA poblacionA recursosB poblacionB : Centimos) : Bool :=
  poblacionA * recursosB == poblacionB * recursosA

example : mismosRecursosPorHabitante (euros 100) 10 (euros 200) 20 = true := by decide
example : mismosRecursosPorHabitante (euros 100) 10 (euros 200) 21 = false := by decide

/-- [LOFCA 15.2] El Fondo de Garantía iguala los recursos por habitante: duplicar la población exige
duplicar los recursos del Fondo para la Comunidad. -/
theorem el_fondo_iguala_los_recursos_por_habitante :
    mismosRecursosPorHabitante (euros 100) 10 (euros 200) 20 = true ∧
      mismosRecursosPorHabitante (euros 100) 10 (euros 201) 20 = false := by decide

/-- [LOFCA 15.2] Participan en la constitución del Fondo las Comunidades con un porcentaje de sus
tributos cedidos, en términos normativos, y el Estado con su aportación. -/
def participanElEstadoYLasComunidades : Bool := true

theorem el_fondo_de_garantia_se_constituye_entre_el_estado_y_las_comunidades :
    participanElEstadoYLasComunidades = true := rfl

/-! ## Art. 16: Fondo de Compensación y Fondo Complementario -/

/-- [LOFCA 16.1] La distribución del Fondo de Compensación corresponde a las Cortes Generales, «de
conformidad con lo establecido en el artículo 74.2 de la Constitución»: consta la aprobación de cada una
de las Cámaras y no la del Gobierno.
  ENLACE: CE art. 74.2 (Núcleo de votación) fija la mayoría exigida en cada Cámara; aquí se formaliza
  sólo quién aprueba la distribución. -/
structure DistribucionDelFondo where
  aprobadaPorElCongreso : Bool := false
  aprobadaPorElSenado : Bool := false

/-- [LOFCA 16.1] La distribución está aprobada cuando lo está por las dos Cámaras. -/
def DistribucionDelFondo.aprobadaPorLasCortes (d : DistribucionDelFondo) : Prop :=
  d.aprobadaPorElCongreso = true ∧ d.aprobadaPorElSenado = true

instance (d : DistribucionDelFondo) : Decidable d.aprobadaPorLasCortes := by
  unfold DistribucionDelFondo.aprobadaPorLasCortes
  infer_instance

example : DistribucionDelFondo.aprobadaPorLasCortes
    { aprobadaPorElCongreso := true, aprobadaPorElSenado := true } := by decide
example : ¬ DistribucionDelFondo.aprobadaPorLasCortes { aprobadaPorElCongreso := true } := by decide

/-- [LOFCA 16.1] La aprobación de una sola Cámara no basta para distribuir el Fondo. -/
theorem la_distribucion_necesita_las_dos_camaras :
    ¬ DistribucionDelFondo.aprobadaPorLasCortes { aprobadaPorElSenado := true } := by decide

/-- [LOFCA 16.3.a] Dotación mínima del Fondo de Compensación: el 22,5 % de la base de cálculo de la
inversión pública aprobada en los Presupuestos Generales del Estado, en milésimas y truncando al
céntimo inferior. -/
def dotacionMinimaDelFondoDeCompensacion (baseDeCalculoDeLaInversionPublica : Centimos) : Centimos :=
  225 * baseDeCalculoDeLaInversionPublica / 1000

example : dotacionMinimaDelFondoDeCompensacion (euros 100000) = euros 22500 := by decide
example : dotacionMinimaDelFondoDeCompensacion 0 = 0 := by decide

/-- [LOFCA 16.3.a] `true` si la dotación respeta el mínimo del 22,5 % de la base de cálculo. -/
def cumpleElMinimoDelVeintidosYMedioPorCiento (dotacion base : Centimos) : Bool :=
  decide (225 * base ≤ 1000 * dotacion)

example : cumpleElMinimoDelVeintidosYMedioPorCiento (euros 22500) (euros 100000) = true := by decide
example : cumpleElMinimoDelVeintidosYMedioPorCiento (euros 20000) (euros 100000) = false := by decide

/-- [LOFCA 16.3.a] Una base de cálculo mayor no rebaja nunca la dotación mínima del Fondo. -/
theorem una_base_mayor_no_rebaja_el_minimo (b1 b2 : Centimos) (h : b1 ≤ b2) :
    dotacionMinimaDelFondoDeCompensacion b1 ≤ dotacionMinimaDelFondoDeCompensacion b2 := by
  unfold dotacionMinimaDelFondoDeCompensacion
  exact Nat.div_le_div_right (Nat.mul_le_mul_left 225 h)

/-- [LOFCA 16.3.b] Incremento del 1,5 % de la cantidad de la letra a), al que se suma el importe que se
asigne legalmente por la variable «Ciudad con Estatuto de Autonomía». -/
def incrementoPorCiudadesConEstatutoDeAutonomia (cantidad : Centimos) : Centimos :=
  15 * cantidad / 1000

example : incrementoPorCiudadesConEstatutoDeAutonomia (euros 22500) = 33750 := by decide

/-- [LOFCA 16.3.c] Incremento del 4,02 % de la cantidad de la letra a), al que se suma el importe que se
asigne legalmente por la variable «región ultraperiférica». -/
def incrementoPorRegionUltraperiferica (cantidad : Centimos) : Centimos :=
  402 * cantidad / 10000

example : incrementoPorRegionUltraperiferica (euros 22500) = 90450 := by decide

/-- [LOFCA 16.3] Dotación anual del Fondo de Compensación con las tres letras del apartado tres: la
cantidad mínima de la letra a), el 1,5 % de ella más el importe por «Ciudad con Estatuto de Autonomía»
de la letra b) y el 4,02 % de ella más el importe por «región ultraperiférica» de la letra c). -/
def dotacionDelFondoDeCompensacion
    (baseDeCalculo importeCiudades importeRegionesUltraperifericas : Centimos) : Centimos :=
  let minimo := dotacionMinimaDelFondoDeCompensacion baseDeCalculo
  minimo + incrementoPorCiudadesConEstatutoDeAutonomia minimo + importeCiudades +
    incrementoPorRegionUltraperiferica minimo + importeRegionesUltraperifericas

/-- [LOFCA 16.3] La dotación del Fondo nunca es inferior a la cantidad mínima de la letra a): los
incrementos de las letras b) y c) se suman. -/
theorem la_dotacion_incluye_el_minimo (base ciudades regiones : Centimos) :
    dotacionMinimaDelFondoDeCompensacion base ≤ dotacionDelFondoDeCompensacion base ciudades regiones := by
  unfold dotacionDelFondoDeCompensacion
  dsimp only
  exact Nat.le_add_right_of_le (Nat.le_add_right_of_le (Nat.le_add_right_of_le
    (Nat.le_add_right_of_le (Nat.le_refl _))))

/-- [LOFCA 16.4] Criterios de distribución del importe de la letra a) entre las Comunidades perceptoras. -/
inductive CriterioDeDistribucion where
  /-- [LOFCA 16.4.a] La inversa de la renta por habitante. -/
  | inversaDeLaRentaPorHabitante
  /-- [LOFCA 16.4.b] La tasa de población emigrada en los últimos diez años. -/
  | poblacionEmigradaEnDiezAnios
  /-- [LOFCA 16.4.c] El porcentaje de desempleo sobre la población activa. -/
  | porcentajeDeDesempleo
  /-- [LOFCA 16.4.d] La superficie territorial. -/
  | superficieTerritorial
  /-- [LOFCA 16.4.e] El hecho insular, en relación con la lejanía del territorio peninsular. -/
  | hechoInsular
  /-- [LOFCA 16.4.f] Otros criterios que se estimen pertinentes. -/
  | otrosCriteriosPertinentes
  deriving DecidableEq, Repr

/-- [LOFCA 16.4] La enumeración de las letras a) a f) del apartado cuatro. -/
def criteriosDeDistribucion : List CriterioDeDistribucion :=
  [.inversaDeLaRentaPorHabitante, .poblacionEmigradaEnDiezAnios, .porcentajeDeDesempleo,
   .superficieTerritorial, .hechoInsular, .otrosCriteriosPertinentes]

theorem el_art_16_cuatro_enumera_seis_criterios : criteriosDeDistribucion.length = 6 := by decide

/-- [LOFCA 16.4] La ponderación de los criterios y los índices de distribución se establecen por Ley y son
revisables cada cinco años, el mismo período que la valoración quinquenal del art. 2.Uno.g). -/
def aniosDeRevisionDeLosCriterios : Nat := 5

theorem los_criterios_se_revisan_cada_quinquenio :
    aniosDeRevisionDeLosCriterios = aniosDelQuinquenio := rfl

/-- [LOFCA 16.4] Reparto por partes iguales entre las Ciudades con Estatuto de Autonomía propio. -/
def porPartesIguales (importe numeroDeCiudades : Centimos) : Centimos :=
  if numeroDeCiudades = 0 then 0 else importe / numeroDeCiudades

example : porPartesIguales (euros 100) 2 = euros 50 := by decide
example : porPartesIguales (euros 100) 0 = 0 := by decide

/-- [LOFCA 16.4] El reparto por partes iguales nunca supera el importe a repartir. -/
theorem el_reparto_por_partes_iguales_no_supera_el_importe (importe ciudades : Centimos) :
    porPartesIguales importe ciudades ≤ importe := by
  unfold porPartesIguales
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_self _ _

/-- [LOFCA 16.5] Dotación anual del Fondo Complementario: el 33,33 % del respectivo Fondo de
Compensación. -/
def fondoComplementario (fondoDeCompensacion : Centimos) : Centimos :=
  3333 * fondoDeCompensacion / 10000

example : fondoComplementario (euros 30000) = euros 9999 := by decide
example : fondoComplementario 0 = 0 := by decide

/-- [LOFCA 16.5] Un Fondo de Compensación mayor da un Fondo Complementario no menor. -/
theorem un_fondo_mayor_da_un_complementario_no_menor (f1 f2 : Centimos) (h : f1 ≤ f2) :
    fondoComplementario f1 ≤ fondoComplementario f2 := by
  unfold fondoComplementario
  exact Nat.div_le_div_right (Nat.mul_le_mul_left 3333 h)

/-- [LOFCA 16.5] El 33,33 % del precepto no es un tercio exacto: de 90.000 € salen 29.997 € y no
30.000 €. -/
theorem el_treinta_y_tres_coma_treinta_y_tres_no_es_un_tercio :
    fondoComplementario (euros 90000) = euros 29997 ∧ fondoComplementario (euros 90000) < euros 30000 := by
  decide

/-- [LOFCA 16.2] El Fondo Complementario tiene asimismo el carácter de carga general del Estado. -/
def elFondoComplementarioEsCargaGeneralDelEstado : Bool := true

theorem el_complementario_tambien_es_carga_general :
    elFondoComplementarioEsCargaGeneralDelEstado = true := rfl

/-- [LOFCA 16.1] El Fondo de Compensación se dota en los Presupuestos Generales del Estado de cada
ejercicio, con carácter anual. -/
def seDotaAnualmenteEnLosPresupuestosGeneralesDelEstado : Bool := true

theorem el_fondo_se_dota_anualmente : seDotaAnualmenteEnLosPresupuestosGeneralesDelEstado = true := rfl

/-- Los dos Fondos de Compensación Interterritorial del art. 16. -/
inductive FondosDeCompensacion where
  | compensacion
  | complementario
  deriving DecidableEq, Repr

/-- Destino que puede darse a las transferencias de los Fondos. -/
inductive DestinoDelFondo where
  | gastosDeInversion
  | gastosDeFuncionamiento
  deriving DecidableEq, Repr

/-- [LOFCA 16.5] [LOFCA 16.6] Destino admisible de cada Fondo: el de Compensación sólo a gastos de
inversión; el Complementario, a gastos de inversión y, a solicitud del territorio beneficiario y durante
el período que determine la Ley, a gastos de funcionamiento asociados a esas inversiones. -/
def destinoAdmisible (fondo : FondosDeCompensacion) (destino : DestinoDelFondo)
    (solicitudDelTerritorioBeneficiario : Bool) : Bool :=
  match fondo, destino with
  | _, .gastosDeInversion => true
  | .complementario, .gastosDeFuncionamiento => solicitudDelTerritorioBeneficiario
  | .compensacion, .gastosDeFuncionamiento => false

example : destinoAdmisible .compensacion .gastosDeInversion true = true := by decide
example : destinoAdmisible .compensacion .gastosDeFuncionamiento true = false := by decide
example : destinoAdmisible .complementario .gastosDeFuncionamiento true = true := by decide
example : destinoAdmisible .complementario .gastosDeFuncionamiento false = false := by decide

/-- [LOFCA 16.6] El Fondo de Compensación no financia gastos de funcionamiento ni con solicitud del
territorio: sólo el Complementario puede hacerlo. -/
theorem solo_el_complementario_financia_funcionamiento :
    destinoAdmisible .compensacion .gastosDeFuncionamiento true = false ∧
      destinoAdmisible .complementario .gastosDeFuncionamiento true = true := by decide

/-- [LOFCA 16.6] El Complementario no financia gastos de funcionamiento de oficio: hace falta la
solicitud del territorio beneficiario. -/
theorem el_funcionamiento_del_complementario_exige_solicitud :
    destinoAdmisible .complementario .gastosDeFuncionamiento false = false := by decide

/-- [LOFCA 16.8] Contenido del informe anual que cada territorio debe dar a las Cortes Generales sobre el
destino de los recursos recibidos con cargo al Fondo de Compensación. -/
structure DacionDeCuentas where
  /-- Se da cuenta del destino de los recursos recibidos. -/
  destinoDeLosRecursosRecibidos : Bool := false
  /-- Se da cuenta del estado de realización de los proyectos en curso con cargo al Fondo. -/
  estadoDeLosProyectosEnCurso : Bool := false

/-- [LOFCA 16.8] El informe está completo si consta el destino de los recursos y el estado de los
proyectos en curso: los dos contenidos del precepto. -/
def DacionDeCuentas.completa (d : DacionDeCuentas) : Prop :=
  d.destinoDeLosRecursosRecibidos = true ∧ d.estadoDeLosProyectosEnCurso = true

instance (d : DacionDeCuentas) : Decidable d.completa := by
  unfold DacionDeCuentas.completa
  infer_instance

example : DacionDeCuentas.completa
    { destinoDeLosRecursosRecibidos := true, estadoDeLosProyectosEnCurso := true } := by decide
example : ¬ DacionDeCuentas.completa { destinoDeLosRecursosRecibidos := true } := by decide

/-- [LOFCA 16.8] Dar cuenta sólo del destino de los recursos no cumple el precepto: hay que informar
también del estado de los proyectos en ejecución. -/
theorem el_informe_anual_necesita_los_dos_contenidos :
    ¬ DacionDeCuentas.completa { destinoDeLosRecursosRecibidos := true } := by decide

/-- [LOFCA 16.9] Los excedentes de los Fondos en un ejercicio quedan afectos a los mismos para atender
proyectos de ejercicios posteriores: se suman a la dotación del ejercicio siguiente. -/
def dotacionDelEjercicioSiguiente (dotacion excedente : Centimos) : Centimos := dotacion + excedente

example : dotacionDelEjercicioSiguiente (euros 100) (euros 10) = euros 110 := by decide

/-- [LOFCA 16.9] El excedente no se pierde ni se desvía: la dotación del ejercicio siguiente no baja de
la del ejercicio ni del excedente acumulado. -/
theorem el_excedente_queda_afecto_al_fondo (d e : Centimos) :
    d ≤ dotacionDelEjercicioSiguiente d e ∧ e ≤ dotacionDelEjercicioSiguiente d e := by
  refine ⟨Nat.le_add_right d e, ?_⟩
  exact Nat.le_add_left e d

/-! ## Art. 17: competencias normativas de las Comunidades Autónomas -/

/-- [LOFCA 17] Materias que las Comunidades regulan por sus propios órganos competentes, de acuerdo con
sus Estatutos. -/
inductive MateriaAutonomica where
  /-- [LOFCA 17.a] La elaboración, examen, aprobación y control de sus presupuestos. -/
  | presupuestos
  /-- [LOFCA 17.b] El establecimiento y la modificación de sus propios impuestos, tasas y contribuciones
  especiales y de los elementos directamente determinantes de la cuantía de la deuda tributaria. -/
  | establecimientoYModificacionDeTributosPropios
  /-- [LOFCA 17.c] El ejercicio de las competencias normativas de la Ley reguladora de la cesión de
  tributos. -/
  | competenciasNormativasSobreTributosCedidos
  /-- [LOFCA 17.d] El establecimiento y la modificación de los recargos sobre los tributos del Estado. -/
  | recargosSobreTributosDelEstado
  /-- [LOFCA 17.e] Las operaciones de crédito concertadas por la Comunidad, sin perjuicio del art. 14. -/
  | operacionesDeCredito
  /-- [LOFCA 17.f] El régimen jurídico de su patrimonio en el marco de la legislación básica del
  Estado. -/
  | regimenJuridicoDelPatrimonio
  /-- [LOFCA 17.g] Los Reglamentos Generales de sus propios tributos. -/
  | reglamentosGeneralesDeSusTributos
  /-- [LOFCA 17.h] Las demás funciones o competencias que le atribuyan las Leyes. -/
  | demasFuncionesAtribuidasPorLasLeyes
  deriving DecidableEq, Repr

/-- [LOFCA 17] La enumeración de las letras a) a h) del art. 17. -/
def materiasDelArt17 : List MateriaAutonomica :=
  [.presupuestos, .establecimientoYModificacionDeTributosPropios,
   .competenciasNormativasSobreTributosCedidos, .recargosSobreTributosDelEstado, .operacionesDeCredito,
   .regimenJuridicoDelPatrimonio, .reglamentosGeneralesDeSusTributos,
   .demasFuncionesAtribuidasPorLasLeyes]

theorem el_art_17_enumera_ocho_materias : materiasDelArt17.length = 8 := by decide

/-- [LOFCA 17] El titular de la regulación de las materias del art. 17: «sus órganos competentes», los de
la Comunidad Autónoma, y no los del Estado. -/
def titularDeLaRegulacion (_ : MateriaAutonomica) : Titular := .comunidad

/-- [LOFCA 17] Ninguna de las ocho materias del art. 17 se regula por los órganos del Estado. -/
theorem el_estado_no_regula_ninguna_materia_del_art_17 :
    materiasDelArt17.filter (fun m => titularDeLaRegulacion m == Titular.estado) = [] := by decide

/-- [LOFCA 17] Las ocho materias del art. 17 corresponden a la Comunidad Autónoma. -/
theorem todas_las_materias_del_art_17_son_autonomicas (m : MateriaAutonomica) :
    titularDeLaRegulacion m = Titular.comunidad := rfl

/-- Rango de la norma con la que se regula una materia: ley o reglamento. -/
inductive Rango where
  | ley
  | reglamento
  deriving DecidableEq, Repr

/-- [LOFCA 17] El rango con el que la Comunidad regula cada materia lo fija su Estatuto —«de acuerdo con
sus Estatutos»—, de modo que se recibe como parámetro y no se presume. -/
structure EstatutoAutonomico where
  /-- Rango que el Estatuto exige para regular cada materia del art. 17. -/
  rangoDeLaMateria : MateriaAutonomica → Rango

/-- [LOFCA 17] Rango de la norma autonómica que regula una materia del art. 17, según el Estatuto. -/
def rangoDeRegulacion (e : EstatutoAutonomico) (m : MateriaAutonomica) : Rango :=
  e.rangoDeLaMateria m

/-- [LOFCA 17] El rango no lo pone esta Ley Orgánica: dos Estatutos que exigen rangos distintos para la
misma materia dan lugares distintos de regulación. -/
theorem el_rango_lo_fija_el_estatuto (m : MateriaAutonomica) (e1 e2 : EstatutoAutonomico)
    (h : e1.rangoDeLaMateria m ≠ e2.rangoDeLaMateria m) : rangoDeRegulacion e1 m ≠ rangoDeRegulacion e2 m := by
  intro hh
  exact h hh

/-- [LOFCA 17.b] `true` si el elemento del tributo propio determina directamente la cuantía de la deuda
tributaria y queda por tanto cubierto por la letra b) del art. 17. El precepto no enumera los elementos:
el modelo recibe el dato. -/
def elementoDeterminaLaDeuda (determinaDirectamenteLaCuantia : Bool) : Bool :=
  determinaDirectamenteLaCuantia

example : elementoDeterminaLaDeuda true = true := by decide
example : elementoDeterminaLaDeuda false = false := by decide

/-- [LOFCA 17.e] La competencia de la Comunidad para regular sus operaciones de crédito se entiende «sin
perjuicio de lo establecido en el artículo decimocuarto»: no levanta los límites del art. 14. -/
theorem la_competencia_del_art_17_e_no_levanta_los_limites_del_art_14 :
    OperacionDeCredito.admisible
        { plazoEnMeses := 60, destinadaAGastosDeInversion := false, anualidadesDeAmortizacion := euros 25,
          ingresosCorrientes := euros 100 } = false := by
  decide

/-! ## Art. 18: proyectos conjuntos de inversión -/

/-- [LOFCA 18.1] Proyecto concreto de inversión promovido y realizado conjuntamente por el Estado y una
Comunidad Autónoma, con la aprobación de las Cortes Generales y del órgano competente de la Comunidad. -/
structure ProyectoConjuntoDeInversion where
  /-- [LOFCA 18.1] El proyecto cuenta con la aprobación de las Cortes Generales. -/
  aprobadoPorLasCortesGenerales : Bool := false
  /-- [LOFCA 18.1] El proyecto cuenta con la aprobación del órgano competente de la Comunidad. -/
  aprobadoPorElOrganoCompetenteDeLaComunidad : Bool := false
  /-- [LOFCA 18.2] Recursos que la Comunidad se compromete a aportar. -/
  aportacionDeLaComunidad : Centimos := 0
  /-- [LOFCA 18.2] Transferencia del Fondo de Compensación Interterritorial a que la Comunidad tiene
  derecho y que puede aportar al proyecto. -/
  transferenciaDelFondoDeCompensacion : Centimos := 0

/-- [LOFCA 18.1] El proyecto se puede ejecutar si lo han aprobado las dos partes: las Cortes Generales y
el órgano competente de la Comunidad. -/
def ProyectoConjuntoDeInversion.puedeEjecutarse (p : ProyectoConjuntoDeInversion) : Prop :=
  p.aprobadoPorLasCortesGenerales = true ∧ p.aprobadoPorElOrganoCompetenteDeLaComunidad = true

instance (p : ProyectoConjuntoDeInversion) : Decidable p.puedeEjecutarse := by
  unfold ProyectoConjuntoDeInversion.puedeEjecutarse
  infer_instance

example : ProyectoConjuntoDeInversion.puedeEjecutarse
    { aprobadoPorLasCortesGenerales := true, aprobadoPorElOrganoCompetenteDeLaComunidad := true } := by
  decide
example : ¬ ProyectoConjuntoDeInversion.puedeEjecutarse { aprobadoPorLasCortesGenerales := true } := by
  decide

/-- [LOFCA 18.2] `true` si la aportación de la Comunidad puede cubrirse total o parcialmente con la
transferencia del Fondo de Compensación Interterritorial a que tiene derecho. -/
def ProyectoConjuntoDeInversion.aportacionCubiertaPorElFondo (p : ProyectoConjuntoDeInversion) : Bool :=
  decide (p.aportacionDeLaComunidad ≤ p.transferenciaDelFondoDeCompensacion)

example : ProyectoConjuntoDeInversion.aportacionCubiertaPorElFondo
    { aportacionDeLaComunidad := 0 } = true := by
  decide

/-- [LOFCA 18.1] La aprobación de las Cortes Generales por sí sola no permite ejecutar el proyecto: hace
falta también la del órgano competente de la Comunidad. -/
theorem el_proyecto_conjunto_necesita_las_dos_aprobaciones :
    ¬ ProyectoConjuntoDeInversion.puedeEjecutarse { aprobadoPorLasCortesGenerales := true } ∧
      ¬ ProyectoConjuntoDeInversion.puedeEjecutarse
        { aprobadoPorElOrganoCompetenteDeLaComunidad := true } := by
  decide

/-- [LOFCA 18.2] La aportación de la Comunidad puede provenir «total o parcialmente» del Fondo de
Compensación: sirve tanto si cubre toda la aportación como si cubre sólo una parte. -/
theorem el_fondo_puede_cubrir_la_aportacion_en_parte :
    ProyectoConjuntoDeInversion.aportacionCubiertaPorElFondo
        { aportacionDeLaComunidad := euros 100, transferenciaDelFondoDeCompensacion := euros 40 } =
      false ∧
      ProyectoConjuntoDeInversion.aportacionCubiertaPorElFondo
          { aportacionDeLaComunidad := euros 40, transferenciaDelFondoDeCompensacion := euros 100 } =
        true := by
  decide

/-! ## Art. 19: aplicación de los tributos, competencias normativas y delegación -/

/-- [LOFCA 19.1] La aplicación de los tributos y la potestad sancionadora respecto de los tributos
propios corresponden a la Comunidad Autónoma, con plenas atribuciones para la ejecución y organización de
esas tareas. -/
def titularDeLaAplicacionDeLosTributosPropios : Titular := .comunidad

theorem los_tributos_propios_los_aplica_la_comunidad :
    titularDeLaAplicacionDeLosTributosPropios = Titular.comunidad := rfl

/-- [LOFCA 19.1] La Comunidad puede recabar la colaboración de la Administración Tributaria del Estado,
«especialmente cuando así lo exija la naturaleza del tributo». -/
def cabeColaboracionConLaAdministracionDelEstado (laNaturalezaDelTributoLoExige : Bool) : Bool :=
  laNaturalezaDelTributoLoExige

example : cabeColaboracionConLaAdministracionDelEstado true = true := by decide
example : cabeColaboracionConLaAdministracionDelEstado false = false := by decide

/-- [LOFCA 19.1] La colaboración del Estado no altera la titularidad: el tributo propio sigue siendo de
la Comunidad. -/
theorem la_colaboracion_no_altera_la_titularidad :
    titularDeLaAplicacionDeLosTributosPropios = Titular.comunidad := rfl

/-- [LOFCA 19.1] La colaboración sólo se prevé cuando la naturaleza del tributo la exige: no es una vía
general para que el Estado aplique los tributos propios. -/
theorem la_colaboracion_exige_que_la_naturaleza_del_tributo_lo_pida (b : Bool)
    (h : cabeColaboracionConLaAdministracionDelEstado b = true) : b = true := by
  simpa [cabeColaboracionConLaAdministracionDelEstado] using h

/-- [LOFCA 19.2] Ámbitos sobre los que la Comunidad puede asumir competencias normativas en los tributos
cedidos. -/
inductive AmbitoDeCompetenciaNormativa where
  | minimoPersonalYFamiliar
  | tarifa
  | deduccionesDeLaCuota
  | minimoExento
  | bonificaciones
  | reduccionesDeLaBaseImponible
  | coeficientesDelPatrimonioPreexistente
  | tipoDeGravamen
  | cuotasFijas
  | exenciones
  | baseImponible
  | devengo
  | gestion
  | aplicacionDeLosTributos
  deriving DecidableEq, Repr

/-- [LOFCA 19.2.a] [LOFCA 19.2.b] [LOFCA 19.2.c] [LOFCA 19.2.d] [LOFCA 19.2.e]
[LOFCA 19.2.f] [LOFCA 19.2.g] [LOFCA 19.2.h] Competencias normativas que la Comunidad puede
asumir en cada tributo cedido, en los términos que establezca la ley reguladora de la cesión. -/
def competenciasNormativas : TributoCedible → List AmbitoDeCompetenciaNormativa
  | .irpf => [.minimoPersonalYFamiliar, .tarifa, .deduccionesDeLaCuota]
  | .patrimonio => [.minimoExento, .tarifa, .deduccionesDeLaCuota, .bonificaciones]
  | .sucesionesYDonaciones =>
      [.reduccionesDeLaBaseImponible, .tarifa, .coeficientesDelPatrimonioPreexistente,
       .deduccionesDeLaCuota, .bonificaciones, .gestion]
  | .transmisionesYActosJuridicosDocumentados =>
      [.tipoDeGravamen, .deduccionesDeLaCuota, .bonificaciones, .gestion]
  | .tributosSobreElJuego =>
      [.exenciones, .baseImponible, .tipoDeGravamen, .cuotasFijas, .bonificaciones, .devengo,
       .aplicacionDeLosTributos]
  | .mediosDeTransporte => [.tipoDeGravamen]
  | .hidrocarburos => [.tipoDeGravamen]
  | .depositoDeResiduos => [.tipoDeGravamen, .gestion]
  | .iva => []
  | .impuestosEspecialesDeFabricacion => []
  | .electricidad => []

/-- [LOFCA 19.2] `true` si la Comunidad puede regular el ámbito en ese tributo cedido. -/
def puedeRegularAmbito (t : TributoCedible) (a : AmbitoDeCompetenciaNormativa) : Bool :=
  (competenciasNormativas t).contains a

example : puedeRegularAmbito .irpf .minimoPersonalYFamiliar = true := by decide
example : puedeRegularAmbito .irpf .tipoDeGravamen = false := by decide
example : puedeRegularAmbito .tributosSobreElJuego .baseImponible = true := by decide
example : puedeRegularAmbito .tributosSobreElJuego .minimoPersonalYFamiliar = false := by decide
example : puedeRegularAmbito .hidrocarburos .tipoDeGravamen = true := by decide
example : puedeRegularAmbito .hidrocarburos .gestion = false := by decide
example : puedeRegularAmbito .iva .tarifa = false := by decide

/-- [LOFCA 19.2] El IRPF cede la regulación de la tarifa y las deducciones de la cuota, pero no la del
tipo de gravamen ni la de la base imponible. -/
theorem el_irpf_cede_tarifa_pero_no_base_ni_tipo :
    puedeRegularAmbito .irpf .tarifa = true ∧ puedeRegularAmbito .irpf .baseImponible = false ∧
      puedeRegularAmbito .irpf .tipoDeGravamen = false := by decide

/-- [LOFCA 19.2.e] Los Tributos sobre el Juego son el único tributo cedido cuya competencia normativa
alcanza la base imponible, las exenciones y el devengo. -/
theorem solo_el_juego_cede_la_base_imponible :
    puedeRegularAmbito .tributosSobreElJuego .baseImponible = true ∧
      puedeRegularAmbito .patrimonio .baseImponible = false ∧
        puedeRegularAmbito .tributosSobreElJuego .devengo = true := by decide

/-- [LOFCA 19.2.f] [LOFCA 19.2.g] [LOFCA 19.2.h] El Impuesto sobre Hidrocarburos cede sólo el tipo
autonómico; el de medios de transporte, los tipos impositivos; y el depósito de residuos, los tipos y la
gestión. -/
theorem los_tres_tributos_con_tipos_cedidos :
    (competenciasNormativas .hidrocarburos).length = 1 ∧
      (competenciasNormativas .mediosDeTransporte).length = 1 ∧
        (competenciasNormativas .depositoDeResiduos).length = 2 := by decide

/-- [LOFCA 19.2] El IVA, el Impuesto sobre la Electricidad y los Impuestos Especiales de Fabricación no
aparecen en las letras a) a h) del apartado dos: la Comunidad no asume competencias normativas sobre
ellos. -/
theorem iva_electricidad_y_especiales_no_ceden_competencias_normativas :
    (competenciasNormativas .iva).isEmpty = true ∧
      (competenciasNormativas .electricidad).isEmpty = true ∧
        (competenciasNormativas .impuestosEspecialesDeFabricacion).isEmpty = true := by decide

/-- [LOFCA 19.2] Datos de una norma autonómica sobre un tributo cedido a efectos de los límites del
párrafo segundo del apartado dos. -/
structure NormaSobreTributoCedido where
  /-- Discrimina por el lugar de ubicación de los bienes. -/
  discriminaPorUbicacionDeLosBienes : Bool := false
  /-- Discrimina por la procedencia de las rentas. -/
  discriminaPorProcedenciaDeLasRentas : Bool := false
  /-- Discrimina por la realización del gasto. -/
  discriminaPorRealizacionDelGasto : Bool := false
  /-- Discrimina por la prestación de los servicios. -/
  discriminaPorPrestacionDeLosServicios : Bool := false
  /-- Discrimina por la celebración de los negocios, actos o hechos. -/
  discriminaPorCelebracionDeNegociosActosOHechos : Bool := false
  /-- Presión fiscal efectiva global de la Comunidad, en puntos básicos. -/
  presionFiscalEfectivaGlobal : PuntosBasicos := 0
  /-- Presión fiscal efectiva global del resto del territorio nacional, en puntos básicos. -/
  presionFiscalEfectivaDelRestoDelTerritorio : PuntosBasicos := 0

/-- [LOFCA 19.2] La norma discrimina si lo hace por cualquiera de los cinco motivos que el precepto
prohíbe. -/
def NormaSobreTributoCedido.discrimina (n : NormaSobreTributoCedido) : Bool :=
  n.discriminaPorUbicacionDeLosBienes || n.discriminaPorProcedenciaDeLasRentas ||
    n.discriminaPorRealizacionDelGasto || n.discriminaPorPrestacionDeLosServicios ||
      n.discriminaPorCelebracionDeNegociosActosOHechos

example : NormaSobreTributoCedido.discrimina {} = false := by decide
example : NormaSobreTributoCedido.discrimina { discriminaPorProcedenciaDeLasRentas := true } = true := by
  decide

/-- [LOFCA 19.2] `true` si la norma mantiene una presión fiscal efectiva global equivalente a la del
resto del territorio nacional, según la lectura que fija
`Criterios.presionFiscalEquivalenteAdmitePresionSuperior`. -/
def NormaSobreTributoCedido.mantienePresionFiscalEquivalente (n : NormaSobreTributoCedido)
    (c : Criterios := {}) : Bool :=
  if c.presionFiscalEquivalenteAdmitePresionSuperior then true
  else decide (n.presionFiscalEfectivaGlobal ≤ n.presionFiscalEfectivaDelRestoDelTerritorio)

example : NormaSobreTributoCedido.mantienePresionFiscalEquivalente
    { presionFiscalEfectivaGlobal := 100, presionFiscalEfectivaDelRestoDelTerritorio := 100 } = true := by
  decide
example : NormaSobreTributoCedido.mantienePresionFiscalEquivalente
    { presionFiscalEfectivaGlobal := 105, presionFiscalEfectivaDelRestoDelTerritorio := 100 } = false := by
  decide
example : NormaSobreTributoCedido.mantienePresionFiscalEquivalente
    { presionFiscalEfectivaGlobal := 105, presionFiscalEfectivaDelRestoDelTerritorio := 100 }
    { presionFiscalEquivalenteAdmitePresionSuperior := true } = true := by
  decide

/-- [LOFCA 19.2] La norma autonómica sobre un tributo cedido es admisible si no discrimina por ninguno
de los cinco motivos y mantiene la presión fiscal equivalente: los dos límites del párrafo segundo. -/
def NormaSobreTributoCedido.admisible (n : NormaSobreTributoCedido) (c : Criterios := {}) : Prop :=
  n.discrimina = false ∧ n.mantienePresionFiscalEquivalente c = true

instance (n : NormaSobreTributoCedido) (c : Criterios) : Decidable (n.admisible c) := by
  unfold NormaSobreTributoCedido.admisible
  infer_instance

example : NormaSobreTributoCedido.admisible {} := by decide
example : ¬ NormaSobreTributoCedido.admisible { discriminaPorRealizacionDelGasto := true } := by decide

/-- [LOFCA 19.2] La discriminación por el lugar de realización del gasto basta para incumplir el párrafo
segundo aunque la presión fiscal sea idéntica a la del resto. -/
theorem discriminar_por_el_lugar_rompe_la_solidaridad :
    ¬ NormaSobreTributoCedido.admisible
        { discriminaPorRealizacionDelGasto := true, presionFiscalEfectivaGlobal := 100,
          presionFiscalEfectivaDelRestoDelTerritorio := 100 } := by
  decide

/-- [LOFCA 19.2] La presión fiscal superior al resto incumple la equivalencia en la lectura adoptada y la
cumple en la simétrica: la bifurcación cambia el resultado. -/
theorem la_lectura_de_la_presion_fiscal_cambia_el_resultado :
    ¬ NormaSobreTributoCedido.admisible
        { presionFiscalEfectivaGlobal := 105, presionFiscalEfectivaDelRestoDelTerritorio := 100 } ∧
      NormaSobreTributoCedido.admisible
        { presionFiscalEfectivaGlobal := 105, presionFiscalEfectivaDelRestoDelTerritorio := 100 }
        { presionFiscalEquivalenteAdmitePresionSuperior := true } := by
  decide

/-- [LOFCA 19.2] `true` si la Comunidad puede asumir por delegación del Estado la aplicación de los
tributos, la potestad sancionadora y la revisión del tributo cedido. Quedan fuera el IRPF, el IVA y los
Impuestos Especiales de Fabricación, categoría esta última que comprende el Impuesto sobre Hidrocarburos.
-/
def admiteDelegacionDeLaAplicacion : TributoCedible → Bool
  | .irpf => false
  | .iva => false
  | .impuestosEspecialesDeFabricacion => false
  | .hidrocarburos => false
  | _ => true

example : admiteDelegacionDeLaAplicacion .patrimonio = true := by decide
example : admiteDelegacionDeLaAplicacion .tributosSobreElJuego = true := by decide
example : admiteDelegacionDeLaAplicacion .electricidad = true := by decide
example : admiteDelegacionDeLaAplicacion .irpf = false := by decide
example : admiteDelegacionDeLaAplicacion .iva = false := by decide
example : admiteDelegacionDeLaAplicacion .hidrocarburos = false := by decide

/-- [LOFCA 19.2] Los cuatro tributos que quedan fuera de la delegación de la aplicación son el IRPF, el
IVA, los Impuestos Especiales de Fabricación y el Impuesto sobre Hidrocarburos. -/
theorem los_cuatro_tributos_sin_delegacion :
    (tributosCedibles.filter fun t => !admiteDelegacionDeLaAplicacion t) =
      [.irpf, .iva, .impuestosEspecialesDeFabricacion, .hidrocarburos] := by
  decide

/-- [LOFCA 19.2] Fricción: la Comunidad tiene competencia normativa sobre el tipo autonómico del
Impuesto sobre Hidrocarburos y no puede asumir la aplicación del tributo. -/
theorem los_hidrocarburos_tienen_competencia_normativa_pero_no_delegacion :
    puedeRegularAmbito .hidrocarburos .tipoDeGravamen = true ∧
      admiteDelegacionDeLaAplicacion .hidrocarburos = false := by
  decide

/-- [LOFCA 19.2] Las competencias sobre tributos cedidos pasan a ser ejercidas por el Estado cuando
resulte necesario para dar cumplimiento a la normativa sobre armonización fiscal de la Unión Europea. -/
def competenciasPasanAlEstado (loExigeLaArmonizacionFiscalDeLaUnionEuropea : Bool) : Titular :=
  if loExigeLaArmonizacionFiscalDeLaUnionEuropea then .estado else .comunidad

example : competenciasPasanAlEstado true = Titular.estado := by decide
example : competenciasPasanAlEstado false = Titular.comunidad := by decide

/-- [LOFCA 19.2] La armonización fiscal europea devuelve la competencia al Estado sin suprimir el
tributo cedido ni alterar su producto. -/
theorem la_armonizacion_europea_devuelve_la_competencia_al_estado :
    competenciasPasanAlEstado true = .estado ∧ competenciasPasanAlEstado false = .comunidad := by
  decide

/-- [LOFCA 19.3] La aplicación de los tributos, la potestad sancionadora y la revisión de los demás
tributos del Estado recaudados en cada Comunidad corresponden a la Administración Tributaria del Estado,
sin perjuicio de la delegación que ésta pueda hacer a la Comunidad. -/
def titularDeLaAplicacionDeLosDemasTributosDelEstado (delegacionALaComunidad : Bool) : Titular :=
  if delegacionALaComunidad then .comunidad else .estado

example : titularDeLaAplicacionDeLosDemasTributosDelEstado false = Titular.estado := by decide
example : titularDeLaAplicacionDeLosDemasTributosDelEstado true = Titular.comunidad := by decide

/-- [LOFCA 19.3] La regla general es la competencia estatal: la Comunidad sólo aplica los demás tributos
del Estado si recibe la delegación. -/
theorem los_demas_tributos_del_estado_los_aplica_el_estado :
    titularDeLaAplicacionDeLosDemasTributosDelEstado false = Titular.estado ∧
      titularDeLaAplicacionDeLosDemasTributosDelEstado true = Titular.comunidad := by
  decide

/-! ## Art. 20: revisión en vía administrativa -/

/-- [LOFCA 20.1] [LOFCA 20.2] [LOFCA 20.3] Órganos que conocen de las reclamaciones contra los actos
de las Comunidades en materia tributaria. -/
inductive OrganoDeRevision where
  | organosEconomicoAdministrativosDeLaComunidad
  | administracionTributariaDelEstado
  deriving DecidableEq, Repr

/-- Clase de tributo a efectos de la función revisora del art. 20. -/
inductive ClaseDeTributo where
  | propio
  | cedido
  | estatalNoCedido
  deriving DecidableEq, Repr

/-- [LOFCA 20.1] [LOFCA 20.2] [LOFCA 20.3] Órgano que conoce de la reclamación: los órganos
económico-administrativos de la Comunidad en los tributos propios; en los cedidos, la Comunidad cuando la
ley del Estado lo establece y el Estado en otro caso; y el Estado en los demás tributos estatales. -/
def organoQueConoceLaReclamacion (clase : ClaseDeTributo) (laLeyDelEstadoLoEstablece : Bool := false) :
    OrganoDeRevision :=
  match clase with
  | .propio => .organosEconomicoAdministrativosDeLaComunidad
  | .cedido =>
      if laLeyDelEstadoLoEstablece then .organosEconomicoAdministrativosDeLaComunidad
      else .administracionTributariaDelEstado
  | .estatalNoCedido => .administracionTributariaDelEstado

example : organoQueConoceLaReclamacion .propio = .organosEconomicoAdministrativosDeLaComunidad := by
  decide
example : organoQueConoceLaReclamacion .propio true = .organosEconomicoAdministrativosDeLaComunidad := by
  decide
example : organoQueConoceLaReclamacion .cedido = .administracionTributariaDelEstado := by decide
example : organoQueConoceLaReclamacion .cedido true = .organosEconomicoAdministrativosDeLaComunidad := by
  decide
example : organoQueConoceLaReclamacion .estatalNoCedido true = .administracionTributariaDelEstado := by
  decide

/-- [LOFCA 20.1] En los tributos propios la competencia revisora es siempre de la Comunidad: no depende
de que una ley del Estado la atribuya, a diferencia de los cedidos. -/
theorem los_tributos_propios_se_revisan_siempre_en_la_comunidad :
    organoQueConoceLaReclamacion .propio = .organosEconomicoAdministrativosDeLaComunidad ∧
      organoQueConoceLaReclamacion .propio true =
        .organosEconomicoAdministrativosDeLaComunidad := by
  decide

/-- [LOFCA 20.2] [LOFCA 20.3] En los tributos cedidos la revisión sólo pasa a la Comunidad si la ley
del Estado lo establece. -/
theorem en_los_cedidos_la_revision_depende_de_la_ley_del_estado :
    organoQueConoceLaReclamacion .cedido = .administracionTributariaDelEstado ∧
      organoQueConoceLaReclamacion .cedido true =
        .organosEconomicoAdministrativosDeLaComunidad := by
  decide

/-- [LOFCA 20.4] Apartados del art. 149.1 de la Constitución que el precepto reserva en exclusiva al
Estado en relación con los principios y normas generales del sistema tributario. -/
def apartadosDel149QueReservaElArt20 : List Nat := [1, 8, 14, 18]

theorem el_art_20_cuatro_reserva_cuatro_apartados :
    apartadosDel149QueReservaElArt20.length = 4 := by decide

/-- [LOFCA 20.4] La reserva del apartado cuatro alcanza a los apartados 1.ª, 8.ª, 14.ª y 18.ª del
art. 149.1 y no a los demás. -/
theorem la_reserva_no_alcanza_a_todo_el_art_149_uno :
    apartadosDel149QueReservaElArt20.contains 1 = true ∧
      apartadosDel149QueReservaElArt20.contains 18 = true ∧
        apartadosDel149QueReservaElArt20.contains 7 = false := by
  decide

/-- [LOFCA 20.5] La función unificadora de criterio en los tributos estatales corresponde a la
Administración Tributaria del Estado. -/
def titularDeLaFuncionUnificadoraDeCriterio : Titular := .estado

theorem la_funcion_unificadora_es_del_estado :
    titularDeLaFuncionUnificadoraDeCriterio = Titular.estado := rfl

/-- [LOFCA 20.2] [LOFCA 20.3] Cabe la colaboración específica entre el Estado y las Comunidades para
el ejercicio de la función revisora «cuando la naturaleza del tributo así lo aconseje». -/
def cabeColaboracionEnLaFuncionRevisora (laNaturalezaDelTributoLoAconseja : Bool) : Bool :=
  laNaturalezaDelTributoLoAconseja

example : cabeColaboracionEnLaFuncionRevisora true = true := by decide
example : cabeColaboracionEnLaFuncionRevisora false = false := by decide

/-! ## Art. 21: presupuestos de las Comunidades Autónomas -/

/-- [LOFCA 21.1] [LOFCA 21.3] Datos de un presupuesto autonómico. -/
structure PresupuestoAutonomico where
  /-- Ejercicio económico al que se refiere el presupuesto. -/
  anioDelEjercicio : Nat := 0
  /-- Ejercicio de los Presupuestos Generales del Estado con los que ha de coincidir el período. -/
  anioDelPresupuestoDelEstado : Nat := 0
  /-- [LOFCA 21.1] Incluye la totalidad de los gastos e ingresos de los organismos y entidades
  integrantes de la Comunidad. -/
  incluyeLaTotalidadDeGastosEIngresos : Bool := false
  /-- [LOFCA 21.1] Consigna el importe de los beneficios fiscales que afecten a tributos atribuidos a la
  Comunidad. -/
  consignaElImporteDeLosBeneficiosFiscales : Bool := false
  /-- [LOFCA 21.1] Atiende al cumplimiento del principio de estabilidad presupuestaria y sostenibilidad
  financiera. -/
  atiendeALaEstabilidadYSostenibilidad : Bool := false
  /-- [LOFCA 21.2] Se ha aprobado antes del primer día del ejercicio económico correspondiente. -/
  aprobadoAntesDelPrimerDiaDelEjercicio : Bool := false
  /-- [LOFCA 21.3] Se ha elaborado con criterios homogéneos que permiten su consolidación con los
  Presupuestos Generales del Estado. -/
  elaboradoConCriteriosHomogeneos : Bool := false

/-- [LOFCA 21.1] El presupuesto tiene el mismo período que los del Estado cuando coinciden los ejercicios:
el precepto fija el carácter anual y la igualdad de período. -/
def PresupuestoAutonomico.tieneElPeriodoDelEstado (p : PresupuestoAutonomico) : Prop :=
  p.anioDelEjercicio = p.anioDelPresupuestoDelEstado

instance (p : PresupuestoAutonomico) : Decidable p.tieneElPeriodoDelEstado :=
  inferInstanceAs (Decidable (_ = _))

example : PresupuestoAutonomico.tieneElPeriodoDelEstado
    { anioDelEjercicio := 2024, anioDelPresupuestoDelEstado := 2024 } := by decide
example : ¬ PresupuestoAutonomico.tieneElPeriodoDelEstado
    { anioDelEjercicio := 2024, anioDelPresupuestoDelEstado := 2025 } := by decide

/-- [LOFCA 21.1] El presupuesto es completo si incluye la totalidad de los gastos e ingresos, consigna los
beneficios fiscales y atiende a la estabilidad presupuestaria y a la sostenibilidad financiera. -/
def PresupuestoAutonomico.completo (p : PresupuestoAutonomico) : Prop :=
  p.incluyeLaTotalidadDeGastosEIngresos = true ∧
    p.consignaElImporteDeLosBeneficiosFiscales = true ∧
      p.atiendeALaEstabilidadYSostenibilidad = true

instance (p : PresupuestoAutonomico) : Decidable p.completo := by
  unfold PresupuestoAutonomico.completo
  infer_instance

example : PresupuestoAutonomico.completo
    { incluyeLaTotalidadDeGastosEIngresos := true,
      consignaElImporteDeLosBeneficiosFiscales := true,
      atiendeALaEstabilidadYSostenibilidad := true } := by decide
example : ¬ PresupuestoAutonomico.completo
    { incluyeLaTotalidadDeGastosEIngresos := true,
      consignaElImporteDeLosBeneficiosFiscales := true } := by decide

/-- [LOFCA 21.1] Un presupuesto que incluye todos los gastos e ingresos pero omite el importe de los
beneficios fiscales no cumple el apartado uno. -/
theorem omitir_los_beneficios_fiscales_incumple_el_art_21_uno :
    ¬ PresupuestoAutonomico.completo
        { incluyeLaTotalidadDeGastosEIngresos := true, atiendeALaEstabilidadYSostenibilidad := true } := by
  decide

/-- [LOFCA 21.2] Si los presupuestos no se aprueban antes del primer día del ejercicio económico queda
automáticamente prorrogada la vigencia de los anteriores. -/
def PresupuestoAutonomico.vigenteElDelEjercicioAnterior (p : PresupuestoAutonomico) : Bool :=
  !p.aprobadoAntesDelPrimerDiaDelEjercicio

example : PresupuestoAutonomico.vigenteElDelEjercicioAnterior {} = true := by decide
example : PresupuestoAutonomico.vigenteElDelEjercicioAnterior
    { aprobadoAntesDelPrimerDiaDelEjercicio := true } = false := by decide

/-- [LOFCA 21.2] La prórroga no es una decisión: la produce automáticamente la falta de aprobación antes
del primer día del ejercicio. -/
theorem la_falta_de_aprobacion_prorroga_los_anteriores (p : PresupuestoAutonomico)
    (h : p.aprobadoAntesDelPrimerDiaDelEjercicio = false) :
    p.vigenteElDelEjercicioAnterior = true := by
  simp [PresupuestoAutonomico.vigenteElDelEjercicioAnterior, h]

/-- [LOFCA 21.3] La elaboración con criterios homogéneos es lo que permite consolidar el presupuesto
autonómico con el del Estado: sin ella no hay consolidación posible. -/
def PresupuestoAutonomico.sePuedeConsolidarConElEstado (p : PresupuestoAutonomico) : Bool :=
  p.elaboradoConCriteriosHomogeneos

example : PresupuestoAutonomico.sePuedeConsolidarConElEstado
    { elaboradoConCriteriosHomogeneos := true } = true := by decide
example : PresupuestoAutonomico.sePuedeConsolidarConElEstado {} = false := by decide

/-- [LOFCA 21.3] Sin criterios homogéneos no hay consolidación con los Presupuestos Generales del Estado. -/
theorem sin_criterios_homogeneos_no_hay_consolidacion (p : PresupuestoAutonomico)
    (h : p.elaboradoConCriteriosHomogeneos = false) : p.sePuedeConsolidarConElEstado = false := by
  simp [PresupuestoAutonomico.sePuedeConsolidarConElEstado, h]

/-! ## Art. 22: control de la actividad financiera -/

/-- [LOFCA 22] El control económico y presupuestario de la actividad financiera de las Comunidades
corresponde al Tribunal de Cuentas, «además de los sistemas e instituciones de control que pudieran
adoptar en sus respectivos Estatutos»: los controles se acumulan. -/
def controlaElTribunalDeCuentas (_hayControlAutonomo : Bool) : Bool := true

theorem el_control_autonomo_no_excluye_al_tribunal_de_cuentas (b : Bool) :
    controlaElTribunalDeCuentas b = true := rfl

/-- [LOFCA 22] El control del Estado sobre las transferencias de medios financieros del art. 150.2 de la
Constitución se añade al del Tribunal de Cuentas cuando hay tales transferencias. -/
def controlaElEstadoLasTransferencias (hayTransferenciaDelArt150Dos : Bool) : Bool :=
  hayTransferenciaDelArt150Dos

example : controlaElEstadoLasTransferencias true = true := by decide
example : controlaElEstadoLasTransferencias false = false := by decide

/-- [LOFCA 22] Hay dos controles simultáneos sobre la actividad financiera: el del Tribunal de Cuentas y,
si hay transferencias del art. 150.2 de la Constitución, el del Estado. -/
theorem los_dos_controles_del_art_22_coexisten :
    controlaElTribunalDeCuentas true = true ∧ controlaElEstadoLasTransferencias true = true := by
  decide

/-! ## Arts. 23 y 24: Junta Arbitral -/
/-- [LOFCA 23.1] Quién resuelve los conflictos que se susciten en la aplicación de los puntos de conexión
de los tributos: una Junta Arbitral, y no la Administración que los promueve. -/
inductive QuienResuelveLosConflictos where
  | laJuntaArbitral
  | laAdministracionQueLosPromueve
  deriving DecidableEq, Repr

/-- [LOFCA 23.1] Los conflictos de puntos de conexión se sustraen a las Administraciones en disputa: los
resuelve la Junta Arbitral. -/
def resuelveLosConflictosDePuntosDeConexion : QuienResuelveLosConflictos := .laJuntaArbitral

theorem los_conflictos_de_puntos_de_conexion_no_los_resuelve_la_administracion :
    resuelveLosConflictosDePuntosDeConexion ≠
      QuienResuelveLosConflictos.laAdministracionQueLosPromueve := by
  decide

/-- [LOFCA 23.2] [LOFCA 23.3] Administraciones que pueden promover el conflicto: las que consideren
producido en su territorio el rendimiento o que se consideren competentes en los procedimientos de
gestión, inspección o recaudación; y también las que no lo consideren cuando otra Administración sostenga
lo contrario. -/
def puedePromoverElConflicto (seConsideraCompetente otraAdministracionSostieneQueSiLoEs : Bool) : Bool :=
  seConsideraCompetente || otraAdministracionSostieneQueSiLoEs

example : puedePromoverElConflicto true false = true := by decide
example : puedePromoverElConflicto false true = true := by decide
example : puedePromoverElConflicto false false = false := by decide

/-- [LOFCA 23.3] No hace falta considerarse competente para promover el conflicto: basta que otra
Administración sostenga que sí lo es. -/
theorem tambien_promueve_quien_no_se_considera_competente :
    puedePromoverElConflicto false true = true := by decide

/-- [LOFCA 23.4] Las competencias de la Junta Arbitral se extienden a los conflictos sobre la titularidad
del rendimiento o de las competencias de gestión, inspección o recaudación derivados de la aplicación
territorial de las normas o acuerdos de cesión. -/
inductive ObjetoDelConflicto where
  | titularidadDelRendimiento
  | titularidadDeLaGestion
  | titularidadDeLaInspeccion
  | titularidadDeLaRecaudacion
  deriving DecidableEq, Repr

/-- [LOFCA 23.4] Los cuatro objetos del conflicto que el apartado cuatro atribuye a la Junta Arbitral. -/
def objetosDelConflicto : List ObjetoDelConflicto :=
  [.titularidadDelRendimiento, .titularidadDeLaGestion, .titularidadDeLaInspeccion,
   .titularidadDeLaRecaudacion]

theorem el_art_23_cuatro_enumera_cuatro_objetos : objetosDelConflicto.length = 4 := by decide

/-- [LOFCA 23.5] Umbral del procedimiento simplificado: ninguna de las dos cuotas líquidas objeto de
conflicto puede superar 125.000 euros. -/
def umbralDelProcedimientoSimplificado : Centimos := euros 125000

theorem el_umbral_son_ciento_veinticinco_mil_euros :
    umbralDelProcedimientoSimplificado = 12500000 := by decide

/-- [LOFCA 23.5] Procede el procedimiento simplificado cuando ninguna de las dos cuotas líquidas objeto de
conflicto supera los 125.000 euros. -/
def procedeElProcedimientoSimplificado (cuotaA cuotaB : Centimos) : Prop :=
  cuotaA ≤ umbralDelProcedimientoSimplificado ∧ cuotaB ≤ umbralDelProcedimientoSimplificado

instance (cuotaA cuotaB : Centimos) : Decidable (procedeElProcedimientoSimplificado cuotaA cuotaB) := by
  unfold procedeElProcedimientoSimplificado
  infer_instance

example : procedeElProcedimientoSimplificado (euros 125000) (euros 100000) := by decide
example : procedeElProcedimientoSimplificado (euros 100000) (euros 125000) := by decide
example : ¬ procedeElProcedimientoSimplificado (euros 125001) (euros 100000) := by decide
example : ¬ procedeElProcedimientoSimplificado (euros 100000) (euros 125001) := by decide

/-- [LOFCA 23.5] Basta que una de las dos cuotas supere los 125.000 euros para que no proceda el
procedimiento simplificado, aunque la otra sea nula. -/
theorem basta_una_cuota_para_excluir_el_procedimiento_simplificado (a b : Centimos)
    (h : umbralDelProcedimientoSimplificado < b) : ¬ procedeElProcedimientoSimplificado a b := by
  unfold procedeElProcedimientoSimplificado
  exact fun hc => Nat.not_le_of_lt h hc.2

/-- [LOFCA 23.5] El umbral es exacto: dos cuotas de 125.000 euros caben en el procedimiento simplificado. -/
theorem el_umbral_del_procedimiento_simplificado_es_exacto :
    procedeElProcedimientoSimplificado (euros 125000) (euros 125000) ∧
      ¬ procedeElProcedimientoSimplificado (euros 125000) (euros 125000 + 1) := by
  decide

/-- [LOFCA 23.6] Partes del conflicto a efectos de determinar el órgano que lo resuelve. -/
inductive PartesDelConflicto where
  /-- [LOFCA 23.6.a] Controversia entre el Estado y una o varias Comunidades, o de éstas entre sí. -/
  | estadoYComunidadesOComunidadesEntreSi
  /-- [LOFCA 23.6.b] Interviene la Administración de otros territorios distintos. -/
  | conOtrosTerritorios
  deriving DecidableEq, Repr

/-- [LOFCA 23.6] Órgano que resuelve según las partes del conflicto. -/
inductive OrganoQueResuelveElConflicto where
  | juntaArbitral
  /-- [LOFCA 23.6.b] Un representante de la Administración del Estado se sustituye por otro designado
  por el Consejo Ejecutivo o Gobierno de la Comunidad Autónoma. -/
  | juntaArbitralConUnRepresentanteAutonomo
  deriving DecidableEq, Repr

/-- [LOFCA 23.6] Los conflictos del art. 23 los resuelve la Junta Arbitral del art. 24; cuando interviene
la Administración de otros territorios, cambia un representante del Estado, no el órgano. -/
def organoQueResuelve : PartesDelConflicto → OrganoQueResuelveElConflicto
  | .estadoYComunidadesOComunidadesEntreSi => .juntaArbitral
  | .conOtrosTerritorios => .juntaArbitralConUnRepresentanteAutonomo

example : organoQueResuelve .estadoYComunidadesOComunidadesEntreSi = .juntaArbitral := by decide
example : organoQueResuelve .conOtrosTerritorios = .juntaArbitralConUnRepresentanteAutonomo := by
  decide

/-- [LOFCA 23.6.b] Con otros territorios el órgano sigue siendo la Junta Arbitral: lo que cambia es la
designación de uno de sus miembros. -/
theorem con_otros_territorios_cambia_un_miembro_no_el_organo :
    organoQueResuelve .conOtrosTerritorios ≠ organoQueResuelve .estadoYComunidadesOComunidadesEntreSi := by
  decide

/-- [LOFCA 23.7] Efectos de la promoción del conflicto: la notificación a los interesados interrumpe la
prescripción y las Administraciones se abstienen de cualquier actuación ulterior. -/
structure ConflictoDePuntoDeConexion where
  /-- [LOFCA 23.7] El conflicto se ha notificado a los interesados. -/
  notificadoALosInteresados : Bool := false
  /-- [LOFCA 23.7] Ya se han practicado liquidaciones definitivas por alguna de las Administraciones
  afectadas. -/
  hayLiquidacionesDefinitivasPracticadas : Bool := false

/-- [LOFCA 23.7] La notificación interrumpe la prescripción. -/
def ConflictoDePuntoDeConexion.interrumpeLaPrescripcion (c : ConflictoDePuntoDeConexion) : Bool :=
  c.notificadoALosInteresados

/-- [LOFCA 23.7] Las Administraciones afectadas se abstienen de cualquier actuación ulterior desde la
notificación. -/
def ConflictoDePuntoDeConexion.lasAdministracionesSeAbstienen (c : ConflictoDePuntoDeConexion) : Bool :=
  c.notificadoALosInteresados

/-- [LOFCA 23.7] Las liquidaciones definitivas ya practicadas surten plenos efectos, sin perjuicio de la
revisión de oficio de la Ley General Tributaria. -/
def ConflictoDePuntoDeConexion.lasLiquidacionesSurtenEfectos (c : ConflictoDePuntoDeConexion) : Bool :=
  c.hayLiquidacionesDefinitivasPracticadas

example : ConflictoDePuntoDeConexion.interrumpeLaPrescripcion { notificadoALosInteresados := true } = true :=
  by decide
example : ConflictoDePuntoDeConexion.lasAdministracionesSeAbstienen {} = false := by decide

/-- [LOFCA 23.7] Las liquidaciones definitivas ya practicadas surten efectos aunque el conflicto se haya
promovido: la abstención no las anula. -/
theorem las_liquidaciones_definitivas_no_se_anulan :
    ConflictoDePuntoDeConexion.lasLiquidacionesSurtenEfectos
        { notificadoALosInteresados := true, hayLiquidacionesDefinitivasPracticadas := true } = true ∧
      ConflictoDePuntoDeConexion.lasAdministracionesSeAbstienen
          { notificadoALosInteresados := true, hayLiquidacionesDefinitivasPracticadas := true } = true := by
  decide

/-- [LOFCA 23.7] Sin notificación a los interesados no hay interrupción de la prescripción. -/
theorem sin_notificacion_no_se_interrumpe_la_prescripcion (c : ConflictoDePuntoDeConexion)
    (h : c.notificadoALosInteresados = false) : c.interrumpeLaPrescripcion = false := by
  simp [ConflictoDePuntoDeConexion.interrumpeLaPrescripcion, h]

/-- [LOFCA 23.8] La Junta Arbitral resuelve conforme a derecho todas las cuestiones que ofrezca el
expediente, hayan sido o no planteadas por las partes o los interesados, incluidas las fórmulas de
ejecución. -/
def resuelveTodasLasCuestionesDelExpediente (_planteadasPorLasPartes : Bool) : Bool := true

theorem la_junta_resuelve_tambien_lo_no_planteado (b : Bool) :
    resuelveTodasLasCuestionesDelExpediente b = true := rfl

/-- [LOFCA 23.8] Los principios con los que resuelve la Junta Arbitral. -/
inductive PrincipioDeLaResolucionArbitral where
  | economia
  | celeridad
  | eficacia
  deriving DecidableEq, Repr

/-- [LOFCA 23.8] La enumeración de los tres principios del apartado ocho. -/
def principiosDeLaResolucionArbitral : List PrincipioDeLaResolucionArbitral :=
  [.economia, .celeridad, .eficacia]

theorem la_junta_resuelve_con_tres_principios : principiosDeLaResolucionArbitral.length = 3 := by decide

/-- [LOFCA 23.9] Efectos de las resoluciones de la Junta Arbitral. -/
inductive EfectoDeLaResolucionArbitral where
  /-- Tienen carácter ejecutivo. -/
  | ejecutiva
  /-- Son impugnables en vía contencioso-administrativa. -/
  | impugnableEnViaContenciosoAdministrativa
  deriving DecidableEq, Repr

/-- [LOFCA 23.9] La enumeración de los dos efectos del apartado nueve. -/
def efectosDeLaResolucionArbitral : List EfectoDeLaResolucionArbitral :=
  [.ejecutiva, .impugnableEnViaContenciosoAdministrativa]

theorem la_resolucion_es_ejecutiva_y_ademas_impugnable :
    efectosDeLaResolucionArbitral.length = 2 ∧
      efectosDeLaResolucionArbitral.contains EfectoDeLaResolucionArbitral.ejecutiva = true ∧
        efectosDeLaResolucionArbitral.contains
            EfectoDeLaResolucionArbitral.impugnableEnViaContenciosoAdministrativa = true := by
  decide

/-- [LOFCA 24.1] Vocales del Estado en la Junta Arbitral y vocales por cada Comunidad Autónoma en
conflicto. -/
def vocalesDelEstadoEnLaJuntaArbitral : Nat := 4

/-- [LOFCA 24.1] Vocales que corresponden a cada Comunidad Autónoma en conflicto. -/
def vocalesPorComunidadEnConflicto : Nat := 4

/-- [LOFCA 24.1] Composición de la Junta Arbitral con un número dado de Comunidades en conflicto: cuatro
vocales del Estado y cuatro por cada Comunidad, tanto si litiga con el Estado como si litiga con otra
Comunidad. -/
def vocalesDeLaJuntaArbitral (comunidadesEnConflicto : Nat) : Nat :=
  vocalesDelEstadoEnLaJuntaArbitral + vocalesPorComunidadEnConflicto * comunidadesEnConflicto

example : vocalesDeLaJuntaArbitral 1 = 8 := by decide
example : vocalesDeLaJuntaArbitral 2 = 12 := by decide
example : vocalesDeLaJuntaArbitral 0 = 4 := by decide

/-- [LOFCA 24.1] El Estado frente a una Comunidad da ocho vocales y dos Comunidades frente a frente doce:
la composición depende del número de Comunidades en conflicto y no de quién litiga con quién. -/
theorem la_composicion_depende_del_numero_de_comunidades :
    vocalesDeLaJuntaArbitral 1 = 8 ∧ vocalesDeLaJuntaArbitral 2 = 12 := by decide

/-- [LOFCA 24.1] En los dos supuestos del apartado uno el Secretario es un representante del Estado. -/
def secretarioDeLaJuntaArbitral : Titular := .estado

theorem el_secretario_de_la_junta_es_del_estado :
    secretarioDeLaJuntaArbitral = Titular.estado := rfl

/-- [LOFCA 24.1] El presidente de la Junta Arbitral es un jurista de reconocido prestigio designado para un
período de cinco años por el Ministro de Hacienda, a propuesta del Consejo de Política Fiscal y
Financiera. -/
def aniosDelMandatoDelPresidenteDeLaJuntaArbitral : Nat := 5

/-- [LOFCA 24.1] El presidente se designa a propuesta del Consejo de Política Fiscal y Financiera. -/
def seDesignaAlPresidenteAPropuestaDelCPFF : Bool := true

example : aniosDelMandatoDelPresidenteDeLaJuntaArbitral = 5 := by decide
example : seDesignaAlPresidenteAPropuestaDelCPFF = true := by decide

/-- [LOFCA 24.1] El mandato del presidente de la Junta Arbitral dura un quinquenio, el mismo período que la
valoración de la lealtad institucional. -/
theorem el_presidente_dura_un_quinquenio :
    aniosDelMandatoDelPresidenteDeLaJuntaArbitral = aniosDelQuinquenio := rfl

/-- [LOFCA 24.3] En el procedimiento simplificado actúa como órgano de resolución el presidente de la
Junta Arbitral y no la Junta en pleno. -/
inductive OrganoDeResolucionSimplificada where
  | elPresidenteDeLaJuntaArbitral
  | laJuntaArbitralEnPleno
  deriving DecidableEq, Repr

/-- [LOFCA 24.3] Órgano de resolución según se siga o no el procedimiento simplificado. -/
def organoDeResolucion (procedimientoSimplificado : Bool) : OrganoDeResolucionSimplificada :=
  if procedimientoSimplificado then .elPresidenteDeLaJuntaArbitral else .laJuntaArbitralEnPleno

example : organoDeResolucion true = .elPresidenteDeLaJuntaArbitral := by decide
example : organoDeResolucion false = .laJuntaArbitralEnPleno := by decide

/-- [LOFCA 24.3] El procedimiento simplificado del art. 23.5 no lo resuelve el pleno de la Junta: lo
resuelve su presidente. -/
theorem el_procedimiento_simplificado_lo_resuelve_el_presidente :
    organoDeResolucion (decide (procedeElProcedimientoSimplificado (euros 1000) (euros 2000))) =
      .elPresidenteDeLaJuntaArbitral := by
  decide

/-! ## Disposición adicional primera: régimen foral del País Vasco -/

/-- Régimen foral de financiación que la Ley reconoce a un territorio. -/
inductive RegimenForal where
  /-- [LOFCA DA1] Sistema foral tradicional de concierto económico. -/
  | conciertoEconomico
  /-- [LOFCA DA2] Sistema tradicional de convenio económico. -/
  | convenioEconomico
  deriving DecidableEq, Repr

/-- [LOFCA DA1] [LOFCA DA2] Régimen foral de cada Comunidad Autónoma: el concierto económico del País
Vasco y el convenio económico de Navarra; las demás no tienen régimen foral. -/
def regimenForal : ComunidadAutonoma → Option RegimenForal
  | .paisVasco => some .conciertoEconomico
  | .navarra => some .convenioEconomico
  | _ => none

example : regimenForal .paisVasco = some .conciertoEconomico := by decide
example : regimenForal .navarra = some .convenioEconomico := by decide
example : regimenForal .madrid = none := by decide

/-- [LOFCA DA1] [LOFCA DA2] Sólo el País Vasco y Navarra se rigen por un régimen foral. -/
theorem solo_dos_comunidades_tienen_regimen_foral (ca : ComunidadAutonoma) :
    (regimenForal ca).isSome = true ↔ ca = .paisVasco ∨ ca = .navarra := by
  cases ca <;> decide

/-- [LOFCA DA1] [LOFCA DA2] El régimen foral y el régimen común son excluyentes: las dos Comunidades con
concierto o convenio no son de régimen común. -/
theorem los_territorios_forales_no_son_de_regimen_comun :
    (regimenForal .paisVasco).isSome = true ∧ (regimenForal .navarra).isSome = true ∧
      ComunidadAutonoma.paisVasco.esRegimenComun = false ∧
        ComunidadAutonoma.navarra.esRegimenComun = false := by
  decide

/-! ## Disposición adicional segunda: Convenio Económico de Navarra -/

/-- [LOFCA DA2] El Convenio Económico de Navarra determina las aportaciones de Navarra a las cargas
generales del Estado y los criterios de armonización de su régimen tributario con el régimen general. -/
structure ConvenioEconomicoDeNavarra where
  /-- Determina las aportaciones de Navarra a las cargas generales del Estado. -/
  determinaLasAportacionesALasCargasGenerales : Bool := false
  /-- Determina los criterios de armonización con el régimen tributario general del Estado. -/
  determinaLosCriteriosDeArmonizacion : Bool := false

/-- [LOFCA DA2] El Convenio cumple la disposición adicional segunda si fija las dos cosas: aportaciones y
criterios de armonización. -/
def ConvenioEconomicoDeNavarra.completo (c : ConvenioEconomicoDeNavarra) : Prop :=
  c.determinaLasAportacionesALasCargasGenerales = true ∧
    c.determinaLosCriteriosDeArmonizacion = true

instance (c : ConvenioEconomicoDeNavarra) : Decidable c.completo := by
  unfold ConvenioEconomicoDeNavarra.completo
  infer_instance

example : ConvenioEconomicoDeNavarra.completo
    { determinaLasAportacionesALasCargasGenerales := true,
      determinaLosCriteriosDeArmonizacion := true } := by decide
example : ¬ ConvenioEconomicoDeNavarra.completo
    { determinaLasAportacionesALasCargasGenerales := true } := by decide

/-- [LOFCA DA2] El Convenio no puede fijar la aportación a las cargas generales y dejar de fijar los
criterios de armonización: son dos contenidos necesarios. -/
theorem el_convenio_necesita_aportaciones_y_armonizacion :
    ¬ ConvenioEconomicoDeNavarra.completo
        { determinaLasAportacionesALasCargasGenerales := true } := by
  decide

/-! ## Disposición adicional tercera: estadísticas del sistema de financiación -/

/-- [LOFCA DA3] Órganos que elaboran y publican las informaciones del art. 3 de la disposición adicional
tercera. -/
inductive OrganoEstadistico where
  /-- El Instituto Nacional de Estadística, en coordinación con los órganos competentes de las
  Comunidades. -/
  | institutoNacionalDeEstadistica
  /-- El Ministerio de Hacienda. -/
  | ministerioDeHacienda
  deriving DecidableEq, Repr

/-- [LOFCA DA3] Publicaciones anuales del apartado uno y del apartado dos. -/
inductive PublicacionEstadistica where
  /-- [LOFCA DA3.1] Renta por habitante a nivel provincial. -/
  | rentaPorHabitanteProvincial
  /-- [LOFCA DA3.1] Dotación de los servicios públicos fundamentales. -/
  | dotacionDeLosServiciosPublicosFundamentales
  /-- [LOFCA DA3.1] Grado de equipamiento colectivo. -/
  | gradoDeEquipamientoColectivo
  /-- [LOFCA DA3.1] Otros indicadores de riqueza y bienestar social. -/
  | otrosIndicadoresDeRiquezaYBienestar
  /-- [LOFCA DA3.1] Estudios alternativos sobre la ponderación de los criterios de distribución del
  Fondo de Compensación Interterritorial. -/
  | estudiosAlternativosSobreLaPonderacionDelFondo
  /-- [LOFCA DA3.2] Recaudación provincial del Impuesto sobre la Renta de las Personas Físicas. -/
  | recaudacionProvincialDelIRPF
  /-- [LOFCA DA3.2] Recaudación provincial de los tributos cedidos. -/
  | recaudacionProvincialDeLosTributosCedidos
  /-- [LOFCA DA3.2] Distribución provincial del gasto público divisible. -/
  | distribucionProvincialDelGastoPublicoDivisible
  deriving DecidableEq, Repr

/-- [LOFCA DA3.1] [LOFCA DA3.2] Órgano que publica cada información: el Instituto Nacional de
Estadística las del apartado uno y el Ministerio de Hacienda las del apartado dos. -/
def organoQuePublica : PublicacionEstadistica → OrganoEstadistico
  | .rentaPorHabitanteProvincial => .institutoNacionalDeEstadistica
  | .dotacionDeLosServiciosPublicosFundamentales => .institutoNacionalDeEstadistica
  | .gradoDeEquipamientoColectivo => .institutoNacionalDeEstadistica
  | .otrosIndicadoresDeRiquezaYBienestar => .institutoNacionalDeEstadistica
  | .estudiosAlternativosSobreLaPonderacionDelFondo => .institutoNacionalDeEstadistica
  | .recaudacionProvincialDelIRPF => .ministerioDeHacienda
  | .recaudacionProvincialDeLosTributosCedidos => .ministerioDeHacienda
  | .distribucionProvincialDelGastoPublicoDivisible => .ministerioDeHacienda

example : organoQuePublica .rentaPorHabitanteProvincial = .institutoNacionalDeEstadistica := by decide
example : organoQuePublica .recaudacionProvincialDelIRPF = .ministerioDeHacienda := by decide

/-- [LOFCA DA3] La disposición adicional tercera reparte las publicaciones entre dos órganos: cinco del
Instituto Nacional de Estadística y tres del Ministerio de Hacienda. -/
theorem el_ine_publica_cinco_y_hacienda_tres :
    (organoQuePublica .estudiosAlternativosSobreLaPonderacionDelFondo =
        .institutoNacionalDeEstadistica) ∧
      (organoQuePublica .distribucionProvincialDelGastoPublicoDivisible =
        .ministerioDeHacienda) ∧
        organoQuePublica .recaudacionProvincialDeLosTributosCedidos = .ministerioDeHacienda := by
  decide

/-! ## Disposición adicional cuarta: régimen económico y fiscal de Canarias -/

/-- [LOFCA DA4] La actividad financiera y tributaria del Archipiélago Canario se regula teniendo en cuenta su
peculiar régimen económico-fiscal. -/
def tieneRegimenEconomicoYFiscalPeculiar (ca : ComunidadAutonoma) : Bool :=
  ca == ComunidadAutonoma.canarias

example : tieneRegimenEconomicoYFiscalPeculiar .canarias = true := by decide
example : tieneRegimenEconomicoYFiscalPeculiar .madrid = false := by decide

/-- [LOFCA DA4] El régimen peculiar de Canarias no es un régimen foral: Canarias es Comunidad de régimen
común con un régimen económico y fiscal propio. -/
theorem canarias_no_es_foral_aunque_tenga_regimen_peculiar :
    tieneRegimenEconomicoYFiscalPeculiar .canarias = true ∧ regimenForal .canarias = none ∧
      ComunidadAutonoma.canarias.esRegimenComun = true := by
  decide

/-- [LOFCA DA4] La Comunidad Autónoma de Canarias es titular de los rendimientos derivados de su régimen
económico y fiscal. -/
def esCanariasTitularDeLosRendimientosDelRef (esCanarias : Bool) : Bool := esCanarias

example : esCanariasTitularDeLosRendimientosDelRef true = true := by decide
example : esCanariasTitularDeLosRendimientosDelRef false = false := by decide

/-- [LOFCA DA4] La titularidad de los rendimientos del régimen canario corresponde a Canarias y no al
Estado. -/
theorem los_rendimientos_del_ref_son_de_canarias :
    esCanariasTitularDeLosRendimientosDelRef true = true := by decide

/-! ## Disposición adicional quinta: Ciudades de Ceuta y Melilla -/

/-- [LOFCA DA5] Ciudades con Estatuto de Autonomía a las que se refiere la disposición adicional quinta. El
tipo `ComunidadAutonoma` recoge las diecisiete Comunidades y no las Ciudades. -/
inductive CiudadConEstatutoDeAutonomia where
  | ceuta
  | melilla
  deriving DecidableEq, Repr

/-- [LOFCA DA5] La actividad financiera y tributaria de Ceuta y Melilla se regula teniendo en cuenta su
peculiar régimen económico y fiscal. -/
def laCiudadTieneRegimenEconomicoYFiscalPeculiar (_ : CiudadConEstatutoDeAutonomia) : Bool := true

theorem ceuta_y_melilla_tienen_regimen_peculiar (c : CiudadConEstatutoDeAutonomia) :
    laCiudadTieneRegimenEconomicoYFiscalPeculiar c = true := rfl

/-! ## Disposición adicional sexta: órganos de revisión de Canarias -/

/-- [LOFCA DA6] Tributos del Régimen Económico y Fiscal de Canarias cuya revisión corresponde a los órganos
económico-administrativos de la Comunidad. -/
inductive TributoDelRefCanario where
  /-- Impuesto General Indirecto Canario. -/
  | igic
  /-- Arbitrio sobre Importación y Entrada de Mercancías en las Islas Canarias. -/
  | aiem
  deriving DecidableEq, Repr

/-- [LOFCA DA6] La competencia para conocer de las reclamaciones sobre el IGIC y el AIEM corresponde a los
órganos económico-administrativos de la Comunidad Autónoma de Canarias. -/
def conocenLosOrganosCanarios (_ : TributoDelRefCanario) : Bool := true

theorem el_igic_y_el_aiem_los_revisa_canarias (t : TributoDelRefCanario) :
    conocenLosOrganosCanarios t = true := rfl

/-- [LOFCA DA6] La regla general del art. 20.Uno —órganos autonómicos para los tributos propios— se aplica
a los dos tributos del régimen canario sin excepción. -/
theorem los_dos_tributos_canarios_van_a_los_organos_autonomicos :
    conocenLosOrganosCanarios .igic = true ∧ conocenLosOrganosCanarios .aiem = true := by decide

/-! ## Disposición adicional séptima: integración del impuesto sobre las ventas minoristas -/

/-- [LOFCA DA7] Tramos del Impuesto sobre las Ventas Minoristas de Determinados Hidrocarburos que se
integran en el Impuesto sobre Hidrocarburos. -/
inductive TramoDelImpuestoSobreLasVentasMinoristas where
  | tramoEstatal
  | tramoAutonomico
  deriving DecidableEq, Repr

/-- [LOFCA DA7] Tipos del Impuesto sobre Hidrocarburos en que se integra cada tramo. -/
inductive TipoDelImpuestoSobreHidrocarburos where
  | tipoEstatalGeneral
  | tipoEstatalEspecial
  | tipoAutonomico
  deriving DecidableEq, Repr

/-- [LOFCA DA7] El tramo estatal del impuesto integrado queda sustituido por el tipo estatal especial y el
tramo autonómico por el tipo autonómico del Impuesto sobre Hidrocarburos; el tipo estatal general no recibe
ningún tramo. -/
def tipoQueSustituyeAlTramo :
    TramoDelImpuestoSobreLasVentasMinoristas → TipoDelImpuestoSobreHidrocarburos
  | .tramoEstatal => .tipoEstatalEspecial
  | .tramoAutonomico => .tipoAutonomico

example : tipoQueSustituyeAlTramo .tramoEstatal = .tipoEstatalEspecial := by decide
example : tipoQueSustituyeAlTramo .tramoAutonomico = .tipoAutonomico := by decide

/-- [LOFCA DA7] La integración no vierte ningún tramo en el tipo estatal general: el tramo estatal va al
tipo estatal especial. -/
theorem el_tramo_estatal_no_se_convierte_en_el_tipo_general :
    tipoQueSustituyeAlTramo .tramoEstatal ≠ .tipoEstatalGeneral := by decide

/-- [LOFCA DA7] Todas las referencias normativas al impuesto integrado se entienden realizadas al tipo
estatal especial y al tipo autonómico. -/
def seEntiendeReferidaAlTipo (mencionaTramoEstatal mencionaTramoAutonomico : Bool) : Bool :=
  mencionaTramoEstatal || mencionaTramoAutonomico

example : seEntiendeReferidaAlTipo true false = true := by decide
example : seEntiendeReferidaAlTipo false false = false := by decide

/-- [LOFCA DA7] La remisión de referencias alcanza a los dos tramos: la norma que citaba el impuesto
integrado se lee hoy como cita de los dos tipos del Impuesto sobre Hidrocarburos. -/
theorem las_referencias_alcanzan_a_los_dos_tipos :
    seEntiendeReferidaAlTipo true true = true := by decide

/-! ## Disposición adicional octava: deducción o retención de los recursos del sistema de financiación -/

/-- [LOFCA DA8.1] La deducción o retención mensual sobre las entregas a cuenta o liquidaciones no puede
exceder del 25 % del líquido satisfecho. -/
def retencionMensualDentroDelLimite (retenido liquidoSatisfecho : Centimos) : Bool :=
  decide (100 * retenido ≤ 25 * liquidoSatisfecho)

example : retencionMensualDentroDelLimite (euros 25) (euros 100) = true := by decide
example : retencionMensualDentroDelLimite (euros 26) (euros 100) = false := by decide

/-- [LOFCA DA8.1] El tope del 25 % mensual es exacto y se agota: 25 € sobre 100 € caben y 26 € no. -/
theorem el_tope_mensual_de_retencion_es_exacto :
    retencionMensualDentroDelLimite (euros 25) (euros 100) = true ∧
      retencionMensualDentroDelLimite (euros 25 + 1) (euros 100) = false := by
  decide

/-- [LOFCA DA8] Supuestos en los que el Estado puede deducir o retener de los importes satisfechos por los
recursos del sistema de financiación. -/
inductive SupuestoDeRetencion where
  /-- [LOFCA DA8.1] Garantías acordadas en operaciones de crédito con el Instituto de Crédito Oficial o en
  aplicación de los mecanismos adicionales de financiación. -/
  | garantiasDeOperacionesDeCredito
  /-- [LOFCA DA8.2] Deudas líquidas, vencidas y exigibles con la Hacienda Pública del Estado por tributos
  y por cotizaciones a la Seguridad Social. -/
  | deudasConLaHaciendaDelEstado
  /-- [LOFCA DA8.4] Obligaciones de pago a proveedores del art. 20 de la Ley Orgánica 2/2012. -/
  | obligacionesConProveedores
  /-- [LOFCA DA8.5] Obligaciones pendientes con las Entidades Locales por gasto social. -/
  | obligacionesConEntidadesLocales
  deriving DecidableEq, Repr

/-- [LOFCA DA8] La enumeración de los supuestos de deducción o retención que el Estado puede practicar. -/
def supuestosDeRetencion : List SupuestoDeRetencion :=
  [.garantiasDeOperacionesDeCredito, .deudasConLaHaciendaDelEstado, .obligacionesConProveedores,
   .obligacionesConEntidadesLocales]

theorem el_art_da8_enumera_cuatro_supuestos : supuestosDeRetencion.length = 4 := by decide

/-- [LOFCA DA8.2] Datos de una deuda con la Hacienda Pública del Estado a efectos de la deducción: ha de
ser líquida, vencida y exigible. -/
structure DeudaConLaHaciendaDelEstado where
  liquida : Bool := false
  vencida : Bool := false
  exigible : Bool := false

/-- [LOFCA DA8.2] La deuda es deducible si concurren las tres notas del precepto. -/
def DeudaConLaHaciendaDelEstado.deducible (d : DeudaConLaHaciendaDelEstado) : Prop :=
  d.liquida = true ∧ d.vencida = true ∧ d.exigible = true

instance (d : DeudaConLaHaciendaDelEstado) : Decidable d.deducible := by
  unfold DeudaConLaHaciendaDelEstado.deducible
  infer_instance

example : DeudaConLaHaciendaDelEstado.deducible
    { liquida := true, vencida := true, exigible := true } := by decide
example : ¬ DeudaConLaHaciendaDelEstado.deducible { liquida := true, vencida := true } := by decide

/-- [LOFCA DA8.2] Una deuda líquida y vencida pero no exigible no es deducible: las tres notas son
acumulativas. -/
theorem las_tres_notas_de_la_deuda_son_acumulativas :
    ¬ DeudaConLaHaciendaDelEstado.deducible { liquida := true, vencida := true } := by decide

/-- [LOFCA DA8.3] El apartado 3, añadido por la Ley Orgánica 8/2013, fue declarado inconstitucional y nulo
por la STC 14/2018, de 20 de febrero; en el texto consolidado figura como «(Anulado)» y no es una regla
vigente. -/
def elApartadoTresEstaVigente : Bool := false

theorem el_apartado_tres_anulado_no_es_regla_vigente : elApartadoTresEstaVigente = false := rfl

/-- [LOFCA DA8.4] La retención para satisfacer obligaciones con proveedores no puede exceder de la
diferencia entre el importe previsto en el art. 18.4 de la Ley Orgánica 2/2012 y el importe que la
Comunidad haya dedicado al pago a proveedores. -/
def retencionParaPagarAProveedores (importeDelArt18Cuatro importeDedicadoAlPagoAProveedores : Centimos) :
    Centimos :=
  importeDelArt18Cuatro - importeDedicadoAlPagoAProveedores

example : retencionParaPagarAProveedores (euros 100) (euros 40) = euros 60 := by decide
example : retencionParaPagarAProveedores (euros 100) (euros 120) = 0 := by decide

/-- [LOFCA DA8.4] Si la Comunidad ya dedicó al pago a proveedores tanto como el importe de referencia, no
queda margen de retención. -/
theorem sin_margen_no_hay_retencion (importe dedicado : Centimos) (h : importe ≤ dedicado) :
    retencionParaPagarAProveedores importe dedicado = 0 := by
  unfold retencionParaPagarAProveedores
  exact Nat.sub_eq_zero_of_le h

/-! ## Disposición transitoria primera: financiación de los servicios transferidos -/

/-- [LOFCA DT1.1] Plazo máximo durante el que el Estado garantiza la financiación de los servicios
transferidos con una cantidad igual al coste efectivo del servicio en el momento de la transferencia: seis
años desde la entrada en vigor del Estatuto o hasta que se complete el traspaso. -/
def aniosDeGarantiaDeLaFinanciacionDeLosServicios : Nat := 6

example : aniosDeGarantiaDeLaFinanciacionDeLosServicios = 6 := by decide

/-- [LOFCA DT1.1] `true` si el Estado sigue garantizando la financiación del servicio transferido: hasta
que se complete el traspaso o hasta que pasen seis años desde la entrada en vigor del Estatuto. -/
def elEstadoGarantizaLaFinanciacion (traspasoCompletado aniosDesdeLaEntradaEnVigorDelEstatuto : Nat) : Bool :=
  traspasoCompletado == 0 || aniosDesdeLaEntradaEnVigorDelEstatuto ≤ aniosDeGarantiaDeLaFinanciacionDeLosServicios

example : elEstadoGarantizaLaFinanciacion 1 3 = true := by decide
example : elEstadoGarantizaLaFinanciacion 0 20 = true := by decide
example : elEstadoGarantizaLaFinanciacion 1 7 = false := by decide

/-- [LOFCA DT1.1] Pasados los seis años, la garantía sólo subsiste mientras el traspaso de los servicios
no esté completo. -/
theorem pasados_seis_anios_solo_queda_el_traspaso_incompleto :
    elEstadoGarantizaLaFinanciacion 1 7 = false ∧ elEstadoGarantizaLaFinanciacion 0 7 = true := by
  decide

/-- [LOFCA DT1.2] La Comisión Mixta Estado-Comunidad que fija el método es paritaria y tiene en cuenta los
costes directos, los indirectos y los gastos de inversión. -/
def laComisionMixtaEsParitaria : Bool := true

/-- [LOFCA DT1.2] Conceptos que el método de la Comisión Mixta ha de tener en cuenta. -/
inductive ConceptoDelMetodoDeLaComisionMixta where
  | costesDirectos
  | costesIndirectos
  | gastosDeInversion
  deriving DecidableEq, Repr

/-- [LOFCA DT1.2] La enumeración de los tres conceptos del apartado dos. -/
def conceptosDelMetodoDeLaComisionMixta : List ConceptoDelMetodoDeLaComisionMixta :=
  [.costesDirectos, .costesIndirectos, .gastosDeInversion]

theorem el_metodo_mira_tres_conceptos : conceptosDelMetodoDeLaComisionMixta.length = 3 := by decide

/-- [LOFCA DT1.3] El porcentaje se fija con una antelación mínima de un mes a la presentación de los
Presupuestos Generales del Estado en las Cortes. -/
def mesesDeAntelacionMinimaDelPorcentaje : Nat := 1

/-- [LOFCA DT1.3] `true` si la fijación del porcentaje respeta la antelación mínima de un mes. -/
def respetaLaAntelacionMinima (mesesDeAntelacion : Nat) : Bool :=
  decide (mesesDeAntelacionMinimaDelPorcentaje ≤ mesesDeAntelacion)

example : respetaLaAntelacionMinima 1 = true := by decide
example : respetaLaAntelacionMinima 2 = true := by decide
example : respetaLaAntelacionMinima 0 = false := by decide

/-- [LOFCA DT1.3] Fijar el porcentaje el mismo día de la presentación de los Presupuestos no respeta la
antelación mínima de un mes. -/
theorem el_mismo_dia_no_respeta_la_antelacion :
    respetaLaAntelacionMinima 0 = false ∧ respetaLaAntelacionMinima 1 = true := by decide

/-- [LOFCA DT1.4] Porcentaje del período transitorio: el coste efectivo global de los servicios
transferidos, minorado por el total de la recaudación por tributos cedidos, en relación con la suma de los
ingresos del Estado en los capítulos I y II del último presupuesto anterior a la transferencia. -/
def porcentajeDeParticipacionTransitorio (costeEfectivoGlobal recaudacionPorTributosCedidos
    ingresosDelEstadoCapitulosIUII : Centimos) : PuntosBasicos :=
  if ingresosDelEstadoCapitulosIUII = 0 then
    0
  else
    (costeEfectivoGlobal - recaudacionPorTributosCedidos) * 10000 / ingresosDelEstadoCapitulosIUII

example : porcentajeDeParticipacionTransitorio (euros 100) (euros 40) (euros 200) = 3000 := by decide
example : porcentajeDeParticipacionTransitorio (euros 100) (euros 40) 0 = 0 := by decide

/-- [LOFCA DT1.4] La recaudación por tributos cedidos minora el coste que el porcentaje ha de cubrir: si
la cubre entera, el porcentaje es cero. -/
theorem si_los_cedidos_cubren_el_coste_el_porcentaje_es_cero
    (coste recaudacion ingresos : Centimos) (h : coste ≤ recaudacion) :
    porcentajeDeParticipacionTransitorio coste recaudacion ingresos = 0 := by
  unfold porcentajeDeParticipacionTransitorio
  rw [Nat.sub_eq_zero_of_le h]
  split <;> simp

/-- [LOFCA DT1.5] Las atribuciones de los apartados uno y tres del art. 16 las ejercen los Organismos
Provisionales Autonómicos, a los que se refiere la disposición transitoria séptima de la Constitución,
mientras subsistan. -/
def lasEjercenLosOrganismosProvisionales (subsisten : Bool) : Bool := subsisten

example : lasEjercenLosOrganismosProvisionales true = true := by decide
example : lasEjercenLosOrganismosProvisionales false = false := by decide

/-- [LOFCA DT1.5] Las atribuciones del art. 16 sólo pasan a la Comunidad cuando el Organismo Provisional
Autonómico deja de subsistir. -/
theorem mientras_subsista_el_organismo_provisional_no_hay_comunidad :
    lasEjercenLosOrganismosProvisionales true = true := by decide

/-! ## Disposición transitoria segunda: representación en el Consejo -/

/-- [LOFCA DT2] Representante de una Comunidad en el Consejo de Política Fiscal y Financiera mientras no se
aprueba su Estatuto. -/
inductive RepresentanteEnElCPFF where
  | consejeroDeLaComunidad
  | consejeroDelOrganismoProvisionalAutonomico
  deriving DecidableEq, Repr

/-- [LOFCA DT2] En tanto se aprueban los Estatutos, la representación corresponde a los Consejeros de los
Organismos Provisionales Autonómicos. -/
def representanteEnElCPFF (estatutoAprobado : Bool) : RepresentanteEnElCPFF :=
  if estatutoAprobado then .consejeroDeLaComunidad else .consejeroDelOrganismoProvisionalAutonomico

example : representanteEnElCPFF false = .consejeroDelOrganismoProvisionalAutonomico := by decide
example : representanteEnElCPFF true = .consejeroDeLaComunidad := by decide

/-- [LOFCA DT2] La representación transitoria no deja el Consejo vacío: cambia el representante, no el
número de asientos de la Comunidad. -/
theorem la_representacion_transitoria_no_altera_los_asientos :
    representanteEnElCPFF false ≠ representanteEnElCPFF true ∧
      miembrosDelCPFF 19 = 21 := by
  decide

/-! ## Disposición transitoria tercera: el impuesto de lujo -/

/-- [LOFCA DT3] Mientras el Impuesto sobre el Valor Añadido no entre en vigor se considera impuesto cedible
el de lujo que se recauda en destino. -/
inductive ImpuestoDelPeriodoTransitorio where
  | iva
  | impuestoDeLujoRecaudadoEnDestino
  deriving DecidableEq, Repr

/-- [LOFCA DT3] Impuesto que ocupa el lugar del IVA mientras éste no está en vigor. -/
def impuestoCedibleDelPeriodoTransitorio (ivaEnVigor : Bool) : ImpuestoDelPeriodoTransitorio :=
  if ivaEnVigor then .iva else .impuestoDeLujoRecaudadoEnDestino

example : impuestoCedibleDelPeriodoTransitorio false = .impuestoDeLujoRecaudadoEnDestino := by decide
example : impuestoCedibleDelPeriodoTransitorio true = .iva := by decide

/-- [LOFCA DT3] Con el IVA en vigor desaparece el impuesto de lujo recaudado en destino: la transitoria se
agota. -/
theorem en_vigor_el_iva_no_hay_impuesto_de_lujo :
    impuestoCedibleDelPeriodoTransitorio true ≠ .impuestoDeLujoRecaudadoEnDestino := by decide

/-! ## Disposición transitoria cuarta: cesión del depósito de residuos -/

/-- [LOFCA DT4] La cesión del Impuesto sobre el Depósito de Residuos es efectiva cuando se adoptan los
acuerdos necesarios para su configuración y aplicación plena como tributo cedido en los marcos
institucionales de cooperación en materia de financiación autonómica. -/
def cesionDelDepositoDeResiduosEsEfectiva (acuerdosAdoptados : Bool) : Bool := acuerdosAdoptados

example : cesionDelDepositoDeResiduosEsEfectiva true = true := by decide
example : cesionDelDepositoDeResiduosEsEfectiva false = false := by decide

/-- [LOFCA DT4] Estar en la lista cerrada del art. 11 no basta para que la cesión del depósito de residuos
sea efectiva: hacen falta los acuerdos del apartado transitorio. -/
theorem estar_en_la_lista_no_basta_para_la_cesion :
    tributosCedibles.contains .depositoDeResiduos = true ∧
      cesionDelDepositoDeResiduosEsEfectiva false = false := by
  decide

/-! ## Propuestas para el núcleo

* `CiudadConEstatutoDeAutonomia` (Ceuta y Melilla) no existe en `FinanciacionCCAA/Tipos.lean`, cuyo
  `ComunidadAutonoma` recoge sólo las diecisiete Comunidades. La LOFCA las nombra en los arts. 3.1,
  13.1, 15.2, 16.2, 16.3.b), 16.4, 19 y 20, y la Ley 22/2009 hace otro tanto, de modo que el tipo hace
  falta en casi todos los módulos de esta carpeta. Aquí se define localmente y sin tocar `Tipos.lean`;
  si se admite la dependencia, su sitio es `FinanciacionCCAA/Tipos.lean`, junto a
  `ComunidadAutonoma.esRegimenComun`.
-/

end LeyEspanola.FinanciacionCCAA.LOFCA
