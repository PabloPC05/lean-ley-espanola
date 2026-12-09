import LeyEspanola.IS.Tipos

/-!
# Impuesto sobre Sociedades — base imponible y limitación de la deducibilidad de gastos

Formaliza el Título IV, Capítulos I y II, de la **Ley 27/2014, de 27 de noviembre, del Impuesto sobre
Sociedades** (BOE-A-2014-12328, texto consolidado a 21/11/2026): arts. 10 a 16.

Se formaliza:

* el concepto de base imponible y su determinación ([LIS 10]): la renta del período minorada por la
  compensación de bases imponibles negativas anteriores ([LIS 10.1]), los tres métodos y el orden en
  que se aplican —directa, objetiva solo si la ley la prevé e indirecta subsidiaria de la Ley
  58/2003— ([LIS 10.2]), la corrección del resultado contable en la estimación directa ([LIS 10.3])
  y la determinación total o parcial por signos, índices o módulos ([LIS 10.4]);
* la imputación temporal e inscripción contable ([LIS 11]): el devengo con independencia del pago o
  cobro ([LIS 11.1]), la eficacia fiscal de los criterios excepcionales solo con aprobación
  administrativa ([LIS 11.2]), la exigencia de imputación contable con la salvedad de la amortización
  libre o acelerada, la regla del desfase y los cargos y abonos a reservas por cambio de criterio
  ([LIS 11.3]), las operaciones a plazos con su definición, el efecto del endoso o descuento y el
  deterioro correlativo ([LIS 11.4]), la no integración de reversiones de gastos no deducibles
  ([LIS 11.5]), la imputación de la reversión de un deterioro deducible, también cuando la corrección
  la practicó una entidad vinculada ([LIS 11.6]), la eliminación de provisiones ([LIS 11.7]), los
  seguros de vida con riesgo de inversión ([LIS 11.8]), las rentas negativas intragrupo de elementos
  patrimoniales ([LIS 11.9]) y de participaciones ([LIS 11.10]), el límite del 70 por ciento a la
  integración de dotaciones que generaron activos por impuesto diferido ([LIS 11.12]) y las quitas y
  esperas concursales ([LIS 11.13]);
* las amortizaciones ([LIS 12]): la tabla lineal oficial con coeficiente lineal máximo y período de
  años máximo ([LIS 12.1.a]), el porcentaje constante con los factores 1,5 / 2 / 2,5, el mínimo del
  11 por ciento y la exclusión de edificios, mobiliario y enseres ([LIS 12.1.b]), los números dígitos
  con la misma exclusión ([LIS 12.1.c]), el plan formulado y aceptado por la Administración
  ([LIS 12.1.d]) y la justificación del importe ([LIS 12.1.e]); el inmovilizado intangible con la
  veinteava parte cuando la vida útil no es estimable de forma fiable y el límite del fondo de
  comercio ([LIS 12.2]); y la libertad de amortización de las sociedades anónimas y limitadas
  laborales ([LIS 12.3.a]), de los elementos afectos a I+D con los edificios al 10 por ciento
  ([LIS 12.3.b]), de los gastos de I+D activados ([LIS 12.3.c]), de las explotaciones asociativas
  prioritarias ([LIS 12.3.d]) y de los elementos nuevos de valor unitario no superior a 300 euros
  hasta 25.000 euros por período ([LIS 12.3.e]), con la minoración del valor fiscal;
* las correcciones por deterioro: las cuatro circunstancias del [LIS 13.1] y sus tres exclusiones
  (entidades de derecho público, vinculadas y estimaciones globales), y la no deducibilidad general
  de los deterioros del [LIS 13.2] con la remisión al art. 20 y la regla del año anterior a la
  transmisión o baja;
* las provisiones y otros gastos ([LIS 14]): las provisiones y fondos internos de pensiones
  ([LIS 14.1]), las retribuciones a largo plazo y las contribuciones deducibles con sus requisitos
  ([LIS 14.2]), los gastos asociados a provisiones no deducibles ([LIS 14.3]), las actuaciones
  medioambientales con plan aceptado ([LIS 14.4]), la integración cuando se aplica la provisión
  ([LIS 14.5]), los pagos con instrumentos de patrimonio ([LIS 14.6]), las provisiones técnicas de
  las aseguradoras ([LIS 14.7]), el fondo de provisiones de las sociedades de garantía recíproca con
  el 75 por ciento del exceso ([LIS 14.8]) y las garantías de reparación y revisión ([LIS 14.9]);
* el catálogo de gastos no deducibles del [LIS 15] letra por letra, con el límite del 1 por ciento
  del importe neto de la cifra de negocios para las atenciones a clientes y proveedores ([LIS 15.e]),
  el mayor del millón de euros y el importe obligatorio del Estatuto de los Trabajadores en la
  extinción de la relación laboral o mercantil ([LIS 15.i]) y las condiciones que las letras k), m) y
  n) exigen para excluir el gasto ([LIS 15.k)], [LIS 15.m)] y [LIS 15.n)]);
* las asimetrías híbridas ([LIS 15 bis]): los supuestos de los apartados 1 a 5 con el diferimiento de
  doce meses y las ventanas de tres años, las exclusiones del apartado 14, la definición de renta de
  doble inclusión ([LIS 15 bis 11]), la entidad en régimen de atribución con el umbral del 50 por
  ciento ([LIS 15 bis 12]), los vínculos del apartado 13, el mecanismo estructurado del apartado 9 y
  la doble residencia del apartado 10;
* la limitación de la deducibilidad de los gastos financieros netos ([LIS 16]): el 30 por ciento del
  beneficio operativo con sus ajustes y el millón de euros del [LIS 16.1], el margen de beneficio
  operativo no consumido que se adiciona durante cinco años ([LIS 16.2]), la imputación a los socios
  de las entidades del art. 43 ([LIS 16.3]), el prorrateo del umbral cuando el período dura menos de
  un año ([LIS 16.4]), el límite adicional del 30 por ciento en las adquisiciones apalancadas con la
  reducción de la deuda del 70 al 30 por ciento en ocho años ([LIS 16.5]) y las exclusiones de las
  entidades de crédito y aseguradoras y del período de extinción ([LIS 16.6]).

Simplificaciones:

* Todos los importes van en céntimos de euro (`Centimos` y `Saldo` de `LeyEspanola.IS.Tipos`) y los
  porcentajes en puntos básicos, de modo que las operaciones son exactas y decidibles; el redondeo es
  el truncamiento de `aplicarPorcentaje` y `aplicarPuntosBasicos`.
  Caso: el 30 por ciento de 10.000.000 de céntimos son 3.000.000 exactos, y el 1 por ciento de 333
  céntimos da 3 y no 4.
  Fuente: LIS arts. 15.e) y 16.1 (porcentajes) y Ley 46/1998, de 17 de diciembre, art. 11 (redondeo
  al céntimo).
* El resultado contable ([LIS 10.3]) no se calcula: llega como dato, porque determinarlo es aplicar
  el Código de Comercio y las demás leyes contables, que no son la norma de este módulo. Las
  correcciones llegan como una lista de saldos con su signo.
  Caso: un resultado contable de 100.000 euros con una corrección de -20.000 y bases negativas
  pendientes de 30.000 euros dan una base imponible de 50.000 euros.
  Fuente: LIS art. 10.3 («el resultado contable determinado de acuerdo con las normas previstas en el
  Código de Comercio»), texto consolidado BOE-A-2014-12328.
* La compensación de bases imponibles negativas del [LIS 10.1] se recibe como importe aplicado, porque
  sus límites cuantitativos y su plazo están en el art. 26, fuera del rango de este módulo (arts. 10
  a 16).
  Caso: con 100.000 euros de renta y 30.000 de bases negativas aplicadas, la base imponible es 70.000;
  el módulo no decide si esos 30.000 cabían en el límite del art. 26.
  Fuente: LIS arts. 10.1 y 26, texto consolidado BOE-A-2014-12328.
* La «proporción existente entre la duración del período impositivo respecto del año» de los arts.
  12.3.e) y 16.4 se modela como un cociente de dos enteros que llega como parámetro
  (`limiteProrrateado`), porque el texto no fija la unidad (días, meses o fracción de año).
  Caso: un período de seis meses sobre un año lleva el tope de 25.000 euros a 12.500 contando seis de
  doce meses y a 12.465,75 contando 182 de 365 días; un período del 1 de enero al 15 de marzo da 5.000
  euros contando 73 de 365 días y 6.250 contando tres de doce meses.
  Fuente: LIS arts. 12.3.e) y 16.4, texto consolidado BOE-A-2014-12328.
* El porcentaje constante del [LIS 12.1.b] se calcula sobre el coeficiente lineal que el contribuyente
  deriva del período de amortización que elige dentro del máximo de la tabla; el modelo recibe ese
  coeficiente en puntos básicos, que es lo que el precepto pondera.
  Caso: un elemento de 18 años de período máximo con coeficiente lineal del 10 por ciento (1.000 pb)
  tiene un porcentaje constante del 25 por ciento (2.500 pb) y uno de 4 años con el 25 por ciento
  (2.500 pb), del 37,5 por ciento (3.750 pb).
  Fuente: LIS art. 12.1.b) («el coeficiente de amortización lineal obtenido a partir del período de
  amortización según tablas»), texto consolidado BOE-A-2014-12328.
* El beneficio operativo del [LIS 16.1] se recibe como resultado de explotación con cada ajuste
  aportado con su signo, y se le resta el importe de las rentas que no se hubieran integrado en la
  base imponible; así lo exige el último inciso del párrafo tercero.
  Caso: un resultado de explotación de 200.000 euros, una amortización contabilizada de -40.000, una
  imputación de subvenciones de 10.000, un deterioro de -6.000 y dividendos de participaciones del 20
  por ciento de 20.000 dan un beneficio operativo de 256.000 euros.
  Fuente: LIS art. 16.1, párrafos segundo y tercero, texto consolidado BOE-A-2014-12328.
* Las rentas negativas intragrupo de un elemento amortizable ([LIS 11.9]) se reparten linealmente entre
  los períodos de vida útil que restan, sin reconstruir el método de amortización que se venía aplicando
  al elemento, que el modelo no recibe.
  Caso: una renta negativa de 10.000 euros en un elemento al que restan cuatro años se imputa a razón de
  2.500 euros por período.
  Fuente: LIS art. 11.9, párrafo segundo, texto consolidado BOE-A-2014-12328.
* Las garantías de reparación y revisión del [LIS 14.9] reciben agregados los gastos y las ventas del
  período y de los dos anteriores, que es la ventana que el precepto usa para fijar el porcentaje.
  Caso: 30.000 euros de gastos de garantías sobre 1.000.000 de ventas con garantías dan un 3 por
  ciento; aplicado a 200.000 euros de ventas vivas al cierre, el saldo máximo es 6.000 euros.
  Fuente: LIS art. 14.9, párrafo primero, texto consolidado BOE-A-2014-12328.

Interpretaciones:

* El [LIS 12.1.b] excluye la amortización por porcentaje constante de «los edificios, mobiliario y
  enseres»; la tabla del [LIS 12.1.a] agrupa bajo el epígrafe «Mobiliario y enseres» seis filas
  (mobiliario, lencería, cristalería, útiles y herramientas, moldes, matrices y modelos y otros
  enseres). Se interpreta que la exclusión alcanza a todo el epígrafe y no solo a la fila llamada
  «Mobiliario» (bifurcación `Criterios.exclusionMobiliarioYEnseresPorEpigrafe`).
  Caso: una cristalería de 10.000 euros con período de 4 años: excluida, no puede amortizarse al
  porcentaje constante; incluida, sí (factor 1,5 sobre el coeficiente lineal).
  Fuente: LIS art. 12.1.a) (epígrafe «Mobiliario y enseres» de la tabla) y art. 12.1.b), párrafo
  cuarto, texto consolidado BOE-A-2014-12328.
* El [LIS 16.1] fija el límite en el 30 por ciento del beneficio operativo y añade que «en todo caso»
  son deducibles 1 millón de euros. Se interpreta que el millón es un suelo del límite —de modo que se
  deduce el menor de los gastos financieros netos y el mayor del 30 por ciento y el millón— y no un
  importe que se suma al 30 por ciento (bifurcación `Criterios.umbralDelMillonSeSumaAlLimite`).
  Caso: con un beneficio operativo de 2.000.000 de euros el 30 por ciento son 600.000: como suelo el
  límite es 1.000.000 y como suma 1.600.000, de modo que con 1.500.000 de gastos financieros netos se
  deducen 1.000.000 o 1.500.000 según la lectura.
  Fuente: LIS art. 16.1, párrafos primero y cuarto, y art. 16.2 («la diferencia entre el citado límite
  y los gastos financieros netos»), texto consolidado BOE-A-2014-12328.
* El [LIS 12.3.e] exige «elementos del inmovilizado material nuevos». Se interpreta que «nuevos»
  significa sin uso previo, y no meramente adquiridos por la entidad (bifurcación
  `Criterios.elementoNuevoExigeSinUsoPrevio`).
  Caso: la compra de un ordenador de segunda mano por 250 euros: con la lectura adoptada no entra en
  la libertad de amortización; con la otra, sí, hasta el tope de 25.000 euros del período.
  Fuente: LIS art. 12.3.e), texto consolidado BOE-A-2014-12328.

No formalizado:

- [LIS 11.11] no formalizado: el apartado está derogado por el art. 3.2.1 del Real Decreto-ley
  3/2016, con efectos para los períodos impositivos iniciados a partir del 1 de enero de 2017, y no
  contiene ninguna regla vigente que formalizar.
- [LIS 13.3] no formalizado: el apartado está derogado por la disposición final 5.2 de la Ley 22/2015
  y no contiene ninguna regla vigente que formalizar.
- [LIS 15.j] no formalizado: la letra está derogada por la disposición derogatoria única.1 de la Ley
  5/2022, de modo que su contenido no excluye ningún gasto; el modelo lo refleja dejando el importe
  como deducible si cumple las reglas generales.
- [LIS 12.1.a] no formalizado en parte: el párrafo final habilita al reglamento para modificar los
  coeficientes y períodos de la tabla o establecer otros adicionales; se formaliza la tabla vigente y
  la habilitación no se modela por ser un mandato de desarrollo.
- [LIS 12.1.d] no formalizado en parte: el párrafo final manda aprobar reglamentariamente el
  procedimiento de resolución del plan; se formaliza que el plan ha de estar formulado y aceptado.
- [LIS 13.1] no formalizado en parte: el último párrafo remite al reglamento las normas sobre las
  circunstancias determinantes de la deducibilidad en las entidades financieras y sobre el importe de
  las pérdidas; se formalizan las circunstancias y exclusiones legales.
- [LIS 14.4] no formalizado en parte: el segundo inciso remite al reglamento el procedimiento de
  resolución de los planes de actuaciones medioambientales; se formaliza la exigencia del plan
  aceptado.
- [LIS 15 bis 6] no formalizado: el apartado se limita a excluir la aplicación del art. 22 a las
  rentas obtenidas por un establecimiento permanente no reconocido fiscalmente, y el art. 22 está
  fuera del rango de este módulo.
- [LIS 15 bis 8] no formalizado: la deducción en la cuota íntegra de la retención practicada en una
  transferencia híbrida es materia de la cuota, no de la base imponible, y se formaliza solo la
  definición de transferencia híbrida.
- [LIS 10.2] no formalizado en parte: las circunstancias y los medios de la estimación indirecta se
  remiten a la Ley 58/2003 (arts. 53 y 158), que no es la norma de este módulo; se formaliza el orden
  de los métodos.

Dudas y fricciones del texto:

* Fricción: el [LIS 14.3.d] declara no deducibles los gastos asociados a provisiones «relativos al
  riesgo de devoluciones de ventas», mientras que el [LIS 14.9], párrafo segundo, extiende la regla de
  cálculo del saldo máximo a «las dotaciones para la cobertura de gastos accesorios por devoluciones
  de ventas». Se sigue el 14.9 para las dotaciones accesorias, que tienen límite propio, y el 14.3.d)
  para el riesgo genérico de devolución.
  Caso: una dotación de 6.000 euros para gastos accesorios de devolución, con saldo máximo de 6.000,
  es deducible por el 14.9; la misma dotación por riesgo genérico de devoluciones no lo es por el
  14.3.d).
  Fuente: LIS arts. 14.3.d) y 14.9, párrafo segundo, texto consolidado BOE-A-2014-12328.
* Fricción: el [LIS 13.2.b] remite la deducción de las pérdidas por deterioro de participaciones a
  «los términos establecidos en el artículo 20», mientras que el [LIS 15.k] declara no deducibles las
  pérdidas por deterioro de las participaciones que cumplen los requisitos del art. 21. El modelo
  recoge las dos reglas y deja la deducción al resultado de la transmisión en el art. 20, fuera de
  este módulo.
  Caso: una participación que cumple el art. 21 no deduce su deterioro por el 15.k); la pérdida se
  deduce, si procede, al transmitir, por el art. 20.
  Fuente: LIS arts. 13.2, 15.k) y 20, texto consolidado BOE-A-2014-12328.
* Laguna: el [LIS 11.4] exige que el período entre el devengo y el vencimiento del último plazo sea
  «superior al año», pero no dice cómo se computa ese año; el modelo lo recibe en meses y exige más
  de doce, que es la lectura que no depende del calendario.
  Caso: una operación con vencimiento a 18 meses es a plazos; otra a 12 meses exactos, no.
  Fuente: LIS art. 11.4, párrafo segundo, texto consolidado BOE-A-2014-12328.
-/

namespace LeyEspanola.IS.BaseImponibleYGastos

open LeyEspanola.IS

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 12.1.b): la exclusión de «mobiliario y enseres» alcanza a todo el epígrafe de la tabla
  (`true`, lectura adoptada: mobiliario, lencería, cristalería, útiles y herramientas, moldes,
  matrices y modelos y otros enseres) o solo a la fila llamada «Mobiliario» (`false`).
  Caso: una cristalería de 10.000 euros con período de 4 años queda excluida del porcentaje constante
  con `true` y admitida con `false`.
  Fuente: LIS art. 12.1.a) (epígrafe «Mobiliario y enseres») y art. 12.1.b), párrafo cuarto, texto
  consolidado BOE-A-2014-12328. -/
  exclusionMobiliarioYEnseresPorEpigrafe : Bool := true
  /-- Art. 16.1: el millón de euros es un suelo del límite (`true` = se suma al 30 por ciento del
  beneficio operativo, `false` = lectura adoptada, el límite es el mayor del 30 por ciento y el
  millón).
  Caso: con 2.000.000 de euros de beneficio operativo el 30 por ciento son 600.000: como suelo el
  límite es 1.000.000 y como suma 1.600.000, y con 1.500.000 de gastos financieros netos se deducen
  1.000.000 en el primer caso y 1.500.000 en el segundo.
  Fuente: LIS art. 16.1, párrafos primero y cuarto, texto consolidado BOE-A-2014-12328. -/
  umbralDelMillonSeSumaAlLimite : Bool := false
  /-- Art. 12.3.e): «elementos del inmovilizado material nuevos» exige que el elemento no haya tenido
  uso previo (`true`, lectura adoptada) o basta con que lo adquiera la entidad (`false`).
  Caso: un ordenador de segunda mano por 250 euros no entra en la libertad de amortización con `true`
  y sí con `false`.
  Fuente: LIS art. 12.3.e), texto consolidado BOE-A-2014-12328. -/
  elementoNuevoExigeSinUsoPrevio : Bool := true
  /-- Art. 13.1.a): el plazo de seis meses desde el vencimiento de la obligación se entiende transcurrido
  el mismo día del aniversario (`true`, lectura adoptada: el cómputo de fecha a fecha del art. 5.1 CC
  hace vencer el plazo ese día) o solo una vez pasado ese día (`false`, que exige más de seis meses).
  Caso: un crédito vencido exactamente hace seis meses deduce su deterioro con `true` y no lo deduce con
  `false`.
  Fuente: [LIS 13.1.a)] y art. 5.1 CC (los plazos señalados en meses se computan de fecha a fecha),
  texto consolidado BOE-A-2014-12328. -/
  seisMesesSeCumplenElDiaDelAniversario : Bool := true

/-! ## Auxiliares aritméticos -/

/-- El máximo de dos importes es el primero cuando el segundo no lo supera. -/
theorem maxCentimos_eq_izquierda {a b : Centimos} (h : b ≤ a) : maxCentimos a b = a := by
  unfold maxCentimos
  by_cases hle : a ≤ b
  · rw [ite_eq_left hle]
    exact Nat.le_antisymm h hle
  · rw [ite_eq_right hle]

/-- El máximo de dos importes es el segundo cuando el primero no lo supera. -/
theorem maxCentimos_eq_derecha {a b : Centimos} (h : a ≤ b) : maxCentimos a b = b := by
  unfold maxCentimos
  exact ite_eq_left h

