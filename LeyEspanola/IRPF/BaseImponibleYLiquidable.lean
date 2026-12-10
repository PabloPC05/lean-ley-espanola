import LeyEspanola.IRPF.Tipos

/-!
# Base imponible y base liquidable del IRPF (Ley 35/2006)

Formaliza la determinación de la base imponible y de la base liquidable del Impuesto sobre la Renta
de las Personas Físicas a partir del texto consolidado de la Ley 35/2006 (BOE-A-2006-20764).

Se formaliza:

* el esquema general del [LIRPF 15]: la base imponible es la renta del contribuyente ([LIRPF 15.1]),
  el orden de cuantificación del art. 15.2 (calificación y cuantificación por el origen, reducciones
  sobre el rendimiento íntegro o neto, e integración y compensación, [LIRPF 15.2]), la base liquidable
  como resultado de practicar las reducciones por dependencia y envejecimiento y pensiones
  compensatorias ([LIRPF 15.3]) y la no sujeción de las rentas que no exceden del mínimo personal y
  familiar ([LIRPF 15.4]);
* la clasificación de cada renta como renta general ([LIRPF 44], [LIRPF 45]) o renta del ahorro
  ([LIRPF 46]), con el reparto que el art. 46.a) hace del exceso de los capitales propios cedidos a
  una entidad vinculada sobre tres veces los fondos propios;
* la división de la base imponible en general y del ahorro ([LIRPF 47.1], [LIRPF 47.2]);
* la integración y compensación en la base imponible general ([LIRPF 48]): compartimento a)
  (rendimientos e imputaciones) y compartimento b) (ganancias y pérdidas no derivadas de
  transmisiones), la compensación del b) negativo con el 25 % del a) positivo y el arrastre del resto
  a los cuatro años siguientes, con la compensación de la cuantía máxima cada ejercicio;
* la integración y compensación en la base imponible del ahorro ([LIRPF 49.1], [LIRPF 49.2]): los dos
  compartimentos del art. 46, la compensación cruzada recíproca con el límite del 25 % del saldo
  positivo que el otro compartimento obtiene en el mismo período impositivo y el arrastre a los cuatro
  años siguientes;
* la base liquidable general y del ahorro ([LIRPF 50.1], [LIRPF 50.2]): el orden de las reducciones
  (arts. 51, 53, 54, 55 y disposición adicional undécima), la prohibición de que la base liquidable
  general resulte negativa por esas reducciones, el remanente de la reducción del art. 55 que pasa a
  reducir la base liquidable del ahorro y la compensación de las bases liquidables generales
  negativas en los cuatro años siguientes ([LIRPF 50.3]);
* las reducciones por sistemas de previsión social ([LIRPF 51] y [LIRPF 52]): el límite conjunto del
  30 % de la suma de los rendimientos netos del trabajo y de actividades económicas y de 1.500 euros
  anuales ([LIRPF 52.1]), los incrementos de 8.500 euros (contribuciones empresariales y aportaciones
  del trabajador al mismo instrumento, incluida la que la empresa hace por decisión del trabajador,
  dentro del cuadro del [LIRPF 52.1.1.º]), de 4.250 euros (autónomos) y de 5.000 euros (primas de
  seguros colectivos de dependencia satisfechas por la empresa), el tope conjunto de 8.500 euros de los
  dos primeros incrementos, el límite de 1.500 euros de las primas de dependencia de todas las personas
  que las satisfacen ([LIRPF 51.5]), las aportaciones a favor del cónyuge ([LIRPF 51.7]) y el traslado
  del exceso a los cinco ejercicios siguientes ([LIRPF 52.2]);
* los sistemas constituidos a favor de personas con discapacidad ([LIRPF 53.1], [LIRPF 53.2]) y las
  aportaciones a patrimonios protegidos ([LIRPF 54.1], [LIRPF 54.2], [LIRPF 54.4], [LIRPF 54.5]);
* las pensiones compensatorias a favor del cónyuge y las anualidades por alimentos distintas de las
  fijadas a favor de los hijos ([LIRPF 55]).

Simplificaciones:

* Los métodos de determinación de la base imponible del art. 16 y la cuantificación de cada fuente de
  renta (arts. 17 a 43) quedan fuera del módulo: la base imponible se recibe ya cuantificada como
  compartimentos a) y b), tal como los define el art. 47.2.
  Caso: un contribuyente con 30.000 euros de rendimientos netos del trabajo y una pérdida patrimonial
  de 3.000 euros por transmisión de acciones entra en el modelo como a) = 3.000.000 y b) = -300.000
  céntimos ya calculados por los arts. 17 a 43; el módulo decide su base imponible general.
  Fuente: LIRPF arts. 16 y 47.2, texto consolidado BOE-A-2006-20764.
* Todos los importes van en céntimos de euro (`Centimos` y `Saldo` de `LeyEspanola.IRPF.Tipos`), de
  modo que las operaciones son exactas y decidibles; el redondeo de los porcentajes es el truncamiento
  de `aplicarPorcentaje` y `aplicarPB`.
  Caso: el 25 % de 10.000 euros (1.000.000 céntimos) son 250.000 céntimos exactos, y el 25 % de 3
  céntimos da 0 y no 1.
  Fuente: LIRPF arts. 48, 49.1 y 52.1 (porcentajes) y Ley 46/1998, art. 11 (redondeo al céntimo).
* El reparto proporcional del rendimiento del art. 46.a) entre renta general y del ahorro usa división
  entera: el rendimiento «correspondiente al exceso» se calcula como rendimiento por exceso partido
  por capitales cedidos.
  Caso: un rendimiento de 5.000 euros con un exceso de 400.000 céntimos sobre 1.000.000 de céntimos de
  capitales cedidos da 200.000 céntimos, 2.000 euros, a la renta general.
  Fuente: LIRPF art. 46.a), párrafo segundo («los rendimientos... correspondientes al exceso»), texto
  consolidado BOE-A-2006-20764.
* El prorrateo «de forma proporcional» del art. 53.1.b) entre las personas que aportan a favor de una
  misma persona con discapacidad se calcula sobre las aportaciones computables y con truncamiento.
  Caso: dos parientes que aportan 10.000 y 2.000 euros, con un remanente de 24.250 euros, reducen
  20.208 y 4.041 céntimos de la parte proporcional antes de los topes por aportante.
  Fuente: LIRPF art. 53.1.b), texto consolidado BOE-A-2006-20764.
* La reducción por aportaciones a la mutualidad de previsión social de deportistas profesionales
  (disposición adicional undécima, a la que remite el art. 50.1) se modela como un importe más del
  bloque de reducciones, con el límite de 24.250 euros de la DA 11, apartado uno.5.a).
  Caso: un deportista de alto nivel que aporta 25.000 euros reduce 24.250 euros y traslada el resto a
  los cinco ejercicios siguientes.
  Fuente: LIRPF disposición adicional undécima, apartado uno.5, texto consolidado BOE-A-2006-20764.

Interpretaciones:

* El art. 46.a) dice que formarán parte de la renta general los rendimientos «correspondientes al
  exceso» de los capitales propios cedidos sobre tres veces los fondos propios; se interpreta que la
  correspondencia es proporcional al exceso, no que todo el rendimiento pase a la renta general
  (bifurcación `Criterios.excesoVinculadasProporcional`).
  Caso: 10.000 euros cedidos, fondos propios imputables de 8.000 y rendimiento de 5.000: por el exceso
  de 4.000 van a la renta general 2.000 euros si el reparto es proporcional y 5.000 si se atribuye todo
  el rendimiento.
  Fuente: LIRPF art. 46.a), párrafo segundo, texto consolidado BOE-A-2006-20764.
* El art. 48 exige compensar «en la cuantía máxima que permita cada uno de los ejercicios siguientes» y
  prohíbe practicar la compensación fuera del plazo de cuatro años; se interpreta que las pérdidas
  pendientes se compensan de la más antigua a la más moderna, para que ninguna caduque mientras quede
  capacidad (bifurcación `Criterios.compensarPrimeroLosMasAntiguos`).
  Caso: con 1.000 euros de capacidad y pendientes de 1.000 (2021) y 1.500 (2022), el orden por
  antigüedad deja pendiente sólo la de 2022 y la de 2021 no caduca; el orden inverso deja 1.000 euros
  de 2021, que caduca en 2025.
  Fuente: LIRPF arts. 48 y 49.2, texto consolidado BOE-A-2006-20764.
* El art. 49.1.a) limita la compensación de los rendimientos negativos de la base del ahorro al 25 por
  ciento del «saldo positivo de las rentas previstas en la letra b) de este apartado, obtenido en el
  mismo período impositivo», esto es, al saldo del propio ejercicio, no al que resulta de minorarlo con
  las pérdidas pendientes de ejercicios anteriores; esa misma lectura aplica el manual de la AEAT.
  Caso: con 4.000 euros de ganancias del ejercicio, 800 de rendimientos negativos del propio ejercicio y
  pendientes de 700 (2021), 2.100 (2022) y 500 (2021), la base imponible del ahorro es 200 euros porque
  el techo es 1.000 (el 25 % de 4.000) y se agota con 800 + 200; midiendo el 25 % sobre el saldo ya
  minorado por los pendientes (1.200) el techo sería 300 y la base 900. El supuesto inverso —ganancias
  negativas contra rendimientos positivos— se modela con la misma regla por la simetría del art. 49.1.b);
  ese caso práctico no publica cifras de él.
  Fuente: LIRPF art. 49.1.a), párrafo segundo, texto consolidado BOE-A-2006-20764, y Manual práctico de
  Renta 2025, capítulo 12, caso práctico
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html).
* El art. 53.1.b) ordena reducir «en primer lugar» las aportaciones de la propia persona con
  discapacidad y, sólo si no alcanzan los 24.250 euros, las de otras personas «de forma proporcional»;
  el texto no dice proporcional a qué, y se interpreta proporcional a lo aportado por cada una
  (bifurcación `Criterios.prorrateoArt53ProporcionalALaAportacion`).
  Caso: con un remanente de 24.250 euros y aportaciones de 10.000 y 2.000 euros, el reparto
  proporcional da 20.208 y 4.041 céntimos y el reparto por partes iguales 10.000 y 10.000 euros una vez
  aplicados los topes por aportante.
  Fuente: LIRPF art. 53.1.b), texto consolidado BOE-A-2006-20764.
* El art. 52.1.1.º condiciona el incremento del límite de hasta 8.500 euros, no el tratamiento de lo
  aportado: el cuadro de coeficientes decide qué parte de la aportación del trabajador al mismo instrumento
  amplía el límite, y una vez fijado éste se contrasta con el total de lo aportado, que no se recorta por el
  cuadro.
  Caso: con una contribución empresarial de 500 euros, una aportación del trabajador de 3.000 y 20.000 de
  rendimientos netos del trabajo, el cuadro limita el incremento a 1.250 euros y el límite conjunto sube a
  3.250 (1.500 más 500 más 1.250); como lo aportado son 3.500, la reducción es 3.250 y no los 1.750 que
  saldrían si el cuadro recortara también el total.
  Fuente: LIRPF art. 52.1.1.º («por importe igual o inferior a las cantidades que resulten del siguiente
  cuadro») y art. 52.1, texto consolidado BOE-A-2006-20764.
* Las cantidades aportadas por la empresa que deriven de una decisión del trabajador se computan como
  aportaciones del trabajador y no como contribución empresarial: se suman a la aportación de éste para
  medirla contra el cuadro y no engordan la base sobre la que el cuadro se aplica. Se modelan en un campo
  aparte (`aportacionesEmpresaPorDecisionTrabajador`), distinto de la contribución empresarial ordinaria,
  para no computarlas dos veces.
  Caso: con 500 euros de contribución empresarial ordinaria y 4.000 euros más aportados por la empresa por
  decisión del trabajador, el cuadro de los 500 euros admite 1.250 y la reducción es 3.250 euros; computar
  esos 4.000 como contribución empresarial daría un incremento de 4.500 y una reducción de 4.500.
  Fuente: LIRPF art. 52.1.1.º, párrafo final («las cantidades aportadas por la empresa que deriven de una
  decisión del trabajador tendrán la consideración de aportaciones del trabajador»), texto consolidado
  BOE-A-2006-20764.

No formalizado:

- [LIRPF 51.1] no formalizado: los requisitos de los planes de pensiones y de los fondos de pensiones
  europeos se remiten a la Directiva 2003/41/CE y al texto refundido de la Ley de Regulación de los
  Planes y Fondos de Pensiones; se formaliza sólo que sus aportaciones entran en el límite del art. 52.
- [LIRPF 51.2] no formalizado: los requisitos subjetivos y de indisponibilidad de las mutualidades de
  previsión social se remiten a los apartados 6 y 8 del art. 8 del texto refundido de la Ley de
  Regulación de los Planes y Fondos de Pensiones, que no es la norma de este módulo.
- [LIRPF 51.3] no formalizado en parte: se formaliza la exigencia de que el contribuyente sea tomador,
  asegurado y beneficiario del plan de previsión asegurado; las contingencias cubiertas, la garantía de
  interés, las técnicas actuariales y el condicionado de la póliza son requisitos reglamentarios o
  remisiones al texto refundido.
- [LIRPF 51.4] no formalizado: los requisitos de los planes de previsión social empresarial se remiten a
  la disposición adicional primera del texto refundido de la Ley de Regulación de los Planes y Fondos de
  Pensiones; se formaliza sólo su inclusión en el límite del art. 52.
- [LIRPF 51.6] no formalizado: el conjunto máximo de aportaciones se remite al art. 5.3 del texto
  refundido de la Ley de Regulación de los Planes y Fondos de Pensiones y se recibe como parámetro
  (`LimitesAportaciones`).
- [LIRPF 53.3] no formalizado: la no sujeción de estas aportaciones al Impuesto sobre Sucesiones y
  Donaciones es materia de otro impuesto.
- [LIRPF 53.4] no formalizado: la remisión a los apartados 8 y 9 del art. 51 se resuelve reutilizando
  las definiciones de este módulo para la reposición y la forma de percepción.
- [LIRPF 54.3] no formalizado: la valoración de las aportaciones no dinerarias se remite al art. 18 de
  la Ley 49/2002, que no es la norma de este módulo.
- [LIRPF 54.5] no formalizado en parte: se formaliza el plazo de cuatro años en que la disposición
  obliga a reponer; la comunicación al empleador y la infracción tributaria leve con multa de 400 euros
  corresponden al régimen sancionador de la Ley 58/2003.
- [LIRPF 61 bis] no formalizado: el precepto está suprimido por el art. 1.38 de la Ley 26/2014, de 27 de
  noviembre, y no contiene ninguna regla vigente que formalizar.

Dudas y fricciones del texto:

* Laguna: el art. 48 no dice qué ocurre si el compartimento a) es negativo y el b) también; el modelo
  deja la base imponible general negativa y la conduce al art. 50.3, que es la única regla de
  compensación de bases negativas que el texto da.
  Caso: a) = -1.000 y b) = -500 euros dan base imponible general de -1.000 euros, porque el b) negativo
  sólo puede compensarse con un a) positivo, y base liquidable general de -1.000, compensable en los
  cuatro años siguientes.
  Fuente: LIRPF arts. 48 y 50.3, texto consolidado BOE-A-2006-20764.
* Fricción: el art. 15.3 y el art. 50.1 enumeran las reducciones de la base liquidable de forma
  distinta (el 15.3 habla de «dependencia y envejecimiento y pensiones compensatorias» y el 50.1 de los
  arts. 51, 53, 54, 55 y la disposición adicional undécima); se sigue la enumeración del art. 50.1, que
  es la regla de cálculo.
  Caso: una reducción por aportaciones a un plan de pensiones no es «de dependencia o envejecimiento»,
  pero el art. 50.1 la incluye en la base liquidable general.
  Fuente: LIRPF arts. 15.3 y 50.1, texto consolidado BOE-A-2006-20764.
-/

namespace LeyEspanola.IRPF.BaseImponibleYLiquidable

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Arts. 48 y 49: ¿se compensan antes las pérdidas pendientes más antiguas? `true` = sí, porque el
  art. 48 obliga a compensar «en la cuantía máxima que permita cada uno de los ejercicios siguientes»
  y prohíbe que la compensación se practique fuera del plazo de cuatro años (lectura adoptada);
  `false` = se compensan antes las más recientes.
  Caso: con 1.000 euros de capacidad y pendientes de 1.000 (2021) y 1.500 (2022), con `true` el cierre
  deja pendiente sólo la de 2022 y con `false` deja 1.000 euros de 2021, que caduca en 2025. En la base
  del ahorro decide además qué partida consume el techo compartido del 25 %: en el caso práctico del
  manual de 2025, con `true` se compensa el pendiente de rendimientos de 2021 (500) y quedan 300 del
  negativo del propio ejercicio (no caducan); con `false` se compensa antes el propio ejercicio (800) y
  los 300 que quedan son de 2021, que caducan. La base es 200 en las dos lecturas.
  Fuente: LIRPF arts. 48 y 49.2, texto consolidado BOE-A-2006-20764, y Manual práctico de Renta 2025,
  capítulo 12, caso práctico
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html). -/
  compensarPrimeroLosMasAntiguos : Bool := true
  /-- Art. 53.1.b): el reparto entre las personas que aportan a favor de una misma persona con
  discapacidad es proporcional a lo aportado (`true`, lectura adoptada) o por partes iguales (`false`).
  Caso: con un remanente de 24.250 euros y aportaciones de 10.000 y 2.000 euros, `true` reparte 20.208 y
  4.041 céntimos antes de los topes y `false` 12.125 euros para cada una, luego topadas a 10.000.
  Fuente: LIRPF art. 53.1.b) («de forma proporcional»), texto consolidado BOE-A-2006-20764. -/
  prorrateoArt53ProporcionalALaAportacion : Bool := true
  /-- Art. 46.a): el rendimiento que pasa a la renta general por el exceso de capitales cedidos a una
  entidad vinculada es el proporcional al exceso (`true`, lectura adoptada) o el rendimiento entero
  (`false`).
  Caso: 10.000 euros cedidos, fondos propios imputables de 8.000 y rendimiento de 5.000: con `true` van
  a la renta general 2.000 euros y con `false` 5.000.
  Fuente: LIRPF art. 46.a), párrafo segundo, texto consolidado BOE-A-2006-20764. -/
  excesoVinculadasProporcional : Bool := true

