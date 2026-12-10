import LeyEspanola.IRPF.Tipos

/-!
# Rendimientos del capital inmobiliario e imputación de rentas inmobiliarias (arts. 21 a 24 y 85 de
la LIRPF, DA 55.ª y DT 38.ª)

Formaliza la Sección 1.ª del capítulo II del título I (arts. 21 a 24) y la Sección 1.ª del título X
(art. 85) de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas,
con la disposición adicional quincuagésima quinta y la disposición transitoria trigésima octava,
sobre el texto consolidado de `fuentes/es/BOE-A-2006-20764.md` (última actualización 25/11/2026,
vigente a 1 de enero de 2027).

Se formaliza:
* la calificación de una utilidad como rendimiento del capital y la exclusión de los elementos
  afectos a actividades económicas, con la regla de la transmisión de la titularidad ([LIRPF 21.1],
  [LIRPF 21.2.a], [LIRPF 21.2.b]);
* los rendimientos íntegros del capital inmobiliario y el cómputo del importe satisfecho por el
  adquirente con el IVA o el IGIC excluido ([LIRPF 22.1], [LIRPF 22.2]);
* los gastos deducibles del art. 23.1: gastos necesarios ([LIRPF 23.1.a]) con el límite conjunto de
  intereses, financiación, reparación y conservación y el exceso compensable en los cuatro
  ejercicios siguientes ([LIRPF 23.1.a.1.º]), tributos, tasas y recargos ([LIRPF 23.1.a.2.º]),
  saldos de dudoso cobro ([LIRPF 23.1.a.3.º]), servicios personales de terceros ([LIRPF 23.1.a.4.º])
  y amortización con el límite del 3 por ciento ([LIRPF 23.1.b]);
* las reducciones por arrendamiento de vivienda: la del texto vigente ([LIRPF 23.2]), las de las
  redacciones a las que remite la DT 38.ª ([LIRPF DT38.1], [LIRPF DT38.2]), la del 80 por ciento de
  la prórroga tácita ([LIRPF 23.2]) y su aplicación, con independencia de la fecha del contrato, a las
  prórrogas cuyo plazo mínimo de cinco años del art. 9 de la LAU se produzca después del 1 de diciembre
  de 2026 ([LIRPF DT38, párrafo tercero]), los requisitos de la autoliquidación previa al procedimiento y del art. 17.6
  de la LAU, y la regla de la reducción de mayor cuantía ([LIRPF 23.2]);
* la reducción del 30 por ciento por rendimientos con período de generación superior a dos años o
  notoriamente irregulares, con el tope de 300.000 euros ([LIRPF 23.3]);
* el rendimiento mínimo en caso de parentesco con el porcentaje medio efectivo ([LIRPF 24]);
* la imputación de rentas inmobiliarias: inmuebles incluidos y excluidos, escala y tipo único del
  art. 85.1, base sustitutiva del 50 por ciento para inmuebles sin valor catastral, prorrateo por
  días y atribución a los titulares ([LIRPF 85.1], [LIRPF 85.2]), la DA 55.ª para 2023 a 2026
  ([LIRPF DA55]) y los derechos de aprovechamiento por turno ([LIRPF 85.3]).

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera
  truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: un rendimiento neto de 3,33 € (333 céntimos) con la reducción del 30 por ciento del art. 23.3
  da 99 céntimos (0,99 €) y no 100; la diferencia de un céntimo no altera ningún umbral del capítulo.
  Fuente: `LeyEspanola/IRPF/Tipos.lean`, que documenta la misma convención con el art. 11 de la Ley
  46/1998, de 17 de diciembre, sobre introducción del euro (redondeo al céntimo más próximo).
* Los hechos que el art. 23.1.a.2.º y 23.1.a.3.º remiten a la ley o al reglamento se reciben como
  dato booleano (`incideSobreLosRendimientosOElBien`, `caracterSancionador`, `justificado`): la
  comprobación de la circunstancia es del procedimiento, no del precepto.
  Caso: un saldo de 1.200 € de un inquilino concursado es deducible con `justificado = true` y no lo
  es con `false`, aunque su importe no cambie.
  Fuente: art. 23.1.a.3.º LIRPF («en las condiciones que se establezcan reglamentariamente») y art.
  13.e) del RD 439/2007, de 30 de marzo, por el que se aprueba el Reglamento del IRPF: concurso del
  deudor o más de seis meses desde la primera gestión de cobro sin renovación del crédito.
* El art. 23.2 tiene dos redacciones con efectos distintos en el tiempo: la vigente a 31 de diciembre
  de 2025, que la DT 38.ª.2 mantiene para los contratos celebrados entre la entrada en vigor de la
  Ley 12/2023, de 24 de mayo, y el 1 de diciembre de 2026, y la del texto consolidado vigente desde
  esa última fecha. El módulo devuelve, para cada contrato, la reducción de la redacción que le
  corresponde según su fecha de celebración: en la de 2021 son puntos básicos y en la de 2025, además,
  el importe puede quedar limitado a la parte proporcional de los arrendatarios de 18 a 35 años.
  Caso: un contrato celebrado el 30 de noviembre de 2026 con una subida de renta del 15 por ciento en
  zona de mercado residencial tensionado se reduce en el 50 por ciento (redacción de 2025) y uno
  celebrado el 1 de diciembre de 2026 en las mismas condiciones en el 25 por ciento, por la letra
  a).3.º.c´) de la redacción vigente: la misma situación de hecho cambia de precepto y de cuantía.
  Fuente: BOE-A-2006-20764, DT 38.ª, apartados 1 y 2; el apartado 2 fija el límite en «el 1 de
  diciembre de 2026».

Interpretaciones:
* Hasta el 31 de diciembre de 2026 el art. 85.1 se aplica con un tipo único —el 2 por ciento y, si los
  valores catastrales se revisaron en el período o en los diez anteriores, el 1,1 por ciento— y desde
  el 1 de enero de 2027 con la escala por tramos que reproduce el texto consolidado: la modificación
  del art. 6.3.2 del Real Decreto-ley 29/2026, de 6 de octubre, tiene efectos desde esa fecha según la
  anotación del propio texto. El módulo selecciona la redacción por el año del período impositivo
  (`redaccionArt85`).
  Caso: un inmueble urbano con 200.000 € de valor catastral de un municipio sin revisión imputa 4.000
  € en 2026 (2 por ciento) y 2.600 € en 2027 (1,1 por ciento sobre los primeros 100.000 € y 1,5 por
  ciento sobre los otros 100.000 €).
  Fuente: BOE-A-2006-20764, art. 85.1 y su anotación («Se modifica el apartado 1, con efectos desde 1
  de enero de 2027, por el art. 6.3.2 del Real Decreto-ley 29/2026») y DA 55.ª, que habla del
  «porcentaje de imputación del 1,1 por ciento previsto en el artículo 85».
* El art. 85.1 prorratea el valor «en función del número de días que corresponda en cada período
  impositivo», de modo que el divisor es la duración del año a que se imputa la renta —365 días o 366 en
  los bisiestos— y no una constante de 365. Con un divisor fijo, un inmueble poseído los 366 días de 2024
  imputaría 366/365 del valor catastral, esto es, un 2,0055 por ciento con el tipo del 2 por ciento: más
  que el porcentaje anual que el precepto y la DA 55.ª fijan. El módulo calcula la duración del período
  con `diasDelPeriodo`, que aplica la regla gregoriana completa de los años bisiestos —múltiplos de
  cuatro, salvo los múltiplos de cien que no lo sean de cuatrocientos: 2000 fue bisiesto y 2100 no lo
  será—, que es la del calendario oficial.
  Caso: 46.200 € de valor catastral poseídos 90 días de 2024 imputan al 2 por ciento 227,21 € (90/366) y
  los mismos 90 días de 2023, 227,83 € (90/365); poseídos los 366 días de 2024, 100.000 € imputan
  exactamente 2.000 € y nunca más del 2 por ciento.
  Fuente: BOE-A-2006-20764, art. 85.1, párrafo segundo; AEAT, Manual práctico de Renta 2024, capítulo 4,
  «Caso práctico» («2 % (46.200 euros × 90/366) = 227,21»),
  https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2024/c04-rendimientos-capital-inmobiliario/caso-practico.html
* El prorrateo por días del art. 85.1 alcanza también al valor sustitutivo del párrafo tercero (el 50
  por ciento del mayor entre el valor comprobado y el de adquisición), porque el precepto prorratea
  «el valor catastral correspondiente a cada inmueble» y ese párrafo sustituye al valor catastral, no
  a la renta imputada.
  Caso: un inmueble sin valor catastral con 300.000 € de valor comprobado, poseído 73 días de 2026: la
  base es 30.000 € (50 por ciento de 300.000 €, prorrateado a la quinta parte) y la renta imputada 600
  €; sin prorratear el valor sustitutivo sería 3.000 €.
  Fuente: BOE-A-2006-20764, art. 85.1, párrafos segundo y tercero.
* El art. 23.2 reduce «el rendimiento neto positivo calculado con arreglo a lo dispuesto en el apartado
  anterior», es decir, el neto del art. 23.1, y el art. 24 fija después un suelo al «rendimiento neto
  total». El módulo sigue esa secuencia: la reducción se calcula sobre el neto del art. 23.1 y el
  mínimo del art. 24 se aplica al saldo que resulta de la reducción, también cuando es cero o negativo
  (`rendimientoNetoConParentescoSaldo`). El mínimo no amplía la base de la reducción.
  Caso: alquiler de un inmueble al hermano por 1.000 € netos, con la reducción del 50 por ciento del
  art. 23.2 y un mínimo del art. 24 de 2.000 €: la reducción baja el neto a 500 € y el suelo lo eleva a
  2.000 €; aplicando el mínimo antes de reducir, la base de la reducción serían 2.000 € y el resultado
  1.000 €.
  Fuente: BOE-A-2006-20764, art. 23.2, párrafo primero («el rendimiento neto positivo calculado con
  arreglo a lo dispuesto en el apartado anterior»), y art. 24 («el rendimiento neto total no podrá ser
  inferior al que resulte de aplicar el porcentaje medio efectivo ... al valor catastral»).
* La DT 38.ª.3 extiende el 80 por ciento de la prórroga tácita «con independencia de la fecha en que se
  hubiera celebrado el contrato». El módulo exige también en ese caso los requisitos del párrafo sexto
  del art. 23.2 —renta inicial que no exceda del límite máximo de precios en el momento de la prórroga y
  arrendador que no sea gran tenedor—, porque la disposición transitoria se remite a esa reducción y no
  crea otra.
  Caso: un contrato de 1 de junio de 2024, prorrogado tácitamente con el plazo mínimo de cinco años
  vencido después del 1 de diciembre de 2026, se reduce en el 80 por ciento si su renta no excede del
  límite máximo de precios y se queda en el 50 por ciento de su redacción si la excede.
  Fuente: BOE-A-2006-20764, DT 38.ª, apartado 3, y art. 23.2, párrafo sexto.
* La redacción del art. 23.2 «vigente a 31 de diciembre de 2025» a la que remite la DT 38.ª.2 no es la del
  texto consolidado: es la que dio al apartado la disposición final 2.1 de la Ley 12/2023, en vigor desde el
  1 de enero de 2024 según su disposición final 9, y que se mantuvo hasta la modificación del art. 6.2.2 del
  Real Decreto-ley 29/2026, de 6 de octubre; las anotaciones del texto consolidado no registran ninguna
  otra reforma del apartado en ese intervalo (la del Real Decreto-ley 26/2026, de 29 de septiembre, quedó
  sin efecto). Difieren en la estructura y en las cuantías: la de 2025 alcanza el 90 por ciento solo con un
  nuevo contrato del mismo arrendador sobre vivienda en zona de mercado residencial tensionado y con rebaja
  de la renta superior al 5 por ciento; la primera vez que se alquila la vivienda da el 70 por ciento, y
  solo si está en zona tensionada y el arrendatario tiene entre 18 y 35 años; los tramos del 100, 95 y 85
  por ciento, los del incremento de renta del número 3.º y la exclusión del gran tenedor son de la
  redacción del texto consolidado. El
  módulo aplica a los contratos de la DT 38.ª.2 la primera de esas redacciones, con la maquinaria de
  candidatas y el orden de exclusiones de sus letras (`candidatasDel2025`, `reduccionDel2025`).
  Caso: un contrato de 1 de enero de 2024 de una vivienda alquilada por primera vez en zona tensionada a
  un arrendatario de 40 años se reduce en el 50 por ciento —letra d) de su redacción— y el mismo contrato
  celebrado el 1 de diciembre de 2026, con un arrendatario de la misma edad, en el 90 por ciento de la
  letra b).3.º del texto consolidado; y el mismo arrendador que en 2024 rebaja la renta más del 5 por
  ciento en zona tensionada reduce el 90 por ciento aunque sea gran tenedor, mientras que desde el 1 de
  diciembre de 2026 no reduce nada.
  Fuente: BOE-A-2023-12203, disposición final 2.1, que redacta el art. 23.2 aplicable a los contratos
  desde el 26 de mayo de 2023 (https://www.boe.es/buscar/act.php?id=BOE-A-2023-12203); BOE-A-2006-20764,
  DT 38.ª.2 y las anotaciones de reforma del art. 23.2 (Ley 12/2023, Real Decreto-ley 26/2026 y Real
  Decreto-ley 29/2026).

Dudas:
* La DT 38.ª.2 remite a una redacción que el texto consolidado ya no reproduce y que el módulo toma de la
  disposición final 2.1 de la Ley 12/2023, la única reforma del art. 23.2 que el propio texto consolidado
  registra entre la entrada en vigor de esa redacción (1 de enero de 2024) y el 31 de diciembre de 2025. Si
  apareciera otra reforma con efectos anteriores a esa fecha, la rama `.del2025` habría que rehacerla.
  Caso: si una norma de 2025 hubiera elevado al 90 por ciento la primera vez que se alquila la vivienda en
  zona tensionada, el contrato de 2024 del ejemplo anterior daría 90.000 céntimos sobre 100.000 y no los
  70.000 del 70 por ciento proporcional.
  Fuente: BOE-A-2006-20764, art. 23.2 (anotaciones de reforma) y DT 38.ª.2.

Lo que no se formaliza:
- [LIRPF 21.2.b] no formalizado en parte: el módulo solo califica la renta como rendimiento del
  capital mobiliario; el catálogo del art. 25 y las reglas de los arts. 26 y siguientes no pertenecen
  a este capítulo.
- [LIRPF 23.1.a.2.º] no formalizado en parte: la incidencia del tributo sobre los rendimientos o sobre
  el bien y la ausencia de carácter sancionador se reciben como datos, porque su comprobación es de la
  Administración y no del precepto.
- [LIRPF 23.2] no formalizado en parte: la condición de gran tenedor del art. 3.k) de la Ley 12/2023,
  el límite máximo de precio del sistema de índices de precios de referencia y la declaración de zona
  de mercado residencial tensionado se reciben como datos, porque los fija la legislación de vivienda
  y la resolución del Ministerio de Vivienda y Agenda Urbana.
- [LIRPF 23.1.b] no formalizado en parte: los coeficientes de amortización de los bienes muebles
  cedidos con el inmueble remiten a la tabla del art. 30.1.ª del RD 439/2007 y se reciben como dato.
- [LIRPF DA55] no formalizado en parte: qué municipios tienen valores catastrales revisados y en qué
  fecha entraron en vigor los valores lo certifica la normativa catastral; el módulo recibe el año de
  la revisión.
-/

namespace LeyEspanola.IRPF.CapitalInmobiliario

open LeyEspanola.IRPF

/-! ## Utilidades de cálculo -/

