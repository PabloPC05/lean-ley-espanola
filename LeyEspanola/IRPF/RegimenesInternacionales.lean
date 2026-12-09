import LeyEspanola.IRPF.Tipos

/-!
# Título X de la LIRPF: regímenes especiales internacionales y financieros

Formalización de los artículos 91, 92, 94, 95 y 95 ter y de la disposición adicional sexagésima
sexta de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas
(LIRPF), sobre el texto consolidado del BOE con última actualización de 1/1/2027
(`fuentes/es/BOE-A-2006-20764.md`).

Se formaliza:

* la **transparencia fiscal internacional** (art. 91):
  - el umbral de participación del 50 % agregado con entidades vinculadas y parientes hasta el
    segundo grado, medido al cierre del ejercicio social ([LIRPF 91.1.a]);
  - la tributación efectiva inferior al 75 % de la que correspondería en España ([LIRPF 91.1.b]);
  - la imputación de la renta total cuando la entidad no dispone de organización de medios
    materiales y personales, con sus dos excepciones y su prevalencia sobre el apartado 3
    ([LIRPF 91.2]);
  - las nueve fuentes de renta positiva imputable y sus exclusiones ([LIRPF 91.3.a],
    [LIRPF 91.3.b], [LIRPF 91.3.c], [LIRPF 91.3.d], [LIRPF 91.3.e], [LIRPF 91.3.f], [LIRPF 91.3.g],
    [LIRPF 91.3.h], [LIRPF 91.3.i]);
  - la exclusión cuando la suma de las rentas del apartado 3 es inferior al 15 % de la renta total,
    con la imputación en todo caso de las rentas de la letra i) ([LIRPF 91.4]);
  - la proporción de imputación (participación en resultados y, en su defecto, en capital), el
    destino en la base imponible general y el límite de la renta total ([LIRPF 91.5], [LIRPF 91.6],
    [LIRPF 91.7]);
  - el reparto del dividendo entre parte no integrable y parte integrable ([LIRPF 91.8]) y la
    deducción de la cuota líquida por el impuesto extranjero ([LIRPF 91.9]);
  - la remisión a la disposición transitoria décima de la Ley del Impuesto sobre Sociedades
    ([LIRPF 91.10]);
  - los cinco datos que se presentan con la declaración ([LIRPF 91.11]);
  - las tres presunciones de la jurisdicción no cooperativa, todas con prueba en contrario
    ([LIRPF 91.12]);
  - el grupo de sociedades con multigrupo y asociadas ([LIRPF 91.13]);
  - la exclusión de la entidad residente en la Unión Europea o en el Espacio Económico Europeo
    ([LIRPF 91.14]).

* la **imputación por cesión de derechos de imagen** (art. 92):
  - las tres circunstancias subjetivas ([LIRPF 92.1]);
  - la regla del 85 % y su comparación con la suma de rendimientos del trabajo y contraprestación
    ([LIRPF 92.2]);
  - la cantidad a imputar, con el ingreso a cuenta y la minoración de la primera cesión
    ([LIRPF 92.3]);
  - las cinco deducciones de la cuota líquida, la exclusión de los paraísos fiscales y el límite de
    la cuota íntegra ([LIRPF 92.4]);
  - el período de imputación, la base general y el tipo de cambio ([LIRPF 92.5]);
  - los dividendos de la primera cesionaria ([LIRPF 92.6]), la prevalencia de los tratados
    ([LIRPF 92.7]) y el ingreso a cuenta ([LIRPF 92.8]).

* la **tributación de las instituciones de inversión colectiva** (art. 94):
  - las cuatro clases de renta que se imputan al socio o partícipe ([LIRPF 94.1]);
  - el régimen de diferimiento por traspaso: reembolso de fondos de inversión y transmisión de
    acciones de instituciones con más de 500 socios y participación no superior al 5 %
    ([LIRPF 94.1.a]);
  - la conservación de valor y fecha de adquisición, la regla de que con valores homogéneos se
    transmiten los adquiridos en primer lugar, la puesta a disposición del importe y los fondos
    cotizados ([LIRPF 94.1.a]);
  - la reducción de capital de sociedades de inversión de capital variable y la distribución de la
    prima de emisión ([LIRPF 94.1.c], [LIRPF 94.1.d]);
  - las instituciones constituidas en otro Estado miembro de la Unión Europea ([LIRPF 94.2.a],
    [LIRPF 94.2.b]) y la determinación del número de socios ([LIRPF 94.3]).

* la **tributación de las instituciones constituidas en paraísos fiscales** (art. 95): la
  diferencia positiva entre valor liquidativo y valor de adquisición, su consideración de mayor
  valor de adquisición, la minoración por beneficios distribuidos, la presunción del 15 %
  ([LIRPF 95.1], [LIRPF 95.2], [LIRPF 95.3]) y la renta de la transmisión ([LIRPF 95.4]).

* la **Cuenta de Ahorro e Inversión Financia Europa** (art. 95 ter y DA 66.ª): los seis requisitos
  del titular y de la cuenta ([LIRPF 95ter.1], con el límite de 150.000 euros de aportaciones
  pendientes de recuperación), el valor liquidativo ([LIRPF 95ter.2]), el diferimiento y las
  reglas de la disposición total y parcial ([LIRPF 95ter.3]), la exclusión de gravamen del 100 %
  hasta 10.000 euros y del 20 % del resto ([LIRPF 95ter.4]), la falta de homogeneidad
  ([LIRPF 95ter.5]), la exclusión del diferimiento del art. 94.1.a ([LIRPF 95ter.6]), los
  rendimientos del capital mobiliario ([LIRPF 95ter.7]), el fallecimiento y la pérdida de la
  condición de contribuyente ([LIRPF 95ter.8]), el incumplimiento de los requisitos
  ([LIRPF 95ter.9]) y las obligaciones de información ([LIRPF 95ter.10]); y la modalidad
  «Reinversión»: destino exclusivo, exclusión de gravamen del 20 % sin el tramo del 100 %, una
  sola cuenta y compatibilidad con la ordinaria, movilización anual, aportaciones procedentes de
  la transmisión de viviendas, límite de 800.000 euros y regularización antes de cinco años
  ([LIRPF DA66.1], [LIRPF DA66.2], [LIRPF DA66.3], [LIRPF DA66.4], [LIRPF DA66.5], [LIRPF DA66.6],
  [LIRPF DA66.7]).

Simplificaciones:

* Los importes van en céntimos de euro y los porcentajes en puntos básicos (`1 % = 100`), con la
  división entera truncada de `LeyEspanola.IRPF.Tipos`; los umbrales que el texto fija con la
  palabra «inferior» se comparan con productos cruzados para que el truncamiento no altere el
  resultado.
  Caso: la exclusión del art. 91.4 se decide con `suma * 100 < rentaTotal * 15` y no con
  `aplicarPorcentaje rentaTotal 15`, que truncaría a la baja y declararía excluida una suma que el
  texto no excluye.
  Fuente: BOE-A-2006-20764, art. 91.4, párrafo primero (texto consolidado, BOE 1/1/2027).

* El importe de cada renta se recibe como dato (`RentaFuente91.importe`): el art. 91.7 ordena
  calcularlo con los principios y criterios de la Ley del Impuesto sobre Sociedades, que este
  módulo no formaliza.
  Caso: una renta de 1.000 euros por arrendamiento de un inmueble no afecto se recibe como
  `importe := euros 1000`; el módulo decide que se imputa y cuánto, no cómo se obtiene la cifra.
  Fuente: BOE-A-2006-20764, art. 91.7, párrafo primero.

* Las calificaciones jurídicas que el texto deja a la prueba o a la valoración se reciben como
  datos booleanos: «afectos a una actividad económica», «motivos económicos válidos», «valor
  económico escaso o nulo», «acredita que realiza actividades económicas», «prueba en contrario»
  de las presunciones del art. 91.12.
  Caso: un inmueble del art. 91.3.a afecto a una actividad económica se recibe con
  `afectoAActividadEconomica := true` y no se imputa; el mismo inmueble no afecto, con `false`, sí.
  Fuente: BOE-A-2006-20764, arts. 91.2, 91.3.a, 91.3.h, 91.12 y 91.14.

* La remisión del art. 91.10 a la letra a) del apartado 2 de la disposición transitoria décima de
  la Ley del Impuesto sobre Sociedades se recibe como el ajuste `ajusteDT10`, y se formaliza solo
  lo que la LIRPF fija: los beneficios sociales que se toman son los de la renta positiva imputada.
  Caso: con una renta imputada de 5.000 euros, el ajuste de la disposición transitoria se aplica
  sobre 5.000 euros y no sobre otra magnitud.
  Fuente: BOE-A-2006-20764, art. 91.10; la norma remitida (Ley 27/2014, del Impuesto sobre
  Sociedades) queda fuera de este módulo.

* El ingreso a cuenta del art. 92.8 se calcula con el tipo que fija el reglamento, que se recibe
  como parámetro (`IngresoACuenta92.tipoReglamentario`); la valoración de la contraprestación en
  especie se recibe como dato, valorada conforme al art. 43.
  Caso: contraprestación en especie de 10.000 euros valorada conforme al art. 43 y tipo
  reglamentario del 19 %: la base del ingreso a cuenta es 10.000 euros, no el importe en metálico
  (que es cero).
  Fuente: BOE-A-2006-20764, art. 92.8, párrafos primero a tercero.

* El número de socios y el porcentaje de participación del art. 94.1.a se miden con los datos que
  recibe el módulo; el procedimiento reglamentario de determinación del art. 94.3 y la información
  registral de la Comisión Nacional del Mercado de Valores del art. 94.2.a se reciben como hechos.
  Caso: una institución con 520 socios en la fecha de la transmisión y 480 al cierre del ejercicio
  se modela con `numeroDeSocios := 520`.
  Fuente: BOE-A-2006-20764, arts. 94.1.a.2.º, 94.2.a y 94.3.

* La valoración de mercado de los activos integrados en la Cuenta de Ahorro e Inversión Financia
  Europa y el efectivo se reciben como datos; el valor liquidativo del art. 95 ter.2 se formaliza
  como su suma.
  Caso: activos valorados en 90.000 euros y efectivo de 10.000 euros dan un valor liquidativo de
  100.000 euros, sobre el que opera la regla de la disposición parcial.
  Fuente: BOE-A-2006-20764, art. 95 ter.2, párrafos primero y segundo.

* La exención por reinversión de la disposición adicional sexagésima quinta no se formaliza: se
  recibe el resultado de su aplicación y el plazo de seis meses que la misma disposición fija; lo
  que se formaliza es la regularización del art. 95 ter y de la DA 66.ª.
  Caso: una disposición de la cuenta Reinversión a los tres años de la aportación obliga a
  regularizar la exención por reinversión de la DA 65.ª, porque no han transcurrido cinco años.
  Fuente: BOE-A-2006-20764, disposición adicional sexagésima quinta, apartado 1, y disposición
  adicional sexagésima sexta, apartados 4 y 6.

Interpretaciones:

* El art. 92.5.1.º manda imputar en el período del pago y, si en él la persona no era
  contribuyente, «en el primero o en el último período impositivo por el que deba tributar por este
  impuesto, según los casos». Se lee que el último período es el de quien ya había dejado de ser
  contribuyente y el primero el de quien todavía no lo era.
  Caso: contraprestación pagada en 2027 a una persona que dejó de ser contribuyente en 2025: la
  imputación va al período 2025 (el último en que tributó) y no al período 2027 del pago.
  Fuente: BOE-A-2006-20764, art. 92.5.1.º.

* La letra b) del apartado 3 del art. 95 ter remite a una fórmula publicada como imagen en el BOE.
  El texto que la acompaña la describe: al importe dispuesto se le aplica la proporción que
  represente la diferencia, positiva o negativa, entre el valor liquidativo y las aportaciones
  pendientes de recuperación «respecto de dicho valor liquidativo», y el importe recuperado se
  determina aplicando al importe dispuesto la proporción de las aportaciones pendientes respecto
  del mismo valor liquidativo. Se formaliza esa descripción.
  Caso: valor liquidativo de 1.000, aportaciones pendientes de 600 y disposición de 100: la
  ganancia imputable es 100 × (1.000 − 600) / 1.000 = 40 y las aportaciones recuperadas, 60.
  Fuente: BOE-A-2006-20764, art. 95 ter.3.b, párrafos primero a tercero.

* El art. 95.3 dice que «se presumirá, salvo prueba en contrario, que la diferencia a que se
  refiere el apartado 1 es el 15 por ciento del valor de adquisición»: es una presunción iuris
  tantum, no un mínimo de imputación. Se modela como presunción derrotable.
  Caso: participación de 20.000 euros cuyo valor liquidativo al cierre es inferior al de
  adquisición: con la lectura de presunción, destruida por prueba en contrario no hay imputación
  alguna; con la lectura de mínimo, se imputarían 3.000 euros aunque no hubiera diferencia.
  Fuente: BOE-A-2006-20764, art. 95.3 («salvo prueba en contrario»).

* El art. 91.12 enumera tres presunciones para la entidad residente en jurisdicción no
  cooperativa: que se cumple «la circunstancia prevista en la letra b) del apartado 1», que las
  rentas reúnen las características del apartado 3 y que la renta es el 15 % del valor de
  adquisición. La letra a) del apartado 12 se refiere a la letra b) del apartado 1 —la tributación
  inferior al 75 %— y no a la participación de la letra a), de modo que el umbral del 50 % sigue
  exigiéndose.
  Caso: entidad residente en jurisdicción no cooperativa con participación del 30 %: no hay
  imputación por el art. 91 aunque la presunción de tributación insuficiente no se haya destruido.
  Fuente: BOE-A-2006-20764, art. 91.12.a y art. 91.1.a.

* El art. 91.4 del texto consolidado no contiene el umbral del 4 % de los ingresos totales que
  alguna versión del precepto usó: la única exclusión vigente es la de la suma inferior al 15 % de
  la renta total. El módulo formaliza solo esa y deja constancia aquí de la comprobación.
  Caso: rentas pasivas que son el 3 % de los ingresos totales de la entidad pero el 20 % de su renta
  total: con el texto vigente se imputan; con un umbral del 4 % de los ingresos no se imputarían.
  Fuente: BOE-A-2006-20764, art. 91.4, párrafos primero a tercero (texto consolidado, BOE
  1/1/2027), leído entero: no aparece la cifra del 4 %.

* Los artículos 95 ter y la disposición adicional sexagésima sexta fueron añadidos por el
  Real Decreto-ley 29/2026, de 6 de octubre, después de que la Resolución de 2 de octubre de 2026
  publicara el Acuerdo del Congreso de los Diputados que derogó el Real Decreto-ley 26/2026, de 29
  de septiembre, que los había añadido primero. Se formaliza la versión vigente según el texto
  consolidado, que es la del Real Decreto-ley 29/2026.
  Caso: una cuenta contratada al amparo del Real Decreto-ley 26/2026 y una contratada al amparo
  del 29/2026 se rigen por el mismo texto consolidado, el del segundo.
  Fuente: BOE-A-2006-20764, notas de vigencia de los arts. 95 ter y DA 66.ª (refs.
  BOE-A-2026-20266, BOE-A-2026-20526 y BOE-A-2026-20823).

Lo que no se formaliza:
- [LIRPF 91.10] no formalizado en parte: las reglas de la letra a) del apartado 2 de la disposición
  transitoria décima de la Ley del Impuesto sobre Sociedades se reciben como ajuste
  (`ajusteDT10`); la LIRPF solo fija que los beneficios sociales son los de la renta imputada.
- [LIRPF 92.4] no formalizado en parte: la determinación del importe de cada una de las cinco
  deducciones (renta neta derivada de la cuantía incluida en la base) se recibe como dato.
- [LIRPF 94.2.a] no formalizado en parte: la inscripción en el registro especial de la Comisión
  Nacional del Mercado de Valores y la condición de entidad comercializadora inscrita se reciben
  como hechos.
- [LIRPF 94.3] no formalizado en parte: el procedimiento reglamentario de determinación del número
  de socios y del porcentaje máximo de participación se recibe como dato.
- [LIRPF 95ter.1.c] no formalizado en parte: los términos del artículo 347 de la Ley 6/2023 para la
  movilización se reciben como hechos (`movilizacionPorLaTotalidad`, `movilizacionAUnaCuenta95ter`).
- [LIRPF 95ter.1.e] no formalizado en parte: la lista de activos elegibles del artículo 348 de la
  Ley 6/2023 y el tratamiento de la pérdida sobrevenida de elegibilidad del artículo 349 se reciben
  como hechos (`soloActivosElegiblesArt348`).
- [LIRPF 95ter.10] no formalizado en parte: el contenido y los términos reglamentarios de la
  información que suministran las entidades proveedoras se reciben como la lista de conceptos del
  apartado.
- [LIRPF DA66.4] no formalizado en parte: el plazo de reinversión y los requisitos de la exención se
  rigen por la disposición adicional sexagésima quinta; se formaliza el plazo de seis meses que esa
  disposición fija y se recibe el resto como dato.
- [LIRPF DA66.6] no formalizado en parte: la regularización de la exención por reinversión se
  practica «en los términos establecidos» en la disposición adicional sexagésima quinta, cuyo
  detalle (autoliquidación complementaria con intereses de demora) se cita pero no se calcula.
-/

namespace LeyEspanola.IRPF.RegimenesInternacionales

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 91.14: la rama de instituciones de inversión colectiva exige que la entidad esté
  «constituida y domiciliada en algún Estado miembro de la Unión Europea». `true` = sí, también para
  la entidad residente en un Estado del Espacio Económico Europeo que no sea miembro de la Unión
  (lectura literal adoptada); `false` = basta la residencia en el Espacio Económico Europeo, porque
  la exclusión se abre a los dos y la letra final solo describe la institución.
  Caso: fondo domiciliado en Islandia: con `true` no queda excluido del art. 91 y sus rentas se
  imputan; con `false` queda excluido y no se imputa nada.
  Fuente: BOE-A-2006-20764, art. 91.14, párrafo único («constituida y domiciliada en algún Estado
  miembro de la Unión Europea»). -/
  ramaIICDel914ExigeDomicilioEnLaUE : Bool := true
  /-- Art. 95 ter.1.c: la movilización de la totalidad de los activos y el efectivo a otra Cuenta de
  Ahorro e Inversión Financia Europa. `true` = no es disposición y no obliga a integrar la ganancia
  (lectura adoptada); `false` = es una disposición total a efectos del art. 95 ter.3.
  Caso: traslado íntegro de una cuenta con 100.000 euros de valor liquidativo y 80.000 de
  aportaciones pendientes: con `true` no se imputa nada; con `false` se integran 20.000 euros en la
  base del ahorro.
  Fuente: BOE-A-2006-20764, art. 95 ter.1.c, en relación con la disposición adicional sexagésima
  sexta, apartado 3, párrafo tercero, que solo para la cuenta «Reinversión» dice expresamente que
  «la movilización no tendrá la consideración de disposición ni de nueva aportación». -/
  movilizacionDeLaCuenta95terNoEsDisposicion : Bool := true
  /-- Art. 95 ter.1.f y 95 ter.9: el exceso de las aportaciones pendientes de recuperación sobre
  150.000 euros. `false` = el exceso incumple el requisito y hace perder el régimen desde la fecha
  del incumplimiento (lectura adoptada: el apartado 1.f es un requisito y el apartado 9 sanciona
  «el incumplimiento de cualquiera de dichos requisitos»); `true` = solo queda fuera del régimen la
  parte que excede del límite.
  Caso: cuenta con 160.000 euros de aportaciones pendientes: con `false` hay disposición total
  presunta en la fecha del exceso, sin la exclusión de gravamen del art. 95 ter.4; con `true` el
  régimen sigue y solo los 10.000 euros de exceso quedan al margen.
  Fuente: BOE-A-2006-20764, art. 95 ter.1.f, párrafo primero, y art. 95 ter.9, párrafos primero y
  segundo. -/
  elExcesoDeAportacionesSobreElLimiteNoHacePerderElRegimen : Bool := false

/-! ## Utilidades de importes -/

/-- Suma de una lista de importes en céntimos. -/
def sumaDeImportes : List Centimos → Centimos
  | [] => 0
  | x :: xs => x + sumaDeImportes xs

example : sumaDeImportes [euros 10, euros 20, euros 5] = euros 35 := by decide
example : sumaDeImportes ([] : List Centimos) = 0 := by decide

/-- La suma de una lista es la del primer importe más la del resto. -/
theorem sumaDeImportes_cons (x : Centimos) (xs : List Centimos) :
    sumaDeImportes (x :: xs) = x + sumaDeImportes xs := rfl

/-- La suma de una lista de ceros es cero. -/
theorem sumaDeImportes_ceros (l : List Centimos) :
    sumaDeImportes (l.map (fun _ => 0)) = 0 := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, sumaDeImportes, ih, Nat.add_zero]

/-- `aplicarPorcentaje` nunca supera la base cuando el porcentaje no llega al 100 %. -/
theorem aplicarPorcentaje_no_supera (base pct : Nat) (h : pct ≤ 100) :
    aplicarPorcentaje base pct ≤ base := by
  unfold aplicarPorcentaje
  have h1 : base * pct ≤ base * 100 := Nat.mul_le_mul_left base h
  have h2 : base * 100 = 100 * base := Nat.mul_comm _ _
  rw [h2] at h1
  exact Nat.div_le_of_le_mul h1

