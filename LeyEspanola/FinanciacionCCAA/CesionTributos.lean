import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# Título III de la Ley 22/2009: cesión de tributos del Estado a las Comunidades Autónomas

Formaliza el **Título III (arts. 25 a 60)** de la **Ley 22/2009, de 18 de diciembre**, por la que se
regula el sistema de financiación de las Comunidades Autónomas de régimen común y Ciudades con
Estatuto de Autonomía (`fuentes/es/BOE-A-2009-20375.md`, texto consolidado a 29/07/2022).

## Lo que se formaliza

* Los tributos cedidos y el efecto de su reforma o supresión por el Estado ([Ley22/2009 25.1],
  [Ley22/2009 25.2]); qué parte del rendimiento se cede a cada uno ([Ley22/2009 26.1]), los
  componentes de la parte cedida de la deuda tributaria del IRPF y de los impuestos sobre consumos
  específicos ([Ley22/2009 26.2]) y el porcentaje cedido de cada tributo ([Ley22/2009 35.1] a
  [Ley22/2009 43.1]).
* La normativa aplicable ([Ley22/2009 27.1]) y el límite de los efectos fiscales indirectos de las
  normas autonómicas ([Ley22/2009 27.2]).
* La residencia habitual de las personas físicas ([Ley22/2009 28.1]): período de permanencia por
  tributo (período impositivo en el IRPF, cinco años en el ISD, año anterior en el ITP y AJD y en el
  IEDMT), presunción de la vivienda habitual, principal centro de intereses y última residencia
  declarada; la residencia en el IP ([Ley22/2009 28.2]); las autoliquidaciones complementarias por
  cambio de residencia y su plazo de presentación ([Ley22/2009 28.3]); el cambio de residencia sin efecto y
  la presunción de los tres años ([Ley22/2009 28.4]); los ciento ochenta y tres días ([Ley22/2009 28.5]) y
  la presunción familiar ([Ley22/2009 28.6]).
* El domicilio fiscal de las personas jurídicas ([Ley22/2009 29]).
* Los puntos de conexión por tributo: IRPF ([Ley22/2009 30.1], [Ley22/2009 30.2],
  [Ley22/2009 30.3]), IP ([Ley22/2009 31.1], [Ley22/2009 31.2]), ISD ([Ley22/2009 32.1] a
  [Ley22/2009 32.5]), ITP y AJD ([Ley22/2009 33.1], [Ley22/2009 33.2]), juego ([Ley22/2009 34.1] a
  [Ley22/2009 34.3]), IVA ([Ley22/2009 35.1], [Ley22/2009 35.2]), los seis impuestos especiales de
  fabricación ([Ley22/2009 36.1] a [Ley22/2009 41.2]), electricidad ([Ley22/2009 42.1],
  [Ley22/2009 42.2]), medios de transporte ([Ley22/2009 43.1] a [Ley22/2009 43.3]), el tipo
  autonómico de hidrocarburos ([Ley22/2009 44]) y el depósito de residuos ([Ley22/2009 44 bis.1],
  [Ley22/2009 44 bis.2]).
* El alcance de las competencias normativas: titularidad estatal y deber de inspección
  ([Ley22/2009 45.1], [Ley22/2009 45.2]); IRPF ([Ley22/2009 46.1] a [Ley22/2009 46.5]); IP
  ([Ley22/2009 47.1], [Ley22/2009 47.2]); ISD ([Ley22/2009 48.1], [Ley22/2009 48.2]); ITP y AJD
  ([Ley22/2009 49.1], [Ley22/2009 49.2]); juego ([Ley22/2009 50.1], [Ley22/2009 50.2]); medios de
  transporte ([Ley22/2009 51]); hidrocarburos ([Ley22/2009 52.1] a [Ley22/2009 52.3]); residuos
  ([Ley22/2009 52 bis.1], [Ley22/2009 52 bis.2]); y la suplencia de la normativa estatal
  ([Ley22/2009 53]).
* La delegación de la aplicación ([Ley22/2009 54.1] a [Ley22/2009 54.3]), de la gestión
  ([Ley22/2009 55.1] a [Ley22/2009 55.5]), de la recaudación ([Ley22/2009 56.1] a
  [Ley22/2009 56.3]), la organización de los servicios de recaudación ([Ley22/2009 57.1] a
  [Ley22/2009 57.3]), la inspección ([Ley22/2009 58.1] a [Ley22/2009 58.3]), la revisión en vía
  administrativa ([Ley22/2009 59.1] a [Ley22/2009 59.3]) y la intervención y contabilidad
  ([Ley22/2009 60.1], [Ley22/2009 60.2]).

## Simplificaciones

* Los índices de consumo, de entregas y de ventas a expendedurías que sirven de punto de conexión al
  IVA y a los impuestos especiales se reciben como dato en puntos básicos ya certificado por el
  organismo que el precepto designa (INE, Ministerio de Industria, Comisionado para el Mercado de
  Tabacos); no se recalcula la ponderación por tipos impositivos.
  Caso: con un índice de consumo del 30 % sobre una recaudación estatal de 1.000 €, el IVA cedido a
  la Comunidad es 150 € (el 50 % de los 300 € imputados por consumo), no 500 €.
  Fuente: Ley 22/2009, arts. 35.2, 36.2 a 39.2, 40.2, 41.2 y 42.2 (BOE-A-2009-20375).
* La delegación de la aplicación se modela tributo a tributo, sin identificar los órganos estatales
  concretos del art. 54.2 («los órganos estatales que tengan atribuidas las funciones respectivas»).
  Caso: en el IRPF el modelo responde «no delegada» sin nombrar la Agencia Estatal de Administración
  Tributaria.
  Fuente: Ley 22/2009, art. 54.2 (BOE-A-2009-20375).
* En el reparto del rendimiento de una concesión que supera el ámbito de una Comunidad sólo se
  modela la regla cuantificada del art. 33.2.2.º C 6.ª (media aritmética de los porcentajes de
  población y superficie en las concesiones de explotación de servicios); la proporción a la
  extensión y al importe estimado de las obras se deja como dato.
  Caso: una concesión de servicios con el 60 % de la población y el 20 % de la superficie de las
  Comunidades implicadas se imputa al 40 % a la Comunidad considerada.
  Fuente: Ley 22/2009, art. 33.2.2.º C 6.ª, párrafos 3.º a 5.º (BOE-A-2009-20375).
* La base imponible del IRPF que decide el principal centro de intereses del art. 28.1.2.º se recibe
  ya localizada por Comunidad y componente de renta; la localización de cada componente (centro de
  trabajo, situación de los inmuebles, centro de gestión) se modela como el dato que la fija.
  Caso: 20.000 € de rendimientos de trabajo en Madrid y 8.000 € de actividades económicas en
  Galicia sitúan el centro de intereses en Madrid.
  Fuente: Ley 22/2009, art. 28.1.2.º a), b) y c) (BOE-A-2009-20375).
* La base imponible del IRPF que compara la letra a) del art. 28.4 se recibe ya individualizada: la regla
  del párrafo 2.º de esa letra —en caso de tributación conjunta se determina de acuerdo con las normas de
  individualización— se aplica al obtener el dato y no se recalcula en el modelo.
  Caso: una unidad familiar que tributa conjuntamente y cuya base imponible conjunta sube un 60 %, pero
  que individualizada sólo sube un 40 %, no cumple la letra a) del art. 28.4 y no se presume que haya
  existido cambio.
  Fuente: Ley 22/2009, art. 28.4.a), párrafo 2.º (BOE-A-2009-20375).

## Interpretaciones

* El art. 28.1.1.º no dice qué ocurre cuando el cómputo de días no arroja una mayoría única; la
  presunción del párrafo 3.º («salvo prueba en contrario, se considerará que una persona física
  permanece en el territorio de una Comunidad Autónoma cuando en dicho territorio radique su vivienda
  habitual») se aplica como criterio de cierre de ese empate, y sólo si no hay prueba en contrario.
  Caso: quien pasa 100 días en Aragón y 100 en Cataluña, con vivienda habitual en Aragón y sin prueba
  en contrario, se tiene por residente en Aragón.
  Fuente: Ley 22/2009, art. 28.1.1.º, párrafo 3.º (BOE-A-2009-20375).
* El art. 28.1.2.º no resuelve el empate entre dos Comunidades en la mayor parte de la base
  imponible; el modelo devuelve «indeterminada» y pasa al criterio 3.º del art. 28.1.
  Caso: 20.000 € de rendimientos de trabajo en Madrid y 20.000 € de actividades económicas en
  Galicia: el modelo no localiza la residencia por el centro de intereses y acude a la última
  residencia declarada a efectos del IRPF.
  Fuente: Ley 22/2009, art. 28.1.2.º y 28.1.3.º (BOE-A-2009-20375).
* El art. 25.1.o) sigue enumerando el Impuesto sobre las Ventas Minoristas de Determinados
  Hidrocarburos, pero la disposición transitoria séptima de la propia Ley declara su supresión y la
  sustitución del tramo estatal por el tipo estatal especial del Impuesto sobre Hidrocarburos y del
  tramo autonómico por el tipo autonómico. El modelo mantiene la letra —está en el texto consolidado
  del art. 25.1— y le atribuye el 100 % del rendimiento porque el Título III no le fija fracción
  alguna, dejando constancia de la sustitución en `ventasMinoristasSustituidoPorHidrocarburos`.
  Caso: el rendimiento que hoy se cede por el antiguo Impuesto sobre las Ventas Minoristas son el
  100 % del tipo estatal especial y el 100 % del tipo autonómico del Impuesto sobre Hidrocarburos,
  no un 58 % de un tributo aparte.
  Fuente: Ley 22/2009, art. 25.1.o) y disposición transitoria séptima, apartados 5 y 6
  (BOE-A-2009-20375).
* El art. 46.1.d) mantiene la competencia sobre los «aumentos o disminuciones en los porcentajes de
  deducción por inversión en vivienda habitual» del art. 78.2 de la Ley 35/2006, pero esa deducción
  sólo subsiste para quien adquirió la vivienda o satisfizo cantidades antes de 1 de enero de 2013.
  El modelo conserva la competencia y no la declara vacía.
  Caso: una Comunidad que eleva el porcentaje autonómico de la deducción por vivienda habitual sólo
  puede aplicarlo a los contribuyentes del régimen transitorio.
  Fuente: Ley 35/2006, disposición transitoria decimoctava, apartado 1 (BOE-A-2006-20764); Ley
  22/2009, art. 46.1.d) (BOE-A-2009-20375).

## Lagunas y fricciones

* Laguna: el art. 33.2.2.º B) no atribuye el rendimiento de las operaciones societarias cuando la
  entidad tiene su domicilio social en una Comunidad Autónoma y su sede de dirección efectiva en el
  ámbito de otra Administración tributaria de un Estado miembro de la Unión Europea: la letra b)
  exige que la sede no esté allí y la letra c) exige que tampoco el domicilio social esté en otra
  Administración de un Estado miembro. El modelo devuelve «sin punto de conexión».
  Caso: sociedad con domicilio social en Madrid y sede de dirección efectiva en Lisboa, cuyas
  operaciones se realizan en Madrid, y que no tiene su domicilio fiscal en ninguna Comunidad: el
  modelo no atribuye el rendimiento a ninguna Comunidad.
  Fuente: Ley 22/2009, art. 33.2.2.º B) b) y c) (BOE-A-2009-20375).
* Fricción: el art. 54.1 y el art. 60.1 enumeran casi los mismos tributos, pero el art. 54.1 incluye
  el Impuesto sobre el Patrimonio y el art. 60.1 no; el patrimonio se aplica por la Comunidad pero no
  entra en la «Cuenta de gestión de tributos cedidos».
  Caso: el Impuesto sobre el Patrimonio se aplica por la Comunidad Autónoma ([Ley22/2009 54.1]) y
  queda fuera de la cuenta de gestión que se rinde a la Intervención General del Estado
  ([Ley22/2009 60.1]).
  Fuente: Ley 22/2009, arts. 54.1.a) y 60.1 (BOE-A-2009-20375).
* Laguna: el art. 53 excluye la letra b) del art. 46.1 (la escala autonómica) de la regla de
  suplencia y no dice qué escala rige si la Comunidad no aprueba ninguna; la bifurcación queda en
  `Criterios.escalaAutonomicaEnDefecto`.
  Caso: una Comunidad que no ha aprobado escala autonómica: con `true` se le tiene por obligada a
  aprobarla y no hay escala estatal supletoria; con `false` rige sin más la normativa del Estado, que
  el art. 53 no excluye para las demás letras.
  Fuente: Ley 22/2009, arts. 46.1.b) y 53 (BOE-A-2009-20375).

## No formalizado

- [Ley22/2009 46.5] no formalizado en su primer párrafo: encomienda al Estado y a las Comunidades
  «procurar» el menor impacto posible en las obligaciones formales, un mandato sin regla comprobable;
  el segundo párrafo sí se formaliza (modelo de declaración único con los aspectos autonómicos
  diferenciados).
- [Ley22/2009 55.4] no formalizado: permite realizar las competencias de gestión mediante
  «diligencias de colaboración» entre Administraciones, una habilitación de medios que no reparte
  competencia alguna y que por tanto no cambia ningún resultado del modelo.
- [Ley22/2009 45.2] no formalizado en su primer inciso: la inspección anual de los servicios por la
  Inspección General del Ministerio se formaliza como deber de dos actos (inspeccionar y unir el
  informe a los Presupuestos Generales del Estado), sin modelar el contenido del informe.
## Alcance del módulo

El Título III del texto consolidado no termina en el art. 60: la sección 5.ª «otras materias» sigue con la
colaboración entre Administraciones (art. 61), los delitos contra la Hacienda Pública (art. 62), la información
sobre cuentas y operaciones activas y pasivas (art. 63) y los servicios y anticipos de tesorería (art. 64). Este
módulo formaliza el tramo 25-60 que tiene asignado y no los arts. 61 a 64.
-/

namespace LeyEspanola.FinanciacionCCAA.CesionTributos

open LeyEspanola.FinanciacionCCAA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 51: «incrementar los tipos de gravamen [...] en un 15 por ciento como máximo» ¿es un 15 por
  ciento del tipo estatal (lectura relativa, adoptada) o quince puntos porcentuales sobre él?
  `true` = relativo; `false` = puntos porcentuales.
  Caso: con un tipo estatal del 4,75 % (475 puntos básicos), un tipo autonómico del 10 % (1.000 puntos
  básicos) cabe con la lectura en puntos (475 + 1.500 = 1.975) y no cabe con la relativa
  (475 × 1,15 = 546,25).
  Fuente: Ley 22/2009, art. 51 (BOE-A-2009-20375): «en un 15 por ciento como máximo». -/
  iedmtIncrementoRelativo : Bool := true
  /-- Art. 53: la regla de suplencia excluye expresamente la letra b) del art. 46.1, la escala
  autonómica. ¿Qué ocurre si la Comunidad no aprueba escala? `true` = la Comunidad está obligada a
  aprobarla y no hay escala estatal supletoria (lectura adoptada, porque el art. 53 sólo excluye la
  suplencia y no la competencia); `false` = se aplica sin más la normativa del Estado.
  Caso: una Comunidad sin escala autonómica propia: con `true` el modelo devuelve que no hay escala
  estatal que la sustituya; con `false`, que rige la normativa del Estado como en las demás letras.
  Fuente: Ley 22/2009, arts. 46.1.b) y 53 (BOE-A-2009-20375). -/
  escalaAutonomicaEnDefecto : Bool := true

/-! ## Sección 1.ª — Los tributos cedidos (art. 25) -/

/-- [Ley22/2009 25.1] Los dieciséis tributos cuyo rendimiento se cede a las Comunidades Autónomas,
en el orden de las letras a) a p) del art. 25.1. -/
inductive TributoCedido where
  /-- [Ley22/2009 25.1] a) Impuesto sobre la Renta de las Personas Físicas. -/
  | irpf
  /-- [Ley22/2009 25.1] b) Impuesto sobre el Patrimonio. -/
  | patrimonio
  /-- [Ley22/2009 25.1] c) Impuesto sobre Sucesiones y Donaciones. -/
  | sucesionesYDonaciones
  /-- [Ley22/2009 25.1] d) Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
  Documentados. -/
  | transmisionesYActosJuridicos
  /-- [Ley22/2009 25.1] e) Tributos sobre el Juego. -/
  | juego
  /-- [Ley22/2009 25.1] f) Impuesto sobre el Valor Añadido. -/
  | iva
  /-- [Ley22/2009 25.1] g) Impuesto sobre la Cerveza. -/
  | cerveza
  /-- [Ley22/2009 25.1] h) Impuesto sobre el Vino y Bebidas Fermentadas. -/
  | vinoYFermentadas
  /-- [Ley22/2009 25.1] i) Impuesto sobre Productos Intermedios. -/
  | productosIntermedios
  /-- [Ley22/2009 25.1] j) Impuesto sobre el Alcohol y Bebidas Derivadas. -/
  | alcoholYBebidasDerivadas
  /-- [Ley22/2009 25.1] k) Impuesto sobre Hidrocarburos. -/
  | hidrocarburos
  /-- [Ley22/2009 25.1] l) Impuesto sobre las Labores del Tabaco. -/
  | laboresDelTabaco
  /-- [Ley22/2009 25.1] m) Impuesto sobre la Electricidad. -/
  | electricidad
  /-- [Ley22/2009 25.1] n) Impuesto Especial sobre Determinados Medios de Transporte. -/
  | mediosDeTransporte
  /-- [Ley22/2009 25.1] o) Impuesto sobre las Ventas Minoristas de Determinados Hidrocarburos; su
  rendimiento se cede hoy como tipo estatal especial y tipo autonómico del Impuesto sobre
  Hidrocarburos ([Ley22/2009 DT7] 5 y 6). -/
  | ventasMinoristasHidrocarburos
  /-- [Ley22/2009 25.1] p) Impuesto sobre el Depósito de Residuos en vertederos, la incineración y la
  coincineración de residuos. -/
  | depositoResiduos
  deriving DecidableEq, Repr

/-- [Ley22/2009 25.1] La enumeración completa del art. 25.1, en el orden de sus letras. Sirve para
comprobar con `decide` que las enumeraciones parciales de los artículos 26, 54, 55, 58 y 60 son
subconjuntos exactos de ésta. -/
def todosLosTributosCedidos : List TributoCedido :=
  [.irpf, .patrimonio, .sucesionesYDonaciones, .transmisionesYActosJuridicos, .juego, .iva,
   .cerveza, .vinoYFermentadas, .productosIntermedios, .alcoholYBebidasDerivadas, .hidrocarburos,
   .laboresDelTabaco, .electricidad, .mediosDeTransporte, .ventasMinoristasHidrocarburos,
   .depositoResiduos]

theorem la_enumeracion_del_art_25_tiene_dieciseis_tributos :
    todosLosTributosCedidos.length = 16 := by
  decide

/-! ### Efecto de la reforma o supresión estatal (art. 25.2) -/

/-- Efecto de una reforma estatal sobre la cesión de un tributo. -/
inductive EfectoDeLaReformaEstatal where
  /-- El tributo no cambia y la cesión sigue igual. -/
  | seMantiene
  /-- [Ley22/2009 25.2] La supresión del tributo extingue la cesión. -/
  | seExtingueLaCesion
  /-- [Ley22/2009 25.2] La modificación del tributo modifica la cesión. -/
  | seModificaLaCesion
  deriving DecidableEq, Repr

/-- [Ley22/2009 25.2] La supresión de un tributo cedido por el Estado extingue la cesión; su
modificación modifica la cesión; sin reforma la cesión se mantiene. -/
def efectoDeLaReformaEstatal (suprimido modificado : Bool) : EfectoDeLaReformaEstatal :=
  if suprimido then .seExtingueLaCesion else if modificado then .seModificaLaCesion else .seMantiene

example : efectoDeLaReformaEstatal true false = .seExtingueLaCesion := by decide
example : efectoDeLaReformaEstatal true true = .seExtingueLaCesion := by decide
example : efectoDeLaReformaEstatal false true = .seModificaLaCesion := by decide
example : efectoDeLaReformaEstatal false false = .seMantiene := by decide

/-- [Ley22/2009 25.2] Suprimir un tributo cedido extingue la cesión aunque el tributo se modifique al
mismo tiempo: la supresión manda. -/
theorem suprimir_extingue_la_cesion (modificado : Bool) :
    efectoDeLaReformaEstatal true modificado = .seExtingueLaCesion := by
  cases modificado <;> rfl

/-- [Ley22/2009 25.2] Sin supresión, modificar el tributo no extingue la cesión: la modifica. -/
theorem modificar_sin_suprimir_no_extingue_la_cesion :
    efectoDeLaReformaEstatal false true ≠ .seExtingueLaCesion := by
  decide

/-! ### El rendimiento que se cede (art. 26) -/

/-- [Ley22/2009 26.1] `true` si el rendimiento cedido es el importe de la recaudación líquida derivada
de las deudas tributarias de los hechos imponibles cedidos (letra A); `false` si es la recaudación
líquida efectivamente ingresada derivada de la parte cedida de la deuda tributaria (letra B). -/
def cesionDeLaRecaudacionIntegra : TributoCedido → Bool
  | .patrimonio | .sucesionesYDonaciones | .transmisionesYActosJuridicos | .juego
  | .mediosDeTransporte | .ventasMinoristasHidrocarburos | .depositoResiduos => true
  | _ => false

/-- [Ley22/2009 26.1] La letra A) del art. 26.1, literalmente, para contrastarla con la enumeración
del art. 25.1. -/
def tributosDeLaLetraA : List TributoCedido :=
  [.patrimonio, .sucesionesYDonaciones, .transmisionesYActosJuridicos, .juego, .mediosDeTransporte,
   .ventasMinoristasHidrocarburos, .depositoResiduos]

/-- [Ley22/2009 26.1] La letra A) se corresponde exactamente con siete de los tributos del art. 25.1:
los siete que se ceden por la recaudación líquida de sus deudas tributarias. -/
theorem la_letra_A_del_art_26_son_siete_tributos :
    todosLosTributosCedidos.filter cesionDeLaRecaudacionIntegra = tributosDeLaLetraA := by
  decide

/-- [Ley22/2009 26.1] Los nueve tributos restantes del art. 25.1 se ceden por la letra B): la parte de
la deuda tributaria cedida. -/
theorem la_letra_B_del_art_26_son_los_otros_nueve :
    (todosLosTributosCedidos.filter fun t => !cesionDeLaRecaudacionIntegra t).length = 9 := by
  decide

/-- [Ley22/2009 26.1] El Impuesto sobre el Patrimonio pertenece a la letra A) y el IRPF a la letra B):
no basta con mirar el art. 25.1 para saber qué parte de la deuda se cede. -/
theorem patrimonio_en_A_y_renta_en_B :
    cesionDeLaRecaudacionIntegra .patrimonio = true ∧
      cesionDeLaRecaudacionIntegra .irpf = false := by
  decide

/-! ### Porcentaje cedido de cada tributo (arts. 26.2 y 35.1 a 43.1) -/

/-- [Ley22/2009 26.2] [Ley22/2009 35.1] [Ley22/2009 36.1] [Ley22/2009 37.1] [Ley22/2009 38.1]
[Ley22/2009 39.1] [Ley22/2009 40.1] [Ley22/2009 41.1] [Ley22/2009 42.1] [Ley22/2009 43.1]
[Ley22/2009 44 bis.1] Porcentaje del rendimiento que se cede de cada tributo. El 50 % del IRPF es el
de los componentes de la parte cedida de la deuda tributaria del art. 26.2; el 50 % del IVA y el 58 %
de los impuestos especiales de fabricación, los que fijan los arts. 35.1 a 41.1; el Impuesto sobre
Hidrocarburos tiene además el 100 % del tipo estatal especial (art. 40.1) y el 100 % del tipo
autonómico (art. 44), que se modelan aparte. Donde el Título III no fija fracción, la cesión es del
rendimiento íntegro y aquí consta como 100. -/
def porcentajeCedido : TributoCedido → Porcentaje
  | .irpf => 50
  | .iva => 50
  | .cerveza => 58
  | .vinoYFermentadas => 58
  | .productosIntermedios => 58
  | .alcoholYBebidasDerivadas => 58
  | .hidrocarburos => 58
  | .laboresDelTabaco => 58
  | _ => 100

example : porcentajeCedido .irpf = 50 := by decide
example : porcentajeCedido .iva = 50 := by decide
example : porcentajeCedido .cerveza = 58 := by decide
example : porcentajeCedido .hidrocarburos = 58 := by decide
example : porcentajeCedido .electricidad = 100 := by decide
example : porcentajeCedido .juego = 100 := by decide
example : porcentajeCedido .iva ≠ 58 := by decide

/-- [Ley22/2009 26.2] [Ley22/2009 35.1] [Ley22/2009 36.1] [Ley22/2009 39.1] Ningún tributo cedido se
cede en un porcentaje distinto del 50, el 58 o el 100 por ciento. -/
theorem solo_hay_tres_porcentajes_de_cesion (t : TributoCedido) :
    porcentajeCedido t = 50 ∨ porcentajeCedido t = 58 ∨ porcentajeCedido t = 100 := by
  cases t <;> decide

/-- [Ley22/2009 26.2] [Ley22/2009 35.1] El 50 % es exclusivo del IRPF y del IVA. -/
theorem el_cincuenta_por_ciento_es_del_irpf_y_del_iva :
    todosLosTributosCedidos.filter (fun t => porcentajeCedido t == 50) = [.irpf, .iva] := by
  decide

/-- [Ley22/2009 36.1] [Ley22/2009 41.1] El 58 % es el de los seis impuestos especiales de fabricación
enumerados en los arts. 36.1 a 41.1. -/
theorem el_cincuenta_y_ocho_por_ciento_es_de_los_impuestos_especiales :
    todosLosTributosCedidos.filter (fun t => porcentajeCedido t == 58) =
      [.cerveza, .vinoYFermentadas, .productosIntermedios, .alcoholYBebidasDerivadas,
       .hidrocarburos, .laboresDelTabaco] := by
  decide

/-- [Ley22/2009 26.1] Todos los tributos de la letra A) se ceden al 100 %, pero no al revés: la
electricidad, el Impuesto Especial sobre Determinados Medios de Transporte y el depósito de residuos
se ceden también íntegramente sin estar en la letra A). -/
theorem la_letra_A_implica_cesion_integra (t : TributoCedido)
    (h : cesionDeLaRecaudacionIntegra t = true) : porcentajeCedido t = 100 := by
  cases t <;> simp_all [cesionDeLaRecaudacionIntegra, porcentajeCedido]

/-- [Ley22/2009 26.1] El Impuesto sobre la Electricidad es de la letra B) y aun así se cede al 100 %. -/
theorem la_electricidad_no_esta_en_la_letra_A_y_se_cede_entera :
    cesionDeLaRecaudacionIntegra .electricidad = false ∧ porcentajeCedido .electricidad = 100 := by
  decide

/-! ### Componentes de la parte cedida de la deuda tributaria del IRPF (art. 26.2) -/

/-- [Ley22/2009 26.2] Componentes de la parte cedida de la deuda tributaria del IRPF: la cuota líquida
autonómica consignada en la declaración presentada en plazo, minorada en el 50 % de las deducciones
por doble imposición y de las compensaciones fiscales de la disposición transitoria decimotercera de
la Ley 35/2006 (número 1.º), el 50 % de las cuotas líquidas de los contribuyentes acogidos al régimen
de trabajadores desplazados (número 2.º) y el 50 % de los pagos a cuenta de quienes no están
obligados a declarar (número 3.º) o no declararon en plazo (número 4.º). -/
structure ComponentesCedidosIRPF where
  /-- Cuota líquida autonómica consignada en la declaración presentada en plazo. -/
  cuotaLiquidaAutonomica : Centimos
  /-- Deducciones por doble imposición, de las que se cede el 50 %. -/
  deduccionesPorDobleImposicion : Centimos
  /-- Compensaciones fiscales de la disposición transitoria decimotercera de la Ley 35/2006, de las
  que se cede el 50 %. -/
  compensacionesFiscalesDT13 : Centimos
  /-- Cuotas líquidas de los contribuyentes del régimen de trabajadores desplazados, de las que se
  cede el 50 %. -/
  cuotasLiquidasImpatriados : Centimos
  /-- Pagos a cuenta de los contribuyentes residentes que no están obligados a declarar. -/
  pagosACuentaNoObligadosADeclarar : Centimos
  /-- Pagos a cuenta de los contribuyentes residentes que no declararon en plazo. -/
  pagosACuentaSinDeclaracionEnPlazo : Centimos
  deriving Repr

/-- [Ley22/2009 26.2] Minoración de la cuota líquida autonómica: el 50 % de las deducciones por doble
imposición y de las compensaciones fiscales de la disposición transitoria decimotercera. -/
def ComponentesCedidosIRPF.minoracion (c : ComponentesCedidosIRPF) : Centimos :=
  aplicarPorcentaje c.deduccionesPorDobleImposicion 50 +
    aplicarPorcentaje c.compensacionesFiscalesDT13 50

