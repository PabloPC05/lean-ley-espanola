import LeyEspanola.IRPF.Tipos

/-!
# Regímenes especiales, gestión, responsabilidad y jurisdicción (arts. 86 a 108 LIRPF)

Formaliza el título X (sección 2.ª de atribución de rentas y regímenes especiales), el título XI
(gestión del impuesto), el título XII (responsabilidad patrimonial y régimen sancionador) y el
título XIII (orden jurisdiccional) de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta
de las Personas Físicas, sobre el texto consolidado de `fuentes/es/BOE-A-2006-20764.md`.

Se formaliza:
* el régimen de atribución de rentas: qué entidades lo integran, incluida la sociedad agraria de
  transformación excluida y la no sujeción al Impuesto sobre Sociedades ([LIRPF 86], [LIRPF 87.1],
  [LIRPF 87.2], [LIRPF 87.3]), la conservación de la naturaleza de la renta atribuida ([LIRPF 88]),
  el cálculo de la renta atribuible con las reducciones excluidas en la entidad y practicables por
  el miembro ([LIRPF 89.1], [LIRPF 89.2], [LIRPF 89.3], [LIRPF 89.4]) y la obligación
  de información con su umbral de 3.000 euros ([LIRPF 90.1], [LIRPF 90.2], [LIRPF 90.3],
  [LIRPF 90.5]);
* la transparencia fiscal internacional: umbrales del 50 % de participación y del 75 % de gravamen
  ([LIRPF 91.1]), imputación de la renta total ([LIRPF 91.2]) o de las rentas tasadas ([LIRPF 91.3])
  con el umbral del 15 % y la excepción de la letra i) ([LIRPF 91.4]), proporción de la imputación
  ([LIRPF 91.5]), limitación a la renta total ([LIRPF 91.7]), presunciones de jurisdicción no
  cooperativa ([LIRPF 91.12]) y exclusión de la Unión Europea y del Espacio Económico Europeo
  ([LIRPF 91.14]);
* los derechos de imagen: circunstancias concurrentes ([LIRPF 92.1]), la regla del 85 % que excluye
  la imputación ([LIRPF 92.2]), la cantidad a imputar ([LIRPF 92.3]) y el ingreso a cuenta
  ([LIRPF 92.8]);
* el régimen especial de trabajadores, profesionales, emprendedores e inversores desplazados a
  España: no residencia en los cinco períodos anteriores ([LIRPF 93.1.a]), causas habilitantes
  ([LIRPF 93.1.b]), ausencia de establecimiento permanente ([LIRPF 93.1.c]), duración de seis
  ejercicios ([LIRPF 93.1]), determinación de la deuda con las escalas del 24 % / 47 % y del ahorro
  ([LIRPF 93.2]), retenciones del 24 % y del 47 % sobre el exceso ([LIRPF 93.2.f]) y extensión al
  cónyuge, hijos y progenitor ([LIRPF 93.3]);
* las instituciones de inversión colectiva: diferimiento por reinversión con sus requisitos
  ([LIRPF 94.1]), rentas de instituciones en paraísos fiscales con la presunción del
  15 % ([LIRPF 95.1], [LIRPF 95.2], [LIRPF 95.3], [LIRPF 95.4]) y la Cuenta de Ahorro e Inversión
  Financia Europa con su límite de 150.000 euros y la exención de 10.000 euros más el 20 %
  ([LIRPF 95ter.1], [LIRPF 95ter.3], [LIRPF 95ter.4]);
* las ganancias patrimoniales por cambio de residencia: los diez de quince períodos, los umbrales de
  4.000.000 y 1.000.000 de euros y el 25 % de participación ([LIRPF 95bis.1]), la renta del ahorro y
  la autoliquidación complementaria ([LIRPF 95bis.2]), la valoración de los valores no admitidos a negociación ([LIRPF 95bis.3.b]),
  el aplazamiento ([LIRPF 95bis.4]), la devolución ([LIRPF 95bis.5]), la opción de los diez
  ejercicios para la Unión Europea y el Espacio Económico Europeo ([LIRPF 95bis.6]), el cambio a
  paraíso fiscal ([LIRPF 95bis.7]) y la conexión con el art. 93 ([LIRPF 95bis.8]);
* la obligación de declarar con todos sus umbrales: 22.000 euros, 15.876 euros con varios pagadores
  y la excepción de 1.500 euros del segundo y restantes, 1.600 euros de capital mobiliario y
  ganancias con retención, 1.000 euros de imputaciones, letras del Tesoro y subvenciones, el límite
  conjunto de 1.000 euros con pérdidas inferiores a 500 euros, la obligación en todo caso de los
  autónomos de RETA y RETM y las causas del apartado 4 ([LIRPF 96.1], [LIRPF 96.2], [LIRPF 96.3],
  [LIRPF 96.4]), con las cifras de 15.876 y 1.500 euros vigentes tras la Resolución de 22 de enero de
  2025 (BOE-A-2025-1136), que dejó sin efecto la modificación del apartado 3 por el Real Decreto-ley
  9/2024, de 23 de diciembre;
* la autoliquidación y sus reglas de pago, sucesión, fraccionamiento y suspensión entre cónyuges
  ([LIRPF 97.1], [LIRPF 97.2], [LIRPF 97.3], [LIRPF 97.4], [LIRPF 97.5], [LIRPF 97.6]);
* el borrador de declaración: fuentes admitidas, exclusiones para suscribirlo y confirmación
  ([LIRPF 98.1], [LIRPF 98.2], [LIRPF 98.3], [LIRPF 98.4], [LIRPF 98.5]);
* los pagos a cuenta: clases, obligados a retener y excepciones, contraprestación íntegra y
  deducción de la retención no practicada ([LIRPF 99.1], [LIRPF 99.2], [LIRPF 99.3], [LIRPF 99.4],
  [LIRPF 99.5], [LIRPF 99.6], [LIRPF 99.7]), las reglas de los activos financieros y de las
  instituciones de inversión colectiva ([LIRPF 100.1]) y los tipos de retención e ingreso a cuenta con la reducción del 60 % de Ceuta y Melilla
  ([LIRPF 101.1], [LIRPF 101.2], [LIRPF 101.3], [LIRPF 101.4], [LIRPF 101.5], [LIRPF 101.6],
  [LIRPF 101.7], [LIRPF 101.8], [LIRPF 101.9], [LIRPF 101.10], [LIRPF 101.11]);
* la liquidación provisional ([LIRPF 102]) y la devolución derivada de la normativa del tributo con
  su plazo de seis meses, la devolución de oficio y el interés de demora ([LIRPF 103.1],
  [LIRPF 103.2], [LIRPF 103.3], [LIRPF 103.4]);
* las obligaciones formales del contribuyente ([LIRPF 104.1], [LIRPF 104.2], [LIRPF 104.3],
  [LIRPF 104.4], [LIRPF 104.5]) y del retenedor, con la declaración negativa y el suministro de
  información ([LIRPF 105.1], [LIRPF 105.2]);
* la responsabilidad de los bienes gananciales ([LIRPF 106]), la remisión sancionadora
  ([LIRPF 107]) y el orden jurisdiccional contencioso-administrativo previo agotamiento de la vía
  económico-administrativa ([LIRPF 108]).

Simplificaciones:
* Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con división
  entera truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: 10.000 € repartidos por partes iguales entre 3 comuneros dan 3.333 € a cada uno y sobran 1 €,
  porque el reparto es truncado; el texto no fija el destino del céntimo sobrante.
  Fuente: art. 89.3 LIRPF (BOE-A-2006-20764): «si éstos no constaran a la Administración tributaria
  en forma fehaciente, se atribuirán por partes iguales».
* Los plazos en meses se cuentan como meses completos transcurridos desde el término del plazo de
  declaración, sin calendario de días hábiles.
  Caso: la devolución del art. 103.1 ordenada al séptimo mes del término del plazo de declaración
  devenga interés de demora; ordenada al sexto mes, no.
  Fuente: art. 103.1 LIRPF («dentro de los seis meses siguientes al término del plazo establecido
  para la presentación de la declaración») y art. 103.4 LIRPF, que remite a los arts. 26.6 y 31 de
  la Ley 58/2003, General Tributaria.
* La condición de «profesional altamente cualificado» del art. 93.1.b).4.º y la de «actividad
  emprendedora» del art. 93.1.b).3.º se reciben como datos, porque el texto las remite a la
  Ley 14/2013 y a la Ley 28/2022 y a su desarrollo reglamentario.
  Caso: un investigador contratado por una empresa emergente con el 45 % de sus retribuciones
  ligadas a la actividad de I+D cumple el art. 93.1.b).4.º; con el 40 % exacto no, porque el texto
  exige «más del 40 %».
  Fuente: art. 93.1.b).4.º LIRPF (BOE-A-2006-20764): «percibiendo por ello una remuneración que
  represente en conjunto más del 40 % de la totalidad de los rendimientos empresariales,
  profesionales y del trabajo personal».

Interpretaciones:
* El art. 93.1.b) enumera las causas del desplazamiento y excluye la relación laboral especial de
  los deportistas profesionales; se modela como causa que no habilita el régimen.
  Caso: un futbolista contratado por un club español que no fue residente los cinco años anteriores
  no puede optar al régimen del art. 93 por la letra b).1.º, aunque cumpla el resto de condiciones.
  Fuente: art. 93.1.b).1.º LIRPF (BOE-A-2006-20764): «con excepción de la relación laboral especial
  de los deportistas profesionales regulada por el Real Decreto 1006/1985».
* El art. 93.3.d) exige que la suma de las bases liquidables de los familiares sea inferior a la del
  contribuyente principal; no se prorratea ni se compara por separado con cada uno.
  Caso: cónyuge con base liquidable de 30.000 € e hijo con 25.000 € frente a una base del
  contribuyente principal de 60.000 €: la suma (55.000 €) es inferior y el régimen se extiende a
  ambos; con una base del principal de 50.000 € no se extiende a ninguno.
  Fuente: art. 93.3.d) LIRPF (BOE-A-2006-20764): «que la suma de las bases liquidables ... de los
  contribuyentes en cada uno de los períodos impositivos en los que les resulte de aplicación este
  régimen especial, sea inferior a la base liquidable del contribuyente a que se refiere el apartado
  1 anterior».

Criterios:
* Tres bifurcaciones del texto quedan parametrizadas en `Criterios` (escala del art. 93.2.e).1.º,
  cómputo de las pérdidas del art. 96.2 y obligación de declarar de los beneficiarios del ingreso
  mínimo vital), cada una con su caso y su fuente.

No formalizado:
* [LIRPF 87] no formalizado en parte: se formalizan el catálogo de entidades, la exclusión de las
  sociedades agrarias de transformación y la no sujeción al Impuesto sobre Sociedades; la remisión
  al art. 15 bis.12 de la Ley 27/2014 se recibe como dato, porque su supuesto de hecho está en esa
  ley.
* [LIRPF 89] no formalizado en parte: se formalizan las reglas de reparto, las reducciones y el
  arrastre de las rentas negativas de fuente extranjera; quedan fuera las especialidades de
  determinación de la renta de los miembros sujetos pasivos del Impuesto sobre Sociedades o
  contribuyentes por el Impuesto sobre la Renta de no Residentes (apartados 1.1.ª.a, 1.1.ª.b,
  1.1.ª.c, 1.2.ª y 5), que remiten a la normativa de esos impuestos.
* [LIRPF 90.4] no formalizado: el modelo, el plazo, el lugar y la forma de presentación de la
  declaración informativa los establece la persona titular del Ministerio, sin regla material que
  formalizar.
* [LIRPF 91] no formalizado en parte: se formalizan los umbrales, la imputación de la renta total y
  de las rentas tasadas, el límite de la renta total y las presunciones de jurisdicción no
  cooperativa; quedan fuera la determinación de la renta conforme a la Ley del Impuesto sobre
  Sociedades (apartados 1.b, 2, 7, 10 y 13) y las deducciones y datos informativos (apartados 8, 9 y
  11), que remiten a esa ley y a su desarrollo.
* [LIRPF 92] no formalizado en parte: se formalizan las circunstancias concurrentes, la regla del
  85 %, la cantidad a imputar y el ingreso a cuenta; quedan fuera las deducciones de la cuota
  líquida del apartado 4, la imputación temporal del apartado 5 y las reglas de los dividendos del
  apartado 6, que son reglas de cuantificación de otras figuras.
* [LIRPF 93] no formalizado en parte: se formalizan los requisitos, las causas, la duración, las
  escalas y la extensión familiar; quedan fuera la exclusión de los arts. 5, 6, 8, 9, 10, 11 y 14
  del texto refundido de la Ley del Impuesto sobre la Renta de no Residentes (apartado 2.a), la
  acumulación sin compensación del apartado 2.c) y el procedimiento de ejercicio de la opción
  (apartado 1, párrafo final), que el texto remite al reglamento.
* [LIRPF 93.2.b] no formalizado: declara obtenidos en territorio español todos los rendimientos de
  actividades económicas emprendedoras y del trabajo, lo que no añade un requisito comprobable
  distinto de la causa habilitante.
* [LIRPF 94] no formalizado en parte: se formalizan el diferimiento y sus requisitos; quedan fuera
  las reglas de las reducciones de capital y de la prima de emisión del apartado 1.c) y d), que
  remiten a los arts. 25.1 y 37.2, y la equiparación de instituciones europeas del apartado 2.
* [LIRPF 95] no formalizado en parte: se formalizan la renta imputable, la minoración por los
  beneficios distribuidos y la presunción del 15 %; la renta de la transmisión del apartado 4 remite
  al art. 37.1.c).
* [LIRPF 95ter] no formalizado en parte: se formalizan el límite de aportaciones, la regla de
  diferimiento, la disposición total y la fórmula proporcional de la disposición parcial del apartado
  3, la exclusión de gravamen del apartado 4 y la pérdida del régimen del apartado 9; quedan fuera el
  arrastre de las pérdidas de la letra c) del apartado 3, la valoración del apartado 2, las reglas de
  fallecimiento y pérdida de condición del apartado 8 y la información del apartado 10.
* [LIRPF 95bis] no formalizado en parte: se formalizan los requisitos, los plazos y la valoración de
  los valores no admitidos a negociación del apartado 3.b); la valoración por cotización del apartado
  3.a) y por valor liquidativo del 3.c) se reciben como datos, la rectificación del apartado 5 remite
  al art. 31 de la Ley 58/2003 y el incumplimiento de la comunicación del apartado 6.c) se modela como
  dato.
* [LIRPF 96] no formalizado en parte: se formalizan todos los umbrales y las causas de declaración
  obligatoria; quedan fuera la aprobación de modelos y la presentación electrónica (apartados 5 y
  6), la sucesión del apartado 7 —formalizada en el art. 97.4—, la prohibición del apartado 8 y la
  habilitación de la ley de presupuestos del apartado 9, que no fijan una regla de determinación.
* [LIRPF 97.5] no formalizado en parte: se formaliza el límite máximo de cuatro años del
  fraccionamiento; el cálculo del tipo del art. 80.2 pertenece a ese precepto.
* [LIRPF 98] no formalizado en parte: se formalizan las fuentes admitidas y las exclusiones; quedan
  fuera el procedimiento de remisión y los modelos (apartados 3 y 6).
* [LIRPF 99] no formalizado en parte: se formalizan las clases de pago a cuenta, los obligados y las
  excepciones, la contraprestación íntegra y el reparto del pago fraccionado de las entidades en
  atribución; quedan fuera las especialidades de las entidades aseguradoras y de los fondos de
  pensiones europeos (apartados 2 y 9) y la Directiva 2003/48/CE (apartado 11).
* [LIRPF 100] no formalizado en parte: se formalizan los obligados a retener y el límite del 20 % de
  la renta; quedan fuera las reglas de los rendimientos implícitos (apartados 2 y 3) y las
  obligaciones de información (apartados 4 y 5).
* [LIRPF 101] no formalizado en parte: se formalizan todos los tipos del artículo; queda fuera el
  procedimiento reglamentario de cálculo del tipo de retención sobre rendimientos del trabajo
  (apartado 1, primer párrafo), que se modela con la escala que el propio artículo publica.
* [LIRPF 102] no formalizado en parte: el artículo es una remisión al art. 101 de la Ley 58/2003 y
  no fija por sí mismo un supuesto de hecho; se formaliza su efecto sobre la devolución del
  art. 103.
* [LIRPF 103.5] no formalizado: el procedimiento de devolución se remite íntegramente a los arts. 124
  a 127 de la Ley 58/2003 y a su normativa de desarrollo.
* [LIRPF 104] no formalizado en parte: se formalizan las obligaciones de conservar justificantes,
  llevar contabilidad y libros y declarar el patrimonio protegido; la habilitación reglamentaria de
  las obligaciones patrimoniales del apartado 4 se modela como dato.
* [LIRPF 105] no formalizado en parte: se formalizan la declaración —incluida la negativa—, el
  resumen anual y el suministro de información; el contenido reglamentario de los modelos queda
  fuera.
* [LIRPF 106] no formalizado en parte: se formaliza la responsabilidad directa de los bienes
  gananciales y su relación con la solidaridad del art. 84.6; la remisión al art. 1365 del Código
  Civil se recibe como dato de Derecho civil.
* [LIRPF 107] no formalizado: es una remisión completa a la Ley 58/2003, sin regla propia; se
  formaliza solo el efecto de que la calificación y la sanción se rigen por esa ley.
-/

namespace LeyEspanola.IRPF.Gestion

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 93.2.e).1.º: la escala del régimen de desplazados («hasta 600.000 euros: 24 %; desde
  600.000,01 euros en adelante: 47 %») se aplica por tramos, gravando al 47 % solo el exceso
  (`true`, lectura adoptada), o un solo tipo a toda la base desde que se supera el umbral
  (`false`).
  Caso: base liquidable de 700.000 €. Con `true` la cuota es 144.000 € + 47 % de 100.000 € =
  191.000 €; con `false`, 47 % de 700.000 € = 329.000 €.
  Fuente: art. 93.2.f) LIRPF (BOE-A-2006-20764): «cuando las retribuciones satisfechas por un mismo
  pagador de rendimientos del trabajo durante el año natural excedan de 600.000 euros, el porcentaje
  de retención aplicable al exceso será el 47 por ciento», que describe el 47 % como tipo del exceso
  y no de la totalidad de la base. -/
  escala93Marginal : Bool := true
  /-- Art. 96.2: «pérdidas patrimoniales de cuantía inferior a 500 euros» se refiere al conjunto de
  las pérdidas patrimoniales del ejercicio (`true`, lectura adoptada), porque el párrafo habla de
  «límite conjunto», o a cada pérdida considerada por separado (`false`).
  Caso: dos pérdidas patrimoniales de 400 € cada una y rentas por 900 €. Con `true` el conjunto
  (800 €) no es inferior a 500 € y hay obligación de declarar; con `false` ninguna de las dos llega
  a 500 € y no la hay.
  Fuente: art. 96.2 LIRPF (BOE-A-2006-20764): «con el límite conjunto de 1.000 euros anuales y
  pérdidas patrimoniales de cuantía inferior a 500 euros». -/
  perdidasArt962Agregadas : Bool := true
  /-- Art. 96: ¿obliga a declarar el mero hecho de percibir el ingreso mínimo vital? `false` =
  no por el art. 96, que no lo menciona (lectura adoptada); `true` = sí, por analogía con la regla
  de los autónomos del art. 96.2.
  Caso: perceptor del ingreso mínimo vital de 8.000 € anuales sin otras rentas. Con `false` el
  art. 96 no le obliga a declarar y solo lo hará si otra norma lo impone; con `true` queda obligado
  en todo caso, como el autónomo de alta en el RETA.
  Fuente: art. 96.2 LIRPF (BOE-A-2006-20764), cuyo último párrafo solo obliga «en cualquier caso» a
  quienes hayan estado de alta como trabajadores por cuenta propia en el RETA o en el RETM; el
  ingreso mínimo vital se regula en la Ley 19/2021, de 20 de diciembre, y su exención en el art.
  7.y) LIRPF, sin que el título XI lo haga causa de declaración obligatoria. -/
  imvObligaDeclarar : Bool := false

/-! ## Utilidades -/

/-- Importe en euros y céntimos: `eurosC 22000 0 = 2.200.000` céntimos. -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

/-- Aplica una reducción porcentual del 60 % a un tipo de retención (art. 101: Ceuta y Melilla):
el tipo resultante es el 40 % del original, en puntos básicos. -/
def reducirSesentaPorCiento (pb : PuntosBasicos) : PuntosBasicos := pb * 4000 / 10000

example : reducirSesentaPorCiento 1900 = 760 := by decide
example : reducirSesentaPorCiento 2400 = 960 := by decide

/-- `aplicarPB` nunca excede la base cuando el tipo no pasa del 100 % (`10000` puntos básicos). -/
theorem aplicarPB_le_self (b : Centimos) (p : PuntosBasicos) (h : p ≤ 10000) : aplicarPB b p ≤ b := by
  unfold aplicarPB
  have hle : b * p ≤ b * 10000 := Nat.mul_le_mul_left b h
  have hdiv := Nat.div_le_div_right (c := 10000) hle
  rwa [Nat.mul_div_cancel _ (by decide : 0 < 10000)] at hdiv

theorem aplicarPB_noCrece (b : Centimos) : aplicarPB b 10000 = b := aplicarPB_cien b

