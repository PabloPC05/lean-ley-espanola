import LeyEspanola.IRPF.Tipos

/-!
# Reglas especiales de valoración (arts. 40 y 41) y gravamen especial sobre premios de loterías
(DA 33.ª) de la LIRPF

Formaliza el capítulo III del título IV y la disposición adicional trigésima tercera de la Ley
35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas, sobre el texto
consolidado de `fuentes/es/BOE-A-2006-20764.md` (BOE-A-2006-20764).

Se formaliza:
* la valoración de las rentas estimadas del art. 6.5 por el valor normal de mercado, entendido como
  «la contraprestación que se acordaría entre sujetos independientes, salvo prueba en contrario», y
  la presunción de retribución de la prestación ([LIRPF 6.5], [LIRPF 40.1]);
* la presunción del apartado 2: en préstamos y operaciones de captación o utilización de capitales
  ajenos el valor normal de mercado es el tipo de interés legal del dinero vigente el último día del
  período impositivo ([LIRPF 40.2]), con selección del tipo por fecha y su bifurcación en
  `Criterios.interesLegalAdmitePrueba`;
* la valoración de las operaciones vinculadas por su valor normal de mercado ([LIRPF 41]);
* el gravamen especial sobre los premios de determinadas loterías y apuestas ([LIRPF DA33.1] a
  [LIRPF DA33.9]): organizadores sujetos nacionales y asimilados de la Unión Europea y del Espacio
  Económico Europeo ([LIRPF DA33.1.a], [LIRPF DA33.1.b]), exigencia independiente por cada décimo,
  fracción o cupón premiado ([LIRPF DA33.1]), cuantía exenta de 40.000 euros, reducción proporcional
  cuando la cuantía del décimo, fracción, cupón o apuesta es inferior a 0,50 euros y prorrateo entre
  cotitulares ([LIRPF DA33.2]), base imponible en metálico y en especie y su prorrateo
  ([LIRPF DA33.3]), cuota íntegra del 20 por ciento minorada en las retenciones ([LIRPF DA33.4]),
  devengo al abonarse el premio ([LIRPF DA33.5]), retención o ingreso a cuenta del 20 por ciento
  ([LIRPF DA33.6]), obligación de autoliquidar y sus excepciones ([LIRPF DA33.7]), exclusión de la
  base imponible general y del ahorro y de la cuota líquida total ([LIRPF DA33.8]) y no aplicación a
  los juegos celebrados con anterioridad al 1 de enero de 2013 ([LIRPF DA33.9]).

Simplificaciones:
* Todos los importes van en céntimos de euro y las operaciones con porcentajes truncan, como el
  resto de `LeyEspanola/IRPF/`; así se resuelve también el redondeo del prorrateo del apartado 2 y de
  la reducción proporcional, que el texto no fija.
  Caso: el 20 % de un exceso de 1 céntimo sobre la cuantía exenta da 0 céntimos de cuota, y el
  prorrateo entre 3 cotitulares iguales deja algún céntimo sin repartir.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo); el truncamiento no altera ningún umbral ni requisito de la DA 33.ª.
* El tipo de interés legal del dinero no se fija en la LIRPF: el módulo lo recibe como tabla de tipos
  con la fecha desde la que rige cada uno, en lugar de como constante, porque el apartado 2 remite al
  que se halle «en vigor el último día del período impositivo».
  Caso: un período impositivo que termina el 31 de diciembre de 2025 se valora con el tipo que rija
  ese día, aunque el préstamo se firmara cuando regía otro.
  Fuente: LIRPF art. 40.2 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que remite al tipo «en vigor el último día
  del período impositivo», lo que supone un tipo que cambia en el tiempo y que el módulo no fija.