/-- El mínimo de dos importes es el primero cuando no supera al segundo. -/
theorem minCentimos_eq_izquierda {a b : Centimos} (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  exact ite_eq_left h

/-- El mínimo de dos importes es el segundo cuando no supera al primero. -/
theorem minCentimos_eq_derecha {a b : Centimos} (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  by_cases hle : a ≤ b
  · rw [ite_eq_left hle]
    exact Nat.le_antisymm hle h
  · rw [ite_eq_right hle]

/-- La resta truncada nunca excede el minuendo. -/
theorem restarTruncado_le (a b : Centimos) : restarTruncado a b ≤ a :=
  Nat.sub_le a b

/-- La resta truncada de un importe no positivo es el propio importe. -/
theorem restarTruncado_cero (a : Centimos) : restarTruncado a 0 = a :=
  Nat.sub_zero a

/-- Restar todo el importe deja cero. -/
theorem restarTruncado_self (a : Centimos) : restarTruncado a a = 0 :=
  Nat.sub_self a

/-- La resta truncada de un importe que no supera al sustraendo es cero. -/
theorem restarTruncado_eq_cero {a b : Centimos} (h : a ≤ b) : restarTruncado a b = 0 :=
  Nat.sub_eq_zero_of_le h

/-- La suma de una lista vacía de saldos es cero. -/
theorem sumaSaldos_nil : sumaSaldos [] = 0 := rfl

/-! ## Art. 10 — concepto y determinación de la base imponible -/

/-- [LIS 10.2] Métodos de determinación de la base imponible. -/
inductive MetodoEstimacion where
  /-- Estimación directa, método general. -/
  | directa
  /-- Estimación objetiva, solo cuando la ley determine su aplicación. -/
  | objetiva
  /-- Estimación indirecta, subsidiaria, de conformidad con la Ley 58/2003. -/
  | indirecta
  deriving Repr, DecidableEq

/-- [LIS 10.2] Método aplicable: si procede la estimación indirecta se aplica esta; en su defecto, la
objetiva solo si la ley la prevé y, si no, la directa, que es el método general. -/
def metodoAplicable (objetivaPrevista : Bool) (indirectaProcedente : Bool) : MetodoEstimacion :=
  if indirectaProcedente = true then .indirecta
  else if objetivaPrevista = true then .objetiva else .directa

example : metodoAplicable false false = .directa := by decide
example : metodoAplicable true false = .objetiva := by decide
example : metodoAplicable true true = .indirecta := by decide
example : metodoAplicable false true = .indirecta := by decide

/-- [LIS 10.2] Cuando procede la estimación indirecta —los supuestos de la Ley 58/2003—, se aplica esta
aunque la ley haya previsto la estimación objetiva. -/
theorem indirecta_se_aplica_cuando_procede (objetivaPrevista : Bool) :
    metodoAplicable objetivaPrevista true = .indirecta := by
  simp [metodoAplicable]

/-- [LIS 10.2] Sin estimación objetiva prevista por la ley y sin indirecta, el método es el directo. -/
theorem directa_por_defecto : metodoAplicable false false = .directa := by decide

/-- [LIS 10.3] Determinación de la base imponible por estimación directa: el resultado contable
corregido y, después, minorado por la compensación de bases imponibles negativas ([LIS 10.1]). -/
structure EstimacionDirecta where
  /-- Resultado contable determinado con arreglo al Código de Comercio y demás normas. -/
  resultadoContable : Saldo
  /-- Correcciones al resultado contable, cada una con su signo. -/
  correcciones : List Saldo
  /-- Compensación de bases imponibles negativas de períodos impositivos anteriores ([LIS 10.1]). -/
  compensacionDeBasesNegativas : Centimos
  deriving Repr, DecidableEq

/-- [LIS 10.3] Renta del período: el resultado contable más las correcciones extracontables. -/
def EstimacionDirecta.baseAntesDeCompensar (e : EstimacionDirecta) : Saldo :=
  e.resultadoContable + sumaSaldos e.correcciones

/-- [LIS 10.1] Base imponible: la renta obtenida en el período minorada por la compensación de bases
imponibles negativas de períodos impositivos anteriores. -/
def EstimacionDirecta.baseImponible (e : EstimacionDirecta) : Saldo :=
  e.baseAntesDeCompensar - (e.compensacionDeBasesNegativas : Int)

example : (⟨1000000, [], 0⟩ : EstimacionDirecta).baseImponible = 1000000 := by decide
example : (⟨1000000, [-200000], 300000⟩ : EstimacionDirecta).baseImponible = 500000 := by decide
example : (⟨1000000, [], 0⟩ : EstimacionDirecta).baseAntesDeCompensar = 1000000 := by decide
example : (⟨0, [], 300000⟩ : EstimacionDirecta).baseImponible = -300000 := by decide

/-- [LIS 10.3] Con una sola corrección la renta del período es el resultado contable más esa
corrección. -/
theorem base_con_una_correccion (r c : Saldo) :
    (⟨r, [c], 0⟩ : EstimacionDirecta).baseAntesDeCompensar = r + c := by
  simp [EstimacionDirecta.baseAntesDeCompensar, sumaSaldos]

/-- [LIS 10.1] La compensación de bases negativas nunca aumenta la base imponible. -/
theorem compensacion_no_aumenta_la_base (e : EstimacionDirecta) :
    e.baseImponible ≤ e.baseAntesDeCompensar :=
  Int.sub_le_self _ (Int.natCast_nonneg _)

/-- [LIS 10.1] Sin bases negativas que compensar, la base imponible coincide con la renta del
período. -/
theorem base_imponible_sin_compensacion (e : EstimacionDirecta)
    (h : e.compensacionDeBasesNegativas = 0) : e.baseImponible = e.baseAntesDeCompensar := by
  simp [EstimacionDirecta.baseImponible, h]

/-- [LIS 10.1] Compensar bases negativas reduce la base imponible en su importe exacto. -/
theorem compensacion_reduce_la_base (r : Saldo) (c : Centimos) :
    (⟨r, [], c⟩ : EstimacionDirecta).baseImponible = r - (c : Int) := by
  simp [EstimacionDirecta.baseImponible, EstimacionDirecta.baseAntesDeCompensar, sumaSaldos]

/-- [LIS 10.4] Alcance de la estimación objetiva: puede determinar la base total o parcialmente. -/
inductive AlcanceObjetiva where
  /-- Determina toda la base imponible. -/
  | total
  /-- Determina solo una parte, que se acumula a la determinada por estimación directa. -/
  | parcial
  deriving Repr, DecidableEq

/-- [LIS 10.4] Base imponible por signos, índices o módulos: con alcance total sustituye al resultado
contable corregido y con alcance parcial se acumula a la parte determinada por estimación directa. -/
def baseImponibleObjetiva (modulos : Saldo) (baseDirecta : Saldo) : AlcanceObjetiva → Saldo
  | .total => modulos
  | .parcial => baseDirecta + modulos

example : baseImponibleObjetiva 500000 1000000 .total = 500000 := by decide
example : baseImponibleObjetiva 500000 1000000 .parcial = 1500000 := by decide

/-- [LIS 10.4] Con alcance parcial la base de los módulos se acumula a la de la estimación directa. -/
theorem objetiva_parcial_acumula (m b : Saldo) :
    baseImponibleObjetiva m b .parcial = b + m := rfl

/-- [LIS 10.4] Con alcance total los módulos sustituyen a la base de la estimación directa. -/
theorem objetiva_total_sustituye (m b : Saldo) : baseImponibleObjetiva m b .total = m := rfl

/-! ## Art. 11 — imputación temporal e inscripción contable -/

/-- [LIS 11.1] Ingreso o gasto con su año de devengo y el de su pago o cobro. -/
structure Devengo where
  /-- Período impositivo en que la operación se devenga. -/
  anioDeDevengo : Nat
  /-- Período en que se paga o cobra, que no altera la imputación. -/
  anioDePagoOCobro : Nat
  deriving Repr, DecidableEq

/-- [LIS 11.1] La renta se imputa al período en que se devenga, con independencia de la fecha de su
pago o de su cobro. -/
def Devengo.periodoDeImputacion (d : Devengo) : Nat :=
  d.anioDeDevengo

example : (⟨2025, 2028⟩ : Devengo).periodoDeImputacion = 2025 := by decide
example : (⟨2025, 2025⟩ : Devengo).periodoDeImputacion = 2025 := by decide

/-- [LIS 11.1] Dos rentas devengadas en el mismo período se imputan al mismo período aunque se cobren
en años distintos. -/
theorem el_cobro_no_desplaza_la_imputacion (a b : Devengo)
    (h : a.anioDeDevengo = b.anioDeDevengo) :
    a.periodoDeImputacion = b.periodoDeImputacion := by
  simpa [Devengo.periodoDeImputacion] using h

/-- [LIS 11.2] Criterio de imputación distinto del devengo, utilizado excepcionalmente para conseguir
la imagen fiel (Código de Comercio, arts. 34.4 y 38.i). -/
structure CriterioExcepcional where
  /-- El criterio persigue la imagen fiel del patrimonio, de la situación financiera y de los
  resultados. -/
  buscaLaImagenFiel : Bool
  /-- La Administración tributaria lo ha aprobado en la forma reglamentariamente establecida. -/
  aprobadoPorLaAdministracion : Bool
  deriving Repr, DecidableEq

/-- [LIS 11.2] Solo tiene eficacia fiscal el criterio excepcional que busca la imagen fiel y cuenta
con la aprobación de la Administración tributaria. -/
def CriterioExcepcional.tieneEficaciaFiscal (c : CriterioExcepcional) : Prop :=
  c.buscaLaImagenFiel = true ∧ c.aprobadoPorLaAdministracion = true

instance (c : CriterioExcepcional) : Decidable c.tieneEficaciaFiscal :=
  inferInstanceAs (Decidable (_ ∧ _))

example : CriterioExcepcional.tieneEficaciaFiscal ⟨true, true⟩ := by decide
example : ¬ CriterioExcepcional.tieneEficaciaFiscal ⟨true, false⟩ := by decide
example : ¬ CriterioExcepcional.tieneEficaciaFiscal ⟨false, true⟩ := by decide

/-- [LIS 11.2] Sin aprobación administrativa el criterio excepcional no tiene eficacia fiscal, aunque
persiga la imagen fiel. -/
theorem criterio_excepcional_sin_aprobacion_no_vale (c : CriterioExcepcional)
    (h : c.aprobadoPorLaAdministracion = false) : ¬ c.tieneEficaciaFiscal := by
  simp [CriterioExcepcional.tieneEficaciaFiscal, h]

/-- [LIS 11.3.1.º] Gasto con su importe y su reflejo contable. -/
structure GastoContabilizado where
  /-- Importe del gasto. -/
  importe : Centimos
  /-- Se ha imputado a la cuenta de pérdidas y ganancias. -/
  imputadoEnPerdidasYGanancias : Bool
  /-- Se ha imputado a una cuenta de reservas, cuando una norma legal o reglamentaria lo establece. -/
  imputadoEnCuentaDeReservas : Bool
  /-- El elemento patrimonial puede amortizarse libremente o de forma acelerada. -/
  amortizableLibrementeODeFormaAcelerada : Bool
  deriving Repr, DecidableEq

/-- [LIS 11.3.1.º] Solo se deduce el gasto imputado contablemente a la cuenta de pérdidas y ganancias
o a una cuenta de reservas, salvo los elementos amortizables libremente o de forma acelerada. -/
def GastoContabilizado.deduciblePorImputacion (g : GastoContabilizado) : Prop :=
  g.imputadoEnPerdidasYGanancias = true ∨ g.imputadoEnCuentaDeReservas = true ∨
    g.amortizableLibrementeODeFormaAcelerada = true

instance (g : GastoContabilizado) : Decidable g.deduciblePorImputacion :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [LIS 11.3.1.º] Importe fiscalmente deducible del gasto: cero si no se ha imputado contablemente. -/
def GastoContabilizado.importeDeducible (g : GastoContabilizado) : Centimos :=
  if g.deduciblePorImputacion then g.importe else 0

example : GastoContabilizado.importeDeducible ⟨euros 1000, true, false, false⟩ = euros 1000 := by
  decide
example : GastoContabilizado.importeDeducible ⟨euros 1000, false, true, false⟩ = euros 1000 := by
  decide
example : GastoContabilizado.importeDeducible ⟨euros 1000, false, false, true⟩ = euros 1000 := by
  decide
example : GastoContabilizado.importeDeducible ⟨euros 1000, false, false, false⟩ = 0 := by decide

/-- [LIS 11.3.1.º] El gasto no imputado contablemente y no amortizable libremente no se deduce. -/
theorem gasto_no_contabilizado_no_deducible (g : GastoContabilizado)
    (h1 : g.imputadoEnPerdidasYGanancias = false) (h2 : g.imputadoEnCuentaDeReservas = false)
    (h3 : g.amortizableLibrementeODeFormaAcelerada = false) : g.importeDeducible = 0 := by
  simp [GastoContabilizado.importeDeducible, GastoContabilizado.deduciblePorImputacion, h1, h2, h3]

/-- [LIS 11.3.1.º] Períodos de imputación posibles. -/
inductive PeriodoDeImputacion where
  /-- El período del devengo. -/
  | devengo
  /-- El período en que se realizó la imputación contable. -/
  | imputacionContable
  deriving Repr, DecidableEq

/-- [LIS 11.3.1.º] párrafo segundo: gastos imputados contablemente en un período posterior al del
devengo o ingresos imputados en uno anterior. -/
structure DesfaseContable where
  /-- La imputación contable se desplaza en el sentido del párrafo segundo. -/
  imputacionContableDesplazada : Bool
  /-- De aplicar la regla del párrafo segundo resultaría una tributación inferior a la del devengo. -/
  resultaTributacionInferior : Bool
  deriving Repr, DecidableEq

/-- [LIS 11.3.1.º] La renta se imputa al período de la imputación contable si el desfase está en el
sentido del párrafo segundo y de ello no deriva una tributación inferior. -/
def DesfaseContable.seImputaAlPeriodoContable (d : DesfaseContable) : Prop :=
  d.imputacionContableDesplazada = true ∧ d.resultaTributacionInferior = false

instance (d : DesfaseContable) : Decidable d.seImputaAlPeriodoContable :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIS 11.3.1.º] Período al que se imputa la renta con desfase contable. -/
def DesfaseContable.periodoDeImputacion (d : DesfaseContable) : PeriodoDeImputacion :=
  if d.seImputaAlPeriodoContable then .imputacionContable else .devengo

example : (⟨true, false⟩ : DesfaseContable).periodoDeImputacion = .imputacionContable := by decide
example : (⟨true, true⟩ : DesfaseContable).periodoDeImputacion = .devengo := by decide
example : (⟨false, false⟩ : DesfaseContable).periodoDeImputacion = .devengo := by decide

/-- [LIS 11.3.1.º] Si de la regla del párrafo segundo deriva una tributación inferior, rige la
imputación del devengo. -/
theorem tributacion_inferior_mantiene_el_devengo (d : DesfaseContable)
    (h : d.resultaTributacionInferior = true) : d.periodoDeImputacion = .devengo := by
  simp [DesfaseContable.periodoDeImputacion, DesfaseContable.seImputaAlPeriodoContable, h]

/-- [LIS 11.3.1.º] Sin desfase contable la renta se imputa al devengo. -/
theorem sin_desfase_rige_el_devengo (d : DesfaseContable)
    (h : d.imputacionContableDesplazada = false) : d.periodoDeImputacion = .devengo := by
  simp [DesfaseContable.periodoDeImputacion, DesfaseContable.seImputaAlPeriodoContable, h]

/-- [LIS 11.3.2.º] Cargo o abono a reservas registrado por un cambio de criterio contable. -/
structure CambioDeCriterioContable where
  /-- Importe del cargo o abono, con su signo. -/
  importe : Saldo
  /-- Se refiere a ingresos o gastos devengados y contabilizados con los criterios anteriores y ya
  integrados en la base imponible de aquellos períodos. -/
  yaIntegradoEnPeriodosAnteriores : Bool
  /-- [LIS 11.3.2.º] párrafo segundo: el ingreso o el gasto se contabiliza de nuevo con ocasión de su
  devengo, de acuerdo con el cambio de criterio contable. -/
  contabilizadoDeNuevoAlDevengo : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 11.3.2.º] El cargo o abono se integra en la base imponible del período en que se realiza,
salvo que esté relacionado con rentas ya integradas de períodos anteriores o que el ingreso o gasto se
haya contabilizado de nuevo al devengo por el cambio de criterio. -/
def CambioDeCriterioContable.importeIntegrado (c : CambioDeCriterioContable) : Saldo :=
  if c.yaIntegradoEnPeriodosAnteriores = true then 0
  else if c.contabilizadoDeNuevoAlDevengo = true then 0 else c.importe

example : CambioDeCriterioContable.importeIntegrado ⟨-50000, false, false⟩ = -50000 := by decide
example : CambioDeCriterioContable.importeIntegrado ⟨-50000, true, false⟩ = 0 := by decide

/-- [LIS 11.3.2.º] párrafo segundo: el gasto o ingreso contabilizado de nuevo al devengo por el cambio
de criterio no se integra en la base imponible. -/
example : CambioDeCriterioContable.importeIntegrado ⟨-50000, false, true⟩ = 0 := by decide
example : CambioDeCriterioContable.importeIntegrado ⟨50000, false, true⟩ = 0 := by decide

/-- [LIS 11.3.2.º] El cargo o abono de un cambio de criterio se integra en el período en que se
realiza. -/
theorem el_cambio_de_criterio_se_integra (c : CambioDeCriterioContable)
    (h : c.yaIntegradoEnPeriodosAnteriores = false) (hn : c.contabilizadoDeNuevoAlDevengo = false) :
    c.importeIntegrado = c.importe := by
  simp [CambioDeCriterioContable.importeIntegrado, h, hn]

/-- [LIS 11.3.2.º] párrafo segundo: lo contabilizado de nuevo con ocasión del devengo no se integra,
aunque no se refiera a rentas ya integradas de períodos anteriores. -/
theorem lo_contabilizado_de_nuevo_al_devengo_no_se_integra (c : CambioDeCriterioContable)
    (h : c.contabilizadoDeNuevoAlDevengo = true) : c.importeIntegrado = 0 := by
  simp [CambioDeCriterioContable.importeIntegrado, h]

/-- [LIS 11.4] Operación a plazos o con precio aplazado. -/
structure OperacionAPlazos where
  /-- Meses transcurridos entre el devengo y el vencimiento del último o único plazo. -/
  mesesHastaElUltimoPlazo : Nat
  /-- La entidad decide aplicar el criterio del devengo. -/
  aplicaElCriterioDelDevengo : Bool
  /-- Renta total de la operación. -/
  rentaTotal : Centimos
  /-- Importe exigible (cobrado) en el período impositivo. -/
  cobroExigibleEnElPeriodo : Centimos
  /-- Contraprestación total de la operación. -/
  contraprestacionTotal : Centimos
  deriving Repr, DecidableEq

/-- [LIS 11.4] Es operación a plazos si entre el devengo y el vencimiento del último o único plazo
transcurre más de un año. -/
def OperacionAPlazos.esAPlazos (o : OperacionAPlazos) : Prop :=
  12 < o.mesesHastaElUltimoPlazo

instance (o : OperacionAPlazos) : Decidable o.esAPlazos :=
  Nat.decLt 12 o.mesesHastaElUltimoPlazo

/-- [LIS 11.4] Las rentas se entienden obtenidas a medida que son exigibles los cobros, salvo que la
entidad decida aplicar el criterio del devengo. -/
def OperacionAPlazos.seImputaProporcionalmente (o : OperacionAPlazos) : Prop :=
  o.esAPlazos ∧ o.aplicaElCriterioDelDevengo = false

instance (o : OperacionAPlazos) : Decidable o.seImputaProporcionalmente :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIS 11.4] Renta imputada al período: la parte proporcional de los cobros exigibles o la renta
total si la entidad aplica el devengo. -/
def OperacionAPlazos.rentaImputada (o : OperacionAPlazos) : Centimos :=
  if o.seImputaProporcionalmente then
    o.rentaTotal * o.cobroExigibleEnElPeriodo / o.contraprestacionTotal
  else o.rentaTotal

example : (⟨24, false, 1000000, 600000, 1000000⟩ : OperacionAPlazos).esAPlazos := by decide
example : ¬ (⟨12, false, 1000000, 600000, 1000000⟩ : OperacionAPlazos).esAPlazos := by decide
example : (⟨24, false, 1000000, 600000, 1000000⟩ : OperacionAPlazos).rentaImputada
    = 600000 := by decide
example : (⟨24, true, 1000000, 600000, 1000000⟩ : OperacionAPlazos).rentaImputada
    = 1000000 := by decide
example : (⟨12, false, 1000000, 600000, 1000000⟩ : OperacionAPlazos).rentaImputada
    = 1000000 := by decide

/-- [LIS 11.4] Un vencimiento a doce meses no llega a ser operación a plazos. -/
theorem no_es_a_plazos_si_no_supera_el_anio (o : OperacionAPlazos)
    (h : o.mesesHastaElUltimoPlazo ≤ 12) : ¬ o.esAPlazos :=
  Nat.not_lt.mpr h

/-- [LIS 11.4] Si la entidad aplica el devengo, la renta íntegra se imputa al período. -/
theorem devengo_imputa_la_renta_integra (o : OperacionAPlazos)
    (h : o.aplicaElCriterioDelDevengo = true) : o.rentaImputada = o.rentaTotal := by
  simp [OperacionAPlazos.rentaImputada, OperacionAPlazos.seImputaProporcionalmente, h]

/-- [LIS 11.4] párrafo tercero: con endoso, descuento o cobro anticipado se entiende obtenida la renta
pendiente de imputación. -/
def rentaPendientePorCobroAnticipado (rentaTotal rentaYaImputada : Centimos)
    (endosadoDescontadoOCobradoAnticipadamente : Bool) : Centimos :=
  if endosadoDescontadoOCobradoAnticipadamente = true then
    restarTruncado rentaTotal rentaYaImputada
  else 0

example : rentaPendientePorCobroAnticipado (euros 1000) (euros 600) true = euros 400 := by decide
example : rentaPendientePorCobroAnticipado (euros 1000) (euros 600) false = 0 := by decide

/-- [LIS 11.4] El endoso, descuento o cobro anticipado no puede adelantar más renta que la pendiente
de imputación. -/
theorem el_cobro_anticipado_no_adelanta_mas_que_la_renta (r i : Centimos) (b : Bool) :
    rentaPendientePorCobroAnticipado r i b ≤ r := by
  unfold rentaPendientePorCobroAnticipado
  split
  · exact restarTruncado_le r i
  · exact Nat.zero_le r

/-- [LIS 11.4] párrafo cuarto: el deterioro de los créditos no es deducible en la parte del importe
que no se ha integrado en la base imponible por el criterio de este apartado. -/
def deterioroDeducibleEnOperacionAPlazos (deterioro importeNoIntegrado : Centimos) : Centimos :=
  restarTruncado deterioro importeNoIntegrado

example : deterioroDeducibleEnOperacionAPlazos (euros 100) (euros 40) = euros 60 := by decide
example : deterioroDeducibleEnOperacionAPlazos (euros 100) (euros 400) = 0 := by decide

/-- [LIS 11.4] El deterioro deducible no puede exceder del propio deterioro ni adelantarse a la
integración de la renta. -/
theorem el_deterioro_no_se_adelanta_a_la_integracion (deterioro noIntegrado : Centimos) :
    deterioroDeducibleEnOperacionAPlazos deterioro noIntegrado ≤ deterioro :=
  restarTruncado_le deterioro noIntegrado

/-- [LIS 11.5] No se integra en la base imponible la reversión de un gasto que no fue fiscalmente
deducible. -/
def reversionDeGastoNoDeducible (importe : Centimos) (elGastoFueDeducible : Bool) : Centimos :=
  if elGastoFueDeducible = true then importe else 0

example : reversionDeGastoNoDeducible (euros 500) true = euros 500 := by decide
example : reversionDeGastoNoDeducible (euros 500) false = 0 := by decide

/-- [LIS 11.5] Un gasto no deducible no genera renta al revertir. -/
theorem la_reversion_de_un_gasto_no_deducible_no_se_integra (importe : Centimos) :
    reversionDeGastoNoDeducible importe false = 0 := rfl

/-- [LIS 11.6] Reversión de un deterioro o corrección de valor. -/
structure ReversionDeDeterioro where
  /-- Importe de la reversión. -/
  importe : Centimos
  /-- El deterioro o corrección revertido fue fiscalmente deducible. -/
  elDeterioroFueDeducible : Bool
  /-- La corrección la practicó otra entidad vinculada con la que revierte. -/
  laCorreccionLaPracticoUnaEntidadVinculada : Bool
  deriving Repr, DecidableEq

/-- [LIS 11.6] La reversión de un deterioro deducible se integra en la base imponible. -/
def ReversionDeDeterioro.seIntegra (r : ReversionDeDeterioro) : Prop :=
  r.elDeterioroFueDeducible = true

instance (r : ReversionDeDeterioro) : Decidable r.seIntegra :=
  inferInstanceAs (Decidable (_ = _))

/-- [LIS 11.6] Importe que se integra: el de la reversión, si el deterioro fue deducible. -/
def ReversionDeDeterioro.importeIntegrado (r : ReversionDeDeterioro) : Centimos :=
  if r.seIntegra then r.importe else 0

example : ReversionDeDeterioro.importeIntegrado ⟨euros 300, true, false⟩ = euros 300 := by decide
example : ReversionDeDeterioro.importeIntegrado ⟨euros 300, false, false⟩ = 0 := by decide

/-- [LIS 11.6] La regla es la misma cuando la corrección la practicó una entidad vinculada: la
reversión se imputa en el período en que se produce, sin mirar quién dotó. -/
theorem la_reversion_no_distingue_la_vinculada (r : ReversionDeDeterioro) :
    r.importeIntegrado =
      ({ r with laCorreccionLaPracticoUnaEntidadVinculada := true }).importeIntegrado := rfl

/-- [LIS 11.7] Eliminación de una provisión por no haberse aplicado a su finalidad y sin abono a una
cuenta de ingresos: se integra en la medida en que la dotación fue deducible. -/
def provisionEliminadaSeIntegra (importe : Centimos) (laDotacionFueDeducible : Bool) : Centimos :=
  if laDotacionFueDeducible = true then importe else 0

example : provisionEliminadaSeIntegra (euros 800) true = euros 800 := by decide
example : provisionEliminadaSeIntegra (euros 800) false = 0 := by decide

/-- [LIS 11.7] La provisión eliminada no se integra si su dotación no fue deducible. -/
theorem la_provision_no_deducible_no_se_integra (importe : Centimos) :
    provisionEliminadaSeIntegra importe false = 0 := rfl

/-- [LIS 11.8] Renta del seguro de vida con riesgo de inversión: diferencia entre el valor liquidativo
de los activos afectos a la póliza al final y al comienzo del período impositivo. -/
def rentaDeSeguroDeVidaConRiesgoDeInversion (valorFinal valorInicial : Centimos) : Saldo :=
  (valorFinal : Int) - (valorInicial : Int)

example : rentaDeSeguroDeVidaConRiesgoDeInversion (euros 1200) (euros 1000) = 20000 := by decide
example : rentaDeSeguroDeVidaConRiesgoDeInversion (euros 900) (euros 1000) = -10000 := by decide

/-- [LIS 11.8] La renta imputada minora el rendimiento derivado de la percepción de cantidades del
contrato. -/
def rendimientoTrasLaImputacionDelSeguro (cantidadesPercibidas rentaImputada : Saldo) : Saldo :=
  cantidadesPercibidas - rentaImputada

/-- [LIS 11.8] párrafo segundo: no se aplica a los seguros que instrumentan compromisos por pensiones
en los términos de la disposición adicional primera del texto refundido de la Ley de Regulación de los
Planes y Fondos de Pensiones. -/
def aplicaSeguroDeVidaConRiesgoDeInversion (instrumentaCompromisosPorPensiones : Bool) : Prop :=
  instrumentaCompromisosPorPensiones = false

instance (b : Bool) : Decidable (aplicaSeguroDeVidaConRiesgoDeInversion b) :=
  inferInstanceAs (Decidable (_ = _))

example : aplicaSeguroDeVidaConRiesgoDeInversion false := by decide
example : ¬ aplicaSeguroDeVidaConRiesgoDeInversion true := by decide

/-- [LIS 11.9] Transmisión de un elemento del inmovilizado material, de inversiones inmobiliarias, de
inmovilizado intangible o de valores representativos de deuda a una entidad del mismo grupo de sociedades
según los criterios del art. 42 del Código de Comercio. -/
structure TransmisionIntragrupo where
  /-- Importe de la renta negativa generada en la transmisión. -/
  rentaNegativa : Centimos
  /-- El adquirente ha dado de baja el elemento en su balance. -/
  dadoDeBajaEnElBalanceDelAdquirente : Bool
  /-- El elemento se ha transmitido a terceros ajenos al grupo. -/
  transmitidoATercerosAjenosAlGrupo : Bool
  /-- La entidad transmitente o la adquirente han dejado de formar parte del grupo. -/
  transmitenteOAdquirenteSaleDelGrupo : Bool
  /-- El elemento es amortizable. -/
  esAmortizable : Bool
  /-- Períodos de vida útil que restan al elemento transmitido. -/
  periodosDeVidaUtilRestantes : Nat
  deriving Repr, DecidableEq

/-- [LIS 11.9] La renta negativa se imputa cuando concurre alguno de los tres hechos que el precepto
enumera. -/
def TransmisionIntragrupo.seImputa (t : TransmisionIntragrupo) : Prop :=
  t.dadoDeBajaEnElBalanceDelAdquirente = true ∨ t.transmitidoATercerosAjenosAlGrupo = true ∨
    t.transmitenteOAdquirenteSaleDelGrupo = true

instance (t : TransmisionIntragrupo) : Decidable t.seImputa :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [LIS 11.9] Importe imputado al período: la renta negativa íntegra si concurre un hecho del
apartado; si el elemento es amortizable, la parte que corresponda a los períodos de vida útil que
restan; y cero en otro caso. -/
def TransmisionIntragrupo.rentaImputada (t : TransmisionIntragrupo) : Centimos :=
  if t.seImputa then t.rentaNegativa
  else if t.esAmortizable = true then t.rentaNegativa / t.periodosDeVidaUtilRestantes
  else 0

example : TransmisionIntragrupo.rentaImputada ⟨euros 10000, false, true, false, false, 0⟩
    = euros 10000 := by decide
example : TransmisionIntragrupo.rentaImputada ⟨euros 10000, false, false, false, true, 4⟩
    = euros 2500 := by decide
example : TransmisionIntragrupo.rentaImputada ⟨euros 10000, false, false, false, false, 4⟩
    = 0 := by decide

/-- [LIS 11.9] Mientras no concurra ninguno de los tres hechos, un elemento no amortizable no imputa
renta negativa alguna. -/
theorem renta_intragrupo_no_imputada_sin_hecho (t : TransmisionIntragrupo)
    (h1 : t.dadoDeBajaEnElBalanceDelAdquirente = false)
    (h2 : t.transmitidoATercerosAjenosAlGrupo = false)
    (h3 : t.transmitenteOAdquirenteSaleDelGrupo = false) (h4 : t.esAmortizable = false) :
    t.rentaImputada = 0 := by
  simp [TransmisionIntragrupo.rentaImputada, TransmisionIntragrupo.seImputa, h1, h2, h3, h4]

/-- [LIS 11.9] Mientras el grupo no se rompe, el elemento amortizable imputa la renta negativa a los
períodos de vida útil que restan. -/
theorem renta_intragrupo_amortizable (t : TransmisionIntragrupo)
    (h1 : t.dadoDeBajaEnElBalanceDelAdquirente = false)
    (h2 : t.transmitidoATercerosAjenosAlGrupo = false)
    (h3 : t.transmitenteOAdquirenteSaleDelGrupo = false) (h4 : t.esAmortizable = true) :
    t.rentaImputada = t.rentaNegativa / t.periodosDeVidaUtilRestantes := by
  simp [TransmisionIntragrupo.rentaImputada, TransmisionIntragrupo.seImputa, h1, h2, h3, h4]

/-- [LIS 11.10] Transmisión intragrupo de valores representativos de la participación en el capital o
en los fondos propios de entidades. -/
structure TransmisionDeParticipacionesIntragrupo where
  /-- Importe de la renta negativa generada en la transmisión. -/
  rentaNegativa : Centimos
  /-- Los valores se han transmitido a terceros ajenos al grupo. -/
  transmitidoATercerosAjenosAlGrupo : Bool
  /-- La entidad transmitente o la adquirente han dejado de formar parte del grupo. -/
  transmitenteOAdquirenteSaleDelGrupo : Bool
  /-- Durante el año anterior al día de la transmisión no se cumplió el requisito del art. 21.1.a). -/
  noCumpleElArt21_1_a : Bool
  /-- La entidad participada no es residente en territorio español. -/
  participadaNoResidente : Bool
  /-- En el período impositivo de la transmisión se cumple el requisito del art. 21.1.b). -/
  cumpleElArt21_1_b : Bool
  /-- Rentas positivas obtenidas en la transmisión a terceros ajenos al grupo. -/
  rentasPositivasEnLaTransmisionATerceros : Centimos
  /-- Extinción de la participada que no es reestructuración ni continuación de la actividad bajo otra
  forma jurídica. -/
  extincionSinContinuidad : Bool
  deriving Repr, DecidableEq

/-- [LIS 11.10] Circunstancias de las letras a) y b) del apartado: la participación no cumple el
art. 21.1.a) durante el año anterior y, si la participada no es residente, cumple el art. 21.1.b) en el
período de la transmisión. -/
def TransmisionDeParticipacionesIntragrupo.cumpleLasCircunstancias
    (t : TransmisionDeParticipacionesIntragrupo) : Prop :=
  t.noCumpleElArt21_1_a = true ∧ (t.participadaNoResidente = false ∨ t.cumpleElArt21_1_b = true)