/-- [Ley22/2009 26.2] Componentes que se ceden por el 50 % sin minorar la cuota líquida: cuotas
líquidas de los contribuyentes del régimen de trabajadores desplazados y pagos a cuenta. -/
def ComponentesCedidosIRPF.parteCedidaSinMinorar (c : ComponentesCedidosIRPF) : Centimos :=
  aplicarPorcentaje c.cuotasLiquidasImpatriados 50 +
    aplicarPorcentaje c.pagosACuentaNoObligadosADeclarar 50 +
      aplicarPorcentaje c.pagosACuentaSinDeclaracionEnPlazo 50

/-- [Ley22/2009 26.2] La parte cedida de la deuda tributaria del IRPF: se aplica el 50 % a cada
componente por separado, no al conjunto. -/
def ComponentesCedidosIRPF.parteCedida (c : ComponentesCedidosIRPF) : Centimos :=
  (c.cuotaLiquidaAutonomica - c.minoracion) + c.parteCedidaSinMinorar

/-- [Ley22/2009 26.2] Con 10.000 € de cuota líquida autonómica, 500 € de deducciones por doble
imposición y 200 € de compensaciones, la parte cedida es 9.650 €: a la cuota se le restan 250 € y
100 €, el 50 % de cada componente. -/
example :
    (ComponentesCedidosIRPF.parteCedida
        { cuotaLiquidaAutonomica := euros 10000, deduccionesPorDobleImposicion := euros 500,
          compensacionesFiscalesDT13 := euros 200, cuotasLiquidasImpatriados := 0,
          pagosACuentaNoObligadosADeclarar := 0, pagosACuentaSinDeclaracionEnPlazo := 0 }) =
      euros 9650 := by
  decide

/-- [Ley22/2009 26.2] El 50 % se aplica componente a componente: dos pagos a cuenta de un céntimo
cada uno no ceden nada, mientras que el 50 % de su suma cedería un céntimo. -/
theorem el_porcentaje_se_aplica_a_cada_componente :
    (ComponentesCedidosIRPF.parteCedida
        { cuotaLiquidaAutonomica := 0, deduccionesPorDobleImposicion := 1,
          compensacionesFiscalesDT13 := 0, cuotasLiquidasImpatriados := 1,
          pagosACuentaNoObligadosADeclarar := 0, pagosACuentaSinDeclaracionEnPlazo := 0 }) =
      0 ∧
      aplicarPorcentaje (0 + 1 + 0 + 1 + 0 + 0) 50 = 1 := by
  decide

/-- [Ley22/2009 26.2] Sin declaración en plazo no hay cuota líquida autonómica que minorar, pero los
pagos a cuenta de quien no estaba obligado a declarar se ceden igualmente al 50 %. -/
theorem los_pagos_a_cuenta_se_ceden_sin_declaracion :
    (ComponentesCedidosIRPF.parteCedida
        { cuotaLiquidaAutonomica := 0, deduccionesPorDobleImposicion := 0,
          compensacionesFiscalesDT13 := 0, cuotasLiquidasImpatriados := 0,
          pagosACuentaNoObligadosADeclarar := euros 400,
          pagosACuentaSinDeclaracionEnPlazo := 0 }) = euros 200 := by
  decide

/-- [Ley22/2009 26.2] La parte cedida del IRPF nunca supera la cuota líquida autonómica más los pagos
a cuenta cedidos, porque las minoraciones del número 1.º son una resta. -/
theorem la_parte_cedida_no_supera_los_componentes_positivos (c : ComponentesCedidosIRPF) :
    c.parteCedida ≤ c.cuotaLiquidaAutonomica + c.parteCedidaSinMinorar :=
  Nat.add_le_add_right (Nat.sub_le _ _) _

/-- [Ley22/2009 26.2] b) Base de la parte cedida del IVA y de los impuestos sobre la cerveza, el vino y
bebidas fermentadas, los productos intermedios, el alcohol y bebidas derivadas, los hidrocarburos, las labores
del tabaco y la electricidad: el conjunto de ingresos líquidos de la Hacienda Estatal por cada impuesto, con
criterio de caja, una vez deducidas de la recaudación bruta las devoluciones y, en su caso, los ajustes
positivos o negativos del Concierto con el País Vasco y del Convenio con Navarra. -/
structure IngresosLiquidosDelImpuesto where
  recaudacionBruta : Centimos
  devoluciones : Centimos
  /-- Ajustes positivos del Concierto con el País Vasco y del Convenio con Navarra. -/
  ajustesPositivos : Centimos
  /-- Ajustes negativos del Concierto con el País Vasco y del Convenio con Navarra. -/
  ajustesNegativos : Centimos
  deriving Repr

/-- [Ley22/2009 26.2] b) Ingresos líquidos que sirven de base a la parte cedida de los impuestos sobre
consumos específicos y del IVA. -/
def IngresosLiquidosDelImpuesto.liquidos (i : IngresosLiquidosDelImpuesto) : Centimos :=
  (i.recaudacionBruta - i.devoluciones + i.ajustesPositivos) - i.ajustesNegativos

example :
    (⟨euros 1000, euros 100, euros 20, euros 10⟩ : IngresosLiquidosDelImpuesto).liquidos = euros 910 := by
  decide

/-- [Ley22/2009 26.2] b) Las devoluciones y los ajustes negativos del Concierto y del Convenio reducen los
ingresos líquidos sobre los que se calcula la parte cedida; los positivos los aumentan. -/
theorem las_devoluciones_y_los_ajustes_negativos_minoran_la_base :
    (⟨euros 1000, euros 100, 0, 0⟩ : IngresosLiquidosDelImpuesto).liquidos = euros 900 ∧
      (⟨euros 1000, 0, euros 50, 0⟩ : IngresosLiquidosDelImpuesto).liquidos = euros 1050 ∧
        (⟨euros 1000, 0, 0, euros 50⟩ : IngresosLiquidosDelImpuesto).liquidos = euros 950 := by
  decide

/-! ## Normativa aplicable a los tributos cedidos (art. 27) -/

/-- [Ley22/2009 27.1] Fuentes por las que se rigen los tributos cuyo rendimiento se cede, en el orden
en que el art. 27.1 las enumera. -/
inductive FuenteTributaria where
  /-- Convenios o Tratados internacionales. -/
  | tratadosYConvenios
  /-- La Ley 58/2003, General Tributaria. -/
  | leyGeneralTributaria
  /-- La ley propia de cada tributo. -/
  | leyPropiaDelTributo
  /-- Los Reglamentos generales dictados en desarrollo de la Ley General Tributaria y de las leyes
  propias de cada tributo. -/
  | reglamentosGenerales
  /-- Las demás disposiciones de carácter general, reglamentarias o interpretativas, dictadas por la
  Administración del Estado. -/
  | disposicionesGeneralesEstatales
  /-- Las normas emanadas de la Comunidad Autónoma competente, en los términos del Título III. -/
  | normasDeLaComunidadAutonoma
  deriving DecidableEq, Repr

/-- [Ley22/2009 27.1] Orden de prelación de fuentes del art. 27.1: la norma autonómica es la última y
sólo rige «en los términos previstos en este Título». -/
def ordenDeFuentes : List FuenteTributaria :=
  [.tratadosYConvenios, .leyGeneralTributaria, .leyPropiaDelTributo, .reglamentosGenerales,
   .disposicionesGeneralesEstatales, .normasDeLaComunidadAutonoma]

theorem la_norma_autonomica_es_la_ultima_fuente :
    ordenDeFuentes.getLast? = some .normasDeLaComunidadAutonoma := by
  decide

theorem los_tratados_preceden_a_todo :
    ordenDeFuentes.head? = some .tratadosYConvenios := by
  decide

/-- [Ley22/2009 27.2] Una norma autonómica dictada en materia de su competencia que, por vía
indirecta, tenga efectos fiscales, no los produce si el régimen tributario que configura no se ajusta
al establecido por las normas estatales. -/
def produceEfectosFiscales (seAjustaAlRégimenEstatal : Bool) : Bool :=
  seAjustaAlRégimenEstatal

example : produceEfectosFiscales true = true := by decide
example : produceEfectosFiscales false = false := by decide

/-- [Ley22/2009 27.2] La norma autonómica que se aparta del régimen estatal no produce los efectos
fiscales indirectos que persigue. -/
theorem una_norma_que_no_se_ajusta_no_produce_efectos_fiscales :
    produceEfectosFiscales false = false ∧ produceEfectosFiscales true = true := by
  decide

/-! ## Sección 2.ª — Residencia habitual de las personas físicas (art. 28) -/

/-- [Ley22/2009 28.1] Las diecisiete Comunidades Autónomas de `ComunidadAutonoma` —las quince de
régimen común y las dos forales—, en el orden de `Tipos`, para poder recorrerlas con `decide`. -/
def comunidades : List ComunidadAutonoma :=
  [.andalucia, .aragon, .asturias, .illesBalears, .canarias, .cantabria, .castillaLaMancha,
   .castillaYLeon, .cataluna, .extremadura, .galicia, .madrid, .murcia, .laRioja,
   .comunitatValenciana, .paisVasco, .navarra]

theorem hay_diecisiete_comunidades : comunidades.length = 17 := by
  decide

/-- Función que concentra todo el valor en una Comunidad y deja cero en las demás; sirve para escribir
los casos de prueba del cómputo de permanencia y del centro de intereses. -/
def concentradoEn (ca : ComunidadAutonoma) (n : Nat) : ComunidadAutonoma → Nat :=
  fun otra => if otra = ca then n else 0

/-- [Ley22/2009 28.1] Comunidades que alcanzan el máximo de días: hay más de una cuando el cómputo no
arroja una mayoría única. -/
def comunidadesConMasDias (dias : ComunidadAutonoma → Nat) : List ComunidadAutonoma :=
  comunidades.filter fun ca => comunidades.all fun otra => dias otra ≤ dias ca

/-- [Ley22/2009 28.1] La Comunidad en la que se permanece un mayor número de días; `none` si el
cómputo de días no determina una sola. -/
def porMasDias (dias : ComunidadAutonoma → Nat) : Option ComunidadAutonoma :=
  match comunidadesConMasDias dias with
  | [ca] => some ca
  | _ => none

example : porMasDias (concentradoEn .madrid 200) = some .madrid := by decide
example : porMasDias (concentradoEn .galicia 200) = some .galicia := by decide
example : porMasDias (fun _ => 200) = none := by decide
example : porMasDias (fun _ => 0) = none := by decide
example : concentradoEn .madrid 200 .galicia = 0 := by decide

/-- [Ley22/2009 28.1] Empate arriba y abajo: quien pasa 200 días en Madrid y 165 en Galicia no empata;
quien pasa los mismos días en las dos, sí. -/
theorem dos_comunidades_con_los_mismos_dias_no_determinan_la_residencia :
    porMasDias (fun ca => if ca = .madrid then 200 else if ca = .galicia then 200 else 0) = none ∧
      porMasDias (fun ca => if ca = .madrid then 200 else if ca = .galicia then 165 else 0) =
        some .madrid := by
  decide

/-! ### Período de cómputo de la permanencia (art. 28.1.1.º) -/

/-- [Ley22/2009 28.1] Período cuyos días deciden la residencia, según el tributo de que se trate. -/
inductive PeriodoDePermanencia where
  /-- [Ley22/2009 28.1] a) El período impositivo, en el Impuesto sobre la Renta de las Personas
  Físicas. -/
  | periodoImpositivo
  /-- [Ley22/2009 28.1] b) El período de los cinco años inmediatos anteriores, contados de fecha a
  fecha, que finaliza el día anterior al del devengo, en el Impuesto sobre Sucesiones y Donaciones. -/
  | cincoAnios
  /-- [Ley22/2009 28.1] c) El año inmediato anterior, contado de fecha a fecha, que finaliza el día
  anterior al del devengo, en el Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
  Documentados y en el Impuesto Especial sobre Determinados Medios de Transporte. -/
  | anioInmediatoAnterior
  deriving DecidableEq, Repr

/-- [Ley22/2009 28.1] Período de cómputo que corresponde a cada tributo cedido: el período impositivo
en el IRPF, cinco años en el ISD y el año inmediato anterior en el ITP y AJD y en el IEDMT. En los
tributos en que la residencia no es punto de conexión no hay período que computar. -/
def periodoDePermanencia : TributoCedido → Option PeriodoDePermanencia
  | .irpf => some .periodoImpositivo
  | .sucesionesYDonaciones => some .cincoAnios
  | .transmisionesYActosJuridicos => some .anioInmediatoAnterior
  | .mediosDeTransporte => some .anioInmediatoAnterior
  | _ => none

/-- [Ley22/2009 28.1] Años que abarca cada período de cómputo: un período impositivo es un año, el ISD
mira cinco años y el ITP y AJD y el IEDMT, el año inmediato anterior. -/
def PeriodoDePermanencia.anios : PeriodoDePermanencia → Nat
  | .periodoImpositivo => 1
  | .cincoAnios => 5
  | .anioInmediatoAnterior => 1

example : periodoDePermanencia .sucesionesYDonaciones = some .cincoAnios := by decide
example : periodoDePermanencia .irpf = some .periodoImpositivo := by decide
example : periodoDePermanencia .transmisionesYActosJuridicos = some .anioInmediatoAnterior := by decide
example : periodoDePermanencia .iva = none := by decide
example : PeriodoDePermanencia.cincoAnios.anios = 5 := by decide

/-- [Ley22/2009 28.1] Sólo cuatro tributos localizan a la persona física por su residencia, y el único
que mira cinco años es el Impuesto sobre Sucesiones y Donaciones. -/
theorem solo_el_impuesto_de_sucesiones_mira_cinco_anios :
    (todosLosTributosCedidos.filter fun t => (periodoDePermanencia t).isSome) =
        [.irpf, .sucesionesYDonaciones, .transmisionesYActosJuridicos, .mediosDeTransporte] ∧
      (todosLosTributosCedidos.filter fun t =>
          (periodoDePermanencia t).isSome && (periodoDePermanencia t).getD .periodoImpositivo ==
            PeriodoDePermanencia.cincoAnios).length = 1 := by
  decide

/-! ### Permanencia, vivienda habitual y centro de intereses (art. 28.1.1.º y 28.1.2.º) -/

/-- Datos del cómputo de permanencia del art. 28.1.1.º. -/
structure Permanencia where
  /-- Días de permanencia en cada Comunidad durante el período de referencia del tributo, con las
  ausencias temporales ya computadas. -/
  dias : ComunidadAutonoma → Nat
  /-- Vivienda habitual, definida conforme a la normativa reguladora del IRPF. -/
  viviendaHabitual : Option ComunidadAutonoma
  /-- Hay prueba en contrario de la presunción de permanencia en el territorio de la vivienda
  habitual. -/
  hayPruebaEnContra : Bool

/-- [Ley22/2009 28.1] Residencia por permanencia: la Comunidad en cuyo territorio se pasa un mayor
número de días, computando las ausencias temporales y, si el cómputo no arroja una mayoría única, la
de la vivienda habitual salvo prueba en contrario. -/
def Permanencia.residencia (p : Permanencia) : Option ComunidadAutonoma :=
  match porMasDias p.dias with
  | some ca => some ca
  | none => if p.hayPruebaEnContra then none else p.viviendaHabitual

/-- [Ley22/2009 28.1] Base imponible del IRPF localizada por componente de renta: rendimientos de
trabajo, rendimientos del capital inmobiliario y ganancias patrimoniales de inmuebles y rendimientos
de actividades económicas. -/
structure RentasPorComponente where
  /-- [Ley22/2009 28.1] a) Rendimientos de trabajo, obtenidos donde radique el centro de trabajo. -/
  rendimientosDeTrabajo : ComunidadAutonoma → Nat
  /-- [Ley22/2009 28.1] b) Rendimientos del capital inmobiliario y ganancias patrimoniales derivados de
  bienes inmuebles, obtenidos donde éstos radiquen. -/
  rendimientosDeCapitalInmobiliarioYGanancias : ComunidadAutonoma → Nat
  /-- [Ley22/2009 28.1] c) Rendimientos de actividades económicas, obtenidos donde radique el centro de
  gestión de cada una. -/
  rendimientosDeActividadesEconomicas : ComunidadAutonoma → Nat

/-- [Ley22/2009 28.1] Base imponible del IRPF que se obtiene en cada Comunidad, sumando los tres
componentes de renta del art. 28.1.2.º -/
def RentasPorComponente.baseImponibleEn (r : RentasPorComponente) (ca : ComunidadAutonoma) : Nat :=
  r.rendimientosDeTrabajo ca + r.rendimientosDeCapitalInmobiliarioYGanancias ca +
    r.rendimientosDeActividadesEconomicas ca

/-- [Ley22/2009 28.1] Principal centro de intereses: la Comunidad donde se obtiene la mayor parte de la
base imponible del IRPF; `none` si ninguna la obtiene en exclusiva. -/
def RentasPorComponente.principalCentroDeIntereses (r : RentasPorComponente) :
    Option ComunidadAutonoma :=
  porMasDias r.baseImponibleEn

/-- [Ley22/2009 28.1] Datos con los que se fija la residencia de una persona física en una Comunidad
Autónoma: el cómputo de permanencia, la base imponible del IRPF por componentes y la última residencia
declarada a efectos del IRPF. -/
structure DatosResidencia where
  permanencia : Permanencia
  rentas : RentasPorComponente
  /-- [Ley22/2009 28.1] Última residencia declarada a efectos del IRPF. -/
  ultimaResidenciaDeclarada : ComunidadAutonoma

/-- [Ley22/2009 28.1] Residencia habitual de la persona física: primero el mayor número de días
(punto 1.º), después el principal centro de intereses (punto 2.º) y, en último término, la última
residencia declarada a efectos del IRPF (punto 3.º). -/
def DatosResidencia.residenciaHabitual (d : DatosResidencia) : ComunidadAutonoma :=
  match d.permanencia.residencia with
  | some ca => ca
  | none =>
    match d.rentas.principalCentroDeIntereses with
    | some ca => ca
    | none => d.ultimaResidenciaDeclarada

/-- Persona que permanece 300 días en Madrid y tiene allí su vivienda habitual. -/
def residenciaEnMadrid : DatosResidencia where
  permanencia :=
    { dias := concentradoEn .madrid 300, viviendaHabitual := some .madrid, hayPruebaEnContra := false }
  rentas :=
    { rendimientosDeTrabajo := concentradoEn .madrid 30000
      rendimientosDeCapitalInmobiliarioYGanancias := fun _ => 0
      rendimientosDeActividadesEconomicas := fun _ => 0 }
  ultimaResidenciaDeclarada := .galicia

example : residenciaEnMadrid.residenciaHabitual = .madrid := by decide

/-- [Ley22/2009 28.1] El mayor número de días decide aunque la última residencia declarada sea otra y
aunque toda la base imponible del IRPF se obtenga en otra Comunidad. -/
theorem la_permanencia_prevalece_sobre_los_demas_criterios :
    residenciaEnMadrid.residenciaHabitual = .madrid ∧
      residenciaEnMadrid.ultimaResidenciaDeclarada = .galicia := by
  decide

/-- [Ley22/2009 28.1] Determinada la permanencia, las rentas y la última residencia declarada son
irrelevantes. -/
theorem la_permanencia_hace_irrelevantes_las_rentas (p : Permanencia) (rentas : RentasPorComponente)
    (ultima ca : ComunidadAutonoma) (h : porMasDias p.dias = some ca) :
    (DatosResidencia.residenciaHabitual ⟨p, rentas, ultima⟩) = ca := by
  simp [DatosResidencia.residenciaHabitual, Permanencia.residencia, h]

/-- [Ley22/2009 28.1] Sin mayoría de días y sin prueba en contrario, reside en la Comunidad de su
vivienda habitual. -/
theorem sin_mayoria_de_dias_manda_la_vivienda_habitual :
    (DatosResidencia.residenciaHabitual
        { permanencia :=
            { dias := fun _ => 0, viviendaHabitual := some .aragon, hayPruebaEnContra := false }
          rentas :=
            { rendimientosDeTrabajo := concentradoEn .cataluna 30000
              rendimientosDeCapitalInmobiliarioYGanancias := fun _ => 0
              rendimientosDeActividadesEconomicas := fun _ => 0 }
          ultimaResidenciaDeclarada := .cataluna }) = .aragon := by
  decide

/-- [Ley22/2009 28.1] Con prueba en contrario, la vivienda habitual no basta y la residencia se decide
por el principal centro de intereses. -/
theorem la_prueba_en_contra_desplaza_a_la_vivienda_habitual :
    (DatosResidencia.residenciaHabitual
        { permanencia :=
            { dias := fun _ => 0, viviendaHabitual := some .aragon, hayPruebaEnContra := true }
          rentas :=
            { rendimientosDeTrabajo := concentradoEn .cataluna 30000
              rendimientosDeCapitalInmobiliarioYGanancias := fun _ => 0
              rendimientosDeActividadesEconomicas := fun _ => 0 }
          ultimaResidenciaDeclarada := .aragon }) = .cataluna := by
  decide

/-- [Ley22/2009 28.1] Si tampoco puede determinarse el centro de intereses, decide la última residencia
declarada a efectos del IRPF. -/
theorem sin_centro_de_intereses_decide_la_ultima_residencia_declarada :
    (DatosResidencia.residenciaHabitual
        { permanencia :=
            { dias := fun _ => 0, viviendaHabitual := some .aragon, hayPruebaEnContra := true }
          rentas :=
            { rendimientosDeTrabajo := concentradoEn .cataluna 20000
              rendimientosDeCapitalInmobiliarioYGanancias := fun _ => 0
              rendimientosDeActividadesEconomicas := concentradoEn .galicia 20000 }
          ultimaResidenciaDeclarada := .galicia }) = .galicia := by
  decide

/-- [Ley22/2009 28.1] El principal centro de intereses se fija por la mayor base imponible del IRPF,
sumando los componentes de renta y no por el componente más voluminoso aislado: 10.000 € de trabajo y
9.000 € de alquileres en Madrid suman más que 15.000 € de una actividad económica en Galicia. -/
theorem el_centro_de_intereses_suma_los_componentes :
    RentasPorComponente.principalCentroDeIntereses
        { rendimientosDeTrabajo := concentradoEn .madrid 10000
          rendimientosDeCapitalInmobiliarioYGanancias := concentradoEn .madrid 9000
          rendimientosDeActividadesEconomicas := concentradoEn .galicia 15000 } = some .madrid := by
  decide

theorem concentradoEn_mismo (ca : ComunidadAutonoma) (n : Nat) : concentradoEn ca n ca = n := by
  simp [concentradoEn]

theorem concentradoEn_en_otra (ca otra : ComunidadAutonoma) (n : Nat) (h : otra ≠ ca) :
    concentradoEn ca n otra = 0 := by
  simp [concentradoEn, h]

/-- [Ley22/2009 28.1] Con toda la renta en una Comunidad, el centro de intereses es esa Comunidad. -/
theorem el_centro_de_intereses_sigue_a_las_rentas :
    RentasPorComponente.principalCentroDeIntereses
        { rendimientosDeTrabajo := concentradoEn .laRioja 12000
          rendimientosDeCapitalInmobiliarioYGanancias := fun _ => 0
          rendimientosDeActividadesEconomicas := fun _ => 0 } = some .laRioja := by
  decide

/-! ### La residencia en el Impuesto sobre el Patrimonio (art. 28.2) -/

/-- [Ley22/2009 28.2] En el Impuesto sobre el Patrimonio la residencia de las personas físicas es la
misma que corresponda en el IRPF a la fecha de devengarse aquél. -/
def residenciaEnPatrimonio (residenciaEnIRPF : ComunidadAutonoma) : ComunidadAutonoma :=
  residenciaEnIRPF

/-- Datos del sujeto pasivo del Impuesto sobre el Patrimonio a la fecha del devengo. -/
structure DatosPatrimonio where
  /-- Comunidad en la que resulta residente a efectos del IRPF a la fecha del devengo. -/
  residenciaIRPF : ComunidadAutonoma
  /-- Comunidad en la que radica la mayor parte de los bienes y derechos. -/
  comunidadDeLosBienes : ComunidadAutonoma

/-- [Ley22/2009 28.2] [Ley22/2009 31.2] Comunidad a la que se cede el rendimiento del Impuesto sobre el
Patrimonio: la de residencia a efectos del IRPF, no la de situación de los bienes. -/
def DatosPatrimonio.comunidadDelRendimiento (d : DatosPatrimonio) : ComunidadAutonoma :=
  residenciaEnPatrimonio d.residenciaIRPF

example :
    (⟨.madrid, .cataluna⟩ : DatosPatrimonio).comunidadDelRendimiento = .madrid := by decide

/-- [Ley22/2009 28.2] [Ley22/2009 31.2] El Impuesto sobre el Patrimonio se cede donde reside el sujeto
pasivo aunque todos sus bienes radiquen en otra Comunidad. -/
theorem el_patrimonio_se_cede_donde_se_reside_y_no_donde_estan_los_bienes (d : DatosPatrimonio)
    (h : d.comunidadDeLosBienes ≠ d.residenciaIRPF) :
    d.comunidadDelRendimiento = d.residenciaIRPF ∧
      d.comunidadDelRendimiento ≠ d.comunidadDeLosBienes := by
  refine ⟨rfl, ?_⟩
  simpa [DatosPatrimonio.comunidadDelRendimiento, residenciaEnPatrimonio] using h.symm

/-! ### Cambio de residencia que no produce efecto (arts. 28.3 y 28.4) -/

/-- Datos del cambio de residencia entre Comunidades a efectos del art. 28.4. -/
structure CambioDeResidencia where
  /-- Base imponible del IRPF del año anterior al cambio. -/
  baseImponibleAnioAnterior : Centimos
  /-- Base imponible del IRPF del año del cambio o del siguiente. -/
  baseImponibleAnioDelCambioOSiguiente : Centimos
  /-- Tributación efectiva por el IRPF en la nueva residencia. -/
  tributacionEfectivaNuevaResidencia : Centimos
  /-- Tributación efectiva que habría correspondido con la normativa de la Comunidad de residencia
  anterior al cambio. -/
  tributacionEfectivaResidenciaAnterior : Centimos
  /-- Año en que se produce la situación de la letra a): el año del cambio de residencia o el siguiente. -/
  anioEnQueSeProduceLaSituacionA : Nat
  /-- Año en que vuelve a tener su residencia habitual en la Comunidad en la que residió antes del cambio;
  `none` si no vuelve. -/
  anioDeVuelta : Option Nat
  /-- El cambio de residencia tiene por objeto principal lograr una menor tributación efectiva en los
  tributos total o parcialmente cedidos (art. 28.4, párrafo 1.º). -/
  finPrincipalMinorarLaTributacion : Bool := false
  /-- Años que se prolonga de manera continuada la nueva residencia. -/
  aniosDeNuevaResidencia : Nat
  deriving Repr

/-- [Ley22/2009 28.4] a) La base imponible del IRPF del año del cambio o del siguiente supera en, al
menos, un 50 % la del año anterior al cambio. -/
def CambioDeResidencia.baseImponibleSubeAlMenosElCincuentaPorCiento (c : CambioDeResidencia) : Bool :=
  c.baseImponibleAnioAnterior * 150 ≤ c.baseImponibleAnioDelCambioOSiguiente * 100

/-- [Ley22/2009 28.4] b) La tributación efectiva por el IRPF es inferior a la que hubiese correspondido
con la normativa de la Comunidad de residencia anterior. -/
def CambioDeResidencia.tributaMenosQueAntes (c : CambioDeResidencia) : Bool :=
  c.tributacionEfectivaNuevaResidencia < c.tributacionEfectivaResidenciaAnterior

/-- [Ley22/2009 28.4] c) Vuelve a tener su residencia habitual en la Comunidad de la que residió antes del
cambio en el año siguiente al de la situación de la letra a), o en el siguiente: la vuelta cuenta si se
produce uno o dos años después y no más tarde. Con la situación a) en 2026, volver en 2027 o en 2028
activa la letra c) y volver en 2029 no. -/
def CambioDeResidencia.vuelveALaResidenciaAnterior (c : CambioDeResidencia) : Bool :=
  match c.anioDeVuelta with
  | some anioDeVuelta =>
    decide (c.anioEnQueSeProduceLaSituacionA < anioDeVuelta ∧
      anioDeVuelta ≤ c.anioEnQueSeProduceLaSituacionA + 2)
  | none => false

/-- [Ley22/2009 28.4] a), b) y c): las tres circunstancias tienen que concurrir. -/
def CambioDeResidencia.concurrenLasTresCircunstancias (c : CambioDeResidencia) : Bool :=
  c.baseImponibleSubeAlMenosElCincuentaPorCiento && c.tributaMenosQueAntes &&
    c.vuelveALaResidenciaAnterior

/-- [Ley22/2009 28.4] La nueva residencia se prolonga de manera continuada durante, al menos, tres
años. -/
def CambioDeResidencia.nuevaResidenciaTresAnios (c : CambioDeResidencia) : Bool :=
  3 ≤ c.aniosDeNuevaResidencia

/-- [Ley22/2009 28.4] Se presume que no ha existido cambio de residencia —y por tanto no produce
efecto— cuando concurren las tres circunstancias y la nueva residencia no se prolonga tres años. La
presunción del párrafo 2.º se limita al rendimiento cedido del IRPF y del Patrimonio
(`afectadaPorLaPresuncion`). -/
def CambioDeResidencia.sePresumeQueNoHuboCambio (c : CambioDeResidencia) : Bool :=
  c.concurrenLasTresCircunstancias && !c.nuevaResidenciaTresAnios