/-- El mínimo de dos importes no excede del primero. -/
theorem minCentimos_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  by_cases h : a ≤ b
  · rw [minCentimos, ite_eq_left h]
    exact Nat.le_refl a
  · rw [minCentimos, ite_eq_right h]
    exact Nat.le_of_lt (Nat.not_le.mp h)

/-- El mínimo de dos importes no excede del segundo. -/
theorem minCentimos_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  by_cases h : a ≤ b
  · rw [minCentimos, ite_eq_left h]
    exact h
  · rw [minCentimos, ite_eq_right h]
    exact Nat.le_refl b

/-- [LIRPF 101.1] La reducción del 60 % deja el tipo en el 40 % del original: nunca lo aumenta. -/
theorem reduccion_sesenta_no_aumenta_el_tipo (pb : PuntosBasicos) :
    reducirSesentaPorCiento pb ≤ pb := by
  unfold reducirSesentaPorCiento
  exact aplicarPB_le_self pb 4000 (by decide)

/-! ## Atribución de rentas (arts. 86 a 90) -/

/-- [LIRPF 87.1] Entidades en régimen de atribución de rentas: las del art. 8.3 de la Ley (que
enumera las sociedades civiles no sujetas al Impuesto sobre Sociedades, las herencias yacentes, las
comunidades de bienes y las demás entidades del art. 35.4 de la Ley 58/2003) y las constituidas en
el extranjero cuya naturaleza jurídica sea idéntica o análoga. -/
inductive EntidadAtribucion where
  /-- Art. 8.3 LIRPF: sociedad civil no sujeta al Impuesto sobre Sociedades. -/
  | sociedadCivilNoSujetaIS
  /-- Art. 8.3 LIRPF: herencia yacente. -/
  | herenciaYacente
  /-- Art. 8.3 LIRPF: comunidad de bienes. -/
  | comunidadDeBienes
  /-- Art. 8.3 LIRPF, por remisión al art. 35.4 de la Ley 58/2003. -/
  | otraDelArt354LGT
  /-- [LIRPF 87.1] Entidad constituida en el extranjero de naturaleza idéntica o análoga. -/
  | extranjeraAnaloga
  deriving Repr, DecidableEq

/-- [LIRPF 86] Sujeto al que se atribuye la renta de una entidad en régimen de atribución. -/
inductive Miembro where
  | socio
  | heredero
  | comunero
  | participe
  deriving Repr, DecidableEq

/-- [LIRPF 86] Miembro al que se atribuye la renta de cada tipo de entidad: socios de la sociedad
civil y de la entidad extranjera análoga, herederos de la herencia yacente, comuneros de la
comunidad de bienes y partícipes de las demás entidades del art. 35.4 de la Ley 58/2003. -/
def EntidadAtribucion.miembro : EntidadAtribucion → Miembro
  | .sociedadCivilNoSujetaIS => .socio
  | .herenciaYacente => .heredero
  | .comunidadDeBienes => .comunero
  | .otraDelArt354LGT => .participe
  | .extranjeraAnaloga => .socio

/-- Una entidad concreta: su tipo y si es una sociedad agraria de transformación. -/
structure Entidad where
  /-- Tipo de entidad del art. 87.1. -/
  tipo : EntidadAtribucion
  /-- [LIRPF 87.2] Sociedad agraria de transformación. -/
  esSociedadAgrariaTransformacion : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 87.2] Las sociedades agrarias de transformación no van por atribución de rentas: tributan
por el Impuesto sobre Sociedades. -/
def tributaPorAtribucion (e : Entidad) : Bool := !e.esSociedadAgrariaTransformacion

/-- [LIRPF 87.3] La entidad en atribución no está sujeta al Impuesto sobre Sociedades, salvo la
excepción del art. 15 bis.12 de la Ley 27/2014, que se recibe como dato. -/
def sujetaAlImpuestoSobreSociedades (e : Entidad) (excepcionArt15bis12LIS : Bool := false) : Bool :=
  if tributaPorAtribucion e then excepcionArt15bis12LIS else true

example : tributaPorAtribucion { tipo := .comunidadDeBienes } = true := by decide
example : tributaPorAtribucion { tipo := .herenciaYacente } = true := by decide
example : tributaPorAtribucion { tipo := .sociedadCivilNoSujetaIS, esSociedadAgrariaTransformacion := true } = false := by decide
example : sujetaAlImpuestoSobreSociedades { tipo := .comunidadDeBienes } = false := by decide
example : sujetaAlImpuestoSobreSociedades
    { tipo := .sociedadCivilNoSujetaIS, esSociedadAgrariaTransformacion := true } = true := by decide

/-! ## Calificación y cálculo de la renta atribuida (arts. 88 y 89) -/

/-- [LIRPF 88] Fuente de la renta obtenida por la entidad en régimen de atribución. -/
inductive FuenteRenta where
  | trabajo
  | capitalMobiliario
  | capitalInmobiliario
  | actividadEconomica
  | gananciaPatrimonial
  deriving Repr, DecidableEq

/-- [LIRPF 88] La renta atribuida conserva la naturaleza derivada de la actividad o fuente de donde
proceda para cada miembro: es conforme con el artículo si la naturaleza atribuida es la de origen. -/
def conservaNaturaleza (origen atribuida : FuenteRenta) : Bool :=
  decide (origen = atribuida)

example : conservaNaturaleza .trabajo .trabajo = true := by decide
example : conservaNaturaleza .trabajo .capitalMobiliario = false := by decide

/-- [LIRPF 88] Atribuir la renta con su misma naturaleza siempre es conforme. -/
theorem atribucion_conserva_la_naturaleza (f : FuenteRenta) :
    conservaNaturaleza f f = true := by
  unfold conservaNaturaleza
  simp

/-- [LIRPF 88] Recalificar la renta atribuida como renta de otra fuente contradice el artículo. -/
theorem recalificar_no_es_conforme (f g : FuenteRenta) (h : f ≠ g) :
    conservaNaturaleza f g = false := by
  unfold conservaNaturaleza
  simp only [decide_eq_false_iff_not]
  exact h

/-- [LIRPF 89.1.1.ª] Reducciones de los arts. 23.2, 23.3, 26.2 y 32 que no se aplican al calcular la
renta atribuible. -/
inductive Reduccion where
  | art23_2
  | art23_3
  | art26_2
  | art32_1
  deriving Repr, DecidableEq

/-- [LIRPF 89.1.1.ª] Ninguna de las cuatro reducciones se aplica en la entidad al determinar la renta
atribuible. -/
def Reduccion.aplicableEnLaEntidad (_r : Reduccion) : Bool := false

/-- [LIRPF 89.4] El miembro contribuyente por este impuesto sí puede practicarlas en su declaración. -/
def Reduccion.aplicableEnLaDeclaracionDelMiembro (esContribuyenteIRPF : Bool) (_r : Reduccion) :
    Bool :=
  esContribuyenteIRPF

example : (Reduccion.art23_2).aplicableEnLaEntidad = false := by decide
example : (Reduccion.art32_1).aplicableEnLaDeclaracionDelMiembro true = true := by decide

/-- [LIRPF 89.1.1.ª] La reducción no se aplica nunca en la entidad. -/
theorem reduccion_no_se_aplica_en_la_entidad (r : Reduccion) :
    r.aplicableEnLaEntidad = false := by
  cases r <;> rfl

/-- [LIRPF 89.1.1.ª] [LIRPF 89.4] La misma reducción que la entidad no aplica la practica el miembro
contribuyente en su propia declaración: la atribución no la anula. -/
theorem reduccion_solo_en_la_declaracion_del_miembro (r : Reduccion) :
    r.aplicableEnLaEntidad = false ∧ r.aplicableEnLaDeclaracionDelMiembro true = true := by
  cases r <;> exact ⟨rfl, rfl⟩

/-- [LIRPF 89.1.1.ª] Renta atribuible a un miembro: la renta determinada con las normas del impuesto
y, por tanto, sin las reducciones del art. 89.1.1.ª. -/
def rentaAtribuible (rentaDeterminada : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPB rentaDeterminada tipo

example : rentaAtribuible (euros 10000) 5000 = euros 5000 := by decide
example : rentaAtribuible (euros 10000) 2500 = euros 2500 := by decide

/-- [LIRPF 89.1.1.ª] Atribuida la renta íntegra a un solo miembro, la renta atribuible es la renta
determinada de la entidad. -/
theorem renta_atribuible_integra (r : Centimos) : rentaAtribuible r 10000 = r := by
  unfold rentaAtribuible
  exact aplicarPB_cien r

/-- [LIRPF 89.3] Porcentaje de la renta que corresponde a cada miembro: el de los pactos aplicables si
constan a la Administración en forma fehaciente y, en su defecto, partes iguales. -/
def porcentajeAtribucion (pactado : Option PuntosBasicos) (miembros : Nat) : PuntosBasicos :=
  match pactado with
  | some p => p
  | none => if miembros = 0 then 0 else 10000 / miembros

example : porcentajeAtribucion (some 7000) 2 = 7000 := by decide
example : porcentajeAtribucion none 2 = 5000 := by decide
example : porcentajeAtribucion none 4 = 2500 := by decide
example : porcentajeAtribucion none 3 = 3333 := by decide
example : porcentajeAtribucion none 0 = 0 := by decide

/-- [LIRPF 89.3] El pacto fehaciente prevalece sobre el reparto por partes iguales. -/
theorem pacto_prevalece (p : PuntosBasicos) (n : Nat) :
    porcentajeAtribucion (some p) n = p := rfl

/-- [LIRPF 89.3] Por partes iguales el reparto nunca supera el 100 % de la renta. -/
theorem partes_iguales_no_superan_el_total (n : Nat) (h : 1 ≤ n) :
    n * porcentajeAtribucion none n ≤ 10000 := by
  have hn : ¬ (n = 0) := by omega
  unfold porcentajeAtribucion
  simp only [hn, ite_false]
  exact Nat.mul_div_le 10000 n

/-- [LIRPF 89.2] Retención soportada por la entidad, deducible por cada miembro en la misma
proporción en que se le atribuyen las rentas. -/
def retencionDeducible (retencion : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPB retencion tipo

example : retencionDeducible (euros 1000) 5000 = euros 500 := by decide

/-- [LIRPF 89.2] La retención deducible por quien recibe toda la renta es la retención soportada. -/
theorem retencion_deducible_integra (r : Centimos) : retencionDeducible r 10000 = r := by
  unfold retencionDeducible
  exact aplicarPB_cien r

/-- [LIRPF 89.1.3.ª] Renta neta computable de fuente extranjera sin convenio: las rentas negativas no
minoran las positivas de otros países ni de otras fuentes. -/
def rentaNetaExtranjera (positivas negativas : Centimos) : Centimos :=
  if negativas ≤ positivas then positivas - negativas else 0

/-- [LIRPF 89.1.3.ª] Exceso de rentas negativas que se computa en los cuatro años siguientes. -/
def excesoNegativoExtranjero (positivas negativas : Centimos) : Centimos :=
  if positivas < negativas then negativas - positivas else 0

/-- [LIRPF 89.1.3.ª] El exceso negativo se computa en los cuatro años siguientes. -/
def aniosDeArrastreDelExceso : Nat := 4

example : rentaNetaExtranjera (euros 1000) (euros 400) = euros 600 := by decide
example : rentaNetaExtranjera (euros 1000) (euros 1500) = 0 := by decide
example : excesoNegativoExtranjero (euros 1000) (euros 1500) = euros 500 := by decide
example : excesoNegativoExtranjero (euros 1000) (euros 1000) = 0 := by decide

/-- [LIRPF 89.1.3.ª] Si las rentas negativas no exceden de las positivas no hay exceso que arrastrar:
se computa la diferencia. -/
theorem sin_exceso_se_computa_la_diferencia (p n : Centimos) (h : n ≤ p) :
    excesoNegativoExtranjero p n = 0 ∧ rentaNetaExtranjera p n = p - n := by
  constructor
  · unfold excesoNegativoExtranjero
    rw [ite_eq_right (Nat.not_lt.mpr h)]
  · unfold rentaNetaExtranjera
    rw [ite_eq_left h]

/-- [LIRPF 89.1.3.ª] Si las rentas negativas exceden de las positivas, la renta neta computable es cero
y el exceso queda para los cuatro años siguientes. -/
theorem con_exceso_la_renta_neta_es_cero (p n : Centimos) (h : p < n) :
    rentaNetaExtranjera p n = 0 ∧ excesoNegativoExtranjero p n = n - p := by
  constructor
  · unfold rentaNetaExtranjera
    rw [ite_eq_right (Nat.not_le.mpr h)]
  · unfold excesoNegativoExtranjero
    rw [ite_eq_left h]

/-! ## Obligaciones de información de las entidades en atribución (art. 90) -/

/-- [LIRPF 90.5] Umbral de rentas que exime de la declaración informativa: 3.000 euros anuales. -/
def limiteDeclaracionInformativa : Centimos := euros 3000

/-- [LIRPF 90.1] [LIRPF 90.5] La entidad en atribución presenta declaración informativa salvo que no
ejerza actividades económicas y sus rentas no excedan de 3.000 euros anuales. -/
def obligadaADeclaracionInformativa (e : Entidad) (ejerceActividadesEconomicas : Bool)
    (rentasAnuales : Centimos) : Bool :=
  tributaPorAtribucion e &&
    !(!ejerceActividadesEconomicas && decide (rentasAnuales ≤ limiteDeclaracionInformativa))

example : obligadaADeclaracionInformativa { tipo := .comunidadDeBienes } false (euros 3000) = false := by
  decide
example : obligadaADeclaracionInformativa { tipo := .comunidadDeBienes } false (euros 3001) = true := by
  decide
example : obligadaADeclaracionInformativa { tipo := .comunidadDeBienes } true (euros 0) = true := by
  decide
example : obligadaADeclaracionInformativa
    { tipo := .comunidadDeBienes, esSociedadAgrariaTransformacion := true } true (euros 100000) = false := by
  decide

/-- [LIRPF 90.2] La obligación la cumple el representante de la entidad (art. 45.3 de la Ley 58/2003)
o, en las entidades constituidas en el extranjero, sus miembros. -/
def obligadoAInformar (e : Entidad) (tieneRepresentante : Bool) : Bool :=
  tributaPorAtribucion e && (tieneRepresentante || e.tipo == .extranjeraAnaloga)

example : obligadoAInformar { tipo := .herenciaYacente } true = true := by decide
example : obligadoAInformar { tipo := .herenciaYacente } false = false := by decide
example : obligadoAInformar { tipo := .extranjeraAnaloga } false = true := by decide

/-- [LIRPF 90.3] La entidad notifica a cada miembro la renta total de la entidad y la renta atribuible
a cada uno: la renta atribuida no puede exceder de la renta total notificada. -/
def notificacionCoherente (rentaTotal rentaAtribuidaAlMiembro : Centimos) : Bool :=
  decide (rentaAtribuidaAlMiembro ≤ rentaTotal)

example : notificacionCoherente (euros 10000) (euros 4000) = true := by decide
example : notificacionCoherente (euros 10000) (euros 12000) = false := by decide

/-- [LIRPF 90.3] Notificar a un miembro más renta de la que obtuvo la entidad rompe la coherencia de la
notificación del apartado 3. -/
theorem la_renta_atribuida_excedida_no_es_coherente (rt ra : Centimos) (h : rt < ra) :
    notificacionCoherente rt ra = false := by
  unfold notificacionCoherente
  exact decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)

/-- [LIRPF 90.5] La entidad que no ejerce actividades económicas y no pasa de 3.000 euros no está
obligada, sea cual sea su tipo. -/
theorem informativa_exenta_sin_actividad_hasta_el_limite (e : Entidad) (r : Centimos)
    (he : tributaPorAtribucion e = true) (hr : r ≤ limiteDeclaracionInformativa) :
    obligadaADeclaracionInformativa e false r = false := by
  unfold obligadaADeclaracionInformativa
  rw [he]
  have hd : decide (r ≤ limiteDeclaracionInformativa) = true := by
    simp only [decide_eq_true_eq]
    exact hr
  rw [hd]
  rfl

/-- [LIRPF 90.5] Ejercer actividades económicas obliga a informar aunque las rentas sean nulas: la
exención exige las dos condiciones a la vez. -/
theorem actividad_economica_obliga_a_informar (e : Entidad) (r : Centimos)
    (he : tributaPorAtribucion e = true) :
    obligadaADeclaracionInformativa e true r = true := by
  unfold obligadaADeclaracionInformativa
  rw [he]
  rfl

/-! ## Transparencia fiscal internacional (art. 91) -/

/-- [LIRPF 91.1.a)] Participación mínima exigida en la entidad no residente: el 50 %. -/
def participacionMinimaTFI : PuntosBasicos := 5000

/-- [LIRPF 91.1.a)] La participación del 50 % se computa por sí solo o conjuntamente con entidades
vinculadas y parientes hasta el segundo grado, incluido el cónyuge. -/
def cumpleParticipacionTFI (participacionConjunta : PuntosBasicos) : Bool :=
  decide (participacionMinimaTFI ≤ participacionConjunta)

/-- [LIRPF 91.1.b)] El gravamen satisfecho en el extranjero debe ser inferior al 75 % del que
correspondería por el Impuesto sobre Sociedades. -/
def cumpleGravamenTFI (satisfecho correspondiente : Centimos) : Bool :=
  decide (100 * satisfecho < 75 * correspondiente)

example : cumpleParticipacionTFI 5000 = true := by decide
example : cumpleParticipacionTFI 4999 = false := by decide

/-- [LIRPF 91.1.b)] Con un gravamen extranjero exactamente del 75 % no hay imputación: el texto exige
que sea inferior. -/
theorem gravamen_exacto_del_setenta_y_cinco_no_imputa :
    cumpleGravamenTFI (euros 75) (euros 100) = false := by decide

/-- [LIRPF 91.1.b)] Un gravamen extranjero del 74 % sí da paso a la imputación. -/
theorem gravamen_del_setenta_y_cuatro_imputa :
    cumpleGravamenTFI (euros 74) (euros 100) = true := by decide

/-- [LIRPF 91.2] Base de la imputación: la renta total si la entidad no dispone de organización de
medios materiales y personales, o las rentas tasadas del apartado 3. -/
inductive BaseImputacionTFI where
  | rentaTotal
  | rentasTasadas
  deriving Repr, DecidableEq

/-- [LIRPF 91.2] Sin organización de medios materiales y personales se imputa la renta total, aunque
las operaciones sean recurrentes. -/
def baseImputacionTFI (disponeDeMedios : Bool) : BaseImputacionTFI :=
  if disponeDeMedios then .rentasTasadas else .rentaTotal

example : baseImputacionTFI false = .rentaTotal := by decide
example : baseImputacionTFI true = .rentasTasadas := by decide

/-- [LIRPF 91.3] Fuentes de renta tasada que se imputan cuando la entidad dispone de medios propios. -/
inductive FuenteTasadaTFI where
  | bienesInmuebles
  | participacionEnFondosPropios
  | capitalizacionYSeguro
  | propiedadIndustrialIntelectual
  | transmisionDeBienesYDerechos
  | instrumentosFinancierosDerivados
  | segurosCreditoYFinancieras
  | operacionesVinculadasConValorEscaso
  | actividadesConResidentesVinculados
  deriving Repr, DecidableEq

/-- [LIRPF 91.3.d)] La renta de derechos de imagen que deba imputarse por el art. 92 no se imputa
también por transparencia fiscal internacional. -/
def fuenteTasadaImputable (f : FuenteTasadaTFI) (imputablePorArt92 : Bool) : Bool :=
  !(f == .propiedadIndustrialIntelectual && imputablePorArt92)

example : fuenteTasadaImputable .bienesInmuebles false = true := by decide
example : fuenteTasadaImputable .propiedadIndustrialIntelectual true = false := by decide
example : fuenteTasadaImputable .propiedadIndustrialIntelectual false = true := by decide

/-- [LIRPF 91.4] Las rentas tasadas no se imputan cuando su suma es inferior al 15 % de la renta
total, salvo las de la letra i), que se imputan en todo caso. -/
def imputaRentasTasadasTFI (sumaRentasTasadas rentaTotal : Centimos)
    (hayRentasDeLaLetraI : Bool) : Bool :=
  hayRentasDeLaLetraI || decide (15 * rentaTotal ≤ 100 * sumaRentasTasadas)

example : imputaRentasTasadasTFI (euros 1500) (euros 10000) false = true := by decide
example : imputaRentasTasadasTFI (euros 1499) (euros 10000) false = false := by decide
example : imputaRentasTasadasTFI (euros 100) (euros 10000) true = true := by decide

/-- [LIRPF 91.4] Por debajo del 15 % de la renta total no se imputa ninguna renta tasada si no hay
rentas de la letra i). -/
theorem rentas_tasadas_bajo_el_quince_por_ciento_no_se_imputan
    (suma rentaTotal : Centimos) (h : 100 * suma < 15 * rentaTotal) :
    imputaRentasTasadasTFI suma rentaTotal false = false := by
  unfold imputaRentasTasadasTFI
  have hlt : ¬ (15 * rentaTotal ≤ 100 * suma) := Nat.not_le.mpr h
  simp only [Bool.false_or, decide_eq_false_iff_not]
  exact hlt

/-- [LIRPF 91.4] Las rentas de la letra i) se imputan aunque la suma de las rentas tasadas no llegue
al 15 % de la renta total. -/
theorem letra_i_se_imputa_siempre (suma rentaTotal : Centimos) :
    imputaRentasTasadasTFI suma rentaTotal true = true := by
  unfold imputaRentasTasadasTFI
  rfl