/-- `aplicarPB` es monótona en el porcentaje. -/
theorem aplicarPB_mono (base : Centimos) {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPB base p ≤ aplicarPB base q :=
  Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- `aplicarPB` es monótona en la base. -/
theorem aplicarPB_monoBase {a b : Centimos} (p : PuntosBasicos) (h : a ≤ b) :
    aplicarPB a p ≤ aplicarPB b p :=
  Nat.div_le_div_right (Nat.mul_le_mul_right p h)

/-- Mínimo de dos importes: cota por la izquierda. -/
theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a := by
  by_cases h : a ≤ b
  · have h1 : minCentimos a b = a := by simp [minCentimos, h]
    rw [h1]
    exact Nat.le_refl a
  · have h1 : minCentimos a b = b := by
      simp only [minCentimos]
      rw [ite_eq_right h]
    rw [h1]
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- Mínimo de dos importes: cota por la derecha. -/
theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b := by
  by_cases h : a ≤ b
  · have h1 : minCentimos a b = a := by simp [minCentimos, h]
    rw [h1]
    exact h
  · have h1 : minCentimos a b = b := by
      simp only [minCentimos]
      rw [ite_eq_right h]
    rw [h1]
    exact Nat.le_refl b

/-- Suma de una lista de importes en céntimos. -/
def sumaImportes : List Centimos → Centimos
  | [] => 0
  | x :: xs => x + sumaImportes xs

/-- Máximo de una lista de importes; cero si la lista está vacía. -/
def importeMaximo : List Centimos → Centimos
  | [] => 0
  | x :: xs => max x (importeMaximo xs)

/-- El máximo de una lista no es menor que ninguno de sus elementos. -/
theorem importeMaximo_cota : ∀ (l : List Centimos) (x : Centimos), x ∈ l → x ≤ importeMaximo l
  | [], x, h => by simp at h
  | y :: ys, x, h => by
    rw [importeMaximo]
    rcases List.mem_cons.mp h with rfl | h'
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (importeMaximo_cota ys x h') (Nat.le_max_right _ _)

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 23.1.a.1.º: el texto dice que el importe total de intereses, financiación, reparación y
  conservación «no podrá exceder» los rendimientos íntegros y que «el exceso se podrá deducir en los
  cuatro años siguientes», pero no dice qué gastos consumen primero el límite. `true` = gastos del
  propio ejercicio y después los excesos pendientes (lectura adoptada); `false` = primero los excesos
  pendientes.
  Caso: 6.000 € de intereses y 1.000 € de exceso pendiente del año anterior, con 5.000 € de
  rendimientos íntegros: con `true` se deducen 5.000 € del ejercicio, pasan al año siguiente 1.000 €
  de este y el exceso antiguo envejece sin consumirse; con `false` se deduce primero el exceso antiguo
  y pasan 2.000 € del ejercicio.
  Fuente: BOE-A-2006-20764, art. 23.1.a.1.º, y art. 13.a) del RD 439/2007, que limita el cómputo
  conjunto de cada año sin fijar el orden de consumo del exceso.
  -/
  gastosDelEjercicioPrimero : Bool := true
  /-- Art. 23.2: la regla de la prórroga tácita del art. 10 de la LAU rebaja la reducción al 80 por
  ciento «no obstante» las letras anteriores, mientras que la regla general manda aplicar la de mayor
  cuantía. `true` = la candidata del 80 por ciento entra en el máximo y se aplica solo si no procede
  otra mayor (lectura adoptada); `false` = el 80 por ciento sustituye a cualquier otra durante la
  prórroga.
  Caso: prórroga tácita de un contrato en zona tensionada con rebaja de renta de más del 5 por ciento:
  con `true` se aplica el 90 por ciento de la letra c´); con `false`, el 80 por ciento.
  Fuente: BOE-A-2006-20764, art. 23.2, párrafo sexto (la prórroga) y párrafo séptimo (la reducción de
  mayor cuantía).
  -/
  prorrogaTacitaEntraEnElMaximo : Bool := true
  /-- Arts. 23.2 y 23.3: los dos apartados reducen el rendimiento neto y el texto no fija el orden.
  `true` = primero la reducción por arrendamiento de vivienda y después la del 30 por ciento sobre el
  resultado (lectura adoptada); `false` = al revés.
  Caso: 500.000 € de rendimiento neto positivo de un arrendamiento de vivienda con derecho al 90 por
  ciento y con período de generación superior a dos años, donde el tope de 300.000 € del art. 23.3
  cambia el resultado: con `true` el 90 por ciento deja 50.000 € y el 30 por ciento baja 15.000 €
  (quedan 35.000 €); con `false` el 30 por ciento se calcula sobre los 300.000 € del tope (baja 90.000
  €) y el 90 por ciento de los 410.000 € restantes baja 369.000 € (quedan 41.000 €).
  Fuente: BOE-A-2006-20764, art. 23.2, párrafo primero («el rendimiento neto positivo calculado con
  arreglo a lo dispuesto en el apartado anterior»), y art. 23.3 («los rendimientos netos»).
  -/
  arrendamientoDeViviendaAntesQueIrregularidad : Bool := true

/-! ## Art. 21. Definición de rendimientos del capital

[LIRPF 21.1] Califica como rendimientos íntegros del capital las utilidades que provengan de elementos
patrimoniales, bienes o derechos de titularidad del contribuyente no afectos a actividades económicas,
y remite la transmisión de la titularidad a las ganancias o pérdidas patrimoniales salvo calificación
legal expresa. [LIRPF 21.2.a] incluye en todo caso los bienes inmuebles y [LIRPF 21.2.b] el capital
mobiliario y los restantes bienes o derechos. -/

/-- Procedencia de la utilidad, a efectos del art. 21. -/
inductive OrigenUtilidad where
  /-- Bienes inmuebles, rústicos o urbanos (art. 21.2.a). -/
  | inmueble
  /-- Capital mobiliario (art. 21.2.b). -/
  | capitalMobiliario
  /-- Restantes bienes o derechos de que sea titular el contribuyente (art. 21.2.b). -/
  | otrosBienesODerechos
  /-- Transmisión de la titularidad de un elemento patrimonial (art. 21.1, párrafo segundo). -/
  | transmisionDeLaTitularidad
  deriving Repr, DecidableEq

/-- Calificación de una renta a efectos de los arts. 21 y 22. -/
inductive Calificacion where
  /-- Rendimiento del capital inmobiliario (arts. 21.2.a y 22). -/
  | rendimientoCapitalInmobiliario
  /-- Rendimiento del capital mobiliario (art. 21.2.b y arts. 25 y 26). -/
  | rendimientoCapitalMobiliario
  /-- Rendimiento de la actividad económica a la que el bien está afecto (art. 21.1, por exclusión). -/
  | rendimientoDeActividadEconomica
  /-- Ganancia o pérdida patrimonial de la transmisión (art. 21.1, párrafo segundo). -/
  | gananciaOPerdidaPatrimonial
  /-- Utilidad de un elemento cuya titularidad no corresponde al contribuyente (art. 21.1). -/
  | rentaDeOtroTitular
  deriving Repr, DecidableEq

/-- Una utilidad o contraprestación y las circunstancias del art. 21.1. -/
structure Utilidad where
  /-- Elemento patrimonial del que procede (art. 21.1). -/
  origen : OrigenUtilidad
  /-- La titularidad del elemento corresponde al contribuyente (art. 21.1). -/
  titularidadDelContribuyente : Bool
  /-- El elemento está afecto a una actividad económica realizada por el contribuyente (art. 21.1). -/
  afectoAActividadEconomica : Bool
  /-- Calificación que la ley da a la renta de la transmisión cuando se aparta de la regla general
  (art. 21.1, párrafo segundo: «salvo que por esta ley se califiquen como rendimientos del
  capital»). -/
  calificacionLegalDeLaTransmision : Option Calificacion := none
  deriving Repr, DecidableEq

/-- [LIRPF 21.1] Calificación de la utilidad: la afectación a una actividad económica la aparta del
capital, la falta de titularidad la excluye y la transmisión de la titularidad tributa como ganancia o
pérdida patrimonial salvo calificación legal expresa. [LIRPF 21.2.a] y [LIRPF 21.2.b] fijan el destino
de las rentas de los inmuebles y del capital mobiliario. -/
def calificacion (u : Utilidad) : Calificacion :=
  if u.afectoAActividadEconomica then .rendimientoDeActividadEconomica
  else if !u.titularidadDelContribuyente then .rentaDeOtroTitular
  else
    match u.origen with
    | .inmueble => .rendimientoCapitalInmobiliario
    | .capitalMobiliario => .rendimientoCapitalMobiliario
    | .otrosBienesODerechos => .rendimientoCapitalMobiliario
    | .transmisionDeLaTitularidad =>
      match u.calificacionLegalDeLaTransmision with
      | some c => c
      | none => .gananciaOPerdidaPatrimonial

/-- Comprobación de que un inmueble no afecto se califica como rendimiento del capital inmobiliario
([LIRPF 21.2.a]). -/
example : calificacion { origen := .inmueble, titularidadDelContribuyente := true, afectoAActividadEconomica := false } = .rendimientoCapitalInmobiliario := by decide

/-- Comprobación de que la afectación a una actividad económica aparta la utilidad del capital
([LIRPF 21.1]). -/
example : calificacion { origen := .inmueble, titularidadDelContribuyente := true, afectoAActividadEconomica := true } = .rendimientoDeActividadEconomica := by decide

/-- Comprobación de que la transmisión de la titularidad tributa como ganancia patrimonial
([LIRPF 21.1], párrafo segundo). -/
example : calificacion { origen := .transmisionDeLaTitularidad, titularidadDelContribuyente := true, afectoAActividadEconomica := false } = .gananciaOPerdidaPatrimonial := by decide

/-- Comprobación de que la calificación legal de la ley prevalece sobre la regla de la transmisión
([LIRPF 21.1], párrafo segundo). -/
example : calificacion { origen := .transmisionDeLaTitularidad, titularidadDelContribuyente := true, afectoAActividadEconomica := false, calificacionLegalDeLaTransmision := some .rendimientoCapitalInmobiliario } = .rendimientoCapitalInmobiliario := by decide

/-- Comprobación de que los restantes bienes o derechos son rendimiento del capital mobiliario
([LIRPF 21.2.b]). -/
example : calificacion { origen := .otrosBienesODerechos, titularidadDelContribuyente := true, afectoAActividadEconomica := false } = .rendimientoCapitalMobiliario := by decide

/-- Comprobación de que la utilidad de un bien ajeno no es rendimiento del capital del contribuyente
([LIRPF 21.1]). -/
example : calificacion { origen := .inmueble, titularidadDelContribuyente := false, afectoAActividadEconomica := false } = .rentaDeOtroTitular := by decide

/-- [LIRPF 21.2.a] El inmueble de titularidad del contribuyente no afecto a actividad económica es
siempre rendimiento del capital inmobiliario. -/
theorem inmuebleNoAfectoEsCapitalInmobiliario (u : Utilidad)
    (htit : u.titularidadDelContribuyente = true) (haf : u.afectoAActividadEconomica = false)
    (ho : u.origen = .inmueble) : calificacion u = .rendimientoCapitalInmobiliario := by
  simp [calificacion, haf, htit, ho]

/-- [LIRPF 21.1] La afectación a una actividad económica excluye la calificación como rendimiento del
capital, sea cual sea el origen de la utilidad. -/
theorem afectoExcluyeElCapital (u : Utilidad) (haf : u.afectoAActividadEconomica = true) :
    calificacion u = .rendimientoDeActividadEconomica := by
  simp [calificacion, haf]

/-- [LIRPF 21.1] La transmisión de la titularidad de un elemento patrimonial no es rendimiento del
capital si la ley no la califica así: tributa como ganancia o pérdida patrimonial. -/
theorem transmisionNoEsCapitalSinCalificacionLegal (u : Utilidad)
    (ho : u.origen = .transmisionDeLaTitularidad) (haf : u.afectoAActividadEconomica = false)
    (htit : u.titularidadDelContribuyente = true)
    (hl : u.calificacionLegalDeLaTransmision = none) :
    calificacion u = .gananciaOPerdidaPatrimonial := by
  simp [calificacion, haf, htit, ho, hl]

/-! ## Art. 22. Rendimientos íntegros del capital inmobiliario

[LIRPF 22.1] Considera rendimientos íntegros los que deriven del arrendamiento o de la constitución o
cesión de derechos o facultades de uso o disfrute sobre inmuebles rústicos y urbanos o sobre derechos
reales que recaigan sobre ellos. [LIRPF 22.2] computa el importe que por todos los conceptos deba
satisfacer el adquirente, cesionario, arrendatario o subarrendatario, incluidos los bienes cedidos con
el inmueble y excluido el IVA o, en su caso, el IGIC. -/

/-- Título por el que se percibe la contraprestación de un inmueble (art. 22.1). -/
inductive TituloDelRendimiento where
  /-- Arrendamiento del inmueble. -/
  | arrendamiento
  /-- Constitución o cesión de derechos o facultades de uso o disfrute. -/
  | cesionDeUsoODisfrute
  /-- Transmisión de la titularidad: no es rendimiento del capital inmobiliario (art. 21.1). -/
  | transmisionDeLaTitularidad
  deriving Repr, DecidableEq

/-- Contraprestación satisfecha por el adquirente, cesionario, arrendatario o subarrendatario
(art. 22.2). -/
structure Contraprestacion where
  /-- Importe satisfecho por todos los conceptos, incluidos los bienes cedidos con el inmueble. -/
  importePorTodosLosConceptos : Centimos
  /-- Cuota del Impuesto sobre el Valor Añadido o, en su caso, del Impuesto General Indirecto
  Canario. -/
  ivaOIgic : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 22.2] Rendimiento íntegro: el importe satisfecho por todos los conceptos, con los bienes
cedidos incluidos y el IVA o, en su caso, el IGIC excluidos. -/
def rendimientoIntegro (c : Contraprestacion) : Centimos :=
  c.importePorTodosLosConceptos - c.ivaOIgic

/-- [LIRPF 22.1] Solo el arrendamiento y la constitución o cesión de derechos o facultades de uso o
disfrute generan rendimientos íntegros del capital inmobiliario. -/
def generaRendimientoIntegro : TituloDelRendimiento → Bool
  | .arrendamiento => true
  | .cesionDeUsoODisfrute => true
  | .transmisionDeLaTitularidad => false

/-- Rendimiento íntegro imputable al título: el del art. 22.2 si el título lo genera y cero en otro
caso. -/
def rendimientoIntegroPorTitulo (t : TituloDelRendimiento) (c : Contraprestacion) : Centimos :=
  if generaRendimientoIntegro t then rendimientoIntegro c else 0

/-- [LIRPF 22.2] El rendimiento íntegro excluye la cuota del IVA o, en su caso, del IGIC. -/
example : rendimientoIntegro ⟨euros 1200, euros 100⟩ = euros 1100 := by decide

/-- [LIRPF 22.2] Sin cuota repercutida, se computa el importe satisfecho íntegro. -/
example : rendimientoIntegro ⟨euros 1200, 0⟩ = euros 1200 := by decide

/-- [LIRPF 22.1] La transmisión de la titularidad no genera rendimiento íntegro del capital
inmobiliario. -/
example : rendimientoIntegroPorTitulo .transmisionDeLaTitularidad ⟨euros 1200, 0⟩ = 0 := by decide

/-- [LIRPF 22.1] El arrendamiento sí lo genera, con el importe del art. 22.2. -/
example : rendimientoIntegroPorTitulo .arrendamiento ⟨euros 1200, euros 100⟩ = euros 1100 := by decide

/-- [LIRPF 22.1] La cesión de uso o disfrute es título de rendimiento íntegro. -/
example : generaRendimientoIntegro .cesionDeUsoODisfrute = true := by decide

/-- [LIRPF 22.2] El IVA o el IGIC repercutido no forma parte del rendimiento íntegro: el rendimiento es
el importe satisfecho minorado en esa cuota. -/
theorem rendimientoIntegro_excluyeIva (c : Contraprestacion) :
    rendimientoIntegro c = c.importePorTodosLosConceptos - c.ivaOIgic := rfl

/-- [LIRPF 22.2] Sin cuota de IVA o IGIC repercutida, el importe satisfecho por todos los conceptos se
computa íntegro. -/
theorem rendimientoIntegro_sinIva (c : Contraprestacion) (h : c.ivaOIgic = 0) :
    rendimientoIntegro c = c.importePorTodosLosConceptos := by
  simp [rendimientoIntegro, h]

/-! ## Art. 23.1. Gastos deducibles -/

/-- Un gasto del art. 23.1 y las circunstancias que el precepto exige para deducirlo. -/
inductive Gasto where
  /-- [LIRPF 23.1.a.1.º] Intereses de los capitales ajenos invertidos en la adquisición o mejora y
  demás gastos de financiación. -/
  | interesesYFinanciacion (importe : Centimos)
  /-- [LIRPF 23.1.a.1.º] Gastos de reparación y conservación del inmueble. -/
  | reparacionYConservacion (importe : Centimos)
  /-- [LIRPF 23.1.a.2.º] Tributos y recargos no estatales, tasas y recargos estatales, con la
  circunstancia de que incidan sobre los rendimientos o sobre el bien y no sean sancionadores. -/
  | tributosTasasYRecargos (importe : Centimos) (incideSobreLosRendimientosOElBien : Bool)
      (caracterSancionador : Bool)
  /-- [LIRPF 23.1.a.3.º] Saldos de dudoso cobro, con la condición reglamentaria justificada. -/
  | saldoDeDudosoCobro (importe : Centimos) (justificado : Bool)
  /-- [LIRPF 23.1.a.4.º] Cantidades devengadas por terceros por servicios personales. -/
  | serviciosPersonalesDeTerceros (importe : Centimos)
  /-- [LIRPF 23.1.b] Amortización del inmueble, con el coste de adquisición satisfecho y el valor
  catastral de la construcción sin incluir el valor del suelo. -/
  | amortizacionDelInmueble (importe costeDeAdquisicionSatisfecho valorCatastralSinSuelo : Centimos)
  /-- [LIRPF 23.1.b] Amortización de los demás bienes cedidos con el inmueble. -/
  | amortizacionDeBienesCedidos (importe : Centimos) (depreciacionEfectiva : Bool)
  /-- [LIRPF 23.1.b, párrafo segundo] Depreciación de un derecho o facultad de uso o disfrute: la parte
  proporcional del valor de adquisición satisfecho, con el límite de los rendimientos íntegros. -/
  | depreciacionDeDerechoDeUso (parteProporcionalDelValorDeAdquisicion : Centimos)
  deriving Repr, DecidableEq

/-- [LIRPF 23.1.b] Base máxima de la amortización del inmueble: el mayor entre el coste de adquisición
satisfecho y el valor catastral, sin incluir el valor del suelo. -/
def baseDeAmortizacion (costeDeAdquisicionSatisfecho valorCatastralSinSuelo : Centimos) : Centimos :=
  max costeDeAdquisicionSatisfecho valorCatastralSinSuelo

/-- [LIRPF 23.1.b] La amortización del inmueble responde a su depreciación efectiva si no excede del 3
por ciento de la base. -/
def amortizacionMaximaDelInmueble (costeDeAdquisicionSatisfecho valorCatastralSinSuelo : Centimos) :
    Centimos :=
  aplicarPorcentaje (baseDeAmortizacion costeDeAdquisicionSatisfecho valorCatastralSinSuelo) 3

/-- Importe deducible de cada gasto del art. 23.1, antes del límite conjunto del número 1.º del
apartado 1.a). -/
def importeDeducible (integros : Centimos) : Gasto → Centimos
  | .interesesYFinanciacion i => i
  | .reparacionYConservacion i => i
  | .tributosTasasYRecargos i incide sancionador => if incide && !sancionador then i else 0
  | .saldoDeDudosoCobro i justificado => if justificado then i else 0
  | .serviciosPersonalesDeTerceros i => i
  | .amortizacionDelInmueble i coste valorCatastral =>
      minCentimos i (amortizacionMaximaDelInmueble coste valorCatastral)
  | .amortizacionDeBienesCedidos i efectiva => if efectiva then i else 0
  | .depreciacionDeDerechoDeUso parte => minCentimos parte integros

/-- [LIRPF 23.1.a.1.º] Gastos sujetos al límite conjunto: intereses, financiación, reparación y
conservación. -/
def importeDelPrimerNumero : Gasto → Centimos
  | .interesesYFinanciacion i => i
  | .reparacionYConservacion i => i
  | _ => 0