/-- [Ley22/2009 28.4] El cambio de residencia no produce efecto por dos títulos independientes: porque
tenga por objeto principal lograr una menor tributación efectiva en los tributos total o parcialmente
cedidos (párrafo 1.º, regla general que alcanza también al Impuesto sobre Sucesiones y Donaciones) o
porque se presuma que no ha existido cambio con arreglo al párrafo 2.º. -/
def CambioDeResidencia.noProduceEfecto (c : CambioDeResidencia) : Bool :=
  c.finPrincipalMinorarLaTributacion || c.sePresumeQueNoHuboCambio

/-- Un cambio de residencia con todas las circunstancias del art. 28.4 y sin los tres años. -/
def cambioSospechoso : CambioDeResidencia where
  baseImponibleAnioAnterior := euros 40000
  baseImponibleAnioDelCambioOSiguiente := euros 70000
  tributacionEfectivaNuevaResidencia := euros 12000
  tributacionEfectivaResidenciaAnterior := euros 15000
  anioEnQueSeProduceLaSituacionA := 2026
  anioDeVuelta := some 2027
  aniosDeNuevaResidencia := 1

/-- Un cambio de residencia cuyo objeto principal es pagar menos en el Impuesto sobre Sucesiones y
Donaciones, sin ninguna de las tres circunstancias del art. 28.4. -/
def cambioConFinFiscalEnElISD : CambioDeResidencia where
  baseImponibleAnioAnterior := euros 40000
  baseImponibleAnioDelCambioOSiguiente := euros 45000
  tributacionEfectivaNuevaResidencia := euros 12000
  tributacionEfectivaResidenciaAnterior := euros 15000
  anioEnQueSeProduceLaSituacionA := 2026
  anioDeVuelta := none
  finPrincipalMinorarLaTributacion := true
  aniosDeNuevaResidencia := 5

example : cambioSospechoso.noProduceEfecto = true := by decide
example : cambioSospechoso.nuevaResidenciaTresAnios = false := by decide
example : cambioConFinFiscalEnElISD.sePresumeQueNoHuboCambio = false := by decide
example : cambioConFinFiscalEnElISD.noProduceEfecto = true := by decide

/-- [Ley22/2009 28.4] c) Con la situación de la letra a) en 2026, volver a la Comunidad de origen en 2027 o
en 2028 activa la letra c). -/
example :
    (CambioDeResidencia.vuelveALaResidenciaAnterior { cambioSospechoso with anioDeVuelta := some 2027 }) =
      true := by
  decide
example :
    (CambioDeResidencia.vuelveALaResidenciaAnterior { cambioSospechoso with anioDeVuelta := some 2028 }) =
      true := by
  decide

/-- [Ley22/2009 28.4] c) Volver en 2029, tres años después de la situación de la letra a), ya queda fuera
del plazo de la letra c). -/
example :
    (CambioDeResidencia.vuelveALaResidenciaAnterior { cambioSospechoso with anioDeVuelta := some 2029 }) =
      false := by
  decide

/-- [Ley22/2009 28.4] c) Volver el mismo año de la situación de la letra a) no es volver «en el año siguiente
[...] o en el siguiente», y no volver tampoco activa la letra c). -/
example :
    (CambioDeResidencia.vuelveALaResidenciaAnterior { cambioSospechoso with anioDeVuelta := some 2026 }) =
      false := by
  decide
example :
    (CambioDeResidencia.vuelveALaResidenciaAnterior { cambioSospechoso with anioDeVuelta := none }) =
      false := by
  decide

/-- [Ley22/2009 28.4] «superior en, al menos, un 50 por ciento»: exactamente un 50 % basta y un céntimo
menos no llega. -/
theorem el_cincuenta_por_ciento_justo_basta :
    CambioDeResidencia.baseImponibleSubeAlMenosElCincuentaPorCiento
        { baseImponibleAnioAnterior := euros 100, baseImponibleAnioDelCambioOSiguiente := euros 150
          tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
          anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := none, aniosDeNuevaResidencia := 0 } =
        true ∧
      CambioDeResidencia.baseImponibleSubeAlMenosElCincuentaPorCiento
          { baseImponibleAnioAnterior := euros 100, baseImponibleAnioDelCambioOSiguiente := euros 150 - 1
            tributacionEfectivaNuevaResidencia := 0, tributacionEfectivaResidenciaAnterior := 0
            anioEnQueSeProduceLaSituacionA := 2026, anioDeVuelta := none, aniosDeNuevaResidencia := 0 } =
        false := by
  decide

/-- [Ley22/2009 28.4] Tres años continuados de nueva residencia levantan la presunción. -/
theorem tres_anios_levantan_la_presuncion (c : CambioDeResidencia)
    (h : c.nuevaResidenciaTresAnios = true) : c.sePresumeQueNoHuboCambio = false := by
  unfold CambioDeResidencia.sePresumeQueNoHuboCambio
  rw [h]
  simp

/-- [Ley22/2009 28.4] Sin las tres circunstancias de las letras a) a c) no hay presunción de que no haya
existido cambio; el párrafo 1.º es una regla aparte. -/
theorem sin_las_tres_circunstancias_no_hay_presuncion (c : CambioDeResidencia)
    (h : c.concurrenLasTresCircunstancias = false) : c.sePresumeQueNoHuboCambio = false := by
  unfold CambioDeResidencia.sePresumeQueNoHuboCambio
  rw [h]
  simp

/-- [Ley22/2009 28.4] La regla general del párrafo 1.º basta por sí sola: un cambio cuyo objeto principal es
minorar la tributación no produce efecto aunque no concurra ninguna de las circunstancias de las letras a)
a c) —y aunque la nueva residencia dure más de tres años—. -/
theorem el_fin_principal_basta_por_si_solo (c : CambioDeResidencia)
    (h : c.finPrincipalMinorarLaTributacion = true) : c.noProduceEfecto = true := by
  unfold CambioDeResidencia.noProduceEfecto
  rw [h]
  rfl

/-- [Ley22/2009 28.4] Si el cambio produce efecto, no tenía por objeto principal minorar la tributación y
tampoco se presume que no haya existido: hacen falta las dos reglas del apartado 4 para impedirlo. -/
theorem si_produce_efecto_no_hay_fin_fiscal_ni_presuncion (c : CambioDeResidencia)
    (h : c.noProduceEfecto = false) :
    c.finPrincipalMinorarLaTributacion = false ∧ c.sePresumeQueNoHuboCambio = false := by
  unfold CambioDeResidencia.noProduceEfecto at h
  cases hf : c.finPrincipalMinorarLaTributacion <;> cases hp : c.sePresumeQueNoHuboCambio <;>
    simp_all

/-- [Ley22/2009 28.4] Que la tributación efectiva no sea menor que la anterior impide la presunción
aunque la base imponible se haya duplicado y se vuelva a la Comunidad de origen; sin fin fiscal declarado
el cambio produce efecto. -/
theorem si_no_se_tributa_menos_no_hay_presuncion :
    ({ cambioSospechoso with tributacionEfectivaNuevaResidencia := euros 15000 }).noProduceEfecto =
      false := by
  decide

/-- [Ley22/2009 28.4] La presunción se refiere sólo al rendimiento cedido del IRPF y del Patrimonio:
no alcanza al Impuesto sobre Sucesiones y Donaciones. -/
def afectadaPorLaPresuncion : TributoCedido → Bool
  | .irpf | .patrimonio => true
  | _ => false

theorem la_presuncion_no_alcanza_al_impuesto_de_sucesiones :
    afectadaPorLaPresuncion .sucesionesYDonaciones = false ∧
      afectadaPorLaPresuncion .patrimonio = true := by
  decide

/-- [Ley22/2009 28.4] La regla general del párrafo 1.º —el cambio con objeto principal de minorar la
tributación no produce efecto— alcanza a todos los tributos total o parcialmente cedidos del art. 25.1 y
no se limita a los dos de la presunción: el Impuesto sobre Sucesiones y Donaciones queda fuera de la
presunción del párrafo 2.º y dentro de la regla general. -/
theorem la_regla_general_alcanza_a_los_demas_tributos_cedidos :
    (todosLosTributosCedidos.filter afectadaPorLaPresuncion).length = 2 ∧
      afectadaPorLaPresuncion .sucesionesYDonaciones = false ∧
        cambioConFinFiscalEnElISD.noProduceEfecto = true := by
  decide

/-- Datos de la autoliquidación complementaria del art. 28.3. -/
structure AutoliquidacionComplementaria where
  /-- El art. 28.4 determina que debe considerarse que no ha existido cambio de residencia. -/
  sePresumeQueNoHuboCambio : Bool
  /-- Cuota ingresada con la autoliquidación presentada en la nueva residencia. -/
  cuotaIngresada : Centimos
  /-- Cuota que resulta con la residencia que se mantiene. -/
  cuotaConLaResidenciaQueSeMantiene : Centimos
  interesesDeDemora : Centimos
  /-- Año en que concurren las circunstancias del art. 28.4 que determinan que deba considerarse que no
  ha existido cambio de residencia. -/
  anioEnQueConcurrenLasCircunstancias : Nat
  deriving Repr

/-- [Ley22/2009 28.3] Cuando en virtud del apartado 4 deba considerarse que no ha existido cambio de
residencia hay que presentar autoliquidaciones complementarias: el supuesto se recibe ya resuelto en el
dato, tanto si opera la presunción del párrafo 2.º como si el cambio no produce efecto por la regla general
del párrafo 1.º. -/
def AutoliquidacionComplementaria.exigible (a : AutoliquidacionComplementaria) : Bool :=
  a.sePresumeQueNoHuboCambio

/-- [Ley22/2009 28.3] Importe de la complementaria: la diferencia de cuota más los intereses de
demora. -/
def AutoliquidacionComplementaria.aIngresar (a : AutoliquidacionComplementaria) : Centimos :=
  (a.cuotaConLaResidenciaQueSeMantiene - a.cuotaIngresada) + a.interesesDeDemora

/-- [Ley22/2009 28.3] Con 12.000 € ingresados y 15.000 € de cuota según la residencia que se mantiene,
más 300 € de intereses de demora, la complementaria asciende a 3.300 €. -/
example :
    (⟨true, euros 12000, euros 15000, euros 300, 2026⟩ : AutoliquidacionComplementaria).aIngresar =
      euros 3300 := by
  decide

/-- [Ley22/2009 28.3] Sin la presunción del art. 28.4 no hay autoliquidación complementaria que
presentar. -/
theorem sin_presuncion_no_hay_complementaria (a : AutoliquidacionComplementaria)
    (h : a.sePresumeQueNoHuboCambio = false) : a.exigible = false := by
  simpa [AutoliquidacionComplementaria.exigible] using h

/-- [Ley22/2009 28.3] La complementaria incluye siempre los intereses de demora: con intereses
positivos, lo que se ingresa supera la simple diferencia de cuota. -/
theorem la_complementaria_incluye_intereses (cuotaIngresada cuotaMantenida intereses : Centimos)
    (anio : Nat) (h : 0 < intereses) :
    cuotaMantenida - cuotaIngresada <
      (⟨true, cuotaIngresada, cuotaMantenida, intereses, anio⟩ :
        AutoliquidacionComplementaria).aIngresar := by
  unfold AutoliquidacionComplementaria.aIngresar
  exact Nat.lt_add_of_pos_right h

/-- [Ley22/2009 28.3] Año cuyo plazo de presentación de las declaraciones del IRPF cierra el de la
autoliquidación complementaria: el año en que concurran las circunstancias del art. 28.4. -/
def AutoliquidacionComplementaria.anioQueCierraElPlazo (a : AutoliquidacionComplementaria) : Nat :=
  a.anioEnQueConcurrenLasCircunstancias

/-- [Ley22/2009 28.3] Presentación de la autoliquidación complementaria: en qué año se presenta y si la
presentación cae antes de concluir el plazo de las declaraciones del IRPF del año que cierra el plazo. -/
structure PresentacionComplementaria where
  autoliquidacion : AutoliquidacionComplementaria
  anioDePresentacion : Nat
  /-- La presentación se hace antes de que concluya el plazo de presentación de las declaraciones del
  IRPF del año en que concurren las circunstancias. -/
  antesDeConcluirElPlazoDelIRPF : Bool

/-- [Ley22/2009 28.3] `true` si la complementaria se presenta en plazo: en un año anterior al que cierra el
plazo o, dentro de ese mismo año, antes de que concluya el plazo de las declaraciones del IRPF. Presentarla
en un año posterior está fuera de plazo aunque se presente dentro del plazo de otro ejercicio. -/
def PresentacionComplementaria.enPlazo (p : PresentacionComplementaria) : Bool :=
  if p.anioDePresentacion < p.autoliquidacion.anioQueCierraElPlazo then true
  else if p.anioDePresentacion = p.autoliquidacion.anioQueCierraElPlazo then
    p.antesDeConcluirElPlazoDelIRPF
  else false

example :
    (⟨⟨true, euros 12000, euros 15000, euros 300, 2026⟩, 2026, true⟩ :
      PresentacionComplementaria).enPlazo = true := by
  decide
example :
    (⟨⟨true, euros 12000, euros 15000, euros 300, 2026⟩, 2026, false⟩ :
      PresentacionComplementaria).enPlazo = false := by
  decide
example :
    (⟨⟨true, euros 12000, euros 15000, euros 300, 2026⟩, 2027, true⟩ :
      PresentacionComplementaria).enPlazo = false := by
  decide

/-- [Ley22/2009 28.3] Si las circunstancias del art. 28.4 concurren en 2026, la complementaria se presenta
en plazo el mismo 2026 —antes de que concluya el plazo del IRPF de ese ejercicio— y en 2027 ya es
extemporánea, aunque se presente dentro del plazo del IRPF de 2027. -/
theorem el_plazo_es_el_del_irpf_del_anio_de_las_circunstancias :
    (⟨⟨true, euros 12000, euros 15000, euros 300, 2026⟩, 2026, true⟩ :
        PresentacionComplementaria).enPlazo = true ∧
      (⟨⟨true, euros 12000, euros 15000, euros 300, 2026⟩, 2027, true⟩ :
        PresentacionComplementaria).enPlazo = false := by
  decide

/-- [Ley22/2009 28.3] La complementaria presentada en un año posterior al que cierra el plazo está fuera de
plazo con independencia de en qué momento de ese año se presente. -/
theorem la_complementaria_posterior_es_extemporanea (p : PresentacionComplementaria)
    (h : p.autoliquidacion.anioQueCierraElPlazo < p.anioDePresentacion) : p.enPlazo = false := by
  unfold PresentacionComplementaria.enPlazo
  rw [ite_eq_right (Nat.not_lt.mpr (Nat.le_of_lt h)),
    ite_eq_right (by simp [Nat.ne_of_gt h])]

/-- [Ley22/2009 28.3] Presentarla antes del año que cierra el plazo no es extemporáneo: el precepto fija el
último día, no el primero. -/
theorem presentarla_antes_del_plazo_esta_en_plazo (p : PresentacionComplementaria)
    (h : p.anioDePresentacion < p.autoliquidacion.anioQueCierraElPlazo) : p.enPlazo = true := by
  unfold PresentacionComplementaria.enPlazo
  rw [ite_eq_left h]

/-! ### Reglas especiales de los apartados 5 y 6 del art. 28 -/

/-- [Ley22/2009 28.5] Persona física residente en España que no permanece en el territorio más de
ciento ochenta y tres días durante el año natural. -/
structure SinPermanenciaSuficiente where
  diasEnEspana : Nat
  /-- Comunidad en la que radica el núcleo principal o la base de sus actividades o de sus intereses
  económicos. -/
  nucleoDeActividadesOIntereses : ComunidadAutonoma

/-- [Ley22/2009 28.5] Con ciento ochenta y tres días o menos de permanencia en España, la residencia se
fija en la Comunidad del núcleo principal o de la base de las actividades o intereses económicos. -/
def SinPermanenciaSuficiente.residencia (r : SinPermanenciaSuficiente) : Option ComunidadAutonoma :=
  if r.diasEnEspana ≤ 183 then some r.nucleoDeActividadesOIntereses else none

example : (⟨183, .madrid⟩ : SinPermanenciaSuficiente).residencia = some .madrid := by decide
example : (⟨184, .madrid⟩ : SinPermanenciaSuficiente).residencia = none := by decide
example : (⟨0, .galicia⟩ : SinPermanenciaSuficiente).residencia = some .galicia := by decide

/-- [Ley22/2009 28.5] Hasta ciento ochenta y tres días inclusive manda el núcleo de actividades o
intereses económicos. -/
theorem hasta_ciento_ochenta_y_tres_dias_manda_el_nucleo (r : SinPermanenciaSuficiente)
    (h : r.diasEnEspana ≤ 183) : r.residencia = some r.nucleoDeActividadesOIntereses := by
  unfold SinPermanenciaSuficiente.residencia
  rw [ite_eq_left h]

/-- [Ley22/2009 28.5] A partir de ciento ochenta y cuatro días la regla especial no se aplica y la
residencia se fija por el art. 28.1. -/
theorem con_ciento_ochenta_y_cuatro_dias_no_se_aplica_la_regla (r : SinPermanenciaSuficiente)
    (h : 183 < r.diasEnEspana) : r.residencia = none := by
  unfold SinPermanenciaSuficiente.residencia
  rw [ite_eq_right (Nat.not_le.mpr h)]

/-- [Ley22/2009 28.6] Persona física residente en España por la presunción del último párrafo del
apartado 1 del art. 9 de la Ley 35/2006 (cónyuge no separado legalmente e hijos menores que dependan
de ella). -/
structure PresuncionFamiliar where
  /-- Se aplica la presunción del último párrafo del art. 9.1 de la Ley 35/2006. -/
  aplicaLaPresuncionDelArt91 : Bool
  /-- Comunidad en la que residen habitualmente el cónyuge no separado legalmente y los hijos menores
  que dependan de ella. -/
  comunidadDeLaFamilia : ComunidadAutonoma

/-- [Ley22/2009 28.6] Con la presunción familiar la residencia es la de la Comunidad donde residen
habitualmente el cónyuge y los hijos menores. -/
def PresuncionFamiliar.residencia (p : PresuncionFamiliar) : Option ComunidadAutonoma :=
  if p.aplicaLaPresuncionDelArt91 then some p.comunidadDeLaFamilia else none

example : (⟨true, .murcia⟩ : PresuncionFamiliar).residencia = some .murcia := by decide
example : (⟨false, .murcia⟩ : PresuncionFamiliar).residencia = none := by decide

/-- [Ley22/2009 28.6] Aplicándose la presunción, la residencia es la de la familia y no otra. -/
theorem con_la_presuncion_familiar_manda_la_residencia_de_la_familia (p : PresuncionFamiliar)
    (h : p.aplicaLaPresuncionDelArt91 = true) :
    p.residencia = some p.comunidadDeLaFamilia := by
  unfold PresuncionFamiliar.residencia
  rw [ite_eq_left h]

/-- [Ley22/2009 28.6] Sin la presunción del art. 9.1 de la Ley 35/2006 no hay regla familiar que
aplicar. -/
theorem sin_la_presuncion_del_art_9_no_hay_regla_familiar (p : PresuncionFamiliar)
    (h : p.aplicaLaPresuncionDelArt91 = false) : p.residencia = none := by
  unfold PresuncionFamiliar.residencia
  rw [ite_eq_right (by simp [h])]

/-! ## Domicilio fiscal de las personas jurídicas (art. 29) -/

/-- Datos del domicilio fiscal de una persona jurídica. El art. 29 no fija criterios propios: remite a
la Ley 58/2003, de modo que se modela el criterio del art. 48.2 de la Ley General Tributaria (domicilio
social con la gestión centralizada y, en su defecto, el lugar de la gestión o dirección, y en último
término el mayor valor del inmovilizado).
ENLACE: LGT art. 48.2, letra b) (LeyEspanola.LGT) — versión mínima para no importar todo el módulo. -/
structure DomicilioFiscal where
  domicilioSocial : ComunidadAutonoma
  /-- La gestión administrativa y la dirección de los negocios están efectivamente centralizadas en el
  domicilio social. -/
  gestionCentralizadaEnElDomicilioSocial : Bool
  /-- Lugar en el que se lleva a cabo la gestión o dirección, si no lo está en el domicilio social. -/
  lugarDeLaGestionYDireccion : ComunidadAutonoma
  /-- Lugar donde radica el mayor valor del inmovilizado, si no puede determinarse el domicilio por los
  criterios anteriores. -/
  mayorValorDelInmovilizado : ComunidadAutonoma
  determinablePorLosCriteriosAnteriores : Bool

/-- [Ley22/2009 29] La persona jurídica tiene su domicilio fiscal en la Comunidad que resulte de la Ley
58/2003: el domicilio social si allí está centralizada la gestión, el lugar de la gestión o dirección en
otro caso y, si no puede determinarse, el del mayor valor del inmovilizado. -/
def DomicilioFiscal.comunidad (d : DomicilioFiscal) : ComunidadAutonoma :=
  if d.determinablePorLosCriteriosAnteriores then
    if d.gestionCentralizadaEnElDomicilioSocial then d.domicilioSocial
    else d.lugarDeLaGestionYDireccion
  else d.mayorValorDelInmovilizado

example :
    (⟨.madrid, true, .galicia, .cataluna, true⟩ : DomicilioFiscal).comunidad = .madrid := by decide
example :
    (⟨.madrid, false, .galicia, .cataluna, true⟩ : DomicilioFiscal).comunidad = .galicia := by decide
example :
    (⟨.madrid, false, .galicia, .cataluna, false⟩ : DomicilioFiscal).comunidad = .cataluna := by
  decide

/-- [Ley22/2009 29] Con la gestión centralizada en el domicilio social, el domicilio fiscal es el social
aunque la dirección se lleve en otra Comunidad... o precisamente porque allí está centralizada. -/
theorem con_gestion_centralizada_manda_el_domicilio_social (d : DomicilioFiscal)
    (h : d.gestionCentralizadaEnElDomicilioSocial = true)
    (ha : d.determinablePorLosCriteriosAnteriores = true) :
    d.comunidad = d.domicilioSocial := by
  unfold DomicilioFiscal.comunidad
  rw [ite_eq_left ha, ite_eq_left h]

/-- [Ley22/2009 29] Sin gestión centralizada en el domicilio social, el domicilio fiscal es el lugar de
la gestión o dirección. -/
theorem sin_gestion_centralizada_manda_el_lugar_de_la_gestion (d : DomicilioFiscal)
    (h : d.gestionCentralizadaEnElDomicilioSocial = false)
    (ha : d.determinablePorLosCriteriosAnteriores = true) :
    d.comunidad = d.lugarDeLaGestionYDireccion := by
  unfold DomicilioFiscal.comunidad
  rw [ite_eq_left ha, ite_eq_right (by simp [h])]

/-- [Ley22/2009 29] Si no puede determinarse por los criterios anteriores, prevalece el mayor valor del
inmovilizado. -/
theorem sin_criterios_anteriores_manda_el_mayor_inmovilizado (d : DomicilioFiscal)
    (h : d.determinablePorLosCriteriosAnteriores = false) :
    d.comunidad = d.mayorValorDelInmovilizado := by
  unfold DomicilioFiscal.comunidad
  rw [ite_eq_right (by simp [h])]

/-! ## Sección 3.ª — Puntos de conexión por tributo (arts. 30 a 44 bis) -/

/-! ### Impuesto sobre la Renta de las Personas Físicas (art. 30) -/

/-- [Ley22/2009 30.1] [Ley22/2009 30.2] El rendimiento del IRPF se entiende producido en el territorio
de la Comunidad Autónoma en la que el contribuyente tiene su residencia habitual. -/
def puntoConexionIRPF (residenciaHabitual : ComunidadAutonoma) : ComunidadAutonoma :=
  residenciaHabitual

example : puntoConexionIRPF .madrid = .madrid := by decide

/-- [Ley22/2009 30.2] El IRPF no se localiza por el lugar donde se obtiene la renta sino por la
residencia del contribuyente: quien reside en Madrid y trabaja en Cataluña genera rendimiento cedido a
Madrid. -/
theorem el_irpf_se_localiza_por_la_residencia_y_no_por_el_lugar_de_la_renta
    (residencia lugarDeLaRenta : ComunidadAutonoma) (h : residencia ≠ lugarDeLaRenta) :
    puntoConexionIRPF residencia ≠ lugarDeLaRenta := by
  simpa [puntoConexionIRPF] using h

/-- Miembro de una unidad familiar a efectos del art. 30.3. -/
structure MiembroDeLaUnidadFamiliar where
  residenciaHabitual : ComunidadAutonoma
  /-- Base liquidable del miembro, determinada con las reglas de individualización del impuesto. -/
  baseLiquidable : Centimos
  deriving Repr

/-- Mayor base liquidable de la unidad familiar. -/
def mayorBaseLiquidableDeLaUnidadFamiliar (miembros : List MiembroDeLaUnidadFamiliar) : Centimos :=
  miembros.foldl (fun acc m => if acc ≤ m.baseLiquidable then m.baseLiquidable else acc) 0

/-- Comunidades en las que reside algún miembro con la mayor base liquidable de la unidad familiar. -/
def comunidadesConLaMayorBaseLiquidable (miembros : List MiembroDeLaUnidadFamiliar) :
    List ComunidadAutonoma :=
  comunidades.filter fun ca =>
    miembros.any fun m =>
      m.residenciaHabitual == ca && m.baseLiquidable == mayorBaseLiquidableDeLaUnidadFamiliar miembros

/-- [Ley22/2009 30.3] En la tributación conjunta de una unidad familiar con miembros residentes en
Comunidades distintas, el rendimiento se entiende producido en la Comunidad del miembro con mayor base
liquidable; `none` si hay más de una Comunidad con la mayor base.
Interpretación: el art. 30.3 no resuelve el empate entre dos miembros con la misma base liquidable en
Comunidades distintas y el modelo no lo inventa: devuelve que el punto de conexión no queda
determinado.
Caso: dos cónyuges con 30.000 € cada uno, uno residente en Madrid y otro en Galicia, que tributan
conjuntamente: el modelo no atribuye el rendimiento a ninguna de las dos Comunidades.
Fuente: Ley 22/2009, art. 30.3 (BOE-A-2009-20375). -/
def comunidadesDeLaUnidadFamiliar (miembros : List MiembroDeLaUnidadFamiliar) : List ComunidadAutonoma :=
  comunidadesConLaMayorBaseLiquidable miembros

/-- [Ley22/2009 30.3] Comunidad a la que se cede el rendimiento del IRPF de una unidad familiar que
tributa conjuntamente. -/
def puntoConexionUnidadFamiliar (miembros : List MiembroDeLaUnidadFamiliar) : Option ComunidadAutonoma :=
  match comunidadesDeLaUnidadFamiliar miembros with
  | [ca] => some ca
  | _ => none

/-- [Ley22/2009 30.3] Dos cónyuges con residencias distintas que tributan conjuntamente: el rendimiento
se cede a la Comunidad del que tiene mayor base liquidable, no a la del cónyuge con más renta bruta ni
a la del domicilio conyugal. -/
theorem la_unidad_familiar_se_atribuye_al_miembro_con_mayor_base_liquidable :
    puntoConexionUnidadFamiliar
        [⟨.madrid, euros 30000⟩, ⟨.galicia, euros 20000⟩] = some .madrid := by
  decide

example :
    puntoConexionUnidadFamiliar [⟨.galicia, euros 20000⟩, ⟨.murcia, euros 45000⟩] =
      some .murcia := by
  decide

/-- [Ley22/2009 30.3] Con la misma base liquidable en dos Comunidades el art. 30.3 no decide. -/
theorem el_empate_de_bases_liquidables_no_tiene_punto_de_conexion :
    puntoConexionUnidadFamiliar
        [⟨.madrid, euros 30000⟩, ⟨.galicia, euros 30000⟩] = none := by
  decide

/-- [Ley22/2009 30.3] Si todos los miembros residen en la misma Comunidad el empate no existe: la
Comunidad es una sola. -/
theorem la_misma_comunidad_no_es_un_empate :
    puntoConexionUnidadFamiliar
        [⟨.madrid, euros 30000⟩, ⟨.madrid, euros 30000⟩] = some .madrid := by
  decide

/-! ### Impuesto sobre el Patrimonio (art. 31) -/

/-- [Ley22/2009 31.2] El rendimiento del Impuesto sobre el Patrimonio se entiende producido donde el
sujeto pasivo tiene su residencia habitual, que es la del IRPF a la fecha del devengo ([Ley22/2009
28.2]). -/
def puntoConexionPatrimonio (d : DatosPatrimonio) : ComunidadAutonoma :=
  residenciaEnPatrimonio d.residenciaIRPF

example : puntoConexionPatrimonio ⟨.andalucia, .madrid⟩ = .andalucia := by decide

/-! ### Impuesto sobre Sucesiones y Donaciones (art. 32) -/

/-- [Ley22/2009 32.2] Supuestos de conexión del Impuesto sobre Sucesiones y Donaciones para sujetos
pasivos residentes en España. -/
inductive SupuestoISD where
  /-- [Ley22/2009 32.2] a) Adquisiciones «mortis causa» y cantidades percibidas por beneficiarios de
  seguros sobre la vida que se acumulen a la restante porción hereditaria. -/
  | mortisCausaYCantidadesDeSegurosDeVida
  /-- [Ley22/2009 32.2] b) Donaciones de bienes inmuebles, incluida la transmisión a título gratuito
  de los valores del art. 108 de la Ley 24/1988. -/
  | donacionDeBienesInmuebles
  /-- [Ley22/2009 32.2] c) Donaciones de los demás bienes y derechos. -/
  | donacionDeDemasBienesYDerechos
  deriving DecidableEq, Repr