/-- El mínimo de dos importes es el menor de los dos: vale el primero si no supera al segundo. -/
theorem minCentimos_eq_izquierda (a b : Nat) (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  exact ite_eq_left h

/-- El mínimo de dos importes es el menor de los dos: vale el segundo si el primero lo supera. -/
theorem minCentimos_eq_derecha (a b : Nat) (h : ¬ a ≤ b) : minCentimos a b = b := by
  unfold minCentimos
  exact ite_eq_right h

/-- El mínimo de dos importes nunca supera al primero. -/
theorem minCentimos_le_izquierda (a b : Nat) : minCentimos a b ≤ a := by
  by_cases h : a ≤ b
  · rw [minCentimos_eq_izquierda a b h]
    exact Nat.le_refl a
  · rw [minCentimos_eq_derecha a b h]
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- El mínimo de dos importes nunca supera al segundo. -/
theorem minCentimos_le_derecha (a b : Nat) : minCentimos a b ≤ b := by
  by_cases h : a ≤ b
  · rw [minCentimos_eq_izquierda a b h]
    exact h
  · rw [minCentimos_eq_derecha a b h]
    exact Nat.le_refl b

/-- El mínimo más el resto reconstruye el importe original. -/
theorem minCentimos_mas_resto (a b : Nat) : minCentimos a b + (a - minCentimos a b) = a := by
  have h := minCentimos_le_izquierda a b
  rw [Nat.add_comm]
  exact Nat.sub_add_cancel h

/-! ## Transparencia fiscal internacional (art. 91) -/

/-- [LIRPF 91.1.a] Umbral de participación: el 50 % en puntos básicos. -/
def umbralDeParticipacion91 : PuntosBasicos := 5000

/-- [LIRPF 91.1.a] Participación del contribuyente y de las personas y entidades cuyas
participaciones se agregan para alcanzar el 50 %: entidades vinculadas en el sentido del art. 18 de
la Ley del Impuesto sobre Sociedades y parientes hasta el segundo grado, incluido el cónyuge.

Simplificación: se modela un único porcentaje por sujeto asumiendo que `propia`, `vinculadas` y
`parientes` se miden sobre el mismo parámetro (capital, fondos propios, resultados o derechos de
voto), sin mezclar parámetros distintos.
Caso: 30 % en capital del contribuyente y 25 % en derechos de voto de un hermano no alcanzan el
50 % en un mismo parámetro conforme al art. 91.1.a; el llamador debe evaluar cada parámetro por
separado.
Fuente: art. 91.1.a LIRPF («en el capital, los fondos propios, los resultados o los derechos de
voto»). -/
structure Participacion91 where
  /-- Participación del propio contribuyente en el capital, los fondos propios, los resultados o los
  derechos de voto. -/
  propia : PuntosBasicos
  /-- Participación de las entidades vinculadas en el sentido del art. 18 de la Ley del Impuesto
  sobre Sociedades. -/
  vinculadas : PuntosBasicos
  /-- Participación de los parientes en línea directa o colateral, consanguínea o por afinidad,
  hasta el segundo grado inclusive, incluido el cónyuge. -/
  parientes : PuntosBasicos
  /-- Participación del contribuyente en los resultados de la entidad (art. 91.5); `none` si no la
  hay, en cuyo caso el importe se determina en proporción a la participación en el capital, los
  fondos propios o los derechos de voto. -/
  enResultados : Option PuntosBasicos
  deriving Repr, DecidableEq

/-- [LIRPF 91.1.a] Participación agregada: la propia más la de vinculadas y la de parientes. -/
def Participacion91.agregada (p : Participacion91) : PuntosBasicos :=
  p.propia + p.vinculadas + p.parientes

/-- [LIRPF 91.1.a] ¿Se alcanza el 50 % del capital, los fondos propios, los resultados o los derechos
de voto de la entidad no residente? -/
def Participacion91.alcanzaElUmbral (p : Participacion91) : Bool :=
  5000 ≤ p.agregada

/-- [LIRPF 91.5] Proporción aplicable al importe de la renta positiva: la participación en los
resultados y, en su defecto, la participación en el capital, los fondos propios o los derechos de
voto. -/
def Participacion91.proporcionDeImputacion (p : Participacion91) : PuntosBasicos :=
  match p.enResultados with
  | some r => r
  | none => p.propia

example : (⟨2500, 2500, 0, none⟩ : Participacion91).alcanzaElUmbral = true := by decide
example : (⟨4900, 0, 0, none⟩ : Participacion91).alcanzaElUmbral = false := by decide
example : (⟨2000, 0, 3000, none⟩ : Participacion91).alcanzaElUmbral = true := by decide
example : (⟨4700, 0, 200, none⟩ : Participacion91).alcanzaElUmbral = false := by decide
example : (⟨1000, 0, 0, some 4000⟩ : Participacion91).agregada = 1000 := by decide
example : (⟨1000, 0, 0, some 4000⟩ : Participacion91).proporcionDeImputacion = 4000 := by decide
example : (⟨1000, 0, 0, none⟩ : Participacion91).proporcionDeImputacion = 1000 := by decide

/-- [LIRPF 91.1.a] ¿Se alcanza el umbral? -/
theorem alcanzaElUmbral_iff (p : Participacion91) :
    p.alcanzaElUmbral = true ↔ 5000 ≤ p.agregada := by
  simp [Participacion91.alcanzaElUmbral]

/-- [LIRPF 91.1.a] El umbral del art. 91.1.a es el 50 % en puntos básicos. -/
theorem el_umbral_es_el_cincuenta_por_ciento (p : Participacion91) :
    p.alcanzaElUmbral = true ↔ umbralDeParticipacion91 ≤ p.agregada := by
  rw [alcanzaElUmbral_iff]
  rfl

/-- [LIRPF 91.1.a] Quien ya participa por sí solo en el 50 % no necesita agregar la participación de
vinculadas ni de parientes. -/
theorem la_participacion_propia_basta (p : Nat) (h : 5000 ≤ p) :
    (⟨p, 0, 0, none⟩ : Participacion91).alcanzaElUmbral = true := by
  rw [alcanzaElUmbral_iff]
  simpa [Participacion91.agregada] using h

/-- [LIRPF 91.1.a] Por debajo del 50 % agregado no concurre la letra a). -/
theorem no_se_alcanza_el_umbral (p : Participacion91) (h : p.agregada < 5000) :
    p.alcanzaElUmbral = false := by
  rw [Bool.eq_false_iff]
  intro hc
  exact Nat.not_le_of_gt h ((alcanzaElUmbral_iff p).1 hc)

/-- [LIRPF 91.1.b] El importe satisfecho por gravamen de naturaleza idéntica o análoga al Impuesto
sobre Sociedades es inferior al 75 % del que hubiera correspondido de acuerdo con las normas
españolas. -/
def tributacionInferiorAl75 (satisfecho segunNormasEspanolas : Centimos) : Bool :=
  satisfecho * 100 < segunNormasEspanolas * 75

example : tributacionInferiorAl75 (euros 1000) (euros 2000) = true := by decide
example : tributacionInferiorAl75 (euros 1500) (euros 2000) = false := by decide
example : tributacionInferiorAl75 (euros 1499) (euros 2000) = true := by decide

/-- [LIRPF 91.1.b] La letra b) compara importes: pagar menos del 75 % de lo que se pagaría en España. -/
theorem tributacionInferiorAl75_iff (satisfecho segunNormasEspanolas : Nat) :
    tributacionInferiorAl75 satisfecho segunNormasEspanolas = true ↔
      satisfecho * 100 < segunNormasEspanolas * 75 := by
  simp [tributacionInferiorAl75]

/-- [LIRPF 91.1.b] La regla equivale a exigir que el gravamen extranjero sea menos de tres cuartas
partes del español. -/
theorem tributacionInferiorAl75_equivale_a_tres_cuartos (satisfecho segunNormasEspanolas : Nat) :
    tributacionInferiorAl75 satisfecho segunNormasEspanolas = true ↔
      satisfecho * 4 < segunNormasEspanolas * 3 := by
  rw [tributacionInferiorAl75_iff]
  constructor <;> intro h <;> omega

/-- [LIRPF 91.1.b] Quien satisface en el extranjero al menos lo que pagaría en España no está en el
supuesto de la letra b). -/
theorem no_hay_tributacion_inferior_si_se_paga_lo_mismo_o_mas (satisfecho segunNormasEspanolas : Nat)
    (h : segunNormasEspanolas ≤ satisfecho) :
    tributacionInferiorAl75 satisfecho segunNormasEspanolas = false := by
  rw [Bool.eq_false_iff]
  intro hc
  have h2 : satisfecho * 100 < segunNormasEspanolas * 75 :=
    (tributacionInferiorAl75_iff satisfecho segunNormasEspanolas).1 hc
  omega

/-- [LIRPF 91.2] Organización de medios materiales y personales de la entidad no residente para
obtener la renta. -/
structure Medios91 where
  /-- La entidad dispone de la correspondiente organización de medios materiales y personales. -/
  propios : Bool
  /-- El contribuyente acredita que las operaciones se realizan con los medios materiales y
  personales existentes en una entidad no residente del mismo grupo (art. 42 del Código de
  Comercio). -/
  deOtraEntidadDelGrupo : Bool
  /-- El contribuyente acredita que la constitución y la operativa de la entidad responden a motivos
  económicos válidos. -/
  motivosEconomicosValidos : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 91.2] ¿Se imputa la renta total de la entidad? Sí cuando no dispone de organización de
medios materiales y personales y no se acredita ninguna de las dos excepciones del apartado. -/
def Medios91.imputaLaRentaTotal (m : Medios91) : Bool :=
  !m.propios && !(m.deOtraEntidadDelGrupo || m.motivosEconomicosValidos)

example : (⟨false, false, false⟩ : Medios91).imputaLaRentaTotal = true := by decide
example : (⟨true, false, false⟩ : Medios91).imputaLaRentaTotal = false := by decide
example : (⟨false, true, false⟩ : Medios91).imputaLaRentaTotal = false := by decide
example : (⟨false, false, true⟩ : Medios91).imputaLaRentaTotal = false := by decide

/-- [LIRPF 91.2] Los medios de otra entidad del grupo excluyen la imputación de la renta total. -/
theorem los_medios_del_grupo_excluyen_la_renta_total (m : Medios91)
    (h : m.deOtraEntidadDelGrupo = true) : m.imputaLaRentaTotal = false := by
  simp [Medios91.imputaLaRentaTotal, h]

/-- [LIRPF 91.2] Los motivos económicos válidos excluyen la imputación de la renta total. -/
theorem los_motivos_economicos_excluyen_la_renta_total (m : Medios91)
    (h : m.motivosEconomicosValidos = true) : m.imputaLaRentaTotal = false := by
  simp [Medios91.imputaLaRentaTotal, h]

/-! ## Rentas imputables por fuentes (art. 91.3) -/

/-- [LIRPF 91.3] Fuentes de renta positiva del apartado 3. -/
inductive FuenteRenta91 where
  /-- a) Titularidad de bienes inmuebles rústicos y urbanos o de derechos reales que recaigan sobre
  estos, salvo que estén afectos a una actividad económica o cedidos en uso a entidades no residentes
  del mismo grupo de sociedades e igualmente afectos. -/
  | inmuebles
  /-- b) Participación en fondos propios de cualquier tipo de entidad y cesión a terceros de
  capitales propios, con arreglo a los apartados 1 y 2 del art. 25. -/
  | participacionYCesionDeCapitales
  /-- c) Operaciones de capitalización y seguro, que tengan como beneficiaria a la propia entidad. -/
  | capitalizacionYSeguro
  /-- d) Propiedad industrial e intelectual, asistencia técnica, bienes muebles, derechos de imagen y
  arrendamiento o subarrendamiento de negocios o minas, con arreglo al apartado 4 del art. 25. -/
  | propiedadIndustrialIntelectualYOtros
  /-- e) Transmisión de los bienes y derechos de las letras a), b), c) y d) anteriores que genere
  rentas. -/
  | transmisionDeBienesYDerechos
  /-- f) Instrumentos financieros derivados, excepto los designados para cubrir un riesgo
  específicamente identificado derivado de la realización de actividades económicas. -/
  | instrumentosFinancierosDerivados
  /-- g) Actividades de seguros, crediticias, operaciones de arrendamiento financiero y otras
  actividades financieras, salvo que se trate de rentas obtenidas en el ejercicio de actividades
  económicas. -/
  | actividadesDeSegurosYCrediticias
  /-- h) Operaciones sobre bienes y servicios realizados con personas o entidades vinculadas en las
  que la entidad no residente añade un valor económico escaso o nulo. -/
  | operacionesVinculadasConValorEscaso
  /-- i) Actividades crediticias, financieras, aseguradoras y de prestación de servicios realizadas,
  directa o indirectamente, con personas o entidades residentes en territorio español y vinculadas,
  en cuanto determinen gastos fiscalmente deducibles en ellas. -/
  | actividadesConResidentesVinculados
  deriving Repr, DecidableEq

/-- [LIRPF 91.3] Las nueve fuentes de renta del apartado 3, en el orden de sus letras. -/
def fuentesDelApartado3 : List FuenteRenta91 :=
  [.inmuebles, .participacionYCesionDeCapitales, .capitalizacionYSeguro,
   .propiedadIndustrialIntelectualYOtros, .transmisionDeBienesYDerechos,
   .instrumentosFinancierosDerivados, .actividadesDeSegurosYCrediticias,
   .operacionesVinculadasConValorEscaso, .actividadesConResidentesVinculados]

/-- [LIRPF 91.3] El apartado 3 enumera nueve letras. -/
theorem las_fuentes_del_apartado_3_son_nueve : fuentesDelApartado3.length = 9 := by decide

/-- [LIRPF 91.3] Toda fuente de renta del apartado 3 figura en la lista de sus letras. -/
theorem toda_fuente_esta_en_la_lista (f : FuenteRenta91) : f ∈ fuentesDelApartado3 := by
  cases f <;> decide

/-- [LIRPF 91.3] Renta positiva de una fuente con las circunstancias que el apartado 3 y sus letras
toman en consideración. Un campo en `false` significa que no concurre la circunstancia. -/
structure RentaFuente91 where
  /-- Letra del apartado 3 que califica la renta. -/
  fuente : FuenteRenta91
  /-- Importe de la renta positiva en céntimos. -/
  importe : Centimos
  /-- [LIRPF 91.3.a] el inmueble está afecto a una actividad económica (propia o de la entidad del grupo a
  la que se cede en uso). -/
  afectoAActividadEconomica : Bool := false
  /-- [LIRPF 91.3.b] el activo financiero es uno de los excluidos por los ordinales 1.º a 4.º. -/
  activoFinancieroExcluido : Bool := false
  /-- [LIRPF 91.3.b] párrafo final: la cesión a terceros de capitales propios se entiende realizada por
  actividades crediticias y financieras de la letra i) (grupo del art. 42 del Código de Comercio e
  ingresos del cesionario en al menos el 85 % de actividades económicas). -/
  cesionDeCapitalesPropiosQueEsActividadCrediticia : Bool := false
  /-- [LIRPF 91.3.c] la operación de capitalización o seguro tiene como beneficiaria a la propia entidad. -/
  beneficiariaEsLaPropiaEntidad : Bool := false
  /-- [LIRPF 91.3.d] la renta procede de derechos de imagen que deben imputarse conforme al art. 92. -/
  derechosDeImagenImputablesPorEl92 : Bool := false
  /-- [LIRPF 91.3.f] el derivado está designado para cubrir un riesgo específicamente identificado derivado
  de una actividad económica. -/
  cubreRiesgoDeActividadEconomica : Bool := false
  /-- [LIRPF 91.3.g] la renta se obtiene en el ejercicio de actividades económicas. -/
  obtenidaEnActividadEconomica : Bool := false
  /-- [LIRPF 91.3.h] la entidad no residente añade un valor económico escaso o nulo. -/
  valorEconomicoEscasoONulo : Bool := false
  /-- [LIRPF 91.3.i] al menos dos tercios de los ingresos proceden de operaciones con personas o entidades
  no vinculadas. -/
  dosTerciosDeIngresosDeNoVinculados : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 91.3.b] La renta de la cesión a terceros de capitales propios se entiende procedente de
las actividades crediticias y financieras de la letra i) cuando el cedente y el cesionario pertenecen
al mismo grupo y los ingresos del cesionario proceden en al menos el 85 % de actividades
económicas. -/
def RentaFuente91.fuenteEfectiva (r : RentaFuente91) : FuenteRenta91 :=
  if r.fuente == .participacionYCesionDeCapitales && r.cesionDeCapitalesPropiosQueEsActividadCrediticia
  then .actividadesConResidentesVinculados
  else r.fuente

/-- [LIRPF 91.3] ¿La renta de esta fuente resulta imputable? Aplica las exclusiones que cada letra
contiene. -/
def RentaFuente91.esImputable (r : RentaFuente91) : Bool :=
  match r.fuenteEfectiva with
  | .inmuebles => !r.afectoAActividadEconomica
  | .participacionYCesionDeCapitales => !r.activoFinancieroExcluido
  | .capitalizacionYSeguro => r.beneficiariaEsLaPropiaEntidad
  | .propiedadIndustrialIntelectualYOtros => !r.derechosDeImagenImputablesPorEl92
  | .transmisionDeBienesYDerechos => true
  | .instrumentosFinancierosDerivados => !r.cubreRiesgoDeActividadEconomica
  | .actividadesDeSegurosYCrediticias => !r.obtenidaEnActividadEconomica
  | .operacionesVinculadasConValorEscaso => r.valorEconomicoEscasoONulo
  | .actividadesConResidentesVinculados => !r.dosTerciosDeIngresosDeNoVinculados

example : ({ fuente := .inmuebles, importe := euros 1000 } : RentaFuente91).esImputable = true := by
  decide
example : ({ fuente := .inmuebles, importe := (euros 1000), afectoAActividadEconomica := true } :
    RentaFuente91).esImputable = false := by decide
example : ({ fuente := .instrumentosFinancierosDerivados, importe := (euros 500), cubreRiesgoDeActividadEconomica := true } :
      RentaFuente91).esImputable = false := by decide
example : ({ fuente := .propiedadIndustrialIntelectualYOtros, importe := (euros 500), derechosDeImagenImputablesPorEl92 := true } :
      RentaFuente91).esImputable = false := by decide
example : ({ fuente := .actividadesConResidentesVinculados, importe := (euros 500), dosTerciosDeIngresosDeNoVinculados := true } :
      RentaFuente91).esImputable = false := by decide
example : ({ fuente := .capitalizacionYSeguro, importe := (euros 500), beneficiariaEsLaPropiaEntidad := true } :
      RentaFuente91).esImputable = true := by decide
example : ({ fuente := .participacionYCesionDeCapitales, importe := (euros 500), cesionDeCapitalesPropiosQueEsActividadCrediticia := true } :
      RentaFuente91).fuenteEfectiva = .actividadesConResidentesVinculados := by decide

/-- [LIRPF 91.3.a] El inmueble afecto a una actividad económica no genera renta imputable. -/
theorem un_inmueble_afecto_no_se_imputa (importe : Centimos) :
    ({ fuente := .inmuebles, importe := importe, afectoAActividadEconomica := true } :
      RentaFuente91).esImputable = false := by
  simp [RentaFuente91.esImputable, RentaFuente91.fuenteEfectiva]

/-- [LIRPF 91.3.d] La renta de derechos de imagen que se imputa por el art. 92 no se imputa además
por el art. 91: una misma renta no se grava dos veces por las dos reglas. -/
theorem los_derechos_de_imagen_del_92_no_se_imputan_por_el_91 (importe : Centimos) :
    ({ fuente := .propiedadIndustrialIntelectualYOtros, importe := importe,
       derechosDeImagenImputablesPorEl92 := true } : RentaFuente91).esImputable = false := by
  simp [RentaFuente91.esImputable, RentaFuente91.fuenteEfectiva]

/-- [LIRPF 91.3.i] La renta de la letra i) no se imputa cuando al menos dos tercios de los ingresos
proceden de operaciones con no vinculados. -/
theorem la_letra_i_no_se_imputa_con_dos_tercios_de_no_vinculados (importe : Centimos) :
    ({ fuente := .actividadesConResidentesVinculados, importe := importe,
       dosTerciosDeIngresosDeNoVinculados := true } : RentaFuente91).esImputable = false := by
  simp [RentaFuente91.esImputable, RentaFuente91.fuenteEfectiva]

/-- [LIRPF 91.3.b] La cesión de capitales propios que es actividad crediticia se enjuicia con las
reglas de la letra i) y no con las de la letra b). -/
theorem la_cesion_de_capitales_propios_se_enjuicia_como_letra_i (importe : Centimos) :
    ({ fuente := .participacionYCesionDeCapitales, importe := importe,
       cesionDeCapitalesPropiosQueEsActividadCrediticia := true,
       dosTerciosDeIngresosDeNoVinculados := true } : RentaFuente91).esImputable = false := by
  simp [RentaFuente91.esImputable, RentaFuente91.fuenteEfectiva]

/-! ## La entidad no residente y la imputación (arts. 91.1, 91.2 y 91.4) -/

/-- [LIRPF 91.14] Residencia de la entidad no residente a efectos de la exclusión del apartado 14. -/
inductive Residencia91 where
  /-- Residente en otro Estado miembro de la Unión Europea. -/
  | otroEstadoMiembroUE
  /-- Residente en un Estado que forma parte del Acuerdo del Espacio Económico Europeo. -/
  | estadoDelEEE
  /-- Residente en cualquier otro Estado. -/
  | tercerEstado
  deriving Repr, DecidableEq

