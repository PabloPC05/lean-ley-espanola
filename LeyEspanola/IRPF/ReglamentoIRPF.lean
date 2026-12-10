import LeyEspanola.IRPF.Tipos

/-!
# Reglamento del Impuesto sobre la Renta de las Personas Físicas (RD 439/2007)

Formaliza las reglas numéricas y procedimentales del Reglamento del IRPF que desarrollan la Ley
35/2006, sobre el texto consolidado de `fuentes/es/BOE-A-2007-6820.md` (BOE-A-2007-6820, Real
Decreto 439/2007, de 30 de marzo, con las modificaciones incorporadas hasta la consolidación de
25/11/2026).

Se formaliza:
* las dietas y asignaciones para gastos de locomoción, manutención y estancia exceptuadas de
  gravamen ([RIRPF 9.A.1]): locomoción por transporte público o por kilómetro recorrido más peajes y
  aparcamiento ([RIRPF 9.A.2.a], [RIRPF 9.A.2.b]), manutención y estancia con y sin pernocta en
  España y en el extranjero, estancia de los conductores de transporte de mercancías por carretera y
  del personal de vuelo ([RIRPF 9.A.3.a]), personas con destino en el extranjero ([RIRPF 9.A.3.b]),
  límite de nueve meses de permanencia ([RIRPF 9.A.3]), centros de trabajo móviles o itinerantes
  ([RIRPF 9.A.4]), revisión de cuantías por el Ministro ([RIRPF 9.A.5]), exceso sujeto a gravamen
  ([RIRPF 9.A.6]), minoración de ingresos de las relaciones laborales especiales de carácter
  dependiente ([RIRPF 9.B.1.a], [RIRPF 9.B.1.b]), traslado de puesto de trabajo ([RIRPF 9.B.2]) y
  dietas de jurados y miembros de mesas electorales ([RIRPF 9.B.3]);
* la amortización de inmuebles y de bienes mobiliarios cedidos con ellos ([RIRPF 14.1],
  [RIRPF 14.2.a], [RIRPF 14.2.b]) y la de los derechos de uso o disfrute ([RIRPF 14.3.a],
  [RIRPF 14.3.b]);
* el rendimiento neto en la estimación directa simplificada: amortización lineal según la tabla
  ([RIRPF 30.1.ª]) y gastos de difícil justificación del 5 por ciento con el tope de 2.000 euros
  ([RIRPF 30.2.ª]);
* la exención por reinversión en vivienda habitual y en entidades de nueva o reciente creación
  ([RIRPF 41.1], [RIRPF 41.1.a], [RIRPF 41.1.b], [RIRPF 41.2], [RIRPF 41.3], [RIRPF 41.4],
  [RIRPF 41.5]);
* las retenciones sobre rendimientos del trabajo ([RIRPF 80.1.1.º], [RIRPF 80.1.2.º],
  [RIRPF 80.1.3.º], [RIRPF 80.1.4.º], [RIRPF 80.1.5.º], [RIRPF 80.2], [RIRPF 81.1], [RIRPF 81.2],
  [RIRPF 81.3], [RIRPF 82.1.ª], [RIRPF 82.2.ª], [RIRPF 82.3.ª], [RIRPF 82.4.ª], [RIRPF 82.5.ª],
  [RIRPF 83.1], [RIRPF 83.2.1.ª], [RIRPF 83.2.2.ª], [RIRPF 83.3.a], [RIRPF 83.3.b],
  [RIRPF 83.3.c], [RIRPF 83.3.d], [RIRPF 83.3.e], [RIRPF 83.3.f], [RIRPF 84.1.º], [RIRPF 84.2.º],
  [RIRPF 85.1.1.º], [RIRPF 85.1.2.º], [RIRPF 85.2], [RIRPF 85.3], [RIRPF 85.4],
  [RIRPF 86.1], [RIRPF 86.2], [RIRPF 87.1], [RIRPF 87.2], [RIRPF 87.3], [RIRPF 87.4],
  [RIRPF 87.5], [RIRPF 88.1], [RIRPF 88.2], [RIRPF 88.3], [RIRPF 88.4], [RIRPF 88.5],
  [RIRPF 89.A.1], [RIRPF 89.A.2], [RIRPF 89.A.3], [RIRPF 89.A.4], [RIRPF 89.B.1], [RIRPF 89.B.2]);
* las obligaciones formales, contables y registrales y los libros registro exigidos según el método
  de determinación y la clase de actividad ([RIRPF 68.1], [RIRPF 68.2], [RIRPF 68.3],
  [RIRPF 68.4], [RIRPF 68.5], [RIRPF 68.6], [RIRPF 68.7], [RIRPF 68.8], [RIRPF 68.10]);
* los plazos de las opciones, renuncias y comunicaciones reglamentarias: criterio de cobros y pagos
  ([RIRPF 7.2.1.º], [RIRPF 7.2.2.º], [RIRPF 7.2.3.º]), renuncia y exclusión de la estimación
  directa simplificada ([RIRPF 29.1], [RIRPF 29.2], [RIRPF 29.3]), renuncia a la estimación
  objetiva ([RIRPF 33.1], [RIRPF 33.2]) y exclusión de ese método ([RIRPF 34.3]), rentas vitalicias
  ([RIRPF 42.2]), autoliquidaciones complementarias ([RIRPF 50]), régimen de desplazados
  ([RIRPF 116.1], [RIRPF 117.1], [RIRPF 117.4], [RIRPF 118.2]) y traslado de las comunicaciones del
  art. 89.A ([RIRPF 89.A.2.a], [RIRPF 89.A.2.b], [RIRPF 89.A.3]).

No formalizado:
* [RIRPF 9.A.3.b] no formalizado en parte: los módulos retributivos y las equiparaciones de los
  funcionarios y empleados con destino en el extranjero se remiten al Real Decreto 6/1995 y al Real
  Decreto 462/2002; se formaliza la regla de que solo el exceso sobre las retribuciones que se
  obtendrían en España queda exceptuado, y el exceso se recibe como dato.
* [RIRPF 9.A.5] no formalizado en parte: la proporción de la revisión la fija la revisión de las
  dietas de los funcionarios públicos, que el Reglamento no cuantifica; se formaliza la regla de
  proporcionalidad con el incremento como parámetro.
* [RIRPF 14.2.b] no formalizado en parte: los coeficientes de la tabla de amortización simplificada
  del art. 30.1.ª se aprueban por el Ministro; se formalizan como parámetro y no como constante.
* [RIRPF 30.1.ª] no formalizado en parte: la tabla de amortización simplificada y las normas del
  régimen de entidades de reducida dimensión de la Ley del Impuesto sobre Sociedades se reciben como
  datos (vida útil y coeficiente), sin reproducir la tabla.
* [RIRPF 68.9] no formalizado: la forma de llevanza de los libros registro se autoriza al Ministro
  de Economía y Hacienda; solo se formaliza la habilitación, no su contenido.
* [RIRPF 88.1] no formalizado en parte: el contenido de las comunicaciones se ajusta al modelo que
  apruebe la Agencia Estatal de Administración Tributaria; se formalizan los deberes y los plazos,
  no el modelo.
* [RIRPF 89.A.2.a] no formalizado en parte: la solicitud se ajusta al modelo que apruebe el Director
  General de la Agencia Estatal de Administración Tributaria; se formaliza el plazo y los requisitos.
* [RIRPF 89.B.1] no formalizado en parte: el modelo de comunicación y la documentación adjunta los
  aprueba el Ministro de Economía y Hacienda; se formalizan el plazo y el efecto de la comunicación.

Simplificaciones:
* Todos los importes van en céntimos de euro y los porcentajes en puntos básicos, con división
  entera truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: el 5 por ciento de un rendimiento neto de 39.999,99 euros da 199.999 céntimos y no 200.000,
  porque la división entera trunca los 0,95 céntimos que faltan para el tope de 2.000 euros.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo
  más próximo), y `LeyEspanola/IRPF/Tipos.lean`, donde se fija la misma convención.
* Las fechas se comparan por su clave ordinal (año, mes, día) y los plazos se cuentan de fecha a
  fecha sumando meses, sin ajustar el día cuando el mes de vencimiento no lo tiene.
  Caso: dos años desde el 10 de marzo de 2020 vencen el 10 de marzo de 2022; una reinversión del 11
  de marzo de 2022 queda fuera del plazo del art. 41.3.
  Fuente: art. 5.1 del Código Civil (cómputo de los plazos por meses o años:
  https://www.boe.es/buscar/act.php?id=BOE-A-1889-4763).
* Los días de los plazos administrativos se cuentan como días naturales, salvo los que el texto
  califica de hábiles ([RIRPF 89.B.2]), que se reciben como un número de días distinto.
  Caso: los diez días del art. 89.A.2.b) para que la Administración entregue la comunicación se
  cuentan seguidos, y los diez días hábiles del art. 89.B.2 excluyen domingos y festivos.
  Fuente: art. 30.2 de la Ley 39/2015, de 1 de octubre, del Procedimiento Administrativo Común
  (https://www.boe.es/buscar/act.php?id=BOE-A-2015-10565), y el propio texto, que solo usa «hábiles»
  en el art. 89.B.2.
* El mínimo personal y familiar, el importe de las retribuciones en especie y las reducciones de los
  arts. 18 y 19 de la Ley se reciben ya calculados, porque sus reglas están en la Ley y no en el
  Reglamento.
  Caso: el art. 84 ordena aplicar el título V de la Ley con dos especialidades (no computar la
  circunstancia del art. 61.2.ª y computar los descendientes por mitad); el módulo recibe el mínimo
  ya determinado y solo aplica esas dos especialidades.
  Fuente: LIRPF arts. 56 a 61 y RIRPF art. 84 (BOE-A-2006-20764 y BOE-A-2007-6820).

Interpretaciones:
* El art. 9.A.3.a).1.º exceptúa «los importes que se justifiquen» de estancia, y para los
  conductores de vehículos de transporte de mercancías por carretera añade que «no precisarán
  justificación en cuanto a su importe los gastos de estancia que no excedan de 15 euros diarios» (25
  en el extranjero). Se interpreta que, sin justificante, solo esos conductores exceptúan hasta el
  límite diario, y que con justificante se exceptúa el importe acreditado sin tope; en ambos casos la
  estancia exige que se haya pernoctado, porque el precepto la regula en el número 1.º.
  Caso: un conductor con 20 euros diarios de estancia y sin factura exceptúa 15 euros al día en
  España; un comercial con los mismos 20 euros y sin factura no exceptúa nada.
  Fuente: art. 9.A.3.a).1.º del RD 439/2007 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
* El art. 9.A.3.a).2.º sitúa las cuantías del personal de vuelo («36,06 euros diarios [...] o 66,11
  euros diarios») dentro del número 2.º, que se abre «cuando no se haya pernoctado». Se interpreta
  que esas cuantías solo sustituyen a las generales en el caso sin pernocta, y que con pernocta rige
  el número 1.º (53,34 y 91,35 euros).
  Caso: un piloto con pernocta en España exceptúa 53,34 euros diarios de manutención y sin pernocta
  36,06; al extranjero, 91,35 y 66,11.
  Fuente: art. 9.A.3.a).1.º y 2.º del RD 439/2007 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
* El art. 9.A.3 excluye la dieta «cuando se trate de desplazamiento y permanencia por un período
  continuado superior a nueve meses» y añade que «no se descontará el tiempo de vacaciones, enfermedad
  u otras circunstancias que no impliquen alteración del destino». Se interpreta, de un lado, que la
  permanencia se mide por el tiempo transcurrido y no por el tiempo de trabajo efectivo, de modo que
  las vacaciones y las bajas por enfermedad no la interrumpen ni se descuentan; y, de otro, que el
  período es superior a nueve meses en cuanto se añade un solo día al noveno mes.
  Caso: un desplazamiento de nueve meses con un mes de vacaciones sigue siendo de nueve meses (no se
  descuenta) y todavía se exceptúa; uno de nueve meses y un día ya está sujeto a gravamen.
  Fuente: art. 9.A.3 del RD 439/2007, que usa «superior a nueve meses» y ordena no descontar las
  vacaciones ni la enfermedad (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
* El art. 14.2.a) aplica el 3 por ciento «sobre el mayor de los siguientes valores: el coste de
  adquisición satisfecho o el valor catastral, sin incluir en el cómputo el del suelo», y el párrafo
  siguiente calcula el suelo desconocido prorrateando el coste entre los valores catastrales del
  suelo y de la construcción. Se interpreta que cada una de las dos magnitudes que se comparan
  excluye su propio suelo —del coste, el suelo en él incluido, conocido o prorrateado; del valor
  catastral, el valor catastral del suelo—, y no que un solo suelo se descuente de las dos.
  Caso: inmueble con coste de 300.000 euros y valor catastral de 400.000 (40.000 de suelo y 360.000
  de construcción), con el suelo del coste desconocido: el suelo prorrateado es 30.000, la base es el
  mayor de 270.000 (coste sin suelo) y 360.000 (catastral sin suelo), esto es 360.000 euros, y la
  amortización 10.800 euros; descontando un solo suelo de las dos magnitudes saldrían 11.100 o
  12.000 euros.
  Fuente: art. 14.2.a) del RD 439/2007 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
* El art. 80.2 reduce en un 60 por ciento «el tipo de retención a que se refiere el artículo 86.1» y
  los tipos fijos del 80.1.3.º a 5.º, mientras que el art. 86.2 prohíbe que el tipo «resultante de lo
  dispuesto en el apartado anterior» sea inferior al 2, 15, 0,8 o 6 por ciento. Se interpreta que la
  reducción se aplica al tipo del art. 86.1 y que los mínimos del art. 86.2 se comprueban después,
  porque el propio art. 86.2 ya fija en Ceuta y Melilla mínimos reducidos (0,8 y 6 por ciento, que
  son el 40 por ciento de 2 y 15) y aplicarlos también al tipo ya reducido contaría dos veces la
  minoración regional.
  Caso: un residente en Ceuta con 21.000 euros de retribución y relación laboral ordinaria tiene un
  tipo del 14,87 por ciento, que el art. 80.2 deja en el 5,94; con una relación laboral especial de
  carácter dependiente el mínimo del 86.2 eleva el tipo al 6 por ciento, y no al 2,4 que saldría de
  reducir el mínimo ya aplicado.
  Fuente: arts. 80.2 y 86.2 del RD 439/2007 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
* El art. 85.3 minora la cuota de retención «en la parte que proporcionalmente corresponda a tales
  retribuciones» cuando «todo o parte de la cuantía total de las retribuciones» derive de una relación
  laboral o estatutaria de cuantía inferior a 23.171,89 euros. Se interpreta que la minoración se
  prorratea por el cociente entre las retribuciones de esa relación y la cuantía total de las
  retribuciones, que es la única proporción que el precepto permite construir con los datos que él
  mismo maneja.
  Caso: un trabajador con 20.000 euros de cuantía total, de los que 12.000 derivan de la relación
  laboral, minora la cuota en 1.033,58 × 12.000 / 20.000 = 620,14 euros en 2027; si los 20.000
  derivaran íntegramente de esa relación, la minoración sería de 634,38 euros.
  Fuente: art. 85.3 del RD 439/2007, en la redacción del art. 6 del Real Decreto-ley 38/2026, de 17
  de noviembre (BOE-A-2026-24120), y texto consolidado del Reglamento
  (https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
* El art. 85.3.b) dice que la minoración procede «cuando las retribuciones a las que se refiere este
  apartado estén comprendidas entre 23.171,89 euros anuales y 18.004 euros anuales», con los umbrales
  invertidos respecto del apartado 3 y de la letra a). Se interpreta que el tramo es el comprendido
  entre 18.004 y 23.171,89 euros, que es el único que queda libre entre las dos letras y el que
  permite que la minoración decrezca de forma continua desde 1.033,58 euros hasta cero.
  Caso: con 20.000 euros de retribuciones de la relación laboral la minoración es de 634,38 euros, y
  con 23.171 euros de 18 céntimos; leer los umbrales al pie de la letra dejaría sin minoración todo el
  tramo entre 18.004 y 23.171,89 euros.
  Fuente: art. 85.3.a) y b) del RD 439/2007, en la redacción del art. 6 del Real Decreto-ley 38/2026,
  de 17 de noviembre (BOE-A-2026-24120), y texto consolidado del Reglamento
  (https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

Laguna:
* El art. 9.A.3.a).2.º dispone que, «si en un mismo día se produjeran ambas circunstancias, la cuantía
  aplicable será la que corresponda según el mayor número de vuelos realizados», sin decir qué
  cuantía rige cuando el número de vuelos en España y al extranjero coincide. Se adopta la del
  territorio español, por ser la que el precepto hace aplicable cuando no hay un mayor número de
  vuelos al extranjero.
  Caso: un piloto con un vuelo en España y otro al extranjero el mismo día aplica 36,06 euros; con
  dos vuelos al extranjero y uno en España aplica 66,11 euros.
  Fuente: art. 9.A.3.a).2.º del RD 439/2007, que no resuelve el empate (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).

Duda:
* El art. 85.4 limita la cuota de retención al 43 por ciento de la diferencia entre la cuantía total
  de retribución y «el que corresponda, según su situación, de los mínimos excluidos de retención
  previstos en el artículo 81». El art. 81.1 condiciona ese mínimo al número de hijos y a la
  situación, pero no dice qué mínimo se toma cuando el contribuyente no ha comunicado su situación y
  el pagador aplica la situación 3.ª por defecto.
  Caso: un contribuyente que no comunica sus datos y cobra 30.000 euros se limita con el mínimo de la
  situación 3.ª sin hijos (15.876 euros); si hubiera comunicado dos hijos, el límite subiría.
  Fuente: arts. 81.1 y 85.4 del RD 439/2007 y art. 88.2 del mismo texto, que obliga al pagador a
  aplicar el tipo sin tener en cuenta las circunstancias no comunicadas.
-/

namespace LeyEspanola.IRPF.Reglamento

/-! ## Utilidades de importes, fechas y comparaciones -/

/-- Importe en céntimos de euro a partir de euros y céntimos sueltos: `eurosC 53 34 = 5334`. -/
def eurosC (e c : Nat) : Centimos := e * 100 + c

example : eurosC 53 34 = 5334 := by decide
example : eurosC 26 67 = 2667 := by decide
example : eurosC 33007 20 = 3300720 := by decide

/-- Un año son doce meses a efectos de los plazos del Reglamento. -/
def mesesPorAnio : Nat := 12

example : mesesPorAnio = 12 := by decide

/-- Máximo de dos importes en céntimos. -/
def maxCentimos (a b : Centimos) : Centimos := Nat.max a b

/-- Diferencia en valor absoluto entre dos importes. -/
def diferenciaAbsoluta (a b : Centimos) : Centimos :=
  maxCentimos (a - b) (b - a)

theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · exact Nat.le_of_not_le ‹¬ a ≤ b›

theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

theorem le_maxCentimos_izquierda (a b : Centimos) : a ≤ maxCentimos a b := Nat.le_max_left a b

theorem le_maxCentimos_derecha (a b : Centimos) : b ≤ maxCentimos a b := Nat.le_max_right a b

/-- Cota del máximo: si `c` domina a los dos sumandos, domina a `maxCentimos`. -/
theorem maxCentimos_le {a b c : Centimos} (ha : a ≤ c) (hb : b ≤ c) : maxCentimos a b ≤ c :=
  Nat.max_le.mpr ⟨ha, hb⟩

/-- `aplicarPB` es monótona en la base. -/
theorem aplicarPB_monotona {a b : Centimos} (pb : PuntosBasicos) (h : a ≤ b) :
    aplicarPB a pb ≤ aplicarPB b pb := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- Clave ordinal de una fecha (año, mes y día) para comparar fechas como números. -/
def ordenDeFecha (f : Fecha) : Nat := f.anio * 10000 + f.mes * 100 + f.dia

/-- Fecha que resulta de sumar `m` meses de fecha a fecha (art. 5.1 del Código Civil). -/
def fechaMasMeses (a : Fecha) (m : Nat) : Fecha :=
  let total := a.mes - 1 + m
  { anio := a.anio + total / 12, mes := total % 12 + 1, dia := a.dia }

example : fechaMasMeses ⟨2020, 1, 10⟩ 2 = ⟨2020, 3, 10⟩ := by decide
example : fechaMasMeses ⟨2020, 11, 15⟩ 3 = ⟨2021, 2, 15⟩ := by decide

/-- `b` cae dentro de los `m` meses siguientes a `a`, contando desde `a`. -/
def dentroDeMesesSiguientes (a b : Fecha) (m : Nat) : Prop :=
  ordenDeFecha a ≤ ordenDeFecha b ∧ ordenDeFecha b ≤ ordenDeFecha (fechaMasMeses a m)

instance (a b : Fecha) (m : Nat) : Decidable (dentroDeMesesSiguientes a b m) := by
  unfold dentroDeMesesSiguientes
  infer_instance

/-- `b` está a lo sumo a `m` meses de `a`, antes o después. -/
def dentroDeMesesEnAmbosSentidos (a b : Fecha) (m : Nat) : Prop :=
  ordenDeFecha b ≤ ordenDeFecha (fechaMasMeses a m) ∧
    ordenDeFecha a ≤ ordenDeFecha (fechaMasMeses b m)

instance (a b : Fecha) (m : Nat) : Decidable (dentroDeMesesEnAmbosSentidos a b m) := by
  unfold dentroDeMesesEnAmbosSentidos
  infer_instance

example : dentroDeMesesEnAmbosSentidos ⟨2020, 3, 10⟩ ⟨2021, 3, 10⟩ 24 := by decide
example : dentroDeMesesEnAmbosSentidos ⟨2020, 3, 10⟩ ⟨2019, 1, 10⟩ 24 := by decide
example : ¬ dentroDeMesesEnAmbosSentidos ⟨2020, 3, 10⟩ ⟨2022, 4, 10⟩ 24 := by decide

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 9.A.2.b) y B.1.a): ¿se aplica la cuantía de 0,19 euros por kilómetro que figura en el
  Reglamento o la de 0,26 euros con que la revisó la Orden HFP/792/2023? `true` = 0,26 euros
  (cuantía vigente, adoptada); `false` = 0,19 euros (texto consolidado del Reglamento).
  Caso: 100 kilómetros de desplazamiento en vehículo privado exceptúan 26 euros con `true` y 19
  euros con `false`.
  Fuente: art. 9.A.2.b) del RD 439/2007 y art. único.1 y 2 de la Orden HFP/792/2023, de 12 de julio
  (https://www.boe.es/buscar/doc.php?id=BOE-A-2023-16461), que dispone que «se excluirá la cantidad
  que resulte de multiplicar 0,26 euros por el número de kilómetros recorridos». -/
  aplicaLaRevisionDeDietas : Bool := true
  /-- Art. 81.2: los importes del cuadro «se incrementarán en 600 euros en el caso de pensiones o
  haberes pasivos [...] y en 1.200 euros para prestaciones o subsidios por desempleo». ¿Se acumulan
  los dos incrementos cuando el perceptor cobra a la vez una pensión y una prestación por
  desempleo? `false` = se aplica solo el mayor (adoptado); `true` = se suman, como el art. 83.3.e)
  dice expresamente de sus propias reducciones.
  Caso: perceptor de una pensión y de un subsidio de desempleo de 20.000 euros: con `false` el
  mínimo excluido sube 1.200 euros y con `true` 1.800.
  Fuente: art. 81.2 frente al art. 83.3.e), que añade «Estas reducciones son compatibles entre sí»
  solo para las del art. 83 (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820). -/
  incrementosDel81SeAcumulan : Bool := false

/-! ## Artículo 9: dietas y asignaciones para gastos de locomoción, manutención y estancia -/

/-- [RIRPF 9.A.2.b)] y [RIRPF 9.B.1.a)] Cuantía por kilómetro que figura en el Reglamento: 0,19
euros. -/
def eurosPorKilometroReglamento : Centimos := 19

/-- [RIRPF 9.A.2.b)] y [RIRPF 9.B.1.a)] Cuantía por kilómetro vigente tras la revisión de la Orden
HFP/792/2023: 0,26 euros. -/
def eurosPorKilometroVigente : Centimos := 26

/-- [RIRPF 9.A.2.b)] Cuantía por kilómetro aplicable según el criterio sobre la revisión. -/
def eurosPorKilometro (c : Criterios := {}) : Centimos :=
  if c.aplicaLaRevisionDeDietas then eurosPorKilometroVigente else eurosPorKilometroReglamento

example : eurosPorKilometro = 26 := by decide
example : eurosPorKilometro { aplicaLaRevisionDeDietas := false } = 19 := by decide

theorem eurosPorKilometro_positivo (c : Criterios) : 0 < eurosPorKilometro c := by
  unfold eurosPorKilometro
  split <;> decide

/-- [RIRPF 9.A.1] Territorio del desplazamiento a efectos de las dietas. -/
inductive Ambito where
  /-- Desplazamiento dentro del territorio español. -/
  | espana
  /-- Desplazamiento a territorio extranjero. -/
  | extranjero
  deriving Repr, DecidableEq

/-- [RIRPF 9.A.3.a).1.º] y [RIRPF 9.A.3.a).2.º] Límite diario de manutención exceptuada en
establecimientos de hostelería: 53,34 euros en España y 91,35 en el extranjero con pernocta; 26,67 y
48,08 euros sin pernocta. -/
def manutencionDiariaExceptuada (a : Ambito) (pernocta : Bool) : Centimos :=
  match a, pernocta with
  | .espana, true => eurosC 53 34
  | .extranjero, true => eurosC 91 35
  | .espana, false => eurosC 26 67
  | .extranjero, false => eurosC 48 8

/-- [RIRPF 9.A.3.a).2.º, párrafo 2] Límite diario de manutención exceptuada del personal de vuelo de
las compañías aéreas: 36,06 euros en España y 66,11 en el extranjero. -/
def manutencionDiariaPersonalDeVuelo (a : Ambito) : Centimos :=
  match a with
  | .espana => eurosC 36 6
  | .extranjero => eurosC 66 11

/-- [RIRPF 9.A.3.a).1.º] Gastos de estancia que los conductores de vehículos de transporte de
mercancías por carretera no precisan justificar: 15 euros diarios en España y 25 en el extranjero. -/
def estanciaDiariaSinJustificarTransportista (a : Ambito) : Centimos :=
  match a with
  | .espana => euros 15
  | .extranjero => euros 25

example : manutencionDiariaExceptuada .espana true = 5334 := by decide
example : manutencionDiariaExceptuada .extranjero true = 9135 := by decide
example : manutencionDiariaExceptuada .espana false = 2667 := by decide
example : manutencionDiariaExceptuada .extranjero false = 4808 := by decide
example : manutencionDiariaPersonalDeVuelo .espana = 3606 := by decide
example : manutencionDiariaPersonalDeVuelo .extranjero = 6611 := by decide