/-- [Ley22/2009 32.2] Hecho imponible del Impuesto sobre Sucesiones y Donaciones con los datos de
conexión de cada letra: la residencia habitual del causante a la fecha del devengo, el lugar donde
radica el inmueble donado y la residencia habitual del donatario. -/
structure HechoImponibleISD where
  supuesto : SupuestoISD
  /-- Residencia habitual del causante a la fecha del devengo, localizada por el art. 28.1.1.º b)
  ([Ley22/2009 32.5]). -/
  residenciaDelCausante : ComunidadAutonoma
  /-- Comunidad en la que radica el inmueble donado (o los inmuebles de la entidad cuyos valores se
  donan). -/
  comunidadDelInmueble : ComunidadAutonoma
  /-- Residencia habitual del donatario a la fecha del devengo, localizada por el art. 28.1.1.º b)
  ([Ley22/2009 32.5]). -/
  residenciaDelDonatario : ComunidadAutonoma

/-- [Ley22/2009 32.2] Punto de conexión del Impuesto sobre Sucesiones y Donaciones: la residencia del
causante en las adquisiciones «mortis causa», el lugar del inmueble en la donación de inmuebles y la
residencia del donatario en la donación de los demás bienes. -/
def puntoConexionISD (h : HechoImponibleISD) : ComunidadAutonoma :=
  match h.supuesto with
  | .mortisCausaYCantidadesDeSegurosDeVida => h.residenciaDelCausante
  | .donacionDeBienesInmuebles => h.comunidadDelInmueble
  | .donacionDeDemasBienesYDerechos => h.residenciaDelDonatario

/-- [Ley22/2009 32.2] Hecho imponible del ISD a partir de los dos rasgos que fijan el supuesto: si es
«mortis causa» y, en las donaciones, si lo donado son inmuebles —o los valores del art. 108 de la Ley
24/1988, que se asimilan a ellos (letra b), párrafo 2.º)—. -/
def hechoImponibleISD (esMortisCausa : Bool) (esInmuebleOValorArt108LMV : Bool)
    (residenciaDelCausante comunidadDelInmueble residenciaDelDonatario : ComunidadAutonoma) :
    HechoImponibleISD where
  supuesto :=
    if esMortisCausa then .mortisCausaYCantidadesDeSegurosDeVida
    else if esInmuebleOValorArt108LMV then .donacionDeBienesInmuebles else .donacionDeDemasBienesYDerechos
  residenciaDelCausante := residenciaDelCausante
  comunidadDelInmueble := comunidadDelInmueble
  residenciaDelDonatario := residenciaDelDonatario

example :
    puntoConexionISD (hechoImponibleISD true false .madrid .galicia .cataluna) = .madrid := by decide
example :
    puntoConexionISD (hechoImponibleISD false true .madrid .galicia .cataluna) = .galicia := by decide
example :
    puntoConexionISD (hechoImponibleISD false false .madrid .galicia .cataluna) = .cataluna := by decide

/-- [Ley22/2009 32.2] En las adquisiciones «mortis causa» manda la residencia del causante, aunque el
heredero resida en otra Comunidad y los inmuebles de la herencia estén en una tercera. -/
theorem en_la_herencia_manda_la_residencia_del_causante (h : HechoImponibleISD)
    (hs : h.supuesto = .mortisCausaYCantidadesDeSegurosDeVida) :
    puntoConexionISD h = h.residenciaDelCausante := by
  unfold puntoConexionISD
  rw [hs]

/-- [Ley22/2009 32.2] En la donación de inmuebles manda el lugar del inmueble y no la residencia del
donatario: donatario en Galicia, inmueble en Madrid, rendimiento cedido a Madrid. -/
theorem en_la_donacion_de_inmueble_manda_el_lugar_del_inmueble :
    puntoConexionISD (hechoImponibleISD false true .aragon .madrid .galicia) = .madrid ∧
      puntoConexionISD (hechoImponibleISD false true .aragon .madrid .galicia) ≠ .galicia := by
  decide

/-- [Ley22/2009 32.2] Los valores del art. 108 de la Ley 24/1988 se asimilan a los inmuebles de la
entidad: el rendimiento se atribuye a la Comunidad donde radican, con independencia de dónde residan el
causante y el donatario.
Caso: se donan acciones de una sociedad cuyo activo son inmuebles en Madrid, residiendo el donatario en
Galicia y el causante en Aragón: el rendimiento se cede a Madrid, y dar la vuelta a las dos residencias no
cambia el resultado.
Fuente: Ley 22/2009, art. 32.2.b), párrafo 2.º (BOE-A-2009-20375). -/
theorem los_valores_del_art_108_se_tratan_como_inmuebles :
    puntoConexionISD (hechoImponibleISD false true .aragon .madrid .galicia) =
        puntoConexionISD (hechoImponibleISD false true .galicia .madrid .aragon) ∧
      puntoConexionISD (hechoImponibleISD false true .aragon .madrid .galicia) = .madrid := by
  decide

/-- [Ley22/2009 32.2] En la donación de los demás bienes manda la residencia del donatario. -/
theorem en_la_donacion_de_muebles_manda_el_donatario :
    puntoConexionISD (hechoImponibleISD false false .aragon .madrid .galicia) = .galicia := by
  decide

/-- [Ley22/2009 32.5] Días de permanencia en el período de los cinco años del art. 28.1.1.º b): 1.095 días
—tres años— en Madrid y 730 —los dos últimos— en Galicia. -/
def permanenciaEnLosCincoAniosDelISD : ComunidadAutonoma → Nat :=
  fun ca => if ca = .madrid then 1095 else if ca = .galicia then 730 else 0

/-- [Ley22/2009 32.5] El causante y el donatario se localizan con el período de los cinco años del
art. 28.1.1.º b), no con el período impositivo del IRPF. Quien pasó 1.095 días —tres años— en Madrid y
sólo 730 —los dos últimos— en Galicia se localiza en Madrid: la herencia y la donación de los demás bienes
se ceden a Madrid, aunque contando sólo el último año la mayoría de días esté en Galicia. -/
theorem el_isd_localiza_al_causante_y_al_donatario_por_cinco_anios :
    puntoConexionISD
        (hechoImponibleISD true false ((porMasDias permanenciaEnLosCincoAniosDelISD).getD .galicia)
          .aragon .cataluna) = .madrid ∧
      puntoConexionISD
        (hechoImponibleISD false false .aragon .cataluna
          ((porMasDias permanenciaEnLosCincoAniosDelISD).getD .galicia)) = .madrid ∧
        porMasDias (fun ca => if ca = .madrid then 365 else if ca = .galicia then 730 else 0) =
          some .galicia := by
  decide

/-! ### Reparto por tipo medio (arts. 32.3 y 32.4) -/

/-- Tipo medio en puntos básicos que, según las normas de la Comunidad, corresponde al valor de la
totalidad de los bienes transmitidos. -/
def tipoMedioEnPuntosBasicos (cuotaTotal valorTotal : Centimos) : PuntosBasicos :=
  if valorTotal = 0 then 0 else cuotaTotal * 10000 / valorTotal

/-- [Ley22/2009 32.3] [Ley22/2009 32.4] Cuota que corresponde a una Comunidad: se aplica al valor de
los bienes cuyo rendimiento se le atribuye el tipo medio que correspondería a la totalidad de los
transmitidos o acumulados. -/
def cuotaPorTipoMedio (valorAtribuido cuotaTotal valorTotal : Centimos) : Centimos :=
  aplicarPuntosBasicos valorAtribuido (tipoMedioEnPuntosBasicos cuotaTotal valorTotal)

example : cuotaPorTipoMedio (euros 600) (euros 100) (euros 1000) = euros 60 := by decide
example : tipoMedioEnPuntosBasicos (euros 100) (euros 1000) = 1000 := by decide

/-- [Ley22/2009 32.3] Donados en un solo documento inmuebles en dos Comunidades por valor de 600 € y
400 €, con una cuota total de 100 €, cada una recibe lo que resulta de su parte al tipo medio del
10 %: 60 € y 40 €, que suman la cuota total. -/
theorem el_reparto_por_tipo_medio_agota_la_cuota :
    cuotaPorTipoMedio (euros 600) (euros 100) (euros 1000) = euros 60 ∧
      cuotaPorTipoMedio (euros 400) (euros 100) (euros 1000) = euros 40 ∧
        cuotaPorTipoMedio (euros 600) (euros 100) (euros 1000) +
            cuotaPorTipoMedio (euros 400) (euros 100) (euros 1000) = euros 100 := by
  decide

/-- [Ley22/2009 32.4] En la acumulación de donaciones se toma el valor de la totalidad de los bienes
acumulados —los de donaciones anteriores y los actualmente transmitidos—: con 400 € donados hoy sobre
1.000 € acumulados y una cuota acumulada de 100 €, la Comunidad recibe 40 €. -/
theorem en_la_acumulacion_se_toma_la_totalidad :
    cuotaPorTipoMedio (euros 400) (euros 100) (euros 400 + euros 600) = euros 40 := by
  decide

/-- [Ley22/2009 32.3] Sin valor total no hay tipo medio que aplicar: la cuota es cero. -/
theorem sin_valor_total_no_hay_tipo_medio : tipoMedioEnPuntosBasicos (euros 100) 0 = 0 := by
  decide

/-! ### Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados (art. 33) -/

/-- [Ley22/2009 33.2] Supuestos de conexión del Impuesto sobre Transmisiones Patrimoniales y Actos
Jurídicos Documentados, en el orden de aplicación del art. 33.2. -/
inductive SupuestoITP where
  /-- [Ley22/2009 33.2] 1.º Escrituras, actas y testimonios gravados por la cuota fija de actos
  jurídicos documentados. -/
  | cuotaFijaDeDocumentosNotariales
  /-- [Ley22/2009 33.2] 2.º A) Documento con algún concepto sujeto a la cuota gradual del gravamen de
  actos jurídicos documentados, documentos notariales. -/
  | cuotaGradualDeDocumentosNotariales
  /-- [Ley22/2009 33.2] 2.º B) Actos o documentos que se refieran a operaciones societarias. -/
  | operacionesSocietarias
  /-- [Ley22/2009 33.2] 2.º C) 1.ª Transmisiones y arrendamientos de bienes inmuebles y constitución y
  cesión de derechos reales sobre ellos. -/
  | bienesInmuebles
  /-- [Ley22/2009 33.2] 2.º C) 2.ª Constitución de hipoteca mobiliaria o prenda sin desplazamiento, o
  actos sobre buques o aeronaves. -/
  | hipotecaMobiliariaPrendaOBuquesAeronaves
  /-- [Ley22/2009 33.2] 2.º C) 3.ª Transmisión de bienes muebles, semovientes o créditos y constitución
  y cesión de derechos reales sobre ellos. -/
  | bienesMueblesCreditosYDerechosReales
  /-- [Ley22/2009 33.2] 2.º C) 4.ª Transmisión de valores. -/
  | valores
  /-- [Ley22/2009 33.2] 2.º C) 5.ª Préstamos simples, fianzas, arrendamientos no inmobiliarios y
  pensiones. -/
  | prestamosFianzasArrendamientosNoInmobiliariosYPensiones
  /-- [Ley22/2009 33.2] 2.º C) 6.ª Documentos relativos a concesiones administrativas de bienes,
  ejecuciones de obras o explotaciones de servicios. -/
  | concesionesAdministrativas
  /-- [Ley22/2009 33.2] 2.º C) 7.ª Anotaciones preventivas que se practiquen en registros públicos. -/
  | anotacionesPreventivas
  /-- [Ley22/2009 33.2] 2.º C) 8.ª Letras de cambio, documentos que las suplen o realizan función de
  giro, pagarés, bonos y obligaciones. -/
  | letrasDeCambioYDocumentosQueLasSuplen
  deriving DecidableEq, Repr

/-- Datos de localización de un acto o documento sometido a ITP y AJD: los hechos que el art. 33.2
toma como puntos de conexión. -/
structure DocumentoITP where
  supuesto : SupuestoITP
  /-- [Ley22/2009 33.2] 1.º Comunidad en la que se autorizan u otorgan los documentos notariales. -/
  comunidadDeOtorgamiento : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º A) Comunidad en cuya circunscripción radica el Registro en el que debería
  inscribirse o anotarse. -/
  comunidadDelRegistro : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º B) a) Domicilio fiscal de la entidad, si está en una Comunidad. -/
  domicilioFiscalDeLaEntidad : Option ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º B) b) Domicilio social de la entidad, si está en una Comunidad. -/
  domicilioSocialDeLaEntidad : Option ComunidadAutonoma
  /-- El domicilio social está en el ámbito de otra Administración tributaria de un Estado miembro de
  la Unión Europea. -/
  domicilioSocialEnOtraAdministracionDeLaUnion : Bool
  /-- La sede de dirección efectiva está en el ámbito de otra Administración tributaria de un Estado
  miembro de la Unión Europea. -/
  sedeDeDireccionEfectivaEnOtraAdministracionDeLaUnion : Bool
  /-- [Ley22/2009 33.2] 2.º B) c) Comunidad en la que la entidad realiza operaciones de su tráfico. -/
  comunidadDeLasOperacionesDeLaEntidad : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 1.ª Comunidad en la que radican los inmuebles. -/
  comunidadDelInmueble : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 2.ª Comunidad de la circunscripción del Registro Mercantil o de Hipoteca
  Mobiliaria y Prenda sin Desplazamiento. -/
  comunidadDelRegistroMercantil : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 3.ª y 5.ª Residencia habitual del adquirente o del sujeto pasivo si es
  persona física y domicilio fiscal si es persona jurídica. -/
  comunidadDeResidenciaDelAdquirente : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 4.ª Comunidad en la que se formaliza la operación sobre valores. -/
  comunidadDeFormalizacion : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 6.ª Comunidad en la que radican, se ejecutan o se prestan los bienes,
  obras o servicios de la concesión. -/
  comunidadDeLaConcesion : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 7.ª Comunidad del órgano registral ante el que se practica la anotación
  preventiva. -/
  comunidadDelRegistroDeLaAnotacion : ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 8.ª Comunidad en la que se libra o emite el título, si no se libró en el
  extranjero. -/
  comunidadDelLibramiento : Option ComunidadAutonoma
  /-- [Ley22/2009 33.2] 2.º C) 8.ª Residencia habitual o domicilio fiscal del primer tenedor o titular,
  cuando el libramiento tuvo lugar en el extranjero. -/
  comunidadDeResidenciaDelPrimerTenedor : ComunidadAutonoma

/-- [Ley22/2009 33.2] 2.º B) Regla de las operaciones societarias: el domicilio fiscal de la entidad;
después, el domicilio social si la sede de dirección efectiva no está en otra Administración tributaria
de un Estado miembro de la Unión Europea; y después, el lugar de las operaciones si ni la sede ni el
domicilio social están en otra Administración de un Estado miembro. `none` si ninguna de las tres
reglas concurre.
Laguna: el art. 33.2.2.º B) no dice a quién corresponde el rendimiento cuando la entidad tiene su
domicilio social en una Comunidad Autónoma y su sede de dirección efectiva en otro Estado miembro: la
letra b) exige que la sede no esté allí y la letra c) exige que tampoco el domicilio social esté en otra
Administración de un Estado miembro.
Caso: sociedad con domicilio social en Madrid, sede de dirección efectiva en Lisboa y operaciones en
Madrid, sin domicilio fiscal en ninguna Comunidad: el modelo no atribuye el rendimiento.
Fuente: Ley 22/2009, art. 33.2.2.º B) b) y c) (BOE-A-2009-20375). -/
def DocumentoITP.comunidadDeLaOperacionSocietaria (d : DocumentoITP) : Option ComunidadAutonoma :=
  match d.domicilioFiscalDeLaEntidad with
  | some ca => some ca
  | none =>
    if d.sedeDeDireccionEfectivaEnOtraAdministracionDeLaUnion then none
    else
      match d.domicilioSocialDeLaEntidad with
      | some ca => some ca
      | none =>
        if d.domicilioSocialEnOtraAdministracionDeLaUnion then none
        else some d.comunidadDeLasOperacionesDeLaEntidad

/-- [Ley22/2009 33.2] Punto de conexión del Impuesto sobre Transmisiones Patrimoniales y Actos
Jurídicos Documentados: la cuota fija de los documentos notariales donde se otorgan; la cuota gradual en
la Comunidad del Registro; las operaciones societarias por las reglas del domicilio fiscal, social y de
las operaciones; y los demás actos y contratos según su naturaleza y los bienes a que se refieran. -/
def puntoConexionITP (d : DocumentoITP) : Option ComunidadAutonoma :=
  match d.supuesto with
  | .cuotaFijaDeDocumentosNotariales => some d.comunidadDeOtorgamiento
  | .cuotaGradualDeDocumentosNotariales => some d.comunidadDelRegistro
  | .operacionesSocietarias => d.comunidadDeLaOperacionSocietaria
  | .bienesInmuebles => some d.comunidadDelInmueble
  | .hipotecaMobiliariaPrendaOBuquesAeronaves => some d.comunidadDelRegistroMercantil
  | .bienesMueblesCreditosYDerechosReales => some d.comunidadDeResidenciaDelAdquirente
  | .valores => some d.comunidadDeFormalizacion
  | .prestamosFianzasArrendamientosNoInmobiliariosYPensiones => some d.comunidadDeResidenciaDelAdquirente
  | .concesionesAdministrativas => some d.comunidadDeLaConcesion
  | .anotacionesPreventivas => some d.comunidadDelRegistroDeLaAnotacion
  | .letrasDeCambioYDocumentosQueLasSuplen =>
    match d.comunidadDelLibramiento with
    | some ca => some ca
    | none => some d.comunidadDeResidenciaDelPrimerTenedor

/-- Acto o documento con todos sus datos de conexión repartidos por Comunidades distintas, para probar
qué punto de conexión manda en cada supuesto. -/
def documentoITP (s : SupuestoITP) : DocumentoITP where
  supuesto := s
  comunidadDeOtorgamiento := .laRioja
  comunidadDelRegistro := .madrid
  domicilioFiscalDeLaEntidad := none
  domicilioSocialDeLaEntidad := none
  domicilioSocialEnOtraAdministracionDeLaUnion := false
  sedeDeDireccionEfectivaEnOtraAdministracionDeLaUnion := false
  comunidadDeLasOperacionesDeLaEntidad := .extremadura
  comunidadDelInmueble := .cataluna
  comunidadDelRegistroMercantil := .cantabria
  comunidadDeResidenciaDelAdquirente := .galicia
  comunidadDeFormalizacion := .aragon
  comunidadDeLaConcesion := .murcia
  comunidadDelRegistroDeLaAnotacion := .asturias
  comunidadDelLibramiento := some .canarias
  comunidadDeResidenciaDelPrimerTenedor := .andalucia

example : puntoConexionITP (documentoITP .cuotaFijaDeDocumentosNotariales) = some .laRioja := by decide
example : puntoConexionITP (documentoITP .cuotaGradualDeDocumentosNotariales) = some .madrid := by decide
example : puntoConexionITP (documentoITP .bienesInmuebles) = some .cataluna := by decide
example : puntoConexionITP (documentoITP .bienesMueblesCreditosYDerechosReales) = some .galicia := by
  decide
example : puntoConexionITP (documentoITP .valores) = some .aragon := by decide
example : puntoConexionITP (documentoITP .concesionesAdministrativas) = some .murcia := by decide
example : puntoConexionITP (documentoITP .anotacionesPreventivas) = some .asturias := by decide
example : puntoConexionITP (documentoITP .letrasDeCambioYDocumentosQueLasSuplen) = some .canarias := by
  decide
example : puntoConexionITP (documentoITP .hipotecaMobiliariaPrendaOBuquesAeronaves) = some .cantabria := by
  decide

/-- [Ley22/2009 33.2] La cuota fija de los documentos notariales se atribuye donde se autorizan u
otorgan, aunque el documento comprenda bienes en otra Comunidad. -/
theorem la_cuota_fija_notarial_va_al_lugar_del_otorgamiento (d : DocumentoITP)
    (h : d.supuesto = .cuotaFijaDeDocumentosNotariales) :
    puntoConexionITP d = some d.comunidadDeOtorgamiento := by
  unfold puntoConexionITP
  rw [h]

/-- [Ley22/2009 33.2] Sin perjuicio de la cuota fija, los restantes supuestos se ordenan así: primero
la cuota gradual (Registro) y, si el documento no tributa por ella, la naturaleza del acto. El mismo
documento con cuota gradual y con un inmueble en otra Comunidad se atribuye al Registro. -/
theorem la_cuota_gradual_prevalece_sobre_la_naturaleza_del_acto :
    puntoConexionITP (documentoITP .cuotaGradualDeDocumentosNotariales) = some .madrid ∧
      puntoConexionITP (documentoITP .bienesInmuebles) = some .cataluna := by
  decide

/-- [Ley22/2009 33.2] Las transmisiones y arrendamientos de inmuebles se atribuyen a la Comunidad donde
radican, no a la del adquirente: adquirente en Galicia, inmueble en Cataluña, rendimiento de Cataluña. -/
theorem los_inmuebles_mandan_sobre_la_residencia_del_adquirente (d : DocumentoITP)
    (h : d.supuesto = .bienesInmuebles) :
    puntoConexionITP d = some d.comunidadDelInmueble := by
  unfold puntoConexionITP
  rw [h]

/-- [Ley22/2009 33.2] Los bienes muebles y créditos se atribuyen a la Comunidad del adquirente. -/
theorem los_muebles_van_al_adquirente (d : DocumentoITP)
    (h : d.supuesto = .bienesMueblesCreditosYDerechosReales) :
    puntoConexionITP d = some d.comunidadDeResidenciaDelAdquirente := by
  unfold puntoConexionITP
  rw [h]

/-- [Ley22/2009 33.2] En las operaciones societarias el domicilio fiscal de la entidad prevalece sobre
su domicilio social y sobre el lugar de las operaciones. -/
theorem en_las_operaciones_societarias_manda_el_domicilio_fiscal :
    puntoConexionITP
        { documentoITP .operacionesSocietarias with
          domicilioFiscalDeLaEntidad := some .madrid } = some .madrid := by
  decide

/-- [Ley22/2009 33.2] Sin domicilio fiscal en una Comunidad, manda el domicilio social si la sede de
dirección efectiva no está en otra Administración tributaria de un Estado miembro de la Unión. -/
theorem sin_domicilio_fiscal_manda_el_domicilio_social :
    puntoConexionITP
        { documentoITP .operacionesSocietarias with
          domicilioSocialDeLaEntidad := some .cantabria } = some .cantabria := by
  decide

/-- [Ley22/2009 33.2] Sin domicilio fiscal ni domicilio social en una Comunidad y con la sede de
dirección efectiva fuera de otra Administración de un Estado miembro, manda el lugar de las operaciones
de la entidad. -/
theorem sin_domicilio_social_manda_el_lugar_de_las_operaciones :
    puntoConexionITP (documentoITP .operacionesSocietarias) = some .extremadura := by
  decide

/-- [Ley22/2009 33.2] Si el domicilio social está en el ámbito de otra Administración tributaria de un
Estado miembro, tampoco la letra c) concurre y el rendimiento queda sin atribuir. -/
theorem el_domicilio_social_en_otro_estado_miembro_tampoco_concurre :
    puntoConexionITP
        { documentoITP .operacionesSocietarias with
          domicilioSocialEnOtraAdministracionDeLaUnion := true } = none := by
  decide

/-- [Ley22/2009 33.2] La laguna del art. 33.2.2.º B): con el domicilio social en una Comunidad y la
sede de dirección efectiva en otro Estado miembro, ninguna de las tres reglas concurre y el modelo no
inventa un punto de conexión. -/
theorem la_laguna_de_las_operaciones_societarias :
    puntoConexionITP
        { documentoITP .operacionesSocietarias with
          domicilioSocialDeLaEntidad := some .madrid
          sedeDeDireccionEfectivaEnOtraAdministracionDeLaUnion := true } = none := by
  decide

/-- [Ley22/2009 33.2] Una letra de cambio librada en el extranjero se atribuye a la Comunidad del primer
tenedor o titular. -/
theorem la_letra_librada_en_el_extranjero_va_al_primer_tenedor :
    puntoConexionITP
        { documentoITP .letrasDeCambioYDocumentosQueLasSuplen with
          comunidadDelLibramiento := none } = some .andalucia := by
  decide

/-- [Ley22/2009 33.2] Reparto del rendimiento de una concesión de explotación de servicios que supera el
ámbito de una Comunidad Autónoma: la media aritmética de los porcentajes de población y superficie de
cada Comunidad implicada, en puntos básicos. -/
def porcentajeDeLaConcesionDeServicios (poblacion superficie : PuntosBasicos) : PuntosBasicos :=
  (poblacion + superficie) / 2

example : porcentajeDeLaConcesionDeServicios 6000 2000 = 4000 := by decide

/-- [Ley22/2009 33.2] Una Comunidad con el 60 % de la población y el 20 % de la superficie de una
concesión de servicios que excede su territorio recibe el 40 % del rendimiento. -/
theorem la_concesion_de_servicios_se_reparte_por_poblacion_y_superficie :
    porcentajeDeLaConcesionDeServicios 6000 2000 = 4000 ∧
      porcentajeDeLaConcesionDeServicios 10000 10000 = 10000 := by
  decide

/-- Mínimo de dos importes en céntimos. -/
def minimoDeCentimos (a b : Centimos) : Centimos :=
  if a ≤ b then a else b

/-- [Ley22/2009 33.2] 2.º C) 7.ª Cuota que corresponde a una Comunidad en el reparto a partes iguales de
una anotación preventiva, limitada a la que correspondería al valor real de los bienes en su territorio;
el exceso acrece a las demás. -/
def cuotaDeLaAnotacionPreventiva (rendimientoTotal numeroDeComunidades cuotaPorElValorReal : Centimos) :
    Centimos :=
  minimoDeCentimos (rendimientoTotal / numeroDeComunidades) cuotaPorElValorReal

example : cuotaDeLaAnotacionPreventiva (euros 300) 3 (euros 60) = euros 60 := by decide
example : cuotaDeLaAnotacionPreventiva (euros 300) 3 (euros 120) = euros 100 := by decide

/-- [Ley22/2009 33.2] El rendimiento de una anotación preventiva practicada en tres Comunidades se
reparte a partes iguales —100 € cada una de 300 €— salvo que el valor real de los bienes en una de
ellas sólo permita una cuota menor: entonces se limita a ésta y el exceso acrece a las demás. -/
theorem el_reparto_de_la_anotacion_se_limita_al_valor_real :
    cuotaDeLaAnotacionPreventiva (euros 300) 3 (euros 60) = euros 60 ∧
      cuotaDeLaAnotacionPreventiva (euros 300) 3 (euros 120) = euros 100 ∧
        cuotaDeLaAnotacionPreventiva (euros 300) 3 (euros 120) < euros 300 / 3 + 1 := by
  decide

/-- [Ley22/2009 33.2] El reparto de la anotación preventiva nunca supera la parte que resulta de dividir
el rendimiento entre las Comunidades implicadas. -/
theorem la_anotacion_no_supera_su_parte (total numero cuotaPorElValor : Centimos) :
    cuotaDeLaAnotacionPreventiva total numero cuotaPorElValor ≤ total / numero := by
  unfold cuotaDeLaAnotacionPreventiva minimoDeCentimos
  split
  · exact Nat.le_refl _
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

/-! ### Tributos sobre el Juego (art. 34) -/

/-- [Ley22/2009 34.2] [Ley22/2009 34.3] Supuestos de conexión de los Tributos sobre el Juego. -/
inductive SupuestoJuego where
  /-- [Ley22/2009 34.2] Tasa estatal sobre los juegos de suerte, envite o azar. -/
  | juegosDeSuerteEnviteOAzar
  /-- [Ley22/2009 34.3] a) Rifas, tómbolas y apuestas. -/
  | rifasTombolasYApuestas
  /-- [Ley22/2009 34.3] b) Combinaciones aleatorias. -/
  | combinacionesAleatorias
  deriving DecidableEq, Repr

/-- Datos de conexión de los Tributos sobre el Juego. -/
structure HechoJuego where
  supuesto : SupuestoJuego
  /-- [Ley22/2009 34.2] Comunidad en la que se realiza el hecho imponible. -/
  comunidadDelHechoImponible : ComunidadAutonoma
  /-- [Ley22/2009 34.3] a) Comunidad cuya Administración autoriza la celebración o habría sido
  competente para autorizarla. -/
  comunidadQueAutoriza : ComunidadAutonoma
  /-- [Ley22/2009 34.3] b) Comunidad a la que no excede el ámbito de la combinación aleatoria. -/
  comunidadDelAmbitoDeLaCombinacion : ComunidadAutonoma
  /-- El ámbito de la combinación aleatoria no excede los límites territoriales de esa Comunidad. -/
  ambitoDentroDeUnaSolaComunidad : Bool