* La condición de persona o entidad vinculada y los métodos de valoración del art. 41 se reciben como
  datos (`vinculada`), porque el precepto los remite al Impuesto sobre Sociedades.
  Caso: una venta de un padre a su hijo por 100.000 € de un bien que vale 150.000 € entra en el modelo
  como `vinculada := true` y se valora en 150.000 €; si las partes fueran independientes, en 100.000 €.
  Fuente: LIRPF art. 41, que remite al «artículo 16 del texto refundido de la Ley del Impuesto sobre
  Sociedades»; la materia se regula hoy en el art. 18 («Operaciones vinculadas») de la Ley 27/2014, de
  27 de noviembre, del Impuesto sobre Sociedades
  (https://www.boe.es/buscar/act.php?id=BOE-A-2014-12328).

Interpretaciones:
* La DA 33.3 obliga a calcular la base imponible del premio en especie como «aquella cuantía que, una
  vez minorada en el importe del ingreso a cuenta, arroje la parte del valor de mercado del premio que
  exceda de la cuantía exenta»: la base es el exceso incrementado en el ingreso a cuenta, que a su vez
  se calcula sobre la base (DA 33.6), es decir, exceso × 5/4, y no el exceso a secas.
  Caso: premio en especie con valor de mercado de 100.000 € y cuantía exenta de 40.000 €: el exceso es
  60.000 € y la base imponible 75.000 €, porque 75.000 − 15.000 (ingreso a cuenta del 20 %) = 60.000;
  con la otra lectura la base sería 60.000 € y el ingreso a cuenta dejaría 48.000 €.
  Fuente: LIRPF DA 33.3, párrafo primero, y DA 33.6, párrafo segundo (la base de la retención «vendrá
  determinada por el importe de la base imponible del gravamen especial»).
* El art. 40.1 presume que el valor normal de mercado es la contraprestación entre independientes
  «salvo prueba en contrario», y el art. 40.2 no repite esa cláusula al fijar el interés legal. Se
  adopta la lectura literal (el tipo legal no se destruye con prueba en contrario) y la otra queda en
  `Criterios.interesLegalAdmitePrueba`.
  Caso: un préstamo de 100.000 € entre particulares sin interés, con el interés legal al 3,25 %: con
  la lectura adoptada la renta estimada es 3.250 €; con la otra, el contribuyente podría acreditar
  que el precio de mercado entre independientes era el 1 % y la renta quedaría en 1.000 €.
  Fuente: LIRPF arts. 40.1 y 40.2 (texto consolidado): solo el apartado 1 dice «salvo prueba en
  contrario».
* La DA 33.2 prorratea «la cuantía exenta» y la DA 33.3 «la base imponible» entre los cotitulares en
  función de la cuota, pero el precepto no dice si del importe del premio se computa también la parte
  proporcional. Se computa, porque el cotitular solo percibe su cuota, de modo que la base del
  cotitular es su parte del premio menos su parte de la cuantía exenta.
  Caso: premio de 100.000 € de un décimo compartido al 50 %: el cotitular tiene 50.000 € de premio y
  20.000 € de cuantía exenta, y tributa por 30.000 €; sin prorratear el importe tributaría por
  80.000 €.
  Fuente: LIRPF DA 33.2, párrafo tercero, y DA 33.3, párrafo segundo.

Fricción:
* [LIRPF DA33.2] [LIRPF DA33.7] La DA 33.2 exime los premios de importe «igual o inferior» a la cuantía
  exenta, mientras que la DA 33.7 libera de autoliquidar solo los premios de cuantía «inferior al importe
  exento»: un premio de exactamente 40.000 € está exento y, leído al pie de la letra, obliga a presentar
  autoliquidación por cuota cero si no se practicó retención.
  Caso: décimo de 20 € premiado con 40.000 € sin retención: la base imponible es 0 y
  `DebeAutoliquidar` es verdadero.
  Fuente: LIRPF DA 33.2, párrafo primero («igual o inferior»), y DA 33.7, párrafo segundo («inferior
  al importe exento»).

Laguna:
* Ni la DA 33.2 ni la DA 33.3 dicen cómo se redondea la reducción proporcional de la cuantía exenta ni
  el prorrateo entre cotitulares cuando la división no es exacta. Se trunca al céntimo, que es la
  convención del módulo y nunca aumenta la exención.
  Caso: premio de 100.000 € de titularidad compartida entre 3 cotitulares iguales: cada uno prorratea
  13.333,33 € y la suma de las cuantías exentas queda un céntimo por debajo de 40.000 €.
  Fuente: LIRPF DA 33.2, párrafos segundo y tercero; Ley 46/1998, art. 11.

No formalizado:
- [LIRPF 41] no formalizado en parte: se formaliza la regla de valoración por el valor normal de
  mercado, pero no el concepto de vinculación ni los métodos y el procedimiento del Impuesto sobre
  Sociedades a los que el precepto remite.
- [LIRPF DA33.6] no formalizado en parte: se formalizan el porcentaje del 20 por ciento y la base de
  la retención; el procedimiento de retención e ingreso a cuenta queda en los arts. 99 y 105, a los
  que el apartado remite.
- [LIRPF DA33.7] no formalizado en parte: se formaliza la obligación de autoliquidar y su excepción;
  el lugar, la forma y los plazos los fija el Ministro y no son regla comprobable.
- [LIRPF DA33.8] no formalizado en parte: se formalizan la no integración en la base imponible y la no
  minoración de la cuota líquida; la mención al art. 103 (obligación de declarar) se deja fuera porque
  su regla vive en ese precepto.
-/

namespace LeyEspanola.IRPF.ValoracionYLoterias

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Arts. 40.1 y 40.2: ¿admite prueba en contrario el valor normal de mercado de los préstamos y
  operaciones de capitales ajenos, que el apartado 2 fija en el tipo de interés legal? El apartado 1
  dice «salvo prueba en contrario» y el apartado 2 no lo repite. `false` = no la admite (lectura
  literal, adoptada); `true` = sí la admite, porque el apartado 2 precisa el apartado 1 y no lo
  deroga.
  Caso: préstamo de 100.000 € sin interés con el interés legal al 3,25 %: con `false` la renta
  estimada es 3.250 €; con `true` el contribuyente puede acreditar un precio de mercado del 1 % y la
  renta queda en 1.000 €.
  Fuente: LIRPF arts. 40.1 y 40.2 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
  interesLegalAdmitePrueba : Bool := false
  /-- DA 33.ª.2 frente a DA 33.ª.7: ¿obliga a presentar autoliquidación un premio de cuantía
  exactamente igual al importe exento (40.000 €) sin retención? El apartado 2 exime los de importe
  «igual o inferior», mientras que el apartado 7 libera de autoliquidar los de cuantía «inferior».
  `true` = sí obliga a autoliquidar por cuota cero (lectura literal del apartado 7, adoptada);
  `false` = no obliga, asimilando la exención íntegra del apartado 2 a la liberación del 7.
  Caso: premio de 40.000 € sin retención: con `true` existe obligación de autoliquidar; con `false`,
  no.
  Fuente: LIRPF DA 33.ª.2 y DA 33.ª.7 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
  exentoIgualObligaAutoliquidar : Bool := true

/-! ## Artículo 40.1: valor normal de mercado y prueba en contrario -/

/-- [LIRPF 40.1] Valor normal de mercado de una renta estimada: la contraprestación que se acordaría
entre sujetos independientes. `pruebaEnContrario` es el valor que se acredita frente a esa presunción;
`none` = la presunción no se ha destruido.
Interpretación: la prueba en contrario sustituye el valor presunto, no lo corrige a la baja, porque el
precepto define el valor normal por la contraprestación entre independientes «salvo prueba en
contrario».
Caso: contraprestación entre independientes de 10.000 € y valor acreditado de 8.000 €: la valoración
es 8.000 €; con 10.000 € y sin prueba, 10.000 €.
Fuente: LIRPF art. 40.1 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def valorNormalDeMercado (contraprestacionEntreIndependientes : Centimos)
    (pruebaEnContrario : Option Centimos := none) : Centimos :=
  match pruebaEnContrario with
  | some valor => valor
  | none => contraprestacionEntreIndependientes

example : valorNormalDeMercado (euros 10000) = euros 10000 := by decide
example : valorNormalDeMercado (euros 10000) (some (euros 8000)) = euros 8000 := by decide
example : valorNormalDeMercado 0 = 0 := by decide

/-- [LIRPF 40.1] Sin prueba en contrario el valor normal de mercado es la contraprestación que se
acordaría entre sujetos independientes. -/
theorem valorNormalDeMercado_sin_prueba (contraprestacion : Centimos) :
    valorNormalDeMercado contraprestacion none = contraprestacion := rfl

/-- [LIRPF 40.1] La prueba en contrario desplaza la presunción: se valora por el valor acreditado,
cualquiera que sea la contraprestación entre independientes. -/
theorem valorNormalDeMercado_con_prueba (contraprestacion valor : Centimos) :
    valorNormalDeMercado contraprestacion (some valor) = valor := rfl

/-- [LIRPF 40.1] La valoración siempre coincide con uno de los dos valores, el presunto o el
acreditado: el precepto no prevé una tercera vía de valoración. -/
theorem valorNormalDeMercado_es_uno_de_los_dos (contraprestacion : Centimos)
    (prueba : Option Centimos) :
    valorNormalDeMercado contraprestacion prueba = contraprestacion ∨
      ∃ valor, prueba = some valor ∧ valorNormalDeMercado contraprestacion prueba = valor := by
  cases prueba with
  | none => exact Or.inl rfl
  | some valor => exact Or.inr ⟨valor, rfl, rfl⟩

/-- [LIRPF 6.5] [LIRPF 40.1] Prestación de bienes, derechos o servicios susceptible de generar
rendimientos del trabajo o del capital, con los datos que la valoración del art. 40.1 necesita. -/
structure RentaEstimada where
  /-- [LIRPF 6.5] La prestación es de bienes, derechos o servicios susceptibles de generar rendimientos
  del trabajo o del capital. -/
  susceptibleDeRendimiento : Bool := true
  /-- [LIRPF 6.5] Prueba de que la prestación no es retribuida, que destruye la presunción de
  retribución. -/
  pruebaDeGratuidad : Bool := false
  /-- [LIRPF 40.1] Contraprestación que se acordaría entre sujetos independientes. -/
  contraprestacionEntreIndependientes : Centimos := 0
  /-- [LIRPF 40.1] Valor acreditado frente a la presunción de que el valor normal de mercado es esa
  contraprestación. -/
  pruebaEnContrario : Option Centimos := none
  deriving Repr, DecidableEq

/-- [LIRPF 6.5] La prestación se presume retribuida, salvo prueba en contrario, cuando es susceptible
de generar rendimientos del trabajo o del capital. -/
def RentaEstimada.presuntaRetribucion (r : RentaEstimada) : Bool :=
  r.susceptibleDeRendimiento && !r.pruebaDeGratuidad

/-- [LIRPF 40.1] Valoración de la renta estimada por el valor normal de mercado. Si la prestación no se
presume retribuida no hay renta estimada que valorar y el resultado es 0. -/
def RentaEstimada.valoracion (r : RentaEstimada) : Centimos :=
  if r.presuntaRetribucion then
    valorNormalDeMercado r.contraprestacionEntreIndependientes r.pruebaEnContrario
  else 0

example : (RentaEstimada.mk true false (euros 1000) none).valoracion = euros 1000 := by decide
example : (RentaEstimada.mk true false (euros 1000) (some (euros 700))).valoracion = euros 700 := by
  decide
example : (RentaEstimada.mk true true (euros 1000) none).valoracion = 0 := by decide
example : (RentaEstimada.mk false false (euros 1000) none).valoracion = 0 := by decide

/-- [LIRPF 6.5] [LIRPF 40.1] La prueba de gratuidad deja la renta estimada en 0: la presunción de
retribución es la que activa la valoración. -/
theorem prueba_de_gratuidad_excluye_la_valoracion (contraprestacion : Centimos)
    (prueba : Option Centimos) :
    (RentaEstimada.mk true true contraprestacion prueba).valoracion = 0 := by
  unfold RentaEstimada.valoracion RentaEstimada.presuntaRetribucion
  rfl

/-- [LIRPF 6.5] Una prestación no susceptible de generar rendimientos no se presume retribuida y no hay
renta estimada, aunque las partes hayan pactado una contraprestación. -/
theorem prestacion_no_susceptible_no_se_valora (contraprestacion : Centimos) :
    (RentaEstimada.mk false false contraprestacion none).valoracion = 0 := by
  unfold RentaEstimada.valoracion RentaEstimada.presuntaRetribucion
  rfl

/-- [LIRPF 40.1] Si la presunción de retribución no se destruye y no hay prueba en contrario, la renta
estimada es exactamente la contraprestación entre sujetos independientes. -/
theorem renta_estimada_es_la_contraprestacion (contraprestacion : Centimos) :
    (RentaEstimada.mk true false contraprestacion none).valoracion = contraprestacion := by
  unfold RentaEstimada.valoracion RentaEstimada.presuntaRetribucion
  rfl

/-- [LIRPF 40.1] Con prueba en contrario, la contraprestación entre independientes deja de importar:
dos prestaciones con contraprestaciones distintas y el mismo valor acreditado se valoran igual. -/
theorem prueba_en_contrario_borra_la_contraprestacion (a b valor : Centimos) :
    (RentaEstimada.mk true false a (some valor)).valoracion =
      (RentaEstimada.mk true false b (some valor)).valoracion := by
  unfold RentaEstimada.valoracion RentaEstimada.presuntaRetribucion valorNormalDeMercado
  rfl

/-! ## Artículo 40.2: préstamos y capitales ajenos al interés legal del dinero -/

/-- Un tipo de interés legal del dinero y la fecha desde la que rige. El tipo no lo fija la LIRPF: el
apartado 2 remite al que esté «en vigor el último día del período impositivo». -/
structure TipoInteresLegal where
  /-- Fecha desde la que rige el tipo (inclusive). -/
  desde : Fecha
  /-- Tipo de interés legal del dinero en puntos básicos (`3,25 % = 325`). -/
  tipo : PuntosBasicos
  deriving Repr, DecidableEq

/-- De dos tipos, el que rige más tarde. -/
def masReciente (a b : TipoInteresLegal) : TipoInteresLegal :=
  if a.desde.le b.desde then b else a

/-- Recorre la tabla de tipos y se queda con la entrada vigente más reciente a la fecha `f`. -/
def seleccionarVigente (f : Fecha) : Option TipoInteresLegal → List TipoInteresLegal →
    Option TipoInteresLegal
  | acc, [] => acc
  | none, t :: ts => seleccionarVigente f (if t.desde.le f then some t else none) ts
  | some mejor, t :: ts =>
    seleccionarVigente f (if t.desde.le f then some (masReciente mejor t) else some mejor) ts

/-- [LIRPF 40.2] Tipo de interés legal del dinero vigente en la fecha `f` según la tabla de tipos;
`none` si la tabla no tiene ningún tipo en vigor ese día. -/
def tipoEnVigor (tabla : List TipoInteresLegal) (f : Fecha) : Option PuntosBasicos :=
  (seleccionarVigente f none tabla).map TipoInteresLegal.tipo

/-- [LIRPF 40.2] Tipo de interés legal aplicable al período impositivo que termina en `finPeriodo`. Si
la tabla no tiene ningún tipo en vigor ese día (dato incompleto), el tipo aplicable es 0. -/
def interesLegalAplicable (tabla : List TipoInteresLegal) (finPeriodo : Fecha) : PuntosBasicos :=
  (tipoEnVigor tabla finPeriodo).getD 0

/-- Tabla de ejemplo con dos tipos: el que rige desde el 1 de enero de 2024 (3 %) y el que rige desde
el 1 de enero de 2025 (3,25 %). -/
def tablaEjemplo : List TipoInteresLegal :=
  [⟨⟨2024, 1, 1⟩, 300⟩, ⟨⟨2025, 1, 1⟩, 325⟩]

example : tipoEnVigor tablaEjemplo ⟨2025, 12, 31⟩ = some 325 := by decide
example : tipoEnVigor tablaEjemplo ⟨2024, 6, 30⟩ = some 300 := by decide
example : tipoEnVigor tablaEjemplo ⟨2023, 12, 31⟩ = none := by decide
example : interesLegalAplicable tablaEjemplo ⟨2023, 12, 31⟩ = 0 := by decide

/-- [LIRPF 40.2] Una tabla con una sola entrada anterior al último día del período impositivo fija el
tipo de ese período. -/
theorem tipoEnVigor_una_entrada (t : TipoInteresLegal) (f : Fecha) (h : t.desde.le f = true) :
    tipoEnVigor [t] f = some t.tipo := by
  unfold tipoEnVigor seleccionarVigente
  rw [ite_eq_left h]
  rfl

/-- [LIRPF 40.2] Una tabla sin entradas no tiene tipo en vigor: no hay presunción de retribución que
aplicar. -/
theorem tipoEnVigor_tabla_vacia (f : Fecha) : tipoEnVigor [] f = none := rfl

/-- [LIRPF 40.2] Valor normal de mercado de un préstamo o de una operación de captación o utilización
de capitales ajenos: el capital por el tipo de interés legal del dinero vigente el último día del
período impositivo.
Interpretación: el apartado 2 fija el valor normal en el tipo legal y la prueba en contrario solo opera
si lo decide `Criterios.interesLegalAdmitePrueba`; se retribuye el principal, que el precepto no minora.
Caso: préstamo de 100.000 € con el interés legal al 3,25 %: el valor normal es 3.250 €; con el tipo al
3 %, 3.000 €.
Fuente: LIRPF art. 40.2 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def valorNormalCapitalesAjenos (capital : Centimos) (interesLegal : PuntosBasicos)
    (c : Criterios := {}) (prueba : Option Centimos := none) : Centimos :=
  match prueba with
  | some valor => if c.interesLegalAdmitePrueba then valor else aplicarPB capital interesLegal
  | none => aplicarPB capital interesLegal

example : valorNormalCapitalesAjenos (euros 100000) 325 = euros 3250 := by decide
example : valorNormalCapitalesAjenos (euros 100000) 300 = euros 3000 := by decide
example : valorNormalCapitalesAjenos 0 325 = 0 := by decide
example : valorNormalCapitalesAjenos (euros 100000) 325 {} (some (euros 1000)) = euros 3250 := by
  decide
example :
    valorNormalCapitalesAjenos (euros 100000) 325 { interesLegalAdmitePrueba := true }
      (some (euros 1000)) = euros 1000 := by decide

/-- [LIRPF 40.2] Sin prueba en contrario, el valor normal es el capital por el interés legal. -/
theorem valorNormalCapitalesAjenos_sin_prueba (capital : Centimos) (interesLegal : PuntosBasicos)
    (c : Criterios) :
    valorNormalCapitalesAjenos capital interesLegal c none = aplicarPB capital interesLegal := rfl

/-- [LIRPF 40.2] Si el criterio no admite prueba en contrario (lectura literal, adoptada), la cuantía
alegada no altera la valoración: siempre el capital por el interés legal. -/
theorem valorNormalCapitalesAjenos_es_el_tipo_legal (capital : Centimos)
    (interesLegal : PuntosBasicos) (valor : Centimos) (c : Criterios)
    (h : c.interesLegalAdmitePrueba = false) :
    valorNormalCapitalesAjenos capital interesLegal c (some valor) =
      aplicarPB capital interesLegal := by
  unfold valorNormalCapitalesAjenos
  simp [h]

/-- [LIRPF 40.2] La valoración por el interés legal no depende de la cuantía alegada: dos préstamos del
mismo capital y el mismo tipo legal se valoran igual, con o sin prueba. -/
theorem valorNormalCapitalesAjenos_no_depende_del_alegato (capital : Centimos)
    (interesLegal : PuntosBasicos) (a b : Centimos) :
    valorNormalCapitalesAjenos capital interesLegal {} (some (a + b)) =
      valorNormalCapitalesAjenos capital interesLegal {} none := by
  unfold valorNormalCapitalesAjenos
  rfl

/-- [LIRPF 40.2] El valor normal de una operación de capitales ajenos crece con el capital: el tipo
legal se aplica proporcionalmente. -/
theorem valorNormalCapitalesAjenos_monotono (a b : Centimos) (interesLegal : PuntosBasicos)
    (h : a ≤ b) :
    valorNormalCapitalesAjenos a interesLegal ≤ valorNormalCapitalesAjenos b interesLegal := by
  unfold valorNormalCapitalesAjenos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right interesLegal h)