/-- [RIRPF 9.A.3.a).1.º] Gastos de estancia exceptuados de gravamen. Solo se exceptúan cuando se ha
pernoctado en municipio distinto, porque el precepto los enumera en el número 1.º, que se abre «cuando
se haya pernoctado»; sin pernocta el número 2.º solo exceptúa manutención. Sin justificante solo se
exceptúan las cuantías diarias de los conductores de transporte de mercancías por carretera.
Interpretación: con justificante se exceptúa el importe acreditado aunque supere la cuantía diaria del
conductor, porque el precepto exceptúa «los importes que se justifiquen» y la cuantía del conductor
solo suple la falta de justificación.
Caso: un conductor con 40 euros justificados de estancia y pernocta exceptúa 40; sin factura, 15 al día
en España; sin pernocta, nada en ninguno de los dos casos.
Fuente: art. 9.A.3.a).1.º y 2.º del RD 439/2007 (texto consolidado,
https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820). -/
def estanciaExceptuada (a : Ambito) (dias : Nat) (pernocta : Bool)
    (esConductorDeTransporteDeMercancias : Bool) (importeJustificado : Option Centimos) : Centimos :=
  if pernocta then
    match importeJustificado with
    | some i => i
    | none =>
      if esConductorDeTransporteDeMercancias then dias * estanciaDiariaSinJustificarTransportista a
      else 0
  else 0

/-- [RIRPF 9.A.3.a).1.º] Gastos de estancia percibidos: lo justificado con factura o, si no se justifica,
la cuantía diaria que el precepto exceptúa al conductor de transporte de mercancías por carretera. -/
def estanciaPercibidaEnElDesplazamiento (a : Ambito) (dias : Nat)
    (esConductorDeTransporteDeMercancias : Bool) (importeJustificado : Option Centimos) : Centimos :=
  match importeJustificado with
  | some i => i
  | none =>
    if esConductorDeTransporteDeMercancias then dias * estanciaDiariaSinJustificarTransportista a
    else 0

example : estanciaExceptuada .espana 2 true true none = 3000 := by decide
example : estanciaExceptuada .extranjero 2 true true none = 5000 := by decide
example : estanciaExceptuada .espana 2 true false none = 0 := by decide
example : estanciaExceptuada .espana 2 true false (some (euros 40)) = 4000 := by decide
example : estanciaExceptuada .espana 2 false true none = 0 := by decide
example : estanciaExceptuada .espana 2 false true (some (euros 40)) = 0 := by decide
example : estanciaPercibidaEnElDesplazamiento .espana 2 true none = 3000 := by decide
example : estanciaPercibidaEnElDesplazamiento .espana 2 true (some (euros 40)) = 4000 := by decide

/-- [RIRPF 9.A.3.a).1.º] Sin justificante, el comercial no exceptúa estancia alguna. -/
theorem sin_justificante_el_comercial_no_exceptua_estancia (a : Ambito) (dias : Nat)
    (pernocta : Bool) : estanciaExceptuada a dias pernocta false none = 0 := by
  unfold estanciaExceptuada
  cases pernocta <;> simp

/-- [RIRPF 9.A.3.a).1.º] El conductor sin justificante no exceptúa más de lo que marcan los días por la
cuantía diaria. -/
theorem el_conductor_no_supera_la_cuantia_diaria (a : Ambito) (dias : Nat) :
    estanciaExceptuada a dias true true none = dias * estanciaDiariaSinJustificarTransportista a := by
  unfold estanciaExceptuada
  simp

/-- [RIRPF 9.A.3.a).2.º] Sin pernocta no se exceptúa estancia alguna, aunque esté justificada, porque el
número 2.º solo exceptúa manutención. -/
theorem sin_pernocta_no_se_exceptua_estancia (a : Ambito) (dias : Nat) (conductor : Bool)
    (justificada : Option Centimos) : estanciaExceptuada a dias false conductor justificada = 0 := by
  unfold estanciaExceptuada
  simp

/-- [RIRPF 9.A.3] Presupuestos y límites de la dieta de manutención y estancia de un desplazamiento. -/
structure Desplazamiento where
  /-- Territorio del desplazamiento. -/
  ambito : Ambito := .espana
  /-- El municipio del desplazamiento es distinto del lugar del trabajo habitual. -/
  municipioDistintoDelTrabajoHabitual : Bool := true
  /-- El municipio del desplazamiento es distinto del que constituye la residencia del perceptor. -/
  municipioDistintoDelDeResidencia : Bool := true
  /-- Se ha pernoctado en el municipio distinto. -/
  pernocta : Bool := false
  /-- Meses de permanencia continuada en el municipio. -/
  mesesDePermanencia : Nat := 0
  /-- Días transcurridos del mes en curso, que hacen que la permanencia sea superior a un número
  entero de meses. -/
  diasDePermanenciaAdicionales : Nat := 0
  /-- [RIRPF 9.A.3.b] El exceso de la letra b) sustituye al límite de nueve meses. -/
  regimenDeExcesosDelApartado3B : Bool := false
  /-- El perceptor es personal de vuelo de las compañías aéreas. -/
  personalDeVuelo : Bool := false
  /-- Vuelos realizados en el día dentro del territorio español. -/
  vuelosEnEspana : Nat := 0
  /-- Vuelos realizados en el día al territorio extranjero. -/
  vuelosEnExtranjero : Nat := 0
  /-- El desplazamiento parte de un centro de trabajo móvil o itinerante ([RIRPF 9.A.4]). -/
  centroDeTrabajoMovil : Bool := false
  deriving Repr, DecidableEq

/-- Desplazamiento sin datos: en España, sin pernocta y sin permanencia, para construir variantes con
la notación de actualización de estructuras. -/
def desplazamientoBase : Desplazamiento := {}

/-- [RIRPF 9.A.4] El régimen de dietas se aplica a los trabajadores contratados específicamente para
prestar sus servicios en empresas con centros de trabajo móviles o itinerantes siempre que las
asignaciones correspondan a desplazamientos a municipio distinto del que constituya la residencia
habitual del trabajador; este apartado no exige que el municipio sea además distinto del lugar de
trabajo habitual. -/
def Desplazamiento.aplicaElRegimenDeCentroMovil (d : Desplazamiento) : Bool :=
  d.centroDeTrabajoMovil && d.municipioDistintoDelDeResidencia

/-- [RIRPF 9.A.3] [RIRPF 9.A.4] La dieta exige desplazamiento a municipio distinto del lugar de trabajo
habitual y del de residencia del perceptor; el trabajador de un centro de trabajo móvil o itinerante
solo necesita el municipio distinto del de su residencia habitual. -/
def Desplazamiento.enMunicipioDistinto (d : Desplazamiento) : Bool :=
  d.aplicaElRegimenDeCentroMovil ||
    (d.municipioDistintoDelTrabajoHabitual && d.municipioDistintoDelDeResidencia)

/-- [RIRPF 9.A.3] Meses de permanencia continuada a partir de los cuales la dieta deja de estar
exceptuada. -/
def mesesMaximosDePermanencia : Nat := 9

/-- [RIRPF 9.A.3] La permanencia por un período continuado superior a nueve meses excluye la dieta,
salvo en los casos de la letra b) del apartado 3. Nueve meses y un día ya son superiores a nueve
meses, y el tiempo de vacaciones o de enfermedad no se descuenta porque la permanencia se mide por el
tiempo transcurrido y no por el tiempo de trabajo efectivo. -/
def Desplazamiento.excedeLaPermanencia (d : Desplazamiento) : Bool :=
  decide
    (mesesMaximosDePermanencia < d.mesesDePermanencia ||
      (mesesMaximosDePermanencia = d.mesesDePermanencia && 0 < d.diasDePermanenciaAdicionales)) &&
    !d.regimenDeExcesosDelApartado3B

/-- [RIRPF 9.A.3.a).2.º, párrafo 2] Territorio que corresponde al personal de vuelo cuando en el día
concurren vuelos en España y al extranjero: el del mayor número de vuelos.
Laguna: el precepto no resuelve el empate; se adopta el territorio español, porque la cuantía del
extranjero exige un mayor número de vuelos.
Caso: un vuelo en cada territorio aplica 36,06 euros y dos al extranjero frente a uno en España
aplican 66,11 euros.
Fuente: art. 9.A.3.a).2.º del RD 439/2007 (texto consolidado,
https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820). -/
def Desplazamiento.ambitoDelMayorNumeroDeVuelos (d : Desplazamiento) : Ambito :=
  if d.vuelosEnEspana < d.vuelosEnExtranjero then .extranjero else .espana

/-- [RIRPF 9.A.3.a)] Límite diario de manutención exceptuada que corresponde al desplazamiento. Las
cuantías del personal de vuelo sustituyen a las generales solo en el número 2.º, que es el de los
desplazamientos sin pernocta. -/
def Desplazamiento.limiteManutencionDiaria (d : Desplazamiento) : Centimos :=
  if d.personalDeVuelo && !d.pernocta then
    manutencionDiariaPersonalDeVuelo d.ambitoDelMayorNumeroDeVuelos
  else manutencionDiariaExceptuada d.ambito d.pernocta

example : ({ desplazamientoBase with pernocta := true }).limiteManutencionDiaria = 5334 := by decide
example : ({ desplazamientoBase with pernocta := false }).limiteManutencionDiaria = 2667 := by decide
example :
    ({ desplazamientoBase with ambito := .extranjero, pernocta := false }).limiteManutencionDiaria =
      4808 := by decide
example :
    ({ desplazamientoBase with personalDeVuelo := true, vuelosEnEspana := 1, vuelosEnExtranjero := 1
      }).limiteManutencionDiaria = 3606 := by decide
example :
    ({ desplazamientoBase with personalDeVuelo := true, vuelosEnEspana := 1, vuelosEnExtranjero := 2
      }).limiteManutencionDiaria = 6611 := by decide

/-- [RIRPF 9.A.3.a).1.º] Con pernocta el personal de vuelo no aplica sus cuantías del número 2.º: 53,34
euros diarios en España. -/
def vueloConPernocta : Desplazamiento where
  personalDeVuelo := true
  pernocta := true
  vuelosEnEspana := 1

/-- [RIRPF 9.A.3.a).1.º] Con pernocta la manutención del personal de vuelo es la general de 53,34 euros. -/
example : vueloConPernocta.limiteManutencionDiaria = 5334 := by decide

/-- [RIRPF 9.A.3.a).1.º] Con pernocta y un vuelo al extranjero, la manutención del personal de vuelo es la
general de 91,35 euros. -/
example :
    ({ vueloConPernocta with ambito := .extranjero, vuelosEnEspana := 0, vuelosEnExtranjero := 1
      }).limiteManutencionDiaria = 9135 := by decide

/-- [RIRPF 9.A.3] Con pernocta el límite diario de manutención es mayor que sin pernoctar, en los dos
territorios. -/
theorem la_pernocta_eleva_el_limite_de_manutencion (a : Ambito) :
    manutencionDiariaExceptuada a false < manutencionDiariaExceptuada a true := by
  cases a <;> decide

/-- [RIRPF 9.A.3.a)] El límite de manutención en el extranjero supera el de España, con y sin
pernocta. -/
theorem el_extranjero_supera_a_espana (pernocta : Bool) :
    manutencionDiariaExceptuada .espana pernocta < manutencionDiariaExceptuada .extranjero pernocta := by
  cases pernocta <;> decide

/-- [RIRPF 9.A.3] Nueve meses de permanencia continuada todavía se exceptúan; diez ya no. -/
example : ({ desplazamientoBase with mesesDePermanencia := 9 }).excedeLaPermanencia = false := by
  decide
example : ({ desplazamientoBase with mesesDePermanencia := 10 }).excedeLaPermanencia = true := by
  decide
example :
    ({ desplazamientoBase with mesesDePermanencia := 10, regimenDeExcesosDelApartado3B := true
      }).excedeLaPermanencia = false := by decide

/-- [RIRPF 9.A.3] Nueve meses y un día ya son un período superior a nueve meses: el día que excede del
noveno mes excluye la dieta. -/
example :
    ({ desplazamientoBase with mesesDePermanencia := 9, diasDePermanenciaAdicionales := 1
      }).excedeLaPermanencia = true := by decide
example :
    ({ desplazamientoBase with mesesDePermanencia := 9, diasDePermanenciaAdicionales := 0
      }).excedeLaPermanencia = false := by decide

/-- [RIRPF 9.A.5] Revisión de las cuantías exceptuadas en la proporción en que se revisan las dietas
de los funcionarios públicos: el incremento se recibe en puntos básicos y `0` deja la cuantía igual. -/
def revisarCuantia (cuantia : Centimos) (incrementoPB : PuntosBasicos) : Centimos :=
  cuantia + aplicarPB cuantia incrementoPB

example : revisarCuantia (eurosC 53 34) 0 = 5334 := by decide
example : revisarCuantia (eurosC 53 34) 1000 = 5867 := by decide

/-- [RIRPF 9.A.5] Sin revisión de las dietas de los funcionarios, la cuantía exceptuada no cambia. -/
theorem sin_revision_la_cuantia_no_cambia (cuantia : Centimos) :
    revisarCuantia cuantia 0 = cuantia := by
  unfold revisarCuantia
  simp [aplicarPB]

/-- [RIRPF 9.A.2] Medio de transporte empleado en el desplazamiento. -/
inductive MedioDeTransporte where
  /-- Transporte público. -/
  | transportePublico
  /-- Cualquier otro medio, incluido el vehículo privado. -/
  | otroMedio
  deriving Repr, DecidableEq

/-- [RIRPF 9.A.2] y [RIRPF 9.B.1.a)] Asignaciones y gastos de locomoción del desplazamiento. -/
structure GastosLocomocion where
  /-- Medio de transporte empleado. -/
  medio : MedioDeTransporte := .otroMedio
  /-- Kilómetros recorridos. -/
  kilometros : Nat := 0
  /-- Importe justificado con factura o documento equivalente. -/
  importeJustificado : Centimos := 0
  /-- Gastos de peaje y aparcamiento justificados. -/
  peajesYAparcamiento : Centimos := 0
  /-- Se justifica la realidad del desplazamiento. -/
  seJustificaElDesplazamiento : Bool := true
  /-- El desplazamiento es fuera de la fábrica, taller, oficina o centro de trabajo. -/
  fueraDelCentroDeTrabajo : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 9.A.2.b)] Importe que resulta de computar la cuantía por kilómetro recorrido. -/
def GastosLocomocion.importePorKilometros (g : GastosLocomocion) (c : Criterios := {}) : Centimos :=
  g.kilometros * eurosPorKilometro c

/-- [RIRPF 9.A.2] Cantidad exceptuada de gravamen por gastos de locomoción: el gasto justificado con
factura si se usa transporte público y, en otro caso, la cuantía por kilómetro más peajes y
aparcamiento, siempre que se justifique la realidad del desplazamiento. -/
def GastosLocomocion.exceptuada (g : GastosLocomocion) (c : Criterios := {}) : Centimos :=
  if g.fueraDelCentroDeTrabajo then
    match g.medio with
    | .transportePublico => g.importeJustificado
    | .otroMedio =>
      if g.seJustificaElDesplazamiento then
        g.importePorKilometros c + g.peajesYAparcamiento
      else 0
  else 0

/-- [RIRPF 9.A.6] Exceso de la asignación sobre la cantidad exceptuada, que está sujeto a gravamen. -/
def excesoSujetoAGravamen (exceptuada percibida : Centimos) : Centimos :=
  percibida - exceptuada

/-- [RIRPF 9.A.2.b)] Cien kilómetros en vehículo privado con la cuantía vigente. -/
def locomocionCienKilometros : GastosLocomocion where
  medio := .otroMedio
  kilometros := 100
  peajesYAparcamiento := euros 5

example : locomocionCienKilometros.exceptuada = euros 31 := by decide
example : locomocionCienKilometros.exceptuada { aplicaLaRevisionDeDietas := false } = euros 24 := by
  decide
example : locomocionCienKilometros.importePorKilometros = 2600 := by decide

/-- [RIRPF 9.A.2.a)] Con transporte público se exceptúa el gasto justificado, sin límite por
kilómetro. -/
example :
    ({ locomocionCienKilometros with medio := .transportePublico, importeJustificado := euros 87
      }).exceptuada = euros 87 := by decide

/-- [RIRPF 9.A.2.b)] Sin justificar la realidad del desplazamiento no se exceptúa cantidad alguna. -/
theorem sin_justificar_el_desplazamiento_no_hay_excepcion (g : GastosLocomocion) (c : Criterios)
    (h : g.seJustificaElDesplazamiento = false) (hm : g.medio = .otroMedio) :
    g.exceptuada c = 0 := by
  unfold GastosLocomocion.exceptuada
  simp [h, hm]

/-- [RIRPF 9.A.2] El desplazamiento dentro del propio centro de trabajo no genera gasto exceptuado. -/
theorem dentro_del_centro_de_trabajo_no_hay_excepcion (g : GastosLocomocion) (c : Criterios)
    (h : g.fueraDelCentroDeTrabajo = false) : g.exceptuada c = 0 := by
  unfold GastosLocomocion.exceptuada
  simp [h]

/-- [RIRPF 9.A.6] Solo está sujeto a gravamen lo que excede de la cantidad exceptuada. -/
theorem exceso_no_supera_lo_percibido (exceptuada percibida : Centimos) :
    excesoSujetoAGravamen exceptuada percibida ≤ percibida :=
  Nat.sub_le percibida exceptuada

/-- [RIRPF 9.A.6] Si la asignación no supera la cantidad exceptuada, no hay renta sujeta. -/
theorem sin_exceso_no_hay_renta_sujeta (exceptuada percibida : Centimos)
    (h : percibida ≤ exceptuada) : excesoSujetoAGravamen exceptuada percibida = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [RIRPF 9.A.3] Dieta completa de un desplazamiento: manutención más estancia. -/
structure AsignacionDeDieta where
  /-- Desplazamiento que motiva la dieta. -/
  desp : Desplazamiento := {}
  /-- Días de desplazamiento. -/
  dias : Nat := 0
  /-- Importe diario asignado por la empresa para manutención. -/
  manutencionDiaria : Centimos := 0
  /-- Importe de la estancia justificado con factura, si lo hay. -/
  estanciaJustificada : Option Centimos := none
  /-- El perceptor conduce vehículos de transporte de mercancías por carretera. -/
  esConductorDeTransporteDeMercancias : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 9.A.3] Manutención percibida del pagador. -/
def AsignacionDeDieta.manutencionPercibida (a : AsignacionDeDieta) : Centimos :=
  a.dias * a.manutencionDiaria

/-- [RIRPF 9.A.3.a)] Límite de manutención que corresponde a los días de desplazamiento. -/
def AsignacionDeDieta.limiteDeManutencion (a : AsignacionDeDieta) : Centimos :=
  a.dias * a.desp.limiteManutencionDiaria

/-- [RIRPF 9.A.3.a).1.º] Estancia percibida: la justificada o, si no se justifica, la cuantía diaria que
el precepto exceptúa al conductor de transporte de mercancías por carretera. No depende de la pernocta:
lo que el pagador satisface por estancia se percibe siempre, y sin pernocta queda íntegramente sujeto. -/
def AsignacionDeDieta.estanciaPercibida (a : AsignacionDeDieta) : Centimos :=
  estanciaPercibidaEnElDesplazamiento a.desp.ambito a.dias a.esConductorDeTransporteDeMercancias
    a.estanciaJustificada

/-- [RIRPF 9.A.3] Importe total percibido por manutención y estancia. -/
def AsignacionDeDieta.importePercibido (a : AsignacionDeDieta) : Centimos :=
  a.manutencionPercibida + a.estanciaPercibida

/-- [RIRPF 9.A.3] Lo que cumple los presupuestos del precepto y no supera los límites diarios queda
exceptuado; lo demás está sujeto a gravamen. La estancia solo se exceptúa con pernocta, porque el
número 1.º del art. 9.A.3.a) es el que la regula. -/
def AsignacionDeDieta.exceptuada (a : AsignacionDeDieta) : Centimos :=
  if a.desp.enMunicipioDistinto && !a.desp.excedeLaPermanencia then
    minCentimos a.manutencionPercibida a.limiteDeManutencion +
      estanciaExceptuada a.desp.ambito a.dias a.desp.pernocta a.esConductorDeTransporteDeMercancias
        a.estanciaJustificada
  else 0

/-- [RIRPF 9.A.6] Parte de la dieta sujeta a gravamen. -/
def AsignacionDeDieta.sujetaAGravamen (a : AsignacionDeDieta) : Centimos :=
  a.importePercibido - a.exceptuada

/-- [RIRPF 9.A.3] Dieta de tres días en España sin pernocta, 30 euros diarios de manutención. -/
def dietaSinPernocta : AsignacionDeDieta where
  dias := 3
  manutencionDiaria := euros 30

example : dietaSinPernocta.limiteDeManutencion = 8001 := by decide
example : dietaSinPernocta.exceptuada = 8001 := by decide
example : dietaSinPernocta.sujetaAGravamen = 999 := by decide

/-- [RIRPF 9.A.3] La misma dieta con pernocta queda íntegramente exceptuada. -/
example : ({ dietaSinPernocta with desp.pernocta := true }).exceptuada = euros 90 := by decide
example : ({ dietaSinPernocta with desp.pernocta := true }).sujetaAGravamen = 0 := by decide

/-- [RIRPF 9.A.3] La misma dieta al extranjero sin pernocta queda íntegramente exceptuada: el límite
diario de 48,08 euros cubre los 30 euros asignados. -/
example : ({ dietaSinPernocta with desp.ambito := .extranjero }).exceptuada = euros 90 := by decide
example : ({ dietaSinPernocta with desp.ambito := .extranjero }).sujetaAGravamen = 0 := by decide

/-- [RIRPF 9.A.3] Diez meses de permanencia convierten en gravable toda la dieta. -/
example : ({ dietaSinPernocta with desp.mesesDePermanencia := 10 }).exceptuada = 0 := by decide
example : ({ dietaSinPernocta with desp.mesesDePermanencia := 10 }).sujetaAGravamen = euros 90 := by
  decide

/-- [RIRPF 9.A.3] [RIRPF 9.A.4] Sin municipio distinto del de residencia no hay dieta exceptuada,
tampoco para el trabajador de un centro de trabajo móvil. -/
theorem sin_municipio_distinto_no_hay_dieta (a : AsignacionDeDieta)
    (h : a.desp.municipioDistintoDelDeResidencia = false) : a.exceptuada = 0 := by
  unfold AsignacionDeDieta.exceptuada
  simp [Desplazamiento.enMunicipioDistinto, Desplazamiento.aplicaElRegimenDeCentroMovil, h]

/-- [RIRPF 9.A.4] Dieta de tres días, con 30 euros diarios de manutención, del trabajador de un centro
de trabajo móvil o itinerante desplazado a un municipio que es su lugar de trabajo habitual pero no su
residencia habitual. -/
def dietaDelCentroMovil : AsignacionDeDieta where
  dias := 3
  manutencionDiaria := euros 30
  desp := { desplazamientoBase with centroDeTrabajoMovil := true, municipioDistintoDelTrabajoHabitual := false }

/-- [RIRPF 9.A.4] El trabajador de un centro de trabajo móvil o itinerante exceptúa la dieta aunque el
municipio del desplazamiento coincida con el lugar de trabajo habitual, con tal de que sea distinto del
de su residencia habitual: los 80,01 euros del límite sin pernocta. -/
example : dietaDelCentroMovil.exceptuada = eurosC 80 1 := by decide

/-- [RIRPF 9.A.4] El centro de trabajo móvil no dispensa del requisito de que el municipio sea distinto
del de residencia habitual. -/
example :
    ({ dietaDelCentroMovil with desp.municipioDistintoDelDeResidencia := false }).exceptuada = 0 := by
  decide

/-- [RIRPF 9.A.3.a).1.º] La estancia exceptuada nunca supera la estancia percibida: sin pernocta vale
cero y con pernocta es lo justificado o la cuantía diaria del conductor. -/
theorem la_estancia_exceptuada_no_supera_la_percibida (a : Ambito) (dias : Nat) (pernocta conductor :
    Bool) (justificada : Option Centimos) :
    estanciaExceptuada a dias pernocta conductor justificada ≤
      estanciaPercibidaEnElDesplazamiento a dias conductor justificada := by
  unfold estanciaExceptuada estanciaPercibidaEnElDesplazamiento
  cases justificada with
  | some i => cases pernocta <;> simp
  | none => cases pernocta with
    | false => simp
    | true => cases conductor <;> simp

/-- [RIRPF 9.A.3] Dieta de tres días sin pernocta, con 60 euros diarios de manutención y 45 euros de
estancia justificada. -/
def dietaConEstanciaJustificada : AsignacionDeDieta where
  dias := 3
  manutencionDiaria := euros 60
  estanciaJustificada := some (euros 45)

/-- [RIRPF 9.A.3.a).2.º] Sin pernocta la estancia percibida está íntegramente sujeta a gravamen: de los
225 euros percibidos solo se exceptúan los 80,01 de manutención y quedan sujetos 144,99. -/
example : dietaConEstanciaJustificada.exceptuada = eurosC 80 1 := by decide
example : dietaConEstanciaJustificada.sujetaAGravamen = eurosC 144 99 := by decide

/-- [RIRPF 9.A.3.a).1.º] Con pernocta la estancia justificada se exceptúa y solo quedan sujetos los 19,98
euros en que la manutención (60 × 3 = 180) excede del límite (53,34 × 3 = 160,02). -/
example :
    ({ dietaConEstanciaJustificada with desp.pernocta := true }).sujetaAGravamen = eurosC 19 98 := by
  decide

/-- [RIRPF 9.A.3] La dieta exceptuada nunca supera lo percibido. -/
theorem la_dieta_exceptuada_no_supera_lo_percibido (a : AsignacionDeDieta) :
    a.exceptuada ≤ a.importePercibido := by
  unfold AsignacionDeDieta.exceptuada AsignacionDeDieta.importePercibido
    AsignacionDeDieta.estanciaPercibida
  split
  · exact Nat.add_le_add (minCentimos_le_izquierda a.manutencionPercibida a.limiteDeManutencion)
      (la_estancia_exceptuada_no_supera_la_percibida _ _ _ _ _)
  · exact Nat.zero_le _

/-- [RIRPF 9.A.2.b)] Con la cuantía vigente por kilómetro nunca se exceptúa menos que con la cuantía
que figura en el texto del Reglamento. -/
theorem la_cuantia_vigente_no_es_menor (km : Nat) :
    km * eurosPorKilometroReglamento ≤ km * eurosPorKilometroVigente :=
  Nat.mul_le_mul_left km
    (show eurosPorKilometroReglamento ≤ eurosPorKilometroVigente from by decide)

example :
    ({ desplazamientoBase with centroDeTrabajoMovil := true }).aplicaElRegimenDeCentroMovil = true := by
  decide
example :
    ({ desplazamientoBase with centroDeTrabajoMovil := true, municipioDistintoDelDeResidencia := false
      }).aplicaElRegimenDeCentroMovil = false := by decide