/-- [LIRPF 91.12] Presunciones aplicables cuando la entidad participada reside en un país o
territorio calificado como jurisdicción no cooperativa. Las tres admiten prueba en contrario. -/
structure Presunciones91 where
  /-- La entidad participada reside en una jurisdicción no cooperativa. -/
  jurisdiccionNoCooperativa : Bool
  /-- [LIRPF 91.12.a] se ha destruido la presunción de que concurre la letra b) del apartado 1. -/
  pruebaEnContrarioDeLaTributacion : Bool := false
  /-- [LIRPF 91.12.b] se ha destruido la presunción de que las rentas reúnen las características del
  apartado 3. -/
  pruebaEnContrarioDeLasRentasDelApartado3 : Bool := false
  /-- [LIRPF 91.12.c] se ha destruido la presunción de que la renta es el 15 % del valor de adquisición. -/
  pruebaEnContrarioDeLaRentaPresunta : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 91.12.a] Se presume que concurre la letra b) del apartado 1: tributación inferior al 75 %. -/
def Presunciones91.sePresumeLaLetraB (p : Presunciones91) : Bool :=
  p.jurisdiccionNoCooperativa && !p.pruebaEnContrarioDeLaTributacion

/-- [LIRPF 91.12.b] Se presume que las rentas reúnen las características del apartado 3. -/
def Presunciones91.sePresumenRentasDelApartado3 (p : Presunciones91) : Bool :=
  p.jurisdiccionNoCooperativa && !p.pruebaEnContrarioDeLasRentasDelApartado3

/-- [LIRPF 91.12.c] Se presume que la renta obtenida es el 15 % del valor de adquisición. -/
def Presunciones91.sePresumeLaRenta (p : Presunciones91) : Bool :=
  p.jurisdiccionNoCooperativa && !p.pruebaEnContrarioDeLaRentaPresunta

/-- [LIRPF 91.12.c] Renta presunta: el 15 % del valor de adquisición de la participación. -/
def rentaPresunta91 (valorDeAdquisicion : Centimos) : Centimos :=
  aplicarPorcentaje valorDeAdquisicion 15

/-- [LIRPF 91.12.a] Las tres presunciones del apartado 12 exigen la residencia en jurisdicción no
cooperativa: fuera de ella no hay presunción que destruir. -/
theorem sin_jurisdiccion_no_cooperativa_no_hay_presuncion (p : Presunciones91)
    (h : p.jurisdiccionNoCooperativa = false) :
    p.sePresumeLaLetraB = false ∧ p.sePresumenRentasDelApartado3 = false ∧
      p.sePresumeLaRenta = false := by
  simp [Presunciones91.sePresumeLaLetraB, Presunciones91.sePresumenRentasDelApartado3,
    Presunciones91.sePresumeLaRenta, h]

/-- [LIRPF 91.12] Cualquiera de las tres presunciones se destruye con prueba en contrario. -/
theorem la_prueba_en_contrario_destruye_la_presuncion (p : Presunciones91)
    (hj : p.jurisdiccionNoCooperativa = true) (ha : p.pruebaEnContrarioDeLaTributacion = true)
    (hb : p.pruebaEnContrarioDeLasRentasDelApartado3 = true)
    (hc : p.pruebaEnContrarioDeLaRentaPresunta = true) :
    p.sePresumeLaLetraB = false ∧ p.sePresumenRentasDelApartado3 = false ∧
      p.sePresumeLaRenta = false := by
  simp [Presunciones91.sePresumeLaLetraB, Presunciones91.sePresumenRentasDelApartado3,
    Presunciones91.sePresumeLaRenta, hj, ha, hb, hc]

example : rentaPresunta91 (euros 20000) = euros 3000 := by decide
example : (⟨true, false, false, false⟩ : Presunciones91).sePresumeLaLetraB = true := by decide
example : (⟨true, true, false, false⟩ : Presunciones91).sePresumeLaLetraB = false := by decide

/-- [LIRPF 91] Datos de la entidad no residente y del contribuyente que el artículo 91 toma en
consideración. -/
structure Entidad91 where
  /-- [LIRPF 91.1.a] Participación del contribuyente y de las personas y entidades que se agregan. -/
  participacion : Participacion91
  /-- [LIRPF 91.1.b] Importe satisfecho por gravamen de naturaleza idéntica o análoga al Impuesto
  sobre Sociedades por la parte de renta imputable. -/
  satisfechoEnElExtranjero : Centimos
  /-- [LIRPF 91.1.b] Importe que hubiera correspondido de acuerdo con las normas españolas. -/
  cuotaQueHubieraCorrespondidoEnEspana : Centimos
  /-- [LIRPF 91.2] Organización de medios materiales y personales. -/
  medios : Medios91
  /-- [LIRPF 91.7] Renta total de la entidad según la base imponible calculada con las normas del
  Impuesto sobre Sociedades. -/
  rentaTotalDeclarada : Centimos
  /-- [LIRPF 91.3] Rentas positivas de las fuentes del apartado 3. -/
  rentas : List RentaFuente91
  /-- [LIRPF 91.12.c] Valor de adquisición de la participación, base de la renta presunta. -/
  valorDeAdquisicionDeLaParticipacion : Centimos
  /-- [LIRPF 91.12] Presunciones de la jurisdicción no cooperativa. -/
  presunciones : Presunciones91
  /-- [LIRPF 91.14] Residencia de la entidad. -/
  residencia : Residencia91
  /-- [LIRPF 91.14] El contribuyente acredita que la entidad realiza actividades económicas. -/
  acreditaActividadesEconomicas : Bool
  /-- [LIRPF 91.14] La entidad es una institución de inversión colectiva regulada en la Directiva
  2009/65/CE, distinta de las previstas en el art. 95. -/
  esIICDeLaDirectiva2009_65 : Bool
  /-- [LIRPF 91.14] La institución está constituida y domiciliada en un Estado miembro de la Unión
  Europea. -/
  constituidaYDomiciliadaEnLaUnionEuropea : Bool
  /-- [LIRPF 91.14] La institución de inversión colectiva es distinta de las previstas en el art. 95
  (es decir, no está constituida en un paraíso fiscal). -/
  noEsLaIICDelArt95 : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 91.1.b] [LIRPF 91.12.a] Concurre la letra b) del apartado 1: por la tributación efectiva
o por la presunción de la jurisdicción no cooperativa. -/
def Entidad91.cumpleLaLetraB (e : Entidad91) : Bool :=
  tributacionInferiorAl75 e.satisfechoEnElExtranjero e.cuotaQueHubieraCorrespondidoEnEspana ||
    e.presunciones.sePresumeLaLetraB

/-- [LIRPF 91.1] Concurren las circunstancias de las letras a) y b) del apartado 1. -/
def Entidad91.cumpleElApartado1 (e : Entidad91) : Bool :=
  e.participacion.alcanzaElUmbral && e.cumpleLaLetraB

/-- [LIRPF 91.14] La entidad reside en un Estado miembro de la Unión Europea o del Espacio Económico
Europeo. -/
def Entidad91.resideEnLaUnionEuropeaOEnElEEE (e : Entidad91) : Bool :=
  match e.residencia with
  | .otroEstadoMiembroUE => true
  | .estadoDelEEE => true
  | .tercerEstado => false

/-- [LIRPF 91.14] Rama de instituciones de inversión colectiva de la Directiva 2009/65/CE, distintas
de las del art. 95, constituidas y domiciliadas en un Estado miembro de la Unión Europea. -/
def Entidad91.esIICExcluible (c : Criterios) (e : Entidad91) : Bool :=
  e.esIICDeLaDirectiva2009_65 && e.noEsLaIICDelArt95 &&
    (e.constituidaYDomiciliadaEnLaUnionEuropea ||
      (e.residencia == .estadoDelEEE && !c.ramaIICDel914ExigeDomicilioEnLaUE))

/-- [LIRPF 91.14] ¿Queda excluida la entidad del artículo 91? Sí cuando es residente en otro Estado
miembro de la Unión Europea o del Espacio Económico Europeo y acredita actividades económicas o es
una institución de inversión colectiva de la Directiva 2009/65/CE. -/
def Entidad91.excluidaPorElApartado14 (c : Criterios) (e : Entidad91) : Bool :=
  e.resideEnLaUnionEuropeaOEnElEEE && (e.acreditaActividadesEconomicas || e.esIICExcluible c)

/-- [LIRPF 91.12.c] Renta total a efectos del artículo: la de la entidad o, si se presume la renta
del apartado 12 y no se ha destruido la presunción, el 15 % del valor de adquisición. -/
def Entidad91.rentaTotal (e : Entidad91) : Centimos :=
  if e.presunciones.sePresumeLaRenta then
    rentaPresunta91 e.valorDeAdquisicionDeLaParticipacion
  else e.rentaTotalDeclarada

/-- [LIRPF 91.3] Rentas del apartado 3 que resultan imputables por no concurrir las exclusiones de
sus letras. -/
def Entidad91.rentasDelApartado3 (e : Entidad91) : List RentaFuente91 :=
  e.rentas.filter (fun r => r.esImputable)

/-- [LIRPF 91.3] Suma de las rentas del apartado 3 que resultan imputables. -/
def Entidad91.sumaDelApartado3 (e : Entidad91) : Centimos :=
  sumaDeImportes (e.rentasDelApartado3.map (fun r => r.importe))

/-- [LIRPF 91.4] La suma de las rentas del apartado 3 es inferior al 15 % de la renta total. -/
def sumaInferiorAl15PorCiento (suma rentaTotal : Centimos) : Bool :=
  suma * 100 < rentaTotal * 15

/-- [LIRPF 91.4] Rentas del apartado 3 que se imputan tras la exclusión del 15 %: cuando la suma es
inferior al 15 % de la renta total, solo se imputan las de la letra i). -/
def Entidad91.rentasImputables (e : Entidad91) : List RentaFuente91 :=
  let delApartado3 := e.rentasDelApartado3
  if sumaInferiorAl15PorCiento (sumaDeImportes (delApartado3.map (fun r => r.importe))) e.rentaTotal
  then delApartado3.filter (fun r => r.fuenteEfectiva == .actividadesConResidentesVinculados)
  else delApartado3

/-- [LIRPF 91.3] [LIRPF 91.12.b] Renta positiva del apartado 3 que resulta imputable. Si la
presunción de la letra b) del apartado 12 no se ha destruido, toda la renta total de la entidad es
renta del apartado 3. -/
def Entidad91.rentaDelApartado3Imputable (e : Entidad91) : Centimos :=
  if e.presunciones.sePresumenRentasDelApartado3 then e.rentaTotal
  else
    let delApartado3 := e.rentasDelApartado3
    let suma := sumaDeImportes (delApartado3.map (fun r => r.importe))
    if sumaInferiorAl15PorCiento suma e.rentaTotal then
      sumaDeImportes ((delApartado3.filter (fun r =>
        r.fuenteEfectiva == .actividadesConResidentesVinculados)).map (fun r => r.importe))
    else suma

/-- [LIRPF 91.6] Ejercicio social de la entidad no residente: fecha de cierre y duración en meses. -/
structure EjercicioSocial where
  /-- Fecha de cierre del ejercicio social. -/
  cierre : Fecha
  /-- Duración del ejercicio social en meses. -/
  meses : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 91.6] El ejercicio social no puede entenderse de duración superior a 12 meses. -/
def EjercicioSocial.mesesComputables (j : EjercicioSocial) : Nat :=
  min j.meses 12

/-- [LIRPF 91.6] La imputación se realiza en el período impositivo que comprende el día de cierre
del ejercicio social. -/
def EjercicioSocial.periodoDeImputacion (j : EjercicioSocial) : Nat := j.cierre.anio

/-- [LIRPF 91.6] El ejercicio social computa como máximo doce meses. -/
theorem el_ejercicio_social_no_supera_doce_meses (j : EjercicioSocial) :
    j.mesesComputables ≤ 12 := Nat.min_le_right _ _

/-- [LIRPF 91.6] Un ejercicio social de veinticuatro meses computa como uno de doce. -/
theorem un_ejercicio_largo_computa_como_uno_anual (j : EjercicioSocial) (h : 12 ≤ j.meses) :
    j.mesesComputables = 12 := Nat.min_eq_right h

example : (⟨⟨2026, 6, 30⟩, 12⟩ : EjercicioSocial).periodoDeImputacion = 2026 := by decide
example : (⟨⟨2026, 6, 30⟩, 18⟩ : EjercicioSocial).mesesComputables = 12 := by decide
example : (⟨⟨2026, 6, 30⟩, 6⟩ : EjercicioSocial).mesesComputables = 6 := by decide

/-- [LIRPF 91.7] Tipo de cambio vigente al cierre del ejercicio social: el importe en divisa se
convierte con el tipo expresado en puntos básicos (`10000` = paridad). -/
def importeAlTipoDeCambioDelCierre (importeEnDivisa tipoDeCambio : Centimos) : Centimos :=
  aplicarPB importeEnDivisa tipoDeCambio

/-- [LIRPF 91.7] A la paridad el importe no se altera. -/
theorem a_la_paridad_el_importe_no_cambia (importe : Nat) :
    importeAlTipoDeCambioDelCierre importe 10000 = importe := by
  simp [importeAlTipoDeCambioDelCierre, aplicarPB]

/-- [LIRPF 91] Modo de imputación del artículo 91. -/
inductive Imputacion91 where
  /-- No procede imputación: no concurren los requisitos del apartado 1 o la entidad está excluida
  por el apartado 14. -/
  | ninguna
  /-- Imputación de la renta total de la entidad (apartado 2). -/
  | rentaTotal (importe : Centimos)
  /-- Imputación de las rentas del apartado 3 (apartado 3, con la exclusión del apartado 4). -/
  | porFuentes (importe : Centimos)
  deriving Repr, DecidableEq

/-- [LIRPF 91] Importe que se imputa en cada modo. -/
def Imputacion91.importe : Imputacion91 → Centimos
  | .ninguna => 0
  | .rentaTotal i => i
  | .porFuentes i => i

/-- [LIRPF 91.5] [LIRPF 91.7] Importe a imputar: la renta en proporción a la participación, sin que
en ningún caso supere la renta total de la entidad. -/
def importeSegunParticipacion (e : Entidad91) (renta : Centimos) : Centimos :=
  minCentimos (aplicarPB renta e.participacion.proporcionDeImputacion) e.rentaTotal

/-- [LIRPF 91] Imputación que procede según el artículo 91. -/
def imputacion91 (c : Criterios) (e : Entidad91) : Imputacion91 :=
  if !e.cumpleElApartado1 then .ninguna
  else if e.excluidaPorElApartado14 c then .ninguna
  else if e.medios.imputaLaRentaTotal then
    .rentaTotal (importeSegunParticipacion e e.rentaTotal)
  else .porFuentes (importeSegunParticipacion e e.rentaDelApartado3Imputable)

/-- [LIRPF 91] Importe de la renta positiva que se imputa en la base imponible. -/
def importeImputable91 (c : Criterios) (e : Entidad91) : Centimos :=
  (imputacion91 c e).importe

/-- [LIRPF 91.5] Las rentas de los apartados 2 y 3 se imputan en la base imponible general, de
acuerdo con el art. 45. -/
def claseDeBase91 : ClaseRenta := .general

/-- [LIRPF 91.5] La clase de renta de la imputación del art. 91 no depende de los datos de la
entidad: es siempre la base general. -/
theorem la_imputacion_va_a_la_base_general : claseDeBase91 = ClaseRenta.general := rfl

/-! ## La exclusión del 15 % y los límites del importe (arts. 91.4, 91.5 y 91.7) -/

/-- [LIRPF 91.4] La exclusión exige que la suma sea inferior al 15 % de la renta total. -/
theorem sumaInferiorAl15PorCiento_iff (suma rentaTotal : Nat) :
    sumaInferiorAl15PorCiento suma rentaTotal = true ↔ suma * 100 < rentaTotal * 15 := by
  simp [sumaInferiorAl15PorCiento]

/-- [LIRPF 91.4] Cuando la suma alcanza el 15 % de la renta total no hay exclusión. -/
theorem la_exclusion_del_15_exige_que_la_suma_sea_inferior (suma rentaTotal : Nat)
    (h : ¬ suma * 100 < rentaTotal * 15) :
    sumaInferiorAl15PorCiento suma rentaTotal = false := by
  rw [Bool.eq_false_iff]
  intro hc
  exact h ((sumaInferiorAl15PorCiento_iff suma rentaTotal).1 hc)

/-- [LIRPF 91.4] Si toda la renta de la entidad es renta del apartado 3, la suma nunca es inferior
al 15 % de la renta total y la exclusión no se aplica. -/
theorem no_se_excluye_si_toda_la_renta_es_del_apartado_3 (rentaTotal : Nat) :
    sumaInferiorAl15PorCiento rentaTotal rentaTotal = false := by
  rw [Bool.eq_false_iff]
  intro hc
  have h : rentaTotal * 100 < rentaTotal * 15 :=
    (sumaInferiorAl15PorCiento_iff rentaTotal rentaTotal).1 hc
  omega

/-- [LIRPF 91.4] El umbral del 15 % opera sobre la renta total y no sobre los ingresos totales: el
texto vigente no contiene ningún umbral referido a los ingresos. -/
theorem el_umbral_se_mide_sobre_la_renta_total (suma rentaTotal : Nat)
    (h : sumaInferiorAl15PorCiento suma rentaTotal = true) :
    suma * 100 < rentaTotal * 15 :=
  (sumaInferiorAl15PorCiento_iff suma rentaTotal).1 h

/-- [LIRPF 91.12.b] Si no se destruye la presunción de que las rentas reúnen las características del
apartado 3, se imputa la renta total de la entidad: la exclusión del 15 % no puede actuar. -/
theorem la_presuncion_del_apartado_12_b_impide_la_exclusion (e : Entidad91)
    (h : e.presunciones.sePresumenRentasDelApartado3 = true) :
    e.rentaDelApartado3Imputable = e.rentaTotal := by
  simp [Entidad91.rentaDelApartado3Imputable, h]

/-- [LIRPF 91.7] En ningún caso se imputa una cantidad superior a la renta total de la entidad. -/
theorem el_importe_no_supera_la_renta_total (e : Entidad91) (renta : Nat) :
    importeSegunParticipacion e renta ≤ e.rentaTotal := by
  simp only [importeSegunParticipacion]
  exact minCentimos_le_derecha _ _

/-- [LIRPF 91.5] La proporción de imputación se aplica a la renta y el importe resultante es el
producto de la renta por la participación en los resultados. -/
theorem el_importe_es_proporcional_a_la_participacion_en_resultados (e : Entidad91) (renta p : Nat)
    (h : e.participacion.enResultados = some p) (hcap : aplicarPB renta p ≤ e.rentaTotal) :
    importeSegunParticipacion e renta = aplicarPB renta p := by
  simp [importeSegunParticipacion, Participacion91.proporcionDeImputacion, h,
    minCentimos_eq_izquierda _ _ hcap]

/-- [LIRPF 91.5] Quien solo alcanza el umbral con la participación de sus vinculadas y no participa
en los resultados no imputa nada: el umbral se mide sobre la participación agregada, pero el importe
sobre la del contribuyente. -/
theorem sin_participacion_propia_no_hay_importe (e : Entidad91) (renta : Nat)
    (h : e.participacion.enResultados = none) (h0 : e.participacion.propia = 0) :
    importeSegunParticipacion e renta = 0 := by
  have hpb : e.participacion.proporcionDeImputacion = 0 := by
    simp [Participacion91.proporcionDeImputacion, h, h0]
  have hcero : aplicarPB renta 0 = 0 := aplicarPB_cero renta
  simp [importeSegunParticipacion, hpb, hcero, minCentimos_eq_izquierda]

/-- [LIRPF 91.1] Sin la participación del 50 % agregado no hay imputación, aunque la entidad resida en
una jurisdicción no cooperativa: el apartado 12.a presume la letra b) del apartado 1 y no la letra
a). -/
theorem la_jurisdiccion_no_cooperativa_no_presume_la_participacion (c : Criterios) (e : Entidad91)
    (h : e.participacion.agregada < 5000) : imputacion91 c e = .ninguna := by
  have hpa : e.participacion.alcanzaElUmbral = false := no_se_alcanza_el_umbral _ h
  simp [imputacion91, Entidad91.cumpleElApartado1, hpa]

/-- [LIRPF 91.14] Si la entidad está excluida por el apartado 14 no hay imputación. -/
theorem la_exclusion_del_apartado_14_impide_la_imputacion (c : Criterios) (e : Entidad91)
    (h1 : e.cumpleElApartado1 = true) (h14 : e.excluidaPorElApartado14 c = true) :
    imputacion91 c e = .ninguna := by
  simp [imputacion91, h1, h14]

/-- [LIRPF 91.2] [LIRPF 91.3] Cuando la entidad no dispone de organización de medios materiales y
personales se imputa la renta total y no las rentas del apartado 3: el apartado 2 prevalece sobre el
apartado 3. -/
theorem la_renta_total_prevalece_sobre_las_fuentes (c : Criterios) (e : Entidad91)
    (h1 : e.cumpleElApartado1 = true) (h14 : e.excluidaPorElApartado14 c = false)
    (h2 : e.medios.imputaLaRentaTotal = true) :
    imputacion91 c e = .rentaTotal (importeSegunParticipacion e e.rentaTotal) := by
  simp [imputacion91, h1, h14, h2]

/-- [LIRPF 91.2] La excepción de los medios de otra entidad del grupo descarta la imputación de la
renta total y devuelve la imputación por fuentes. -/
theorem los_medios_del_grupo_devuelven_la_imputacion_por_fuentes (c : Criterios) (e : Entidad91)
    (h1 : e.cumpleElApartado1 = true) (h14 : e.excluidaPorElApartado14 c = false)
    (hg : e.medios.deOtraEntidadDelGrupo = true) :
    imputacion91 c e = .porFuentes (importeSegunParticipacion e e.rentaDelApartado3Imputable) := by
  have hm : e.medios.imputaLaRentaTotal = false := los_medios_del_grupo_excluyen_la_renta_total _ hg
  simp [imputacion91, h1, h14, hm]

/-! ## Dividendo, deducción y remisión (arts. 91.8, 91.9 y 91.10) -/