/-- [LIRPF 40.2] Con tipo legal 0 el valor normal es 0: sin tipo en vigor no se presume retribución. -/
theorem valorNormalCapitalesAjenos_tipo_cero (capital : Centimos) :
    valorNormalCapitalesAjenos capital 0 = 0 := by
  unfold valorNormalCapitalesAjenos aplicarPB
  simp

/-- [LIRPF 40.2] El valor normal por el interés legal no excede del capital mientras el tipo no supere
el 100 por cien: el precepto presume una retribución, no una devolución del principal. -/
theorem valorNormalCapitalesAjenos_no_excede_el_capital (capital : Centimos)
    (interesLegal : PuntosBasicos) (h : interesLegal ≤ 10000) :
    valorNormalCapitalesAjenos capital interesLegal ≤ capital := by
  unfold valorNormalCapitalesAjenos aplicarPB
  refine Nat.div_le_of_le_mul ?_
  rw [Nat.mul_comm 10000 capital]
  exact Nat.mul_le_mul_left capital h

/-! ## Artículo 41: operaciones vinculadas -/

/-- [LIRPF 41] Valoración de una operación entre personas o entidades vinculadas: por su valor normal
de mercado. `vinculada` recoge la condición de vinculación, que el precepto remite al Impuesto sobre
Sociedades, y `valorMercado` es el valor normal de mercado de la operación.
Interpretación: la regla solo alcanza a las operaciones vinculadas; entre independientes rige el precio
pactado, porque el art. 41 no autoriza a corregirlo.
Caso: un padre vende a su hijo por 100.000 € un bien que vale 150.000 €: si están vinculados se valora
en 150.000 €; si el comprador fuera un tercero, en 100.000 €.
Fuente: LIRPF art. 41 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764), que
remite al art. 16 del texto refundido del Impuesto sobre Sociedades. -/
def valoracionOperacion (vinculada : Bool) (valorPactado valorMercado : Centimos) : Centimos :=
  if vinculada then valorMercado else valorPactado

