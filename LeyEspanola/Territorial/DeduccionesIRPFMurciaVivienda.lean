import LeyEspanola.IRPF.Tipos
import LeyEspanola.IRPF.Deducciones

/-!
# Murcia: deducción autonómica por inversión en vivienda habitual y su régimen transitorio

Decreto Legislativo 1/2010, de 5 de noviembre, por el que se aprueba el Texto Refundido de las
disposiciones legales vigentes en la Región de Murcia en materia de tributos cedidos
(`BOE-A-2011-10542`), **art. 1.Uno** y **disposición transitoria primera**. Se formaliza el texto
consolidado del BOE consultado en la API de legislación consolidada —bloques `a1` (art. 1) y
`dtunica-2` (disposición transitoria primera)—, en la versión con fecha de vigencia 25 de julio de
2025 (`BOE-A-2025-16147`), que es la que rige el ejercicio 2025.

El art. 1.Uno viene de la redacción del art. 55.1 a 10 de la Ley 4/2023, de 28 de diciembre
(`BOE-A-2024-2045`), con efectos desde el 1 de enero de 2024, y la reforma de 2025 no lo tocó: sus
apartados son idénticos en las dos versiones consolidadas. La Ley 3/2025, de 23 de julio
(`BOE-A-2025-16147`) renumera la antigua disposición transitoria única como disposición transitoria
primera (art. 55.18) sin cambiarle una palabra: el texto de sus apartados 1 a 4 es idéntico al de la
versión anterior y la última modificación de su redacción es la del apartado 2 por el art. 1.6 de la
Ley 14/2013, de 26 de diciembre (`BOE-A-2014-752`).

Citas que se abrevian:

* [Murcia 1.Uno] Decreto Legislativo 1/2010 (`BOE-A-2011-10542`), art. 1, apartado Uno, «Deducción
  por inversión en vivienda habitual»; [Murcia 1.Uno.N] es su apartado N.
* [Murcia DT1] Decreto Legislativo 1/2010, disposición transitoria primera, «Deducciones autonómicas
  en el Impuesto sobre la Renta de las Personas Físicas»; [Murcia DT1.N] es su apartado N.
* [LIRPF DA18] Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas
  (`BOE-A-2006-20764`), disposición adicional decimoctava.
* [LIRPF DT18.2] LIRPF, disposición transitoria decimoctava, apartado 2, que remite a los arts. 67.1,
  68.1, 70.1, 77.1 y 78 en su redacción vigente a 31 de diciembre de 2012, donde está la base máxima
  de 9.040 € de la deducción estatal por inversión en vivienda habitual.
* [Ley22/2009 46.1.c)] Ley 22/2009, de 18 de diciembre, de financiación de las comunidades autónomas
  de régimen común y Ciudades con Estatuto de Autonomía (`BOE-A-2009-20375`), art. 46.1.c), que
  atribuye a la Comunidad la competencia sobre esta deducción y sobre sus límites.

Advertencia sobre [LIRPF DA18]: el encargo asocia esa cita al límite estatal de la deducción por
inversión en vivienda habitual, y por eso se conserva aquí, pero en el texto consolidado la
disposición adicional decimoctava de la LIRPF regula las **aportaciones a patrimonios protegidos** y no
fija límite alguno para la vivienda. El límite estatal al que remite [Murcia 1.Uno.6] es el del art.
68.1 de la LIRPF en la redacción vigente a 31 de diciembre de 2012 —9.040 € anuales—, al que lleva
[LIRPF DT18.2]. El módulo toma esa cifra de `LeyEspanola.IRPF.Deducciones`
(`ParametrosVivienda2012.baseMaxima`), ya formalizada en el repositorio, y no la reescribe.

Formalizado:

* los **cuatro filtros** de [Murcia 1.Uno.1] —residencia habitual en la Región, edad igual o inferior a
  40 años en el momento del devengo, base imponible inferior a 40.000 € y base imponible del ahorro no
  superior a 1.800 €— en `DatosDelContribuyente.cumpleElApartadoUno`, y el 5 % sobre la base de
  deducción en `importeDelPorcentaje`;
* la **base de la deducción** de [Murcia 1.Uno.2] en `CantidadesSatisfechas.base`: adquisición o
  rehabilitación, gastos originarios a cargo del contribuyente y, con financiación ajena, la
  amortización, los intereses y demás gastos derivados;
* la **base máxima** de [Murcia 1.Uno.6] en `baseMaximaDeLaDeduccion`: el límite estatal minorado en lo
  que sea base de la deducción estatal, sin resultado negativo, y la base sobre la que se aplica el
  porcentaje en `Inversion.baseAplicable`;
* el **tope de 300 € anuales** del párrafo final de [Murcia 1.Uno.6] en `topeAnualDeLaDeduccion`,
  aplicado por `importeDelPorcentaje`;
* la **vivienda nueva** de [Murcia 1.Uno.3] en `ObraNueva.esViviendaNueva`: primera transmisión con
  posterioridad a la declaración de obra nueva y sin que hayan transcurrido tres años desde ella;
* la **vivienda habitual** de [Murcia 1.Uno.4] en `ViviendaHabitual.esViviendaHabitual`: residencia
  continuada de tres años, con las excepciones que el precepto enumera en `CausaDeCambioDeVivienda`, y
  la fórmula de [Murcia 1.Uno.3] para la vivienda adquirida —la que constituye o va a constituir la
  habitual del contribuyente— en `destinadaAConstituirLaViviendaHabitual`;
* la **rehabilitación** de [Murcia 1.Uno.5] en `ObrasDeRehabilitacion.esRehabilitacion`: actuación
  protegida de la letra a) o requisitos de la normativa del IRPF de la letra b), como requisitos
  alternativos;
* la **comprobación de la situación patrimonial** de [Murcia 1.Uno.8] en
  `Patrimonio.cumpleLaComprobacion`;
* la **incompatibilidad** con la deducción por nueva vivienda habitual o ampliación de familias
  numerosas de [Murcia 1.Uno.9] en `Inversion.aplicaLaDeduccionDelQuince`;
* el **régimen transitorio** de [Murcia DT1.1]: el 2 % de las cantidades satisfechas por quien
  consolidó las deducciones de 1998 a 2000 y el 3 % cuando la base imponible general menos el mínimo
  personal y familiar es inferior a 24.200 € con base imponible del ahorro no superior a 1.800 €, con
  el requisito de vivienda nueva para la adquisición, el de que la vivienda constituya o vaya a
  constituir la habitual del contribuyente y el resto de requisitos de la Ley 9/1999 como condición de
  entrada;
* la **habilitación** de [Murcia DT1.2] en `aplicaElApartadoUnoPorLaDisposicionTransitoria`: quien se
  aplicó en ejercicios anteriores la deducción por inversión en vivienda habitual para jóvenes puede
  aplicar la del art. 1.Uno si cumple sus requisitos en el ejercicio.

Simplificaciones:

* Las cifras y los umbrales se transcriben de la redacción vigente para 2025 y el modelo comprueba la
  aritmética y los umbrales, no la vigencia temporal de cada cifra. La versión anterior del art. 1.Uno
  daba 3 % y 5 % a los menores de 35 años, con un umbral de 26.620 € para el 5 %.
  Caso: un contribuyente de 36 años con 30.000 € de base imponible general deduce hoy el 5 % de su base
  con el tope de 300 €, y con la redacción anterior no deducía nada por esta vía.
  Fuente: [Murcia 1.Uno] en la versión consolidada con fecha de vigencia 1 de febrero de 2011
  (`BOE-A-2011-10542`) frente a la vigente desde el 1 de enero de 2024 (`BOE-A-2024-2045`).
* `CantidadesSatisfechas` recibe los importes del ejercicio ya sumados y ya calificados; el modelo no
  comprueba los requisitos documentales ni subjetivos de la inversión (título de la adquisición,
  escritura de obra nueva y su fecha, calificación de la actuación protegida, préstamo suscrito).
  Caso: quien declara 6.000 € satisfechos sin poder acreditar la primera transmisión posterior a la
  declaración de obra nueva obtiene 300 € con el modelo si deja
  `primeraTransmisionTrasLaDeclaracion := true`, y la norma no le da nada porque [Murcia 1.Uno.3] lo
  hace «requisito indispensable».
  Fuente: [Murcia 1.Uno.3] y [Murcia 1.Uno.8].
* La comprobación patrimonial recibe el incremento comprobado del patrimonio y las inversiones
  realizadas ya calculados, y sin computar los intereses y demás gastos de financiación, como pide
  [Murcia 1.Uno.8].
  Caso: quien satisface 6.000 € de los que 1.500 € son intereses declara 4.500 € de inversiones a
  efectos de la comprobación; con 6.000 € la prueba del apartado 8 sale distinta cuando el incremento
  patrimonial está entre las dos cifras.
  Fuente: [Murcia 1.Uno.8] y art. 70.1 de la LIRPF en la redacción vigente a 31 de diciembre de 2012
  ([LIRPF DT18.2]), que excluye del cómputo «los intereses y demás gastos de financiación».

Interpretaciones:

* [Murcia 1.Uno.1] dice «cuya base imponible sea inferior a 40.000 euros» sin precisar cuál, y este
  módulo toma la **base imponible general**, que es la lectura del resto de la norma: cuando el
  precepto quiere la suma lo dice —«la cantidad resultante de la suma de la base imponible general y de
  la base imponible del ahorro», en los arts. 1.Cinco.5 y 1.Diecinueve.3 y en el requisito del
  art. 1.Trece.4)— y la propia [Murcia DT1.1] habla de «base imponible general menos el mínimo personal
  y familiar». La bifurcación queda abierta en `Criterios.baseImponibleDeLosCuarentaMil`.
  Caso: con 39.000 € de base imponible general y 1.790 € de base del ahorro, la lectura adoptada deduce
  —39.000 € es inferior a 40.000 €— y la lectura de la suma no, porque 40.790 € no es inferior a
  40.000 €.
  Fuente: [Murcia 1.Uno.1], [Murcia 1.Trece.4] y [Murcia DT1.1], que usan la base general sola, frente a
  [Murcia 1.Cinco.5.a)] y [Murcia 1.Diecinueve.3.a)], que dicen «la cantidad resultante de la suma de la
  base imponible general y de la base imponible del ahorro».