/-! ## Auxiliares aritméticos -/

/-- `minCentimos` nunca excede el primer importe. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a :=
  Nat.min_le_left a b

/-- `minCentimos` nunca excede el segundo importe. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b :=
  Nat.min_le_right a b

/-- Si el primer importe no supera al segundo, el mínimo es el primero. -/
theorem minCentimos_eq_izquierda {a b : Centimos} (h : a ≤ b) : minCentimos a b = a :=
  Nat.min_eq_left h

/-- Si el segundo importe no supera al primero, el mínimo es el segundo. -/
theorem minCentimos_eq_derecha {a b : Centimos} (h : b ≤ a) : minCentimos a b = b :=
  Nat.min_eq_right h

/-- Un porcentaje no superior al 100 % nunca excede la base sobre la que se aplica. -/
theorem porcentaje_no_supera_la_base (base pct : Centimos) (h : pct ≤ 100) :
    aplicarPorcentaje base pct ≤ base := by
  unfold aplicarPorcentaje
  have h1 : base * pct ≤ base * 100 := Nat.mul_le_mul_left base h
  have h2 : base * pct / 100 ≤ base * 100 / 100 := Nat.div_le_div_right h1
  have h3 : base * 100 / 100 = base := by
    rw [Nat.mul_comm base 100]
    exact Nat.mul_div_cancel_left base (by decide : 0 < 100)
  rw [h3] at h2
  exact h2

/-- La parte negativa de un saldo no negativo es cero. -/
theorem parteNegativa_cero {s : Saldo} (h : 0 ≤ s) : parteNegativa s = 0 := by
  unfold parteNegativa
  exact Int.toNat_of_nonpos (by simpa using Int.neg_le_neg h)

/-- La parte positiva de un saldo no positivo es cero. -/
theorem partePositiva_cero {s : Saldo} (h : s ≤ 0) : partePositiva s = 0 := by
  unfold partePositiva
  exact Int.toNat_of_nonpos h

/-- Restar en céntimos nunca aumenta el importe. -/
theorem restarSinNegativo_le (a b : Centimos) : restarSinNegativo a b ≤ a := by
  simp [restarSinNegativo]

/-- La parte positiva menos la parte negativa devuelve el saldo. -/
theorem saldo_positiva_menos_negativa (s : Saldo) :
    (partePositiva s : Int) - (parteNegativa s : Int) = s := by
  rcases Int.le_total 0 s with h | h
  · have h1 : (partePositiva s : Int) = s := Int.toNat_of_nonneg h
    rw [h1, parteNegativa_cero h]
    simp
  · have h1 : partePositiva s = 0 := partePositiva_cero h
    have h2 : (parteNegativa s : Int) = -s := by
      unfold parteNegativa
      exact Int.toNat_of_nonneg (by omega)
    rw [h1, h2]
    simp

/-! ## Plazos de arrastre de los arts. 48 a 54 -/

/-- [LIRPF 48] El saldo negativo del compartimento b) se compensa en los cuatro años siguientes. -/
def plazoArrastreGeneral : Nat := 4

/-- [LIRPF 49.1] La base imponible del ahorro se compensa en los cuatro años siguientes. -/
def plazoArrastreAhorro : Nat := 4

/-- [LIRPF 50.3] La base liquidable general negativa se compensa en los cuatro años siguientes. -/
def plazoArrastreBaseLiquidable : Nat := 4

/-- [LIRPF 52.2] El exceso de aportaciones a sistemas de previsión social se traslada a los cinco
ejercicios siguientes. -/
def plazoTrasladoPrevisionSocial : Nat := 5

/-- [LIRPF 53.1.c)] El exceso de aportaciones a favor de personas con discapacidad se traslada a los
cinco ejercicios siguientes. -/
def plazoTrasladoDiscapacidad : Nat := 5

/-- [LIRPF 54.2] El exceso de aportaciones a patrimonios protegidos se traslada a los cuatro períodos
impositivos siguientes. -/
def plazoTrasladoPatrimonioProtegido : Nat := 4

/-- ¿Cae `actual` dentro de los `plazo` ejercicios siguientes al ejercicio `origen`? El ejercicio de
origen no cuenta: la compensación se practica en los ejercicios posteriores. -/
def DentroDePlazoEn (plazo origen actual : Nat) : Prop :=
  origen < actual ∧ actual ≤ origen + plazo

instance (plazo origen actual : Nat) : Decidable (DentroDePlazoEn plazo origen actual) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 48] [LIRPF 49.1] [LIRPF 50.3] El plazo general de arrastre es de cuatro años. -/
def DentroDePlazo (origen actual : Nat) : Prop :=
  DentroDePlazoEn plazoArrastreGeneral origen actual

instance (origen actual : Nat) : Decidable (DentroDePlazo origen actual) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIRPF 52.2] [LIRPF 53.1.c)] El plazo de traslado de la previsión social es de cinco años. -/
def DentroDeCincoAnios (origen actual : Nat) : Prop :=
  DentroDePlazoEn plazoTrasladoPrevisionSocial origen actual

instance (origen actual : Nat) : Decidable (DentroDeCincoAnios origen actual) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DentroDePlazo 2020 2024 := by decide
example : ¬ DentroDePlazo 2020 2020 := by decide
example : ¬ DentroDePlazo 2020 2025 := by decide
example : DentroDeCincoAnios 2020 2025 := by decide
example : ¬ DentroDeCincoAnios 2020 2026 := by decide

/-- [LIRPF 48] [LIRPF 52.2] La previsión social tiene un año más de arrastre que las bases
imponibles, y el patrimonio protegido arrastra igual que la base imponible general. -/
theorem prevision_social_arrastra_un_anio_mas :
    plazoArrastreGeneral < plazoTrasladoPrevisionSocial ∧
      plazoTrasladoPatrimonioProtegido = plazoArrastreGeneral := by
  decide

/-- [LIRPF 48] Un saldo negativo de b) no puede compensarse en el quinto año siguiente. -/
theorem el_arrastre_general_caduca_a_los_cuatro (origen : Nat) :
    ¬ DentroDePlazo origen (origen + 5) := by
  unfold DentroDePlazo DentroDePlazoEn plazoArrastreGeneral
  omega

/-- [LIRPF 52.2] El exceso de previsión social sí alcanza el quinto año siguiente. -/
theorem el_traslado_de_prevision_social_alcanza_el_quinto (origen : Nat) :
    DentroDeCincoAnios origen (origen + 5) := by
  unfold DentroDeCincoAnios DentroDePlazoEn plazoTrasladoPrevisionSocial
  omega

/-! ## Art. 15: determinación de la base imponible y liquidable -/

/-- [LIRPF 15.2] Los tres pasos del art. 15.2, en el orden legal. -/
inductive PasoArt15 where
  /-- 1.º Calificar y cuantificar las rentas con arreglo a su origen. -/
  | calificacion
  /-- 2.º Aplicar las reducciones sobre el rendimiento íntegro o neto de cada fuente. -/
  | reducciones
  /-- 3.º Integrar y compensar las rentas según su origen y su clase. -/
  | integracion
  deriving Repr, DecidableEq

/-- [LIRPF 15.2] El orden del art. 15.2. -/
def pasosArt15 : List PasoArt15 := [.calificacion, .reducciones, .integracion]

/-- [LIRPF 15.2] ¿Sigue la lista de pasos el orden del art. 15.2? -/
def enOrdenArt15 (pasos : List PasoArt15) : Bool := pasos == pasosArt15

example : enOrdenArt15 [.calificacion, .reducciones, .integracion] = true := by decide
example : enOrdenArt15 [.calificacion, .integracion, .reducciones] = false := by decide
example : enOrdenArt15 [.integracion] = false := by decide

/-- [LIRPF 15.2] No se puede integrar antes de aplicar las reducciones sobre el rendimiento neto. -/
theorem integrar_antes_de_reducir_no_es_el_orden_legal :
    enOrdenArt15 [.calificacion, .integracion, .reducciones] = false := by decide

/-- [LIRPF 15.2.1.º] Datos de cuantificación de una fuente de renta: los rendimientos netos se obtienen
por diferencia entre ingresos computables y gastos deducibles, y las ganancias y pérdidas patrimoniales
por diferencia entre el valor de transmisión y el de adquisición. -/
structure RentasOrigen where
  /-- Ingresos computables de la fuente. -/
  ingresosComputables : Centimos
  /-- Gastos deducibles de la fuente. -/
  gastosDeducibles : Centimos
  /-- Valor de transmisión de los elementos patrimoniales. -/
  valorTransmision : Centimos
  /-- Valor de adquisición de los elementos patrimoniales. -/
  valorAdquisicion : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 15.2.1.º] Rendimiento neto: ingresos computables menos gastos deducibles. -/
def RentasOrigen.rendimientoNeto (r : RentasOrigen) : Saldo :=
  (r.ingresosComputables : Int) - (r.gastosDeducibles : Int)

/-- [LIRPF 15.2.1.º] Ganancia o pérdida patrimonial: valor de transmisión menos valor de
adquisición. -/
def RentasOrigen.gananciaPatrimonial (r : RentasOrigen) : Saldo :=
  (r.valorTransmision : Int) - (r.valorAdquisicion : Int)

/-- [LIRPF 15.2.1.º] Con gastos superiores a los ingresos el rendimiento neto es negativo. -/
theorem rendimiento_neto_negativo (r : RentasOrigen) (h : r.ingresosComputables < r.gastosDeducibles) :
    r.rendimientoNeto < 0 := by
  unfold RentasOrigen.rendimientoNeto
  exact Int.sub_neg_of_lt (Int.ofNat_lt.mpr h)

/-- [LIRPF 15.2.1.º] Con un valor de transmisión inferior al de adquisición hay pérdida
patrimonial. -/
theorem perdida_patrimonial (r : RentasOrigen) (h : r.valorTransmision < r.valorAdquisicion) :
    r.gananciaPatrimonial < 0 := by
  unfold RentasOrigen.gananciaPatrimonial
  exact Int.sub_neg_of_lt (Int.ofNat_lt.mpr h)

example : (⟨euros 30000, euros 5000, euros 0, euros 0⟩ : RentasOrigen).rendimientoNeto
    = eurosInt 25000 := by decide
example : (⟨euros 0, euros 0, euros 1000, euros 3000⟩ : RentasOrigen).gananciaPatrimonial
    = eurosInt (-2000) := by decide
example : (⟨euros 100, euros 500, euros 0, euros 0⟩ : RentasOrigen).rendimientoNeto < 0 := by decide

/-- [LIRPF 15.4] No se someten a tributación las rentas que no exceden del importe del mínimo personal
y familiar. -/
def NoSujetaPorMinimo (renta minimoPersonalFamiliar : Centimos) : Prop :=
  renta ≤ minimoPersonalFamiliar

instance (renta minimoPersonalFamiliar : Centimos) :
    Decidable (NoSujetaPorMinimo renta minimoPersonalFamiliar) :=
  Nat.decLe renta minimoPersonalFamiliar

example : NoSujetaPorMinimo (euros 5000) (euros 5550) := by decide
example : NoSujetaPorMinimo (euros 5550) (euros 5550) := by decide
example : ¬ NoSujetaPorMinimo (euros 6000) (euros 5550) := by decide

/-- [LIRPF 15.4] Si una renta no está sujeta, tampoco lo está otra menor. -/
theorem no_sujeta_es_monotona {r r' m : Centimos} (h : r' ≤ r) (hr : NoSujetaPorMinimo r m) :
    NoSujetaPorMinimo r' m :=
  Nat.le_trans h hr

/-- [LIRPF 15.1] [LIRPF 47.1] La base imponible, dividida en sus dos partes. -/
structure BaseImponible where
  /-- Base imponible general (art. 48); puede ser negativa. -/
  general : Saldo
  /-- Base imponible del ahorro (art. 49); nunca es negativa. -/
  ahorro : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 15.1] La base imponible es el importe de la renta del contribuyente, que se obtiene sumando
sus dos partes ([LIRPF 47.1]). -/
def BaseImponible.total (b : BaseImponible) : Saldo := b.general + (b.ahorro : Int)

/-- [LIRPF 47.1] La base imponible es la suma de la base general y de la base del ahorro. -/
theorem base_imponible_es_la_suma (b : BaseImponible) :
    b.total = b.general + (b.ahorro : Int) := rfl

example : (⟨eurosInt 20000, euros 5000⟩ : BaseImponible).total = eurosInt 25000 := by decide

/-! ## Arts. 44 a 46: clases de renta -/

/-- [LIRPF 46.a)] Apartados 1 a 3 del art. 25, cuyos rendimientos de capital mobiliario son renta del
ahorro. -/
inductive Apartado25 where
  /-- Art. 25.1: participación en los fondos propios de una entidad. -/
  | uno
  /-- Art. 25.2: cesión a terceros de capitales propios. -/
  | dos
  /-- Art. 25.3: seguros de vida e invalidez y operaciones de capitalización. -/
  | tres
  deriving Repr, DecidableEq

/-- [LIRPF 44] [LIRPF 45] [LIRPF 46] Origen de una renta a efectos de su clasificación. -/
inductive OrigenRenta where
  /-- Rendimientos del trabajo; renta general por el art. 45. -/
  | trabajo
  /-- Rendimientos del capital inmobiliario; renta general por el art. 45. -/
  | capitalInmobiliario
  /-- Rendimientos del capital mobiliario de los apartados 1, 2 y 3 del art. 25; renta del ahorro por
  el art. 46.a). -/
  | capitalMobiliario (apartado : Apartado25)
  /-- Resto de los rendimientos del capital mobiliario; renta general por el art. 45. -/
  | capitalMobiliarioOtros
  /-- Rendimientos de actividades económicas; renta general por el art. 45. -/
  | actividadesEconomicas
  /-- Imputaciones de renta de los arts. 85, 91, 92 y 95 y del Capítulo II del Título VII del texto
  refundido de la Ley del Impuesto sobre Sociedades; renta general por el art. 45. -/
  | imputacionArt45
  /-- Ganancia patrimonial derivada de una transmisión; renta del ahorro por el art. 46.b). -/
  | gananciaTransmision
  /-- Ganancia patrimonial no derivada de una transmisión; renta general por el art. 45. -/
  | gananciaNoTransmision
  /-- Pérdida patrimonial derivada de una transmisión; renta del ahorro por el art. 46.b). -/
  | perdidaTransmision
  /-- Pérdida patrimonial no derivada de una transmisión; renta general por el art. 45. -/
  | perdidaNoTransmision
  deriving Repr, DecidableEq

/-- [LIRPF 44] [LIRPF 45] [LIRPF 46] Clase de cada renta: forman la renta del ahorro los rendimientos
de capital mobiliario de los apartados 1, 2 y 3 del art. 25 y las ganancias y pérdidas patrimoniales
puestas de manifiesto con ocasión de transmisiones; todo lo demás es renta general. -/
def claseDe : OrigenRenta → ClaseRenta
  | .trabajo => .general
  | .capitalInmobiliario => .general
  | .capitalMobiliario .uno => .ahorro
  | .capitalMobiliario .dos => .ahorro
  | .capitalMobiliario .tres => .ahorro
  | .capitalMobiliarioOtros => .general
  | .actividadesEconomicas => .general
  | .imputacionArt45 => .general
  | .gananciaTransmision => .ahorro
  | .gananciaNoTransmision => .general
  | .perdidaTransmision => .ahorro
  | .perdidaNoTransmision => .general

/-- [LIRPF 46] Los orígenes que el art. 46 califica como renta del ahorro. -/
def origenesDelAhorro : List OrigenRenta :=
  [.capitalMobiliario .uno, .capitalMobiliario .dos, .capitalMobiliario .tres, .gananciaTransmision,
   .perdidaTransmision]

example : claseDe .trabajo = .general := by decide
example : claseDe (.capitalMobiliario .dos) = .ahorro := by decide
example : claseDe (.capitalMobiliario .tres) = .ahorro := by decide
example : claseDe .capitalMobiliarioOtros = .general := by decide
example : claseDe .gananciaTransmision = .ahorro := by decide
example : claseDe .gananciaNoTransmision = .general := by decide
example : claseDe .imputacionArt45 = .general := by decide
example : claseDe .perdidaTransmision = .ahorro := by decide
example : claseDe .perdidaNoTransmision = .general := by decide

/-- [LIRPF 46] Una renta es del ahorro exactamente cuando es un rendimiento de capital mobiliario de los
apartados 1 a 3 del art. 25 o una ganancia o pérdida derivada de una transmisión. -/
theorem ahorro_iff (o : OrigenRenta) :
    claseDe o = .ahorro ↔ o ∈ origenesDelAhorro := by
  cases o with
  | capitalMobiliario a => cases a <;> decide
  | trabajo => decide
  | capitalInmobiliario => decide
  | capitalMobiliarioOtros => decide
  | actividadesEconomicas => decide
  | imputacionArt45 => decide
  | gananciaTransmision => decide
  | gananciaNoTransmision => decide
  | perdidaTransmision => decide
  | perdidaNoTransmision => decide

/-- [LIRPF 45] Las imputaciones de renta del art. 45 nunca forman parte de la renta del ahorro. -/
theorem imputaciones_son_renta_general : claseDe .imputacionArt45 = .general := by decide

/-- [LIRPF 46.a)] Porcentaje de participación en la entidad vinculada: el declarado cuando la
vinculación se define por la relación socios o partícipes-entidad y el 25 por ciento en los demás
supuestos. -/
def participacionPorDefectoArt46 (vinculacionPorSocios : Bool) (participacion : PuntosBasicos) :
    PuntosBasicos :=
  if vinculacionPorSocios then participacion else 2500

example : participacionPorDefectoArt46 true 4000 = 4000 := by decide
example : participacionPorDefectoArt46 false 4000 = 2500 := by decide
example : participacionPorDefectoArt46 false 4000 = (25 : PuntosBasicos) * 100 := by decide

/-- [LIRPF 46.a)] Umbral de capitales propios: el resultado de multiplicar por tres los fondos propios
de la entidad vinculada en la parte que corresponda a la participación del contribuyente. -/
def umbralCapitalesArt46 (fondosPropios : Centimos) (participacion : PuntosBasicos) : Centimos :=
  3 * aplicarPB fondosPropios participacion