example : valoracionOperacion true (euros 100000) (euros 150000) = euros 150000 := by decide
example : valoracionOperacion false (euros 100000) (euros 150000) = euros 100000 := by decide
example : valoracionOperacion true (euros 100000) (euros 60000) = euros 60000 := by decide

/-- [LIRPF 41] En las operaciones vinculadas la valoración es el valor normal de mercado, sea cual sea
el precio pactado. -/
theorem vinculada_se_valora_a_mercado (pactado mercado : Centimos) :
    valoracionOperacion true pactado mercado = mercado := rfl

/-- [LIRPF 41] Entre personas no vinculadas el art. 41 no corrige el precio pactado. -/
theorem no_vinculada_se_valora_al_precio_pactado (pactado mercado : Centimos) :
    valoracionOperacion false pactado mercado = pactado := rfl

/-- [LIRPF 41] La valoración de una operación vinculada no depende del precio pactado: dos precios
distintos con el mismo valor de mercado dan la misma valoración. -/
theorem vinculada_no_depende_del_pactado (a b mercado : Centimos) :
    valoracionOperacion true a mercado = valoracionOperacion true b mercado := rfl

/-- [LIRPF 41] El art. 41 aplica a las operaciones vinculadas la misma noción de valor normal de
mercado del art. 40.1: valorar una operación vinculada por su valor de mercado coincide con la
contraprestación entre sujetos independientes sin prueba en contrario. -/
theorem vinculadas_usan_el_valor_normal_de_mercado (pactado mercado : Centimos) :
    valoracionOperacion true pactado mercado = valorNormalDeMercado mercado := rfl

/-- [LIRPF 41] Si el valor de mercado coincide con el precio pactado, la vinculación es irrelevante
para la valoración. -/
theorem vinculacion_irrelevante_si_coinciden (precio : Centimos) :
    valoracionOperacion true precio precio = valoracionOperacion false precio precio := rfl

/-- [LIRPF 41] La corrección de la operación vinculada va en los dos sentidos: si el valor de mercado
supera el precio pactado la eleva y si lo infravalora la reduce. -/
theorem la_correccion_va_en_los_dos_sentidos (pactado mercado : Centimos)
    (h : pactado < mercado) :
    valoracionOperacion false pactado mercado < valoracionOperacion true pactado mercado := by
  unfold valoracionOperacion
  simpa using h

/-! ## Disposición adicional trigésima tercera: organizadores, premios sujetos y tipos -/

/-- [LIRPF DA33.4] Tipo de gravamen del gravamen especial: el 20 por ciento. -/
def tipoGravamen : PuntosBasicos := 2000

/-- [LIRPF DA33.6] Porcentaje de retención o ingreso a cuenta: el 20 por ciento. -/
def tipoRetencion : PuntosBasicos := 2000

/-- El 20 por ciento de una base en céntimos es la quinta parte de la base. -/
theorem aplicarPB_veinte (base : Centimos) : aplicarPB base tipoGravamen = base / 5 := by
  unfold aplicarPB tipoGravamen
  exact Nat.mul_div_mul_right (m := 2000) base 5 (by decide)

/-- [LIRPF DA33.6] Los dos porcentajes del 20 por ciento que la disposición adicional fija por separado
—el del gravamen y el de la retención— coinciden. -/
theorem el_tipo_de_retencion_es_el_del_gravamen : tipoRetencion = tipoGravamen := rfl

/-- [LIRPF DA33.1.b] Condiciones que el precepto exige al organizador establecido en otro Estado
miembro de la Unión Europea o del Espacio Económico Europeo: ser organismo público o entidad sin ánimo
de lucro, ejercer actividades de carácter social o asistencial y perseguir objetivos idénticos a los de
las entidades de la letra a). -/
structure RequisitosExtranjero where
  /-- Establecido en otro Estado miembro de la Unión Europea o del Espacio Económico Europeo. -/
  enUEoEEE : Bool := true
  /-- Organismo público o entidad sin ánimo de lucro. -/
  publicoOSinAnimoDeLucro : Bool := true
  /-- Ejerce actividades de carácter social o asistencial. -/
  socialOAsistencial : Bool := true
  /-- Persigue objetivos idénticos a los de los organismos y entidades de la letra a). -/
  objetivosIdenticos : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF DA33.1.b] El organizador extranjero cumple las cuatro condiciones del precepto. -/
def RequisitosExtranjero.cumple (r : RequisitosExtranjero) : Bool :=
  r.enUEoEEE && r.publicoOSinAnimoDeLucro && r.socialOAsistencial && r.objetivosIdenticos

/-- [LIRPF DA33.1] Organizador del juego del que procede el premio. -/
inductive Organizador where
  /-- [LIRPF DA33.1.a] La Sociedad Estatal Loterías y Apuestas del Estado. -/
  | selae
  /-- [LIRPF DA33.1.a] Los órganos o entidades de las Comunidades Autónomas. -/
  | comunidadAutonoma
  /-- [LIRPF DA33.1.a] Los sorteos organizados por la Cruz Roja Española. -/
  | cruzRoja
  /-- [LIRPF DA33.1.a] Las modalidades de juego autorizadas a la Organización Nacional de Ciegos
  Españoles. -/
  | once
  /-- [LIRPF DA33.1.b] Organismo público o entidad sin ánimo de lucro de otro Estado miembro de la
  Unión Europea o del Espacio Económico Europeo con objetivos idénticos, si cumple los requisitos. -/
  | extranjero (requisitos : RequisitosExtranjero)
  /-- Cualquier otro organizador: sus premios no están sujetos al gravamen especial. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIRPF DA33.1.a] [LIRPF DA33.1.b] ¿Organiza el juego una de las entidades cuyos premios están
sujetos al gravamen especial? -/
def Organizador.sujeto : Organizador → Bool
  | .selae => true
  | .comunidadAutonoma => true
  | .cruzRoja => true
  | .once => true
  | .extranjero requisitos => requisitos.cumple
  | .otro => false

example : Organizador.sujeto .selae = true := by decide
example : Organizador.sujeto .comunidadAutonoma = true := by decide
example : Organizador.sujeto .cruzRoja = true := by decide
example : Organizador.sujeto .once = true := by decide
example : Organizador.sujeto .otro = false := by decide
example : Organizador.sujeto (.extranjero {}) = true := by decide

/-- [LIRPF DA33.1.b] Un organizador extranjero sin ánimo de lucro y de carácter asistencial, pero
establecido fuera de la Unión Europea y del Espacio Económico Europeo, no está sujeto. -/
example : Organizador.sujeto (.extranjero { enUEoEEE := false }) = false := by decide

/-- [LIRPF DA33.1.b] Tampoco lo está una entidad del Espacio Económico Europeo con ánimo de lucro. -/
example : Organizador.sujeto (.extranjero { publicoOSinAnimoDeLucro := false }) = false := by decide

/-- [LIRPF DA33.9] Los juegos celebrados con anterioridad al 1 de enero de 2013 quedan fuera del
gravamen especial. -/
def fechaLimiteDA33 : Fecha := ⟨2013, 1, 1⟩

/-- [LIRPF DA33.3] Modalidad del premio: en metálico o en especie. -/
inductive Modalidad where
  /-- [LIRPF DA33.3] Premio en metálico. -/
  | metalico
  /-- [LIRPF DA33.3] Premio en especie, valorado por su valor de mercado. -/
  | especie
  deriving Repr, DecidableEq

/-- [LIRPF DA33.2] Cuota de participación del contribuyente en un premio de titularidad compartida:
`cuota` de un total `total`. -/
structure Cuota where
  /-- Cuota que corresponde al contribuyente. -/
  cuota : Centimos
  /-- Suma de las cuotas de todos los cotitulares. -/
  total : Centimos
  deriving Repr, DecidableEq

/-- Prorrateo de una cuantía en proporción a una cuota de participación: `importe × cuota / total`. La
división de `Nat` trunca y, si `total` es 0, el resultado es 0. -/
def prorratear (importe : Centimos) (c : Cuota) : Centimos :=
  importe * c.cuota / c.total