/-- [RIRPF 9.A.4] En un centro de trabajo itinerante, el desplazamiento dentro del municipio de
residencia del trabajador no goza del régimen de dietas. -/
theorem centro_movil_sin_municipio_distinto (d : Desplazamiento)
    (h : d.municipioDistintoDelDeResidencia = false) : d.aplicaElRegimenDeCentroMovil = false := by
  unfold Desplazamiento.aplicaElRegimenDeCentroMovil
  simp [h]

/-- [RIRPF 9.A.3.b)] Destino en el extranjero cuyo exceso sobre las retribuciones que se obtendrían en
España queda exceptuado, sin que el Reglamento fije los módulos ni las equiparaciones. -/
structure DestinoEnElExtranjero where
  /-- Retribuciones totales que se obtendrían de estar destinado en España. -/
  retribucionesEnEspana : Centimos := 0
  /-- Retribuciones totales percibidas por el destino en el extranjero. -/
  retribucionesEnElExtranjero : Centimos := 0
  /-- El perceptor se acoge a la exención de trabajos realizados en el extranjero del art. 6. -/
  seAcogeALaExencionDelArticuloSeis : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 9.A.3.b)] Exceso exceptuado de los perceptores con destino en el extranjero. Es
incompatible con la exención del art. 6 del Reglamento. -/
def DestinoEnElExtranjero.excesoExceptuado (d : DestinoEnElExtranjero) : Centimos :=
  if d.seAcogeALaExencionDelArticuloSeis then 0
  else d.retribucionesEnElExtranjero - d.retribucionesEnEspana

example :
    (DestinoEnElExtranjero.mk (euros 50000) (euros 80000) false).excesoExceptuado = euros 30000 := by
  decide
example :
    (DestinoEnElExtranjero.mk (euros 50000) (euros 80000) true).excesoExceptuado = 0 := by
  decide
example :
    (DestinoEnElExtranjero.mk (euros 80000) (euros 50000) false).excesoExceptuado = 0 := by decide

/-- [RIRPF 9.A.3.b] La exención del art. 6 y el régimen de excesos son incompatibles: acogerse a
aquella deja el exceso íntegramente sujeto. -/
theorem la_exencion_del_articulo_seis_excluye_el_exceso (d : DestinoEnElExtranjero)
    (h : d.seAcogeALaExencionDelArticuloSeis = true) : d.excesoExceptuado = 0 := by
  unfold DestinoEnElExtranjero.excesoExceptuado
  simp [h]

/-- [RIRPF 9.A.3.b] Sin exceso sobre las retribuciones españolas no hay dieta exceptuada. -/
theorem sin_exceso_sobre_las_retribuciones_espanolas (d : DestinoEnElExtranjero)
    (h : d.retribucionesEnElExtranjero ≤ d.retribucionesEnEspana) : d.excesoExceptuado = 0 := by
  unfold DestinoEnElExtranjero.excesoExceptuado
  by_cases hc : d.seAcogeALaExencionDelArticuloSeis = true
  · simp [hc]
  · simp [hc, Nat.sub_eq_zero_of_le h]

/-- [RIRPF 9.B.1] Minoración de los ingresos de los contribuyentes con relaciones laborales especiales
de carácter dependiente cuyos gastos no les son resarcidos específicamente por la empresa. -/
structure RelacionLaboralEspecial where
  /-- Los gastos de locomoción y manutención no son resarcidos específicamente por la empresa. -/
  sinResarcimientoEspecifico : Bool := true
  /-- Se justifica la realidad de los desplazamientos. -/
  seJustificanLosDesplazamientos : Bool := true
  /-- Los gastos de estancia están resarcidos por la empresa, como exige el precepto. -/
  estanciaResarcidaPorLaEmpresa : Bool := true
  /-- Días de desplazamiento. -/
  dias : Nat := 0
  /-- Territorio del desplazamiento. -/
  ambito : Ambito := .espana
  /-- Kilómetros recorridos. -/
  kilometros : Nat := 0
  deriving Repr, DecidableEq

/-- [RIRPF 9.B.1.b)] Minoración por gastos de manutención: 26,67 euros diarios en España y 48,08 en el
extranjero, con independencia de que se pernocte. -/
def RelacionLaboralEspecial.minoracionPorManutencion (r : RelacionLaboralEspecial) : Centimos :=
  r.dias * manutencionDiariaExceptuada r.ambito false

/-- [RIRPF 9.B.1] Minoración de los ingresos por locomoción y manutención de las relaciones laborales
especiales de carácter dependiente. -/
def RelacionLaboralEspecial.minoracion (r : RelacionLaboralEspecial) (c : Criterios := {}) :
    Centimos :=
  if r.sinResarcimientoEspecifico && r.seJustificanLosDesplazamientos &&
      r.estanciaResarcidaPorLaEmpresa then
    r.kilometros * eurosPorKilometro c + r.minoracionPorManutencion
  else 0

example :
    (RelacionLaboralEspecial.mk true true true 3 .espana 200).minoracion = 13201 := by decide
example :
    (RelacionLaboralEspecial.mk true true true 3 .extranjero 200).minoracion = 19624 := by decide
example :
    (RelacionLaboralEspecial.mk true true true 3 .espana 200).minoracion
        { aplicaLaRevisionDeDietas := false } = 11801 := by decide

/-- [RIRPF 9.B.1] La estancia no resarcida por la empresa impide la minoración: el precepto la exige
resarcida en todo caso. -/
theorem sin_estancia_resarcida_no_hay_minoracion (r : RelacionLaboralEspecial) (c : Criterios)
    (h : r.estanciaResarcidaPorLaEmpresa = false) : r.minoracion c = 0 := by
  unfold RelacionLaboralEspecial.minoracion
  simp [h]

/-- [RIRPF 9.B.1] Sin justificar los desplazamientos no hay minoración alguna. -/
theorem sin_justificar_no_hay_minoracion (r : RelacionLaboralEspecial) (c : Criterios)
    (h : r.seJustificanLosDesplazamientos = false) : r.minoracion c = 0 := by
  unfold RelacionLaboralEspecial.minoracion
  simp [h]

/-- [RIRPF 9.B.1.b)] La manutención de la relación laboral especial se mide siempre con las cuantías
sin pernocta, de modo que pernoctar no eleva la minoración. -/
theorem la_manutencion_especial_usa_la_cuantia_sin_pernocta (r : RelacionLaboralEspecial) :
    r.minoracionPorManutencion = r.dias * manutencionDiariaExceptuada r.ambito false := rfl

/-- [RIRPF 9.B.1.a)] Sin días de manutención, la minoración de la relación laboral especial es
exactamente el importe de los kilómetros. -/
theorem minoracion_sin_dias_es_el_kilometraje (r : RelacionLaboralEspecial) (c : Criterios)
    (h : r.sinResarcimientoEspecifico = true) (hj : r.seJustificanLosDesplazamientos = true)
    (he : r.estanciaResarcidaPorLaEmpresa = true) (hd : r.dias = 0) :
    r.minoracion c = r.kilometros * eurosPorKilometro c := by
  unfold RelacionLaboralEspecial.minoracion RelacionLaboralEspecial.minoracionPorManutencion
  simp [hd, h, hj, he]

/-- [RIRPF 9.B.2] Traslado de puesto de trabajo a municipio distinto. -/
structure TrasladoDePuesto where
  /-- El traslado es a un municipio distinto. -/
  municipioDistinto : Bool := true
  /-- El traslado exige el cambio de residencia. -/
  exigeCambioDeResidencia : Bool := true
  /-- El importe corresponde exclusivamente a locomoción y manutención del contribuyente y de sus
  familiares durante el traslado y al traslado de mobiliario y enseres. -/
  soloGastosDelTraslado : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 9.B.2] Las cantidades abonadas con motivo del traslado de puesto de trabajo están
exceptuadas de gravamen si el traslado exige el cambio de residencia y se limitan a esos gastos. -/
def TrasladoDePuesto.exceptuado (t : TrasladoDePuesto) : Bool :=
  t.municipioDistinto && t.exigeCambioDeResidencia && t.soloGastosDelTraslado

example : (TrasladoDePuesto.mk true true true).exceptuado = true := by decide
example : (TrasladoDePuesto.mk true false true).exceptuado = false := by decide
example : (TrasladoDePuesto.mk true true false).exceptuado = false := by decide

/-- [RIRPF 9.B.2] Sin cambio de residencia el traslado no queda exceptuado. -/
theorem sin_cambio_de_residencia_no_hay_excepcion (t : TrasladoDePuesto)
    (h : t.exigeCambioDeResidencia = false) : t.exceptuado = false := by
  unfold TrasladoDePuesto.exceptuado
  simp [h]

/-- [RIRPF 9.B.3] Perceptores cuyas dietas están exceptuadas por normas propias: candidatos a jurado,
jurados titulares y suplentes y miembros de las mesas electorales. -/
inductive PerceptorDeDietaPropia where
  /-- Candidato a jurado. -/
  | candidatoAJurado
  /-- Jurado titular. -/
  | juradoTitular
  /-- Jurado suplente. -/
  | juradoSuplente
  /-- Miembro de una mesa electoral. -/
  | miembroDeMesaElectoral
  /-- Cualquier otro perceptor. -/
  | otro
  deriving Repr, DecidableEq

/-- [RIRPF 9.B.3] Dieta exceptuada por el régimen retributivo del jurado o de las mesas electorales. -/
def PerceptorDeDietaPropia.exceptuada : PerceptorDeDietaPropia → Bool
  | .candidatoAJurado => true
  | .juradoTitular => true
  | .juradoSuplente => true
  | .miembroDeMesaElectoral => true
  | .otro => false

example : PerceptorDeDietaPropia.juradoSuplente.exceptuada = true := by decide
example : PerceptorDeDietaPropia.otro.exceptuada = false := by decide

/-- [RIRPF 9.B.3] La lista legal de perceptores con dieta propia es cerrada: ningún otro queda
exceptuado por este apartado. -/
theorem solo_los_perceptores_del_apartado_3B (p : PerceptorDeDietaPropia) (h : p ≠ .otro) :
    p.exceptuada = true := by
  cases p <;> simp_all [PerceptorDeDietaPropia.exceptuada]

/-! ## Artículo 14: gastos de amortización de los rendimientos del capital inmobiliario -/

/-- [RIRPF 14.2.a)] Porcentaje anual máximo de amortización de los inmuebles: 3 por ciento. -/
def porcentajeAmortizacionInmueble : PuntosBasicos := 300

/-- [RIRPF 14.1] Inmueble cedido y demás bienes cedidos con él, con los datos que fijan su
amortización. -/
structure InmuebleCedido where
  /-- Coste de adquisición satisfecho. -/
  costeDeAdquisicion : Centimos := 0
  /-- Valor catastral del inmueble. -/
  valorCatastral : Centimos := 0
  /-- Se conoce el valor del suelo incluido en el coste de adquisición. -/
  seConoceElValorDelSuelo : Bool := true
  /-- Valor del suelo incluido en el coste de adquisición. -/
  sueloEnElCoste : Centimos := 0
  /-- Valor catastral del suelo, que se excluye del valor catastral y sirve para prorratear el suelo del
  coste cuando no se conoce. -/
  valorCatastralDelSuelo : Centimos := 0
  /-- Valor catastral de la construcción, para el prorrateo del suelo del coste. -/
  valorCatastralDeLaConstruccion : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 14.2.a), párrafo 2] Suelo desconocido: se calcula prorrateando el coste de adquisición
satisfecho entre los valores catastrales del suelo y de la construcción de cada año. -/
def InmuebleCedido.sueloProrrateado (i : InmuebleCedido) : Centimos :=
  i.costeDeAdquisicion * i.valorCatastralDelSuelo /
    (i.valorCatastralDelSuelo + i.valorCatastralDeLaConstruccion)

/-- [RIRPF 14.2.a)] Valor del suelo incluido en el coste de adquisición que se excluye del cómputo: el
conocido o, en su defecto, el prorrateado entre los valores catastrales. -/
def InmuebleCedido.sueloDelCoste (i : InmuebleCedido) : Centimos :=
  if i.seConoceElValorDelSuelo then i.sueloEnElCoste else i.sueloProrrateado

/-- [RIRPF 14.2.a)] Coste de adquisición satisfecho sin incluir en el cómputo el valor del suelo. -/
def InmuebleCedido.costeSinElSuelo (i : InmuebleCedido) : Centimos :=
  i.costeDeAdquisicion - i.sueloDelCoste

/-- [RIRPF 14.2.a)] Valor catastral sin incluir en el cómputo el valor catastral del suelo: cada una de
las dos magnitudes que se comparan excluye su propio suelo, porque el precepto excluye «el del suelo»
del cómputo del mayor de los dos valores. -/
def InmuebleCedido.valorCatastralSinElSuelo (i : InmuebleCedido) : Centimos :=
  i.valorCatastral - i.valorCatastralDelSuelo

/-- [RIRPF 14.2.a)] Base de la amortización del inmueble: el mayor entre el coste de adquisición
satisfecho y el valor catastral, excluido de cada uno de ellos el valor del suelo que le corresponde
(el que se conoce o el prorrateado para el coste, y el valor catastral del suelo para el catastral). -/
def InmuebleCedido.baseDeAmortizacion (i : InmuebleCedido) : Centimos :=
  maxCentimos i.costeSinElSuelo i.valorCatastralSinElSuelo

/-- [RIRPF 14.2.a)] Amortización anual máxima del inmueble: el 3 por ciento de la base. -/
def InmuebleCedido.amortizacion (i : InmuebleCedido) : Centimos :=
  aplicarPB i.baseDeAmortizacion porcentajeAmortizacionInmueble

/-- [RIRPF 14.2.a), párrafo 2] El suelo desconocido se prorratea entre los valores catastrales. -/
theorem el_suelo_prorrateado_no_supera_el_coste (i : InmuebleCedido) :
    i.sueloProrrateado ≤ i.costeDeAdquisicion := by
  unfold InmuebleCedido.sueloProrrateado
  apply Nat.div_le_of_le_mul
  calc i.costeDeAdquisicion * i.valorCatastralDelSuelo
      ≤ i.costeDeAdquisicion * (i.valorCatastralDelSuelo + i.valorCatastralDeLaConstruccion) :=
        Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
    _ = (i.valorCatastralDelSuelo + i.valorCatastralDeLaConstruccion) * i.costeDeAdquisicion :=
        Nat.mul_comm _ _

/-- [RIRPF 14.2.a)] El suelo conocido del coste se descuenta sin prorrateo. -/
example :
    ({ costeDeAdquisicion := euros 200000, valorCatastral := euros 100000
       sueloEnElCoste := euros 80000 : InmuebleCedido }).sueloDelCoste = euros 80000 := by decide

/-- [RIRPF 14.2.a)] Inmueble de 200.000 euros de coste y 100.000 de valor catastral (20.000 de suelo y
80.000 de construcción), con 80.000 euros de suelo conocido en el coste. -/
def inmuebleConSueloConocido : InmuebleCedido where
  costeDeAdquisicion := euros 200000
  valorCatastral := euros 100000
  sueloEnElCoste := euros 80000
  valorCatastralDelSuelo := euros 20000
  valorCatastralDeLaConstruccion := euros 80000

example : inmuebleConSueloConocido.costeSinElSuelo = euros 120000 := by decide
example : inmuebleConSueloConocido.valorCatastralSinElSuelo = euros 80000 := by decide
example : inmuebleConSueloConocido.baseDeAmortizacion = euros 120000 := by decide
example : inmuebleConSueloConocido.amortizacion = euros 3600 := by decide

/-- [RIRPF 14.2.a)] Inmueble con suelo desconocido: coste de 300.000 euros y valor catastral de
400.000, con 40.000 de suelo y 360.000 de construcción. El suelo del coste se prorratea en
300.000 × 40.000 / 400.000 = 30.000 euros. -/
def inmuebleConSueloDesconocido : InmuebleCedido where
  costeDeAdquisicion := euros 300000
  valorCatastral := euros 400000
  seConoceElValorDelSuelo := false
  valorCatastralDelSuelo := euros 40000
  valorCatastralDeLaConstruccion := euros 360000

example : inmuebleConSueloDesconocido.sueloProrrateado = euros 30000 := by decide
example : inmuebleConSueloDesconocido.sueloDelCoste = euros 30000 := by decide
example : inmuebleConSueloDesconocido.costeSinElSuelo = euros 270000 := by decide
example : inmuebleConSueloDesconocido.valorCatastralSinElSuelo = euros 360000 := by decide
example : inmuebleConSueloDesconocido.baseDeAmortizacion = euros 360000 := by decide
example : inmuebleConSueloDesconocido.amortizacion = euros 10800 := by decide

/-- [RIRPF 14.2.a)] Inmueble de 500.000 euros de coste, con 100.000 de suelo conocido, y valor
catastral de 400.000 (40.000 de suelo y 360.000 de construcción). -/
def inmuebleConSueloConocidoYCatastralMenor : InmuebleCedido where
  costeDeAdquisicion := euros 500000
  valorCatastral := euros 400000
  sueloEnElCoste := euros 100000
  valorCatastralDelSuelo := euros 40000
  valorCatastralDeLaConstruccion := euros 360000

/-- [RIRPF 14.2.a)] Cada magnitud descuenta su propio suelo: la base es el mayor entre 400.000 (coste sin
suelo) y 360.000 (catastral sin suelo), y no el coste menos el suelo catastral ni el catastral íntegro. -/
example : inmuebleConSueloConocidoYCatastralMenor.costeSinElSuelo = euros 400000 := by decide
example : inmuebleConSueloConocidoYCatastralMenor.valorCatastralSinElSuelo = euros 360000 := by decide
example : inmuebleConSueloConocidoYCatastralMenor.baseDeAmortizacion = euros 400000 := by decide
example : inmuebleConSueloConocidoYCatastralMenor.amortizacion = euros 12000 := by decide

/-- [RIRPF 14.2.a)] Inmueble en el que el valor catastral sin suelo (200.000 − 50.000 = 150.000) supera al
coste sin el suyo (200.000 − 80.000 = 120.000), de modo que manda la magnitud catastral. -/
def inmuebleConElCatastralQueManda : InmuebleCedido where
  costeDeAdquisicion := euros 200000
  valorCatastral := euros 200000
  sueloEnElCoste := euros 80000
  valorCatastralDelSuelo := euros 50000
  valorCatastralDeLaConstruccion := euros 150000

/-- [RIRPF 14.2.a)] La base es el mayor de los dos valores sin suelo: 150.000 euros y 4.500 de
amortización. -/
example : inmuebleConElCatastralQueManda.baseDeAmortizacion = euros 150000 := by decide
example : inmuebleConElCatastralQueManda.amortizacion = euros 4500 := by decide

/-- [RIRPF 14.2.a)] La amortización anual del inmueble nunca supera el 3 por ciento del mayor entre el
coste de adquisición y el valor catastral, porque de los dos se descuenta el suelo. -/
theorem la_amortizacion_no_supera_el_tres_por_ciento_del_mayor_valor (i : InmuebleCedido) :
    i.amortizacion ≤
      aplicarPB (maxCentimos i.costeDeAdquisicion i.valorCatastral) porcentajeAmortizacionInmueble := by
  unfold InmuebleCedido.amortizacion
  apply aplicarPB_monotona
  unfold InmuebleCedido.baseDeAmortizacion InmuebleCedido.costeSinElSuelo
    InmuebleCedido.valorCatastralSinElSuelo
  exact maxCentimos_le
    (Nat.le_trans (Nat.sub_le _ _) (le_maxCentimos_izquierda _ _))
    (Nat.le_trans (Nat.sub_le _ _) (le_maxCentimos_derecha _ _))

/-- [RIRPF 14.2.b)] Amortización de los bienes de naturaleza mobiliaria cedidos con el inmueble: los
coeficientes de la tabla de amortización simplificada del art. 30.1.ª aplicados al coste de
adquisición satisfecho. -/
def amortizacionDeMobiliario (costeDeAdquisicion : Centimos) (coeficiente : PuntosBasicos) :
    Centimos :=
  aplicarPB costeDeAdquisicion coeficiente

example : amortizacionDeMobiliario (euros 3000) 2500 = euros 750 := by decide
example : amortizacionDeMobiliario (euros 3000) 1000 = euros 300 := by decide

/-- [RIRPF 14.2.b)] Un coeficiente del 0 por ciento no permite amortizar nada. -/
theorem coeficiente_nulo_no_amortiza (coste : Centimos) :
    amortizacionDeMobiliario coste 0 = 0 := by
  unfold amortizacionDeMobiliario
  simp [aplicarPB]

/-- [RIRPF 14.3.a)] Derecho o facultad de uso o disfrute con plazo de duración determinado: el coste de
adquisición dividido entre los años de duración. -/
def amortizacionDeDerechoConPlazo (costeDeAdquisicion aniosDeDuracion : Nat) : Centimos :=
  if aniosDeDuracion = 0 then 0 else costeDeAdquisicion / aniosDeDuracion

/-- [RIRPF 14.3.b)] Derecho o facultad vitalicio: el 3 por ciento del coste de adquisición. -/
def porcentajeAmortizacionDerechoVitalicio : PuntosBasicos := 300

/-- [RIRPF 14.3.b)] Amortización anual del derecho vitalicio. -/
def amortizacionDeDerechoVitalicio (costeDeAdquisicion : Centimos) : Centimos :=
  aplicarPB costeDeAdquisicion porcentajeAmortizacionDerechoVitalicio

/-- [RIRPF 14.3] Amortización del derecho de uso o disfrute, con el límite de los rendimientos íntegros
de cada derecho. -/
def amortizacionDeDerecho (costeDeAdquisicion rendimientosIntegrosDelDerecho : Centimos)
    (duracion : Option Nat) : Centimos :=
  minCentimos
    (match duracion with
     | some anios => amortizacionDeDerechoConPlazo costeDeAdquisicion anios
     | none => amortizacionDeDerechoVitalicio costeDeAdquisicion)
    rendimientosIntegrosDelDerecho

example : amortizacionDeDerecho (euros 100000) (euros 25000) (some 10) = euros 10000 := by decide
example : amortizacionDeDerecho (euros 100000) (euros 25000) none = euros 3000 := by decide
example : amortizacionDeDerecho (euros 100000) (euros 2500) (some 10) = euros 2500 := by decide
example : amortizacionDeDerecho (euros 100000) (euros 25000) (some 0) = 0 := by decide

/-- [RIRPF 14.3] La amortización del derecho nunca supera los rendimientos íntegros del derecho. -/
theorem la_amortizacion_del_derecho_no_supera_sus_rendimientos
    (costeDeAdquisicion rendimientosIntegrosDelDerecho : Centimos) (duracion : Option Nat) :
    amortizacionDeDerecho costeDeAdquisicion rendimientosIntegrosDelDerecho duracion ≤
      rendimientosIntegrosDelDerecho := by
  unfold amortizacionDeDerecho
  exact minCentimos_le_derecha _ _

/-- [RIRPF 14.3.b)] Un derecho vitalicio de 100.000 euros se amortiza a razón de 3.000 euros al año. -/
theorem el_derecho_vitalicio_se_amortiza_al_tres_por_ciento (coste : Centimos) :
    amortizacionDeDerechoVitalicio coste = aplicarPB coste 300 := rfl

/-- [RIRPF 14.3.a)] Sin años de duración no hay cuota de amortización del derecho. -/
theorem derecho_sin_duracion_no_amortiza (coste : Centimos) :
    amortizacionDeDerechoConPlazo coste 0 = 0 := by
  unfold amortizacionDeDerechoConPlazo
  simp

/-! ## Artículo 30: rendimiento neto en la estimación directa simplificada -/

/-- [RIRPF 30.1.ª] Amortización lineal del inmovilizado material: el coste de adquisición repartido
entre los años de vida útil de la tabla de amortización simplificada. -/
def amortizacionLineal (costeDeAdquisicion aniosDeVidaUtil : Nat) : Centimos :=
  if aniosDeVidaUtil = 0 then 0 else costeDeAdquisicion / aniosDeVidaUtil

example : amortizacionLineal (euros 6000) 6 = euros 1000 := by decide
example : amortizacionLineal (euros 6000) 4 = euros 1500 := by decide
example : amortizacionLineal (euros 6000) 0 = 0 := by decide

/-- [RIRPF 30.1.ª] La amortización lineal nunca supera el coste del elemento. -/
theorem la_amortizacion_lineal_no_supera_el_coste (costeDeAdquisicion aniosDeVidaUtil : Nat) :
    amortizacionLineal costeDeAdquisicion aniosDeVidaUtil ≤ costeDeAdquisicion := by
  unfold amortizacionLineal
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_self _ _

/-- [RIRPF 30.2.ª] Porcentaje de los gastos de difícil justificación sobre el rendimiento neto,
excluido este concepto: 5 por ciento. -/
def porcentajeGastosDificilJustificacion : PuntosBasicos := 500

/-- [RIRPF 30.2.ª] Cuantía máxima anual del conjunto de provisiones deducibles y gastos de difícil
justificación: 2.000 euros. -/
def limiteGastosDificilJustificacion : Centimos := euros 2000

/-- [RIRPF 30.2.ª] Provisiones deducibles y gastos de difícil justificación: el 5 por ciento del
rendimiento neto excluido este concepto, con el tope de 2.000 euros anuales, sin que proceda cuando el
contribuyente opta por la reducción del art. 26.1. -/
def gastosDeDificilJustificacion (rendimientoNetoExcluidoElConcepto : Centimos)
    (optaPorLaReduccionDelArticulo26Uno : Bool := false) : Centimos :=
  if optaPorLaReduccionDelArticulo26Uno then 0
  else
    minCentimos
      (aplicarPB rendimientoNetoExcluidoElConcepto porcentajeGastosDificilJustificacion)
      limiteGastosDificilJustificacion

example : gastosDeDificilJustificacion (euros 20000) = euros 1000 := by decide
example : gastosDeDificilJustificacion (euros 40000) = euros 2000 := by decide
example : gastosDeDificilJustificacion (euros 80000) = euros 2000 := by decide
example : gastosDeDificilJustificacion (euros 39999) = 199995 := by decide
example : gastosDeDificilJustificacion 3999999 = 199999 := by decide
example : gastosDeDificilJustificacion 0 = 0 := by decide
example : gastosDeDificilJustificacion (euros 40000) true = 0 := by decide

/-- [RIRPF 30.2.ª] Los gastos de difícil justificación nunca superan los 2.000 euros anuales. -/
theorem gastos_de_dificil_justificacion_le_tope (rendimientoNetoExcluidoElConcepto : Centimos)
    (optaPorLaReduccionDelArticulo26Uno : Bool) :
    gastosDeDificilJustificacion rendimientoNetoExcluidoElConcepto optaPorLaReduccionDelArticulo26Uno
      ≤ limiteGastosDificilJustificacion := by
  unfold gastosDeDificilJustificacion
  split
  · exact Nat.zero_le _
  · exact minCentimos_le_derecha _ _

/-- [RIRPF 30.2.ª] El tope de 2.000 euros se alcanza ya con un rendimiento neto de 40.000 euros. -/
theorem el_tope_se_alcanza_a_partir_de_cuarenta_mil :
    gastosDeDificilJustificacion (euros 40000) = limiteGastosDificilJustificacion := by
  unfold gastosDeDificilJustificacion limiteGastosDificilJustificacion
  decide