instance (t : TransmisionDeParticipacionesIntragrupo) : Decidable t.cumpleLasCircunstancias :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIS 11.10] La renta negativa se imputa cuando los valores salen a terceros ajenos al grupo o
cuando alguna de las entidades deja de formar parte de él, siempre que se den las circunstancias y no
sea una extinción sin continuidad. -/
def TransmisionDeParticipacionesIntragrupo.seImputa (t : TransmisionDeParticipacionesIntragrupo) : Prop :=
  t.extincionSinContinuidad = false ∧ t.cumpleLasCircunstancias ∧
    (t.transmitidoATercerosAjenosAlGrupo = true ∨ t.transmitenteOAdquirenteSaleDelGrupo = true)

instance (t : TransmisionDeParticipacionesIntragrupo) : Decidable t.seImputa :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LIS 11.10] Renta negativa imputada al período, minorada en el importe de las rentas positivas
obtenidas en esa transmisión a terceros. -/
def TransmisionDeParticipacionesIntragrupo.rentaImputada
    (t : TransmisionDeParticipacionesIntragrupo) : Centimos :=
  if t.seImputa then restarTruncado t.rentaNegativa t.rentasPositivasEnLaTransmisionATerceros
  else 0

example : TransmisionDeParticipacionesIntragrupo.rentaImputada
    ⟨euros 50000, true, false, true, false, false, euros 10000, false⟩ = euros 40000 := by decide
example : TransmisionDeParticipacionesIntragrupo.rentaImputada
    ⟨euros 50000, false, false, true, false, false, euros 10000, false⟩ = 0 := by decide
example : TransmisionDeParticipacionesIntragrupo.rentaImputada
    ⟨euros 50000, true, false, false, false, false, euros 10000, false⟩ = 0 := by decide
example : TransmisionDeParticipacionesIntragrupo.rentaImputada
    ⟨euros 50000, true, false, true, true, false, euros 10000, false⟩ = 0 := by decide
example : TransmisionDeParticipacionesIntragrupo.rentaImputada
    ⟨euros 50000, true, false, true, true, true, euros 10000, false⟩ = euros 40000 := by decide

/-- [LIS 11.10] a) Si durante el año anterior se cumplió el requisito del art. 21.1.a), la renta
negativa no se traslada y se imputa en el período de la transmisión. -/
theorem participacion_que_cumple_el_art21_no_traslada_la_renta
    (t : TransmisionDeParticipacionesIntragrupo) (h : t.noCumpleElArt21_1_a = false) : ¬ t.seImputa := by
  simp [TransmisionDeParticipacionesIntragrupo.seImputa,
    TransmisionDeParticipacionesIntragrupo.cumpleLasCircunstancias, h]

/-- [LIS 11.10] b) Participación en entidad no residente: hace falta el requisito del art. 21.1.b) en
el período de la transmisión. -/
theorem no_residente_sin_el_art21_1_b_no_traslada_la_renta
    (t : TransmisionDeParticipacionesIntragrupo) (h1 : t.participadaNoResidente = true)
    (h2 : t.cumpleElArt21_1_b = false) : ¬ t.seImputa := by
  simp [TransmisionDeParticipacionesIntragrupo.seImputa,
    TransmisionDeParticipacionesIntragrupo.cumpleLasCircunstancias, h1, h2]

/-- [LIS 11.10] Si se imputa, la renta negativa se minora en las rentas positivas obtenidas en la
transmisión a terceros. -/
theorem la_renta_negativa_se_minora_en_las_positivas
    (t : TransmisionDeParticipacionesIntragrupo) (h : t.seImputa) :
    t.rentaImputada = restarTruncado t.rentaNegativa t.rentasPositivasEnLaTransmisionATerceros := by
  simp [TransmisionDeParticipacionesIntragrupo.rentaImputada, h]

/-- [LIS 11.10] La extinción de la participada no reestructurada no traslada la renta negativa. -/
theorem la_extincion_sin_continuidad_no_traslada_la_renta
    (t : TransmisionDeParticipacionesIntragrupo) (h : t.extincionSinContinuidad = true) :
    ¬ t.seImputa := by
  simp [TransmisionDeParticipacionesIntragrupo.seImputa, h]

/-- [LIS 11.12] Límite del 70 por ciento de la base imponible positiva previa a la integración, a la
reserva de capitalización (art. 25) y a la compensación de bases imponibles negativas. -/
def limiteDeIntegracionDeActivosPorImpuestoDiferido (baseImponiblePositivaPrevia : Centimos) : Centimos :=
  aplicarPorcentaje baseImponiblePositivaPrevia 70

/-- [LIS 11.12] Importe de las dotaciones por deterioro de créditos y por aportaciones a sistemas de
previsión social que hayan generado activos por impuesto diferido y se integra en el período. -/
def integracionDeActivosPorImpuestoDiferido (dotaciones baseImponiblePositivaPrevia : Centimos) : Centimos :=
  minCentimos dotaciones (limiteDeIntegracionDeActivosPorImpuestoDiferido baseImponiblePositivaPrevia)

/-- [LIS 11.12] Cantidades no integradas, que pasan a los períodos siguientes con el mismo límite. -/
def dotacionesPendientesDeIntegracion (dotaciones baseImponiblePositivaPrevia : Centimos) : Centimos :=
  restarTruncado dotaciones (integracionDeActivosPorImpuestoDiferido dotaciones baseImponiblePositivaPrevia)

example : integracionDeActivosPorImpuestoDiferido (euros 100000) (euros 100000) = euros 70000 := by
  decide
example : integracionDeActivosPorImpuestoDiferido (euros 50000) (euros 100000) = euros 50000 := by
  decide
example : dotacionesPendientesDeIntegracion (euros 100000) (euros 100000) = euros 30000 := by decide

/-- [LIS 11.12] La integración nunca excede del 70 por ciento de la base imponible positiva previa. -/
theorem la_integracion_no_supera_el_setenta_por_ciento (d b : Centimos) :
    integracionDeActivosPorImpuestoDiferido d b ≤
      limiteDeIntegracionDeActivosPorImpuestoDiferido b :=
  minCentimos_le_der d _

/-- [LIS 11.12] La integración nunca excede de las dotaciones del período. -/
theorem la_integracion_no_supera_las_dotaciones (d b : Centimos) :
    integracionDeActivosPorImpuestoDiferido d b ≤ d :=
  minCentimos_le_izq d _

/-- [LIS 11.12] Si las dotaciones caben en el límite, se integran todas y nada queda pendiente. -/
theorem integracion_completa_si_cabe (d b : Centimos) (h : d ≤ aplicarPorcentaje b 70) :
    dotacionesPendientesDeIntegracion d b = 0 := by
  unfold dotacionesPendientesDeIntegracion integracionDeActivosPorImpuestoDiferido
    limiteDeIntegracionDeActivosPorImpuestoDiferido
  rw [minCentimos_eq_izquierda h, restarTruncado_self]

/-- [LIS 11.12] Orden de integración cuando el derecho del art. 130 solo alcanza a una parte de las
dotaciones: primero las de los activos a los que no se aplica el derecho. -/
def dotacionesPorOrdenDeIntegracion (sinDerechoAlArt130 conDerechoAlArt130 : Centimos) : List Centimos :=
  [sinDerechoAlArt130, conDerechoAlArt130]

/-- [LIS 11.12] La primera dotación que se integra es la de los activos sin derecho al art. 130. -/
theorem primero_las_dotaciones_sin_derecho (a b : Centimos) :
    (dotacionesPorOrdenDeIntegracion a b).head? = some a := rfl

/-- [LIS 11.13] Ingreso por quitas y esperas consecuencia de la aplicación de la legislación
concursal. -/
structure QuitaYEspera where
  /-- Ingreso registrado por la quita o la espera. -/
  ingreso : Centimos
  /-- Gastos financieros de la misma deuda pendientes de registrar. -/
  gastosFinancierosPendientes : Centimos
  /-- Gastos financieros de la misma deuda registrados en el período impositivo. -/
  gastosFinancierosRegistradosEnElPeriodo : Centimos
  deriving Repr, DecidableEq

/-- [LIS 11.13] Importe del ingreso que se imputa al período: hasta el límite de los gastos financieros
registrados mientras queden pendientes y, si el ingreso excede de los pendientes, en proporción a los
registrados sobre los pendientes. -/
def QuitaYEspera.importeImputado (q : QuitaYEspera) : Centimos :=
  if q.ingreso ≤ q.gastosFinancierosPendientes then
    minCentimos q.ingreso q.gastosFinancierosRegistradosEnElPeriodo
  else if q.gastosFinancierosPendientes = 0 then 0
  else q.ingreso * q.gastosFinancierosRegistradosEnElPeriodo / q.gastosFinancierosPendientes

example : QuitaYEspera.importeImputado ⟨euros 10000, euros 40000, euros 4000⟩ = euros 4000 := by decide
example : QuitaYEspera.importeImputado ⟨euros 100000, euros 40000, euros 4000⟩ = euros 10000 := by
  decide
example : QuitaYEspera.importeImputado ⟨euros 100000, 0, euros 4000⟩ = 0 := by decide

/-- [LIS 11.13] Mientras el ingreso no exceda de los gastos pendientes, la imputación no supera los
gastos financieros registrados en el período. -/
theorem la_quita_se_imputa_con_los_gastos_registrados (q : QuitaYEspera)
    (h : q.ingreso ≤ q.gastosFinancierosPendientes) :
    q.importeImputado ≤ q.gastosFinancierosRegistradosEnElPeriodo := by
  unfold QuitaYEspera.importeImputado
  rw [ite_eq_left h]
  exact minCentimos_le_der _ _

/-- [LIS 11.13] La imputación nunca excede del ingreso por la quita o la espera. -/
theorem la_quita_no_imputa_mas_que_el_ingreso (q : QuitaYEspera)
    (h : q.gastosFinancierosRegistradosEnElPeriodo ≤ q.gastosFinancierosPendientes) :
    q.importeImputado ≤ q.ingreso := by
  unfold QuitaYEspera.importeImputado
  by_cases hc : q.ingreso ≤ q.gastosFinancierosPendientes
  · rw [ite_eq_left hc]
    exact minCentimos_le_izq _ _
  · rw [ite_eq_right hc]
    by_cases hz : q.gastosFinancierosPendientes = 0
    · rw [ite_eq_left hz]
      exact Nat.zero_le _
    · rw [ite_eq_right hz]
      exact Nat.div_le_of_le_mul (by
        rw [Nat.mul_comm q.gastosFinancierosPendientes q.ingreso]
        exact Nat.mul_le_mul_left q.ingreso h)

/-! ## Art. 12 — correcciones de valor: amortizaciones -/

/-- [LIS 12.1.a)] Elementos de la tabla de coeficientes de amortización lineal. -/
inductive Elemento where
  /-- Obra civil general. -/
  | obraCivilGeneral
  /-- Pavimentos. -/
  | pavimentos
  /-- Infraestructuras y obras mineras. -/
  | infraestructurasYObrasMineras
  /-- Centrales hidráulicas. -/
  | centralesHidraulicas
  /-- Centrales nucleares. -/
  | centralesNucleares
  /-- Centrales de carbón. -/
  | centralesDeCarbon
  /-- Centrales renovables. -/
  | centralesRenovables
  /-- Otras centrales. -/
  | otrasCentrales
  /-- Edificios industriales. -/
  | edificiosIndustriales
  /-- Terrenos dedicados exclusivamente a escombreras. -/
  | terrenosDeEscombreras
  /-- Almacenes y depósitos (gaseosos, líquidos y sólidos). -/
  | almacenesYDepositos
  /-- Edificios comerciales, administrativos, de servicios y viviendas. -/
  | edificiosComercialesYViviendas
  /-- Subestaciones. Redes de transporte y distribución de energía. -/
  | subestacionesYRedes
  /-- Cables. -/
  | cables
  /-- Resto de instalaciones. -/
  | restoDeInstalaciones
  /-- Maquinaria. -/
  | maquinaria
  /-- Equipos médicos y asimilados. -/
  | equiposMedicosYAsimilados
  /-- Locomotoras, vagones y equipos de tracción. -/
  | locomotorasVagonesYEquiposDeTraccion
  /-- Buques y aeronaves. -/
  | buquesYAeronaves
  /-- Elementos de transporte interno. -/
  | elementosDeTransporteInterno
  /-- Elementos de transporte externo. -/
  | elementosDeTransporteExterno
  /-- Autocamiones. -/
  | autocamiones
  /-- Mobiliario. -/
  | mobiliario
  /-- Lencería. -/
  | lenceria
  /-- Cristalería. -/
  | cristaleria
  /-- Útiles y herramientas. -/
  | utilesYHerramientas
  /-- Moldes, matrices y modelos. -/
  | moldesMatricesYModelos
  /-- Otros enseres. -/
  | otrosEnseres
  /-- Equipos electrónicos. -/
  | equiposElectronicos
  /-- Equipos para procesos de información. -/
  | equiposParaProcesosDeInformacion
  /-- Sistemas y programas informáticos. -/
  | sistemasYProgramasInformaticos
  /-- Producciones cinematográficas, fonográficas, vídeos y series audiovisuales. -/
  | produccionesAudiovisuales
  /-- Otros elementos. -/
  | otrosElementos
  deriving Repr, DecidableEq

/-- [LIS 12.1.a)] Coeficiente lineal máximo de la tabla oficial, en porcentaje. -/
def coeficienteLinealMaximo : Elemento → Porcentaje
  | .obraCivilGeneral => 2
  | .pavimentos => 6
  | .infraestructurasYObrasMineras => 7
  | .centralesHidraulicas => 2
  | .centralesNucleares => 3
  | .centralesDeCarbon => 4
  | .centralesRenovables => 7
  | .otrasCentrales => 5
  | .edificiosIndustriales => 3
  | .terrenosDeEscombreras => 4
  | .almacenesYDepositos => 7
  | .edificiosComercialesYViviendas => 2
  | .subestacionesYRedes => 5
  | .cables => 7
  | .restoDeInstalaciones => 10
  | .maquinaria => 12
  | .equiposMedicosYAsimilados => 15
  | .locomotorasVagonesYEquiposDeTraccion => 8
  | .buquesYAeronaves => 10
  | .elementosDeTransporteInterno => 10
  | .elementosDeTransporteExterno => 16
  | .autocamiones => 20
  | .mobiliario => 10
  | .lenceria => 25
  | .cristaleria => 50
  | .utilesYHerramientas => 25
  | .moldesMatricesYModelos => 33
  | .otrosEnseres => 15
  | .equiposElectronicos => 20
  | .equiposParaProcesosDeInformacion => 25
  | .sistemasYProgramasInformaticos => 33
  | .produccionesAudiovisuales => 33
  | .otrosElementos => 10

/-- [LIS 12.1.a)] Período de años máximo de la tabla oficial. -/
def periodoMaximo : Elemento → Nat
  | .obraCivilGeneral => 100
  | .pavimentos => 34
  | .infraestructurasYObrasMineras => 30
  | .centralesHidraulicas => 100
  | .centralesNucleares => 60
  | .centralesDeCarbon => 50
  | .centralesRenovables => 30
  | .otrasCentrales => 40
  | .edificiosIndustriales => 68
  | .terrenosDeEscombreras => 50
  | .almacenesYDepositos => 30
  | .edificiosComercialesYViviendas => 100
  | .subestacionesYRedes => 40
  | .cables => 30
  | .restoDeInstalaciones => 20
  | .maquinaria => 18
  | .equiposMedicosYAsimilados => 14
  | .locomotorasVagonesYEquiposDeTraccion => 25
  | .buquesYAeronaves => 20
  | .elementosDeTransporteInterno => 20
  | .elementosDeTransporteExterno => 14
  | .autocamiones => 10
  | .mobiliario => 20
  | .lenceria => 8
  | .cristaleria => 4
  | .utilesYHerramientas => 8
  | .moldesMatricesYModelos => 6
  | .otrosEnseres => 14
  | .equiposElectronicos => 10
  | .equiposParaProcesosDeInformacion => 8
  | .sistemasYProgramasInformaticos => 6
  | .produccionesAudiovisuales => 6
  | .otrosElementos => 20

example : coeficienteLinealMaximo .obraCivilGeneral = 2 := by decide
example : coeficienteLinealMaximo .maquinaria = 12 := by decide
example : coeficienteLinealMaximo .cristaleria = 50 := by decide
example : coeficienteLinealMaximo .sistemasYProgramasInformaticos = 33 := by decide
example : coeficienteLinealMaximo .produccionesAudiovisuales = 33 := by decide
example : periodoMaximo .obraCivilGeneral = 100 := by decide
example : periodoMaximo .maquinaria = 18 := by decide
example : periodoMaximo .lenceria = 8 := by decide
example : periodoMaximo .cristaleria = 4 := by decide
example : periodoMaximo .moldesMatricesYModelos = 6 := by decide
example : periodoMaximo .autocamiones = 10 := by decide
example : periodoMaximo .edificiosIndustriales = 68 := by decide

/-- [LIS 12.1.a)] Todas las filas de la tabla son coherentes: el coeficiente máximo aplicado durante
el período máximo agota el valor del elemento. -/
theorem tabla_coeficiente_por_periodo_agota_el_valor (e : Elemento) :
    100 ≤ coeficienteLinealMaximo e * periodoMaximo e := by
  cases e <;> decide

/-- [LIS 12.1.a)] Ningún coeficiente de la tabla es cero. -/
theorem tabla_coeficiente_positivo (e : Elemento) : 0 < coeficienteLinealMaximo e := by
  cases e <;> decide

/-- [LIS 12.1.a)] Ningún período de la tabla es cero. -/
theorem tabla_periodo_positivo (e : Elemento) : 0 < periodoMaximo e := by
  cases e <;> decide

/-- [LIS 12.1.a)] Plan de amortización lineal: coeficiente anual en porcentaje y plazo en años. -/
structure PlanLineal where
  /-- Coeficiente lineal anual elegido, en porcentaje. -/
  coeficiente : Porcentaje
  /-- Plazo de amortización en años. -/
  plazo : Nat
  deriving Repr, DecidableEq

/-- [LIS 12.1.a)] Un plan lineal es deducible si su coeficiente y su plazo no exceden de los máximos de
la tabla y el coeficiente, aplicado durante el plazo, agota el valor del elemento.

Interpretación: la tabla fija dos máximos independientes —coeficiente anual y período de años— y la
coherencia entre ambos exige que el coeficiente elegido baste para amortizar el elemento dentro del
plazo, porque la depreciación no puede quedar sin completar al vencer el período máximo.
Caso: para maquinaria (12 por ciento y 18 años) un plan del 5 por ciento durante 18 años amortizaría el
90 por ciento del valor, de modo que no es un plan de la tabla; el 6 por ciento durante 18 años sí.
Fuente: LIS art. 12.1.a), columnas «Coeficiente lineal máximo» y «Periodo de años máximo», texto
consolidado BOE-A-2014-12328. -/
def PlanLineal.esDeducible (plan : PlanLineal) (e : Elemento) : Prop :=
  plan.coeficiente ≤ coeficienteLinealMaximo e ∧ plan.plazo ≤ periodoMaximo e ∧
    100 ≤ plan.coeficiente * plan.plazo

instance (plan : PlanLineal) (e : Elemento) : Decidable (plan.esDeducible e) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LIS 12.1.a)] Cuota anual de un plan lineal sobre el importe del elemento. -/
def cuotaLineal (importe : Centimos) (plan : PlanLineal) : Centimos :=
  aplicarPorcentaje importe plan.coeficiente

example : PlanLineal.esDeducible ⟨12, 18⟩ .maquinaria := by decide
example : PlanLineal.esDeducible ⟨5, 20⟩ .otrosElementos := by decide
example : ¬ PlanLineal.esDeducible ⟨5, 20⟩ .maquinaria := by decide
example : ¬ PlanLineal.esDeducible ⟨13, 8⟩ .maquinaria := by decide
example : ¬ PlanLineal.esDeducible ⟨12, 19⟩ .maquinaria := by decide
example : ¬ PlanLineal.esDeducible ⟨5, 18⟩ .maquinaria := by decide
example : PlanLineal.esDeducible ⟨25, 8⟩ .lenceria := by decide
example : ¬ PlanLineal.esDeducible ⟨25, 9⟩ .lenceria := by decide
example : cuotaLineal (euros 100000) ⟨12, 18⟩ = euros 12000 := by decide

/-- [LIS 12.1.a)] El plan que aplica los máximos de la tabla es deducible. -/
theorem plan_de_los_maximos_es_deducible (e : Elemento) :
    ({ coeficiente := coeficienteLinealMaximo e, plazo := periodoMaximo e } : PlanLineal).esDeducible e :=
  ⟨Nat.le_refl _, Nat.le_refl _, tabla_coeficiente_por_periodo_agota_el_valor e⟩

/-- [LIS 12.1.a)] La cuota lineal de un plan no excede del coeficiente máximo de la tabla. -/
theorem cuota_lineal_acotada (importe : Centimos) (plan : PlanLineal) (e : Elemento)
    (h : plan.esDeducible e) : cuotaLineal importe plan ≤ aplicarPorcentaje importe (coeficienteLinealMaximo e) := by
  unfold cuotaLineal aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h.1)

/-- [LIS 12.1.b)] [LIS 12.1.c)] Los edificios no admiten amortización por porcentaje constante ni por
números dígitos. -/
def esEdificio : Elemento → Bool
  | .edificiosIndustriales => true
  | .edificiosComercialesYViviendas => true
  | _ => false

/-- [LIS 12.1.b)] [LIS 12.1.c)] El epígrafe «Mobiliario y enseres» de la tabla comprende el mobiliario,
la lencería, la cristalería, los útiles y herramientas, los moldes, matrices y modelos y los otros
enseres. -/
def esMobiliarioYEnseres (e : Elemento) (c : Criterios := {}) : Bool :=
  match e with
  | .mobiliario => true
  | .lenceria => c.exclusionMobiliarioYEnseresPorEpigrafe
  | .cristaleria => c.exclusionMobiliarioYEnseresPorEpigrafe
  | .utilesYHerramientas => c.exclusionMobiliarioYEnseresPorEpigrafe
  | .moldesMatricesYModelos => c.exclusionMobiliarioYEnseresPorEpigrafe
  | .otrosEnseres => c.exclusionMobiliarioYEnseresPorEpigrafe
  | _ => false

/-- [LIS 12.1.b)] [LIS 12.1.c)] Edificios, mobiliario y enseres no pueden acogerse al porcentaje
constante ni a los números dígitos. -/
def admiteAmortizacionPonderada (e : Elemento) (c : Criterios := {}) : Bool :=
  !esEdificio e && !esMobiliarioYEnseres e c

example : admiteAmortizacionPonderada .maquinaria := by decide
example : ¬ admiteAmortizacionPonderada .edificiosIndustriales := by decide
example : ¬ admiteAmortizacionPonderada .mobiliario := by decide
example : ¬ admiteAmortizacionPonderada .cristaleria := by decide
example : admiteAmortizacionPonderada .cristaleria { exclusionMobiliarioYEnseresPorEpigrafe := false } := by
  decide

/-- [LIS 12.1.b)] Los edificios y el mobiliario y enseres quedan fuera de la amortización ponderada en
las dos lecturas del epígrafe. -/
theorem el_mobiliario_queda_fuera_en_todo_caso (c : Criterios) :
    !admiteAmortizacionPonderada .mobiliario c := by
  simp [admiteAmortizacionPonderada, esEdificio, esMobiliarioYEnseres]

/-- [LIS 12.1.b)] Factor de ponderación del porcentaje constante, en décimas: 1,5 si el elemento tiene
un período de amortización inferior a 5 años; 2 si es igual o superior a 5 e inferior a 8; 2,5 si es
igual o superior a 8. -/
def factorDelPorcentajeConstante (plazo : Nat) : Nat :=
  if plazo < 5 then 15 else if plazo < 8 then 20 else 25

/-- [LIS 12.1.b)] Porcentaje constante: el coeficiente lineal ponderado por el factor del apartado,
sin poder ser inferior al 11 por ciento. -/
def porcentajeConstante (coeficienteLineal : PuntosBasicos) (plazo : Nat) : PuntosBasicos :=
  max 1100 (coeficienteLineal * factorDelPorcentajeConstante plazo / 10)

/-- [LIS 12.1.b)] Cuota anual del porcentaje constante sobre el valor pendiente de amortización. -/
def cuotaPorcentajeConstante (valorPendiente : Centimos) (coeficienteLineal : PuntosBasicos)
    (plazo : Nat) : Centimos :=
  aplicarPuntosBasicos valorPendiente (porcentajeConstante coeficienteLineal plazo)

example : factorDelPorcentajeConstante 4 = 15 := by decide
example : factorDelPorcentajeConstante 5 = 20 := by decide
example : factorDelPorcentajeConstante 7 = 20 := by decide
example : factorDelPorcentajeConstante 8 = 25 := by decide
example : porcentajeConstante 2500 4 = 3750 := by decide
example : porcentajeConstante 1000 18 = 2500 := by decide
example : porcentajeConstante 400 4 = 1100 := by decide
example : cuotaPorcentajeConstante (euros 100000) 1000 18 = euros 25000 := by decide

/-- [LIS 12.1.b)] El porcentaje constante no puede bajar del 11 por ciento. -/
theorem el_porcentaje_constante_no_baja_del_once (coeficienteLineal : PuntosBasicos) (plazo : Nat) :
    1100 ≤ porcentajeConstante coeficienteLineal plazo :=
  Nat.le_max_left 1100 _

/-- [LIS 12.1.b)] 1.º Con un período de amortización inferior a 5 años el factor es 1,5. -/
theorem factor_bajo_cinco_anios (plazo : Nat) (h : plazo < 5) :
    factorDelPorcentajeConstante plazo = 15 := by
  simp [factorDelPorcentajeConstante, h]

/-- [LIS 12.1.b)] 2.º Con un período de 5 a 7 años el factor es 2. -/
theorem factor_de_cinco_a_siete_anios (plazo : Nat) (h1 : 5 ≤ plazo) (h2 : plazo < 8) :
    factorDelPorcentajeConstante plazo = 20 := by
  simp [factorDelPorcentajeConstante, Nat.not_lt.mpr h1, h2]

/-- [LIS 12.1.b)] 3.º Con un período de 8 años o más el factor es 2,5. -/
theorem factor_desde_ocho_anios (plazo : Nat) (h : 8 ≤ plazo) :
    factorDelPorcentajeConstante plazo = 25 := by
  simp [factorDelPorcentajeConstante, Nat.not_lt.mpr (Nat.le_trans (by decide : 5 ≤ 8) h),
    Nat.not_lt.mpr h]

/-- [LIS 12.1.c)] Suma de dígitos de un período de amortización `plazo`: `plazo · (plazo + 1) / 2`. -/
def sumaDeDigitos (plazo : Nat) : Nat :=
  plazo * (plazo + 1) / 2

/-- [LIS 12.1.c)] Cuota del año `anio` por el método de los números dígitos decrecientes. -/
def cuotaNumerosDigitos (importe : Centimos) (plazo anio : Nat) : Centimos :=
  if plazo = 0 ∨ anio = 0 ∨ plazo < anio then 0
  else importe * (plazo - anio + 1) / sumaDeDigitos plazo

example : sumaDeDigitos 4 = 10 := by decide
example : sumaDeDigitos 18 = 171 := by decide
example : cuotaNumerosDigitos (euros 10000) 4 1 = euros 4000 := by decide
example : cuotaNumerosDigitos (euros 10000) 4 4 = euros 1000 := by decide
example : cuotaNumerosDigitos (euros 10000) 4 5 = 0 := by decide
example : cuotaNumerosDigitos (euros 10000) 4 0 = 0 := by decide