/-- [Ley22/2009 34.2] [Ley22/2009 34.3] Punto de conexión de los Tributos sobre el Juego: el lugar del
hecho imponible en los juegos de suerte, envite o azar; la Comunidad que autoriza en rifas, tómbolas y
apuestas; y el ámbito de la combinación en las combinaciones aleatorias. -/
def puntoConexionJuego (h : HechoJuego) : Option ComunidadAutonoma :=
  match h.supuesto with
  | .juegosDeSuerteEnviteOAzar => some h.comunidadDelHechoImponible
  | .rifasTombolasYApuestas => some h.comunidadQueAutoriza
  | .combinacionesAleatorias =>
    if h.ambitoDentroDeUnaSolaComunidad then some h.comunidadDelAmbitoDeLaCombinacion else none

/-- Hecho de juego con todos los datos de conexión en Comunidades distintas. -/
def hechoJuego (s : SupuestoJuego) : HechoJuego where
  supuesto := s
  comunidadDelHechoImponible := .madrid
  comunidadQueAutoriza := .galicia
  comunidadDelAmbitoDeLaCombinacion := .murcia
  ambitoDentroDeUnaSolaComunidad := true

example : puntoConexionJuego (hechoJuego .juegosDeSuerteEnviteOAzar) = some .madrid := by decide
example : puntoConexionJuego (hechoJuego .rifasTombolasYApuestas) = some .galicia := by decide
example : puntoConexionJuego (hechoJuego .combinacionesAleatorias) = some .murcia := by decide

/-- [Ley22/2009 34.3] En rifas, tómbolas y apuestas manda la Comunidad que autoriza la celebración
—o que habría sido competente para autorizarla si se celebran sin solicitar autorización—, no la del
lugar del hecho imponible. -/
theorem en_las_rifas_manda_la_comunidad_que_autoriza (h : HechoJuego)
    (hs : h.supuesto = .rifasTombolasYApuestas) :
    puntoConexionJuego h = some h.comunidadQueAutoriza := by
  unfold puntoConexionJuego
  rw [hs]

/-- [Ley22/2009 34.3] Una combinación aleatoria cuyo ámbito excede la Comunidad no se le atribuye. -/
theorem la_combinacion_que_excede_el_territorio_no_se_atribuye :
    puntoConexionJuego { hechoJuego .combinacionesAleatorias with
        ambitoDentroDeUnaSolaComunidad := false } = none := by
  decide

/-- [Ley22/2009 34.2] En los juegos de suerte, envite o azar manda el lugar del hecho imponible. -/
theorem en_los_juegos_de_azar_manda_el_hecho_imponible :
    puntoConexionJuego (hechoJuego .juegosDeSuerteEnviteOAzar) = some .madrid ∧
      puntoConexionJuego (hechoJuego .juegosDeSuerteEnviteOAzar) ≠ some .galicia := by
  decide

/-! ### Índices territoriales del IVA y de los impuestos especiales (arts. 35 a 42) -/

/-- Índice territorial que sirve de punto de conexión a un impuesto sobre consumos: el que certifica el
Instituto Nacional de Estadística o elabora el Ministerio o el Comisionado para el Mercado de Tabacos,
en puntos básicos (10000 = 100 % del rendimiento imputable al conjunto de España). -/
structure IndiceDeConsumo where
  comunidad : ComunidadAutonoma
  /-- Índice territorial en puntos básicos sobre 10000. -/
  indice : PuntosBasicos

/-- [Ley22/2009 35.2] Rendimiento imputado a una Comunidad por su índice territorial de consumo. -/
def rendimientoPorIndice (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) : Centimos :=
  aplicarPuntosBasicos recaudacionEstatal i.indice

example : rendimientoPorIndice (euros 1000) ⟨.madrid, 3000⟩ = euros 300 := by decide
example : rendimientoPorIndice (euros 1000) ⟨.madrid, 10000⟩ = euros 1000 := by decide

/-- [Ley22/2009 35.1] El IVA cedido a una Comunidad: el 50 % del rendimiento que le corresponde por su
índice de consumo territorial. -/
def rendimientoCedidoIVA (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) : Centimos :=
  aplicarPorcentaje (rendimientoPorIndice recaudacionEstatal i) (porcentajeCedido .iva)

/-- [Ley22/2009 36.1] [Ley22/2009 36.2] La cerveza cedida: el 58 % del rendimiento imputado por el índice
de consumo territorial. -/
def rendimientoCedidoCerveza (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) : Centimos :=
  aplicarPorcentaje (rendimientoPorIndice recaudacionEstatal i) (porcentajeCedido .cerveza)

/-- [Ley22/2009 37.1] [Ley22/2009 37.2] El vino y bebidas fermentadas cedidos: el 58 % del rendimiento
imputado por el índice de consumo territorial. -/
def rendimientoCedidoVinoYBebidasFermentadas (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) :
    Centimos :=
  aplicarPorcentaje (rendimientoPorIndice recaudacionEstatal i) (porcentajeCedido .vinoYFermentadas)

/-- [Ley22/2009 38.1] [Ley22/2009 38.2] Los productos intermedios cedidos: el 58 % del rendimiento imputado
por el índice de consumo territorial. -/
def rendimientoCedidoProductosIntermedios (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) :
    Centimos :=
  aplicarPorcentaje (rendimientoPorIndice recaudacionEstatal i) (porcentajeCedido .productosIntermedios)

/-- [Ley22/2009 39.1] [Ley22/2009 39.2] El alcohol y bebidas derivadas cedidos: el 58 % del rendimiento
imputado por el índice de consumo territorial. -/
def rendimientoCedidoAlcoholYBebidasDerivadas (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) :
    Centimos :=
  aplicarPorcentaje (rendimientoPorIndice recaudacionEstatal i)
    (porcentajeCedido .alcoholYBebidasDerivadas)

/-- [Ley22/2009 42.1] La electricidad cedida: el 100 % del rendimiento imputado por el índice de consumo
neto de energía eléctrica. -/
def rendimientoCedidoElectricidad (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) : Centimos :=
  aplicarPorcentaje (rendimientoPorIndice recaudacionEstatal i) (porcentajeCedido .electricidad)

example : rendimientoCedidoIVA (euros 1000) ⟨.madrid, 10000⟩ = euros 500 := by decide
example : rendimientoCedidoCerveza (euros 1000) ⟨.madrid, 10000⟩ = euros 580 := by decide
example : rendimientoCedidoElectricidad (euros 1000) ⟨.madrid, 10000⟩ = euros 1000 := by decide

/-- [Ley22/2009 35.1] [Ley22/2009 35.2] Con un índice de consumo del 30 % sobre una recaudación estatal
de 1.000 €, la Comunidad recibe 300 € de rendimiento imputado y 150 € de IVA cedido: el índice y el
porcentaje de cesión se aplican los dos. -/
theorem el_iva_cede_la_mitad_de_lo_imputado_por_consumo :
    rendimientoCedidoIVA (euros 1000) ⟨.madrid, 3000⟩ = euros 150 ∧
      rendimientoPorIndice (euros 1000) ⟨.madrid, 3000⟩ = euros 300 := by
  decide

/-- [Ley22/2009 42.1] La electricidad, que se cede al 100 %, no sufre la reducción del 58 % de los
impuestos especiales de fabricación ni la del 50 % del IVA. -/
theorem la_electricidad_se_cede_entera :
    rendimientoCedidoElectricidad (euros 1000) ⟨.madrid, 10000⟩ = euros 1000 ∧
      rendimientoCedidoCerveza (euros 1000) ⟨.madrid, 10000⟩ = euros 580 ∧
        rendimientoCedidoIVA (euros 1000) ⟨.madrid, 10000⟩ = euros 500 := by
  decide

/-- [Ley22/2009 36.1] Los cuatro impuestos especiales de fabricación con índice de consumo se ceden en
la misma proporción del rendimiento imputado: el 58 %. -/
theorem los_cuatro_impuestos_de_fabricacion_se_ceden_igual (total : Centimos)
    (i : IndiceDeConsumo) :
    rendimientoCedidoCerveza total i = rendimientoCedidoVinoYBebidasFermentadas total i ∧
      rendimientoCedidoCerveza total i = rendimientoCedidoProductosIntermedios total i ∧
        rendimientoCedidoCerveza total i = rendimientoCedidoAlcoholYBebidasDerivadas total i := by
  unfold rendimientoCedidoCerveza rendimientoCedidoVinoYBebidasFermentadas
    rendimientoCedidoProductosIntermedios rendimientoCedidoAlcoholYBebidasDerivadas porcentajeCedido
  refine ⟨rfl, rfl, rfl⟩

/-- [Ley22/2009 40.1] [Ley22/2009 40.2] Rendimiento cedido del Impuesto sobre Hidrocarburos: el 58 % del
derivado del tipo estatal general, el 100 % del derivado del tipo estatal especial y el 100 % del tipo
autonómico ([Ley22/2009 44]). El índice que imputa los dos tipos estatales es el de las entregas de
gasolinas, gasóleos y fuelóleos ponderadas por los tipos impositivos estatales. -/
structure RendimientoHidrocarburos where
  /-- Recaudación derivada del tipo estatal general, imputada por el índice de entregas de gasolinas,
  gasóleos y fuelóleos ponderado por los tipos impositivos estatales. -/
  tipoEstatalGeneral : Centimos
  /-- Recaudación derivada del tipo estatal especial, imputada por el mismo índice. -/
  tipoEstatalEspecial : Centimos
  /-- Recaudación del tipo autonómico cuyo consumo final se produce en la Comunidad. -/
  tipoAutonomico : Centimos

/-- [Ley22/2009 40.1] [Ley22/2009 44] Hidrocarburos cedidos a una Comunidad: el 58 % del tipo estatal
general, el 100 % del tipo estatal especial y el 100 % del tipo autonómico. -/
def RendimientoHidrocarburos.cedido (r : RendimientoHidrocarburos) : Centimos :=
  aplicarPorcentaje r.tipoEstatalGeneral 58 + r.tipoEstatalEspecial + r.tipoAutonomico

/-- [Ley22/2009 40.1] Con 1.000 € de tipo estatal general, 200 € de tipo estatal especial y 50 € de
tipo autonómico, la Comunidad recibe 580 + 200 + 50 = 830 €. -/
example : (⟨euros 1000, euros 200, euros 50⟩ : RendimientoHidrocarburos).cedido = euros 830 := by
  decide

/-- [Ley22/2009 40.1] El tipo estatal especial de hidrocarburos se cede íntegro, mientras que el tipo
estatal general sólo se cede al 58 %: dos importes iguales no producen el mismo rendimiento cedido. -/
theorem el_tipo_especial_se_cede_entero_y_el_general_no :
    (⟨euros 1000, 0, 0⟩ : RendimientoHidrocarburos).cedido = euros 580 ∧
      (⟨0, euros 1000, 0⟩ : RendimientoHidrocarburos).cedido = euros 1000 := by
  decide

/-- [Ley22/2009 44] El rendimiento del tipo autonómico del Impuesto sobre Hidrocarburos se cede íntegro y
se localiza donde se produce el consumo final de los productos gravados. -/
def puntoConexionTipoAutonomicoHidrocarburos (comunidadDelConsumoFinal : ComunidadAutonoma) :
    ComunidadAutonoma :=
  comunidadDelConsumoFinal

/-- [Ley22/2009 41.1] Las labores del tabaco cedidas: el 58 % del rendimiento imputado por el índice de
ventas a expendedurías. -/
def rendimientoCedidoLaboresDelTabaco (recaudacionEstatal : Centimos) (i : IndiceDeConsumo) : Centimos :=
  aplicarPorcentaje (rendimientoPorIndice recaudacionEstatal i) (porcentajeCedido .laboresDelTabaco)

example : rendimientoCedidoLaboresDelTabaco (euros 1000) ⟨.madrid, 5000⟩ = euros 290 := by decide

/-- [Ley22/2009 41.1] El tabaco también al 58 %, aunque su índice sea el de ventas a expendedurías y no el
de consumo. -/
theorem el_tabaco_se_cede_como_los_demas_impuestos_de_fabricacion (total : Centimos)
    (i : IndiceDeConsumo) :
    rendimientoCedidoLaboresDelTabaco total i = rendimientoCedidoCerveza total i := by
  unfold rendimientoCedidoLaboresDelTabaco rendimientoCedidoCerveza porcentajeCedido
  rfl

/-! ### Impuesto Especial sobre Determinados Medios de Transporte (art. 43) -/

/-- [Ley22/2009 43.2] El rendimiento del Impuesto Especial sobre Determinados Medios de Transporte se
entiende producido en la Comunidad donde está el domicilio fiscal del sujeto pasivo. -/
def puntoConexionMediosDeTransporte (comunidadDelDomicilioFiscalDelSujetoPasivo : ComunidadAutonoma) :
    ComunidadAutonoma :=
  comunidadDelDomicilioFiscalDelSujetoPasivo

example : puntoConexionMediosDeTransporte .madrid = .madrid := by decide

/-- [Ley22/2009 43.3] Administración que tramita la devolución del Impuesto Especial sobre Determinados
Medios de Transporte: la de la Comunidad en la que se efectuó el pago y, si no puede determinarse, la
de la Comunidad en la que se genera el derecho a la devolución. -/
def administracionQueDevuelve (comunidadDelPago : Option ComunidadAutonoma)
    (comunidadDondeNaceElDerecho : ComunidadAutonoma) : ComunidadAutonoma :=
  match comunidadDelPago with
  | some ca => ca
  | none => comunidadDondeNaceElDerecho

example : administracionQueDevuelve (some .madrid) .galicia = .madrid := by decide
example : administracionQueDevuelve none .galicia = .galicia := by decide

/-- [Ley22/2009 43.3] Determinado el pago, la devolución la efectúa la Comunidad en la que se ingresó,
aunque el derecho nazca en otra. -/
theorem la_devolucion_la_hace_la_comunidad_del_pago (pago : ComunidadAutonoma)
    (nacimiento : ComunidadAutonoma) (h : pago ≠ nacimiento) :
    administracionQueDevuelve (some pago) nacimiento = pago ∧
      administracionQueDevuelve (some pago) nacimiento ≠ nacimiento := by
  refine ⟨rfl, ?_⟩
  simpa [administracionQueDevuelve] using h

/-- [Ley22/2009 43.3] Sólo si no puede determinarse dónde se pagó decide la Comunidad donde nace el
derecho a la devolución. -/
theorem sin_pago_determinado_decide_donde_nace_el_derecho (nacimiento : ComunidadAutonoma) :
    administracionQueDevuelve none nacimiento = nacimiento := rfl

/-! ### Impuesto sobre el Depósito de Residuos (art. 44 bis) -/

/-- [Ley22/2009 44 bis.2] El rendimiento del Impuesto sobre el Depósito de Residuos se entiende producido
en la Comunidad donde se ubica el vertedero o la instalación de incineración o coincineración en la que
se entregan los residuos. -/
def puntoConexionResiduos (comunidadDeLaInstalacion : ComunidadAutonoma) : ComunidadAutonoma :=
  comunidadDeLaInstalacion

example : puntoConexionResiduos .castillaYLeon = .castillaYLeon := by decide

/-- [Ley22/2009 44 bis.1] [Ley22/2009 44 bis.2] El depósito de residuos se cede al 100 % y se localiza en
la instalación, no en el lugar de producción del residuo. -/
theorem los_residuos_se_ceden_enteros_donde_esta_la_instalacion :
    porcentajeCedido .depositoResiduos = 100 ∧
      puntoConexionResiduos .castillaYLeon ≠ .madrid := by
  decide

/-! ## Sección 4.ª — Competencias normativas (arts. 45 a 53) -/

/-! ### Titularidad de las competencias (art. 45) -/

/-- [Ley22/2009 45.1] Las cuatro competencias cuya titularidad reserva el art. 45.1 al Estado. -/
inductive CompetenciaTributaria where
  /-- Competencia normativa sobre los tributos cedidos. -/
  | normativa
  /-- Competencia de aplicación de los tributos. -/
  | aplicacion
  /-- Potestad sancionadora. -/
  | potestadSancionadora
  /-- Revisión de los actos dictados en ejercicio de las competencias anteriores. -/
  | revision
  deriving DecidableEq, Repr

/-- [Ley22/2009 45.1] Titularidad de las competencias: `true` si corresponde al Estado. Las cuatro
competencias del apartado 1 son del Estado, que las delega (arts. 54 a 58) o las confiere (arts. 46 a
52 bis) en los términos del Título III. -/
def titularidadEstatal : CompetenciaTributaria → Bool
  | .normativa | .aplicacion | .potestadSancionadora | .revision => true

example : titularidadEstatal .normativa = true := by decide
example : titularidadEstatal .revision = true := by decide

/-- [Ley22/2009 45.1] La titularidad de las cuatro competencias es del Estado, también de la potestad
sancionadora y de la revisión: lo que se cede es el rendimiento y el ejercicio, no la titularidad. -/
theorem la_titularidad_de_las_cuatro_competencias_es_del_estado (c : CompetenciaTributaria) :
    titularidadEstatal c = true := by
  cases c <;> rfl

/-- [Ley22/2009 45.2] Deber anual de la Inspección General del Ministerio: inspeccionar los servicios de
la Comunidad y unir el informe a la documentación de los Presupuestos Generales del Estado. -/
structure InspeccionAnualDeLosServicios where
  anio : Nat
  informeRealizado : Bool
  informeUnidoALosPresupuestosGenerales : Bool
  deriving Repr

/-- [Ley22/2009 45.2] Cumplimiento del deber anual: inspeccionar y unir el informe a los Presupuestos. -/
def InspeccionAnualDeLosServicios.cumple (i : InspeccionAnualDeLosServicios) : Bool :=
  i.informeRealizado && i.informeUnidoALosPresupuestosGenerales

example : (⟨2022, true, true⟩ : InspeccionAnualDeLosServicios).cumple = true := by decide
example : (⟨2022, true, false⟩ : InspeccionAnualDeLosServicios).cumple = false := by decide

/-- [Ley22/2009 45.2] Un informe que no se une a los Presupuestos Generales del Estado no cumple el
art. 45.2, aunque la inspección se haya realizado. -/
theorem el_informe_sin_presupuestos_no_cumple (i : InspeccionAnualDeLosServicios)
    (h : i.informeUnidoALosPresupuestosGenerales = false) : i.cumple = false := by
  unfold InspeccionAnualDeLosServicios.cumple
  rw [h]
  simp

/-- [Ley22/2009 45.2] Sin inspección previa tampoco hay cumplimiento, aunque el informe se una a los
Presupuestos. -/
theorem sin_inspeccion_no_hay_informe_que_unir (i : InspeccionAnualDeLosServicios)
    (h : i.informeRealizado = false) : i.cumple = false := by
  unfold InspeccionAnualDeLosServicios.cumple
  rw [h]
  simp

/-! ### Impuesto sobre la Renta de las Personas Físicas (art. 46) -/

/-- [Ley22/2009 46.1] [Ley22/2009 46.2] [Ley22/2009 46.3] Materias del IRPF sobre las que las Comunidades
Autónomas pueden asumir competencias normativas y materias que el art. 46.2 les veda. -/
inductive MateriaIRPF where
  /-- [Ley22/2009 46.1] a) El importe del mínimo personal y familiar aplicable al gravamen autonómico,
  con el límite del 10 % para cada cuantía. -/
  | minimoPersonalYFamiliar
  /-- [Ley22/2009 46.1] b) La escala autonómica aplicable a la base liquidable general, cuya estructura
  deberá ser progresiva. -/
  | escalaAutonomica
  /-- [Ley22/2009 46.1] c) Las deducciones de la cuota íntegra autonómica por circunstancias personales y
  familiares, por inversiones no empresariales y por aplicación de renta —siempre que no supongan, directa
  o indirectamente, una minoración del gravamen efectivo de alguna o algunas categorías de renta—, y por
  subvenciones y ayudas públicas no exentas percibidas de la Comunidad, salvo las que afecten al
  desarrollo de actividades económicas o a rentas que se integren en la base del ahorro; el detalle de
  los dos límites está en `DeduccionAutonomica`. -/
  | deduccionesAutonomicas
  /-- [Ley22/2009 46.1] d) Los aumentos o disminuciones de los porcentajes de deducción por inversión en
  vivienda habitual del art. 78.2 de la Ley 35/2006. -/
  | tramoAutonomicoDeViviendaHabitual
  /-- [Ley22/2009 46.2] a) Los tipos de gravamen autonómicos de la base liquidable del ahorro y los
  aplicables a determinadas categorías de renta. -/
  | tiposDeLaBaseDelAhorro
  /-- [Ley22/2009 46.2] b) Las deducciones de la cuota establecidas y reguladas por la normativa del
  Estado. -/
  | deduccionesDelEstado
  /-- [Ley22/2009 46.2] c) Los límites previstos en el art. 69 de la Ley 35/2006. -/
  | limitesDelArt69
  /-- [Ley22/2009 46.2] d) Los pagos a cuenta del impuesto. -/
  | pagosACuenta
  /-- [Ley22/2009 46.2] e) Los conceptos y las situaciones personales y familiares de cada mínimo ni las
  normas para su aplicación del art. 61 de la Ley 35/2006. -/
  | conceptosYNormasDeLosMinimos
  /-- [Ley22/2009 46.2] f) En general, todas las materias no contempladas en el apartado 1. -/
  | cualquierOtraMateria
  /-- [Ley22/2009 46.3] La liquidación del impuesto, que se ajusta a lo dispuesto por la Ley 35/2006. -/
  | liquidacionDelImpuesto
  deriving DecidableEq, Repr

/-- [Ley22/2009 46.1] [Ley22/2009 46.2] [Ley22/2009 46.3] `true` si la Comunidad Autónoma puede asumir
competencia normativa sobre la materia: sólo las cuatro del apartado 1. -/
def MateriaIRPF.asumible : MateriaIRPF → Bool
  | .minimoPersonalYFamiliar | .escalaAutonomica | .deduccionesAutonomicas
  | .tramoAutonomicoDeViviendaHabitual => true
  | _ => false

/-- [Ley22/2009 46.1] [Ley22/2009 46.2] [Ley22/2009 46.3] Las materias del art. 46, para comprobar con
`decide` cuáles son asumibles. -/
def materiasIRPF : List MateriaIRPF :=
  [.minimoPersonalYFamiliar, .escalaAutonomica, .deduccionesAutonomicas,
   .tramoAutonomicoDeViviendaHabitual, .tiposDeLaBaseDelAhorro, .deduccionesDelEstado, .limitesDelArt69,
   .pagosACuenta, .conceptosYNormasDeLosMinimos, .cualquierOtraMateria, .liquidacionDelImpuesto]

example : MateriaIRPF.asumible .minimoPersonalYFamiliar = true := by decide
example : MateriaIRPF.asumible .pagosACuenta = false := by decide

/-- [Ley22/2009 46.1] Sólo cuatro materias del IRPF admiten competencia normativa autonómica, y son
exactamente las cuatro del apartado 1. -/
theorem las_materias_asumibles_del_irpf_son_cuatro :
    materiasIRPF.filter MateriaIRPF.asumible =
      [.minimoPersonalYFamiliar, .escalaAutonomica, .deduccionesAutonomicas,
       .tramoAutonomicoDeViviendaHabitual] := by
  decide

/-- [Ley22/2009 46.2] Las siete materias vedadas del art. 46.2 y 46.3. -/
theorem las_materias_vedadas_del_irpf_son_siete :
    (materiasIRPF.filter fun m => !MateriaIRPF.asumible m).length = 7 := by
  decide

/-- [Ley22/2009 46.2] La base del ahorro queda fuera de la competencia autonómica: ni sus tipos ni su
gravamen pueden regularse por la Comunidad. -/
theorem la_base_del_ahorro_es_del_estado :
    MateriaIRPF.asumible .tiposDeLaBaseDelAhorro = false ∧
      MateriaIRPF.asumible .liquidacionDelImpuesto = false := by
  decide

/-- [Ley22/2009 46.1] a) Cuantía del mínimo personal y familiar en la normativa estatal y en la
autonómica. -/
structure CuantiaDelMinimo where
  importeEstatal : Centimos
  importeAutonomico : Centimos
  deriving Repr

/-- [Ley22/2009 46.1] a) `true` si la cuantía autonómica se aparta de la estatal en el 10 % como máximo,
en más o en menos. -/
def CuantiaDelMinimo.dentroDelLimiteDelDiezPorCiento (c : CuantiaDelMinimo) : Bool :=
  c.importeEstatal * 90 ≤ c.importeAutonomico * 100 &&
    c.importeAutonomico * 100 ≤ c.importeEstatal * 110

example : (⟨euros 5550, euros 6105⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = true := by
  decide
example : (⟨euros 5550, euros 6106⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = false := by
  decide
example : (⟨euros 5550, euros 4995⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = true := by
  decide
example : (⟨euros 5550, euros 4994⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = false := by
  decide

/-- [Ley22/2009 46.1] a) El límite del 10 % se respeta con una subida o una bajada exactas del 10 % y se
vulnera con un céntimo más. -/
theorem el_limite_del_diez_por_ciento_es_exacto :
    (⟨euros 5550, euros 6105⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = true ∧
      (⟨euros 5550, euros 6106⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = false ∧
        (⟨euros 5550, euros 4995⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = true ∧
          (⟨euros 5550, euros 4994⟩ : CuantiaDelMinimo).dentroDelLimiteDelDiezPorCiento = false := by
  decide

/-- [Ley22/2009 46.1] a) Las cuatro cuantías del mínimo: contribuyente, descendientes, ascendientes y
discapacidad. -/
structure MinimosPersonalesYFamiliares where
  contribuyente : CuantiaDelMinimo
  descendientes : CuantiaDelMinimo
  ascendientes : CuantiaDelMinimo
  discapacidad : CuantiaDelMinimo
  deriving Repr

/-- [Ley22/2009 46.1] a) El límite del 10 % se aplica a cada una de las cuantías: cumple sólo si las
cuatro lo respetan. -/
def MinimosPersonalesYFamiliares.cumpleElLimite (m : MinimosPersonalesYFamiliares) : Bool :=
  m.contribuyente.dentroDelLimiteDelDiezPorCiento && m.descendientes.dentroDelLimiteDelDiezPorCiento &&
    m.ascendientes.dentroDelLimiteDelDiezPorCiento && m.discapacidad.dentroDelLimiteDelDiezPorCiento

/-- Cuatro cuantías del mínimo movidas al límite del 10 %, hacia arriba y hacia abajo. -/
def minimosEnElLimite : MinimosPersonalesYFamiliares where
  contribuyente := ⟨euros 5550, euros 4995⟩
  descendientes := ⟨euros 2400, euros 2640⟩
  ascendientes := ⟨euros 900, euros 990⟩
  discapacidad := ⟨euros 3000, euros 3300⟩

example : minimosEnElLimite.cumpleElLimite = true := by decide

/-- [Ley22/2009 46.1] a) El límite es por cuantía, no una bolsa común: bajar el mínimo del contribuyente
un 10 % no autoriza a subir el de discapacidad un 11 %. -/
theorem cada_cuantia_tiene_su_propio_limite :
    minimosEnElLimite.cumpleElLimite = true ∧
      ({ minimosEnElLimite with discapacidad := ⟨euros 3000, euros 3330⟩ }).cumpleElLimite = false := by
  decide

/-- [Ley22/2009 46.1] a) Una cuantía autonómica que se aparta del límite invalida el conjunto aunque las
demás queden por debajo. -/
theorem una_sola_cuantia_fuera_del_limite_invalida_el_conjunto (m : MinimosPersonalesYFamiliares)
    (h : m.discapacidad.dentroDelLimiteDelDiezPorCiento = false) : m.cumpleElLimite = false := by
  unfold MinimosPersonalesYFamiliares.cumpleElLimite
  rw [h]
  simp

/-- [Ley22/2009 46.1] b) Tramo de la escala autonómica: límite superior de base liquidable general y tipo
marginal aplicable. -/
structure TramoDeLaEscala where
  hastaBaseLiquidable : Centimos
  tipoMarginal : PuntosBasicos
  deriving DecidableEq, Repr

/-- [Ley22/2009 46.1] b) `true` si la estructura de la escala es progresiva: los tramos avanzan en base
liquidable y sus tipos marginales no disminuyen.
Simplificación: se computa la progresividad sobre los tipos marginales no decrecientes de los tramos; el
texto no dice si un tipo único —una escala proporcional— cumple «progresiva».
Caso: una escala de dos tramos al 10 % y al 10 % se tiene por progresiva en el modelo; una con el segundo
tramo al 8 % no lo es.
Fuente: Ley 22/2009, art. 46.1.b) (BOE-A-2009-20375). -/
def escalaProgresiva (tramos : List TramoDeLaEscala) : Bool :=
  (tramos.zip (tramos.drop 1)).all fun par =>
    par.1.hastaBaseLiquidable < par.2.hastaBaseLiquidable && par.1.tipoMarginal ≤ par.2.tipoMarginal

/-- Una escala autonómica progresiva de tres tramos. -/
def escalaAutonomicaEjemplo : List TramoDeLaEscala :=
  [⟨euros 12450, 950⟩, ⟨euros 20200, 1200⟩, ⟨euros 35200, 1850⟩]

example : escalaProgresiva escalaAutonomicaEjemplo = true := by decide
example : escalaProgresiva [] = true := by decide
example : escalaProgresiva [⟨euros 12450, 950⟩] = true := by decide
example : escalaProgresiva [⟨euros 12450, 1200⟩, ⟨euros 20200, 950⟩] = false := by decide
example : escalaProgresiva [⟨euros 20200, 950⟩, ⟨euros 12450, 1200⟩] = false := by decide