/-- Un décimo, fracción, cupón o apuesta premiados, con los datos que la DA 33.ª necesita. El gravamen
se exige de forma independiente por cada uno ([LIRPF DA33.1]), de modo que esta estructura representa
uno solo. -/
structure Premio where
  /-- [LIRPF DA33.1] Entidad u organismo que organiza el juego. -/
  organizador : Organizador := .selae
  /-- [LIRPF DA33.3] Premio en metálico o en especie. -/
  modalidad : Modalidad := .metalico
  /-- [LIRPF DA33.2] Importe íntegro del premio o, si es en especie, su valor de mercado. -/
  importeIntegro : Centimos := 0
  /-- [LIRPF DA33.2] Cuantía del décimo, fracción o cupón de lotería, o de la apuesta efectuada. -/
  cuantiaDecimo : Centimos := 2000
  /-- [LIRPF DA33.2] Cuota de participación si el premio es de titularidad compartida. -/
  cuota : Option Cuota := none
  /-- [LIRPF DA33.7] Se practicó retención o ingreso a cuenta ([LIRPF DA33.6]). -/
  retencionPracticada : Bool := true
  /-- [LIRPF DA33.9] Fecha del juego del que procede el premio. -/
  fechaJuego : Fecha := ⟨2013, 1, 1⟩
  deriving Repr, DecidableEq

/-- [LIRPF DA33.1] [LIRPF DA33.9] El premio está sujeto al gravamen especial si lo organiza una entidad
de la disposición adicional y el juego se celebró desde el 1 de enero de 2013. -/
def Premio.sujeto : Premio → Bool := fun p =>
  p.organizador.sujeto && fechaLimiteDA33.le p.fechaJuego

/-- [LIRPF DA33.1] El premio de una entidad no incluida en el apartado 1 no soporta el gravamen
especial. -/
def Premio.sujetoAGravamen (p : Premio) : Prop := p.sujeto = true

instance (p : Premio) : Decidable p.sujetoAGravamen :=
  inferInstanceAs (Decidable (p.sujeto = true))

/-- Premio en metálico de la Sociedad Estatal Loterías y Apuestas del Estado con un décimo de 20 €. -/
def premioMetalico (importe : Centimos) : Premio where
  organizador := .selae
  modalidad := .metalico
  importeIntegro := importe
  cuantiaDecimo := euros 20

/-- Premio en especie de la Sociedad Estatal Loterías y Apuestas del Estado con un décimo de 20 €. -/
def premioEspecie (valorMercado : Centimos) : Premio where
  organizador := .selae
  modalidad := .especie
  importeIntegro := valorMercado
  cuantiaDecimo := euros 20

example : (premioMetalico (euros 50000)).sujetoAGravamen := by decide
example : (premioMetalico (euros 40000)).sujetoAGravamen := by decide

/-- [LIRPF DA33.1] Un premio de un organizador no incluido en el apartado 1 no está sujeto, aunque
supere cualquier cuantía. -/
example : ¬ ({ premioMetalico (euros 50000) with organizador := .otro }).sujetoAGravamen := by decide

/-- [LIRPF DA33.9] Un premio de juego celebrado el 31 de diciembre de 2012 no está sujeto; el del día
siguiente sí. -/
example : ¬ ({ premioMetalico (euros 50000) with fechaJuego := ⟨2012, 12, 31⟩ }).sujetoAGravamen := by
  decide
example : ({ premioMetalico (euros 50000) with fechaJuego := ⟨2013, 1, 1⟩ }).sujetoAGravamen := by
  decide

/-- [LIRPF DA33.1] Un premio de un organismo asimilado de la Unión Europea o del Espacio Económico
Europeo con objetivos idénticos está sujeto; el de una entidad extranjera que no ejerce actividades de
carácter social o asistencial, no. -/
example : ({ premioMetalico (euros 50000) with organizador := .extranjero {} }).sujetoAGravamen := by
  decide
example :
    ¬ ({ premioMetalico (euros 50000) with
        organizador := .extranjero { socialOAsistencial := false } }).sujetoAGravamen := by
  decide

/-! ## Disposición adicional trigésima tercera, apartado 2: cuantía exenta y prorrateo -/

/-- [LIRPF DA33.2] Cuantía máxima exenta del gravamen especial: 40.000 euros. -/
def cuantiaExentaMaxima : Centimos := euros 40000

/-- [LIRPF DA33.2] Cuantía mínima del décimo, fracción, cupón o apuesta para que la exención no se
reduzca: 0,50 euros (50 céntimos). -/
def cuantiaMinimaDecimo : Centimos := 50

/-- [LIRPF DA33.2] Cuantía exenta del premio: 40.000 euros si la cuantía del décimo, fracción, cupón o
apuesta es de al menos 0,50 euros; si es inferior, la cuantía máxima exenta se reduce de forma
proporcional.
Interpretación: la proporción se aplica sobre la cuantía del décimo respecto de 0,50 euros, que es el
único término de comparación que el precepto da, y no sobre el importe del premio.
Caso: décimo de 0,25 euros y premio de 100.000 euros: la cuantía exenta es 20.000 euros; con un décimo
de 0,50 euros, 40.000 euros.
Fuente: LIRPF DA 33.2, párrafo segundo (texto consolidado,
https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def cuantiaExenta (cuantiaDecimo : Centimos) : Centimos :=
  if cuantiaMinimaDecimo ≤ cuantiaDecimo then cuantiaExentaMaxima
  else cuantiaExentaMaxima * cuantiaDecimo / cuantiaMinimaDecimo

example : cuantiaExenta (euros 20) = euros 40000 := by decide
example : cuantiaExenta 50 = euros 40000 := by decide
example : cuantiaExenta 25 = euros 20000 := by decide
example : cuantiaExenta 10 = euros 8000 := by decide

/-- [LIRPF DA33.2] La cuantía exenta nunca supera los 40.000 euros, tampoco cuando el décimo cuesta
menos de 0,50 euros. -/
theorem cuantiaExenta_no_excede_la_maxima (c : Centimos) :
    cuantiaExenta c ≤ cuantiaExentaMaxima := by
  unfold cuantiaExenta cuantiaExentaMaxima cuantiaMinimaDecimo euros
  split
  · exact Nat.le_refl _
  · rename_i h
    refine Nat.div_le_of_le_mul ?_
    rw [Nat.mul_comm 50]
    exact Nat.mul_le_mul_left (40000 * 100) (Nat.le_of_lt (Nat.lt_of_not_le h))

/-- [LIRPF DA33.2] La cuantía exenta crece con la cuantía del décimo, fracción, cupón o apuesta. -/
theorem cuantiaExenta_monotona (a b : Centimos) (h : a ≤ b) :
    cuantiaExenta a ≤ cuantiaExenta b := by
  by_cases hb : cuantiaMinimaDecimo ≤ b
  · rw [show cuantiaExenta b = cuantiaExentaMaxima from ite_eq_left hb]
    exact cuantiaExenta_no_excede_la_maxima a
  · have ha : ¬ cuantiaMinimaDecimo ≤ a := fun h' => hb (Nat.le_trans h' h)
    rw [show cuantiaExenta a = cuantiaExentaMaxima * a / cuantiaMinimaDecimo from ite_eq_right ha,
      show cuantiaExenta b = cuantiaExentaMaxima * b / cuantiaMinimaDecimo from ite_eq_right hb]
    exact Nat.div_le_div_right (Nat.mul_le_mul_left cuantiaExentaMaxima h)

example : cuantiaExenta 25 < cuantiaExenta 50 := by decide

/-- [LIRPF DA33.2] Con una cuantía inferior a 0,50 euros la exención es exactamente proporcional: no
hay exención íntegra. -/
theorem cuantiaExenta_es_proporcional (c : Centimos) (h : c < cuantiaMinimaDecimo) :
    cuantiaExenta c = cuantiaExentaMaxima * c / cuantiaMinimaDecimo := by
  unfold cuantiaExenta
  rw [ite_eq_right (Nat.not_le_of_gt h)]

/-- El prorrateo de una cuantía en proporción a una cuota de participación no excede de la cuantía
prorrateada. -/
theorem prorratear_no_excede (importe : Centimos) (c : Cuota) (h : c.cuota ≤ c.total) :
    prorratear importe c ≤ importe := by
  unfold prorratear
  refine Nat.div_le_of_le_mul ?_
  rw [Nat.mul_comm c.total importe]
  exact Nat.mul_le_mul_left importe h

/-- El reparto proporcional no crea importe: la suma de dos prorrateos sobre la misma base no excede la
base cuando las cuotas no superan el total. -/
theorem div_add_div_le (a b t : Centimos) : a / t + b / t ≤ (a + b) / t := by
  cases Nat.eq_zero_or_pos t with
  | inl h => rw [h]; simp
  | inr h =>
    rw [Nat.le_div_iff_mul_le h, Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a t) (Nat.div_mul_le_self b t)