/-- [LIS 12.1.c)] La suma de dígitos de un período no nulo es positiva. -/
theorem sumaDeDigitos_pos (plazo : Nat) (h : 0 < plazo) : 0 < sumaDeDigitos plazo := by
  have h2 : 2 ≤ plazo * (plazo + 1) := by
    calc 2 = 1 * 2 := rfl
      _ ≤ plazo * (plazo + 1) := Nat.mul_le_mul h (Nat.succ_le_succ h)
  unfold sumaDeDigitos
  exact Nat.div_pos h2 (by decide : 0 < 2)

/-- [LIS 12.1.c)] La suma de dígitos no es menor que el período de amortización. -/
theorem plazo_le_sumaDeDigitos (plazo : Nat) (h : 0 < plazo) : plazo ≤ sumaDeDigitos plazo := by
  unfold sumaDeDigitos
  rw [Nat.le_div_iff_mul_le (by decide : 0 < 2)]
  exact Nat.mul_le_mul_left plazo (Nat.succ_le_succ h)

/-- [LIS 12.1.c)] Ninguna cuota de los números dígitos excede del importe del elemento. -/
theorem la_cuota_de_digitos_no_excede_el_importe (importe : Centimos) (plazo anio : Nat)
    (h1 : 0 < plazo) (h2 : 0 < anio) (h3 : anio ≤ plazo) :
    cuotaNumerosDigitos importe plazo anio ≤ importe := by
  have hplazo : plazo ≠ 0 := Nat.ne_of_gt h1
  have hanio : anio ≠ 0 := Nat.ne_of_gt h2
  have hle : ¬ plazo < anio := Nat.not_lt.mpr h3
  have hk : plazo - anio + 1 ≤ sumaDeDigitos plazo :=
    Nat.le_trans (Nat.succ_le_of_lt (Nat.sub_lt h1 (Nat.pos_of_ne_zero hanio)))
      (plazo_le_sumaDeDigitos plazo h1)
  unfold cuotaNumerosDigitos
  rw [ite_eq_right (by simp [hplazo, hanio, hle])]
  exact Nat.div_le_of_le_mul (by
    rw [Nat.mul_comm (sumaDeDigitos plazo) importe]
    exact Nat.mul_le_mul_left importe hk)

/-- [LIS 12.1.c)] Un año fuera del período de amortización no genera cuota por números dígitos. -/
theorem cuota_de_digitos_fuera_de_plazo (importe : Centimos) (plazo anio : Nat) (h : plazo < anio) :
    cuotaNumerosDigitos importe plazo anio = 0 := by
  unfold cuotaNumerosDigitos
  rw [ite_eq_left (by simp [h])]

/-- [LIS 12.1.d)] Plan de amortización formulado por el contribuyente y aceptado por la Administración
tributaria. -/
structure PlanAceptado where
  /-- El plan lo ha formulado el contribuyente. -/
  formuladoPorElContribuyente : Bool
  /-- La Administración tributaria lo ha aceptado. -/
  aceptadoPorLaAdministracion : Bool
  deriving Repr, DecidableEq

/-- [LIS 12.1.d)] El plan es deducible si está formulado por el contribuyente y aceptado por la
Administración. -/
def PlanAceptado.esDeducible (p : PlanAceptado) : Prop :=
  p.formuladoPorElContribuyente = true ∧ p.aceptadoPorLaAdministracion = true

instance (p : PlanAceptado) : Decidable p.esDeducible :=
  inferInstanceAs (Decidable (_ ∧ _))

example : PlanAceptado.esDeducible ⟨true, true⟩ := by decide
example : ¬ PlanAceptado.esDeducible ⟨false, true⟩ := by decide
example : ¬ PlanAceptado.esDeducible ⟨true, false⟩ := by decide

/-- [LIS 12.1.d)] Un plan no aceptado por la Administración no es deducible, aunque lo formule el
contribuyente. -/
theorem plan_sin_aceptacion_no_deducible (p : PlanAceptado)
    (h : p.aceptadoPorLaAdministracion = false) : ¬ p.esDeducible := by
  simp [PlanAceptado.esDeducible, h]

/-- [LIS 12.1.e)] Vías por las que la depreciación del elemento se considera efectiva. -/
inductive DepreciacionEfectiva where
  /-- a) Coeficientes de amortización lineal de la tabla. -/
  | tablaLineal
  /-- b) Porcentaje constante sobre el valor pendiente de amortización. -/
  | porcentajeConstante
  /-- c) Método de los números dígitos. -/
  | numerosDigitos
  /-- d) Plan formulado por el contribuyente y aceptado por la Administración. -/
  | planAceptado
  /-- e) Importe justificado por el contribuyente. -/
  | justificacionDelImporte
  deriving Repr, DecidableEq

/-- [LIS 12.1] Comprobaciones de cada vía de amortización. -/
structure ComprobacionesDeAmortizacion where
  /-- El plan lineal respeta los máximos de la tabla. -/
  planLinealValido : Bool
  /-- El elemento admite amortización ponderada (no es edificio, mobiliario o enseres). -/
  admiteAmortizacionPonderada : Bool
  /-- Hay plan aceptado por la Administración. -/
  planAceptado : Bool
  /-- El contribuyente justifica el importe. -/
  importeJustificado : Bool
  deriving Repr, DecidableEq

/-- [LIS 12.1] Cada vía exige su propio requisito: la tabla lineal ([LIS 12.1.a]), el porcentaje
constante y los números dígitos con la exclusión de edificios, mobiliario y enseres ([LIS 12.1.b],
[LIS 12.1.c]), el plan aceptado ([LIS 12.1.d]) y la justificación del importe ([LIS 12.1.e]). -/
def DepreciacionEfectiva.esDeducible (via : DepreciacionEfectiva)
    (k : ComprobacionesDeAmortizacion) : Prop :=
  match via with
  | .tablaLineal => k.planLinealValido = true
  | .porcentajeConstante => k.admiteAmortizacionPonderada = true
  | .numerosDigitos => k.admiteAmortizacionPonderada = true
  | .planAceptado => k.planAceptado = true
  | .justificacionDelImporte => k.importeJustificado = true

instance (via : DepreciacionEfectiva) (k : ComprobacionesDeAmortizacion) :
    Decidable (via.esDeducible k) := by
  cases via <;> simp only [DepreciacionEfectiva.esDeducible] <;> infer_instance

example : DepreciacionEfectiva.porcentajeConstante.esDeducible
    ⟨true, false, false, false⟩ = False := by decide
example : ¬ DepreciacionEfectiva.porcentajeConstante.esDeducible ⟨true, false, false, false⟩ := by
  decide
example : DepreciacionEfectiva.porcentajeConstante.esDeducible ⟨true, true, false, false⟩ := by
  decide
example : DepreciacionEfectiva.tablaLineal.esDeducible ⟨false, false, false, false⟩ = False := by
  decide
example : ¬ DepreciacionEfectiva.tablaLineal.esDeducible ⟨false, false, false, false⟩ := by decide

/-- [LIS 12.1] Un edificio o mobiliario no puede acogerse al porcentaje constante ni a los números
dígitos, pero sí a la tabla lineal. -/
theorem el_edificio_solo_admite_la_tabla_lineal (k : ComprobacionesDeAmortizacion) :
    ¬ DepreciacionEfectiva.porcentajeConstante.esDeducible { k with admiteAmortizacionPonderada := false } ∧
      ¬ DepreciacionEfectiva.numerosDigitos.esDeducible { k with admiteAmortizacionPonderada := false } ∧
        DepreciacionEfectiva.tablaLineal.esDeducible { k with planLinealValido := true } := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [DepreciacionEfectiva.esDeducible]

/-- [LIS 12.2] La veinteava parte del importe, que es el límite anual máximo del inmovilizado intangible
cuando su vida útil no puede estimarse de forma fiable y el del fondo de comercio. -/
def veinteavaParte (importe : Centimos) : Centimos :=
  importe / 20

/-- [LIS 12.2] La veinteava parte equivale al 5 por ciento del importe. -/
theorem veinteavaParte_es_el_cincoPorCiento (importe : Centimos) :
    veinteavaParte importe = aplicarPorcentaje importe 5 := by
  unfold veinteavaParte aplicarPorcentaje
  rw [show (100 : Nat) = 20 * 5 from rfl]
  exact (Nat.mul_div_mul_right importe 20 (by decide : 0 < 5)).symm

example : veinteavaParte (euros 100000) = euros 5000 := by decide
example : veinteavaParte (euros 100000) = aplicarPorcentaje (euros 100000) 5 := by decide

/-- [LIS 12.2] Inmovilizado intangible y fondo de comercio. -/
structure InmovilizadoIntangible where
  /-- Importe del elemento. -/
  importe : Centimos
  /-- La vida útil puede estimarse de manera fiable. -/
  vidaUtilEstimableDeFormaFiable : Bool
  /-- Años de vida útil, cuando es estimable. -/
  aniosDeVidaUtil : Nat
  /-- El elemento es fondo de comercio. -/
  esFondoDeComercio : Bool
  deriving Repr, DecidableEq

/-- [LIS 12.2] Cuota anual máxima: el fondo de comercio se amortiza con el límite de la veinteava parte;
el intangible con vida útil estimable, atendiendo a esa vida útil; y el resto, con el límite de la
veinteava parte. -/
def InmovilizadoIntangible.cuotaAnualMaxima (i : InmovilizadoIntangible) : Centimos :=
  if i.esFondoDeComercio = true then veinteavaParte i.importe
  else if i.vidaUtilEstimableDeFormaFiable = true ∧ 0 < i.aniosDeVidaUtil then
    i.importe / i.aniosDeVidaUtil
  else veinteavaParte i.importe

example : InmovilizadoIntangible.cuotaAnualMaxima ⟨euros 100000, true, 5, false⟩ = euros 20000 := by
  decide
example : InmovilizadoIntangible.cuotaAnualMaxima ⟨euros 100000, false, 5, false⟩ = euros 5000 := by
  decide
example : InmovilizadoIntangible.cuotaAnualMaxima ⟨euros 100000, true, 5, true⟩ = euros 5000 := by
  decide
example : InmovilizadoIntangible.cuotaAnualMaxima ⟨euros 100000, true, 0, false⟩ = euros 5000 := by
  decide

/-- [LIS 12.2] El fondo de comercio se amortiza con el límite anual máximo de la veinteava parte. -/
theorem el_fondo_de_comercio_se_amortiza_en_veinte_anios (i : InmovilizadoIntangible)
    (h : i.esFondoDeComercio = true) : i.cuotaAnualMaxima = veinteavaParte i.importe := by
  simp [InmovilizadoIntangible.cuotaAnualMaxima, h]

/-- [LIS 12.2] Si la vida útil no puede estimarse de forma fiable, el límite es la veinteava parte. -/
theorem intangible_sin_vida_util_fiable (i : InmovilizadoIntangible)
    (h1 : i.esFondoDeComercio = false) (h2 : i.vidaUtilEstimableDeFormaFiable = false) :
    i.cuotaAnualMaxima = veinteavaParte i.importe := by
  simp [InmovilizadoIntangible.cuotaAnualMaxima, h1, h2]

/-- [LIS 12.3] La libertad de amortización de la letra a) alcanza a los elementos del inmovilizado
material, intangible e inversiones inmobiliarias de las sociedades anónimas y limitadas laborales
afectos a su actividad, adquiridos durante los cinco primeros años desde su calificación. -/
def libertadDeSociedadLaboral (esSociedadAnonimaOLimitadaLaboral : Bool)
    (elementoAfectoALaActividad : Bool) (aniosDesdeLaCalificacion : Nat) : Prop :=
  esSociedadAnonimaOLimitadaLaboral = true ∧ elementoAfectoALaActividad = true ∧
    aniosDesdeLaCalificacion ≤ 5

instance (a b : Bool) (n : Nat) : Decidable (libertadDeSociedadLaboral a b n) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : libertadDeSociedadLaboral true true 5 := by decide
example : ¬ libertadDeSociedadLaboral true true 6 := by decide
example : ¬ libertadDeSociedadLaboral true false 3 := by decide
example : ¬ libertadDeSociedadLaboral false true 3 := by decide

/-- [LIS 12.3.a)] Pasados los cinco primeros años desde la calificación, la sociedad laboral ya no
amortiza libremente. -/
theorem sociedad_laboral_pasados_cinco_anios (a b : Bool) (n : Nat) (h : 5 < n) :
    ¬ libertadDeSociedadLaboral a b n := by
  simp [libertadDeSociedadLaboral, Nat.not_le.mpr h]

/-- [LIS 12.3.b)] Libertad de amortización de los elementos del inmovilizado material e intangible
afectos a actividades de investigación y desarrollo, excluidos los edificios. -/
def libertadDeInvestigacionYDesarrollo (esInmovilizadoMaterialOIntangible : Bool) (esEdificio : Bool)
    (afectoALaInvestigacionYDesarrollo : Bool) : Prop :=
  esInmovilizadoMaterialOIntangible = true ∧ esEdificio = false ∧
    afectoALaInvestigacionYDesarrollo = true

instance (a b c : Bool) : Decidable (libertadDeInvestigacionYDesarrollo a b c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : libertadDeInvestigacionYDesarrollo true false true := by decide
example : ¬ libertadDeInvestigacionYDesarrollo true true true := by decide
example : ¬ libertadDeInvestigacionYDesarrollo true false false := by decide

/-- [LIS 12.3.b)] Los edificios afectos a investigación y desarrollo se amortizan linealmente durante
10 años, en la parte en que estén afectos. -/
def amortizacionLinealDeEdificioAfectoALaInvestigacion (importe : Centimos) : Centimos :=
  importe / 10

example : amortizacionLinealDeEdificioAfectoALaInvestigacion (euros 100000) = euros 10000 := by decide

/-- [LIS 12.3.b)] Los edificios quedan fuera de la libertad de amortización, aunque estén afectos a
investigación y desarrollo. -/
theorem el_edificio_no_tiene_libertad_de_amortizacion (a c : Bool) :
    ¬ libertadDeInvestigacionYDesarrollo a true c := by
  simp [libertadDeInvestigacionYDesarrollo]

/-- [LIS 12.3.c)] Libertad de amortización de los gastos de investigación y desarrollo activados como
inmovilizado intangible, excluidas las amortizaciones de los elementos que disfruten de libertad de
amortización. -/
def libertadDeGastosDeInvestigacionYDesarrollo (gastoActivadoComoInmovilizadoIntangible : Bool)
    (esAmortizacionDeElementoConLibertad : Bool) : Prop :=
  gastoActivadoComoInmovilizadoIntangible = true ∧ esAmortizacionDeElementoConLibertad = false

instance (a b : Bool) : Decidable (libertadDeGastosDeInvestigacionYDesarrollo a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : libertadDeGastosDeInvestigacionYDesarrollo true false := by decide
example : ¬ libertadDeGastosDeInvestigacionYDesarrollo true true := by decide
example : ¬ libertadDeGastosDeInvestigacionYDesarrollo false false := by decide

/-- [LIS 12.3.d)] Libertad de amortización de los elementos del inmovilizado material o intangible de
las explotaciones asociativas prioritarias de la Ley 19/1995, adquiridos durante los cinco primeros
años desde su reconocimiento como explotación prioritaria. -/
def libertadDeExplotacionAsociativaPrioritaria (esExplotacionAsociativaPrioritaria : Bool)
    (esInmovilizadoMaterialOIntangible : Bool) (aniosDesdeElReconocimiento : Nat) : Prop :=
  esExplotacionAsociativaPrioritaria = true ∧ esInmovilizadoMaterialOIntangible = true ∧
    aniosDesdeElReconocimiento ≤ 5

instance (a b : Bool) (n : Nat) : Decidable (libertadDeExplotacionAsociativaPrioritaria a b n) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

example : libertadDeExplotacionAsociativaPrioritaria true true 5 := by decide
example : ¬ libertadDeExplotacionAsociativaPrioritaria true true 6 := by decide
example : ¬ libertadDeExplotacionAsociativaPrioritaria false true 2 := by decide

/-- [LIS 12.3.e)] Valor unitario máximo de los elementos nuevos de inmovilizado material que pueden
amortizarse libremente: 300 euros. -/
def valorUnitarioMaximoDeElementoDeEscasoValor : Centimos :=
  euros 300

/-- [LIS 12.3.e)] Límite anual de la libertad de amortización de los elementos de escaso valor: 25.000
euros referidos al período impositivo. -/
def limiteAnualDeElementosDeEscasoValor : Centimos :=
  euros 25000

/-- [LIS 12.3.e)] Estado del elemento a efectos de la exigencia de que sea nuevo. -/
inductive EstadoDelElemento where
  /-- Elemento nuevo, sin uso previo. -/
  | nuevo
  /-- Elemento usado. -/
  | usado
  deriving Repr, DecidableEq

/-- [LIS 12.3.e)] Elementos del inmovilizado material nuevos cuyo valor unitario no excede de 300
euros. -/
def libertadDeElementoDeEscasoValor (valorUnitario : Centimos) (estado : EstadoDelElemento)
    (c : Criterios := {}) : Prop :=
  (estado = .nuevo ∨ c.elementoNuevoExigeSinUsoPrevio = false) ∧
    valorUnitario ≤ valorUnitarioMaximoDeElementoDeEscasoValor

instance (v : Centimos) (e : EstadoDelElemento) (c : Criterios) :
    Decidable (libertadDeElementoDeEscasoValor v e c) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : libertadDeElementoDeEscasoValor (euros 250) .nuevo := by decide
example : libertadDeElementoDeEscasoValor (euros 300) .nuevo := by decide
example : ¬ libertadDeElementoDeEscasoValor (euros 301) .nuevo := by decide
example : ¬ libertadDeElementoDeEscasoValor (euros 250) .usado := by decide
example : libertadDeElementoDeEscasoValor (euros 250) .usado
    { elementoNuevoExigeSinUsoPrevio := false } := by decide

/-- [LIS 12.3.e)] Un elemento de más de 300 euros no entra en la libertad de amortización, sea nuevo o
usado. -/
theorem elemento_caro_no_tiene_libertad (v : Centimos) (e : EstadoDelElemento) (c : Criterios)
    (h : valorUnitarioMaximoDeElementoDeEscasoValor < v) :
    ¬ libertadDeElementoDeEscasoValor v e c := by
  simp [libertadDeElementoDeEscasoValor, Nat.not_le.mpr h]

/-- Límite prorrateado cuando el período impositivo dura menos de un año: `limite · parte / total`, con
la proporción entre la duración del período y el año como parámetro ([LIS 12.3.e], [LIS 16.4]). -/
def limiteProrrateado (limite : Centimos) (parte total : Nat) : Centimos :=
  if total = 0 then 0 else limite * parte / total

/-- [LIS 12.3.e)] Límite anual de la libertad de amortización de los elementos de escaso valor cuando el
período impositivo dura menos de un año. -/
def limiteDeElementosDeEscasoValor (diasDelPeriodo diasDelAnio : Nat) : Centimos :=
  if diasDelPeriodo < diasDelAnio then
    limiteProrrateado limiteAnualDeElementosDeEscasoValor diasDelPeriodo diasDelAnio
  else limiteAnualDeElementosDeEscasoValor

/-- [LIS 12.3.e)] Importe que puede amortizarse libremente: el valor de los elementos que cumplen el
requisito, sin exceder del límite del período impositivo. -/
def libertadDeElementosDeEscasoValorEnElPeriodo (valorDeLosElementos : Centimos)
    (diasDelPeriodo diasDelAnio : Nat) : Centimos :=
  minCentimos valorDeLosElementos (limiteDeElementosDeEscasoValor diasDelPeriodo diasDelAnio)

example : limiteDeElementosDeEscasoValor 365 365 = euros 25000 := by decide
example : limiteDeElementosDeEscasoValor 366 365 = euros 25000 := by decide
example : limiteDeElementosDeEscasoValor 182 365 = 1246575 := by decide
example : libertadDeElementosDeEscasoValorEnElPeriodo (euros 40000) 365 365 = euros 25000 := by
  decide
example : libertadDeElementosDeEscasoValorEnElPeriodo (euros 10000) 365 365 = euros 10000 := by
  decide

/-- [LIS 12.3.e)] La libertad de amortización de los elementos de escaso valor no excede del límite del
período impositivo. -/
theorem la_libertad_de_escaso_valor_no_excede_el_limite (v : Centimos) (d a : Nat) :
    libertadDeElementosDeEscasoValorEnElPeriodo v d a ≤ limiteDeElementosDeEscasoValor d a :=
  minCentimos_le_der _ _

/-- [LIS 12.3.e)] La libertad de amortización no excede del valor de los elementos adquiridos. -/
theorem la_libertad_de_escaso_valor_no_excede_el_valor (v : Centimos) (d a : Nat) :
    libertadDeElementosDeEscasoValorEnElPeriodo v d a ≤ v :=
  minCentimos_le_izq _ _

/-- [LIS 12.3] párrafo final: las cantidades aplicadas a la libertad de amortización minoran, a efectos
fiscales, el valor de los elementos amortizados. -/
def valorFiscalTrasLaLibertadDeAmortizacion (valor cantidadAplicada : Centimos) : Centimos :=
  restarTruncado valor cantidadAplicada

example : valorFiscalTrasLaLibertadDeAmortizacion (euros 1000) (euros 400) = euros 600 := by decide

/-- [LIS 12.3] La libertad de amortización minora el valor fiscal del elemento y nunca lo aumenta. -/
theorem la_libertad_minora_el_valor_fiscal (valor cantidad : Centimos) :
    valorFiscalTrasLaLibertadDeAmortizacion valor cantidad ≤ valor :=
  restarTruncado_le valor cantidad

/-! ## Art. 13 — correcciones de valor: pérdida por deterioro de los elementos patrimoniales -/

/-- [LIS 13.1] Crédito por el que se practica la corrección por deterioro y circunstancias del deudor. -/
structure CreditoPorInsolvencia where
  /-- Meses transcurridos desde el vencimiento de la obligación. -/
  mesesDesdeElVencimiento : Nat
  /-- El deudor está declarado en situación de concurso. -/
  deudorDeclaradoEnConcurso : Bool
  /-- El deudor está procesado por el delito de alzamiento de bienes. -/
  deudorProcesadoPorAlzamientoDeBienes : Bool
  /-- Las obligaciones han sido reclamadas judicialmente o son objeto de un litigio judicial o
  procedimiento arbitral de cuya solución dependa su cobro. -/
  reclamadoJudicialmenteOEnLitigio : Bool
  /-- El crédito lo adeuda una entidad de derecho público. -/
  deudorEntidadDeDerechoPublico : Bool
  /-- Hay procedimiento arbitral o judicial que versa sobre la existencia o cuantía del crédito. -/
  procedimientoSobreExistenciaOCuantia : Bool
  /-- El deudor es una persona o entidad vinculada. -/
  deudorVinculado : Bool
  /-- Se ha producido la apertura de la fase de liquidación por el juez. -/
  aperturaDeLaFaseDeLiquidacion : Bool
  /-- La pérdida corresponde a una estimación global del riesgo de insolvencias de clientes y
  deudores. -/
  estimacionGlobalDelRiesgo : Bool
  deriving Repr, DecidableEq

/-- [LIS 13.1.a)] Han transcurrido los seis meses desde el vencimiento de la obligación. Con la lectura
adoptada el plazo vence el día del aniversario y basta con alcanzarlo (`true`); con la otra lectura hay
que superar ese día (`false`). -/
def seisMesesDesdeElVencimiento (mesesDesdeElVencimiento : Nat) (c : Criterios := {}) : Prop :=
  if c.seisMesesSeCumplenElDiaDelAniversario = true then 6 ≤ mesesDesdeElVencimiento
  else 6 < mesesDesdeElVencimiento

instance (m : Nat) (c : Criterios) : Decidable (seisMesesDesdeElVencimiento m c) := by
  unfold seisMesesDesdeElVencimiento
  split <;> infer_instance

/-- [LIS 13.1] Circunstancias que determinan la deducibilidad en el momento del devengo: seis meses
desde el vencimiento —con la frontera del día del aniversario del [LIS 13.1.a)]—, concurso del deudor,
procesamiento por alzamiento de bienes o reclamación judicial o litigio. -/
def CreditoPorInsolvencia.concurreAlgunaCircunstancia (c : CreditoPorInsolvencia)
    (cr : Criterios := {}) : Prop :=
  seisMesesDesdeElVencimiento c.mesesDesdeElVencimiento cr ∨
    c.deudorDeclaradoEnConcurso = true ∨ c.deudorProcesadoPorAlzamientoDeBienes = true ∨
      c.reclamadoJudicialmenteOEnLitigio = true

instance (c : CreditoPorInsolvencia) (cr : Criterios) :
    Decidable (c.concurreAlgunaCircunstancia cr) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _ ∨ _))

/-- [LIS 13.1] Exclusiones: los créditos adeudados por entidades de derecho público —salvo
procedimiento arbitral o judicial sobre su existencia o cuantía—, los adeudados por personas o entidades
vinculadas —salvo concurso con apertura de la fase de liquidación— y las estimaciones globales del
riesgo de insolvencias. -/
def CreditoPorInsolvencia.estaExcluido (c : CreditoPorInsolvencia) : Prop :=
  (c.deudorEntidadDeDerechoPublico = true ∧ c.procedimientoSobreExistenciaOCuantia = false) ∨
    (c.deudorVinculado = true ∧
      ¬ (c.deudorDeclaradoEnConcurso = true ∧ c.aperturaDeLaFaseDeLiquidacion = true)) ∨
      c.estimacionGlobalDelRiesgo = true

instance (c : CreditoPorInsolvencia) : Decidable c.estaExcluido :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

/-- [LIS 13.1] La pérdida por deterioro del crédito es deducible si concurre alguna de las cuatro
circunstancias y el crédito no incurre en ninguna de las tres exclusiones. -/
def CreditoPorInsolvencia.deterioroDeducible (c : CreditoPorInsolvencia)
    (cr : Criterios := {}) : Prop :=
  c.concurreAlgunaCircunstancia cr ∧ ¬ c.estaExcluido

instance (c : CreditoPorInsolvencia) (cr : Criterios) : Decidable (c.deterioroDeducible cr) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIS 13.1] Importe deducible de la pérdida por deterioro del crédito. -/
def CreditoPorInsolvencia.importeDeducible (c : CreditoPorInsolvencia) (deterioro : Centimos)
    (cr : Criterios := {}) : Centimos :=
  if c.deterioroDeducible cr then deterioro else 0

/-- Un crédito vencido hace seis meses, de deudor no vinculado y no público. -/
def creditoVencidoSeisMeses : CreditoPorInsolvencia :=
  ⟨6, false, false, false, false, false, false, false, false⟩

/-- El mismo crédito, pero vencido hace cinco meses. -/
def creditoVencidoCincoMeses : CreditoPorInsolvencia :=
  ⟨5, false, false, false, false, false, false, false, false⟩

example : creditoVencidoSeisMeses.deterioroDeducible := by decide
example : ¬ creditoVencidoCincoMeses.deterioroDeducible := by decide
example : creditoVencidoSeisMeses.importeDeducible (euros 1000) = euros 1000 := by decide
example : creditoVencidoCincoMeses.importeDeducible (euros 1000) = 0 := by decide