* El tope de 300 € del párrafo final de [Murcia 1.Uno.6] se aplica a la deducción del apartado Uno y no
  al régimen transitorio de [Murcia DT1]. El precepto dice «la deducción prevista en el apartado 2 del
  artículo 1, Uno»: esa remisión interna es un resto de la numeración anterior a 2024 —cuando el
  apartado 1 estaba derogado y el apartado 2 era la deducción por jóvenes, hoy en el apartado 1— y no
  alcanza a una deducción que la disposición transitoria regula por su cuenta. La bifurcación queda
  abierta en `Criterios.elTopeDeTrescientosAlcanzaAlTransitorio`.
  Caso: con 20.000 € satisfechos por quien consolidó las deducciones de 1998 a 2000, el régimen
  transitorio deduce 400 € al 2 % y 300 € si se le aplica el tope del apartado Uno.
  Fuente: [Murcia 1.Uno.6] en las versiones consolidadas con fecha de vigencia 11 de julio de 2013
  (`BOE-A-2013-8989`, donde el apartado 1 figura derogado y el 2 es la deducción por jóvenes) y 25 de
  julio de 2025 (`BOE-A-2025-16147`, donde el apartado 2 define la base).
* El requisito de vivienda nueva de [Murcia 1.Uno.3] se exige solo a la **adquisición**: el precepto lo
  impone a «las cantidades satisfechas en el ejercicio por la adquisición de la vivienda», y
  [Murcia DT1.1] lo confirma al decir «siempre que, en el primer caso, se trate de viviendas de nueva
  construcción». La rehabilitación se rige por [Murcia 1.Uno.5].
  Caso: 6.000 € de obras de rehabilitación de un edificio de 1965 calificadas como actuación protegida
  dan 300 € con el modelo; si el requisito de vivienda nueva se exigiera también a la rehabilitación,
  darían 0 €.
  Fuente: [Murcia 1.Uno.3] y [Murcia DT1.1].
* «Siempre que no hayan transcurrido tres años desde ésta» ([Murcia 1.Uno.3]) se lee como que a los
  tres años cumplidos la vivienda ya no es nueva: el plazo se agota en el tercer aniversario.
  Caso: una primera transmisión dos años y once meses después de la declaración de obra nueva entra en
  la deducción y una tres años y un día después no.
  Fuente: [Murcia 1.Uno.3], que ata el concepto al plazo y no a una fecha cierta.
* [Murcia 1.Uno.4] define la vivienda habitual por la residencia «por un plazo continuado de tres años»,
  que solo se conoce al final del plazo, mientras que [Murcia 1.Uno.3] describe la vivienda adquirida
  como la que «constituya o vaya a constituir» la habitual. El modelo admite las dos: los años ya
  transcurridos, en `aniosDeResidenciaContinuada`, y la fórmula prospectiva del apartado 3, en
  `destinadaAConstituirLaViviendaHabitual`, que hay que invocar para deducir en el ejercicio de la compra.
  Caso: quien compra su primera vivienda en 2025 y se empadrona en ella no lleva tres años residiendo;
  con la fórmula del apartado 3 deduce los 300 € de 2025 y solo con el cómputo del apartado 4 no
  deduciría nada hasta 2028.
  Fuente: [Murcia 1.Uno.3] («las cantidades satisfechas en el ejercicio por la adquisición de la vivienda
  que constituya o vaya a constituir la vivienda habitual») y [Murcia 1.Uno.4].

Duda:

* [Murcia 1.Uno.8] exige que el patrimonio «al finalizar el período de la imposición» exceda del valor
  «que arrojase su comprobación al final del mismo»: leído al pie de la letra el precepto compara el
  patrimonio consigo mismo y la comparación nunca puede dar un exceso. El modelo sigue la única lectura
  que hace operativo el requisito, la del precepto estatal al que remite el precepto murciano: el valor
  al **comienzo** del período.
  Caso: un contribuyente con 100.000 € de patrimonio al empezar y al acabar el ejercicio no cumple la
  comprobación con la lectura estatal si invirtió 6.000 €; con la lectura literal la cumpliría siempre
  y la deducción se reconocería sin prueba patrimonial alguna.
  Fuente: art. 70.1 de la LIRPF en la redacción vigente a 31 de diciembre de 2012 ([LIRPF DT18.2]):
  «exceda del valor que arrojase su comprobación al comienzo del mismo».

No formalizado:

- [Murcia 1.Uno.7] no formalizado: remite las limitaciones por viviendas habituales anteriores, por la
  reinversión de la ganancia patrimonial exenta y las especialidades de la tributación conjunta a la
  normativa estatal del IRPF, que este módulo no vuelve a modelar; el módulo que liquide la declaración
  las aplica sobre las cantidades que recibe.
- [Murcia DT1.3] no formalizado: enumera las leyes de cada ejercicio de 2001 a 2011 de las que procede
  el régimen transitorio, sin fijar ninguna regla de cálculo; los requisitos que importan se formalizan
  en [Murcia DT1.1] y la habilitación en [Murcia DT1.2].
- [Murcia DT1.4] no formalizado: remite el tramo autonómico de la deducción por inversión en vivienda
  habitual de quien invirtió antes de 2013 a la normativa estatal del régimen transitorio, que
  `LeyEspanola.IRPF.Deducciones` ya formaliza, y deja el porcentaje autonómico a lo que la Comunidad
  hubiera aprobado al amparo de [Ley22/2009 46.1.c)]; el texto no fija ese porcentaje y no se inventa.
- Los requisitos que [Murcia DT1.1] remite al art. 1.uno de la Ley 9/1999, de 27 de diciembre, no
  formalizados: son los de una ley autonómica anterior que el texto consolidado no reproduce. Se
  reciben como condición de entrada en `DatosDelTransitorio.cumpleElRestoDeRequisitosDe1999`.

## Dependencia del vocabulario compartido

`LeyEspanola.Territorial.DeduccionesAutonomicasVocabulario` recoge el vocabulario común de las
deducciones autonómicas y `LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA`, del que depende, las cotas
de `minCentimos`. Comprobado el 10 de diciembre de 2026, los dos compilan y sus `.olean` existen, de modo
que un import no impediría compilar este fichero; la versión anterior de esta nota decía lo contrario
porque entonces fallaba `Variante.importe_repartido_noSuperaElTope` en `DeduccionesIRPFRestoCCAA`.

Aun así, este módulo no los importa, y no es por comodidad: `DeduccionPorcentual` describe una deducción
con base máxima **fija** y topes fijos, mientras que [Murcia 1.Uno.6] hace que la base máxima sea el
límite estatal minorado en las cantidades que ya son base de la deducción estatal, que dependen de cada
declaración, y [Murcia DT1] no fija base máxima ni tope propio, de modo que tampoco encaja en ese
registro. Sustituir las estructuras de este módulo por `DeduccionPorcentual` cambiaría lo que dicen.
Caso: con 12.000 € satisfechos y 0 € de base de la deducción estatal la base máxima es de 9.040 €, y con
12.000 € satisfechos y 8.000 € ya aplicados en la deducción estatal es de 1.040 €; una base máxima fija de
9.040 € daría el mismo resultado en los dos casos y erraría el segundo.
Fuente: [Murcia 1.Uno.6].

Lo que sí se repite son cuatro lemas de una línea sobre `LeyEspanola.IRPF.minCentimos` y `aplicarPB`, que
no son vocabulario murciano; ver «Propuestas para el núcleo».
-/

namespace LeyEspanola.Territorial.DeduccionesIRPFMurciaVivienda

open LeyEspanola.IRPF
open LeyEspanola.IRPF.Deducciones (ParametrosVivienda2012)

/-! ## Cotas de la aritmética en céntimos -/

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
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- Con `a ≤ b`, el mínimo de los dos es `a`. -/
theorem minCentimos_izq (a b : Centimos) (h : a ≤ b) : minCentimos a b = a := by
  simp [minCentimos, h]

/-- Con `b ≤ a`, el mínimo de los dos es `b`. -/
theorem minCentimos_der (a b : Centimos) (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split
  · rename_i hle
    rw [Nat.le_antisymm hle h]
  · rfl

/-- Un porcentaje que no pasa del 100 % nunca aplica a la base más de lo que la base vale. -/
theorem aplicarPB_le_base (base : Centimos) (pb : PuntosBasicos) (h : pb ≤ 10000) :
    aplicarPB base pb ≤ base := by
  have hmul : base * pb ≤ base * 10000 := Nat.mul_le_mul_left base h
  have hdiv : base * pb / 10000 ≤ base * 10000 / 10000 := Nat.div_le_div_right hmul
  have hb : base * 10000 / 10000 = base := by simp
  unfold aplicarPB
  exact Nat.le_trans hdiv (Nat.le_of_eq hb)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [Murcia 1.Uno.1] La «base imponible» que el apartado 1 compara con 40.000 €: `true` = la base
  imponible general (lectura adoptada por defecto), `false` = la suma de la base imponible general y la
  del ahorro.
  Interpretación: el precepto no dice cuál es y el resto de la norma nombra la suma cuando la quiere.
  Caso: con 39.000 € de base general y 1.790 € de ahorro, la lectura adoptada deduce y la de la suma no,
  porque 40.790 € no es inferior a 40.000 €.
  Fuente: [Murcia 1.Uno.1], [Murcia 1.Trece.4] y [Murcia DT1.1], que usan la base general sola, frente a
  [Murcia 1.Cinco.5.a)] y [Murcia 1.Diecinueve.3.a)], que dicen «la cantidad resultante de la suma de la
  base imponible general y de la base imponible del ahorro». -/
  baseImponibleDeLosCuarentaMil : Bool := true
  /-- [Murcia 1.Uno.6] Alcance del tope de 300 € anuales: `false` = se aplica solo a la deducción del
  apartado Uno (lectura adoptada por defecto), `true` = alcanza también al régimen transitorio de
  [Murcia DT1].
  Interpretación: el párrafo final habla del «apartado 2 del artículo 1, Uno», remisión interna que
  procede de la numeración anterior a 2024, y [Murcia DT1] regula su deducción por su cuenta.
  Caso: 20.000 € satisfechos por quien consolidó las deducciones de 1998 a 2000 dan 400 € con la lectura
  adoptada y 300 € con la contraria.
  Fuente: [Murcia 1.Uno.6] en la versión consolidada con fecha de vigencia 11 de julio de 2013
  (`BOE-A-2013-8989`, apartado 1 derogado y apartado 2 con la deducción por jóvenes) frente a la vigente
  desde el 1 de enero de 2024 (`BOE-A-2024-2045`, apartado 2 con la base de deducción). -/
  elTopeDeTrescientosAlcanzaAlTransitorio : Bool := false
  deriving Repr, DecidableEq