/-- [LIRPF 23.1.a.1.º] Gastos del número 1.º del apartado 1.a), sujetos al límite conjunto. -/
def gastosDelPrimerNumero (gs : List Gasto) : Centimos :=
  sumaImportes (gs.map importeDelPrimerNumero)

/-- Resto de gastos del art. 23.1, que no soportan el límite conjunto. -/
def gastosRestantes (integros : Centimos) (gs : List Gasto) : Centimos :=
  sumaImportes (gs.map (fun g => importeDeducible integros g - importeDelPrimerNumero g))

/-- [LIRPF 23.1.a.1.º] Excesos de los cuatro ejercicios siguientes, por antigüedad: `deHace1` es el
exceso del ejercicio inmediatamente anterior y `deHace4` el del cuarto ejercicio anterior, que se
deduce por última vez en el ejercicio en curso. -/
structure ExcesosPendientes where
  deHace1 : Centimos := 0
  deHace2 : Centimos := 0
  deHace3 : Centimos := 0
  deHace4 : Centimos := 0
  deriving Repr, DecidableEq

/-- Suma de los excesos pendientes deducibles en el ejercicio. -/
def ExcesosPendientes.suma (p : ExcesosPendientes) : Centimos :=
  p.deHace1 + p.deHace2 + p.deHace3 + p.deHace4

/-- [LIRPF 23.1.a.1.º] Desplazamiento al ejercicio siguiente: entra el exceso generado en el ejercicio,
envejecen los pendientes y el resto del más antiguo deja de ser deducible. -/
def ExcesosPendientes.desplazar (p : ExcesosPendientes) (nuevo : Centimos) : ExcesosPendientes :=
  ⟨nuevo, p.deHace1, p.deHace2, p.deHace3⟩

/-- Envejece los excesos pendientes sin consumir nada: mide cuántos ejercicios vive cada exceso. -/
def ExcesosPendientes.envejecer (p : ExcesosPendientes) : Nat → ExcesosPendientes
  | 0 => p
  | n + 1 => (p.desplazar 0).envejecer n

/-- Consume un importe con el margen disponible: devuelve el margen que resta y lo que sobrevive del
importe. -/
def consumir (importe margen : Centimos) : Centimos × Centimos :=
  (margen - minCentimos importe margen, importe - minCentimos importe margen)

/-- Consume margen empezando por el exceso más antiguo (art. 23.1.a.1.º). -/
def ExcesosPendientes.consumirMargen (p : ExcesosPendientes) (margen : Centimos) :
    ExcesosPendientes :=
  let paso4 := consumir p.deHace4 margen
  let paso3 := consumir p.deHace3 paso4.1
  let paso2 := consumir p.deHace2 paso3.1
  let paso1 := consumir p.deHace1 paso2.1
  ⟨paso1.2, paso2.2, paso3.2, paso4.2⟩

/-- [LIRPF 23.1.a.1.º] Margen de rendimientos íntegros que dejan libre los gastos del propio
ejercicio. -/
def margenTrasLosGastosDelEjercicio (integros propios : Centimos) : Centimos :=
  integros - minCentimos propios integros

/-- [LIRPF 23.1.a.1.º] Margen de rendimientos íntegros disponible para absorber excesos de ejercicios
anteriores, según el orden de consumo del criterio. -/
def margenParaLosExcesos (integros propios : Centimos) (pendientes : ExcesosPendientes)
    (c : Criterios := {}) : Centimos :=
  if c.gastosDelEjercicioPrimero then margenTrasLosGastosDelEjercicio integros propios
  else integros - minCentimos pendientes.suma integros

/-- [LIRPF 23.1.a.1.º] Gastos de intereses, financiación, reparación y conservación deducibles en el
ejercicio: el importe total no puede exceder los rendimientos íntegros del bien o derecho. -/
def deducibleDelPrimerNumero (integros propios : Centimos) (pendientes : ExcesosPendientes)
    (c : Criterios := {}) : Centimos :=
  if c.gastosDelEjercicioPrimero then
    minCentimos propios integros +
      minCentimos pendientes.suma (margenTrasLosGastosDelEjercicio integros propios)
  else
    minCentimos pendientes.suma integros +
      minCentimos propios (integros - minCentimos pendientes.suma integros)

/-- [LIRPF 23.1.a.1.º] Gastos del propio ejercicio que caben en los rendimientos íntegros. -/
def deducibleDeLosGastosDelEjercicio (integros propios : Centimos) (pendientes : ExcesosPendientes)
    (c : Criterios := {}) : Centimos :=
  if c.gastosDelEjercicioPrimero then minCentimos propios integros
  else minCentimos propios (integros - minCentimos pendientes.suma integros)

/-- [LIRPF 23.1.a.1.º] Exceso del propio ejercicio que pasa a los cuatro ejercicios siguientes. -/
def excesoQuePasa (integros propios : Centimos) (pendientes : ExcesosPendientes)
    (c : Criterios := {}) : Centimos :=
  propios - deducibleDeLosGastosDelEjercicio integros propios pendientes c

/-- [LIRPF 23.1.a.1.º] Excesos pendientes al cierre del ejercicio, desplazados al ejercicio
siguiente. -/
def excesosQuePasan (integros propios : Centimos) (pendientes : ExcesosPendientes)
    (c : Criterios := {}) : ExcesosPendientes :=
  (pendientes.consumirMargen (margenParaLosExcesos integros propios pendientes c)).desplazar
    (excesoQuePasa integros propios pendientes c)

/-- [LIRPF 23.1.a.1.º] Resto del exceso más antiguo que caduca por no haberse deducido en el
ejercicio. -/
def excesoQueCaduca (integros propios : Centimos) (pendientes : ExcesosPendientes)
    (c : Criterios := {}) : Centimos :=
  (pendientes.consumirMargen (margenParaLosExcesos integros propios pendientes c)).deHace4

/-- [LIRPF 23.1] Rendimiento neto: rendimientos íntegros menos los gastos deducibles, con el límite
conjunto del número 1.º del apartado 1.a). -/
def rendimientoNetoDel23punto1 (integros : Centimos) (gs : List Gasto)
    (pendientes : ExcesosPendientes) (c : Criterios := {}) : Saldo :=
  (integros : Saldo) -
    ((deducibleDelPrimerNumero integros (gastosDelPrimerNumero gs) pendientes c +
        gastosRestantes integros gs : Centimos) : Saldo)

/-- [LIRPF 23.1.a.2.º] Un tributo que incide sobre el bien y no es sancionador es deducible. -/
example : importeDeducible 0 (.tributosTasasYRecargos (euros 500) true false) = euros 500 := by decide

/-- [LIRPF 23.1.a.2.º] El tributo de carácter sancionador no se deduce. -/
example : importeDeducible 0 (.tributosTasasYRecargos (euros 500) true true) = 0 := by decide

/-- [LIRPF 23.1.a.2.º] El tributo que no incide sobre los rendimientos ni sobre el bien no se
deduce. -/
example : importeDeducible 0 (.tributosTasasYRecargos (euros 500) false false) = 0 := by decide

/-- [LIRPF 23.1.a.3.º] El saldo de dudoso cobro justificado se deduce y el no justificado, no. -/
example : importeDeducible 0 (.saldoDeDudosoCobro (euros 1200) true) = euros 1200 := by decide
example : importeDeducible 0 (.saldoDeDudosoCobro (euros 1200) false) = 0 := by decide

/-- [LIRPF 23.1.a.4.º] Las cantidades devengadas por terceros por servicios personales se deducen. -/
example : importeDeducible 0 (.serviciosPersonalesDeTerceros (euros 350)) = euros 350 := by decide

/-- [LIRPF 23.1.b] La amortización de los bienes cedidos exige depreciación efectiva. -/
example : importeDeducible 0 (.amortizacionDeBienesCedidos (euros 400) false) = 0 := by decide

/-- [LIRPF 23.1.b] Con una base de 200.000 €, el 3 por ciento son 6.000 €, de modo que 5.000 € de
amortización son deducibles íntegros. -/
example : importeDeducible 0 (.amortizacionDelInmueble (euros 5000) (euros 200000) (euros 100000)) = euros 5000 := by decide

/-- [LIRPF 23.1.b] Lo destinado a amortización por encima del 3 por ciento no es deducible: de 7.000 €
solo se deducen 6.000 €. -/
example : importeDeducible 0 (.amortizacionDelInmueble (euros 7000) (euros 200000) (euros 100000)) = euros 6000 := by decide

/-- [LIRPF 23.1.b] Si el valor catastral de la construcción supera el coste, la base es el valor
catastral, sin el suelo. -/
example : importeDeducible 0 (.amortizacionDelInmueble (euros 9000) (euros 100000) (euros 300000)) = euros 9000 := by decide

/-- [LIRPF 23.1.b, párrafo segundo] La depreciación del derecho de uso o disfrute se limita a los
rendimientos íntegros. -/
example : importeDeducible (euros 800) (.depreciacionDeDerechoDeUso (euros 1000)) = euros 800 := by decide

/-- [LIRPF 23.1.b, párrafo segundo] Con rendimientos íntegros suficientes, la depreciación se deduce
entera. -/
example : importeDeducible (euros 3000) (.depreciacionDeDerechoDeUso (euros 1000)) = euros 1000 := by decide

/-- [LIRPF 23.1.a.1.º] Con 5.000 € de rendimientos íntegros y 6.000 € de intereses, se deducen 5.000 y
el exceso de 1.000 pasa al ejercicio siguiente. -/
example : deducibleDelPrimerNumero (euros 5000) (euros 6000) ⟨0, 0, 0, 0⟩ = euros 5000 := by decide

/-- [LIRPF 23.1.a.1.º] El exceso del ejercicio es lo que no cabe en los rendimientos íntegros. -/
example : excesoQuePasa (euros 5000) (euros 6000) ⟨0, 0, 0, 0⟩ = euros 1000 := by decide

/-- [LIRPF 23.1.a.1.º] El exceso generado entra como el más reciente de los pendientes. -/
example : excesosQuePasan (euros 5000) (euros 6000) ⟨0, 0, 0, 0⟩ = (⟨euros 1000, 0, 0, 0⟩ : ExcesosPendientes) := by decide

/-- [LIRPF 23.1.a.1.º] El exceso pendiente se deduce en el ejercicio siguiente con el mismo límite. -/
example : deducibleDelPrimerNumero (euros 5000) (euros 1000) ⟨euros 3000, 0, 0, 0⟩ = euros 4000 := by decide

/-- [LIRPF 23.1.a.1.º] Sin rendimientos íntegros el exceso de hace cuatro años caduca: no se deduce ni
se traslada. -/
example : deducibleDelPrimerNumero 0 0 ⟨0, 0, 0, (euros 7000)⟩ = 0 := by decide

/-- [LIRPF 23.1.a.1.º] El resto del exceso más antiguo caduca en el ejercicio. -/
example : excesoQueCaduca 0 0 ⟨0, 0, 0, (euros 7000)⟩ = euros 7000 := by decide

/-- [LIRPF 23.1.a.1.º] El exceso caducado no se traslada al ejercicio siguiente. -/
example : excesosQuePasan 0 0 ⟨0, 0, 0, (euros 7000)⟩ = (⟨0, 0, 0, 0⟩ : ExcesosPendientes) := by decide

/-- [LIRPF 23.1.a.1.º] Sin rendimientos íntegros, todo el gasto del ejercicio pasa como exceso. -/
example : excesoQuePasa 0 (euros 2000) ⟨0, 0, 0, 0⟩ = euros 2000 := by decide

/-- [LIRPF 23.1.a.1.º] Y nada se deduce en el ejercicio. -/
example : deducibleDelPrimerNumero 0 (euros 2000) ⟨0, 0, 0, 0⟩ = 0 := by decide

/-- [LIRPF 23.1] Los gastos del apartado 1.b) y los de los números 2.º a 4.º no soportan el límite
conjunto: con 1.000 € de rendimientos íntegros y 1.000 € de intereses, un tributo de 300 € es
deducible y deja el rendimiento neto en -300 €. -/
example : rendimientoNetoDel23punto1 (euros 1000) [.interesesYFinanciacion (euros 1000), .tributosTasasYRecargos (euros 300) true false] ⟨0, 0, 0, 0⟩ = -30000 := by decide

/-- [LIRPF 23.1.a.1.º] El exceso de un ejercicio sigue vivo en el cuarto ejercicio siguiente: los
cuatro años del precepto alcanzan al exceso generado cuatro años antes. -/
theorem excesoViveCuatroEjercicios (x : Centimos) :
    (({ deHace1 := x } : ExcesosPendientes).envejecer 3).deHace4 = x := rfl

/-- [LIRPF 23.1.a.1.º] Pasados los cuatro años, el exceso ya no se deduce. -/
theorem excesoNoSeDeduceTrasCuatroEjercicios (x : Centimos) :
    (({ deHace1 := x } : ExcesosPendientes).envejecer 4).suma = 0 := rfl

/-- [LIRPF 23.1.a.1.º] Lo deducido por intereses, financiación, reparación y conservación nunca supera
los rendimientos íntegros del bien o derecho. -/
theorem deducibleNoExcedeLosIntegros (integros propios : Centimos) (p : ExcesosPendientes)
    (c : Criterios) : deducibleDelPrimerNumero integros propios p c ≤ integros := by
  unfold deducibleDelPrimerNumero
  split
  · have h2 : minCentimos p.suma (margenTrasLosGastosDelEjercicio integros propios) ≤
        margenTrasLosGastosDelEjercicio integros propios := minCentimos_le_derecha _ _
    have h3 : minCentimos propios integros + margenTrasLosGastosDelEjercicio integros propios =
        integros := Nat.add_sub_of_le (minCentimos_le_derecha _ _)
    exact Nat.le_trans (Nat.add_le_add_left h2 _) (Nat.le_of_eq h3)
  · have h2 : minCentimos propios (integros - minCentimos p.suma integros) ≤
        integros - minCentimos p.suma integros := minCentimos_le_derecha _ _
    have h3 : minCentimos p.suma integros + (integros - minCentimos p.suma integros) = integros :=
      Nat.add_sub_of_le (minCentimos_le_derecha _ _)
    exact Nat.le_trans (Nat.add_le_add_left h2 _) (Nat.le_of_eq h3)

/-- [LIRPF 23.1.b] La amortización deducible del inmueble nunca supera el 3 por ciento de la base. -/
theorem amortizacionNoExcedeElTresPorCiento (importe coste valorCatastralSinSuelo : Centimos) :
    importeDeducible 0 (.amortizacionDelInmueble importe coste valorCatastralSinSuelo) ≤
      aplicarPorcentaje (baseDeAmortizacion coste valorCatastralSinSuelo) 3 := by
  simp only [importeDeducible, amortizacionMaximaDelInmueble]
  exact minCentimos_le_derecha _ _

/-! ## Art. 23.2. Reducciones por arrendamiento de vivienda -/

/-- Circunstancias del contrato de arrendamiento de vivienda relevantes para las reducciones del art.
23.2. -/
structure ArrendamientoDeVivienda where
  /-- Fecha de celebración del contrato. -/
  fechaDeCelebracion : Fecha
  /-- Renta inicial anual del contrato, en céntimos. -/
  rentaInicial : Centimos
  /-- Última renta del anterior contrato de la misma vivienda, una vez aplicada su cláusula de
  actualización anual. -/
  ultimaRentaDelContratoAnteriorActualizada : Centimos := 0
  /-- El contrato es un nuevo arrendamiento formalizado por el mismo arrendador (letra a). -/
  nuevoContratoDelMismoArrendador : Bool := false
  /-- La vivienda se alquila por primera vez (letra b). -/
  primeraVezQueSeAlquila : Bool := false
  /-- El arrendador es gran tenedor del art. 3.k) de la Ley 12/2023 al celebrar el contrato. -/
  granTenedor : Bool := false
  /-- La vivienda está en zona de mercado residencial tensionado. -/
  zonaDeMercadoResidencialTensionado : Bool := false
  /-- El arrendatario tiene entre 18 y 35 años. -/
  arrendatarioEntre18y35 : Bool := false
  /-- Parte del rendimiento neto que corresponde a los arrendatarios de 18 a 35 años cuando hay
  varios. -/
  proporcionDelRendimientoDeArrendatariosEntre18y35 : PuntosBasicos := 10000
  /-- Renta inicial inferior al límite máximo del sistema de índices de precios de referencia. -/
  rentaPorDebajoDelLimiteMaximoDePrecios : Bool := false
  /-- Renta inicial que no excede del límite máximo del sistema de índices de precios de referencia. -/
  rentaNoExcedeDelLimiteMaximoDePrecios : Bool := false
  /-- Finalizado el plazo mínimo de cinco años o la última de sus prórrogas (arts. 9 y 10 de la
  LAU). -/
  plazoMinimoDeCincoAniosFinalizado : Bool := false
  /-- El nuevo contrato se celebra con el mismo arrendatario. -/
  mismoArrendatario : Bool := false
  /-- El arrendatario es una Administración Pública o una entidad sin fines lucrativos del título II
  de la Ley 49/2002. -/
  arrendatarioAdministracionOEntidadSinFinesLucrativos : Bool := false
  /-- Ese arrendatario destina la vivienda al alquiler social o al alojamiento de personas en situación
  de vulnerabilidad económica. -/
  destinoSocialOAlojamientoDeVulnerables : Bool := false
  /-- La vivienda está acogida a un programa público de vivienda o a una calificación en virtud de la
  cual la Administración competente establece una limitación de la renta del alquiler. Es la tercera
  alternativa de la letra c) del art. 23.2 y no exige que el arrendatario sea una Administración o una
  entidad sin fines lucrativos. -/
  programaPublicoDeViviendaConLimitacionDeRenta : Bool := false
  /-- Actuación de rehabilitación del art. 41.1 del Reglamento del Impuesto finalizada en los dos años
  anteriores a la celebración del contrato. -/
  rehabilitacionFinalizadaEnLosDosAniosAnteriores : Bool := false
  /-- Prórroga tácita del contrato del art. 10 de la LAU. -/
  prorrogaTacitaDelArt10LAU : Bool := false
  /-- El plazo mínimo de cinco años del art. 9 de la LAU se produce con posterioridad al 1 de diciembre
  de 2026. -/
  plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 : Bool := false
  /-- El contrato cumple el art. 17.6 de la LAU. -/
  cumpleElArt17punto6LAU : Bool := true
  /-- El rendimiento neto se calculó en una autoliquidación presentada antes de iniciarse el
  procedimiento de verificación, comprobación limitada o inspección. -/
  autoliquidacionPresentadaAntesDelProcedimiento : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 23.2.a).1.º] La renta inicial se ha rebajado en más del 5 por ciento respecto de la última