/-- [LIS 13.1.a)] A los seis meses exactos el deterioro se deduce con el cómputo de fecha a fecha del
art. 5.1 CC y no se deduce con la otra lectura. -/
example : creditoVencidoSeisMeses.deterioroDeducible
    { seisMesesSeCumplenElDiaDelAniversario := true } := by decide
example : ¬ creditoVencidoSeisMeses.deterioroDeducible
    { seisMesesSeCumplenElDiaDelAniversario := false } := by decide
example : creditoVencidoSeisMeses.importeDeducible (euros 1000)
    { seisMesesSeCumplenElDiaDelAniversario := false } = 0 := by decide
example : (⟨0, true, false, false, false, false, false, false, false⟩ : CreditoPorInsolvencia).deterioroDeducible := by
  decide
example : (⟨0, false, true, false, false, false, false, false, false⟩ : CreditoPorInsolvencia).deterioroDeducible := by
  decide
example : (⟨0, false, false, true, false, false, false, false, false⟩ : CreditoPorInsolvencia).deterioroDeducible := by
  decide

/-- [LIS 13.1.a)] Superado el día del aniversario, el deterioro se deduce con las dos lecturas: el
crédito vencido hace siete meses no depende de la frontera. -/
example : (⟨7, false, false, false, false, false, false, false, false⟩ :
    CreditoPorInsolvencia).deterioroDeducible
      { seisMesesSeCumplenElDiaDelAniversario := false } := by decide

/-- [LIS 13.1] 1.º Los créditos adeudados por entidades de derecho público no son deducibles sin
procedimiento sobre su existencia o cuantía. -/
theorem credito_publico_sin_procedimiento_no_deducible (c : CreditoPorInsolvencia)
    (h1 : c.deudorEntidadDeDerechoPublico = true) (h2 : c.procedimientoSobreExistenciaOCuantia = false) :
    ¬ c.deterioroDeducible := by
  simp [CreditoPorInsolvencia.deterioroDeducible, CreditoPorInsolvencia.estaExcluido, h1, h2]

/-- [LIS 13.1] 1.º Con procedimiento sobre la existencia o cuantía del crédito público, la exclusión no
opera. -/
example : (⟨6, false, false, false, true, true, false, false, false⟩ :
    CreditoPorInsolvencia).deterioroDeducible := by decide

/-- [LIS 13.1] 2.º El crédito de una entidad vinculada no es deducible si no hay concurso con apertura
de la fase de liquidación. -/
theorem credito_vinculado_sin_liquidacion_no_deducible (c : CreditoPorInsolvencia)
    (h1 : c.deudorVinculado = true) (h2 : c.aperturaDeLaFaseDeLiquidacion = false) :
    ¬ c.deterioroDeducible := by
  simp [CreditoPorInsolvencia.deterioroDeducible, CreditoPorInsolvencia.estaExcluido, h1, h2]

/-- [LIS 13.1] 2.º El crédito de una vinculada sí es deducible si está en concurso y se ha abierto la
fase de liquidación. -/
example : (⟨6, true, false, false, false, false, true, true, false⟩ :
    CreditoPorInsolvencia).deterioroDeducible := by decide

/-- [LIS 13.1] 3.º Las estimaciones globales del riesgo de insolvencias no son deducibles, aunque
concurran las circunstancias. -/
theorem estimacion_global_no_deducible (c : CreditoPorInsolvencia)
    (h : c.estimacionGlobalDelRiesgo = true) : ¬ c.deterioroDeducible := by
  simp [CreditoPorInsolvencia.deterioroDeducible, CreditoPorInsolvencia.estaExcluido, h]

/-- [LIS 13.1] Sin ninguna de las cuatro circunstancias no hay deterioro deducible, aunque el crédito no
esté excluido. -/
theorem sin_circunstancia_no_hay_deterioro (c : CreditoPorInsolvencia)
    (h : ¬ c.concurreAlgunaCircunstancia) : ¬ c.deterioroDeducible := by
  simp [CreditoPorInsolvencia.deterioroDeducible, h]

/-- [LIS 13.2] Elemento patrimonial cuyo deterioro se registra. -/
inductive ElementoPatrimonial where
  /-- Inmovilizado material. -/
  | inmovilizadoMaterial
  /-- Inversiones inmobiliarias. -/
  | inversionesInmobiliarias
  /-- Inmovilizado intangible. -/
  | inmovilizadoIntangible
  /-- Fondo de comercio. -/
  | fondoDeComercio
  /-- Valores representativos de la participación en el capital o en los fondos propios de entidades. -/
  | valoresRepresentativosDeParticipacion
  /-- Valores representativos de deuda. -/
  | valoresRepresentativosDeDeuda
  deriving Repr, DecidableEq

/-- [LIS 13.2.b)] Situación de la participación cuyo deterioro se registra. -/
structure Participacion where
  /-- En el período en que se registra el deterioro no se cumple el requisito del art. 21.1.a). -/
  noCumpleElArt21_1_a : Bool
  /-- La entidad participada no es residente en territorio español. -/
  participadaNoResidente : Bool
  /-- En ese período se cumple el requisito del art. 21.1.b). -/
  cumpleElArt21_1_b : Bool
  /-- Las circunstancias se dan durante el año anterior al día de la transmisión o baja. -/
  circunstanciasEnElAnioAnteriorALaTransmision : Bool
  /-- El art. 20 permite deducir la pérdida. -/
  deducibleSegunElArt20 : Bool
  deriving Repr, DecidableEq

/-- [LIS 13.2.b) 1.ª y 2.ª] Concurren las circunstancias cuando no se cumple el art. 21.1.a) y, si la
participada no es residente, se cumple el art. 21.1.b). -/
def Participacion.concurrenLasCircunstancias (p : Participacion) : Prop :=
  p.noCumpleElArt21_1_a = true ∧ (p.participadaNoResidente = false ∨ p.cumpleElArt21_1_b = true)

instance (p : Participacion) : Decidable p.concurrenLasCircunstancias :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIS 13.2] No es deducible el deterioro del inmovilizado material, de las inversiones inmobiliarias,
del inmovilizado intangible —incluido el fondo de comercio—, de los valores representativos de deuda y el
de las participaciones en que concurren las circunstancias de la letra b), salvo que el art. 20 permita
la deducción y las circunstancias se den también en el año anterior a la transmisión o baja. -/
def deterioroNoDeducible (e : ElementoPatrimonial) (p : Participacion) : Prop :=
  e ≠ .valoresRepresentativosDeParticipacion ∨
    (p.concurrenLasCircunstancias ∧
      ¬ (p.circunstanciasEnElAnioAnteriorALaTransmision = true ∧ p.deducibleSegunElArt20 = true))

instance (e : ElementoPatrimonial) (p : Participacion) : Decidable (deterioroNoDeducible e p) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Una participación que cumple el art. 21.1.a) y se deduce por el art. 20. -/
def participacionConDerechoAlArt20 : Participacion :=
  ⟨false, false, false, false, true⟩

/-- Una participación en la que concurren las circunstancias del art. 13.2.b) y no hay derecho del
art. 20. -/
def participacionSinDerechoAlArt20 : Participacion :=
  ⟨true, false, false, false, false⟩

example : deterioroNoDeducible .inmovilizadoMaterial participacionConDerechoAlArt20 := by decide
example : deterioroNoDeducible .fondoDeComercio participacionConDerechoAlArt20 := by decide
example : deterioroNoDeducible .valoresRepresentativosDeDeuda participacionConDerechoAlArt20 := by
  decide
example : deterioroNoDeducible .valoresRepresentativosDeParticipacion
    participacionSinDerechoAlArt20 := by decide
example : ¬ deterioroNoDeducible .valoresRepresentativosDeParticipacion
    participacionConDerechoAlArt20 := by decide
example : ¬ deterioroNoDeducible .valoresRepresentativosDeParticipacion ⟨true, false, false, true, true⟩ := by
  decide

/-- [LIS 13.2.a)] El deterioro del inmovilizado material no es deducible, cualquiera que sea la
participación que se examine. -/
theorem deterioro_del_inmovilizado_no_deducible (p : Participacion) :
    deterioroNoDeducible .inmovilizadoMaterial p := Or.inl (by decide)

/-- [LIS 13.2.a)] El deterioro del fondo de comercio no es deducible. -/
theorem deterioro_del_fondo_de_comercio_no_deducible (p : Participacion) :
    deterioroNoDeducible .fondoDeComercio p := Or.inl (by decide)

/-- [LIS 13.2.c)] El deterioro de los valores representativos de deuda no es deducible. -/
theorem deterioro_de_valores_de_deuda_no_deducible (p : Participacion) :
    deterioroNoDeducible .valoresRepresentativosDeDeuda p := Or.inl (by decide)

/-- [LIS 13.2.b)] Si la participación cumple el art. 21.1.a) durante el período del deterioro, no
concurren las circunstancias y el deterioro no queda excluido por esta letra. -/
theorem participacion_que_cumple_el_art21_no_se_excluye (p : Participacion)
    (h : p.noCumpleElArt21_1_a = false) :
    ¬ deterioroNoDeducible .valoresRepresentativosDeParticipacion p := by
  simp [deterioroNoDeducible, Participacion.concurrenLasCircunstancias, h]

/-! ## Art. 14 — provisiones y otros gastos -/

/-- [LIS 14.1] Provisión o fondo interno para la cobertura de contingencias idénticas o análogas a las
de los planes y fondos de pensiones. -/
structure ProvisionDePensiones where
  /-- Importe de la provisión o fondo interno. -/
  importe : Centimos
  /-- Se han abonado las prestaciones. -/
  prestacionesAbonadas : Bool
  deriving Repr, DecidableEq

/-- [LIS 14.1] No es deducible la dotación; el gasto lo es en el período en que se abonan las
prestaciones. -/
def ProvisionDePensiones.importeDeducible (p : ProvisionDePensiones) : Centimos :=
  if p.prestacionesAbonadas = true then p.importe else 0

example : ProvisionDePensiones.importeDeducible ⟨euros 5000, false⟩ = 0 := by decide
example : ProvisionDePensiones.importeDeducible ⟨euros 5000, true⟩ = euros 5000 := by decide

/-- [LIS 14.1] La dotación a la provisión no se deduce hasta que se abonan las prestaciones. -/
theorem la_provision_de_pensiones_no_se_deduce_al_dotarse (importe : Centimos) :
    ProvisionDePensiones.importeDeducible ⟨importe, false⟩ = 0 := rfl

/-- [LIS 14.2] Requisitos de las contribuciones para la cobertura de contingencias análogas a las de los
planes de pensiones. -/
structure RequisitosDeContingenciasAnalogas where
  /-- Se imputan fiscalmente a las personas a quienes se vinculan las prestaciones. -/
  imputadasFiscalmenteALosBeneficiarios : Bool
  /-- Se transmite de forma irrevocable el derecho a la percepción de las prestaciones futuras. -/
  transmisionIrrevocableDelDerecho : Bool
  /-- Se transmite la titularidad y la gestión de los recursos. -/
  transmisionDeTitularidadYGestion : Bool
  deriving Repr, DecidableEq

/-- [LIS 14.2] Los tres requisitos han de cumplirse a la vez. -/
def RequisitosDeContingenciasAnalogas.seCumplen (r : RequisitosDeContingenciasAnalogas) : Prop :=
  r.imputadasFiscalmenteALosBeneficiarios = true ∧ r.transmisionIrrevocableDelDerecho = true ∧
    r.transmisionDeTitularidadYGestion = true

instance (r : RequisitosDeContingenciasAnalogas) : Decidable r.seCumplen :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LIS 14.2] Retribuciones a largo plazo al personal y contribuciones a sistemas de previsión. -/
inductive RetribucionALargoPlazo where
  /-- Sistema de aportación definida. -/
  | aportacionDefinida
  /-- Sistema de prestación definida. -/
  | prestacionDefinida
  /-- Contribución de los promotores de planes de pensiones. -/
  | planDePensiones
  /-- Contribución a planes de previsión social empresarial. -/
  | planDePrevisionSocialEmpresarial
  /-- Contribución para la cobertura de contingencias análogas. -/
  | contingenciasAnalogas
  /-- Contribución de las empresas promotoras de la Directiva 2003/41/CE. -/
  | empresaPromotoraDirectiva2003_41
  deriving Repr, DecidableEq

/-- [LIS 14.2] Las retribuciones a largo plazo por aportación o prestación definida no son deducibles;
sí lo son las contribuciones a planes de pensiones y a planes de previsión social empresarial y, con los
tres requisitos, las destinadas a contingencias análogas y las de las empresas promotoras de la
Directiva 2003/41/CE. -/
def deducibleRetribucionALargoPlazo (r : RetribucionALargoPlazo)
    (q : RequisitosDeContingenciasAnalogas) : Prop :=
  match r with
  | .aportacionDefinida => False
  | .prestacionDefinida => False
  | .planDePensiones => True
  | .planDePrevisionSocialEmpresarial => True
  | .contingenciasAnalogas => q.seCumplen
  | .empresaPromotoraDirectiva2003_41 => q.seCumplen

/-- [LIS 14.2] Interpretación: la excepción del párrafo segundo se aplica por el instrumento —plan de
pensiones o plan de previsión social empresarial— y no por el sistema de aportación o prestación definida,
de modo que una contribución a un plan de pensiones se deduce aunque el plan sea de prestación definida.
Caso: una contribución a un plan de pensiones de prestación definida se deduce; la misma retribución
prometida al margen de un plan, no.
Fuente: LIS art. 14.2, párrafos primero y segundo, texto consolidado BOE-A-2014-12328. -/
theorem la_contribucion_al_plan_se_deduce_aunque_sea_de_prestacion_definida
    (q : RequisitosDeContingenciasAnalogas) :
    deducibleRetribucionALargoPlazo .planDePensiones q ∧
      ¬ deducibleRetribucionALargoPlazo .prestacionDefinida q :=
  ⟨trivial, fun h => h⟩

instance (r : RetribucionALargoPlazo) (q : RequisitosDeContingenciasAnalogas) :
    Decidable (deducibleRetribucionALargoPlazo r q) := by
  cases r <;> simp only [deducibleRetribucionALargoPlazo] <;> infer_instance

/-- Los tres requisitos, cumplidos. -/
def requisitosCumplidos : RequisitosDeContingenciasAnalogas := ⟨true, true, true⟩

/-- Los tres requisitos, con la transmisión irrevocable incumplida. -/
def requisitosSinTransmisionIrrevocable : RequisitosDeContingenciasAnalogas := ⟨true, false, true⟩

example : deducibleRetribucionALargoPlazo .planDePensiones requisitosCumplidos := by decide
example : deducibleRetribucionALargoPlazo .planDePrevisionSocialEmpresarial
    requisitosSinTransmisionIrrevocable := by decide
example : ¬ deducibleRetribucionALargoPlazo .aportacionDefinida requisitosCumplidos := by decide
example : ¬ deducibleRetribucionALargoPlazo .prestacionDefinida requisitosCumplidos := by decide
example : deducibleRetribucionALargoPlazo .contingenciasAnalogas requisitosCumplidos := by decide
example : ¬ deducibleRetribucionALargoPlazo .contingenciasAnalogas
    requisitosSinTransmisionIrrevocable := by decide

/-- [LIS 14.2] Los planes de pensiones se deducen sin necesidad de los requisitos de las contingencias
análogas, que solo se exigen a estas y a las contribuciones de las empresas promotoras. -/
theorem el_plan_de_pensiones_no_exige_los_requisitos (q : RequisitosDeContingenciasAnalogas) :
    deducibleRetribucionALargoPlazo .planDePensiones q := trivial

/-- [LIS 14.2] Las retribuciones a largo plazo por aportación o prestación definida no son deducibles
con independencia de los requisitos. -/
theorem la_retribucion_definida_no_es_deducible (q : RequisitosDeContingenciasAnalogas) :
    ¬ deducibleRetribucionALargoPlazo .aportacionDefinida q := fun h => h

/-- [LIS 14.2] Sin la transmisión irrevocable del derecho, la contribución para contingencias análogas
no se deduce. -/
theorem contingencias_analogas_sin_transmision_no_deducible (r : RequisitosDeContingenciasAnalogas)
    (h : r.transmisionIrrevocableDelDerecho = false) :
    ¬ deducibleRetribucionALargoPlazo .contingenciasAnalogas r := by
  simp [deducibleRetribucionALargoPlazo, RequisitosDeContingenciasAnalogas.seCumplen, h]

/-- [LIS 14.3] Gastos asociados a provisiones que no son deducibles. -/
inductive GastoAsociadoAProvision where
  /-- Obligaciones implícitas o tácitas. -/
  | obligacionesImplicitasOTacitas
  /-- Costes de cumplimiento de contratos que exceden de los beneficios económicos esperados. -/
  | costesDeCumplimientoDeContratos
  /-- Reestructuraciones. -/
  | reestructuraciones
  /-- Riesgo de devoluciones de ventas. -/
  | riesgoDeDevolucionesDeVentas
  /-- Pagos basados en instrumentos de patrimonio satisfechos en efectivo. -/
  | pagosEnEfectivoConInstrumentosDePatrimonio
  deriving Repr, DecidableEq

/-- [LIS 14.3] Ninguno de estos gastos es deducible; las reestructuraciones solo lo serían si derivan de
obligaciones legales o contractuales y no meramente tácitas, que es la excepción que el texto excluye del
catálogo. -/
def deducibleGastoAsociadoAProvision : GastoAsociadoAProvision → Bool
  | _ => false

/-- [LIS 14.3.c)] Una reestructuración solo deja de estar excluida si se apoya en una obligación legal o
contractual y no meramente tácita. -/
def reestructuracionConObligacionLegalOContractual (obligacionLegalOContractualNoTacita : Bool) : Prop :=
  obligacionLegalOContractualNoTacita = true

instance (b : Bool) : Decidable (reestructuracionConObligacionLegalOContractual b) :=
  inferInstanceAs (Decidable (_ = _))

example : ¬ deducibleGastoAsociadoAProvision .obligacionesImplicitasOTacitas := by decide
example : ¬ deducibleGastoAsociadoAProvision .costesDeCumplimientoDeContratos := by decide
example : ¬ deducibleGastoAsociadoAProvision .riesgoDeDevolucionesDeVentas := by decide
example : ¬ deducibleGastoAsociadoAProvision .pagosEnEfectivoConInstrumentosDePatrimonio := by decide
example : reestructuracionConObligacionLegalOContractual true := by decide
example : ¬ reestructuracionConObligacionLegalOContractual false := by decide

/-- [LIS 14.3] Ningún gasto del catálogo es deducible por el apartado 3. -/
theorem ningun_gasto_asociado_es_deducible (g : GastoAsociadoAProvision) :
    deducibleGastoAsociadoAProvision g = false := by
  cases g <;> rfl

/-- [LIS 14.4] Gasto correspondiente a actuaciones medioambientales. -/
structure ActuacionMedioambiental where
  /-- Importe del gasto. -/
  importe : Centimos
  /-- Hay un plan formulado por el contribuyente y aceptado por la Administración tributaria. -/
  planAceptadoPorLaAdministracion : Bool
  deriving Repr, DecidableEq

/-- [LIS 14.4] El gasto es deducible cuando corresponde a un plan aceptado por la Administración. -/
def ActuacionMedioambiental.importeDeducible (a : ActuacionMedioambiental) : Centimos :=
  if a.planAceptadoPorLaAdministracion = true then a.importe else 0

example : ActuacionMedioambiental.importeDeducible ⟨euros 20000, true⟩ = euros 20000 := by decide
example : ActuacionMedioambiental.importeDeducible ⟨euros 20000, false⟩ = 0 := by decide

/-- [LIS 14.4] Sin plan aceptado no hay deducción por actuaciones medioambientales. -/
theorem sin_plan_no_hay_deduccion_medioambiental (importe : Centimos) :
    ActuacionMedioambiental.importeDeducible ⟨importe, false⟩ = 0 := rfl

/-- [LIS 14.5] Los gastos no deducibles de los tres apartados anteriores se integran en la base imponible
del período en que se aplique la provisión o se destine el gasto a su finalidad. -/
def gastoNoDeducibleQueSeIntegraAlAplicarseLaProvision (importe : Centimos) : Centimos :=
  importe

example : gastoNoDeducibleQueSeIntegraAlAplicarseLaProvision (euros 3000) = euros 3000 := rfl

/-- [LIS 14.6] Los pagos basados en instrumentos de patrimonio satisfechos mediante la entrega de los
mismos son deducibles cuando se produce la entrega. -/
def deduciblePagoConInstrumentosDePatrimonio (seEntreganLosInstrumentos : Bool) : Prop :=
  seEntreganLosInstrumentos = true

instance (b : Bool) : Decidable (deduciblePagoConInstrumentosDePatrimonio b) :=
  inferInstanceAs (Decidable (_ = _))

example : deduciblePagoConInstrumentosDePatrimonio true := by decide
example : ¬ deduciblePagoConInstrumentosDePatrimonio false := by decide

/-- [LIS 14.3.e)] [LIS 14.6] El pago en efectivo no es deducible y la entrega de los instrumentos sí. -/
theorem el_pago_en_efectivo_no_se_deduce_y_la_entrega_si :
    ¬ deduciblePagoConInstrumentosDePatrimonio false ∧
      deduciblePagoConInstrumentosDePatrimonio true := by
  decide

/-- [LIS 14.7] Provisiones técnicas de las entidades aseguradoras. -/
structure ProvisionTecnicaDeAseguradora where
  /-- Dotación a las provisiones técnicas. -/
  dotacion : Centimos
  /-- Cuantías mínimas establecidas por las normas aplicables. -/
  cuantiaMinimaLegal : Centimos
  /-- Dotación a la reserva de estabilización no integrada en la cuenta de pérdidas y ganancias. -/
  reservaDeEstabilizacionNoContabilizada : Centimos
  deriving Repr, DecidableEq

/-- [LIS 14.7] Las provisiones técnicas se deducen hasta la cuantía mínima legal. -/
def ProvisionTecnicaDeAseguradora.importeDeducible (p : ProvisionTecnicaDeAseguradora) : Centimos :=
  minCentimos p.dotacion p.cuantiaMinimaLegal

/-- [LIS 14.7] Con ese mismo límite, la dotación a la reserva de estabilización es deducible aunque no se
haya integrado en la cuenta de pérdidas y ganancias. -/
def ProvisionTecnicaDeAseguradora.reservaDeEstabilizacionDeducible
    (p : ProvisionTecnicaDeAseguradora) : Centimos :=
  minCentimos p.reservaDeEstabilizacionNoContabilizada p.cuantiaMinimaLegal

/-- [LIS 14.7] Cualquier aplicación de la reserva de estabilización se integra en la base imponible del
período en que se produzca. -/
def aplicacionDeLaReservaDeEstabilizacion (importeAplicado : Centimos) : Centimos :=
  importeAplicado

example : ProvisionTecnicaDeAseguradora.importeDeducible ⟨euros 50000, euros 40000, 0⟩ = euros 40000 := by
  decide
example : ProvisionTecnicaDeAseguradora.importeDeducible ⟨euros 30000, euros 40000, 0⟩ = euros 30000 := by
  decide
example : ProvisionTecnicaDeAseguradora.reservaDeEstabilizacionDeducible
    ⟨euros 50000, euros 40000, euros 10000⟩ = euros 10000 := by decide

/-- [LIS 14.7] La deducción de la provisión técnica no excede de la cuantía mínima legal. -/
theorem la_provision_tecnica_no_excede_el_minimo (p : ProvisionTecnicaDeAseguradora) :
    p.importeDeducible ≤ p.cuantiaMinimaLegal :=
  minCentimos_le_der _ _

/-- [LIS 14.7] Las correcciones por deterioro de primas o cuotas pendientes de cobro son incompatibles,
para los mismos saldos, con la dotación para la cobertura de posibles insolvencias de deudores. -/
def admiteDotacionPorInsolvencias (hayCorreccionPorDeterioroDePrimasOCuotas : Bool) : Prop :=
  hayCorreccionPorDeterioroDePrimasOCuotas = false

instance (b : Bool) : Decidable (admiteDotacionPorInsolvencias b) :=
  inferInstanceAs (Decidable (_ = _))

example : admiteDotacionPorInsolvencias false := by decide
example : ¬ admiteDotacionPorInsolvencias true := by decide

/-- [LIS 14.8] Fondo de provisiones técnicas de las sociedades de garantía recíproca. -/
structure FondoDeProvisionesDeSociedadDeGarantiaReciproca where
  /-- Dotación con cargo a la cuenta de pérdidas y ganancias. -/
  dotacion : Centimos
  /-- Cuantía mínima obligatoria del fondo. -/
  cuantiaMinimaObligatoria : Centimos
  deriving Repr, DecidableEq

/-- [LIS 14.8] La dotación es deducible hasta la cuantía mínima obligatoria y, por el exceso, en un 75
por ciento. -/
def FondoDeProvisionesDeSociedadDeGarantiaReciproca.importeDeducible
    (f : FondoDeProvisionesDeSociedadDeGarantiaReciproca) : Centimos :=
  if f.dotacion ≤ f.cuantiaMinimaObligatoria then f.dotacion
  else f.cuantiaMinimaObligatoria +
    aplicarPorcentaje (f.dotacion - f.cuantiaMinimaObligatoria) 75

example : FondoDeProvisionesDeSociedadDeGarantiaReciproca.importeDeducible
    ⟨euros 10000, euros 8000⟩ = euros 9500 := by decide
example : FondoDeProvisionesDeSociedadDeGarantiaReciproca.importeDeducible
    ⟨euros 6000, euros 8000⟩ = euros 6000 := by decide

/-- [LIS 14.8] Hasta la cuantía mínima obligatoria la dotación se deduce íntegra. -/
theorem el_fondo_hasta_el_minimo_se_deduce_entero (f : FondoDeProvisionesDeSociedadDeGarantiaReciproca)
    (h : f.dotacion ≤ f.cuantiaMinimaObligatoria) : f.importeDeducible = f.dotacion := by
  unfold FondoDeProvisionesDeSociedadDeGarantiaReciproca.importeDeducible
  exact ite_eq_left h

/-- [LIS 14.8] El exceso sobre la cuantía mínima solo se deduce en un 75 por ciento. -/
theorem el_exceso_del_fondo_se_deduce_al_setenta_y_cinco
    (f : FondoDeProvisionesDeSociedadDeGarantiaReciproca)
    (h : f.cuantiaMinimaObligatoria < f.dotacion) :
    f.importeDeducible = f.cuantiaMinimaObligatoria +
      aplicarPorcentaje (f.dotacion - f.cuantiaMinimaObligatoria) 75 := by
  unfold FondoDeProvisionesDeSociedadDeGarantiaReciproca.importeDeducible
  exact ite_eq_right (Nat.not_le.mpr h)

/-- [LIS 14.8] No se integran en la base imponible las subvenciones de las Administraciones públicas
destinadas al fondo de provisiones técnicas ni las rentas que deriven de ellas. -/
def subvencionAlFondoDeProvisionesSeIntegra (seDestinaAlFondoDeProvisionesTecnicas : Bool) : Prop :=
  seDestinaAlFondoDeProvisionesTecnicas = false

instance (b : Bool) : Decidable (subvencionAlFondoDeProvisionesSeIntegra b) :=
  inferInstanceAs (Decidable (_ = _))

example : ¬ subvencionAlFondoDeProvisionesSeIntegra true := by decide
example : subvencionAlFondoDeProvisionesSeIntegra false := by decide