/-! ## Cifras del art. 1.Uno -/

/-- [Murcia 1.Uno.6] [LIRPF DA18] [LIRPF DT18.2] Límite estatal de la deducción por inversión en
vivienda habitual: los 9.040 € anuales del art. 68.1 de la LIRPF en la redacción vigente a 31 de
diciembre de 2012, al que remite [LIRPF DT18.2]. Se toma de
`LeyEspanola.IRPF.Deducciones.ParametrosVivienda2012.baseMaxima` en lugar de reescribir la cifra.
Advertencia: [LIRPF DA18] regula las aportaciones a patrimonios protegidos y no fija este límite; se cita
porque el encargo la asocia a él, y esta es la cifra que el límite tiene en el texto consolidado.
Interpretación: el «importe anual establecido como límite para la deducción de vivienda habitual
contemplada en la normativa estatal» es la base máxima de la deducción estatal, que desde 2013 solo
subsiste en el régimen transitorio de la LIRPF.
Caso: con 12.000 € satisfechos, la base máxima de la deducción murciana con este límite es de 9.040 € y
el tope de 300 € deja la deducción en 300 €; con 4.000 € satisfechos la base es el gasto entero.
Fuente: [Murcia 1.Uno.6], [LIRPF DT18.2] y `LeyEspanola/IRPF/Deducciones.lean`, estructura
`ParametrosVivienda2012`. -/
def limiteEstatalDeLaInversionEnVivienda : Centimos :=
  ({ } : ParametrosVivienda2012).baseMaxima

/-- [Murcia 1.Uno.6] Tope anual de la deducción del apartado Uno: 300 €.
Interpretación: el párrafo final del apartado 6 lo anuda a «la deducción prevista en el apartado 2 del
artículo 1, Uno», remisión interna que hoy no señala la deducción sino la definición de su base; se
aplica a la única deducción que el apartado Uno regula, que es la de su apartado 1.
Caso: con 6.000 € satisfechos el 5 % son 300 € y el tope coincide; con 10.000 € satisfechos el 5 % son
500 € y el tope deja la deducción en 300 €.
Fuente: [Murcia 1.Uno.6] y [Murcia 1.Uno.1] en la versión consolidada vigente desde el 25 de julio de
2025 (`BOE-A-2025-16147`). -/
def topeAnualDeLaDeduccion : Centimos := euros 300

/-- [Murcia 1.Uno.1] [Murcia 1.Uno.6] Cifras del art. 1.Uno que el texto fija, con sus valores vigentes
en 2025 por defecto: el 5 por 100, los 40 años, los 40.000 € de base imponible, los 1.800 € de base del
ahorro y los 300 € de tope, con el límite estatal de la deducción estatal. -/
structure ParametrosViviendaHabitual where
  /-- [Murcia 1.Uno.1] Porcentaje de deducción: el 5 por 100 de la base de deducción. -/
  porcentajePB : PuntosBasicos := 500
  /-- [Murcia 1.Uno.1] Edad máxima del contribuyente en el momento del devengo: 40 años. -/
  edadMaxima : Nat := 40
  /-- [Murcia 1.Uno.1] Límite de la base imponible que el contribuyente no puede alcanzar: 40.000 €. -/
  limiteBaseImponible : Centimos := euros 40000
  /-- [Murcia 1.Uno.1] Límite de la base imponible del ahorro, que no puede superarse: 1.800 €. -/
  limiteBaseImponibleAhorro : Centimos := euros 1800
  /-- [Murcia 1.Uno.6] Tope anual de la deducción: 300 €. -/
  topeAnual : Centimos := topeAnualDeLaDeduccion
  /-- [Murcia 1.Uno.6] Límite estatal de la base de la deducción estatal: 9.040 €. -/
  limiteEstatal : Centimos := limiteEstatalDeLaInversionEnVivienda
  deriving Repr, DecidableEq

/-- El límite estatal por defecto es la base máxima de la deducción estatal: 9.040 €. -/
theorem limiteEstatalDeLaInversionEnVivienda_valor :
    limiteEstatalDeLaInversionEnVivienda = euros 9040 := rfl

/-- El tope anual por defecto es de 300 €. -/
theorem topeAnualDeLaDeduccion_valor : topeAnualDeLaDeduccion = euros 300 := rfl

/-! ## Los cuatro filtros del apartado 1 -/

/-- [Murcia 1.Uno.1] Datos del contribuyente que el apartado 1 comprueba en el momento del devengo. -/
structure DatosDelContribuyente where
  /-- Edad del contribuyente en el momento del devengo, en años cumplidos. -/
  edad : Nat := 0
  /-- Residencia habitual en la Región de Murcia. Por defecto se supone el residente. -/
  residenciaHabitualEnLaRegion : Bool := true
  /-- Base imponible general del período. -/
  baseImponibleGeneral : Centimos := 0
  /-- Base imponible del ahorro del período. -/
  baseImponibleAhorro : Centimos := 0
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.1] Magnitud que el apartado 1 compara con los 40.000 €: la base imponible general o,
en la lectura alternativa de `Criterios`, la suma de la general y la del ahorro. -/
def DatosDelContribuyente.baseImponibleParaElLimite (c : Criterios := {})
    (d : DatosDelContribuyente) : Centimos :=
  if c.baseImponibleDeLosCuarentaMil then d.baseImponibleGeneral
  else d.baseImponibleGeneral + d.baseImponibleAhorro

/-- [Murcia 1.Uno.1] Los cuatro filtros del apartado 1: residencia habitual en la Región, edad igual o
inferior a 40 años en el momento del devengo, base imponible inferior a 40.000 € y base imponible del
ahorro no superior a 1.800 €. -/
def DatosDelContribuyente.cumpleElApartadoUno (c : Criterios := {})
    (p : ParametrosViviendaHabitual := {}) (d : DatosDelContribuyente) : Bool :=
  d.residenciaHabitualEnLaRegion
    && decide (d.edad ≤ p.edadMaxima)
    && decide (d.baseImponibleParaElLimite c < p.limiteBaseImponible)
    && decide (d.baseImponibleAhorro ≤ p.limiteBaseImponibleAhorro)

/-- [Murcia 1.Uno.1] Predicado de los cuatro filtros, con la misma lectura que
`DatosDelContribuyente.cumpleElApartadoUno`. -/
def DatosDelContribuyente.CumpleElApartadoUno (c : Criterios := {})
    (p : ParametrosViviendaHabitual := {}) (d : DatosDelContribuyente) : Prop :=
  d.cumpleElApartadoUno c p = true

/-- La comprobación de los cuatro filtros es decidible: son una conjunción de comparaciones. -/
instance DatosDelContribuyente.instDecidableCumpleElApartadoUno (c : Criterios)
    (p : ParametrosViviendaHabitual) (d : DatosDelContribuyente) :
    Decidable (d.CumpleElApartadoUno c p) :=
  inferInstanceAs (Decidable (d.cumpleElApartadoUno c p = true))

/-- Quien no reside en la Región no cumple el apartado 1, sea cual sea su edad y su base imponible: la
residencia es el primero de los cuatro filtros. -/
theorem DatosDelContribuyente.noCumple_sinResidencia (c : Criterios) (p : ParametrosViviendaHabitual)
    (d : DatosDelContribuyente) (h : d.residenciaHabitualEnLaRegion = false) :
    d.cumpleElApartadoUno c p = false := by
  simp [DatosDelContribuyente.cumpleElApartadoUno, h]

/-- Una base imponible del ahorro por encima de 1.800 € deja fuera al contribuyente aunque su base
general sea pequeña y su edad esté dentro del límite. -/
theorem DatosDelContribuyente.noCumple_ahorroAlto (c : Criterios) (p : ParametrosViviendaHabitual)
    (d : DatosDelContribuyente) (h : p.limiteBaseImponibleAhorro < d.baseImponibleAhorro) :
    d.cumpleElApartadoUno c p = false := by
  have hd : decide (d.baseImponibleAhorro ≤ p.limiteBaseImponibleAhorro) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  simp [DatosDelContribuyente.cumpleElApartadoUno, hd]

example : ({ edad := 40 } : DatosDelContribuyente).cumpleElApartadoUno {} {} = true := by decide
example : ({ edad := 41 } : DatosDelContribuyente).cumpleElApartadoUno {} {} = false := by decide
example : ({ baseImponibleGeneral := euros 39999 } : DatosDelContribuyente).cumpleElApartadoUno {} {} =
    true := by decide
example : ({ baseImponibleGeneral := euros 40000 } : DatosDelContribuyente).cumpleElApartadoUno {} {} =
    false := by decide
example : ({ baseImponibleAhorro := euros 1800 } : DatosDelContribuyente).cumpleElApartadoUno {} {} =
    true := by decide
example : ({ baseImponibleAhorro := euros 1800 + 1 } : DatosDelContribuyente).cumpleElApartadoUno {} {} =
    false := by decide
example : ({ residenciaHabitualEnLaRegion := false } : DatosDelContribuyente).cumpleElApartadoUno {} {} =
    false := by decide
example : ({ edad := 30 } : DatosDelContribuyente).CumpleElApartadoUno {} {} := by decide