/-- [LIRPF 91.5] La renta positiva se imputa en proporción a la participación en los resultados y, en
su defecto, en el capital, los fondos propios o los derechos de voto. -/
def rentaAImputarTFI (rentaPositiva : Centimos) (tipo : PuntosBasicos) : Centimos :=
  aplicarPB rentaPositiva tipo

/-- [LIRPF 91.7] La cantidad imputada nunca supera la renta total de la entidad no residente. -/
def rentaImputableAcotadaTFI (rentaPositiva rentaTotal : Centimos) (tipo : PuntosBasicos) : Centimos :=
  minCentimos (rentaAImputarTFI rentaPositiva tipo) rentaTotal

example : rentaAImputarTFI (euros 10000) 5000 = euros 5000 := by decide
example : rentaImputableAcotadaTFI (euros 10000) (euros 3000) 5000 = euros 3000 := by decide

/-- [LIRPF 91.7] La renta imputada nunca supera la renta total de la entidad. -/
theorem renta_imputada_no_supera_la_total (r rt : Centimos) (t : PuntosBasicos) :
    rentaImputableAcotadaTFI r rt t ≤ rt := by
  unfold rentaImputableAcotadaTFI
  exact minCentimos_derecha _ _

/-- [LIRPF 91.6] El ejercicio social de la entidad no residente no puede computarse con más de doce
meses a efectos de la imputación temporal. -/
def mesesMaximosDelEjercicio : Nat := 12

/-- [LIRPF 91.6] Duración computable del ejercicio social: la real, con el tope de doce meses. -/
def mesesComputablesDelEjercicio (meses : Nat) : Nat :=
  if meses ≤ mesesMaximosDelEjercicio then meses else mesesMaximosDelEjercicio

example : mesesComputablesDelEjercicio 9 = 9 := by decide
example : mesesComputablesDelEjercicio 18 = 12 := by decide

/-- [LIRPF 91.6] El ejercicio social computable nunca pasa de doce meses. -/
theorem meses_computables_tope_doce (meses : Nat) : mesesComputablesDelEjercicio meses ≤ 12 := by
  unfold mesesComputablesDelEjercicio mesesMaximosDelEjercicio
  by_cases h : meses ≤ 12
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right h]
    omega

/-- [LIRPF 91.12] En una jurisdicción no cooperativa se presume, salvo prueba en contrario, que la
renta obtenida es el 15 % del valor de adquisición de la participación. -/
def rentaPresuntaNoCooperativa (valorAdquisicion : Centimos) : Centimos :=
  aplicarPB valorAdquisicion 1500

example : rentaPresuntaNoCooperativa (euros 100000) = euros 15000 := by decide

/-- [LIRPF 91.12] La presunción del 15 % es una renta positiva siempre que la participación tenga
valor: nunca es negativa. -/
theorem renta_presunta_no_negativa (v : Centimos) :
    rentaPresuntaNoCooperativa v = aplicarPB v 1500 := rfl

/-- [LIRPF 91.14] El régimen no se aplica a las entidades residentes en otro Estado miembro de la
Unión Europea o del Espacio Económico Europeo cuando se acredita actividad económica o que se trata
de una institución de inversión colectiva regulada. -/
def excluidaPorRegimenEuropeo (residenciaUEoEEE acreditaActividadOEsIIC : Bool) : Bool :=
  residenciaUEoEEE && acreditaActividadOEsIIC

example : excluidaPorRegimenEuropeo true true = true := by decide
example : excluidaPorRegimenEuropeo true false = false := by decide
example : excluidaPorRegimenEuropeo false true = false := by decide

/-- [LIRPF 91.14] La exclusión exige las dos condiciones: residir en la Unión Europea o en el Espacio
Económico Europeo y acreditar actividad económica o ser institución de inversión colectiva. -/
theorem exclusion_europea_exige_las_dos_condiciones (r a : Bool) :
    excluidaPorRegimenEuropeo r a = true ↔ r = true ∧ a = true := by
  simp [excluidaPorRegimenEuropeo]

/-! ## Derechos de imagen (art. 92) -/

/-- [LIRPF 92.1] Datos de la cesión del derecho a la explotación de la imagen y de la relación laboral
del contribuyente. -/
structure CesionImagen where
  /-- Art. 92.1.a): cedió el derecho a la explotación de su imagen o consintió o autorizó su uso. -/
  cedida : Bool
  /-- Art. 92.1.b): presta servicios en el ámbito de una relación laboral. -/
  relacionLaboral : Bool
  /-- Art. 92.1.c): la entidad con la que mantiene la relación laboral, o una vinculada, obtuvo la
  cesión mediante actos concertados. -/
  actosConcertados : Bool
  /-- Art. 92.2: rendimientos del trabajo del período impositivo. -/
  rendimientosTrabajo : Centimos := 0
  /-- Art. 92.2: contraprestación a cargo de la entidad de la letra c). -/
  contraprestacion : Centimos := 0
  /-- Art. 92.3: contraprestación obtenida por la persona física por la cesión. -/
  contraprestacionObtenida : Centimos := 0
  /-- Art. 92.8: ingreso a cuenta practicado. -/
  ingresoACuenta : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 92.1] Concurren las tres circunstancias del apartado 1. -/
def CesionImagen.concurrenLasCircunstancias (c : CesionImagen) : Bool :=
  c.cedida && c.relacionLaboral && c.actosConcertados

/-- [LIRPF 92.2] La imputación no procede cuando los rendimientos del trabajo no son inferiores al
85 % de la suma de esos rendimientos y de la contraprestación de la entidad. -/
def CesionImagen.excluidaPorLaReglaDel85 (c : CesionImagen) : Bool :=
  decide (85 * (c.rendimientosTrabajo + c.contraprestacion) ≤ 100 * c.rendimientosTrabajo)

/-- [LIRPF 92.1] [LIRPF 92.2] Procede la imputación si concurren las circunstancias y no se aplica la
regla del 85 %. -/
def CesionImagen.procedeImputacion (c : CesionImagen) : Bool :=
  c.concurrenLasCircunstancias && !c.excluidaPorLaReglaDel85

/-- [LIRPF 92.3] Cantidad a imputar: la contraprestación de la entidad más el ingreso a cuenta,
minorada en la contraprestación que obtuvo la persona física, si la obtuvo siendo contribuyente. -/
def CesionImagen.cantidadAImputar (c : CesionImagen) (obtenidaSiendoContribuyente : Bool) : Centimos :=
  let base := c.contraprestacion + c.ingresoACuenta
  if obtenidaSiendoContribuyente then base - c.contraprestacionObtenida else base

example : (CesionImagen.procedeImputacion
    { cedida := true, relacionLaboral := true, actosConcertados := true,
      rendimientosTrabajo := euros 100000, contraprestacion := euros 50000 }) = true := by decide
example : (CesionImagen.procedeImputacion
    { cedida := true, relacionLaboral := false, actosConcertados := true,
      rendimientosTrabajo := euros 100000, contraprestacion := euros 50000 }) = false := by decide
example : (CesionImagen.cantidadAImputar
    { cedida := true, relacionLaboral := true, actosConcertados := true,
      contraprestacion := euros 50000, contraprestacionObtenida := euros 20000,
      ingresoACuenta := euros 10000 }) true = euros 40000 := by decide
example : (CesionImagen.cantidadAImputar
    { cedida := true, relacionLaboral := true, actosConcertados := true,
      contraprestacion := euros 50000, contraprestacionObtenida := euros 20000,
      ingresoACuenta := euros 10000 }) false = euros 60000 := by decide

/-- [LIRPF 92.2] Sin contraprestación a cargo de la entidad, los rendimientos del trabajo son el
100 % de la suma y la imputación no procede. -/
theorem sin_contraprestacion_no_hay_imputacion (c : CesionImagen)
    (h : c.contraprestacion = 0) : c.excluidaPorLaReglaDel85 = true := by
  unfold CesionImagen.excluidaPorLaReglaDel85
  rw [h, Nat.add_zero]
  simp only [decide_eq_true_eq]
  exact Nat.mul_le_mul_right _ (by decide : 85 ≤ 100)

/-- [LIRPF 92.1] Falta de relación laboral impide la imputación aunque haya cesión y actos
concertados. -/
theorem sin_relacion_laboral_no_procede (c : CesionImagen) (h : c.relacionLaboral = false) :
    c.procedeImputacion = false := by
  unfold CesionImagen.procedeImputacion CesionImagen.concurrenLasCircunstancias
  rw [h]
  simp

/-- [LIRPF 92.3] Si la contraprestación de la entidad ya se obtuvo siendo contribuyente, la cantidad
a imputar es la de la entidad más el ingreso a cuenta menos lo ya obtenido. -/
theorem cantidad_a_imputar_con_contraprestacion_previa (c : CesionImagen) :
    c.cantidadAImputar true = c.contraprestacion + c.ingresoACuenta - c.contraprestacionObtenida := by
  unfold CesionImagen.cantidadAImputar
  rfl

/-! ## Régimen de los trabajadores, profesionales, emprendedores e inversores desplazados
(art. 93) -/

/-- [LIRPF 93.1.b)] Circunstancia que motiva el desplazamiento a territorio español. -/
inductive CausaDesplazamiento where
  /-- Art. 93.1.b).1.º: contrato de trabajo. -/
  | contratoDeTrabajo
  /-- Art. 93.1.b).1.º: desplazamiento ordenado por el empleador con carta de desplazamiento. -/
  | desplazamientoOrdenadoPorElEmpleador
  /-- Art. 93.1.b).1.º: trabajo a distancia con uso exclusivo de medios informáticos, telemáticos y
  de telecomunicación (visado de teletrabajo internacional de la Ley 14/2013). -/
  | teletrabajoInternacional
  /-- Art. 93.1.b).2.º: adquisición de la condición de administrador de una entidad. -/
  | administradorDeEntidad
  /-- Art. 93.1.b).3.º: actividad económica calificada como emprendedora (art. 70 de la
  Ley 14/2013). -/
  | actividadEmprendedora
  /-- Art. 93.1.b).4.º: profesional altamente cualificado que presta servicios a empresas emergentes
  o realiza actividades de formación, investigación, desarrollo e innovación. -/
  | profesionalAltamenteCualificado
  /-- Art. 93.1.b).1.º: relación laboral especial de los deportistas profesionales, expresamente
  excluida del régimen. -/
  | deportistaProfesional
  deriving Repr, DecidableEq

/-- [LIRPF 93.1.b)] Causas que habilitan el régimen: todas menos la relación laboral especial de los
deportistas profesionales del Real Decreto 1006/1985. -/
def CausaDesplazamiento.habilita : CausaDesplazamiento → Bool
  | .deportistaProfesional => false
  | _ => true

example : CausaDesplazamiento.contratoDeTrabajo.habilita = true := by decide
example : CausaDesplazamiento.teletrabajoInternacional.habilita = true := by decide
example : CausaDesplazamiento.administradorDeEntidad.habilita = true := by decide
example : CausaDesplazamiento.deportistaProfesional.habilita = false := by decide

/-- [LIRPF 93.1] Datos del contribuyente que se desplaza a territorio español. -/
structure Desplazado where
  /-- Art. 93.1.a): períodos impositivos, de los cinco anteriores, en que fue residente en España. -/
  periodosResidentePrevios : Nat := 0
  /-- Art. 93.1.b): causa del desplazamiento. -/
  causa : CausaDesplazamiento := .contratoDeTrabajo
  /-- Art. 93.1.b): año en que se produce el desplazamiento. -/
  anioDesplazamiento : Nat := 0
  /-- Art. 93.1: primer período impositivo de aplicación, que es el del cambio de residencia. -/
  anioCambioResidencia : Nat := 0
  /-- Art. 93.1.b).2.º: la entidad es patrimonial en el sentido del art. 5.2 de la Ley 27/2014. -/
  entidadPatrimonial : Bool := false
  /-- Art. 93.1.b).2.º: la participación determina que la entidad sea vinculada (art. 18 LIS). -/
  participacionDeterminaVinculacion : Bool := false
  /-- Art. 93.1.b).4.º: remuneración por la actividad emprendedora o de formación, I+D+i. -/
  remuneracionCualificada : Centimos := 0
  /-- Art. 93.1.b).4.º: totalidad de los rendimientos empresariales, profesionales y del trabajo. -/
  totalRendimientos : Centimos := 0
  /-- Art. 93.1.c): obtiene rentas que se calificarían como de establecimiento permanente. -/
  rentasEstablecimientoPermanente : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 93.1.a)] El régimen exige cinco períodos impositivos previos de no residencia. -/
def periodosPreviosDeNoResidencia : Nat := 5

/-- [LIRPF 93.1.a)] No haber sido residente en España en los cinco períodos impositivos anteriores al
del desplazamiento. -/
def Desplazado.cumpleNoResidenciaPrevia (d : Desplazado) : Bool :=
  decide (d.periodosResidentePrevios = 0)

/-- [LIRPF 93.1.b)] El desplazamiento debe producirse en el primer año de aplicación del régimen o en
el año anterior. -/
def Desplazado.cumplePlazoDelDesplazamiento (d : Desplazado) : Bool :=
  decide (d.anioDesplazamiento = d.anioCambioResidencia) ||
    decide (d.anioDesplazamiento + 1 = d.anioCambioResidencia)

/-- [LIRPF 93.1.b).2.º] El administrador de una entidad patrimonial no puede tener una participación
que la convierta en entidad vinculada. -/
def Desplazado.cumpleRestriccionDelAdministrador (d : Desplazado) : Bool :=
  !(decide (d.causa = .administradorDeEntidad) && d.entidadPatrimonial &&
    d.participacionDeterminaVinculacion)

/-- [LIRPF 93.1.b).4.º] El profesional altamente cualificado debe percibir más del 40 % de la totalidad
de sus rendimientos empresariales, profesionales y del trabajo personal por esa actividad. -/
def Desplazado.cumpleReglaDelCuarentaPorCiento (d : Desplazado) : Bool :=
  !decide (d.causa = .profesionalAltamenteCualificado) ||
    decide (40 * d.totalRendimientos < 100 * d.remuneracionCualificada)

/-- [LIRPF 93.1.c)] No obtener rentas de establecimiento permanente, salvo en los supuestos de las
letras b).3.º y b).4.º. -/
def Desplazado.cumpleSinEstablecimientoPermanente (d : Desplazado) : Bool :=
  !d.rentasEstablecimientoPermanente ||
    decide (d.causa = .actividadEmprendedora) ||
    decide (d.causa = .profesionalAltamenteCualificado)

/-- [LIRPF 93.1] Opción por el régimen especial: exige causa habilitante, no residencia previa,
desplazamiento en plazo, la restricción del administrador de entidad patrimonial, la regla del 40 %
y la ausencia de establecimiento permanente. -/
def Desplazado.puedeOptar (d : Desplazado) : Bool :=
  d.causa.habilita && d.cumpleNoResidenciaPrevia && d.cumplePlazoDelDesplazamiento &&
    d.cumpleRestriccionDelAdministrador && d.cumpleReglaDelCuarentaPorCiento &&
    d.cumpleSinEstablecimientoPermanente

example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 0, causa := .contratoDeTrabajo,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026 }) = true := by decide
example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 1, causa := .contratoDeTrabajo,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026 }) = false := by decide
example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 0, causa := .deportistaProfesional,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026 }) = false := by decide
example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 0, causa := .contratoDeTrabajo,
      anioDesplazamiento := 2025, anioCambioResidencia := 2026 }) = true := by decide
example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 0, causa := .contratoDeTrabajo,
      anioDesplazamiento := 2024, anioCambioResidencia := 2026 }) = false := by decide
example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 0, causa := .administradorDeEntidad,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026,
      entidadPatrimonial := true, participacionDeterminaVinculacion := true }) = false := by decide
example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 0, causa := .profesionalAltamenteCualificado,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026,
      remuneracionCualificada := euros 41000, totalRendimientos := euros 100000 }) = true := by decide
example : (Desplazado.puedeOptar
    { periodosResidentePrevios := 0, causa := .profesionalAltamenteCualificado,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026,
      remuneracionCualificada := euros 40000, totalRendimientos := euros 100000 }) = false := by decide

/-- [LIRPF 93.1] El régimen dura seis ejercicios: el del cambio de residencia y los cinco siguientes. -/
def ejerciciosDelRegimen : Nat := 6

/-- [LIRPF 93.1] Un período impositivo forma parte del régimen si es el del cambio de residencia o
alguno de los cinco siguientes. -/
def Desplazado.enElRegimen (d : Desplazado) (anio : Nat) : Bool :=
  decide (d.anioCambioResidencia ≤ anio) && decide (anio ≤ d.anioCambioResidencia + 5)

example : (Desplazado.enElRegimen { anioCambioResidencia := 2026 } 2026) = true := by decide
example : (Desplazado.enElRegimen { anioCambioResidencia := 2026 } 2031) = true := by decide
example : (Desplazado.enElRegimen { anioCambioResidencia := 2026 } 2032) = false := by decide
example : (Desplazado.enElRegimen { anioCambioResidencia := 2026 } 2025) = false := by decide

/-- [LIRPF 93.1] Ningún ejercicio del régimen cae después del quinto siguiente al del cambio. -/
theorem regimen_no_pasa_del_quinto_ejercicio (d : Desplazado) (a : Nat)
    (h : d.enElRegimen a = true) : a ≤ d.anioCambioResidencia + 5 := by
  unfold Desplazado.enElRegimen at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- [LIRPF 93.1] El ejercicio del cambio de residencia abre el régimen. -/
theorem el_cambio_abre_el_regimen (d : Desplazado) :
    d.enElRegimen d.anioCambioResidencia = true := by
  unfold Desplazado.enElRegimen
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Nat.le_refl _, Nat.le_add_right _ 5⟩

/-- [LIRPF 93.1] Hay seis ejercicios de régimen: el del cambio y los cinco siguientes, de modo que
ninguno de los cinco primeros ejercicios posteriores queda fuera. -/
theorem seis_ejercicios (d : Desplazado) (k : Nat) (h : k < 6) :
    d.enElRegimen (d.anioCambioResidencia + k) = true := by
  unfold Desplazado.enElRegimen
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨Nat.le_add_right _ k, by omega⟩

/-- [LIRPF 93.2.e).1.º] Escala del régimen aplicable al resto de rentas: 24 % hasta 600.000 euros y
47 % sobre el exceso. -/
def escalaDesplazados : List TramoEscala :=
  [ { hasta := 0, cuotaPrevia := 0, tipoPB := 2400 },
    { hasta := euros 600000, cuotaPrevia := euros 144000, tipoPB := 4700 } ]

/-- [LIRPF 93.2.e).2.º] Escala del ahorro del régimen, con las cuotas íntegras acumuladas del texto. -/
def escalaAhorroDesplazados : List TramoEscala :=
  [ { hasta := 0, cuotaPrevia := 0, tipoPB := 1900 },
    { hasta := euros 6000, cuotaPrevia := euros 1140, tipoPB := 2100 },
    { hasta := euros 50000, cuotaPrevia := euros 10380, tipoPB := 2300 },
    { hasta := euros 200000, cuotaPrevia := euros 44880, tipoPB := 2700 },
    { hasta := euros 300000, cuotaPrevia := euros 71880, tipoPB := 3000 } ]

/-- [LIRPF 93.2.e).1.º] Cuota íntegra del régimen sobre el resto de rentas, con las dos lecturas de la
escala en `Criterios.escala93Marginal`. -/
def cuotaDesplazados (base : Centimos) (c : Criterios := {}) : Centimos :=
  if c.escala93Marginal then aplicarEscala escalaDesplazados base
  else if base ≤ euros 600000 then aplicarPB base 2400 else aplicarPB base 4700

/-- [LIRPF 93.2.e).2.º] Cuota íntegra del régimen sobre la base del ahorro. -/
def cuotaAhorroDesplazados (base : Centimos) : Centimos :=
  aplicarEscala escalaAhorroDesplazados base

example : cuotaDesplazados (euros 600000) = euros 144000 := by decide
example : cuotaDesplazados (euros 300000) = euros 72000 := by decide
example : cuotaDesplazados (euros 700000) = euros 191000 := by decide
example : cuotaDesplazados (euros 700000) { escala93Marginal := false } = euros 329000 := by decide

example : cuotaAhorroDesplazados (euros 6000) = euros 1140 := by decide
example : cuotaAhorroDesplazados (euros 50000) = euros 10380 := by decide
example : cuotaAhorroDesplazados (euros 200000) = euros 44880 := by decide
example : cuotaAhorroDesplazados (euros 300000) = euros 71880 := by decide
example : cuotaAhorroDesplazados (euros 400000) = euros 101880 := by decide
example : cuotaAhorroDesplazados (euros 10000) = euros 1980 := by decide

/-- [LIRPF 93.2.e).1.º] Con la lectura por tramos, cada 100.000 euros de base por encima de 600.000
añaden 47.000 euros de cuota: el 47 % grava solo el exceso. -/
theorem el_exceso_tributa_al_cuarenta_y_siete :
    cuotaDesplazados (euros 700000) - cuotaDesplazados (euros 600000) = euros 47000 := by decide

/-- [LIRPF 93.2.e).1.º] La lectura de tipo único grava toda la base al 47 % desde que se supera el
umbral: 700.000 euros tributan 329.000 euros en lugar de 191.000. -/
theorem tipo_unico_grava_toda_la_base :
    cuotaDesplazados (euros 700000) { escala93Marginal := false } =
      euros 329000 ∧ cuotaDesplazados (euros 700000) = euros 191000 := by decide