renta del contrato anterior, una vez aplicada su cláusula de actualización anual. -/
def rebajaMayorQueElCincoPorCiento (d : ArrendamientoDeVivienda) : Bool :=
  d.rentaInicial * 100 < d.ultimaRentaDelContratoAnteriorActualizada * 95

/-- [LIRPF 23.2.a).2.º] La renta inicial no es superior a la última renta del contrato anterior. -/
def rentaInicialNoSuperiorALaAnterior (d : ArrendamientoDeVivienda) : Bool :=
  d.rentaInicial ≤ d.ultimaRentaDelContratoAnteriorActualizada

/-- [LIRPF 23.2.a).3.º] El incremento de la renta inicial no supera el porcentaje indicado, comparado
en proporción exacta y sin truncar el cociente. -/
def incrementoNoSuperiorAl (d : ArrendamientoDeVivienda) (porcentaje : Nat) : Bool :=
  d.rentaInicial * 100 ≤ d.ultimaRentaDelContratoAnteriorActualizada * (100 + porcentaje)

/-- Reducción candidata del art. 23.2: puntos básicos y si se aplica solo sobre la parte del rendimiento
que corresponde a los arrendatarios de 18 a 35 años. -/
structure CandidataDeReduccion where
  /-- Puntos básicos de la reducción; cero si la reducción no procede. -/
  puntos : PuntosBasicos
  /-- La reducción se aplica solo sobre la parte proporcional de los arrendatarios de 18 a 35
  años. -/
  soloSobreLaParteDeArrendatariosEntre18y35 : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 23.2.a).1.º] Nuevo contrato con rebaja de más del 5 por ciento: 100 por ciento con el mismo
arrendatario tras el plazo mínimo de cinco años o con otro arrendatario por debajo del límite máximo de
precios; 95 por ciento en zona tensionada y arrendatario de 18 a 35 años; 90 por ciento en zona
tensionada; 85 por ciento con arrendatario de 18 a 35 años; 70 por ciento en los restantes casos. -/
def candidataConRebaja (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if (d.mismoArrendatario && d.plazoMinimoDeCincoAniosFinalizado) ||
      (!d.mismoArrendatario && d.rentaPorDebajoDelLimiteMaximoDePrecios) then ⟨10000, false⟩
  else if d.zonaDeMercadoResidencialTensionado && d.arrendatarioEntre18y35 then ⟨9500, true⟩
  else if d.zonaDeMercadoResidencialTensionado then ⟨9000, false⟩
  else if d.arrendatarioEntre18y35 then ⟨8500, true⟩
  else ⟨7000, false⟩

/-- [LIRPF 23.2.a).2.º y 3.º] Contrato sin rebaja superior al 5 por ciento: 50 por ciento si la renta
inicial no supera la anterior y 40, 30, 25, 20 o 15 por ciento según que el incremento sea de hasta el
5, el 10, el 15, el 20 por ciento o mayor. -/
def candidataSinRebaja (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if rentaInicialNoSuperiorALaAnterior d then ⟨5000, false⟩
  else if incrementoNoSuperiorAl d 5 then ⟨4000, false⟩
  else if incrementoNoSuperiorAl d 10 then ⟨3000, false⟩
  else if incrementoNoSuperiorAl d 15 then ⟨2500, false⟩
  else if incrementoNoSuperiorAl d 20 then ⟨2000, false⟩
  else ⟨1500, false⟩

/-- [LIRPF 23.2.a)] Letra a): nuevo contrato del mismo arrendador que no sea gran tenedor al
celebrarlo. -/
def candidataLetraA (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if d.granTenedor || !d.nuevoContratoDelMismoArrendador then ⟨0, false⟩
  else if rebajaMayorQueElCincoPorCiento d then candidataConRebaja d
  else candidataSinRebaja d

/-- [LIRPF 23.2.b)] Letra b): vivienda alquilada por primera vez por un arrendador que no sea gran
tenedor: 100 por ciento por debajo del límite máximo de precios, 95 por ciento en zona tensionada con
arrendatario de 18 a 35 años, 90 por ciento en zona tensionada, 85 por ciento con arrendatario de 18 a
35 años y 50 por ciento en los restantes casos. -/
def candidataLetraB (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if d.granTenedor || !d.primeraVezQueSeAlquila then ⟨0, false⟩
  else if d.rentaPorDebajoDelLimiteMaximoDePrecios then ⟨10000, false⟩
  else if d.zonaDeMercadoResidencialTensionado && d.arrendatarioEntre18y35 then ⟨9500, true⟩
  else if d.zonaDeMercadoResidencialTensionado then ⟨9000, false⟩
  else if d.arrendatarioEntre18y35 then ⟨8500, true⟩
  else ⟨5000, false⟩

/-- [LIRPF 23.2.c)] Letra c): 70 por ciento cuando el arrendatario es una Administración Pública o una
entidad sin fines lucrativos del título II de la Ley 49/2002 que destina la vivienda al alquiler social
o al alojamiento de personas en situación de vulnerabilidad económica, o cuando la vivienda está acogida
a un programa público de vivienda o calificación en virtud del cual la Administración competente
establece una limitación de la renta del alquiler, sin exigir que el arrendatario sea público. -/
def candidataLetraC (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if (d.arrendatarioAdministracionOEntidadSinFinesLucrativos &&
      d.destinoSocialOAlojamientoDeVulnerables) ||
      d.programaPublicoDeViviendaConLimitacionDeRenta then ⟨7000, false⟩
  else ⟨0, false⟩

/-- [LIRPF 23.2.d)] Letra d): 60 por ciento cuando la vivienda ha sido objeto de una actuación de
rehabilitación del art. 41.1 del Reglamento del Impuesto finalizada en los dos años anteriores a la
celebración del contrato. -/
def candidataLetraD (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if d.rehabilitacionFinalizadaEnLosDosAniosAnteriores then ⟨6000, false⟩ else ⟨0, false⟩

/-- [LIRPF 23.2, párrafo sexto] Porcentaje del 80 por ciento aplicable durante el período en que se
prorroga tácitamente el contrato de arrendamiento de vivienda. -/
def reduccionPorProrrogaTacita : PuntosBasicos := 8000

/-- [LIRPF 23.2, párrafo sexto] La prórroga tácita del art. 10 de la LAU abre el 80 por ciento si la
renta inicial no excede del límite máximo de precios en el momento de la prórroga y el arrendador no es
gran tenedor. -/
def prorrogaTacitaDelOchentaPorCiento (d : ArrendamientoDeVivienda) : Bool :=
  d.prorrogaTacitaDelArt10LAU && d.rentaNoExcedeDelLimiteMaximoDePrecios && !d.granTenedor

/-- [LIRPF 23.2, párrafo sexto] Durante la prórroga tácita del art. 10 de la LAU la reducción es del 80
por ciento. -/
def candidataProrrogaTacita (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if prorrogaTacitaDelOchentaPorCiento d then ⟨reduccionPorProrrogaTacita, false⟩ else ⟨0, false⟩

/-- [LIRPF DT38, párrafo tercero] La reducción del 80 por ciento de la prórroga tácita alcanza, con independencia de la
fecha en que se celebró el contrato, a los rendimientos de la prórroga cuyo plazo mínimo de cinco años
del art. 9 de la LAU se produce con posterioridad al 1 de diciembre de 2026. -/
def prorrogaTacitaDeLaDT38punto3 (d : ArrendamientoDeVivienda) : Bool :=
  prorrogaTacitaDelOchentaPorCiento d && d.plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026

/-- [LIRPF 23.2] [LIRPF DT38, párrafo tercero] La prórroga tácita del art. 10 de la LAU abre el 80 por
ciento sobre una reducción de una redacción anterior ya calculada en importe: con el criterio de la
reducción de mayor cuantía entra en el máximo y, con el criterio contrario, la sustituye. -/
def reduccionDeUnaRedaccionAnteriorPorImporte (d : ArrendamientoDeVivienda) (base : Centimos)
    (importe : Centimos) (c : Criterios := {}) : Centimos :=
  if !prorrogaTacitaDeLaDT38punto3 d then importe
  else if c.prorrogaTacitaEntraEnElMaximo then max importe (aplicarPB base reduccionPorProrrogaTacita)
  else aplicarPB base reduccionPorProrrogaTacita

/-- [LIRPF 23.2] [LIRPF DT38, párrafo tercero] Reducción del art. 23.2 en las redacciones a las que remiten los
apartados 1 y 2 de la DT 38.ª cuando la prórroga tácita abre el 80 por ciento de la DT 38.ª.3: entra en
la regla de la reducción de mayor cuantía con el criterio sobre la prórroga tácita. -/
def reduccionDeUnaRedaccionAnterior (d : ArrendamientoDeVivienda) (base : Centimos)
    (puntosDeLaRedaccion : PuntosBasicos) (c : Criterios := {}) : Centimos :=
  reduccionDeUnaRedaccionAnteriorPorImporte d base (aplicarPB base puntosDeLaRedaccion) c

/-- [LIRPF 23.2] [LIRPF DT38, párrafo tercero] Con el criterio de la reducción de mayor cuantía, el 80 por
ciento de la prórroga tácita nunca rebaja la reducción que ya daba la redacción anterior. -/
theorem prorrogaTacitaDeLaDT38punto3NoReduceElImporte (d : ArrendamientoDeVivienda) (base : Centimos)
    (importe : Centimos) (c : Criterios) (h : c.prorrogaTacitaEntraEnElMaximo = true) :
    importe ≤ reduccionDeUnaRedaccionAnteriorPorImporte d base importe c := by
  unfold reduccionDeUnaRedaccionAnteriorPorImporte
  split
  · exact Nat.le_refl _
  · exact Nat.le_max_left _ _

/-- [LIRPF 23.2] Reducciones del apartado 2 aplicables al contrato, según el criterio sobre la prórroga
tácita. -/
def candidatasDelArticulo23punto2 (d : ArrendamientoDeVivienda) (c : Criterios := {}) :
    List CandidataDeReduccion :=
  let letras := [candidataLetraA d, candidataLetraB d, candidataLetraC d, candidataLetraD d]
  if c.prorrogaTacitaEntraEnElMaximo then letras ++ [candidataProrrogaTacita d]
  else if (candidataProrrogaTacita d).puntos = 0 then letras else [candidataProrrogaTacita d]

/-- Importe de una reducción candidata sobre el rendimiento neto positivo: las de las letras b´) y d´)
del número 1.º y las de los números 2.º y 4.º de la letra b) se aplican solo sobre la parte proporcional
de los arrendatarios de 18 a 35 años (art. 23.2). -/
def importeDeLaCandidata (d : ArrendamientoDeVivienda) (base : Centimos)
    (k : CandidataDeReduccion) : Centimos :=
  if k.soloSobreLaParteDeArrendatariosEntre18y35 then
    aplicarPB (aplicarPB base d.proporcionDelRendimientoDeArrendatariosEntre18y35) k.puntos
  else aplicarPB base k.puntos

/-- [LIRPF 23.2, párrafo séptimo] «En caso de cumplirse los requisitos para aplicar varias de las
reducciones señaladas a un mismo rendimiento neto, le resultará de aplicación la reducción de mayor
cuantía». -/
def reduccionDelArticulo23punto2 (d : ArrendamientoDeVivienda) (base : Centimos)
    (c : Criterios := {}) : Centimos :=
  importeMaximo ((candidatasDelArticulo23punto2 d c).map (importeDeLaCandidata d base))

/-- [LIRPF 23.2] La reducción de mayor cuantía no es inferior a ninguna de las que proceden: la regla del
párrafo séptimo se comprueba contra las candidatas. -/
theorem reduccionDeMayorCuantia (d : ArrendamientoDeVivienda) (base : Centimos) (c : Criterios)
    (k : CandidataDeReduccion) (h : k ∈ candidatasDelArticulo23punto2 d c) :
    importeDeLaCandidata d base k ≤ reduccionDelArticulo23punto2 d base c := by
  unfold reduccionDelArticulo23punto2
  exact importeMaximo_cota _ _ (List.mem_map.mpr ⟨k, h, rfl⟩)

/-! ### Redacciones anteriores del art. 23.2 (DT 38.ª) -/

/-- Fecha de entrada en vigor de la Ley 12/2023, de 24 de mayo, por el derecho a la vivienda: 26 de mayo
de 2023, el día siguiente al de su publicación (BOE de 25 de mayo de 2023). -/
def entradaEnVigorLey12de2023 : Fecha := ⟨2023, 5, 26⟩

/-- [LIRPF DT38.2] Fecha a partir de la cual los contratos quedan sujetos a la redacción vigente del
art. 23.2: el 1 de diciembre de 2026. -/
def unoDeDiciembreDe2026 : Fecha := ⟨2026, 12, 1⟩

/-- Redacción del art. 23.2 aplicable al contrato. -/
inductive RedaccionDel23punto2 where
  /-- Redacción vigente a 31 de diciembre de 2021 (DT 38.ª.1): el 60 por ciento. -/
  | del2021
  /-- Redacción vigente a 31 de diciembre de 2025 (DT 38.ª.2): 90, 70, 60 y 50 por ciento. -/
  | del2025
  /-- Redacción del texto consolidado, para los contratos desde el 1 de diciembre de 2026. -/
  | del2026
  deriving Repr, DecidableEq

/-- [LIRPF DT38.1] [LIRPF DT38.2] Reparto de los contratos por su fecha de celebración: antes de la
entrada en vigor de la Ley 12/2023, la redacción vigente a 31 de diciembre de 2021; entre esa fecha y el
1 de diciembre de 2026, la vigente a 31 de diciembre de 2025; desde el 1 de diciembre de 2026, la del
texto consolidado. -/
def redaccionAplicable (fecha : Fecha) : RedaccionDel23punto2 :=
  if fecha.lt entradaEnVigorLey12de2023 then .del2021
  else if fecha.lt unoDeDiciembreDe2026 then .del2025
  else .del2026

/-- [LIRPF DT38.1] Redacción vigente a 31 de diciembre de 2021 del art. 23.2: el 60 por ciento del
rendimiento neto positivo del arrendamiento de vivienda.
Fuente: art. 23.2 de la versión consolidada publicada el 29 de diciembre de 2021
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20211229&tn=1), la última en vigor ese día:
«el rendimiento neto positivo ... se reducirá en un 60 por ciento». El porcentaje lo puso el art. 3.2
de la Ley 11/2021, de 9 de julio (BOE-A-2021-11473), y no es el del texto original de 2006, que decía
«se reducirá en un 50 por ciento»
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20061129&tn=1). -/
def reduccionDel2021 : PuntosBasicos := 6000

/-- [LIRPF DT38.2] [LIRPF 23.2, letra a), redacción vigente a 31 de diciembre de 2025] Nuevo contrato
formalizado por el mismo arrendador sobre una vivienda situada en zona de mercado residencial tensionado
en el que la renta inicial se rebaja en más de un 5 por ciento: 90 por ciento. La redacción de 2025 no
exige que el arrendador no sea gran tenedor; esa condición la añaden las letras a) y b) del texto
consolidado. -/
def candidataRebajaEnZonaTensionadaDel2025 (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if d.nuevoContratoDelMismoArrendador && rebajaMayorQueElCincoPorCiento d &&
      d.zonaDeMercadoResidencialTensionado then ⟨9000, false⟩
  else ⟨0, false⟩

/-- [LIRPF DT38.2] [LIRPF 23.2, letra b).1.º, redacción vigente a 31 de diciembre de 2025] Vivienda
alquilada por primera vez, situada en zona de mercado residencial tensionado y arrendada a un arrendatario
de 18 a 35 años: 70 por ciento, que se aplica a la parte del rendimiento neto que proporcionalmente
corresponda a los arrendatarios que cumplan esos requisitos. -/
def candidataPrimeraVezDel2025 (d : ArrendamientoDeVivienda) : CandidataDeReduccion :=
  if d.primeraVezQueSeAlquila && d.zonaDeMercadoResidencialTensionado && d.arrendatarioEntre18y35 then
    ⟨7000, true⟩
  else ⟨0, false⟩

/-- [LIRPF DT38.2] [LIRPF 23.2, redacción vigente a 31 de diciembre de 2025] Candidatas del apartado en el
orden de sus letras: el 90 por ciento de la letra a); el 70 por ciento de la letra b).1.º (primera vez en
zona tensionada con arrendatario de 18 a 35 años) y el de la letra b).2.º (Administración Pública,
entidad sin fines lucrativos o programa público de vivienda con limitación de renta); el 60 por ciento de
la letra c) (rehabilitación); y, «en cualquier otro caso», el 50 por ciento de la letra d), que cierra la
lista. La redacción de 2025 no tiene los tramos del 100, 95 y 85 por ciento ni los del incremento de renta
del número 3.º del texto consolidado.

La lista reutiliza `candidataLetraC` y `candidataLetraD`, que llevan los nombres de las letras c) y d) del
texto consolidado, porque en la redacción de 2025 son la letra b).2.º (Administración Pública o programa
público de vivienda, 70 por ciento) y la letra c) (rehabilitación, 60 por ciento) y el importe coincide.