/-- El prorrateo no duplica la exención: dos cotitulares cuyas cuotas suman el total nunca suman entre
los dos más cuantía exenta que la del titular único. -/
theorem prorrateo_suma_no_excede (importe total c1 c2 : Centimos) (h : c1 + c2 ≤ total) :
    prorratear importe ⟨c1, total⟩ + prorratear importe ⟨c2, total⟩ ≤ importe := by
  unfold prorratear
  refine Nat.le_trans (div_add_div_le (importe * c1) (importe * c2) total) ?_
  rw [← Nat.mul_add]
  refine Nat.div_le_of_le_mul ?_
  rw [Nat.mul_comm total importe]
  exact Nat.mul_le_mul_left importe h

/-- [LIRPF DA33.2] Cuantía exenta que corresponde al contribuyente: la del premio, prorrateada entre los
cotitulares en función de la cuota que les corresponda cuando la titularidad es compartida.
Interpretación: esta función prorratea la cuantía exenta después de la reducción proporcional del
párrafo segundo (orden de los párrafos); el importe del premio atribuible a cada cotitular se
prorratea por separado en `importeDelContribuyente`.
Caso: premio de 100.000 euros en un décimo de titularidad compartida al 50 %: el cotitular tiene 20.000
euros de cuantía exenta; sin compartir, tendría 40.000.
Fuente: LIRPF DA 33.2, párrafo tercero. -/
def cuantiaExentaDelContribuyente (p : Premio) : Centimos :=
  match p.cuota with
  | none => cuantiaExenta p.cuantiaDecimo
  | some c => prorratear (cuantiaExenta p.cuantiaDecimo) c

/-- [LIRPF DA33.2] [LIRPF DA33.3] Importe del premio que corresponde al contribuyente: el íntegro si la
titularidad es suya y la parte proporcional a su cuota si es compartida, porque el cotitular solo
percibe su cuota.
Caso: premio de 100.000 euros compartido al 50 %: al contribuyente le corresponden 50.000 euros.
Fuente: LIRPF DA 33.2, párrafo tercero, y DA 33.3, párrafo segundo («la base imponible se prorrateará
entre los cotitulares en función de la cuota que les corresponda»). -/
def importeDelContribuyente (p : Premio) : Centimos :=
  match p.cuota with
  | none => p.importeIntegro
  | some c => prorratear p.importeIntegro c

/-- Premio de 100.000 euros de la Sociedad Estatal Loterías y Apuestas del Estado compartido al 50 %
entre dos cotitulares. -/
def premioCompartido : Premio :=
  { premioMetalico (euros 100000) with cuota := some ⟨1, 2⟩ }

example : cuantiaExentaDelContribuyente (premioMetalico (euros 100000)) = euros 40000 := by decide
example : cuantiaExentaDelContribuyente premioCompartido = euros 20000 := by decide
example : importeDelContribuyente premioCompartido = euros 50000 := by decide
example : importeDelContribuyente (premioMetalico (euros 100000)) = euros 100000 := by decide

/-- [LIRPF DA33.2] El prorrateo no aumenta la exención: la cuantía exenta del cotitular nunca excede la
del titular único del mismo premio. -/
theorem cuantiaExentaDelContribuyente_no_excede (p : Premio) (c : Cuota)
    (h : c.cuota ≤ c.total) :
    cuantiaExentaDelContribuyente { p with cuota := some c } ≤ cuantiaExenta p.cuantiaDecimo := by
  unfold cuantiaExentaDelContribuyente
  exact prorratear_no_excede _ c h

/-- [LIRPF DA33.2] Con un décimo de al menos 0,50 euros, el prorrateo reparte los 40.000 euros de
exención en proporción a la cuota. -/
theorem el_prorrateo_reparte_la_exencion (c : Cuota) :
    cuantiaExentaDelContribuyente { premioMetalico 0 with cuota := some c } =
      prorratear cuantiaExentaMaxima c := by
  have h : cuantiaExenta (euros 20) = cuantiaExentaMaxima := by decide
  simp only [cuantiaExentaDelContribuyente, premioMetalico]
  rw [h]

/-- [LIRPF DA33.2] El reparto entre dos cotitulares cuyas cuotas no superan el total no multiplica la
exención: la suma de las cuantías exentas prorrateadas no pasa de los 40.000 euros. -/
theorem reparto_no_multiplica_la_exencion (u1 u2 total : Centimos) (h : u1 + u2 ≤ total) :
    prorratear cuantiaExentaMaxima ⟨u1, total⟩ +
        prorratear cuantiaExentaMaxima ⟨u2, total⟩ ≤ cuantiaExentaMaxima :=
  prorrateo_suma_no_excede cuantiaExentaMaxima total u1 u2 h

/-! ## Disposición adicional trigésima tercera, apartado 3: base imponible -/

/-- [LIRPF DA33.3] Base imponible de un premio en especie: la cuantía que, minorada en el ingreso a
cuenta del 20 por ciento, arroja el exceso del valor de mercado sobre la cuantía exenta, es decir,
`exceso × 5/4`, calculado como `exceso + exceso / 4` para no salir de los naturales.
Interpretación: el precepto ordena incrementar la base en el ingreso a cuenta que ella misma genera
(DA 33.6), de modo que la base no es el exceso sino el exceso dividido por 0,8.
Caso: premio en especie de 100.000 euros con cuantía exenta de 40.000: la base es 75.000 euros, porque
75.000 − 15.000 de ingreso a cuenta = 60.000 de exceso.
Fuente: LIRPF DA 33.3, párrafo primero, y DA 33.6, párrafo segundo. -/
def baseImponibleEspecie (exceso : Centimos) : Centimos :=
  exceso + exceso / 4

/-- Aritmética del incremento de la base en especie: cinco veces un importe es el importe más su
cuádruple. -/
theorem cinco_veces_es_el_mas_su_cuadruple (n : Nat) : n * 5 = n + n * 4 := by omega

/-- La quinta parte de un importe incrementado en su cuarta parte es esa cuarta parte. -/
theorem quinta_parte_de_la_suma_con_su_cuarta_parte (n : Nat) : (n + n / 4) / 5 = n / 4 := by omega

/-- [LIRPF DA33.3] La base imponible en especie es el exceso multiplicado por cinco cuartos. -/
theorem baseImponibleEspecie_eq (exceso : Centimos) :
    baseImponibleEspecie exceso = exceso * 5 / 4 := by
  have h4 : exceso * 5 = exceso + exceso * 4 := cinco_veces_es_el_mas_su_cuadruple exceso
  rw [baseImponibleEspecie, h4, Nat.add_mul_div_right exceso exceso (z := 4) (by decide)]
  exact Nat.add_comm exceso (exceso / 4)

/-- La quinta parte de la base en especie es la cuarta parte del exceso: es el ingreso a cuenta que la
base incorpora. -/
theorem quinta_parte_de_la_base_especie (exceso : Centimos) :
    (exceso + exceso / 4) / 5 = exceso / 4 :=
  quinta_parte_de_la_suma_con_su_cuarta_parte exceso

/-- [LIRPF DA33.3] La base imponible del premio en especie, minorada en el ingreso a cuenta del 20 por
ciento, devuelve exactamente el exceso del valor de mercado sobre la cuantía exenta: la definición del
precepto es consistente con el tipo de la DA 33.6. -/
theorem baseImponibleEspecie_menos_ingreso (exceso : Centimos) :
    baseImponibleEspecie exceso - aplicarPB (baseImponibleEspecie exceso) tipoGravamen = exceso := by
  rw [aplicarPB_veinte, baseImponibleEspecie, quinta_parte_de_la_base_especie]
  exact Nat.add_sub_cancel exceso (exceso / 4)

/-- [LIRPF DA33.3] Exceso del importe del premio que corresponde al contribuyente sobre la cuantía
exenta que le corresponde. -/
def excesoSobreExenta (p : Premio) : Centimos :=
  importeDelContribuyente p - cuantiaExentaDelContribuyente p

/-- [LIRPF DA33.3] Base imponible del gravamen especial: el importe del premio que exceda de la cuantía
exenta o, si el premio es en especie, la cuantía del párrafo segundo.
Caso: premio de 100.000 euros con un décimo de 20 euros: base 60.000 euros; el mismo premio con un
décimo de 0,25 euros: base 80.000 euros.
Fuente: LIRPF DA 33.3, párrafos primero y tercero. -/
def baseImponible (p : Premio) : Centimos :=
  match p.modalidad with
  | .metalico => excesoSobreExenta p
  | .especie => baseImponibleEspecie (excesoSobreExenta p)