example : umbralCapitalesArt46 (euros 8000) 2500 = euros 6000 := by decide
example : umbralCapitalesArt46 (euros 8000) 10000 = euros 24000 := by decide

/-- [LIRPF 46.a)] Capitales propios cedidos a una entidad vinculada y rendimiento obtenido. -/
structure CapitalesCedidosVinculada where
  /-- Importe de los capitales propios cedidos a la entidad vinculada. -/
  capitalesCedidos : Centimos
  /-- Fondos propios de la entidad en el último ejercicio cerrado. -/
  fondosPropios : Centimos
  /-- Porcentaje de participación del contribuyente, en puntos básicos. -/
  participacionPB : PuntosBasicos := 2500
  /-- ¿La vinculación se define en función de la relación socios o partícipes-entidad? -/
  vinculacionPorSocios : Bool := true
  /-- Rendimiento del art. 25.2 obtenido por la cesión. -/
  rendimiento : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 46.a)] Exceso de los capitales propios cedidos sobre tres veces la parte de los fondos
propios que corresponde al contribuyente. -/
def CapitalesCedidosVinculada.exceso (d : CapitalesCedidosVinculada) : Centimos :=
  restarSinNegativo d.capitalesCedidos
    (umbralCapitalesArt46 d.fondosPropios
      (participacionPorDefectoArt46 d.vinculacionPorSocios d.participacionPB))

/-- [LIRPF 46.a)] Parte del rendimiento que forma parte de la renta general: la correspondiente al
exceso de capitales cedidos. -/
def CapitalesCedidosVinculada.parteGeneral (d : CapitalesCedidosVinculada)
    (c : Criterios := {}) : Saldo :=
  if d.exceso = 0 then 0
  else if c.excesoVinculadasProporcional then
    if d.capitalesCedidos = 0 then 0
    else d.rendimiento * (d.exceso : Int) / (d.capitalesCedidos : Int)
  else d.rendimiento

/-- [LIRPF 46.a)] Parte del rendimiento que queda en la renta del ahorro. -/
def CapitalesCedidosVinculada.parteAhorro (d : CapitalesCedidosVinculada)
    (c : Criterios := {}) : Saldo :=
  d.rendimiento - d.parteGeneral c

/-- [LIRPF 46.a)] Sin exceso de capitales cedidos no hay nada que trasladar a la renta general. -/
theorem sin_exceso_todo_es_ahorro (d : CapitalesCedidosVinculada) (c : Criterios)
    (h : d.exceso = 0) : d.parteGeneral c = 0 := by
  simp [CapitalesCedidosVinculada.parteGeneral, h]

/-- [LIRPF 46.a)] El reparto entre renta general y renta del ahorro no pierde ni inventa
rendimiento. -/
theorem el_reparto_conserva_el_rendimiento (d : CapitalesCedidosVinculada) (c : Criterios) :
    d.parteAhorro c + d.parteGeneral c = d.rendimiento := by
  unfold CapitalesCedidosVinculada.parteAhorro
  exact Int.sub_add_cancel d.rendimiento (d.parteGeneral c)

/-- [LIRPF 46.a)] Si los capitales cedidos no superan el umbral, el rendimiento es íntegramente renta
del ahorro. -/
theorem capitales_bajo_umbral_es_ahorro (d : CapitalesCedidosVinculada) (c : Criterios)
    (h : d.capitalesCedidos ≤
      umbralCapitalesArt46 d.fondosPropios
        (participacionPorDefectoArt46 d.vinculacionPorSocios d.participacionPB)) :
    d.parteAhorro c = d.rendimiento := by
  have hexceso : d.exceso = 0 := by
    unfold CapitalesCedidosVinculada.exceso
    exact Nat.sub_eq_zero_of_le h
  simp [CapitalesCedidosVinculada.parteAhorro, sin_exceso_todo_es_ahorro d c hexceso]

/-- [LIRPF 46.a)] Un rendimiento de 5.000 euros por 10.000 euros cedidos a una vinculada con 8.000 de
fondos propios imputables: el exceso es de 4.000 euros y su parte proporcional del rendimiento, 2.000
euros, va a la renta general. -/
example : (⟨euros 10000, euros 8000, 2500, true, eurosInt 5000⟩ :
    CapitalesCedidosVinculada).exceso = euros 4000 := by decide

example : (⟨euros 10000, euros 8000, 2500, true, eurosInt 5000⟩ :
    CapitalesCedidosVinculada).parteGeneral = eurosInt 2000 := by decide

example : (⟨euros 10000, euros 8000, 2500, true, eurosInt 5000⟩ :
    CapitalesCedidosVinculada).parteAhorro = eurosInt 3000 := by decide

/-- [LIRPF 46.a)] El mismo rendimiento con 20.000 euros de fondos propios imputables no tiene exceso y
es todo renta del ahorro. -/
example : (⟨euros 10000, euros 20000, 2500, true, eurosInt 5000⟩ :
    CapitalesCedidosVinculada).parteGeneral = 0 := by decide

/-- [LIRPF 46.a)] Con vinculación que no es socios-entidad la participación es el 25 por ciento: 10.000
euros cedidos y 8.000 de fondos propios dan 6.000 de umbral, con un exceso de 4.000. -/
example : (⟨euros 10000, euros 8000, 4000, false, eurosInt 5000⟩ :
    CapitalesCedidosVinculada).exceso = euros 4000 := by decide

/-- El criterio del art. 46.a) cambia el importe que va a la renta general. -/
theorem el_criterio_del_exceso_cambia_la_renta_general :
    (⟨euros 10000, euros 8000, 2500, true, eurosInt 5000⟩ : CapitalesCedidosVinculada).parteGeneral
        { excesoVinculadasProporcional := true } = eurosInt 2000 ∧
      (⟨euros 10000, euros 8000, 2500, true, eurosInt 5000⟩ :
        CapitalesCedidosVinculada).parteGeneral { excesoVinculadasProporcional := false } =
          eurosInt 5000 := by
  decide
/-! ## Arts. 47 y 48: base imponible general -/

/-- [LIRPF 47.2] Los dos compartimentos de la base imponible general: a) rendimientos e imputaciones de
renta del art. 45 y b) ganancias y pérdidas patrimoniales no derivadas de transmisiones. -/
structure SaldosGenerales where
  /-- [LIRPF 48.a)] Saldo de rendimientos e imputaciones de renta. -/
  compartimentoA : Saldo
  /-- [LIRPF 48.b)] Saldo de ganancias y pérdidas patrimoniales no derivadas de transmisiones. -/
  compartimentoB : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 48] Límite de compensación del saldo negativo de b) con el saldo positivo de a): el 25 por
ciento de ese saldo positivo. -/
def limiteVeinticinco (saldoPositivo : Saldo) : Centimos :=
  aplicarPorcentaje (partePositiva saldoPositivo) 25

example : limiteVeinticinco (eurosInt 10000) = euros 2500 := by decide
example : limiteVeinticinco (eurosInt (-1000)) = 0 := by decide

/-- [LIRPF 48] [LIRPF 49.1] El 25 por ciento de un saldo positivo nunca supera ese saldo. -/
theorem limiteVeinticinco_le_parte_positiva (s : Saldo) :
    limiteVeinticinco s ≤ partePositiva s :=
  porcentaje_no_supera_la_base (partePositiva s) 25 (by decide)

/-- [LIRPF 48] Compensación del saldo negativo de b) con el saldo positivo de a): la menor entre el
importe negativo y el 25 por ciento del saldo positivo de a). -/
def SaldosGenerales.compensacion (s : SaldosGenerales) : Centimos :=
  minCentimos (parteNegativa s.compartimentoB) (limiteVeinticinco s.compartimentoA)

/-- [LIRPF 48] Base imponible general del ejercicio: el saldo de a) más el saldo positivo de b) menos la
compensación del b) negativo, que se hace con el límite del 25 por ciento. -/
def SaldosGenerales.baseImponibleGeneral (s : SaldosGenerales) : Saldo :=
  s.compartimentoA + (partePositiva s.compartimentoB : Int) - (s.compensacion : Int)

/-- [LIRPF 48] El saldo negativo de b) que queda tras la compensación y se traslada a los cuatro años
siguientes. -/
def SaldosGenerales.pendiente (s : SaldosGenerales) : Centimos :=
  parteNegativa s.compartimentoB - s.compensacion

example : (⟨eurosInt 10000, eurosInt (-3000)⟩ : SaldosGenerales).baseImponibleGeneral
    = eurosInt 7500 := by decide
example : (⟨eurosInt 10000, eurosInt (-3000)⟩ : SaldosGenerales).pendiente = euros 500 := by decide
example : (⟨eurosInt 10000, eurosInt 3000⟩ : SaldosGenerales).baseImponibleGeneral
    = eurosInt 13000 := by decide
example : (⟨eurosInt (-1000), eurosInt 3000⟩ : SaldosGenerales).baseImponibleGeneral
    = eurosInt 2000 := by decide
example : (⟨eurosInt (-1000), eurosInt (-500)⟩ : SaldosGenerales).baseImponibleGeneral
    = eurosInt (-1000) := by decide

/-- [LIRPF 48] La compensación nunca excede el 25 por ciento del saldo positivo de a). -/
theorem la_compensacion_no_supera_el_veinticinco (s : SaldosGenerales) :
    s.compensacion ≤ limiteVeinticinco s.compartimentoA :=
  minCentimos_le_derecha _ _

/-- [LIRPF 48] La compensación nunca excede la pérdida del compartimento b). -/
theorem la_compensacion_no_supera_la_perdida (s : SaldosGenerales) :
    s.compensacion ≤ parteNegativa s.compartimentoB :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 48] Sin saldo negativo en b) no hay compensación que practicar. -/
theorem sin_perdidas_no_hay_compensacion (s : SaldosGenerales) (h : 0 ≤ s.compartimentoB) :
    s.compensacion = 0 := by
  unfold SaldosGenerales.compensacion
  rw [parteNegativa_cero h]
  exact minCentimos_eq_izquierda (Nat.zero_le _)

/-- [LIRPF 48] Sin saldo positivo en a) no hay compensación posible del b) negativo. -/
theorem sin_saldo_positivo_no_hay_compensacion (a : Saldo) (negativo : Centimos) (h : a ≤ 0) :
    minCentimos negativo (limiteVeinticinco a) = 0 := by
  have hlim : limiteVeinticinco a = 0 := by
    unfold limiteVeinticinco
    rw [partePositiva_cero h]
    simp [aplicarPorcentaje]
  rw [hlim]
  exact minCentimos_eq_derecha (Nat.zero_le _)

/-- [LIRPF 48] Un saldo negativo de b) pendiente de compensación, con el ejercicio en que se originó para
poder comprobar el plazo de cuatro años. -/
structure Pendiente where
  /-- Importe negativo pendiente, en valor absoluto. -/
  importe : Centimos
  /-- Ejercicio en que se originó. -/
  anioOrigen : Nat
  deriving Repr, DecidableEq

/-- [LIRPF 48] Compensa una cola de saldos negativos pendientes por orden de la lista, hasta agotar la
capacidad del ejercicio. -/
def compensarCola (capacidad : Centimos) : List Pendiente → List Pendiente
  | [] => []
  | p :: ps =>
    if p.importe ≤ capacidad then compensarCola (capacidad - p.importe) ps
    else { p with importe := p.importe - capacidad } :: ps

/-- [LIRPF 48] Aplica la capacidad de compensación del ejercicio a la cola de pendientes, en el orden que
fija `Criterios.compensarPrimeroLosMasAntiguos`. -/
def redimirCola (c : Criterios) (capacidad : Centimos) (cola : List Pendiente) : List Pendiente :=
  if c.compensarPrimeroLosMasAntiguos then compensarCola capacidad cola
  else (compensarCola capacidad cola.reverse).reverse

example : compensarCola (euros 1000) [⟨euros 1000, 2021⟩, ⟨euros 1500, 2022⟩]
    = [⟨euros 1500, 2022⟩] := by decide
example : redimirCola { compensarPrimeroLosMasAntiguos := false } (euros 1000)
    [⟨euros 1000, 2021⟩, ⟨euros 1500, 2022⟩]
    = [⟨euros 1000, 2021⟩, ⟨euros 500, 2022⟩] := by decide

/-- [LIRPF 48] El orden de compensación cambia qué pérdida queda pendiente y, por tanto, cuál puede
caducar. -/
theorem el_orden_de_compensacion_cambia_lo_pendiente :
    redimirCola {} (euros 1000) [⟨euros 1000, 2021⟩, ⟨euros 1500, 2022⟩] ≠
      redimirCola { compensarPrimeroLosMasAntiguos := false } (euros 1000)
        [⟨euros 1000, 2021⟩, ⟨euros 1500, 2022⟩] := by
  decide

/-- [LIRPF 48] Un ejercicio de la base imponible general. -/
structure Ejercicio where
  /-- Ejercicio fiscal. -/
  anio : Nat
  /-- Saldo del compartimento a) del ejercicio. -/
  compartimentoA : Saldo
  /-- Saldo del compartimento b) del ejercicio. -/
  compartimentoB : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 48] Liquidación de un ejercicio con el arrastre de los saldos negativos pendientes. -/
structure Liquidacion where
  /-- Ejercicio liquidado. -/
  anio : Nat
  /-- Base imponible general del ejercicio. -/
  baseImponibleGeneral : Saldo
  /-- Importe del b) negativo compensado contra el a) positivo. -/
  compensacionAplicada : Centimos
  /-- Saldos negativos que quedan pendientes al cierre. -/
  pendientesAlCierre : List Pendiente
  deriving Repr, DecidableEq

/-- [LIRPF 48] Liquida un ejercicio: integra los pendientes vigentes y el b) negativo del año en una sola
cola, compensa contra el b) positivo sin límite y contra el a) positivo con el 25 por ciento, y traslada
el resto. Un pendiente fuera del plazo de cuatro años ya no se compensa. -/
def liquidarEjercicio (c : Criterios) (e : Ejercicio) (cola : List Pendiente) : Liquidacion :=
  let vigentes := cola.filter (fun p => decide (DentroDePlazo p.anioOrigen e.anio))
  let colaEfectiva :=
    if e.compartimentoB < 0 then
      vigentes ++ [{ importe := parteNegativa e.compartimentoB, anioOrigen := e.anio }]
    else vigentes
  let total : Centimos := (colaEfectiva.map (·.importe)).sum
  let saldoB : Saldo := (partePositiva e.compartimentoB : Int) - (total : Int)
  if 0 ≤ saldoB then
    { anio := e.anio, baseImponibleGeneral := e.compartimentoA + saldoB,
      compensacionAplicada := 0, pendientesAlCierre := [] }
  else
    let negativo : Centimos := parteNegativa saldoB
    let compensado : Centimos := minCentimos negativo (limiteVeinticinco e.compartimentoA)
    let resto : Centimos := negativo - compensado
    { anio := e.anio, baseImponibleGeneral := e.compartimentoA - (compensado : Int),
      compensacionAplicada := compensado,
      pendientesAlCierre := redimirCola c (total - resto) colaEfectiva }

/-- [LIRPF 48] Liquida una serie de ejercicios arrastrando los saldos negativos pendientes. -/
def liquidarGeneral (c : Criterios) : List Pendiente → List Ejercicio → List Liquidacion
  | _, [] => []
  | cola, e :: es =>
    let liq := liquidarEjercicio c e cola
    liq :: liquidarGeneral c liq.pendientesAlCierre es

/-- [LIRPF 48] Una pérdida de 3.000 euros en 2024 con un a) de 10.000 en 2025 se compensa sólo hasta
2.500 euros y deja 500 pendientes para 2026. -/
example : (liquidarGeneral {}
    []
    [{ anio := 2024, compartimentoA := 0, compartimentoB := eurosInt (-3000) },
     { anio := 2025, compartimentoA := eurosInt 10000, compartimentoB := 0 },
     { anio := 2026, compartimentoA := eurosInt 10000, compartimentoB := 0 }]).map
      (·.baseImponibleGeneral) = [eurosInt 0, eurosInt 7500, eurosInt 9500] := by decide

/-- [LIRPF 48] Un saldo negativo que no se ha podido compensar en los cuatro años siguientes ya no se
compensa en el quinto: en 2029 la base general es el a) íntegro. -/
example : (liquidarGeneral {}
    []
    [{ anio := 2024, compartimentoA := 0, compartimentoB := eurosInt (-10000) },
     { anio := 2025, compartimentoA := 0, compartimentoB := 0 },
     { anio := 2029, compartimentoA := eurosInt 10000, compartimentoB := 0 }]).map
      (·.baseImponibleGeneral) = [eurosInt 0, eurosInt 0, eurosInt 10000] := by decide

/-- [LIRPF 48] Un b) positivo absorbe sin límite los pendientes de ejercicios anteriores. -/
example : (liquidarGeneral {}
    [⟨euros 3000, 2024⟩]
    [{ anio := 2025, compartimentoA := eurosInt 1000, compartimentoB := eurosInt 5000 }]).map
      (·.baseImponibleGeneral) = [eurosInt 3000] := by decide

/-! ## Art. 49: base imponible del ahorro -/

/-- [LIRPF 49.1] Los dos compartimentos de la base imponible del ahorro: a) rendimientos del art. 46 y
b) ganancias y pérdidas por transmisión del art. 46. -/
structure SaldosAhorro where
  /-- [LIRPF 49.1.a)] Rendimientos del capital mobiliario del ahorro. -/
  rendimientosCapitalMobiliario : Saldo
  /-- [LIRPF 49.1.b)] Ganancias y pérdidas patrimoniales derivadas de transmisiones. -/
  gananciasPerdidasTransmision : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 49.1] Compensación de un compartimento negativo con el 25 por ciento del saldo positivo del
otro. -/
def compensacionCruzada (negativo positivo : Saldo) : Centimos :=
  minCentimos (parteNegativa negativo) (limiteVeinticinco positivo)

/-- [LIRPF 49.1.a)] Compensación de los rendimientos del ahorro negativos contra las ganancias por
transmisión positivas. -/
def SaldosAhorro.compensacionDeRendimientos (s : SaldosAhorro) : Centimos :=
  compensacionCruzada s.rendimientosCapitalMobiliario s.gananciasPerdidasTransmision