Interpretación: las letras se encadenan con «cuando no cumpliéndose los requisitos anteriores» y no con la
regla de la mayor cuantía, que el texto consolidado añade después; por eso manda el orden de la lista. La
letra d) es una cláusula residual —«en cualquier otro caso»—, de modo que el 50 por ciento no alcanza a la
parte del rendimiento que no corresponde a los arrendatarios de 18 a 35 años cuando procede el 70 por
ciento proporcional de la letra b).1.º: esa parte se queda sin reducción.
Caso: dos arrendatarios de una vivienda alquilada por primera vez en zona tensionada, uno de 30 años y
otro de 45, con 10.000 € de rendimiento neto y una proporción del 50 por ciento para el de 30 años: la
reducción es el 70 por ciento de 5.000 € (3.500 €) y no esa cifra más el 50 por ciento de los otros 5.000
€ (6.000 €).
Fuente: BOE-A-2023-12203, disposición final 2.1, art. 23.2, letra b).1.º («esta reducción se aplicará
sobre la parte del rendimiento neto que proporcionalmente corresponda a los arrendatarios que cumplan los
requisitos previstos en esta letra») y letra d) («En un 50 por ciento, en cualquier otro caso»); y AEAT,
Manual práctico de Renta 2025, capítulo 4, «Cuadro-resumen: reducciones por arrendamiento de viviendas del
artículo 23.2 de la Ley del IRPF aplicables en 2025», que da el 70 por ciento «cuando no cumpliéndose
requisitos anteriores» concurra alguno de sus supuestos y el 60 por ciento «cuando no cumpliéndose
requisitos anteriores» haya rehabilitación
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c04-rendimientos-capital-inmobiliario/reducciones-rendimiento-neto/arrendamiento-inmuebles-destinados-vivienda/cuadro-reducciones-arrendamiento.html -/
def candidatasDel2025 (d : ArrendamientoDeVivienda) : List CandidataDeReduccion :=
  [candidataRebajaEnZonaTensionadaDel2025 d, candidataPrimeraVezDel2025 d, candidataLetraC d,
    candidataLetraD d, ⟨5000, false⟩]

/-- Primera candidata que procede —puntos básicos distintos de cero— en el orden en que se da la lista:
así se resuelven las exclusiones del art. 23.2, que encadena sus letras con «cuando no cumpliéndose los
requisitos señalados en la letra anterior» y cierra con «en cualquier otro caso». -/
def primeraCandidataQueProcede (d : ArrendamientoDeVivienda) (base : Centimos) :
    List CandidataDeReduccion → CandidataDeReduccion
  | [] => ⟨0, false⟩
  | k :: ks =>
    if importeDeLaCandidata d base k = 0 then primeraCandidataQueProcede d base ks else k

/-- [LIRPF DT38.2] Redacción vigente a 31 de diciembre de 2025 del art. 23.2: 90 por ciento con rebaja de
más del 5 por ciento en zona de mercado residencial tensionado; 70 por ciento cuando la vivienda se alquila
por primera vez en zona tensionada a un arrendatario de 18 a 35 años, o cuando el arrendatario es una
Administración Pública o entidad sin fines lucrativos que la destine al alquiler social o a personas
vulnerables, o cuando la vivienda está acogida a un programa público de vivienda con limitación de renta;
60 por ciento con actuación de rehabilitación; y 50 por ciento en cualquier otro caso.
Fuente: disposición final 2.1 de la Ley 12/2023, de 24 de mayo (BOE-A-2023-12203,
https://www.boe.es/buscar/act.php?id=BOE-A-2023-12203), que dio al art. 23.2 la redacción vigente a 31 de
diciembre de 2025 y a la que remite el apartado 2 de la DT 38.ª. -/
def reduccionDel2025 (d : ArrendamientoDeVivienda) (base : Centimos) : Centimos :=
  importeDeLaCandidata d base (primeraCandidataQueProcede d base (candidatasDel2025 d))

/-- [LIRPF DT38.2] La cascada decide por el importe y no por los puntos: una candidata que no reduce nada
—porque la parte proporcional de los arrendatarios de 18 a 35 años es cero— deja paso a la siguiente letra
y no bloquea el 50 por ciento residual. -/
example :
    reduccionDel2025
      { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := euros 1000,
        primeraVezQueSeAlquila := true, zonaDeMercadoResidencialTensionado := true,
        arrendatarioEntre18y35 := true,
        proporcionDelRendimientoDeArrendatariosEntre18y35 := 0 } (euros 1000) = euros 500 :=
  by decide

/-- [LIRPF DT38.2] [LIRPF 23.2, letra c), redacción vigente a 31 de diciembre de 2025] La cascada decide
por el orden de las letras y no por la cuantía: con 10.000 € de rendimiento, la mitad imputable a un
arrendatario de 30 años y una rehabilitación terminada en el plazo, procede el 70 por ciento de la letra
b).1.º sobre esa mitad —3.500 €— y la rehabilitación de la letra c), que daría 6.000 € sobre el
rendimiento íntegro, no se aplica ni se suma, porque su letra exige «no cumpliéndose los requisitos
anteriores». Es la diferencia con la redacción del texto consolidado, donde sí rige la reducción de mayor
cuantía.

Fuente: AEAT, Manual práctico de Renta 2025, capítulo 4, «Cuadro-resumen: reducciones por arrendamiento de
viviendas del artículo 23.2 de la Ley del IRPF aplicables en 2025»
https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c04-rendimientos-capital-inmobiliario/reducciones-rendimiento-neto/arrendamiento-inmuebles-destinados-vivienda/cuadro-reducciones-arrendamiento.html -/
example :
    reduccionDel2025
      { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := euros 1000,
        primeraVezQueSeAlquila := true, zonaDeMercadoResidencialTensionado := true,
        arrendatarioEntre18y35 := true,
        proporcionDelRendimientoDeArrendatariosEntre18y35 := 5000,
        rehabilitacionFinalizadaEnLosDosAniosAnteriores := true } (euros 10000) = euros 3500 :=
  by decide

/-- [LIRPF DT38.2] Ninguna reducción de la redacción de 2025 supera el 90 por ciento: la letra a) es su
techo y los tramos del 100 y del 95 por ciento del texto consolidado no existen en ella. -/
theorem candidatasDel2025NoSuperanElNoventaPorCiento (d : ArrendamientoDeVivienda)
    (k : CandidataDeReduccion) (h : k ∈ candidatasDel2025 d) : k.puntos ≤ 9000 := by
  unfold candidatasDel2025 at h
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl
  · unfold candidataRebajaEnZonaTensionadaDel2025
    split <;> decide
  · unfold candidataPrimeraVezDel2025
    split <;> decide
  · unfold candidataLetraC
    split <;> decide
  · unfold candidataLetraD
    split <;> decide
  · decide

/-- [LIRPF 23.2] Reducción por arrendamiento de vivienda sobre el rendimiento neto positivo: solo
procede con autoliquidación presentada antes del procedimiento de verificación, comprobación limitada o
inspección y con contratos que cumplen el art. 17.6 de la LAU; la parte del rendimiento derivada de
ingresos no incluidos o de gastos indebidamente deducidos que se regularice en el procedimiento queda
fuera de la reducción. La redacción aplicable depende de la fecha del contrato, salvo el 80 por ciento
de la prórroga tácita, que la DT 38.ª.3 extiende a los contratos de cualquier fecha. -/
def reduccionPorArrendamientoDeVivienda (d : ArrendamientoDeVivienda) (netoPositivo : Centimos)
    (parteRegularizadaEnElProcedimiento : Centimos) (c : Criterios := {}) : Centimos :=
  if !d.autoliquidacionPresentadaAntesDelProcedimiento || !d.cumpleElArt17punto6LAU then 0
  else
    let base := netoPositivo - parteRegularizadaEnElProcedimiento
    match redaccionAplicable d.fechaDeCelebracion with
    | .del2021 => reduccionDeUnaRedaccionAnterior d base reduccionDel2021 c
    | .del2025 => reduccionDeUnaRedaccionAnteriorPorImporte d base (reduccionDel2025 d base) c
    | .del2026 => reduccionDelArticulo23punto2 d base c

/-- [LIRPF 23.2.a).1.º] Una rebaja de 51 € sobre 1.000 € supera el 5 por ciento. -/
example : rebajaMayorQueElCincoPorCiento { fechaDeCelebracion := ⟨2026, 1, 1⟩, rentaInicial := euros 949, ultimaRentaDelContratoAnteriorActualizada := euros 1000 } = true := by decide

/-- [LIRPF 23.2.a).1.º] Una rebaja de 50 € sobre 1.000 € es exactamente el 5 por ciento: no supera el
límite y no abre la letra a).1.º. -/
example : rebajaMayorQueElCincoPorCiento { fechaDeCelebracion := ⟨2026, 1, 1⟩, rentaInicial := euros 950, ultimaRentaDelContratoAnteriorActualizada := euros 1000 } = false := by decide

/-- [LIRPF 23.2.a).3.º] Un incremento del 5 por ciento exacto entra en la letra a´) del número 3.º. -/
example : incrementoNoSuperiorAl { fechaDeCelebracion := ⟨2026, 1, 1⟩, rentaInicial := euros 1050, ultimaRentaDelContratoAnteriorActualizada := euros 1000 } 5 = true := by decide

/-- [LIRPF 23.2.a).3.º] Un incremento del 5,1 por ciento ya no entra en el tramo del 5 por ciento. -/
example : incrementoNoSuperiorAl { fechaDeCelebracion := ⟨2026, 1, 1⟩, rentaInicial := euros 1051, ultimaRentaDelContratoAnteriorActualizada := euros 1000 } 5 = false := by decide

/-- [LIRPF DT38.1] Un contrato de 25 de mayo de 2023 queda en la redacción vigente a 31 de diciembre de
2021. -/
example : redaccionAplicable ⟨2023, 5, 25⟩ = .del2021 := by decide

/-- [LIRPF DT38.1] Uno de 26 de mayo de 2023, fecha de entrada en vigor de la Ley 12/2023, pasa a la
redacción vigente a 31 de diciembre de 2025. -/
example : redaccionAplicable ⟨2023, 5, 26⟩ = .del2025 := by decide

/-- [LIRPF DT38.2] Un contrato de 30 de noviembre de 2026 sigue en la redacción de 2025. -/
example : redaccionAplicable ⟨2026, 11, 30⟩ = .del2025 := by decide

/-- [LIRPF DT38.2] Uno de 1 de diciembre de 2026 queda sujeto a la redacción del texto consolidado. -/
example : redaccionAplicable ⟨2026, 12, 1⟩ = .del2026 := by decide

/-- [LIRPF DT38.1] Un contrato de 2019 se reduce en el 60 por ciento con independencia de la zona y de
la edad del arrendatario. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2019, 3, 1⟩, rentaInicial := euros 1000, ultimaRentaDelContratoAnteriorActualizada := euros 2000, zonaDeMercadoResidencialTensionado := true, arrendatarioEntre18y35 := true } (euros 1000) 0 = euros 600 := by decide

/-- [LIRPF DT38.2] Un contrato del 1 de junio de 2023 en zona tensionada con rebaja de más del 5 por
ciento se reduce en el 90 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2023, 6, 1⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true } (euros 1000) 0 = euros 900 := by decide

/-- [LIRPF DT38.2] El mismo contrato fuera de zona tensionada se reduce en el 50 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2023, 6, 1⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true } (euros 1000) 0 = euros 500 := by decide

/-- [LIRPF DT38.2] Con una subida de renta del 15 por ciento la redacción de 2025 no aplica ninguna
reducción específica y deja el 50 por ciento restante. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2026, 11, 30⟩, rentaInicial := euros 1150, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true } (euros 1000) 0 = euros 500 := by decide

/-- [LIRPF DT38.2] Un contrato de 2024 sin ninguno de los supuestos cualificados de la redacción de 2025 se
reduce en el 50 por ciento de su letra d). -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := euros 1000 } (euros 1000) 0 = euros 500 := by decide

/-- [LIRPF DT38.1] Regresión: un contrato de 25 de mayo de 2023, anterior a la Ley 12/2023, sigue en el 60
por ciento de la redacción de 2021, que no cambia. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2023, 5, 25⟩, rentaInicial := euros 1000, zonaDeMercadoResidencialTensionado := true, arrendatarioEntre18y35 := true } (euros 1000) 0 = euros 600 := by decide

/-- [LIRPF DT38.2] Un contrato de 2024 con rebaja de más del 5 por ciento en zona tensionada sobre los
3.287,09 € del supuesto de la AEAT: el 90 por ciento de la letra a) son 2.958,38 €. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := euros 650, ultimaRentaDelContratoAnteriorActualizada := euros 700, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true } 328709 0 = 295838 := by decide

/-- [LIRPF DT38.2] La redacción de 2025 no excluye al gran tenedor: el 90 por ciento de la letra a) exige
rebaja de más del 5 por ciento en zona tensionada, pero no que el arrendador no sea gran tenedor. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true, granTenedor := true } (euros 1000) 0 = euros 900 := by decide

/-- [LIRPF DT38.2] [LIRPF 23.2, letra b).1.º, redacción de 2025] Vivienda alquilada por primera vez en
zona tensionada a un arrendatario de 18 a 35 años: el 70 por ciento de los 3.287,09 € del supuesto de la
AEAT son 2.300,96 €. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := 328709, primeraVezQueSeAlquila := true, zonaDeMercadoResidencialTensionado := true, arrendatarioEntre18y35 := true } 328709 0 = 230096 := by decide

/-- [LIRPF DT38.2] La primera vez que se alquila solo abre el 70 por ciento con arrendatario de 18 a 35
años en zona tensionada; sin ese requisito de edad la letra d) deja el 50 por ciento: 1.643,54 € sobre los
mismos 3.287,09 €. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := 328709, primeraVezQueSeAlquila := true, zonaDeMercadoResidencialTensionado := true } 328709 0 = 164354 := by decide

/-- [LIRPF DT38.2] Fuera de zona tensionada la primera vez que se alquila tampoco alcanza el 70 por ciento:
la letra d) reduce el 50 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := 328709, primeraVezQueSeAlquila := true, arrendatarioEntre18y35 := true } 328709 0 = 164354 := by decide

/-- [LIRPF DT38.2] La letra d) de la redacción de 2025 es residual: con el 70 por ciento proporcional de la
letra b).1.º y una rehabilitación del 60 por ciento, procede la primera —el 70 por ciento de la mitad del
rendimiento, 3.500 €— y no el 60 por ciento de todo él (6.000 €), porque la letra c) exige «no cumpliéndose
los requisitos de las letras anteriores». -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 1, 1⟩, rentaInicial := euros 1000, primeraVezQueSeAlquila := true, zonaDeMercadoResidencialTensionado := true, arrendatarioEntre18y35 := true, proporcionDelRendimientoDeArrendatariosEntre18y35 := 5000, rehabilitacionFinalizadaEnLosDosAniosAnteriores := true } (euros 10000) 0 = euros 3500 := by decide

/-- [LIRPF 23.2.b).3.º] El mismo contrato de primera vez en zona tensionada celebrado desde el 1 de
diciembre de 2026 se reduce en el 90 por ciento por la letra b).3.º del texto consolidado, y no en el 50
por ciento de la redacción de 2025: la fecha del contrato cambia la cuantía. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2026, 12, 1⟩, rentaInicial := 328709, primeraVezQueSeAlquila := true, zonaDeMercadoResidencialTensionado := true } 328709 0 = 295838 := by decide

/-- [LIRPF 23.2.a).3.º.c´)] El mismo contrato celebrado el 1 de diciembre de 2026 baja al 25 por ciento:
la redacción del texto consolidado reduce por tramos de incremento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2026, 12, 1⟩, rentaInicial := euros 1150, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true } (euros 1000) 0 = euros 250 := by decide

/-- [LIRPF 23.2.a).1.º.c´)] Sin rebaja de renta, la zona tensionada no alcanza el 90 por ciento: la
letra c´) exige una rebaja de más del 5 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2026, 12, 1⟩, rentaInicial := euros 1000, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true } (euros 1000) 0 = euros 500 := by decide

/-- [LIRPF 23.2.a).1.º.b´)] Zona tensionada con arrendatario de 18 a 35 años y rebaja de más del 5 por
ciento: 95 por ciento, aplicado solo a la parte de esos arrendatarios. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2026, 12, 1⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true, arrendatarioEntre18y35 := true, proporcionDelRendimientoDeArrendatariosEntre18y35 := 5000 } (euros 1000) 0 = euros 475 := by decide

/-- [LIRPF 23.2.a).1.º.a´)] El mismo arrendador, finalizado el plazo mínimo de cinco años, celebra nuevo
contrato con rebaja de más del 5 por ciento y con el mismo arrendatario: 100 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, mismoArrendatario := true, plazoMinimoDeCincoAniosFinalizado := true } (euros 2000) 0 = euros 2000 := by decide

/-- [LIRPF 23.2.a).1.º.e´)] Con rebaja de más del 5 por ciento y sin zona ni edad, la reducción es del 70
por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true } (euros 1000) 0 = euros 700 := by decide

/-- [LIRPF 23.2.a).3.º.a´)] Incremento del 5 por ciento exacto: 40 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 1050, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true } (euros 1000) 0 = euros 400 := by decide

/-- [LIRPF 23.2.a).3.º.b´)] Incremento del 10 por ciento exacto: 30 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 1100, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true } (euros 1000) 0 = euros 300 := by decide

/-- [LIRPF 23.2.a).3.º.e´)] Incremento de más del 20 por ciento: 15 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 1300, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true } (euros 1000) 0 = euros 150 := by decide

/-- [LIRPF 23.2.b).1.º] Primera vez que se alquila por debajo del límite máximo de precios: 100 por
ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 800, primeraVezQueSeAlquila := true, rentaPorDebajoDelLimiteMaximoDePrecios := true } (euros 1000) 0 = euros 1000 := by decide

/-- [LIRPF 23.2.b).5.º] Primera vez que se alquila con renta superior al límite máximo y sin zona
tensionada: 50 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 800, primeraVezQueSeAlquila := true } (euros 1000) 0 = euros 500 := by decide

/-- [LIRPF 23.2.c)] Administración Pública que destina la vivienda al alquiler social: 70 por
ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, arrendatarioAdministracionOEntidadSinFinesLucrativos := true, destinoSocialOAlojamientoDeVulnerables := true } (euros 1000) 0 = euros 700 := by decide

/-- [LIRPF 23.2.c)] La tercera alternativa de la letra c) es independiente del arrendatario: una
vivienda acogida a un programa público de vivienda con limitación de renta y arrendada a un particular
se reduce en el 70 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, programaPublicoDeViviendaConLimitacionDeRenta := true } (euros 1000) 0 = euros 700 := by decide