/-- [LIS 14.9] Garantías de reparación y revisión: gastos y ventas con garantías del período y de los dos
anteriores, ventas con garantías vivas al cierre y saldo inicial de la provisión. -/
structure GarantiasDeReparacion where
  /-- Gastos realizados para hacer frente a las garantías del período y de los dos anteriores. -/
  gastosDeGarantias : Centimos
  /-- Ventas con garantías realizadas en el período y en los dos anteriores. -/
  ventasConGarantias : Centimos
  /-- Ventas con garantías vivas a la conclusión del período impositivo. -/
  ventasConGarantiasVivasAlCierre : Centimos
  /-- Saldo de la provisión al inicio del período impositivo. -/
  saldoInicialDeLaProvision : Centimos
  deriving Repr, DecidableEq

/-- [LIS 14.9] Porcentaje de los gastos de garantías sobre las ventas con garantías de los mismos
períodos, en puntos básicos. -/
def GarantiasDeReparacion.porcentaje (g : GarantiasDeReparacion) : PuntosBasicos :=
  if g.ventasConGarantias = 0 then 0 else g.gastosDeGarantias * 10000 / g.ventasConGarantias

/-- [LIS 14.9] Saldo máximo de la provisión: el porcentaje aplicado a las ventas con garantías vivas al
cierre. -/
def GarantiasDeReparacion.saldoMaximo (g : GarantiasDeReparacion) : Centimos :=
  aplicarPuntosBasicos g.ventasConGarantiasVivasAlCierre g.porcentaje

/-- [LIS 14.9] Dotación deducible del período: la necesaria para alcanzar el saldo máximo. -/
def GarantiasDeReparacion.dotacionDeducible (g : GarantiasDeReparacion) : Centimos :=
  restarTruncado g.saldoMaximo g.saldoInicialDeLaProvision

example : GarantiasDeReparacion.porcentaje ⟨euros 30000, euros 1000000, euros 200000, euros 0⟩
    = 300 := by decide
example : GarantiasDeReparacion.saldoMaximo ⟨euros 30000, euros 1000000, euros 200000, euros 0⟩
    = euros 6000 := by decide
example : GarantiasDeReparacion.dotacionDeducible ⟨euros 30000, euros 1000000, euros 200000, euros 2000⟩
    = euros 4000 := by decide
example : GarantiasDeReparacion.dotacionDeducible ⟨euros 30000, euros 1000000, euros 200000, euros 9000⟩
    = 0 := by decide

/-- [LIS 14.9] La dotación deducible no excede de la necesaria para alcanzar el saldo máximo. -/
theorem la_dotacion_de_garantias_no_excede_el_saldo_maximo (g : GarantiasDeReparacion) :
    g.dotacionDeducible ≤ g.saldoMaximo :=
  restarTruncado_le _ _

/-- [LIS 14.9] Con un saldo inicial igual o superior al máximo, no hay dotación deducible. -/
theorem sin_dotacion_si_el_saldo_ya_alcanza_el_maximo (g : GarantiasDeReparacion)
    (h : g.saldoMaximo ≤ g.saldoInicialDeLaProvision) : g.dotacionDeducible = 0 :=
  restarTruncado_eq_cero h

/-- [LIS 14.9] párrafo segundo: la misma regla se aplica a las dotaciones para la cobertura de gastos
accesorios por devoluciones de ventas. -/
def dotacionPorGastosAccesoriosDeDevolucion (g : GarantiasDeReparacion) : Centimos :=
  g.dotacionDeducible

example : dotacionPorGastosAccesoriosDeDevolucion
    ⟨euros 30000, euros 1000000, euros 200000, euros 2000⟩ = euros 4000 := by rfl

/-! ## Art. 15 — gastos no deducibles -/

/-- [LIS 15] Letras del artículo. -/
inductive Letra where
  /-- a) Retribución de los fondos propios. -/
  | a
  /-- b) Contabilización del Impuesto sobre Sociedades y del Impuesto Complementario. -/
  | b
  /-- c) Multas y sanciones penales y administrativas y recargos. -/
  | c
  /-- d) Pérdidas del juego. -/
  | d
  /-- e) Donativos y liberalidades. -/
  | e
  /-- f) Gastos de actuaciones contrarias al ordenamiento jurídico. -/
  | f
  /-- g) Gastos de servicios de operaciones con paraísos fiscales. -/
  | g
  /-- h) Gastos financieros derivados de deudas con entidades del grupo. -/
  | h
  /-- i) Gastos de extinción de la relación laboral o mercantil. -/
  | i
  /-- j) Derogada. -/
  | j
  /-- k) Pérdidas por deterioro de valores de participación. -/
  | k
  /-- l) Disminuciones de valor por valor razonable de esos valores. -/
  | l
  /-- m) Deuda tributaria del Impuesto sobre Transmisiones Patrimoniales, documentos notariales. -/
  | m
  /-- n) Gastos que sean objeto de la deducción del art. 38 bis. -/
  | n
  deriving Repr, DecidableEq

/-- [LIS 15.e)] Subtipos de la letra e), que el párrafo segundo y el tercero separan de los donativos y
liberalidades. -/
inductive SubletraE where
  /-- Donativo o liberalidad, no comprendido en las excepciones. -/
  | donativoOLiberalidad
  /-- Atención a clientes o proveedores, deducible con el límite del 1 por ciento. -/
  | atencionAClientesOProveedores
  /-- Gasto con arreglo a los usos y costumbres respecto al personal de la empresa. -/
  | usosYCostumbresConElPersonal
  /-- Gasto para promocionar, directa o indirectamente, la venta de bienes y la prestación de
  servicios. -/
  | promocionDeVentas
  /-- Gasto correlacionado con los ingresos. -/
  | correlacionadoConIngresos
  /-- Retribución a los administradores por funciones de alta dirección u otras derivadas de un contrato
  laboral con la entidad. -/
  | retribucionDeAdministradoresPorAltaDireccion
  deriving Repr, DecidableEq

/-- [LIS 15.k)] Pérdidas por deterioro de los valores representativos de la participación en el capital o
en los fondos propios. -/
structure DeterioroDeValoresDeParticipacion where
  /-- En el período en que se registra el deterioro se cumplen los requisitos del art. 21. -/
  cumpleLosRequisitosDelArt21 : Bool
  /-- La entidad participada no es residente en territorio español. -/
  participadaNoResidente : Bool
  /-- En ese período se cumple el requisito del art. 21.1.b). -/
  cumpleElArt21_1_b : Bool
  deriving Repr, DecidableEq

/-- [LIS 15.k)] El deterioro de los valores de participación no es deducible si se cumplen los requisitos
del art. 21 o si, siendo la participada no residente, no se cumple el art. 21.1.b). La letra solo excluye
cuando concurre alguna de esas circunstancias: fuera de ellas, la pérdida se rige por el art. 20 y no por
esta letra. -/
def DeterioroDeValoresDeParticipacion.noDeducible
    (d : DeterioroDeValoresDeParticipacion) : Prop :=
  d.cumpleLosRequisitosDelArt21 = true ∨
    (d.participadaNoResidente = true ∧ d.cumpleElArt21_1_b = false)

instance (d : DeterioroDeValoresDeParticipacion) : Decidable d.noDeducible :=
  inferInstanceAs (Decidable (_ ∨ _))

example : DeterioroDeValoresDeParticipacion.noDeducible ⟨true, false, false⟩ := by decide
example : DeterioroDeValoresDeParticipacion.noDeducible ⟨false, true, false⟩ := by decide
example : ¬ DeterioroDeValoresDeParticipacion.noDeducible ⟨false, true, true⟩ := by decide
example : ¬ DeterioroDeValoresDeParticipacion.noDeducible ⟨false, false, false⟩ := by decide

/-- [LIS 15.k) 1.º] Si se cumplen los requisitos del art. 21, el deterioro no se deduce. -/
theorem deterioro_de_participacion_que_cumple_el_art21_no_deducible
    (d : DeterioroDeValoresDeParticipacion) (h : d.cumpleLosRequisitosDelArt21 = true) :
    d.noDeducible := Or.inl h

/-- [LIS 15] Gasto cuya deducibilidad se decide. -/
structure Gasto where
  /-- Letra del artículo que se aplica. -/
  letra : Letra
  /-- Importe del gasto. -/
  importe : Centimos
  /-- [LIS 15.e)] Subtipo de la letra e), cuando se aplica. -/
  subletraE : SubletraE := .donativoOLiberalidad
  /-- [LIS 15.g)] El contribuyente prueba que el gasto devengado responde a una operación o transacción
  efectivamente realizada. -/
  operacionEfectivamenteRealizada : Bool := false
  /-- [LIS 15.h)] El contribuyente acredita que existen motivos económicos válidos para las
  operaciones. -/
  motivosEconomicosValidos : Bool := false
  /-- [LIS 15.i)] Importe establecido con carácter obligatorio en el Estatuto de los Trabajadores. -/
  importeObligatorioDelEstatuto : Centimos := 0
  /-- [LIS 15.i)] Importe del Estatuto para el despido improcedente, en los despidos colectivos por
  causas económicas, técnicas, organizativas, de producción o por fuerza mayor. -/
  importeImprocedenteDelEstatuto : Centimos := 0
  /-- [LIS 15.i)] El despido es colectivo del art. 51 del Estatuto o del art. 52.c) por esas causas. -/
  despidoColectivoPorCausasEconomicas : Bool := false
  /-- [LIS 15.k)] Circunstancias del deterioro de la participación; la letra solo excluye el gasto cuando
  alguna concurre. -/
  deterioroDeParticipacion : DeterioroDeValoresDeParticipacion := ⟨false, false, false⟩
  /-- [LIS 15.l)] Incremento de valor de valores homogéneos integrado previamente en la base
  imponible. -/
  incrementoDeValorPrevioIntegrado : Centimos := 0
  /-- [LIS 15.m)] El gasto es la deuda tributaria del Impuesto sobre Transmisiones Patrimoniales y Actos
  Jurídicos Documentados, documentos notariales, en los supuestos del párrafo segundo del art. 29 de su
  texto refundido. -/
  supuestoDelParrafoSegundoDelArt29DeItpAjd : Bool := false
  /-- [LIS 15.n)] El gasto es objeto de la deducción establecida en el art. 38 bis. -/
  objetoDeLaDeduccionDelArt38bis : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 15.e)] Límite de las atenciones a clientes o proveedores: el 1 por ciento del importe neto de la
cifra de negocios del período impositivo. -/
def limiteDeAtencionesAClientesOProveedores (cifraDeNegocios : Centimos) : Centimos :=
  aplicarPorcentaje cifraDeNegocios 1

/-- [LIS 15.e)] Importe deducible de los gastos de la letra e): el donativo y la liberalidad no se
deducen, la atención a clientes o proveedores se limita al 1 por ciento de la cifra de negocios y los
usos y costumbres con el personal, la promoción de ventas, los gastos correlacionados con ingresos y las
retribuciones a administradores por alta dirección quedan fuera de la letra. -/
def importeDeducibleLetraE (sub : SubletraE) (importe cifraDeNegocios : Centimos) : Centimos :=
  match sub with
  | .donativoOLiberalidad => 0
  | .atencionAClientesOProveedores =>
    minCentimos importe (limiteDeAtencionesAClientesOProveedores cifraDeNegocios)
  | .usosYCostumbresConElPersonal => importe
  | .promocionDeVentas => importe
  | .correlacionadoConIngresos => importe
  | .retribucionDeAdministradoresPorAltaDireccion => importe

/-- [LIS 15.i)] Límite de la deducción por extinción de la relación laboral, común o especial, o de la
relación mercantil del art. 17.2.e) de la Ley 35/2006: el mayor del millón de euros y del importe
obligatorio del Estatuto de los Trabajadores, que en los despidos colectivos por causas económicas,
técnicas, organizativas, de producción o fuerza mayor es el del despido improcedente. -/
def limiteDeExtincionDeLaRelacion (g : Gasto) : Centimos :=
  maxCentimos (euros 1000000)
    (if g.despidoColectivoPorCausasEconomicas = true then g.importeImprocedenteDelEstatuto
     else g.importeObligatorioDelEstatuto)

/-- [LIS 15] Importe fiscalmente deducible de un gasto: cero en las letras que no admiten excepción, la
regla propia en las que sí la admiten —incluidas las condiciones de las letras k), m) y n), que solo
excluyen el gasto cuando concurre el supuesto que cada una fija— y el importe íntegro en la letra j),
derogada, que ya no excluye ningún gasto ([LIS 15.j)]). Fuera de esas condiciones las letras k), m) y n)
no excluyen el gasto, sin que por ello se decida la deducción que en su caso corresponda por otras reglas
—los arts. 13.2 y 20 en el deterioro de participaciones—. -/
def importeDeducible (g : Gasto) (cifraDeNegocios : Centimos) : Centimos :=
  match g.letra with
  | .a => 0
  | .b => 0
  | .c => 0
  | .d => 0
  | .e => importeDeducibleLetraE g.subletraE g.importe cifraDeNegocios
  | .f => 0
  | .g => if g.operacionEfectivamenteRealizada = true then g.importe else 0
  | .h => if g.motivosEconomicosValidos = true then g.importe else 0
  | .i => minCentimos g.importe (limiteDeExtincionDeLaRelacion g)
  | .j => g.importe
  | .k => if g.deterioroDeParticipacion.noDeducible then 0 else g.importe
  | .l => if g.importe ≤ g.incrementoDeValorPrevioIntegrado then g.importe else 0
  | .m => if g.supuestoDelParrafoSegundoDelArt29DeItpAjd = true then 0 else g.importe
  | .n => if g.objetoDeLaDeduccionDelArt38bis = true then 0 else g.importe

/-- [LIS 15] Letras que no admiten ningún gasto deducible, cualquiera que sea el dato del gasto. Las
letras k), m) y n) no están en la lista porque el texto las condiciona: solo excluyen el gasto cuando
concurre el supuesto de cada una ([LIS 15.k)], [LIS 15.m)] y [LIS 15.n)]). -/
def noDeduciblePorSuLetra : Letra → Bool
  | .a | .b | .c | .d | .f => true
  | .e | .g | .h | .i | .j | .k | .l | .m | .n => false

example : importeDeducible { letra := .a, importe := euros 1000 } (euros 500000) = 0 := by decide
example : importeDeducible { letra := .b, importe := euros 1000 } (euros 500000) = 0 := by decide
example : importeDeducible { letra := .c, importe := euros 1000 } (euros 500000) = 0 := by decide
example : importeDeducible { letra := .d, importe := euros 1000 } (euros 500000) = 0 := by decide
example : importeDeducible { letra := .f, importe := euros 1000 } (euros 500000) = 0 := by decide
example : importeDeducible
    { letra := .m, importe := euros 1000, supuestoDelParrafoSegundoDelArt29DeItpAjd := true }
    (euros 500000) = 0 := by decide
example : importeDeducible
    { letra := .n, importe := euros 1000, objetoDeLaDeduccionDelArt38bis := true }
    (euros 500000) = 0 := by decide
example : importeDeducible { letra := .j, importe := euros 1000 } (euros 500000) = euros 1000 := by
  decide

/-- [LIS 15.m)] Fuera de los supuestos del párrafo segundo del art. 29 del texto refundido del Impuesto
sobre Transmisiones Patrimoniales, la letra m) no excluye el gasto. -/
example : importeDeducible { letra := .m, importe := euros 1000 } (euros 500000) = euros 1000 := by
  decide

/-- [LIS 15.n)] Un gasto amparado por la deducción del art. 38 bis no se deduce; uno que no lo esté no
queda excluido por esta letra. -/
example : importeDeducible { letra := .n, importe := euros 1000 } (euros 500000) = euros 1000 := by
  decide

/-- [LIS 15.k)] El deterioro de una participación que cumple el art. 21 no se deduce; el que no concurre
en ninguna de las circunstancias de la letra no queda excluido por ella. -/
example : importeDeducible
    { letra := .k, importe := euros 1000,
      deterioroDeParticipacion := ⟨true, false, false⟩ } (euros 500000) = 0 := by decide
example : importeDeducible { letra := .k, importe := euros 1000 } (euros 500000) = euros 1000 := by
  decide

/-- [LIS 15.e)] Una atención a clientes de 500 euros con una cifra de negocios de 1.000.000 se deduce
entera; la de 50.000 se limita a 10.000. -/
example : importeDeducible
    { letra := .e, subletraE := .atencionAClientesOProveedores, importe := euros 500 }
    (euros 1000000) = euros 500 := by decide
example : importeDeducible
    { letra := .e, subletraE := .atencionAClientesOProveedores, importe := euros 50000 }
    (euros 1000000) = euros 10000 := by decide
example : importeDeducible
    { letra := .e, subletraE := .donativoOLiberalidad, importe := euros 50000 }
    (euros 1000000) = 0 := by decide
example : importeDeducible
    { letra := .e, subletraE := .usosYCostumbresConElPersonal, importe := euros 50000 }
    (euros 1000000) = euros 50000 := by decide
example : importeDeducible
    { letra := .e, subletraE := .promocionDeVentas, importe := euros 50000 }
    (euros 1000000) = euros 50000 := by decide
example : importeDeducible
    { letra := .e, subletraE := .retribucionDeAdministradoresPorAltaDireccion, importe := euros 50000 }
    (euros 1000000) = euros 50000 := by decide

/-- [LIS 15] Los gastos de las letras que no admiten excepción —a), b), c), d) y f)— no son deducibles en
ningún importe: la hipótesis los separa de las letras k), m) y n), que solo excluyen el gasto cuando
concurre el supuesto que cada una fija. -/
theorem letra_sin_excepcion_no_deducible (g : Gasto) (cifra : Centimos)
    (h : noDeduciblePorSuLetra g.letra = true) : importeDeducible g cifra = 0 := by
  cases hletra : g.letra <;> simp_all [importeDeducible, noDeduciblePorSuLetra]

/-- [LIS 15.a)] Retribuciones que tienen la consideración de retribución de los fondos propios: la
correspondiente a los valores representativos del capital o de los fondos propios de entidades, con
independencia de su consideración contable, y la de los préstamos participativos otorgados por entidades
que formen parte del mismo grupo de sociedades del art. 42 del Código de Comercio. -/
inductive RetribucionDeFondosPropios where
  /-- Valores representativos del capital o de los fondos propios de entidades. -/
  | valoresRepresentativosDelCapitalOFondosPropios
  /-- Préstamos participativos otorgados por entidades del mismo grupo. -/
  | prestamoParticipativoDeEntidadDelGrupo
  deriving Repr, DecidableEq

/-- [LIS 15.a)] Ninguna de las dos es gasto deducible, cualquiera que sea su consideración contable. -/
def noDeduciblePorRetribucionDeFondosPropios : RetribucionDeFondosPropios → Bool
  | _ => true

example : noDeduciblePorRetribucionDeFondosPropios
    .valoresRepresentativosDelCapitalOFondosPropios := by decide
example : noDeduciblePorRetribucionDeFondosPropios .prestamoParticipativoDeEntidadDelGrupo := by decide

/-- [LIS 15.a)] El préstamo participativo intragrupo es retribución de los fondos propios y no se deduce. -/
theorem el_prestamo_participativo_intragrupo_no_se_deduce :
    noDeduciblePorRetribucionDeFondosPropios .prestamoParticipativoDeEntidadDelGrupo = true := rfl

/-- [LIS 15.a)] La calificación contable no altera la regla: los valores representativos del capital
tampoco se deducen. -/
theorem los_valores_del_capital_no_se_deducen :
    noDeduciblePorRetribucionDeFondosPropios .valoresRepresentativosDelCapitalOFondosPropios = true := rfl

/-- [LIS 15.a)] La retribución de los fondos propios no es deducible. -/
theorem retribucion_de_fondos_propios_no_deducible (importe cifra : Centimos) :
    importeDeducible { letra := .a, importe := importe } cifra = 0 := rfl

/-- [LIS 15.c)] Partidas que la letra declara no deducibles. -/
inductive GastoDeLaLetraC where
  /-- Multa penal. -/
  | multaPenal
  /-- Sanción administrativa. -/
  | sancionAdministrativa
  /-- Recargo del período ejecutivo. -/
  | recargoDelPeriodoEjecutivo
  /-- Recargo por declaración extemporánea sin requerimiento previo. -/
  | recargoPorDeclaracionExtemporaneaSinRequerimientoPrevio
  deriving Repr, DecidableEq

/-- [LIS 15.c)] Las cuatro partidas no se deducen. -/
def noDeducibleDeLaLetraC : GastoDeLaLetraC → Bool
  | _ => true

example : noDeducibleDeLaLetraC .multaPenal := by decide
example : noDeducibleDeLaLetraC .sancionAdministrativa := by decide
example : noDeducibleDeLaLetraC .recargoDelPeriodoEjecutivo := by decide
example : noDeducibleDeLaLetraC .recargoPorDeclaracionExtemporaneaSinRequerimientoPrevio := by decide

/-- [LIS 15.c)] Las multas y sanciones penales y administrativas, los recargos del período ejecutivo y el
recargo por declaración extemporánea sin requerimiento previo no se deducen. -/
theorem multas_y_recargos_no_deducibles (importe cifra : Centimos) :
    importeDeducible { letra := .c, importe := importe } cifra = 0 := rfl

/-- [LIS 15.c)] El recargo del período ejecutivo no se deduce, aunque acceda a una deuda tributaria
deducible. -/
theorem el_recargo_del_periodo_ejecutivo_no_se_deduce :
    noDeducibleDeLaLetraC .recargoDelPeriodoEjecutivo = true := rfl

/-- [LIS 15.f)] Los gastos de actuaciones contrarias al ordenamiento jurídico no son deducibles. -/
theorem actuaciones_contrarias_al_ordenamiento_no_deducibles (importe cifra : Centimos) :
    importeDeducible { letra := .f, importe := importe } cifra = 0 := rfl

/-- [LIS 15.d)] Las pérdidas del juego no se deducen. -/
theorem perdidas_del_juego_no_deducibles (importe cifra : Centimos) :
    importeDeducible { letra := .d, importe := importe } cifra = 0 := rfl

/-- [LIS 15.e)] Las atenciones a clientes o proveedores se deducen con el límite del 1 por ciento del
importe neto de la cifra de negocios del período impositivo. -/
theorem atenciones_limitadas_al_uno_por_ciento (importe cifra : Centimos) :
    importeDeducibleLetraE .atencionAClientesOProveedores importe cifra ≤
      limiteDeAtencionesAClientesOProveedores cifra :=
  minCentimos_le_der _ _

/-- [LIS 15.e)] El donativo y la liberalidad no son deducibles en ningún caso. -/
theorem donativos_no_deducibles (importe cifra : Centimos) :
    importeDeducibleLetraE .donativoOLiberalidad importe cifra = 0 := rfl

/-- [LIS 15.g)] El gasto pagado a través de un paraíso fiscal no se deduce si el contribuyente no prueba
que responde a una operación efectivamente realizada. -/
theorem paraíso_fiscal_sin_prueba_no_deducible (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .g) (hp : g.operacionEfectivamenteRealizada = false) :
    importeDeducible g cifra = 0 := by
  simp [importeDeducible, hl, hp]

/-- [LIS 15.g)] La prueba de la operación efectivamente realizada levanta la no deducibilidad. -/
theorem paraíso_fiscal_con_prueba_deducible (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .g) (hp : g.operacionEfectivamenteRealizada = true) :
    importeDeducible g cifra = g.importe := by
  simp [importeDeducible, hl, hp]

/-- [LIS 15.h)] Los gastos financieros derivados de deudas con entidades del grupo destinadas a la
adquisición de participaciones no se deducen si no se acreditan motivos económicos válidos. -/
theorem gastos_financieros_intragrupo_sin_motivos_no_deducibles (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .h) (hm : g.motivosEconomicosValidos = false) : importeDeducible g cifra = 0 := by
  simp [importeDeducible, hl, hm]

/-- [LIS 15.h)] Acreditados los motivos económicos válidos, el gasto financiero intragrupo se deduce. -/
theorem gastos_financieros_intragrupo_con_motivos (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .h) (hm : g.motivosEconomicosValidos = true) :
    importeDeducible g cifra = g.importe := by
  simp [importeDeducible, hl, hm]

/-- [LIS 15.i)] La indemnización por extinción de la relación laboral se deduce hasta el mayor del millón
de euros y del importe obligatorio del Estatuto. -/
theorem extincion_limitada_al_mayor_del_millon_y_el_estatuto (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .i) : importeDeducible g cifra ≤ limiteDeExtincionDeLaRelacion g := by
  simp only [importeDeducible, hl]
  exact minCentimos_le_der _ _

/-- [LIS 15.i)] Con un importe obligatorio del Estatuto de 500.000 euros, el límite es el millón; el
exceso de la indemnización no se deduce. -/
example : importeDeducible
    { letra := .i, importe := euros 1500000, importeObligatorioDelEstatuto := euros 500000 }
    (euros 0) = euros 1000000 := by decide

/-- [LIS 15.i)] En un despido colectivo por causas económicas el límite es el importe del Estatuto para
el despido improcedente, si es mayor. -/
example : limiteDeExtincionDeLaRelacion
    { letra := .i, importe := euros 1500000, importeObligatorioDelEstatuto := euros 500000,
      despidoColectivoPorCausasEconomicas := true, importeImprocedenteDelEstatuto := euros 1800000 }
    = euros 1800000 := by decide
example : limiteDeExtincionDeLaRelacion
    { letra := .i, importe := euros 1500000, importeObligatorioDelEstatuto := euros 500000 }
    = euros 1000000 := by decide

/-- [LIS 15.i)] El límite nunca baja del millón de euros. -/
theorem el_limite_de_extincion_nunca_baja_del_millon (g : Gasto) :
    euros 1000000 ≤ limiteDeExtincionDeLaRelacion g :=
  le_maxCentimos_izq _ _

/-- [LIS 15.i)] Se computan las cantidades satisfechas por otras entidades del mismo grupo: el límite se
contrasta con la suma. -/
def importeComputableDeExtincion (importe cantidadSatisfechaPorOtrasEntidadesDelGrupo : Centimos) : Centimos :=
  importe + cantidadSatisfechaPorOtrasEntidadesDelGrupo

/-- [LIS 15.i)] Computar las cantidades satisfechas por otras entidades del grupo no amplía lo deducible:
cuando el importe propio ya alcanza el límite, la suma con lo del grupo se deduce hasta ese mismo límite
y no un céntimo más. -/
theorem el_grupo_no_amplia_la_deduccion (importe delGrupo limite : Centimos)
    (h : limite ≤ importe) :
    minCentimos (importeComputableDeExtincion importe delGrupo) limite = limite := by
  unfold importeComputableDeExtincion
  exact minCentimos_eq_derecha (Nat.le_trans h (Nat.le_add_right importe delGrupo))

/-- [LIS 15.l)] La disminución de valor por valor razonable de esos valores no se deduce salvo que se
haya integrado previamente un incremento de valor de valores homogéneos del mismo importe. -/
theorem disminucion_por_valor_razonable_limitada (g : Gasto) (cifra : Centimos) (hl : g.letra = .l)
    (h : g.incrementoDeValorPrevioIntegrado < g.importe) : importeDeducible g cifra = 0 := by
  simp only [importeDeducible, hl]
  rw [ite_eq_right (Nat.not_le.mpr h)]

/-- [LIS 15.l)] Con un incremento previo de valor del mismo importe, la disminución se deduce. -/
example : importeDeducible
    { letra := .l, importe := euros 2000, incrementoDeValorPrevioIntegrado := euros 2000 }
    (euros 0) = euros 2000 := by decide