/-- [LIRPF 49.1.b)] Compensación de las ganancias por transmisión negativas contra los rendimientos del
ahorro positivos. -/
def SaldosAhorro.compensacionDeGanancias (s : SaldosAhorro) : Centimos :=
  compensacionCruzada s.gananciasPerdidasTransmision s.rendimientosCapitalMobiliario

/-- [LIRPF 49.1] Base imponible del ahorro: el saldo positivo de sumar los saldos positivos de los dos
compartimentos una vez hechas las compensaciones cruzadas. -/
def SaldosAhorro.baseImponible (s : SaldosAhorro) : Centimos :=
  partePositiva s.rendimientosCapitalMobiliario + partePositiva s.gananciasPerdidasTransmision -
    s.compensacionDeRendimientos - s.compensacionDeGanancias

/-- [LIRPF 49.1.a)] Rendimientos del ahorro que quedan pendientes de los cuatro años siguientes. -/
def SaldosAhorro.pendienteRendimientos (s : SaldosAhorro) : Centimos :=
  parteNegativa s.rendimientosCapitalMobiliario - s.compensacionDeRendimientos

/-- [LIRPF 49.1.b)] Ganancias por transmisión negativas que quedan pendientes de los cuatro años
siguientes. -/
def SaldosAhorro.pendienteGanancias (s : SaldosAhorro) : Centimos :=
  parteNegativa s.gananciasPerdidasTransmision - s.compensacionDeGanancias

example : (⟨eurosInt 2000, eurosInt 3000⟩ : SaldosAhorro).baseImponible = euros 5000 := by decide
example : (⟨eurosInt 2000, eurosInt (-3000)⟩ : SaldosAhorro).baseImponible = euros 1500 := by decide
example : (⟨eurosInt 2000, eurosInt (-3000)⟩ : SaldosAhorro).pendienteGanancias
    = euros 2500 := by decide
example : (⟨eurosInt (-4000), eurosInt 3000⟩ : SaldosAhorro).baseImponible = euros 2250 := by decide
example : (⟨eurosInt (-4000), eurosInt 30000⟩ : SaldosAhorro).baseImponible
    = euros 26000 := by decide
example : (⟨eurosInt (-4000), eurosInt (-1000)⟩ : SaldosAhorro).baseImponible = 0 := by decide

/-- [LIRPF 49.1] Las dos compensaciones cruzadas no pueden practicarse a la vez: si un compartimento es
negativo, el otro no puede serlo. -/
theorem la_compensacion_cruzada_es_unica (s : SaldosAhorro) :
    s.compensacionDeRendimientos = 0 ∨ s.compensacionDeGanancias = 0 := by
  rcases partePositiva_negativa_excluyentes s.rendimientosCapitalMobiliario with h | h
  · right
    unfold SaldosAhorro.compensacionDeGanancias compensacionCruzada limiteVeinticinco
    rw [h]
    simp only [aplicarPorcentaje, Nat.zero_mul, Nat.zero_div]
    exact minCentimos_eq_derecha (Nat.zero_le _)
  · left
    unfold SaldosAhorro.compensacionDeRendimientos compensacionCruzada
    rw [h]
    exact minCentimos_eq_izquierda (Nat.zero_le _)

/-- [LIRPF 49.1] La base imponible del ahorro nunca es negativa. -/
theorem la_base_del_ahorro_nunca_es_negativa (s : SaldosAhorro) : 0 ≤ s.baseImponible :=
  Nat.zero_le _

/-- [LIRPF 49.1] Con los dos compartimentos positivos la base del ahorro es su suma. -/
theorem base_ahorro_suma_si_no_hay_perdidas (s : SaldosAhorro)
    (h1 : 0 ≤ s.rendimientosCapitalMobiliario) (h2 : 0 ≤ s.gananciasPerdidasTransmision) :
    s.baseImponible = partePositiva s.rendimientosCapitalMobiliario +
      partePositiva s.gananciasPerdidasTransmision := by
  unfold SaldosAhorro.baseImponible SaldosAhorro.compensacionDeRendimientos
    SaldosAhorro.compensacionDeGanancias compensacionCruzada
  rw [parteNegativa_cero h1, parteNegativa_cero h2]
  rw [minCentimos_eq_izquierda (Nat.zero_le _), minCentimos_eq_izquierda (Nat.zero_le _)]
  simp

/-- [LIRPF 49.1] La compensación cruzada nunca supera el 25 por ciento del saldo positivo del otro
compartimento. -/
theorem la_compensacion_cruzada_no_supera_el_veinticinco (s : SaldosAhorro) :
    s.compensacionDeRendimientos ≤ limiteVeinticinco s.gananciasPerdidasTransmision :=
  minCentimos_le_derecha _ _

/-- [LIRPF 49.1] Un ejercicio de la base imponible del ahorro. -/
structure EjercicioAhorro where
  /-- Ejercicio fiscal. -/
  anio : Nat
  /-- Rendimientos del capital mobiliario del ahorro del ejercicio. -/
  rendimientosCapitalMobiliario : Saldo
  /-- Ganancias y pérdidas por transmisión del ejercicio. -/
  gananciasPerdidasTransmision : Saldo
  deriving Repr, DecidableEq

/-- [LIRPF 49.1] Cola de negativos de un compartimento del ahorro en un ejercicio: los pendientes que
siguen dentro del plazo de cuatro años y, al final, el saldo negativo que aporta el propio ejercicio. -/
def colaAhorro (vigentes : List Pendiente) (saldoDelEjercicio : Saldo) (anio : Nat) : List Pendiente :=
  if saldoDelEjercicio < 0 then
    vigentes ++ [{ importe := parteNegativa saldoDelEjercicio, anioOrigen := anio }]
  else vigentes

example : colaAhorro [⟨euros 500, 2021⟩] (eurosInt (-800)) 2025
    = [⟨euros 500, 2021⟩, ⟨euros 800, 2025⟩] := by decide
example : colaAhorro [⟨euros 500, 2021⟩] (eurosInt 800) 2025 = [⟨euros 500, 2021⟩] := by decide

/-- [LIRPF 49.1] Sin pendientes, la cola de un compartimento suma exactamente el saldo negativo del
propio ejercicio. -/
theorem suma_colaAhorro_vacia (s : Saldo) (anio : Nat) :
    ((colaAhorro [] s anio).map (·.importe)).sum = parteNegativa s := by
  unfold colaAhorro
  by_cases h : s < 0
  · simp [h]
  · have h0 : 0 ≤ s := Int.not_lt.mp h
    simp [h, parteNegativa_cero h0]

/-- [LIRPF 49.1.a)] [LIRPF 49.1.b)] Capacidad que el ejercicio ofrece a la compensación cruzada de los
negativos del otro compartimento: el 25 por ciento del saldo positivo que ese otro compartimento obtiene
en el propio ejercicio —sin minorarlo con sus pendientes— y, como tope material, el saldo positivo que de
él queda una vez aplicados sus propios pendientes.

Interpretación: el art. 49.1.a) mide el límite sobre el «saldo positivo de las rentas previstas en la
letra b) de este apartado, obtenido en el mismo período impositivo», es decir sobre el saldo del propio
ejercicio y no sobre el que resulta después de compensar en él las pérdidas de ejercicios anteriores. El
segundo tope no es un límite distinto del texto, sino que se sigue de que la base del ahorro es «el saldo
positivo de sumar» los dos compartimentos: sin él la compensación podría dejar la base en negativo.
Caso: en el caso práctico del Manual de Renta 2025 (cap. 12), con 4.000 euros de ganancias del ejercicio y
2.800 de ganancias pendientes (700 de 2021 y 2.100 de 2022), la capacidad es 1.000 euros (el 25 % de
4.000) y no los 300 que saldrían del saldo ya minorado (1.200); con ella se compensan los 800 de
rendimientos negativos del ejercicio y 200 de los 500 pendientes de 2021.
Fuente: LIRPF art. 49.1.a), párrafo segundo, texto consolidado BOE-A-2006-20764, y Manual práctico de
Renta 2025, capítulo 12, caso práctico
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html). -/
def capacidadCruzadaDelEjercicio (positivoDelEjercicio saldoDelOtroTrasPendientes : Saldo) : Centimos :=
  minCentimos (limiteVeinticinco positivoDelEjercicio) (partePositiva saldoDelOtroTrasPendientes)

example : capacidadCruzadaDelEjercicio (eurosInt 4000) (eurosInt 1200) = euros 1000 := by decide
example : capacidadCruzadaDelEjercicio (eurosInt 4000) (eurosInt (-100)) = 0 := by decide

/-- [LIRPF 49.1.a)] [LIRPF 49.1.b)] Compensación de los negativos de un compartimento contra el saldo
positivo del otro: la menor entre esos negativos y la capacidad cruzada del ejercicio. -/
def compensacionCruzadaDelEjercicio (negativos : Centimos)
    (positivoDelEjercicio saldoDelOtroTrasPendientes : Saldo) : Centimos :=
  minCentimos negativos (capacidadCruzadaDelEjercicio positivoDelEjercicio saldoDelOtroTrasPendientes)

example : compensacionCruzadaDelEjercicio (euros 1300) (eurosInt 4000) (eurosInt 1200)
    = euros 1000 := by decide
example : compensacionCruzadaDelEjercicio (euros 800) (eurosInt 4000) (eurosInt 1200)
    = euros 800 := by decide

/-- [LIRPF 49.1.a)] La capacidad cruzada nunca supera el 25 por ciento del saldo positivo del ejercicio. -/
theorem la_capacidad_cruzada_no_supera_el_veinticinco (positivoDelEjercicio
    saldoDelOtroTrasPendientes : Saldo) :
    capacidadCruzadaDelEjercicio positivoDelEjercicio saldoDelOtroTrasPendientes ≤
      limiteVeinticinco positivoDelEjercicio :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 49.1.a)] [LIRPF 49.1.b)] Tampoco la compensación cruzada que se practica con ella. -/
theorem la_compensacion_cruzada_del_ejercicio_no_supera_el_veinticinco (negativos : Centimos)
    (positivoDelEjercicio saldoDelOtroTrasPendientes : Saldo) :
    compensacionCruzadaDelEjercicio negativos positivoDelEjercicio saldoDelOtroTrasPendientes ≤
      limiteVeinticinco positivoDelEjercicio :=
  Nat.le_trans (minCentimos_le_derecha _ _)
    (la_capacidad_cruzada_no_supera_el_veinticinco _ _)

/-- [LIRPF 49.1.a)] Los pendientes del otro compartimento no estrechan el techo del 25 por ciento mientras
dejen saldo positivo suficiente: con 4.000 euros de ganancias del ejercicio la capacidad es 1.000 tanto
sin pendientes como con 2.800 de pendientes; sólo baja si esos pendientes dejan menos saldo que el techo. -/
theorem los_pendientes_del_otro_compartimento_no_estrechan_el_techo
    (positivoDelEjercicio saldoDelOtroTrasPendientes : Saldo)
    (h : limiteVeinticinco positivoDelEjercicio ≤ partePositiva saldoDelOtroTrasPendientes) :
    capacidadCruzadaDelEjercicio positivoDelEjercicio saldoDelOtroTrasPendientes =
      limiteVeinticinco positivoDelEjercicio :=
  minCentimos_eq_izquierda h

/-- [LIRPF 49.1.a)] Sin saldo positivo en el otro compartimento el ejercicio no ofrece capacidad cruzada
aunque ese compartimento tenga pendientes: la capacidad la crea el saldo positivo del ejercicio, no los
pendientes. -/
theorem sin_saldo_positivo_no_hay_capacidad_cruzada (negativos : Centimos)
    (positivoDelEjercicio saldoDelOtroTrasPendientes : Saldo) (h : positivoDelEjercicio ≤ 0) :
    compensacionCruzadaDelEjercicio negativos positivoDelEjercicio saldoDelOtroTrasPendientes = 0 := by
  have hlim : limiteVeinticinco positivoDelEjercicio = 0 := by
    unfold limiteVeinticinco
    rw [partePositiva_cero h]
    simp [aplicarPorcentaje]
  unfold compensacionCruzadaDelEjercicio capacidadCruzadaDelEjercicio
  rw [hlim, minCentimos_eq_izquierda (Nat.zero_le _), minCentimos_eq_derecha (Nat.zero_le _)]

/-- [LIRPF 49] Liquidación de un ejercicio de la base imponible del ahorro. -/
structure LiquidacionAhorro where
  /-- Ejercicio liquidado. -/
  anio : Nat
  /-- Base imponible del ahorro del ejercicio. -/
  baseImponible : Centimos
  /-- [LIRPF 49.1.a)] Rendimientos negativos compensados —los del ejercicio y los pendientes— contra el
  saldo positivo de las ganancias del ejercicio. -/
  compensacionRendimientos : Centimos := 0
  /-- [LIRPF 49.1.b)] Ganancias negativas compensadas —las del ejercicio y las pendientes— contra el
  saldo positivo de los rendimientos del ejercicio. -/
  compensacionGanancias : Centimos := 0
  /-- Rendimientos negativos pendientes al cierre. -/
  pendientesRendimientos : List Pendiente
  /-- Ganancias negativas pendientes al cierre. -/
  pendientesGanancias : List Pendiente
  deriving Repr, DecidableEq

/-- [LIRPF 49] Liquida un ejercicio del ahorro: cada compartimento integra sus propios pendientes y su
saldo del año, y el saldo negativo resultante se compensa contra el 25 por ciento del saldo positivo que el
otro compartimento obtiene en el mismo ejercicio (`capacidadCruzadaDelEjercicio`). El negativo del propio
ejercicio y los pendientes de ejercicios anteriores compiten por ese único techo, en el orden que fija
`Criterios.compensarPrimeroLosMasAntiguos`.

Interpretación: el art. 49.1.a) fija un solo techo por ejercicio —el 25 por ciento del saldo positivo del
otro compartimento «obtenido en el mismo período impositivo»— y no uno por cada partida negativa, de modo
que lo que consume una partida no queda disponible para la otra; el texto no dice cuál de ellas se
compensa antes.
Caso: en el caso práctico del Manual de Renta 2025 (cap. 12), con 4.000 euros de ganancias del ejercicio,
800 de rendimientos negativos del propio ejercicio, 500 de rendimientos pendientes de 2021 y 2.800 de
ganancias pendientes, la base imponible del ahorro es 200 euros; compensando antes el negativo del propio
ejercicio (800) quedan 300 de 2021, que caducan al cerrar 2025, y compensando antes el pendiente de 2021
quedan 300 del propio ejercicio, que llegan hasta 2029.
Fuente: LIRPF art. 49.1.a) y 49.2, texto consolidado BOE-A-2006-20764, y Manual práctico de Renta 2025,
capítulo 12, caso práctico
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c12-integracion-compensacion-rentas/caso-practico.html). -/
def liquidarEjercicioAhorro (c : Criterios) (e : EjercicioAhorro)
    (pendientesRendimientos pendientesGanancias : List Pendiente) : LiquidacionAhorro :=
  let colaR :=
    colaAhorro (pendientesRendimientos.filter (fun p => decide (DentroDePlazo p.anioOrigen e.anio)))
      e.rendimientosCapitalMobiliario e.anio
  let colaG :=
    colaAhorro (pendientesGanancias.filter (fun p => decide (DentroDePlazo p.anioOrigen e.anio)))
      e.gananciasPerdidasTransmision e.anio
  let totalR : Centimos := (colaR.map (·.importe)).sum
  let totalG : Centimos := (colaG.map (·.importe)).sum
  let saldoR : Saldo := (partePositiva e.rendimientosCapitalMobiliario : Int) - (totalR : Int)
  let saldoG : Saldo := (partePositiva e.gananciasPerdidasTransmision : Int) - (totalG : Int)
  let compensacionR : Centimos :=
    compensacionCruzadaDelEjercicio (parteNegativa saldoR) e.gananciasPerdidasTransmision saldoG
  let compensacionG : Centimos :=
    compensacionCruzadaDelEjercicio (parteNegativa saldoG) e.rendimientosCapitalMobiliario saldoR
  let restoR : Centimos := parteNegativa saldoR - compensacionR
  let restoG : Centimos := parteNegativa saldoG - compensacionG
  { anio := e.anio,
    baseImponible := partePositiva saldoR + partePositiva saldoG - compensacionR - compensacionG,
    compensacionRendimientos := compensacionR,
    compensacionGanancias := compensacionG,
    pendientesRendimientos := redimirCola c (totalR - restoR) colaR,
    pendientesGanancias := redimirCola c (totalG - restoG) colaG }

/-- [LIRPF 49.1.a)] La compensación de los rendimientos negativos de un ejercicio —los del propio
ejercicio y los pendientes— nunca supera el 25 por ciento del saldo positivo que las ganancias obtienen en
él, por mucho que el compartimento de ganancias arrastre pendientes. -/
theorem la_compensacion_de_rendimientos_no_supera_el_veinticinco (c : Criterios) (e : EjercicioAhorro)
    (pendientesRendimientos pendientesGanancias : List Pendiente) :
    (liquidarEjercicioAhorro c e pendientesRendimientos pendientesGanancias).compensacionRendimientos ≤
      limiteVeinticinco e.gananciasPerdidasTransmision := by
  simp only [liquidarEjercicioAhorro]
  exact la_compensacion_cruzada_del_ejercicio_no_supera_el_veinticinco _ _ _

/-- [LIRPF 49.1.a)] Sin ganancias positivas en el ejercicio no se compensa ningún rendimiento negativo
—ni el del ejercicio ni los pendientes—: los pendientes de ganancias no generan capacidad. -/
theorem sin_ganancias_positivas_no_se_compensan_rendimientos (c : Criterios) (e : EjercicioAhorro)
    (pendientesRendimientos pendientesGanancias : List Pendiente)
    (h : e.gananciasPerdidasTransmision ≤ 0) :
    (liquidarEjercicioAhorro c e pendientesRendimientos pendientesGanancias).compensacionRendimientos
      = 0 := by
  simp only [liquidarEjercicioAhorro]
  exact sin_saldo_positivo_no_hay_capacidad_cruzada _ _ _ h