/-- Con la lectura alternativa del criterio, la base imponible que cuenta es la suma de la general y la
del ahorro: los 40.000 € los agota antes. -/
theorem baseImponibleParaElLimite_lecturaDeLaSuma (d : DatosDelContribuyente) :
    d.baseImponibleParaElLimite { baseImponibleDeLosCuarentaMil := false } =
      d.baseImponibleGeneral + d.baseImponibleAhorro := by
  simp [DatosDelContribuyente.baseImponibleParaElLimite]

/-! ## Vivienda nueva (apartado 3) -/

/-- [Murcia 1.Uno.3] Datos de la declaración de obra nueva de la vivienda adquirida y de la primera
transmisión posterior. -/
structure ObraNueva where
  /-- ¿La adquisición es la primera transmisión de la vivienda con posterioridad a la declaración de obra
  nueva? Por defecto se supone que sí. -/
  primeraTransmisionTrasLaDeclaracion : Bool := true
  /-- Años transcurridos desde la declaración de obra nueva hasta la adquisición. -/
  aniosTranscurridosDesdeLaDeclaracion : Nat := 0
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.3] ¿Es vivienda nueva? Lo es la adquirida en la primera transmisión posterior a la
declaración de obra nueva siempre que no hayan transcurrido tres años desde ésta. -/
def ObraNueva.esViviendaNueva (o : ObraNueva) : Bool :=
  o.primeraTransmisionTrasLaDeclaracion && decide (o.aniosTranscurridosDesdeLaDeclaracion < 3)

/-- [Murcia 1.Uno.3] Predicado de vivienda nueva, con la misma lectura que `ObraNueva.esViviendaNueva`. -/
def ObraNueva.EsViviendaNueva (o : ObraNueva) : Prop :=
  o.esViviendaNueva = true

/-- La comprobación de vivienda nueva es decidible. -/
instance ObraNueva.instDecidableEsViviendaNueva (o : ObraNueva) : Decidable o.EsViviendaNueva :=
  inferInstanceAs (Decidable (o.esViviendaNueva = true))

/-- Una segunda o posterior transmisión no es vivienda nueva por mucho que el plazo esté abierto. -/
theorem ObraNueva.noEsViviendaNueva_sinPrimeraTransmision (o : ObraNueva)
    (h : o.primeraTransmisionTrasLaDeclaracion = false) : o.esViviendaNueva = false := by
  simp [ObraNueva.esViviendaNueva, h]

/-- A los tres años cumplidos desde la declaración de obra nueva la vivienda ya no es nueva, aunque la
transmisión sea la primera. -/
theorem ObraNueva.noEsViviendaNueva_tresAnios (o : ObraNueva)
    (h : 3 ≤ o.aniosTranscurridosDesdeLaDeclaracion) : o.esViviendaNueva = false := by
  have h3 : decide (o.aniosTranscurridosDesdeLaDeclaracion < 3) = false :=
    decide_eq_false (Nat.not_lt.mpr h)
  simp [ObraNueva.esViviendaNueva, h3]

example : ({ aniosTranscurridosDesdeLaDeclaracion := 2 } : ObraNueva).esViviendaNueva = true := by decide
example : ({ aniosTranscurridosDesdeLaDeclaracion := 3 } : ObraNueva).esViviendaNueva = false := by decide
example : ({ primeraTransmisionTrasLaDeclaracion := false } : ObraNueva).esViviendaNueva = false :=
  by decide
example : ObraNueva.EsViviendaNueva ({ aniosTranscurridosDesdeLaDeclaracion := 1 } : ObraNueva) :=
  by decide

/-! ## Adquisición y rehabilitación (apartados 2, 3 y 5) -/

/-- [Murcia 1.Uno.2] Las dos modalidades de inversión que el apartado 2 toma como base de la deducción:
la adquisición y la rehabilitación de la vivienda. -/
inductive ModalidadDeInversion where
  /-- Adquisición de la vivienda. -/
  | adquisicion
  /-- Rehabilitación de la vivienda en los términos del apartado 5. -/
  | rehabilitacion
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.5] ¿Se trata de una rehabilitación, que es la modalidad que exige los requisitos del
apartado 5? -/
def ModalidadDeInversion.exigeRehabilitacion (m : ModalidadDeInversion) : Bool :=
  match m with
  | .adquisicion => false
  | .rehabilitacion => true

/-- [Murcia 1.Uno.3] El requisito de vivienda nueva se exige a la adquisición y no a la rehabilitación,
que se rige por el apartado 5. -/
def ModalidadDeInversion.exigeViviendaNueva (m : ModalidadDeInversion) : Bool :=
  match m with
  | .adquisicion => true
  | .rehabilitacion => false

/-- [Murcia 1.Uno.3] El requisito de vivienda nueva del apartado 3: solo lo incumple la adquisición que no
recae sobre vivienda nueva. -/
def cumpleElRequisitoDeViviendaNueva (m : ModalidadDeInversion) (o : ObraNueva) : Bool :=
  !m.exigeViviendaNueva || o.esViviendaNueva

/-- La rehabilitación no necesita acreditar que la vivienda sea nueva: el apartado 3 solo lo pide a la
adquisición. -/
theorem cumpleElRequisitoDeViviendaNueva_rehabilitacion (o : ObraNueva) :
    cumpleElRequisitoDeViviendaNueva .rehabilitacion o = true := by
  simp [cumpleElRequisitoDeViviendaNueva, ModalidadDeInversion.exigeViviendaNueva]

/-- La adquisición de una vivienda que no es nueva no cumple el requisito del apartado 3. -/
theorem cumpleElRequisitoDeViviendaNueva_adquisicion (o : ObraNueva)
    (h : o.esViviendaNueva = false) : cumpleElRequisitoDeViviendaNueva .adquisicion o = false := by
  simp [cumpleElRequisitoDeViviendaNueva, ModalidadDeInversion.exigeViviendaNueva, h]

example : cumpleElRequisitoDeViviendaNueva .adquisicion {} = true := by decide
example : cumpleElRequisitoDeViviendaNueva .rehabilitacion
    { aniosTranscurridosDesdeLaDeclaracion := 40 } = true := by decide
example : cumpleElRequisitoDeViviendaNueva .adquisicion
    { aniosTranscurridosDesdeLaDeclaracion := 40 } = false := by decide

/-- [Murcia 1.Uno.5] Requisitos alternativos de la rehabilitación: la letra a) —obras calificadas o
declaradas como actuación protegida en materia de rehabilitación de viviendas— y la letra b) —los
requisitos de la normativa reguladora del IRPF—. Basta con uno de los dos. -/
structure ObrasDeRehabilitacion where
  /-- [Murcia 1.Uno.5.a)] Obras calificadas o declaradas como actuación protegida en materia de
  rehabilitación de viviendas. -/
  calificadaComoActuacionProtegida : Bool := false
  /-- [Murcia 1.Uno.5.b)] Obras que cumplen los requisitos de la normativa reguladora del IRPF. -/
  cumpleLosRequisitosDeLaNormativaIRPF : Bool := false
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.5] ¿Son obras de rehabilitación de vivienda? Lo son las que cumplen cualquiera de los
dos requisitos de las letras a) y b). -/
def ObrasDeRehabilitacion.esRehabilitacion (o : ObrasDeRehabilitacion) : Bool :=
  o.calificadaComoActuacionProtegida || o.cumpleLosRequisitosDeLaNormativaIRPF

/-- [Murcia 1.Uno.5] Predicado de rehabilitación, con la misma lectura que
`ObrasDeRehabilitacion.esRehabilitacion`. -/
def ObrasDeRehabilitacion.EsRehabilitacion (o : ObrasDeRehabilitacion) : Prop :=
  o.esRehabilitacion = true

/-- La comprobación de la rehabilitación es decidible. -/
instance ObrasDeRehabilitacion.instDecidableEsRehabilitacion (o : ObrasDeRehabilitacion) :
    Decidable o.EsRehabilitacion :=
  inferInstanceAs (Decidable (o.esRehabilitacion = true))

/-- Basta la calificación como actuación protegida de la letra a) para que las obras sean rehabilitación,
sin necesidad de los requisitos del IRPF. -/
theorem ObrasDeRehabilitacion.esRehabilitacion_letraA (o : ObrasDeRehabilitacion)
    (h : o.calificadaComoActuacionProtegida = true) : o.esRehabilitacion = true := by
  simp [ObrasDeRehabilitacion.esRehabilitacion, h]

/-- Y basta el cumplimiento de los requisitos del IRPF de la letra b), sin calificación administrativa. -/
theorem ObrasDeRehabilitacion.esRehabilitacion_letraB (o : ObrasDeRehabilitacion)
    (h : o.cumpleLosRequisitosDeLaNormativaIRPF = true) : o.esRehabilitacion = true := by
  simp [ObrasDeRehabilitacion.esRehabilitacion, h]

/-- Unas obras que no cumplen ninguno de los dos requisitos no son rehabilitación: el apartado 5 pide
«cualquiera» de ellos, pero uno al menos. -/
theorem ObrasDeRehabilitacion.noEsRehabilitacion (o : ObrasDeRehabilitacion)
    (ha : o.calificadaComoActuacionProtegida = false)
    (hb : o.cumpleLosRequisitosDeLaNormativaIRPF = false) : o.esRehabilitacion = false := by
  simp [ObrasDeRehabilitacion.esRehabilitacion, ha, hb]

example : ({ calificadaComoActuacionProtegida := true } : ObrasDeRehabilitacion).esRehabilitacion =
    true := by decide
example : ({ cumpleLosRequisitosDeLaNormativaIRPF := true } :
    ObrasDeRehabilitacion).esRehabilitacion = true := by decide
example : ({} : ObrasDeRehabilitacion).esRehabilitacion = false := by decide

/-! ## Vivienda habitual (apartado 4) -/