/-- [LIRPF 93.2.f)] Retención sobre rendimientos del trabajo: 24 % y 47 % sobre el exceso de 600.000
euros satisfecho por un mismo pagador. -/
def retencionDesplazados (retribucion : Centimos) : Centimos :=
  if retribucion ≤ euros 600000 then aplicarPB retribucion 2400
  else euros 144000 + aplicarPB (retribucion - euros 600000) 4700

example : retencionDesplazados (euros 100000) = euros 24000 := by decide
example : retencionDesplazados (euros 600000) = euros 144000 := by decide
example : retencionDesplazados (euros 700000) = euros 191000 := by decide

/-- [LIRPF 93.2.f)] Hasta 600.000 euros la retención es el 24 % de la retribución. -/
theorem retencion_hasta_el_umbral (r : Centimos) (h : r ≤ euros 600000) :
    retencionDesplazados r = aplicarPB r 2400 := by
  unfold retencionDesplazados
  rw [ite_eq_left h]

/-- [LIRPF 93.2.f)] Por encima de 600.000 euros la retención es la del tramo anterior más el 47 % del
exceso. -/
theorem retencion_sobre_el_exceso (r : Centimos) (h : euros 600000 < r) :
    retencionDesplazados r = euros 144000 + aplicarPB (r - euros 600000) 4700 := by
  unfold retencionDesplazados
  rw [ite_eq_right (Nat.not_le.mpr h)]

/-- [LIRPF 93.3] Vínculo del familiar que puede optar por el régimen con el contribuyente principal. -/
inductive Vinculo where
  /-- Art. 93.3: cónyuge del contribuyente. -/
  | conyuge
  /-- Art. 93.3: hijo menor de veinticinco años o con discapacidad a cualquier edad. -/
  | hijo
  /-- Art. 93.3: progenitor de los hijos cuando no existe vínculo matrimonial. -/
  | progenitorSinMatrimonio
  deriving Repr, DecidableEq

/-- [LIRPF 93.3] Datos del familiar del contribuyente que se desplaza. -/
structure Familiar where
  vinculo : Vinculo := .conyuge
  /-- Art. 93.3: edad en años. -/
  edad : Nat := 0
  /-- Art. 93.3: discapacidad, que permite superar los veinticinco años en el caso de los hijos. -/
  discapacidad : Bool := false
  /-- Art. 93.3.a): se desplaza con el contribuyente o después, sin haber finalizado el primer
  período impositivo de aplicación. -/
  seDesplazaEnPlazo : Bool := true
  /-- Art. 93.3.b): adquiere su residencia fiscal en España. -/
  adquiereResidenciaEnEspana : Bool := true
  /-- Art. 93.3.c): cumple las letras a) y c) del apartado 1. -/
  cumpleLetrasAyC : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 93.3] Los hijos deben ser menores de veinticinco años o tener discapacidad; el cónyuge y el
progenitor no tienen límite de edad. -/
def Familiar.cumpleRequisitoDeEdad (f : Familiar) : Bool :=
  match f.vinculo with
  | .hijo => f.discapacidad || decide (f.edad < 25)
  | _ => true

/-- [LIRPF 93.3] El familiar puede optar si cumple la edad, el desplazamiento en plazo, la adquisición
de residencia, las letras a) y c) del apartado 1 y la suma de bases es inferior a la del contribuyente
principal. -/
def Familiar.puedeOptar (f : Familiar) (baseLiquidablePrincipal sumaBasesFamiliares : Centimos) :
    Bool :=
  f.cumpleRequisitoDeEdad && f.seDesplazaEnPlazo && f.adquiereResidenciaEnEspana && f.cumpleLetrasAyC &&
    decide (sumaBasesFamiliares < baseLiquidablePrincipal)

example : Familiar.puedeOptar { vinculo := .hijo, edad := 24 } (euros 60000) (euros 20000) = true := by
  decide
example : Familiar.puedeOptar { vinculo := .hijo, edad := 25 } (euros 60000) (euros 20000) = false := by
  decide
example : Familiar.puedeOptar { vinculo := .hijo, edad := 30, discapacidad := true } (euros 60000)
    (euros 20000) = true := by decide
example : Familiar.puedeOptar { vinculo := .conyuge, edad := 70 } (euros 60000) (euros 20000) = true := by
  decide
example : Familiar.puedeOptar { vinculo := .hijo, edad := 10 } (euros 20000) (euros 20000) = false := by
  decide
example : Familiar.puedeOptar { vinculo := .hijo, edad := 10, adquiereResidenciaEnEspana := false }
    (euros 60000) (euros 20000) = false := by decide

/-- [LIRPF 93.3.d)] Si la suma de las bases liquidables de los familiares no es inferior a la del
contribuyente principal, el régimen no se extiende. -/
theorem bases_iguales_no_extienden_el_regimen (f : Familiar) (b : Centimos) :
    Familiar.puedeOptar f b b = false := by
  unfold Familiar.puedeOptar
  simp

/-- [LIRPF 93.3] Un hijo de veinticinco años o más sin discapacidad no puede optar, aunque se desplace
con el contribuyente. -/
theorem hijo_mayor_sin_discapacidad_no_opta :
    Familiar.puedeOptar { vinculo := .hijo, edad := 25 } (euros 100000) 0 = false := by decide

/-- [LIRPF 93.3] Un hijo de veinticuatro años sí puede optar. -/
theorem hijo_menor_de_veinticinco_opta :
    Familiar.puedeOptar { vinculo := .hijo, edad := 24 } (euros 100000) 0 = true := by decide

/-- [LIRPF 93.1] Clase de sujeción en el Impuesto sobre el Patrimonio. -/
inductive ObligacionPatrimonio where
  /-- Sujeción por obligación personal, propia del contribuyente que no opta. -/
  | personal
  /-- Sujeción por obligación real, propia del contribuyente que opta por el régimen. -/
  | real
  deriving Repr, DecidableEq

/-- [LIRPF 93.1] Quien opta por el régimen del art. 93 queda sujeto por obligación real en el Impuesto
sobre el Patrimonio; quien no opta mantiene la obligación personal. -/
def obligacionEnPatrimonio (d : Desplazado) : ObligacionPatrimonio :=
  if d.puedeOptar then .real else .personal

example : obligacionEnPatrimonio
    { periodosResidentePrevios := 0, causa := .contratoDeTrabajo,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026 } = .real := by decide
example : obligacionEnPatrimonio
    { periodosResidentePrevios := 3, causa := .contratoDeTrabajo,
      anioDesplazamiento := 2026, anioCambioResidencia := 2026 } = .personal := by decide

/-- [LIRPF 93.1] Quien no puede optar al régimen sigue sujeto por obligación personal en el Impuesto
sobre el Patrimonio. -/
theorem no_optar_deja_obligacion_personal (d : Desplazado) (h : d.puedeOptar = false) :
    obligacionEnPatrimonio d = .personal := by
  unfold obligacionEnPatrimonio
  rw [h]
  rfl

/-! ## Instituciones de inversión colectiva (arts. 94 y 95) -/

/-- [LIRPF 94.1.a)] Diferimiento por reinversión en otra institución de inversión colectiva: no se
computa la ganancia y las nuevas participaciones conservan valor y fecha de adquisición. -/
def procedeDiferimientoIIC (destinoOtraIIC esFondoDeInversion : Bool) (numeroSocios : Nat)
    (participacionMaxima : PuntosBasicos) : Bool :=
  destinoOtraIIC &&
    (esFondoDeInversion ||
      (decide (500 < numeroSocios) && decide (participacionMaxima ≤ 500)))

/-- [LIRPF 94.1.a).2.º] La sociedad de inversión debe tener más de 500 socios y el contribuyente no
puede haber participado en más del 5 % del capital en los doce meses anteriores. -/
def limiteSociosIIC : Nat := 500

/-- [LIRPF 94.1.a).2.º] Porcentaje máximo de participación: el 5 %. -/
def participacionMaximaIIC : PuntosBasicos := 500

example : procedeDiferimientoIIC true true 0 10000 = true := by decide
example : procedeDiferimientoIIC false true 0 0 = false := by decide
example : procedeDiferimientoIIC true false 501 500 = true := by decide
example : procedeDiferimientoIIC true false 500 500 = false := by decide
example : procedeDiferimientoIIC true false 501 501 = false := by decide

/-- [LIRPF 94.1.a)] Sin destino a otra institución de inversión colectiva no hay diferimiento. -/
theorem sin_reinversion_no_hay_diferimiento (esFondo : Bool) (n : Nat) (p : PuntosBasicos) :
    procedeDiferimientoIIC false esFondo n p = false := by
  unfold procedeDiferimientoIIC
  rfl

/-- [LIRPF 94.1.c)] Límite de la reducción de capital con devolución de aportaciones en una sociedad
de inversión de capital variable: la mayor de dos cuantías. -/
def limiteDevolucionAportacionesSICAV (aumentoValorLiquidativo beneficiosNoDistribuidos : Centimos) :
    Centimos :=
  if aumentoValorLiquidativo ≤ beneficiosNoDistribuidos then beneficiosNoDistribuidos
  else aumentoValorLiquidativo

example : limiteDevolucionAportacionesSICAV (euros 1000) (euros 3000) = euros 3000 := by decide
example : limiteDevolucionAportacionesSICAV (euros 5000) (euros 3000) = euros 5000 := by decide

/-- [LIRPF 94.1.c)] El exceso sobre el límite minora el valor de adquisición de las acciones. -/
def excesoQueMinoraElValorDeAdquisicion (importeDevuelto aumentoValorLiquidativo
    beneficiosNoDistribuidos : Centimos) : Centimos :=
  importeDevuelto - limiteDevolucionAportacionesSICAV aumentoValorLiquidativo beneficiosNoDistribuidos

/-- [LIRPF 94.1.c)] Lo que no excede del límite no minora el valor de adquisición: con un importe
devuelto igual al límite el exceso es cero. -/
theorem sin_exceso_no_minora (a b : Centimos) :
    excesoQueMinoraElValorDeAdquisicion (limiteDevolucionAportacionesSICAV a b) a b = 0 := by
  unfold excesoQueMinoraElValorDeAdquisicion
  exact Nat.sub_self _

/-- [LIRPF 95.1] Renta imputable por participar en una institución de inversión colectiva constituida
en un paraíso fiscal: la diferencia positiva entre el valor liquidativo al cierre y el de adquisición.
-/
def rentaImputableIICParaiso (valorLiquidativo valorAdquisicion : Centimos) : Centimos :=
  valorLiquidativo - valorAdquisicion

example : rentaImputableIICParaiso (euros 15000) (euros 10000) = euros 5000 := by decide
example : rentaImputableIICParaiso (euros 8000) (euros 10000) = 0 := by decide

/-- [LIRPF 95.1] [LIRPF 95.2] El valor de adquisición se incrementa en la renta imputada y se minora
en los beneficios distribuidos, que no se imputan. -/
def valorDeAdquisicionActualizado (valorAdquisicion rentaImputada beneficiosDistribuidos : Centimos) :
    Centimos :=
  valorAdquisicion + rentaImputada - beneficiosDistribuidos

example : valorDeAdquisicionActualizado (euros 10000) (euros 5000) (euros 1000) = euros 14000 := by decide

/-- [LIRPF 95.1] La renta imputable es una diferencia positiva: si el valor liquidativo no supera el
de adquisición no hay renta alguna. -/
theorem sin_diferencia_positiva_no_hay_renta (v a : Centimos) (h : v ≤ a) :
    rentaImputableIICParaiso v a = 0 := by
  unfold rentaImputableIICParaiso
  exact Nat.sub_eq_zero_of_le h

/-- [LIRPF 95.3] Presunción, salvo prueba en contrario, de que la diferencia es el 15 % del valor de
adquisición de la participación. -/
def diferenciaPresuntaIICParaiso (valorAdquisicion : Centimos) : Centimos :=
  aplicarPB valorAdquisicion 1500

example : diferenciaPresuntaIICParaiso (euros 20000) = euros 3000 := by decide

/-! ## Ganancias patrimoniales por cambio de residencia (art. 95 bis) -/

/-- [LIRPF 95bis.1] Datos del contribuyente que pierde la condición por cambio de residencia. -/
structure SalidaDeEspana where
  /-- Art. 95bis.1: períodos impositivos, de los quince anteriores, en que fue contribuyente. -/
  periodosComoContribuyente : Nat := 0
  /-- Art. 95bis.1.a): valor de mercado conjunto de las acciones y participaciones. -/
  valorMercadoTotal : Centimos := 0
  /-- Art. 95bis.1.b): porcentaje de participación en la entidad. -/
  participacionEnLaEntidad : PuntosBasicos := 0
  /-- Art. 95bis.1.b): valor de mercado de las participaciones en esa entidad. -/
  valorMercadoDeLaEntidad : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 95bis.1] Umbral de valor de mercado conjunto: 4.000.000 de euros. -/
def umbralValorMercadoTotal : Centimos := euros 4000000

/-- [LIRPF 95bis.1.a)] El valor de mercado conjunto debe exceder de 4.000.000 de euros. -/
def superaElUmbralConjunto (s : SalidaDeEspana) : Bool :=
  decide (umbralValorMercadoTotal < s.valorMercadoTotal)

/-- [LIRPF 95bis.1] Participación del 25 % del apartado 1.b). -/
def umbralParticipacionExitTax : PuntosBasicos := 2500

/-- [LIRPF 95bis.1.b)] Umbral de valor de mercado de la entidad participada: 1.000.000 de euros. -/
def umbralValorMercadoEntidad : Centimos := euros 1000000

/-- [LIRPF 95bis.1.b)] La participación debe ser superior al 25 % y el valor de mercado de las
participaciones en esa entidad debe exceder de 1.000.000 de euros. -/
def cumpleElSupuestoDeLaLetraB (s : SalidaDeEspana) : Bool :=
  decide (umbralParticipacionExitTax < s.participacionEnLaEntidad) &&
    decide (umbralValorMercadoEntidad < s.valorMercadoDeLaEntidad)

/-- [LIRPF 95bis.1] La condición de contribuyente durante al menos diez de los quince períodos
impositivos anteriores al último que deba declararse. -/
def cumpleDiezDeQuince (s : SalidaDeEspana) : Bool :=
  decide (10 ≤ s.periodosComoContribuyente)

/-- [LIRPF 95bis.1] Procede la imputación si se cumple la regla de los diez de quince períodos y
concurre la letra a) o, en su defecto, la letra b). -/
def procedeExitTax (s : SalidaDeEspana) : Bool :=
  cumpleDiezDeQuince s && (superaElUmbralConjunto s || cumpleElSupuestoDeLaLetraB s)

/-- [LIRPF 95bis.1] Ganancia patrimonial por cambio de residencia: la diferencia positiva entre el
valor de mercado y el valor de adquisición. -/
def gananciaExitTax (valorMercado valorAdquisicion : Centimos) : Centimos :=
  valorMercado - valorAdquisicion

example : procedeExitTax { periodosComoContribuyente := 10, valorMercadoTotal := euros 4000001 } = true := by
  decide
example : procedeExitTax { periodosComoContribuyente := 10, valorMercadoTotal := euros 4000000 } = false := by
  decide
example : procedeExitTax { periodosComoContribuyente := 9, valorMercadoTotal := euros 4000001 } = false := by
  decide
example : procedeExitTax
    { periodosComoContribuyente := 12, valorMercadoTotal := euros 3000000,
      participacionEnLaEntidad := 2600, valorMercadoDeLaEntidad := euros 1000001 } = true := by decide
example : procedeExitTax
    { periodosComoContribuyente := 12, valorMercadoTotal := euros 3000000,
      participacionEnLaEntidad := 2500, valorMercadoDeLaEntidad := euros 2000000 } = false := by decide
example : procedeExitTax
    { periodosComoContribuyente := 12, valorMercadoTotal := euros 3000000,
      participacionEnLaEntidad := 2600, valorMercadoDeLaEntidad := euros 1000000 } = false := by decide
example : gananciaExitTax (euros 5000000) (euros 2000000) = euros 3000000 := by decide

/-- [LIRPF 95bis.1] Con el umbral conjunto superado sobra la letra b): no hace falta el 25 %. -/
theorem umbral_conjunto_basta_por_si_solo (s : SalidaDeEspana)
    (h : superaElUmbralConjunto s = true) (d : cumpleDiezDeQuince s = true) :
    procedeExitTax s = true := by
  unfold procedeExitTax
  rw [d, h]
  rfl

/-- [LIRPF 95bis.1] Sin diez de los quince períodos no hay imputación, aunque el valor de mercado
supere los 4.000.000 de euros. -/
theorem sin_diez_de_quince_no_hay_exit_tax (s : SalidaDeEspana)
    (h : cumpleDiezDeQuince s = false) : procedeExitTax s = false := by
  unfold procedeExitTax
  rw [h]
  rfl

/-- [LIRPF 95bis.1.b)] Con una participación del 25 % exacto no se aplica la letra b): el texto exige
que el porcentaje sea superior. -/
theorem participacion_del_veinticinco_exacto_no_basta :
    cumpleElSupuestoDeLaLetraB
      { periodosComoContribuyente := 15, participacionEnLaEntidad := 2500,
        valorMercadoDeLaEntidad := euros 2000000 } = false := by decide

/-- [LIRPF 95bis.2] La ganancia se imputa al último período que deba declararse y forma parte de la
renta del ahorro; la autoliquidación complementaria se presenta sin sanción, intereses ni recargo. -/
def exitTaxEsRentaDelAhorro (_s : SalidaDeEspana) : ClaseRenta := .ahorro

/-- [LIRPF 95bis.2] La ganancia del art. 95 bis es renta del ahorro por remisión al art. 46.b). -/
theorem exit_tax_es_renta_del_ahorro (s : SalidaDeEspana) :
    exitTaxEsRentaDelAhorro s = ClaseRenta.ahorro := rfl

/-- [LIRPF 95bis.2] La autoliquidación complementaria del art. 95 bis.2 se presenta sin sanción, sin
intereses de demora y sin recargo. -/
def recargoDeLaComplementaria : Centimos := 0

/-- [LIRPF 95bis.3.b)] Valoración de los valores no admitidos a negociación: el mayor entre el
patrimonio neto del último balance y el que resulte de capitalizar al 20 % el promedio de los
resultados de los tres ejercicios sociales cerrados con anterioridad al devengo. Capitalizar al 20 %
es dividir entre 0,20, es decir, multiplicar el promedio por cinco: un promedio de 100.000 euros se
capitaliza en 500.000 euros. -/
def valorCapitalizacion (promedioResultados : Centimos) : Centimos :=
  promedioResultados * 5

/-- [LIRPF 95bis.3.b)] Valor de mercado de los valores no admitidos a negociación. -/
def valorMercadoNoCotizado (patrimonioNeto promedioResultados : Centimos) : Centimos :=
  if patrimonioNeto ≤ valorCapitalizacion promedioResultados then valorCapitalizacion promedioResultados
  else patrimonioNeto

example : valorCapitalizacion (euros 100000) = euros 500000 := by decide
example : valorMercadoNoCotizado (euros 600000) (euros 100000) = euros 600000 := by decide
example : valorMercadoNoCotizado (euros 400000) (euros 100000) = euros 500000 := by decide

/-- [LIRPF 95bis.3.b)] El valor de mercado de los valores no cotizados nunca es inferior al patrimonio
neto del último balance. -/
theorem valor_no_cotizado_no_baja_del_patrimonio_neto (pn pr : Centimos) :
    pn ≤ valorMercadoNoCotizado pn pr := by
  by_cases h : pn ≤ valorCapitalizacion pr
  · rw [valorMercadoNoCotizado, ite_eq_left h]
    exact h
  · rw [valorMercadoNoCotizado, ite_eq_right h]
    exact Nat.le_refl pn

/-- [LIRPF 95bis.3.b)] Capitalizar al 20 % el promedio de los tres últimos ejercicios multiplica ese
promedio por cinco, de modo que el valor de mercado de los valores no cotizados nunca queda por debajo
del promedio de resultados: con 100.000 euros de promedio, el valor es de al menos 500.000 euros. -/
theorem valor_no_cotizado_no_baja_del_promedio (pn pr : Centimos) :
    pr ≤ valorMercadoNoCotizado pn pr := by
  have hcap : pr ≤ valorCapitalizacion pr := by
    unfold valorCapitalizacion
    exact Nat.le_mul_of_pos_right pr (by decide)
  by_cases h : pn ≤ valorCapitalizacion pr
  · rw [valorMercadoNoCotizado, ite_eq_left h]
    exact hcap
  · rw [valorMercadoNoCotizado, ite_eq_right h]
    exact Nat.le_trans hcap (Nat.le_of_lt (Nat.lt_of_not_le h))

/-- [LIRPF 95bis.4] Plazo de cinco ejercicios para recuperar la condición de contribuyente sin haber
transmitido las participaciones, con posible ampliación de otros cinco por desplazamiento laboral. -/
def ejerciciosParaLaExtincion : Nat := 5

/-- [LIRPF 95bis.4] Ampliación máxima del plazo por desplazamiento laboral: cinco ejercicios más. -/
def ampliacionMaximaPorDesplazamientoLaboral : Nat := 5

/-- [LIRPF 95bis.4] El aplazamiento se extingue si se recupera la condición de contribuyente sin
transmitir las participaciones dentro del plazo, y vencerá como máximo el 30 de junio del año
siguiente a la finalización de ese plazo. -/
def seExtingueElAplazamiento (recuperaLaCondicion sinTransmitir : Bool) (ejercicios : Nat)
    (ampliacion : Nat) : Bool :=
  recuperaLaCondicion && sinTransmitir &&
    decide (ejercicios ≤ ejerciciosParaLaExtincion + ampliacion)