/-- [LIRPF 49.1.a)] Si los rendimientos negativos del propio ejercicio no superan el 25 por ciento del
saldo positivo de las ganancias, se compensan íntegros y no queda nada pendiente: con 800 euros de
rendimientos negativos y 4.000 de ganancias caben en el techo de 1.000 y se compensan los 800. -/
theorem los_rendimientos_negativos_caben_en_el_techo (c : Criterios) (e : EjercicioAhorro)
    (h : parteNegativa e.rendimientosCapitalMobiliario ≤
      limiteVeinticinco e.gananciasPerdidasTransmision) :
    (liquidarEjercicioAhorro c e [] []).compensacionRendimientos =
      parteNegativa e.rendimientosCapitalMobiliario := by
  simp only [liquidarEjercicioAhorro, List.filter_nil, suma_colaAhorro_vacia,
    saldo_positiva_menos_negativa]
  unfold compensacionCruzadaDelEjercicio capacidadCruzadaDelEjercicio
  rw [minCentimos_eq_izquierda
      (limiteVeinticinco_le_parte_positiva e.gananciasPerdidasTransmision),
    minCentimos_eq_izquierda h]

/-- [LIRPF 49] Liquida una serie de ejercicios del ahorro arrastrando las pérdidas pendientes. -/
def liquidarAhorro (c : Criterios) :
    List Pendiente → List Pendiente → List EjercicioAhorro → List LiquidacionAhorro
  | _, _, [] => []
  | rcm, gp, e :: es =>
    let liq := liquidarEjercicioAhorro c e rcm gp
    liq :: liquidarAhorro c liq.pendientesRendimientos liq.pendientesGanancias es

/-- [LIRPF 49] Una ganancia negativa por transmisión de 3.000 euros se compensa en 2025 sólo hasta el
25 por ciento de los 2.000 euros de rendimientos del ahorro, y los 2.500 restantes quedan pendientes. -/
example : (liquidarAhorro {}
    []
    []
    [{ anio := 2024, rendimientosCapitalMobiliario := 0,
       gananciasPerdidasTransmision := eurosInt (-3000) },
     { anio := 2025, rendimientosCapitalMobiliario := eurosInt 2000,
       gananciasPerdidasTransmision := 0 }]).map (·.baseImponible) = [0, euros 1500] := by decide

/-- [LIRPF 49] Los rendimientos negativos del ahorro se compensan con el 25 por ciento de las ganancias
positivas del otro compartimento: 4.000 de rendimientos negativos y 30.000 de ganancias dejan una base
de 26.000 euros. -/
example : (⟨eurosInt (-4000), eurosInt 30000⟩ : SaldosAhorro).pendienteRendimientos
    = 0 := by decide

/-- [LIRPF 49.1.a)] [LIRPF 49.2] Caso práctico del Manual de Renta 2025 (capítulo 12): 4.000 euros de
ganancias por transmisión del ejercicio, 800 de rendimientos negativos del propio ejercicio, 500 de
rendimientos negativos pendientes de 2021 y, en el compartimento de ganancias, 700 de 2021 y 2.100 de
2022. La base imponible del ahorro es 200 euros: el techo del 25 % se mide sobre los 4.000 del ejercicio
(1.000 euros) y se agota con 800 + 200. -/
example : (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 }
    [⟨euros 500, 2021⟩]
    [⟨euros 700, 2021⟩, ⟨euros 2100, 2022⟩]).baseImponible = euros 200 := by decide

/-- [LIRPF 49.1.a)] En el mismo caso práctico las ganancias pendientes se compensan enteras dentro de su
propio compartimento —700 y 2.100 contra los 4.000 del ejercicio— y el techo compartido del 25 % se agota
con el pendiente de rendimientos de 2021 (500): sobran 300 euros de rendimientos negativos del propio
ejercicio, que no caducan hasta 2029. -/
example : (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 }
    [⟨euros 500, 2021⟩]
    [⟨euros 700, 2021⟩, ⟨euros 2100, 2022⟩]).pendientesRendimientos
    = [⟨euros 300, 2025⟩] := by decide

/-- [LIRPF 49.1.a)] Y no queda pendiente ninguno en el compartimento de ganancias: los 2.800 euros
pendientes caben en los 4.000 del ejercicio. -/
example : (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 }
    [⟨euros 500, 2021⟩]
    [⟨euros 700, 2021⟩, ⟨euros 2100, 2022⟩]).pendientesGanancias = [] := by decide

/-- [LIRPF 49.1.a)] La otra lectura del reparto del techo compartido (`false`: compensar antes el negativo
del propio ejercicio) da la misma base de 200 euros, pero los 300 que quedan son del pendiente de 2021 y
caducan al cerrar 2025: qué partida consume el techo cambia qué pérdida se pierde. -/
example : ((liquidarEjercicioAhorro { compensarPrimeroLosMasAntiguos := false }
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 }
    [⟨euros 500, 2021⟩]
    [⟨euros 700, 2021⟩, ⟨euros 2100, 2022⟩]).baseImponible,
   (liquidarEjercicioAhorro { compensarPrimeroLosMasAntiguos := false }
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 }
    [⟨euros 500, 2021⟩]
    [⟨euros 700, 2021⟩, ⟨euros 2100, 2022⟩]).pendientesRendimientos)
    = (euros 200, [⟨euros 300, 2021⟩]) := by decide

/-- [LIRPF 49.1.a)] Sin pendientes el mismo ejercicio deja la base del ahorro en 3.200 euros: la
compensación propia son los 800 de rendimientos negativos, que caben en el 25 % de 4.000. -/
example : (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 } [] []).baseImponible = euros 3200 := by decide

/-- [LIRPF 49.1.a)] Con el techo agotado por el propio ejercicio: 5.000 de rendimientos negativos contra
4.000 de ganancias compensan sólo 1.000, dejan 4.000 pendientes y la base en 3.000 euros. -/
example : ((liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-5000),
      gananciasPerdidasTransmision := eurosInt 4000 } [] []).baseImponible,
   (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-5000),
      gananciasPerdidasTransmision := eurosInt 4000 } [] []).pendientesRendimientos)
    = (euros 3000, [⟨euros 4000, 2025⟩]) := by decide

/-- [LIRPF 49.1.a)] El segundo tope, el del saldo disponible: si los pendientes de ganancias dejan sólo
100 euros de saldo positivo (3.900 sobre 4.000), la compensación de los rendimientos negativos se queda en
esos 100 aunque el 25 % del ejercicio sean 1.000, y la base del ahorro es 0. -/
example : ((liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 } [] [⟨euros 3900, 2023⟩]).baseImponible,
   (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt (-800),
      gananciasPerdidasTransmision := eurosInt 4000 } [] [⟨euros 3900, 2023⟩]).pendientesRendimientos)
    = (0, [⟨euros 700, 2025⟩]) := by decide

/-- [LIRPF 49.1.b)] La regla es simétrica: las ganancias negativas —del ejercicio y pendientes— se
compensan contra el saldo positivo de los rendimientos con el techo del 25 % del saldo del ejercicio. Con
2.000 de rendimientos del ejercicio y un pendiente de rendimientos de 1.000 (que se compensa dentro de su
compartimento), el techo son 500 euros —el 25 % de 2.000— y no los 250 que saldrían de minorarlo con el
pendiente: la base es 500 y quedan 2.500 de ganancias pendientes. -/
example : ((liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt 2000,
      gananciasPerdidasTransmision := 0 }
    [⟨euros 1000, 2021⟩] [⟨euros 3000, 2022⟩]).baseImponible,
   (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := eurosInt 2000,
      gananciasPerdidasTransmision := 0 }
    [⟨euros 1000, 2021⟩] [⟨euros 3000, 2022⟩]).pendientesGanancias)
    = (euros 500, [⟨euros 2500, 2022⟩]) := by decide

/-- [LIRPF 49.1.a)] [LIRPF 49.2] Un pendiente de rendimientos de 2020 ya no se compensa en 2025, quinto
año: la base del ahorro es la ganancia íntegra de 4.000 euros. -/
example : (liquidarEjercicioAhorro {}
    { anio := 2025, rendimientosCapitalMobiliario := 0,
      gananciasPerdidasTransmision := eurosInt 4000 } [⟨euros 500, 2020⟩] []).baseImponible
    = euros 4000 := by decide

/-! ## Art. 50: base liquidable general y del ahorro -/

/-- [LIRPF 50.1] Reducciones que se practican en la base imponible general, en el orden del art. 50.1. -/
structure Reducciones where
  /-- [LIRPF 51] y [LIRPF 52] Sistemas de previsión social. -/
  previsionSocial : Centimos := 0
  /-- [LIRPF 53] Sistemas constituidos a favor de personas con discapacidad. -/
  discapacidad : Centimos := 0
  /-- [LIRPF 54] Aportaciones a patrimonios protegidos. -/
  patrimonioProtegido : Centimos := 0
  /-- [LIRPF 55] Pensiones compensatorias y anualidades por alimentos. -/
  pensionCompensatoria : Centimos := 0
  /-- [LIRPF 50.1] Disposición adicional undécima: mutualidad de deportistas profesionales. -/
  mutualidadDeportistas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 50.1] Las reducciones en el orden del art. 50.1: artículos 51, 53, 54 y 55 y disposición
adicional undécima. -/
def Reducciones.enOrdenArt50 (r : Reducciones) : List Centimos :=
  [r.previsionSocial, r.discapacidad, r.patrimonioProtegido, r.pensionCompensatoria,
   r.mutualidadDeportistas]

/-- [LIRPF 50.1] Practica una lista de reducciones en orden, sin que el saldo resulte negativo. -/
def descontarEnOrden (base : Centimos) : List Centimos → Centimos
  | [] => base
  | x :: xs => descontarEnOrden (restarSinNegativo base x) xs

/-- [LIRPF 50.1] Aplicar una lista de reducciones nunca aumenta la base. -/
theorem descontarEnOrden_le (base : Centimos) :
    ∀ l : List Centimos, descontarEnOrden base l ≤ base
  | [] => Nat.le_refl base
  | x :: xs =>
    Nat.le_trans (descontarEnOrden_le (restarSinNegativo base x) xs) (restarSinNegativo_le base x)

/-- [LIRPF 50.1] Las mismas reducciones practicadas sobre una base mayor dejan una base mayor. -/
theorem descontarEnOrden_monotona (l : List Centimos) {b b' : Centimos} (h : b ≤ b') :
    descontarEnOrden b l ≤ descontarEnOrden b' l := by
  induction l generalizing b b' with
  | nil => exact h
  | cons x xs ih => exact ih (Nat.sub_le_sub_right h x)

/-- [LIRPF 50.1] Base liquidable general cuando la base imponible general es no negativa. -/
def baseLiquidableGeneralPositiva (biGeneral : Centimos) (r : Reducciones) : Centimos :=
  descontarEnOrden biGeneral r.enOrdenArt50

/-- [LIRPF 50.1] Base liquidable general: la base imponible general menos las reducciones del art. 50.1
en su orden, sin que pueda resultar negativa como consecuencia de ellas. -/
def baseLiquidableGeneral (biGeneral : Saldo) (r : Reducciones) : Saldo :=
  if 0 ≤ biGeneral then (baseLiquidableGeneralPositiva biGeneral.toNat r : Int) else biGeneral

/-- [LIRPF 50.2] Remanente de la reducción del art. 55 que la base imponible general no ha absorbido y
que pasa a reducir la base liquidable del ahorro. Se calcula después de las reducciones de los arts. 51,
53 y 54, que van antes por el orden del art. 50.1. -/
def remanenteArt55 (biGeneral : Centimos) (r : Reducciones) : Centimos :=
  restarSinNegativo r.pensionCompensatoria
    (descontarEnOrden biGeneral [r.previsionSocial, r.discapacidad, r.patrimonioProtegido])

/-- [LIRPF 50.2] Si la base imponible general es negativa no hay nada que reducir en ella y la pensión
compensatoria entera queda como remanente para la base liquidable del ahorro. -/
def remanenteArt55De (biGeneral : Saldo) (r : Reducciones) : Centimos :=
  if 0 ≤ biGeneral then remanenteArt55 biGeneral.toNat r else r.pensionCompensatoria

/-- [LIRPF 50.2] Base liquidable del ahorro: la base imponible del ahorro menos el remanente del art. 55,
sin que pueda resultar negativa. -/
def baseLiquidableAhorro (biAhorro : Centimos) (remanente : Centimos) : Centimos :=
  restarSinNegativo biAhorro remanente

/-- [LIRPF 15.3] [LIRPF 50.1] [LIRPF 50.2] Bases liquidables general y del ahorro. -/
structure BaseLiquidable where
  /-- Base liquidable general. -/
  general : Saldo
  /-- Base liquidable del ahorro. -/
  ahorro : Centimos
  /-- Remanente del art. 55 aplicado a la base liquidable del ahorro. -/
  remanente : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 50.1] [LIRPF 50.2] Calcula las dos bases liquidables a partir de las dos bases imponibles. -/
def baseLiquidable (biGeneral : Saldo) (biAhorro : Centimos) (r : Reducciones) : BaseLiquidable :=
  let rem := remanenteArt55De biGeneral r
  { general := baseLiquidableGeneral biGeneral r,
    ahorro := baseLiquidableAhorro biAhorro rem,
    remanente := rem }

/-- [LIRPF 50.1] Las reducciones nunca convierten una base imponible general positiva en una base
liquidable general negativa. -/
theorem las_reducciones_no_generan_base_negativa (bi : Saldo) (r : Reducciones) (h : 0 ≤ bi) :
    0 ≤ baseLiquidableGeneral bi r := by
  unfold baseLiquidableGeneral
  rw [ite_eq_left h]
  exact Int.natCast_nonneg _

/-- [LIRPF 50.1] Tampoco convierten la base liquidable general en mayor que la base imponible. -/
theorem la_base_liquidable_no_supera_la_imponible (bi : Saldo) (r : Reducciones) (h : 0 ≤ bi) :
    baseLiquidableGeneral bi r ≤ bi := by
  unfold baseLiquidableGeneral
  rw [ite_eq_left h]
  have h1 : baseLiquidableGeneralPositiva bi.toNat r ≤ bi.toNat :=
    descontarEnOrden_le bi.toNat r.enOrdenArt50
  have h2 : ((bi.toNat : Nat) : Int) = bi := Int.toNat_of_nonneg h
  rw [← h2]
  exact Int.ofNat_le.mpr h1

/-- [LIRPF 50.2] La base liquidable del ahorro nunca es negativa. -/
theorem la_base_liquidable_del_ahorro_no_es_negativa (biAhorro remanente : Centimos) :
    0 ≤ baseLiquidableAhorro biAhorro remanente :=
  Nat.zero_le _

/-- [LIRPF 50.2] La base liquidable del ahorro nunca supera la base imponible del ahorro. -/
theorem la_base_liquidable_del_ahorro_no_supera_la_imponible (biAhorro remanente : Centimos) :
    baseLiquidableAhorro biAhorro remanente ≤ biAhorro :=
  restarSinNegativo_le _ _

/-- [LIRPF 50.2] El remanente del art. 55 no supera nunca la pensión compensatoria satisfecha. -/
theorem el_remanente_no_supera_la_pension (biGeneral : Centimos) (r : Reducciones) :
    remanenteArt55 biGeneral r ≤ r.pensionCompensatoria :=
  restarSinNegativo_le _ _

/-- [LIRPF 50.2] Si la base imponible del ahorro no cubre el remanente, la base liquidable del ahorro es
cero. -/
theorem el_remanente_agota_la_base_del_ahorro (biAhorro remanente : Centimos)
    (h : biAhorro ≤ remanente) : baseLiquidableAhorro biAhorro remanente = 0 := by
  unfold baseLiquidableAhorro restarSinNegativo
  exact Nat.sub_eq_zero_of_le h

example : (baseLiquidable (eurosInt 30000) (euros 5000)
    { previsionSocial := euros 1500, pensionCompensatoria := euros 3000 }).general
    = eurosInt 25500 := by decide
example : (baseLiquidable (eurosInt 30000) (euros 5000)
    { previsionSocial := euros 1500, pensionCompensatoria := euros 3000 }).ahorro
    = euros 5000 := by decide
example : (baseLiquidable (eurosInt 30000) (euros 5000)
    { previsionSocial := euros 1500, pensionCompensatoria := euros 3000 }).remanente
    = 0 := by decide

/-- [LIRPF 50.1] [LIRPF 50.2] El orden del art. 50.1 decide el remanente que pasa a la base del ahorro:
con 10.000 euros de base imponible general, 10.000 de previsión social y 3.000 de pensión compensatoria,
la pensión no cabe en la base general y sus 3.000 euros rebajan la base del ahorro. -/
example : (baseLiquidable (eurosInt 10000) (euros 5000)
    { previsionSocial := euros 10000, pensionCompensatoria := euros 3000 }).remanente
    = euros 3000 := by decide
example : (baseLiquidable (eurosInt 10000) (euros 5000)
    { previsionSocial := euros 10000, pensionCompensatoria := euros 3000 }).ahorro
    = euros 2000 := by decide
example : (baseLiquidable (eurosInt 10000) (euros 5000)
    { previsionSocial := euros 10000, pensionCompensatoria := euros 3000 }).general = 0 := by decide

/-- [LIRPF 50.2] Si las reducciones de los arts. 51, 53 y 54 agotan la base imponible general, la pensión
compensatoria íntegra pasa a la base liquidable del ahorro. -/
theorem reducir_mas_que_la_base_traslada_el_remanente (r : Reducciones) (bi : Centimos)
    (h : descontarEnOrden bi [r.previsionSocial, r.discapacidad, r.patrimonioProtegido] = 0) :
    remanenteArt55 bi r = r.pensionCompensatoria := by
  unfold remanenteArt55 restarSinNegativo
  rw [h, Nat.sub_zero]

/-- [LIRPF 50.3] Compensación de una base liquidable general negativa con la positiva de los cuatro años
siguientes. -/
def compensacionBaseLiquidableGeneral (negativa positiva : Centimos) : Centimos :=
  minCentimos negativa positiva