/-- [LIRPF 91.8] Parte del dividendo que no se integra en la base imponible por corresponder a la
renta positiva ya imputada. -/
def parteNoIntegrable91 (dividendo rentaImputada : Centimos) : Centimos :=
  minCentimos dividendo rentaImputada

/-- [LIRPF 91.8] Parte del dividendo que se integra: la que excede de la renta positiva imputada. -/
def parteIntegrable91 (dividendo rentaImputada : Centimos) : Centimos :=
  dividendo - parteNoIntegrable91 dividendo rentaImputada

example : parteNoIntegrable91 (euros 3000) (euros 5000) = euros 3000 := by decide
example : parteIntegrable91 (euros 3000) (euros 5000) = 0 := by decide
example : parteNoIntegrable91 (euros 8000) (euros 5000) = euros 5000 := by decide
example : parteIntegrable91 (euros 8000) (euros 5000) = euros 3000 := by decide

/-- [LIRPF 91.8] El dividendo se reparte sin exceso ni defecto entre la parte no integrable y la
integrable. -/
theorem el_dividendo_se_reparte_entre_las_dos_partes (dividendo rentaImputada : Nat) :
    parteNoIntegrable91 dividendo rentaImputada + parteIntegrable91 dividendo rentaImputada =
      dividendo :=
  minCentimos_mas_resto dividendo rentaImputada

/-- [LIRPF 91.8] Sin renta imputada no hay parte no integrable. -/
theorem sin_renta_imputada_el_dividendo_se_integra_entero (dividendo : Nat) :
    parteNoIntegrable91 dividendo 0 = 0 := by
  by_cases h : dividendo ≤ 0
  · rw [parteNoIntegrable91, minCentimos_eq_izquierda dividendo 0 h]
    exact Nat.le_antisymm h (Nat.zero_le dividendo)
  · rw [parteNoIntegrable91, minCentimos_eq_derecha dividendo 0 h]

/-- [LIRPF 91.8] La parte no integrable nunca supera la renta positiva imputada. -/
theorem la_parte_no_integrable_no_supera_la_renta_imputada (dividendo rentaImputada : Nat) :
    parteNoIntegrable91 dividendo rentaImputada ≤ rentaImputada := by
  by_cases h : dividendo ≤ rentaImputada
  · rw [parteNoIntegrable91, minCentimos_eq_izquierda dividendo rentaImputada h]
    exact h
  · rw [parteNoIntegrable91, minCentimos_eq_derecha dividendo rentaImputada h]
    exact Nat.le_refl rentaImputada

/-- [LIRPF 91.8] Una misma renta positiva solo puede ser objeto de imputación una vez. -/
def imputacionUnica (veces : Nat) : Bool :=
  veces ≤ 1

/-- [LIRPF 91.8] Imputar dos veces la misma renta incumple la regla de la imputación única. -/
theorem dos_imputaciones_de_la_misma_renta_son_improcedentes (veces : Nat) (h : 1 < veces) :
    imputacionUnica veces = false := by
  rw [Bool.eq_false_iff]
  intro hc
  have h2 : veces ≤ 1 := of_decide_eq_true (by simpa [imputacionUnica] using hc)
  exact Nat.not_le_of_gt h h2

/-- [LIRPF 91.9] Deducción de la cuota líquida por el impuesto satisfecho en el extranjero por la
distribución de dividendos, limitada a la cuota íntegra de la renta imputada y nula cuando el
impuesto se satisface en una jurisdicción no cooperativa. -/
def deduccion91 (impuestoExtranjero cuotaIntegraDeLaRentaImputada : Centimos)
    (jurisdiccionNoCooperativa : Bool) : Centimos :=
  if jurisdiccionNoCooperativa then 0
  else minCentimos impuestoExtranjero cuotaIntegraDeLaRentaImputada

example : deduccion91 (euros 1200) (euros 1000) false = euros 1000 := by decide
example : deduccion91 (euros 1200) (euros 1000) true = 0 := by decide
example : deduccion91 (euros 800) (euros 1000) false = euros 800 := by decide

/-- [LIRPF 91.9] La deducción no puede exceder de la cuota íntegra que corresponda en España por la
renta positiva incluida en la base imponible. -/
theorem la_deduccion_no_supera_la_cuota_integra (impuestoExtranjero cuotaIntegra : Nat)
    (noCooperativa : Bool) : deduccion91 impuestoExtranjero cuotaIntegra noCooperativa ≤ cuotaIntegra := by
  cases noCooperativa with
  | false =>
    simp only [deduccion91, Bool.false_eq_true, ite_false]
    exact minCentimos_le_derecha _ _
  | true => simp [deduccion91]

/-- [LIRPF 91.9] En ningún caso se deducen los impuestos satisfechos en jurisdicciones no
cooperativas. -/
theorem en_jurisdiccion_no_cooperativa_no_hay_deduccion (impuestoExtranjero cuotaIntegra : Nat) :
    deduccion91 impuestoExtranjero cuotaIntegra true = 0 := by
  simp [deduccion91]

/-- [LIRPF 91.10] Los beneficios sociales a los que se refiere la disposición transitoria décima de la
Ley del Impuesto sobre Sociedades son los correspondientes a la renta positiva imputada. -/
def beneficiosSocialesDT10 (rentaImputada : Centimos) : Centimos := rentaImputada

/-- [LIRPF 91.10] Renta derivada de la transmisión de la participación, con el ajuste que resulta de
la letra a) del apartado 2 de la disposición transitoria décima de la Ley del Impuesto sobre
Sociedades, que se recibe como dato. -/
def rentaPorTransmisionDeLaParticipacion (valorDeTransmision valorDeAdquisicion ajusteDT10 : Saldo) :
    Saldo :=
  valorDeTransmision - valorDeAdquisicion - ajusteDT10

/-- Restar un importe positivo no aumenta un saldo. -/
theorem restaDeEnteros_no_supera (x j : Int) (h : 0 ≤ j) : x - j ≤ x := by omega

/-- [LIRPF 91.10] El ajuste de la disposición transitoria reduce la renta de la transmisión: lo
imputado no se grava otra vez al transmitir la participación. -/
theorem el_ajuste_de_la_disposicion_transitoria_reduce_la_renta (valorDeTransmision valorDeAdquisicion
    ajusteDT10 : Int) (h : 0 ≤ ajusteDT10) :
    rentaPorTransmisionDeLaParticipacion valorDeTransmision valorDeAdquisicion ajusteDT10 ≤
      valorDeTransmision - valorDeAdquisicion := by
  have h0 : rentaPorTransmisionDeLaParticipacion valorDeTransmision valorDeAdquisicion ajusteDT10 =
      valorDeTransmision - valorDeAdquisicion - ajusteDT10 := rfl
  rw [h0]
  exact restaDeEnteros_no_supera _ _ h

/-! ## Datos que se presentan con la declaración (art. 91.11) -/

/-- [LIRPF 91.11] Datos relativos a la entidad no residente que se presentan con la declaración. -/
inductive Dato91 where
  /-- a) Nombre o razón social y lugar del domicilio social. -/
  | nombreYDomicilioSocial
  /-- b) Relación de administradores y lugar de su domicilio fiscal. -/
  | administradoresYDomicilioFiscal
  /-- c) El balance, la cuenta de pérdidas y ganancias y la memoria. -/
  | balanceCuentaDePerdidasYgananciasYMemoria
  /-- d) Importe de la renta positiva que deba ser objeto de imputación en la base imponible. -/
  | importeDeLaRentaPositiva
  /-- e) Justificación de los impuestos satisfechos respecto de la renta positiva imputable. -/
  | justificacionDeLosImpuestosSatisfechos
  deriving Repr, DecidableEq

/-- [LIRPF 91.11] Los cinco datos del apartado 11, en el orden de sus letras. -/
def datosDelApartado11 : List Dato91 :=
  [.nombreYDomicilioSocial, .administradoresYDomicilioFiscal,
   .balanceCuentaDePerdidasYgananciasYMemoria, .importeDeLaRentaPositiva,
   .justificacionDeLosImpuestosSatisfechos]

/-- [LIRPF 91.11] El apartado 11 exige cinco datos. -/
theorem se_presentan_cinco_datos : datosDelApartado11.length = 5 := by decide

/-- [LIRPF 91.11] Todos los datos del apartado 11 están en la lista que se presenta. -/
theorem todo_dato_del_apartado_11_se_presenta (d : Dato91) : d ∈ datosDelApartado11 := by
  cases d <;> decide

/-! ## El grupo de sociedades (art. 91.13) -/

/-- [LIRPF 91.13] Entidad a efectos del grupo de sociedades del art. 42 del Código de Comercio,
incluidas las entidades multigrupo y asociadas de la legislación mercantil. -/
structure EntidadDelGrupo where
  /-- Sociedad dependiente en el sentido del art. 42 del Código de Comercio. -/
  dependiente : Bool
  /-- Entidad multigrupo en los términos de la legislación mercantil. -/
  multigrupo : Bool
  /-- Entidad asociada en los términos de la legislación mercantil. -/
  asociada : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 91.13] ¿La entidad forma parte del grupo a efectos del art. 91? -/
def EntidadDelGrupo.perteneceAlGrupo (g : EntidadDelGrupo) : Bool :=
  g.dependiente || g.multigrupo || g.asociada

example : (⟨false, false, true⟩ : EntidadDelGrupo).perteneceAlGrupo = true := by decide
example : (⟨false, true, false⟩ : EntidadDelGrupo).perteneceAlGrupo = true := by decide
example : (⟨false, false, false⟩ : EntidadDelGrupo).perteneceAlGrupo = false := by decide

/-- [LIRPF 91.13] Una entidad asociada forma parte del grupo a efectos del art. 91 aunque no sea
dependiente: el apartado 13 extiende el grupo mercantil a las multigrupo y asociadas. -/
theorem una_asociada_pertenece_al_grupo (g : EntidadDelGrupo) (h : g.asociada = true) :
    g.perteneceAlGrupo = true := by
  simp [EntidadDelGrupo.perteneceAlGrupo, h]

/-- [LIRPF 91.13] Una entidad que no es dependiente, multigrupo ni asociada queda fuera del grupo. -/
theorem una_entidad_ajena_no_pertenece_al_grupo (g : EntidadDelGrupo)
    (h1 : g.dependiente = false) (h2 : g.multigrupo = false) (h3 : g.asociada = false) :
    g.perteneceAlGrupo = false := by
  simp [EntidadDelGrupo.perteneceAlGrupo, h1, h2, h3]

/-! ## Comprobaciones de la imputación del art. 91 -/

/-- [LIRPF 91] Entidad no residente de referencia: participación del 50 % —20 % propia y 30 % de una
entidad vinculada—, tributación efectiva del 25 % de la cuota española, medios propios, renta total de
100.000 euros y dos rentas del apartado 3 (un inmueble no afecto de 20.000 y una renta de la letra i)
de 3.000). -/
def entidadDeReferencia : Entidad91 :=
  { participacion := ⟨2000, 3000, 0, none⟩
    satisfechoEnElExtranjero := euros 2500
    cuotaQueHubieraCorrespondidoEnEspana := euros 10000
    medios := ⟨true, false, false⟩
    rentaTotalDeclarada := euros 100000
    rentas := [{ fuente := FuenteRenta91.inmuebles, importe := euros 20000 },
               { fuente := FuenteRenta91.actividadesConResidentesVinculados, importe := euros 3000 }]
    valorDeAdquisicionDeLaParticipacion := euros 50000
    presunciones := ⟨false, false, false, false⟩
    residencia := Residencia91.tercerEstado
    acreditaActividadesEconomicas := false
    esIICDeLaDirectiva2009_65 := false
    constituidaYDomiciliadaEnLaUnionEuropea := false
    noEsLaIICDelArt95 := false }

example : entidadDeReferencia.cumpleElApartado1 = true := by decide
example : entidadDeReferencia.rentasDelApartado3.length = 2 := by decide
example : entidadDeReferencia.sumaDelApartado3 = euros 23000 := by decide
example : entidadDeReferencia.rentaDelApartado3Imputable = euros 23000 := by decide
example : importeImputable91 {} entidadDeReferencia = euros 4600 := by decide

/-- [LIRPF 91.4] Con la misma entidad y una renta total de un millón de euros, la suma del apartado 3
(23.000) es inferior al 15 % de la renta total (150.000) y solo se imputa la renta de la letra i). -/
example : ({ entidadDeReferencia with rentaTotalDeclarada := euros 1000000 } :
    Entidad91).rentaDelApartado3Imputable = euros 3000 := by decide

/-- [LIRPF 91.5] En ese caso el importe es el 20 % de 3.000 euros. -/
example : importeImputable91 {} { entidadDeReferencia with rentaTotalDeclarada := euros 1000000 } =
    euros 600 := by decide

/-- [LIRPF 91.2] Sin medios propios y sin acreditar las excepciones del apartado 2 se imputa la renta
total: el 20 % de 100.000 euros. -/
example : importeImputable91 {} { entidadDeReferencia with medios := ⟨false, false, false⟩ } =
    euros 20000 := by decide

/-- [LIRPF 91.12.a] La residencia en jurisdicción no cooperativa presume la tributación insuficiente,
pero no la participación del 50 %: con el 30 % agregado no hay imputación. -/
example : importeImputable91 {} { entidadDeReferencia with participacion := ⟨1000, 2000, 0, none⟩, presunciones := ⟨true, false, false, false⟩ } =
    0 := by decide

/-- [LIRPF 91.14] La entidad residente en otro Estado miembro de la Unión Europea que acredita
actividades económicas queda excluida. -/
example : imputacion91 {} { entidadDeReferencia with residencia := Residencia91.otroEstadoMiembroUE, acreditaActividadesEconomicas := true } =
    Imputacion91.ninguna := by decide

/-- [LIRPF 91.14] Un fondo del Espacio Económico Europeo constituido y domiciliado fuera de la Unión
Europea no queda excluido con el criterio por defecto. -/
example : imputacion91 {} { entidadDeReferencia with residencia := Residencia91.estadoDelEEE, esIICDeLaDirectiva2009_65 := true, noEsLaIICDelArt95 := true } =
    Imputacion91.porFuentes (euros 4600) := by decide

/-- [LIRPF 91.14] Ese mismo fondo sí queda excluido si el criterio no exige el domicilio en la Unión
Europea. -/
example : imputacion91 ⟨false, true, false⟩ { entidadDeReferencia with residencia := Residencia91.estadoDelEEE, esIICDeLaDirectiva2009_65 := true, noEsLaIICDelArt95 := true } =
    Imputacion91.ninguna := by decide

/-- [LIRPF 91.12.b] Sin prueba en contrario de la presunción de la letra b) del apartado 12 se imputa
toda la renta total de la entidad. -/
theorem la_renta_presunta_es_el_quince_por_ciento (valorDeAdquisicion : Centimos) :
    rentaPresunta91 valorDeAdquisicion = aplicarPorcentaje valorDeAdquisicion 15 := rfl

/-- [LIRPF 91.12.c] Ejemplo de renta presunta: el 15 % de 50.000 euros es 7.500. -/
example : rentaPresunta91 (euros 50000) = euros 7500 := by decide

/-! ## Imputación por cesión de derechos de imagen (art. 92) -/

/-- [LIRPF 92.1] Circunstancias que deben concurrir para que proceda la imputación por cesión de
derechos de imagen. -/
structure CesionDeImagen92 where
  /-- [LIRPF 92.1.a] el contribuyente cedió el derecho a la explotación de su imagen o consintió o autorizó su
  utilización a otra persona o entidad, residente o no residente. -/
  haCedidoElDerechoALaImagen : Bool
  /-- [LIRPF 92.1.b] presta sus servicios a una persona o entidad en el ámbito de una relación laboral. -/
  prestaServiciosEnRelacionLaboral : Bool
  /-- [LIRPF 92.1.c] la persona o entidad con la que mantiene la relación laboral, o una vinculada en los
  términos del art. 16 de la Ley del Impuesto sobre Sociedades, obtuvo mediante actos concertados la
  cesión o autorización de la imagen. -/
  laEntidadObtuvoLaCesionPorActosConcertados : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 92.1] ¿Concurren las tres circunstancias del apartado 1? -/
def CesionDeImagen92.concurrenLasCircunstancias (c : CesionDeImagen92) : Bool :=
  c.haCedidoElDerechoALaImagen && c.prestaServiciosEnRelacionLaboral &&
    c.laEntidadObtuvoLaCesionPorActosConcertados

/-- [LIRPF 92.2] Los rendimientos del trabajo no son inferiores al 85 % de la suma de esos rendimientos
más la total contraprestación a cargo de la entidad. -/
def rendimientosAlcanzanEl85 (rendimientos contraprestacion : Centimos) : Bool :=
  (rendimientos + contraprestacion) * 85 ≤ rendimientos * 100

/-- [LIRPF 92.1] [LIRPF 92.2] [LIRPF 92.7] ¿Procede la imputación por cesión de derechos de imagen? -/
def procedeLaImputacion92 (datos : CesionDeImagen92) (rendimientos contraprestacion : Centimos)
    (convenioAtribuyeLaRentaAOtroEstado : Bool) : Bool :=
  datos.concurrenLasCircunstancias && !rendimientosAlcanzanEl85 rendimientos contraprestacion &&
    !convenioAtribuyeLaRentaAOtroEstado

example : ({ haCedidoElDerechoALaImagen := true, prestaServiciosEnRelacionLaboral := true, laEntidadObtuvoLaCesionPorActosConcertados := true } :
      CesionDeImagen92).concurrenLasCircunstancias = true := by decide
example : procedeLaImputacion92 ⟨true, true, true⟩ (euros 20000) (euros 10000) false = true := by decide
example : procedeLaImputacion92 ⟨true, true, true⟩ (euros 60000) (euros 10000) false = false := by decide
example : procedeLaImputacion92 ⟨true, true, true⟩ (euros 20000) (euros 10000) true = false := by decide

/-- [LIRPF 92.2] La regla del 85 % se enuncia sobre la suma: rendimientos más contraprestación. -/
theorem rendimientosAlcanzanEl85_iff (rendimientos contraprestacion : Nat) :
    rendimientosAlcanzanEl85 rendimientos contraprestacion = true ↔
      (rendimientos + contraprestacion) * 85 ≤ rendimientos * 100 := by
  simp [rendimientosAlcanzanEl85]

/-- La regla del 85 % equivale a que la contraprestación no supere el 15 % de la suma total
(`rendimientos + contraprestacion`), es decir `85 c ≤ 15 r`. -/
theorem aritmeticaDel85 (rendimientos contraprestacion : Nat) :
    ((rendimientos + contraprestacion) * 85 ≤ rendimientos * 100) ↔
      contraprestacion * 85 ≤ rendimientos * 15 := by omega

/-- [LIRPF 92.2] La regla del 85 % equivale a exigir que la contraprestación por los derechos de
imagen no supere el 15 % de la suma de rendimientos del trabajo más contraprestación: `85 c ≤ 15 r`. -/
theorem la_regla_del_85_equivale_a_la_del_15 (rendimientos contraprestacion : Nat) :
    rendimientosAlcanzanEl85 rendimientos contraprestacion = true ↔
      contraprestacion * 85 ≤ rendimientos * 15 := by
  rw [rendimientosAlcanzanEl85_iff]
  exact aritmeticaDel85 rendimientos contraprestacion

/-- Sin contraprestación los rendimientos del trabajo son el 100 % de la suma. -/
theorem aritmeticaSinContraprestacion (rendimientos : Nat) :
    (rendimientos + 0) * 85 ≤ rendimientos * 100 := by omega

/-- [LIRPF 92.2] Sin contraprestación a cargo de la entidad no hay nada que imputar: los rendimientos
del trabajo son el 100 % de la suma y superan el 85 %. -/
theorem sin_contraprestacion_no_hay_imputacion (rendimientos : Nat) :
    rendimientosAlcanzanEl85 rendimientos 0 = true := by
  rw [rendimientosAlcanzanEl85_iff]
  exact aritmeticaSinContraprestacion rendimientos

/-- Una contraprestación menor también cumple la regla del 85 % si la cumple una mayor. -/
theorem aritmeticaDel85Monotona (rendimientos c1 c2 : Nat) (h : c1 ≤ c2)
    (h85 : (rendimientos + c2) * 85 ≤ rendimientos * 100) :
    (rendimientos + c1) * 85 ≤ rendimientos * 100 := by omega

/-- [LIRPF 92.2] Cuanto mayor es la contraprestación por los derechos de imagen, más fácil es que la
regla del 85 % no se cumpla y proceda la imputación. -/
theorem mas_contraprestacion_favorece_la_imputacion (rendimientos c1 c2 : Nat) (h : c1 ≤ c2)
    (h85 : rendimientosAlcanzanEl85 rendimientos c2 = true) :
    rendimientosAlcanzanEl85 rendimientos c1 = true := by
  rw [rendimientosAlcanzanEl85_iff]
  exact aritmeticaDel85Monotona rendimientos c1 c2 h ((rendimientosAlcanzanEl85_iff rendimientos c2).1 h85)

/-- [LIRPF 92.1] La imputación exige las tres circunstancias: si falta una, no procede. -/
theorem sin_las_tres_circunstancias_no_procede (datos : CesionDeImagen92) (r c : Nat) (conv : Bool)
    (h : datos.concurrenLasCircunstancias = false) :
    procedeLaImputacion92 datos r c conv = false := by
  simp [procedeLaImputacion92, h]

/-- [LIRPF 92.7] Si un convenio internacional atribuye la renta a otro Estado, no procede la
imputación: el artículo se aplica sin perjuicio de los tratados. -/
theorem el_convenio_internacional_excluye_la_imputacion (datos : CesionDeImagen92) (r c : Nat) :
    procedeLaImputacion92 datos r c true = false := by
  simp [procedeLaImputacion92]