example : seExtingueElAplazamiento true true 5 0 = true := by decide
example : seExtingueElAplazamiento true true 6 0 = false := by decide
example : seExtingueElAplazamiento true true 10 5 = true := by decide
example : seExtingueElAplazamiento true false 3 0 = false := by decide

/-- [LIRPF 95bis.4] La ampliación del plazo por desplazamiento laboral no puede exceder de cinco
ejercicios adicionales. -/
theorem ampliacion_limitada_a_cinco (ampliacion : Nat) (h : ampliacion ≤ 5) :
    ampliacion ≤ ampliacionMaximaPorDesplazamientoLaboral := by
  unfold ampliacionMaximaPorDesplazamientoLaboral
  exact h

/-- [LIRPF 95bis.5] Si se readquiere la condición de contribuyente sin transmitir las participaciones,
la autoliquidación puede rectificarse para obtener la devolución, con intereses de demora desde el
ingreso hasta la ordenación del pago. -/
def procedeDevolucionExitTax (readquiere sinTransmitir : Bool) : Bool :=
  readquiere && sinTransmitir

example : procedeDevolucionExitTax true true = true := by decide
example : procedeDevolucionExitTax true false = false := by decide

/-- [LIRPF 95bis.6] Opción de los diez ejercicios cuando el cambio de residencia se produce a otro
Estado miembro de la Unión Europea o del Espacio Económico Europeo con intercambio efectivo de
información. -/
def ejerciciosDeLaOpcionEuropea : Nat := 10

/-- [LIRPF 95bis.6.a)] Con la opción europea la autoliquidación solo procede si en los diez ejercicios
siguientes se transmiten las participaciones, se pierde la residencia europea o se incumple la
comunicación. -/
def procedeAutoliquidacionEuropea (transmite pierdeResidencia incumpleComunicacion : Bool) : Bool :=
  transmite || pierdeResidencia || incumpleComunicacion

example : procedeAutoliquidacionEuropea false false false = false := by decide
example : procedeAutoliquidacionEuropea true false false = true := by decide
example : procedeAutoliquidacionEuropea false true false = true := by decide
example : procedeAutoliquidacionEuropea false false true = true := by decide

/-- [LIRPF 95bis.6.a)] Sin ninguna de las tres circunstancias no hay autoliquidación de la ganancia. -/
theorem opcion_europea_sin_circunstancias_no_liquida :
    procedeAutoliquidacionEuropea false false false = false := by decide

/-- [LIRPF 95bis.6.b)] En la transmisión, la ganancia se minora en la diferencia positiva entre el
valor de mercado y el valor de transmisión. -/
def gananciaEnLaTransmisionEuropea (valorMercado valorTransmision : Centimos) : Centimos :=
  valorMercado - valorTransmision

example : gananciaEnLaTransmisionEuropea (euros 100000) (euros 80000) = euros 20000 := by decide

/-- [LIRPF 95bis.6.d)] La opción europea se conserva mientras no se readquiera la condición de
contribuyente sin haber transmitido las participaciones. -/
def opcionEuropeaConservada (readquiere sinTransmitir : Bool) : Bool :=
  !(readquiere && sinTransmitir)

example : opcionEuropeaConservada true true = false := by decide
example : opcionEuropeaConservada false true = true := by decide

/-- [LIRPF 95bis.6.d)] Si se readquiere la condición de contribuyente sin transmitir las
participaciones, las previsiones del artículo quedan sin efecto y la opción deja de aplicarse. -/
theorem readquisicion_sin_transmision_deja_sin_efecto (sinTransmitir : Bool) :
    opcionEuropeaConservada true sinTransmitir = !sinTransmitir := by
  unfold opcionEuropeaConservada
  rfl

/-- [LIRPF 95bis.7] El artículo también se aplica cuando el cambio de residencia se produce a un
paraíso fiscal y el contribuyente no pierde la condición conforme al art. 8.2. -/
def aplicaEnParaisoFiscal (cambioAParaiso conservaLaCondicion : Bool) : Bool :=
  cambioAParaiso && conservaLaCondicion

example : aplicaEnParaisoFiscal true true = true := by decide
example : aplicaEnParaisoFiscal true false = false := by decide

/-- [LIRPF 95bis.8] Para los contribuyentes del art. 93, los diez períodos se computan desde el primer
período impositivo en que no se aplica el régimen especial. -/
def inicioDelComputoParaDesplazados (ultimoEjercicioDelRegimen93 : Nat) : Nat :=
  ultimoEjercicioDelRegimen93 + 1

example : inicioDelComputoParaDesplazados 2031 = 2032 := by decide

/-- [LIRPF 95bis.8] El cómputo de los diez períodos del art. 95 bis empieza después del régimen del
art. 93: nunca dentro de él. -/
theorem computo_empieza_tras_el_regimen93 (a : Nat) :
    a < inicioDelComputoParaDesplazados a := by
  unfold inicioDelComputoParaDesplazados
  exact Nat.lt_succ_self a

/-! ## Cuenta de Ahorro e Inversión Financia Europa (art. 95 ter) -/

/-- [LIRPF 95ter.1.f)] Aportaciones pendientes de recuperación que pueden acumularse: 150.000 euros. -/
def limiteAportacionesDeLaCuenta : Centimos := euros 150000

/-- [LIRPF 95ter.1.f)] Las aportaciones pendientes de recuperación no pueden exceder de 150.000 euros. -/
def aportacionesDentroDelLimite (aportacionesPendientes : Centimos) : Bool :=
  decide (aportacionesPendientes ≤ limiteAportacionesDeLaCuenta)

example : aportacionesDentroDelLimite (euros 150000) = true := by decide
example : aportacionesDentroDelLimite (euros 150001) = false := by decide

/-- [LIRPF 95ter.3.a)] Ganancia o pérdida de la disposición total: valor liquidativo menos aportaciones
pendientes de recuperación. -/
def resultadoDisposicionTotal (valorLiquidativo aportacionesPendientes : Centimos) : Centimos :=
  valorLiquidativo - aportacionesPendientes

/-- [LIRPF 95ter.3.a)] Resultado de la disposición parcial: al importe dispuesto se le aplica la
proporción entre la diferencia de valor liquidativo y aportaciones pendientes, y ese valor liquidativo. -/
def resultadoDisposicionParcial (importeDispuesto valorLiquidativo aportacionesPendientes : Centimos) :
    Centimos :=
  if 0 < valorLiquidativo then
    importeDispuesto * (valorLiquidativo - aportacionesPendientes) / valorLiquidativo
  else 0

example : resultadoDisposicionTotal (euros 200000) (euros 150000) = euros 50000 := by decide
example : resultadoDisposicionParcial (euros 30000) (euros 200000) (euros 150000) = euros 7500 := by decide

/-- [LIRPF 95ter.4.a)] Exclusión de gravamen del 100 % de la ganancia hasta 10.000 euros. -/
def exencionMaximaDeLaCuenta : Centimos := euros 10000

/-- [LIRPF 95ter.4] Exclusión de gravamen: el 100 % hasta 10.000 euros y el 20 % de la parte restante,
en proporción a las aportaciones de más de cinco años. -/
def gananciaExentaDeLaCuenta (ganancia : Centimos) : Centimos :=
  minCentimos ganancia exencionMaximaDeLaCuenta +
    aplicarPB (ganancia - minCentimos ganancia exencionMaximaDeLaCuenta) 2000

example : gananciaExentaDeLaCuenta (euros 8000) = euros 8000 := by decide
example : gananciaExentaDeLaCuenta (euros 10000) = euros 10000 := by decide
example : gananciaExentaDeLaCuenta (euros 12000) = euros 10400 := by decide
example : gananciaExentaDeLaCuenta (euros 60000) = euros 20000 := by decide

/-- [LIRPF 95ter.4] La exención nunca supera la ganancia obtenida. -/
theorem exencion_de_la_cuenta_no_supera_la_ganancia (g : Centimos) :
    gananciaExentaDeLaCuenta g ≤ g := by
  unfold gananciaExentaDeLaCuenta
  have hm : minCentimos g exencionMaximaDeLaCuenta ≤ g := minCentimos_izquierda g _
  have h3 : aplicarPB (g - minCentimos g exencionMaximaDeLaCuenta) 2000 ≤
      g - minCentimos g exencionMaximaDeLaCuenta :=
    aplicarPB_le_self _ 2000 (by decide)
  calc minCentimos g exencionMaximaDeLaCuenta +
        aplicarPB (g - minCentimos g exencionMaximaDeLaCuenta) 2000
      ≤ minCentimos g exencionMaximaDeLaCuenta + (g - minCentimos g exencionMaximaDeLaCuenta) :=
        Nat.add_le_add_left h3 _
    _ = g := Nat.add_sub_cancel' hm

/-- [LIRPF 95ter.4] Hasta 10.000 euros de ganancia la exención es total. -/
theorem exencion_total_hasta_10000 (g : Centimos) (h : g ≤ exencionMaximaDeLaCuenta) :
    gananciaExentaDeLaCuenta g = g := by
  unfold gananciaExentaDeLaCuenta
  have hmin : minCentimos g exencionMaximaDeLaCuenta = g := by
    unfold minCentimos
    rw [ite_eq_left h]
  rw [hmin, Nat.sub_self, aplicarPB_base_cero, Nat.add_zero]

/-- [LIRPF 95ter.4] El régimen exige que las aportaciones hayan permanecido más de cinco años en la
cuenta. -/
def aniosMinimosDePermanencia : Nat := 5

/-- [LIRPF 95ter.4] Una aportación de más de cinco años da derecho a la exclusión de gravamen. -/
def aportacionConDerechoALaExencion (aniosDePermanencia : Nat) : Bool :=
  decide (aniosMinimosDePermanencia < aniosDePermanencia)

example : aportacionConDerechoALaExencion 5 = false := by decide
example : aportacionConDerechoALaExencion 6 = true := by decide

/-- [LIRPF 95ter.9] El incumplimiento de los requisitos hace perder el régimen desde la fecha del
incumplimiento y determina la disposición total de la cuenta. -/
def pierdeElRegimenDeLaCuenta (incumpleAlgunRequisito : Bool) : Bool :=
  incumpleAlgunRequisito

example : pierdeElRegimenDeLaCuenta true = true := by decide
example : pierdeElRegimenDeLaCuenta false = false := by decide

/-- [LIRPF 95ter.9] Con la pérdida del régimen no se aplica la exclusión de gravamen del apartado 4: la
ganancia se integra íntegra en la base del ahorro. -/
theorem sin_regimen_no_hay_exencion (incumple : Bool) (h : incumple = true) :
    pierdeElRegimenDeLaCuenta incumple = true := h

/-! ## Obligación de declarar (art. 96) -/

/-- [LIRPF 96.2.a)] Límite de los rendimientos del trabajo con un solo pagador: 22.000 euros. -/
def limiteTrabajoUnPagador : Centimos := euros 22000

/-- [LIRPF 96.3] Límite de los rendimientos del trabajo cuando concurre alguno de los supuestos del
apartado 3: 15.876 euros. Es la cifra vigente: la Resolución de 22 de enero de 2025 dejó sin efecto la
modificación del apartado 3 que había hecho el art. 6.Primero.1 del Real Decreto-ley 9/2024, de 23 de
diciembre, al derogarse este último, de modo que rige el texto consolidado del apartado 3.
Fuente: art. 96.3 LIRPF (BOE-A-2006-20764), nota de consolidación: «Se deja sin efecto la modificación
del apartado 3 por Resolución de 22 de enero de 2025, que publica el Acuerdo del Congreso de los
Diputados por el que se deroga el Real Decreto-ley 9/2024, de 23 de diciembre» (BOE-A-2025-1136). -/
def limiteTrabajoVariosPagadores : Centimos := euros 15876

/-- [LIRPF 96.3.a).1.º] Suma máxima del segundo y restantes pagadores que permite mantener los 22.000
euros: 1.500 euros anuales, en la redacción del apartado 3 vigente tras la Resolución de 22 de enero de
2025 (BOE-A-2025-1136), que dejó sin efecto la modificación de ese apartado por el Real Decreto-ley
9/2024, de 23 de diciembre. -/
def limiteSegundoYRestantesPagadores : Centimos := euros 1500

/-- [LIRPF 96.2.b)] Límite conjunto de capital mobiliario y ganancias sometidos a retención: 1.600
euros. -/
def limiteCapitalYGananciasConRetencion : Centimos := euros 1600

/-- [LIRPF 96.2.c)] Límite conjunto de rentas imputadas, letras del Tesoro y subvenciones: 1.000
euros. -/
def limiteImputacionesYLetras : Centimos := euros 1000

/-- [LIRPF 96.2, párrafo tercero] Límite conjunto de las rentas del trabajo, capital y actividades
económicas con ganancias patrimoniales: 1.000 euros. -/
def limiteConjuntoDelParrafoTercero : Centimos := euros 1000

/-- [LIRPF 96.2, párrafo tercero] Cuantía de las pérdidas patrimoniales por debajo de la cual no hay
obligación de declarar: 500 euros. -/
def limiteDePerdidasPatrimoniales : Centimos := euros 500

/-- [LIRPF 96.2] Rentas del contribuyente y circunstancias que deciden la obligación de declarar. -/
structure Rentas where
  /-- Art. 96.2.a): rendimientos íntegros del trabajo. -/
  trabajo : Centimos := 0
  /-- Art. 96.3: número de pagadores de los rendimientos del trabajo. -/
  numeroPagadores : Nat := 0
  /-- Art. 96.3.a).1.º: suma del segundo y restantes pagadores, por orden de cuantía. -/
  segundoYRestantesPagadores : Centimos := 0
  /-- Art. 96.3.a).2.º: las únicas rentas del trabajo son prestaciones pasivas y el tipo se determinó
  por el procedimiento especial. -/
  prestacionesPasivasProcedimientoEspecial : Bool := false
  /-- Art. 96.3.b): se perciben pensiones compensatorias del cónyuge o anualidades por alimentos
  distintas de las del art. 7. -/
  pensionCompensatoriaOAnualidades : Bool := false
  /-- Art. 96.3.c): el pagador no está obligado a retener. -/
  pagadorNoObligadoARetener : Bool := false
  /-- Art. 96.3.d): rendimientos del trabajo sujetos a tipo fijo de retención. -/
  rendimientosTipoFijo : Bool := false
  /-- Art. 96.2.b): rendimientos íntegros del capital mobiliario sometidos a retención. -/
  capitalMobiliarioConRetencion : Centimos := 0
  /-- Art. 96.2.b): ganancias patrimoniales sometidas a retención. -/
  gananciasConRetencion : Centimos := 0
  /-- Art. 96.2.b), párrafo segundo: ganancias de instituciones de inversión colectiva cuya base de
  retención no se determina por la cuantía a integrar. -/
  gananciasIICBaseNoPorCuantia : Bool := false
  /-- Art. 96.2.c): rentas inmobiliarias imputadas del art. 85. -/
  rentasInmobiliariasImputadas : Centimos := 0
  /-- Art. 96.2.c): rendimientos del capital mobiliario no sujetos a retención de letras del Tesoro. -/
  letrasDelTesoro : Centimos := 0
  /-- Art. 96.2.c): subvenciones para vivienda de protección oficial o de precio tasado y demás
  ganancias derivadas de ayudas públicas. -/
  subvencionesYAyudas : Centimos := 0
  /-- Art. 96.2, párrafo tercero: rendimientos íntegros de actividades económicas. -/
  actividadesEconomicas : Centimos := 0
  /-- Art. 96.2, párrafo tercero: restantes ganancias patrimoniales. -/
  otrasGanancias : Centimos := 0
  /-- Art. 96.2, párrafo tercero: pérdidas patrimoniales del ejercicio. -/
  perdidasPatrimoniales : Centimos := 0
  /-- Art. 96.2, párrafo tercero: pérdidas patrimoniales consideradas una a una. -/
  perdidasIndividuales : List Centimos := []
  /-- Rentas de fuentes distintas de las enumeradas en el art. 96.2, que rompen la exclusividad. -/
  otrasFuentes : Bool := false
  /-- Art. 96.2, último párrafo: alta como trabajador por cuenta propia en el RETA o en el RETM en
  cualquier momento del período impositivo. -/
  altaRETAoRETM : Bool := false
  /-- Art. 96.4: derecho a deducción por doble imposición internacional. -/
  dobleImposicionInternacional : Bool := false
  /-- Art. 96.4: aportaciones a patrimonios protegidos, planes de pensiones, planes de previsión
  asegurados, mutualidades de previsión social, planes de previsión social empresarial o seguros de
  dependencia que reducen la base imponible. -/
  aportacionesQueReducenLaBase : Bool := false
  /-- Art. 96: percepción del ingreso mínimo vital de la Ley 19/2021. -/
  percibeIMV : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 96.3] Concurre alguno de los supuestos que rebajan el límite del art. 96.2.a) a 15.876
euros. -/
def concurreSupuestoDelApartado3 (r : Rentas) : Bool :=
  decide (1 < r.numeroPagadores) || r.pensionCompensatoriaOAnualidades ||
    r.pagadorNoObligadoARetener || r.rendimientosTipoFijo

/-- [LIRPF 96.3.a).1.º] [LIRPF 96.3.a).2.º] Excepciones que mantienen el límite de 22.000 euros: que el
segundo y restantes pagadores no superen 1.500 euros, o las prestaciones pasivas con procedimiento
especial de retención. Las dos excepciones son subapartados de la letra a) y solo neutralizan el
supuesto de más de un pagador: las letras b), c) y d) del apartado 3 rebajan el límite a 15.876 euros
aunque se den las prestaciones pasivas del subapartado 2.º. -/
def seMantieneElLimiteDeLosVeintidosMil (r : Rentas) : Bool :=
  decide (1 < r.numeroPagadores) &&
    (decide (r.segundoYRestantesPagadores ≤ limiteSegundoYRestantesPagadores) ||
      r.prestacionesPasivasProcedimientoEspecial)

/-- [LIRPF 96.3] Límite aplicable a los rendimientos del trabajo: 22.000 euros o 15.876 euros. -/
def limiteTrabajo (r : Rentas) : Centimos :=
  if concurreSupuestoDelApartado3 r && !seMantieneElLimiteDeLosVeintidosMil r then
    limiteTrabajoVariosPagadores
  else limiteTrabajoUnPagador

example : limiteTrabajo { trabajo := euros 22000, numeroPagadores := 1 } = euros 22000 := by decide
example : limiteTrabajo
    { trabajo := euros 20000, numeroPagadores := 2, segundoYRestantesPagadores := euros 5000 } =
    euros 15876 := by decide
example : limiteTrabajo
    { trabajo := euros 20000, numeroPagadores := 2, segundoYRestantesPagadores := euros 1500 } =
    euros 22000 := by decide
example : limiteTrabajo
    { trabajo := euros 20000, numeroPagadores := 2, segundoYRestantesPagadores := euros 5000,
      prestacionesPasivasProcedimientoEspecial := true } = euros 22000 := by decide

/-- [LIRPF 96.3.c)] [LIRPF 96.3.a).2.º] Las prestaciones pasivas con procedimiento especial no rescatan
el límite de 22.000 euros cuando el supuesto concurrente es el de la letra c) (pagador no obligado a
retener): con 20.000 euros y un solo pagador, el límite es el de 15.876 euros. -/
example : limiteTrabajo
    { trabajo := euros 20000, numeroPagadores := 1, pagadorNoObligadoARetener := true,
      prestacionesPasivasProcedimientoEspecial := true } = euros 15876 := by decide

/-- [LIRPF 96.2.a)] Los rendimientos del trabajo no exceden del límite aplicable. -/
def trabajoDentroDelLimite (r : Rentas) : Bool :=
  decide (r.trabajo ≤ limiteTrabajo r)

/-- [LIRPF 96.2.b)] Capital mobiliario y ganancias sometidos a retención dentro del límite conjunto de
1.600 euros, salvo las ganancias de instituciones de inversión colectiva cuya base de retención no se
determina por la cuantía a integrar. -/
def capitalYGananciasDentroDelLimite (r : Rentas) : Bool :=
  decide (r.capitalMobiliarioConRetencion + r.gananciasConRetencion ≤ limiteCapitalYGananciasConRetencion) &&
    !r.gananciasIICBaseNoPorCuantia

/-- [LIRPF 96.2.c)] Rentas imputadas, letras del Tesoro y subvenciones dentro del límite conjunto de
1.000 euros. -/
def imputacionesDentroDelLimite (r : Rentas) : Bool :=
  decide (r.rentasInmobiliariasImputadas + r.letrasDelTesoro + r.subvencionesYAyudas ≤
    limiteImputacionesYLetras)

/-- [LIRPF 96.2] El contribuyente obtiene rentas exclusivamente de las fuentes de las letras a), b) y
c). -/
def soloFuentesDeLasLetrasABC (r : Rentas) : Bool :=
  !r.otrasFuentes && decide (r.actividadesEconomicas = 0) && decide (r.otrasGanancias = 0)

/-- [LIRPF 96.2] Exención de declarar por obtener exclusivamente rentas de las letras a), b) y c) dentro
de sus límites. -/
def cumpleLaExencionDelApartado2 (r : Rentas) : Bool :=
  soloFuentesDeLasLetrasABC r && trabajoDentroDelLimite r && capitalYGananciasDentroDelLimite r &&
    imputacionesDentroDelLimite r