example : baseImponible (premioMetalico (euros 100000)) = euros 60000 := by decide
example : baseImponible (premioMetalico (euros 40000)) = 0 := by decide
example : baseImponible (premioMetalico (euros 30000)) = 0 := by decide
example : baseImponible premioCompartido = euros 30000 := by decide
example : baseImponible (premioEspecie (euros 100000)) = euros 75000 := by decide
example : baseImponible { premioMetalico (euros 100000) with cuantiaDecimo := 25 } = euros 80000 := by
  decide

/-- [LIRPF DA33.2] Un premio de importe igual a la cuantía exenta no tiene base imponible. -/
theorem premio_igual_a_la_exenta_no_tributa (p : Premio)
    (h : importeDelContribuyente p = cuantiaExentaDelContribuyente p) :
    baseImponible p = 0 := by
  unfold baseImponible excesoSobreExenta
  rw [h]
  cases p.modalidad with
  | metalico => simp
  | especie => simp [baseImponibleEspecie]

/-- [LIRPF DA33.2] [LIRPF DA33.3] Si el importe del premio no supera la cuantía exenta, la base
imponible es 0: el premio está exento. -/
theorem premio_no_superior_a_la_exenta_no_tributa (p : Premio)
    (h : importeDelContribuyente p ≤ cuantiaExentaDelContribuyente p) : baseImponible p = 0 := by
  unfold baseImponible excesoSobreExenta
  rw [Nat.sub_eq_zero_of_le h]
  cases p.modalidad with
  | metalico => rfl
  | especie => simp [baseImponibleEspecie]

/-- [LIRPF DA33.3] En los premios en metálico la base imponible no excede del importe del premio: el
gravamen no alcanza a la parte exenta. -/
theorem baseImponible_no_excede_el_premio (p : Premio) (h : p.modalidad = .metalico) :
    baseImponible p ≤ importeDelContribuyente p := by
  unfold baseImponible excesoSobreExenta
  rw [h]
  exact Nat.sub_le _ _

/-- [LIRPF DA33.3] En los premios en especie la base imponible es mayor que el exceso del valor de
mercado sobre la cuantía exenta, porque incluye el ingreso a cuenta. -/
theorem baseImponible_especie_incluye_el_ingreso (p : Premio) (h : p.modalidad = .especie) :
    excesoSobreExenta p ≤ baseImponible p := by
  unfold baseImponible
  rw [h]
  exact Nat.le_add_right _ _

/-! ## Disposición adicional trigésima tercera, apartados 4 y 6: cuota íntegra y retención -/

/-- [LIRPF DA33.4] Cuota íntegra del gravamen especial: el 20 por ciento de la base imponible. -/
def cuotaIntegra (p : Premio) : Centimos :=
  aplicarPB (baseImponible p) tipoGravamen

/-- [LIRPF DA33.6] Retención o ingreso a cuenta: el 20 por ciento de la base imponible del gravamen
especial, que es la base de la retención. -/
def retencion (p : Premio) : Centimos :=
  aplicarPB (baseImponible p) tipoRetencion

/-- [LIRPF DA33.6] [LIRPF DA33.7] Retención efectivamente practicada: si el pagador no la practicó no
hay ingreso a cuenta que minorar. -/
def retencionEfectiva (p : Premio) : Centimos :=
  if p.retencionPracticada then retencion p else 0

/-- [LIRPF DA33.4] Cuota del gravamen especial: la cuota íntegra minorada en el importe de las
retenciones o ingresos a cuenta del apartado 6. -/
def cuotaDiferencial (p : Premio) : Centimos :=
  cuotaIntegra p - retencionEfectiva p

/-- [LIRPF DA33.1] Cuota que se exige por el gravamen especial: la diferencial si el premio está sujeto
y 0 si lo organiza una entidad no incluida en el apartado 1, que no soporta el gravamen. -/
def cuotaExigible (p : Premio) : Centimos :=
  if p.sujeto then cuotaDiferencial p else 0

example : cuotaIntegra (premioMetalico (euros 100000)) = euros 12000 := by decide
example : cuotaIntegra (premioMetalico (euros 40000)) = 0 := by decide
example : cuotaIntegra premioCompartido = euros 6000 := by decide
example : retencion (premioMetalico (euros 100000)) = euros 12000 := by decide
example : cuotaDiferencial (premioMetalico (euros 100000)) = 0 := by decide
example : cuotaDiferencial { premioMetalico (euros 100000) with retencionPracticada := false } =
    euros 12000 := by decide

/-- [LIRPF DA33.4] La cuota íntegra es la quinta parte de la base imponible. -/
theorem cuotaIntegra_es_el_veinte (p : Premio) : cuotaIntegra p = baseImponible p / 5 := by
  unfold cuotaIntegra
  exact aplicarPB_veinte _

/-- [LIRPF DA33.6] La retención es la quinta parte de la base imponible, igual que la cuota íntegra. -/
theorem retencion_es_el_veinte (p : Premio) : retencion p = baseImponible p / 5 := by
  unfold retencion
  rw [el_tipo_de_retencion_es_el_del_gravamen]
  exact aplicarPB_veinte _

/-- [LIRPF DA33.4] [LIRPF DA33.6] La retención coincide con la cuota íntegra: se calculan con el mismo
20 por ciento sobre la misma base. -/
theorem retencion_igual_a_cuota_integra (p : Premio) : retencion p = cuotaIntegra p := by
  rw [retencion_es_el_veinte, cuotaIntegra_es_el_veinte]

/-- [LIRPF DA33.4] [LIRPF DA33.6] Practicada la retención del 20 por ciento sobre la misma base, no queda
cuota que ingresar: la cuota íntegra y la retención coinciden. -/
theorem cuota_diferencial_nula_con_retencion (p : Premio) (h : p.retencionPracticada = true) :
    cuotaDiferencial p = 0 := by
  unfold cuotaDiferencial retencionEfectiva
  rw [h, retencion_igual_a_cuota_integra]
  simp

/-- [LIRPF DA33.4] [LIRPF DA33.7] Sin retención practicada no hay nada que minorar y la cuota del
gravamen es la íntegra: el contribuyente la ingresa con la autoliquidación. -/
theorem cuota_diferencial_sin_retencion (p : Premio) (h : p.retencionPracticada = false) :
    cuotaDiferencial p = cuotaIntegra p := by
  unfold cuotaDiferencial retencionEfectiva
  rw [h]
  simp

/-! ## Disposición adicional trigésima tercera, apartado 5: devengo -/

/-- [LIRPF DA33.5] Datos del abono del premio. -/
structure Abono where
  /-- El premio se ha satisfecho o abonado. -/
  abonado : Bool := false
  /-- Fecha del abono. -/
  fecha : Fecha := ⟨2013, 1, 1⟩
  deriving Repr, DecidableEq

/-- [LIRPF DA33.5] El gravamen especial se devenga en el momento en que se satisface o abona el premio:
antes del abono no hay devengo. -/
def Abono.devengo (a : Abono) : Option Fecha :=
  if a.abonado then some a.fecha else none

example : (Abono.mk true ⟨2025, 6, 30⟩).devengo = some ⟨2025, 6, 30⟩ := by decide
example : (Abono.mk false ⟨2025, 6, 30⟩).devengo = none := by decide

/-- [LIRPF DA33.5] Sin abono no hay devengo, sea cual sea la fecha. -/
theorem sin_abono_no_hay_devengo (f : Fecha) : (Abono.mk false f).devengo = none := rfl

/-- [LIRPF DA33.5] Con abono, el devengo se produce en la fecha del abono. -/
theorem devengo_en_la_fecha_del_abono (f : Fecha) : (Abono.mk true f).devengo = some f := rfl

/-! ## Disposición adicional trigésima tercera, apartado 7: obligación de autoliquidar -/