/-- [LIS 15.b)] Contabilización del Impuesto sobre Sociedades y del Impuesto Complementario. -/
structure ContabilizacionDelImpuesto where
  /-- Cargo por el impuesto. -/
  cargo : Centimos
  /-- Abono por el impuesto. -/
  abono : Centimos
  deriving Repr, DecidableEq

/-- [LIS 15.b)] El cargo por el impuesto no es gasto deducible. -/
def ContabilizacionDelImpuesto.gastoDeducible (_c : ContabilizacionDelImpuesto) : Centimos :=
  0

/-- [LIS 15.b)] El abono por el impuesto no tiene la consideración de ingreso. -/
def ContabilizacionDelImpuesto.ingresoComputable (_c : ContabilizacionDelImpuesto) : Centimos :=
  0

example : ContabilizacionDelImpuesto.gastoDeducible ⟨euros 30000, euros 0⟩ = 0 := rfl
example : ContabilizacionDelImpuesto.ingresoComputable ⟨euros 0, euros 30000⟩ = 0 := rfl

/-- [LIS 15.b)] Ni el cargo es gasto ni el abono es ingreso. -/
theorem la_contabilizacion_del_impuesto_no_es_gasto_ni_ingreso (c : ContabilizacionDelImpuesto) :
    c.gastoDeducible = 0 ∧ c.ingresoComputable = 0 := ⟨rfl, rfl⟩

/-- [LIS 15.g)] párrafo segundo: las normas de transparencia fiscal internacional no se aplican a las
rentas correspondientes a los gastos calificados como fiscalmente no deducibles. -/
def aplicaTransparenciaFiscalInternacional (gastoEsNoDeducible : Bool) : Prop :=
  gastoEsNoDeducible = false

instance (b : Bool) : Decidable (aplicaTransparenciaFiscalInternacional b) :=
  inferInstanceAs (Decidable (_ = _))

example : ¬ aplicaTransparenciaFiscalInternacional true := by decide
example : aplicaTransparenciaFiscalInternacional false := by decide

/-- [LIS 15.k)] Concurriendo alguna de las circunstancias de la letra —cumplir el art. 21 o, siendo la
participada no residente, no cumplir su art. 21.1.b)— el deterioro de la participación no se deduce. -/
theorem deterioro_de_participacion_no_deducible (g : Gasto) (cifra : Centimos) (hl : g.letra = .k)
    (h : g.deterioroDeParticipacion.noDeducible) : importeDeducible g cifra = 0 := by
  simp [importeDeducible, hl, h]

/-- [LIS 15.k)] Sin ninguna de las circunstancias de la letra, el deterioro no queda excluido por ella:
la pérdida se rige por el art. 20. -/
theorem deterioro_fuera_de_las_circunstancias_no_excluido (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .k) (h : ¬ g.deterioroDeParticipacion.noDeducible) :
    importeDeducible g cifra = g.importe := by
  simp [importeDeducible, hl, h]

/-- [LIS 15.m)] La deuda tributaria del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados, modalidad de Actos Jurídicos Documentados, documentos notariales, en los supuestos del
párrafo segundo del art. 29 de su texto refundido, no es deducible. -/
theorem itp_ajd_documentos_notariales_no_deducible (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .m) (h : g.supuestoDelParrafoSegundoDelArt29DeItpAjd = true) :
    importeDeducible g cifra = 0 := by
  simp [importeDeducible, hl, h]

/-- [LIS 15.m)] El impuesto que no responde a los supuestos del párrafo segundo del art. 29 no queda
excluido por la letra m). -/
theorem itp_ajd_fuera_de_los_supuestos_del_art29_es_deducible (g : Gasto) (cifra : Centimos)
    (hl : g.letra = .m) (h : g.supuestoDelParrafoSegundoDelArt29DeItpAjd = false) :
    importeDeducible g cifra = g.importe := by
  simp [importeDeducible, hl, h]

/-- [LIS 15.n)] Los gastos que sean objeto de la deducción del art. 38 bis no son deducibles, incluidos
los de amortización de los activos cuya inversión generó el derecho a la deducción. -/
theorem gastos_del_art38bis_no_deducibles (g : Gasto) (cifra : Centimos) (hl : g.letra = .n)
    (h : g.objetoDeLaDeduccionDelArt38bis = true) : importeDeducible g cifra = 0 := by
  simp [importeDeducible, hl, h]

/-- [LIS 15.n)] Un gasto que no sea objeto de la deducción del art. 38 bis no queda excluido por la letra
n). -/
theorem gastos_fuera_del_art38bis_no_excluidos (g : Gasto) (cifra : Centimos) (hl : g.letra = .n)
    (h : g.objetoDeLaDeduccionDelArt38bis = false) : importeDeducible g cifra = g.importe := by
  simp [importeDeducible, hl, h]

/-! ## Art. 15 bis — asimetrías híbridas -/

/-- [LIS 15 bis 11] Un ingreso genera renta de doble inclusión cuando está sometido a tributación con
arreglo a esta ley y a la legislación del otro país o territorio. -/
def generaRentaDeDobleInclusion (sometidoALaLeyDelImpuesto sometidoALaDelOtroPais : Bool) : Prop :=
  sometidoALaLeyDelImpuesto = true ∧ sometidoALaDelOtroPais = true

instance (a b : Bool) : Decidable (generaRentaDeDobleInclusion a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : generaRentaDeDobleInclusion true true := by decide
example : ¬ generaRentaDeDobleInclusion true false := by decide

/-- [LIS 15 bis 1] Calificación fiscal en el otro país o territorio del gasto o de la operación. -/
inductive CalificacionEnElOtroPais where
  /-- El gasto genera un ingreso gravado. -/
  | ingresoGravado
  /-- El gasto no genera ningún ingreso. -/
  | sinIngreso
  /-- El gasto genera un ingreso exento. -/
  | ingresoExento
  /-- El gasto genera un ingreso sujeto a una reducción del tipo impositivo. -/
  | ingresoConReduccionDelTipo
  /-- El gasto genera un ingreso con una deducción o devolución de impuestos. -/
  | ingresoConDeduccionODevolucion
  /-- El gasto genera un ingreso con una deducción para evitar la doble imposición jurídica. -/
  | ingresoConDeduccionParaEvitarLaDobleImposicionJuridica
  deriving Repr, DecidableEq

/-- [LIS 15 bis 1] [LIS 15 bis 2] [LIS 15 bis 3] [LIS 15 bis 4] La asimetría se activa cuando la
calificación del otro país impide que se genere un ingreso, lo exime, lo reduce de tipo o permite una
deducción o devolución distinta de la deducción para evitar la doble imposición jurídica. -/
def activaLaAsimetria : CalificacionEnElOtroPais → Bool
  | .sinIngreso => true
  | .ingresoExento => true
  | .ingresoConReduccionDelTipo => true
  | .ingresoConDeduccionODevolucion => true
  | .ingresoGravado => false
  | .ingresoConDeduccionParaEvitarLaDobleImposicionJuridica => false

example : activaLaAsimetria .sinIngreso := by decide
example : activaLaAsimetria .ingresoExento := by decide
example : activaLaAsimetria .ingresoConReduccionDelTipo := by decide
example : activaLaAsimetria .ingresoConDeduccionODevolucion := by decide
example : ¬ activaLaAsimetria .ingresoGravado := by decide
example : ¬ activaLaAsimetria .ingresoConDeduccionParaEvitarLaDobleImposicionJuridica := by decide

/-- [LIS 15 bis 13] Vínculos que activan el artículo. -/
inductive Vinculacion where
  /-- Personas o entidades vinculadas de acuerdo con el art. 18. -/
  | articulo18
  /-- Participación de al menos el 25 por ciento en los derechos de voto o en los beneficios. -/
  | participacionDel25PorCiento
  /-- Actuación conjunta respecto de los derechos de voto o de la propiedad del capital. -/
  | actuacionConjunta
  /-- Influencia significativa en la gestión. -/
  | influenciaSignificativa
  /-- Ninguna relación de vinculación. -/
  | ninguna
  deriving Repr, DecidableEq

/-- [LIS 15 bis 13] Hay vinculación en los cuatro primeros supuestos y no en el último. -/
def Vinculacion.esVinculada : Vinculacion → Bool
  | .ninguna => false
  | _ => true

/-- [LIS 15 bis 13] b) La participación alcanza el umbral del 25 por ciento por los derechos de voto o por
el derecho a los beneficios. -/
def participacionDel25PorCiento (derechosDeVoto derechosSobreBeneficios : PuntosBasicos) : Prop :=
  2500 ≤ derechosDeVoto ∨ 2500 ≤ derechosSobreBeneficios

instance (a b : PuntosBasicos) : Decidable (participacionDel25PorCiento a b) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : participacionDel25PorCiento 2500 0 := by decide
example : participacionDel25PorCiento 0 2500 := by decide
example : ¬ participacionDel25PorCiento 2499 2499 := by decide

/-- [LIS 15 bis 14] Causas por las que no se aplica el artículo. -/
inductive ExclusionDelArt15bis where
  /-- El beneficiario está exento del Impuesto. -/
  | beneficiarioExentoDelImpuesto
  /-- La operación se basa en un instrumento o contrato financiero sujeto a un régimen tributario
  especial. -/
  | instrumentoOSujetoARegimenTributarioEspecial
  /-- La diferencia en el valor imputado se debe a diferencias de valoración, incluidas las de la
  normativa de operaciones vinculadas. -/
  | diferenciasDeValoracion
  deriving Repr, DecidableEq

/-- [LIS 15 bis] Operación con persona o entidad vinculada residente en otro país o territorio. -/
structure OperacionHibrida where
  /-- Calificación fiscal en el otro país del gasto o de la operación. -/
  calificacionEnElOtroPais : CalificacionEnElOtroPais
  /-- Vínculo entre las partes. -/
  vinculacion : Vinculacion := .articulo18
  /-- [LIS 15 bis 2] [LIS 15 bis 4] [LIS 15 bis 5] El gasto es además fiscalmente deducible en el otro
  país o territorio. -/
  tambienDeducibleEnElOtroPais : Bool := false
  /-- [LIS 15 bis 1] párrafo segundo: el ingreso se genera en un período que se inicia dentro de los doce
  meses siguientes a la conclusión del período del gasto. -/
  ingresoDentroDeDoceMeses : Bool := false
  /-- [LIS 15 bis 2] [LIS 15 bis 4] [LIS 15 bis 5] Parte del gasto que se compensa con ingresos que
  generan renta de doble inclusión. -/
  compensacionConRentaDeDobleInclusion : Centimos := 0
  /-- [LIS 15 bis 14] Causa de exclusión, si existe. -/
  exclusion : Option ExclusionDelArt15bis := none
  /-- [LIS 15 bis 9] La operación se realiza en el marco de un mecanismo estructurado. -/
  mecanismoEstructurado : Bool := false
  /-- [LIS 15 bis 10] El contribuyente es además residente fiscal en el otro país o territorio. -/
  dobleResidencia : Bool := false
  /-- [LIS 15 bis 10] El otro país es un Estado miembro de la Unión Europea con convenio que atribuye la
  residencia fiscal a España. -/
  estadoMiembroConConvenioDeDobleImposicion : Bool := false
  deriving Repr, DecidableEq

/-- [LIS 15 bis 1] [LIS 15 bis 2] [LIS 15 bis 3] [LIS 15 bis 4] [LIS 15 bis 5] El gasto no es deducible
cuando la calificación del otro país activa la asimetría o cuando es también deducible allí, siempre que
exista vinculación y no concurra una causa de exclusión del apartado 14. -/
def OperacionHibrida.esGastoNoDeducible (o : OperacionHibrida) : Prop :=
  o.exclusion = none ∧ o.vinculacion.esVinculada = true ∧
    (activaLaAsimetria o.calificacionEnElOtroPais = true ∨ o.tambienDeducibleEnElOtroPais = true)

instance (o : OperacionHibrida) : Decidable o.esGastoNoDeducible :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LIS 15 bis 2] [LIS 15 bis 4] [LIS 15 bis 5] Importe no deducible: el gasto en la parte que no se
compensa con ingresos que generan renta de doble inclusión. -/
def OperacionHibrida.importeNoDeducible (o : OperacionHibrida) (importe : Centimos) : Centimos :=
  if o.esGastoNoDeducible then restarTruncado importe o.compensacionConRentaDeDobleInclusion else 0

/-- [LIS 15 bis 1] párrafo segundo: si el ingreso se genera en un período que se inicia dentro de los doce
meses siguientes, el gasto se deduce en el período en que el ingreso se integra en la base imponible del
beneficiario. -/
def OperacionHibrida.seDeduceCuandoSeIntegraElIngreso (o : OperacionHibrida) : Prop :=
  o.ingresoDentroDeDoceMeses = true

instance (o : OperacionHibrida) : Decidable o.seDeduceCuandoSeIntegraElIngreso :=
  inferInstanceAs (Decidable (_ = _))

/-- [LIS 15 bis 2] [LIS 15 bis 4] [LIS 15 bis 5] Plazo durante el que pueden deducirse los importes no
deducidos: los tres años siguientes. -/
def plazoDeRecuperacionDeLaAsimetria : Nat :=
  3

/-- ¿Cae `actual` dentro de los tres años siguientes al período `origen`? -/
def DentroDelPlazoDeLaAsimetria (origen actual : Nat) : Prop :=
  origen < actual ∧ actual ≤ origen + plazoDeRecuperacionDeLaAsimetria

instance (origen actual : Nat) : Decidable (DentroDelPlazoDeLaAsimetria origen actual) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DentroDelPlazoDeLaAsimetria 2026 2029 := by decide
example : ¬ DentroDelPlazoDeLaAsimetria 2026 2030 := by decide
example : ¬ DentroDelPlazoDeLaAsimetria 2026 2026 := by decide

/-- Una operación de servicios con una vinculada residente en otro país que no genera ingreso allí. -/
def operacionSinIngresoEnElOtroPais : OperacionHibrida :=
  { calificacionEnElOtroPais := .sinIngreso }

/-- Una operación que genera un ingreso gravado en el otro país, sin deducción adicional allí. -/
def operacionConIngresoGravado : OperacionHibrida :=
  { calificacionEnElOtroPais := .ingresoGravado }

/-- Una operación con una entidad no vinculada que no genera ingreso en el otro país. -/
def operacionSinVinculacion : OperacionHibrida :=
  { calificacionEnElOtroPais := .sinIngreso
    vinculacion := .ninguna }

/-- Una operación que no genera ingreso en el otro país, pero cuyas diferencias son de valoración. -/
def operacionConDiferenciasDeValoracion : OperacionHibrida :=
  { calificacionEnElOtroPais := .sinIngreso
    exclusion := some ExclusionDelArt15bis.diferenciasDeValoracion }

/-- Una operación con ingreso gravado en el otro país que es además deducible allí. -/
def operacionTambienDeducibleEnElOtroPais : OperacionHibrida :=
  { calificacionEnElOtroPais := .ingresoGravado
    tambienDeducibleEnElOtroPais := true }

/-- Una operación que no genera ingreso en el otro país, es deducible allí y tiene 40 euros de renta de
doble inclusión que la compensan en parte. -/
def operacionConCompensacionParcial : OperacionHibrida :=
  { calificacionEnElOtroPais := .sinIngreso
    tambienDeducibleEnElOtroPais := true
    compensacionConRentaDeDobleInclusion := euros 4000 }

example : operacionSinIngresoEnElOtroPais.esGastoNoDeducible := by decide
example : operacionSinIngresoEnElOtroPais.importeNoDeducible (euros 10000) = euros 10000 := by decide
example : ¬ operacionConIngresoGravado.esGastoNoDeducible := by decide
example : ¬ operacionSinVinculacion.esGastoNoDeducible := by decide
example : ¬ operacionConDiferenciasDeValoracion.esGastoNoDeducible := by decide
example : operacionTambienDeducibleEnElOtroPais.esGastoNoDeducible := by decide
example : operacionConCompensacionParcial.importeNoDeducible (euros 10000) = euros 6000 := by decide

/-- [LIS 15 bis 1] Un ingreso gravado en el otro país, sin deducción adicional allí, no activa la
asimetría. -/
theorem ingreso_gravado_sin_deduccion_no_activa_la_asimetria (o : OperacionHibrida)
    (h1 : o.calificacionEnElOtroPais = .ingresoGravado) (h2 : o.tambienDeducibleEnElOtroPais = false) :
    ¬ o.esGastoNoDeducible := by
  simp [OperacionHibrida.esGastoNoDeducible, h1, h2, activaLaAsimetria]

/-- [LIS 15 bis 14] Con una causa de exclusión el artículo no se aplica. -/
theorem con_exclusion_no_hay_asimetria (o : OperacionHibrida) (h : o.exclusion ≠ none) :
    ¬ o.esGastoNoDeducible := by
  simp [OperacionHibrida.esGastoNoDeducible, h]

/-- [LIS 15 bis 13] Sin vinculación el artículo no se aplica, aunque la calificación del otro país active
la asimetría. -/
theorem sin_vinculacion_no_hay_asimetria (o : OperacionHibrida)
    (h : o.vinculacion = .ninguna) : ¬ o.esGastoNoDeducible := by
  simp [OperacionHibrida.esGastoNoDeducible, h, Vinculacion.esVinculada]

/-- [LIS 15 bis 2] La parte del gasto compensada con renta de doble inclusión no es no deducible. -/
theorem la_compensacion_reduce_el_importe_no_deducible (o : OperacionHibrida) (importe : Centimos)
    (h : o.esGastoNoDeducible) :
    o.importeNoDeducible importe = restarTruncado importe o.compensacionConRentaDeDobleInclusion := by
  simp [OperacionHibrida.importeNoDeducible, h]

/-- [LIS 15 bis 5] Operación con un establecimiento permanente del contribuyente o de una entidad
vinculada. -/
structure OperacionConEstablecimientoPermanente where
  /-- El gasto no genera un ingreso en el otro país o territorio por una diferencia de atribución, por no
  ser reconocido fiscalmente el establecimiento, por tratarse de gastos estimados internos o por ser
  también deducible allí. -/
  noGeneraIngresoEnElOtroPais : Bool
  /-- El gasto es asimismo fiscalmente deducible en el establecimiento permanente o en la entidad
  vinculada. -/
  tambienDeducibleEnElEstablecimiento : Bool
  /-- Parte compensada con ingresos del establecimiento o de la entidad vinculada que generan renta de
  doble inclusión. -/
  compensacionConRentaDeDobleInclusion : Centimos
  deriving Repr, DecidableEq

/-- [LIS 15 bis 5] a)–d) El gasto no es deducible cuando no genera ingreso en el otro país o cuando es
también deducible en el establecimiento permanente o en la entidad vinculada. -/
def OperacionConEstablecimientoPermanente.esGastoNoDeducible
    (o : OperacionConEstablecimientoPermanente) : Prop :=
  o.noGeneraIngresoEnElOtroPais = true ∨ o.tambienDeducibleEnElEstablecimiento = true

instance (o : OperacionConEstablecimientoPermanente) : Decidable o.esGastoNoDeducible :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LIS 15 bis 5] Importe no deducible en la parte no compensada con renta de doble inclusión. -/
def OperacionConEstablecimientoPermanente.importeNoDeducible
    (o : OperacionConEstablecimientoPermanente) (importe : Centimos) : Centimos :=
  if o.esGastoNoDeducible then restarTruncado importe o.compensacionConRentaDeDobleInclusion else 0

example : OperacionConEstablecimientoPermanente.importeNoDeducible
    ⟨true, false, 0⟩ (euros 8000) = euros 8000 := by decide
example : OperacionConEstablecimientoPermanente.importeNoDeducible
    ⟨true, false, euros 3000⟩ (euros 8000) = euros 5000 := by decide
example : OperacionConEstablecimientoPermanente.importeNoDeducible
    ⟨false, false, euros 3000⟩ (euros 8000) = 0 := by decide

/-- [LIS 15 bis 7] No son deducibles los gastos de una transacción con vinculadas que financien, directa o
indirectamente, gastos deducibles en operaciones que generen los efectos de una asimetría híbrida, salvo
que uno de los países afectados haya ajustado para evitar la deducción o para someter el ingreso a
tributación. -/
def gastoQueFinanciaUnaAsimetriaNoDeducible (financiaGastosDeduciblesDeUnaAsimetria : Bool)
    (algunPaisAjusto : Bool) : Prop :=
  financiaGastosDeduciblesDeUnaAsimetria = true ∧ algunPaisAjusto = false

instance (a b : Bool) : Decidable (gastoQueFinanciaUnaAsimetriaNoDeducible a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : gastoQueFinanciaUnaAsimetriaNoDeducible true false := by decide
example : ¬ gastoQueFinanciaUnaAsimetriaNoDeducible true true := by decide
example : ¬ gastoQueFinanciaUnaAsimetriaNoDeducible false false := by decide

/-- [LIS 15 bis 9] Mecanismo estructurado: acuerdo, negocio jurídico, esquema u operación en el que la
ventaja fiscal de la asimetría está cuantificada en sus condiciones o ha sido diseñado para producir esos
resultados, salvo que el contribuyente o su vinculada no hubieran podido conocerlos razonablemente y no
compartieran la ventaja. -/
def esMecanismoEstructurado (ventajaCuantificadaODiseniada : Bool)
    (conocimientoRazonableYVentajaCompartida : Bool) : Prop :=
  ventajaCuantificadaODiseniada = true ∧ conocimientoRazonableYVentajaCompartida = false

instance (a b : Bool) : Decidable (esMecanismoEstructurado a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : esMecanismoEstructurado true false := by decide
example : ¬ esMecanismoEstructurado true true := by decide
example : ¬ esMecanismoEstructurado false true := by decide

/-- [LIS 15 bis 10] Gasto o pérdida que resulta fiscalmente deducible en otro país en el que el
contribuyente es residente fiscal, en la parte que se compense con ingresos que no generan renta de doble
inclusión, salvo que el otro país sea un Estado miembro de la Unión Europea con convenio en el que se
considere residente en España. -/
def OperacionHibrida.noDeduciblePorDobleResidencia (o : OperacionHibrida) : Prop :=
  o.dobleResidencia = true ∧ o.estadoMiembroConConvenioDeDobleImposicion = false

instance (o : OperacionHibrida) : Decidable o.noDeduciblePorDobleResidencia :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un contribuyente residente fiscal en España y en el otro país, sin convenio de Estado miembro. -/
def operacionConDobleResidencia : OperacionHibrida :=
  { calificacionEnElOtroPais := .ingresoGravado
    dobleResidencia := true }

/-- El mismo contribuyente, residente también en un Estado miembro con convenio. -/
def operacionConDobleResidenciaEnEstadoMiembro : OperacionHibrida :=
  { calificacionEnElOtroPais := .ingresoGravado
    dobleResidencia := true
    estadoMiembroConConvenioDeDobleImposicion := true }

example : operacionConDobleResidencia.noDeduciblePorDobleResidencia := by decide
example : ¬ operacionConDobleResidenciaEnEstadoMiembro.noDeduciblePorDobleResidencia := by decide

/-- [LIS 15 bis 10] En un Estado miembro de la Unión Europea con convenio que atribuye la residencia a
España no se aplica la regla de la doble residencia. -/
theorem estado_miembro_con_convenio_excluye_la_doble_residencia (o : OperacionHibrida)
    (h : o.estadoMiembroConConvenioDeDobleImposicion = true) : ¬ o.noDeduciblePorDobleResidencia := by
  simp [OperacionHibrida.noDeduciblePorDobleResidencia, h]

/-- [LIS 15 bis 12] Entidad en régimen de atribución de rentas participada por entidades vinculadas
residentes en países que la califican como contribuyente por un impuesto personal sobre la renta. -/
structure EntidadEnRegimenDeAtribucion where
  /-- Participación de las entidades vinculadas en el capital, fondos propios, resultados o derechos de
  voto, en puntos básicos. -/
  participacionDeLasVinculadas : PuntosBasicos
  /-- Los partícipes son residentes en países o territorios que consideran a la entidad contribuyente por
  un impuesto personal sobre la renta. -/
  losParticipesLaConsideranContribuyente : Bool
  /-- Rentas obtenidas en territorio español sujetas y exentas en el Impuesto sobre la Renta de no
  Residentes. -/
  rentasEspanolasExentas : Centimos
  /-- Rentas de fuente extranjera no sujetas o exentas en el país de las entidades pagadoras. -/
  rentasExtranjerasNoSujetas : Centimos
  deriving Repr, DecidableEq

/-- [LIS 15 bis 12] La entidad tributa como contribuyente si los partícipes la califican como tal y su
participación es igual o superior al 50 por ciento. -/
def EntidadEnRegimenDeAtribucion.tributaComoContribuyente
    (e : EntidadEnRegimenDeAtribucion) : Prop :=
  e.losParticipesLaConsideranContribuyente = true ∧ 5000 ≤ e.participacionDeLasVinculadas

instance (e : EntidadEnRegimenDeAtribucion) : Decidable e.tributaComoContribuyente :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIS 15 bis 12] Rentas positivas por las que tributa la entidad: las españolas exentas en el Impuesto
sobre la Renta de no Residentes y las extranjeras no sujetas o exentas en el país pagador. -/
def EntidadEnRegimenDeAtribucion.rentasImputadas (e : EntidadEnRegimenDeAtribucion) : Centimos :=
  if e.tributaComoContribuyente then e.rentasEspanolasExentas + e.rentasExtranjerasNoSujetas else 0

example : EntidadEnRegimenDeAtribucion.rentasImputadas ⟨5000, true, euros 1000, euros 2000⟩
    = euros 3000 := by decide
example : EntidadEnRegimenDeAtribucion.rentasImputadas ⟨4999, true, euros 1000, euros 2000⟩
    = 0 := by decide
example : EntidadEnRegimenDeAtribucion.tributaComoContribuyente ⟨5000, true, 0, 0⟩ := by decide
example : ¬ EntidadEnRegimenDeAtribucion.tributaComoContribuyente ⟨4999, true, 0, 0⟩ := by decide
example : ¬ EntidadEnRegimenDeAtribucion.tributaComoContribuyente ⟨5000, false, 0, 0⟩ := by decide

/-- [LIS 15 bis 12] Por debajo del 50 por ciento de participación la entidad no tributa como
contribuyente. -/
theorem entidad_en_atribucion_bajo_el_cincuenta_por_ciento (p : PuntosBasicos) (b : Bool)
    (h : p < 5000) : ¬ EntidadEnRegimenDeAtribucion.tributaComoContribuyente ⟨p, b, 0, 0⟩ := by
  simp [EntidadEnRegimenDeAtribucion.tributaComoContribuyente, Nat.not_le.mpr h]

/-- [LIS 15 bis 8] Transferencia híbrida: operación relativa a la transferencia de un instrumento
financiero cuyo rendimiento subyacente se considera, a efectos fiscales, obtenido simultáneamente por más
de una de las partes. -/
def esTransferenciaHibrida (partesQueComputanElRendimiento : Nat) : Prop :=
  1 < partesQueComputanElRendimiento

instance (n : Nat) : Decidable (esTransferenciaHibrida n) :=
  Nat.decLt 1 n

example : esTransferenciaHibrida 2 := by decide
example : ¬ esTransferenciaHibrida 1 := by decide

/-! ## Art. 16 — limitación en la deducibilidad de gastos financieros -/

/-- [LIS 16.1] Gastos financieros netos del período impositivo. -/
structure GastosFinancierosNetos where
  /-- Gastos financieros devengados en el período. -/
  gastosFinancieros : Centimos
  /-- Gastos no deducibles de las letras g) y h) del art. 15 y del art. 15 bis. -/
  gastosNoDeduciblesDelArt15gYhYDelArt15bis : Centimos
  /-- Ingresos derivados de la cesión a terceros de capitales propios devengados en el período. -/
  ingresosPorCesionDeCapitalesPropios : Centimos
  deriving Repr, DecidableEq