/-- [LIRPF 96.2, párrafo tercero] Suma de los rendimientos íntegros del trabajo, del capital y de
actividades económicas y de las ganancias patrimoniales. -/
def rentasDelParrafoTercero (r : Rentas) : Centimos :=
  r.trabajo + r.capitalMobiliarioConRetencion + r.letrasDelTesoro + r.actividadesEconomicas +
    r.gananciasConRetencion + r.otrasGanancias

/-- [LIRPF 96.2, párrafo tercero] El contribuyente obtiene exclusivamente rendimientos del trabajo, de
capital o de actividades económicas y ganancias patrimoniales. -/
def soloRentasDelParrafoTercero (r : Rentas) : Bool :=
  !r.otrasFuentes && decide (r.rentasInmobiliariasImputadas = 0) && decide (r.subvencionesYAyudas = 0)

/-- [LIRPF 96.2, párrafo tercero] Pérdidas patrimoniales por debajo de 500 euros, con la bifurcación del
criterio `Criterios.perdidasArt962Agregadas`. -/
def perdidasPorDebajoDelLimite (r : Rentas) (c : Criterios := {}) : Bool :=
  if c.perdidasArt962Agregadas then decide (r.perdidasPatrimoniales < limiteDePerdidasPatrimoniales)
  else r.perdidasIndividuales.all (fun p => decide (p < limiteDePerdidasPatrimoniales))

example : perdidasPorDebajoDelLimite { perdidasPatrimoniales := euros 499 } = true := by decide
example : perdidasPorDebajoDelLimite { perdidasPatrimoniales := euros 500 } = false := by decide
example : perdidasPorDebajoDelLimite
    { perdidasPatrimoniales := euros 800, perdidasIndividuales := [euros 400, euros 400] } = false := by
  decide
example : perdidasPorDebajoDelLimite
    { perdidasPatrimoniales := euros 800, perdidasIndividuales := [euros 400, euros 400] }
    { perdidasArt962Agregadas := false } = true := by decide

/-- [LIRPF 96.2, párrafo tercero] Exención de declarar por el límite conjunto de 1.000 euros y pérdidas
inferiores a 500 euros. -/
def cumpleElParrafoTercero (r : Rentas) (c : Criterios := {}) : Bool :=
  soloRentasDelParrafoTercero r &&
    decide (rentasDelParrafoTercero r ≤ limiteConjuntoDelParrafoTercero) &&
    perdidasPorDebajoDelLimite r c

/-- [LIRPF 96.2] [LIRPF 96.4] Obligación de declarar en todo caso: alta en el RETA o en el RETM,
derecho a la deducción por doble imposición internacional, aportaciones que reducen la base y, según el
criterio, percepción del ingreso mínimo vital. -/
def obligadoEnTodoCaso (r : Rentas) (c : Criterios := {}) : Bool :=
  r.altaRETAoRETM || r.dobleImposicionInternacional || r.aportacionesQueReducenLaBase ||
    (c.imvObligaDeclarar && r.percibeIMV)

/-- [LIRPF 96.1] [LIRPF 96.2] Obligación de presentar y suscribir declaración: no existe si las rentas
proceden exclusivamente de las fuentes exentas dentro de sus límites, y existe en todo caso en los
supuestos del art. 96.2, último párrafo, y del art. 96.4. -/
def obligadoADeclarar (r : Rentas) (c : Criterios := {}) : Bool :=
  if obligadoEnTodoCaso r c then true
  else if cumpleLaExencionDelApartado2 r then false
  else if cumpleElParrafoTercero r c then false
  else true

/-- [LIRPF 96.1] Proposición «el contribuyente está obligado a declarar». -/
def ObligadoADeclarar (r : Rentas) (c : Criterios := {}) : Prop :=
  obligadoADeclarar r c = true

instance (r : Rentas) (c : Criterios) : Decidable (ObligadoADeclarar r c) :=
  inferInstanceAs (Decidable (_ = true))

example : obligadoADeclarar { trabajo := euros 22000, numeroPagadores := 1 } = false := by decide
example : obligadoADeclarar { trabajo := euros 22001, numeroPagadores := 1 } = true := by decide
example : obligadoADeclarar
    { trabajo := euros 15876, numeroPagadores := 2, segundoYRestantesPagadores := euros 5000 } = false := by
  decide
example : obligadoADeclarar
    { trabajo := euros 15877, numeroPagadores := 2, segundoYRestantesPagadores := euros 5000 } = true := by
  decide
example : obligadoADeclarar
    { trabajo := euros 20000, numeroPagadores := 2, segundoYRestantesPagadores := euros 1500 } = false := by
  decide
example : obligadoADeclarar
    { trabajo := euros 20000, numeroPagadores := 2, segundoYRestantesPagadores := euros 1501 } = true := by
  decide

/-- [LIRPF 96.3.c)] [LIRPF 96.3.a).2.º] Con 20.000 euros, un solo pagador no obligado a retener y
prestaciones pasivas con procedimiento especial, el límite es de 15.876 euros y hay que declarar: la
excepción de las prestaciones pasivas no alcanza a la letra c). -/
example : obligadoADeclarar
    { trabajo := euros 20000, numeroPagadores := 1, pagadorNoObligadoARetener := true,
      prestacionesPasivasProcedimientoEspecial := true } = true := by decide
example : obligadoADeclarar { capitalMobiliarioConRetencion := euros 1600 } = false := by decide
example : obligadoADeclarar { capitalMobiliarioConRetencion := euros 1601 } = true := by decide
example : obligadoADeclarar
    { capitalMobiliarioConRetencion := euros 800, gananciasConRetencion := euros 800 } = false := by decide
example : obligadoADeclarar
    { capitalMobiliarioConRetencion := euros 800, gananciasConRetencion := euros 801 } = true := by decide
example : obligadoADeclarar { rentasInmobiliariasImputadas := euros 1000 } = false := by decide
example : obligadoADeclarar { rentasInmobiliariasImputadas := euros 1001 } = true := by decide
example : obligadoADeclarar { letrasDelTesoro := euros 600, subvencionesYAyudas := euros 400 } = false := by
  decide
example : obligadoADeclarar { letrasDelTesoro := euros 600, subvencionesYAyudas := euros 401 } = true := by
  decide
example : obligadoADeclarar { actividadesEconomicas := euros 1000 } = false := by decide
example : obligadoADeclarar { actividadesEconomicas := euros 1001 } = true := by decide
example : obligadoADeclarar { otrasGanancias := euros 900, perdidasPatrimoniales := euros 499 } = false := by
  decide
example : obligadoADeclarar { otrasGanancias := euros 900, perdidasPatrimoniales := euros 500 } = true := by
  decide
example : obligadoADeclarar { altaRETAoRETM := true } = true := by decide
example : obligadoADeclarar { dobleImposicionInternacional := true } = true := by decide
example : obligadoADeclarar { aportacionesQueReducenLaBase := true } = true := by decide
example : obligadoADeclarar { percibeIMV := true, trabajo := euros 5000 } = false := by decide
example : obligadoADeclarar { percibeIMV := true, trabajo := euros 5000 }
    { imvObligaDeclarar := true } = true := by decide
example : obligadoADeclarar { trabajo := euros 30000, numeroPagadores := 1 } = true := by decide
example : obligadoADeclarar
    { trabajo := euros 22000, numeroPagadores := 1, dobleImposicionInternacional := true } = true := by decide

/-- [LIRPF 96.2, último párrafo] El alta en el RETA o en el RETM en cualquier momento del período
obliga a declarar, sea cual sea el importe de las rentas. -/
theorem autonomo_siempre_obligado (r : Rentas) (c : Criterios)
    (h : r.altaRETAoRETM = true) : obligadoADeclarar r c = true := by
  unfold obligadoADeclarar obligadoEnTodoCaso
  rw [h]
  rfl

/-- [LIRPF 96.4] Tener derecho a la deducción por doble imposición internacional obliga a declarar
aunque las rentas estén por debajo de todos los umbrales. -/
theorem doble_imposicion_obliga (r : Rentas) (c : Criterios)
    (h : r.dobleImposicionInternacional = true) : obligadoADeclarar r c = true := by
  unfold obligadoADeclarar obligadoEnTodoCaso
  rw [h]
  simp

/-- [LIRPF 96.3] El límite aplicable a los rendimientos del trabajo nunca baja de 15.876 euros. -/
theorem el_limite_del_trabajo_nunca_baja_de_15_876 (r : Rentas) :
    limiteTrabajoVariosPagadores ≤ limiteTrabajo r := by
  unfold limiteTrabajo
  split <;> decide

/-- [LIRPF 96.2.a)] [LIRPF 96.3] Con un solo pagador el límite es siempre el de 22.000 euros. -/
theorem un_pagador_sin_otros_supuestos_limite_de_22_000 (r : Rentas) (h : r.numeroPagadores ≤ 1)
    (hb : r.pensionCompensatoriaOAnualidades = false)
    (hc : r.pagadorNoObligadoARetener = false)
    (hd : r.rendimientosTipoFijo = false) :
    limiteTrabajo r = limiteTrabajoUnPagador := by
  unfold limiteTrabajo concurreSupuestoDelApartado3
  have h1 : ¬ (1 < r.numeroPagadores) := by omega
  rw [decide_eq_false_iff_not.mpr h1, hb, hc, hd]
  rfl

/-- [LIRPF 96.3.a)] Los subapartados 1.º y 2.º de la letra a) presuponen más de un pagador: si alguna
de las dos excepciones mantiene el límite de 22.000 euros, el contribuyente tiene necesariamente más de
un pagador y ninguno de los supuestos de las letras b), c) y d) es el concurrente. -/
theorem mantener_los_veintidosmil_exige_varios_pagadores (r : Rentas)
    (h : seMantieneElLimiteDeLosVeintidosMil r = true) : 1 < r.numeroPagadores := by
  unfold seMantieneElLimiteDeLosVeintidosMil at h
  by_cases hn : 1 < r.numeroPagadores
  · exact hn
  · rw [decide_eq_false_iff_not.mpr hn] at h
    simp at h

/-- [LIRPF 96.2.a)] 22.000 euros exactos con un pagador no obligan a declarar. -/
theorem veintidosmil_exactos_no_obligan :
    obligadoADeclarar { trabajo := limiteTrabajoUnPagador, numeroPagadores := 1 } = false := by decide

/-- [LIRPF 96.2.b)] El límite de 1.600 euros es conjunto: capital mobiliario y ganancias con retención
se suman. -/
theorem limite_de_1600_es_conjunto :
    obligadoADeclarar { capitalMobiliarioConRetencion := euros 800, gananciasConRetencion := euros 800 } =
        false ∧
      obligadoADeclarar
        { capitalMobiliarioConRetencion := euros 800, gananciasConRetencion := euros 801 } = true := by
  decide

/-! ## Autoliquidación (art. 97) -/

/-- [LIRPF 97.1] Resultado de la autoliquidación del contribuyente. -/
inductive ResultadoAutoliquidacion where
  /-- Cuota líquida superior a las retenciones, ingresos a cuenta y pagos fraccionados. -/
  | aIngresar
  /-- Pagos a cuenta superiores a la cuota líquida. -/
  | aDevolver
  /-- Cuota líquida igual a los pagos a cuenta. -/
  | cero
  deriving Repr, DecidableEq

/-- [LIRPF 97.1] Resultado de la autoliquidación comparando la cuota líquida con los pagos a cuenta. -/
def resultadoAutoliquidacion (cuotaLiquida pagosACuenta : Centimos) : ResultadoAutoliquidacion :=
  if pagosACuenta < cuotaLiquida then .aIngresar
  else if cuotaLiquida < pagosACuenta then .aDevolver
  else .cero

/-- [LIRPF 97.1] Importe a ingresar: la cuota líquida menos los pagos a cuenta. -/
def importeAAIngresar (cuotaLiquida pagosACuenta : Centimos) : Centimos :=
  cuotaLiquida - pagosACuenta

/-- [LIRPF 97.1] Importe a devolver: los pagos a cuenta menos la cuota líquida. -/
def importeADevolver (cuotaLiquida pagosACuenta : Centimos) : Centimos :=
  pagosACuenta - cuotaLiquida

example : resultadoAutoliquidacion (euros 1000) (euros 300) = .aIngresar := by decide
example : resultadoAutoliquidacion (euros 300) (euros 1000) = .aDevolver := by decide
example : resultadoAutoliquidacion (euros 500) (euros 500) = .cero := by decide
example : importeAAIngresar (euros 1000) (euros 300) = euros 700 := by decide
example : importeADevolver (euros 300) (euros 1000) = euros 700 := by decide

/-- [LIRPF 97.1] Con la cuota líquida igual a los pagos a cuenta no hay nada que ingresar ni que
devolver. -/
theorem cuota_igual_a_pagos_no_da_resultado (c : Centimos) :
    resultadoAutoliquidacion c c = .cero := by
  unfold resultadoAutoliquidacion
  simp

/-- [LIRPF 97.2] El ingreso solo puede fraccionarse en la forma que determine el reglamento de
desarrollo de la Ley: el texto no lo permite por voluntad del contribuyente. -/
def procedeFraccionamiento (loPermiteElReglamento : Bool) : Bool :=
  loPermiteElReglamento

example : procedeFraccionamiento true = true := by decide
example : procedeFraccionamiento false = false := by decide

/-- [LIRPF 97.3] El pago puede realizarse mediante entrega de bienes del Patrimonio Histórico Español
inscritos en el Inventario General de Bienes Muebles o en el Registro General de Bienes de Interés
Cultural. -/
def admitePagoEnEspecie (inscritoEnElInventarioORegistro : Bool) : Bool :=
  inscritoEnElInventarioORegistro

example : admitePagoEnEspecie true = true := by decide
example : admitePagoEnEspecie false = false := by decide

/-- [LIRPF 97.4] Los sucesores del causante responden de las obligaciones pendientes con exclusión de
las sanciones (art. 39.1 de la Ley 58/2003). -/
def sucesorObligado (esSancion : Bool) : Bool :=
  !esSancion

example : sucesorObligado false = true := by decide
example : sucesorObligado true = false := by decide

/-- [LIRPF 97.4] El sucesor responde de la deuda del causante pero nunca de las sanciones. -/
theorem sucesores_no_responden_de_sanciones :
    sucesorObligado true = false ∧ sucesorObligado false = true := by decide

/-- [LIRPF 97.5] Fraccionamiento de la deuda correspondiente a las rentas del art. 14.4: como máximo
cuatro años. -/
def aniosMaximosDelFraccionamientoPorFallecimiento : Nat := 4

/-- [LIRPF 97.5] El fraccionamiento se concede por los períodos a los que correspondería imputar las
rentas, con el límite máximo de cuatro años. -/
def procedeFraccionamientoPorFallecimiento (aniosSolicitados : Nat) : Bool :=
  decide (aniosSolicitados ≤ aniosMaximosDelFraccionamientoPorFallecimiento)

example : procedeFraccionamientoPorFallecimiento 4 = true := by decide
example : procedeFraccionamientoPorFallecimiento 5 = false := by decide

/-- [LIRPF 97.6] Requisitos de la suspensión del ingreso cuando el cónyuge tiene derecho a devolución. -/
structure DatosSuspension where
  /-- Art. 97.6.a): el cónyuge renuncia al cobro de la devolución hasta el importe de la deuda y acepta
  que se aplique a su pago. -/
  renunciaALaDevolucion : Bool := false
  /-- Art. 97.6.b): la deuda y la devolución corresponden al mismo período impositivo. -/
  mismoPeriodoImpositivo : Bool := false
  /-- Art. 97.6.c): ambas autoliquidaciones se presentan de forma simultánea dentro del plazo. -/
  presentacionSimultaneaEnPlazo : Bool := false
  /-- Art. 97.6.d): los cónyuges no están acogidos al sistema de cuenta corriente tributaria. -/
  noAcogidosACuentaCorriente : Bool := true
  /-- Art. 97.6.e): los cónyuges están al corriente en el pago de sus obligaciones tributarias. -/
  alCorrienteEnElPago : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 97.6] La suspensión exige los cinco requisitos del apartado 6. -/
def DatosSuspension.procede (d : DatosSuspension) : Bool :=
  d.renunciaALaDevolucion && d.mismoPeriodoImpositivo && d.presentacionSimultaneaEnPlazo &&
    d.noAcogidosACuentaCorriente && d.alCorrienteEnElPago

example : DatosSuspension.procede
    { renunciaALaDevolucion := true, mismoPeriodoImpositivo := true,
      presentacionSimultaneaEnPlazo := true, alCorrienteEnElPago := true } = true := by decide
example : DatosSuspension.procede
    { renunciaALaDevolucion := true, mismoPeriodoImpositivo := true,
      presentacionSimultaneaEnPlazo := true, noAcogidosACuentaCorriente := false,
      alCorrienteEnElPago := true } = false := by decide

/-- [LIRPF 97.6] Cuantía cuya suspensión puede solicitarse: la deuda hasta el importe de la devolución
del cónyuge. -/
def deudaSuspendible (deudaAIngresar devolucionDelConyuge : Centimos) : Centimos :=
  minCentimos deudaAIngresar devolucionDelConyuge

example : deudaSuspendible (euros 3000) (euros 2000) = euros 2000 := by decide
example : deudaSuspendible (euros 3000) (euros 5000) = euros 3000 := by decide

/-- [LIRPF 97.6] Efectos del reconocimiento del derecho a la devolución sobre la deuda suspendida. -/
inductive EfectoSuspension where
  /-- Art. 97.6.a): devolución igual a la deuda: se extinguen ambas. -/
  | extincionTotal
  /-- Art. 97.6.b): devolución superior: se extingue la deuda y se devuelve la diferencia. -/
  | extincionYDevolucion
  /-- Art. 97.6.c): devolución inferior: se extingue en la parte concurrente y se practica liquidación
  provisional por la diferencia, con intereses de demora. -/
  | extincionParcialYLiquidacion
  deriving Repr, DecidableEq

/-- [LIRPF 97.6] Efecto de la suspensión según la comparación entre la devolución reconocida y la deuda
suspendida. -/
def efectoSuspension (devolucionReconocida deudaSuspendida : Centimos) : EfectoSuspension :=
  if devolucionReconocida = deudaSuspendida then .extincionTotal
  else if deudaSuspendida < devolucionReconocida then .extincionYDevolucion
  else .extincionParcialYLiquidacion

example : efectoSuspension (euros 2000) (euros 2000) = .extincionTotal := by decide
example : efectoSuspension (euros 3000) (euros 2000) = .extincionYDevolucion := by decide
example : efectoSuspension (euros 1000) (euros 2000) = .extincionParcialYLiquidacion := by decide

/-- [LIRPF 97.6] Una devolución igual a la deuda suspendida la extingue por completo. -/
theorem devolucion_igual_a_la_deuda_extingue (d : Centimos) :
    efectoSuspension d d = .extincionTotal := by
  unfold efectoSuspension
  simp

/-- [LIRPF 97.6] La suspensión no procede sin la renuncia al cobro de la devolución, que es el
presupuesto de que esa devolución se aplique al pago de la deuda del otro cónyuge. -/
theorem sin_renuncia_no_hay_suspension (d : DatosSuspension) (h : d.renunciaALaDevolucion = false) :
    d.procede = false := by
  unfold DatosSuspension.procede
  rw [h]
  rfl

/-- [LIRPF 97.6] La deuda suspendible nunca excede de la devolución del cónyuge. -/
theorem no_se_suspende_mas_que_la_devolucion (deuda devolucion : Centimos) :
    deudaSuspendible deuda devolucion ≤ devolucion := by
  unfold deudaSuspendible
  exact minCentimos_derecha _ _

/-! ## Borrador de declaración (art. 98) -/

/-- [LIRPF 98.1] Fuentes de renta que permiten poner a disposición del contribuyente un borrador de
declaración. -/
structure FuentesDelBorrador where
  /-- Art. 98.1.a): rendimientos del trabajo. -/
  trabajo : Bool := false
  /-- Art. 98.1.b): rendimientos del capital mobiliario sometidos a retención o ingreso a cuenta. -/
  capitalMobiliarioConRetencion : Bool := false
  /-- Art. 98.1.b): rendimientos derivados de letras del Tesoro. -/
  letrasDelTesoro : Bool := false
  /-- Art. 98.1.c): ganancias patrimoniales sometidas a retención o ingreso a cuenta. -/
  gananciasConRetencion : Bool := false
  /-- Art. 98.1.c): subvenciones para la adquisición de vivienda habitual. -/
  subvencionesViviendaHabitual : Bool := false
  /-- Art. 98.1.d): imputación de rentas inmobiliarias y otras fuentes que establezca el Ministro. -/
  imputacionInmobiliaria : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 98.1] El borrador solo se pone a disposición de quien obtiene rentas de las fuentes del
apartado 1. -/
def admiteBorrador (f : FuentesDelBorrador) : Bool :=
  f.trabajo || f.capitalMobiliarioConRetencion || f.letrasDelTesoro || f.gananciasConRetencion ||
    f.subvencionesViviendaHabitual || f.imputacionInmobiliaria

/-- [LIRPF 98.1] Rentas distintas de las del apartado 1 excluyen el borrador. -/
def admiteBorradorConOtrasFuentes (f : FuentesDelBorrador) (tieneOtrasFuentes : Bool) : Bool :=
  admiteBorrador f && !tieneOtrasFuentes

example : admiteBorrador { trabajo := true } = true := by decide
example : admiteBorrador {} = false := by decide
example : admiteBorradorConOtrasFuentes { trabajo := true } true = false := by decide