/-- [LIRPF 92.3] Cantidad a imputar: la contraprestación satisfecha o que deba satisfacer la entidad,
incrementada en el ingreso a cuenta y minorada en la contraprestación obtenida por la persona física
por la primera cesión, si se obtuvo siendo contribuyente. -/
def cantidadAImputar92 (contraprestacion ingresoACuenta contraprestacionDeLaPrimeraCesion : Centimos)
    (laPrimeraCesionSeObtuvoSiendoContribuyente : Bool) : Centimos :=
  contraprestacion + ingresoACuenta -
    (if laPrimeraCesionSeObtuvoSiendoContribuyente then contraprestacionDeLaPrimeraCesion else 0)

example : cantidadAImputar92 (euros 10000) (euros 1900) (euros 4000) true = euros 7900 := by decide
example : cantidadAImputar92 (euros 10000) (euros 1900) (euros 4000) false = euros 11900 := by decide

/-- [LIRPF 92.3] Sin minoración la cantidad es la contraprestación más el ingreso a cuenta. -/
theorem sin_minoracion_se_imputa_la_contraprestacion_mas_el_ingreso_a_cuenta
    (contraprestacion ingresoACuenta contraprestacionDeLaPrimeraCesion : Nat) :
    cantidadAImputar92 contraprestacion ingresoACuenta contraprestacionDeLaPrimeraCesion false =
      contraprestacion + ingresoACuenta := by
  simp [cantidadAImputar92]

/-- [LIRPF 92.3] La cantidad que se imputa no excede de la contraprestación más el ingreso a cuenta. -/
theorem la_cantidad_imputada_no_excede_lo_satisfecho (contraprestacion ingresoACuenta cesion : Nat)
    (contribuyente : Bool) :
    cantidadAImputar92 contraprestacion ingresoACuenta cesion contribuyente ≤
      contraprestacion + ingresoACuenta := by
  simp only [cantidadAImputar92]
  split <;> exact Nat.sub_le _ _

/-- [LIRPF 92.3] La contraprestación obtenida por la primera cesión no minora la cantidad si se obtuvo
en un período en el que la persona física no era contribuyente. -/
theorem la_cesion_obtenida_antes_de_ser_contribuyente_no_minora (contraprestacion ingresoACuenta
    cesion : Nat) :
    cantidadAImputar92 contraprestacion ingresoACuenta cesion false =
      contraprestacion + ingresoACuenta := by
  simp [cantidadAImputar92]

/-- [LIRPF 92.4] Deducciones de la cuota líquida por la imputación de los derechos de imagen. -/
inductive Deduccion92 where
  /-- a) Impuesto extranjero de naturaleza idéntica o similar al IRPF o al Impuesto sobre Sociedades
  satisfecho por la persona o entidad no residente primera cesionaria. -/
  | impuestoExtranjeroSobreLaRentaNeta
  /-- b) IRPF o Impuesto sobre Sociedades satisfecho en España por la persona o entidad residente
  primera cesionaria. -/
  | impuestoEspanolDeLaPrimeraCesionaria
  /-- c) Impuesto o gravamen satisfecho en el extranjero por la distribución de dividendos de la
  primera cesionaria. -/
  | gravamenSobreLosDividendosDeLaPrimeraCesionaria
  /-- d) Impuesto satisfecho en España, cuando la persona física no sea residente, por la
  contraprestación de la primera cesión. -/
  | impuestoEspanolDeLaPrimeraCesionNoResidente
  /-- e) Impuesto extranjero de naturaleza idéntica o similar al IRPF por la contraprestación de la
  primera cesión. -/
  | impuestoExtranjeroDeLaPrimeraCesion
  deriving Repr, DecidableEq

/-- [LIRPF 92.4] Las cinco deducciones del apartado 4, en el orden de sus letras. -/
def deduccionesDelApartado4 : List Deduccion92 :=
  [.impuestoExtranjeroSobreLaRentaNeta, .impuestoEspanolDeLaPrimeraCesionaria,
   .gravamenSobreLosDividendosDeLaPrimeraCesionaria, .impuestoEspanolDeLaPrimeraCesionNoResidente,
   .impuestoExtranjeroDeLaPrimeraCesion]

/-- [LIRPF 92.4] El apartado 4 admite cinco deducciones. -/
theorem hay_cinco_deducciones : deduccionesDelApartado4.length = 5 := by decide

/-- [LIRPF 92.4] Cada una de las cinco deducciones del apartado 4 figura en la lista. -/
theorem toda_deduccion_esta_en_la_lista (d : Deduccion92) : d ∈ deduccionesDelApartado4 := by
  cases d <;> decide

/-- [LIRPF 92.4] Deducción practicable: nula cuando el impuesto se satisface en un país o territorio
considerado paraíso fiscal y limitada a la cuota íntegra de la renta imputada. -/
def deduccionPracticable92 (importe cuotaIntegraDeLaRentaImputada : Centimos) (paraisoFiscal : Bool) :
    Centimos :=
  if paraisoFiscal then 0 else minCentimos importe cuotaIntegraDeLaRentaImputada

/-- [LIRPF 92.4] Deducciones practicables en su conjunto: la suma, sin exceder de la cuota íntegra que
corresponda satisfacer en España por la renta imputada. -/
def deduccionesPracticables92 (importes : List Centimos) (cuotaIntegraDeLaRentaImputada : Centimos)
    (paraisoFiscal : Bool) : Centimos :=
  minCentimos (sumaDeImportes (importes.map (fun i =>
    deduccionPracticable92 i cuotaIntegraDeLaRentaImputada paraisoFiscal)))
    cuotaIntegraDeLaRentaImputada

example : deduccionesPracticables92 [euros 1000, euros 800, euros 500] (euros 2000) false =
    euros 2000 := by decide
example : deduccionesPracticables92 [euros 1000, euros 800, euros 500] (euros 2000) true = 0 := by
  decide

/-- [LIRPF 92.4] Las deducciones en su conjunto no pueden exceder de la cuota íntegra que corresponda
satisfacer en España por la renta imputada. -/
theorem las_deducciones_no_superan_la_cuota_integra (importes : List Nat) (cuotaIntegra : Nat)
    (paraisoFiscal : Bool) :
    deduccionesPracticables92 importes cuotaIntegra paraisoFiscal ≤ cuotaIntegra :=
  minCentimos_le_derecha _ _

/-- [LIRPF 92.4] En ningún caso se deducen los impuestos satisfechos en paraísos fiscales. -/
theorem en_paraiso_fiscal_no_hay_deduccion (importes : List Nat) (cuotaIntegra : Nat) :
    deduccionesPracticables92 importes cuotaIntegra true = 0 := by
  simp only [deduccionesPracticables92, deduccionPracticable92, ite_true]
  rw [sumaDeImportes_ceros]
  exact minCentimos_eq_izquierda 0 cuotaIntegra (Nat.zero_le _)

/-- [LIRPF 92.5] Período impositivo al que se imputa la cantidad: el del pago o satisfacción de la
contraprestación y, si en él la persona física no era contribuyente, el primero o el último período en
que lo fue.

Interpretación: «el primero o el último período impositivo por el que deba tributar ... según los
casos» se lee como el último período de quien ya había dejado de ser contribuyente y el primero de
quien todavía no lo era.
Caso: contraprestación pagada en 2027 a quien dejó de ser contribuyente en 2025: la imputación va al
período 2025 y no al del pago.
Fuente: BOE-A-2006-20764, art. 92.5.1.º. -/
def periodoDeImputacion92 (fechaDePago : Fecha) (eraContribuyente : Bool) (esContribuyente : Bool)
    (primerPeriodo ultimoPeriodo : Fecha) : Fecha :=
  if esContribuyente then fechaDePago
  else if eraContribuyente then ultimoPeriodo
  else primerPeriodo

example : periodoDeImputacion92 ⟨2027, 3, 31⟩ true true ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = ⟨2027, 3, 31⟩ := by
  decide
example : periodoDeImputacion92 ⟨2027, 3, 31⟩ true false ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ =
    ⟨2026, 12, 31⟩ := by decide
example : periodoDeImputacion92 ⟨2027, 3, 31⟩ false false ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ =
    ⟨2027, 1, 1⟩ := by decide

/-- [LIRPF 92.5] Si en el período del pago la persona era contribuyente, la imputación se hace en
ese período. -/
theorem la_imputacion_va_al_periodo_del_pago (f : Fecha) (e : Bool) (p u : Fecha) :
    periodoDeImputacion92 f e true p u = f := by
  simp [periodoDeImputacion92]

/-- [LIRPF 92.5] La imputación del art. 92 se efectúa en la base imponible general, de acuerdo con el
art. 45. -/
def claseDeBase92 : ClaseRenta := .general

/-- [LIRPF 92.5] El tipo de cambio aplicable es el vigente al día de pago o satisfacción de la
contraprestación. -/
def importeAlTipoDeCambioDelDiaDePago (importeEnDivisa tipoDeCambio : Centimos) : Centimos :=
  aplicarPB importeEnDivisa tipoDeCambio

/-- [LIRPF 92.6] Los dividendos distribuidos por la primera cesionaria no dan derecho a la deducción
por doble imposición internacional en la parte imputada. -/
def losDividendosDanDerechoADeduccionPorDobleImposicion : Bool := false

/-- [LIRPF 92.6] Parte de los dividendos de la primera cesionaria que no se imputa en el impuesto
personal de sus socios: la que corresponde a la cuantía imputada por la persona física. -/
def parteNoImputableALosSociosDeLaPrimeraCesionaria (dividendo cuantiaImputada : Centimos) : Centimos :=
  parteNoIntegrable91 dividendo cuantiaImputada

example : parteNoImputableALosSociosDeLaPrimeraCesionaria (euros 3000) (euros 5000) = euros 3000 := by
  decide

/-- [LIRPF 92.6] La parte no imputable a los socios no supera la cuantía imputada a la persona
física. -/
theorem la_parte_no_imputable_a_los_socios_no_supera_la_cuantia (dividendo cuantia : Nat) :
    parteNoImputableALosSociosDeLaPrimeraCesionaria dividendo cuantia ≤ cuantia :=
  la_parte_no_integrable_no_supera_la_renta_imputada dividendo cuantia

/-- [LIRPF 92.6] Esa parte del dividendo no da derecho a la deducción por doble imposición
internacional. -/
theorem la_parte_imputada_no_da_derecho_a_la_deduccion :
    losDividendosDanDerechoADeduccionPorDobleImposicion = false := rfl

/-- [LIRPF 92.6] Una misma cuantía solo puede ser objeto de imputación por una sola vez, cualquiera
que sea la forma y la persona o entidad en que se manifieste. -/
def cuantiaImputableUnaSolaVez (veces : Nat) : Bool := imputacionUnica veces

/-- [LIRPF 92.6] Imputar la misma cuantía dos veces es improcedente. -/
theorem la_misma_cuantia_no_se_imputa_dos_veces (veces : Nat) (h : 1 < veces) :
    cuantiaImputableUnaSolaVez veces = false :=
  dos_imputaciones_de_la_misma_renta_son_improcedentes veces h

/-- [LIRPF 92.8] Ingreso a cuenta que debe practicar la persona o entidad del párrafo c) del apartado
1 sobre las contraprestaciones satisfechas a personas o entidades no residentes. -/
structure IngresoACuenta92 where
  /-- La contraprestación se satisface en especie. -/
  enEspecie : Bool
  /-- Tipo del ingreso a cuenta que fije el reglamento, en puntos básicos. -/
  tipoReglamentario : PuntosBasicos
  deriving Repr, DecidableEq

/-- [LIRPF 92.8] Base del ingreso a cuenta: la contraprestación en metálico o, si es en especie, su
valoración conforme al art. 43. -/
def baseDelIngresoACuenta92 (contraprestacionEnMetalico valoracionConformeAlArt43 : Centimos)
    (i : IngresoACuenta92) : Centimos :=
  if i.enEspecie then valoracionConformeAlArt43 else contraprestacionEnMetalico

/-- [LIRPF 92.8] Importe del ingreso a cuenta al tipo reglamentario. -/
def importeDelIngresoACuenta92 (contraprestacionEnMetalico valoracionConformeAlArt43 : Centimos)
    (i : IngresoACuenta92) : Centimos :=
  aplicarPB (baseDelIngresoACuenta92 contraprestacionEnMetalico valoracionConformeAlArt43 i)
    i.tipoReglamentario

example : importeDelIngresoACuenta92 0 (euros 10000) ⟨true, 1900⟩ = euros 1900 := by decide
example : importeDelIngresoACuenta92 (euros 10000) 0 ⟨false, 1900⟩ = euros 1900 := by decide

/-- [LIRPF 92.8] Si la contraprestación es en especie, el ingreso a cuenta se practica sobre la
valoración del art. 43 y no sobre la contraprestación en metálico. -/
theorem en_especie_la_base_es_la_valoracion_del_articulo_43 (metalico valoracion : Nat) (tipo : Nat) :
    baseDelIngresoACuenta92 metalico valoracion ⟨true, tipo⟩ = valoracion := by
  simp [baseDelIngresoACuenta92]

/-- [LIRPF 92.8] En metálico la base es la contraprestación satisfecha. -/
theorem en_metalico_la_base_es_la_contraprestacion (metalico valoracion : Nat) (tipo : Nat) :
    baseDelIngresoACuenta92 metalico valoracion ⟨false, tipo⟩ = metalico := by
  simp [baseDelIngresoACuenta92]

/-! ## Instituciones de inversión colectiva (art. 94) -/

/-- [LIRPF 94.1] Clases de renta que el socio o partícipe imputa. -/
inductive RentaIIC where
  /-- [LIRPF 94.1.a] Ganancias o pérdidas patrimoniales obtenidas por la transmisión de las acciones o
  participaciones o por el reembolso de estas últimas. -/
  | gananciaPorTransmisionOReembolso
  /-- [LIRPF 94.1.b] Resultados distribuidos por las instituciones de inversión colectiva. -/
  | resultadosDistribuidos
  /-- [LIRPF 94.1.c] En la reducción de capital de sociedades de inversión de capital variable con
  devolución de aportaciones, el importe de esta o el valor normal de mercado de los bienes o derechos
  percibidos, con el límite de la mayor de dos cuantías. -/
  | reduccionDeCapitalSICAV
  /-- [LIRPF 94.1.d] En la distribución de la prima de emisión de acciones de sociedades de inversión de
  capital variable, la totalidad del importe obtenido. -/
  | primaDeEmisionSICAV
  deriving Repr, DecidableEq

/-- [LIRPF 94.1] Las cuatro clases de renta del apartado 1, en el orden de sus letras. -/
def rentasDelApartado1 : List RentaIIC :=
  [.gananciaPorTransmisionOReembolso, .resultadosDistribuidos, .reduccionDeCapitalSICAV,
   .primaDeEmisionSICAV]

/-- [LIRPF 94.1] El apartado 1 enumera cuatro clases de renta. -/
theorem hay_cuatro_clases_de_renta : rentasDelApartado1.length = 4 := by decide

/-- [LIRPF 94.1] Toda clase de renta del apartado 1 figura en la lista. -/
theorem toda_clase_de_renta_esta_en_la_lista (r : RentaIIC) : r ∈ rentasDelApartado1 := by
  cases r <;> decide

/-- [LIRPF 94.1.a.2.º] Número de socios exigido para el diferimiento de las instituciones con forma
societaria: más de 500. -/
def umbralDeSocios94 : Nat := 500

/-- [LIRPF 94.1.a.2.º] Participación máxima admitida en los doce meses anteriores: el 5 % del capital,
en puntos básicos. -/
def umbralDeParticipacion94 : PuntosBasicos := 500

/-- [LIRPF 94.1.a] Datos del traspaso de un importe obtenido por reembolso o transmisión a otra
institución de inversión colectiva. -/
structure TraspasoIIC where
  /-- El importe se destina a la adquisición o suscripción de otras acciones o participaciones en
  instituciones de inversión colectiva. -/
  seDestinaAOtraIIC : Bool
  /-- El reembolso es de participaciones en instituciones que tienen la consideración de fondos de
  inversión. -/
  esFondoDeInversion : Bool
  /-- La transmisión es de acciones de instituciones con forma societaria. -/
  tieneFormaSocietaria : Bool
  /-- Número de socios de la institución cuyas acciones se transmiten. -/
  numeroDeSocios : Nat
  /-- Participación máxima del contribuyente en el capital dentro de los doce meses anteriores a la
  transmisión, en puntos básicos. -/
  participacionMaxima : PuntosBasicos
  /-- Se pone a disposición del contribuyente el importe derivado del reembolso o transmisión por
  cualquier medio. -/
  sePoneADisposicionElImporte : Bool
  /-- La institución es un fondo de inversión cotizado o una sociedad del mismo tipo (art. 79 del
  Reglamento de desarrollo de la Ley 35/2003). -/
  esFondoCotizado : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 94.1.a.2.º] Las dos condiciones de la institución con forma societaria: más de 500 socios y
participación no superior al 5 % del capital en los doce meses anteriores. -/
def TraspasoIIC.cumpleLasCondicionesDeLaSociedad (t : TraspasoIIC) : Bool :=
  500 < t.numeroDeSocios && t.participacionMaxima ≤ 500

/-- [LIRPF 94.1.a] ¿Procede el régimen de diferimiento del traspaso? -/
def TraspasoIIC.procedeElDiferimiento (t : TraspasoIIC) : Bool :=
  t.seDestinaAOtraIIC && !t.sePoneADisposicionElImporte && !t.esFondoCotizado &&
    (t.esFondoDeInversion || (t.tieneFormaSocietaria && t.cumpleLasCondicionesDeLaSociedad))

example : ({ seDestinaAOtraIIC := true, esFondoDeInversion := true, tieneFormaSocietaria := false, numeroDeSocios := 0, participacionMaxima := 0, sePoneADisposicionElImporte := false, esFondoCotizado := false } : TraspasoIIC).procedeElDiferimiento = true := by decide
example : ({ seDestinaAOtraIIC := true, esFondoDeInversion := false, tieneFormaSocietaria := true, numeroDeSocios := 501, participacionMaxima := 500, sePoneADisposicionElImporte := false, esFondoCotizado := false } : TraspasoIIC).procedeElDiferimiento = true := by decide
example : ({ seDestinaAOtraIIC := true, esFondoDeInversion := false, tieneFormaSocietaria := true, numeroDeSocios := 500, participacionMaxima := 500, sePoneADisposicionElImporte := false, esFondoCotizado := false } : TraspasoIIC).procedeElDiferimiento = false := by decide
example : ({ seDestinaAOtraIIC := true, esFondoDeInversion := false, tieneFormaSocietaria := true, numeroDeSocios := 800, participacionMaxima := 501, sePoneADisposicionElImporte := false, esFondoCotizado := false } : TraspasoIIC).procedeElDiferimiento = false := by decide
example : ({ seDestinaAOtraIIC := true, esFondoDeInversion := true, tieneFormaSocietaria := false, numeroDeSocios := 0, participacionMaxima := 0, sePoneADisposicionElImporte := true, esFondoCotizado := false } : TraspasoIIC).procedeElDiferimiento = false := by decide
example : ({ seDestinaAOtraIIC := true, esFondoDeInversion := true, tieneFormaSocietaria := false, numeroDeSocios := 0, participacionMaxima := 0, sePoneADisposicionElImporte := false, esFondoCotizado := true } : TraspasoIIC).procedeElDiferimiento = false := by decide
example : ({ seDestinaAOtraIIC := false, esFondoDeInversion := true, tieneFormaSocietaria := false, numeroDeSocios := 0, participacionMaxima := 0, sePoneADisposicionElImporte := false, esFondoCotizado := false } : TraspasoIIC).procedeElDiferimiento = false := by decide

/-- [LIRPF 94.1.a.2.º] El número de socios ha de ser superior a 500: con 500 exactos no se cumple la
condición. -/
theorem con_500_socios_no_se_cumple_la_condicion (t : TraspasoIIC) (h : t.numeroDeSocios = 500) :
    t.cumpleLasCondicionesDeLaSociedad = false := by
  simp [TraspasoIIC.cumpleLasCondicionesDeLaSociedad, h]

/-- [LIRPF 94.1.a.2.º] El contribuyente no puede haber participado en más del 5 % del capital: una
participación del 5 % sí permite el diferimiento. -/
theorem el_cinco_por_ciento_permite_el_diferimiento (t : TraspasoIIC)
    (h : t.participacionMaxima = 500) (hn : 500 < t.numeroDeSocios) :
    t.cumpleLasCondicionesDeLaSociedad = true := by
  simp [TraspasoIIC.cumpleLasCondicionesDeLaSociedad, h, hn]

/-- [LIRPF 94.1.a] Poner el importe a disposición del contribuyente impide el diferimiento. -/
theorem la_puesta_a_disposicion_impide_el_diferimiento (t : TraspasoIIC)
    (h : t.sePoneADisposicionElImporte = true) : t.procedeElDiferimiento = false := by
  simp [TraspasoIIC.procedeElDiferimiento, h]

/-- [LIRPF 94.1.a] Los fondos de inversión cotizados y las sociedades del mismo tipo no acceden al
diferimiento. -/
theorem los_fondos_cotizados_no_difieren (t : TraspasoIIC) (h : t.esFondoCotizado = true) :
    t.procedeElDiferimiento = false := by
  simp [TraspasoIIC.procedeElDiferimiento, h]

/-- [LIRPF 94.1.a] El diferimiento exige destinar el importe a otra institución de inversión
colectiva. -/
theorem el_diferimiento_exige_destinar_el_importe (t : TraspasoIIC)
    (h : t.seDestinaAOtraIIC = false) : t.procedeElDiferimiento = false := by
  simp [TraspasoIIC.procedeElDiferimiento, h]