/-- [Murcia 1.Uno.4] Causas que, sin haber transcurrido los tres años de residencia continuada, hacen que
la vivienda haya tenido la consideración de habitual. -/
inductive CausaDeCambioDeVivienda where
  /-- Fallecimiento del contribuyente. -/
  | fallecimientoDelContribuyente
  /-- Separación matrimonial. -/
  | separacionMatrimonial
  /-- Traslado laboral. -/
  | trasladoLaboral
  /-- Obtención del primer empleo. -/
  | primerEmpleo
  /-- Obtención de un empleo más ventajoso. -/
  | empleoMasVentajoso
  /-- Otras circunstancias análogas que necesariamente exijan el cambio de vivienda. -/
  | otraAnaloga
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.3] [Murcia 1.Uno.4] Datos de la residencia en la vivienda: el plazo continuado, el
destino de la vivienda y, en su caso, la circunstancia que obligó a cambiarla. -/
structure ViviendaHabitual where
  /-- Años de residencia continuada en la vivienda. Por defecto, los tres que exige el precepto. -/
  aniosDeResidenciaContinuada : Nat := 3
  /-- [Murcia 1.Uno.3] La vivienda constituye o va a constituir la vivienda habitual del contribuyente,
  que es la fórmula del apartado 3 para la vivienda adquirida. Permite deducir en el ejercicio de la
  compra, cuando el plazo de tres años del apartado 4 todavía no ha transcurrido. Por defecto no se
  invoca y la vivienda habitual se decide por los tres años o por la causa del apartado 4. -/
  destinadaAConstituirLaViviendaHabitual : Bool := false
  /-- [Murcia 1.Uno.4] Circunstancia que, antes de los tres años, exige el cambio de vivienda. -/
  causa : Option CausaDeCambioDeVivienda := none
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.4] ¿Es vivienda habitual? Lo es la residida por un plazo continuado de tres años o, sin
llegar a él, la que se deja por fallecimiento del contribuyente o por circunstancias que necesariamente
exijan el cambio de vivienda; y, por la fórmula con la que [Murcia 1.Uno.3] describe la vivienda
adquirida, la que constituye o va a constituir la habitual del contribuyente. -/
def ViviendaHabitual.esViviendaHabitual (v : ViviendaHabitual) : Bool :=
  decide (3 ≤ v.aniosDeResidenciaContinuada) || v.causa.isSome
    || v.destinadaAConstituirLaViviendaHabitual

/-- [Murcia 1.Uno.4] Predicado de vivienda habitual, con la misma lectura que
`ViviendaHabitual.esViviendaHabitual`. -/
def ViviendaHabitual.EsViviendaHabitual (v : ViviendaHabitual) : Prop :=
  v.esViviendaHabitual = true

/-- La comprobación de la vivienda habitual es decidible. -/
instance ViviendaHabitual.instDecidableEsViviendaHabitual (v : ViviendaHabitual) :
    Decidable v.EsViviendaHabitual :=
  inferInstanceAs (Decidable (v.esViviendaHabitual = true))

/-- Tres años de residencia continuada bastan para que la vivienda sea habitual, sin necesidad de invocar
ninguna de las excepciones del precepto. -/
theorem ViviendaHabitual.esViviendaHabitual_tresAnios (v : ViviendaHabitual)
    (h : 3 ≤ v.aniosDeResidenciaContinuada) : v.esViviendaHabitual = true := by
  have h3 : decide (3 ≤ v.aniosDeResidenciaContinuada) = true := decide_eq_true h
  simp [ViviendaHabitual.esViviendaHabitual, h3]

/-- Una separación matrimonial antes de los tres años también hace habitual la vivienda. -/
theorem ViviendaHabitual.esViviendaHabitual_separacion (v : ViviendaHabitual)
    (h : v.causa = some .separacionMatrimonial) : v.esViviendaHabitual = true := by
  have hs : v.causa.isSome = true := by simp [h]
  simp [ViviendaHabitual.esViviendaHabitual, hs]

/-- La vivienda que constituye o va a constituir la vivienda habitual del contribuyente ya da derecho a
la deducción en el ejercicio de la compra, sin esperar a que transcurran los tres años del apartado 4. -/
theorem ViviendaHabitual.esViviendaHabitual_porConstituir (v : ViviendaHabitual)
    (h : v.destinadaAConstituirLaViviendaHabitual = true) : v.esViviendaHabitual = true := by
  simp [ViviendaHabitual.esViviendaHabitual, h]

/-- Sin los tres años, sin ninguna de las causas del precepto y sin que la vivienda esté destinada a
constituir la habitual, la vivienda no es habitual. -/
theorem ViviendaHabitual.noEsViviendaHabitual (v : ViviendaHabitual)
    (h : v.aniosDeResidenciaContinuada < 3) (hc : v.causa = none)
    (hd : v.destinadaAConstituirLaViviendaHabitual = false) : v.esViviendaHabitual = false := by
  have h3 : decide (3 ≤ v.aniosDeResidenciaContinuada) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  simp [ViviendaHabitual.esViviendaHabitual, h3, hc, hd]

example : ({ aniosDeResidenciaContinuada := 3 } : ViviendaHabitual).esViviendaHabitual = true := by decide
example : ({ aniosDeResidenciaContinuada := 2 } : ViviendaHabitual).esViviendaHabitual = false :=
  by decide
example : ({ aniosDeResidenciaContinuada := 2, causa := some .trasladoLaboral } :
    ViviendaHabitual).esViviendaHabitual = true := by decide
example : ({ aniosDeResidenciaContinuada := 0, destinadaAConstituirLaViviendaHabitual := true } :
    ViviendaHabitual).esViviendaHabitual = true := by decide
example : ({ aniosDeResidenciaContinuada := 0 } : ViviendaHabitual).esViviendaHabitual = false :=
  by decide
example : ViviendaHabitual.EsViviendaHabitual ({} : ViviendaHabitual) := by decide

/-! ## Comprobación de la situación patrimonial (apartado 8) -/

/-- [Murcia 1.Uno.8] Comprobación patrimonial: el incremento del patrimonio en el período tiene que
alcanzar al menos la cuantía de las inversiones realizadas, sin computar los intereses ni los demás
gastos de financiación.
Duda: el precepto dice que el patrimonio al final del período exceda del valor de su comprobación «al
final del mismo», comparación que consigo misma nunca da exceso; se modela la lectura del art. 70.1 de
la LIRPF —«al comienzo del mismo»—, que es el precepto estatal al que remite.
Caso: con 100.000 € de patrimonio al empezar y al acabar el ejercicio y 6.000 € invertidos, la
comprobación no se supera y la deducción no procede; con la lectura literal se superaría siempre.
Fuente: art. 70.1 de la LIRPF en la redacción vigente a 31 de diciembre de 2012 ([LIRPF DT18.2]). -/
structure Patrimonio where
  /-- Incremento del patrimonio comprobado entre el comienzo y el final del período. -/
  incrementoComprobadoDelPatrimonio : Centimos := 0
  /-- Inversiones realizadas en el período, sin computar los intereses ni los demás gastos de
  financiación. -/
  inversionesRealizadas : Centimos := 0
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.8] ¿Se supera la comprobación patrimonial? Se supera cuando el incremento del
patrimonio alcanza al menos la cuantía de las inversiones realizadas. -/
def Patrimonio.cumpleLaComprobacion (pt : Patrimonio) : Bool :=
  decide (pt.inversionesRealizadas ≤ pt.incrementoComprobadoDelPatrimonio)

/-- [Murcia 1.Uno.8] Predicado de la comprobación patrimonial, con la misma lectura que
`Patrimonio.cumpleLaComprobacion`. -/
def Patrimonio.CumpleLaComprobacion (pt : Patrimonio) : Prop :=
  pt.cumpleLaComprobacion = true

/-- La comprobación patrimonial es decidible: compara dos importes en céntimos. -/
instance Patrimonio.instDecidableCumpleLaComprobacion (pt : Patrimonio) :
    Decidable pt.CumpleLaComprobacion :=
  inferInstanceAs (Decidable (pt.cumpleLaComprobacion = true))

/-- Si el patrimonio solo crece menos que la inversión, la comprobación del apartado 8 no se supera. -/
theorem Patrimonio.noCumpleLaComprobacion (pt : Patrimonio)
    (h : pt.incrementoComprobadoDelPatrimonio < pt.inversionesRealizadas) :
    pt.cumpleLaComprobacion = false := by
  have h2 : decide (pt.inversionesRealizadas ≤ pt.incrementoComprobadoDelPatrimonio) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  simp [Patrimonio.cumpleLaComprobacion, h2]

example : ({ incrementoComprobadoDelPatrimonio := euros 6000, inversionesRealizadas := euros 6000 } :
    Patrimonio).cumpleLaComprobacion = true := by decide
example : ({ incrementoComprobadoDelPatrimonio := euros 5000, inversionesRealizadas := euros 6000 } :
    Patrimonio).cumpleLaComprobacion = false := by decide

/-! ## Base de la deducción y base máxima (apartados 2 y 6) -/

/-- [Murcia 1.Uno.2] Cantidades satisfechas que integran la base de la deducción: la adquisición o
rehabilitación y los gastos originarios a cargo del contribuyente y, cuando hay financiación ajena, la
amortización, los intereses y los demás gastos derivados de la misma. -/
structure CantidadesSatisfechas where
  /-- Cantidades satisfechas por la adquisición o la rehabilitación de la vivienda. -/
  adquisicionORehabilitacion : Centimos := 0
  /-- Gastos originarios de la adquisición que hayan corrido a cargo del contribuyente. -/
  gastosOriginarios : Centimos := 0
  /-- Amortización del préstamo con el que se financió la vivienda. -/
  amortizacion : Centimos := 0
  /-- Intereses del préstamo. -/
  intereses : Centimos := 0
  /-- Demás gastos derivados de la financiación ajena. -/
  demasGastosDeLaFinanciacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.2] Base de la deducción antes de aplicar la base máxima: la suma de las cantidades
satisfechas en el ejercicio. -/
def CantidadesSatisfechas.base (c : CantidadesSatisfechas) : Centimos :=
  c.adquisicionORehabilitacion + c.gastosOriginarios + c.amortizacion + c.intereses
    + c.demasGastosDeLaFinanciacion