/-- [RIRPF 30.2.ª] Con rendimiento neto cero no hay gasto de difícil justificación. -/
theorem sin_rendimiento_no_hay_gasto (b : Bool) : gastosDeDificilJustificacion 0 b = 0 := by
  unfold gastosDeDificilJustificacion
  split
  · rfl
  · simp [minCentimos, aplicarPB]

/-- [RIRPF 30.2.ª] Optar por la reducción del art. 26.1 excluye el 5 por ciento de gastos de difícil
justificación. -/
theorem la_reduccion_del_26_1_excluye_el_porcentaje (rendimientoNetoExcluidoElConcepto : Centimos) :
    gastosDeDificilJustificacion rendimientoNetoExcluidoElConcepto true = 0 := by
  unfold gastosDeDificilJustificacion
  simp

/-! ## Artículo 41: exención por reinversión en vivienda habitual y en entidades de nueva creación -/

/-- [RIRPF 41.1] Importe total obtenido en la transmisión: el valor de transmisión minorado en el
principal del préstamo que se encuentre pendiente de amortizar en el momento de la transmisión, cuando
se utilizó financiación ajena para adquirir la vivienda transmitida. -/
def importeTotalObtenido (valorDeTransmision principalPendienteDeAmortizar : Centimos) : Centimos :=
  valorDeTransmision - principalPendienteDeAmortizar

/-- [RIRPF 41.1.b)] Porcentaje del coste de las obras de rehabilitación sobre el precio de adquisición o
el valor de mercado: 25 por ciento. -/
def porcentajeDeRehabilitacion : PuntosBasicos := 2500

/-- [RIRPF 41.1.b)] Años inmediatamente anteriores al inicio de las obras en que la vivienda debe haberse
adquirido para que la rehabilitación se compare con el precio de adquisición. -/
def aniosDeAdquisicionPrevia : Nat := 2

example : aniosDeAdquisicionPrevia = 2 := by decide

/-- [RIRPF 41.1.b)] Base de comparación de las obras de rehabilitación: el precio de adquisición si la
vivienda se adquirió en los dos años inmediatamente anteriores al inicio de las obras y, en otro caso,
el valor de mercado, descontada en ambos casos la parte proporcional del suelo. -/
def baseDeComparacionDeLaRehabilitacion (suelo : Centimos) (precioDeAdquisicion : Option Centimos)
    (valorDeMercado : Centimos) : Centimos :=
  match precioDeAdquisicion with
  | some precio => precio - suelo
  | none => valorDeMercado - suelo

/-- [RIRPF 41.1.b)] Se asimilan a la adquisición de vivienda las obras de rehabilitación cuyo coste
global exceda del 25 por ciento de la base de comparación y que tengan por objeto principal su
reconstrucción. -/
def esRehabilitacion (costeGlobalDeLasObras baseDeComparacion : Centimos) : Bool :=
  decide (aplicarPB baseDeComparacion porcentajeDeRehabilitacion < costeGlobalDeLasObras)

/-- [RIRPF 41.1] Se asimila a la adquisición de vivienda la rehabilitación que cumpla la letra a) (obras
subvencionadas en materia de rehabilitación) o la letra b) (reconstrucción cuyo coste excede del 25 por
ciento de la base de comparación). -/
def esRehabilitacionAsimilada (actuacionSubvencionada : Bool) (costeGlobalDeLasObras
    baseDeComparacion : Centimos) : Bool :=
  actuacionSubvencionada || esRehabilitacion costeGlobalDeLasObras baseDeComparacion

example : esRehabilitacionAsimilada false (euros 10000) (euros 100000) = false := by decide
example : esRehabilitacionAsimilada true (euros 10000) (euros 100000) = true := by decide
example : esRehabilitacionAsimilada false (euros 30000) (euros 100000) = true := by decide

/-- [RIRPF 41.1.a)] Una actuación subvencionada en materia de rehabilitación se asimila a la adquisición
aunque las obras no alcancen el 25 por ciento de la letra b). -/
theorem la_actuacion_subvencionada_es_rehabilitacion (coste base : Centimos) :
    esRehabilitacionAsimilada true coste base = true := by
  unfold esRehabilitacionAsimilada
  simp

example : esRehabilitacion (euros 30000) (euros 100000) = true := by decide
example : esRehabilitacion (euros 25000) (euros 100000) = false := by decide

/-- [RIRPF 41.1.b)] El umbral del 25 por ciento se mide sobre el precio de adquisición ya descontado el
suelo: 20.001 euros de obras sobre una base de 80.000 son rehabilitación y 20.000 no. -/
example :
    esRehabilitacion (euros 20001)
      (baseDeComparacionDeLaRehabilitacion (euros 20000) (some (euros 100000)) (euros 120000)) = true := by
  decide
example :
    esRehabilitacion (euros 20000)
      (baseDeComparacionDeLaRehabilitacion (euros 20000) (some (euros 100000)) (euros 120000)) =
        false := by
  decide

/-- [RIRPF 41.1.b)] Sin adquisición en los dos años anteriores se compara con el valor de mercado. -/
theorem sin_adquisicion_previa_se_compara_con_el_valor_de_mercado (suelo valorDeMercado : Centimos) :
    baseDeComparacionDeLaRehabilitacion suelo none valorDeMercado = valorDeMercado - suelo := rfl

/-- [RIRPF 41.3] Meses para reinvertir el importe obtenido en la vivienda habitual: dos años desde la
fecha de transmisión. -/
def mesesParaReinvertirEnViviendaHabitual : Nat := 24

/-- [RIRPF 41.3] Meses para reinvertir el importe obtenido en acciones o participaciones de entidades de
nueva o reciente creación: un año desde la fecha de transmisión. -/
def mesesParaReinvertirEnEntidadesNuevaCreacion : Nat := 12

/-- [RIRPF 41.1] Reinversión del importe obtenido en la transmisión de la vivienda habitual. -/
structure ReinversionEnViviendaHabitual where
  /-- Ganancia patrimonial puesta de manifiesto en la transmisión. -/
  ganancia : Centimos := 0
  /-- Valor de transmisión de la vivienda habitual. -/
  valorDeTransmision : Centimos := 0
  /-- Principal del préstamo pendiente de amortizar con el que se adquirió la vivienda transmitida. -/
  principalPendienteDeAmortizar : Centimos := 0
  /-- Importe reinvertido en la adquisición de la nueva vivienda habitual o en su rehabilitación. -/
  importeReinvertido : Centimos := 0
  /-- Fecha de la transmisión de la vivienda habitual. -/
  fechaDeLaTransmision : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de adquisición o rehabilitación de la nueva vivienda habitual. -/
  fechaDeLaReinversion : Fecha := ⟨2000, 1, 1⟩
  /-- La vivienda transmitida es la vivienda habitual del contribuyente ([RIRPF 41 bis]). -/
  esViviendaHabitual : Bool := true
  /-- La nueva adquisición o rehabilitación es de una vivienda habitual. -/
  laNuevaEsViviendaHabitual : Bool := true
  /-- La venta se efectuó a plazos o con precio aplazado. -/
  ventaAPlazos : Bool := false
  /-- Cada plazo se destina a la reinversión dentro del período impositivo en que se percibe. -/
  cadaPlazoSeDestinaEnSuEjercicio : Bool := false
  /-- [RIRPF 41.3] La reinversión no se realiza en el mismo año de la enajenación. -/
  laReinversionEsEnOtroEjercicio : Bool := false
  /-- [RIRPF 41.3] El contribuyente hace constar en la declaración del ejercicio en que obtiene la
  ganancia su intención de reinvertir en las condiciones y plazos del precepto. -/
  haceConstarLaIntencionDeReinvertir : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 41.1] Importe total obtenido en la transmisión de la vivienda habitual. -/
def ReinversionEnViviendaHabitual.importeTotal (r : ReinversionEnViviendaHabitual) : Centimos :=
  importeTotalObtenido r.valorDeTransmision r.principalPendienteDeAmortizar

/-- [RIRPF 41.4] Parte proporcional de la ganancia que corresponde al importe efectivamente invertido. -/
def gananciaExcluidaProporcional (ganancia importeTotal importeReinvertido : Centimos) : Centimos :=
  if importeTotal = 0 then 0 else ganancia * importeReinvertido / importeTotal

/-- [RIRPF 41.3] La reinversión en la vivienda habitual debe efectuarse en los dos años anteriores o
posteriores a la transmisión. -/
def ReinversionEnViviendaHabitual.cumpleElPlazo (r : ReinversionEnViviendaHabitual) : Prop :=
  dentroDeMesesEnAmbosSentidos r.fechaDeLaTransmision r.fechaDeLaReinversion
    mesesParaReinvertirEnViviendaHabitual

instance (r : ReinversionEnViviendaHabitual) : Decidable r.cumpleElPlazo :=
  inferInstanceAs (Decidable (dentroDeMesesEnAmbosSentidos _ _ _))

/-- [RIRPF 41.1] [RIRPF 41.3] Condiciones de la exención: viviendas habituales, plazo de dos años, destino
de cada plazo dentro del período impositivo en que se percibe en las ventas a plazos y, cuando la
reinversión se hace en otro ejercicio, constancia de la intención de reinvertir en la declaración del
ejercicio de la ganancia. -/
def ReinversionEnViviendaHabitual.condicionesCumplidas (r : ReinversionEnViviendaHabitual) : Bool :=
  decide r.cumpleElPlazo && r.esViviendaHabitual && r.laNuevaEsViviendaHabitual &&
    (!r.ventaAPlazos || r.cadaPlazoSeDestinaEnSuEjercicio) &&
    (!r.laReinversionEsEnOtroEjercicio || r.haceConstarLaIntencionDeReinvertir)

/-- [RIRPF 41.1] [RIRPF 41.4] Ganancia excluida de gravamen por la reinversión en vivienda habitual. -/
def ReinversionEnViviendaHabitual.gananciaExcluida (r : ReinversionEnViviendaHabitual) : Centimos :=
  if r.condicionesCumplidas then
    gananciaExcluidaProporcional r.ganancia r.importeTotal r.importeReinvertido
  else 0

/-- [RIRPF 41.5] Ganancia que se somete a gravamen si se incumplen las condiciones: la parte no exenta,
que se imputa al año de obtención mediante autoliquidación complementaria con intereses de demora. -/
def ReinversionEnViviendaHabitual.gananciaSujetaPorIncumplimiento
    (r : ReinversionEnViviendaHabitual) : Centimos :=
  r.ganancia - r.gananciaExcluida

/-- [RIRPF 41.4] La parte proporcional excluida nunca supera la ganancia obtenida. -/
theorem la_ganancia_excluida_proporcional_no_supera_la_ganancia
    (ganancia importeTotal importeReinvertido : Centimos)
    (h : importeReinvertido ≤ importeTotal) :
    gananciaExcluidaProporcional ganancia importeTotal importeReinvertido ≤ ganancia := by
  unfold gananciaExcluidaProporcional
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    calc ganancia * importeReinvertido ≤ ganancia * importeTotal := Nat.mul_le_mul_left _ h
      _ = importeTotal * ganancia := Nat.mul_comm _ _

/-- [RIRPF 41.4] Reinversión parcial: 20.000 euros de ganancia, venta de 100.000 y 60.000 reinvertidos
un año después. -/
def reinversionParcial : ReinversionEnViviendaHabitual where
  ganancia := euros 20000
  valorDeTransmision := euros 100000
  importeReinvertido := euros 60000
  fechaDeLaTransmision := ⟨2020, 3, 10⟩
  fechaDeLaReinversion := ⟨2021, 3, 10⟩

example : reinversionParcial.cumpleElPlazo := by decide
example : reinversionParcial.gananciaExcluida = euros 12000 := by decide
example : reinversionParcial.gananciaSujetaPorIncumplimiento = euros 8000 := by decide

/-- [RIRPF 41.4] Reinvertir todo el importe obtenido excluye la ganancia íntegra. -/
example : ({ reinversionParcial with importeReinvertido := euros 100000 }).gananciaExcluida =
    euros 20000 := by decide

/-- [RIRPF 41.3] La misma reinversión, hecha al año siguiente y sin hacer constar la intención de
reinvertir en la declaración del ejercicio de la ganancia. -/
def reinversionParcialSinDeclararLaIntencion : ReinversionEnViviendaHabitual :=
  { reinversionParcial with laReinversionEsEnOtroEjercicio := true, haceConstarLaIntencionDeReinvertir := false }

/-- [RIRPF 41.3] Sin la constancia de la intención de reinvertir no se excluye ningún euro. -/
example : reinversionParcialSinDeclararLaIntencion.gananciaExcluida = 0 := by decide
example : reinversionParcialSinDeclararLaIntencion.gananciaSujetaPorIncumplimiento = euros 20000 := by
  decide

/-- [RIRPF 41.3] Con la intención declarada, la reinversión del año siguiente excluye los 12.000 euros. -/
example :
    ({ reinversionParcialSinDeclararLaIntencion with haceConstarLaIntencionDeReinvertir := true
      }).gananciaExcluida = euros 12000 := by decide

/-- [RIRPF 41.3] Fuera del plazo de dos años no hay exclusión alguna. -/
example : ({ reinversionParcial with fechaDeLaReinversion := ⟨2022, 4, 10⟩ }).gananciaExcluida =
    0 := by decide
example :
    ({ reinversionParcial with fechaDeLaReinversion := ⟨2022, 4, 10⟩ }).gananciaSujetaPorIncumplimiento
      = euros 20000 := by decide

/-- [RIRPF 41.1] Con financiación ajena el importe se mide sobre el valor de transmisión minorado en el
préstamo pendiente: 70.000 euros reinvertidos excluyen toda la ganancia de una venta de 100.000 con
30.000 euros de principal vivo. -/
example :
    ({ reinversionParcial with principalPendienteDeAmortizar := euros 30000, importeReinvertido := euros 70000
      }).gananciaExcluida = euros 20000 := by decide

/-- [RIRPF 41.1] La misma reinversión de 70.000 euros sin préstamo pendiente solo excluye el 70 por
ciento de la ganancia. -/
example : ({ reinversionParcial with importeReinvertido := euros 70000 }).gananciaExcluida =
    euros 14000 := by decide

/-- [RIRPF 41.3] Una venta a plazos cuyos plazos no se destinan a la reinversión en el ejercicio en que
se perciben no cumple las condiciones. -/
theorem la_venta_a_plazos_sin_destinar_los_plazos_no_excluye (r : ReinversionEnViviendaHabitual)
    (hv : r.ventaAPlazos = true) (hc : r.cadaPlazoSeDestinaEnSuEjercicio = false) :
    r.condicionesCumplidas = false := by
  unfold ReinversionEnViviendaHabitual.condicionesCumplidas
  simp [hv, hc]

/-- [RIRPF 41.3] Sin plazo no hay exclusión, sea cual sea el importe reinvertido fuera de plazo. -/
theorem sin_plazo_no_hay_exclusion (r : ReinversionEnViviendaHabitual) (h : ¬ r.cumpleElPlazo) :
    r.gananciaExcluida = 0 := by
  unfold ReinversionEnViviendaHabitual.gananciaExcluida
  unfold ReinversionEnViviendaHabitual.condicionesCumplidas
  have hb : decide r.cumpleElPlazo = false := by
    cases hd : decide r.cumpleElPlazo with
    | false => rfl
    | true => exact absurd (of_decide_eq_true hd) h
  simp [hb]

/-- [RIRPF 41.5] El incumplimiento no vuelve a gravar la parte que ya quedó excluida. -/
theorem el_incumplimiento_no_grava_la_parte_excluida (r : ReinversionEnViviendaHabitual)
    (h : r.gananciaExcluida ≤ r.ganancia) :
    r.gananciaSujetaPorIncumplimiento + r.gananciaExcluida = r.ganancia :=
  Nat.sub_add_cancel h

/-- [RIRPF 41.4] La ganancia excluida en vivienda habitual nunca supera la ganancia, cuando el importe
reinvertido no excede del importe total obtenido. -/
theorem la_exclusion_en_vivienda_no_supera_la_ganancia (r : ReinversionEnViviendaHabitual)
    (h : r.importeReinvertido ≤ r.importeTotal) : r.gananciaExcluida ≤ r.ganancia := by
  unfold ReinversionEnViviendaHabitual.gananciaExcluida
  split
  · exact la_ganancia_excluida_proporcional_no_supera_la_ganancia r.ganancia r.importeTotal
      r.importeReinvertido h
  · exact Nat.zero_le _

/-- [RIRPF 41.5] [RIRPF 50] Plazo de presentación de la autoliquidación complementaria: entre la fecha del
incumplimiento o de la disposición anticipada de derechos consolidados y la finalización del plazo
reglamentario de declaración del período impositivo en que se produce. -/
def dentroDelPlazoDeLaComplementaria (fechaDelIncumplimiento fechaDePresentacion finDelPlazo : Fecha) :
    Prop :=
  ordenDeFecha fechaDelIncumplimiento ≤ ordenDeFecha fechaDePresentacion ∧
    ordenDeFecha fechaDePresentacion ≤ ordenDeFecha finDelPlazo

instance (fechaDelIncumplimiento fechaDePresentacion finDelPlazo : Fecha) :
    Decidable (dentroDelPlazoDeLaComplementaria fechaDelIncumplimiento fechaDePresentacion
      finDelPlazo) := by
  unfold dentroDelPlazoDeLaComplementaria
  infer_instance

example :
    dentroDelPlazoDeLaComplementaria ⟨2022, 3, 1⟩ ⟨2022, 5, 20⟩ ⟨2022, 6, 30⟩ := by decide
example : ¬ dentroDelPlazoDeLaComplementaria ⟨2022, 3, 1⟩ ⟨2022, 7, 1⟩ ⟨2022, 6, 30⟩ := by decide
example : ¬ dentroDelPlazoDeLaComplementaria ⟨2022, 3, 1⟩ ⟨2022, 2, 28⟩ ⟨2022, 6, 30⟩ := by decide

/-- [RIRPF 41.5] La complementaria no cabe antes del incumplimiento. -/
theorem antes_del_incumplimiento_no_cabe_la_complementaria
    (fechaDelIncumplimiento fechaDePresentacion finDelPlazo : Fecha)
    (h : ¬ ordenDeFecha fechaDelIncumplimiento ≤ ordenDeFecha fechaDePresentacion) :
    ¬ dentroDelPlazoDeLaComplementaria fechaDelIncumplimiento fechaDePresentacion finDelPlazo := by
  unfold dentroDelPlazoDeLaComplementaria
  intro hc
  exact h hc.1

/-- [RIRPF 41.2] Reinversión del importe obtenido en acciones o participaciones de entidades de nueva o
reciente creación. -/
structure ReinversionEnEntidadesNuevaCreacion where
  /-- Ganancia patrimonial puesta de manifiesto en la transmisión. -/
  ganancia : Centimos := 0
  /-- Importe total obtenido en la transmisión. -/
  importeTotal : Centimos := 0
  /-- Importe reinvertido en la adquisición de acciones o participaciones. -/
  importeReinvertido : Centimos := 0
  /-- Fecha de la transmisión. -/
  fechaDeLaTransmision : Fecha := ⟨2000, 1, 1⟩
  /-- Fecha de la reinversión. -/
  fechaDeLaReinversion : Fecha := ⟨2000, 1, 1⟩
  /-- Las acciones o participaciones adquiridas cumplen los números 2.º, 3.º y 5.º del art. 68.1 de la
  Ley. -/
  accionesCumplenLosRequisitos : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 41.3] La reinversión en acciones o participaciones debe efectuarse en el año siguiente a la
transmisión. -/
def ReinversionEnEntidadesNuevaCreacion.cumpleElPlazo
    (r : ReinversionEnEntidadesNuevaCreacion) : Prop :=
  dentroDeMesesSiguientes r.fechaDeLaTransmision r.fechaDeLaReinversion
    mesesParaReinvertirEnEntidadesNuevaCreacion

instance (r : ReinversionEnEntidadesNuevaCreacion) : Decidable r.cumpleElPlazo :=
  inferInstanceAs (Decidable (dentroDeMesesSiguientes _ _ _))

/-- [RIRPF 41.2] Ganancia excluida por la reinversión en entidades de nueva o reciente creación. -/
def ReinversionEnEntidadesNuevaCreacion.gananciaExcluida
    (r : ReinversionEnEntidadesNuevaCreacion) : Centimos :=
  if r.cumpleElPlazo ∧ r.accionesCumplenLosRequisitos = true then
    gananciaExcluidaProporcional r.ganancia r.importeTotal r.importeReinvertido
  else 0

/-- [RIRPF 41.2] [RIRPF 41.3] Reinversión de 12.000 euros de ganancia siete meses después. -/
def reinversionEnEntidadNueva : ReinversionEnEntidadesNuevaCreacion where
  ganancia := euros 12000
  importeTotal := euros 40000
  importeReinvertido := euros 40000
  fechaDeLaTransmision := ⟨2021, 2, 1⟩
  fechaDeLaReinversion := ⟨2021, 9, 1⟩

example : reinversionEnEntidadNueva.cumpleElPlazo := by decide
example : reinversionEnEntidadNueva.gananciaExcluida = euros 12000 := by decide
example :
    ({ reinversionEnEntidadNueva with fechaDeLaReinversion := ⟨2022, 3, 1⟩ }).gananciaExcluida =
      0 := by decide

/-- [RIRPF 41.3] Pasado el año, la reinversión en entidades de nueva creación no excluye nada. -/
theorem pasado_el_anio_no_hay_exclusion (r : ReinversionEnEntidadesNuevaCreacion)
    (h : ¬ r.cumpleElPlazo) : r.gananciaExcluida = 0 := by
  unfold ReinversionEnEntidadesNuevaCreacion.gananciaExcluida
  split
  · exact absurd ‹r.cumpleElPlazo ∧ r.accionesCumplenLosRequisitos = true›.1 h
  · rfl

/-- [RIRPF 41.2] Si las acciones o participaciones adquiridas no cumplen los requisitos del art. 68.1 de
la Ley, la reinversión no excluye ganancia alguna. -/
theorem requisitos_incumplidos_no_excluyen (r : ReinversionEnEntidadesNuevaCreacion)
    (h : r.accionesCumplenLosRequisitos = false) : r.gananciaExcluida = 0 := by
  unfold ReinversionEnEntidadesNuevaCreacion.gananciaExcluida
  split
  · rename_i hc
    rw [h] at hc
    simp at hc
  · rfl

/-! ## Artículos 80 a 89: retenciones e ingresos a cuenta sobre rendimientos del trabajo -/

/-- [RIRPF 80.1] Clase de retención que corresponde a los rendimientos del trabajo, según el tipo que
deba aplicarse. -/
inductive ClaseDeRetencion where
  /-- [RIRPF 80.1.1.º] Tipo general del art. 86. -/
  | general
  /-- [RIRPF 80.1.2.º] Procedimiento especial de prestaciones pasivas del art. 89.A). -/
  | prestacionesPasivas
  /-- [RIRPF 80.1.3.º] Administradores y miembros de órganos representativos. -/
  | administradores
  /-- [RIRPF 80.1.3.º] Administradores de entidades con cifra de negocios inferior a 100.000 euros. -/
  | administradoresDeEntidadReducida
  /-- [RIRPF 80.1.4.º] Cursos, conferencias, coloquios, seminarios y similares. -/
  | cursosYConferencias
  /-- [RIRPF 80.1.4.º] Obras literarias, artísticas o científicas con el tipo general del 15 por
  ciento. -/
  | obrasLiterarias
  /-- [RIRPF 80.1.4.º, párrafo 2] Obras literarias, artísticas o científicas con el tipo reducido del 7
  por ciento. -/
  | obrasLiterariasConTipoReducido
  /-- [RIRPF 80.1.5.º] Atrasos que correspondan imputar a ejercicios anteriores. -/
  | atrasos
  deriving Repr, DecidableEq

/-- [RIRPF 80.1.3.º] [RIRPF 80.1.4.º] [RIRPF 80.1.5.º] Tipos fijos de retención; `none` en los casos en
que el tipo se calcula por el procedimiento general o por el especial del art. 89.A). -/
def tipoFijoDeRetencion : ClaseDeRetencion → Option PuntosBasicos
  | .administradores => some 3500
  | .administradoresDeEntidadReducida => some 1900
  | .cursosYConferencias => some 1500
  | .obrasLiterarias => some 1500
  | .obrasLiterariasConTipoReducido => some 700
  | .atrasos => some 1500
  | .general => none
  | .prestacionesPasivas => none

example : tipoFijoDeRetencion .administradores = some 3500 := by decide
example : tipoFijoDeRetencion .obrasLiterariasConTipoReducido = some 700 := by decide
example : tipoFijoDeRetencion .general = none := by decide

/-- [RIRPF 80.1.3.º] Cifra de negocios de la entidad a partir de la cual el tipo de los administradores
es el 35 por ciento: 100.000 euros. -/
def umbralCifraDeNegociosDeAdministradores : Centimos := euros 100000

/-- [RIRPF 80.1.3.º] Cifra de negocios elevada al año cuando el período impositivo duró menos de un
año: se multiplica por doce y se divide entre los meses de duración. -/
def cifraDeNegociosAnualizada (cifra : Centimos) (mesesDelPeriodo : Nat) : Centimos :=
  if mesesDelPeriodo = 0 then cifra else cifra * mesesPorAnio / mesesDelPeriodo

example : cifraDeNegociosAnualizada (euros 50000) 6 = euros 100000 := by decide
example : cifraDeNegociosAnualizada (euros 40000) 6 = euros 80000 := by decide

/-- [RIRPF 80.1.3.º] Tipo de retención de los administradores: el 19 por ciento si la cifra de negocios
del último período impositivo finalizado es inferior a 100.000 euros y el 35 por ciento en otro caso. -/
def tipoDeAdministradores (cifraDeNegocios : Centimos) (mesesDelPeriodo : Nat := 12) :
    PuntosBasicos :=
  if cifraDeNegociosAnualizada cifraDeNegocios mesesDelPeriodo <
      umbralCifraDeNegociosDeAdministradores then 1900
  else 3500

example : tipoDeAdministradores (euros 90000) = 1900 := by decide
example : tipoDeAdministradores (euros 100000) = 3500 := by decide
example : tipoDeAdministradores (euros 40000) 6 = 1900 := by decide
example : tipoDeAdministradores (euros 50000) 6 = 3500 := by decide

/-- [RIRPF 80.1.3.º] La cifra de negocios se eleva al año, de modo que medio año con 50.000 euros no
rebaja el tipo al 19 por ciento. -/
theorem la_cifra_se_eleva_al_anio (cifra : Centimos) (meses : Nat) (h : meses ≠ 0) :
    cifraDeNegociosAnualizada cifra meses = cifra * 12 / meses := by
  unfold cifraDeNegociosAnualizada mesesPorAnio
  simp [h]

/-- [RIRPF 80.1.4.º] Umbral de rendimientos de obras literarias, artísticas o científicas: 15.000
euros. -/
def umbralDeObrasLiterarias : Centimos := euros 15000