/-- [LIRPF 94.1.a.1.º] El reembolso de participaciones en un fondo de inversión destinado a otra
institución accede al diferimiento sin las condiciones de la sociedad. -/
theorem el_reembolso_de_un_fondo_difiere (t : TraspasoIIC) (h : t.esFondoDeInversion = true)
    (hd : t.seDestinaAOtraIIC = true) (hp : t.sePoneADisposicionElImporte = false)
    (hc : t.esFondoCotizado = false) : t.procedeElDiferimiento = true := by
  simp [TraspasoIIC.procedeElDiferimiento, h, hd, hp, hc]

/-- [LIRPF 94.1.a] Posición en una institución de inversión colectiva: valor y fecha de adquisición. -/
structure PosicionIIC where
  /-- Valor de adquisición de las acciones o participaciones, en céntimos. -/
  valorDeAdquisicion : Centimos
  /-- Fecha de adquisición. -/
  fechaDeAdquisicion : Fecha
  deriving Repr, DecidableEq

/-- [LIRPF 94.1.a] Las nuevas acciones o participaciones suscritas conservan el valor y la fecha de
adquisición de las transmitidas o reembolsadas. -/
def PosicionIIC.conservadaEnElTraspaso (origen : PosicionIIC) (_destino : PosicionIIC) : PosicionIIC :=
  origen

/-- [LIRPF 94.1.a] Renta que se computa en el reembolso o transmisión: ninguna si procede el
diferimiento. -/
def rentaEnElReembolso (t : TraspasoIIC) (valorDeTransmision valorDeAdquisicion : Saldo) : Saldo :=
  if t.procedeElDiferimiento then 0 else valorDeTransmision - valorDeAdquisicion

/-- [LIRPF 94.1.a] Con diferimiento no se computa ganancia ni pérdida patrimonial en el traspaso. -/
theorem el_traspaso_con_diferimiento_no_computa_renta (t : TraspasoIIC) (v a : Int)
    (h : t.procedeElDiferimiento = true) : rentaEnElReembolso t v a = 0 := by
  simp [rentaEnElReembolso, h]

/-- [LIRPF 94.1.a] Las nuevas participaciones conservan el valor de adquisición de las transmitidas. -/
theorem el_traspaso_conserva_el_valor_de_adquisicion (origen destino : PosicionIIC) :
    (PosicionIIC.conservadaEnElTraspaso origen destino).valorDeAdquisicion = origen.valorDeAdquisicion :=
  rfl

/-- [LIRPF 94.1.a] Las nuevas participaciones conservan la fecha de adquisición de las
transmitidas. -/
theorem el_traspaso_conserva_la_fecha_de_adquisicion (origen destino : PosicionIIC) :
    (PosicionIIC.conservadaEnElTraspaso origen destino).fechaDeAdquisicion =
      origen.fechaDeAdquisicion := rfl

/-- [LIRPF 94.1.a] Posiciones que se entienden transmitidas o reembolsadas cuando existen valores
homogéneos: las primeras de la cartera, que son las adquiridas en primer lugar. -/
def posicionesTransmitidas (numeroDeUnidades : Nat) (cartera : List PosicionIIC) : List PosicionIIC :=
  cartera.take numeroDeUnidades

/-- [LIRPF 94.1.a] Con valores homogéneos se transmite en primer lugar la posición adquirida antes. -/
theorem se_transmite_primero_la_adquirida_antes (primera : PosicionIIC)
    (resto : List PosicionIIC) : posicionesTransmitidas 1 (primera :: resto) = [primera] := by
  simp [posicionesTransmitidas]

/-- [LIRPF 94.1.a] No se pueden transmitir más posiciones de las que hay en la cartera. -/
theorem no_se_transmiten_mas_posiciones_de_las_que_hay (numeroDeUnidades : Nat)
    (cartera : List PosicionIIC) :
    (posicionesTransmitidas numeroDeUnidades cartera).length ≤ cartera.length := by
  simp only [posicionesTransmitidas, List.length_take]
  exact Nat.min_le_right _ _

/-- [LIRPF 94.1.a] Sin unidades transmitidas no hay posición transmitida. -/
theorem sin_unidades_no_hay_transmision (cartera : List PosicionIIC) :
    posicionesTransmitidas 0 cartera = [] := by
  simp [posicionesTransmitidas]

/-- [LIRPF 94.1.c] Reducción de capital de una sociedad de inversión de capital variable con devolución
de aportaciones. -/
structure ReduccionDeCapitalSICAV where
  /-- Importe de la devolución de aportaciones, en céntimos. -/
  importeDevuelto : Centimos
  /-- Aumento del valor liquidativo de las acciones desde su adquisición o suscripción. -/
  aumentoDelValorLiquidativo : Centimos
  /-- Beneficios no distribuidos de los que procede la reducción, en su caso. -/
  beneficiosNoDistribuidos : Centimos
  /-- Valor de adquisición de las acciones afectadas. -/
  valorDeAdquisicion : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 94.1.c] Límite del importe que se califica como rendimiento del capital mobiliario: la
mayor de las dos cuantías. -/
def ReduccionDeCapitalSICAV.limite (r : ReduccionDeCapitalSICAV) : Centimos :=
  max r.aumentoDelValorLiquidativo r.beneficiosNoDistribuidos

/-- [LIRPF 94.1.c] Importe que se califica como rendimiento del capital mobiliario, con el límite
anterior. -/
def ReduccionDeCapitalSICAV.rendimientoDelCapitalMobiliario (r : ReduccionDeCapitalSICAV) : Centimos :=
  minCentimos r.importeDevuelto r.limite

/-- [LIRPF 94.1.c] Exceso que minora el valor de adquisición de las acciones afectadas, hasta su
anulación. -/
def ReduccionDeCapitalSICAV.minoracionDelValorDeAdquisicion (r : ReduccionDeCapitalSICAV) : Centimos :=
  minCentimos (r.importeDevuelto - r.limite) r.valorDeAdquisicion

/-- [LIRPF 94.1.c] Exceso que resulta después de anular el valor de adquisición y que se integra como
rendimiento del capital mobiliario de la participación en fondos propios. -/
def ReduccionDeCapitalSICAV.excesoQueEsRendimiento (r : ReduccionDeCapitalSICAV) : Centimos :=
  (r.importeDevuelto - r.limite) - r.valorDeAdquisicion

example : ({ importeDevuelto := euros 5000, aumentoDelValorLiquidativo := euros 3000, beneficiosNoDistribuidos := euros 1000, valorDeAdquisicion := euros 20000 } : ReduccionDeCapitalSICAV).limite = euros 3000 := by decide
example : ({ importeDevuelto := euros 5000, aumentoDelValorLiquidativo := euros 3000, beneficiosNoDistribuidos := euros 4000, valorDeAdquisicion := euros 20000 } : ReduccionDeCapitalSICAV).limite = euros 4000 := by decide
example : ({ importeDevuelto := euros 5000, aumentoDelValorLiquidativo := euros 3000, beneficiosNoDistribuidos := euros 1000, valorDeAdquisicion := euros 20000 } : ReduccionDeCapitalSICAV).rendimientoDelCapitalMobiliario = euros 3000 := by decide
example : ({ importeDevuelto := euros 5000, aumentoDelValorLiquidativo := euros 3000, beneficiosNoDistribuidos := euros 1000, valorDeAdquisicion := euros 20000 } : ReduccionDeCapitalSICAV).minoracionDelValorDeAdquisicion = euros 2000 := by decide
example : ({ importeDevuelto := euros 5000, aumentoDelValorLiquidativo := euros 3000, beneficiosNoDistribuidos := euros 1000, valorDeAdquisicion := euros 500 } : ReduccionDeCapitalSICAV).excesoQueEsRendimiento = euros 1500 := by decide

/-- [LIRPF 94.1.c] El importe calificado como rendimiento no supera el importe devuelto. -/
theorem el_rendimiento_no_supera_el_importe_devuelto (r : ReduccionDeCapitalSICAV) :
    r.rendimientoDelCapitalMobiliario ≤ r.importeDevuelto :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 94.1.c] El importe calificado como rendimiento no supera el límite de la mayor de las dos
cuantías. -/
theorem el_rendimiento_no_supera_el_limite (r : ReduccionDeCapitalSICAV) :
    r.rendimientoDelCapitalMobiliario ≤ r.limite :=
  minCentimos_le_derecha _ _

/-- [LIRPF 94.1.c] La minoración del valor de adquisición no puede anularlo más allá de su importe. -/
theorem la_minoracion_no_supera_el_valor_de_adquisicion (r : ReduccionDeCapitalSICAV) :
    r.minoracionDelValorDeAdquisicion ≤ r.valorDeAdquisicion :=
  minCentimos_le_derecha _ _

/-- [LIRPF 94.1.c] Sin devolución de aportaciones no hay rendimiento del capital mobiliario. -/
theorem sin_devolucion_no_hay_rendimiento (r : ReduccionDeCapitalSICAV) (h : r.importeDevuelto = 0) :
    r.rendimientoDelCapitalMobiliario = 0 := by
  have hlim : 0 ≤ r.limite := Nat.zero_le _
  simp [ReduccionDeCapitalSICAV.rendimientoDelCapitalMobiliario, h, minCentimos_eq_izquierda 0 r.limite hlim]

/-- [LIRPF 94.1.c] El límite es la mayor de las dos cuantías: no puede quedar por debajo de los
beneficios no distribuidos. -/
theorem el_limite_alcanza_los_beneficios_no_distribuidos (r : ReduccionDeCapitalSICAV) :
    r.beneficiosNoDistribuidos ≤ r.limite := Nat.le_max_right _ _

/-- [LIRPF 94.1.c] El límite tampoco queda por debajo del aumento del valor liquidativo. -/
theorem el_limite_alcanza_el_aumento_del_valor_liquidativo (r : ReduccionDeCapitalSICAV) :
    r.aumentoDelValorLiquidativo ≤ r.limite := Nat.le_max_left _ _

/-- [LIRPF 94.1.d] En la distribución de la prima de emisión de acciones de sociedades de inversión de
capital variable se integra la totalidad del importe obtenido, sin minorar el valor de adquisición. -/
def primaDeEmisionSICAV (importeObtenido : Centimos) : Centimos := importeObtenido

/-- [LIRPF 94.1.d] La prima de emisión se integra íntegra: no se le aplica el límite de la letra c). -/
theorem la_prima_de_emision_no_tiene_limite (r : ReduccionDeCapitalSICAV) :
    r.rendimientoDelCapitalMobiliario ≤ primaDeEmisionSICAV r.importeDevuelto := by
  simp only [primaDeEmisionSICAV]
  exact minCentimos_le_izquierda _ _

/-- [LIRPF 94.1.d] Con el mismo importe, la prima de emisión produce un rendimiento mayor o igual que
la reducción de capital, porque no se minora el valor de adquisición. -/
theorem la_prima_de_emision_no_minora_el_valor_de_adquisicion (importe : Centimos) :
    primaDeEmisionSICAV importe = importe := rfl

/-- [LIRPF 94.2.a] Institución de inversión colectiva regulada por la Directiva 2009/65/CE,
constituida y domiciliada en un Estado miembro de la Unión Europea e inscrita en el registro especial
de la Comisión Nacional del Mercado de Valores. -/
structure IICExtranjera where
  /-- Regulada por la Directiva 2009/65/CE. -/
  reguladaPorLaDirectiva2009_65 : Bool
  /-- Distinta de las previstas en el art. 95 (no constituida en paraíso fiscal). -/
  distintasDelArt95 : Bool
  /-- Constituida y domiciliada en algún Estado miembro de la Unión Europea. -/
  constituidaYDomiciliadaEnLaUE : Bool
  /-- Inscrita en el registro especial de la Comisión Nacional del Mercado de Valores a efectos de su
  comercialización por entidades residentes en España. -/
  inscritaEnElRegistroEspecial : Bool
  /-- [LIRPF 94.2.a.1.º] adquisición, suscripción, transmisión y reembolso a través de entidades
  comercializadoras inscritas en la Comisión Nacional del Mercado de Valores. -/
  operacionesPorEntidadesComercializadorasInscritas : Bool
  /-- [LIRPF 94.2.a.3.º] no es un fondo de inversión cotizado ni una sociedad del mismo tipo. -/
  noEsFondoCotizado : Bool
  deriving Repr, DecidableEq

/-- [LIRPF 94.2.a] ¿Accede la institución extranjera al régimen del apartado 1? -/
def IICExtranjera.accedeAlRegimenDelApartado1 (i : IICExtranjera) : Bool :=
  i.reguladaPorLaDirectiva2009_65 && i.distintasDelArt95 && i.constituidaYDomiciliadaEnLaUE &&
    i.inscritaEnElRegistroEspecial

/-- [LIRPF 94.2.a] ¿Procede el diferimiento en una institución extranjera del apartado 2? -/
def IICExtranjera.procedeElDiferimiento (i : IICExtranjera) (t : TraspasoIIC) : Bool :=
  i.accedeAlRegimenDelApartado1 && i.operacionesPorEntidadesComercializadorasInscritas &&
    i.noEsFondoCotizado && t.procedeElDiferimiento

example : ({ reguladaPorLaDirectiva2009_65 := true, distintasDelArt95 := true, constituidaYDomiciliadaEnLaUE := true, inscritaEnElRegistroEspecial := true, operacionesPorEntidadesComercializadorasInscritas := true, noEsFondoCotizado := true } : IICExtranjera).procedeElDiferimiento ({ seDestinaAOtraIIC := true, esFondoDeInversion := true, tieneFormaSocietaria := false, numeroDeSocios := 0, participacionMaxima := 0, sePoneADisposicionElImporte := false, esFondoCotizado := false } : TraspasoIIC) = true := by decide
example : ({ reguladaPorLaDirectiva2009_65 := true, distintasDelArt95 := false, constituidaYDomiciliadaEnLaUE := true, inscritaEnElRegistroEspecial := true, operacionesPorEntidadesComercializadorasInscritas := true, noEsFondoCotizado := true } : IICExtranjera).accedeAlRegimenDelApartado1 = false := by decide

/-- [LIRPF 94.2.a] Las instituciones constituidas en paraísos fiscales del art. 95 no acceden al
régimen del art. 94: el apartado 2.a) las excluye expresamente. -/
theorem la_iic_del_95_no_accede_al_regimen_del_94 (i : IICExtranjera)
    (h : i.distintasDelArt95 = false) : i.accedeAlRegimenDelApartado1 = false := by
  simp [IICExtranjera.accedeAlRegimenDelApartado1, h]

/-- [LIRPF 94.2.a.3.º] Aunque se trate de una institución extranjera, un fondo cotizado no accede al
diferimiento. -/
theorem el_fondo_cotizado_extranjero_no_difiere (i : IICExtranjera) (t : TraspasoIIC)
    (h : i.noEsFondoCotizado = false) : i.procedeElDiferimiento t = false := by
  simp [IICExtranjera.procedeElDiferimiento, h]

/-- [LIRPF 94.3] La información relativa al número de socios, a su identidad y a su porcentaje de
participación no tiene la consideración de hecho relevante. -/
def esHechoRelevanteLaInformacionDeSocios : Bool := false

/-- [LIRPF 94.3] Esa información no es hecho relevante. -/
theorem la_informacion_de_socios_no_es_hecho_relevante :
    esHechoRelevanteLaInformacionDeSocios = false := rfl

/-! ## Instituciones constituidas en paraísos fiscales (art. 95) -/

/-- [LIRPF 95.1] Diferencia positiva entre el valor liquidativo de la participación al cierre del
período impositivo y su valor de adquisición. -/
def diferenciaPositiva95 (valorLiquidativo valorDeAdquisicion : Centimos) : Centimos :=
  valorLiquidativo - valorDeAdquisicion

/-- [LIRPF 95.3] Diferencia presunta, salvo prueba en contrario: el 15 % del valor de adquisición. -/
def diferenciaPresunta95 (valorDeAdquisicion : Centimos) : Centimos :=
  aplicarPorcentaje valorDeAdquisicion 15

/-- [LIRPF 95.1] [LIRPF 95.3] Diferencia que se imputa en la base imponible: la presunta mientras no se
destruya la presunción y la efectiva cuando se destruye.

Simplificación: el art. 95.3 fija la presunción en el 15 % del «valor de adquisición», sin precisar si en
ejercicios posteriores debe tomarse el valor original o el valor ya minorado por los beneficios distribuidos
del art. 95.2, y solo el apartado 4 dice expresamente que se tome el valor «que resulte de la aplicación de lo
previsto en los apartados anteriores», y lo dice a efectos de la transmisión o reembolso. El modelo recibe el
valor de adquisición como parámetro y no elige entre los dos: el que corresponda lo determina quien tenga los
datos del apartado 2.
Caso: con 20.000 € de adquisición original y 5.000 € de beneficios distribuidos, el 15 % da 3.000 € sobre el
valor original o 2.250 € sobre el valor minorado.
Fuente: arts. 95.2, 95.3 y 95.4 LIRPF (BOE-A-2006-20764): «Los beneficios distribuidos por la institución de
inversión colectiva no se imputarán y minorarán el valor de adquisición de la participación», «Se presumirá,
salvo prueba en contrario, que la diferencia a que se refiere el apartado 1 es el 15 por ciento del valor de
adquisición de la acción o participación» y «debiendo tomarse a estos efectos como valor de adquisición el que
resulte de la aplicación de lo previsto en los apartados anteriores». -/
def diferenciaImputable95 (valorLiquidativo valorDeAdquisicion : Centimos)
    (pruebaEnContrario : Bool) : Centimos :=
  if pruebaEnContrario then diferenciaPositiva95 valorLiquidativo valorDeAdquisicion
  else diferenciaPresunta95 valorDeAdquisicion

/-- [LIRPF 95.1] La cantidad imputada se considera mayor valor de adquisición y los beneficios
distribuidos del apartado 2 minoran ese valor: el valor de adquisición actualizado nunca es negativo. -/
def valorDeAdquisicionActualizado95 (valorDeAdquisicion imputado beneficiosDistribuidos : Centimos) :
    Centimos :=
  restarSinNegativo (valorDeAdquisicion + imputado) beneficiosDistribuidos

/-- [LIRPF 95.1] La diferencia se imputa en la base imponible de acuerdo con el art. 45, es decir, en la
base imponible general. -/
def claseDeBase95 : ClaseRenta := .general

/-- [LIRPF 95.4] Renta derivada de la transmisión o reembolso, tomando como valor de adquisición el que
resulta de los apartados anteriores. -/
def rentaDeLaTransmision95 (valorDeTransmision : Centimos)
    (valorDeAdquisicion imputado beneficiosDistribuidos : Centimos) : Saldo :=
  (valorDeTransmision : Saldo) -
    (valorDeAdquisicionActualizado95 valorDeAdquisicion imputado beneficiosDistribuidos : Saldo)

example : diferenciaPositiva95 (euros 12000) (euros 10000) = euros 2000 := by decide
example : diferenciaPositiva95 (euros 9000) (euros 10000) = 0 := by decide
example : diferenciaPresunta95 (euros 20000) = euros 3000 := by decide
example : diferenciaImputable95 (euros 9000) (euros 20000) false = euros 3000 := by decide
example : diferenciaImputable95 (euros 9000) (euros 20000) true = 0 := by decide
example : valorDeAdquisicionActualizado95 (euros 10000) (euros 3000) (euros 2000) = euros 11000 := by
  decide

/-- [LIRPF 95.1] Sin aumento del valor liquidativo no hay diferencia positiva que imputar. -/
theorem no_hay_diferencia_positiva_sin_aumento (valorLiquidativo valorDeAdquisicion : Nat)
    (h : valorLiquidativo ≤ valorDeAdquisicion) :
    diferenciaPositiva95 valorLiquidativo valorDeAdquisicion = 0 := by
  simp only [diferenciaPositiva95]
  exact Nat.sub_eq_zero_of_le h

/-- [LIRPF 95.3] La presunción del 15 % es iuris tantum y no un mínimo de imputación: destruida por
prueba en contrario, no existe imputación aunque el valor liquidativo no haya aumentado. -/
theorem la_presuncion_del_15_no_es_un_minimo (valorLiquidativo valorDeAdquisicion : Nat)
    (h : valorLiquidativo ≤ valorDeAdquisicion) :
    diferenciaImputable95 valorLiquidativo valorDeAdquisicion true = 0 := by
  simp only [diferenciaImputable95, ite_true]
  exact no_hay_diferencia_positiva_sin_aumento _ _ h

/-- [LIRPF 95.3] Mientras no se destruya, la presunción imputa el 15 % del valor de adquisición también
cuando el valor liquidativo ha bajado. -/
theorem la_presuncion_del_15_se_aplica_sin_prueba_en_contrario (valorLiquidativo valorDeAdquisicion : Nat) :
    diferenciaImputable95 valorLiquidativo valorDeAdquisicion false =
      aplicarPorcentaje valorDeAdquisicion 15 := by
  simp only [diferenciaImputable95, Bool.false_eq_true, ite_false]
  rfl

/-- [LIRPF 95.1] Lo imputado se añade al valor de adquisición: no puede reducirlo. -/
theorem lo_imputado_aumenta_el_valor_de_adquisicion (valorDeAdquisicion imputado : Nat) :
    valorDeAdquisicion ≤ valorDeAdquisicionActualizado95 valorDeAdquisicion imputado 0 := by
  simp only [valorDeAdquisicionActualizado95, restarSinNegativo]
  omega

/-- [LIRPF 95.2] Los beneficios distribuidos minoran el valor de adquisición y, con ello, no se
integran dos veces: el valor actualizado no supera el valor más lo imputado. -/
theorem los_beneficios_distribuidos_minoran_el_valor_de_adquisicion (valorDeAdquisicion imputado
    beneficiosDistribuidos : Nat) :
    valorDeAdquisicionActualizado95 valorDeAdquisicion imputado beneficiosDistribuidos ≤
      valorDeAdquisicion + imputado := by
  simp only [valorDeAdquisicionActualizado95, restarSinNegativo]
  exact Nat.sub_le _ _