/-- [LIRPF 50.3] La compensación de la base liquidable general negativa se hace en la cuantía máxima que
permita cada ejercicio. -/
theorem la_compensacion_de_la_base_liquidable_es_la_maxima (negativa positiva : Centimos) :
    compensacionBaseLiquidableGeneral negativa positiva = minCentimos negativa positiva := rfl

example : compensacionBaseLiquidableGeneral (euros 4000) (euros 3000) = euros 3000 := by decide
example : compensacionBaseLiquidableGeneral (euros 4000) (euros 6000) = euros 4000 := by decide

/-! ## Arts. 51 y 52: sistemas de previsión social -/

/-- [LIRPF 51.1] [LIRPF 51.2] [LIRPF 51.3] [LIRPF 51.4] [LIRPF 51.5] Sistemas de previsión social
cuyas aportaciones reducen la base imponible general. -/
inductive SistemaPrevisionSocial where
  /-- Planes de pensiones (art. 51.1). -/
  | planPensiones
  /-- Mutualidades de previsión social (art. 51.2). -/
  | mutualidadPrevisionSocial
  /-- Planes de previsión asegurados (art. 51.3). -/
  | planPrevisionAsegurado
  /-- Planes de previsión social empresarial (art. 51.4). -/
  | planPrevisionSocialEmpresarial
  /-- Seguros privados de dependencia severa o gran dependencia (art. 51.5). -/
  | seguroDependencia
  deriving Repr, DecidableEq

/-- [LIRPF 52.1] Todos los sistemas de los apartados 1 a 5 del art. 51 comparten el límite máximo
conjunto del art. 52.1. -/
def SistemaPrevisionSocial.enElLimiteConjunto : SistemaPrevisionSocial → Bool
  | .planPensiones => true
  | .mutualidadPrevisionSocial => true
  | .planPrevisionAsegurado => true
  | .planPrevisionSocialEmpresarial => true
  | .seguroDependencia => true

example : SistemaPrevisionSocial.planPensiones.enElLimiteConjunto = true := by decide
example : SistemaPrevisionSocial.seguroDependencia.enElLimiteConjunto = true := by decide

/-- [LIRPF 52.1] El límite del 30 por ciento de la suma de los rendimientos netos del trabajo y de
actividades económicas, con el tope de 1.500 euros anuales. -/
def limiteRendimientosArt52 (rendimientosNetosTrabajo rendimientosNetosActividades : Saldo) : Centimos :=
  minCentimos
    (aplicarPorcentaje (partePositiva (rendimientosNetosTrabajo + rendimientosNetosActividades)) 30)
    (euros 1500)

example : limiteRendimientosArt52 (eurosInt 10000) 0 = euros 1500 := by decide
example : limiteRendimientosArt52 (eurosInt 3000) 0 = euros 900 := by decide
example : limiteRendimientosArt52 (eurosInt (-3000)) 0 = 0 := by decide
example : limiteRendimientosArt52 (eurosInt 3000) (eurosInt 2000) = euros 1500 := by decide

/-- [LIRPF 52.1.a)] El límite del 30 por ciento nunca supera los 1.500 euros anuales. -/
theorem el_limite_porcentual_no_supera_1_500 (rnt rnae : Saldo) :
    limiteRendimientosArt52 rnt rnae ≤ euros 1500 :=
  minCentimos_le_derecha _ _

/-- [LIRPF 52.1] Contribución empresarial a un instrumento de previsión social y rendimientos íntegros
del trabajo que el trabajador obtiene de la empresa que contribuye. -/
structure ContribucionEmpresarial where
  /-- Importe anual de la contribución empresarial. -/
  importe : Centimos
  /-- Rendimientos íntegros del trabajo procedentes de la empresa que contribuye. -/
  rendimientosIntegrosDeLaEmpresa : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 52.1.1.º] Aportación máxima del trabajador al mismo instrumento de previsión social, según el
cuadro del art. 52.1.1.º: 2,5 veces la contribución si no pasa de 500 euros; 1.250 euros más 0,25 veces
la diferencia con 500 euros entre 500,01 y 1.500 euros; y la contribución íntegra si pasa de 1.500. Se
aplica en todo caso el multiplicador 1 si el trabajador obtiene más de 60.000 euros de rendimientos
íntegros del trabajo de la empresa que contribuye. -/
def aportacionMaximaTrabajador (c : ContribucionEmpresarial) : Centimos :=
  if c.rendimientosIntegrosDeLaEmpresa > euros 60000 then c.importe
  else if c.importe ≤ euros 500 then c.importe * 25 / 10
  else if c.importe ≤ euros 1500 then euros 1250 + (c.importe - euros 500) * 25 / 100
  else c.importe

example : aportacionMaximaTrabajador ⟨euros 500, 0⟩ = euros 1250 := by decide
example : aportacionMaximaTrabajador ⟨euros 1000, 0⟩ = euros 1375 := by decide
example : aportacionMaximaTrabajador ⟨euros 1500, 0⟩ = euros 1500 := by decide
example : aportacionMaximaTrabajador ⟨euros 2000, 0⟩ = euros 2000 := by decide
example : aportacionMaximaTrabajador ⟨euros 500, euros 60000⟩ = euros 1250 := by decide
example : aportacionMaximaTrabajador ⟨euros 500, euros 60001⟩ = euros 500 := by decide

/-- [LIRPF 52.1.1.º] Con rendimientos íntegros del trabajo superiores a 60.000 euros procedentes de la
empresa que contribuye se aplica en todo caso el multiplicador 1. -/
theorem rentas_altas_pierden_el_multiplicador (c : ContribucionEmpresarial)
    (h : c.rendimientosIntegrosDeLaEmpresa > euros 60000) :
    aportacionMaximaTrabajador c = c.importe := by
  unfold aportacionMaximaTrabajador
  rw [ite_eq_left h]

/-- [LIRPF 52.1.1.º] En el último tramo del cuadro la aportación del trabajador no puede exceder de la
contribución empresarial. -/
theorem ultimo_tramo_aporta_lo_mismo (c : ContribucionEmpresarial)
    (h1 : c.rendimientosIntegrosDeLaEmpresa ≤ euros 60000) (h2 : euros 1500 < c.importe) :
    aportacionMaximaTrabajador c = c.importe := by
  unfold aportacionMaximaTrabajador
  have h1' : ¬ c.rendimientosIntegrosDeLaEmpresa > euros 60000 := Nat.not_lt.mpr h1
  have h500 : euros 500 < c.importe :=
    Nat.lt_of_le_of_lt (by decide : euros 500 ≤ euros 1500) h2
  have h500' : ¬ c.importe ≤ euros 500 := Nat.not_le.mpr h500
  have h2' : ¬ c.importe ≤ euros 1500 := Nat.not_le.mpr h2
  rw [ite_eq_right h1', ite_eq_right h500', ite_eq_right h2']

/-- [LIRPF 51] y [LIRPF 52.1] Aportaciones del ejercicio a los sistemas de previsión social. -/
structure AportacionesPrevisionSocial where
  /-- Aportaciones propias del contribuyente a los sistemas del art. 51.1 a 51.4. -/
  aportacionesPropias : Centimos := 0
  /-- Contribución empresarial y rendimientos del trabajador en la empresa. -/
  contribucionEmpresarial : ContribucionEmpresarial := ⟨0, 0⟩
  /-- Aportaciones del trabajador al mismo instrumento de previsión social. -/
  aportacionTrabajadorMismoInstrumento : Centimos := 0
  /-- [LIRPF 52.1.1.º] Cantidades aportadas por la empresa al mismo instrumento que derivan de una
  decisión del trabajador, distintas de la contribución empresarial ordinaria del campo anterior: el
  precepto las tiene por aportaciones del trabajador. -/
  aportacionesEmpresaPorDecisionTrabajador : Centimos := 0
  /-- Aportaciones del art. 52.1.2.º de autónomos y empresarios individuales. -/
  aportacionesAutonomo : Centimos := 0
  /-- Primas de seguros colectivos de dependencia satisfechas por la empresa (art. 51.5). -/
  primasSegurosColectivosDependencia : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 52.1.1.º] Aportaciones del trabajador al mismo instrumento de previsión social, entendiendo por
tales las suyas y las que aporte la empresa por una decisión suya, que el precepto le atribuye: «las
cantidades aportadas por la empresa que deriven de una decisión del trabajador tendrán la consideración de
aportaciones del trabajador». -/
def aportacionTrabajadorComputable (a : AportacionesPrevisionSocial) : Centimos :=
  a.aportacionTrabajadorMismoInstrumento + a.aportacionesEmpresaPorDecisionTrabajador

/-- [LIRPF 52.1.1.º] Incremento del límite por contribuciones empresariales y aportaciones del trabajador
al mismo instrumento, dentro del cuadro del precepto.

Interpretación: el cuadro condiciona el incremento de hasta 8.500 euros y no el importe de lo aportado; aquí
sólo se computa la aportación del trabajador hasta el máximo del cuadro y su exceso queda para
`totalAportacionesPrevisionSocial`.
Caso: con una contribución empresarial de 500 euros y 3.000 de aportación del trabajador, el incremento es
1.750 (500 más los 1.250 del cuadro) y el límite 3.250, de modo que la reducción llega a 3.250 y no a los
1.750 que saldrían si el cuadro recortara también lo aportado.
Fuente: LIRPF art. 52.1.1.º («por importe igual o inferior a las cantidades que resulten del siguiente
cuadro») y art. 52.1, texto consolidado BOE-A-2006-20764. -/
def incrementoEmpresarialArt52 (a : AportacionesPrevisionSocial) : Centimos :=
  a.contribucionEmpresarial.importe +
    minCentimos (aportacionTrabajadorComputable a)
      (aportacionMaximaTrabajador a.contribucionEmpresarial)

/-- [LIRPF 52.1.2.º] Incremento del límite por aportaciones de autónomos y empresarios individuales, con
el tope de 4.250 euros. -/
def incrementoAutonomosArt52 (a : AportacionesPrevisionSocial) : Centimos :=
  minCentimos a.aportacionesAutonomo (euros 4250)

/-- [LIRPF 52.1] Los incrementos de los números 1.º y 2.º comparten un tope conjunto de 8.500 euros
anuales. -/
def incrementosArt52 (a : AportacionesPrevisionSocial) : Centimos :=
  minCentimos (euros 8500) (incrementoEmpresarialArt52 a + incrementoAutonomosArt52 a)

/-- [LIRPF 52.1] Límite máximo conjunto de las reducciones de los apartados 1 a 5 del art. 51: la menor
entre el 30 por ciento de los rendimientos netos del trabajo y de actividades económicas y 1.500 euros,
más los incrementos y más los 5.000 euros de primas de seguros colectivos de dependencia satisfechas por
la empresa. -/
def limiteArt52 (rendimientosNetosTrabajo rendimientosNetosActividades : Saldo)
    (a : AportacionesPrevisionSocial) : Centimos :=
  limiteRendimientosArt52 rendimientosNetosTrabajo rendimientosNetosActividades
    + incrementosArt52 a
    + minCentimos a.primasSegurosColectivosDependencia (euros 5000)

/-- [LIRPF 51] Total de las aportaciones y contribuciones del ejercicio que pueden dar derecho a
reducción.

Interpretación: el cuadro del art. 52.1.1.º no recorta aquí la aportación del trabajador, porque condiciona
el incremento del límite y no el importe de lo aportado; el exceso sobre el cuadro sigue compitiendo por el
límite general del art. 52.1, que es la menor entre el 30 por ciento de los rendimientos netos y 1.500 euros
más los incrementos.
Caso: con una contribución empresarial de 500 euros y 3.000 aportados por el trabajador, lo aportado son
3.500 y la reducción 3.250; truncando la aportación del trabajador por el cuadro (1.250) lo aportado serían
1.750 y la reducción se quedaría en 1.750.
Fuente: LIRPF arts. 51 (aportaciones que dan derecho a reducción) y 52.1 (límite conjunto de la menor entre
el 30 por ciento y 1.500 euros más los incrementos), texto consolidado BOE-A-2006-20764. -/
def totalAportacionesPrevisionSocial (a : AportacionesPrevisionSocial) : Centimos :=
  a.aportacionesPropias + a.contribucionEmpresarial.importe + aportacionTrabajadorComputable a +
    a.aportacionesAutonomo + a.primasSegurosColectivosDependencia

/-- [LIRPF 51] [LIRPF 52.1] Reducción por previsión social: lo aportado, hasta el límite del art. 52.1. -/
def reduccionPrevisionSocial (rendimientosNetosTrabajo rendimientosNetosActividades : Saldo)
    (a : AportacionesPrevisionSocial) : Centimos :=
  minCentimos (totalAportacionesPrevisionSocial a)
    (limiteArt52 rendimientosNetosTrabajo rendimientosNetosActividades a)

example : reduccionPrevisionSocial (eurosInt 20000) 0 { aportacionesPropias := euros 2000 }
    = euros 1500 := by decide
example : reduccionPrevisionSocial (eurosInt 3000) 0 { aportacionesPropias := euros 2000 }
    = euros 900 := by decide
example : reduccionPrevisionSocial (eurosInt 3000) 0 { aportacionesPropias := euros 500 }
    = euros 500 := by decide
example : reduccionPrevisionSocial (eurosInt 20000) 0 {} = 0 := by decide

/-- [LIRPF 52.1.1.º] Con una contribución empresarial de 500 euros el trabajador puede aportar 1.250 y
el límite sube a 3.250 euros (1.500 más 1.750). -/
example : limiteArt52 (eurosInt 20000) 0
    { contribucionEmpresarial := ⟨euros 500, 0⟩,
      aportacionTrabajadorMismoInstrumento := euros 1250 } = euros 3250 := by decide

/-- [LIRPF 52.1.1.º] Si el trabajador aporta más de lo que permite el cuadro, el exceso no amplía el
límite. -/
example : limiteArt52 (eurosInt 20000) 0
    { contribucionEmpresarial := ⟨euros 500, 0⟩,
      aportacionTrabajadorMismoInstrumento := euros 3000 } = euros 3250 := by decide

/-- [LIRPF 52.1] Pero el exceso del trabajador sobre el cuadro no se pierde: queda en el total de lo
aportado y compite por el límite general, de modo que con 500 euros de contribución empresarial y 3.000
aportados por el trabajador la reducción es 3.250 euros (1.500 de la letra b), más 500 de la contribución,
más 1.250 del cuadro) y no 1.750. -/
example : reduccionPrevisionSocial (eurosInt 20000) 0
    { contribucionEmpresarial := ⟨euros 500, 0⟩,
      aportacionTrabajadorMismoInstrumento := euros 3000 } = euros 3250 := by decide

/-- [LIRPF 52.1] Sin contribución empresarial el cuadro vale cero, pero la aportación del trabajador sigue
reduciendo dentro del límite general de 1.500 euros. -/
example : reduccionPrevisionSocial (eurosInt 20000) 0
    { aportacionTrabajadorMismoInstrumento := euros 300 } = euros 300 := by decide

/-- [LIRPF 52.1.1.º] Las cantidades aportadas por la empresa que derivan de una decisión del trabajador
computan como aportaciones suyas y ocupan el cuadro: con 500 euros de contribución empresarial, 1.250
aportados así suben el límite a 3.250 euros. -/
example : limiteArt52 (eurosInt 20000) 0
    { contribucionEmpresarial := ⟨euros 500, 0⟩,
      aportacionesEmpresaPorDecisionTrabajador := euros 1250 } = euros 3250 := by decide

/-- [LIRPF 52.1.1.º] Y no engordan la contribución empresarial que sirve de base al cuadro: 4.000 euros
aportados por la empresa por decisión del trabajador, junto a 500 de contribución ordinaria, dejan la
reducción en 3.250 euros y no en los 4.500 que daría computarlos como contribución de la empresa. -/
example : reduccionPrevisionSocial (eurosInt 20000) 0
    { contribucionEmpresarial := ⟨euros 500, 0⟩,
      aportacionesEmpresaPorDecisionTrabajador := euros 4000 } = euros 3250 := by decide

/-- [LIRPF 52.1.2.º] Con una contribución empresarial de 8.500 euros y 4.250 de autónomos no se suman
12.750: los dos incrementos comparten el tope de 8.500 y el límite es 10.000 euros. -/
example : limiteArt52 (eurosInt 30000) 0
    { contribucionEmpresarial := ⟨euros 8500, 0⟩, aportacionesAutonomo := euros 4250 }
    = euros 10000 := by decide

/-- [LIRPF 52.1] Sólo las primas de autónomos cuentan dentro de los 4.250 euros: aportar 6.000 da un
incremento de 4.250 y un límite de 5.750 euros. -/
example : limiteArt52 (eurosInt 30000) 0 { aportacionesAutonomo := euros 6000 }
    = euros 5750 := by decide

/-- [LIRPF 52.1] Las primas de seguros colectivos de dependencia satisfechas por la empresa tienen 5.000
euros adicionales de límite. -/
example : limiteArt52 (eurosInt 30000) 0 { primasSegurosColectivosDependencia := euros 8000 }
    = euros 6500 := by decide

/-- [LIRPF 52.1] Los incrementos de los números 1.º y 2.º nunca superan los 8.500 euros. -/
theorem los_incrementos_no_superan_8_500 (a : AportacionesPrevisionSocial) :
    incrementosArt52 a ≤ euros 8500 :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 52.1] Los dos incrementos se agotan entre sí: si entre ambos llegan a 8.500 euros, el
incremento es exactamente 8.500. -/
theorem los_incrementos_se_agotan_entre_si (a : AportacionesPrevisionSocial)
    (h : euros 8500 ≤ incrementoEmpresarialArt52 a + incrementoAutonomosArt52 a) :
    incrementosArt52 a = euros 8500 :=
  minCentimos_eq_izquierda h

/-- [LIRPF 51] La reducción por previsión social nunca supera el límite del art. 52.1. -/
theorem la_reduccion_no_supera_el_limite (rnt rnae : Saldo) (a : AportacionesPrevisionSocial) :
    reduccionPrevisionSocial rnt rnae a ≤ limiteArt52 rnt rnae a :=
  minCentimos_le_derecha _ _

/-- [LIRPF 51] La reducción por previsión social nunca supera lo aportado. -/
theorem la_reduccion_no_supera_lo_aportado (rnt rnae : Saldo) (a : AportacionesPrevisionSocial) :
    reduccionPrevisionSocial rnt rnae a ≤ totalAportacionesPrevisionSocial a :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 52.1.1.º] El cuadro recorta el incremento del límite, no lo aportado: la parte del incremento