/-- [Ley22/2009 46.1] b) Una escala con un tramo de tipo inferior al anterior no es progresiva. -/
theorem un_tramo_de_tipo_menor_rompe_la_progresividad (a b : TramoDeLaEscala)
    (hab : a.hastaBaseLiquidable < b.hastaBaseLiquidable) (h : b.tipoMarginal < a.tipoMarginal) :
    escalaProgresiva [a, b] = false := by
  simp [escalaProgresiva, hab, Nat.not_le.mpr h]

/-- [Ley22/2009 46.1] b) Da igual qué tramo tenga el tipo menor: si el segundo baja respecto del primero, la
escala no es progresiva. -/
theorem la_progresividad_se_mide_tramo_a_tramo :
    escalaProgresiva [⟨euros 12450, 950⟩, ⟨euros 20200, 900⟩] = false ∧
      escalaProgresiva [⟨euros 12450, 950⟩, ⟨euros 20200, 950⟩] = true := by
  decide

/-- [Ley22/2009 46.1] c) Finalidad de la deducción de la cuota íntegra autonómica: las tres finalidades del
primer inciso del precepto y la subvención o ayuda pública no exenta del segundo. -/
inductive FinalidadDeduccionAutonomica where
  /-- [Ley22/2009 46.1] c) Deducción por circunstancias personales y familiares. -/
  | circunstanciasPersonalesYFamiliares
  /-- [Ley22/2009 46.1] c) Deducción por inversiones no empresariales. -/
  | inversionesNoEmpresariales
  /-- [Ley22/2009 46.1] c) Deducción por aplicación de renta. -/
  | porAplicacionDeRenta
  /-- [Ley22/2009 46.1] c) Subvenciones y ayudas públicas no exentas percibidas de la Comunidad Autónoma. -/
  | subvencionesYAyudasPublicasNoExentas
  deriving DecidableEq, Repr

/-- [Ley22/2009 46.1] c) Deducción de la cuota íntegra autonómica con los dos datos que el precepto
exceptúa: si supone una minoración, directa o indirecta, del gravamen efectivo de alguna o algunas
categorías de renta, y si la subvención o ayuda afecta al desarrollo de actividades económicas o a rentas
que se integren en la base del ahorro. -/
structure DeduccionAutonomica where
  finalidad : FinalidadDeduccionAutonomica
  /-- La deducción supone, directa o indirectamente, una minoración del gravamen efectivo de alguna o
  algunas categorías de renta. -/
  minoraElGravamenEfectivoDeAlgunaCategoriaDeRenta : Bool
  /-- La subvención o ayuda pública afecta al desarrollo de actividades económicas o a rentas que se
  integren en la base del ahorro. -/
  afectaAActividadesEconomicasOABaseDelAhorro : Bool
  deriving Repr

/-- [Ley22/2009 46.1] c) `true` si la deducción cabe en la competencia normativa autonómica: las deducciones
por circunstancias personales y familiares, por inversiones no empresariales y por aplicación de renta sólo
si no minoran, directa o indirectamente, el gravamen efectivo de ninguna categoría de renta; las
subvenciones y ayudas públicas no exentas, salvo que afecten al desarrollo de actividades económicas o a
rentas integradas en la base del ahorro. -/
def DeduccionAutonomica.admisible (d : DeduccionAutonomica) : Bool :=
  match d.finalidad with
  | .subvencionesYAyudasPublicasNoExentas => !d.afectaAActividadesEconomicasOABaseDelAhorro
  | _ => !d.minoraElGravamenEfectivoDeAlgunaCategoriaDeRenta

example : (⟨.circunstanciasPersonalesYFamiliares, false, false⟩ : DeduccionAutonomica).admisible = true := by
  decide
example : (⟨.inversionesNoEmpresariales, true, false⟩ : DeduccionAutonomica).admisible = false := by
  decide
example : (⟨.porAplicacionDeRenta, false, true⟩ : DeduccionAutonomica).admisible = true := by decide
example :
    (⟨.subvencionesYAyudasPublicasNoExentas, false, false⟩ : DeduccionAutonomica).admisible = true := by
  decide
example :
    (⟨.subvencionesYAyudasPublicasNoExentas, false, true⟩ : DeduccionAutonomica).admisible = false := by
  decide

/-- [Ley22/2009 46.1] c) Una deducción que minora, directa o indirectamente, el gravamen efectivo de alguna
categoría de renta no cabe por ninguna de las tres finalidades del primer inciso, ni siquiera amparada en
circunstancias personales o familiares. -/
theorem la_deduccion_que_minora_el_gravamen_efectivo_no_cabe (d : DeduccionAutonomica)
    (h : d.minoraElGravamenEfectivoDeAlgunaCategoriaDeRenta = true)
    (hf : d.finalidad ≠ .subvencionesYAyudasPublicasNoExentas) : d.admisible = false := by
  unfold DeduccionAutonomica.admisible
  cases hf2 : d.finalidad <;> simp_all

/-- [Ley22/2009 46.1] c) La subvención o ayuda que afecta al desarrollo de actividades económicas o a rentas
integradas en la base del ahorro queda fuera de la competencia autonómica aunque no minore el gravamen
efectivo de ninguna categoría de renta. -/
theorem la_subvencion_para_actividades_economicas_o_base_del_ahorro_no_cabe
    (minora : Bool) :
    (⟨.subvencionesYAyudasPublicasNoExentas, minora, true⟩ : DeduccionAutonomica).admisible = false := by
  rfl

/-- [Ley22/2009 46.1] c) Los dos límites son independientes y cada uno mira sólo a su grupo: a la deducción
por circunstancias personales o familiares le es indiferente que afecte o no a actividades económicas, y a
la subvención le es indiferente que minore o no el gravamen efectivo de alguna categoría de renta. -/
theorem cada_limite_mira_a_su_grupo :
    (⟨.circunstanciasPersonalesYFamiliares, false, true⟩ : DeduccionAutonomica).admisible = true ∧
      (⟨.subvencionesYAyudasPublicasNoExentas, true, false⟩ : DeduccionAutonomica).admisible = true := by
  decide

/-- [Ley22/2009 46.4] La cuota líquida autonómica no puede ser negativa: no se devuelve el exceso de las
deducciones sobre la cuota íntegra autonómica. -/
def cuotaLiquidaAutonomica (cuotaIntegraAutonomica deducciones : Centimos) : Centimos :=
  cuotaIntegraAutonomica - deducciones

example : cuotaLiquidaAutonomica (euros 1000) (euros 300) = euros 700 := by decide
example : cuotaLiquidaAutonomica (euros 1000) (euros 1200) = 0 := by decide
example : cuotaLiquidaAutonomica (euros 1000) (euros 1000) = 0 := by decide

/-- [Ley22/2009 46.4] Si las deducciones autonomicas igualan o superan la cuota íntegra, la cuota líquida
autonómica es cero y el exceso no se devuelve. -/
theorem la_cuota_liquida_autonomica_no_es_negativa (cuotaIntegra deducciones : Centimos)
    (h : cuotaIntegra ≤ deducciones) : cuotaLiquidaAutonomica cuotaIntegra deducciones = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [Ley22/2009 46.5] Modelo de declaración del IRPF: único para todo el Estado y con los aspectos
autonómicos debidamente diferenciados. -/
structure ModeloDeDeclaracionDelIRPF where
  esUnicoEnTodoElEstado : Bool
  aspectosAutonomicosDiferenciados : Bool
  deriving Repr

/-- [Ley22/2009 46.5] El modelo de declaración del IRPF es único y en él figuran diferenciados los
aspectos autonómicos. -/
def ModeloDeDeclaracionDelIRPF.cumple (m : ModeloDeDeclaracionDelIRPF) : Bool :=
  m.esUnicoEnTodoElEstado && m.aspectosAutonomicosDiferenciados

example : (⟨true, true⟩ : ModeloDeDeclaracionDelIRPF).cumple = true := by decide
example : (⟨false, true⟩ : ModeloDeDeclaracionDelIRPF).cumple = false := by decide

/-- [Ley22/2009 46.5] Un modelo distinto por Comunidad incumple el art. 46.5 aunque diferencie los
aspectos autonómicos: el modelo es único. -/
theorem el_modelo_no_puede_fraccionarse_por_comunidades (m : ModeloDeDeclaracionDelIRPF)
    (h : m.esUnicoEnTodoElEstado = false) : m.cumple = false := by
  unfold ModeloDeDeclaracionDelIRPF.cumple
  rw [h]
  simp

/-! ### Impuesto sobre el Patrimonio (art. 47) -/

/-- [Ley22/2009 47.1] Materias del Impuesto sobre el Patrimonio sobre las que la Comunidad puede asumir
competencia normativa. -/
inductive MateriaPatrimonio where
  /-- [Ley22/2009 47.1] a) Mínimo exento. -/
  | minimoExento
  /-- [Ley22/2009 47.1] b) Tipo de gravamen. -/
  | tipoDeGravamen
  /-- [Ley22/2009 47.1] c) Deducciones y bonificaciones de la cuota. -/
  | deduccionesYBonificaciones
  deriving DecidableEq, Repr

/-- [Ley22/2009 47.1] En el Impuesto sobre el Patrimonio las tres materias del apartado 1 son asumibles por
la Comunidad. -/
def MateriaPatrimonio.asumible : MateriaPatrimonio → Bool
  | .minimoExento | .tipoDeGravamen | .deduccionesYBonificaciones => true

/-- [Ley22/2009 47.1] Las tres materias del art. 47.1 admiten competencia autonómica; ninguna queda fuera. -/
theorem el_patrimonio_permite_las_tres_materias :
    [MateriaPatrimonio.minimoExento, .tipoDeGravamen, .deduccionesYBonificaciones].all
        MateriaPatrimonio.asumible = true := by
  decide

/-- [Ley22/2009 47.2] Deducciones y bonificaciones de la cuota del Impuesto sobre el Patrimonio, estatales y
autonómicas. -/
structure DeduccionesDelPatrimonio where
  bonificacionEstatal : Centimos
  deduccionAutonomica : Centimos
  deriving Repr

/-- [Ley22/2009 47.2] Cuota líquida: primero se aplica la bonificación estatal y después la deducción
autonómica, que no modifica la estatal. -/
def DeduccionesDelPatrimonio.cuotaLiquida (cuotaIntegra : Centimos) (d : DeduccionesDelPatrimonio) :
    Centimos :=
  (cuotaIntegra - d.bonificacionEstatal) - d.deduccionAutonomica

example : (⟨euros 200, euros 300⟩ : DeduccionesDelPatrimonio).cuotaLiquida (euros 1000) = euros 500 := by
  decide

/-- [Ley22/2009 47.2] Las deducciones y bonificaciones autonómicas son compatibles con las estatales y se
aplican después: con una cuota de 1.000 €, una bonificación estatal de 200 € y una deducción autonómica de
300 € quedan 500 €, y no 700 € como si la autonómica sustituyera a la estatal. -/
theorem la_deduccion_autonomica_se_suma_a_la_estatal :
    (⟨euros 200, euros 300⟩ : DeduccionesDelPatrimonio).cuotaLiquida (euros 1000) = euros 500 ∧
      (⟨euros 200, euros 300⟩ : DeduccionesDelPatrimonio).cuotaLiquida (euros 1000) ≠
        euros 1000 - euros 300 := by
  decide

/-- [Ley22/2009 47.2] Si la bonificación estatal ya consume la cuota, la deducción autonómica no puede hacer
negativa la cuota líquida. -/
theorem la_cuota_liquida_del_patrimonio_no_es_negativa (cuota estatal autonomica : Centimos)
    (h : cuota ≤ estatal) :
    (⟨estatal, autonomica⟩ : DeduccionesDelPatrimonio).cuotaLiquida cuota = 0 := by
  unfold DeduccionesDelPatrimonio.cuotaLiquida
  rw [Nat.sub_eq_zero_of_le h]
  exact Nat.sub_eq_zero_of_le (Nat.zero_le _)

/-! ### Impuesto sobre Sucesiones y Donaciones (art. 48) -/

/-- [Ley22/2009 48.1] [Ley22/2009 48.2] Materias del Impuesto sobre Sucesiones y Donaciones sobre las que la
Comunidad puede asumir competencia normativa. -/
inductive MateriaISD where
  /-- [Ley22/2009 48.1] a) Reducciones de la base imponible propias de la Comunidad. -/
  | reduccionesPropias
  /-- [Ley22/2009 48.1] a) Mejora de las reducciones establecidas por la normativa del Estado. -/
  | mejoraDeLasReduccionesEstatales
  /-- [Ley22/2009 48.1] b) Tarifa del impuesto. -/
  | tarifa
  /-- [Ley22/2009 48.1] c) Cuantías y coeficientes del patrimonio preexistente. -/
  | cuantiasYCoeficientesDelPatrimonioPreexistente
  /-- [Ley22/2009 48.1] d) Deducciones y bonificaciones de la cuota. -/
  | deduccionesYBonificaciones
  /-- [Ley22/2009 48.2] Aspectos de gestión y liquidación. -/
  | aspectosDeGestionYLiquidacion
  /-- [Ley22/2009 48.2] El régimen de autoliquidación obligatoria, que el Estado retiene. -/
  | regimenDeAutoliquidacionObligatoria
  deriving DecidableEq, Repr

/-- [Ley22/2009 48.1] [Ley22/2009 48.2] `true` si la Comunidad puede asumir competencia normativa: todas las
materias del apartado 1 y la gestión y liquidación, pero no el régimen de autoliquidación obligatoria. -/
def MateriaISD.asumible : MateriaISD → Bool
  | .regimenDeAutoliquidacionObligatoria => false
  | _ => true

/-- [Ley22/2009 48.2] El Estado retiene la competencia para establecer el régimen de autoliquidación
obligatoria del Impuesto sobre Sucesiones y Donaciones. -/
theorem el_estado_retiene_la_autoliquidacion_obligatoria :
    MateriaISD.asumible .regimenDeAutoliquidacionObligatoria = false ∧
      MateriaISD.asumible .aspectosDeGestionYLiquidacion = true := by
  decide

/-- [Ley22/2009 48.1] La tarifa y las cuantías y coeficientes del patrimonio preexistente son autonómicos. -/
theorem la_tarifa_y_el_patrimonio_preexistente_son_autonomicos :
    MateriaISD.asumible .tarifa = true ∧
      MateriaISD.asumible .cuantiasYCoeficientesDelPatrimonioPreexistente = true := by
  decide

/-- [Ley22/2009 48.1] a) Reducciones de la base imponible del Impuesto sobre Sucesiones y Donaciones: la
estatal, la mejora autonómica de esa misma reducción y las reducciones propias de la Comunidad. -/
structure ReduccionesISD where
  baseImponible : Centimos
  /-- Importe de la reducción establecida por la normativa del Estado. -/
  reduccionEstatal : Centimos
  /-- Mejora autonómica de esa reducción, si la hay. -/
  mejoraAutonomica : Option Centimos
  /-- Reducciones propias de la Comunidad, que se aplican después. -/
  reduccionesPropias : List Centimos
  deriving Repr

/-- [Ley22/2009 48.1] a) Reducción aplicable: la mejora autonómica sustituye a la estatal cuando la mejora,
y no se acumula a ella. -/
def ReduccionesISD.reduccionAplicable (r : ReduccionesISD) : Centimos :=
  match r.mejoraAutonomica with
  | some m => if r.reduccionEstatal ≤ m then m else r.reduccionEstatal
  | none => r.reduccionEstatal

/-- [Ley22/2009 48.1] a) Base liquidable: a la base imponible se le resta la reducción aplicable —estatal o
su mejora autonómica— y después las reducciones propias de la Comunidad. -/
def ReduccionesISD.baseLiquidable (r : ReduccionesISD) : Centimos :=
  (r.baseImponible - r.reduccionAplicable) - r.reduccionesPropias.foldl (· + ·) 0

example :
    (⟨euros 1000, euros 100, some (euros 150), []⟩ : ReduccionesISD).baseLiquidable = euros 850 := by
  decide
example : (⟨euros 1000, euros 100, none, []⟩ : ReduccionesISD).baseLiquidable = euros 900 := by
  decide

/-- [Ley22/2009 48.1] a) La mejora autonómica de la reducción estatal la sustituye y no se suma: con una
reducción estatal de 100 € mejorada hasta 150 €, la base liquidable baja 150 € y no 250 €. -/
theorem la_mejora_sustituye_y_no_se_suma :
    (⟨euros 1000, euros 100, some (euros 150), []⟩ : ReduccionesISD).baseLiquidable = euros 850 ∧
      (⟨euros 1000, euros 100, some (euros 150), []⟩ : ReduccionesISD).baseLiquidable ≠
        euros 1000 - euros 250 := by
  decide

/-- [Ley22/2009 48.1] a) Las reducciones propias se aplican después de la estatal y se acumulan a ella: con
100 € estatales y 50 € propios, la base liquidable baja 150 €. -/
theorem las_reducciones_propias_se_aplican_despues :
    (⟨euros 1000, euros 100, none, [euros 50]⟩ : ReduccionesISD).baseLiquidable = euros 850 := by decide

/-- [Ley22/2009 48.1] a) Una «mejora» inferior a la reducción estatal no la empeora: se sigue aplicando la
estatal. -/
theorem una_mejora_menor_no_reduce_la_reduccion_estatal (r : ReduccionesISD) (m : Centimos)
    (hm : r.mejoraAutonomica = some m) (h : m ≤ r.reduccionEstatal) :
    r.reduccionAplicable = r.reduccionEstatal := by
  unfold ReduccionesISD.reduccionAplicable
  rw [hm]
  dsimp only
  by_cases hle : r.reduccionEstatal ≤ m
  · rw [ite_eq_left hle]
    exact Nat.le_antisymm h hle
  · rw [ite_eq_right hle]

/-- [Ley22/2009 48.1] a) La base liquidable no supera nunca la base imponible: las reducciones no pueden
convertirse en una base negativa. -/
theorem la_base_liquidable_no_supera_la_base_imponible (r : ReduccionesISD) :
    r.baseLiquidable ≤ r.baseImponible := by
  unfold ReduccionesISD.baseLiquidable
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-! ### Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados (art. 49) -/

/-- [Ley22/2009 49.1] Materias del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados sobre las que la Comunidad puede asumir competencia normativa. -/
inductive MateriaITP where
  /-- [Ley22/2009 49.1] a) Tipo de gravamen de las concesiones administrativas. -/
  | tipoDeConcesionesAdministrativas
  /-- [Ley22/2009 49.1] a) Tipo de gravamen de la transmisión de bienes muebles e inmuebles. -/
  | tipoDeTransmisionDeMueblesEInmuebles
  /-- [Ley22/2009 49.1] a) Tipo de gravamen de la constitución y cesión de derechos reales sobre muebles e
  inmuebles, salvo los de garantía. -/
  | tipoDeDerechosRealesSobreMueblesEInmuebles
  /-- [Ley22/2009 49.1] a) Tipo de gravamen de los derechos reales de garantía, que el precepto exceptúa de
  la competencia autonómica. -/
  | tipoDeDerechosRealesDeGarantia
  /-- [Ley22/2009 49.1] a) Tipo de gravamen del arrendamiento de bienes muebles e inmuebles. -/
  | tipoDeArrendamientos
  /-- [Ley22/2009 49.1] a) Tipo de gravamen de los documentos notariales de la modalidad de actos jurídicos
  documentados. -/
  | tipoDeDocumentosNotariales
  /-- [Ley22/2009 49.1] b) Deducciones y bonificaciones sobre los actos y documentos con tipo autonómico. -/
  | deduccionesYBonificaciones
  /-- [Ley22/2009 49.1] El tipo de gravamen de las operaciones societarias, modalidad sobre la que el
  art. 49 no atribuye competencia. -/
  | tipoDeOperacionesSocietarias
  /-- [Ley22/2009 49.1] b) Deducciones y bonificaciones sobre operaciones societarias, que tampoco caben. -/
  | deduccionesSobreOperacionesSocietarias
  /-- [Ley22/2009 49.2] Aspectos de gestión y liquidación. -/
  | aspectosDeGestionYLiquidacion
  deriving DecidableEq, Repr

/-- [Ley22/2009 49.1] `true` si la Comunidad puede asumir competencia normativa: los tipos del art. 49.1.a)
salvo los derechos reales de garantía, las deducciones de la letra b) y la gestión y liquidación. Las
operaciones societarias quedan fuera. -/
def MateriaITP.asumible : MateriaITP → Bool
  | .tipoDeOperacionesSocietarias | .deduccionesSobreOperacionesSocietarias
  | .tipoDeDerechosRealesDeGarantia => false
  | _ => true

/-- [Ley22/2009 49.1] [Ley22/2009 49.2] Las materias del art. 49, para contrastar con `decide`. -/
def materiasITP : List MateriaITP :=
  [.tipoDeConcesionesAdministrativas, .tipoDeTransmisionDeMueblesEInmuebles,
   .tipoDeDerechosRealesSobreMueblesEInmuebles, .tipoDeDerechosRealesDeGarantia, .tipoDeArrendamientos,
   .tipoDeDocumentosNotariales, .deduccionesYBonificaciones, .tipoDeOperacionesSocietarias,
   .deduccionesSobreOperacionesSocietarias, .aspectosDeGestionYLiquidacion]

example : MateriaITP.asumible .tipoDeTransmisionDeMueblesEInmuebles = true := by decide
example : MateriaITP.asumible .tipoDeOperacionesSocietarias = false := by decide

/-- [Ley22/2009 49.1] No hay competencia normativa autonómica sobre las operaciones societarias, ni sobre su
tipo ni sobre sus deducciones. -/
theorem no_hay_competencia_sobre_operaciones_societarias :
    MateriaITP.asumible .tipoDeOperacionesSocietarias = false ∧
      MateriaITP.asumible .deduccionesSobreOperacionesSocietarias = false := by
  decide

/-- [Ley22/2009 49.1] Las siete materias asumibles del art. 49.1 y 49.2. -/
theorem las_materias_asumibles_del_itp_son_siete :
    (materiasITP.filter MateriaITP.asumible).length = 7 := by
  decide

/-- [Ley22/2009 49.1] a) Los derechos reales de garantía están exceptuados de la competencia autonómica sobre
el tipo de gravamen, mientras que los demás derechos reales sobre muebles e inmuebles sí admiten tipo
autonómico. -/
theorem los_derechos_reales_de_garantia_no_tienen_tipo_autonomico :
    MateriaITP.asumible .tipoDeDerechosRealesDeGarantia = false ∧
      MateriaITP.asumible .tipoDeDerechosRealesSobreMueblesEInmuebles = true := by
  decide

/-- [Ley22/2009 49.1] b) Las deducciones y bonificaciones autonómicas sólo pueden afectar a los actos sobre
los que la Comunidad tiene capacidad normativa de tipos. -/
def deduccionAutonomicaAdmisible (acto : MateriaITP) (deduccion : Centimos) (base : Centimos) : Option Centimos :=
  if MateriaITP.asumible acto then
    if deduccion ≤ base then some deduccion else none
  else none

example :
    deduccionAutonomicaAdmisible .tipoDeTransmisionDeMueblesEInmuebles (euros 100) (euros 1000) =
      some (euros 100) := by
  decide
example :
    deduccionAutonomicaAdmisible .tipoDeOperacionesSocietarias (euros 100) (euros 1000) = none := by
  decide

/-- [Ley22/2009 49.1] b) Una deducción autonómica sobre operaciones societarias no es admisible aunque no
supere la base: no hay acto sobre el que la Comunidad tenga capacidad normativa de tipos. -/
theorem la_deduccion_sobre_operaciones_societarias_no_es_admisible (deduccion base : Centimos) :
    deduccionAutonomicaAdmisible .tipoDeOperacionesSocietarias deduccion base = none := by
  simp [deduccionAutonomicaAdmisible, MateriaITP.asumible]

/-! ### Tributos sobre el Juego (art. 50) -/

/-- [Ley22/2009 50.1] [Ley22/2009 50.2] Materias de los Tributos sobre el Juego sobre las que la Comunidad
puede asumir competencia normativa, y las que no están en la lista cerrada del apartado 1. -/
inductive MateriaJuego where
  /-- [Ley22/2009 50.1] a) Exenciones. -/
  | exenciones
  /-- [Ley22/2009 50.1] b) Base imponible. -/
  | baseImponible
  /-- [Ley22/2009 50.1] c) Tipos de gravamen y cuotas fijas. -/
  | tiposDeGravamenYCuotasFijas
  /-- [Ley22/2009 50.1] d) Bonificaciones. -/
  | bonificaciones
  /-- [Ley22/2009 50.1] e) Devengo. -/
  | devengo
  /-- [Ley22/2009 50.2] Aspectos de aplicación de los tributos. -/
  | aspectosDeAplicacion
  /-- El hecho imponible, que no figura en la lista del apartado 1. -/
  | hechoImponible
  /-- Los sujetos pasivos, que tampoco figuran en la lista del apartado 1. -/
  | sujetosPasivos
  deriving DecidableEq, Repr

/-- [Ley22/2009 50.1] [Ley22/2009 50.2] `true` si la Comunidad puede asumir la competencia: las cinco
materias del apartado 1 y los aspectos de aplicación; el hecho imponible y los sujetos pasivos no están en
la enumeración. -/
def MateriaJuego.asumible : MateriaJuego → Bool
  | .exenciones | .baseImponible | .tiposDeGravamenYCuotasFijas | .bonificaciones | .devengo
  | .aspectosDeAplicacion => true
  | .hechoImponible | .sujetosPasivos => false

/-- [Ley22/2009 50.1] Las cinco materias del art. 50.1 son exactamente las cinco asumibles de la
enumeración, más los aspectos de aplicación del apartado 2. -/
theorem las_cinco_materias_del_juego_mas_la_aplicacion :
    ([MateriaJuego.exenciones, .baseImponible, .tiposDeGravamenYCuotasFijas, .bonificaciones, .devengo,
        .aspectosDeAplicacion].all MateriaJuego.asumible) = true := by
  decide

/-- [Ley22/2009 50.1] La lista del art. 50.1 es cerrada: el hecho imponible de los tributos sobre el juego no
es materia de competencia normativa autonómica. -/
theorem el_hecho_imponible_del_juego_no_es_autonomico :
    MateriaJuego.asumible .hechoImponible = false ∧ MateriaJuego.asumible .sujetosPasivos = false := by
  decide

/-- [Ley22/2009 50.1] c) El devengo y el tipo sí son autonomicos: la Comunidad puede fijar cuándo se devenga
y cuánto se paga. -/
theorem el_devengo_y_el_tipo_del_juego_son_autonomicos :
    MateriaJuego.asumible .devengo = true ∧
      MateriaJuego.asumible .tiposDeGravamenYCuotasFijas = true := by
  decide

/-! ### Impuesto Especial sobre Determinados Medios de Transporte (art. 51) -/

/-- [Ley22/2009 51] Porcentaje máximo en que la Comunidad puede incrementar los tipos de gravamen del
Impuesto Especial sobre Determinados Medios de Transporte. -/
def incrementoMaximoIEDMT : Porcentaje := 15

/-- [Ley22/2009 51] Quince puntos porcentuales en puntos básicos, que es la lectura alternativa del
incremento del 15 % del art. 51. -/
def incrementoMaximoIEDMTEnPuntosBasicos : PuntosBasicos := 1500

/-- [Ley22/2009 51] Tipo estatal y tipo autonómico del Impuesto Especial sobre Determinados Medios de
Transporte, en puntos básicos. -/
structure TipoIEDMT where
  tipoEstatal : PuntosBasicos
  tipoAutonomico : PuntosBasicos
  deriving DecidableEq, Repr

/-- [Ley22/2009 51] Lectura relativa: el tipo autonómico no excede el estatal incrementado en un 15 %. -/
def TipoIEDMT.dentroDelLimiteRelativo (t : TipoIEDMT) : Bool :=
  t.tipoAutonomico * 100 ≤ t.tipoEstatal * 115

/-- [Ley22/2009 51] Lectura en puntos: el tipo autonómico no excede el estatal más quince puntos
porcentuales. -/
def TipoIEDMT.dentroDelLimiteEnPuntos (t : TipoIEDMT) : Bool :=
  t.tipoAutonomico ≤ t.tipoEstatal + incrementoMaximoIEDMTEnPuntosBasicos

/-- [Ley22/2009 51] `true` si el tipo autonómico cabe en el límite del art. 51, con la lectura que fije
`Criterios.iedmtIncrementoRelativo`. -/
def TipoIEDMT.admisible (c : Criterios := {}) (t : TipoIEDMT) : Bool :=
  if c.iedmtIncrementoRelativo then t.dentroDelLimiteRelativo else t.dentroDelLimiteEnPuntos

example : (⟨475, 546⟩ : TipoIEDMT).dentroDelLimiteRelativo = true := by decide
example : (⟨475, 547⟩ : TipoIEDMT).dentroDelLimiteRelativo = false := by decide
example : (⟨475, 1975⟩ : TipoIEDMT).dentroDelLimiteEnPuntos = true := by decide
example : (⟨475, 1976⟩ : TipoIEDMT).dentroDelLimiteEnPuntos = false := by decide