/-- [RIRPF 80.1.4.º] Porcentaje que esos rendimientos deben representar sobre la suma de los
rendimientos íntegros de actividades económicas y del trabajo: 75 por ciento. -/
def porcentajeDeObrasLiterariasSobreElTotal : PuntosBasicos := 7500

/-- ¿Representa `parte` más del porcentaje `pb` de `total`? -/
def representaMasDelPorcentaje (parte total : Centimos) (pb : PuntosBasicos) : Bool :=
  decide (aplicarPB total pb < parte)

example : representaMasDelPorcentaje (euros 10000) (euros 12000) 7500 = true := by decide
example : representaMasDelPorcentaje (euros 10000) (euros 14000) 7500 = false := by decide

/-- [RIRPF 80.1.4.º, párrafo 2] Tipo de retención de las obras literarias, artísticas o científicas: el
7 por ciento si los rendimientos del ejercicio anterior fueron inferiores a 15.000 euros y
representaron más del 75 por ciento de la suma de los rendimientos de actividades económicas y del
trabajo, y el 15 por ciento en otro caso. -/
def tipoDeObrasLiterarias (rendimientosDelEjercicioAnterior : Centimos)
    (sumaDeRendimientosDeActividadesYDelTrabajo : Centimos) : PuntosBasicos :=
  if rendimientosDelEjercicioAnterior < umbralDeObrasLiterarias &&
      representaMasDelPorcentaje rendimientosDelEjercicioAnterior
        sumaDeRendimientosDeActividadesYDelTrabajo porcentajeDeObrasLiterariasSobreElTotal then 700
  else 1500

example : tipoDeObrasLiterarias (euros 10000) (euros 12000) = 700 := by decide
example : tipoDeObrasLiterarias (euros 10000) (euros 14000) = 1500 := by decide
example : tipoDeObrasLiterarias (euros 15000) (euros 15000) = 1500 := by decide

/-- [RIRPF 80.1.4.º, párrafo 2] Los 15.000 euros son un umbral estricto: con 15.000 euros de
rendimientos no se aplica el 7 por ciento. -/
theorem el_umbral_de_las_obras_literarias_es_estricto (total : Centimos) :
    tipoDeObrasLiterarias umbralDeObrasLiterarias total = 1500 := by
  unfold tipoDeObrasLiterarias umbralDeObrasLiterarias
  simp

/-- [RIRPF 80.2] Reducción del tipo de retención de los rendimientos obtenidos en Ceuta y Melilla que se
beneficien de la deducción del art. 68.4 de la Ley: 60 por ciento. -/
def reduccionDeCeutaYMelilla : PuntosBasicos := 6000

/-- [RIRPF 80.2] Tipo de retención reducido en un 60 por ciento para los rendimientos de Ceuta y
Melilla: la reducción se aplica al tipo del art. 86.1 (letra a) y a los tipos fijos del 80.1.3.º a 5.º
(letra b), y los mínimos del art. 86.2 se comprueban después. -/
def tipoConLaReduccionDeCeutaYMelilla (tipo : PuntosBasicos) (enCeutaYMelilla : Bool) :
    PuntosBasicos :=
  if enCeutaYMelilla then aplicarPB tipo (10000 - reduccionDeCeutaYMelilla) else tipo

example : tipoConLaReduccionDeCeutaYMelilla 3500 true = 1400 := by decide
example : tipoConLaReduccionDeCeutaYMelilla 1500 true = 600 := by decide
example : tipoConLaReduccionDeCeutaYMelilla 1500 false = 1500 := by decide

/-- [RIRPF 80.2] La reducción del 60 por ciento rebaja el tipo, nunca lo eleva. -/
theorem la_reduccion_de_ceuta_y_melilla_rebaja_el_tipo (tipo : PuntosBasicos) :
    tipoConLaReduccionDeCeutaYMelilla tipo true ≤ tipo := by
  unfold tipoConLaReduccionDeCeutaYMelilla reduccionDeCeutaYMelilla
  simp only [ite_true]
  unfold aplicarPB
  apply Nat.div_le_of_le_mul
  calc tipo * 4000 ≤ tipo * 10000 := Nat.mul_le_mul_left _ (by decide : 4000 ≤ 10000)
    _ = 10000 * tipo := Nat.mul_comm _ _

/-- [RIRPF 81.1] Situación del contribuyente a efectos del límite cuantitativo excluyente de la
obligación de retener. -/
inductive SituacionFamiliar where
  /-- [RIRPF 81.1] Contribuyente soltero, viudo, divorciado o separado legalmente con derecho a la
  reducción del art. 84.2.4.º de la Ley. -/
  | solteroViudoDivorciadoOSeparado
  /-- [RIRPF 81.1] Contribuyente casado y no separado legalmente cuyo cónyuge no obtiene rentas
  superiores a 1.500 euros anuales, excluidas las exentas. -/
  | conyugeSinRentasSuperioresA1500
  /-- [RIRPF 81.1] Cualquier otra situación. -/
  | otras
  deriving Repr, DecidableEq

/-- [RIRPF 81.1] Importe anual del límite excluyente según la situación del contribuyente y el número
de hijos y otros descendientes. `none` en la casilla «–» del cuadro: la situación 1.ª exige
descendientes. -/
def limiteExcluyenteDeRetencion (s : SituacionFamiliar) (hijos : Nat) : Option Centimos :=
  match s with
  | .solteroViudoDivorciadoOSeparado =>
    if hijos = 0 then none else if hijos = 1 then some (euros 17644) else some (euros 18694)
  | .conyugeSinRentasSuperioresA1500 =>
    if hijos = 0 then some (euros 17197)
    else if hijos = 1 then some (euros 18130)
    else some (euros 19262)
  | .otras =>
    if hijos = 0 then some (euros 15876)
    else if hijos = 1 then some (euros 16342)
    else some (euros 16867)

example : limiteExcluyenteDeRetencion .solteroViudoDivorciadoOSeparado 0 = none := by decide
example : limiteExcluyenteDeRetencion .solteroViudoDivorciadoOSeparado 1 = some (euros 17644) := by
  decide
example : limiteExcluyenteDeRetencion .conyugeSinRentasSuperioresA1500 3 = some (euros 19262) := by
  decide
example : limiteExcluyenteDeRetencion .otras 2 = some (euros 16867) := by decide

/-- ¿Es el primer límite menor que el segundo? `none` no es comparable: la casilla «–» del cuadro no es
un límite, sino la ausencia de situación 1.ª. -/
def limiteMenor : Option Centimos → Option Centimos → Bool
  | some a, some b => decide (a < b)
  | _, _ => false

/-- [RIRPF 81.2] Incremento del límite para las pensiones o haberes pasivos de la Seguridad Social y de
Clases Pasivas: 600 euros. -/
def incrementoPorPensionesOHaberesPasivos : Centimos := euros 600

/-- [RIRPF 81.2] Incremento del límite para las prestaciones o subsidios por desempleo: 1.200 euros. -/
def incrementoPorPrestacionesODesempleo : Centimos := euros 1200

/-- [RIRPF 81.2] Límite excluyente con los incrementos de las pensiones y de las prestaciones por
desempleo. -/
def limiteExcluyenteConIncrementos (s : SituacionFamiliar) (hijos : Nat)
    (percibePensionOHaberPasivo : Bool) (percibePrestacionODesempleo : Bool)
    (c : Criterios := {}) : Option Centimos :=
  match limiteExcluyenteDeRetencion s hijos with
  | none => none
  | some base =>
    let porPension := if percibePensionOHaberPasivo then incrementoPorPensionesOHaberesPasivos else 0
    let porDesempleo := if percibePrestacionODesempleo then incrementoPorPrestacionesODesempleo else 0
    some (base + (if c.incrementosDel81SeAcumulan then porPension + porDesempleo
      else maxCentimos porPension porDesempleo))

example :
    limiteExcluyenteConIncrementos .conyugeSinRentasSuperioresA1500 2 true false = some (euros 19862) :=
  by decide
example :
    limiteExcluyenteConIncrementos .conyugeSinRentasSuperioresA1500 2 false true = some (euros 20462) :=
  by decide
example :
    limiteExcluyenteConIncrementos .conyugeSinRentasSuperioresA1500 2 true true = some (euros 20462) :=
  by decide

/-- [RIRPF 81.2] Si los dos incrementos se acumulan, el límite sube 1.800 euros en lugar de 1.200. -/
example :
    limiteExcluyenteConIncrementos .conyugeSinRentasSuperioresA1500 2 true true
        { incrementosDel81SeAcumulan := true } = some (euros 21062) := by decide

/-- [RIRPF 86.2] Clase de relación laboral a efectos de los tipos mínimos de retención, que también
deciden si se aplica el límite excluyente del art. 81. -/
inductive ClaseDeRelacionLaboral where
  /-- Relación laboral ordinaria. -/
  | ordinaria
  /-- Contratos o relaciones de duración inferior al año. -/
  | duracionInferiorAlAnio
  /-- Relación laboral especial de las personas artistas y de quienes realizan actividades técnicas o
  auxiliares. -/
  | especialDeArtistas
  /-- Otras relaciones laborales especiales de carácter dependiente. -/
  | otrasEspecialesDeCaracterDependiente
  /-- Rendimientos obtenidos por los penados en las instituciones penitenciarias. -/
  | penadosEnInstitucionesPenitenciarias
  /-- Relaciones laborales de carácter especial que afectan a personas con discapacidad. -/
  | especialDePersonasConDiscapacidad
  deriving Repr, DecidableEq

/-- [RIRPF 81.3] El límite excluyente no se aplica cuando corresponden los tipos fijos del art. 80.1,
números 3.º, 4.º y 5.º, ni cuando corresponden los tipos mínimos del art. 86.2. -/
def seAplicaElLimiteExcluyente (clase : ClaseDeRetencion)
    (relacion : ClaseDeRelacionLaboral) : Bool :=
  match tipoFijoDeRetencion clase with
  | some _ => false
  | none =>
    match relacion with
    | .duracionInferiorAlAnio => false
    | .especialDeArtistas => false
    | .otrasEspecialesDeCaracterDependiente => false
    | _ => true

example : seAplicaElLimiteExcluyente .general .ordinaria = true := by decide
example : seAplicaElLimiteExcluyente .administradores .ordinaria = false := by decide
example : seAplicaElLimiteExcluyente .atrasos .ordinaria = false := by decide
example : seAplicaElLimiteExcluyente .general .otrasEspecialesDeCaracterDependiente = false := by decide
example : seAplicaElLimiteExcluyente .general .penadosEnInstitucionesPenitenciarias = true := by decide

/-- [RIRPF 81.1] [RIRPF 81.3] No se practica retención cuando la cuantía de los rendimientos no supera el
límite del cuadro: `false` significa que no procede retener. El límite no se aplica cuando el tipo es uno
de los fijos del art. 80.1.3.º a 5.º o uno de los mínimos del art. 86.2. -/
def procedeRetener (clase : ClaseDeRetencion) (relacion : ClaseDeRelacionLaboral)
    (s : SituacionFamiliar) (hijos : Nat) (percibePensionOHaberPasivo : Bool)
    (percibePrestacionODesempleo : Bool) (cuantia : Centimos) (c : Criterios := {}) : Bool :=
  if seAplicaElLimiteExcluyente clase relacion then
    match limiteExcluyenteConIncrementos s hijos percibePensionOHaberPasivo percibePrestacionODesempleo c with
    | none => true
    | some limite => decide (limite < cuantia)
  else true

example : procedeRetener .general .ordinaria .otras 0 false false (euros 15876) = false := by decide
example : procedeRetener .general .ordinaria .otras 0 false false (euros 15877) = true := by decide
example : procedeRetener .general .ordinaria .otras 0 true false (euros 16000) = false := by decide
example :
    procedeRetener .general .ordinaria .solteroViudoDivorciadoOSeparado 0 false false 0 = true := by
  decide

/-- [RIRPF 81.3] Cuatro mil euros por un curso, con situación 3.ª y sin hijos, no quedan cubiertos por el
límite de 15.876 euros: el tipo fijo del 15 por ciento del art. 80.1.4.º obliga a retener 600 euros. -/
example : procedeRetener .cursosYConferencias .ordinaria .otras 0 false false (euros 4000) = true := by
  decide
example :
    procedeRetener .general .ordinaria .otras 0 false false (euros 4000) = false := by decide

/-- [RIRPF 81.1] El límite crece con el número de hijos dentro de cada situación y la situación 3.ª es la
más baja: con dos hijos, la 2.ª supera a la 3.ª. -/
theorem el_limite_crece_con_los_hijos_y_con_la_situacion :
    limiteMenor (limiteExcluyenteDeRetencion .otras 0)
        (limiteExcluyenteDeRetencion .otras 1) = true ∧
      limiteMenor (limiteExcluyenteDeRetencion .otras 1)
          (limiteExcluyenteDeRetencion .otras 2) = true ∧
        limiteMenor (limiteExcluyenteDeRetencion .otras 2)
            (limiteExcluyenteDeRetencion .conyugeSinRentasSuperioresA1500 2) = true := by
  decide

/-- [RIRPF 81.2] Una pensión sube el límite 600 euros y un subsidio de desempleo 1.200. -/
theorem el_desempleo_sube_el_limite_el_doble_que_la_pension :
    incrementoPorPensionesOHaberesPasivos < incrementoPorPrestacionesODesempleo := by
  decide

/-- [RIRPF 83.1] Base para calcular el tipo de retención: la cuantía total de las retribuciones
minorada en los conceptos del apartado 3. -/
def baseParaCalcularElTipo (cuantiaTotalDeLasRetribuciones minoracionesDelApartado3 : Centimos) :
    Centimos :=
  cuantiaTotalDeLasRetribuciones - minoracionesDelApartado3

example : baseParaCalcularElTipo (euros 25000) (euros 3000) = euros 22000 := by decide

/-- [RIRPF 83.1] La base nunca supera la cuantía total de las retribuciones. -/
theorem la_base_no_supera_la_cuantia_total (cuantia minoraciones : Centimos) :
    baseParaCalcularElTipo cuantia minoraciones ≤ cuantia :=
  Nat.sub_le _ _

/-- [RIRPF 83.2.1.ª] Presunción de retribuciones variables previsibles: las del año anterior, salvo que se
acredite de manera objetiva un importe inferior. -/
def retribucionesVariablesPrevistas (retribucionesDelAnioAnterior : Centimos)
    (importeInferiorAcreditado : Option Centimos) : Centimos :=
  match importeInferiorAcreditado with
  | some importe => importe
  | none => retribucionesDelAnioAnterior

example : retribucionesVariablesPrevistas (euros 12000) none = euros 12000 := by decide
example : retribucionesVariablesPrevistas (euros 12000) (some (euros 8000)) = euros 8000 := by decide

/-- [RIRPF 83.2.2.ª] Regla específica de los trabajadores manuales que perciben sus retribuciones por
peonadas o jornales diarios: la cuantía de las retribuciones es el jornal diario multiplicado por
100. -/
def retribucionesPorJornalDiario (jornalDiario : Centimos) : Centimos :=
  jornalDiario * 100

example : retribucionesPorJornalDiario (euros 60) = euros 6000 := by decide

/-- [RIRPF 83.3.a)] [RIRPF 83.3.b)] Minoraciones de la base por las reducciones de los arts. 18.2 y 18.3
y de las disposiciones transitorias undécima y duodécima de la Ley y por las cotizaciones a la Seguridad
Social, a las mutualidades generales obligatorias de funcionarios y a los colegios de huérfanos. -/
structure MinoracionesDeLaBase where
  /-- Reducciones de los arts. 18.2 y 18.3 y disposiciones transitorias undécima y duodécima. -/
  reduccionesDeLosArticulos18 : Centimos := 0
  /-- Cotizaciones a la Seguridad Social y a las mutualidades generales obligatorias de funcionarios. -/
  cotizacionesSociales : Centimos := 0
  /-- Detracciones por derechos pasivos y cotizaciones a colegios de huérfanos o entidades similares. -/
  derechosPasivosYColegiosDeHuerfanos : Centimos := 0
  deriving Repr, DecidableEq

/-- [RIRPF 83.3.a)] [RIRPF 83.3.b)] Total de las minoraciones de las letras a) y b). -/
def MinoracionesDeLaBase.total (m : MinoracionesDeLaBase) : Centimos :=
  m.reduccionesDeLosArticulos18 + m.cotizacionesSociales + m.derechosPasivosYColegiosDeHuerfanos

example :
    (MinoracionesDeLaBase.mk (euros 2000) (euros 1500) (euros 100)).total = euros 3600 := by decide

/-- [RIRPF 83.3.c)] El gasto del art. 19.2.f) de la Ley tiene como límite la cuantía total de las
retribuciones minorada exclusivamente en las letras a) y b). -/
def gastoDel192fComputable (cuantiaTotalDeLasRetribuciones minoracionesDeLasLetrasAyB gasto : Centimos) :
    Centimos :=
  minCentimos gasto (cuantiaTotalDeLasRetribuciones - minoracionesDeLasLetrasAyB)

example : gastoDel192fComputable (euros 20000) (euros 2000) (euros 5000) = euros 5000 := by decide
example : gastoDel192fComputable (euros 20000) (euros 2000) (euros 19000) = euros 18000 := by decide

/-- [RIRPF 83.3.d)] Umbral a partir del cual no procede la reducción por rendimientos del trabajo:
19.747,5 euros. -/
def umbralSuperiorDeLaReduccionPorRendimientosDelTrabajo : Centimos := eurosC 19747 50

/-- [RIRPF 83.3.d).1.º] Rendimiento neto hasta el que la reducción es de 7.302 euros: 14.852 euros. -/
def umbralInferiorDeLaReduccionPorRendimientosDelTrabajo : Centimos := euros 14852

/-- [RIRPF 83.3.d).2.º] Rendimiento neto hasta el que la reducción se minora en 1,75 por cada euro de
exceso: 17.673,52 euros. -/
def umbralIntermedioDeLaReduccionPorRendimientosDelTrabajo : Centimos := eurosC 17673 52

/-- [RIRPF 83.3.d).1.º] Reducción máxima por rendimientos del trabajo: 7.302 euros. -/
def reduccionMaximaPorRendimientosDelTrabajo : Centimos := euros 7302

/-- [RIRPF 83.3.d).3.º] Reducción de partida del tercer tramo: 2.364,34 euros. -/
def reduccionDelTercerTramoPorRendimientosDelTrabajo : Centimos := eurosC 2364 34

/-- [RIRPF 83.3.d)] Reducción por rendimientos del trabajo de los tres tramos del precepto, sin que pueda
ser superior a la cuantía del propio rendimiento neto. -/
def reduccionPorRendimientosDelTrabajo (rendimientoNetoDelTrabajo : Centimos) : Centimos :=
  minCentimos rendimientoNetoDelTrabajo
    (if rendimientoNetoDelTrabajo ≤ umbralInferiorDeLaReduccionPorRendimientosDelTrabajo then
       reduccionMaximaPorRendimientosDelTrabajo
     else if rendimientoNetoDelTrabajo ≤ umbralIntermedioDeLaReduccionPorRendimientosDelTrabajo then
       reduccionMaximaPorRendimientosDelTrabajo -
         (rendimientoNetoDelTrabajo - umbralInferiorDeLaReduccionPorRendimientosDelTrabajo) * 175 / 100
     else if rendimientoNetoDelTrabajo < umbralSuperiorDeLaReduccionPorRendimientosDelTrabajo then
       reduccionDelTercerTramoPorRendimientosDelTrabajo -
         (rendimientoNetoDelTrabajo - umbralIntermedioDeLaReduccionPorRendimientosDelTrabajo) * 114 / 100
     else 0)

example : reduccionPorRendimientosDelTrabajo (euros 10000) = euros 7302 := by decide
example : reduccionPorRendimientosDelTrabajo (euros 5000) = euros 5000 := by decide
example : reduccionPorRendimientosDelTrabajo (euros 16000) = 529300 := by decide
example : reduccionPorRendimientosDelTrabajo (euros 18000) = 199216 := by decide
example : reduccionPorRendimientosDelTrabajo (euros 19747) = 58 := by decide
example : reduccionPorRendimientosDelTrabajo (eurosC 19747 50) = 0 := by decide

/-- [RIRPF 83.3.d)] La reducción nunca supera el rendimiento neto del trabajo ni la cuantía máxima de
7.302 euros. -/
theorem la_reduccion_no_supera_el_rendimiento_ni_el_maximo (rendimientoNeto : Centimos) :
    reduccionPorRendimientosDelTrabajo rendimientoNeto ≤ rendimientoNeto ∧
      reduccionPorRendimientosDelTrabajo rendimientoNeto ≤
        reduccionMaximaPorRendimientosDelTrabajo := by
  refine ⟨minCentimos_le_izquierda _ _, ?_⟩
  refine Nat.le_trans (minCentimos_le_derecha _ _) ?_
  unfold reduccionMaximaPorRendimientosDelTrabajo umbralInferiorDeLaReduccionPorRendimientosDelTrabajo
    umbralIntermedioDeLaReduccionPorRendimientosDelTrabajo
    umbralSuperiorDeLaReduccionPorRendimientosDelTrabajo reduccionDelTercerTramoPorRendimientosDelTrabajo
  split
  · decide
  · split
    · exact Nat.sub_le _ _
    · split
      · exact Nat.le_trans (Nat.sub_le _ _) (by decide)
      · exact Nat.zero_le _

/-- [RIRPF 83.3.e)] Reducciones de la cuantía total de las retribuciones por pensiones o haberes pasivos,
por tener más de dos descendientes con derecho al mínimo por descendientes (600 euros) y por prestaciones
o subsidios por desempleo (1.200 euros). A diferencia de las del art. 81.2, estas son compatibles entre
sí. -/
def reduccionDelApartado3E (percibePensionOHaberPasivo : Bool) (tieneMasDeDosDescendientes : Bool)
    (percibePrestacionODesempleo : Bool) : Centimos :=
  (if percibePensionOHaberPasivo || tieneMasDeDosDescendientes then
      incrementoPorPensionesOHaberesPasivos
    else 0) +
    (if percibePrestacionODesempleo then incrementoPorPrestacionesODesempleo else 0)

example : reduccionDelApartado3E true false false = euros 600 := by decide
example : reduccionDelApartado3E false true false = euros 600 := by decide
example : reduccionDelApartado3E false false true = euros 1200 := by decide
example : reduccionDelApartado3E true false true = euros 1800 := by decide
example : reduccionDelApartado3E false false false = 0 := by decide

/-- [RIRPF 83.3.e)] Las reducciones de la letra e) se suman y nunca pasan de 1.800 euros al año. -/
theorem las_reducciones_del_83_3_e_se_acumulan (pension descendientes desempleo : Bool) :
    reduccionDelApartado3E pension descendientes desempleo ≤
      incrementoPorPensionesOHaberesPasivos + incrementoPorPrestacionesODesempleo := by
  unfold reduccionDelApartado3E incrementoPorPensionesOHaberesPasivos
    incrementoPorPrestacionesODesempleo
  split <;> split <;> decide

/-- [RIRPF 83.3.f)] Pensión compensatoria satisfecha al cónyuge por resolución judicial: minora la cuantía
resultante de las letras anteriores. -/
def reduccionPorPensionCompensatoria (cuantiaResultante pensionCompensatoria : Centimos) : Centimos :=
  cuantiaResultante - pensionCompensatoria

example : reduccionPorPensionCompensatoria (euros 20000) (euros 3000) = euros 17000 := by decide
example : reduccionPorPensionCompensatoria (euros 2000) (euros 3000) = 0 := by decide

/-- [RIRPF 83.3.f)] La pensión compensatoria no puede dejar la cuantía en negativo. -/
theorem la_pension_compensatoria_no_deja_cuantia_negativa (cuantia pension : Centimos) :
    reduccionPorPensionCompensatoria cuantia pension ≤ cuantia :=
  Nat.sub_le _ _

/-- [RIRPF 84.2.º] Mínimo por descendientes para calcular el tipo de retención: se computa por mitad,
salvo que el contribuyente tenga derecho, de forma exclusiva, a la totalidad del mínimo familiar por
descendientes. -/
def minimoPorDescendientesParaElTipo (minimoPorDescendientes : Centimos) (derechoExclusivo : Bool) :
    Centimos :=
  if derechoExclusivo then minimoPorDescendientes else minimoPorDescendientes / 2

example : minimoPorDescendientesParaElTipo (euros 4800) true = euros 4800 := by decide
example : minimoPorDescendientesParaElTipo (euros 4800) false = euros 2400 := by decide

/-- [RIRPF 84] Datos del mínimo personal y familiar para calcular el tipo de retención. -/
structure MinimoParaElTipo where
  /-- Mínimo personal y familiar determinado con arreglo al título V de la Ley. -/
  minimoPersonalYFamiliar : Centimos := 0
  /-- Mínimo por descendientes antes de computarlo por mitad. -/
  minimoPorDescendientes : Centimos := 0
  /-- [RIRPF 84.2.º] Derecho exclusivo a la totalidad del mínimo por descendientes. -/
  derechoExclusivoPorDescendientes : Bool := false
  /-- [RIRPF 84.1.º] El contribuyente tiene derecho al mínimo por descendientes de otras personas
  (circunstancia del art. 61.2.ª de la Ley), que el retenedor no computa. -/
  circunstanciaDel61_2 : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 84.1.º] [RIRPF 84.2.º] Mínimo personal y familiar para calcular el tipo de retención: el
mínimo de la Ley con los descendientes computados por mitad, sin computar la circunstancia del art.
61.2.ª. -/
def MinimoParaElTipo.paraElTipo (m : MinimoParaElTipo) : Centimos :=
  m.minimoPersonalYFamiliar - m.minimoPorDescendientes +
    minimoPorDescendientesParaElTipo m.minimoPorDescendientes m.derechoExclusivoPorDescendientes

example :
    (MinimoParaElTipo.mk (euros 10350) (euros 4800) false false).paraElTipo = euros 7950 := by decide
example :
    (MinimoParaElTipo.mk (euros 10350) (euros 4800) true false).paraElTipo = euros 10350 := by decide

/-- [RIRPF 84.1.º] El retenedor no computa la circunstancia del art. 61.2.ª: el mínimo para calcular el
tipo no cambia por ella. -/
theorem la_circunstancia_del_61_2_no_afecta_al_minimo (m : MinimoParaElTipo) :
    ({ m with circunstanciaDel61_2 := true }).paraElTipo = m.paraElTipo := rfl

/-- [RIRPF 84.2.º] El cómputo por mitad no aumenta el mínimo: con derecho exclusivo se computa entero y,
sin él, la mitad. -/
theorem el_computo_por_mitad_no_aumenta_el_minimo (m : MinimoParaElTipo)
    (h : m.derechoExclusivoPorDescendientes = false)
    (hd : m.minimoPorDescendientes ≤ m.minimoPersonalYFamiliar) :
    m.paraElTipo ≤ m.minimoPersonalYFamiliar := by
  unfold MinimoParaElTipo.paraElTipo minimoPorDescendientesParaElTipo
  rw [h]
  simp only [Bool.false_eq_true, ite_false]
  calc m.minimoPersonalYFamiliar - m.minimoPorDescendientes + m.minimoPorDescendientes / 2
      ≤ m.minimoPersonalYFamiliar - m.minimoPorDescendientes + m.minimoPorDescendientes :=
        Nat.add_le_add_left (Nat.div_le_self _ _) _
    _ = m.minimoPersonalYFamiliar := Nat.sub_add_cancel hd