/-- [Murcia 1.Uno.6] Base máxima de la deducción: el límite estatal minorado en las cantidades que sean
base de la deducción estatal, sin que la diferencia pueda ser negativa. -/
def baseMaximaDeLaDeduccion (p : ParametrosViviendaHabitual := {})
    (baseDeLaDeduccionEstatal : Centimos) : Centimos :=
  restarSinNegativo p.limiteEstatal baseDeLaDeduccionEstatal

/-- La base máxima no supera nunca el límite estatal. -/
theorem baseMaximaDeLaDeduccion_le_limiteEstatal (p : ParametrosViviendaHabitual)
    (baseDeLaDeduccionEstatal : Centimos) :
    baseMaximaDeLaDeduccion p baseDeLaDeduccionEstatal ≤ p.limiteEstatal := by
  unfold baseMaximaDeLaDeduccion restarSinNegativo
  exact Nat.sub_le _ _

/-- Cuando las cantidades que ya son base de la deducción estatal agotan el límite estatal, la base
máxima de la deducción autonómica es cero: el precepto prohíbe el resultado negativo. -/
theorem baseMaximaDeLaDeduccion_agotada (p : ParametrosViviendaHabitual)
    (baseDeLaDeduccionEstatal : Centimos) (h : p.limiteEstatal ≤ baseDeLaDeduccionEstatal) :
    baseMaximaDeLaDeduccion p baseDeLaDeduccionEstatal = 0 := by
  unfold baseMaximaDeLaDeduccion restarSinNegativo
  exact Nat.sub_eq_zero_of_le h

/-- [Murcia 1.Uno.6] Importe de la deducción del apartado Uno: el 5 por 100 de la base, sin rebasar el
tope de 300 € anuales. -/
def importeDelPorcentaje (p : ParametrosViviendaHabitual := {}) (base : Centimos) : Centimos :=
  minCentimos (aplicarPB base p.porcentajePB) p.topeAnual

/-- El importe de la deducción nunca supera el tope anual de 300 €. -/
theorem importeDelPorcentaje_le_tope (p : ParametrosViviendaHabitual) (base : Centimos) :
    importeDelPorcentaje p base ≤ p.topeAnual := by
  unfold importeDelPorcentaje
  exact minCentimos_le_derecha _ _

example : importeDelPorcentaje {} (euros 6000) = euros 300 := by decide
example : importeDelPorcentaje {} (euros 4000) = euros 200 := by decide
example : importeDelPorcentaje {} (euros 10000) = euros 300 := by decide
example : baseMaximaDeLaDeduccion {} 0 = euros 9040 := by decide
example : baseMaximaDeLaDeduccion {} (euros 5000) = euros 4040 := by decide
example : baseMaximaDeLaDeduccion {} (euros 12000) = 0 := by decide

/-! ## La deducción del apartado Uno -/

/-- [Murcia 1.Uno] La inversión del ejercicio con todo lo que la norma le pide: la modalidad, los datos
de la vivienda, las cantidades satisfechas y las concurrencias que la apartan. Los valores por defecto
describen el supuesto típico —adquisición de vivienda nueva que es habitual, sin deducción estatal
practicada ni incompatibilidad— para que los casos comprobados solo se aparten de él en lo que importa.
-/
structure Inversion where
  /-- [Murcia 1.Uno.2] Modalidad de la inversión: adquisición o rehabilitación. -/
  modalidad : ModalidadDeInversion := .adquisicion
  /-- [Murcia 1.Uno.3] Declaración de obra nueva y primera transmisión posterior. -/
  obraNueva : ObraNueva := {}
  /-- [Murcia 1.Uno.5] Requisitos de las obras cuando la modalidad es la rehabilitación. -/
  obrasDeRehabilitacion : ObrasDeRehabilitacion := {}
  /-- [Murcia 1.Uno.4] Residencia en la vivienda. -/
  viviendaHabitual : ViviendaHabitual := {}
  /-- [Murcia 1.Uno.8] Comprobación de la situación patrimonial. -/
  patrimonio : Patrimonio := {}
  /-- [Murcia 1.Uno.2] Cantidades satisfechas en el ejercicio. -/
  cantidades : CantidadesSatisfechas := {}
  /-- [Murcia 1.Uno.6] Cantidades que ya son base de la deducción estatal por inversión en vivienda
  habitual. -/
  baseDeLaDeduccionEstatal : Centimos := 0
  /-- [Murcia 1.Uno.9] El contribuyente aplica la deducción por adquisición de nueva vivienda habitual o
  ampliación de la vivienda habitual por familias numerosas del apartado Quince. -/
  aplicaLaDeduccionDelQuince : Bool := false
  deriving Repr, DecidableEq

/-- [Murcia 1.Uno.3-5] [Murcia 1.Uno.8] [Murcia 1.Uno.9] Requisitos que la inversión tiene que cumplir
además de los cuatro filtros del contribuyente: vivienda nueva si es adquisición, rehabilitación en los
términos del apartado 5 si es rehabilitación, vivienda habitual, comprobación patrimonial superada y no
concurrir con la deducción del apartado Quince. -/
def Inversion.cumpleLosRequisitos (i : Inversion) : Bool :=
  cumpleElRequisitoDeViviendaNueva i.modalidad i.obraNueva
    && (!i.modalidad.exigeRehabilitacion || i.obrasDeRehabilitacion.esRehabilitacion)
    && i.viviendaHabitual.esViviendaHabitual
    && i.patrimonio.cumpleLaComprobacion
    && !i.aplicaLaDeduccionDelQuince

/-- [Murcia 1.Uno.6] Base sobre la que se aplica el porcentaje: las cantidades satisfechas sin rebasar la
base máxima. -/
def Inversion.baseAplicable (p : ParametrosViviendaHabitual := {}) (i : Inversion) : Centimos :=
  minCentimos i.cantidades.base (baseMaximaDeLaDeduccion p i.baseDeLaDeduccionEstatal)

/-- La base sobre la que se aplica el porcentaje no supera las cantidades satisfechas. -/
theorem Inversion.baseAplicable_le_cantidades (p : ParametrosViviendaHabitual) (i : Inversion) :
    i.baseAplicable p ≤ i.cantidades.base := by
  unfold Inversion.baseAplicable
  exact minCentimos_le_izquierda _ _

/-- [Murcia 1.Uno] ¿Concurren todos los requisitos del apartado Uno en el ejercicio? -/
def requisitosDelApartadoUno (c : Criterios := {}) (p : ParametrosViviendaHabitual := {})
    (d : DatosDelContribuyente) (i : Inversion) : Bool :=
  d.cumpleElApartadoUno c p && i.cumpleLosRequisitos

/-- [Murcia 1.Uno] Importe de la deducción por inversión en vivienda habitual: el 5 por 100 de la base de
deducción con el tope de 300 € anuales, solo si concurren los cuatro filtros del apartado 1 y los
requisitos de los apartados 3 a 5, 8 y 9. -/
def deduccionPorInversionEnViviendaHabitual (c : Criterios := {})
    (p : ParametrosViviendaHabitual := {}) (d : DatosDelContribuyente) (i : Inversion) : Centimos :=
  if requisitosDelApartadoUno c p d i then importeDelPorcentaje p (i.baseAplicable p) else 0

/-- La deducción del apartado Uno nunca supera los 300 € anuales del apartado 6. -/
theorem deduccion_le_tope (c : Criterios) (p : ParametrosViviendaHabitual)
    (d : DatosDelContribuyente) (i : Inversion) :
    deduccionPorInversionEnViviendaHabitual c p d i ≤ p.topeAnual := by
  unfold deduccionPorInversionEnViviendaHabitual
  split
  · exact importeDelPorcentaje_le_tope p _
  · exact Nat.zero_le _

/-- Sin los requisitos del apartado Uno no hay deducción, por muchas cantidades que se hayan
satisfecho. -/
theorem deduccion_sinRequisitos (c : Criterios) (p : ParametrosViviendaHabitual)
    (d : DatosDelContribuyente) (i : Inversion)
    (h : requisitosDelApartadoUno c p d i = false) :
    deduccionPorInversionEnViviendaHabitual c p d i = 0 := by
  simp [deduccionPorInversionEnViviendaHabitual, h]

/-- La deducción no supera nunca la base sobre la que se calcula: el 5 por 100 y el tope de 300 € solo
pueden recortarla. -/
theorem deduccion_le_base (c : Criterios) (p : ParametrosViviendaHabitual)
    (d : DatosDelContribuyente) (i : Inversion) (hp : p.porcentajePB ≤ 10000) :
    deduccionPorInversionEnViviendaHabitual c p d i ≤ i.baseAplicable p := by
  unfold deduccionPorInversionEnViviendaHabitual importeDelPorcentaje
  split
  · exact Nat.le_trans (minCentimos_le_izquierda _ _) (aplicarPB_le_base _ _ hp)
  · exact Nat.zero_le _

/-- Si las cantidades satisfechas agotan el límite estatal de la deducción estatal, la base máxima es cero
y la deducción autonómica también: el apartado 6 no admite base negativa. -/
theorem deduccion_sinBaseDisponible (c : Criterios) (p : ParametrosViviendaHabitual)
    (d : DatosDelContribuyente) (i : Inversion) (h : p.limiteEstatal ≤ i.baseDeLaDeduccionEstatal) :
    deduccionPorInversionEnViviendaHabitual c p d i = 0 := by
  have hb : baseMaximaDeLaDeduccion p i.baseDeLaDeduccionEstatal = 0 :=
    baseMaximaDeLaDeduccion_agotada p _ h
  have hbase : i.baseAplicable p = 0 := by
    unfold Inversion.baseAplicable
    rw [hb]
    exact minCentimos_der _ 0 (Nat.zero_le _)
  unfold deduccionPorInversionEnViviendaHabitual importeDelPorcentaje
  rw [hbase]
  simp [aplicarPB_base_cero, minCentimos]