que proviene de la aportación computable del trabajador nunca excede el máximo del cuadro. -/
theorem el_cuadro_recorta_el_incremento (a : AportacionesPrevisionSocial) :
    incrementoEmpresarialArt52 a ≤
      a.contribucionEmpresarial.importe + aportacionMaximaTrabajador a.contribucionEmpresarial := by
  unfold incrementoEmpresarialArt52
  exact Nat.add_le_add_left (minCentimos_le_derecha _ _) _

/-- [LIRPF 52.1] El exceso de la aportación del trabajador sobre el cuadro no se pierde: si el límite
conjunto no aprieta, la reducción supera el máximo que el cuadro habría admitido. Caso: sin contribución
empresarial el cuadro vale cero y, aun así, 300 euros aportados por el trabajador se reducen enteros. -/
theorem el_exceso_del_trabajador_llega_a_la_reduccion (rnt rnae : Saldo)
    (a : AportacionesPrevisionSocial)
    (hlim : totalAportacionesPrevisionSocial a ≤ limiteArt52 rnt rnae a)
    (hcuadro : aportacionMaximaTrabajador a.contribucionEmpresarial < aportacionTrabajadorComputable a) :
    aportacionMaximaTrabajador a.contribucionEmpresarial < reduccionPrevisionSocial rnt rnae a := by
  unfold reduccionPrevisionSocial
  rw [minCentimos_eq_izquierda hlim]
  refine Nat.lt_of_lt_of_le hcuadro ?_
  unfold totalAportacionesPrevisionSocial
  omega

/-- [LIRPF 52.1.1.º] Las cantidades aportadas por la empresa por decisión del trabajador son, a estos
efectos, aportaciones suyas: dos situaciones con la misma contribución empresarial y la misma suma de
aportaciones del trabajador dan el mismo incremento, reparta como reparta la aportación entre ambos. -/
theorem la_decision_del_trabajador_no_cambia_el_incremento (a b : AportacionesPrevisionSocial)
    (hc : a.contribucionEmpresarial = b.contribucionEmpresarial)
    (hs : aportacionTrabajadorComputable a = aportacionTrabajadorComputable b) :
    incrementoEmpresarialArt52 a = incrementoEmpresarialArt52 b := by
  unfold incrementoEmpresarialArt52
  rw [hc, hs]

/-- [LIRPF 52.1] Sin contribuciones empresariales, aportaciones del trabajador ni aportaciones de
autónomos no hay incremento del límite. -/
example : incrementosArt52 {} = 0 := by decide

/-- [LIRPF 52.1] Cuando el 30 por ciento de los rendimientos netos no llega a 1.500 euros, el límite es
ese porcentaje y no el tope de la letra b). -/
theorem el_limite_porcentual_manda_con_rendimientos_bajos (rnt rnae : Saldo)
    (h : aplicarPorcentaje (partePositiva (rnt + rnae)) 30 ≤ euros 1500) :
    limiteRendimientosArt52 rnt rnae =
      aplicarPorcentaje (partePositiva (rnt + rnae)) 30 :=
  minCentimos_eq_izquierda h

/-- [LIRPF 51.7] Reducción por aportaciones a sistemas de previsión social del cónyuge que no obtiene
rendimientos netos del trabajo ni de actividades económicas, o los obtiene por menos de 8.000 euros
anuales: como máximo 1.000 euros y además de las reducciones del art. 52. -/
def reduccionConyugeArt517 (rentasNetasConyuge : Saldo) (aportacion : Centimos) : Centimos :=
  if partePositiva rentasNetasConyuge < euros 8000 then minCentimos aportacion (euros 1000)
  else 0

example : reduccionConyugeArt517 0 (euros 1500) = euros 1000 := by decide
example : reduccionConyugeArt517 (eurosInt 7999) (euros 800) = euros 800 := by decide
example : reduccionConyugeArt517 (eurosInt 8000) (euros 1000) = 0 := by decide
example : reduccionConyugeArt517 (eurosInt 9000) (euros 1000) = 0 := by decide

/-- [LIRPF 51.7] Con 8.000 euros exactos de rentas netas del cónyuge ya no hay reducción: el precepto
exige que sean inferiores a 8.000 euros. -/
theorem el_conyuge_con_8_000_euros_no_reduce (aportacion : Centimos) :
    reduccionConyugeArt517 (eurosInt 8000) aportacion = 0 := by
  unfold reduccionConyugeArt517
  exact ite_eq_right (by decide : ¬ (partePositiva (eurosInt 8000) < euros 8000))

/-- [LIRPF 51.7] La reducción a favor del cónyuge nunca supera los 1.000 euros. -/
theorem la_reduccion_del_conyuge_no_supera_1_000 (rentas : Saldo) (aportacion : Centimos) :
    reduccionConyugeArt517 rentas aportacion ≤ euros 1000 := by
  unfold reduccionConyugeArt517
  split
  · exact minCentimos_le_derecha _ _
  · exact Nat.zero_le _

/-- [LIRPF 51.7] La reducción a favor del cónyuge se añade a la del art. 52 y no consume su límite. -/
def reduccionTotalConyuge (rnt rnae : Saldo) (a : AportacionesPrevisionSocial)
    (rentasNetasConyuge : Saldo) (aportacionConyuge : Centimos) : Centimos :=
  reduccionPrevisionSocial rnt rnae a + reduccionConyugeArt517 rentasNetasConyuge aportacionConyuge

/-- [LIRPF 51.7] El contribuyente que ya agota el límite del art. 52 puede reducir 1.000 euros más por las
aportaciones a favor de su cónyuge. -/
example : reduccionTotalConyuge (eurosInt 20000) 0 { aportacionesPropias := euros 5000 } 0
    (euros 1000) = euros 2500 := by decide

/-- [LIRPF 51.6] Tope del conjunto de aportaciones anuales, que el precepto remite al art. 5.3 del texto
refundido de la Ley de Regulación de los Planes y Fondos de Pensiones y se recibe como parámetro. -/
structure LimitesAportaciones where
  /-- [LIRPF 51.6] Aportación anual máxima que puede dar derecho a reducción. -/
  art516 : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF 52.2] Exceso de aportaciones que no ha podido reducirse por insuficiencia de base o por el
límite del art. 52.1 y se traslada a los cinco ejercicios siguientes, sin computar el que exceda del tope
del art. 51.6. -/
def excesoTrasladableArt522 (aportaciones reduccionPracticada tope : Centimos) : Centimos :=
  restarSinNegativo (minCentimos aportaciones tope) reduccionPracticada

example : excesoTrasladableArt522 (euros 2000) (euros 1500) (euros 1500) = 0 := by decide
example : excesoTrasladableArt522 (euros 3000) (euros 1500) (euros 8500) = euros 1500 := by decide
example : excesoTrasladableArt522 (euros 3000) (euros 900) (euros 1500) = euros 600 := by decide

/-- [LIRPF 52.2] El exceso trasladable nunca supera el tope de aportaciones del art. 51.6. -/
theorem el_exceso_trasladable_no_supera_el_tope (aportaciones reduccion tope : Centimos) :
    excesoTrasladableArt522 aportaciones reduccion tope ≤ tope :=
  Nat.le_trans (restarSinNegativo_le _ _) (minCentimos_le_derecha _ _)

/-- [LIRPF 52.2] Lo que excede del tope del art. 51.6 no llega a trasladarse: con un tope de 1.500 euros,
aportar 3.000 y no poder reducir nada sólo traslada 1.500. -/
theorem lo_que_excede_del_tope_no_se_traslada (aportaciones tope : Centimos) :
    excesoTrasladableArt522 aportaciones 0 tope ≤ tope :=
  el_exceso_trasladable_no_supera_el_tope _ _ _

/-- [LIRPF 51.5] El conjunto de las reducciones practicadas por todas las personas que satisfacen primas
de dependencia a favor de un mismo contribuyente, incluidas las suyas, no puede exceder de 1.500 euros
anuales. -/
def PrimasDependenciaDentroDelLimite (primas : List Centimos) : Prop :=
  primas.sum ≤ euros 1500

instance (primas : List Centimos) : Decidable (PrimasDependenciaDentroDelLimite primas) :=
  inferInstanceAs (Decidable (primas.sum ≤ euros 1500))

example : PrimasDependenciaDentroDelLimite [euros 1000, euros 500] := by decide
example : ¬ PrimasDependenciaDentroDelLimite [euros 1000, euros 600] := by decide
example : PrimasDependenciaDentroDelLimite [] := by decide

/-- [LIRPF 51.5] Reducción conjunta por primas de dependencia a favor de un mismo contribuyente. -/
def reduccionPrimasDependencia (primas : List Centimos) : Centimos :=
  minCentimos primas.sum (euros 1500)

/-- [LIRPF 51.5] La reducción conjunta por primas de dependencia no supera los 1.500 euros. -/
theorem las_primas_de_dependencia_se_cortan_en_1_500 (primas : List Centimos) :
    reduccionPrimasDependencia primas ≤ euros 1500 :=
  minCentimos_le_derecha _ _

/-- [LIRPF 51.5] Dos personas que satisfacen primas a favor del mismo contribuyente (700 y 900 euros)
agotan el límite conjunto y sólo reducen 1.500 euros entre ambas. -/
example : reduccionPrimasDependencia [euros 700, euros 900] = euros 1500 := by decide

/-- [LIRPF 51.8] Si el contribuyente dispone de los derechos consolidados en supuestos distintos de los
previstos en la normativa de planes y fondos de pensiones, debe reponer las reducciones indebidamente
practicadas. -/
def exigeReposicionArt518 (disposicionEnSupuestoNoPrevisto : Bool) : Bool :=
  disposicionEnSupuestoNoPrevisto

example : exigeReposicionArt518 true = true := by decide
example : exigeReposicionArt518 false = false := by decide

/-- [LIRPF 51.8] Disponer de los derechos consolidados fuera de los supuestos previstos obliga a
reponer. -/
theorem disponer_fuera_de_supuesto_obliga_a_reponer :
    exigeReposicionArt518 true = true := by decide

/-- [LIRPF 51.9] Formas de percepción de la prestación. -/
inductive FormaPercepcion where
  /-- Capital. -/
  | capital
  /-- Renta vitalicia asegurada. -/
  | rentaVitalicia
  /-- Renta temporal. -/
  | rentaTemporal
  /-- Percepción mixta. -/
  | mixta
  deriving Repr, DecidableEq

/-- [LIRPF 51.9] La reducción del art. 51 se aplica cualquiera que sea la forma en que se perciba la
prestación. -/
def reduccionIndependienteDeLaForma (rnt rnae : Saldo) (a : AportacionesPrevisionSocial)
    (_f : FormaPercepcion) : Centimos :=
  reduccionPrevisionSocial rnt rnae a

example : reduccionIndependienteDeLaForma (eurosInt 20000) 0 { aportacionesPropias := euros 2000 }
    .rentaVitalicia = euros 1500 := by decide

/-- [LIRPF 51.9] La forma de percepción no altera la reducción del art. 51. -/
theorem la_forma_de_percepcion_no_altera_la_reduccion (rnt rnae : Saldo)
    (a : AportacionesPrevisionSocial) (f g : FormaPercepcion) :
    reduccionIndependienteDeLaForma rnt rnae a f = reduccionIndependienteDeLaForma rnt rnae a g :=
  rfl

/-- [LIRPF 51.3.a)] Requisitos de titularidad del plan de previsión asegurado: el contribuyente ha de ser
tomador, asegurado y beneficiario. -/
structure PlanPrevisionAsegurado where
  /-- El contribuyente es el tomador. -/
  esTomador : Bool := true
  /-- El contribuyente es el asegurado. -/
  esAsegurado : Bool := true
  /-- El contribuyente es el beneficiario. -/
  esBeneficiario : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 51.3.a)] ¿Cumple la titularidad exigida al plan de previsión asegurado? -/
def PlanPrevisionAsegurado.cumpleTitularidad (p : PlanPrevisionAsegurado) : Bool :=
  p.esTomador && p.esAsegurado && p.esBeneficiario

example : ({} : PlanPrevisionAsegurado).cumpleTitularidad = true := by decide
example : ({ esAsegurado := false } : PlanPrevisionAsegurado).cumpleTitularidad = false := by decide
example : ({ esBeneficiario := false } : PlanPrevisionAsegurado).cumpleTitularidad = false := by decide

/-- [LIRPF 51.3.a)] Si el contribuyente no es tomador, asegurado y beneficiario a la vez, el plan no
cumple el art. 51.3.a). -/
theorem el_plan_asegurado_exige_la_titularidad_triple (p : PlanPrevisionAsegurado)
    (h : p.esTomador = false) : p.cumpleTitularidad = false := by
  unfold PlanPrevisionAsegurado.cumpleTitularidad
  rw [h]
  rfl

/-! ## Art. 53: sistemas a favor de personas con discapacidad -/

/-- [LIRPF 53.1] Tipo de discapacidad relevante para el art. 53.1. -/
inductive TipoDiscapacidad where
  /-- Discapacidad física. -/
  | fisica
  /-- Discapacidad sensorial. -/
  | sensorial
  /-- Discapacidad psíquica. -/
  | psiquica
  /-- Incapacidad declarada judicialmente, con independencia de su grado. -/
  | incapacidadJudicial
  deriving Repr, DecidableEq

/-- [LIRPF 53.1] ¿Es la persona destinataria una persona con discapacidad a efectos del art. 53.1? Exige
grado igual o superior al 65 por ciento en la discapacidad física o sensorial, igual o superior al 33 por
ciento en la psíquica, o una incapacidad declarada judicialmente con independencia del grado. -/
def esPersonaConDiscapacidadArt53 (t : TipoDiscapacidad) (g : GradoDiscapacidad) : Bool :=
  match t with
  | .incapacidadJudicial => true
  | .psiquica => g == .grado33 || g == .grado33MovilidadOAsistencia || g == .grado65OMas
  | .fisica => g == .grado65OMas
  | .sensorial => g == .grado65OMas

example : esPersonaConDiscapacidadArt53 .fisica .grado65OMas = true := by decide
example : esPersonaConDiscapacidadArt53 .fisica .grado33 = false := by decide
example : esPersonaConDiscapacidadArt53 .sensorial .grado33MovilidadOAsistencia = false := by decide
example : esPersonaConDiscapacidadArt53 .psiquica .grado33 = true := by decide
example : esPersonaConDiscapacidadArt53 .psiquica .grado33MovilidadOAsistencia = true := by decide
example : esPersonaConDiscapacidadArt53 .incapacidadJudicial .ninguna = true := by decide
example : esPersonaConDiscapacidadArt53 .psiquica .ninguna = false := by decide

/-- [LIRPF 53.1] Una discapacidad física del 33 por ciento no abre el régimen del art. 53, que exige el
65 por ciento para la física y la sensorial. -/
theorem la_fisica_del_33_por_ciento_no_entra :
    esPersonaConDiscapacidadArt53 .fisica .grado33 = false := by decide

/-- [LIRPF 53.1] La incapacidad judicial abre el régimen con independencia del grado reconocido. -/
theorem la_incapacidad_judicial_no_mira_el_grado (g : GradoDiscapacidad) :
    esPersonaConDiscapacidadArt53 .incapacidadJudicial g = true := by
  cases g <;> rfl

/-- [LIRPF 53.1] Aportaciones a favor de una persona con discapacidad: la de ella misma y las de sus
parientes o tutores. -/
structure AportacionesDiscapacidad where
  /-- Aportación de la propia persona con discapacidad (art. 53.1.b). -/
  aportacionPropia : Centimos := 0
  /-- Aportaciones de parientes o tutores (art. 53.1.a). -/
  aportacionesParientes : List Centimos := []
  deriving Repr, DecidableEq

/-- [LIRPF 53.1.a)] Límite de la aportación anual de cada pariente o tutor. -/
def limiteParienteArt53 : Centimos := euros 10000

/-- [LIRPF 53.1.b)] Límite conjunto de todas las reducciones a favor de una misma persona con
discapacidad. -/
def limiteConjuntoArt53 : Centimos := euros 24250

/-- [LIRPF 53.1.b)] Reparte un remanente en proporción a lo aportado por cada persona. -/
def repartirProporcional (remanente : Centimos) (aportaciones : List Centimos) : List Centimos :=
  let total := aportaciones.sum
  if total = 0 then aportaciones.map (fun _ => 0)
  else aportaciones.map (fun x => remanente * x / total)

/-- [LIRPF 53.1.b)] Reparte un remanente por partes iguales entre las personas que aportan. -/
def repartirPorIgual (remanente : Centimos) (aportaciones : List Centimos) : List Centimos :=
  aportaciones.map (fun _ => remanente / aportaciones.length)

/-- [LIRPF 53.1.b)] Reducciones que corresponden a cada pariente o tutor: primero la aportación de la
propia persona con discapacidad hasta 24.250 euros y, sólo por el remanente, las de los demás, con el
límite de 10.000 euros por aportante. -/
def reduccionesParientesArt53 (c : Criterios := {}) (a : AportacionesDiscapacidad) : List Centimos :=
  let computables := a.aportacionesParientes.map (minCentimos · limiteParienteArt53)
  let propia := minCentimos a.aportacionPropia limiteConjuntoArt53
  let remanente := limiteConjuntoArt53 - propia
  let reparto :=
    if c.prorrateoArt53ProporcionalALaAportacion then repartirProporcional remanente computables
    else repartirPorIgual remanente computables
  reparto.map (minCentimos · limiteParienteArt53)

/-- [LIRPF 53.1.b)] Reducción total que corresponde a los parientes y tutores. -/
def reduccionParientesArt53 (c : Criterios := {}) (a : AportacionesDiscapacidad) : Centimos :=
  minCentimos
    (limiteConjuntoArt53 - minCentimos a.aportacionPropia limiteConjuntoArt53)
    (reduccionesParientesArt53 c a).sum