/-- [RIRPF 85.1.1.º] Escala de la cuota de retención sobre la base para calcular el tipo de retención:
19, 24, 30, 37, 45 y 47 por ciento con las cuotas íntegras acumuladas de la tabla. -/
def escalaDeRetencion : List TramoEscala :=
  [ ⟨0, 0, 1900⟩
  , ⟨euros 12450, eurosC 2365 50, 2400⟩
  , ⟨euros 20200, eurosC 4225 50, 3000⟩
  , ⟨euros 35200, eurosC 8725 50, 3700⟩
  , ⟨euros 60000, eurosC 17901 50, 4500⟩
  , ⟨euros 300000, eurosC 125901 50, 4700⟩
  ]

/-- [RIRPF 85.1.1.º] Cuota que resulta de aplicar la escala de retención a una base. -/
def cuotaSegunLaEscalaDeRetencion (base : Centimos) : Centimos :=
  aplicarEscala escalaDeRetencion base

example : cuotaSegunLaEscalaDeRetencion (euros 12450) = eurosC 2365 50 := by decide
example : cuotaSegunLaEscalaDeRetencion (euros 20200) = eurosC 4225 50 := by decide
example : cuotaSegunLaEscalaDeRetencion (euros 35200) = eurosC 8725 50 := by decide
example : cuotaSegunLaEscalaDeRetencion (euros 60000) = eurosC 17901 50 := by decide
example : cuotaSegunLaEscalaDeRetencion (euros 300000) = eurosC 125901 50 := by decide
example : cuotaSegunLaEscalaDeRetencion (euros 20000) = eurosC 4177 50 := by decide
example : cuotaSegunLaEscalaDeRetencion 0 = 0 := by decide

/-- [RIRPF 85.1.2.º] Cuota de retención: la escala aplicada a la base, minorada en la escala aplicada
al mínimo personal y familiar, sin que pueda resultar negativa. -/
def cuotaDeRetencion (base minimoPersonalYFamiliar : Centimos) : Centimos :=
  restarSinNegativo (cuotaSegunLaEscalaDeRetencion base)
    (cuotaSegunLaEscalaDeRetencion minimoPersonalYFamiliar)

example : cuotaDeRetencion (euros 20000) (euros 5550) = eurosC 3123 0 := by decide
example : cuotaDeRetencion (euros 20000) (euros 20000) = 0 := by decide
example : cuotaDeRetencion (euros 20000) (euros 40000) = 0 := by decide

/-- [RIRPF 85.1.2.º] Cuando el mínimo iguala o supera la base, la cuota de retención es cero. -/
theorem sin_base_sobre_el_minimo_no_hay_cuota (base minimo : Centimos)
    (h : cuotaSegunLaEscalaDeRetencion base ≤ cuotaSegunLaEscalaDeRetencion minimo) :
    cuotaDeRetencion base minimo = 0 := by
  unfold cuotaDeRetencion restarSinNegativo
  exact Nat.sub_eq_zero_of_le h

/-- [RIRPF 85.2] Anualidades por alimentos en favor de los hijos por decisión judicial: la escala se
aplica por separado a las anualidades y al resto de la base, y la cuantía total se minora en la escala
aplicada al mínimo incrementado en 1.980 euros. -/
def cuotaDeRetencionConAnualidades (base minimoPersonalYFamiliar anualidadesPorAlimentos : Centimos) :
    Centimos :=
  if 0 < anualidadesPorAlimentos ∧ anualidadesPorAlimentos < base then
    restarSinNegativo
      (cuotaSegunLaEscalaDeRetencion anualidadesPorAlimentos +
        cuotaSegunLaEscalaDeRetencion (base - anualidadesPorAlimentos))
      (cuotaSegunLaEscalaDeRetencion (minimoPersonalYFamiliar + euros 1980))
  else cuotaDeRetencion base minimoPersonalYFamiliar

example :
    cuotaDeRetencionConAnualidades (euros 30000) (euros 5550) (euros 6000) = eurosC 5074 80 := by
  decide
example :
    cuotaDeRetencionConAnualidades (euros 30000) (euros 5550) 0 =
      cuotaDeRetencion (euros 30000) (euros 5550) := by decide

/-- [RIRPF 85.2] Si las anualidades igualan o superan la base, se aplica la cuota general. -/
theorem anualidades_que_cubren_la_base_no_abren_el_procedimiento (base minimo : Centimos) :
    cuotaDeRetencionConAnualidades base minimo base = cuotaDeRetencion base minimo := by
  unfold cuotaDeRetencionConAnualidades
  simp

/-- [RIRPF 85.2] Sin anualidades por alimentos no se aplica el procedimiento del apartado 2: la cuota es
la del procedimiento general. -/
theorem sin_anualidades_no_se_aplica_el_85_dos (base minimo : Centimos) :
    cuotaDeRetencionConAnualidades base minimo 0 = cuotaDeRetencion base minimo := by
  unfold cuotaDeRetencionConAnualidades
  simp

/-- [RIRPF 85.3] Umbral superior de retribuciones de la relación laboral o estatutaria: 23.171,89
euros. -/
def umbralSuperiorDeLaReduccionDel85Tres : Centimos := eurosC 23171 89

/-- [RIRPF 85.3] Umbral inferior de retribuciones de la relación laboral o estatutaria: 18.004
euros. -/
def umbralInferiorDeLaReduccionDel85Tres : Centimos := euros 18004

/-- [RIRPF 85.3.a)] Minoración máxima de la cuota de retención: 1.033,58 euros anuales. -/
def reduccionMaximaDel85Tres : Centimos := eurosC 1033 58

/-- [RIRPF 85.3] Ejercicio a partir del cual se aplica la minoración del apartado 3: 2027. -/
def vigenciaDeLaReduccionDel85Tres : Nat := 2027

/-- [RIRPF 85.3] Minoración de la cuota de retención por retribuciones de una relación laboral o
estatutaria de cuantía inferior a 23.171,89 euros: 1.033,58 euros si no superan 18.004 y, por encima,
1.033,58 euros menos 0,2 por la diferencia. -/
def reduccionDel85Tres (retribucionesDeLaRelacionLaboral : Centimos) : Centimos :=
  if retribucionesDeLaRelacionLaboral ≤ umbralInferiorDeLaReduccionDel85Tres then
    reduccionMaximaDel85Tres
  else if retribucionesDeLaRelacionLaboral < umbralSuperiorDeLaReduccionDel85Tres then
    reduccionMaximaDel85Tres -
      (retribucionesDeLaRelacionLaboral - umbralInferiorDeLaReduccionDel85Tres) * 20 / 100
  else 0

example : reduccionDel85Tres (euros 18004) = eurosC 1033 58 := by decide
example : reduccionDel85Tres (euros 20000) = eurosC 634 38 := by decide
example : reduccionDel85Tres (euros 23171) = 18 := by decide
example : reduccionDel85Tres (euros 23172) = 0 := by decide

/-- [RIRPF 85.3] Minoración de la cuota de retención «en la parte que proporcionalmente corresponda a
tales retribuciones»: la cuantía de la letra a) o b) multiplicada por el cociente entre las
retribuciones de la relación laboral o estatutaria y la cuantía total de las retribuciones. -/
def minoracionDel85Tres (retribucionesDeLaRelacionLaboral cuantiaTotalDeLasRetribuciones : Centimos) :
    Centimos :=
  if cuantiaTotalDeLasRetribuciones = 0 then 0
  else
    reduccionDel85Tres retribucionesDeLaRelacionLaboral * retribucionesDeLaRelacionLaboral /
      cuantiaTotalDeLasRetribuciones

example : minoracionDel85Tres (euros 20000) (euros 20000) = eurosC 634 38 := by decide
example : minoracionDel85Tres (euros 12000) (euros 20000) = eurosC 620 14 := by decide
example : minoracionDel85Tres (euros 18004) (euros 30000) = eurosC 620 28 := by decide
example : minoracionDel85Tres (euros 30000) (euros 21000) = 0 := by decide
example : minoracionDel85Tres 0 (euros 20000) = 0 := by decide

/-- [RIRPF 85.3] La minoración prorrateada nunca supera la cuantía de la letra a) o b), ni cuando las
retribuciones de la relación laboral alcanzan la cuantía total. -/
theorem la_minoracion_no_supera_la_reduccion (relacion cuantia : Centimos) (h : 0 < cuantia)
    (hr : relacion ≤ cuantia) : minoracionDel85Tres relacion cuantia ≤ reduccionDel85Tres relacion := by
  unfold minoracionDel85Tres
  have hc : ¬ cuantia = 0 := Nat.pos_iff_ne_zero.mp h
  simp [hc]
  apply Nat.div_le_of_le_mul
  calc reduccionDel85Tres relacion * relacion ≤ reduccionDel85Tres relacion * cuantia :=
        Nat.mul_le_mul_left _ hr
    _ = cuantia * reduccionDel85Tres relacion := Nat.mul_comm _ _

/-- [RIRPF 85.3] Cuota de retención minorada por el apartado 3, que solo procede cuando hay
retribuciones de la relación laboral o estatutaria y el período impositivo se inicia en 2027 o
después. -/
def cuotaConLaReduccionDel85Tres (cuota retribucionesDeLaRelacionLaboral
    cuantiaTotalDeLasRetribuciones : Centimos) (anio : Nat) : Centimos :=
  if vigenciaDeLaReduccionDel85Tres ≤ anio ∧ 0 < retribucionesDeLaRelacionLaboral then
    restarSinNegativo cuota
      (minoracionDel85Tres retribucionesDeLaRelacionLaboral cuantiaTotalDeLasRetribuciones)
  else cuota

/-- [RIRPF 85.3] La minoración no se aplica en 2026, antes de su entrada en vigor. -/
theorem en_2026_no_se_aplica_la_reduccion_del_85_tres (cuota retribuciones cuantia : Centimos) :
    cuotaConLaReduccionDel85Tres cuota retribuciones cuantia 2026 = cuota := by
  unfold cuotaConLaReduccionDel85Tres vigenciaDeLaReduccionDel85Tres
  simp

/-- [RIRPF 85.3] La minoración tampoco procede si no hay retribuciones de la relación laboral o
estatutaria. -/
theorem sin_retribuciones_de_la_relacion_laboral_no_hay_reduccion (cuota cuantia : Centimos)
    (anio : Nat) : cuotaConLaReduccionDel85Tres cuota 0 cuantia anio = cuota := by
  unfold cuotaConLaReduccionDel85Tres
  simp

/-- [RIRPF 85.4] Cuantía total de retribución a partir de la cual no se aplica el límite del 43 por
ciento: 35.200 euros. -/
def umbralDelLimiteDel85Cuatro : Centimos := euros 35200

/-- [RIRPF 85.4] Porcentaje máximo de la cuota de retención sobre la diferencia entre la cuantía total de
retribución y el mínimo excluido del art. 81: 43 por ciento. -/
def porcentajeDelLimiteDel85Cuatro : PuntosBasicos := 4300

/-- [RIRPF 85.4] Límite máximo de la cuota de retención. -/
def limiteDel85Cuatro (cuantiaTotalDeRetribucion minimoExcluidoDeRetencion : Centimos) : Centimos :=
  aplicarPB (cuantiaTotalDeRetribucion - minimoExcluidoDeRetencion) porcentajeDelLimiteDel85Cuatro

/-- [RIRPF 85.4] La cuota de retención de quien no supera 35.200 euros de retribución tiene como límite
el 43 por ciento de la diferencia con el mínimo excluido. -/
def cuotaConElLimiteDel85Cuatro (cuota cuantiaTotalDeRetribucion minimoExcluidoDeRetencion : Centimos) :
    Centimos :=
  if cuantiaTotalDeRetribucion ≤ umbralDelLimiteDel85Cuatro then
    minCentimos cuota (limiteDel85Cuatro cuantiaTotalDeRetribucion minimoExcluidoDeRetencion)
  else cuota

example : limiteDel85Cuatro (euros 30000) (euros 15876) = eurosC 6073 32 := by decide
example :
    cuotaConElLimiteDel85Cuatro (euros 7000) (euros 30000) (euros 15876) = eurosC 6073 32 := by
  decide
example : cuotaConElLimiteDel85Cuatro (euros 7000) (euros 40000) (euros 15876) = euros 7000 := by
  decide

/-- [RIRPF 85.4] Por encima de 35.200 euros de retribución no se aplica el límite del 43 por ciento. -/
theorem el_limite_del_85_cuatro_tiene_un_techo_de_cuantia (cuota minimo : Centimos) :
    cuotaConElLimiteDel85Cuatro cuota (umbralDelLimiteDel85Cuatro + 1) minimo = cuota := by
  unfold cuotaConElLimiteDel85Cuatro umbralDelLimiteDel85Cuatro euros
  simp

/-- [RIRPF 86.1] Tipo de retención: el cociente de la cuota de retención entre la cuantía total de las
retribuciones, multiplicado por 100 y expresado con dos decimales, que aquí son puntos básicos. -/
def tipoDeRetencion (cuota cuantiaTotalDeLasRetribuciones : Centimos) : PuntosBasicos :=
  if cuantiaTotalDeLasRetribuciones = 0 then 0
  else cuota * 10000 / cuantiaTotalDeLasRetribuciones

example : tipoDeRetencion (euros 1500) (euros 10000) = 1500 := by decide
example : tipoDeRetencion (eurosC 3123 0) (euros 21000) = 1487 := by decide
example : tipoDeRetencion (euros 1500) 0 = 0 := by decide

/-- [RIRPF 86.1] Sin cuantía total de retribuciones no hay tipo de retención. -/
theorem sin_retribuciones_no_hay_tipo (cuota : Centimos) : tipoDeRetencion cuota 0 = 0 := by
  unfold tipoDeRetencion
  simp

/-- [RIRPF 86.1, párrafo 2] Cuando la base no supera el mínimo personal y familiar, el tipo de retención
es cero. -/
def tipoDeRetencionSobreLaBase (base minimoPersonalYFamiliar cuota cuantiaTotalDeLasRetribuciones :
    Centimos) : PuntosBasicos :=
  if base ≤ minimoPersonalYFamiliar then 0
  else tipoDeRetencion cuota cuantiaTotalDeLasRetribuciones

example :
    tipoDeRetencionSobreLaBase (euros 20000) (euros 20000) (euros 100) (euros 21000) = 0 := by decide
example :
    tipoDeRetencionSobreLaBase (euros 20000) (euros 19999) (eurosC 3123 0) (euros 21000) = 1487 := by
  decide

/-- [RIRPF 86.1, párrafo 3] Umbral de la reducción de dos enteros del tipo por destinar cantidades a la
vivienda habitual: 33.007,2 euros. -/
def umbralDeLaReduccionPorViviendaHabitual : Centimos := eurosC 33007 20

/-- [RIRPF 86.1, párrafo 3] Reducción del tipo de retención por la vivienda habitual: dos enteros. -/
def reduccionPorViviendaHabitual : PuntosBasicos := 200

/-- [RIRPF 86.1, párrafo 3] El tipo de retención se reduce en dos enteros si el contribuyente ha
comunicado que destina cantidades a su vivienda habitual con financiación ajena y su cuantía total de
retribuciones es inferior a 33.007,2 euros. -/
def tipoConLaReduccionPorViviendaHabitual (tipo : PuntosBasicos)
    (destinaCantidadesAViviendaHabitual : Bool) (cuantiaTotalDeLasRetribuciones : Centimos) :
    PuntosBasicos :=
  if destinaCantidadesAViviendaHabitual &&
      cuantiaTotalDeLasRetribuciones < umbralDeLaReduccionPorViviendaHabitual then
    tipo - reduccionPorViviendaHabitual
  else tipo

example : tipoConLaReduccionPorViviendaHabitual 1487 true (euros 21000) = 1287 := by decide
example : tipoConLaReduccionPorViviendaHabitual 1487 true (euros 33007) = 1287 := by decide
example : tipoConLaReduccionPorViviendaHabitual 1487 true (euros 33008) = 1487 := by decide
example : tipoConLaReduccionPorViviendaHabitual 100 true (euros 21000) = 0 := by decide

/-- [RIRPF 86.1, párrafo 3] La reducción por vivienda habitual no puede hacer negativo el tipo. -/
theorem la_reduccion_por_vivienda_no_deja_tipo_negativo (tipo : PuntosBasicos) (cuantia : Centimos) :
    tipoConLaReduccionPorViviendaHabitual tipo true cuantia =
      (if cuantia < umbralDeLaReduccionPorViviendaHabitual then tipo - reduccionPorViviendaHabitual
       else tipo) := by
  unfold tipoConLaReduccionPorViviendaHabitual
  simp

/-- [RIRPF 86.2] Tipos mínimos de retención: 2 por ciento en contratos o relaciones de duración inferior
al año y en la relación especial de artistas, 15 por ciento en las demás relaciones especiales de
carácter dependiente, y 0,8 y 6 por ciento en Ceuta y Melilla. Los penados y las personas con
discapacidad no tienen tipo mínimo. -/
def tipoMinimoDeRetencion (clase : ClaseDeRelacionLaboral) (enCeutaYMelilla : Bool) : PuntosBasicos :=
  match clase with
  | .duracionInferiorAlAnio => if enCeutaYMelilla then 80 else 200
  | .especialDeArtistas => if enCeutaYMelilla then 80 else 200
  | .otrasEspecialesDeCaracterDependiente => if enCeutaYMelilla then 600 else 1500
  | .ordinaria => 0
  | .penadosEnInstitucionesPenitenciarias => 0
  | .especialDePersonasConDiscapacidad => 0

/-- [RIRPF 86.2] El tipo de retención resultante no puede ser inferior al tipo mínimo que corresponda. -/
def tipoConElMinimo (tipo : PuntosBasicos) (clase : ClaseDeRelacionLaboral) (enCeutaYMelilla : Bool) :
    PuntosBasicos :=
  maxCentimos tipo (tipoMinimoDeRetencion clase enCeutaYMelilla)

example : tipoMinimoDeRetencion .duracionInferiorAlAnio false = 200 := by decide
example : tipoMinimoDeRetencion .otrasEspecialesDeCaracterDependiente false = 1500 := by decide
example : tipoMinimoDeRetencion .otrasEspecialesDeCaracterDependiente true = 600 := by decide
example : tipoMinimoDeRetencion .penadosEnInstitucionesPenitenciarias false = 0 := by decide
example : tipoConElMinimo 100 .otrasEspecialesDeCaracterDependiente false = 1500 := by decide
example : tipoConElMinimo 2000 .otrasEspecialesDeCaracterDependiente false = 2000 := by decide

/-- [RIRPF 86.2] El tipo mínimo nunca rebaja el tipo calculado. -/
theorem el_tipo_minimo_no_rebaja_el_tipo (tipo : PuntosBasicos) (clase : ClaseDeRelacionLaboral)
    (enCeutaYMelilla : Bool) : tipo ≤ tipoConElMinimo tipo clase enCeutaYMelilla := by
  unfold tipoConElMinimo
  exact le_maxCentimos_izquierda _ _

/-- [RIRPF 86.2] Los penados en instituciones penitenciarias no tienen tipo mínimo de retención. -/
theorem los_penados_no_tienen_tipo_minimo (enCeutaYMelilla : Bool) :
    tipoMinimoDeRetencion .penadosEnInstitucionesPenitenciarias enCeutaYMelilla = 0 := by
  cases enCeutaYMelilla <;> rfl

/-- [RIRPF 82] Datos del procedimiento general de cálculo de la retención sobre rendimientos del
trabajo. -/
structure CalculoDeRetencion where
  /-- [RIRPF 82.1.ª] [RIRPF 83.2] Cuantía total de las retribuciones. -/
  cuantiaTotal : Centimos := 0
  /-- [RIRPF 82.1.ª] [RIRPF 83.1] Base para calcular el tipo de retención. -/
  base : Centimos := 0
  /-- [RIRPF 82.2.ª] [RIRPF 84] Mínimo personal y familiar para calcular el tipo de retención. -/
  minimo : Centimos := 0
  /-- [RIRPF 85.2] Anualidades por alimentos satisfechas por decisión judicial. -/
  anualidadesPorAlimentos : Centimos := 0
  /-- [RIRPF 85.3] Retribuciones de la relación laboral o estatutaria. -/
  retribucionesDeLaRelacionLaboral : Centimos := 0
  /-- [RIRPF 85.4] Mínimo excluido de retención del art. 81 que corresponde al contribuyente. -/
  minimoExcluidoDeRetencion : Centimos := 0
  /-- Ejercicio del período impositivo, para la vigencia de la reducción del art. 85.3. -/
  anio : Nat := 2026
  /-- [RIRPF 86.2] Clase de relación laboral. -/
  claseDeRelacion : ClaseDeRelacionLaboral := .ordinaria
  /-- [RIRPF 80.2] [RIRPF 86.2] Rendimientos obtenidos en Ceuta o Melilla con derecho a la deducción
  del art. 68.4 de la Ley. -/
  enCeutaYMelilla : Bool := false
  /-- [RIRPF 86.1, párrafo 3] El contribuyente ha comunicado que destina cantidades a su vivienda
  habitual. -/
  destinaCantidadesAViviendaHabitual : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 82.3.ª] [RIRPF 85] Cuota de retención del procedimiento general. -/
def CalculoDeRetencion.cuota (c : CalculoDeRetencion) : Centimos :=
  cuotaDeRetencionConAnualidades c.base c.minimo c.anualidadesPorAlimentos

/-- [RIRPF 85.3] Cuota de retención minorada en la parte proporcional de las retribuciones de la relación
laboral o estatutaria. -/
def CalculoDeRetencion.cuotaConLaReduccion (c : CalculoDeRetencion) : Centimos :=
  cuotaConLaReduccionDel85Tres c.cuota c.retribucionesDeLaRelacionLaboral c.cuantiaTotal c.anio

/-- [RIRPF 85.4] Cuota de retención con el límite del 43 por ciento. -/
def CalculoDeRetencion.cuotaFinal (c : CalculoDeRetencion) : Centimos :=
  cuotaConElLimiteDel85Cuatro c.cuotaConLaReduccion c.cuantiaTotal c.minimoExcluidoDeRetencion

/-- [RIRPF 82.4.ª] [RIRPF 86] [RIRPF 80.2] Tipo de retención del procedimiento general: tipo del
art. 86.1 sobre la base, reducción por vivienda habitual, reducción del 60 por ciento de Ceuta y Melilla
sobre ese mismo tipo y, por último, el tipo mínimo del art. 86.2. -/
def CalculoDeRetencion.tipo (c : CalculoDeRetencion) : PuntosBasicos :=
  tipoConElMinimo
    (tipoConLaReduccionDeCeutaYMelilla
      (tipoConLaReduccionPorViviendaHabitual
        (tipoDeRetencionSobreLaBase c.base c.minimo c.cuotaFinal c.cuantiaTotal)
        c.destinaCantidadesAViviendaHabitual c.cuantiaTotal)
      c.enCeutaYMelilla)
    c.claseDeRelacion c.enCeutaYMelilla

/-- [RIRPF 82.5.ª] Importe de la retención: el tipo de retención aplicado a la cuantía total de las
retribuciones, con las regularizaciones que procedan. -/
def CalculoDeRetencion.importe (c : CalculoDeRetencion) : Centimos :=
  aplicarPB c.cuantiaTotal c.tipo

/-- [RIRPF 82] Retención de un trabajador con 21.000 euros de retribución, base de 20.000 y mínimo de
5.550 euros. -/
def retencionDeUnTrabajador : CalculoDeRetencion where
  cuantiaTotal := euros 21000
  base := euros 20000
  minimo := euros 5550

example : retencionDeUnTrabajador.cuota = eurosC 3123 0 := by decide
example : retencionDeUnTrabajador.tipo = 1487 := by decide
example : retencionDeUnTrabajador.importe = eurosC 3122 70 := by decide

/-- [RIRPF 80.2] El mismo trabajador con los rendimientos obtenidos en Ceuta o Melilla. -/
def retencionDeUnTrabajadorEnCeuta : CalculoDeRetencion :=
  { retencionDeUnTrabajador with enCeutaYMelilla := true }

/-- [RIRPF 80.2] En Ceuta o Melilla el tipo del 14,87 por ciento se reduce al 5,94 y la retención pasa de
3.122,70 a 1.247,40 euros. -/
example : retencionDeUnTrabajadorEnCeuta.tipo = 594 := by decide
example : retencionDeUnTrabajadorEnCeuta.importe = eurosC 1247 40 := by decide

/-- [RIRPF 80.2] [RIRPF 86.2] El mínimo del art. 86.2 se comprueba sobre el tipo ya reducido: la relación
laboral especial de carácter dependiente en Ceuta queda en el 6 por ciento, que es el mínimo que el
propio art. 86.2 fija para Ceuta, y no en el 2,4 que saldría de reducir ese mínimo. -/
example :
    ({ retencionDeUnTrabajadorEnCeuta with claseDeRelacion := .otrasEspecialesDeCaracterDependiente
      }).tipo = 600 := by decide

/-- [RIRPF 86.1, párrafo 3] Con la comunicación de la vivienda habitual el tipo baja dos enteros y la
retención pasa de 3.122,70 a 2.702,70 euros. -/
example :
    ({ retencionDeUnTrabajador with destinaCantidadesAViviendaHabitual := true }).tipo = 1287 := by
  decide
example :
    ({ retencionDeUnTrabajador with destinaCantidadesAViviendaHabitual := true }).importe =
      eurosC 2702 70 := by decide

/-- [RIRPF 86.2] Una relación laboral especial de carácter dependiente eleva el tipo al 15 por ciento
mínimo y la retención a 3.150 euros. -/
example :
    ({ retencionDeUnTrabajador with claseDeRelacion := .otrasEspecialesDeCaracterDependiente }).tipo =
      1500 := by decide
example :
    ({ retencionDeUnTrabajador with claseDeRelacion := .otrasEspecialesDeCaracterDependiente }).importe =
      euros 3150 := by decide

/-- [RIRPF 85.3] En 2027, con 21.000 euros de relación laboral, la minoración de 434,38 euros rebaja la
cuota y la retención. -/
example :
    ({ retencionDeUnTrabajador with anio := 2027, retribucionesDeLaRelacionLaboral := euros 21000
      }).cuotaFinal = eurosC 2688 62 := by decide