/-- Quien aplica la deducción por familias numerosas del apartado Quince no deduce nada por esta vía: el
apartado 9 las declara incompatibles. -/
theorem deduccion_incompatibleConElQuince (c : Criterios) (p : ParametrosViviendaHabitual)
    (d : DatosDelContribuyente) (i : Inversion) (h : i.aplicaLaDeduccionDelQuince = true) :
    deduccionPorInversionEnViviendaHabitual c p d i = 0 := by
  have hreq : requisitosDelApartadoUno c p d i = false := by
    simp [requisitosDelApartadoUno, Inversion.cumpleLosRequisitos, h]
  exact deduccion_sinRequisitos c p d i hreq

example : deduccionPorInversionEnViviendaHabitual {} {} {}
    { cantidades := { adquisicionORehabilitacion := euros 6000 } } = euros 300 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} {}
    { cantidades := { adquisicionORehabilitacion := euros 4000 } } = euros 200 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} { edad := 41 }
    { cantidades := { adquisicionORehabilitacion := euros 6000 } } = 0 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} { baseImponibleGeneral := euros 40000 }
    { cantidades := { adquisicionORehabilitacion := euros 6000 } } = 0 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} { baseImponibleAhorro := euros 1800 }
    { cantidades := { adquisicionORehabilitacion := euros 6000 } } = euros 300 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {}
    { edad := 35, baseImponibleGeneral := euros 30000, baseImponibleAhorro := euros 1000 }
    { cantidades := { adquisicionORehabilitacion := euros 5000, amortizacion := euros 1000, intereses := euros 800 } } =
    euros 300 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} {}
    { modalidad := .rehabilitacion,
      obrasDeRehabilitacion := { calificadaComoActuacionProtegida := true },
      cantidades := { adquisicionORehabilitacion := euros 4000 } } = euros 200 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} {}
    { modalidad := .rehabilitacion, cantidades := { adquisicionORehabilitacion := euros 4000 } } = 0 :=
  by decide
example : deduccionPorInversionEnViviendaHabitual {} {} {}
    { cantidades := { adquisicionORehabilitacion := euros 6000 },
      baseDeLaDeduccionEstatal := euros 9040 } = 0 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} {}
    { cantidades := { adquisicionORehabilitacion := euros 6000 }, aplicaLaDeduccionDelQuince := true } =
    0 := by decide
example : deduccionPorInversionEnViviendaHabitual {} {} {}
    { cantidades := { adquisicionORehabilitacion := euros 6000 }, patrimonio := { incrementoComprobadoDelPatrimonio := euros 1000, inversionesRealizadas := euros 6000 } } =
    0 := by decide

/-! ## Régimen transitorio de la disposición transitoria primera -/

/-- [Murcia DT1.1] Cifras del régimen transitorio: el 2 por 100 general, el 3 por 100 cuando la base
imponible general menos el mínimo personal y familiar es inferior a 24.200 €, y el límite de 1.800 € de
la base imponible del ahorro. -/
structure ParametrosTransitorio where
  /-- [Murcia DT1.1] Porcentaje general: el 2 por 100. -/
  porcentajeGeneralPB : PuntosBasicos := 200
  /-- [Murcia DT1.1] Porcentaje cuando la base imponible general menos el mínimo personal y familiar es
  inferior a 24.200 € con base del ahorro no superior a 1.800 €: el 3 por 100. -/
  porcentajeReducidoPB : PuntosBasicos := 300
  /-- [Murcia DT1.1] Umbral de la base imponible general menos el mínimo personal y familiar: 24.200 €. -/
  limiteBaseImponibleGeneralMenosMinimo : Centimos := euros 24200
  /-- [Murcia DT1.1] Límite de la base imponible del ahorro: 1.800 €. -/
  limiteBaseImponibleAhorro : Centimos := euros 1800
  deriving Repr, DecidableEq

/-- [Murcia DT1.1] Datos del contribuyente que consolidó las deducciones de 1998 a 2000. -/
structure DatosDelTransitorio where
  /-- [Murcia DT1.1] Se aplicó las deducciones autonómicas por adquisición o rehabilitación de vivienda
  habitual de los ejercicios 1998, 1999 o 2000. Por defecto, no. -/
  consolidoLasDeduccionesDe1998a2000 : Bool := false
  /-- [Murcia DT1.1] La vivienda está en el territorio de la Región de Murcia. -/
  viviendaEnElTerritorioDeLaRegion : Bool := true
  /-- [Murcia DT1.1] La vivienda adquirida o rehabilitada constituye o va a constituir la vivienda
  habitual del contribuyente. Por defecto, sí. Se recibe como dato del ejercicio y no se deriva del
  concepto de [Murcia 1.Uno.4]: el precepto no remite a ese apartado y admite la vivienda «que vaya a
  constituir» la habitual, que por definición todavía no lleva tres años de residencia. -/
  constituyeOVaAConstituirLaViviendaHabitual : Bool := true
  /-- Base imponible general del ejercicio. -/
  baseImponibleGeneral : Centimos := 0
  /-- Mínimo personal y familiar del contribuyente. -/
  minimoPersonalYFamiliar : Centimos := 0
  /-- Base imponible del ahorro del ejercicio. -/
  baseImponibleAhorro : Centimos := 0
  /-- [Murcia DT1.1] Modalidad de la inversión: el requisito de vivienda nueva se exige a la
  adquisición. -/
  modalidad : ModalidadDeInversion := .adquisicion
  /-- [Murcia 1.Uno.3] Declaración de obra nueva y primera transmisión posterior. -/
  obraNueva : ObraNueva := {}
  /-- [Murcia DT1.1] Resto de requisitos del art. 1.uno de la Ley 9/1999, de 27 de diciembre, a los que
  el precepto remite. Por defecto, se cumplen. -/
  cumpleElRestoDeRequisitosDe1999 : Bool := true
  deriving Repr, DecidableEq

/-- [Murcia DT1.1] Base imponible general menos el mínimo personal y familiar, sin resultado negativo. -/
def DatosDelTransitorio.baseImponibleGeneralMenosMinimo (d : DatosDelTransitorio) : Centimos :=
  restarSinNegativo d.baseImponibleGeneral d.minimoPersonalYFamiliar

/-- [Murcia DT1.1] ¿Concurren las dos condiciones del tipo del 3 por 100? La base imponible general menos
el mínimo personal y familiar inferior a 24.200 € y la base imponible del ahorro no superior a 1.800 €. -/
def DatosDelTransitorio.tipoReducido (p : ParametrosTransitorio := {})
    (d : DatosDelTransitorio) : Bool :=
  decide (d.baseImponibleAhorro ≤ p.limiteBaseImponibleAhorro)
    && decide (d.baseImponibleGeneralMenosMinimo < p.limiteBaseImponibleGeneralMenosMinimo)

/-- [Murcia DT1.1] Porcentaje que corresponde al contribuyente: el 3 por 100 si concurren las dos
condiciones del tipo reducido y el 2 por 100 en otro caso. -/
def DatosDelTransitorio.porcentaje (p : ParametrosTransitorio := {})
    (d : DatosDelTransitorio) : PuntosBasicos :=
  if d.tipoReducido p then p.porcentajeReducidoPB else p.porcentajeGeneralPB

/-- [Murcia DT1.1] Requisitos del régimen transitorio: haber consolidado las deducciones de 1998 a 2000,
que la vivienda esté en la Región, que constituya o vaya a constituir la vivienda habitual del
contribuyente, que sea de nueva construcción si la inversión es una adquisición y el resto de requisitos
de la Ley 9/1999. -/
def DatosDelTransitorio.cumpleLosRequisitos (d : DatosDelTransitorio) : Bool :=
  d.consolidoLasDeduccionesDe1998a2000 && d.viviendaEnElTerritorioDeLaRegion
    && d.constituyeOVaAConstituirLaViviendaHabitual
    && cumpleElRequisitoDeViviendaNueva d.modalidad d.obraNueva
    && d.cumpleElRestoDeRequisitosDe1999

/-- [Murcia DT1.1] Importe del régimen transitorio: el 2 o el 3 por 100 de las cantidades satisfechas en
el ejercicio por la adquisición o rehabilitación de la vivienda habitual. Con la lectura por defecto no
se le aplica el tope de 300 € del art. 1.Uno.6, que grava la deducción del apartado Uno. -/
def deduccionDelRegimenTransitorio (c : Criterios := {}) (p : ParametrosTransitorio := {})
    (d : DatosDelTransitorio) (satisfecho : Centimos) : Centimos :=
  if d.cumpleLosRequisitos then
    if c.elTopeDeTrescientosAlcanzaAlTransitorio then
      minCentimos (aplicarPB satisfecho (d.porcentaje p)) topeAnualDeLaDeduccion
    else aplicarPB satisfecho (d.porcentaje p)
  else 0

/-- Con la base del ahorro dentro del límite y la base general menos el mínimo por debajo de 24.200 €, el
porcentaje del régimen transitorio es el 3 por 100. -/
theorem porcentajeTransitorio_reducido (p : ParametrosTransitorio) (d : DatosDelTransitorio)
    (ha : d.baseImponibleAhorro ≤ p.limiteBaseImponibleAhorro)
    (hg : d.baseImponibleGeneralMenosMinimo < p.limiteBaseImponibleGeneralMenosMinimo) :
    d.porcentaje p = p.porcentajeReducidoPB := by
  have h1 : decide (d.baseImponibleAhorro ≤ p.limiteBaseImponibleAhorro) = true := decide_eq_true ha
  have h2 : decide (d.baseImponibleGeneralMenosMinimo < p.limiteBaseImponibleGeneralMenosMinimo) = true :=
    decide_eq_true hg
  unfold DatosDelTransitorio.porcentaje DatosDelTransitorio.tipoReducido
  simp [h1, h2]