/-- [LIRPF DA33.7] Obligación de presentar autoliquidación por el gravamen especial: existe cuando el
premio está sujeto, no queda liberado por razón de cuantía frente al importe exento y no se practicó
retención o ingreso a cuenta.
Fricción: el apartado libera de autoliquidar los premios de cuantía «inferior» al importe exento,
mientras que el apartado 2 exime los de importe «igual o inferior»; el criterio
`Criterios.exentoIgualObligaAutoliquidar` parametriza ambos extremos (`true` = literal, obliga por
cuota cero; `false` = no obliga).
Caso: premio de 40.000 euros sin retención: con `c.exentoIgualObligaAutoliquidar = true` la obligación
existe; con `false`, no.
Fuente: LIRPF DA 33.7, párrafo segundo (texto consolidado,
https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def DebeAutoliquidar (p : Premio) (c : Criterios := {}) : Prop :=
  p.sujetoAGravamen ∧
    (if c.exentoIgualObligaAutoliquidar
     then ¬ importeDelContribuyente p < cuantiaExentaDelContribuyente p
     else cuantiaExentaDelContribuyente p < importeDelContribuyente p) ∧
    p.retencionPracticada = false

instance (p : Premio) (c : Criterios) : Decidable (DebeAutoliquidar p c) := by
  unfold DebeAutoliquidar; infer_instance

example : DebeAutoliquidar { premioMetalico (euros 50000) with retencionPracticada := false } := by
  decide
example : ¬ DebeAutoliquidar { premioMetalico (euros 50000) with retencionPracticada := true } := by
  decide
example : ¬ DebeAutoliquidar { premioMetalico (euros 30000) with retencionPracticada := false } := by
  decide
example : DebeAutoliquidar { premioMetalico (euros 40000) with retencionPracticada := false } := by
  decide
example :
    ¬ DebeAutoliquidar { premioMetalico (euros 40000) with retencionPracticada := false }
        { exentoIgualObligaAutoliquidar := false } := by
  decide
example :
    ¬ DebeAutoliquidar
      { premioMetalico (euros 50000) with
        organizador := .otro
        retencionPracticada := false } := by
  decide

/-- [LIRPF DA33.7] Un premio no sujeto no obliga a autoliquidar por este gravamen, aunque supere la
cuantía exenta y no se haya practicado retención. -/
theorem premio_no_sujeto_no_se_autoliquida (p : Premio) (h : ¬ p.sujetoAGravamen) :
    ¬ DebeAutoliquidar p := by
  intro hd
  exact h hd.1

/-- [LIRPF DA33.7] Practicada la retención no hay obligación de autoliquidar. -/
theorem con_retencion_no_se_autoliquida (p : Premio) (h : p.retencionPracticada = true) :
    ¬ DebeAutoliquidar p := by
  intro hd
  exact absurd (hd.2.2.symm.trans h) (by decide)

/-- [LIRPF DA33.2] [LIRPF DA33.7] Un premio de cuantía inferior a la exenta no obliga a autoliquidar: la
exención lo deja fuera del gravamen. -/
theorem premio_inferior_a_la_exenta_no_se_autoliquida (p : Premio)
    (h : importeDelContribuyente p < cuantiaExentaDelContribuyente p) :
    ¬ DebeAutoliquidar p := by
  intro hd
  exact hd.2.1 h

/-! ## Disposición adicional trigésima tercera, apartado 8: no integración en el IRPF -/

/-- Bases y cuota líquida del IRPF sobre las que se calcula el gravamen especial. -/
structure SituacionIRPF where
  /-- Base imponible general del art. 48. -/
  baseImponibleGeneral : Centimos := 0
  /-- Base imponible del ahorro del art. 49. -/
  baseImponibleAhorro : Centimos := 0
  /-- Cuota líquida total del impuesto. -/
  cuotaLiquidaTotal : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF DA33.8] Los premios de la disposición adicional no se integran en la base imponible del
Impuesto y las retenciones o ingresos a cuenta practicados no minoran la cuota líquida total ni se
tienen en cuenta a efectos del art. 103: el gravamen especial se exige de forma independiente y no toca
ninguna de las dos bases ni la cuota líquida.
Caso: un contribuyente con 30.000 euros de base general que gana 100.000 euros en lotería mantiene esa
base general y su cuota líquida; solo paga 12.000 euros de gravamen especial.
Fuente: LIRPF DA 33.8 (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764). -/
def SituacionIRPF.trasGravamenEspecial (s : SituacionIRPF) (_ : Premio) : SituacionIRPF := s

/-- [LIRPF DA33.8] El premio no se integra en la base imponible general. -/
theorem premio_fuera_de_la_base_general (s : SituacionIRPF) (p : Premio) :
    (s.trasGravamenEspecial p).baseImponibleGeneral = s.baseImponibleGeneral := rfl

/-- [LIRPF DA33.8] El premio no se integra en la base imponible del ahorro. -/
theorem premio_fuera_de_la_base_del_ahorro (s : SituacionIRPF) (p : Premio) :
    (s.trasGravamenEspecial p).baseImponibleAhorro = s.baseImponibleAhorro := rfl

/-- [LIRPF DA33.8] Las retenciones del gravamen especial no minoran la cuota líquida total del
Impuesto. -/
theorem retencion_del_gravamen_no_minora_la_cuota_liquida (s : SituacionIRPF) (p : Premio) :
    (s.trasGravamenEspecial p).cuotaLiquidaTotal = s.cuotaLiquidaTotal := rfl

/-- [LIRPF DA33.8] El gravamen especial se exige de forma independiente: la situación del IRPF es la
misma con premio que sin él, sea cual sea el importe. -/
theorem el_gravamen_es_independiente (s : SituacionIRPF) (p : Premio) :
    s.trasGravamenEspecial p = s := rfl

/-! ## Comprobaciones de conjunto -/

/-- Un premio de 100.000 euros con décimo de 20 euros tributa por 60.000 de base y 12.000 de cuota, y la
retención del 20 por ciento cubre la cuota íntegra. -/
example :
    baseImponible (premioMetalico (euros 100000)) = euros 60000 ∧
      cuotaIntegra (premioMetalico (euros 100000)) = euros 12000 ∧
        retencion (premioMetalico (euros 100000)) = euros 12000 := by decide

/-- Un décimo de 0,25 euros rebaja la exención a la mitad y eleva la base del mismo premio de 60.000 a
80.000 euros. -/
example :
    cuantiaExentaDelContribuyente { premioMetalico (euros 100000) with cuantiaDecimo := 25 } =
        euros 20000 ∧
      baseImponible { premioMetalico (euros 100000) with cuantiaDecimo := 25 } = euros 80000 := by
  decide

/-- El premio compartido al 50 % tributa por la mitad que el del titular único del mismo importe: el
reparto no cambia el gravamen total. -/
example : cuotaIntegra premioCompartido * 2 = cuotaIntegra (premioMetalico (euros 100000)) := by
  decide

/-- El umbral de la cuantía exenta se comporta como dice el texto: un premio de exactamente 40.000
euros no tiene base, y uno de 40.000,01 euros tampoco genera cuota porque el 20 por ciento de un
céntimo es 0. -/
example :
    baseImponible (premioMetalico (euros 40000)) = 0 ∧
      baseImponible (premioMetalico (euros 40000 + 1)) = 1 ∧
        cuotaIntegra (premioMetalico (euros 40000 + 1)) = 0 := by decide

/-- Con 40.000,05 euros de premio el gravamen ya produce cuota: un céntimo. -/
example : cuotaIntegra (premioMetalico (euros 40000 + 5)) = 1 := by decide

/-- Un premio en especie de 100.000 euros tiene 75.000 de base, y esa base menos el ingreso a cuenta del
20 por ciento devuelve el exceso de 60.000 sobre la cuantía exenta. -/
example :
    baseImponible (premioEspecie (euros 100000)) = euros 75000 ∧
      baseImponible (premioEspecie (euros 100000)) - retencion (premioEspecie (euros 100000)) =
        excesoSobreExenta (premioEspecie (euros 100000)) := by decide

/-- El premio de una entidad extranjera asimilada del Espacio Económico Europeo se grava igual que el de
la Sociedad Estatal, y el de un organizador no incluido en el apartado 1 no se grava en absoluto. -/
example :
    cuotaExigible { premioMetalico (euros 100000) with organizador := .extranjero {} } =
        cuotaExigible (premioMetalico (euros 100000)) ∧
      cuotaExigible { premioMetalico (euros 100000) with organizador := .otro } = 0 := by decide

/-- La valoración del art. 41 y la del art. 40.1 coinciden en el valor normal de mercado: una operación
vinculada de 100.000 euros cuyo valor de mercado es 150.000 se valora igual que una renta estimada con
esa misma contraprestación entre independientes. -/
example :
    valoracionOperacion true (euros 100000) (euros 150000) =
      valorNormalDeMercado (euros 150000) := by decide

/-! ## Propuestas para el núcleo -/

/-! `prorratear`, `div_add_div_le` y `aplicarPB_veinte` no son específicos de esta disposición adicional:
el prorrateo entre cotitulares aparece en los arts. 61.1.ª, 81 bis.1, 84.6 y 85.3 LIRPF, y el 20
por ciento se repite en la DA 33.ª y en el art. 101. Si otro módulo de `LeyEspanola/IRPF/` los necesita,
deberían subir a `LeyEspanola/IRPF/Tipos.lean`, que es el vocabulario común del impuesto, en lugar de
duplicarse aquí. -/

end LeyEspanola.IRPF.ValoracionYLoterias