/-- [LIRPF 95.2] Los beneficios distribuidos no pueden llevar el valor de adquisición por debajo de
cero. -/
theorem el_valor_de_adquisicion_no_es_negativo (valorDeAdquisicion imputado beneficios : Nat) :
    valorDeAdquisicionActualizado95 valorDeAdquisicion imputado beneficios =
      valorDeAdquisicion + imputado - beneficios := rfl

/-- [LIRPF 95.4] Con una imputación previa, lo ya imputado se recupera al transmitir: la renta de la
transmisión baja en la misma medida en que se imputó. -/
theorem la_imputacion_reduce_la_renta_de_la_transmision (valorDeTransmision valorDeAdquisicion
    imputado : Nat) :
    rentaDeLaTransmision95 valorDeTransmision valorDeAdquisicion imputado 0 =
      (valorDeTransmision : Saldo) - ((valorDeAdquisicion + imputado : Nat) : Saldo) := by
  have h1 : valorDeAdquisicionActualizado95 valorDeAdquisicion imputado 0 =
      valorDeAdquisicion + imputado := by
    simp [valorDeAdquisicionActualizado95, restarSinNegativo]
  simp only [rentaDeLaTransmision95, h1]

/-! ## Cuenta de Ahorro e Inversión Financia Europa (art. 95 ter) -/

/-- [LIRPF 95ter.1.f] Límite de las aportaciones pendientes de recuperación: 150.000 euros. -/
def limiteDeAportacionesPendientes95ter : Centimos := euros 150000

/-- [LIRPF 95ter.1] Requisitos del titular y de la Cuenta de Ahorro e Inversión Financia Europa. -/
structure Cuenta95ter where
  /-- [LIRPF 95ter.1.a] número de titulares; la cuenta debe tener un único titular. -/
  numeroDeTitulares : Nat
  /-- [LIRPF 95ter.1.a] la titularidad es transmisible. -/
  titularidadTransmisible : Bool
  /-- [LIRPF 95ter.1.b] la cuenta está identificada de forma separada respecto de otras cuentas, contratos o
  instrumentos financieros del contribuyente. -/
  identificadaDeFormaSeparada : Bool
  /-- [LIRPF 95ter.1.c] número de cuentas de las que el contribuyente es titular. -/
  numeroDeCuentasDelContribuyente : Nat
  /-- [LIRPF 95ter.1.c] la movilización se efectúa por la totalidad de los activos y el efectivo. -/
  movilizacionPorLaTotalidad : Bool
  /-- [LIRPF 95ter.1.c] la movilización se dirige exclusivamente a otra Cuenta de Ahorro e Inversión Financia
  Europa. -/
  movilizacionAUnaCuenta95ter : Bool
  /-- [LIRPF 95ter.1.d] las aportaciones se realizan exclusivamente en dinero. -/
  aportacionesSoloEnDinero : Bool
  /-- [LIRPF 95ter.1.e] solo se integran activos elegibles del artículo 348 de la Ley 6/2023. -/
  soloActivosElegiblesArt348 : Bool
  /-- [LIRPF 95ter.1.f] importe de las aportaciones pendientes de recuperación, en céntimos. -/
  aportacionesPendientesDeRecuperacion : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 95ter.1] ¿Se cumplen todos los requisitos del apartado 1 salvo, en su caso, el del límite de
aportaciones pendientes de recuperación? -/
def Cuenta95ter.cumpleLosRequisitosSalvoElLimite (q : Cuenta95ter) : Bool :=
  q.numeroDeTitulares == 1 && !q.titularidadTransmisible && q.identificadaDeFormaSeparada &&
    q.numeroDeCuentasDelContribuyente == 1 && q.movilizacionPorLaTotalidad &&
    q.movilizacionAUnaCuenta95ter && q.aportacionesSoloEnDinero && q.soloActivosElegiblesArt348

/-- [LIRPF 95ter.1.f] ¿Se cumplen los requisitos del apartado 1, incluido el límite de 150.000 euros de
aportaciones pendientes de recuperación? -/
def Cuenta95ter.cumpleLosRequisitos (q : Cuenta95ter) : Bool :=
  q.cumpleLosRequisitosSalvoElLimite &&
    q.aportacionesPendientesDeRecuperacion ≤ limiteDeAportacionesPendientes95ter

/-- [LIRPF 95ter.1] Si no se cumplen los requisitos al margen del límite, tampoco se cumplen los del
apartado 1. -/
theorem si_no_cumple_salvo_el_limite_no_cumple_los_requisitos (q : Cuenta95ter)
    (h : q.cumpleLosRequisitosSalvoElLimite = false) : q.cumpleLosRequisitos = false := by
  simp [Cuenta95ter.cumpleLosRequisitos, h]

/-- [LIRPF 95ter.9] ¿Se pierde el régimen por incumplimiento a partir de la fecha indicada? -/
def pierdeElRegimen95ter (c : Criterios) (q : Cuenta95ter) (fechaDelIncumplimiento : Option Fecha) :
    Bool :=
  match fechaDelIncumplimiento with
  | none => false
  | some _ =>
    if q.cumpleLosRequisitos then false
    else if c.elExcesoDeAportacionesSobreElLimiteNoHacePerderElRegimen &&
        q.cumpleLosRequisitosSalvoElLimite then false
    else true

/-- [LIRPF 95ter.2] Valor liquidativo de la cuenta: valor de mercado de los activos integrados más el
efectivo integrado. -/
def valorLiquidativo95ter (valorDeMercadoDeLosActivos efectivoIntegrado : Centimos) : Centimos :=
  valorDeMercadoDeLosActivos + efectivoIntegrado

/-- [LIRPF 95ter.3.a] Ganancia o pérdida patrimonial en la disposición total: valor liquidativo menos
aportaciones pendientes de recuperación. -/
def gananciaTotal95ter (valorLiquidativo aportacionesPendientes : Saldo) : Saldo :=
  valorLiquidativo - aportacionesPendientes

/-- [LIRPF 95ter.1.c] ¿Una movilización de la totalidad de los activos y el efectivo a otra Cuenta de
Ahorro e Inversión Financia Europa es una disposición de la cuenta? -/
def esDisposicionPorMovilizacion (c : Criterios) (movilizacionPorLaTotalidad : Bool)
    (movilizacionAUnaCuenta95ter : Bool) : Bool :=
  !(c.movilizacionDeLaCuenta95terNoEsDisposicion && movilizacionPorLaTotalidad &&
    movilizacionAUnaCuenta95ter)

/-- [LIRPF 95ter.3] Renta que se integra en la base del ahorro con ocasión de una movilización de la
cuenta: la ganancia si la movilización es disposición y nada si no lo es. -/
def rentaPorMovilizacion95ter (c : Criterios) (movilizacionPorLaTotalidad
    movilizacionAUnaCuenta95ter : Bool) (valorLiquidativo aportacionesPendientes : Saldo) : Saldo :=
  if esDisposicionPorMovilizacion c movilizacionPorLaTotalidad movilizacionAUnaCuenta95ter then
    gananciaTotal95ter valorLiquidativo aportacionesPendientes
  else 0

example : esDisposicionPorMovilizacion {} true true = false := by decide
example : esDisposicionPorMovilizacion {} false true = true := by decide
example : esDisposicionPorMovilizacion ⟨true, false, false⟩ true true = true := by decide
example : rentaPorMovilizacion95ter {} true true (euros 100000) (euros 80000) = 0 := by decide
example : rentaPorMovilizacion95ter ⟨true, false, false⟩ true true (euros 100000) (euros 80000) =
    euros 20000 := by decide

/-- [LIRPF 95ter.1.c] Con el criterio por defecto, la movilización íntegra de la cuenta no integra
ninguna renta. -/
theorem la_movilizacion_integra_no_es_disposicion (v p : Int) :
    rentaPorMovilizacion95ter {} true true v p = 0 := by
  simp [rentaPorMovilizacion95ter, esDisposicionPorMovilizacion]

/-- [LIRPF 95ter.1.c] Si la movilización solo traslada parte de los activos o se dirige a otra clase de
cuenta, sí es disposición y se integra la ganancia. -/
theorem la_movilizacion_parcial_es_disposicion (c : Criterios) (v p : Int) :
    rentaPorMovilizacion95ter c false true v p = gananciaTotal95ter v p := by
  simp [rentaPorMovilizacion95ter, esDisposicionPorMovilizacion]

/-- [LIRPF 95ter.3] Las ganancias y pérdidas patrimoniales de la cuenta se integran en la base imponible
del ahorro de acuerdo con el art. 49.1.b). -/
def claseDeBase95ter : ClaseRenta := .ahorro

/-- [LIRPF 95ter.3] La renta de la Cuenta de Ahorro e Inversión Financia Europa va a la base del
ahorro. -/
theorem la_renta_de_la_cuenta_va_a_la_base_del_ahorro : claseDeBase95ter = ClaseRenta.ahorro := rfl

/-- [LIRPF 95ter.3.b] Ganancia o pérdida patrimonial de la disposición parcial: al importe dispuesto se
le aplica la proporción que represente la diferencia entre el valor liquidativo y las aportaciones
pendientes de recuperación respecto de dicho valor liquidativo. -/
def gananciaParcial95ter (importeDispuesto valorLiquidativo aportacionesPendientes : Saldo) : Saldo :=
  importeDispuesto * (valorLiquidativo - aportacionesPendientes) / valorLiquidativo

/-- [LIRPF 95ter.3.b] Aportaciones pendientes de recuperación que se entienden recuperadas con la
disposición: al importe dispuesto se le aplica la proporción de las aportaciones pendientes respecto del
valor liquidativo. -/
def aportacionesRecuperadas95ter (importeDispuesto valorLiquidativo aportacionesPendientes : Saldo) :
    Saldo :=
  importeDispuesto * aportacionesPendientes / valorLiquidativo

/-- [LIRPF 95ter.3.c] La pérdida de una disposición parcial no se integra: minora las ganancias de las
disposiciones posteriores. -/
def perdidaQueMinoraLaDisposicionSiguiente (perdidaPendiente gananciaDeLaDisposicion : Centimos) :
    Centimos :=
  minCentimos perdidaPendiente gananciaDeLaDisposicion

/-- [LIRPF 95ter.3.c] Pérdida que queda pendiente de minorar en disposiciones posteriores. -/
def perdidaQueQuedaPendiente (perdidaPendiente gananciaDeLaDisposicion : Centimos) : Centimos :=
  perdidaPendiente - perdidaQueMinoraLaDisposicionSiguiente perdidaPendiente gananciaDeLaDisposicion

/-- [LIRPF 95ter.4] Exclusión de gravamen de la ganancia atribuible a aportaciones que han permanecido
en la cuenta más de cinco años: el 100 % hasta 10.000 euros y el 20 % de la parte restante.

Simplificación: el límite de 10.000 euros se aplica a la ganancia de cada disposición; el texto lo
fija «por contribuyente en aplicación de este régimen», es decir, acumulado, y este módulo no lleva el
acumulado de ejercicios anteriores.
Caso: dos disposiciones en años distintos, cada una con 8.000 euros de ganancia de aportaciones de más
de cinco años: el módulo excluye los 8.000 euros de cada una (16.000 en total) y el límite acumulado
solo habría excluido 10.000.
Fuente: BOE-A-2006-20764, art. 95 ter.4, letra a) («cuantía máxima total de 10.000 euros por
contribuyente en aplicación de este régimen»). -/
def exclusionDeGravamen95ter (gananciaConMasDeCincoAnios : Centimos) : Centimos :=
  minCentimos gananciaConMasDeCincoAnios (euros 10000) +
    aplicarPorcentaje (gananciaConMasDeCincoAnios -
      minCentimos gananciaConMasDeCincoAnios (euros 10000)) 20

/-- [LIRPF 95ter.8] Renta que se integra por fallecimiento o pérdida de la condición de contribuyente:
el efectivo y el valor de adquisición de los activos integrados menos las aportaciones pendientes de
recuperación y las pérdidas pendientes de integración. -/
def rentaPorFallecimientoOLossDeCondicion (efectivo valorDeAdquisicionDeLosActivos
    aportacionesPendientes perdidasPendientes : Centimos) : Saldo :=
  (efectivo : Saldo) + (valorDeAdquisicionDeLosActivos : Saldo) - (aportacionesPendientes : Saldo) -
    (perdidasPendientes : Saldo)

example : limiteDeAportacionesPendientes95ter = euros 150000 := by decide
example : valorLiquidativo95ter (euros 90000) (euros 10000) = euros 100000 := by decide
example : gananciaTotal95ter (euros 100000) (euros 60000) = euros 40000 := by decide
example : gananciaParcial95ter (euros 100) (euros 1000) (euros 600) = euros 40 := by decide
example : aportacionesRecuperadas95ter (euros 100) (euros 1000) (euros 600) = euros 60 := by decide
example : exclusionDeGravamen95ter (euros 20000) = euros 12000 := by decide
example : exclusionDeGravamen95ter (euros 5000) = euros 5000 := by decide
example : rentaPorFallecimientoOLossDeCondicion (euros 10000) (euros 50000) (euros 40000) 0 =
    euros 20000 := by decide

/-- [LIRPF 95ter.1.a] La cuenta ha de tener un único titular: con dos titulares no se cumple el
requisito. -/
theorem con_dos_titulares_no_se_cumple_el_requisito (q : Cuenta95ter)
    (h : q.numeroDeTitulares = 2) : q.cumpleLosRequisitos = false := by
  simp [Cuenta95ter.cumpleLosRequisitos, Cuenta95ter.cumpleLosRequisitosSalvoElLimite, h]

/-- [LIRPF 95ter.1.a] La titularidad intransmisible es un requisito: si es transmisible, no se
cumple. -/
theorem la_titularidad_transmisible_incumple_el_requisito (q : Cuenta95ter)
    (h : q.titularidadTransmisible = true) : q.cumpleLosRequisitos = false := by
  simp [Cuenta95ter.cumpleLosRequisitos, Cuenta95ter.cumpleLosRequisitosSalvoElLimite, h]

/-- [LIRPF 95ter.1.f] Con aportaciones pendientes de recuperación por encima de 150.000 euros no se
cumple el apartado 1. -/
theorem el_exceso_de_aportaciones_incumple_el_apartado_1 (q : Cuenta95ter)
    (h : limiteDeAportacionesPendientes95ter < q.aportacionesPendientesDeRecuperacion) :
    q.cumpleLosRequisitos = false := by
  have hle : ¬ (q.aportacionesPendientesDeRecuperacion ≤ limiteDeAportacionesPendientes95ter) :=
    Nat.not_le_of_gt h
  simp [Cuenta95ter.cumpleLosRequisitos, hle]

/-- [LIRPF 95ter.9] El incumplimiento de los requisitos hace perder el régimen desde la fecha del
incumplimiento. -/
theorem el_incumplimiento_hace_perder_el_regimen (c : Criterios) (q : Cuenta95ter) (f : Fecha)
    (h : q.cumpleLosRequisitos = false) (hs : q.cumpleLosRequisitosSalvoElLimite = false) :
    pierdeElRegimen95ter c q (some f) = true := by
  simp [pierdeElRegimen95ter, h, hs]

/-- [LIRPF 95ter.9] Mientras no haya incumplimiento no se pierde el régimen. -/
theorem sin_incumplimiento_no_se_pierde_el_regimen (c : Criterios) (q : Cuenta95ter) :
    pierdeElRegimen95ter c q none = false := by
  simp [pierdeElRegimen95ter]

/-- [LIRPF 95ter.1] Cuenta de referencia que cumple todos los requisitos del apartado 1: un titular,
titularidad intransmisible, identificada de forma separada, cuenta única, movilización íntegra a otra
cuenta, aportaciones en dinero, activos elegibles y 100.000 euros de aportaciones pendientes. -/
def cuentaDeReferencia : Cuenta95ter :=
  { numeroDeTitulares := 1
    titularidadTransmisible := false
    identificadaDeFormaSeparada := true
    numeroDeCuentasDelContribuyente := 1
    movilizacionPorLaTotalidad := true
    movilizacionAUnaCuenta95ter := true
    aportacionesSoloEnDinero := true
    soloActivosElegiblesArt348 := true
    aportacionesPendientesDeRecuperacion := euros 100000 }

example : cuentaDeReferencia.cumpleLosRequisitos = true := by decide
example : cuentaDeReferencia.cumpleLosRequisitosSalvoElLimite = true := by decide
example : pierdeElRegimen95ter {} cuentaDeReferencia (some ⟨2026, 1, 1⟩) = false := by decide

/-- [LIRPF 95ter.1.f] Con 160.000 euros de aportaciones pendientes solo incumple el límite. -/
example : ({ cuentaDeReferencia with aportacionesPendientesDeRecuperacion := euros 160000 } :
    Cuenta95ter).cumpleLosRequisitos = false := by decide
example : ({ cuentaDeReferencia with aportacionesPendientesDeRecuperacion := euros 160000 } :
    Cuenta95ter).cumpleLosRequisitosSalvoElLimite = true := by decide

/-- [LIRPF 95ter.9] El exceso de aportaciones hace perder el régimen desde la fecha del incumplimiento
con el criterio por defecto. -/
example : pierdeElRegimen95ter {} { cuentaDeReferencia with aportacionesPendientesDeRecuperacion := euros 160000 } (some ⟨2026, 1, 1⟩) =
    true := by decide

/-- [LIRPF 95ter.9] Si se entiende que el exceso solo deja fuera del régimen la parte que excede del
límite, el régimen no se pierde. -/
example : pierdeElRegimen95ter ⟨true, true, true⟩ { cuentaDeReferencia with aportacionesPendientesDeRecuperacion := euros 160000 } (some ⟨2026, 1, 1⟩) =
    false := by decide

/-- [LIRPF 95ter.9] El criterio del exceso solo cambia el resultado cuando el único requisito
incumplido es el del límite de aportaciones. -/
theorem el_criterio_del_exceso_solo_opera_si_todo_lo_demas_se_cumple (c : Criterios)
    (q : Cuenta95ter) (f : Fecha) (h : q.cumpleLosRequisitosSalvoElLimite = false) :
    pierdeElRegimen95ter c q (some f) = true := by
  have hno : q.cumpleLosRequisitos = false := si_no_cumple_salvo_el_limite_no_cumple_los_requisitos q h
  simp [pierdeElRegimen95ter, hno, h]

/-- [LIRPF 95ter.2] El valor liquidativo es la suma del valor de mercado de los activos y del
efectivo. -/
theorem el_valor_liquidativo_es_la_suma_de_activos_y_efectivo (activos efectivo : Nat) :
    valorLiquidativo95ter activos efectivo = activos + efectivo := rfl

/-- [LIRPF 95ter.3.a] En la disposición total la ganancia es el valor liquidativo menos las
aportaciones pendientes de recuperación. -/
theorem la_ganancia_total_es_el_valor_liquidativo_menos_lo_aportado (v p : Int) :
    gananciaTotal95ter v p = v - p := rfl

/-- [LIRPF 95ter.3.a] Si el valor liquidativo iguala las aportaciones pendientes, no hay ganancia ni
pérdida. -/
theorem sin_diferencia_no_hay_ganancia (v : Int) : gananciaTotal95ter v v = 0 := by
  simp [gananciaTotal95ter]

/-- [LIRPF 95ter.3.b] En la disposición parcial, si el valor liquidativo iguala las aportaciones
pendientes, no hay ganancia que imputar. -/
theorem la_ganancia_parcial_es_cero_sin_diferencia (d v : Int) :
    gananciaParcial95ter d v v = 0 := by
  simp [gananciaParcial95ter]

/-- [LIRPF 95ter.3.b] Si no hay aportaciones pendientes de recuperación, la ganancia de la disposición
parcial es el importe dispuesto. -/
theorem sin_aportaciones_pendientes_la_ganancia_parcial_es_lo_dispuesto (d l : Int) (hl : l ≠ 0) :
    gananciaParcial95ter d l 0 = d := by
  simp only [gananciaParcial95ter, Int.sub_zero]
  exact Int.mul_ediv_cancel d hl

/-- [LIRPF 95ter.3.c] La pérdida de una disposición parcial no se integra: minora las ganancias
posteriores. -/
theorem la_perdida_parcial_minora_la_ganancia_posterior (p g : Nat) :
    perdidaQueMinoraLaDisposicionSiguiente p g ≤ g :=
  minCentimos_le_derecha _ _

/-- [LIRPF 95ter.3.c] La pérdida aplicada más la pendiente reconstruyen la pérdida total. -/
theorem la_perdida_se_reparte_entre_aplicada_y_pendiente (p g : Nat) :
    perdidaQueMinoraLaDisposicionSiguiente p g + perdidaQueQuedaPendiente p g = p :=
  minCentimos_mas_resto p g

/-- [LIRPF 95ter.4] La exclusión de gravamen nunca supera la ganancia atribuible a las aportaciones de
más de cinco años. -/
theorem la_exclusion_no_supera_la_ganancia (g : Nat) : exclusionDeGravamen95ter g ≤ g := by
  unfold exclusionDeGravamen95ter
  by_cases h : g ≤ euros 10000
  · rw [minCentimos_eq_izquierda g (euros 10000) h, Nat.sub_self]
    simp [aplicarPorcentaje]
  · rw [minCentimos_eq_derecha g (euros 10000) h]
    have hg : euros 10000 ≤ g := Nat.le_of_lt (Nat.lt_of_not_le h)
    have h1 : aplicarPorcentaje (g - euros 10000) 20 ≤ g - euros 10000 :=
      aplicarPorcentaje_no_supera _ _ (by decide)
    calc euros 10000 + aplicarPorcentaje (g - euros 10000) 20
        ≤ euros 10000 + (g - euros 10000) := Nat.add_le_add_left h1 _
      _ = g := Nat.add_sub_cancel' hg