/-- [Ley22/2009 51] Las dos lecturas del 15 % divergen: con un tipo estatal del 4,75 %, un tipo autonómico
del 10 % cabe si el 15 % se lee en puntos y no cabe si se lee como incremento relativo. -/
theorem las_dos_lecturas_del_quince_por_ciento_divergen :
    (⟨475, 1000⟩ : TipoIEDMT).admisible { iedmtIncrementoRelativo := true } = false ∧
      (⟨475, 1000⟩ : TipoIEDMT).admisible { iedmtIncrementoRelativo := false } = true := by
  decide

/-- [Ley22/2009 51] Con un tipo autonómico igual al estatal las dos lecturas coinciden en admitirlo. -/
theorem con_el_tipo_estatal_las_dos_lecturas_coinciden :
    (⟨475, 475⟩ : TipoIEDMT).admisible { iedmtIncrementoRelativo := true } = true ∧
      (⟨475, 475⟩ : TipoIEDMT).admisible { iedmtIncrementoRelativo := false } = true := by
  decide

/-- [Ley22/2009 51] Con un tipo estatal del 0 % las dos lecturas no coinciden: la relativa no admite ningún
incremento y la de puntos admite quince. -/
theorem con_tipo_estatal_cero_las_lecturas_no_coinciden :
    (⟨0, 100⟩ : TipoIEDMT).dentroDelLimiteRelativo = false ∧
      (⟨0, 100⟩ : TipoIEDMT).dentroDelLimiteEnPuntos = true := by
  decide

/-! ### Impuesto sobre Hidrocarburos (art. 52) -/

/-- [Ley22/2009 52.1] Epígrafes del art. 50 de la Ley 38/1992 con banda de tipo autonómico en el Impuesto
sobre Hidrocarburos. -/
inductive EpigrafeHidrocarburos where
  /-- [Ley22/2009 52.1] a) Epígrafes 1.1, 1.2.1, 1.2.2, 1.3, 1.13 y 1.14. -/
  | productosDelGrupoA
  /-- [Ley22/2009 52.1] b) Epígrafes 1.4 y 1.15. -/
  | productosDelGrupoB
  /-- [Ley22/2009 52.1] c) Epígrafe 1.5. -/
  | productosDelGrupoC
  /-- [Ley22/2009 52.1] d) Epígrafe 1.11. -/
  | productosDelGrupoD
  /-- Un epígrafe del art. 50 de la Ley 38/1992 que el art. 52.1 no enumera. -/
  | otroEpigrafe
  deriving DecidableEq, Repr

/-- [Ley22/2009 52.1] Unidad en la que el art. 52.1 mide la banda del tipo autonómico. -/
inductive UnidadDeLaBanda where
  /-- Euros por 1.000 litros. -/
  | porMilLitros
  /-- Euros por tonelada. -/
  | porTonelada
  deriving DecidableEq, Repr

/-- [Ley22/2009 52.1] Banda del tipo de gravamen autonómico: mínimo, máximo y unidad. -/
structure Banda where
  minimo : Nat
  maximo : Nat
  unidad : UnidadDeLaBanda
  deriving DecidableEq, Repr

/-- [Ley22/2009 52.1] Banda del tipo autonómico de cada grupo de epígrafes: de 0 a 48 € por 1.000 litros en
los grupos a) y d), de 0 a 12 € por 1.000 litros en el b), de 0 a 2 € por tonelada en el c). Los epígrafes
no enumerados no tienen banda autonómica. -/
def bandaDelTipoAutonomico : EpigrafeHidrocarburos → Option Banda
  | .productosDelGrupoA => some ⟨0, 48, .porMilLitros⟩
  | .productosDelGrupoB => some ⟨0, 12, .porMilLitros⟩
  | .productosDelGrupoC => some ⟨0, 2, .porTonelada⟩
  | .productosDelGrupoD => some ⟨0, 48, .porMilLitros⟩
  | .otroEpigrafe => none

/-- [Ley22/2009 52.1] `true` si el importe del tipo autonómico cae dentro de la banda del epígrafe. -/
def dentroDeLaBanda (e : EpigrafeHidrocarburos) (importe : Nat) : Bool :=
  match bandaDelTipoAutonomico e with
  | some b => b.minimo ≤ importe && importe ≤ b.maximo
  | none => false

example : dentroDeLaBanda .productosDelGrupoA 0 = true := by decide
example : dentroDeLaBanda .productosDelGrupoA 48 = true := by decide
example : dentroDeLaBanda .productosDelGrupoA 49 = false := by decide
example : dentroDeLaBanda .productosDelGrupoB 12 = true := by decide
example : dentroDeLaBanda .productosDelGrupoB 13 = false := by decide
example : dentroDeLaBanda .productosDelGrupoC 2 = true := by decide
example : dentroDeLaBanda .productosDelGrupoC 3 = false := by decide
example : dentroDeLaBanda .productosDelGrupoD 48 = true := by decide
example : dentroDeLaBanda .otroEpigrafe 0 = false := by decide

/-- [Ley22/2009 52.1] El gasóleo de uso general —epígrafe 1.3, grupo a)— tiene una banda de 48 € por 1.000
litros, la misma que el epígrafe 1.11, pero el doble que los epígrafes 1.4 y 1.15 y veinticuatro veces la del
epígrafe 1.5. -/
theorem las_bandas_del_tipo_autonomico :
    bandaDelTipoAutonomico .productosDelGrupoA = some ⟨0, 48, .porMilLitros⟩ ∧
      bandaDelTipoAutonomico .productosDelGrupoB = some ⟨0, 12, .porMilLitros⟩ ∧
        bandaDelTipoAutonomico .productosDelGrupoC = some ⟨0, 2, .porTonelada⟩ ∧
          bandaDelTipoAutonomico .productosDelGrupoD = some ⟨0, 48, .porMilLitros⟩ := by
  decide

/-- [Ley22/2009 52.1] Un epígrafe que el art. 52.1 no enumera no admite tipo autonómico. -/
theorem los_epigrafes_no_enumerados_no_tienen_tipo_autonomico :
    bandaDelTipoAutonomico .otroEpigrafe = none ∧ dentroDeLaBanda .otroEpigrafe 0 = false := by
  decide

/-- [Ley22/2009 52.2] Devolución parcial del gasóleo de uso general: el tipo de devolución no puede exceder
el tipo autonómico al que hubiera tributado el gasóleo. -/
structure DevolucionDelGasoleo where
  tipoAutonomicoAplicado : Nat
  tipoDeDevolucion : Nat
  deriving Repr

/-- [Ley22/2009 52.2] `true` si la devolución del gasóleo de uso general no excede el tipo autonómico
aplicado. -/
def DevolucionDelGasoleo.valida (d : DevolucionDelGasoleo) : Bool :=
  d.tipoDeDevolucion ≤ d.tipoAutonomicoAplicado

example : (⟨48, 48⟩ : DevolucionDelGasoleo).valida = true := by decide
example : (⟨48, 49⟩ : DevolucionDelGasoleo).valida = false := by decide
example : (⟨0, 0⟩ : DevolucionDelGasoleo).valida = true := by decide

/-- [Ley22/2009 52.2] La devolución del gasóleo de uso general no puede superar el tipo autonómico: devolver
más de lo ingresado no cabe. -/
theorem la_devolucion_no_supera_el_tipo_autonomico (d : DevolucionDelGasoleo)
    (h : d.tipoAutonomicoAplicado < d.tipoDeDevolucion) : d.valida = false := by
  unfold DevolucionDelGasoleo.valida
  simp [Nat.not_le.mpr h]

/-- [Ley22/2009 52.3] El tipo autonómico de hidrocarburos se aplica a los productos cuyo consumo final se
produzca en el territorio de la Comunidad, según el punto de conexión del art. 44. -/
theorem el_tipo_autonomico_se_aplica_donde_se_consume :
    puntoConexionTipoAutonomicoHidrocarburos .castillaYLeon ≠ .madrid := by
  decide

/-! ### Impuesto sobre el Depósito de Residuos (art. 52 bis) -/

/-- [Ley22/2009 52 bis.1] [Ley22/2009 52 bis.2] Materias del Impuesto sobre el Depósito de Residuos sobre las
que la Comunidad puede asumir competencia normativa. -/
inductive MateriaResiduos where
  /-- [Ley22/2009 52 bis.1] Incremento de los tipos de gravamen de cada categoría de residuos e
  instalaciones respecto de los residuos depositados, incinerados o coincinerados en su territorio. -/
  | incrementoDeLosTiposDeGravamen
  /-- [Ley22/2009 52 bis.1] La clasificación de residuos y de instalaciones del art. 93 de la Ley 7/2022, que
  la Comunidad no puede regular. -/
  | clasificacionDeResiduosYDeInstalaciones
  /-- [Ley22/2009 52 bis.2] Aspectos de gestión y liquidación. -/
  | aspectosDeGestionYLiquidacion
  deriving DecidableEq, Repr

/-- [Ley22/2009 52 bis.1] [Ley22/2009 52 bis.2] `true` si la Comunidad puede asumir la competencia: el
incremento de tipos y la gestión y liquidación, pero no la clasificación de residuos y de instalaciones. -/
def MateriaResiduos.asumible : MateriaResiduos → Bool
  | .incrementoDeLosTiposDeGravamen | .aspectosDeGestionYLiquidacion => true
  | .clasificacionDeResiduosYDeInstalaciones => false

/-- [Ley22/2009 52 bis.1] La Comunidad puede incrementar los tipos de gravamen de los residuos depositados en
su territorio, pero no puede regular la clasificación de residuos y de instalaciones que da lugar a los tipos
diferenciados. -/
theorem los_residuos_se_incrementan_pero_no_se_clasifican :
    MateriaResiduos.asumible .incrementoDeLosTiposDeGravamen = true ∧
      MateriaResiduos.asumible .clasificacionDeResiduosYDeInstalaciones = false := by
  decide

/-! ### Supuesto de no uso de las competencias normativas (art. 53) -/

/-- [Ley22/2009 53] Materia concreta sobre la que puede recaer la competencia normativa de la Comunidad en
los tributos cedidos de los arts. 46 a 52 bis, que son los que el art. 53 somete a la regla de suplencia. El
IVA y los impuestos especiales de fabricación —salvo el de hidrocarburos— no figuran porque el Título III no
atribuye a la Comunidad competencia normativa sobre ellos: en esos tributos no hay suplencia que aplicar,
sino normativa del Estado sin más. -/
inductive MateriaCedida where
  /-- [Ley22/2009 46] Impuesto sobre la Renta de las Personas Físicas. -/
  | irpf (m : MateriaIRPF)
  /-- [Ley22/2009 47] Impuesto sobre el Patrimonio. -/
  | patrimonio (m : MateriaPatrimonio)
  /-- [Ley22/2009 48] Impuesto sobre Sucesiones y Donaciones. -/
  | sucesionesYDonaciones (m : MateriaISD)
  /-- [Ley22/2009 49] Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados. -/
  | transmisionesYActosJuridicos (m : MateriaITP)
  /-- [Ley22/2009 50] Tributos sobre el Juego. -/
  | juego (m : MateriaJuego)
  /-- [Ley22/2009 51] Impuesto Especial sobre Determinados Medios de Transporte. -/
  | mediosDeTransporte
  /-- [Ley22/2009 52] Impuesto sobre Hidrocarburos. -/
  | hidrocarburos (e : EpigrafeHidrocarburos)
  /-- [Ley22/2009 52 bis] Impuesto sobre el Depósito de Residuos. -/
  | depositoResiduos (m : MateriaResiduos)
  deriving DecidableEq, Repr

/-- [Ley22/2009 53] `true` si, no haciendo uso la Comunidad de su competencia normativa, se aplica en su
defecto la normativa del Estado. La regla alcanza a las competencias de los arts. 46 a 52 bis; la única
excepción del precepto es la letra b) del art. 46.1, la escala autonómica. -/
def suplenciaEstatal : MateriaCedida → Bool
  | .irpf .escalaAutonomica => false
  | _ => true

example : suplenciaEstatal (.irpf .minimoPersonalYFamiliar) = true := by decide
example : suplenciaEstatal (.irpf .escalaAutonomica) = false := by decide
example : suplenciaEstatal (.irpf .deduccionesAutonomicas) = true := by decide
example : suplenciaEstatal (.patrimonio .minimoExento) = true := by decide
example : suplenciaEstatal (.sucesionesYDonaciones .tarifa) = true := by decide
example : suplenciaEstatal (.transmisionesYActosJuridicos .tipoDeArrendamientos) = true := by decide
example : suplenciaEstatal (.juego .tiposDeGravamenYCuotasFijas) = true := by decide
example : suplenciaEstatal .mediosDeTransporte = true := by decide
example : suplenciaEstatal (.hidrocarburos .productosDelGrupoA) = true := by decide
example : suplenciaEstatal (.depositoResiduos .clasificacionDeResiduosYDeInstalaciones) = true := by
  decide

/-- [Ley22/2009 53] El art. 53 no se limita al IRPF: la suplencia de la normativa estatal alcanza a los
ocho tributos con competencia normativa de los arts. 46 a 52 bis, uno por cada uno de ellos. -/
theorem la_suplencia_alcanza_a_cada_tributo_con_competencia_normativa :
    suplenciaEstatal (.irpf .minimoPersonalYFamiliar) = true ∧
      suplenciaEstatal (.patrimonio .tipoDeGravamen) = true ∧
        suplenciaEstatal (.sucesionesYDonaciones .mejoraDeLasReduccionesEstatales) = true ∧
          suplenciaEstatal (.transmisionesYActosJuridicos .tipoDeDocumentosNotariales) = true ∧
            suplenciaEstatal (.juego .devengo) = true ∧
              suplenciaEstatal .mediosDeTransporte = true ∧
                suplenciaEstatal (.hidrocarburos .productosDelGrupoB) = true ∧
                  suplenciaEstatal (.depositoResiduos .aspectosDeGestionYLiquidacion) = true := by
  decide

/-- [Ley22/2009 53] Norma que rige la materia si la Comunidad no hace uso de su competencia normativa. -/
inductive NormaAplicable where
  /-- Se aplica en su defecto la normativa del Estado. -/
  | normativaDelEstado
  /-- La materia es la escala autonómica: sólo rige la escala de la Comunidad. -/
  | escalaDeLaComunidad
  deriving DecidableEq, Repr

/-- [Ley22/2009 53] Norma aplicable si la Comunidad no usa su competencia, con la bifurcación del art. 53 in
fine en `Criterios.escalaAutonomicaEnDefecto`. -/
def normaAplicableSiNoSeUsaLaCompetencia (c : Criterios := {}) (m : MateriaCedida) : NormaAplicable :=
  if suplenciaEstatal m then .normativaDelEstado
  else if c.escalaAutonomicaEnDefecto then .escalaDeLaComunidad
  else .normativaDelEstado

/-- [Ley22/2009 53] Fuera de la escala autonómica, la regla de suplencia es la misma con cualquier criterio y
en cualquiera de los tributos de los arts. 46 a 52 bis: se aplica la normativa del Estado. -/
theorem la_suplencia_estatal_alcanza_a_todo_menos_a_la_escala (c : Criterios) (m : MateriaCedida)
    (h : m ≠ .irpf .escalaAutonomica) :
    normaAplicableSiNoSeUsaLaCompetencia c m = .normativaDelEstado := by
  unfold normaAplicableSiNoSeUsaLaCompetencia
  rw [ite_eq_left (by
    cases m with
    | irpf mi => cases mi <;> simp_all [suplenciaEstatal]
    | patrimonio _ => rfl
    | sucesionesYDonaciones _ => rfl
    | transmisionesYActosJuridicos _ => rfl
    | juego _ => rfl
    | mediosDeTransporte => rfl
    | hidrocarburos _ => rfl
    | depositoResiduos _ => rfl)]

/-- [Ley22/2009 53] La escala autonómica es la única materia, entre todas las de los arts. 46 a 52 bis, en la
que la regla de suplencia del art. 53 no opera; en las demás —también en las que el art. 46.2 veda a la
Comunidad y en las de los tributos distintos del IRPF— rige la normativa del Estado. -/
theorem solo_la_escala_queda_fuera_de_la_suplencia :
    suplenciaEstatal (.irpf .escalaAutonomica) = false ∧
      suplenciaEstatal (.irpf .tiposDeLaBaseDelAhorro) = true ∧
        suplenciaEstatal (.juego .hechoImponible) = true := by
  decide

/-- [Ley22/2009 53] Para la escala autonómica el resultado depende del criterio: con la lectura adoptada no
hay escala estatal que la sustituya; con la literal se aplica la normativa del Estado. -/
theorem la_escala_no_aprobada_depende_del_criterio :
    normaAplicableSiNoSeUsaLaCompetencia {} (.irpf .escalaAutonomica) = .escalaDeLaComunidad ∧
      normaAplicableSiNoSeUsaLaCompetencia { escalaAutonomicaEnDefecto := false }
          (.irpf .escalaAutonomica) = .normativaDelEstado := by
  decide

/-! ## Sección 5.ª — Delegación de competencias y otras materias (arts. 54 a 60) -/

/-! ### Delegación de la aplicación de los tributos (art. 54) -/

/-- [Ley22/2009 54.1] [Ley22/2009 54.2] `true` si la aplicación del tributo —y la revisión de los actos
dictados en su ejercicio— se hace cargo de ella la Comunidad Autónoma por delegación del Estado. -/
def aplicacionPorLaComunidadAutonoma : TributoCedido → Bool
  | .patrimonio | .sucesionesYDonaciones | .transmisionesYActosJuridicos | .juego
  | .mediosDeTransporte | .ventasMinoristasHidrocarburos | .depositoResiduos => true
  | _ => false

/-- [Ley22/2009 54.1] Los siete tributos que la Comunidad aplica por delegación. -/
def tributosDelegadosDelArt54 : List TributoCedido :=
  [.patrimonio, .sucesionesYDonaciones, .transmisionesYActosJuridicos, .juego, .mediosDeTransporte,
   .ventasMinoristasHidrocarburos, .depositoResiduos]

/-- [Ley22/2009 54.2] Los nueve tributos cuya aplicación se lleva a cabo, en todo caso, por los órganos
estatales. -/
def tributosDeAplicacionEstatalDelArt54 : List TributoCedido :=
  [.irpf, .iva, .cerveza, .vinoYFermentadas, .productosIntermedios, .alcoholYBebidasDerivadas,
   .hidrocarburos, .laboresDelTabaco, .electricidad]

example : aplicacionPorLaComunidadAutonoma .patrimonio = true := by decide
example : aplicacionPorLaComunidadAutonoma .irpf = false := by decide
example : aplicacionPorLaComunidadAutonoma .electricidad = false := by decide

/-- [Ley22/2009 54.1] [Ley22/2009 54.2] Las dos enumeraciones del art. 54 agotan los tributos del art. 25.1
sin solaparse. -/
theorem el_art_54_reparte_los_tributos_sin_solaparse :
    todosLosTributosCedidos.filter aplicacionPorLaComunidadAutonoma = tributosDelegadosDelArt54 ∧
      (todosLosTributosCedidos.filter fun t => !aplicacionPorLaComunidadAutonoma t) =
        tributosDeAplicacionEstatalDelArt54 := by
  decide

/-- [Ley22/2009 54.1] [Ley22/2009 26.1] Los tributos cuya aplicación se delega son exactamente los que se
ceden por la recaudación líquida íntegra de sus deudas tributarias: la delegación de la aplicación va
unida al modo de cesión del art. 26.1. -/
theorem la_delegacion_de_la_aplicacion_sigue_al_modo_de_cesion (t : TributoCedido) :
    aplicacionPorLaComunidadAutonoma t = cesionDeLaRecaudacionIntegra t := by
  cases t <;> rfl

/-- [Ley22/2009 54.3] Expediente del Impuesto sobre el Patrimonio: las actas pueden incoarse por los
Servicios de Inspección del Estado con ocasión de actuaciones sobre el IRPF, pero la instrucción y
resolución corresponde a la oficina competente de la Comunidad. -/
structure ExpedienteDelPatrimonio where
  /-- Las actas se han incoado por los Servicios de Inspección del Estado. -/
  actasIncoadasPorElEstado : Bool
  /-- La instrucción y resolución se encomienda a la oficina competente de la Comunidad Autónoma. -/
  instruccionYResolucionPorLaComunidad : Bool
  deriving Repr

/-- [Ley22/2009 54.3] `true` si el expediente se tramita conforme al art. 54.3: la instrucción y resolución
corresponde a la Comunidad. -/
def ExpedienteDelPatrimonio.conforme (e : ExpedienteDelPatrimonio) : Bool :=
  e.instruccionYResolucionPorLaComunidad

example : (⟨true, true⟩ : ExpedienteDelPatrimonio).conforme = true := by decide
example : (⟨true, false⟩ : ExpedienteDelPatrimonio).conforme = false := by decide

/-- [Ley22/2009 54.3] Que las actas las incoe la Inspección del Estado no desplaza la instrucción del
expediente a la Administración estatal. -/
theorem las_actas_del_estado_no_desplazan_la_instruccion (e : ExpedienteDelPatrimonio)
    (h : e.instruccionYResolucionPorLaComunidad = true) : e.conforme = true := by
  simpa [ExpedienteDelPatrimonio.conforme] using h

/-- [Ley22/2009 54.3] Si la instrucción y resolución no se encomiendan a la Comunidad, el expediente no se
tramita conforme al art. 54.3 aunque las actas las haya incoado el Estado. -/
theorem sin_instruccion_autonomica_el_expediente_no_es_conforme (e : ExpedienteDelPatrimonio)
    (h : e.instruccionYResolucionPorLaComunidad = false) : e.conforme = false := by
  simpa [ExpedienteDelPatrimonio.conforme] using h

/-! ### Gestión tributaria (art. 55) -/

/-- [Ley22/2009 55.1] [Ley22/2009 55.2] Competencias de gestión de los tributos cedidos, delegadas o
retenidas por el Estado. -/
inductive CompetenciaDeGestion where
  /-- [Ley22/2009 55.1] a) Incoación de los expedientes de comprobación de valores. -/
  | comprobacionDeValores
  /-- [Ley22/2009 55.1] b) Realización de los actos de trámite y práctica de liquidaciones tributarias. -/
  | actosDeTramiteYLiquidaciones
  /-- [Ley22/2009 55.1] c) Calificación de las infracciones e imposición de sanciones tributarias. -/
  | calificacionDeInfraccionesEImposicionDeSanciones
  /-- [Ley22/2009 55.1] d) Publicidad e información al público de obligaciones tributarias. -/
  | publicidadEInformacion
  /-- [Ley22/2009 55.1] e) Aprobación de modelos de declaración. -/
  | aprobacionDeModelos
  /-- [Ley22/2009 55.1] f) En general, las demás competencias necesarias para la gestión. -/
  | demasCompetenciasDeGestion
  /-- [Ley22/2009 55.2] a) Contestación de las consultas de los arts. 88 y 89 de la Ley 58/2003. -/
  | contestacionDeConsultas
  /-- [Ley22/2009 55.2] b) Confección de los efectos estancados. -/
  | confeccionDeEfectosEstancados
  /-- [Ley22/2009 55.2] c) Homologación de vehículos y aplicación de la no sujeción de los destinados a
  las Fuerzas Armadas, los Cuerpos y Fuerzas de Seguridad del Estado y el Resguardo Aduanero. -/
  | homologacionYNoSujecionDeVehiculos
  /-- [Ley22/2009 55.2] c) Aplicación de las exenciones del art. 66.1.e) y h) de la Ley 38/1992. -/
  | exencionesDelArt66DeLaLeyDeImpuestosEspeciales
  /-- [Ley22/2009 55.2] d) Acuerdos de concesión de las exenciones del Impuesto sobre las Ventas Minoristas
  de Determinados Hidrocarburos. -/
  | exencionesDelImpuestoSobreVentasMinoristas
  deriving DecidableEq, Repr

/-- [Ley22/2009 55.1] [Ley22/2009 55.2] `true` si la competencia de gestión corresponde a la Comunidad
Autónoma en los tributos que aplica por delegación ([Ley22/2009 54.1]): las seis del apartado 1, y ninguna de
las del apartado 2. -/
def CompetenciaDeGestion.correspondeALaComunidad : CompetenciaDeGestion → Bool
  | .comprobacionDeValores | .actosDeTramiteYLiquidaciones
  | .calificacionDeInfraccionesEImposicionDeSanciones | .publicidadEInformacion
  | .aprobacionDeModelos | .demasCompetenciasDeGestion => true
  | _ => false

/-- [Ley22/2009 55.1] [Ley22/2009 55.2] Las once competencias de gestión del art. 55. -/
def competenciasDeGestion : List CompetenciaDeGestion :=
  [.comprobacionDeValores, .actosDeTramiteYLiquidaciones,
   .calificacionDeInfraccionesEImposicionDeSanciones, .publicidadEInformacion, .aprobacionDeModelos,
   .demasCompetenciasDeGestion, .contestacionDeConsultas, .confeccionDeEfectosEstancados,
   .homologacionYNoSujecionDeVehiculos, .exencionesDelArt66DeLaLeyDeImpuestosEspeciales,
   .exencionesDelImpuestoSobreVentasMinoristas]

example : CompetenciaDeGestion.correspondeALaComunidad .comprobacionDeValores = true := by decide
example : CompetenciaDeGestion.correspondeALaComunidad .contestacionDeConsultas = false := by decide

/-- [Ley22/2009 55.1] [Ley22/2009 55.2] Seis competencias de gestión son de la Comunidad y cinco quedan
fuera de la delegación. -/
theorem seis_competencias_de_gestion_y_cinco_retenidas :
    (competenciasDeGestion.filter CompetenciaDeGestion.correspondeALaComunidad).length = 6 ∧
      (competenciasDeGestion.filter fun c => !c.correspondeALaComunidad).length = 5 := by
  decide

/-- [Ley22/2009 55.2] a) Las consultas no son objeto de delegación salvo en lo que se refiera a la
aplicación de las disposiciones dictadas por la propia Comunidad. -/
def consultaDelegada (sobreDisposicionDeLaComunidad : Bool) : Bool :=
  sobreDisposicionDeLaComunidad

example : consultaDelegada true = true := by decide
example : consultaDelegada false = false := by decide

/-- [Ley22/2009 55.2] a) Una consulta sobre la normativa estatal no se contesta por la Comunidad, aunque la
gestión del tributo esté delegada. -/
theorem la_consulta_sobre_norma_estatal_no_es_delegada :
    consultaDelegada false = false ∧
      CompetenciaDeGestion.correspondeALaComunidad .demasCompetenciasDeGestion = true := by
  decide

/-- [Ley22/2009 55.1] a) Comprobación de valores de una concesión administrativa que supera el ámbito
territorial de una Comunidad Autónoma: corresponde a la Comunidad en cuyo territorio se encuentra el domicilio
fiscal de la entidad concesionaria. -/
def comunidadQueCompruebaLaConcesion (comunidadDelDomicilioFiscalDeLaConcesionaria : ComunidadAutonoma) :
    ComunidadAutonoma :=
  comunidadDelDomicilioFiscalDeLaConcesionaria

example : comunidadQueCompruebaLaConcesion .madrid = .madrid := by decide

/-- [Ley22/2009 55.1] a) En las concesiones que superan el territorio de una Comunidad, la comprobación de
valores no se reparte por la extensión de la concesión: se atribuye entera a la Comunidad del domicilio fiscal
de la concesionaria. -/
theorem la_comprobacion_de_la_concesion_no_se_reparte (domicilio : ComunidadAutonoma)
    (otra : ComunidadAutonoma) (h : otra ≠ domicilio) :
    comunidadQueCompruebaLaConcesion domicilio = domicilio ∧
      comunidadQueCompruebaLaConcesion domicilio ≠ otra := by
  refine ⟨rfl, ?_⟩
  simpa [comunidadQueCompruebaLaConcesion] using h.symm

/-- [Ley22/2009 55.3] Presentación de un documento con hechos imponibles cuyo rendimiento corresponde a
varias Comunidades. -/
structure PresentacionDeDocumento where
  comunidadesALasQueCorrespondeElRendimiento : List ComunidadAutonoma
  /-- Autoliquidaciones presentadas, una por Comunidad. -/
  autoliquidacionesPresentadas : List ComunidadAutonoma
  deriving Repr

/-- [Ley22/2009 55.3] `true` si se ha presentado una autoliquidación ante la oficina competente de cada
Comunidad a la que corresponde rendimiento. -/
def PresentacionDeDocumento.conforme (p : PresentacionDeDocumento) : Bool :=
  p.comunidadesALasQueCorrespondeElRendimiento.all fun ca => p.autoliquidacionesPresentadas.contains ca

example :
    (⟨[.madrid, .galicia], [.madrid, .galicia]⟩ : PresentacionDeDocumento).conforme = true := by decide
example :
    (⟨[.madrid, .galicia], [.madrid]⟩ : PresentacionDeDocumento).conforme = false := by decide

/-- [Ley22/2009 55.3] Con rendimiento en dos Comunidades hay que presentar el documento ante las dos
oficinas: presentarlo sólo ante una no basta. -/
theorem el_documento_con_rendimiento_en_dos_comunidades_se_presenta_en_las_dos :
    (⟨[.madrid, .galicia], [.madrid]⟩ : PresentacionDeDocumento).conforme = false ∧
      (⟨[.madrid, .galicia], [.madrid, .galicia]⟩ : PresentacionDeDocumento).conforme = true := by
  decide