/-- [RIRPF 82] La retención nunca supera la cuantía total de las retribuciones cuando el tipo no pasa del
100 por ciento. -/
theorem la_retencion_no_supera_la_retribucion (c : CalculoDeRetencion)
    (h : c.tipo ≤ 10000) : c.importe ≤ c.cuantiaTotal := by
  unfold CalculoDeRetencion.importe
  unfold aplicarPB
  apply Nat.div_le_of_le_mul
  calc c.cuantiaTotal * c.tipo ≤ c.cuantiaTotal * 10000 := Nat.mul_le_mul_left _ h
    _ = 10000 * c.cuantiaTotal := Nat.mul_comm _ _

/-- [RIRPF 87.2] Circunstancias que obligan a regularizar el tipo de retención. -/
inductive CausaDeRegularizacion where
  /-- [RIRPF 87.2.1.º] El trabajador continúa o vuelve a prestar servicios al mismo empleador. -/
  | continuidadTrasElPeriodoInicial
  /-- [RIRPF 87.2.2.º] Se reanuda la prestación por desempleo o se pasa a percibir el subsidio. -/
  | reanudacionDeLaPrestacionPorDesempleo
  /-- [RIRPF 87.2.3.º] Varían las retribuciones o los gastos deducibles tenidos en cuenta. -/
  | variacionDeLasRetribuciones
  /-- [RIRPF 87.2.4.º] El pensionista comienza a percibir nuevas pensiones o aumentan las que ya tenía. -/
  | nuevasPensionesOHaberesPasivos
  /-- [RIRPF 87.2.5.º] El trabajador traslada su residencia por movilidad geográfica. -/
  | trasladoDeResidenciaConMovilidadGeografica
  /-- [RIRPF 87.2.6.º] Aumentan los descendientes o varía su discapacidad. -/
  | variacionDeLosDescendientesODiscapacidad
  /-- [RIRPF 87.2.7.º] Una resolución judicial obliga a satisfacer pensión compensatoria o anualidades
  por alimentos. -/
  | pensionCompensatoriaOAnualidades
  /-- [RIRPF 87.2.8.º] El cónyuge obtiene rentas superiores a 1.500 euros anuales. -/
  | rentasDelConyugeSuperioresA1500
  /-- [RIRPF 87.2.9.º] Cambia la residencia habitual entre Ceuta o Melilla, los territorios forales y el
  resto del territorio español. -/
  | cambioDeResidenciaEntreTerritorios
  /-- [RIRPF 87.2.10.º] Varían el número o las circunstancias de los ascendientes. -/
  | variacionDeLosAscendientes
  /-- [RIRPF 87.2.11.º] Se destinan cantidades a la vivienda habitual o se comunica la no procedencia de
  la reducción. -/
  | viviendaHabitual
  deriving Repr, DecidableEq

/-- [RIRPF 87.2] Las once circunstancias del precepto que obligan a regularizar el tipo de retención. -/
def causasDeRegularizacion : List CausaDeRegularizacion :=
  [ .continuidadTrasElPeriodoInicial
  , .reanudacionDeLaPrestacionPorDesempleo
  , .variacionDeLasRetribuciones
  , .nuevasPensionesOHaberesPasivos
  , .trasladoDeResidenciaConMovilidadGeografica
  , .variacionDeLosDescendientesODiscapacidad
  , .pensionCompensatoriaOAnualidades
  , .rentasDelConyugeSuperioresA1500
  , .cambioDeResidenciaEntreTerritorios
  , .variacionDeLosAscendientes
  , .viviendaHabitual
  ]

/-- Pertenencia de una causa a una lista de causas de regularización. -/
def causasContiene (l : List CausaDeRegularizacion) (causa : CausaDeRegularizacion) : Bool :=
  match l with
  | [] => false
  | x :: xs => decide (x = causa) || causasContiene xs causa

/-- [RIRPF 87.2] ¿Es esta causa una de las que obligan a regularizar el tipo de retención? -/
def esCausaDeRegularizacion (causa : CausaDeRegularizacion) : Bool :=
  causasContiene causasDeRegularizacion causa

example : causasDeRegularizacion.length = 11 := by decide
example : esCausaDeRegularizacion .viviendaHabitual = true := by decide
example : causasDeRegularizacion.head? = some .continuidadTrasElPeriodoInicial := by decide

/-- [RIRPF 87.1] La regularización procede en todas y cada una de las circunstancias del apartado 2. -/
theorem toda_causa_del_apartado_2_obliga_a_regularizar (causa : CausaDeRegularizacion) :
    esCausaDeRegularizacion causa = true := by
  cases causa <;> decide

/-- [RIRPF 87.3] Datos de la regularización del tipo de retención. -/
structure RegularizacionDelTipo where
  /-- [RIRPF 87.3.a)] Nueva cuota de retención calculada con las circunstancias que la motivan. -/
  nuevaCuota : Centimos := 0
  /-- [RIRPF 87.3.b)] Retenciones e ingresos a cuenta practicados hasta ese momento. -/
  retencionesPracticadas : Centimos := 0
  /-- [RIRPF 87.3.c)] Cuantía total de las retribuciones que resten hasta el final del año. -/
  retribucionesQueRestan : Centimos := 0
  /-- [RIRPF 87.5] Rendimientos obtenidos en Ceuta o Melilla con derecho a la deducción del art. 68.4. -/
  enCeutaYMelilla : Bool := false
  /-- [RIRPF 87.3.c)] El contribuyente ha comunicado que destina cantidades a su vivienda habitual. -/
  destinaCantidadesAViviendaHabitual : Bool := false
  deriving Repr, DecidableEq

/-- [RIRPF 87.5] Porcentaje máximo del tipo de retención tras la regularización: 47 por ciento. -/
def porcentajeMaximoTrasLaRegularizacion : PuntosBasicos := 4700

/-- [RIRPF 87.5] Porcentaje máximo cuando todos los rendimientos se obtuvieron en Ceuta o Melilla: 19
por ciento. -/
def porcentajeMaximoTrasLaRegularizacionEnCeutaYMelilla : PuntosBasicos := 1900

/-- [RIRPF 87.3.b)] Diferencia entre la nueva cuota y las retenciones ya practicadas. -/
def RegularizacionDelTipo.diferencia (r : RegularizacionDelTipo) : Centimos :=
  r.nuevaCuota - r.retencionesPracticadas

/-- [RIRPF 87.5] Porcentaje máximo aplicable al nuevo tipo. -/
def RegularizacionDelTipo.porcentajeMaximo (r : RegularizacionDelTipo) : PuntosBasicos :=
  if r.enCeutaYMelilla then porcentajeMaximoTrasLaRegularizacionEnCeutaYMelilla
  else porcentajeMaximoTrasLaRegularizacion

/-- [RIRPF 87.3.c)] Nuevo tipo de retención: la diferencia entre la nueva cuota y lo ya retenido, entre
las retribuciones que restan hasta el final del año, con el porcentaje máximo del apartado 5. -/
def RegularizacionDelTipo.nuevoTipo (r : RegularizacionDelTipo) : PuntosBasicos :=
  if r.retribucionesQueRestan = 0 then 0
  else minCentimos (r.diferencia * 10000 / r.retribucionesQueRestan) r.porcentajeMaximo

/-- [RIRPF 87.3.c)] Nuevo tipo con la reducción de dos enteros por la vivienda habitual. -/
def RegularizacionDelTipo.nuevoTipoConLaReduccionPorVivienda (r : RegularizacionDelTipo) :
    PuntosBasicos :=
  if r.destinaCantidadesAViviendaHabitual then r.nuevoTipo - reduccionPorViviendaHabitual
  else r.nuevoTipo

/-- [RIRPF 87.3] Regularización de un trabajador al que una variación deja 5.000 euros de nueva cuota,
con 2.000 ya retenidos y 15.000 euros de retribuciones pendientes. -/
def regularizacionDeUnTrabajador : RegularizacionDelTipo where
  nuevaCuota := euros 5000
  retencionesPracticadas := euros 2000
  retribucionesQueRestan := euros 15000

example : regularizacionDeUnTrabajador.nuevoTipo = 2000 := by decide
example : ({ regularizacionDeUnTrabajador with nuevaCuota := euros 50000, retencionesPracticadas := 0, retribucionesQueRestan := euros 10000 }).nuevoTipo = 4700 := by decide
example : ({ regularizacionDeUnTrabajador with nuevaCuota := euros 50000, retencionesPracticadas := 0, retribucionesQueRestan := euros 10000, enCeutaYMelilla := true }).nuevoTipo = 1900 := by decide
example : ({ regularizacionDeUnTrabajador with nuevaCuota := euros 50000, retencionesPracticadas := 0, retribucionesQueRestan := euros 10000, destinaCantidadesAViviendaHabitual := true }).nuevoTipoConLaReduccionPorVivienda = 4500 := by decide
example : ({ regularizacionDeUnTrabajador with retribucionesQueRestan := 0 }).nuevoTipo = 0 := by decide

/-- [RIRPF 87.5] El nuevo tipo de retención nunca supera el 47 por ciento, ni el 19 en Ceuta y
Melilla. -/
theorem el_nuevo_tipo_no_supera_el_maximo (r : RegularizacionDelTipo) :
    r.nuevoTipo ≤ porcentajeMaximoTrasLaRegularizacion := by
  unfold RegularizacionDelTipo.nuevoTipo
  split
  · exact Nat.zero_le _
  · refine Nat.le_trans (minCentimos_le_derecha _ _) ?_
    unfold RegularizacionDelTipo.porcentajeMaximo
    split
    · decide
    · decide

/-- [RIRPF 87.3.c)] Sin retribuciones pendientes no hay nuevo tipo de retención. -/
theorem sin_retribuciones_pendientes_no_hay_nuevo_tipo (r : RegularizacionDelTipo)
    (h : r.retribucionesQueRestan = 0) : r.nuevoTipo = 0 := by
  unfold RegularizacionDelTipo.nuevoTipo
  simp [h]

/-- [RIRPF 87.4] Días de antelación a la confección de las nóminas que exigen las comunicaciones del
perceptor. -/
def diasDeAntelacionANominas : Nat := 5

/-- [RIRPF 87.4] Meses en que el pagador puede regularizar el tipo respecto de las variaciones de los
trimestres anteriores: abril, julio y octubre. -/
def mesesDeRegularizacionDelTipo : List Nat := [4, 7, 10]

/-- [RIRPF 87.4] Pertenencia a una lista de meses. -/
def listaContiene (l : List Nat) (n : Nat) : Bool :=
  match l with
  | [] => false
  | x :: xs => decide (x = n) || listaContiene xs n

/-- Una lista de un solo mes contiene exactamente ese mes. -/
theorem listaContiene_singleton (x n : Nat) : listaContiene [x] n = decide (x = n) := by
  simp [listaContiene]

example : listaContiene mesesDeRegularizacionDelTipo 4 = true := by decide
example : listaContiene mesesDeRegularizacionDelTipo 7 = true := by decide
example : listaContiene mesesDeRegularizacionDelTipo 10 = true := by decide
example : listaContiene mesesDeRegularizacionDelTipo 5 = false := by decide

/-- [RIRPF 88.4] Plazo de diez días para comunicar las variaciones que elevan el tipo de retención. -/
def diasParaComunicarLasVariacionesQueElevanElTipo : Nat := 10

/-- [RIRPF 88.3] [RIRPF 88.4] Una comunicación surte efecto si llega dentro de su plazo y con cinco días
de antelación a la confección de la nómina. -/
def comunicacionSurteEfecto (diasDesdeLaVariacion diasHastaLaNomina : Nat) : Bool :=
  decide (diasDesdeLaVariacion ≤ diasParaComunicarLasVariacionesQueElevanElTipo) &&
    decide (diasDeAntelacionANominas ≤ diasHastaLaNomina)

example : comunicacionSurteEfecto 10 5 = true := by decide
example : comunicacionSurteEfecto 11 5 = false := by decide
example : comunicacionSurteEfecto 3 4 = false := by decide
example : comunicacionSurteEfecto 0 20 = true := by decide

/-- [RIRPF 88.4] Una variación comunicada fuera del plazo de diez días no surte efecto, aunque reste
tiempo suficiente para confeccionar la nómina. -/
theorem fuera_del_plazo_de_diez_dias_no_hay_efecto (diasHastaLaNomina : Nat) :
    comunicacionSurteEfecto (diasParaComunicarLasVariacionesQueElevanElTipo + 1) diasHastaLaNomina =
      false := by
  unfold comunicacionSurteEfecto diasParaComunicarLasVariacionesQueElevanElTipo
  simp

/-- [RIRPF 88.2] La falta de comunicación de las circunstancias personales y familiares determina que el
pagador aplique el tipo de retención sin tenerlas en cuenta. -/
def aplicaElTipoSinLasCircunstancias (comunicoLasCircunstancias : Bool) : Bool :=
  !comunicoLasCircunstancias

example : aplicaElTipoSinLasCircunstancias false = true := by decide
example : aplicaElTipoSinLasCircunstancias true = false := by decide

/-- [RIRPF 88.2] Quien no comunica sus circunstancias no puede exigir que el pagador las aplique. -/
theorem sin_comunicacion_el_pagador_no_aplica_las_circunstancias (b : Bool) :
    aplicaElTipoSinLasCircunstancias b = !b := rfl

/-- [RIRPF 88.5] El contribuyente puede solicitar por escrito tipos de retención superiores a los que
resulten del procedimiento, con al menos cinco días de antelación a la confección de las nóminas. -/
def solicitudDeTipoDeRetencionSuperior (tipoCalculado tipoSolicitado : PuntosBasicos)
    (diasHastaLaNomina : Nat) : Bool :=
  decide (tipoCalculado ≤ tipoSolicitado) && decide (diasDeAntelacionANominas ≤ diasHastaLaNomina)

example : solicitudDeTipoDeRetencionSuperior 1487 2000 5 = true := by decide
example : solicitudDeTipoDeRetencionSuperior 1487 1000 10 = false := by decide
example : solicitudDeTipoDeRetencionSuperior 1487 2000 4 = false := by decide

/-- ¿Es el tipo solicitado inferior al que resulta del procedimiento? -/
def solicitudPorDebajoDelTipoCalculado (calculado solicitado : PuntosBasicos) : Bool :=
  decide (solicitado < calculado)

/-- [RIRPF 88.5] El pagador no puede ser obligado a aplicar un tipo inferior al que resulta del
procedimiento: la solicitud solo procede para tipos superiores o iguales. -/
theorem solo_cabe_solicitar_tipos_superiores (calculado solicitado : PuntosBasicos) (dias : Nat)
    (h : solicitudPorDebajoDelTipoCalculado calculado solicitado = true) :
    solicitudDeTipoDeRetencionSuperior calculado solicitado dias = false := by
  unfold solicitudPorDebajoDelTipoCalculado at h
  have hlt : solicitado < calculado := of_decide_eq_true h
  have hnle : ¬ calculado ≤ solicitado := Nat.not_le.mpr hlt
  have hle : decide (calculado ≤ solicitado) = false := by
    cases hh : decide (calculado ≤ solicitado) with
    | false => rfl
    | true => exact absurd (of_decide_eq_true hh) hnle
  unfold solicitudDeTipoDeRetencionSuperior
  rw [hle]
  simp

/-- [RIRPF 88.1] Comunicación de la vivienda habitual al pagador cuando se perciben rendimientos de dos
o más pagadores: solo cabe si la cuantía total es inferior a 33.007,2 euros y nunca para obras de
construcción o ampliación. -/
def puedeComunicarLaViviendaHabitual (cuantiaTotalDeTodosLosPagadores : Centimos)
    (hayVariosPagadores : Bool) (construccionOAmpliacion : Bool) : Bool :=
  !construccionOAmpliacion &&
    (!hayVariosPagadores ||
      decide (cuantiaTotalDeTodosLosPagadores < umbralDeLaReduccionPorViviendaHabitual))

example : puedeComunicarLaViviendaHabitual (euros 20000) false false = true := by decide
example : puedeComunicarLaViviendaHabitual (euros 20000) true false = true := by decide
example : puedeComunicarLaViviendaHabitual (euros 33008) true false = false := by decide
example : puedeComunicarLaViviendaHabitual (euros 20000) false true = false := by decide

/-- [RIRPF 88.1] Las cantidades destinadas a la construcción o ampliación de la vivienda nunca permiten
la comunicación, sea cual sea su importe. -/
theorem la_construccion_o_ampliacion_impide_la_comunicacion (cuantia : Centimos)
    (varios : Bool) : puedeComunicarLaViviendaHabitual cuantia varios true = false := by
  unfold puedeComunicarLaViviendaHabitual
  simp

/-- [RIRPF 89.A.1] Importe íntegro anual máximo de las prestaciones pasivas para el procedimiento
especial: 22.000 euros. -/
def umbralDeLasPrestacionesPasivas : Centimos := euros 22000

/-- [RIRPF 89.A.2.b)] Plazo máximo de la Administración para entregar la comunicación de retenciones:
diez días. -/
def diasDeLaAdministracionParaComunicar : Nat := 10

example : diasDeLaAdministracionParaComunicar = 10 := by decide

/-- [RIRPF 89.A.2.b)] Día tope para trasladar las comunicaciones a los pagadores: 30 de abril. -/
def diaTopeParaTrasladarLasComunicaciones : Nat := 30

/-- [RIRPF 89.A.2.b)] Mes tope para trasladar las comunicaciones a los pagadores: abril. -/
def mesTopeParaTrasladarLasComunicaciones : Nat := 4

/-- [RIRPF 89.A.4.b)] Tolerancia entre las prestaciones comunicadas y las efectivamente satisfechas: 300
euros anuales. -/
def toleranciaDeLasPrestaciones : Centimos := euros 300

/-- [RIRPF 89.A.1] Requisitos del procedimiento especial de las prestaciones pasivas. -/
structure PrestacionPasiva where
  /-- Las prestaciones se perciben en forma de renta. -/
  sePercibeEnFormaDeRenta : Bool := true
  /-- Importe íntegro anual de las prestaciones. -/
  importeIntegroAnual : Centimos := 0
  /-- Número de pagadores de las prestaciones. -/
  numeroDePagadores : Nat := 1
  /-- Todos los pagadores están obligados a practicar retención. -/
  todosLosPagadoresObligadosARetener : Bool := true
  deriving Repr, DecidableEq

/-- [RIRPF 89.A.1] El procedimiento especial exige renta, importe no superior a 22.000 euros, más de un
pagador y que todos estén obligados a retener. -/
def PrestacionPasiva.reuneLosRequisitos (p : PrestacionPasiva) : Bool :=
  p.sePercibeEnFormaDeRenta && decide (p.importeIntegroAnual ≤ umbralDeLasPrestacionesPasivas) &&
    decide (1 < p.numeroDePagadores) && p.todosLosPagadoresObligadosARetener

example : (PrestacionPasiva.mk true (euros 20000) 2 true).reuneLosRequisitos = true := by decide
example : (PrestacionPasiva.mk true (euros 20000) 1 true).reuneLosRequisitos = false := by decide
example : (PrestacionPasiva.mk true (euros 22001) 2 true).reuneLosRequisitos = false := by decide
example : (PrestacionPasiva.mk false (euros 20000) 2 true).reuneLosRequisitos = false := by decide

/-- [RIRPF 89.A.2.a)] La solicitud se presenta durante los meses de enero y febrero. -/
def mesesDeSolicitudDelProcedimientoEspecial : List Nat := [1, 2]

/-- [RIRPF 89.A.1] [RIRPF 89.A.2.a)] La solicitud del procedimiento especial exige los requisitos del
apartado 1 y presentarse en enero o febrero. -/
def PrestacionPasiva.solicitudEnPlazo (p : PrestacionPasiva) (mes : Nat) : Bool :=
  p.reuneLosRequisitos && listaContiene mesesDeSolicitudDelProcedimientoEspecial mes

example : (PrestacionPasiva.mk true (euros 20000) 2 true).solicitudEnPlazo 1 = true := by decide
example : (PrestacionPasiva.mk true (euros 20000) 2 true).solicitudEnPlazo 3 = false := by decide

/-- [RIRPF 89.A.2.b)] El traslado a los pagadores debe hacerse antes del 30 de abril. -/
def trasladoDentroDelPlazo (mes dia : Nat) : Bool :=
  decide (mes < mesTopeParaTrasladarLasComunicaciones) ||
    (decide (mes = mesTopeParaTrasladarLasComunicaciones) &&
      decide (dia ≤ diaTopeParaTrasladarLasComunicaciones))

example : trasladoDentroDelPlazo 4 30 = true := by decide
example : trasladoDentroDelPlazo 4 31 = false := by decide
example : trasladoDentroDelPlazo 5 1 = false := by decide
example : trasladoDentroDelPlazo 1 15 = true := by decide

/-- [RIRPF 89.A.2.b)] Pasado abril, el traslado queda fuera de plazo. -/
theorem en_mayo_el_traslado_esta_fuera_de_plazo (dia : Nat) :
    trasladoDentroDelPlazo 5 dia = false := by
  unfold trasladoDentroDelPlazo mesTopeParaTrasladarLasComunicaciones
  simp

/-- [RIRPF 89.A.2.c)] Tipo de retención sobre las prestaciones pendientes: la diferencia entre las
retenciones anuales y las ya practicadas, entre las prestaciones pendientes hasta el final del
ejercicio. -/
def tipoSobreLasPrestacionesPendientes (retencionesAnuales retencionesPracticadas
    prestacionesPendientes : Centimos) : PuntosBasicos :=
  if prestacionesPendientes = 0 then 0
  else (retencionesAnuales - retencionesPracticadas) * 10000 / prestacionesPendientes

example :
    tipoSobreLasPrestacionesPendientes (euros 3000) (euros 1000) (euros 10000) = 2000 := by decide
example : tipoSobreLasPrestacionesPendientes (euros 3000) (euros 1000) 0 = 0 := by decide

/-- [RIRPF 89.A.4.b)] Existe diferencia relevante cuando lo satisfecho difiere de lo comunicado en más de
300 euros anuales. -/
def existeDiferenciaRelevante (importeComunicado importeSatisfecho : Centimos) : Bool :=
  decide (toleranciaDeLasPrestaciones < diferenciaAbsoluta importeComunicado importeSatisfecho)

example : existeDiferenciaRelevante (euros 10000) (euros 10300) = false := by decide
example : existeDiferenciaRelevante (euros 10000) (euros 10301) = true := by decide
example : existeDiferenciaRelevante (euros 10000) (euros 9700) = false := by decide
example : existeDiferenciaRelevante (euros 10000) (euros 9699) = true := by decide

/-- [RIRPF 89.A.4.b)] La tolerancia de 300 euros se mide en los dos sentidos: un exceso y un defecto de
la misma cuantía se tratan igual. -/
theorem la_tolerancia_se_mide_en_los_dos_sentidos (comunicado satisfecho : Centimos) :
    existeDiferenciaRelevante comunicado satisfecho =
      existeDiferenciaRelevante satisfecho comunicado := by
  unfold existeDiferenciaRelevante diferenciaAbsoluta maxCentimos
  simp only [Nat.max_comm]

/-- [RIRPF 89.A.3] El procedimiento especial tiene vigencia exclusivamente anual: un ejercicio. -/
def vigenciaAnualDelProcedimientoEspecial : Nat := 1

/-- [RIRPF 89.A.3] El procedimiento especial es irrevocable para el ejercicio respecto del que se
solicitó. -/
def esIrrevocableElProcedimientoEspecial : Bool := true

/-- [RIRPF 89.A.3] Meses en que el contribuyente puede renunciar expresamente al procedimiento ante cada
pagador: noviembre y diciembre. -/
def mesesDeRenunciaAlProcedimientoEspecial : List Nat := [11, 12]

/-- [RIRPF 89.A.3] La renuncia al procedimiento especial solo cabe en noviembre o diciembre. -/
def renunciaAlProcedimientoEspecialEnPlazo (mes : Nat) : Bool :=
  listaContiene mesesDeRenunciaAlProcedimientoEspecial mes

example : renunciaAlProcedimientoEspecialEnPlazo 11 = true := by decide
example : renunciaAlProcedimientoEspecialEnPlazo 10 = false := by decide
example : vigenciaAnualDelProcedimientoEspecial = 1 := by decide

/-- [RIRPF 89.A.3] El procedimiento no se prorroga por sí solo: cada ejercicio exige nueva solicitud, de
modo que su vigencia es de un año. -/
theorem la_vigencia_del_procedimiento_es_anual :
    vigenciaAnualDelProcedimientoEspecial = 1 ∧ esIrrevocableElProcedimientoEspecial = true := by
  decide

/-- [RIRPF 89.B] Permanencia en territorio español que hace previsible la condición de contribuyente:
más de 183 días. -/
def diasDePermanenciaParaSerContribuyente : Nat := 183

/-- [RIRPF 89.B.2] Días hábiles para que la Administración expida el documento acreditativo: diez. -/
def diasHabilesParaElDocumentoAcreditativo : Nat := 10

example : diasHabilesParaElDocumentoAcreditativo = 10 := by decide

/-- [RIRPF 89.B.1] La comunicación del trabajador desplazado exige una permanencia previsible superior a
183 días. -/
def permanenciaPrevisibleSuficiente (dias : Nat) : Bool :=
  decide (diasDePermanenciaParaSerContribuyente < dias)

example : permanenciaPrevisibleSuficiente 183 = false := by decide
example : permanenciaPrevisibleSuficiente 184 = true := by decide

/-- [RIRPF 89.B.1] Los 183 días son un umbral estricto: con 183 días de permanencia previsible no nace la
condición de contribuyente por este cauce. -/
theorem los_183_dias_son_un_umbral_estricto :
    permanenciaPrevisibleSuficiente diasDePermanenciaParaSerContribuyente = false := by
  decide

/-! ## Artículo 68: obligaciones formales, contables y registrales -/

/-- [RIRPF 68.3] [RIRPF 68.5] Libros registro que puede exigir el Reglamento. -/
inductive LibroRegistro where
  /-- [RIRPF 68.3.a)] Libro registro de ventas e ingresos. -/
  | ventasEIngresos
  /-- [RIRPF 68.3.b)] Libro registro de compras y gastos. -/
  | comprasYGastos
  /-- [RIRPF 68.3.c)] Libro registro de bienes de inversión. -/
  | bienesDeInversion
  /-- [RIRPF 68.5.a)] Libro registro de ingresos. -/
  | ingresos
  /-- [RIRPF 68.5.b)] Libro registro de gastos. -/
  | gastos
  /-- [RIRPF 68.5.d)] Libro registro de provisiones de fondos y suplidos. -/
  | provisionesDeFondosYSuplidos
  deriving Repr, DecidableEq

/-- [RIRPF 68.2] Método de determinación del rendimiento neto de las actividades económicas. -/
inductive MetodoDeDeterminacion where
  /-- Modalidad normal del método de estimación directa. -/
  | estimacionDirectaNormal
  /-- Modalidad simplificada del método de estimación directa. -/
  | estimacionDirectaSimplificada
  /-- Método de estimación objetiva. -/
  | estimacionObjetiva
  deriving Repr, DecidableEq

/-- [RIRPF 68.3] Clase de actividad económica a efectos de los libros registro. -/
inductive ClaseDeActividad where
  /-- Actividad empresarial de carácter mercantil. -/
  | empresarialMercantil
  /-- Actividad empresarial que no tiene carácter mercantil. -/
  | empresarialNoMercantil
  /-- Actividad profesional. -/
  | profesional
  deriving Repr, DecidableEq