/-- [LIRPF DT38.2] [LIRPF 23.2.c)] La misma vivienda en la redacción de 2025 también alcanza el 70 por
ciento con arrendatario privado: el programa público de vivienda no exige un arrendatario público. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 6, 1⟩, rentaInicial := euros 500, programaPublicoDeViviendaConLimitacionDeRenta := true } (euros 1000) 0 = euros 700 := by decide

/-- [LIRPF 23.2.c)] La entidad sin fines lucrativos que no destina la vivienda a esos fines no abre la
letra c): sin nuevo contrato, primera vez, rehabilitación ni prórroga tácita, no procede reducción
alguna. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, arrendatarioAdministracionOEntidadSinFinesLucrativos := true } (euros 1000) 0 = 0 := by decide

/-- [LIRPF 23.2.d)] Actuación de rehabilitación finalizada en los dos años anteriores: 60 por
ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, rehabilitacionFinalizadaEnLosDosAniosAnteriores := true } (euros 1000) 0 = euros 600 := by decide

/-- [LIRPF 23.2] Prórroga tácita con rebaja de renta en zona tensionada: la candidata del 90 por ciento
supera a la del 80 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true, prorrogaTacitaDelArt10LAU := true, rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 1000) 0 = euros 900 := by decide

/-- [LIRPF 23.2] Sin otra reducción mayor, la prórroga tácita aplica el 80 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 1000, ultimaRentaDelContratoAnteriorActualizada := euros 1000, prorrogaTacitaDelArt10LAU := true, rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 1000) 0 = euros 800 := by decide

/-- [LIRPF DT38, párrafo tercero] Un contrato de 1 de junio de 2024 prorrogado tácitamente con el plazo mínimo de cinco
años del art. 9 de la LAU vencido después del 1 de diciembre de 2026 se reduce en el 80 por ciento,
aunque su redacción de 2025 solo diera el 50 por ciento. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 6, 1⟩, rentaInicial := euros 1000, prorrogaTacitaDelArt10LAU := true, plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 := true, rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 1000) 0 = euros 800 := by decide

/-- [LIRPF DT38, párrafo tercero] El mismo contrato de 2024 cuya prórroga tácita no alcanza el plazo mínimo posterior al
1 de diciembre de 2026 queda en el 50 por ciento de su redacción. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2024, 6, 1⟩, rentaInicial := euros 1000, prorrogaTacitaDelArt10LAU := true, rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 1000) 0 = euros 500 := by decide

/-- [LIRPF DT38, párrafo tercero] La regla no distingue fechas: un contrato de 2020, sujeto al 60 por ciento de la
DT 38.ª.1, se reduce igualmente en el 80 por ciento durante esa prórroga. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2020, 1, 1⟩, rentaInicial := euros 1000, prorrogaTacitaDelArt10LAU := true, plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 := true, rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 1000) 0 = euros 800 := by decide

/-- [LIRPF 23.2] [LIRPF DT38, párrafo tercero] Con el criterio contrario, el 80 por ciento de la prórroga tácita
sustituye al 90 por ciento de la letra c´) en lugar de entrar en el máximo. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 900, ultimaRentaDelContratoAnteriorActualizada := euros 1000, nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true, prorrogaTacitaDelArt10LAU := true, rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 1000) 0 { prorrogaTacitaEntraEnElMaximo := false } = euros 800 := by decide

/-- [LIRPF 23.2] [LIRPF DT38, párrafo tercero] Con el criterio adoptado, la reducción de la DT 38.ª.3 nunca rebaja la
que ya daba la redacción aplicable al contrato. -/
theorem prorrogaTacitaDeLaDT38punto3NoReduceLaReduccion (d : ArrendamientoDeVivienda) (base : Centimos)
    (puntos : PuntosBasicos) (c : Criterios) (h : c.prorrogaTacitaEntraEnElMaximo = true) :
    aplicarPB base puntos ≤ reduccionDeUnaRedaccionAnterior d base puntos c := by
  unfold reduccionDeUnaRedaccionAnterior
  exact prorrogaTacitaDeLaDT38punto3NoReduceElImporte d base (aplicarPB base puntos) c h

/-- [LIRPF 23.2] Sin autoliquidación previa al procedimiento no hay reducción. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, autoliquidacionPresentadaAntesDelProcedimiento := false } (euros 1000) 0 = 0 := by decide

/-- [LIRPF 23.2] El contrato que incumple el art. 17.6 de la LAU no da derecho a reducción. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, cumpleElArt17punto6LAU := false } (euros 1000) 0 = 0 := by decide

/-- [LIRPF 23.2] La parte del rendimiento regularizada en el procedimiento no se reduce. -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, rehabilitacionFinalizadaEnLosDosAniosAnteriores := true } (euros 1000) (euros 600) = euros 240 := by decide

/-- [LIRPF 23.2] El gran tenedor no accede a las reducciones de las letras a) y b). -/
example : reduccionPorArrendamientoDeVivienda { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 800, granTenedor := true, primeraVezQueSeAlquila := true, rentaPorDebajoDelLimiteMaximoDePrecios := true } (euros 1000) 0 = 0 := by decide

/-! ## Art. 23.3. Reducción por rendimientos irregulares -/

/-- [LIRPF 23.3] Importe máximo del rendimiento neto sobre el que se aplica la reducción. -/
def topeDeLaReduccionPorIrregularidad : Centimos := euros 300000

/-- [LIRPF 23.3] Reducción del 30 por ciento de los rendimientos netos con período de generación
superior a dos años o calificados reglamentariamente como obtenidos de forma notoriamente irregular en
el tiempo, cuando se imputen en un único período impositivo, con el tope de 300.000 euros. -/
def reduccionPorIrregularidad (neto : Centimos) (periodoDeGeneracionSuperiorADosAnios : Bool)
    (notoriamenteIrregular : Bool) (imputadoEnUnUnicoPeriodoImpositivo : Bool) : Centimos :=
  if (periodoDeGeneracionSuperiorADosAnios || notoriamenteIrregular) &&
      imputadoEnUnUnicoPeriodoImpositivo then
    aplicarPorcentaje (minCentimos neto topeDeLaReduccionPorIrregularidad) 30
  else 0

/-- [LIRPF 23.3] Un rendimiento de 1.000 € con período de generación superior a dos años se reduce en
300 €. -/
example : reduccionPorIrregularidad (euros 1000) true false true = euros 300 := by decide

/-- [LIRPF 23.3] Sin período de generación superior a dos años ni irregularidad notoria no hay
reducción. -/
example : reduccionPorIrregularidad (euros 1000) false false true = 0 := by decide

/-- [LIRPF 23.3] La reducción exige la imputación en un único período impositivo. -/
example : reduccionPorIrregularidad (euros 1000) true false false = 0 := by decide

/-- [LIRPF 23.3] El rendimiento notoriamente irregular sigue la misma regla. -/
example : reduccionPorIrregularidad (euros 1000) false true true = euros 300 := by decide

/-- [LIRPF 23.3] Con 500.000 € de rendimiento neto la reducción se calcula sobre los 300.000 € del
tope: 90.000 €. -/
example : reduccionPorIrregularidad (euros 500000) true false true = euros 90000 := by decide

/-- [LIRPF 23.3] Con 300.000 € exactos no hay exceso sobre el tope. -/
example : reduccionPorIrregularidad (euros 300000) true false true = euros 90000 := by decide

/-- [LIRPF 23.3] La reducción nunca supera el 30 por ciento de los 300.000 € del tope, sea cual sea el
rendimiento neto. -/
theorem reduccionPorIrregularidad_tope (neto : Centimos) (a b c : Bool) :
    reduccionPorIrregularidad neto a b c ≤ euros 90000 := by
  unfold reduccionPorIrregularidad topeDeLaReduccionPorIrregularidad
  split
  · have h : minCentimos neto (euros 300000) ≤ euros 300000 := minCentimos_le_derecha _ _
    have hle : aplicarPorcentaje (minCentimos neto (euros 300000)) 30 ≤
        aplicarPorcentaje (euros 300000) 30 := by
      unfold aplicarPorcentaje
      exact Nat.div_le_div_right (Nat.mul_le_mul_right 30 h)
    have hnum : aplicarPorcentaje (euros 300000) 30 = euros 90000 := by decide
    exact Nat.le_trans hle (Nat.le_of_eq hnum)
  · exact Nat.zero_le _

/-! ## Art. 24. Rendimiento en caso de parentesco -/

/-- Parentesco con el adquirente, cesionario, arrendatario o subarrendatario (art. 24). -/
inductive Parentesco where
  /-- Cónyuge del contribuyente. -/
  | conyuge
  /-- Pariente por consanguinidad o adopción, con el grado. -/
  | pariente (grado : Nat)
  /-- Afín, con el grado. -/
  | afin (grado : Nat)
  deriving Repr, DecidableEq

/-- [LIRPF 24] El precepto alcanza al cónyuge y a los parientes, incluidos los afines, hasta el tercer
grado inclusive. -/
def Parentesco.esDelArticulo24 : Parentesco → Bool
  | .conyuge => true
  | .pariente grado => decide (grado ≤ 3)
  | .afin grado => decide (grado ≤ 3)

/-- [LIRPF 24] Porcentaje medio efectivo: cien veces el cociente entre la renta imputada del art. 85 y
la suma de los valores catastrales de los inmuebles del art. 85 y de los del art. 24, en puntos
básicos. -/
def porcentajeMedioEfectivo (rentaImputada sumaDeValoresCatastrales : Centimos) : PuntosBasicos :=
  if sumaDeValoresCatastrales = 0 then 0 else rentaImputada * 10000 / sumaDeValoresCatastrales

/-- [LIRPF 24] Rendimiento neto mínimo: el porcentaje medio efectivo aplicado al valor catastral del
inmueble o, si carece de él o no se hubiera notificado al titular, al 50 por ciento del mayor entre el
valor comprobado por la Administración y el precio, contraprestación o valor de la adquisición. -/
def rendimientoMinimoPorParentesco (valorCatastral : Option Centimos)
    (valorComprobadoPorLaAdministracion valorDeAdquisicion : Centimos)
    (porcentajeMedio : PuntosBasicos) : Centimos :=
  match valorCatastral with
  | some v => aplicarPB v porcentajeMedio
  | none =>
    aplicarPB (aplicarPorcentaje (max valorComprobadoPorLaAdministracion valorDeAdquisicion) 50)
      porcentajeMedio

/-- [LIRPF 24] El rendimiento neto total no puede ser inferior al mínimo cuando el adquirente,
cesionario, arrendatario o subarrendatario es el cónyuge o un pariente, incluidos los afines, hasta el
tercer grado inclusive. Versión para un rendimiento neto no negativo; el saldo del art. 23.1, que puede
ser negativo, se trata con `rendimientoNetoConParentescoSaldo`. -/
def rendimientoNetoConParentesco (neto : Centimos) (parentesco : Option Parentesco)
    (minimo : Centimos) : Centimos :=
  match parentesco with
  | none => neto
  | some p => if p.esDelArticulo24 then max neto minimo else neto

/-- [LIRPF 24] El mismo mínimo sobre el saldo del art. 23.1: el suelo eleva al mínimo también un
rendimiento neto negativo, que no puede quedar por debajo de la renta imputada del art. 85. -/
def rendimientoNetoConParentescoSaldo (saldo : Saldo) (parentesco : Option Parentesco)
    (minimo : Centimos) : Saldo :=
  match parentesco with
  | none => saldo
  | some p => if p.esDelArticulo24 then max saldo (minimo : Saldo) else saldo

/-- [LIRPF 24] El tercer grado entra en el precepto. -/
example : Parentesco.esDelArticulo24 (.pariente 3) = true := by decide

/-- [LIRPF 24] El cuarto grado queda fuera. -/
example : Parentesco.esDelArticulo24 (.pariente 4) = false := by decide

/-- [LIRPF 24] Los afines hasta el tercer grado entran y los de cuarto grado no. -/
example : Parentesco.esDelArticulo24 (.afin 3) = true := by decide
example : Parentesco.esDelArticulo24 (.afin 4) = false := by decide

/-- [LIRPF 24] El cónyuge entra siempre. -/
example : Parentesco.esDelArticulo24 .conyuge = true := by decide

/-- [LIRPF 24] Con un solo inmueble de 100.000 € de valor catastral y una renta imputada del 2 por
ciento (2.000 €), el porcentaje medio efectivo es el 2 por ciento y el mínimo coincide con la renta
imputada del art. 85. -/
example : porcentajeMedioEfectivo (euros 2000) (euros 100000) = 200 := by decide
example : rendimientoMinimoPorParentesco (some (euros 100000)) 0 0 200 = euros 2000 := by decide

/-- [LIRPF 24] Un alquiler al hermano por 1.000 € netos se eleva al mínimo de 2.000 €. -/
example : rendimientoNetoConParentesco (euros 1000) (some (.pariente 2)) (euros 2000) = euros 2000 := by decide

/-- [LIRPF 24] Un arrendatario sin parentesco no queda sujeto al mínimo. -/
example : rendimientoNetoConParentesco (euros 1000) none (euros 2000) = euros 1000 := by decide

/-- [LIRPF 24] Sin valor catastral el mínimo se calcula sobre el 50 por ciento del mayor entre el valor
comprobado y el de adquisición: 50 por ciento de 300.000 € al 2 por ciento son 3.000 €. -/
example : rendimientoMinimoPorParentesco none (euros 300000) (euros 250000) 200 = euros 3000 := by decide

/-- [LIRPF 24] El parentesco de cuarto grado no activa el mínimo. -/
theorem parentescoNoAlcanzaAlCuartoGrado (neto minimo : Centimos) :
    rendimientoNetoConParentesco neto (some (.pariente 4)) minimo = neto := by
  simp [rendimientoNetoConParentesco, Parentesco.esDelArticulo24]

/-- [LIRPF 24] Cuando el neto pactado es inferior al mínimo del parentesco, se computa el mínimo. -/
theorem parentescoElevaAlMinimo (neto minimo : Centimos) (h : neto ≤ minimo) :
    rendimientoNetoConParentesco neto (some .conyuge) minimo = minimo := by
  simp [rendimientoNetoConParentesco, Parentesco.esDelArticulo24, Nat.max_eq_right h]

/-- [LIRPF 24] El mínimo eleva también un rendimiento neto negativo: un saldo de -300 € pasa a 2.000
€. -/
example : rendimientoNetoConParentescoSaldo (-30000 : Saldo) (some (.pariente 1)) (euros 2000) =
    ((euros 2000 : Centimos) : Saldo) := by decide

/-- [LIRPF 24] Un saldo por encima del mínimo se conserva. -/
example : rendimientoNetoConParentescoSaldo (250000 : Saldo) (some .conyuge) (euros 2000) =
    (250000 : Saldo) := by decide

/-- [LIRPF 24] El mínimo del art. 24 es un suelo también sobre el saldo del art. 23.1: nunca lo
rebaja. -/
theorem parentescoSaldoNoReduceElRendimiento (saldo : Saldo) (p : Option Parentesco)
    (minimo : Centimos) : saldo ≤ rendimientoNetoConParentescoSaldo saldo p minimo := by
  unfold rendimientoNetoConParentescoSaldo
  split
  · exact Int.le_refl _
  · split
    · exact Int.le_max_left _ _
    · exact Int.le_refl _

/-- [LIRPF 24] Cuando el saldo ya reducido queda por debajo del mínimo, el rendimiento neto total es el
mínimo, sea positivo o negativo. -/
theorem parentescoSaldoAlcanzaElMinimo (saldo : Saldo) (minimo : Centimos)
    (h : saldo ≤ (minimo : Saldo)) :
    rendimientoNetoConParentescoSaldo saldo (some .conyuge) minimo = (minimo : Saldo) := by
  simp [rendimientoNetoConParentescoSaldo, Parentesco.esDelArticulo24, Int.max_eq_right h]

/-! ## Art. 85. Imputación de rentas inmobiliarias -/

/-- Clase del inmueble a efectos del art. 85.1. -/
inductive ClaseDeInmueble where
  /-- Inmueble urbano calificado como tal en el art. 7 del texto refundido de la Ley del Catastro
  Inmobiliario. -/
  | urbano
  /-- Inmueble rústico con construcciones que no resultan indispensables para el desarrollo de
  explotaciones agrícolas, ganaderas o forestales. -/
  | rusticoConConstruccionesNoIndispensables
  /-- Inmueble rústico sin esas construcciones. -/
  | rusticoSinConstrucciones
  /-- Suelo no edificado, excluido expresamente por el art. 85.1. -/
  | sueloNoEdificado
  /-- Inmueble en construcción. -/
  | enConstruccion
  /-- Inmueble no susceptible de uso por razones urbanísticas. -/
  | noSusceptibleDeUsoPorRazonesUrbanisticas
  deriving Repr, DecidableEq

/-- [LIRPF 85.1] Clases de inmueble a las que el precepto se refiere: los urbanos y los rústicos con
construcciones no indispensables para explotaciones agrícolas, ganaderas o forestales. -/
def ClaseDeInmueble.esDelArticulo85 : ClaseDeInmueble → Bool
  | .urbano => true
  | .rusticoConConstruccionesNoIndispensables => true
  | _ => false

/-- Datos del inmueble y de su posesión en el período impositivo (art. 85). -/
structure Inmueble where
  /-- Clase del inmueble. -/
  clase : ClaseDeInmueble
  /-- El inmueble es la vivienda habitual del contribuyente. -/
  esViviendaHabitual : Bool := false
  /-- El inmueble está afecto a una actividad económica. -/
  afectoAActividadEconomica : Bool := false
  /-- El inmueble genera rendimientos del capital. -/
  generaRendimientosDelCapital : Bool := false
  /-- Valor catastral; `none` si carece de él o no se ha notificado al titular. -/
  valorCatastral : Option Centimos := none
  /-- Valor comprobado por la Administración a efectos de otros tributos. -/
  valorComprobadoPorLaAdministracion : Centimos := 0
  /-- Precio, contraprestación o valor de la adquisición. -/
  valorDeAdquisicion : Centimos := 0
  /-- Días del período impositivo en que el inmueble corresponde al contribuyente. Por defecto 365, que es
  el año completo de un año común; en un año bisiesto el año completo son 366 días. -/
  diasDePosesionEnElPeriodo : Nat := 365
  deriving Repr, DecidableEq