/-- [LIRPF 53.1] Reducción total a favor de una misma persona con discapacidad: la de ella misma más la de
sus parientes, sin que el conjunto exceda de 24.250 euros. -/
def reduccionTotalArt53 (c : Criterios := {}) (a : AportacionesDiscapacidad) : Centimos :=
  minCentimos limiteConjuntoArt53
    (minCentimos a.aportacionPropia limiteConjuntoArt53 + reduccionParientesArt53 c a)

example : reduccionTotalArt53 {} { aportacionPropia := euros 30000 } = euros 24250 := by decide
example : reduccionTotalArt53 {} { aportacionPropia := euros 0, aportacionesParientes := [euros 10000] }
    = euros 10000 := by decide
example : reduccionTotalArt53 {} { aportacionPropia := euros 0, aportacionesParientes := [euros 20000] }
    = euros 10000 := by decide
example : reduccionTotalArt53 {}
    { aportacionPropia := euros 24250, aportacionesParientes := [euros 10000] } = euros 24250 := by decide
example : reduccionTotalArt53 {}
    { aportacionPropia := euros 0, aportacionesParientes := [euros 10000, euros 10000, euros 5000] }
    = euros 24250 := by decide

/-- [LIRPF 53.1] El conjunto de las reducciones a favor de una misma persona con discapacidad nunca excede
de 24.250 euros. -/
theorem las_reducciones_del_art_53_no_superan_24_250 (c : Criterios)
    (a : AportacionesDiscapacidad) : reduccionTotalArt53 c a ≤ euros 24250 :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 53.1.a)] Cada pariente o tutor no puede reducir más de 10.000 euros. -/
theorem el_pariente_no_supera_10_000 (c : Criterios) (a : AportacionesDiscapacidad) :
    ∀ x ∈ reduccionesParientesArt53 c a, x ≤ euros 10000 := by
  intro x hx
  unfold reduccionesParientesArt53 at hx
  obtain ⟨y, _, hy⟩ := List.mem_map.mp hx
  rw [← hy]
  exact minCentimos_le_derecha _ _

/-- [LIRPF 53.1.b)] Primero la propia: las reducciones de los parientes nunca superan el remanente que deja
la aportación de la persona con discapacidad. -/
theorem los_parientes_no_superan_el_remanente (c : Criterios) (a : AportacionesDiscapacidad) :
    reduccionParientesArt53 c a ≤
      limiteConjuntoArt53 - minCentimos a.aportacionPropia limiteConjuntoArt53 :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 53.1.b)] Si la persona con discapacidad aporta ya los 24.250 euros, los parientes no tienen
nada que reducir y la reducción total es el límite conjunto. -/
theorem sin_reduccion_de_parientes_si_la_propia_agota_el_limite (c : Criterios)
    (a : AportacionesDiscapacidad) (h : limiteConjuntoArt53 ≤ a.aportacionPropia) :
    reduccionTotalArt53 c a = euros 24250 := by
  have hpropia : minCentimos a.aportacionPropia limiteConjuntoArt53 = limiteConjuntoArt53 :=
    minCentimos_eq_derecha h
  unfold reduccionTotalArt53 reduccionParientesArt53
  rw [minCentimos_eq_derecha h, Nat.sub_self, minCentimos_eq_izquierda (Nat.zero_le _), Nat.add_zero,
    minCentimos_eq_izquierda (Nat.le_refl _)]
  rfl

/-- [LIRPF 53.1.b)] El criterio del prorrateo cambia lo que reduce cada pariente. -/
theorem el_prorrateo_del_art_53_cambia_el_reparto :
    reduccionesParientesArt53 {} { aportacionesParientes := [euros 10000, euros 2000] } ≠
      reduccionesParientesArt53 { prorrateoArt53ProporcionalALaAportacion := false }
        { aportacionesParientes := [euros 10000, euros 2000] } := by
  decide

/-- [LIRPF 53.2] Los límites del art. 53 son conjuntos para todos los sistemas de previsión social
constituidos a favor de personas con discapacidad. -/
def sistemasDelArt53 : List SistemaPrevisionSocial :=
  [.planPensiones, .mutualidadPrevisionSocial, .planPrevisionAsegurado, .planPrevisionSocialEmpresarial,
   .seguroDependencia]

/-- [LIRPF 53.2] Todos los sistemas del art. 51 quedan sujetos al límite conjunto del art. 53 cuando se
constituyen a favor de personas con discapacidad. -/
theorem el_limite_del_art_53_es_conjunto :
    sistemasDelArt53.all (fun s => s.enElLimiteConjunto) = true := by decide

/-! ## Art. 54: patrimonios protegidos -/

/-- [LIRPF 54.1] [LIRPF 54.4] Aportación a un patrimonio protegido de una persona con discapacidad. -/
structure AportacionPatrimonioProtegido where
  /-- Importe de la aportación. -/
  importe : Centimos
  /-- ¿La aportación la hace la propia persona con discapacidad titular del patrimonio? -/
  delTitularDelPatrimonio : Bool := false
  /-- ¿Es una aportación de elementos afectos a una actividad económica? -/
  elementoAfectoAActividad : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 54.4] No dan derecho a reducción las aportaciones de elementos afectos a una actividad
económica ni las de la propia persona con discapacidad titular del patrimonio. -/
def AportacionPatrimonioProtegido.computa (a : AportacionPatrimonioProtegido) : Bool :=
  !a.delTitularDelPatrimonio && !a.elementoAfectoAActividad

example : ({ importe := euros 5000 } : AportacionPatrimonioProtegido).computa = true := by decide
example : ({ importe := euros 5000, delTitularDelPatrimonio := true } :
    AportacionPatrimonioProtegido).computa = false := by decide
example : ({ importe := euros 5000, elementoAfectoAActividad := true } :
    AportacionPatrimonioProtegido).computa = false := by decide

/-- [LIRPF 54.1] Límite de la aportación anual de cada aportante al patrimonio protegido. -/
def limiteAportanteArt54 : Centimos := euros 10000

/-- [LIRPF 54.1] Límite conjunto de las aportaciones a un mismo patrimonio protegido. -/
def limiteConjuntoArt54 : Centimos := euros 24250

/-- [LIRPF 54.1] Reducción que corresponde a una aportación concreta, con el límite de 10.000 euros por
aportante. -/
def reduccionAportacionArt54 (a : AportacionPatrimonioProtegido) : Centimos :=
  if a.computa then minCentimos a.importe limiteAportanteArt54 else 0

/-- [LIRPF 54.1] Reducción total por aportaciones a un mismo patrimonio protegido, sin que el conjunto
exceda de 24.250 euros anuales. -/
def reduccionArt54 (aportaciones : List AportacionPatrimonioProtegido) : Centimos :=
  minCentimos limiteConjuntoArt54 ((aportaciones.map reduccionAportacionArt54).sum)

example : reduccionArt54 [{ importe := euros 5000 }, { importe := euros 7000 }]
    = euros 12000 := by decide
example : reduccionArt54 [{ importe := euros 5000, delTitularDelPatrimonio := true }] = 0 := by decide
example : reduccionArt54
    [{ importe := euros 5000 }, { importe := euros 5000 }, { importe := euros 5000 }]
    = euros 15000 := by decide
example : reduccionArt54 [{ importe := euros 20000 }] = euros 10000 := by decide

/-- [LIRPF 54.1] El conjunto de las reducciones por aportaciones a un mismo patrimonio protegido nunca
excede de 24.250 euros. -/
theorem las_aportaciones_al_patrimonio_no_superan_24_250
    (aportaciones : List AportacionPatrimonioProtegido) :
    reduccionArt54 aportaciones ≤ euros 24250 :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 54.1] Cada aportante no reduce más de 10.000 euros. -/
theorem el_aportante_no_supera_10_000 (a : AportacionPatrimonioProtegido) :
    reduccionAportacionArt54 a ≤ euros 10000 := by
  unfold reduccionAportacionArt54
  split
  · exact minCentimos_le_derecha _ _
  · exact Nat.zero_le _

/-- [LIRPF 54.4] La propia persona con discapacidad titular del patrimonio nunca genera reducción por sus
aportaciones. -/
theorem el_titular_no_reduce (a : AportacionPatrimonioProtegido)
    (h : a.delTitularDelPatrimonio = true) : reduccionAportacionArt54 a = 0 := by
  unfold reduccionAportacionArt54 AportacionPatrimonioProtegido.computa
  rw [h]
  simp

/-- [LIRPF 54.2] Si concurren reducciones de ejercicios anteriores pendientes y del ejercicio, se practican
primero las de los ejercicios anteriores hasta agotar los importes máximos. -/
def aplicarOrdenArt542 (pendienteAnterior delEjercicio limite : Centimos) : Centimos × Centimos :=
  (minCentimos pendienteAnterior limite,
   minCentimos delEjercicio (limite - minCentimos pendienteAnterior limite))

example : aplicarOrdenArt542 (euros 3000) (euros 5000) (euros 10000)
    = (euros 3000, euros 5000) := by decide
example : aplicarOrdenArt542 (euros 12000) (euros 5000) (euros 10000)
    = (euros 10000, 0) := by decide

/-- [LIRPF 54.2] Las reducciones de ejercicios anteriores se aplican antes que las del ejercicio y consumen
el límite: si el pendiente anterior agota el límite, el ejercicio no reduce nada. -/
theorem el_ejercicio_anterior_tiene_prioridad (pendiente delEjercicio limite : Centimos)
    (h : limite ≤ pendiente) :
    (aplicarOrdenArt542 pendiente delEjercicio limite).1 = limite ∧
      (aplicarOrdenArt542 pendiente delEjercicio limite).2 = 0 := by
  unfold aplicarOrdenArt542
  rw [minCentimos_eq_derecha h, Nat.sub_self,
    minCentimos_eq_derecha (Nat.zero_le delEjercicio)]
  exact ⟨rfl, rfl⟩

/-- [LIRPF 54.5] La disposición de un bien aportado en el período impositivo de la aportación o en los
cuatro siguientes obliga a reponer la reducción practicada. -/
def ObligaReponerArt545 (anioAportacion anioDisposicion : Nat) : Prop :=
  anioDisposicion ≤ anioAportacion + plazoArrastreGeneral

instance (anioAportacion anioDisposicion : Nat) :
    Decidable (ObligaReponerArt545 anioAportacion anioDisposicion) :=
  Nat.decLe anioDisposicion (anioAportacion + plazoArrastreGeneral)

example : ObligaReponerArt545 2024 2028 := by decide
example : ¬ ObligaReponerArt545 2024 2029 := by decide

/-- [LIRPF 54.5] Pasados los cuatro años siguientes a la aportación, la disposición ya no obliga a
reponer. -/
theorem la_disposicion_tardia_no_obliga_a_reponer (anio : Nat) :
    ¬ ObligaReponerArt545 anio (anio + 5) := by
  unfold ObligaReponerArt545 plazoArrastreGeneral
  omega

/-! ## Art. 55: pensiones compensatorias y anualidades por alimentos -/

/-- [LIRPF 55] Beneficiario de la prestación fijada por decisión judicial. -/
inductive BeneficiarioPrestacion where
  /-- El cónyuge. -/
  | conyuge
  /-- Los hijos del contribuyente. -/
  | hijos
  /-- Cualquier otra persona, por ejemplo un ascendiente. -/
  | otros
  deriving Repr, DecidableEq

/-- [LIRPF 55] Pensión compensatoria o anualidad por alimentos fijada por decisión judicial. -/
structure PrestacionJudicial where
  /-- Importe anual satisfecho. -/
  importe : Centimos
  /-- ¿Está fijada por decisión judicial? -/
  decisionJudicial : Bool := true
  /-- ¿Es una pensión compensatoria? -/
  esPensionCompensatoria : Bool := true
  /-- Persona a cuyo favor se satisface. -/
  beneficiario : BeneficiarioPrestacion := .conyuge
  deriving Repr, DecidableEq

/-- [LIRPF 55] ¿Es reducible la prestación? Lo son las pensiones compensatorias a favor del cónyuge y las
anualidades por alimentos distintas de las fijadas a favor de los hijos, siempre que ambas estén fijadas
por decisión judicial. -/
def PrestacionJudicial.esReducible (p : PrestacionJudicial) : Bool :=
  p.decisionJudicial &&
    (if p.esPensionCompensatoria then p.beneficiario == .conyuge else p.beneficiario != .hijos)

example : ({ importe := euros 6000 } : PrestacionJudicial).esReducible = true := by decide
example : ({ importe := euros 6000, esPensionCompensatoria := false } :
    PrestacionJudicial).esReducible = true := by decide
example : ({ importe := euros 6000, esPensionCompensatoria := false, beneficiario := .hijos } :
    PrestacionJudicial).esReducible = false := by decide
example : ({ importe := euros 6000, esPensionCompensatoria := false, beneficiario := .otros } :
    PrestacionJudicial).esReducible = true := by decide
example : ({ importe := euros 6000, decisionJudicial := false } :
    PrestacionJudicial).esReducible = false := by decide
example : ({ importe := euros 6000, beneficiario := .hijos } :
    PrestacionJudicial).esReducible = false := by decide

/-- [LIRPF 55] Reducción por prestaciones judiciales: la suma de las que son reducibles. -/
def reduccionArt55 (prestaciones : List PrestacionJudicial) : Centimos :=
  (prestaciones.map (fun p => if p.esReducible then p.importe else 0)).sum

example : reduccionArt55 [{ importe := euros 6000 },
    { importe := euros 4000, esPensionCompensatoria := false, beneficiario := .hijos }]
    = euros 6000 := by decide
example : reduccionArt55 [] = 0 := by decide

/-- [LIRPF 55] Las anualidades por alimentos fijadas a favor de los hijos no reducen la base imponible. -/
theorem las_anualidades_de_los_hijos_no_reducen (p : PrestacionJudicial)
    (h : p.esPensionCompensatoria = false) (hb : p.beneficiario = .hijos) :
    p.esReducible = false := by
  unfold PrestacionJudicial.esReducible
  rw [h, hb]
  simp

/-- [LIRPF 55] Sin decisión judicial no hay reducción, aunque la prestación sea una pensión compensatoria
a favor del cónyuge. -/
theorem sin_decision_judicial_no_hay_reduccion (p : PrestacionJudicial)
    (h : p.decisionJudicial = false) : p.esReducible = false := by
  unfold PrestacionJudicial.esReducible
  rw [h]
  rfl

/-- [LIRPF 55] Una pensión compensatoria a favor de los hijos no es reducible: el precepto la reserva al
cónyuge. -/
theorem la_pension_compensatoria_es_para_el_conyuge (p : PrestacionJudicial)
    (h : p.esPensionCompensatoria = true) (hb : p.beneficiario ≠ .conyuge) :
    p.esReducible = false := by
  unfold PrestacionJudicial.esReducible
  rw [h]
  cases hb' : p.beneficiario <;> simp_all

/-! ## Comprobación de conjunto -/

/-- [LIRPF 50.1] Caso completo: base imponible general de 35.000 euros con 1.500 de previsión social, 500
de aportaciones a un patrimonio protegido y 3.000 de pensión compensatoria; base imponible del ahorro de
4.000 euros. La base liquidable general es de 30.000 euros (las reducciones caben) y la del ahorro se
queda en 4.000 porque no hay remanente del art. 55. -/
example : (baseLiquidable (eurosInt 35000) (euros 4000)
    { previsionSocial := euros 1500, patrimonioProtegido := euros 500,
      pensionCompensatoria := euros 3000 }).general = eurosInt 30000 := by decide

example : (baseLiquidable (eurosInt 35000) (euros 4000)
    { previsionSocial := euros 1500, patrimonioProtegido := euros 500,
      pensionCompensatoria := euros 3000 }).ahorro = euros 4000 := by decide

/-- [LIRPF 50.1] [LIRPF 50.2] La misma base imponible con 34.000 euros de previsión social: las
reducciones de los arts. 51, 53 y 54 absorben la base, la pensión compensatoria no cabe en la base general
y sus 2.000 euros de remanente rebajan la base liquidable del ahorro. -/
example : (baseLiquidable (eurosInt 35000) (euros 4000)
    { previsionSocial := euros 34000, pensionCompensatoria := euros 3000 }).general = 0 := by decide
example : (baseLiquidable (eurosInt 35000) (euros 4000)
    { previsionSocial := euros 34000, pensionCompensatoria := euros 3000 }).remanente
    = euros 2000 := by decide
example : (baseLiquidable (eurosInt 35000) (euros 4000)
    { previsionSocial := euros 34000, pensionCompensatoria := euros 3000 }).ahorro
    = euros 2000 := by decide

/-- [LIRPF 50.1] Con base imponible general negativa no se practica ninguna reducción y la base liquidable
general es esa misma base negativa, compensable en los cuatro años siguientes. -/
example : (baseLiquidable (eurosInt (-1500)) (euros 4000)
    { previsionSocial := euros 1500 }).general = eurosInt (-1500) := by decide

/-- [LIRPF 50.2] Con base imponible general negativa, la pensión compensatoria entera reduce la base
liquidable del ahorro. -/
example : (baseLiquidable (eurosInt (-1500)) (euros 4000)
    { pensionCompensatoria := euros 3000 }).ahorro = euros 1000 := by decide

/-- [LIRPF 15.2] [LIRPF 48] [LIRPF 49.1] [LIRPF 50.1] Recorrido completo de un ejercicio: rendimientos e
imputaciones de 40.000 euros, una pérdida de 5.000 no derivada de transmisión, 2.000 de rendimientos del
ahorro y 6.000 de ganancias por transmisión, con 2.000 euros de aportaciones a un plan de pensiones. El
compartimento b) se compensa hasta 10.000 euros (el 25 por ciento de 40.000) y la base general resultante
alimenta la base liquidable general. -/
example :
    let s : SaldosGenerales :=
      { compartimentoA := eurosInt 40000, compartimentoB := eurosInt (-5000) }
    let a : SaldosAhorro :=
      { rendimientosCapitalMobiliario := eurosInt 2000, gananciasPerdidasTransmision := eurosInt 6000 }
    ((baseLiquidable s.baseImponibleGeneral a.baseImponible
        { previsionSocial := euros 2000 }).general,
      (baseLiquidable s.baseImponibleGeneral a.baseImponible
        { previsionSocial := euros 2000 }).ahorro) = (eurosInt 33000, euros 8000) := by
  decide

end LeyEspanola.IRPF.BaseImponibleYLiquidable