/-- [RIRPF 68.2] La actividad empresarial mercantil en la modalidad normal obliga a llevar contabilidad
ajustada al Código de Comercio. -/
def llevaContabilidadMercantil (m : MetodoDeDeterminacion) (cl : ClaseDeActividad) : Bool :=
  decide (m = .estimacionDirectaNormal) && decide (cl = .empresarialMercantil)

example : llevaContabilidadMercantil .estimacionDirectaNormal .empresarialMercantil = true := by decide
example : llevaContabilidadMercantil .estimacionDirectaSimplificada .empresarialMercantil = false := by
  decide
example : llevaContabilidadMercantil .estimacionDirectaNormal .profesional = false := by decide

/-- [RIRPF 68.3] [RIRPF 68.4] [RIRPF 68.5] Libros registro de la estimación directa: los tres del
apartado 3 para la actividad empresarial no mercantil y para la simplificada, los cuatro del apartado 5
para las actividades profesionales y ninguno para la actividad mercantil en la modalidad normal, que
lleva contabilidad ajustada al Código de Comercio. -/
def librosRegistroDeLaEstimacionDirecta (m : MetodoDeDeterminacion) (cl : ClaseDeActividad) :
    List LibroRegistro :=
  match cl with
  | .profesional => [.ingresos, .gastos, .bienesDeInversion, .provisionesDeFondosYSuplidos]
  | .empresarialMercantil =>
    if llevaContabilidadMercantil m cl then []
    else [.ventasEIngresos, .comprasYGastos, .bienesDeInversion]
  | .empresarialNoMercantil => [.ventasEIngresos, .comprasYGastos, .bienesDeInversion]

/-- [RIRPF 68.3] [RIRPF 68.5] Pertenencia de un libro a la lista de libros obligatorios. -/
def librosContiene (libros : List LibroRegistro) (l : LibroRegistro) : Bool :=
  match libros with
  | [] => false
  | x :: xs => decide (x = l) || librosContiene xs l

example : librosRegistroDeLaEstimacionDirecta .estimacionDirectaNormal .empresarialMercantil = [] := by
  decide
example :
    librosRegistroDeLaEstimacionDirecta .estimacionDirectaNormal .empresarialNoMercantil =
      [.ventasEIngresos, .comprasYGastos, .bienesDeInversion] := by decide
example :
    librosRegistroDeLaEstimacionDirecta .estimacionDirectaSimplificada .empresarialMercantil =
      [.ventasEIngresos, .comprasYGastos, .bienesDeInversion] := by decide
example :
    (librosRegistroDeLaEstimacionDirecta .estimacionDirectaNormal .profesional).length = 4 := by decide
example :
    librosContiene (librosRegistroDeLaEstimacionDirecta .estimacionDirectaSimplificada .profesional)
      .provisionesDeFondosYSuplidos = true := by decide
example :
    librosContiene (librosRegistroDeLaEstimacionDirecta .estimacionDirectaNormal .empresarialMercantil)
      .ventasEIngresos = false := by decide

/-- [RIRPF 68.10] El contribuyente obligado a llevar contabilidad ajustada al Código de Comercio que no
sea del apartado 2 sigue obligado a los libros registro: el profesional conserva sus cuatro libros. -/
theorem el_profesional_conserva_sus_libros (m : MetodoDeDeterminacion) :
    librosRegistroDeLaEstimacionDirecta m .profesional =
      [.ingresos, .gastos, .bienesDeInversion, .provisionesDeFondosYSuplidos] := by
  cases m <;> rfl

/-- [RIRPF 68.3.c)] [RIRPF 68.5.c)] Todo contribuyente de la estimación directa que no lleve contabilidad
tiene el libro registro de bienes de inversión. -/
theorem la_estimacion_directa_incluye_bienes_de_inversion (m : MetodoDeDeterminacion)
    (cl : ClaseDeActividad) (h : librosRegistroDeLaEstimacionDirecta m cl ≠ []) :
    librosContiene (librosRegistroDeLaEstimacionDirecta m cl) .bienesDeInversion = true := by
  cases cl with
  | profesional => cases m <;> decide
  | empresarialNoMercantil => cases m <;> decide
  | empresarialMercantil =>
    cases m with
    | estimacionDirectaNormal =>
      simp [librosRegistroDeLaEstimacionDirecta, llevaContabilidadMercantil] at h
    | estimacionDirectaSimplificada => decide
    | estimacionObjetiva => decide

/-- [RIRPF 68.6] [RIRPF 68.7] Libros registro de la estimación objetiva: el de bienes de inversión si se
deducen amortizaciones y el de ventas o ingresos en las actividades cuyo rendimiento neto se determina
por el volumen de operaciones. -/
def librosRegistroDeLaEstimacionObjetiva (deduceAmortizaciones actividadPorVolumenDeOperaciones : Bool) :
    List LibroRegistro :=
  (if deduceAmortizaciones then [.bienesDeInversion] else []) ++
    (if actividadPorVolumenDeOperaciones then [.ventasEIngresos] else [])

example : librosRegistroDeLaEstimacionObjetiva false false = [] := by decide
example : librosRegistroDeLaEstimacionObjetiva true false = [.bienesDeInversion] := by decide
example : librosRegistroDeLaEstimacionObjetiva false true = [.ventasEIngresos] := by decide
example :
    librosRegistroDeLaEstimacionObjetiva true true = [.bienesDeInversion, .ventasEIngresos] := by
  decide

/-- [RIRPF 68.6] La estimación objetiva obliga a conservar las facturas numeradas por orden de fechas y
agrupadas por trimestres. -/
def conservaFacturasPorTrimestres : Bool := true

example : conservaFacturasPorTrimestres = true := by decide

/-- [RIRPF 68.7] Quien deduce amortizaciones en la estimación objetiva lleva el libro registro de bienes
de inversión. -/
theorem la_objetiva_con_amortizaciones_lleva_bienes_de_inversion
    (actividadPorVolumenDeOperaciones : Bool) :
    librosContiene (librosRegistroDeLaEstimacionObjetiva true actividadPorVolumenDeOperaciones)
      .bienesDeInversion = true := by
  cases actividadPorVolumenDeOperaciones <;> decide

/-- [RIRPF 68.1] Plazo máximo de conservación de los justificantes: el de prescripción del derecho a
liquidar la deuda tributaria. -/
def plazoDePrescripcionAnios : Nat := 4

/-- [RIRPF 68.1] El deber de conservar los justificantes alcanza hasta el plazo máximo de prescripción. -/
def estaDentroDelDeberDeConservacion (aniosTranscurridos : Nat) : Bool :=
  decide (aniosTranscurridos ≤ plazoDePrescripcionAnios)

example : estaDentroDelDeberDeConservacion 4 = true := by decide
example : estaDentroDelDeberDeConservacion 5 = false := by decide

/-- [RIRPF 68.1] Pasado el plazo de prescripción cesa el deber de conservación. -/
theorem pasado_el_plazo_de_prescripcion_cesa_el_deber (anios : Nat)
    (h : plazoDePrescripcionAnios < anios) : estaDentroDelDeberDeConservacion anios = false := by
  unfold estaDentroDelDeberDeConservacion
  simp [Nat.not_le.mpr h]

/-- [RIRPF 68.8] Las entidades en régimen de atribución de rentas llevan unos únicos libros obligatorios,
sin perjuicio de la atribución de rendimientos a sus socios, herederos, comuneros o partícipes. -/
def librosDeLaEntidadEnAtribucion (m : MetodoDeDeterminacion) (cl : ClaseDeActividad)
    (_numSocios : Nat) : List LibroRegistro :=
  librosRegistroDeLaEstimacionDirecta m cl

/-- [RIRPF 68.8] El número de socios, herederos, comuneros o partícipes no multiplica los libros de la
entidad en atribución. -/
theorem los_libros_de_la_entidad_no_dependen_del_numero_de_socios (s t : Nat)
    (m : MetodoDeDeterminacion) (cl : ClaseDeActividad) :
    librosDeLaEntidadEnAtribucion m cl s = librosDeLaEntidadEnAtribucion m cl t := rfl

/-! ## Plazos de las opciones, renuncias y comunicaciones reglamentarias -/

/-- Momento en que puede ejercerse una opción o presentarse una renuncia reglamentaria. -/
inductive MomentoDeEjercicio where
  /-- [RIRPF 7.2.1.º] Se manifiesta en la declaración del Impuesto. -/
  | enLaDeclaracion
  /-- [RIRPF 29.1] [RIRPF 33.1.a)] Durante determinados meses del año anterior al que debe surtir
  efecto. -/
  | enMesesDelAnioAnterior (meses : List Nat)
  /-- [RIRPF 29.1] [RIRPF 33.1.a)] Al presentar la declaración censal de inicio de actividad. -/
  | alIniciarLaActividad
  /-- [RIRPF 33.1.b)] Al efectuar el pago fraccionado del primer trimestre del año. -/
  | enElPrimerPagoFraccionado
  /-- [RIRPF 116.1] En un plazo de meses contados desde un hecho. -/
  | enPlazoDeMesesDesdeElHecho (meses : Nat)
  /-- [RIRPF 117.1] Durante los meses de noviembre y diciembre anteriores al año en que surte efecto. -/
  | enNoviembreYDiciembre
  deriving Repr, DecidableEq

/-- Meses de noviembre y diciembre, para la renuncia al régimen de los desplazados. -/
def noviembreYDiciembre : List Nat := [11, 12]

/-- ¿Admite este momento del ejercicio el mes indicado? -/
def MomentoDeEjercicio.admiteElMes : MomentoDeEjercicio → Nat → Bool
  | .enLaDeclaracion, _ => true
  | .enMesesDelAnioAnterior meses, mes => listaContiene meses mes
  | .alIniciarLaActividad, _ => true
  | .enElPrimerPagoFraccionado, mes => decide (mes ≤ 3)
  | .enPlazoDeMesesDesdeElHecho _, _ => true
  | .enNoviembreYDiciembre, mes => listaContiene noviembreYDiciembre mes

/-- ¿Admite alguno de estos momentos el mes indicado? -/
def admiteAlgunMes (momentos : List MomentoDeEjercicio) (mes : Nat) : Bool :=
  match momentos with
  | [] => false
  | m :: ms => m.admiteElMes mes || admiteAlgunMes ms mes

/-- Plazo de una opción, renuncia o comunicación reglamentaria. -/
structure PlazoDeOpcion where
  /-- Momentos en que puede ejercerse. -/
  momentos : List MomentoDeEjercicio := [.enLaDeclaracion]
  /-- Años mínimos de permanencia en la opción ejercida. -/
  aniosMinimosDePermanencia : Nat := 0
  /-- La opción se prorroga tácitamente por años mientras no se revoque. -/
  prorrogaTacita : Bool := false
  /-- Surte efecto desde el año siguiente al de su ejercicio. -/
  surteEfectoEnElAnioSiguiente : Bool := true
  deriving Repr, DecidableEq

/-- ¿Puede ejercerse la opción en el mes indicado? -/
def PlazoDeOpcion.admiteElMes (p : PlazoDeOpcion) (mes : Nat) : Bool :=
  admiteAlgunMes p.momentos mes

/-- [RIRPF 7.2.1.º] Opción por el criterio de cobros y pagos: se manifiesta en la declaración y debe
mantenerse durante un plazo mínimo de tres años. -/
def opcionPorCobrosYPagos : PlazoDeOpcion where
  momentos := [.enLaDeclaracion]
  aniosMinimosDePermanencia := 3

/-- [RIRPF 29.1] Renuncia a la estimación directa simplificada: durante el mes de diciembre anterior, con
efectos para un período mínimo de tres años y prórroga tácita mientras no se revoque. -/
def renunciaALaEstimacionDirectaSimplificada : PlazoDeOpcion where
  momentos := [.enMesesDelAnioAnterior [12]]
  aniosMinimosDePermanencia := 3
  prorrogaTacita := true

/-- [RIRPF 33.1] Renuncia a la estimación objetiva: en diciembre del año anterior, al presentar la
declaración censal de inicio de actividad o con el pago fraccionado del primer trimestre. -/
def renunciaALaEstimacionObjetiva : PlazoDeOpcion where
  momentos := [.enMesesDelAnioAnterior [12], .alIniciarLaActividad, .enElPrimerPagoFraccionado]
  aniosMinimosDePermanencia := 0

/-- [RIRPF 33.1.b)] Renuncia a la estimación objetiva que se entiende efectuada al presentar el pago
fraccionado del primer trimestre en la forma de la estimación directa. -/
def renunciaALaEstimacionObjetivaPorElPagoFraccionado : PlazoDeOpcion where
  momentos := [.enElPrimerPagoFraccionado]
  aniosMinimosDePermanencia := 0

/-- [RIRPF 116.1] Opción por el régimen especial de los trabajadores desplazados: seis meses desde el
inicio de la actividad o desde la entrada en territorio español. -/
def opcionPorElRegimenDeDesplazados : PlazoDeOpcion where
  momentos := [.enPlazoDeMesesDesdeElHecho 6]
  aniosMinimosDePermanencia := 0
  surteEfectoEnElAnioSiguiente := false

/-- [RIRPF 117.1] Renuncia al régimen de los desplazados: durante los meses de noviembre y diciembre
anteriores al año natural en que la renuncia debe surtir efectos. -/
def renunciaAlRegimenDeDesplazados : PlazoDeOpcion where
  momentos := [.enNoviembreYDiciembre]
  aniosMinimosDePermanencia := 0

example : renunciaALaEstimacionDirectaSimplificada.admiteElMes 12 = true := by decide
example : renunciaALaEstimacionDirectaSimplificada.admiteElMes 11 = false := by decide
example : renunciaALaEstimacionDirectaSimplificada.admiteElMes 1 = false := by decide
example : renunciaALaEstimacionObjetiva.admiteElMes 12 = true := by decide
example : renunciaALaEstimacionObjetivaPorElPagoFraccionado.admiteElMes 2 = true := by decide
example : renunciaALaEstimacionObjetivaPorElPagoFraccionado.admiteElMes 4 = false := by decide
example : renunciaAlRegimenDeDesplazados.admiteElMes 11 = true := by decide
example : renunciaAlRegimenDeDesplazados.admiteElMes 10 = false := by decide
example : opcionPorCobrosYPagos.admiteElMes 6 = true := by decide

/-- [RIRPF 29.1] La renuncia a la estimación directa simplificada solo cabe en el mes de diciembre. -/
theorem la_renuncia_a_la_simplificada_solo_cabe_en_diciembre (mes : Nat) :
    renunciaALaEstimacionDirectaSimplificada.admiteElMes mes = true → mes = 12 := by
  intro h
  unfold PlazoDeOpcion.admiteElMes renunciaALaEstimacionDirectaSimplificada admiteAlgunMes
    MomentoDeEjercicio.admiteElMes at h
  simp [listaContiene_singleton, admiteAlgunMes] at h
  exact Eq.symm h

/-- [RIRPF 117.1] La renuncia al régimen de los desplazados exige que el mes sea noviembre o
diciembre. -/
theorem la_renuncia_al_regimen_exige_noviembre_o_diciembre (mes : Nat)
    (h : renunciaAlRegimenDeDesplazados.admiteElMes mes = true) :
    listaContiene noviembreYDiciembre mes = true := by
  unfold PlazoDeOpcion.admiteElMes renunciaAlRegimenDeDesplazados at h
  simpa [admiteAlgunMes, MomentoDeEjercicio.admiteElMes] using h

/-- [RIRPF 7.2.1.º] La opción por el criterio de cobros y pagos no se limita a ningún mes: se manifiesta
en la declaración. -/
theorem la_opcion_por_cobros_y_pagos_cabe_en_cualquier_mes (mes : Nat) :
    opcionPorCobrosYPagos.admiteElMes mes = true := by
  unfold PlazoDeOpcion.admiteElMes opcionPorCobrosYPagos admiteAlgunMes MomentoDeEjercicio.admiteElMes
  simp

/-- [RIRPF 7.2.2.º] La opción por el criterio de cobros y pagos pierde su eficacia si el contribuyente
debe cumplimentar sus obligaciones contables y registrales con arreglo al art. 68.2 o llevar
contabilidad ajustada al Código de Comercio. -/
def pierdeEficaciaElCobrosYPagos (debeLlevarContabilidadMercantil : Bool) : Bool :=
  debeLlevarContabilidadMercantil

/-- [RIRPF 7.2.2.º] Si el contribuyente queda obligado a la contabilidad mercantil, la opción por cobros
y pagos deja de ser eficaz. -/
theorem la_contabilidad_mercantil_deja_sin_eficacia_la_opcion :
    pierdeEficaciaElCobrosYPagos true = true := rfl

/-- [RIRPF 7.2.3.º] La opción por el criterio de cobros y pagos no se aplica si el contribuyente
desarrolla alguna actividad por la que deba llevar los libros del art. 68.2 o contabilidad conforme al
Código de Comercio. -/
def procedeLaOpcionPorCobrosYPagos (debeLlevarContabilidadMercantil : Bool) : Bool :=
  !debeLlevarContabilidadMercantil

example : procedeLaOpcionPorCobrosYPagos false = true := by decide
example : procedeLaOpcionPorCobrosYPagos true = false := by decide

/-- [RIRPF 7.2.3.º] Donde la opción no cabe tampoco puede tener eficacia: las dos reglas son
complementarias. -/
theorem donde_no_cabe_la_opcion_no_hay_eficacia (b : Bool) :
    procedeLaOpcionPorCobrosYPagos b = !pierdeEficaciaElCobrosYPagos b := rfl

/-- [RIRPF 7.2.1.º] Tres años de permanencia mínima en el criterio de cobros y pagos. -/
theorem el_cobros_y_pagos_se_mantiene_tres_anios :
    opcionPorCobrosYPagos.aniosMinimosDePermanencia = 3 := by decide

/-- [RIRPF 29.1] La renuncia a la estimación directa simplificada se prorroga tácitamente, obliga a tres
años y solo puede presentarse en diciembre. -/
theorem la_renuncia_a_la_simplificada_se_prorroga :
    renunciaALaEstimacionDirectaSimplificada.prorrogaTacita = true ∧
      renunciaALaEstimacionDirectaSimplificada.aniosMinimosDePermanencia = 3 ∧
        renunciaALaEstimacionDirectaSimplificada.admiteElMes 12 = true := by
  decide

/-- [RIRPF 29.2] Límite de la cifra de negocios de la modalidad simplificada: 600.000 euros anuales. -/
def limiteDeLaModalidadSimplificada : Centimos := euros 600000

/-- [RIRPF 29.2] Causa determinante de la exclusión de la modalidad simplificada: haber rebasado el
límite de la cifra de negocios del año inmediato anterior. -/
def excluyeDeLaModalidadSimplificada (cifraDeNegociosDelAnioAnterior : Centimos) : Bool :=
  decide (limiteDeLaModalidadSimplificada < cifraDeNegociosDelAnioAnterior)

example : excluyeDeLaModalidadSimplificada (euros 600000) = false := by decide
example : excluyeDeLaModalidadSimplificada (euros 600001) = true := by decide

/-- [RIRPF 29.2] La exclusión no opera en el mismo año en que se rebasa el límite: surte efectos desde el
inicio del año inmediato posterior. -/
def aniosHastaLosEfectosDeLaExclusion : Nat := 1

example : aniosHastaLosEfectosDeLaExclusion = 1 := by decide

/-- [RIRPF 29.2] La exclusión se mide con la cifra de negocios del año anterior y no con la del año en
curso. -/
theorem la_exclusion_se_mide_con_la_cifra_del_anio_anterior (cifra : Centimos) :
    excluyeDeLaModalidadSimplificada cifra = true → limiteDeLaModalidadSimplificada < cifra := by
  intro h
  unfold excluyeDeLaModalidadSimplificada at h
  exact of_decide_eq_true h

/-- [RIRPF 29.3] La renuncia o la exclusión de la modalidad simplificada obliga a determinar el
rendimiento neto por la modalidad normal durante los tres años siguientes. -/
def aniosEnLaModalidadNormalTrasLaRenuncia : Nat := 3

/-- [RIRPF 34.3] La exclusión de la estimación objetiva supone tres años en la modalidad simplificada. -/
def aniosEnLaSimplificadaTrasLaExclusionDeLaObjetiva : Nat := 3

example : aniosEnLaModalidadNormalTrasLaRenuncia = 3 := by decide
example : aniosEnLaSimplificadaTrasLaExclusionDeLaObjetiva = 3 := by decide

/-- [RIRPF 29.3] [RIRPF 34.3] Las dos exclusiones reglamentarias duran tres años. -/
theorem las_exclusiones_duran_tres_anios :
    aniosEnLaModalidadNormalTrasLaRenuncia = aniosEnLaSimplificadaTrasLaExclusionDeLaObjetiva := rfl

/-- [RIRPF 33.2] La renuncia a la estimación objetiva supone la inclusión en la modalidad simplificada de
la estimación directa. -/
def modalidadTrasLaRenunciaALaEstimacionObjetiva : MetodoDeDeterminacion :=
  .estimacionDirectaSimplificada

example : modalidadTrasLaRenunciaALaEstimacionObjetiva = .estimacionDirectaSimplificada := by decide

/-- [RIRPF 33.2] Quien renuncia a la estimación objetiva pasa a la modalidad simplificada, no a la
modalidad normal. -/
theorem la_renuncia_a_la_objetiva_lleva_a_la_simplificada :
    modalidadTrasLaRenunciaALaEstimacionObjetiva ≠ .estimacionDirectaNormal := by
  unfold modalidadTrasLaRenunciaALaEstimacionObjetiva
  simp

/-- [RIRPF 117.4] Quien renuncia al régimen de los desplazados no puede volver a optar por él. -/
def puedeVolverAOptarTrasLaRenunciaAlRegimen : Bool := false

example : puedeVolverAOptarTrasLaRenunciaAlRegimen = false := by decide

/-- [RIRPF 117.4] La renuncia, que solo cabe en noviembre o diciembre, cierra la opción para siempre. -/
theorem la_renuncia_cierra_la_opcion :
    renunciaAlRegimenDeDesplazados.admiteElMes 11 = true ∧
      puedeVolverAOptarTrasLaRenunciaAlRegimen = false := by
  decide

/-- [RIRPF 42.2] Meses para constituir la renta vitalicia: seis desde la transmisión del elemento
patrimonial. -/
def mesesParaConstituirLaRentaVitalicia : Nat := 6

example : mesesParaConstituirLaRentaVitalicia = 6 := by decide
example : opcionPorElRegimenDeDesplazados.surteEfectoEnElAnioSiguiente = false := by decide

/-- [RIRPF 42.4] Importe máximo reinvertido en rentas vitalicias: 240.000 euros. -/
def importeMaximoEnRentasVitalicias : Centimos := euros 240000

/-- [RIRPF 42.4] Importe que se considera reinvertido en la renta vitalicia, descontadas las
reinversiones anteriores y con el límite de 240.000 euros. -/
def importeReinvertidoEnRentaVitalicia (importe reinversionesAnteriores : Centimos) : Centimos :=
  minCentimos importe (importeMaximoEnRentasVitalicias - reinversionesAnteriores)

example : importeReinvertidoEnRentaVitalicia (euros 200000) 0 = euros 200000 := by decide
example : importeReinvertidoEnRentaVitalicia (euros 100000) (euros 200000) = euros 40000 := by decide
example : importeReinvertidoEnRentaVitalicia (euros 100000) (euros 240000) = 0 := by decide

/-- [RIRPF 42.4] La reinversión en rentas vitalicias nunca supera los 240.000 euros, considerando las
reinversiones anteriores. -/
theorem la_reinversion_en_rentas_vitalicias_no_supera_240_000 (importe reinversionesAnteriores :
    Centimos) :
    importeReinvertidoEnRentaVitalicia importe reinversionesAnteriores ≤
      importeMaximoEnRentasVitalicias := by
  unfold importeReinvertidoEnRentaVitalicia
  exact Nat.le_trans (minCentimos_le_derecha _ _) (Nat.sub_le _ _)

/-- [RIRPF 42.3.b)] Plazo máximo para comenzar a percibir la renta vitalicia: un año desde su
constitución. -/
def mesesMaximosParaComenzarAPercibirLaRenta : Nat := 12

example : mesesMaximosParaComenzarAPercibirLaRenta = 12 := by decide

/-- [RIRPF 42.3.b)] Reducción máxima del importe anual de la renta respecto del año anterior: 5 por
ciento. -/
def porcentajeMaximoDeReduccionDeLaRenta : PuntosBasicos := 500

/-- [RIRPF 42.3.b)] El importe anual de la renta vitalicia no puede decrecer más de un 5 por ciento
respecto del año anterior. -/
def decrecimientoAdmitido (rentaDelAnioAnterior rentaDelAnio : Centimos) : Bool :=
  decide (aplicarPB rentaDelAnioAnterior (10000 - porcentajeMaximoDeReduccionDeLaRenta) ≤ rentaDelAnio)

example : decrecimientoAdmitido (euros 10000) (euros 9500) = true := by decide
example : decrecimientoAdmitido (euros 10000) (euros 9499) = false := by decide

/-- [RIRPF 42.3.b)] Una renta que se mantiene o crece cumple el límite del 5 por ciento. -/
theorem una_renta_que_no_decrece_cumple_el_limite (anterior actual : Centimos)
    (h : anterior ≤ actual) : decrecimientoAdmitido anterior actual = true := by
  unfold decrecimientoAdmitido
  apply decide_eq_true
  refine Nat.le_trans ?_ h
  unfold aplicarPB porcentajeMaximoDeReduccionDeLaRenta
  apply Nat.div_le_of_le_mul
  calc anterior * 9500 ≤ anterior * 10000 := Nat.mul_le_mul_left _ (by decide : 9500 ≤ 10000)
    _ = 10000 * anterior := Nat.mul_comm _ _

/-- [RIRPF 118.2] Plazo de un mes para comunicar la exclusión del régimen de los desplazados. -/
def mesesParaComunicarLaExclusionDelRegimen : Nat := 1

example : mesesParaComunicarLaExclusionDelRegimen = 1 := by decide

/-! ## Propuestas para el núcleo -/

/-! `listaContiene` (pertenencia a una lista de meses), `ordenDeFecha`, `fechaMasMeses`,
`dentroDeMesesSiguientes`, `dentroDeMesesEnAmbosSentidos` y `maxCentimos` no son específicos del
Reglamento del IRPF: los plazos y las comparaciones de fechas los usan también la Ley 39/2015, la Ley
General Tributaria y los reglamentos de desarrollo, y `maxCentimos` completa el `minCentimos` que ya
vive en `LeyEspanola/IRPF/Tipos.lean`. Si otro módulo los necesita, deberían subir a
`Nucleo/Tiempo.lean` o a `LeyEspanola/IRPF/Tipos.lean` en lugar de duplicarse aquí. -/

end LeyEspanola.IRPF.Reglamento