/-- [Ley22/2009 55.3] Con rendimiento en una sola Comunidad basta una presentación. -/
theorem con_una_sola_comunidad_basta_una_presentacion :
    (⟨[.madrid], [.madrid]⟩ : PresentacionDeDocumento).conforme = true := by
  decide

/-- [Ley22/2009 55.5] Modelo de autoliquidación y Orden de censo del Impuesto sobre el Depósito de Residuos
aprobados por la Comunidad. -/
structure ModeloAutonomicoDeResiduos where
  contieneLosMismosDatosQueElModeloEstatal : Bool
  ordenDelCensoSustancialmenteIgualALaEstatal : Bool
  deriving Repr

/-- [Ley22/2009 55.5] `true` si el modelo y la Orden de censo autonómicos se ajustan al art. 55.5. -/
def ModeloAutonomicoDeResiduos.conforme (m : ModeloAutonomicoDeResiduos) : Bool :=
  m.contieneLosMismosDatosQueElModeloEstatal && m.ordenDelCensoSustancialmenteIgualALaEstatal

example : (⟨true, true⟩ : ModeloAutonomicoDeResiduos).conforme = true := by decide
example : (⟨true, false⟩ : ModeloAutonomicoDeResiduos).conforme = false := by decide

/-- [Ley22/2009 55.5] El modelo autonómico de residuos que no contiene los mismos datos que el estatal no es
conforme, aunque su Orden de censo sea sustancialmente igual. -/
theorem el_modelo_autonomico_no_puede_omitir_datos (m : ModeloAutonomicoDeResiduos)
    (h : m.contieneLosMismosDatosQueElModeloEstatal = false) : m.conforme = false := by
  unfold ModeloAutonomicoDeResiduos.conforme
  rw [h]
  simp

/-! ### Recaudación de los tributos cedidos (art. 56) -/

/-- [Ley22/2009 56.1] Fase de recaudación. -/
inductive FaseDeRecaudacion where
  /-- Período voluntario de pago. -/
  | periodoVoluntario
  /-- Período ejecutivo. -/
  | periodoEjecutivo
  deriving DecidableEq, Repr

/-- [Ley22/2009 56.1] [Ley22/2009 56.2] Datos de la recaudación de un tributo cedido. -/
structure DatosDeRecaudacion where
  tributo : TributoCedido
  fase : FaseDeRecaudacion
  /-- [Ley22/2009 56.1] b) La liquidación del Impuesto sobre el Patrimonio ha sido practicada por la
  Comunidad Autónoma. -/
  liquidacionPracticadaPorLaComunidad : Bool
  /-- [Ley22/2009 56.2] El Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados se
  recauda mediante efectos timbrados. -/
  medianteEfectosTimbrados : Bool
  deriving Repr

/-- [Ley22/2009 56.1] [Ley22/2009 56.2] `true` si la recaudación corresponde a la Comunidad Autónoma: en
todos los tributos de aplicación autonómica y en las dos fases; en el Impuesto sobre el Patrimonio en
período voluntario sólo si la liquidación es autonómica y en período ejecutivo siempre; y en el Impuesto
sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados sólo si no se recauda mediante efectos
timbrados. -/
def DatosDeRecaudacion.correspondeALaComunidad (d : DatosDeRecaudacion) : Bool :=
  match d.tributo with
  | .patrimonio =>
    match d.fase with
    | .periodoVoluntario => d.liquidacionPracticadaPorLaComunidad
    | .periodoEjecutivo => true
  | .transmisionesYActosJuridicos => !d.medianteEfectosTimbrados
  | t => aplicacionPorLaComunidadAutonoma t

/-- [Ley22/2009 56.1] a) Recaudación en las dos fases de los impuestos sobre Sucesiones y Donaciones, sobre
Transmisiones Patrimoniales y Actos Jurídicos Documentados, sobre Determinados Medios de Transporte, sobre
las Ventas Minoristas de Determinados Hidrocarburos, sobre el Depósito de Residuos y de los Tributos sobre
el Juego. -/
theorem la_comunidad_recauda_en_las_dos_fases :
    DatosDeRecaudacion.correspondeALaComunidad
        ⟨.sucesionesYDonaciones, .periodoVoluntario, false, false⟩ = true ∧
      (⟨.juego, .periodoEjecutivo, false, false⟩ : DatosDeRecaudacion).correspondeALaComunidad = true := by
  decide

/-- [Ley22/2009 56.1] b) Del Impuesto sobre el Patrimonio la Comunidad recauda en período voluntario las
liquidaciones que ella misma practica y en período ejecutivo todos los débitos. -/
theorem el_patrimonio_en_voluntario_solo_con_liquidacion_autonomica :
    (⟨.patrimonio, .periodoVoluntario, true, false⟩ : DatosDeRecaudacion).correspondeALaComunidad = true ∧
      (⟨.patrimonio, .periodoVoluntario, false, false⟩ : DatosDeRecaudacion).correspondeALaComunidad =
        false ∧
        (⟨.patrimonio, .periodoEjecutivo, false, false⟩ : DatosDeRecaudacion).correspondeALaComunidad =
          true := by
  decide

/-- [Ley22/2009 56.2] La delegación no alcanza al Impuesto sobre Transmisiones Patrimoniales y Actos
Jurídicos Documentados cuando se recauda mediante efectos timbrados, sin perjuicio del rendimiento que a
cada Comunidad corresponda. -/
theorem el_itp_por_efectos_timbrados_no_se_recauda_por_la_comunidad :
    DatosDeRecaudacion.correspondeALaComunidad
        ⟨.transmisionesYActosJuridicos, .periodoVoluntario, false, true⟩ = false ∧
      DatosDeRecaudacion.correspondeALaComunidad
        ⟨.transmisionesYActosJuridicos, .periodoVoluntario, false, false⟩ = true := by
  decide

/-- [Ley22/2009 56.1] El IRPF y el IVA no se recaudan por la Comunidad en ninguna fase: los recauda el
Estado y le entrega el rendimiento cedido. -/
theorem el_irpf_y_el_iva_no_los_recauda_la_comunidad :
    (⟨.irpf, .periodoEjecutivo, false, false⟩ : DatosDeRecaudacion).correspondeALaComunidad = false ∧
      (⟨.iva, .periodoVoluntario, false, false⟩ : DatosDeRecaudacion).correspondeALaComunidad = false := by
  decide

/-- [Ley22/2009 56.3] Aplazamiento y fraccionamiento de pago de los tributos cedidos: lo resuelve la
Comunidad Autónoma de acuerdo con la normativa del Estado. -/
structure AplazamientoDeTributoCedido where
  resuelveLaComunidad : Bool
  conformeANormativaDelEstado : Bool
  deriving Repr

/-- [Ley22/2009 56.3] `true` si el aplazamiento o fraccionamiento se ajusta al art. 56.3. -/
def AplazamientoDeTributoCedido.conforme (a : AplazamientoDeTributoCedido) : Bool :=
  a.resuelveLaComunidad && a.conformeANormativaDelEstado

example : (⟨true, true⟩ : AplazamientoDeTributoCedido).conforme = true := by decide
example : (⟨false, true⟩ : AplazamientoDeTributoCedido).conforme = false := by decide

/-- [Ley22/2009 56.3] Aunque la autoliquidación se presente ante la Administración del Estado, el
aplazamiento lo resuelve la Comunidad. -/
theorem el_aplazamiento_lo_resuelve_la_comunidad (a : AplazamientoDeTributoCedido)
    (h : a.resuelveLaComunidad = false) : a.conforme = false := by
  unfold AplazamientoDeTributoCedido.conforme
  rw [h]
  simp

/-! ### Servicios de recaudación de las Comunidades Autónomas (art. 57) -/

/-- [Ley22/2009 57.3] Forma de recaudar las deudas de los tributos cedidos. -/
inductive FormaDeRecaudacion where
  /-- Recaudación directa por la Comunidad Autónoma. -/
  | directa
  /-- Recaudación mediante concierto con otra Administración pública. -/
  | porConcierto
  deriving DecidableEq, Repr

/-- [Ley22/2009 57.1] [Ley22/2009 57.2] [Ley22/2009 57.3] Organización de los servicios de recaudación de la
Comunidad Autónoma. -/
structure OrganizacionDeLaRecaudacion where
  forma : FormaDeRecaudacion
  /-- [Ley22/2009 57.1] La Comunidad organiza libremente sus servicios de recaudación. -/
  seOrganizaLibrementePorLaComunidad : Bool
  /-- [Ley22/2009 57.2] La recaudación se ajusta a la normativa del Estado, asumiendo los órganos
  autonómicos las potestades que esa normativa atribuye. -/
  seAjustaANormativaDelEstado : Bool
  deriving Repr

/-- [Ley22/2009 57.1] [Ley22/2009 57.2] `true` si la organización de la recaudación se ajusta al art. 57:
organización libre y sujeción a la normativa del Estado. -/
def OrganizacionDeLaRecaudacion.conforme (o : OrganizacionDeLaRecaudacion) : Bool :=
  o.seOrganizaLibrementePorLaComunidad && o.seAjustaANormativaDelEstado

example : (⟨.directa, true, true⟩ : OrganizacionDeLaRecaudacion).conforme = true := by decide
example : (⟨.porConcierto, true, true⟩ : OrganizacionDeLaRecaudacion).conforme = true := by decide
example : (⟨.directa, true, false⟩ : OrganizacionDeLaRecaudacion).conforme = false := by decide

/-- [Ley22/2009 57.1] [Ley22/2009 57.3] Las dos formas de recaudación del art. 57.3 son admisibles: la
Comunidad puede recaudar directamente o mediante concierto con otra Administración pública. -/
theorem las_dos_formas_de_recaudacion_son_admisibles :
    (⟨.directa, true, true⟩ : OrganizacionDeLaRecaudacion).conforme = true ∧
      (⟨.porConcierto, true, true⟩ : OrganizacionDeLaRecaudacion).conforme = true := by
  decide

/-- [Ley22/2009 57.2] La organización libre del art. 57.1 no exime de ajustarse a la normativa del Estado: sin
esa sujeción la organización no es conforme. -/
theorem la_libertad_de_organizacion_no_exime_de_la_norma_estatal (o : OrganizacionDeLaRecaudacion)
    (h : o.seAjustaANormativaDelEstado = false) : o.conforme = false := by
  unfold OrganizacionDeLaRecaudacion.conforme
  rw [h]
  simp

/-! ### Inspección tributaria (art. 58) -/

/-- [Ley22/2009 58.1] [Ley22/2009 58.2] [Ley22/2009 58.3] Datos de una actuación inspectora sobre tributos
cedidos. -/
structure ActuacionInspectora where
  tributo : TributoCedido
  /-- [Ley22/2009 58.1] Los planes de actuación inspectora se elaboran conjuntamente por las dos
  Administraciones. -/
  planesElaboradosConjuntamente : Bool
  /-- [Ley22/2009 58.2] Los hechos con trascendencia tributaria para otras Administraciones se les
  comunican. -/
  hechosComunicadosAOtrasAdministraciones : Bool
  /-- [Ley22/2009 58.3] La actuación se realiza fuera del territorio de la Comunidad. -/
  fueraDelTerritorio : Bool
  /-- [Ley22/2009 58.3] La actuación la realiza la Inspección del Estado o la de la Comunidad competente por
  razón del territorio. -/
  realizadaPorLaInspeccionCompetente : Bool
  deriving Repr

/-- [Ley22/2009 58.1] `true` si las funciones de inspección del art. 141 de la Ley 58/2003 corresponden a la
Comunidad Autónoma en ese tributo, que son los mismos de la delegación de la aplicación. -/
def ActuacionInspectora.correspondeALaComunidad (a : ActuacionInspectora) : Bool :=
  aplicacionPorLaComunidadAutonoma a.tributo

/-- [Ley22/2009 58.1] [Ley22/2009 58.3] `true` si la actuación se ajusta al art. 58: planes conjuntos, hechos
comunicados y, fuera del territorio, realizada por la Inspección competente. -/
def ActuacionInspectora.conforme (a : ActuacionInspectora) : Bool :=
  a.planesElaboradosConjuntamente && a.hechosComunicadosAOtrasAdministraciones &&
    (!a.fueraDelTerritorio || a.realizadaPorLaInspeccionCompetente)

example :
    (⟨.sucesionesYDonaciones, true, true, false, false⟩ : ActuacionInspectora).conforme = true := by
  decide
example :
    (⟨.sucesionesYDonaciones, true, true, true, false⟩ : ActuacionInspectora).conforme = false := by
  decide

/-- [Ley22/2009 58.1] La inspección del IRPF no corresponde a la Comunidad, mientras que la del Impuesto sobre
Sucesiones y Donaciones sí. -/
theorem la_inspeccion_sigue_a_la_delegacion :
    (⟨.irpf, true, true, false, false⟩ : ActuacionInspectora).correspondeALaComunidad = false ∧
      ActuacionInspectora.correspondeALaComunidad
        ⟨.sucesionesYDonaciones, true, true, false, false⟩ = true := by
  decide

/-- [Ley22/2009 58.3] Fuera de su territorio la Comunidad no puede actuar por sí sola: la actuación la realiza
la Inspección del Estado o la de la Comunidad competente por razón del territorio. -/
theorem fuera_del_territorio_no_basta_la_inspeccion_propia (a : ActuacionInspectora)
    (hf : a.fueraDelTerritorio = true) (h : a.realizadaPorLaInspeccionCompetente = false) :
    a.conforme = false := by
  unfold ActuacionInspectora.conforme
  rw [hf, h]
  simp

/-- [Ley22/2009 58.1] Sin planes de inspección elaborados conjuntamente la actuación no es conforme, aunque se
realice dentro del territorio y los hechos se comuniquen. -/
theorem sin_planes_conjuntos_no_es_conforme (a : ActuacionInspectora)
    (h : a.planesElaboradosConjuntamente = false) : a.conforme = false := by
  unfold ActuacionInspectora.conforme
  rw [h]
  simp

/-- [Ley22/2009 58.3] En las concesiones administrativas que superan el ámbito territorial de una Comunidad, la
inspección corresponde a la Comunidad en cuyo territorio está el domicilio fiscal de la entidad concesionaria:
la misma regla que la comprobación de valores del [Ley22/2009 55.1] a), y no un reparto por la extensión de la
concesión. -/
theorem la_inspeccion_de_la_concesion_sigue_la_regla_del_domicilio (domicilio : ComunidadAutonoma) :
    comunidadQueCompruebaLaConcesion domicilio = domicilio := rfl

/-! ### Revisión en vía administrativa (art. 59) -/

/-- [Ley22/2009 59.1] Procedimientos, recursos y reclamaciones cuya competencia pueden asumir las Comunidades
Autónomas y las Ciudades con Estatuto de Autonomía. -/
inductive ViaDeRevision where
  /-- [Ley22/2009 59.1] a) Procedimientos del capítulo II del título V de la Ley 58/2003. -/
  | procedimientosDelCapituloII
  /-- [Ley22/2009 59.1] b) Recurso de reposición del capítulo III del título V de la Ley 58/2003. -/
  | recursoDeReposicion
  /-- [Ley22/2009 59.1] c) Reclamaciones económico-administrativas. -/
  | reclamacionEconomicoAdministrativa
  /-- [Ley22/2009 59.1] c), párrafo 4.º Recurso extraordinario de revisión, que conoce el órgano autonómico
  cuando ha asumido la resolución de las reclamaciones en única instancia. -/
  | recursoExtraordinarioDeRevision
  deriving DecidableEq, Repr

/-- [Ley22/2009 59.1] Datos de la asunción de la competencia de revisión por la Comunidad Autónoma. -/
structure DatosDeRevision where
  /-- La Comunidad ha asumido la competencia para la revisión de los actos por ella dictados. -/
  asumeLaCompetencia : Bool
  /-- Ha optado por asumir la resolución de las reclamaciones económico-administrativas en única
  instancia. -/
  resuelveEnUnicaInstancia : Bool
  /-- El acto objeto de la revisión lo ha dictado la propia Comunidad. -/
  actoDictadoPorLaComunidad : Bool
  deriving Repr

/-- [Ley22/2009 59.1] `true` si la Comunidad es competente para conocer de la vía de revisión: hace falta
haber asumido la competencia y que el acto lo haya dictado ella; el recurso extraordinario de revisión exige
además haber asumido la resolución en única instancia. -/
def DatosDeRevision.competenteLaComunidad (d : DatosDeRevision) :
    ViaDeRevision → Bool
  | .procedimientosDelCapituloII | .recursoDeReposicion | .reclamacionEconomicoAdministrativa =>
    d.asumeLaCompetencia && d.actoDictadoPorLaComunidad
  | .recursoExtraordinarioDeRevision =>
    d.asumeLaCompetencia && d.resuelveEnUnicaInstancia && d.actoDictadoPorLaComunidad

/-- [Ley22/2009 59.3] `true` si la Comunidad está legitimada para recurrir en alzada ordinaria las
resoluciones de los Tribunales Económico-Administrativos: la tiene quien no asume la competencia de revisión y
quien la asume sin quedarse con las reclamaciones en única instancia. -/
def DatosDeRevision.legitimadaParaLaAlzada (d : DatosDeRevision) : Bool :=
  !d.asumeLaCompetencia || !d.resuelveEnUnicaInstancia

example :
    ({ asumeLaCompetencia := true, resuelveEnUnicaInstancia := false,
       actoDictadoPorLaComunidad := true } : DatosDeRevision).competenteLaComunidad
        .recursoDeReposicion = true := by
  decide
example :
    ({ asumeLaCompetencia := true, resuelveEnUnicaInstancia := false,
       actoDictadoPorLaComunidad := true } : DatosDeRevision).competenteLaComunidad
        .recursoExtraordinarioDeRevision = false := by
  decide

/-- [Ley22/2009 59.1] La Comunidad sólo revisa los actos por ella dictados: sin acto propio no hay competencia
de revisión, aunque la haya asumido. -/
theorem la_revision_requiere_acto_propio (d : DatosDeRevision) (v : ViaDeRevision)
    (h : d.actoDictadoPorLaComunidad = false) : d.competenteLaComunidad v = false := by
  cases v <;> simp [DatosDeRevision.competenteLaComunidad, h]

/-- [Ley22/2009 59.1] c), párrafo 4.º El recurso extraordinario de revisión sólo lo conoce el órgano
autonómico si la Comunidad ha asumido la resolución de las reclamaciones en única instancia. -/
theorem el_extraordinario_de_revision_exige_la_unica_instancia (d : DatosDeRevision)
    (h : d.resuelveEnUnicaInstancia = false) :
    d.competenteLaComunidad .recursoExtraordinarioDeRevision = false := by
  simp [DatosDeRevision.competenteLaComunidad, h]

/-- [Ley22/2009 59.3] Asumiendo las reclamaciones en única instancia, la Comunidad pierde la legitimación para
la alzada ordinaria: resuelve ella y no hay resolución del Tribunal que recurrir. -/
theorem la_unica_instancia_quita_la_legitimacion_para_la_alzada :
    ({ asumeLaCompetencia := true, resuelveEnUnicaInstancia := true,
       actoDictadoPorLaComunidad := true } : DatosDeRevision).legitimadaParaLaAlzada = false := by
  decide

/-- [Ley22/2009 59.3] Sin asumir la competencia de revisión o asumiéndola sin la única instancia, la Comunidad
está legitimada para recurrir en alzada. -/
theorem sin_la_unica_instancia_hay_legitimacion :
    ({ asumeLaCompetencia := false, resuelveEnUnicaInstancia := false,
       actoDictadoPorLaComunidad := true } : DatosDeRevision).legitimadaParaLaAlzada = true ∧
      ({ asumeLaCompetencia := true, resuelveEnUnicaInstancia := false,
         actoDictadoPorLaComunidad := true } : DatosDeRevision).legitimadaParaLaAlzada = true := by
  decide

/-- [Ley22/2009 59.3] La legitimación para la alzada no depende de haber dictado el acto sino del reparto de
la competencia de revisión: una Comunidad que no asume nada conserva la alzada frente a los actos ajenos. -/
theorem la_legitimacion_no_depende_del_acto :
    ({ asumeLaCompetencia := false, resuelveEnUnicaInstancia := true,
       actoDictadoPorLaComunidad := false } : DatosDeRevision).legitimadaParaLaAlzada = true := by
  decide

/-- [Ley22/2009 59.1] [Ley22/2009 59.2] `true` si la Comunidad puede tramitar la vía de revisión: necesita la
competencia del art. 59.1 y ajustarse a lo dispuesto en el título V de la Ley 58/2003, General Tributaria
([Ley22/2009 59.2]). -/
def DatosDeRevision.puedeTramitar (d : DatosDeRevision) (v : ViaDeRevision)
    (seAjustaAlTituloVDeLaLeyGeneralTributaria : Bool) : Bool :=
  d.competenteLaComunidad v && seAjustaAlTituloVDeLaLeyGeneralTributaria

example :
    ({ asumeLaCompetencia := true, resuelveEnUnicaInstancia := false,
       actoDictadoPorLaComunidad := true } : DatosDeRevision).puedeTramitar
        .recursoDeReposicion true = true := by
  decide
example :
    ({ asumeLaCompetencia := true, resuelveEnUnicaInstancia := false,
       actoDictadoPorLaComunidad := true } : DatosDeRevision).puedeTramitar
        .recursoDeReposicion false = false := by
  decide

/-- [Ley22/2009 59.2] Aunque la Comunidad haya asumido la competencia, la revisión que no se ajuste al título V
de la Ley General Tributaria no se puede tramitar. -/
theorem sin_sujecion_al_titulo_v_no_se_tramita (d : DatosDeRevision) (v : ViaDeRevision) :
    d.puedeTramitar v false = false := by
  unfold DatosDeRevision.puedeTramitar
  simp

/-- [Ley22/2009 59.2] La sujeción al título V no suple la falta de competencia del art. 59.1: sin acto propio no
hay nada que tramitar. -/
theorem la_sujecion_al_titulo_v_no_suple_la_competencia (d : DatosDeRevision) (v : ViaDeRevision)
    (h : d.competenteLaComunidad v = false) : d.puedeTramitar v true = false := by
  unfold DatosDeRevision.puedeTramitar
  rw [h]
  simp

/-! ### Intervención, contabilidad y fiscalización (art. 60) -/

/-- [Ley22/2009 60.1] [Ley22/2009 60.2] `true` si los actos, documentos y expedientes del tributo se
intervienen y contabilizan por la Comunidad y se incluyen en la «Cuenta de gestión de tributos cedidos». -/
def sujetoALaCuentaDeGestion : TributoCedido → Bool
  | .sucesionesYDonaciones | .transmisionesYActosJuridicos | .juego | .mediosDeTransporte
  | .ventasMinoristasHidrocarburos | .depositoResiduos => true
  | _ => false

example : sujetoALaCuentaDeGestion .sucesionesYDonaciones = true := by decide
example : sujetoALaCuentaDeGestion .patrimonio = false := by decide

/-- [Ley22/2009 60.1] [Ley22/2009 54.1] El Impuesto sobre el Patrimonio se aplica por la Comunidad
([Ley22/2009 54.1]) pero no figura en la enumeración de la «Cuenta de gestión de tributos cedidos»
([Ley22/2009 60.1]). -/
theorem la_cuenta_de_gestion_no_incluye_el_patrimonio :
    sujetoALaCuentaDeGestion .patrimonio = false ∧
      aplicacionPorLaComunidadAutonoma .patrimonio = true := by
  decide

/-- [Ley22/2009 60.1] [Ley22/2009 60.2] La «Cuenta de gestión de tributos cedidos» cubre seis tributos: los
mismos que aplica la Comunidad menos el Impuesto sobre el Patrimonio. -/
theorem la_cuenta_de_gestion_cubre_seis_tributos :
    (todosLosTributosCedidos.filter sujetoALaCuentaDeGestion).length = 6 ∧
      (todosLosTributosCedidos.filter fun t =>
          aplicacionPorLaComunidadAutonoma t && !sujetoALaCuentaDeGestion t) = [.patrimonio] := by
  decide

/-- [Ley22/2009 60.2] Línea de la «Cuenta de gestión de tributos cedidos»: por cada concepto tributario
cedido, el importe de las liquidaciones contraídas, la recaudación obtenida, el pendiente de cobro al
finalizar el período y los beneficios fiscales. -/
structure LineaDeLaCuentaDeGestion where
  concepto : TributoCedido
  liquidacionesContraidas : Centimos
  recaudacionObtenida : Centimos
  pendienteDeCobroAlFinalizarElPeriodo : Centimos
  beneficiosFiscales : Centimos
  deriving Repr

/-- [Ley22/2009 60.2] La cuenta anual que se rinde a la Intervención General del Estado, con sus líneas por
concepto y su unión a la Cuenta General del Estado. -/
structure CuentaDeGestionDeTributosCedidos where
  lineas : List LineaDeLaCuentaDeGestion
  /-- [Ley22/2009 60.2] La cuenta se une a la Cuenta General del Estado de cada ejercicio. -/
  unidaALaCuentaGeneralDelEstado : Bool
  deriving Repr

/-- [Ley22/2009 60.2] Conceptos tributarios que detalla la cuenta. -/
def CuentaDeGestionDeTributosCedidos.conceptos (c : CuentaDeGestionDeTributosCedidos) :
    List TributoCedido :=
  c.lineas.map LineaDeLaCuentaDeGestion.concepto

/-- [Ley22/2009 60.2] `true` si la cuenta detalla todos los conceptos sujetos a ella y se une a la Cuenta
General del Estado. -/
def CuentaDeGestionDeTributosCedidos.completa (c : CuentaDeGestionDeTributosCedidos) : Bool :=
  c.unidaALaCuentaGeneralDelEstado &&
    (todosLosTributosCedidos.filter sujetoALaCuentaDeGestion).all fun t => c.conceptos.contains t

/-- Las seis líneas de la cuenta de gestión, con importes de ejemplo. -/
def lineasDeEjemplo : List LineaDeLaCuentaDeGestion :=
  [⟨.sucesionesYDonaciones, euros 500, euros 450, euros 50, euros 100⟩,
   ⟨.transmisionesYActosJuridicos, euros 900, euros 800, euros 100, euros 120⟩,
   ⟨.juego, euros 300, euros 300, 0, euros 10⟩,
   ⟨.mediosDeTransporte, euros 200, euros 190, euros 10, euros 5⟩,
   ⟨.ventasMinoristasHidrocarburos, 0, 0, 0, 0⟩,
   ⟨.depositoResiduos, euros 100, euros 90, euros 10, 0⟩]

example : (⟨lineasDeEjemplo, true⟩ : CuentaDeGestionDeTributosCedidos).completa = true := by decide
example : (⟨lineasDeEjemplo, false⟩ : CuentaDeGestionDeTributosCedidos).completa = false := by decide
example : (⟨lineasDeEjemplo.drop 1, true⟩ : CuentaDeGestionDeTributosCedidos).completa = false := by
  decide

/-- [Ley22/2009 60.2] Una cuenta que omita un concepto no es completa aunque se una a la Cuenta General del
Estado: la estructura se detalla «respecto a cada uno de los conceptos tributarios cedidos». -/
theorem la_cuenta_que_omite_un_concepto_no_es_completa :
    (⟨lineasDeEjemplo, true⟩ : CuentaDeGestionDeTributosCedidos).completa = true ∧
      (⟨lineasDeEjemplo, false⟩ : CuentaDeGestionDeTributosCedidos).completa = false := by
  decide

/-- [Ley22/2009 60.2] Sin unión a la Cuenta General del Estado la cuenta no cumple, aunque detalle todos los
conceptos. -/
theorem sin_union_a_la_cuenta_general_no_cumple (c : CuentaDeGestionDeTributosCedidos)
    (h : c.unidaALaCuentaGeneralDelEstado = false) : c.completa = false := by
  unfold CuentaDeGestionDeTributosCedidos.completa
  rw [h]
  simp

/-- [Ley22/2009 60.1] Actos de los que se derivan derechos y obligaciones de contenido económico: los
interviene y contabiliza la Comunidad, con arreglo a los principios generales de la Ley General
Presupuestaria. -/
def intervenidosPorLaComunidad (t : TributoCedido) : Bool :=
  sujetoALaCuentaDeGestion t

/-- [Ley22/2009 60.1] Los actos del Impuesto sobre el Patrimonio no se intervienen por la Comunidad en los
términos del art. 60.1, porque el apartado 1 no lo enumera. -/
theorem el_patrimonio_no_se_interviene_por_la_comunidad :
    intervenidosPorLaComunidad .patrimonio = false ∧
      intervenidosPorLaComunidad .sucesionesYDonaciones = true := by
  decide

/-! ## Propuestas para el núcleo

`concentradoEn` y `porMasDias` —el cómputo del «mayor número de días» del art. 28.1.1.º— los necesita también
cualquier módulo que formalice los Títulos I y II de la misma Ley (población, capacidad tributaria y fondos), y
`Criterios.iedmtIncrementoRelativo` conviene que lo compartan el módulo del Impuesto Especial sobre Determinados
Medios de Transporte y este. Mientras esos módulos no existan se dejan aquí, como manda la regla de no duplicar
en `Nucleo/` un concepto de un solo título.
-/

end LeyEspanola.FinanciacionCCAA.CesionTributos