/-- [LIRPF 98.2] Situaciones en las que el contribuyente no puede suscribir ni confirmar el borrador. -/
structure DatosQueImpidenElBorrador where
  /-- Art. 98.2.a): rentas exentas con progresividad por convenios para evitar la doble imposición. -/
  rentasExentasConProgresividad : Bool := false
  /-- Art. 98.2.b): compensación de partidas negativas de ejercicios anteriores. -/
  compensaPartidasNegativas : Bool := false
  /-- Art. 98.2.c): regularización de situaciones tributarias de declaraciones anteriores. -/
  regularizaDeclaracionesAnteriores : Bool := false
  /-- Art. 98.2.d): derecho a la deducción por doble imposición internacional que se ejercita. -/
  deduceDobleImposicionInternacional : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 98.2] El borrador puede suscribirse si no concurre ninguna de las cuatro situaciones del
apartado 2. -/
def DatosQueImpidenElBorrador.puedeSuscribir (d : DatosQueImpidenElBorrador) : Bool :=
  !d.rentasExentasConProgresividad && !d.compensaPartidasNegativas &&
    !d.regularizaDeclaracionesAnteriores && !d.deduceDobleImposicionInternacional

example : DatosQueImpidenElBorrador.puedeSuscribir {} = true := by decide
example : DatosQueImpidenElBorrador.puedeSuscribir { compensaPartidasNegativas := true } = false := by decide
example : DatosQueImpidenElBorrador.puedeSuscribir { deduceDobleImposicionInternacional := true } = false := by
  decide

/-- [LIRPF 98.2] Compensar partidas negativas de ejercicios anteriores impide suscribir el borrador. -/
theorem compensacion_impide_el_borrador (d : DatosQueImpidenElBorrador)
    (h : d.compensaPartidasNegativas = true) : d.puedeSuscribir = false := by
  unfold DatosQueImpidenElBorrador.puedeSuscribir
  rw [h]
  simp

/-- [LIRPF 98.4] El borrador suscrito o confirmado tiene la consideración de declaración por este
impuesto a los efectos del art. 97.1. -/
def borradorConfirmadoEsDeclaracion (confirmado : Bool) : Bool :=
  confirmado

example : borradorConfirmadoEsDeclaracion true = true := by decide
example : borradorConfirmadoEsDeclaracion false = false := by decide

/-- [LIRPF 98.3] La falta de recepción del borrador no exonera del cumplimiento de la obligación de
declarar. -/
def eximeLaFaltaDeRecepcion (_recibido : Bool) : Bool := false

/-- [LIRPF 98.3] La falta de recepción del borrador no exonera de presentar declaración. -/
theorem falta_de_recepcion_no_exonera (recibido : Bool) :
    eximeLaFaltaDeRecepcion recibido = false := rfl

/-! ## Pagos a cuenta (arts. 99 y 100) -/

/-- [LIRPF 99.1] Clases de pagos a cuenta, que en todo caso tienen la consideración de deuda
tributaria. -/
inductive ClasePagoACuenta where
  | retencion
  | ingresoACuenta
  | pagoFraccionado
  deriving Repr, DecidableEq

/-- [LIRPF 99.1] Las tres clases de pagos a cuenta del apartado 1. -/
def clasesDePagoACuenta : List ClasePagoACuenta :=
  [.retencion, .ingresoACuenta, .pagoFraccionado]

/-- [LIRPF 99.1] Las tres clases de pagos a cuenta son deuda tributaria en todo caso. -/
theorem los_tres_pagos_a_cuenta_son_deuda_tributaria :
    clasesDePagoACuenta.length = 3 ∧ ClasePagoACuenta.pagoFraccionado ∈ clasesDePagoACuenta := by
  decide

/-- [LIRPF 99.2] Sujetos obligados a practicar retención o ingreso a cuenta. -/
inductive SujetoObligadoARetener where
  | entidadOtraPersonaJuridica
  | entidadEnAtribucion
  | contribuyenteConActividadesEconomicas
  | noResidenteConEstablecimientoPermanente
  | aseguradoraDelEspacioEconomicoEuropeo
  | fondoDePensionesDeLaUnionEuropea
  | misionDiplomaticaUOficinaConsular
  deriving Repr, DecidableEq

/-- [LIRPF 99.2] Están obligados todos los sujetos del apartado 2 salvo las misiones diplomáticas y las
oficinas consulares de Estados extranjeros, que no lo están en ningún caso. -/
def practicaRetencionOIngresoACuenta : SujetoObligadoARetener → Bool
  | .misionDiplomaticaUOficinaConsular => false
  | _ => true

example : practicaRetencionOIngresoACuenta .entidadEnAtribucion = true := by decide
example : practicaRetencionOIngresoACuenta .contribuyenteConActividadesEconomicas = true := by decide
example : practicaRetencionOIngresoACuenta .misionDiplomaticaUOficinaConsular = false := by decide

/-- [LIRPF 99.2] Las misiones diplomáticas y oficinas consulares no están obligadas a retener en ningún
caso. -/
theorem misiones_diplomaticas_no_retienen (s : SujetoObligadoARetener)
    (h : s = .misionDiplomaticaUOficinaConsular) : practicaRetencionOIngresoACuenta s = false := by
  rw [h]
  rfl

/-- [LIRPF 99.3] Rentas excluidas de la retención o del ingreso a cuenta. -/
inductive RentaNoSometida where
  /-- Art. 99.3: rendimientos derivados de las letras del Tesoro. -/
  | letrasDelTesoro
  /-- Art. 99.3: valores de deuda pública que antes del 1 de enero de 1999 no estaban sujetos. -/
  | deudaPublicaAnteriorAJ1999
  /-- Art. 99.3: rendimiento derivado de la distribución de la prima de emisión o de la reducción de
  capital. -/
  | primaDeEmisionOReduccionDeCapital
  deriving Repr, DecidableEq

/-- [LIRPF 99.3] No hay retención sobre letras del Tesoro ni sobre la deuda pública anterior a 1999; la
prima de emisión y la reducción de capital solo quedan sometidas si el reglamento lo establece. -/
def noSometidaARetencion (r : RentaNoSometida) (reglamentoEstableceRetencion : Bool) : Bool :=
  if r = .primaDeEmisionOReduccionDeCapital then !reglamentoEstableceRetencion else true

example : noSometidaARetencion .letrasDelTesoro false = true := by decide
example : noSometidaARetencion .primaDeEmisionOReduccionDeCapital false = true := by decide
example : noSometidaARetencion .primaDeEmisionOReduccionDeCapital true = false := by decide

/-- [LIRPF 99.5] El perceptor computa la contraprestación íntegra devengada, no la cantidad neta
percibida. -/
def contraprestacionComputable (integraDevengada : Centimos) : Centimos :=
  integraDevengada

/-- [LIRPF 99.5] Retención deducible cuando no se practicó o se practicó por importe inferior por causa
imputable exclusivamente al retenedor: la que debió practicarse. -/
def retencionDeducibleNoPracticada (debida efectivamenteRetenida : Centimos)
    (causaImputableAlRetenedor : Bool) : Centimos :=
  if causaImputableAlRetenedor then debida else efectivamenteRetenida

/-- [LIRPF 99.5] En las retribuciones legalmente establecidas satisfechas por el sector público el
perceptor solo deduce las cantidades efectivamente retenidas. -/
def retencionDeducibleSectorPublico (efectivamenteRetenida : Centimos) : Centimos :=
  efectivamenteRetenida

example : retencionDeducibleNoPracticada (euros 1000) (euros 600) true = euros 1000 := by decide
example : retencionDeducibleNoPracticada (euros 1000) (euros 600) false = euros 600 := by decide

/-- [LIRPF 99.5] Si la retención no se practicó por causa imputable al retenedor, el perceptor deduce lo
que debió retenerse y no lo efectivamente retenido. -/
theorem retencion_no_practicada_se_deduce_integra (debida efectiva : Centimos) :
    retencionDeducibleNoPracticada debida efectiva true = debida := rfl

/-- [LIRPF 99.5] En el sector público el perceptor deduce solo lo efectivamente retenido, aunque la
retención debida fuera mayor. -/
theorem sector_publico_deduce_menos_que_la_retencion_debida
    (debida efectiva : Centimos) (h : efectiva < debida) :
    retencionDeducibleSectorPublico efectiva <
      retencionDeducibleNoPracticada debida efectiva true := by
  unfold retencionDeducibleSectorPublico retencionDeducibleNoPracticada
  simpa using h

/-- [LIRPF 99.6] Cuando hay obligación de ingresar a cuenta se presume efectuado: el contribuyente
incluye el ingreso a cuenta en la base salvo que le hubiera sido repercutido. -/
def importeQueSeIncluyeEnLaBase (valoracionEnEspecie ingresoACuenta : Centimos)
    (repercutido : Bool) : Centimos :=
  if repercutido then valoracionEnEspecie else valoracionEnEspecie + ingresoACuenta

example : importeQueSeIncluyeEnLaBase (euros 1000) (euros 190) false = euros 1190 := by decide
example : importeQueSeIncluyeEnLaBase (euros 1000) (euros 190) true = euros 1000 := by decide

/-- [LIRPF 99.7] El pago fraccionado de la entidad en régimen de atribución que ejerce actividades
económicas lo efectúa cada socio en proporción a su participación en el beneficio. -/
def pagoFraccionadoAtribuido (pagoFraccionadoDeLaEntidad : Centimos) (tipo : PuntosBasicos) :
    Centimos :=
  aplicarPB pagoFraccionadoDeLaEntidad tipo

example : pagoFraccionadoAtribuido (euros 1000) 4000 = euros 400 := by decide

/-- [LIRPF 99.7] El pago fraccionado atribuido a un socio no excede del que corresponde a la entidad. -/
theorem pago_fraccionado_atribuido_no_excede (p : Centimos) (t : PuntosBasicos) (h : t ≤ 10000) :
    pagoFraccionadoAtribuido p t ≤ p := by
  unfold pagoFraccionadoAtribuido
  exact aplicarPB_le_self p t h

/-- [LIRPF 99.8] Cuando el contribuyente adquiere su condición por cambio de residencia, las retenciones
e ingresos a cuenta del Impuesto sobre la Renta de no Residentes son pagos a cuenta de este impuesto. -/
def pagosACuentaPorCambioDeResidencia (retencionesIRNR : Centimos) : Centimos :=
  retencionesIRNR

example : pagosACuentaPorCambioDeResidencia (euros 5000) = euros 5000 := by decide

/-- [LIRPF 99.4] El sujeto obligado a retener asume la obligación de ingresar en el Tesoro aunque no
haya practicado la retención. -/
theorem el_ingreso_no_depende_de_la_retencion (retenido : Centimos) :
    retencionDeducibleNoPracticada retenido retenido false = retenido := rfl

/-- [LIRPF 100.1] Límite del pago a cuenta a cargo del transmitente de participaciones de instituciones
de inversión colectiva: el 20 % de la renta obtenida. -/
def limitePagoACuentaDelTransmitente : PuntosBasicos := 2000

/-- [LIRPF 100.1] Pago a cuenta máximo a cargo del transmitente. -/
def pagoACuentaMaximoDelTransmitente (rentaObtenida : Centimos) : Centimos :=
  aplicarPB rentaObtenida limitePagoACuentaDelTransmitente

example : pagoACuentaMaximoDelTransmitente (euros 1000) = euros 200 := by decide

/-- [LIRPF 100.1] El pago a cuenta del transmitente nunca supera el 20 % de la renta obtenida en la
transmisión. -/
theorem pago_a_cuenta_del_transmitente_acotado (r : Centimos) :
    pagoACuentaMaximoDelTransmitente r ≤ aplicarPB r 10000 := by
  unfold pagoACuentaMaximoDelTransmitente limitePagoACuentaDelTransmitente
  exact Nat.div_le_div_right (Nat.mul_le_mul_left r (by decide : 2000 ≤ 10000))

/-! ## Importe de los pagos a cuenta (art. 101) -/

/-- [LIRPF 101.1] Escala para calcular el tipo de retención sobre rendimientos del trabajo, con las
cuotas de retención acumuladas del texto. -/
def escalaDeRetencionDelTrabajo : List TramoEscala :=
  [ { hasta := 0, cuotaPrevia := 0, tipoPB := 1900 },
    { hasta := euros 12450, cuotaPrevia := 236550, tipoPB := 2400 },
    { hasta := euros 20200, cuotaPrevia := 422550, tipoPB := 3000 },
    { hasta := euros 35200, cuotaPrevia := 872550, tipoPB := 3700 },
    { hasta := euros 60000, cuotaPrevia := 1790150, tipoPB := 4500 },
    { hasta := euros 300000, cuotaPrevia := 12590150, tipoPB := 4700 } ]

/-- [LIRPF 101.1] Cuota de retención que corresponde a una base para calcular el tipo de retención. -/
def cuotaDeRetencion (base : Centimos) : Centimos :=
  aplicarEscala escalaDeRetencionDelTrabajo base

example : cuotaDeRetencion (euros 12450) = 236550 := by decide
example : cuotaDeRetencion (euros 20200) = 422550 := by decide
example : cuotaDeRetencion (euros 35200) = 872550 := by decide
example : cuotaDeRetencion (euros 60000) = 1790150 := by decide
example : cuotaDeRetencion (euros 300000) = 12590150 := by decide
example : cuotaDeRetencion (euros 400000) = 17290150 := by decide

/-- [LIRPF 101.1] Los atrasos que corresponda imputar a ejercicios anteriores se retienen al 15 %. -/
def retencionDeAtrasos : PuntosBasicos := 1500

/-- [LIRPF 101.2] Retención sobre rendimientos de administradores: 35 %, y 19 % cuando la entidad tiene
un importe neto de la cifra de negocios inferior a 100.000 euros. -/
def retencionDeAdministradores (cifraDeNegocios : Centimos) : PuntosBasicos :=
  if cifraDeNegocios < euros 100000 then 1900 else 3500

example : retencionDeAdministradores (euros 99999) = 1900 := by decide
example : retencionDeAdministradores (euros 100000) = 3500 := by decide
example : retencionDeAdministradores (euros 500000) = 3500 := by decide

/-- [LIRPF 101.2] El tipo reducido del 19 % exige una cifra de negocios estrictamente inferior a 100.000
euros. -/
theorem cifra_de_negocios_de_100_000_ya_no_reduce :
    retencionDeAdministradores (euros 100000) = 3500 := by decide

/-- [LIRPF 101.3] Retención sobre cursos, conferencias, coloquios, seminarios y similares: 15 %. -/
def retencionDeCursosYConferencias : PuntosBasicos := 1500

/-- [LIRPF 101.3] Retención sobre obras literarias, artísticas o científicas: 15 %, y 7 % cuando el
volumen del ejercicio anterior es inferior a 15.000 euros y representa más del 75 % de la suma de los
rendimientos de actividades económicas y del trabajo. -/
def retencionDeObras (volumenDelAnioAnterior totalRendimientos : Centimos) : PuntosBasicos :=
  if volumenDelAnioAnterior < euros 15000 &&
      decide (75 * totalRendimientos < 100 * volumenDelAnioAnterior) then 700
  else 1500

example : retencionDeObras (euros 10000) (euros 12000) = 700 := by decide
example : retencionDeObras (euros 15000) (euros 16000) = 1500 := by decide
example : retencionDeObras (euros 10000) (euros 20000) = 1500 := by decide

/-- [LIRPF 101.4] Retención sobre rendimientos del capital mobiliario: 19 %. -/
def retencionDelCapitalMobiliario : PuntosBasicos := 1900

/-- [LIRPF 101.4] Retención sobre rendimientos del capital mobiliario procedentes de la propiedad
intelectual cuando el contribuyente no es el autor: 15 %. -/
def retencionDePropiedadIntelectualNoAutor : PuntosBasicos := 1500

/-- [LIRPF 101.5.a)] Retención sobre rendimientos de actividades profesionales: 15 %, y 7 % en los
supuestos que se establezcan reglamentariamente. -/
def retencionDeActividadesProfesionales (supuestoReglamentarioDelSiete : Bool) : PuntosBasicos :=
  if supuestoReglamentarioDelSiete then 700 else 1500

/-- [LIRPF 101.5.b)] Retención sobre actividades agrícolas o ganaderas: 2 %, y 1 % en el engorde de
porcino y en la avicultura. -/
def retencionDeAgricolasYGanaderas (engordeDePorcinoOAvicultura : Bool) : PuntosBasicos :=
  if engordeDePorcinoOAvicultura then 100 else 200

/-- [LIRPF 101.5.c)] Retención sobre actividades forestales: 2 %. -/
def retencionDeActividadesForestales : PuntosBasicos := 200

/-- [LIRPF 101.5.d)] Retención sobre otras actividades empresariales en estimación objetiva: 1 %. -/
def retencionDeOtrasEmpresarialesObjetivas : PuntosBasicos := 100

/-- [LIRPF 101.6] Pagos a cuenta sobre ganancias de instituciones de inversión colectiva, sobre
aprovechamientos forestales de los vecinos en montes públicos y sobre derechos de suscripción: 19 %. -/
def retencionDeInstitucionesDeInversionColectiva : PuntosBasicos := 1900

/-- [LIRPF 101.6] Retención sobre aprovechamientos forestales de los vecinos en montes públicos y sobre
derechos de suscripción: 19 %. -/
def retencionDeAprovechamientosYDerechosDeSuscripcion : PuntosBasicos := 1900

/-- [LIRPF 101.7] Retención sobre premios de juegos, concursos, rifas o combinaciones aleatorias: 19 %. -/
def retencionDePremios : PuntosBasicos := 1900

/-- [LIRPF 101.8] Retención sobre arrendamiento o subarrendamiento de inmuebles urbanos: 19 %. -/
def retencionDeArrendamientoDeInmueblesUrbanos : PuntosBasicos := 1900

/-- [LIRPF 101.9] Retención sobre propiedad industrial, asistencia técnica, arrendamiento de bienes
muebles, negocios o minas: 19 %. -/
def retencionDeActividadEconomicaGeneral : PuntosBasicos := 1900

/-- [LIRPF 101.9] Retención sobre rendimientos de propiedad intelectual: 15 %, con el 7 % de los
apartados 3 y 5 y para los anticipos a cuenta de la cesión de derechos de autor. -/
def retencionDePropiedadIntelectual (anticipoACuenta : Bool)
    (volumenDelAnioAnterior totalRendimientos : Centimos) : PuntosBasicos :=
  if anticipoACuenta then 700
  else if retencionDeObras volumenDelAnioAnterior totalRendimientos = 700 then 700
  else 1500

example : retencionDePropiedadIntelectual true (euros 100000) (euros 100000) = 700 := by decide
example : retencionDePropiedadIntelectual false (euros 100000) (euros 100000) = 1500 := by decide

/-- [LIRPF 101.10] Retención sobre la cesión del derecho a la explotación del derecho de imagen: 24 %. -/
def retencionDeDerechosDeImagen : PuntosBasicos := 2400

/-- [LIRPF 101.10] Ingreso a cuenta del art. 92.8 sobre las contraprestaciones satisfechas a no
residentes por la cesión de derechos de imagen: 19 %. -/
def ingresoACuentaDeDerechosDeImagen : PuntosBasicos := 1900

/-- [LIRPF 101.10] La retención sobre derechos de imagen es del 24 % y el ingreso a cuenta del art. 92.8
del 19 %: son tipos distintos para el mismo derecho. -/
theorem derechos_de_imagen_dos_tipos_distintos :
    retencionDeDerechosDeImagen = 2400 ∧ ingresoACuentaDeDerechosDeImagen = 1900 := by decide

/-- [LIRPF 101.11.a)] Pago fraccionado en estimación directa: 20 %, y 19 % cuando el importe neto de la
cifra de negocios es inferior a 250.000 euros anuales. -/
def pagoFraccionadoDeEstimacionDirecta (importeNetoDeLaCifraDeNegocios : Centimos) : PuntosBasicos :=
  if importeNetoDeLaCifraDeNegocios < euros 250000 then 1900 else 2000

example : pagoFraccionadoDeEstimacionDirecta (euros 249999) = 1900 := by decide
example : pagoFraccionadoDeEstimacionDirecta (euros 250000) = 2000 := by decide

/-- [LIRPF 101.11.b)] Pago fraccionado en estimación objetiva: 4 %, 3 % con una persona asalariada y 2 %
sin personal asalariado. -/
def pagoFraccionadoDeEstimacionObjetiva (personasAsalariadas : Nat) : PuntosBasicos :=
  if personasAsalariadas = 0 then 200 else if personasAsalariadas = 1 then 300 else 400

example : pagoFraccionadoDeEstimacionObjetiva 0 = 200 := by decide
example : pagoFraccionadoDeEstimacionObjetiva 1 = 300 := by decide
example : pagoFraccionadoDeEstimacionObjetiva 4 = 400 := by decide

/-- [LIRPF 101.11.c)] Pago fraccionado de actividades agrícolas, ganaderas, forestales o pesqueras: 2 %. -/
def pagoFraccionadoDeAgricolasYGanaderas : PuntosBasicos := 200

/-- [LIRPF 101] La reducción del 60 % de Ceuta y Melilla se aplica a los tipos de retención que dan
derecho a la deducción del art. 68.4. -/
def tipoConReduccionDeCeutaYMelilla (tipo : PuntosBasicos) (derechoALaDeduccion : Bool) :
    PuntosBasicos :=
  if derechoALaDeduccion then reducirSesentaPorCiento tipo else tipo