/-- [LIS 16.1] Gastos financieros netos: el exceso de gastos financieros sobre los ingresos por cesión de
capitales propios, excluidos los gastos no deducibles de las letras g) y h) del art. 15 y del
art. 15 bis. -/
def GastosFinancierosNetos.netos (g : GastosFinancierosNetos) : Centimos :=
  restarTruncado (restarTruncado g.gastosFinancieros g.gastosNoDeduciblesDelArt15gYhYDelArt15bis)
    g.ingresosPorCesionDeCapitalesPropios

example : GastosFinancierosNetos.netos ⟨euros 100000, euros 0, euros 30000⟩ = euros 70000 := by decide
example : GastosFinancierosNetos.netos ⟨euros 100000, euros 20000, euros 30000⟩ = euros 50000 := by decide
example : GastosFinancierosNetos.netos ⟨euros 100000, euros 20000, euros 200000⟩ = 0 := by decide

/-- [LIS 16.1] Los gastos financieros netos nunca exceden de los gastos financieros. -/
theorem los_gastos_netos_no_exceden_los_gastos (g : GastosFinancierosNetos) :
    g.netos ≤ g.gastosFinancieros :=
  Nat.le_trans (restarTruncado_le _ _) (restarTruncado_le _ _)

/-- [LIS 16.1] Beneficio operativo: resultado de explotación con los ajustes del precepto. -/
structure BeneficioOperativo where
  /-- Resultado de explotación de la cuenta de pérdidas y ganancias. -/
  resultadoDeExplotacion : Saldo
  /-- Amortización del inmovilizado que se elimina, con su signo. -/
  amortizacionDelInmovilizado : Saldo := 0
  /-- Imputación de subvenciones de inmovilizado no financiero y otras, que se elimina. -/
  imputacionDeSubvenciones : Saldo := 0
  /-- Deterioro y resultado por enajenaciones de inmovilizado, que se elimina. -/
  deterioroYEnajenacionesDeInmovilizado : Saldo := 0
  /-- Ingresos financieros de participaciones de al menos el 5 por ciento, que se adicionan salvo en el
  supuesto del párrafo tercero, que recoge `dividendosQueSeAdicionan`. -/
  dividendosDeParticipacionesSignificativas : Centimos := 0
  /-- [LIS 16.1] párrafo tercero: la participación se adquirió con deudas cuyos gastos financieros no
  resultan deducibles por la letra h) del apartado 1 del art. 15, supuesto en que sus dividendos no se
  adicionan al beneficio operativo. -/
  participacionAdquiridaConDeudaConGastosNoDeduciblesPorEl15h : Bool := false
  /-- Rentas que no se hubieran integrado en la base imponible y que en ningún caso forman parte del
  beneficio operativo. -/
  rentasNoIntegradasEnLaBaseImponible : Saldo := 0
  deriving Repr, DecidableEq

/-- [LIS 16.1] Dividendos que se adicionan al resultado de explotación: los de participaciones de al
menos el 5 por ciento, salvo que la participación se haya adquirido con deudas cuyos gastos financieros no
sean deducibles por la letra h) del art. 15. -/
def BeneficioOperativo.dividendosQueSeAdicionan (b : BeneficioOperativo) : Centimos :=
  if b.participacionAdquiridaConDeudaConGastosNoDeduciblesPorEl15h = true then 0
  else b.dividendosDeParticipacionesSignificativas

/-- [LIS 16.1] Beneficio operativo: se eliminan la amortización del inmovilizado, la imputación de
subvenciones y el deterioro y resultado por enajenaciones de inmovilizado, se adicionan los dividendos de
participaciones de al menos el 5 por ciento que no procedan de una participación adquirida con deudas de
gastos no deducibles por el art. 15.h) y se descuentan las rentas no integradas en la base imponible. -/
def BeneficioOperativo.importe (b : BeneficioOperativo) : Saldo :=
  b.resultadoDeExplotacion - b.amortizacionDelInmovilizado - b.imputacionDeSubvenciones -
    b.deterioroYEnajenacionesDeInmovilizado + (b.dividendosQueSeAdicionan : Int) -
      b.rentasNoIntegradasEnLaBaseImponible

/-- [LIS 16.1] Beneficio operativo en céntimos, sin signo. -/
def BeneficioOperativo.importePositivo (b : BeneficioOperativo) : Centimos :=
  partePositiva b.importe

/-- Un resultado de explotación de 1.000.000 de céntimos con una amortización de -200.000, una imputación
de subvenciones de 50.000, un deterioro y resultado por enajenaciones de -30.000 y unos dividendos de
participaciones del 20 por ciento de 100.000: el beneficio operativo es 1.280.000 céntimos. -/
def beneficioOperativoEjemplo : BeneficioOperativo :=
  { resultadoDeExplotacion := 1000000
    amortizacionDelInmovilizado := -200000
    imputacionDeSubvenciones := 50000
    deterioroYEnajenacionesDeInmovilizado := -30000
    dividendosDeParticipacionesSignificativas := 100000 }

example : beneficioOperativoEjemplo.importe = 1280000 := by decide
example : beneficioOperativoEjemplo.importePositivo = 1280000 := by decide
example : ({ resultadoDeExplotacion := 1000000 } : BeneficioOperativo).importe = 1000000 := by decide
/-- El mismo resultado de explotación con 200.000 céntimos de rentas no integradas en la base. -/
def beneficioOperativoConRentasNoIntegradas : BeneficioOperativo :=
  { resultadoDeExplotacion := 1000000
    rentasNoIntegradasEnLaBaseImponible := 200000 }

example : beneficioOperativoConRentasNoIntegradas.importe = 800000 := by decide

/-- [LIS 16.1] párrafo tercero: un dividendo de 100.000 euros de una participación de al menos el 5 por
ciento adquirida con deudas cuyos gastos financieros no son deducibles por el art. 15.h). -/
def beneficioOperativoConParticipacionDeDeudaDel15h : BeneficioOperativo :=
  { resultadoDeExplotacion := 100000000
    dividendosDeParticipacionesSignificativas := euros 100000
    participacionAdquiridaConDeudaConGastosNoDeduciblesPorEl15h := true }

example : beneficioOperativoConParticipacionDeDeudaDel15h.importe = 100000000 := by decide
example : beneficioOperativoConParticipacionDeDeudaDel15h.importePositivo = 100000000 := by decide

/-- [LIS 16.1] párrafo tercero: el mismo dividendo sí se adiciona cuando la participación no se adquirió
con deudas de gastos no deducibles por el art. 15.h). -/
example : ({ beneficioOperativoConParticipacionDeDeudaDel15h with
    participacionAdquiridaConDeudaConGastosNoDeduciblesPorEl15h := false } :
      BeneficioOperativo).importe = 110000000 := by decide

/-- [LIS 16.1] Las rentas no integradas en la base imponible no forman parte del beneficio operativo. -/
theorem las_rentas_no_integradas_no_suman_beneficio_operativo (b : BeneficioOperativo) :
    ({ b with rentasNoIntegradasEnLaBaseImponible := 0 } : BeneficioOperativo).importe =
      b.importe + b.rentasNoIntegradasEnLaBaseImponible := by
  simp only [BeneficioOperativo.importe, Int.sub_zero]
  exact (Int.sub_add_cancel _ _).symm

/-- [LIS 16.1] Límite: el 30 por ciento del beneficio operativo del ejercicio. -/
def limitePorBeneficioOperativo (beneficioOperativo : Centimos) : Centimos :=
  aplicarPorcentaje beneficioOperativo 30

/-- [LIS 16.1] párrafo tercero: el dividendo de la participación adquirida con deudas cuyos gastos
financieros no son deducibles por el art. 15.h) no está en el beneficio operativo, de modo que el límite
no crece en los 30.000 euros que corresponderían a 100.000 euros de dividendo. -/
example : limitePorBeneficioOperativo
    beneficioOperativoConParticipacionDeDeudaDel15h.importePositivo = euros 300000 := by decide
example : limitePorBeneficioOperativo (euros 1100000) = euros 330000 := by decide

/-- [LIS 16.1] Importe que en todo caso es deducible: 1 millón de euros. -/
def umbralMinimoDeGastosFinancieros : Centimos :=
  euros 1000000

/-- [LIS 16.1] [LIS 16.4] Umbral del período impositivo: el millón de euros, prorrateado si el período
dura menos de un año. -/
def umbralMinimoDelPeriodo (diasDelPeriodo diasDelAnio : Nat) : Centimos :=
  if diasDelPeriodo < diasDelAnio then
    limiteProrrateado umbralMinimoDeGastosFinancieros diasDelPeriodo diasDelAnio
  else umbralMinimoDeGastosFinancieros

/-- [LIS 16.1] [LIS 16.2] Límite del ejercicio: el 30 por ciento del beneficio operativo más el margen no
consumido de los cinco años anteriores, con el suelo del millón de euros o, en la otra lectura, con el
millón sumado al 30 por ciento (`Criterios.umbralDelMillonSeSumaAlLimite`). -/
def limiteDelEjercicio (beneficioOperativo margenNoConsumido : Centimos)
    (diasDelPeriodo diasDelAnio : Nat) (c : Criterios := {}) : Centimos :=
  if c.umbralDelMillonSeSumaAlLimite = true then
    limitePorBeneficioOperativo beneficioOperativo + margenNoConsumido +
      umbralMinimoDelPeriodo diasDelPeriodo diasDelAnio
  else
    maxCentimos (limitePorBeneficioOperativo beneficioOperativo + margenNoConsumido)
      (umbralMinimoDelPeriodo diasDelPeriodo diasDelAnio)

/-- [LIS 16.1] Gastos financieros netos deducibles: los del período hasta el límite del ejercicio. -/
def GastosFinancierosNetos.deducibles (g : GastosFinancierosNetos) (beneficioOperativo margenNoConsumido : Centimos)
    (diasDelPeriodo diasDelAnio : Nat) (c : Criterios := {}) : Centimos :=
  minCentimos g.netos
    (limiteDelEjercicio beneficioOperativo margenNoConsumido diasDelPeriodo diasDelAnio c)

/-- [LIS 16.1] Gastos financieros netos que no han sido objeto de deducción, deducibles en los períodos
siguientes sin límite temporal. -/
def GastosFinancierosNetos.noDeducidos (g : GastosFinancierosNetos) (beneficioOperativo margenNoConsumido : Centimos)
    (diasDelPeriodo diasDelAnio : Nat) (c : Criterios := {}) : Centimos :=
  restarTruncado g.netos
    (g.deducibles beneficioOperativo margenNoConsumido diasDelPeriodo diasDelAnio c)

example : limiteDelEjercicio (euros 1000000) 0 365 365 = euros 1000000 := by decide
example : limiteDelEjercicio (euros 2000000) 0 365 365 = euros 1000000 := by decide
example : limiteDelEjercicio (euros 4000000) 0 365 365 = euros 1200000 := by decide
example : limiteDelEjercicio (euros 2000000) 0 365 365
    { umbralDelMillonSeSumaAlLimite := true } = euros 1600000 := by decide
example : umbralMinimoDelPeriodo 73 365 = euros 200000 := by decide
example : limiteDelEjercicio (euros 2000000) 0 73 365 = euros 600000 := by decide
example : limiteDelEjercicio (euros 2000000) 0 73 365
    { umbralDelMillonSeSumaAlLimite := true } = euros 800000 := by decide
example : (⟨euros 1500000, 0, 0⟩ : GastosFinancierosNetos).deducibles (euros 2000000) 0 365 365
    = euros 1000000 := by decide
example : (⟨euros 1500000, 0, 0⟩ : GastosFinancierosNetos).deducibles (euros 2000000) 0 365 365
    { umbralDelMillonSeSumaAlLimite := true } = euros 1500000 := by decide
example : (⟨euros 1500000, 0, 0⟩ : GastosFinancierosNetos).noDeducidos (euros 2000000) 0 365 365
    = euros 500000 := by decide

/-- [LIS 16.1] párrafo tercero: con un beneficio operativo de 5.000.000 de euros —suficiente para que el
30 por ciento supere el umbral del millón—, el dividendo de 100.000 euros de la participación adquirida con
deudas cuyos gastos financieros no son deducibles por el art. 15.h) no eleva el límite; el mismo dividendo
de una participación no financiada así lo eleva en 30.000 euros. -/
example : limiteDelEjercicio
    (({ resultadoDeExplotacion := 500000000,
        dividendosDeParticipacionesSignificativas := euros 100000,
        participacionAdquiridaConDeudaConGastosNoDeduciblesPorEl15h := true } :
      BeneficioOperativo).importePositivo) 0 365 365 = euros 1500000 := by decide
example : limiteDelEjercicio
    (({ resultadoDeExplotacion := 500000000,
        dividendosDeParticipacionesSignificativas := euros 100000 } :
      BeneficioOperativo).importePositivo) 0 365 365 = euros 1530000 := by decide

/-- [LIS 16.1] Los gastos financieros netos deducibles no exceden del límite del ejercicio. -/
theorem los_deducibles_no_exceden_el_limite (g : GastosFinancierosNetos) (b m : Centimos) (d a : Nat)
    (c : Criterios) : g.deducibles b m d a c ≤ limiteDelEjercicio b m d a c :=
  minCentimos_le_der _ _

/-- [LIS 16.1] Los gastos financieros netos deducibles no exceden de los gastos financieros netos. -/
theorem los_deducibles_no_exceden_los_netos (g : GastosFinancierosNetos) (b m : Centimos) (d a : Nat)
    (c : Criterios) : g.deducibles b m d a c ≤ g.netos :=
  minCentimos_le_izq _ _

/-- [LIS 16.1] En todo caso se deducen gastos financieros netos por el importe del umbral mínimo. -/
theorem el_umbral_minimo_se_deduce_siempre (g : GastosFinancierosNetos) (b m : Centimos) (d a : Nat)
    (h1 : umbralMinimoDelPeriodo d a ≤ g.netos)
    (h2 : umbralMinimoDelPeriodo d a ≤ limiteDelEjercicio b m d a) :
    umbralMinimoDelPeriodo d a ≤ g.deducibles b m d a := by
  unfold GastosFinancierosNetos.deducibles minCentimos
  split
  · next hle => exact h1
  · next hle => exact h2

/-- [LIS 16.1] El límite del ejercicio nunca baja del umbral mínimo del período. -/
theorem el_limite_nunca_baja_del_umbral (b m : Centimos) (d a : Nat) :
    umbralMinimoDelPeriodo d a ≤ limiteDelEjercicio b m d a := by
  unfold limiteDelEjercicio
  split
  · exact Nat.le_add_left _ _
  · exact le_maxCentimos_der _ _

/-- [LIS 16.1] El límite del ejercicio es al menos el 30 por ciento del beneficio operativo. -/
theorem el_limite_comprende_el_treinta_por_ciento (b m : Centimos) (d a : Nat) :
    limitePorBeneficioOperativo b + m ≤ limiteDelEjercicio b m d a { umbralDelMillonSeSumaAlLimite := true } := by
  unfold limiteDelEjercicio
  simp only
  exact Nat.le_add_right _ _

/-- [LIS 16.2] Margen de beneficio operativo no consumido: la diferencia entre el citado límite y los
gastos financieros netos del período impositivo. Cuando esos gastos no alcanzan el límite se deducen
íntegramente, de modo que restarle al límite los gastos netos deducibles equivale a restarle los gastos
netos del período; cuando lo alcanzan o lo superan, no queda margen.
Caso: con un límite de 1.200.000 céntimos y 900.000 de gastos financieros netos el margen es 300.000; con
1.200.000 de gastos, el margen es cero.
Fuente: LIS art. 16.2, texto consolidado BOE-A-2014-12328. -/
def margenNoConsumido (limiteDelEjercicio gastosFinancierosNetosDeducibles : Centimos) : Centimos :=
  restarTruncado limiteDelEjercicio gastosFinancierosNetosDeducibles

/-- [LIS 16.2] El margen no consumido se adiciona al límite de los cinco años inmediatos y sucesivos. -/
def plazoDeAdicionDelMargenNoConsumido : Nat :=
  5

/-- ¿Cae `actual` dentro de los cinco años siguientes al período `origen`? -/
def DentroDelPlazoDelMargenNoConsumido (origen actual : Nat) : Prop :=
  origen < actual ∧ actual ≤ origen + plazoDeAdicionDelMargenNoConsumido

instance (origen actual : Nat) : Decidable (DentroDelPlazoDelMargenNoConsumido origen actual) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : DentroDelPlazoDelMargenNoConsumido 2026 2031 := by decide
example : ¬ DentroDelPlazoDelMargenNoConsumido 2026 2032 := by decide
example : margenNoConsumido (euros 1200000) (euros 900000) = euros 300000 := by decide
example : margenNoConsumido (euros 900000) (euros 1200000) = 0 := by decide

/-- [LIS 16.2] El margen no consumido más los gastos deducibles reconstruyen el límite. -/
theorem el_margen_mas_los_gastos_igualan_el_limite (l g : Centimos) (h : g ≤ l) :
    margenNoConsumido l g + g = l :=
  Nat.sub_add_cancel h

/-- [LIS 16.2] Si los gastos financieros netos alcanzan el límite, no queda margen que adicionar. -/
theorem sin_margen_si_se_alcanza_el_limite (l g : Centimos) (h : l ≤ g) :
    margenNoConsumido l g = 0 :=
  restarTruncado_eq_cero h

/-- [LIS 16.3] Los gastos financieros netos imputados a los socios de las entidades que tributan con
arreglo al art. 43 se tienen en cuenta por aquellos a los efectos de este límite. -/
def gastosImputadosALosSocios (gastosFinancierosNetosImputados : Centimos) : Centimos :=
  gastosFinancierosNetosImputados

/-- [LIS 16.3] El socio computa los gastos que le imputa la entidad del art. 43 en su propio límite. -/
theorem el_socio_computa_los_gastos_imputados (g : Centimos) :
    gastosImputadosALosSocios g = g := rfl

/-- [LIS 16.4] El umbral del millón de euros se multiplica por la proporción existente entre la duración
del período impositivo y el año. -/
theorem el_umbral_se_prorratea (d a : Nat) (h : d < a) :
    umbralMinimoDelPeriodo d a = limiteProrrateado umbralMinimoDeGastosFinancieros d a := by
  unfold umbralMinimoDelPeriodo
  exact ite_eq_left h

/-- [LIS 16.5] Adquisición de participaciones en el capital o en los fondos propios financiada con
deuda. -/
structure AdquisicionApalancada where
  /-- Precio de adquisición de las participaciones. -/
  precioDeAdquisicion : Centimos
  /-- Deuda que financia la adquisición. -/
  deudaQueFinanciaLaAdquisicion : Centimos
  /-- Años transcurridos desde la adquisición; 0 es el período de la adquisición. -/
  aniosDesdeLaAdquisicion : Nat
  deriving Repr, DecidableEq

/-- [LIS 16.5] La adquisición puede financiarse con deuda, como máximo, en el 70 por ciento del precio. -/
def deudaInicialPermitida (precioDeAdquisicion : Centimos) : Centimos :=
  aplicarPorcentaje precioDeAdquisicion 70

/-- [LIS 16.5] La deuda debe llegar al 30 por ciento del precio de adquisición. -/
def deudaFinalPermitida (precioDeAdquisicion : Centimos) : Centimos :=
  aplicarPorcentaje precioDeAdquisicion 30

/-- [LIS 16.5] Reducción anual exigida: la parte proporcional correspondiente a cada uno de los ocho años
siguientes. -/
def reduccionAnualExigida (precioDeAdquisicion : Centimos) : Centimos :=
  restarTruncado (deudaInicialPermitida precioDeAdquisicion)
    (deudaFinalPermitida precioDeAdquisicion) / 8

/-- [LIS 16.5] Deuda máxima admitida al final de cada año desde la adquisición. -/
def deudaMaximaEnElAnio (precioDeAdquisicion : Centimos) (anio : Nat) : Centimos :=
  match anio with
  | 0 => deudaInicialPermitida precioDeAdquisicion
  | n =>
    if 8 ≤ n then deudaFinalPermitida precioDeAdquisicion
    else restarTruncado (deudaInicialPermitida precioDeAdquisicion)
      (reduccionAnualExigida precioDeAdquisicion * n)

/-- [LIS 16.5] El límite adicional del 30 por ciento del beneficio operativo de la adquirente se aplica
cuando la deuda supera la máxima admitida para el año. -/
def AdquisicionApalancada.limiteAdicionalAplica (a : AdquisicionApalancada) : Prop :=
  deudaMaximaEnElAnio a.precioDeAdquisicion a.aniosDesdeLaAdquisicion < a.deudaQueFinanciaLaAdquisicion

instance (a : AdquisicionApalancada) : Decidable a.limiteAdicionalAplica :=
  Nat.decLt _ _

/-- [LIS 16.5] Una adquisición de un millón de euros. -/
def adquisicionDeUnMillon (deuda : Centimos) (anio : Nat) : AdquisicionApalancada :=
  ⟨euros 1000000, deuda, anio⟩

example : deudaInicialPermitida (euros 1000000) = euros 700000 := by decide
example : deudaFinalPermitida (euros 1000000) = euros 300000 := by decide
example : reduccionAnualExigida (euros 1000000) = euros 50000 := by decide
example : ¬ (adquisicionDeUnMillon (euros 700000) 0).limiteAdicionalAplica := by decide
example : (adquisicionDeUnMillon (euros 700001) 0).limiteAdicionalAplica := by decide
example : ¬ (adquisicionDeUnMillon (euros 650000) 1).limiteAdicionalAplica := by decide
example : (adquisicionDeUnMillon (euros 660000) 1).limiteAdicionalAplica := by decide
example : ¬ (adquisicionDeUnMillon (euros 300000) 8).limiteAdicionalAplica := by decide
example : (adquisicionDeUnMillon (euros 700000) 8).limiteAdicionalAplica := by decide

/-- [LIS 16.5] Financiada la adquisición con deuda de hasta el 70 por ciento del precio, el límite
adicional no se aplica en el período de la adquisición. -/
theorem en_el_anio_de_la_adquisicion_hasta_el_setenta (p d : Centimos)
    (h : d ≤ deudaInicialPermitida p) : ¬ (⟨p, d, 0⟩ : AdquisicionApalancada).limiteAdicionalAplica :=
  Nat.not_lt.mpr h

/-- [LIS 16.5] A los ocho años la deuda ha de haber bajado al 30 por ciento del precio; si no, se aplica
el límite adicional. -/
theorem a_los_ocho_anios_la_deuda_baja_al_treinta (p d : Centimos)
    (h : deudaFinalPermitida p < d) : (⟨p, d, 8⟩ : AdquisicionApalancada).limiteAdicionalAplica := h

/-- [LIS 16.5] Límite adicional: el 30 por ciento del beneficio operativo de la propia entidad que realizó
la adquisición. -/
def limiteAdicionalDeLaAdquirente (beneficioOperativoDeLaAdquirente : Centimos) : Centimos :=
  aplicarPorcentaje beneficioOperativoDeLaAdquirente 30

/-- [LIS 16.5] Beneficio operativo computable por la adquirente: no incluye el de la entidad que se fusione
con ella en los cuatro años posteriores cuando la fusión no aplique el régimen especial del capítulo VII
del título VII. -/
def beneficioOperativoComputablePorLaAdquirente (beneficioOperativo beneficioDeLaFusionada : Centimos)
    (aniosDesdeLaAdquisicion : Nat) (laFusionAplicaElRegimenEspecial : Bool) : Centimos :=
  if aniosDesdeLaAdquisicion ≤ 4 ∧ laFusionAplicaElRegimenEspecial = false then beneficioOperativo
  else beneficioOperativo + beneficioDeLaFusionada

/-- [LIS 16.5] Durante los cuatro años posteriores, la fusión sin régimen especial no amplía el beneficio
operativo de la adquirente. -/
theorem la_fusion_sin_regimen_especial_no_amplia_el_beneficio (b f : Centimos) (a : Nat) (h : a ≤ 4) :
    beneficioOperativoComputablePorLaAdquirente b f a false = b := by
  simp [beneficioOperativoComputablePorLaAdquirente, h]

/-- [LIS 16.5] Con el régimen especial de las reestructuraciones, el beneficio de la fusionada sí se
computa. -/
theorem la_fusion_con_regimen_especial_si_amplia_el_beneficio (b f : Centimos) (a : Nat) :
    beneficioOperativoComputablePorLaAdquirente b f a true = b + f := by
  simp [beneficioOperativoComputablePorLaAdquirente]

/-- [LIS 16.6] Entidades a las que no se aplica la limitación. -/
inductive EntidadDelArt16 where
  /-- Entidad de crédito. -/
  | entidadDeCredito
  /-- Entidad aseguradora. -/
  | entidadAseguradora
  /-- Entidad cuyos derechos de voto corresponden íntegramente a entidades de crédito y cuya única
  actividad es la emisión y colocación de instrumentos financieros para reforzar el capital regulatorio y
  la financiación de aquellas. -/
  | entidadDeCapitalRegulatorio
  /-- Cualquier otra entidad. -/
  | otra
  deriving Repr, DecidableEq

/-- [LIS 16.6.a)] Las entidades de crédito, las aseguradoras y las entidades de capital regulatorio
reciben el tratamiento de aquellas. -/
def EntidadDelArt16.excluidaDeLaLimitacion : EntidadDelArt16 → Bool
  | .otra => false
  | _ => true

/-- [LIS 16.6] La limitación se aplica a las demás entidades y no se aplica en el período impositivo en
que se produzca la extinción, salvo que sea consecuencia de una operación de reestructuración. -/
def limitacionAplicable (e : EntidadDelArt16) (periodoDeExtincion esReestructuracion : Bool) : Prop :=
  e.excluidaDeLaLimitacion = false ∧ ¬ (periodoDeExtincion = true ∧ esReestructuracion = false)

instance (e : EntidadDelArt16) (a b : Bool) : Decidable (limitacionAplicable e a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : limitacionAplicable .otra false false := by decide
example : ¬ limitacionAplicable .entidadDeCredito false false := by decide
example : ¬ limitacionAplicable .entidadAseguradora false false := by decide
example : ¬ limitacionAplicable .entidadDeCapitalRegulatorio false false := by decide
example : ¬ limitacionAplicable .otra true false := by decide
example : limitacionAplicable .otra true true := by decide

/-- [LIS 16.6.a)] A las entidades de crédito y aseguradoras no se les aplica la limitación. -/
theorem entidad_de_credito_sin_limitacion (a b : Bool) :
    ¬ limitacionAplicable .entidadDeCredito a b := by
  simp [limitacionAplicable, EntidadDelArt16.excluidaDeLaLimitacion]

/-- [LIS 16.6.b)] En el período de extinción no hay limitación, salvo que sea una reestructuración. -/
theorem extincion_sin_limitacion (e : EntidadDelArt16) (h : e.excluidaDeLaLimitacion = false) :
    ¬ limitacionAplicable e true false := by
  simp [limitacionAplicable, h]

end LeyEspanola.IS.BaseImponibleYGastos