/-- Con la base imponible general menos el mínimo personal y familiar en 24.200 € o más, el porcentaje es
el 2 por 100 aunque la base del ahorro no llegue a 1.800 €: el precepto pide las dos condiciones. -/
theorem porcentajeTransitorio_general (p : ParametrosTransitorio) (d : DatosDelTransitorio)
    (hg : p.limiteBaseImponibleGeneralMenosMinimo ≤ d.baseImponibleGeneralMenosMinimo) :
    d.porcentaje p = p.porcentajeGeneralPB := by
  have h2 : decide (d.baseImponibleGeneralMenosMinimo < p.limiteBaseImponibleGeneralMenosMinimo) = false :=
    decide_eq_false (Nat.not_lt.mpr hg)
  unfold DatosDelTransitorio.porcentaje DatosDelTransitorio.tipoReducido
  simp [h2]

/-- Una base imponible del ahorro por encima de 1.800 € deja el porcentaje en el 2 por 100, aunque la base
general menos el mínimo sea muy pequeña. -/
theorem porcentajeTransitorio_ahorroAlto (p : ParametrosTransitorio) (d : DatosDelTransitorio)
    (h : p.limiteBaseImponibleAhorro < d.baseImponibleAhorro) :
    d.porcentaje p = p.porcentajeGeneralPB := by
  have h1 : decide (d.baseImponibleAhorro ≤ p.limiteBaseImponibleAhorro) = false :=
    decide_eq_false (Nat.not_le.mpr h)
  unfold DatosDelTransitorio.porcentaje DatosDelTransitorio.tipoReducido
  simp [h1]

/-- Sin haber consolidado las deducciones de 1998 a 2000 no hay régimen transitorio. -/
theorem deduccionTransitoria_sinConsolidacion (c : Criterios) (p : ParametrosTransitorio)
    (d : DatosDelTransitorio) (satisfecho : Centimos)
    (h : d.consolidoLasDeduccionesDe1998a2000 = false) :
    deduccionDelRegimenTransitorio c p d satisfecho = 0 := by
  have hreq : d.cumpleLosRequisitos = false := by
    simp [DatosDelTransitorio.cumpleLosRequisitos, h]
  simp [deduccionDelRegimenTransitorio, hreq]

/-- El régimen transitorio exige, en el texto del propio precepto y no solo en la remisión a la Ley
9/1999, que la vivienda constituya o vaya a constituir la habitual del contribuyente: quien consolida las
deducciones de 1998 a 2000 sobre una segunda residencia no deduce por esta vía. -/
theorem deduccionTransitoria_sinViviendaHabitual (c : Criterios) (p : ParametrosTransitorio)
    (d : DatosDelTransitorio) (satisfecho : Centimos)
    (h : d.constituyeOVaAConstituirLaViviendaHabitual = false) :
    deduccionDelRegimenTransitorio c p d satisfecho = 0 := by
  have hreq : d.cumpleLosRequisitos = false := by
    simp [DatosDelTransitorio.cumpleLosRequisitos, h]
  simp [deduccionDelRegimenTransitorio, hreq]

/-- Con los requisitos cumplidos y sin el tope de 300 €, el régimen transitorio es el porcentaje aplicado
a las cantidades satisfechas, sin ningún otro recorte. -/
theorem deduccionTransitoria_sinTope (c : Criterios) (p : ParametrosTransitorio)
    (d : DatosDelTransitorio) (satisfecho : Centimos)
    (hc : c.elTopeDeTrescientosAlcanzaAlTransitorio = false)
    (hd : d.cumpleLosRequisitos = true) :
    deduccionDelRegimenTransitorio c p d satisfecho = aplicarPB satisfecho (d.porcentaje p) := by
  simp [deduccionDelRegimenTransitorio, hc, hd]

/-- Con la lectura contraria del criterio, el régimen transitorio se recorta con el tope de 300 €. -/
theorem deduccionTransitoria_conTope (c : Criterios) (p : ParametrosTransitorio)
    (d : DatosDelTransitorio) (satisfecho : Centimos)
    (hc : c.elTopeDeTrescientosAlcanzaAlTransitorio = true)
    (hd : d.cumpleLosRequisitos = true) :
    deduccionDelRegimenTransitorio c p d satisfecho =
      minCentimos (aplicarPB satisfecho (d.porcentaje p)) topeAnualDeLaDeduccion := by
  simp [deduccionDelRegimenTransitorio, hc, hd]

/-- El régimen transitorio puede deducir más de los 300 € que el art. 1.Uno.6 pone a la deducción del
apartado Uno: con 20.000 € satisfechos y el 2 por 100 son 400 €. -/
theorem transitorio_superaElTopeDelApartadoUno (p : ParametrosTransitorio)
    (d : DatosDelTransitorio) (hd : d.cumpleLosRequisitos = true)
    (hp : d.porcentaje p = 200) :
    topeAnualDeLaDeduccion < deduccionDelRegimenTransitorio {} p d (euros 20000) := by
  have h : deduccionDelRegimenTransitorio {} p d (euros 20000) = aplicarPB (euros 20000) 200 := by
    rw [deduccionTransitoria_sinTope {} p d (euros 20000) rfl hd, hp]
  rw [h]
  decide

example : ({ baseImponibleGeneral := euros 24199 } : DatosDelTransitorio).porcentaje {} = 300 :=
  by decide
example : ({ baseImponibleGeneral := euros 24200 } : DatosDelTransitorio).porcentaje {} = 200 :=
  by decide
example : ({ baseImponibleGeneral := euros 24199, baseImponibleAhorro := euros 1800 + 1 } : DatosDelTransitorio).porcentaje {} = 200 := by decide
example : ({ baseImponibleGeneral := euros 29754, minimoPersonalYFamiliar := euros 5555 } : DatosDelTransitorio).porcentaje {} = 300 := by decide
example : ({ baseImponibleGeneral := euros 29755, minimoPersonalYFamiliar := euros 5555 } : DatosDelTransitorio).porcentaje {} = 200 := by decide
example : deduccionDelRegimenTransitorio {} {} { consolidoLasDeduccionesDe1998a2000 := true, baseImponibleGeneral := euros 30000 } (euros 20000) = euros 400 := by decide
example : deduccionDelRegimenTransitorio {} {} { consolidoLasDeduccionesDe1998a2000 := true, baseImponibleGeneral := euros 20000 } (euros 20000) = euros 600 := by decide
example : deduccionDelRegimenTransitorio {} {} { consolidoLasDeduccionesDe1998a2000 := false, baseImponibleGeneral := euros 20000 } (euros 20000) = 0 := by decide
example : deduccionDelRegimenTransitorio { elTopeDeTrescientosAlcanzaAlTransitorio := true } {} { consolidoLasDeduccionesDe1998a2000 := true, baseImponibleGeneral := euros 30000 } (euros 20000) = euros 300 := by decide
example : deduccionDelRegimenTransitorio {} {} { consolidoLasDeduccionesDe1998a2000 := true, modalidad := .rehabilitacion, obraNueva := { aniosTranscurridosDesdeLaDeclaracion := 40 } } (euros 10000) = euros 300 := by decide
example : deduccionDelRegimenTransitorio {} {} { consolidoLasDeduccionesDe1998a2000 := true, obraNueva := { aniosTranscurridosDesdeLaDeclaracion := 40 } } (euros 10000) = 0 := by decide
example : deduccionDelRegimenTransitorio {} {} { consolidoLasDeduccionesDe1998a2000 := true } (euros 10000) = euros 300 := by decide
example : deduccionDelRegimenTransitorio {} {} { consolidoLasDeduccionesDe1998a2000 := true, constituyeOVaAConstituirLaViviendaHabitual := false } (euros 10000) = 0 := by decide

/-! ## Habilitación de la disposición transitoria primera, apartado 2 -/

/-- [Murcia DT1.2] Quien se aplicó en ejercicios anteriores la deducción autonómica por inversión en
vivienda habitual para jóvenes puede aplicar la del art. 1.Uno siempre que cumpla sus requisitos en el
ejercicio en que pretende aplicarla. -/
def aplicaElApartadoUnoPorLaDisposicionTransitoria
    (aplicoLaDeduccionPorJovenesEnEjerciciosAnteriores cumpleLosRequisitosDelApartadoUno : Bool) : Bool :=
  aplicoLaDeduccionPorJovenesEnEjerciciosAnteriores && cumpleLosRequisitosDelApartadoUno

/-- La habilitación de la DT 1.ª.2 no dispensa de los requisitos del art. 1.Uno: quien aplicó la deducción
por jóvenes y hoy tiene 41 años no puede aplicarla. -/
theorem disposicionTransitoria_noDispensaDeLosRequisitos (c : Criterios)
    (p : ParametrosViviendaHabitual) (d : DatosDelContribuyente) (i : Inversion)
    (hreq : requisitosDelApartadoUno c p d i = false) :
    deduccionPorInversionEnViviendaHabitual c p d i = 0 ∧
      aplicaElApartadoUnoPorLaDisposicionTransitoria true
        (requisitosDelApartadoUno c p d i) = false := by
  refine ⟨deduccion_sinRequisitos c p d i hreq, ?_⟩
  simp [aplicaElApartadoUnoPorLaDisposicionTransitoria, hreq]

example : aplicaElApartadoUnoPorLaDisposicionTransitoria true true = true := by decide
example : aplicaElApartadoUnoPorLaDisposicionTransitoria true false = false := by decide
example : aplicaElApartadoUnoPorLaDisposicionTransitoria false true = false := by decide

/-! ## Propuestas para el núcleo

`minCentimos_le_derecha`, `minCentimos_le_izquierda`, `minCentimos_izq` y `aplicarPB_le_base` no son
vocabulario murciano: las tres primeras acotan `LeyEspanola.IRPF.minCentimos`, que vive en
`LeyEspanola/IRPF/Tipos.lean`, y la cuarta acota `aplicarPB`, que vive en el mismo fichero. Su sitio es
ese módulo —o `LeyEspanola/Nucleo/` si se comparten con otras capas tributarias— y no este, donde se han
definido porque `Tipos.lean` no las trae y esta tarea no puede tocar `LeyEspanola/IRPF/`.
`LeyEspanola.Territorial.DeduccionesIRPFRestoCCAA` tiene las tres primeras con el mismo enunciado; si se
consolida el vocabulario común, este módulo debería importarlas en lugar de repetirlas.
-/

end LeyEspanola.Territorial.DeduccionesIRPFMurciaVivienda