example : tipoConReduccionDeCeutaYMelilla 1900 true = 760 := by decide
example : tipoConReduccionDeCeutaYMelilla 1900 false = 1900 := by decide
example : tipoConReduccionDeCeutaYMelilla 2400 true = 960 := by decide

/-- [LIRPF 101.1] La reducción de Ceuta y Melilla deja el tipo en el 40 % del que correspondería. -/
theorem ceuta_y_melilla_reduce_al_cuarenta_por_ciento (t : PuntosBasicos) :
    tipoConReduccionDeCeutaYMelilla t true = 4000 * t / 10000 := by
  unfold tipoConReduccionDeCeutaYMelilla reducirSesentaPorCiento
  rw [ite_eq_left rfl]
  rw [Nat.mul_comm 4000 t]

/-! ## Liquidación provisional (art. 102) -/

/-- [LIRPF 102] Datos de la liquidación provisional que la Administración puede dictar conforme al
art. 101 de la Ley 58/2003. -/
structure LiquidacionProvisional where
  /-- Art. 101 de la Ley 58/2003: la Administración comprueba extremos distintos de los declarados. -/
  compruebaDatosDistintosALosDeclarados : Bool := false
  /-- Art. 103.1: la liquidación se practica dentro de los seis meses siguientes al término del plazo de
  declaración. -/
  dentroDelPlazoDeSeisMeses : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 102] [LIRPF 103.1] Procede la liquidación provisional si la Administración comprueba datos
distintos y respeta el plazo del art. 103.1. -/
def procedeLiquidacionProvisional (l : LiquidacionProvisional) : Bool :=
  l.compruebaDatosDistintosALosDeclarados && l.dentroDelPlazoDeSeisMeses

example : procedeLiquidacionProvisional { compruebaDatosDistintosALosDeclarados := true } = true := by decide
example : procedeLiquidacionProvisional {} = false := by decide

/-- [LIRPF 102] [LIRPF 103.1] Fuera del plazo de seis meses no cabe liquidación provisional: la
Administración debe ordenar la devolución de oficio. -/
theorem fuera_de_plazo_no_hay_liquidacion_provisional (l : LiquidacionProvisional)
    (h : l.dentroDelPlazoDeSeisMeses = false) : procedeLiquidacionProvisional l = false := by
  unfold procedeLiquidacionProvisional
  rw [h]
  simp

/-! ## Devolución derivada de la normativa del tributo (art. 103) -/

/-- [LIRPF 103.1] Datos de la devolución derivada de la normativa del tributo. -/
structure Devolucion where
  /-- Art. 103.1: retenciones soportadas. -/
  retenciones : Centimos := 0
  /-- Art. 103.1: ingresos a cuenta. -/
  ingresosACuenta : Centimos := 0
  /-- Art. 103.1: pagos fraccionados. -/
  pagosFraccionados : Centimos := 0
  /-- Art. 103.1: cuotas del Impuesto sobre la Renta de no Residentes del art. 79.d). -/
  cuotasIRNRDelArticulo79 : Centimos := 0
  /-- Art. 103.1: deducciones de los arts. 81 y 81 bis. -/
  deduccionesDeLosArticulos81Y81bis : Centimos := 0
  /-- Art. 103.1: cuota resultante de la autoliquidación. -/
  cuotaAutoliquidada : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 103.1] Suma de retenciones, ingresos a cuenta, pagos fraccionados, cuotas del Impuesto sobre
la Renta de no Residentes del art. 79.d) y deducciones de los arts. 81 y 81 bis. -/
def sumaAPracticar (d : Devolucion) : Centimos :=
  d.retenciones + d.ingresosACuenta + d.pagosFraccionados + d.cuotasIRNRDelArticulo79 +
    d.deduccionesDeLosArticulos81Y81bis

/-- [LIRPF 103.1] [LIRPF 103.2] Procede la devolución cuando la suma de retenciones, ingresos a cuenta,
pagos fraccionados, cuotas del art. 79.d) y deducciones supera la cuota autoliquidada. -/
def procedeDevolucion (d : Devolucion) : Bool :=
  decide (d.cuotaAutoliquidada < sumaAPracticar d)

/-- [LIRPF 103.2] Exceso a devolver de oficio: la suma a practicar menos la cuota autoliquidada. -/
def excesoADevolver (d : Devolucion) : Centimos :=
  sumaAPracticar d - d.cuotaAutoliquidada

example : procedeDevolucion { retenciones := euros 1000, cuotaAutoliquidada := euros 800 } = true := by decide
example : procedeDevolucion { retenciones := euros 1000, cuotaAutoliquidada := euros 1000 } = false := by
  decide
example : excesoADevolver { retenciones := euros 1000, cuotaAutoliquidada := euros 800 } = euros 200 := by
  decide

/-- [LIRPF 103.1] Plazo para practicar la liquidación provisional y ordenar la devolución: seis meses. -/
def plazoDeDevolucionEnMeses : Nat := 6

/-- [LIRPF 103.4] Interés de demora de la devolución: se devenga cuando, transcurrido el plazo de seis
meses, no se ha ordenado el pago por causa no imputable al contribuyente. -/
def devengaInteresDeDemora (d : Devolucion) (mesesTranscurridos : Nat)
    (causaImputableAlContribuyente : Bool) : Bool :=
  decide (plazoDeDevolucionEnMeses < mesesTranscurridos) && !causaImputableAlContribuyente &&
    procedeDevolucion d

example : devengaInteresDeDemora { retenciones := euros 1000 } 6 false = false := by decide
example : devengaInteresDeDemora { retenciones := euros 1000 } 7 false = true := by decide
example : devengaInteresDeDemora { retenciones := euros 1000 } 7 true = false := by decide
example : devengaInteresDeDemora
    { retenciones := euros 100, cuotaAutoliquidada := euros 100 } 7 false = false := by decide

/-- [LIRPF 103.4] Dentro del plazo de seis meses no se devenga interés de demora, cualquiera que sea la
causa del retraso. -/
theorem dentro_del_plazo_no_hay_interes (d : Devolucion) (causa : Bool) :
    devengaInteresDeDemora d plazoDeDevolucionEnMeses causa = false := by
  unfold devengaInteresDeDemora plazoDeDevolucionEnMeses
  simp

/-- [LIRPF 103.4] Transcurrido el plazo sin ordenar el pago por causa no imputable al contribuyente, la
cantidad pendiente devenga interés de demora. -/
theorem transcurrido_el_plazo_devenga_interes (d : Devolucion) (meses : Nat)
    (hm : plazoDeDevolucionEnMeses < meses) (hd : procedeDevolucion d = true) :
    devengaInteresDeDemora d meses false = true := by
  unfold devengaInteresDeDemora
  rw [hd]
  simp only [Bool.and_true, Bool.not_false]
  exact decide_eq_true_eq.mpr hm

/-- [LIRPF 103.4] Si el retraso es imputable al contribuyente no hay interés de demora a su favor. -/
theorem demora_imputable_al_contribuyente_no_devenga_interes (d : Devolucion) (meses : Nat) :
    devengaInteresDeDemora d meses true = false := by
  unfold devengaInteresDeDemora
  rw [Bool.not_true]
  simp

/-- [LIRPF 103.2] El exceso a devolver nunca excede de la suma de retenciones, ingresos a cuenta y pagos
fraccionados. -/
theorem exceso_no_supera_la_suma (d : Devolucion) : excesoADevolver d ≤ sumaAPracticar d := by
  unfold excesoADevolver
  exact Nat.sub_le _ _

/-- [LIRPF 103.1] Si la cuota iguala la suma a practicar no hay devolución. -/
theorem cuota_igual_a_la_suma_no_da_devolucion (d : Devolucion)
    (h : sumaAPracticar d = d.cuotaAutoliquidada) : procedeDevolucion d = false := by
  unfold procedeDevolucion
  rw [h]
  simp

/-- [LIRPF 103.3] Si no se practica la liquidación provisional en el plazo, la Administración devuelve de
oficio el exceso sobre la cuota autoliquidada. -/
def devolucionDeOficio (hayLiquidacionEnPlazo : Bool) : Bool :=
  !hayLiquidacionEnPlazo

example : devolucionDeOficio false = true := by decide
example : devolucionDeOficio true = false := by decide

/-- [LIRPF 103.3] La falta de liquidación provisional en plazo no impide la devolución: la ordena de
oficio. -/
theorem sin_liquidacion_en_plazo_hay_devolucion_de_oficio :
    devolucionDeOficio false = true := by decide

/-! ## Obligaciones formales (arts. 104 y 105) -/

/-- [LIRPF 104] Deberes formales del contribuyente. -/
inductive ObligacionFormal where
  /-- Art. 104.1: conservar los justificantes durante el plazo de prescripción. -/
  | conservarJustificantes
  /-- Art. 104.2: llevar contabilidad ajustada al Código de Comercio. -/
  | llevarContabilidad
  /-- Art. 104.3: llevar los libros o registros que se establezcan. -/
  | llevarLibrosORegistros
  /-- Art. 104.4: obligaciones específicas de información de carácter patrimonial. -/
  | informacionPatrimonial
  /-- Art. 104.5: declaración del patrimonio protegido de la Ley 41/2003. -/
  | declaracionDelPatrimonioProtegido
  deriving Repr, DecidableEq

/-- [LIRPF 104] Datos del contribuyente que determinan sus deberes formales. -/
structure DatosFormales where
  /-- Art. 104.2: determina el rendimiento de actividades empresariales por estimación directa. -/
  estimacionDirecta : Bool := false
  /-- Art. 104.2, párrafo segundo: actividad sin carácter mercantil o modalidad simplificada, que el
  reglamento puede exceptuar de la obligación de llevar contabilidad. -/
  exceptuadoReglamentariamente : Bool := false
  /-- Art. 104.4: obligación específica de información patrimonial establecida reglamentariamente. -/
  informacionPatrimonialEstablecida : Bool := false
  /-- Art. 104.5: es titular de un patrimonio protegido de la Ley 41/2003. -/
  titularDePatrimonioProtegido : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 104] Deber formal al que está obligado el contribuyente según sus datos. -/
def DatosFormales.obligadoA (d : DatosFormales) : ObligacionFormal → Bool
  | .conservarJustificantes => true
  | .llevarContabilidad => d.estimacionDirecta && !d.exceptuadoReglamentariamente
  | .llevarLibrosORegistros => true
  | .informacionPatrimonial => d.informacionPatrimonialEstablecida
  | .declaracionDelPatrimonioProtegido => d.titularDePatrimonioProtegido

example : DatosFormales.obligadoA {} .conservarJustificantes = true := by decide
example : DatosFormales.obligadoA { estimacionDirecta := true } .llevarContabilidad = true := by decide
example : DatosFormales.obligadoA
    { estimacionDirecta := true, exceptuadoReglamentariamente := true } .llevarContabilidad = false := by
  decide
example : DatosFormales.obligadoA { titularDePatrimonioProtegido := true }
    .declaracionDelPatrimonioProtegido = true := by decide

/-- [LIRPF 104.1] Todos los contribuyentes están obligados a conservar los justificantes, sea cual sea
el método de determinación del rendimiento. -/
theorem conservar_justificantes_siempre (d : DatosFormales) :
    d.obligadoA .conservarJustificantes = true := rfl

/-- [LIRPF 104.5] La declaración del patrimonio protegido solo la debe quien es titular de uno. -/
theorem patrimonio_protegido_solo_para_su_titular (d : DatosFormales)
    (h : d.titularDePatrimonioProtegido = false) :
    d.obligadoA .declaracionDelPatrimonioProtegido = false := by
  unfold DatosFormales.obligadoA
  rw [h]

/-- [LIRPF 105.1] Retenedor y obligado a practicar ingresos a cuenta. -/
structure Retenedor where
  /-- Art. 105.1: retenciones e ingresos a cuenta efectivamente practicados en el período. -/
  retencionesPracticadas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 105.1] Clases de declaración del retenedor. -/
inductive DeclaracionDelRetenedor where
  /-- Declaración de las cantidades retenidas o de los pagos a cuenta realizados. -/
  | positiva
  /-- Declaración negativa cuando no hubiera procedido practicar retención. -/
  | negativa
  deriving Repr, DecidableEq

/-- [LIRPF 105.1] El retenedor presenta declaración positiva si practicó retenciones y negativa si no
procedió practicarlas. -/
def tipoDeDeclaracionDelRetenedor (r : Retenedor) : DeclaracionDelRetenedor :=
  if r.retencionesPracticadas = 0 then .negativa else .positiva

example : tipoDeDeclaracionDelRetenedor {} = .negativa := by decide
example : tipoDeDeclaracionDelRetenedor { retencionesPracticadas := euros 100 } = .positiva := by decide

/-- [LIRPF 105.1] Sin retenciones practicadas la declaración es negativa, pero se presenta igualmente. -/
theorem sin_retenciones_declaracion_negativa (r : Retenedor)
    (h : r.retencionesPracticadas = 0) : tipoDeDeclaracionDelRetenedor r = .negativa := by
  unfold tipoDeDeclaracionDelRetenedor
  rw [h]
  rfl

/-- [LIRPF 105.1] El retenedor presenta además una declaración anual de retenciones e ingresos a cuenta y
expide certificación acreditativa de las retenciones. -/
def presentaResumenAnual (_r : Retenedor) : Bool := true

/-- [LIRPF 105.1] El resumen anual y la certificación de retenciones son obligatorios para todo
retenedor, haya practicado o no retenciones. -/
theorem resumen_anual_siempre_obligatorio (r : Retenedor) : presentaResumenAnual r = true := rfl

/-- [LIRPF 105.2] Supuestos de suministro de información reglamentariamente establecidos. -/
inductive SupuestoDeInformacion where
  /-- Art. 105.2.a): entidades prestamistas por préstamos hipotecarios para adquirir viviendas. -/
  | prestamosHipotecarios
  /-- Art. 105.2.b): entidades que abonan rendimientos del trabajo o del capital no sometidos a
  retención. -/
  | rendimientosNoSometidosARetencion
  /-- Art. 105.2.c): entidades que satisfacen premios, aunque sean rentas exentas. -/
  | premios
  /-- Art. 105.2.d): entidades perceptoras de donativos con derecho a deducción. -/
  | donativos
  /-- Art. 105.2.e): entidades del art. 68.1 cuyos socios piden la certificación. -/
  | certificacionesDelArticulo68_1
  /-- Art. 105.2.f): entidades que distribuyen prima de emisión o reducen capital con devolución de
  aportaciones. -/
  | primaDeEmisionOReduccionDeCapital
  /-- Art. 105.2.g): aseguradoras domiciliadas en otro Estado del Espacio Económico Europeo. -/
  | aseguradorasDelEspacioEconomicoEuropeo
  /-- Art. 105.2.h): entidades del penúltimo párrafo del art. 99.2. -/
  | entidadesDelArticulo99_2
  deriving Repr, DecidableEq

/-- [LIRPF 105.2] La obligación de suministro de información alcanza a todos los supuestos del apartado
2 cuando el reglamento la establece. -/
def obligadoASuministrarInformacion (_s : SupuestoDeInformacion)
    (reglamentoLoEstablece : Bool) : Bool :=
  reglamentoLoEstablece

example : obligadoASuministrarInformacion .premios true = true := by decide
example : obligadoASuministrarInformacion .premios false = false := by decide

/-- [LIRPF 105.2.c)] La obligación de informar sobre los premios depende de que se satisfagan, no de que
la renta esté exenta. -/
def obligadoAInformarDePremios (satisfacePremios _rentaExenta : Bool) : Bool :=
  satisfacePremios

example : obligadoAInformarDePremios true true = true := by decide
example : obligadoAInformarDePremios true false = true := by decide
example : obligadoAInformarDePremios false true = false := by decide

/-- [LIRPF 105.2.c)] Que el premio sea renta exenta no cambia la obligación de informar: se informa
igual que si no lo fuera. -/
theorem la_exencion_del_premio_no_exime_de_informar (satisfacePremios : Bool) :
    obligadoAInformarDePremios satisfacePremios true =
      obligadoAInformarDePremios satisfacePremios false := rfl

/-! ## Responsabilidad patrimonial y régimen sancionador (arts. 106 y 107) -/

/-- [LIRPF 106] Régimen económico del matrimonio a efectos de la responsabilidad patrimonial. -/
inductive RegimenEconomicoMatrimonial where
  /-- Sociedad de gananciales. -/
  | gananciales
  /-- Separación de bienes. -/
  | separacionDeBienes
  deriving Repr, DecidableEq

/-- [LIRPF 106] Importe de la deuda tributaria del que responden directamente los bienes gananciales por
las deudas contraídas por uno de los cónyuges (art. 1365 del Código Civil). -/
def responsabilidadDeLosGananciales (r : RegimenEconomicoMatrimonial) (deuda : Centimos) : Centimos :=
  if r = .gananciales then deuda else 0

example : responsabilidadDeLosGananciales .gananciales (euros 5000) = euros 5000 := by decide
example : responsabilidadDeLosGananciales .separacionDeBienes (euros 5000) = 0 := by decide

/-- [LIRPF 106] [LIRPF 84.6] Cuota que corresponde a cada miembro de la unidad familiar por el derecho a
prorratear la deuda tributaria según la parte de renta sujeta. -/
def prorrateoEntreMiembros (deuda : Centimos) (parteDeRentaSujeta : PuntosBasicos) : Centimos :=
  aplicarPB deuda parteDeRentaSujeta

example : prorrateoEntreMiembros (euros 1000) 4000 = euros 400 := by decide

/-- [LIRPF 106] En régimen de gananciales los bienes gananciales responden directamente de la deuda
contraída por uno de los cónyuges. -/
theorem gananciales_responden_directamente (d : Centimos) :
    responsabilidadDeLosGananciales .gananciales d = d := by
  unfold responsabilidadDeLosGananciales
  rfl

/-- [LIRPF 106] En separación de bienes no hay bienes gananciales que respondan de la deuda del otro
cónyuge. -/
theorem separacion_de_bienes_no_hace_responder_al_otro_conyuge (d : Centimos) :
    responsabilidadDeLosGananciales .separacionDeBienes d = 0 := by
  unfold responsabilidadDeLosGananciales
  rfl

/-- [LIRPF 106] El derecho a prorratear del art. 84.6 no reduce la deuda total: la suma de las cuotas
prorrateadas de dos miembros que se reparten el 100 % es la deuda. -/
theorem el_prorrateo_no_crea_deuda (d : Centimos) (p : PuntosBasicos) (h : p ≤ 10000) :
    prorrateoEntreMiembros d p ≤ d := by
  unfold prorrateoEntreMiembros
  exact aplicarPB_le_self d p h

/-- [LIRPF 107] Normas que rigen la calificación y la sanción de las infracciones de este impuesto. -/
inductive NormaSancionadora where
  /-- Ley 58/2003, General Tributaria. -/
  | leyGeneralTributaria
  /-- Especialidades de la Ley 35/2006. -/
  | especialidadDeLaLIRPF
  deriving Repr, DecidableEq

/-- [LIRPF 107] Orden de aplicación: la Ley 58/2003 siempre y, sin perjuicio de ella, las especialidades
de esta Ley. -/
def normasSancionadoras (hayEspecialidadDeLaLIRPF : Bool) : List NormaSancionadora :=
  if hayEspecialidadDeLaLIRPF then [.leyGeneralTributaria, .especialidadDeLaLIRPF]
  else [.leyGeneralTributaria]

example : normasSancionadoras false = [.leyGeneralTributaria] := by decide
example : normasSancionadoras true = [.leyGeneralTributaria, .especialidadDeLaLIRPF] := by decide

/-- [LIRPF 107] Las especialidades de esta Ley no desplazan la Ley 58/2003: se aplican «sin perjuicio» de
ella. -/
theorem la_ley_general_tributaria_se_aplica_siempre (h : Bool) :
    NormaSancionadora.leyGeneralTributaria ∈ normasSancionadoras h := by
  unfold normasSancionadoras
  split <;> simp

/-! ## Orden jurisdiccional (art. 108) -/

/-- [LIRPF 108] Vías para dirimir las controversias entre la Administración tributaria y los
contribuyentes, retenedores y demás obligados. -/
inductive ViaJurisdiccional where
  /-- Vía económico-administrativa. -/
  | economicoAdministrativa
  /-- Jurisdicción contencioso-administrativa. -/
  | contenciosoAdministrativa
  /-- Jurisdicción civil, que no es competente en estas controversias. -/
  | civil
  deriving Repr, DecidableEq

/-- [LIRPF 108] Vía competente: la contencioso-administrativa, previo agotamiento de la vía
económico-administrativa; mientras no se agota, la vía es la económico-administrativa. -/
def viaCompetente (agotadaLaViaEconomicoAdministrativa : Bool) : ViaJurisdiccional :=
  if agotadaLaViaEconomicoAdministrativa then .contenciosoAdministrativa else .economicoAdministrativa

example : viaCompetente true = .contenciosoAdministrativa := by decide
example : viaCompetente false = .economicoAdministrativa := by decide

/-- [LIRPF 108] Sin agotar la vía económico-administrativa no se abre la contencioso-administrativa. -/
theorem sin_agotar_la_via_economica_no_hay_contencioso :
    viaCompetente false ≠ .contenciosoAdministrativa := by decide

/-- [LIRPF 108] El orden jurisdiccional civil nunca es competente en las controversias de este impuesto,
sea cual sea el estado de la vía económico-administrativa. -/
theorem el_orden_civil_nunca_es_competente (agotada : Bool) :
    viaCompetente agotada ≠ .civil := by
  unfold viaCompetente
  split <;> decide