/-- [LIRPF 85.1] Inmuebles a los que se imputa renta: urbanos y rústicos con construcciones no
indispensables, no afectos a actividades económicas, no generadores de rendimientos del capital y
distintos de la vivienda habitual; quedan fuera el suelo no edificado y, por el párrafo cuarto, los
inmuebles en construcción y los no susceptibles de uso por razones urbanísticas. -/
def esImputable (i : Inmueble) : Bool :=
  i.clase.esDelArticulo85 && !i.esViviendaHabitual && !i.afectoAActividadEconomica &&
    !i.generaRendimientosDelCapital

/-- El año es bisiesto en el calendario gregoriano: múltiplo de cuatro, salvo los múltiplos de cien que
no lo sean de cuatrocientos. -/
def esAnioBisiesto (anio : Nat) : Bool :=
  (anio % 4 == 0 && anio % 100 != 0) || anio % 400 == 0

/-- [LIRPF 85.1, párrafo segundo] Duración del período impositivo en días: 366 si el año es bisiesto y
365 en los demás. Es el divisor del prorrateo del art. 85, que reparte el valor «en función del número
de días que corresponda en cada período impositivo» y no de una duración fija. -/
def diasDelPeriodo (anio : Nat) : Nat :=
  if esAnioBisiesto anio then 366 else 365

/-- [LIRPF 85.1] 2023 no fue bisiesto: el período tiene 365 días. -/
example : diasDelPeriodo 2023 = 365 := by decide

/-- [LIRPF 85.1] 2024 fue bisiesto: el período tiene 366 días. -/
example : diasDelPeriodo 2024 = 366 := by decide

/-- [LIRPF 85.1] La regla gregoriana completa: 2000 fue bisiesto por ser múltiplo de 400 y 2100 no lo
será por ser múltiplo de 100 sin serlo de 400. -/
example : diasDelPeriodo 2000 = 366 := by decide
example : diasDelPeriodo 2100 = 365 := by decide
example : diasDelPeriodo 1900 = 365 := by decide

/-- [LIRPF 85.1] El divisor del prorrateo nunca es cero. -/
theorem diasDelPeriodo_pos (anio : Nat) : 0 < diasDelPeriodo anio := by
  unfold diasDelPeriodo
  split <;> decide

/-- [LIRPF 85.1, párrafo segundo] El valor catastral se prorratea por los días del período impositivo
que correspondan a cada inmueble, sobre la duración del año: 90 días de 2024 son 90/366 y 90 días de 2023,
90/365.

Los días computables se acotan a la duración del período: nadie posee un inmueble más días de los que
tiene el año, y sin la cota un dato de 367 días en 2024 imputaría más del 2 por ciento del valor
catastral, que es el techo del art. 85.1. -/
def prorratearPorDias (importe : Centimos) (dias : Nat) (anio : Nat) : Centimos :=
  importe * minCentimos dias (diasDelPeriodo anio) / diasDelPeriodo anio

/-- El mínimo de un importe consigo mismo es el importe. -/
theorem minCentimos_self (a : Centimos) : minCentimos a a = a := by
  unfold minCentimos
  split <;> rfl

/-- [LIRPF 85.1] Los días de posesión no pueden pasar de los del período: un dato de 367 días en 2024 se
computa como los 366 del año. -/
example : prorratearPorDias (euros 46200) 367 2024 = euros 46200 := by decide

/-- [LIRPF 85.1] Y la cota no recorta la posesión de un año de 365 días. -/
example : prorratearPorDias (euros 46200) 365 2023 = euros 46200 := by decide

/-- [LIRPF 85.1] Poseído todo el período impositivo, el prorrateo devuelve el valor íntegro: el año
completo no infla la base con los días de más de un bisiesto. -/
theorem prorratearPorDias_anioCompleto (importe : Centimos) (anio : Nat) :
    prorratearPorDias importe (diasDelPeriodo anio) anio = importe := by
  unfold prorratearPorDias
  rw [minCentimos_self]
  exact Nat.mul_div_left importe (diasDelPeriodo_pos anio)

/-- [LIRPF 85.1] El prorrateo nunca supera el importe prorrateado: la cota de los días lo garantiza para
cualquier dato de días, aunque exceda de la duración del año. -/
theorem prorratearPorDias_le (importe : Centimos) (dias : Nat) (anio : Nat) :
    prorratearPorDias importe dias anio ≤ importe := by
  unfold prorratearPorDias
  refine Nat.div_le_of_le_mul ?_
  rw [Nat.mul_comm (diasDelPeriodo anio) importe]
  exact Nat.mul_le_mul_left importe (minCentimos_le_derecha dias (diasDelPeriodo anio))

/-- [LIRPF 85.1] Base de la imputación: el valor catastral y, si el inmueble carece de él o no se ha
notificado al titular, el 50 por ciento del mayor entre el valor comprobado por la Administración a
efectos de otros tributos y el precio, contraprestación o valor de la adquisición; en ambos casos
prorrateado por los días de posesión del período impositivo, cuya duración depende del año. -/
def baseDeLaImputacion (i : Inmueble) (anio : Nat) : Centimos :=
  match i.valorCatastral with
  | some v => prorratearPorDias v i.diasDePosesionEnElPeriodo anio
  | none =>
    prorratearPorDias
      (aplicarPorcentaje (max i.valorComprobadoPorLaAdministracion i.valorDeAdquisicion) 50)
      i.diasDePosesionEnElPeriodo anio

/-- Año de entrada en vigor de la revisión catastral del municipio; `none` si no la ha habido. -/
abbrev AnioDeRevisionCatastral := Option Nat

/-- [LIRPF 85.1, redacción vigente hasta el 31 de diciembre de 2026] El 1,1 por ciento se aplica cuando
los valores catastrales se han revisado, modificado o determinado por un procedimiento de valoración
colectiva de carácter general en el período impositivo o en los diez anteriores.
Fuente: art. 85.1 de la versión consolidada publicada el 24 de diciembre de 2025
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20251224&tn=1), en la redacción que le dio el
art. 1.57 de la Ley 26/2014 y que sustituye la escala por un tipo único con efectos desde el 1 de
enero de 2027 (art. 6.3.2 del Real Decreto-ley 29/2026, de 6 de octubre, según la nota de
consolidación del art. 85.1). -/
def revisadoEnElPeriodoOLosDiezAnteriores (revision : AnioDeRevisionCatastral) (anio : Nat) : Bool :=
  match revision with
  | none => false
  | some r => decide (r ≤ anio) && decide (anio - r ≤ 10)

/-- [LIRPF DA55] El porcentaje del 1,1 por ciento alcanza a los inmuebles de municipios cuyos valores
catastrales se revisaron, modificaron o determinaron por un procedimiento de valoración colectiva de
carácter general con entrada en vigor a partir del 1 de enero de 2012: en los períodos impositivos
2023, 2024 y 2025 por la redacción de la Ley 31/2022, y desde 2026 por la del Real Decreto-ley
29/2026, que suprime el límite de ejercicios. Como el tipo único del art. 85.1 solo rige hasta 2026,
la unión de las dos redacciones alcanza 2023 a 2026.
Fuente: DA 55.ª de la versión consolidada publicada el 24 de diciembre de 2025
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20251224&tn=1): «Disposición adicional
quincuagésima quinta. Imputación de rentas inmobiliarias durante los períodos impositivos 2023, 2024 y
2025 ... siempre que hubieran entrado en vigor a partir de 1 de enero de 2012», y su nota de
consolidación, que la modifica con efectos desde el 1 de enero de 2026 por el art. 6.1 del Real
Decreto-ley 29/2026 (BOE-A-2026-20823). -/
def aplicaLaDisposicionAdicional55 (revision : AnioDeRevisionCatastral) (anio : Nat) : Bool :=
  match revision with
  | none => false
  | some r => decide (2023 ≤ anio) && decide (anio ≤ 2026) && decide (2012 ≤ r)

/-- [LIRPF 85.1, redacción vigente hasta el 31 de diciembre de 2026] Tipo único de imputación: el 1,1
por ciento con revisión catastral en el período o en los diez anteriores y, por la DA 55.ª, para 2023 a
2026; el 2 por ciento en los restantes casos.
Fuente: art. 85.1 de la versión consolidada publicada el 24 de diciembre de 2025
(https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764&p=20251224&tn=1): «tendrá la
consideración de renta imputada la cantidad que resulte de aplicar el 2 por ciento al valor catastral»
y «en el caso de inmuebles localizados en municipios en los que los valores catastrales hayan sido
revisados, modificados o determinados mediante un procedimiento de valoración colectiva de carácter
general ... el porcentaje será el 1,1 por ciento». -/
def tipoUnicoDeImputacion (revision : AnioDeRevisionCatastral) (anio : Nat) : PuntosBasicos :=
  if revisadoEnElPeriodoOLosDiezAnteriores revision anio ||
      aplicaLaDisposicionAdicional55 revision anio then 110
  else 200

/-- [LIRPF 85.1, texto consolidado vigente desde el 1 de enero de 2027] Escala aplicada a la suma de los
valores catastrales: 1,1 por ciento hasta 100.000 €, 1,5 por ciento hasta 500.000 €, 2 por ciento hasta
1.000.000 € y 3 por ciento en adelante, con la cuota íntegra acumulada de la tabla. -/
def imputacionPorEscala (sumaDeValoresCatastrales : Centimos) : Centimos :=
  if sumaDeValoresCatastrales ≤ euros 100000 then aplicarPB sumaDeValoresCatastrales 110
  else if sumaDeValoresCatastrales ≤ euros 500000 then
    euros 1100 + aplicarPB (sumaDeValoresCatastrales - euros 100000) 150
  else if sumaDeValoresCatastrales ≤ euros 1000000 then
    euros 7100 + aplicarPB (sumaDeValoresCatastrales - euros 500000) 200
  else euros 17100 + aplicarPB (sumaDeValoresCatastrales - euros 1000000) 300

/-- Redacción del art. 85.1 aplicable al período impositivo. -/
inductive RedaccionDel85 where
  /-- Tipo único del 2 o del 1,1 por ciento, con la DA 55.ª. -/
  | tipoUnico
  /-- Escala por tramos del texto consolidado. -/
  | escala
  deriving Repr, DecidableEq

/-- [LIRPF 85.1] Hasta el período impositivo 2026 rige el tipo único y desde 2027 la escala. -/
def redaccionArt85 (anio : Nat) : RedaccionDel85 :=
  if anio ≤ 2026 then .tipoUnico else .escala

/-- [LIRPF 85.1] Renta imputada por un inmueble en el período impositivo. El año fija a la vez la
duración del prorrateo y la redacción aplicable del precepto. -/
def rentaImputada (i : Inmueble) (anio : Nat) (revision : AnioDeRevisionCatastral) : Centimos :=
  if esImputable i then
    match redaccionArt85 anio with
    | .tipoUnico => aplicarPB (baseDeLaImputacion i anio) (tipoUnicoDeImputacion revision anio)
    | .escala => imputacionPorEscala (baseDeLaImputacion i anio)
  else 0

/-- [LIRPF 85.1] Con la redacción del tipo único, la renta imputada nunca supera el porcentaje anual del
precepto aplicado al valor catastral íntegro: el prorrateo de los días, acotado a la duración del
período, no puede añadir días que el año no tenga. -/
theorem rentaImputadaNoSuperaElTipoDeImputacion (i : Inmueble) (anio : Nat)
    (revision : AnioDeRevisionCatastral) (v : Centimos) (hcat : i.valorCatastral = some v)
    (hanio : anio ≤ 2026) :
    rentaImputada i anio revision ≤ aplicarPB v (tipoUnicoDeImputacion revision anio) := by
  have hbase : baseDeLaImputacion i anio ≤ v := by
    simp only [baseDeLaImputacion, hcat]
    exact prorratearPorDias_le v i.diasDePosesionEnElPeriodo anio
  by_cases h : esImputable i = true
  · rw [rentaImputada, ite_eq_left h, redaccionArt85, ite_eq_left hanio]
    exact aplicarPB_monoBase _ hbase
  · rw [rentaImputada, ite_eq_right h]
    exact Nat.zero_le _

/-- [LIRPF 85.1] El tipo único de imputación es el 1,1 o el 2 por ciento: nunca supera el 2 por ciento. -/
theorem tipoUnicoDeImputacionNoSuperaElDosPorCiento (revision : AnioDeRevisionCatastral) (anio : Nat) :
    tipoUnicoDeImputacion revision anio ≤ 200 := by
  unfold tipoUnicoDeImputacion
  split <;> decide

/-- [LIRPF 85.1] [LIRPF DA55] La renta imputada nunca supera el 2 por ciento del valor catastral, que es
el porcentaje anual máximo del art. 85.1 en la redacción del tipo único: el 1,1 por ciento queda por
debajo y ningún año bisiesto lo rebasa. -/
theorem rentaImputadaNoSuperaElDosPorCiento (i : Inmueble) (anio : Nat)
    (revision : AnioDeRevisionCatastral) (v : Centimos) (hcat : i.valorCatastral = some v)
    (hanio : anio ≤ 2026) :
    rentaImputada i anio revision ≤ aplicarPB v 200 :=
  Nat.le_trans (rentaImputadaNoSuperaElTipoDeImputacion i anio revision v hcat hanio)
    (aplicarPB_mono v (tipoUnicoDeImputacionNoSuperaElDosPorCiento revision anio))

/-- [LIRPF 85.1] Suma de las bases de los inmuebles a los que se imputa renta: es la magnitud sobre la
que el texto consolidado aplica la escala. -/
def sumaDeBasesImputables (is : List Inmueble) (anio : Nat) : Centimos :=
  sumaImportes (is.map (fun i => if esImputable i then baseDeLaImputacion i anio else 0))

/-- [LIRPF 85.1] Renta imputada al contribuyente por el conjunto de sus inmuebles: con el tipo único se
suma la de cada inmueble y con la escala se aplica esta a la suma de los valores catastrales. -/
def rentaImputadaConjunta (is : List Inmueble) (anio : Nat)
    (revision : AnioDeRevisionCatastral) : Centimos :=
  match redaccionArt85 anio with
  | .tipoUnico => sumaImportes (is.map (fun i => rentaImputada i anio revision))
  | .escala => imputacionPorEscala (sumaDeBasesImputables is anio)

/-- [LIRPF 85.2] Atribución de la renta imputada a los titulares de los inmuebles conforme al art.
11.3. -/
structure Titularidad where
  /-- Participación del titular en el inmueble, en puntos básicos. -/
  participacion : PuntosBasicos := 10000
  /-- El titular lo es de un derecho real de disfrute sobre el inmueble. -/
  esTitularDeDerechoRealDeDisfrute : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 85.2] La renta se imputa al titular según su participación y, cuando existen derechos reales
de disfrute, la renta computable al titular del derecho es la que correspondería al propietario. -/
def rentaImputadaAlTitular (i : Inmueble) (t : Titularidad) (anio : Nat)
    (revision : AnioDeRevisionCatastral) : Centimos :=
  if t.esTitularDeDerechoRealDeDisfrute then rentaImputada i anio revision
  else aplicarPB (rentaImputada i anio revision) t.participacion

/-- [LIRPF 85.3] Derecho de aprovechamiento por turno de bienes inmuebles. -/
structure AprovechamientoPorTurno where
  /-- Duración anual del período de aprovechamiento, en días. -/
  diasAnualesDelPeriodoDeAprovechamiento : Nat
  /-- Valor catastral del inmueble; `none` si carece de él o no se ha notificado. -/
  valorCatastral : Option Centimos := none
  /-- Precio de adquisición del derecho de aprovechamiento. -/
  precioDeAdquisicionDelDerecho : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 85.3, párrafo tercero] No procede la imputación cuando el derecho de aprovechamiento por turno
no excede de dos semanas por año. -/
def superaDosSemanasPorAnio (a : AprovechamientoPorTurno) : Bool :=
  decide (14 < a.diasAnualesDelPeriodoDeAprovechamiento)

/-- [LIRPF 85.3] Base de la imputación del derecho de aprovechamiento por turno: el valor catastral
prorrateado en función de la duración anual del período de aprovechamiento —sobre los días del año del
período impositivo— y, si falta, el precio de adquisición del derecho. -/
def baseDelAprovechamientoPorTurno (a : AprovechamientoPorTurno) (anio : Nat) : Centimos :=
  match a.valorCatastral with
  | some v => prorratearPorDias v a.diasAnualesDelPeriodoDeAprovechamiento anio
  | none => a.precioDeAdquisicionDelDerecho

/-- [LIRPF 85.3] Renta imputada al titular del derecho de aprovechamiento por turno. -/
def rentaImputadaPorAprovechamientoPorTurno (a : AprovechamientoPorTurno) (anio : Nat)
    (revision : AnioDeRevisionCatastral) : Centimos :=
  if superaDosSemanasPorAnio a then
    match redaccionArt85 anio with
    | .tipoUnico =>
      aplicarPB (baseDelAprovechamientoPorTurno a anio) (tipoUnicoDeImputacion revision anio)
    | .escala => imputacionPorEscala (baseDelAprovechamientoPorTurno a anio)
  else 0

/-- [LIRPF 85.1] Un inmueble urbano que genera rendimientos del capital inmobiliario no imputa
renta. -/
example : esImputable { clase := .urbano, generaRendimientosDelCapital := true } = false := by decide

/-- [LIRPF 85.1] La vivienda habitual está excluida. -/
example : esImputable { clase := .urbano, esViviendaHabitual := true } = false := by decide

/-- [LIRPF 85.1] El inmueble afecto a una actividad económica está excluido. -/
example : esImputable { clase := .urbano, afectoAActividadEconomica := true } = false := by decide

/-- [LIRPF 85.1] El suelo no edificado está excluido. -/
example : esImputable { clase := .sueloNoEdificado } = false := by decide