/-- [LIRPF 95ter.4] La exclusión alcanza el 100 % de la ganancia hasta 10.000 euros. -/
theorem la_exclusion_es_integral_hasta_diez_mil_euros (g : Nat) (h : g ≤ euros 10000) :
    exclusionDeGravamen95ter g = g := by
  unfold exclusionDeGravamen95ter
  rw [minCentimos_eq_izquierda g (euros 10000) h, Nat.sub_self]
  simp [aplicarPorcentaje]

/-- [LIRPF 95ter.4] De la parte que excede de 10.000 euros se excluye el 20 %. -/
theorem la_exclusion_es_del_veinte_por_ciento_del_resto (g : Nat) (h : euros 10000 < g) :
    exclusionDeGravamen95ter g = euros 10000 + aplicarPorcentaje (g - euros 10000) 20 := by
  unfold exclusionDeGravamen95ter
  rw [minCentimos_eq_derecha g (euros 10000) (Nat.not_le_of_lt h)]

/-- [LIRPF 95ter.5] A los solos efectos del art. 37.2, los valores integrados en la cuenta no se
consideran homogéneos con otros valores del contribuyente. -/
def losValoresDeLaCuentaSonHomogeneosConOtros : Bool := false

/-- [LIRPF 95ter.5] Los valores de la cuenta no son homogéneos con los demás. -/
theorem los_valores_no_son_homogeneos : losValoresDeLaCuentaSonHomogeneosConOtros = false := rfl

/-- [LIRPF 95ter.6] No se aplica el régimen de diferimiento del art. 94.1.a a las operaciones sobre
acciones o participaciones integradas en la cuenta. -/
def aplicaElDiferimientoDel941a (esOperacionDeLaCuenta95ter : Bool) : Bool :=
  !esOperacionDeLaCuenta95ter

/-- [LIRPF 95ter.6] Las operaciones de la cuenta no acceden al diferimiento del art. 94.1.a. -/
theorem la_cuenta_no_aplica_el_diferimiento_del_94 (esOperacionDeLaCuenta : Bool)
    (h : esOperacionDeLaCuenta = true) : aplicaElDiferimientoDel941a esOperacionDeLaCuenta = false := by
  simp [aplicaElDiferimientoDel941a, h]

/-- [LIRPF 95ter.7] Los rendimientos del capital mobiliario del art. 25.1 derivados de los activos de la
cuenta no se consideran integrados en ella y tributan conforme a las normas generales. -/
def losRendimientosDelCapitalMobiliarioSeIntegranEnLaCuenta : Bool := false

/-- [LIRPF 95ter.7] Esos rendimientos del capital mobiliario no se integran en la cuenta. -/
theorem los_rendimientos_no_se_integran_en_la_cuenta :
    losRendimientosDelCapitalMobiliarioSeIntegranEnLaCuenta = false := rfl

/-- [LIRPF 95ter.7] En la reducción de capital con devolución de aportaciones y en la distribución de la
prima de emisión, el importe obtenido minora el valor de adquisición hasta su anulación, sin integrar el
exceso como rendimiento del capital mobiliario. -/
def reduccionDeCapitalEnLaCuenta95ter (importeObtenido valorDeAdquisicion : Centimos) : Centimos :=
  valorDeAdquisicion - minCentimos importeObtenido valorDeAdquisicion

/-- [LIRPF 95ter.7] Esa reducción no integra ningún exceso como rendimiento del capital mobiliario. -/
def laReduccionIntegraUnExcesoComoRendimiento : Bool := false

example : reduccionDeCapitalEnLaCuenta95ter (euros 3000) (euros 10000) = euros 7000 := by decide
example : reduccionDeCapitalEnLaCuenta95ter (euros 12000) (euros 10000) = 0 := by decide

/-- [LIRPF 95ter.7] El exceso sobre el valor de adquisición no se integra como rendimiento: la
reducción solo anula el valor de adquisición. -/
theorem el_exceso_no_se_integra_como_rendimiento :
    laReduccionIntegraUnExcesoComoRendimiento = false := rfl

/-- [LIRPF 95ter.7] El valor de adquisición nunca aumenta con la reducción. -/
theorem la_reduccion_no_aumenta_el_valor_de_adquisicion (importe valor : Nat) :
    reduccionDeCapitalEnLaCuenta95ter importe valor ≤ valor := by
  simp only [reduccionDeCapitalEnLaCuenta95ter]
  exact Nat.sub_le _ _

/-- [LIRPF 95ter.8] En caso de pérdida de la condición de contribuyente por traslado a otro Estado
miembro de la Unión Europea o del Espacio Económico Europeo el contribuyente puede optar por integrar
la renta de una vez o a medida que se transmitan los activos. -/
def opcionDeIntegracionEscalonada (residenciaEnLaUnionEuropeaOEnElEEE : Bool) : Bool :=
  residenciaEnLaUnionEuropeaOEnElEEE

/-- [LIRPF 95ter.8] La opción de integración escalonada solo existe si el traslado es a otro Estado
miembro de la Unión Europea o del Espacio Económico Europeo. -/
theorem sin_traslado_a_la_union_europea_no_hay_opcion :
    opcionDeIntegracionEscalonada false = false := rfl

/-- [LIRPF 95ter.8] La renta por fallecimiento o pérdida de la condición de contribuyente es el efectivo
más el valor de adquisición de los activos, menos las aportaciones pendientes de recuperación y las
pérdidas pendientes. -/
theorem la_renta_por_fallecimiento_descuenta_lo_aportado (efectivo activos aportado perdidas : Nat) :
    rentaPorFallecimientoOLossDeCondicion efectivo activos aportado perdidas =
      (efectivo : Saldo) + (activos : Saldo) - (aportado : Saldo) - (perdidas : Saldo) := rfl

/-- [LIRPF 95ter.9] El incumplimiento se entiende como disposición total de la cuenta en la fecha en que
se produce y no se aplica la exclusión de gravamen del apartado 4. -/
def elIncumplimientoAplicaLaExclusionDeGravamen : Bool := false

/-- [LIRPF 95ter.9] En el incumplimiento no se aplica la exclusión de gravamen. -/
theorem el_incumplimiento_no_aplica_la_exclusion :
    elIncumplimientoAplicaLaExclusionDeGravamen = false := rfl

/-- [LIRPF 95ter.10] Contenido de la información que las entidades proveedoras suministran a la
Administración tributaria. -/
inductive Dato95ter where
  /-- Datos de los titulares de las cuentas. -/
  | titulares
  /-- Activos integrados en la cuenta. -/
  | activosIntegrados
  /-- Aportaciones efectuadas. -/
  | aportaciones
  /-- Operaciones efectuadas. -/
  | operaciones
  /-- Rentas vinculadas a la cuenta. -/
  | rentasVinculadas
  deriving Repr, DecidableEq

/-- [LIRPF 95ter.10] Los cinco conceptos de información del apartado 10. -/
def datosDelApartado10_95ter : List Dato95ter :=
  [.titulares, .activosIntegrados, .aportaciones, .operaciones, .rentasVinculadas]

/-- [LIRPF 95ter.10] El apartado 10 exige información sobre cinco conceptos. -/
theorem se_suministran_cinco_conceptos : datosDelApartado10_95ter.length = 5 := by decide

/-- [LIRPF 95ter.10] Todos los conceptos del apartado 10 están en la lista. -/
theorem todo_concepto_se_suministra (d : Dato95ter) : d ∈ datosDelApartado10_95ter := by
  cases d <;> decide

/-! ## Cuenta de Ahorro e Inversión Financia Europa Reinversión (DA 66.ª) -/

/-- [LIRPF DA66.4] Plazo de reinversión de la disposición adicional sexagésima quinta: seis meses desde
la transmisión de la vivienda. -/
def mesesDePlazoDeReinversionDA65 : Nat := 6

/-- [LIRPF DA66.5] Límite del importe total acumulado de aportaciones a la cuenta Reinversión: 800.000
euros. -/
def limiteDeAportacionesAcumuladasDA66 : Centimos := euros 800000

/-- [LIRPF DA66.6] Plazo del que depende la regularización de la exención por reinversión: cinco años
desde la aportación. -/
def aniosParaLaRegularizacionDA66 : Nat := 5

/-- [LIRPF DA66.1] Cuenta de Ahorro e Inversión Financia Europa Reinversión: cuenta del art. 95 ter
destinada exclusivamente a la reinversión de cantidades procedentes de la transmisión de viviendas en
los términos de la disposición adicional sexagésima quinta. -/
structure CuentaReinversion where
  /-- La cuenta se destina exclusivamente a la reinversión de cantidades procedentes de la transmisión
  de viviendas. -/
  destinadaExclusivamenteAReinversionDeViviendas : Bool
  /-- La cuenta está identificada y separada de otras Cuentas de Ahorro e Inversión Financia Europa. -/
  identificadaYSeparada : Bool
  /-- Número de cuentas Reinversión de las que el contribuyente es titular. -/
  numeroDeCuentasReinversion : Nat
  /-- Número de cuentas del art. 95 ter que no son de la modalidad Reinversión. -/
  numeroDeCuentasOrdinarias : Nat
  /-- La movilización se dirige exclusivamente a otra cuenta Reinversión. -/
  movilizacionAUnaCuentaReinversion : Bool
  /-- La movilización se efectúa por la totalidad de los activos y el efectivo. -/
  movilizacionPorLaTotalidad : Bool
  /-- Movilizaciones efectuadas en el año natural. -/
  movilizacionesEnElAnioNatural : Nat
  /-- Las aportaciones proceden de cantidades obtenidas en la transmisión de viviendas que se
  reinvierten a efectos de la exención de la disposición adicional sexagésima quinta. -/
  aportacionesProcedenDeLaTransmisionDeViviendas : Bool
  /-- Las aportaciones se realizan en dinero. -/
  aportacionesEnDinero : Bool
  /-- Importe acumulado de las aportaciones efectuadas, en céntimos. -/
  aportacionesAcumuladas : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF DA66.2] [LIRPF DA66.3] [LIRPF DA66.4] [LIRPF DA66.5] ¿Cumple la cuenta los requisitos de la
disposición adicional sexagésima sexta? -/
def CuentaReinversion.cumpleLosRequisitos (q : CuentaReinversion) : Bool :=
  q.destinadaExclusivamenteAReinversionDeViviendas && q.identificadaYSeparada &&
    q.numeroDeCuentasReinversion == 1 && q.movilizacionAUnaCuentaReinversion &&
    q.movilizacionPorLaTotalidad && q.movilizacionesEnElAnioNatural ≤ 1 &&
    q.aportacionesProcedenDeLaTransmisionDeViviendas && q.aportacionesEnDinero &&
    q.aportacionesAcumuladas ≤ limiteDeAportacionesAcumuladasDA66

/-- [LIRPF DA66.2] Exclusión de gravamen en la cuenta Reinversión: a la totalidad de la ganancia
atribuible a aportaciones de más de cinco años se le aplica el 20 % de la letra b) del apartado 4 del
art. 95 ter, sin el tramo del 100 % de la letra a). -/
def exclusionDeGravamenReinversion (gananciaConMasDeCincoAnios : Centimos) : Centimos :=
  aplicarPorcentaje gananciaConMasDeCincoAnios 20

/-- [LIRPF DA66.3] Cuentas que computan a efectos del requisito de cuenta única del art. 95 ter.1.c:
la cuenta Reinversión es compatible con una cuenta ordinaria y no lo incumple. -/
def cuentasQueComputanParaLaCuentaUnica (numeroDeCuentasOrdinarias : Nat) : Nat :=
  numeroDeCuentasOrdinarias

/-- [LIRPF DA66.3] Una movilización por año natural como máximo: las movilizaciones de la cuenta
Reinversión son independientes de las de la cuenta ordinaria. -/
def movilizacionesPermitidasEnElAnio : Nat := 1

/-- [LIRPF DA66.3] El número de movilizaciones permitidas en el año natural es una. -/
theorem movilizacionesPermitidasEnElAnio_eq_uno : movilizacionesPermitidasEnElAnio = 1 := rfl

/-- [LIRPF DA66.5] Las disposiciones totales o parciales no minoran el importe acumulado de las
aportaciones a efectos del límite de 800.000 euros. -/
def importeAcumuladoTrasDisposicion (aportacionesAcumuladas _importeDispuesto : Centimos) : Centimos :=
  aportacionesAcumuladas

/-- [LIRPF DA66.6] Procede regularizar la exención por reinversión de la disposición adicional
sexagésima quinta cuando se dispone de la cuenta antes de cinco años desde la aportación, salvo
fallecimiento del contribuyente. -/
def procedeLaRegularizacion (aniosDesdeLaAportacion : Nat) (fallecimiento : Bool) : Bool :=
  aniosDesdeLaAportacion < 5 && !fallecimiento

/-- [LIRPF DA66.7] Información específica que debe suministrarse respecto de las cuentas Reinversión,
además de la del art. 95 ter.10. -/
inductive DatoReinversion where
  /-- Procedencia de las aportaciones y su vinculación con las transmisiones de viviendas. -/
  | procedenciaDeLasAportaciones
  /-- Fechas e importes de las transmisiones y de las aportaciones. -/
  | fechasEImportes
  /-- Importe acumulado de las aportaciones a efectos del límite de 800.000 euros. -/
  | importeAcumulado
  /-- Datos necesarios para la exclusión de gravamen del art. 95 ter.4. -/
  | datosParaLaExclusionDeGravamen
  /-- Datos necesarios para la exención por reinversión de la disposición adicional sexagésima
  quinta. -/
  | datosParaLaExencionPorReinversion
  deriving Repr, DecidableEq

/-- [LIRPF DA66.7] Los cinco conceptos de información específica de la cuenta Reinversión. -/
def datosDeLaReinversion : List DatoReinversion :=
  [.procedenciaDeLasAportaciones, .fechasEImportes, .importeAcumulado,
   .datosParaLaExclusionDeGravamen, .datosParaLaExencionPorReinversion]

example : mesesDePlazoDeReinversionDA65 = 6 := by decide
example : limiteDeAportacionesAcumuladasDA66 = euros 800000 := by decide
example : exclusionDeGravamenReinversion (euros 20000) = euros 4000 := by decide
example : exclusionDeGravamenReinversion (euros 5000) = euros 1000 := by decide
example : procedeLaRegularizacion 3 false = true := by decide
example : procedeLaRegularizacion 5 false = false := by decide
example : procedeLaRegularizacion 3 true = false := by decide
example : cuentasQueComputanParaLaCuentaUnica 1 = 1 := by decide
example : importeAcumuladoTrasDisposicion (euros 500000) (euros 100000) = euros 500000 := by decide
example : datosDeLaReinversion.length = 5 := by decide

/-- [LIRPF DA66.2] La cuenta Reinversión no aplica el tramo del 100 % del art. 95 ter.4.a): solo
excluye el 20 % de la totalidad de la ganancia proporcional. -/
theorem la_reinversion_no_aplica_el_cien_por_ciento (g : Nat) :
    exclusionDeGravamenReinversion g = aplicarPorcentaje g 20 := rfl

/-- [LIRPF DA66.2] Mientras la ganancia no supere los 10.000 euros, la cuenta ordinaria excluye la
totalidad y la cuenta Reinversión solo el 20 %: la Reinversión excluye menos. -/
theorem la_reinversion_excluye_menos_que_la_cuenta_ordinaria (g : Nat) (h : g ≤ euros 10000) :
    exclusionDeGravamenReinversion g ≤ exclusionDeGravamen95ter g := by
  rw [la_exclusion_es_integral_hasta_diez_mil_euros g h]
  exact aplicarPorcentaje_no_supera g 20 (by decide)

/-- [LIRPF DA66.2] La exclusión de la cuenta Reinversión nunca supera la ganancia. -/
theorem la_reinversion_no_excluye_mas_que_la_ganancia (g : Nat) :
    exclusionDeGravamenReinversion g ≤ g :=
  aplicarPorcentaje_no_supera g 20 (by decide)

/-- [LIRPF DA66.3] La titularidad de una cuenta Reinversión es compatible con la de una cuenta
ordinaria sin incumplir el requisito de cuenta única del art. 95 ter.1.c: solo computan las
ordinarias. -/
theorem la_titularidad_de_las_dos_modalidades_es_compatible (q : CuentaReinversion)
    (h : q.numeroDeCuentasOrdinarias = 1) :
    cuentasQueComputanParaLaCuentaUnica q.numeroDeCuentasOrdinarias = 1 := by
  simp [cuentasQueComputanParaLaCuentaUnica, h]

/-- [LIRPF DA66.3] El contribuyente solo puede ser titular de una cuenta Reinversión. -/
theorem con_dos_cuentas_de_reinversion_no_se_cumple_el_requisito (q : CuentaReinversion)
    (h : q.numeroDeCuentasReinversion = 2) : q.cumpleLosRequisitos = false := by
  simp [CuentaReinversion.cumpleLosRequisitos, h]

/-- [LIRPF DA66.3] Solo se puede efectuar una movilización por año natural. -/
theorem con_dos_movilizaciones_no_se_cumple_el_requisito (q : CuentaReinversion)
    (h : 1 < q.movilizacionesEnElAnioNatural) : q.cumpleLosRequisitos = false := by
  have hle : ¬ (q.movilizacionesEnElAnioNatural ≤ 1) := Nat.not_le_of_gt h
  simp [CuentaReinversion.cumpleLosRequisitos, hle]

/-- [LIRPF DA66.4] Las aportaciones han de proceder de la transmisión de viviendas y realizarse en
dinero. -/
theorem sin_aportaciones_de_viviendas_no_se_cumple_el_requisito (q : CuentaReinversion)
    (h : q.aportacionesProcedenDeLaTransmisionDeViviendas = false) :
    q.cumpleLosRequisitos = false := by
  simp [CuentaReinversion.cumpleLosRequisitos, h]

/-- [LIRPF DA66.4] Las aportaciones en especie incumplen el requisito. -/
theorem con_aportaciones_en_especie_no_se_cumple_el_requisito (q : CuentaReinversion)
    (h : q.aportacionesEnDinero = false) : q.cumpleLosRequisitos = false := by
  simp [CuentaReinversion.cumpleLosRequisitos, h]

/-- [LIRPF DA66.5] Por encima de 800.000 euros de aportaciones acumuladas no se cumple el requisito. -/
theorem el_exceso_de_aportaciones_acumuladas_incumple_el_requisito (q : CuentaReinversion)
    (h : limiteDeAportacionesAcumuladasDA66 < q.aportacionesAcumuladas) :
    q.cumpleLosRequisitos = false := by
  have hle : ¬ (q.aportacionesAcumuladas ≤ limiteDeAportacionesAcumuladasDA66) :=
    Nat.not_le_of_gt h
  simp [CuentaReinversion.cumpleLosRequisitos, hle]

/-- [LIRPF DA66.5] Las disposiciones no minoran el importe acumulado de las aportaciones: el importe
acumulado no depende de lo dispuesto ni puede servir para volver a aportar hasta el límite. -/
theorem las_disposiciones_no_reducen_el_importe_acumulado (acumulado dispuesto : Nat) :
    importeAcumuladoTrasDisposicion acumulado dispuesto = acumulado := rfl

/-- [LIRPF DA66.6] Disponer de la cuenta antes de cinco años obliga a regularizar la exención por
reinversión. -/
theorem la_disposicion_antes_de_cinco_anios_obliga_a_regularizar (anios : Nat) (h : anios < 5) :
    procedeLaRegularizacion anios false = true := by
  simp [procedeLaRegularizacion, h]

/-- [LIRPF DA66.6] A partir de cinco años no hay regularización. -/
theorem la_disposicion_despues_de_cinco_anios_no_obliga_a_regularizar (anios : Nat)
    (h : 5 ≤ anios) : procedeLaRegularizacion anios false = false := by
  have hno : ¬ anios < 5 := Nat.not_lt.mpr h
  simp [procedeLaRegularizacion, hno]

/-- [LIRPF DA66.6] El fallecimiento del contribuyente no se entiende como incumplimiento del plazo. -/
theorem el_fallecimiento_no_incumple_el_plazo (anios : Nat) :
    procedeLaRegularizacion anios true = false := by
  simp [procedeLaRegularizacion]

/-- [LIRPF DA66.7] Los cinco conceptos de información específica de la cuenta Reinversión. -/
theorem se_suministran_cinco_datos_de_la_reinversion : datosDeLaReinversion.length = 5 := by decide

/-- [LIRPF DA66.7] Todo concepto de información de la cuenta Reinversión está en la lista. -/
theorem todo_dato_de_la_reinversion_se_suministra (d : DatoReinversion) :
    d ∈ datosDeLaReinversion := by
  cases d <;> decide

/-! ## Propuestas para el núcleo

Las utilidades de importes de este módulo las necesitan todos los módulos de `LeyEspanola/IRPF/` y
están aquí porque `LeyEspanola.IRPF.Tipos` no las trae y este módulo no puede editarlo. Conviene
llevarlas a `Tipos.lean` o a un `LeyEspanola/IRPF/Importes.lean` compartido:

* `sumaDeImportes` y `sumaDeImportes_ceros`;
* las ecuaciones de `minCentimos`: `minCentimos_eq_izquierda`, `minCentimos_eq_derecha`,
  `minCentimos_le_izquierda`, `minCentimos_le_derecha` y `minCentimos_mas_resto`;
* `aplicarPorcentaje_no_supera` (un porcentaje de hasta el 100 % nunca supera la base);
* `restaDeEnteros_no_supera` (restar un importe positivo no aumenta un saldo).
-/