/-- [LIRPF 85.1] El rústico sin las construcciones del precepto está excluido; el que las tiene, no. -/
example : esImputable { clase := .rusticoSinConstrucciones } = false := by decide
example : esImputable { clase := .rusticoConConstruccionesNoIndispensables } = true := by decide

/-- [LIRPF 85.1] Ni el inmueble en construcción ni el no susceptible de uso por razones urbanísticas
imputan renta alguna. -/
example : esImputable { clase := .enConstruccion } = false := by decide
example : esImputable { clase := .noSusceptibleDeUsoPorRazonesUrbanisticas } = false := by decide

/-- [LIRPF 85.1] Un urbano no afecto y sin rendimientos del capital imputa renta. -/
example : esImputable { clase := .urbano } = true := by decide

/-- [LIRPF 85.1] Con valor catastral de 200.000 € y sin revisión, el 2 por ciento son 4.000 € en
2026. -/
example : rentaImputada { clase := .urbano, valorCatastral := some (euros 200000) } 2026 none = euros 4000 := by decide

/-- [LIRPF 85.1] El mismo inmueble en 2027, con la escala: 1,1 por ciento de 100.000 € más 1,5 por
ciento de los otros 100.000 €. -/
example : rentaImputada { clase := .urbano, valorCatastral := some (euros 200000) } 2027 none = euros 2600 := by decide

/-- [LIRPF 85.1] Con revisión catastral de 2020, en 2026 el tipo es el 1,1 por ciento. -/
example : tipoUnicoDeImputacion (some 2020) 2026 = 110 := by decide

/-- [LIRPF 85.1] Una revisión de 2014 queda fuera de los diez años anteriores a 2026: el 1,1 por ciento
llega por la DA 55.ª y no por el art. 85.1. -/
example : revisadoEnElPeriodoOLosDiezAnteriores (some 2014) 2026 = false := by decide
example : aplicaLaDisposicionAdicional55 (some 2014) 2026 = true := by decide
example : tipoUnicoDeImputacion (some 2014) 2026 = 110 := by decide

/-- [LIRPF DA55] La DA 55.ª no alcanza al período impositivo 2027. -/
example : aplicaLaDisposicionAdicional55 (some 2014) 2027 = false := by decide

/-- [LIRPF DA55] Ni a las revisiones anteriores al 1 de enero de 2012. -/
example : aplicaLaDisposicionAdicional55 (some 2011) 2026 = false := by decide
example : aplicaLaDisposicionAdicional55 (some 2012) 2026 = true := by decide

/-- [LIRPF 85.1] La revisión de 2011 está en los diez años anteriores a 2020: el 1,1 por ciento procede
del propio art. 85.1. -/
example : revisadoEnElPeriodoOLosDiezAnteriores (some 2011) 2020 = true := by decide

/-- [LIRPF 85.1] Sin valor catastral, la base es el 50 por ciento del mayor entre el valor comprobado y
el de adquisición: 50 por ciento de 300.000 € son 150.000 €. -/
example : baseDeLaImputacion { clase := .urbano, valorComprobadoPorLaAdministracion := euros 300000, valorDeAdquisicion := euros 250000 } 2026 = euros 150000 := by decide

/-- [LIRPF 85.1] Prorrateo por días: 73 días de 2026 son la quinta parte del año, de modo que la base de
un inmueble sin valor catastral con 300.000 € comprobados es 30.000 € y la renta imputada 600 €. -/
example : baseDeLaImputacion { clase := .urbano, valorComprobadoPorLaAdministracion := euros 300000, diasDePosesionEnElPeriodo := 73 } 2026 = euros 30000 := by decide
example : rentaImputada { clase := .urbano, valorComprobadoPorLaAdministracion := euros 300000, diasDePosesionEnElPeriodo := 73 } 2026 none = euros 600 := by decide

/-- [LIRPF 85.1] El prorrateo de 2024, año bisiesto, divide entre 366: los 73 días son 73/366 y no
73/365, de modo que la misma base baja de 30.000 € a 29.918,03 €. -/
example : baseDeLaImputacion { clase := .urbano, valorComprobadoPorLaAdministracion := euros 300000, diasDePosesionEnElPeriodo := 73 } 2024 = 2991803 := by decide

/-- [LIRPF 85.1] El caso que publica la AEAT para 2024: 46.200 € de valor catastral poseídos 90 días de
un año de 366, al 2 por ciento, dan 227,21 €. -/
example : rentaImputada { clase := .urbano, valorCatastral := some (euros 46200), diasDePosesionEnElPeriodo := 90 } 2024 none = 22721 := by decide

/-- [LIRPF 85.1] El mismo inmueble y los mismos 90 días en 2023, año de 365 días: el prorrateo conserva
el importe que daba la división entre 365, 227,83 €. -/
example : rentaImputada { clase := .urbano, valorCatastral := some (euros 46200), diasDePosesionEnElPeriodo := 90 } 2023 none = 22783 := by decide

/-- [LIRPF 85.1] Un inmueble de 100.000 € poseído los 366 días de 2024 imputa exactamente los 2.000 € del
2 por ciento anual: el año completo no supera el porcentaje legal. -/
example : rentaImputada { clase := .urbano, valorCatastral := some (euros 100000), diasDePosesionEnElPeriodo := 366 } 2024 none = euros 2000 := by decide

/-- [LIRPF 85.1] Con la escala de 2027 el prorrateo de un año de 365 días tampoco altera la base: los
365 días de 2027 sobre 100.000 € dan el 1,1 por ciento del primer tramo. -/
example : rentaImputada { clase := .urbano, valorCatastral := some (euros 100000), diasDePosesionEnElPeriodo := 365 } 2027 none = euros 1100 := by decide

/-- [LIRPF 85.3] El prorrateo del derecho de aprovechamiento por turno también depende de la duración
del año: 73 días de 2024 son 73/366 y no 73/365. -/
example : rentaImputadaPorAprovechamientoPorTurno { diasAnualesDelPeriodoDeAprovechamiento := 73, valorCatastral := some (euros 200000) } 2024 none = 79781 := by decide

/-- [LIRPF 85.1] Con revisión catastral del municipio, el 1,1 por ciento se aplica también sobre el
valor sustitutivo: los mismos 30.000 € de base imputan 330 €. -/
example : rentaImputada { clase := .urbano, valorComprobadoPorLaAdministracion := euros 300000, diasDePosesionEnElPeriodo := 73 } 2026 (some 2020) = euros 330 := by decide

/-- [LIRPF 85.1] El inmueble en construcción no imputa renta alguna. -/
example : rentaImputada { clase := .enConstruccion, valorCatastral := some (euros 200000) } 2026 none = 0 := by decide

/-- [LIRPF 85.1] La tabla del texto consolidado coincide con la escala: en 100.000 € la imputación es
1.100 €, en 500.000 € 7.100 € y en 1.000.000 € 17.100 €. -/
example : imputacionPorEscala (euros 100000) = euros 1100 := by decide
example : imputacionPorEscala (euros 500000) = euros 7100 := by decide
example : imputacionPorEscala (euros 1000000) = euros 17100 := by decide
example : imputacionPorEscala 0 = 0 := by decide
example : imputacionPorEscala (euros 1100000) = euros 20100 := by decide

/-- [LIRPF 85.1] Hasta 100.000 € de suma de valores catastrales la escala aplica el 1,1 por ciento del
primer tramo. -/
theorem escala_primerTramo (suma : Centimos) (h : suma ≤ euros 100000) :
    imputacionPorEscala suma = aplicarPB suma 110 := by
  simp [imputacionPorEscala, h]

/-- [LIRPF 85.1] Por encima de 1.000.000 € la imputación es la cuota acumulada de 17.100 € más el 3 por
ciento del exceso. -/
theorem escala_ultimoTramo (suma : Centimos) (h : euros 1000000 < suma) :
    imputacionPorEscala suma = euros 17100 + aplicarPB (suma - euros 1000000) 300 := by
  have h1 : ¬ suma ≤ euros 100000 :=
    Nat.not_le.mpr (Nat.lt_trans (by decide : euros 100000 < euros 1000000) h)
  have h2 : ¬ suma ≤ euros 500000 :=
    Nat.not_le.mpr (Nat.lt_trans (by decide : euros 500000 < euros 1000000) h)
  have h3 : ¬ suma ≤ euros 1000000 := Nat.not_le.mpr h
  simp [imputacionPorEscala, h1, h2, h3]

/-- [LIRPF 85.1] Con el tipo único la imputación de dos inmuebles de 100.000 € es la suma de la de cada
uno: 4.000 € en 2026. -/
example : rentaImputadaConjunta [{ clase := .urbano, valorCatastral := some (euros 100000) }, { clase := .urbano, valorCatastral := some (euros 100000) }] 2026 none = euros 4000 := by decide

/-- [LIRPF 85.1] Con la escala, la misma pareja de inmuebles imputa 2.600 € en 2027: la escala se aplica
a la suma de los valores catastrales y no a cada inmueble por separado. -/
example : rentaImputadaConjunta [{ clase := .urbano, valorCatastral := some (euros 100000) }, { clase := .urbano, valorCatastral := some (euros 100000) }] 2027 none = euros 2600 := by decide

/-- [LIRPF 85.2] Sin derecho real de disfrute, la renta se imputa al titular en proporción a su
participación: el 50 por ciento de 4.000 € son 2.000 €. -/
example : rentaImputadaAlTitular { clase := .urbano, valorCatastral := some (euros 200000) } { participacion := 5000 } 2026 none = euros 2000 := by decide

/-- [LIRPF 85.2] El titular de un derecho real de disfrute computa la renta que correspondería al
propietario, con independencia de su participación. -/
example : rentaImputadaAlTitular { clase := .urbano, valorCatastral := some (euros 200000) } { participacion := 2500, esTitularDeDerechoRealDeDisfrute := true } 2026 none = euros 4000 := by decide

/-- [LIRPF 85.3] Un derecho de aprovechamiento por turno de dos semanas por año no imputa renta. -/
example : rentaImputadaPorAprovechamientoPorTurno { diasAnualesDelPeriodoDeAprovechamiento := 14, valorCatastral := some (euros 200000) } 2026 none = 0 := by decide

/-- [LIRPF 85.3] Con más de dos semanas, el valor catastral se prorratea por la duración anual del
período: 73 días de un inmueble de 200.000 € al 2 por ciento son 800 €. -/
example : rentaImputadaPorAprovechamientoPorTurno { diasAnualesDelPeriodoDeAprovechamiento := 73, valorCatastral := some (euros 200000) } 2026 none = euros 800 := by decide

/-- [LIRPF 85.3] Sin valor catastral la base es el precio de adquisición del derecho: 20.000 € al 2 por
ciento son 400 €. -/
example : rentaImputadaPorAprovechamientoPorTurno { diasAnualesDelPeriodoDeAprovechamiento := 21, precioDeAdquisicionDelDerecho := euros 20000 } 2026 none = euros 400 := by decide

/-! ## Cálculo del rendimiento neto con las reducciones del art. 23 -/

/-- [LIRPF 23] Rendimiento neto del capital inmobiliario tras las reducciones de los apartados 2 y 3,
según el orden que fija el criterio `arrendamientoDeViviendaAntesQueIrregularidad`. -/
def rendimientoNetoConReducciones (integros : Centimos) (gs : List Gasto)
    (excesos : ExcesosPendientes) (arrendamiento : Option ArrendamientoDeVivienda)
    (periodoDeGeneracionSuperiorADosAnios notoriamenteIrregular imputadoEnUnUnicoPeriodo : Bool)
    (c : Criterios := {}) : Saldo :=
  let neto := rendimientoNetoDel23punto1 integros gs excesos c
  if neto ≤ 0 then neto
  else
    let n := neto.toNat
    let porVivienda : Centimos → Centimos := fun b =>
      match arrendamiento with
      | some d => reduccionPorArrendamientoDeVivienda d b 0 c
      | none => 0
    let porIrregularidad : Centimos → Centimos := fun b =>
      reduccionPorIrregularidad b periodoDeGeneracionSuperiorADosAnios notoriamenteIrregular
        imputadoEnUnUnicoPeriodo
    if c.arrendamientoDeViviendaAntesQueIrregularidad then
      let n1 := n - porVivienda n
      ((n1 - porIrregularidad n1 : Nat) : Saldo)
    else
      let n1 := n - porIrregularidad n
      ((n1 - porVivienda n1 : Nat) : Saldo)

/-- [LIRPF 23.2] Con 1.000 € de rendimiento neto y una reducción del 50 por ciento, el rendimiento neto
queda en 500 €. -/
example : rendimientoNetoConReducciones (euros 1000) [] ⟨0, 0, 0, 0⟩ (some { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, primeraVezQueSeAlquila := true }) false false true = 50000 := by decide

/-- [LIRPF 23.3] Con 1.000 € de rendimiento neto y la reducción del 30 por ciento por irregularidad, el
rendimiento neto queda en 700 €. -/
example : rendimientoNetoConReducciones (euros 1000) [] ⟨0, 0, 0, 0⟩ none true false true = 70000 := by decide

/-- [LIRPF 23.1] Con 1.000 € de rendimientos íntegros y 1.500 € de intereses, el neto es cero y no hay
rendimiento positivo que reducir. -/
example : rendimientoNetoConReducciones (euros 1000) [.interesesYFinanciacion (euros 1500)] ⟨0, 0, 0, 0⟩ (some { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, primeraVezQueSeAlquila := true }) true false true = 0 := by decide

/-- [LIRPF 23] Las reducciones de los apartados 2 y 3 solo alcanzan a los rendimientos netos positivos:
un rendimiento neto negativo o nulo se conserva íntegro. -/
theorem reduccionesSoloSobreRendimientoPositivo (integros : Centimos) (gs : List Gasto)
    (excesos : ExcesosPendientes) (arrendamiento : Option ArrendamientoDeVivienda)
    (a b c0 : Bool) (c : Criterios)
    (h : rendimientoNetoDel23punto1 integros gs excesos c ≤ 0) :
    rendimientoNetoConReducciones integros gs excesos arrendamiento a b c0 c =
      rendimientoNetoDel23punto1 integros gs excesos c := by
  unfold rendimientoNetoConReducciones
  by_cases hn : rendimientoNetoDel23punto1 integros gs excesos c ≤ 0
  · rw [ite_eq_left hn]
  · exact absurd h hn

/-- [LIRPF 23.2] [LIRPF 24] Secuencia del capítulo: las reducciones del art. 23 se calculan sobre el
rendimiento neto del art. 23.1 y el mínimo del art. 24, cuando el arrendatario es el cónyuge o un
pariente hasta el tercer grado, se aplica después al saldo resultante, sin ampliar la base de la
reducción. -/
def rendimientoNetoConReduccionesYParentesco (integros : Centimos) (gs : List Gasto)
    (excesos : ExcesosPendientes) (arrendamiento : Option ArrendamientoDeVivienda)
    (periodoDeGeneracionSuperiorADosAnios notoriamenteIrregular imputadoEnUnUnicoPeriodo : Bool)
    (parentesco : Option Parentesco) (minimo : Centimos) (c : Criterios := {}) : Saldo :=
  rendimientoNetoConParentescoSaldo
    (rendimientoNetoConReducciones integros gs excesos arrendamiento
      periodoDeGeneracionSuperiorADosAnios notoriamenteIrregular imputadoEnUnUnicoPeriodo c)
    parentesco minimo

/-- [LIRPF 23.2] [LIRPF 24] El caso completo: un rendimiento neto de 1.000 € del art. 23.1 con la
reducción del 50 por ciento del art. 23.2 deja 500 € y el mínimo del art. 24, de 2.000 €, eleva el
rendimiento neto total a 2.000 €; la reducción se calcula sobre los 1.000 € del art. 23.1 y no sobre los
2.000 € del mínimo, que darían 1.000 €. -/
example :
    rendimientoNetoConReduccionesYParentesco (euros 1000) [] ⟨0, 0, 0, 0⟩
        (some { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, primeraVezQueSeAlquila := true })
        false false true (some (.pariente 2)) (euros 2000) = ((euros 2000 : Centimos) : Saldo) := by decide

/-- [LIRPF 23.2] [LIRPF 24] El mismo caso sin mínimo por parentesco deja el neto en los 500 € de la
reducción: el suelo del art. 24 es lo único que lo eleva. -/
example :
    rendimientoNetoConReduccionesYParentesco (euros 1000) [] ⟨0, 0, 0, 0⟩
        (some { fechaDeCelebracion := ⟨2027, 1, 10⟩, rentaInicial := euros 500, primeraVezQueSeAlquila := true })
        false false true (some (.pariente 2)) 0 = (50000 : Saldo) := by decide

/-- [LIRPF 24] El mínimo del art. 24 solo puede elevar el rendimiento neto del art. 23: nunca lo
rebaja. -/
theorem sueloDelArticulo24NoReduceElNeto (integros : Centimos) (gs : List Gasto)
    (excesos : ExcesosPendientes) (arrendamiento : Option ArrendamientoDeVivienda) (a b c0 : Bool)
    (parentesco : Option Parentesco) (minimo : Centimos) (c : Criterios) :
    rendimientoNetoConReducciones integros gs excesos arrendamiento a b c0 c ≤
      rendimientoNetoConReduccionesYParentesco integros gs excesos arrendamiento a b c0 parentesco
        minimo c := by
  unfold rendimientoNetoConReduccionesYParentesco
  exact parentescoSaldoNoReduceElRendimiento _ _ _

/-! ## Propuestas para el núcleo

`aplicarPB_mono`, `minCentimos_le_izquierda` y `minCentimos_le_derecha` se demuestran aquí y vuelven a
aparecer en `LeyEspanola/IRPF/Deducciones.lean` (`aplicarPB_monoBase`, `minCentimos_le_izq`,
`minCentimos_le_der`), y `minCentimos_le_derecha` hace falta en
`LeyEspanola/IRPF/GananciasPatrimoniales.lean`: son propiedades de `LeyEspanola/IRPF/Tipos.lean` y
deberían vivir allí junto a `aplicarPB` y `minCentimos` para no duplicarlas. -/

end LeyEspanola.IRPF.CapitalInmobiliario
