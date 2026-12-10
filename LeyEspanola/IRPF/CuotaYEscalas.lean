import LeyEspanola.IRPF.Tipos

/-!
# IRPF: cuota íntegra estatal y autonómica, escalas del Impuesto y cuota diferencial

Ley 35/2006, de 28 de noviembre, del Impuesto sobre la Renta de las Personas Físicas (LIRPF), texto
consolidado de `fuentes/es/BOE-A-2006-20764.md` (BOE-A-2006-20764, última actualización 25/11/2026):
Título VI (arts. 62 a 66), Título VII (arts. 71 a 77) y Título VIII (arts. 79 y 80), más la disposición
adicional 32.ª.

Se formaliza:
* la cuota íntegra estatal como suma de las cuantías que resultan de aplicar los tipos de gravamen a
  las bases liquidables general y del ahorro ([LIRPF 62]);
* la escala general estatal con su tabla exacta en céntimos y puntos básicos, la doble operación del
  apartado 1 (escala sobre la base liquidable general y minoración de la escala sobre la parte de esa
  base correspondiente al mínimo personal y familiar) y su tipo medio de gravamen ([LIRPF 63.1],
  [LIRPF 63.2]);
* las especialidades de las anualidades por alimentos a favor de los hijos: aplicación separada de la
  escala a las anualidades y al resto de la base liquidable general, incremento de 1.980 € del mínimo
  personal y familiar y suelo no negativo de la cuantía ([LIRPF 64]) y lo mismo en el gravamen
  autonómico ([LIRPF 75]), con los requisitos del art. 7.k) y la falta de derecho de los hijos al
  mínimo por descendientes del art. 58 ([LIRPF 7k], [LIRPF 58]);
* las dos escalas aplicables a los contribuyentes con residencia habitual en el extranjero: la general
  estatal del apartado 1 del art. 63 y la del art. 65, que el precepto manda aplicar la una y la otra, de
  modo que su último tramo soporta el 47 % entre ambas ([LIRPF 63.1], [LIRPF 65]);
* los tipos de gravamen del ahorro: la escala estatal de los residentes en España ([LIRPF 66.1], con el
  tramo que excede de 300.000 € al 15 % de la Ley 7/2024), la de los residentes en el extranjero
  ([LIRPF 66.2], mismo tramo al 30 %) y la escala autonómica del art. 76, idéntica a la estatal, de modo
  que el tipo total del último tramo es el 30 % ([LIRPF 76]);
* la remisión en bloque del art. 71 a los Títulos I a V y IX y X para determinar el gravamen autonómico,
  con exclusión del Título VI ([LIRPF 71]);
* la residencia habitual en el territorio de una comunidad autónoma: permanencia, principal centro de
  intereses, última residencia declarada, cambio de residencia sin efecto, insuficiencia de permanencia y
  presunción del último párrafo del art. 9.1 ([LIRPF 72.1], [LIRPF 72.2], [LIRPF 72.3], [LIRPF 72.4],
  [LIRPF 72.5], [LIRPF 9.1]);
* la cuota íntegra autonómica ([LIRPF 73]), la escala autonómica y su tipo medio ([LIRPF 74.1],
  [LIRPF 74.2]) y la escala autonómica de Ceuta y Melilla, que es la del art. 65 ([LIRPF DA32]);
* la cuota líquida autonómica: 50 % de las deducciones de los apartados 2 a 5 del art. 68 más las
  deducciones establecidas por la comunidad autónoma, sin resultado negativo ([LIRPF 77.1], [LIRPF 77.2]);
* la cuota diferencial: la cuota líquida total (estatal más autonómica) minorada en la deducción por
  doble imposición internacional, las deducciones de los arts. 91.10 y 92.4, las retenciones del art.
  99.11, las retenciones e ingresos a cuenta y cuotas del IRNR del cambio de residencia y las
  retenciones, ingresos a cuenta y pagos fraccionados ([LIRPF 79]);
* la deducción por doble imposición internacional: la menor de las dos cantidades (impuesto satisfecho en
  el extranjero y tipo medio efectivo aplicado a la parte de base liquidable gravada en el extranjero),
  con el tipo medio efectivo de cada clase de renta calculado sobre la parte de cuota líquida que se le
  atribuye en proporción a su cuota íntegra (el reparto del Modelo 100) y la regla del establecimiento
  permanente ([LIRPF 80.1], [LIRPF 80.2], [LIRPF 80.3]).

No formalizado:
- [LIRPF 72.2] no formalizado en su cuantía: la obligación de presentar autoliquidaciones
  complementarias y el día final de su plazo sí se formalizan; los intereses de demora se cuantifican
  conforme a la Ley General Tributaria, fuera de la LIRPF.
- [LIRPF 78] no formalizado: el artículo está suprimido, con efectos desde el 1 de enero de 2013, por el
  art. 1.6 de la Ley 16/2012, de 27 de diciembre, y el texto consolidado solo conserva la rúbrica
  «(Suprimido)», sin regla que formalizar.
- [LIRPF 79] no formalizado en la cuantía de su letra b): los importes de las deducciones de los arts.
  91.10 y 92.4 se reciben como datos, porque sus reglas están en los arts. 91 y 92 de esta ley.

Simplificaciones:
* Los importes van en céntimos y las operaciones porcentuales truncan, como en
  `LeyEspanola.IRPF.Tipos`.
  Caso: el 15 % de 333 céntimos (3,33 €) da 49 céntimos por truncamiento frente a 50 por redondeo
  simétrico.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (redondeo al céntimo más
  próximo); el truncamiento no altera ningún tramo, umbral ni requisito del texto.
* El tipo medio de gravamen se calcula truncado en los dos decimales que el texto exige en lugar de
  redondeado.
  Caso: una cuota de 3.055,50 € sobre una base liquidable de 30.000 € da un tipo medio exacto del
  10,185 %, que el modelo expresa como 10,18 % (1.018 puntos básicos) en vez de 10,19 %.
  Fuente: LIRPF arts. 63.2, 74.2 y 80.2 (BOE-A-2006-20764): «se expresará con dos decimales».
* El reparto de la cuota líquida del art. 80.2 se trunca al céntimo en cada clase, de modo que la suma de
  las cuotas atribuidas puede quedarse un céntimo por debajo de la cuota líquida total.
  Caso: 7.330,25 € de cuota líquida total repartidos entre una clase con 6.430,25 € de cuota íntegra
  (5.337,93 €) y otra con 2.400 € (1.992,31 €) suman 7.330,24 €.
  Fuente: LIRPF art. 80.2 (BOE-A-2006-20764); Ley 46/1998, art. 11 (redondeo al céntimo más próximo); el
  céntimo no repartido no altera el tipo medio de ninguna de las dos clases.
* La escala autonómica general es un parámetro (`EscalasAutonomicas.general`), porque el art. 74.1.1.º
  remite a las escalas «que, conforme a lo previsto en la Ley 22/2009, … hayan sido aprobadas por la
  Comunidad Autónoma»; el único módulo de escala autonómica que fija la propia ley es el de Ceuta y
  Melilla ([LIRPF DA32]).
  Caso: con una escala autonómica de tipo marginal máximo del 20 % una base liquidable general de
  30.000 € tributa menos que con otra del 25 %; el texto no fija la escala y el modelo la recibe como
  dato.
  Fuente: LIRPF art. 74.1.1.º y DA 32.ª (BOE-A-2006-20764); Ley 22/2009, de 18 de diciembre, a la que el
  propio precepto remite.
* Los días de permanencia en cada comunidad autónoma y los componentes de renta del centro de intereses
  se reciben ya determinados por comunidad, porque el art. 72.1.1.º y el 72.1.2.º describen dónde se
  entienden obtenidas las rentas y no fijan un cómputo día a día.
  Caso: un contribuyente con 200 días en una comunidad y 165 en otra se modela con esos dos pares
  (comunidad, días); la ley solo manda comparar el número de días.
  Fuente: LIRPF art. 72.1.1.º y 72.1.2.º (BOE-A-2006-20764).
* El importe del impuesto extranjero y la base gravada en el extranjero se reciben como datos: el
  art. 80.1.a) exige que el tributo sea «de naturaleza idéntica o análoga», lo que es un juicio de
  calificación y no una regla de cuantía.
  Caso: 20.000 € gravados en el extranjero con un impuesto de 4.000 € se modelan con esos dos importes y
  la deducción se limita por el tipo medio efectivo.
  Fuente: LIRPF art. 80.1.a) (BOE-A-2006-20764).
* Los tres años de permanencia continuada que consolidan el cambio de residencia del art. 72.3 se
  computan en 36 meses.
  Caso: una nueva residencia de 35 meses no consolida el cambio y la presunción del art. 72.3 puede
  operar; una de 36 meses sí lo consolida.
  Fuente: LIRPF art. 72.3 (BOE-A-2006-20764): «salvo que la nueva residencia se prolongue de manera
  continuada durante, al menos, tres años».

Interpretaciones:
* El art. 72.1 no dice qué ocurre si el contribuyente permanece el mismo número de días en dos
  comunidades autónomas; la bifurcación queda en `Criterios.empateDeDiasSeResuelvePorViviendaHabitual`
  (se adopta la presunción de la vivienda habitual del último párrafo del ordinal 1.º).
  Caso: 180 días en cada una de dos comunidades, con vivienda habitual en la primera: con la lectura
  adoptada reside en la primera; con la alternativa se pasa al centro de intereses del ordinal 2.º.
  Fuente: LIRPF art. 72.1.1.º (BOE-A-2006-20764): «Salvo prueba en contrario, se considerará que una
  persona física permanece en el territorio de una Comunidad Autónoma cuando en dicho territorio radique
  su vivienda habitual».
* El art. 80.2 manda «diferenciar el tipo de gravamen que corresponda a las rentas generales y del
  ahorro», pero no dice si el límite del art. 80.1.b) se aplica por clases de renta o sobre el conjunto;
  la bifurcación queda en `Criterios.tipoMedioDeDobleImposicionPorClaseDeRenta`.
  Caso: 10.000 € de renta general gravada al 20 % y 10.000 € de renta del ahorro gravada al 10 %: con la
  lectura adoptada se deducen hasta 2.000 € y 1.000 € por separado; con la alternativa, hasta 3.000 €
  sobre el conjunto.
  Fuente: LIRPF art. 80.2 (BOE-A-2006-20764): «A tal fin, se deberá diferenciar el tipo de gravamen que
  corresponda a las rentas generales y del ahorro, según proceda».
* El art. 80.2 no dice cómo se reparte la cuota líquida total entre las dos clases de renta. Se adopta el
  reparto del Modelo 100, que atribuye a cada clase la parte de la cuota líquida proporcional a su cuota
  íntegra (`cuotaLiquidaAtribuida`), porque sin él el tipo medio de una clase se calcula sobre una cuota
  que no es la suya.
  Caso: el ejemplo del Manual práctico de Renta 2025 da 1.885,20 € de deducción con el reparto (889,20 € por
  la renta general y 996,00 € por la del ahorro) y 2.180 € sin él, que es lo que sale de aplicar a cada
  clase los 7.330,25 € de cuota líquida total.
  Fuente: LIRPF art. 80.2 (BOE-A-2006-20764); Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por
  doble imposición internacional», letras B.1 y B.2
  (https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c18-cuota-liquida-resultante-autoliquidacion/deducciones-cuota-liquida-total/deduccion-doble-imposicion-internacional/ejemplo-deduccion-doble-imposicion-internacional.html).
* El art. 77.1.a) ordena restar el 50 % del importe total de las deducciones de los apartados 2 a 5 del
  art. 68 sin fijar el reparto del céntimo impar con la otra mitad del art. 67.1.a); la bifurcación queda
  en `Criterios.centimoImparDeLaMitadAlEstado`.
  Caso: deducciones de 5 céntimos: con la lectura adoptada el Estado resta 3 céntimos y la comunidad 2;
  con la alternativa, al contrario.
  Fuente: LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las
  deducciones previstas en los apartados 2, 3, 4 y 5 del artículo 68».
* Los arts. 64 y 75 no exigen que el importe de las anualidades sea positivo, aunque hablan de
  contribuyentes «que satisfagan las anualidades»; la bifurcación queda en
  `Criterios.anualidadesRequierenImportePositivo`.
  Caso: base liquidable general de 30.000 €, mínimo personal y familiar de 5.550 € y anualidades de 0 €:
  con la lectura adoptada se aplica la regla general del art. 63.1 (3.055,50 €); con la alternativa, la
  fórmula del art. 64 daría 2.867,40 €.
  Fuente: LIRPF arts. 64 y 75 (BOE-A-2006-20764): «Los contribuyentes que satisfagan las anualidades por
  alimentos a sus hijos … aplicarán la escala … separadamente al importe de las anualidades por alimentos
  y al resto de la base liquidable general».

Laguna:
* Los arts. 64 y 75 no fijan un importe mínimo de las anualidades ni exigen que superen el incremento de
  1.980 €, de modo que la fórmula legal, aplicada con un importe muy bajo, rebaja la cuota sin que el
  contribuyente soporte apenas anualidad; el modelo lo resuelve con el criterio
  `Criterios.anualidadesRequierenImportePositivo` y no con una regla que el texto no da.
  Caso: un contribuyente con 30.000 euros de base liquidable general y una anualidad por alimentos de
  100 euros: con el criterio por defecto la anualidad no altera la cuota, y con la lectura literal la
  escala se aplica por separado a los 100 euros y al resto, de modo que la cuota baja.
  Fuente: LIRPF arts. 64.1 y 75.1 (BOE-A-2006-20764), que aplican la escala a la anualidad y al resto
  de la base sin exigir importe mínimo ni relación con el incremento de 1.980 € del mínimo personal y
  familiar (art. 57.2).
-/

namespace LeyEspanola.IRPF.CuotaYEscalas

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 72.1: cuando el contribuyente permanece el mismo número de días en dos comunidades autónomas,
  ¿decide la presunción de la vivienda habitual del ordinal 1.º (lectura adoptada) o se pasa al principal
  centro de intereses del ordinal 2.º? `true` = vivienda habitual; `false` = centro de intereses.
  Caso: 180 días en cada una de dos comunidades con vivienda habitual en la primera: con `true` reside en
  la primera; con `false` se acude al centro de intereses.
  Fuente: LIRPF art. 72.1.1.º (BOE-A-2006-20764): «Salvo prueba en contrario, se considerará que una
  persona física permanece en el territorio de una Comunidad Autónoma cuando en dicho territorio radique
  su vivienda habitual». -/
  empateDeDiasSeResuelvePorViviendaHabitual : Bool := true
  /-- Art. 80.1.b) y 80.2: ¿el límite del tipo medio efectivo se aplica por clases de renta (general y del
  ahorro) por separado, como pide diferenciar el tipo (lectura adoptada), o sobre el conjunto de la base
  liquidable? `true` = por clases, cada una con el tipo medio de la cuota líquida que se le atribuye
  (`cuotaLiquidaAtribuida`); `false` = el tipo medio de la cuota líquida total sobre la base liquidable total.
  Caso: 10.000 € de renta general al 20 % y 10.000 € de renta del ahorro al 10 %: con `true` el límite es
  2.000 € + 1.000 €; con `false`, 3.000 € sobre el conjunto.
  Fuente: LIRPF art. 80.2 (BOE-A-2006-20764): «se deberá diferenciar el tipo de gravamen que corresponda a
  las rentas generales y del ahorro, según proceda»; Manual práctico de Renta 2025, cap. 18, «Ejemplo:
  Deducción por doble imposición internacional», letras B.1 y B.2, que atribuye a cada clase su parte de la
  cuota líquida antes de calcular el tipo medio. -/
  tipoMedioDeDobleImposicionPorClaseDeRenta : Bool := true
  /-- Art. 77.1.a) frente al art. 67.1.a): reparto del céntimo impar de la mitad de las deducciones de los
  apartados 2 a 5 del art. 68. `true` = la mitad estatal se lleva el céntimo impar (lectura adoptada);
  `false` = se lo lleva la mitad autonómica.
  Caso: deducciones de 5 céntimos: con `true` el Estado resta 3 y la comunidad 2; con `false`, al
  contrario.
  Fuente: LIRPF arts. 67.1.a) y 77.1.a) (BOE-A-2006-20764): «El 50 por ciento del importe total de las
  deducciones». -/
  centimoImparDeLaMitadAlEstado : Bool := true
  /-- Arts. 64 y 75: ¿la especialidad de las anualidades por alimentos exige un importe positivo? `true` =
  sí, porque la ley habla de contribuyentes «que satisfagan las anualidades» (lectura adoptada); `false` =
  basta con que el importe sea inferior a la base liquidable general, como dice literalmente el precepto.
  Caso: base liquidable general de 30.000 €, mínimo de 5.550 € y anualidades de 0 €: con `true` rige el
  art. 63.1 (3.055,50 €); con `false`, la fórmula del art. 64 (2.867,40 €).
  Fuente: LIRPF arts. 64 y 75 (BOE-A-2006-20764): «Los contribuyentes que satisfagan las anualidades por
  alimentos a sus hijos … cuando el importe de aquellas sea inferior a la base liquidable general». -/
  anualidadesRequierenImportePositivo : Bool := true

/-! ## Lemas generales sobre las escalas

`aplicarEscala` (en `LeyEspanola.IRPF.Tipos`) recorre la tabla y se queda con el tramo más alto cuya base
de arranque no exceda la base liquidable. Los lemas siguientes describen ese recorrido, que es el que la
LIRPF usa en los arts. 63, 65, 66 y 76. -/

/-- El recorrido de la escala se detiene en el tramo vigente: si ningún tramo restante alcanza la base, la
cuota es la del tramo acumulado hasta ese momento. -/
theorem go_detiene (base : Centimos) (prev : Option TramoEscala) (ts : List TramoEscala)
    (h : ∀ u ∈ ts, base < u.hasta) :
    aplicarEscala.go base prev ts =
      (match prev with
       | none => 0
       | some t => t.cuotaPrevia + aplicarPB (base - t.hasta) t.tipoPB) := by
  induction ts generalizing prev with
  | nil => rfl
  | cons u us _ =>
    have hu : base < u.hasta := h u (by simp)
    simp only [aplicarEscala.go, ite_eq_right (Nat.not_le.mpr hu)]
    rfl

/-- Cuota de una escala cuando la base cae en el tramo `t`: la cuota íntegra acumulada hasta `t` más el
tipo marginal de `t` sobre el exceso. -/
theorem aplicarEscala_en_tramo (t : TramoEscala) (ts : List TramoEscala) (base : Centimos)
    (h1 : t.hasta ≤ base) (h2 : ∀ u ∈ ts, base < u.hasta) :
    aplicarEscala (t :: ts) base = t.cuotaPrevia + aplicarPB (base - t.hasta) t.tipoPB := by
  unfold aplicarEscala
  simp only [aplicarEscala.go]
  split
  · rw [go_detiene base (some t) ts h2]
  · rename_i h
    exact absurd h1 h

/-- Añadir tramos que la base no alcanza no altera la cuota: por eso la escala de los residentes en el
extranjero (art. 65), que es la general sin el último tramo, da la misma cuota por debajo de 300.000 €. -/
theorem go_append_inalcanzable (base : Centimos) (prev : Option TramoEscala) (l1 l2 : List TramoEscala)
    (h : ∀ u ∈ l2, base < u.hasta) :
    aplicarEscala.go base prev (l1 ++ l2) = aplicarEscala.go base prev l1 := by
  induction l1 generalizing prev with
  | nil => exact go_detiene base prev l2 h
  | cons t ts ih =>
    simp only [List.cons_append, aplicarEscala.go]
    split
    · exact ih (some t)
    · rfl

/-- Los tramos que la base no alcanza no alteran la cuota de la escala. -/
theorem aplicarEscala_append_inalcanzable (l1 l2 : List TramoEscala) (base : Centimos)
    (h : ∀ u ∈ l2, base < u.hasta) : aplicarEscala (l1 ++ l2) base = aplicarEscala l1 base :=
  go_append_inalcanzable base none l1 l2 h

/-- Continuidad de las cuotas acumuladas de una tabla: las bases de arranque crecen estrictamente y la
cuota íntegra acumulada de cada tramo es la del tramo anterior más el tipo del anterior aplicado al tramo
de base que cubre. Es la operación con la que la ley construye cada fila de sus tablas: en el art. 63.1,
2.112,75 € = 1.182,75 € + 12 % de (20.200 − 12.450) €. -/
def escalaContinua : List TramoEscala → Bool
  | [] => true
  | [_] => true
  | t :: u :: ts =>
      (decide (t.hasta < u.hasta) &&
        t.cuotaPrevia + aplicarPB (u.hasta - t.hasta) t.tipoPB == u.cuotaPrevia) &&
        escalaContinua (u :: ts)

/-- Coherencia de una tabla de escala: el primer tramo arranca en una base de 0 € con una cuota acumulada
de 0 € y las cuotas acumuladas de los demás son continuas con los tipos (`escalaContinua`).

No basta con comprobar que `aplicarEscala escala t.hasta = t.cuotaPrevia` en cada tramo `t`: en la base de
arranque de un tramo `aplicarEscala` elige ese mismo tramo con exceso cero y devuelve su propia
`cuotaPrevia` (`aplicarEscala_en_tramo`), de modo que esa comprobación sale `true` en cualquier tabla con
bases crecientes, también en una con las cuotas mal transcritas (`escalaCoherente_rechaza_tablaMalTranscrita`
y `comprobacionPorAplicacion_noDistingue`).

La comparación es exacta, sin tolerancia de un céntimo: en las escalas de los arts. 63.1, 65, 66 y 76 las
bases de arranque son euros enteros y los tipos múltiplos de 0,50 %, de modo que cada cuota acumulada es
un número exacto de céntimos y el truncamiento de `aplicarPB` no pierde nada.
Caso: 9,50 % de 12.450 € son 1.182,75 € exactos (`aplicarPB 1245000 950 = 118275`), mientras que en la
tabla del art. 30.2 de la Ley del Impuesto sobre el Patrimonio el 0,20 % de 167.129,45 € da 334,2589 € y
la tabla publica 334,26 €, por lo que allí `escalaCoherenteAlCentimo` admite un céntimo.
Fuente: LIRPF arts. 63.1, 65, 66 y 76 (BOE-A-2006-20764), tablas con bases en euros enteros y tipos del
9,50 % al 30 %; LIP art. 30.2 (BOE-A-1991-14392). -/
def escalaCoherente (escala : List TramoEscala) : Bool :=
  (match escala with
   | [] => true
   | t :: _ => t.hasta == 0 && t.cuotaPrevia == 0) &&
    escalaContinua escala

/-- La comprobación que `escalaCoherente` sustituye: aplicar la escala hasta la base en la que arranca cada
tramo y compararla con la cuota acumulada que declara. Se conserva solo para dejar probado que no distingue
una tabla de otra. -/
def comprobacionPorAplicacion (escala : List TramoEscala) : Bool :=
  escala.all (fun t => aplicarEscala escala t.hasta == t.cuotaPrevia)

/-- Tabla de dos tramos del art. 63.1 con la cuota acumulada del segundo mal transcrita: el 9,50 % de
12.450 € son 1.182,75 € y la tabla declara 1.000 €. -/
def tablaMalTranscrita : List TramoEscala :=
  [⟨euros 0, 0, 950⟩, ⟨euros 12450, euros 1000, 1200⟩]

/-- Una tabla con la cuota acumulada mal transcrita no es coherente. -/
example : escalaCoherente tablaMalTranscrita = false := by decide
/-- Tampoco lo es una que no arranca en cero, ni una con las bases desordenadas. -/
example : escalaCoherente [⟨euros 100, 0, 950⟩, ⟨euros 12450, 118275, 1200⟩] = false := by decide
example : escalaCoherente [⟨euros 0, 0, 950⟩, ⟨euros 12450, 118275, 1200⟩,
    ⟨euros 12000, 118275, 1500⟩] = false := by decide
/-- La misma tabla con la cuota bien transcrita sí lo es. -/
example : escalaCoherente [⟨euros 0, 0, 950⟩, ⟨euros 12450, 118275, 1200⟩] = true := by decide

/-- `escalaCoherente` rechaza la tabla mal transcrita que la comprobación por aplicación acepta. -/
theorem escalaCoherente_rechaza_tablaMalTranscrita :
    escalaCoherente tablaMalTranscrita = false ∧ comprobacionPorAplicacion tablaMalTranscrita = true := by
  decide

/-- La comprobación por aplicación sale `true` en cualquier tramo único, cualquiera que sea la cuota que
declare: en su propia base de arranque la escala devuelve esa cuota más el tipo aplicado a un exceso nulo. -/
theorem comprobacionPorAplicacion_noDistingue (t : TramoEscala) : comprobacionPorAplicacion [t] = true := by
  have h := aplicarEscala_en_tramo t [] t.hasta (Nat.le_refl _) (by simp)
  simp only [comprobacionPorAplicacion, List.all_cons, List.all_nil, Bool.and_true, h, Nat.sub_self,
    aplicarPB, Nat.zero_mul, Nat.zero_div, Nat.add_zero, beq_self_eq_true]

/-- Tipos marginales de una escala, en puntos básicos. -/
def tiposMarginales (escala : List TramoEscala) : List PuntosBasicos :=
  escala.map (·.tipoPB)

/-! ## Bases liquidables y mínimo personal y familiar -/

/-- [LIRPF 62] Bases liquidables general y del ahorro a las que se aplican los tipos de gravamen de los
arts. 63 y 66. -/
structure BasesLiquidables where
  /-- Base liquidable general (art. 50.1). -/
  general : Centimos := 0
  /-- Base liquidable del ahorro (art. 50.2). -/
  ahorro : Centimos := 0
  deriving Repr, DecidableEq

/-- El mínimo con la base cero es cero. -/
theorem minCentimos_cero_izquierda (b : Centimos) : minCentimos 0 b = 0 := by
  unfold minCentimos
  split
  · rfl
  · rename_i h
    exact absurd (Nat.zero_le b) h

/-- El mínimo con el segundo operando cero es cero. -/
theorem minCentimos_cero_derecha (a : Centimos) : minCentimos a 0 = 0 := by
  unfold minCentimos
  split
  · rename_i h
    exact Nat.eq_zero_of_le_zero h
  · rfl

/-- El mínimo de dos importes es el primero cuando no lo excede. -/
theorem minCentimos_eq_left {a b : Centimos} (h : a ≤ b) : minCentimos a b = a := by
  unfold minCentimos
  split
  · rfl
  · rename_i h2
    exact absurd h h2

/-- [LIRPF 56.2] Parte del mínimo personal y familiar que forma parte de la base liquidable general: el
mínimo, limitado por la propia base liquidable general. -/
def minimoEnGeneral (minimo blg : Centimos) : Centimos :=
  minCentimos minimo blg

/-- [LIRPF 56.2] Resto del mínimo personal y familiar: la parte que forma parte de la base liquidable del
ahorro, limitada por la propia base liquidable del ahorro. -/
def minimoEnAhorro (minimo blg bla : Centimos) : Centimos :=
  minCentimos (minimo - minCentimos minimo blg) bla

example : minimoEnGeneral (euros 5550) (euros 30000) = euros 5550 := by decide
example : minimoEnGeneral (euros 5550) (euros 2000) = euros 2000 := by decide
example : minimoEnAhorro (euros 5550) (euros 30000) (euros 10000) = 0 := by decide
example : minimoEnAhorro (euros 5550) (euros 2000) (euros 3000) = euros 3000 := by decide
example : minimoEnAhorro (euros 5550) (euros 2000) (euros 5000) = euros 3550 := by decide
example : minimoEnAhorro (euros 5550) 0 (euros 6000) = euros 5550 := by decide
example : minimoEnAhorro (euros 5550) 0 0 = 0 := by decide

/-- [LIRPF 56.2] La parte del mínimo que va a la base liquidable general nunca excede el mínimo. -/
theorem minimoEnGeneral_le (minimo blg : Centimos) : minimoEnGeneral minimo blg ≤ minimo := by
  unfold minimoEnGeneral minCentimos
  split
  · exact Nat.le_refl minimo
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- [LIRPF 56.2] La parte del mínimo que va a la base liquidable general nunca excede esa base. -/
theorem minimoEnGeneral_le_base (minimo blg : Centimos) : minimoEnGeneral minimo blg ≤ blg := by
  unfold minimoEnGeneral minCentimos
  split
  · rename_i h
    exact h
  · exact Nat.le_refl blg

/-- [LIRPF 56.2] Si la base liquidable del ahorro cubre el resto del mínimo, las dos partes del mínimo suman
exactamente el mínimo personal y familiar: es el reparto que el art. 56.2 describe. -/
theorem minimoEnGeneral_add_minimoEnAhorro (minimo blg bla : Centimos)
    (h : minimo - minimoEnGeneral minimo blg ≤ bla) :
    minimoEnGeneral minimo blg + minimoEnAhorro minimo blg bla = minimo := by
  have hle : minimoEnGeneral minimo blg ≤ minimo := minimoEnGeneral_le minimo blg
  have hmin : minimoEnAhorro minimo blg bla = minimo - minimoEnGeneral minimo blg :=
    minCentimos_eq_left h
  rw [hmin, Nat.add_sub_cancel' hle]

/-- [LIRPF 56.2] Si la base liquidable general absorbe el mínimo entero, no queda resto para la base
liquidable del ahorro. -/
theorem minimoEnAhorro_sinResto (minimo blg bla : Centimos) (h : minimo ≤ blg) :
    minimoEnAhorro minimo blg bla = 0 := by
  unfold minimoEnAhorro
  rw [minCentimos_eq_left h, Nat.sub_self]
  exact minCentimos_cero_izquierda bla

/-! ## Escala general estatal (art. 63.1) -/

/-- [LIRPF 63.1.1.º] Escala general del Impuesto (parte estatal), en céntimos y puntos básicos: la
primera columna de la tabla indica la base liquidable desde la que se aplica la cuota íntegra acumulada y
el tipo marginal del tramo, y el último se aplica «en adelante».

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 9,50 |
| 12.450,00 | 1.182,75 | 7.750,00 | 12,00 |
| 20.200,00 | 2.112,75 | 15.000,00 | 15,00 |
| 35.200,00 | 4.362,75 | 24.800,00 | 18,50 |
| 60.000,00 | 8.950,75 | 240.000,00 | 22,50 |
| 300.000,00 | 62.950,75 | En adelante | 24,50 | -/
def escalaGeneralEstatal : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨euros 12450, 118275, 1200⟩
  , ⟨euros 20200, 211275, 1500⟩
  , ⟨euros 35200, 436275, 1850⟩
  , ⟨euros 60000, 895075, 2250⟩
  , ⟨euros 300000, 6295075, 2450⟩
  ]

/-- [LIRPF 63.1.1.º] Bases liquidables generales en las que arranca cada tramo de la escala general
estatal, en céntimos. -/
def basesDeLaEscalaGeneralEstatal : List Centimos :=
  escalaGeneralEstatal.map (·.hasta)

/-- [LIRPF 63.1.1.º] Tipos marginales de la escala general estatal, en puntos básicos. -/
def tiposDeLaEscalaGeneralEstatal : List PuntosBasicos :=
  tiposMarginales escalaGeneralEstatal

/-- [LIRPF 63.1.1.º] Verificación de la tabla: los tipos marginales de la escala general estatal son el
9,50 %, el 12 %, el 15 %, el 18,50 %, el 22,50 % y el 24,50 %. -/
theorem tiposDeLaEscalaGeneralEstatal_valores :
    tiposDeLaEscalaGeneralEstatal = [950, 1200, 1500, 1850, 2250, 2450] := by decide

/-- [LIRPF 63.1.1.º] Verificación de la tabla: las bases en las que arranca cada tramo son 0, 12.450,
20.200, 35.200, 60.000 y 300.000 euros. -/
theorem basesDeLaEscalaGeneralEstatal_valores :
    basesDeLaEscalaGeneralEstatal = [0, 1245000, 2020000, 3520000, 6000000, 30000000] := by decide

/-- [LIRPF 63.1.1.º] Las cuotas íntegras acumuladas de la tabla del art. 63.1.1.º son las que resultan de
aplicar los tipos de los tramos anteriores: ninguna cuota está transcrita de más ni de menos. -/
theorem escalaGeneralEstatal_coherente : escalaCoherente escalaGeneralEstatal = true := by decide

/-- [LIRPF 63.1.1.º] Cuota íntegra acumulada hasta 12.450 €: el 9,50 % de 12.450 € son 1.182,75 €. -/
theorem cuotaAcumuladaHasta12450 :
    aplicarEscala escalaGeneralEstatal (euros 12450) = 118275 := by decide

/-- [LIRPF 63.1.1.º] Cuota íntegra acumulada hasta 20.200 €: 1.182,75 € más el 12 % de 7.750 €. -/
theorem cuotaAcumuladaHasta20200 :
    aplicarEscala escalaGeneralEstatal (euros 20200) = 211275 := by decide

/-- [LIRPF 63.1.1.º] Cuota íntegra acumulada hasta 35.200 €: 2.112,75 € más el 15 % de 15.000 €. -/
theorem cuotaAcumuladaHasta35200 :
    aplicarEscala escalaGeneralEstatal (euros 35200) = 436275 := by decide

/-- [LIRPF 63.1.1.º] Cuota íntegra acumulada hasta 60.000 €: 4.362,75 € más el 18,50 % de 24.800 €. -/
theorem cuotaAcumuladaHasta60000 :
    aplicarEscala escalaGeneralEstatal (euros 60000) = 895075 := by decide

/-- [LIRPF 63.1.1.º] Cuota íntegra acumulada hasta 300.000 €: 8.950,75 € más el 22,50 % de 240.000 €. -/
theorem cuotaAcumuladaHasta300000 :
    aplicarEscala escalaGeneralEstatal (euros 300000) = 6295075 := by decide

/-- [LIRPF 63.1.1.º] Una base liquidable general de 0 € no devenga cuota. -/
theorem escalaGeneralEstatal_cero : aplicarEscala escalaGeneralEstatal 0 = 0 := by decide

/-- [LIRPF 63.1.1.º] Por encima de 300.000 € el tipo marginal es el 24,50 %: el exceso de 100 € sobre
300.000 € devenga 24,50 € (2.450 céntimos). -/
theorem escalaGeneralEstatal_ultimoTramo :
    aplicarEscala escalaGeneralEstatal (euros 300000 + 10000) = 6295075 + 2450 := by decide

/-- [LIRPF 63.1.1.º] En el tramo del 12 % la cuota es la acumulada hasta 12.450 € más el 12 % del exceso:
para una base de 15.000 €, 1.182,75 € más el 12 % de 2.550 €. -/
theorem escalaGeneralEstatal_tramo12 (b : Centimos) (h1 : euros 12450 ≤ b) (h2 : b < euros 20200) :
    aplicarEscala escalaGeneralEstatal b = 118275 + aplicarPB (b - euros 12450) 1200 := by
  simp [escalaGeneralEstatal, aplicarEscala, aplicarEscala.go, h1, Nat.not_le.mpr h2]
  intro h
  exact absurd h (Nat.not_lt_zero b)

/-! ## Escalas de los residentes en el extranjero (art. 65) -/

/-- [LIRPF 65] Segunda de las dos escalas aplicables a los contribuyentes con residencia habitual en el
extranjero por concurrir las circunstancias de los arts. 8.2 y 10.1: la misma tabla que la escala general
estatal hasta 60.000 €, con el 22,50 % «en adelante». El precepto manda aplicar «la establecida en el
apartado 1 del artículo 63 y la siguiente», de modo que esta escala no sustituye a la general estatal:
la cuota resulta de las dos (`cuotaGeneralResidentesExtranjero`), que suman el 47 % en el último tramo.

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 12.450,00 | 9,50 |
| 12.450,00 | 1.182,75 | 7.750,00 | 12,00 |
| 20.200,00 | 2.112,75 | 15.000,00 | 15,00 |
| 35.200,00 | 4.362,75 | 24.800,00 | 18,50 |
| 60.000,00 | 8.950,75 | En adelante | 22,50 | -/
def escalaGeneralResidentesExtranjero : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨euros 12450, 118275, 1200⟩
  , ⟨euros 20200, 211275, 1500⟩
  , ⟨euros 35200, 436275, 1850⟩
  , ⟨euros 60000, 895075, 2250⟩
  ]

/-- [LIRPF 65] La escala de los residentes en el extranjero es la escala general estatal sin el tramo que
arranca en 300.000 €. -/
theorem escalaGeneralResidentesExtranjero_take :
    escalaGeneralResidentesExtranjero = escalaGeneralEstatal.take 5 := by decide

/-- [LIRPF 65] Las dos escalas coinciden hasta 60.000 € de base liquidable general: por encima de esa cifra
la estatal sigue con el tramo del 24,50 % y la de residentes en el extranjero aplica el 22,50 % «en
adelante». -/
theorem escalaGeneralResidentesExtranjero_igual_hasta_60000 (b : Centimos)
    (h : b ≤ euros 60000) :
    aplicarEscala escalaGeneralResidentesExtranjero b = aplicarEscala escalaGeneralEstatal b := by
  have hdrop : escalaGeneralEstatal.drop 5 = [⟨euros 300000, 6295075, 2450⟩] := by decide
  have hd : ∀ u ∈ escalaGeneralEstatal.drop 5, b < u.hasta := by
    intro u hu
    rw [hdrop] at hu
    simp only [List.mem_singleton] at hu
    subst hu
    exact Nat.lt_of_le_of_lt h (by decide)
  rw [escalaGeneralResidentesExtranjero_take]
  rw [← aplicarEscala_append_inalcanzable (escalaGeneralEstatal.take 5)
    (escalaGeneralEstatal.drop 5) b hd]
  rw [List.take_append_drop 5 escalaGeneralEstatal]

/-- [LIRPF 65] Por encima de 60.000 € la escala de los residentes en el extranjero aplica el 22,50 % al
exceso, sin el tramo del 24,50 % de la escala estatal: 100 € de exceso devengan 22,50 €. -/
theorem escalaGeneralResidentesExtranjero_ultimoTramo :
    aplicarEscala escalaGeneralResidentesExtranjero (euros 60000 + 10000) = 895075 + 2250 := by decide

/-- [LIRPF 65] La escala de los residentes en el extranjero también es coherente con sus cuotas
acumuladas. -/
theorem escalaGeneralResidentesExtranjero_coherente :
    escalaCoherente escalaGeneralResidentesExtranjero = true := by decide

/-! ## Escalas del ahorro (arts. 66.1, 66.2 y 76) -/

/-- [LIRPF 66.1.1.º] Escala del ahorro del Impuesto estatal para los contribuyentes con residencia
habitual en España, en la redacción de la disposición final 7.1 de la Ley 7/2024, con efectos desde el 1
de enero de 2025: el tramo que excede de 300.000 € tributa al 15 %.

| Base liquidable del ahorro hasta (€) | Cuota íntegra (€) | Resto base liquidable (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0 | 0 | 6.000 | 9,5 |
| 6.000,00 | 570 | 44.000 | 10,5 |
| 50.000,00 | 5.190 | 150.000 | 11,5 |
| 200.000,00 | 22.440 | 100.000 | 13,5 |
| 300.000,00 | 35.940 | En adelante | 15 | -/
def escalaAhorroEstatal : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨euros 6000, 57000, 1050⟩
  , ⟨euros 50000, 519000, 1150⟩
  , ⟨euros 200000, 2244000, 1350⟩
  , ⟨euros 300000, 3594000, 1500⟩
  ]

/-- [LIRPF 66.2], [LIRPF 66.2.1.º] Escala del ahorro de los contribuyentes con residencia habitual en el
extranjero, en
la redacción de la disposición final 7.1 de la Ley 7/2024: los mismos tramos, con el 19 %, el 21 %, el
23 %, el 27 % y el 30 % «en adelante».

| Base liquidable del ahorro hasta (€) | Cuota íntegra (€) | Resto base liquidable (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0 | 0 | 6.000 | 19 |
| 6.000,00 | 1.140 | 44.000 | 21 |
| 50.000,00 | 10.380 | 150.000 | 23 |
| 200.000,00 | 44.880 | 100.000 | 27 |
| 300.000,00 | 71.880 | En adelante | 30 | -/
def escalaAhorroResidentesExtranjeros : List TramoEscala :=
  [ ⟨euros 0, euros 0, 1900⟩
  , ⟨euros 6000, 114000, 2100⟩
  , ⟨euros 50000, 1038000, 2300⟩
  , ⟨euros 200000, 4488000, 2700⟩
  , ⟨euros 300000, 7188000, 3000⟩
  ]

/-- [LIRPF 76] Escala del ahorro del gravamen autonómico, en la redacción de la disposición final 7.2 de la
Ley 7/2024: la misma tabla de tramos, cuotas y tipos que la escala estatal del art. 66.1.

| Base liquidable del ahorro hasta (€) | Cuota íntegra (€) | Resto base liquidable (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0 | 0 | 6.000 | 9,5 |
| 6.000,00 | 570 | 44.000 | 10,5 |
| 50.000,00 | 5.190 | 150.000 | 11,5 |
| 200.000,00 | 22.440 | 100.000 | 13,5 |
| 300.000,00 | 35.940 | En adelante | 15 | -/
def escalaAhorroAutonomica : List TramoEscala :=
  [ ⟨euros 0, euros 0, 950⟩
  , ⟨euros 6000, 57000, 1050⟩
  , ⟨euros 50000, 519000, 1150⟩
  , ⟨euros 200000, 2244000, 1350⟩
  , ⟨euros 300000, 3594000, 1500⟩
  ]

/-- [LIRPF 76] La escala autonómica del ahorro coincide tramo a tramo con la estatal del art. 66.1. -/
theorem escalaAhorroAutonomica_eq_estatal : escalaAhorroAutonomica = escalaAhorroEstatal := by decide

/-- [LIRPF 66.1.1.º] Tipos marginales de la escala estatal del ahorro. -/
theorem tiposAhorroEstatal_valores :
    tiposMarginales escalaAhorroEstatal = [950, 1050, 1150, 1350, 1500] := by decide

/-- [LIRPF 66.2.1.º] Tipos marginales de la escala del ahorro de los residentes en el extranjero. -/
theorem tiposAhorroExtranjero_valores :
    tiposMarginales escalaAhorroResidentesExtranjeros = [1900, 2100, 2300, 2700, 3000] := by decide

/-- [LIRPF 66.1, LIRPF 66.2, LIRPF 76] La suma del tipo estatal del art. 66.1 y del tipo autonómico del
art. 76 es, en cada uno de los cinco tramos, el tipo del art. 66.2: el contribuyente residente en España
soporta el mismo tipo total que el residente en el extranjero, y el último tramo queda al 30 % (15 %
estatal más 15 % autonómico). -/
theorem tiposAhorro_estatalMasAutonomico :
    List.zipWith (· + ·) (tiposMarginales escalaAhorroEstatal) (tiposMarginales escalaAhorroAutonomica)
      = tiposMarginales escalaAhorroResidentesExtranjeros := by decide

/-- [LIRPF 66.1.1.º, LIRPF 76] El tramo que excede de 300.000 € soporta el 30 % sobre el exceso: pasar de
300.000 € a 300.100 € de base liquidable del ahorro eleva la cuota en 30 € exactos al sumar la escala
estatal del art. 66.1 y la autonómica del art. 76, frente a los 27 € del tramo anterior (13,5 % más 13,5 %). -/
theorem tipoTotalAhorro_ultimoTramo :
    (aplicarEscala escalaAhorroEstatal (euros 300000 + 10000)
        + aplicarEscala escalaAhorroAutonomica (euros 300000 + 10000))
      - (aplicarEscala escalaAhorroEstatal (euros 300000)
        + aplicarEscala escalaAhorroAutonomica (euros 300000)) = euros 30 := by decide

/-- [LIRPF 66.1.1.º, LIRPF 76] El contraste del tramo anterior: 100 € de exceso sobre 200.000 € elevan la
cuota en 27 € al sumar las dos escalas, que es el 13,5 % más 13,5 % de ese tramo. -/
theorem tipoTotalAhorro_tramoAnterior :
    (aplicarEscala escalaAhorroEstatal (euros 200000 + 10000)
        + aplicarEscala escalaAhorroAutonomica (euros 200000 + 10000))
      - (aplicarEscala escalaAhorroEstatal (euros 200000)
        + aplicarEscala escalaAhorroAutonomica (euros 200000)) = euros 27 := by decide

/-- [LIRPF 66.1.1.º] Cuota íntegra acumulada de la escala estatal del ahorro hasta 6.000 €: el 9,5 % de
6.000 € son 570 €. -/
theorem cuotaAhorroAcumuladaHasta6000 :
    aplicarEscala escalaAhorroEstatal (euros 6000) = 57000 := by decide

/-- [LIRPF 66.1.1.º] Cuota íntegra acumulada de la escala estatal del ahorro hasta 50.000 €: 570 € más el
10,5 % de 44.000 €. -/
theorem cuotaAhorroAcumuladaHasta50000 :
    aplicarEscala escalaAhorroEstatal (euros 50000) = 519000 := by decide

/-- [LIRPF 66.1.1.º] Cuota íntegra acumulada de la escala estatal del ahorro hasta 200.000 €: 5.190 € más
el 11,5 % de 150.000 €. -/
theorem cuotaAhorroAcumuladaHasta200000 :
    aplicarEscala escalaAhorroEstatal (euros 200000) = 2244000 := by decide

/-- [LIRPF 66.1.1.º] Cuota íntegra acumulada de la escala estatal del ahorro hasta 300.000 €: 22.440 € más
el 13,5 % de 100.000 €. -/
theorem cuotaAhorroAcumuladaHasta300000 :
    aplicarEscala escalaAhorroEstatal (euros 300000) = 3594000 := by decide

/-- [LIRPF 66.2.1.º] Cuota íntegra acumulada de la escala del ahorro de los residentes en el extranjero
hasta 300.000 €: 44.880 € más el 27 % de 100.000 €, 71.880 €. -/
theorem cuotaAhorroExtranjeroAcumuladaHasta300000 :
    aplicarEscala escalaAhorroResidentesExtranjeros (euros 300000) = 7188000 := by decide

/-- [LIRPF 66.1.1.º] El exceso de 100 € sobre 300.000 € de base liquidable del ahorro devenga 15 € (1.500
céntimos) en la escala estatal. -/
theorem escalaAhorroEstatal_ultimoTramo :
    aplicarEscala escalaAhorroEstatal (euros 300000 + 10000) = 3594000 + 1500 := by decide

/-- [LIRPF 66.2.1.º] El exceso de 100 € sobre 300.000 € devenga 30 € (3.000 céntimos) en la escala de los
residentes en el extranjero. -/
theorem escalaAhorroExtranjero_ultimoTramo :
    aplicarEscala escalaAhorroResidentesExtranjeros (euros 300000 + 10000) = 7188000 + 3000 := by
  decide

/-- [LIRPF 66.1.1.º, LIRPF 66.2.1.º, LIRPF 76] Las tres escalas del ahorro son coherentes con sus cuotas
acumuladas. -/
theorem escalasAhorro_coherentes :
    escalaCoherente escalaAhorroEstatal && escalaCoherente escalaAhorroAutonomica
      && escalaCoherente escalaAhorroResidentesExtranjeros = true := by decide

/-- [LIRPF 66.1.1.º] Una base liquidable del ahorro de 0 € no devenga cuota. -/
theorem escalaAhorroEstatal_cero : aplicarEscala escalaAhorroEstatal 0 = 0 := by decide

/-! ## Cuota íntegra estatal (art. 62) -/

/-- [LIRPF 63.1.2.º, LIRPF 66.1.2.º, LIRPF 74.1.2.º] Cuota de una escala sobre una base: la cuantía que
resulta de aplicar la escala a la base, minorada en la que resulta de aplicar la misma escala a la parte de
la base correspondiente al mínimo personal y familiar. La minoración se trunca en cero, que es el suelo
«sin que pueda resultar negativa» de los arts. 64 y 75 y el resultado del art. 56.2 cuando el mínimo cubre
toda la base. -/
def cuotaEscala (escala : List TramoEscala) (base minimoEnLaBase : Centimos) : Centimos :=
  aplicarEscala escala base - aplicarEscala escala minimoEnLaBase

/-- [LIRPF 63.1] Cuota íntegra de la base liquidable general en el Impuesto estatal: la escala general
aplicada a la base, minorada en la escala aplicada a la parte de la base que corresponde al mínimo personal
y familiar. -/
def cuotaIntegraGeneralEstatal (blg minimo : Centimos) : Centimos :=
  cuotaEscala escalaGeneralEstatal blg (minimoEnGeneral minimo blg)

/-- [LIRPF 66.1] Cuota íntegra de la base liquidable del ahorro en el Impuesto estatal: la escala del
ahorro aplicada a la base, minorada en la escala aplicada a la parte de esa base que corresponde al resto
del mínimo personal y familiar. -/
def cuotaIntegraAhorroEstatal (bla minimo blg : Centimos) : Centimos :=
  cuotaEscala escalaAhorroEstatal bla (minimoEnAhorro minimo blg bla)

/-- [LIRPF 62] Cuota íntegra estatal: la suma de las cuantías resultantes de aplicar los tipos de gravamen
de los arts. 63 y 66 a las bases liquidables general y del ahorro, respectivamente. -/
def cuotaIntegraEstatal (bl : BasesLiquidables) (minimo : Centimos) : Centimos :=
  cuotaIntegraGeneralEstatal bl.general minimo
    + cuotaIntegraAhorroEstatal bl.ahorro minimo bl.general

example : cuotaIntegraGeneralEstatal (euros 30000) (euros 5550) = 305550 := by decide
example : cuotaIntegraAhorroEstatal (euros 10000) (euros 5550) (euros 30000) = 99000 := by decide
example : cuotaIntegraAhorroEstatal (euros 3000) (euros 5550) 0 = 0 := by decide
example :
    cuotaIntegraEstatal { general := euros 30000, ahorro := euros 10000 } (euros 5550) =
      305550 + 99000 := by decide
example : cuotaIntegraEstatal {} (euros 5550) = 0 := by decide
example : cuotaIntegraGeneralEstatal 0 (euros 5550) = 0 := by decide
example : cuotaIntegraGeneralEstatal (euros 30000) 0 = aplicarEscala escalaGeneralEstatal
    (euros 30000) := by decide

/-- [LIRPF 62] La cuota íntegra estatal es exactamente la suma de las cuotas de las dos bases. -/
theorem cuotaIntegraEstatal_suma (bl : BasesLiquidables) (minimo : Centimos) :
    cuotaIntegraEstatal bl minimo =
      cuotaIntegraGeneralEstatal bl.general minimo
        + cuotaIntegraAhorroEstatal bl.ahorro minimo bl.general := rfl

/-- [LIRPF 62] Una base liquidable del ahorro nula no recibe cuota alguna de la escala del ahorro. -/
theorem cuotaIntegraAhorroEstatal_baseNula (minimo blg : Centimos) :
    cuotaIntegraAhorroEstatal 0 minimo blg = 0 := by
  unfold cuotaIntegraAhorroEstatal cuotaEscala
  rw [escalaAhorroEstatal_cero]
  exact Nat.zero_sub _

/-- [LIRPF 63.1] La cuota íntegra estatal general nunca supera la cuota que la escala arroja sobre la base
liquidable general: la minoración del mínimo solo puede rebajarla. -/
theorem cuotaIntegraGeneralEstatal_le_escala (blg minimo : Centimos) :
    cuotaIntegraGeneralEstatal blg minimo ≤ aplicarEscala escalaGeneralEstatal blg := by
  unfold cuotaIntegraGeneralEstatal cuotaEscala
  exact Nat.sub_le _ _

/-- [LIRPF 63.1.2.º] Una base liquidable general de 0 € no devenga cuota íntegra estatal general. -/
theorem cuotaIntegraGeneralEstatal_cero (minimo : Centimos) :
    cuotaIntegraGeneralEstatal 0 minimo = 0 := by
  unfold cuotaIntegraGeneralEstatal cuotaEscala minimoEnGeneral
  rw [minCentimos_cero_derecha, escalaGeneralEstatal_cero]

/-! ## Cuota íntegra general de los residentes en el extranjero (art. 65) -/

/-- [LIRPF 63.1, LIRPF 65] Cuota íntegra de la base liquidable general de los contribuyentes con residencia
habitual en el extranjero por concurrir las circunstancias de los arts. 8.2 y 10.1: el art. 65 dispone que
«las escalas aplicables serán la establecida en el apartado 1 del artículo 63 y la siguiente», de modo que
la cuota es la suma de las dos cuotas de escala, cada una con la minoración del mínimo personal y familiar
del art. 63.1.2.º, y el último tramo soporta el 47 % (24,50 % de la escala general estatal más 22,50 % de
la del propio art. 65). -/
def cuotaGeneralResidentesExtranjero (blg minimo : Centimos) : Centimos :=
  cuotaEscala escalaGeneralEstatal blg (minimoEnGeneral minimo blg)
    + cuotaEscala escalaGeneralResidentesExtranjero blg (minimoEnGeneral minimo blg)

example : cuotaGeneralResidentesExtranjero (euros 30000) (euros 5550) = 305550 + 305550 := by decide
example : cuotaGeneralResidentesExtranjero (euros 300000) (euros 5550) = 6242350 + 6242350 := by decide
example : cuotaGeneralResidentesExtranjero (euros 400000) (euros 5550) = 8692350 + 8492350 := by decide
example : cuotaGeneralResidentesExtranjero 0 (euros 5550) = 0 := by decide
example : cuotaGeneralResidentesExtranjero (euros 30000) (euros 30000) = 0 := by decide
example : ¬ (cuotaGeneralResidentesExtranjero (euros 30000) (euros 5550)
    = cuotaIntegraGeneralEstatal (euros 30000) (euros 5550)) := by decide
example : ¬ (cuotaGeneralResidentesExtranjero (euros 400000) (euros 5550)
    = aplicarEscala escalaGeneralEstatal (euros 400000)) := by decide

/-- [LIRPF 63.1, LIRPF 65] La cuota general de los residentes en el extranjero es exactamente la suma de
las cuotas de las dos escalas: ninguna de las dos se aplica en lugar de la otra. -/
theorem cuotaGeneralResidentesExtranjero_suma (blg minimo : Centimos) :
    cuotaGeneralResidentesExtranjero blg minimo
      = cuotaIntegraGeneralEstatal blg minimo
        + cuotaEscala escalaGeneralResidentesExtranjero blg (minimoEnGeneral minimo blg) := rfl

/-- [LIRPF 63.1, LIRPF 65] Cuando la escala del art. 65 devenga cuota, la cuota general de los residentes en
el extranjero supera la de una sola escala: por eso la lectura de una única escala no puede dar el 47 %
del último tramo ni el resultado del precepto. -/
theorem cuotaGeneralResidentesExtranjero_superaUnaSolaEscala (blg minimo : Centimos)
    (h : 0 < cuotaEscala escalaGeneralResidentesExtranjero blg (minimoEnGeneral minimo blg)) :
    cuotaIntegraGeneralEstatal blg minimo < cuotaGeneralResidentesExtranjero blg minimo :=
  Nat.lt_add_of_pos_right h

/-- [LIRPF 63.1, LIRPF 65] El último tramo de las dos escalas suma el 47 %: 100 € de exceso sobre 300.000 €
devengan 24,50 € por la escala general estatal y 22,50 € por la del art. 65, esto es, 47 € en total. -/
theorem cuotaGeneralResidentesExtranjero_ultimoTramo :
    cuotaGeneralResidentesExtranjero (euros 300000 + 10000) (euros 5550)
      - cuotaGeneralResidentesExtranjero (euros 300000) (euros 5550) = euros 47 := by decide

/-! ## Tipo medio de gravamen (arts. 63.2, 74.2 y 80.2) -/

/-- [LIRPF 63.2, LIRPF 74.2, LIRPF 80.2] Tipo medio de gravamen: el cociente entre la cuota y la base
liquidable multiplicado por 100, expresado en puntos básicos con dos decimales (centésimas de punto
porcentual) y truncado. Si la base es cero, el tipo es cero. -/
def tipoMedio (cuota baseLiquidable : Centimos) : PuntosBasicos :=
  if baseLiquidable = 0 then 0 else (cuota * 10000) / baseLiquidable

example : tipoMedio 305550 (euros 30000) = 1018 := by decide
example : tipoMedio (euros 10000) (euros 40000) = 2500 := by decide
example : tipoMedio (euros 1000) 0 = 0 := by decide

/-- [LIRPF 63.2] Tipo medio de gravamen general estatal: la cuota del art. 63.1 dividida por la base
liquidable general. -/
def tipoMedioGeneralEstatal (blg minimo : Centimos) : PuntosBasicos :=
  tipoMedio (cuotaIntegraGeneralEstatal blg minimo) blg

/-- [LIRPF 74.2] Tipo medio de gravamen general autonómico: la cuota del art. 74.1 dividida por la base
liquidable general. -/
def tipoMedioGeneralAutonomico (escala : List TramoEscala) (blg minimoAutonomico : Centimos) :
    PuntosBasicos :=
  tipoMedio (cuotaEscala escala blg (minimoEnGeneral minimoAutonomico blg)) blg

example : tipoMedioGeneralEstatal (euros 30000) (euros 5550) = 1018 := by decide
example : tipoMedioGeneralAutonomico escalaGeneralEstatal (euros 30000) (euros 5550) = 1018 := by
  decide

/-- [LIRPF 63.2, LIRPF 74.2] Si la comunidad autónoma aplica la misma escala general y el mismo mínimo que el
art. 63.1, el tipo medio general autonómico coincide con el estatal: la diferencia de tipos medios entre los
dos gravámenes solo puede venir de la escala o del mínimo autonómicos. -/
theorem tipoMedioGeneral_iguales (blg minimo minimoAutonomico : Centimos)
    (h : minimoAutonomico = minimo) :
    tipoMedioGeneralAutonomico escalaGeneralEstatal blg minimoAutonomico
      = tipoMedioGeneralEstatal blg minimo := by
  unfold tipoMedioGeneralAutonomico tipoMedioGeneralEstatal cuotaIntegraGeneralEstatal
  rw [h]

/-- [LIRPF 63.2] El tipo medio de gravamen nunca excede el 100 % si la cuota no excede la base. -/
theorem tipoMedio_le_cien (cuota base : Centimos) (h : cuota ≤ base) :
    tipoMedio cuota base ≤ 10000 := by
  unfold tipoMedio
  by_cases hb : base = 0
  · simp [hb]
  · rw [ite_eq_right hb]
    have h1 : cuota * 10000 ≤ base * 10000 := Nat.mul_le_mul_right 10000 h
    have h2 : (cuota * 10000) / base ≤ (base * 10000) / base := Nat.div_le_div_right h1
    have h3 : (base * 10000) / base = 10000 := by
      rw [Nat.mul_comm base 10000]
      exact Nat.mul_div_cancel 10000 (Nat.pos_of_ne_zero hb)
    rw [h3] at h2
    exact h2

/-! ## Anualidades por alimentos a favor de los hijos (arts. 64 y 75) -/

/-- [LIRPF 64, LIRPF 75] Incremento del mínimo personal y familiar cuando se satisfacen anualidades por
alimentos a los hijos: 1.980 € anuales. -/
def incrementoMinimoAnualidades : Centimos := euros 1980

/-- [LIRPF 7k, LIRPF 58, LIRPF 64, LIRPF 75] Datos de las anualidades por alimentos satisfechas a los hijos
y de la situación de estos respecto al mínimo por descendientes. -/
structure AnualidadesAlimentos where
  /-- Importe anual satisfecho en concepto de anualidades por alimentos. -/
  importe : Centimos := 0
  /-- ¿La anualidad deriva de decisión judicial, de convenio regulador aprobado por la autoridad judicial o
  formalizado ante el letrado de la Administración de Justicia, o de escritura pública (art. 7.k)? -/
  decisionJudicial : Bool := false
  /-- ¿Los hijos tienen derecho a la aplicación del mínimo por descendientes del art. 58? -/
  hijosConDerechoAlMinimoPorDescendientes : Bool := true
  deriving Repr, DecidableEq

/-- Anualidades por alimentos con decisión judicial y sin derecho de los hijos al mínimo por descendientes,
que es el supuesto de hecho de los arts. 64 y 75. -/
def anualidadesJudiciales (importe : Centimos) : AnualidadesAlimentos :=
  { importe := importe, decisionJudicial := true, hijosConDerechoAlMinimoPorDescendientes := false }

/-- [LIRPF 7k, LIRPF 64] Anualidades por alimentos que no derivan de decisión judicial ni de convenio
equivalente: el art. 64 no las toma en cuenta. -/
def anualidadesSinDecisionJudicial (importe : Centimos) : AnualidadesAlimentos :=
  { anualidadesJudiciales importe with decisionJudicial := false }

/-- [LIRPF 58, LIRPF 64] Anualidades por alimentos cuando los hijos conservan el derecho al mínimo por
descendientes: el art. 64 tampoco las toma en cuenta. -/
def anualidadesConDerechoAlMinimoPorDescendientes (importe : Centimos) : AnualidadesAlimentos :=
  { anualidadesJudiciales importe with hijosConDerechoAlMinimoPorDescendientes := true }

/-- [LIRPF 64, LIRPF 75] La especialidad de las anualidades por alimentos exige: anualidad del art. 7.k),
ausencia de derecho de los hijos al mínimo por descendientes del art. 58 e importe inferior a la base
liquidable general; con el criterio `anualidadesRequierenImportePositivo` se exige además un importe
positivo. -/
def procedeAnualidades (a : AnualidadesAlimentos) (blg : Centimos) (c : Criterios := {}) : Bool :=
  a.decisionJudicial && !a.hijosConDerechoAlMinimoPorDescendientes
    && (!c.anualidadesRequierenImportePositivo || decide (0 < a.importe))
    && decide (a.importe < blg)

/-- [LIRPF 64, LIRPF 75] Predicado decidible de la especialidad de las anualidades por alimentos. -/
def ProcedeAnualidades (a : AnualidadesAlimentos) (blg : Centimos) (c : Criterios := {}) : Prop :=
  procedeAnualidades a blg c = true

instance (a : AnualidadesAlimentos) (blg : Centimos) (c : Criterios) :
    Decidable (ProcedeAnualidades a blg c) :=
  inferInstanceAs (Decidable (procedeAnualidades a blg c = true))

example : ProcedeAnualidades (anualidadesJudiciales (euros 12000)) (euros 30000) := by decide
example : ¬ ProcedeAnualidades (anualidadesJudiciales (euros 30000)) (euros 30000) := by decide
example : ¬ ProcedeAnualidades (anualidadesJudiciales (euros 40000)) (euros 30000) := by decide
example : ¬ ProcedeAnualidades (anualidadesSinDecisionJudicial (euros 12000)) (euros 30000) := by
  decide
example : ¬ ProcedeAnualidades (anualidadesConDerechoAlMinimoPorDescendientes (euros 12000))
    (euros 30000) := by decide
example : ¬ ProcedeAnualidades (anualidadesJudiciales 0) (euros 30000) := by decide
example : ProcedeAnualidades (anualidadesJudiciales 0) (euros 30000)
    { anualidadesRequierenImportePositivo := false } := by decide

/-- [LIRPF 64, LIRPF 75] Cuota íntegra de la base liquidable general con anualidades por alimentos: la
escala se aplica separadamente al importe de las anualidades y al resto de la base liquidable general, y la
cuantía total se minora en la escala aplicada a la parte de la base correspondiente al mínimo personal y
familiar incrementado en 1.980 €, sin que pueda resultar negativa. -/
def cuotaGeneralConAnualidades (escala : List TramoEscala) (a : AnualidadesAlimentos)
    (blg minimo : Centimos) : Centimos :=
  (aplicarEscala escala a.importe + aplicarEscala escala (blg - a.importe))
    - aplicarEscala escala (minCentimos (minimo + incrementoMinimoAnualidades) blg)

/-- [LIRPF 64] Cuota íntegra general estatal según proceda o no la especialidad de las anualidades por
alimentos. -/
def cuotaIntegraGeneralEstatalConAnualidades (a : AnualidadesAlimentos) (blg minimo : Centimos)
    (c : Criterios := {}) : Centimos :=
  if procedeAnualidades a blg c then cuotaGeneralConAnualidades escalaGeneralEstatal a blg minimo
  else cuotaIntegraGeneralEstatal blg minimo

/-- [LIRPF 75] Cuota íntegra general autonómica con la especialidad de las anualidades por alimentos, con
la escala del art. 74.1 y el mínimo del art. 56.3 incrementado en 1.980 €. -/
def cuotaIntegraGeneralAutonomicaConAnualidades (escala : List TramoEscala)
    (a : AnualidadesAlimentos) (blg minimoAutonomico : Centimos) (c : Criterios := {}) : Centimos :=
  if procedeAnualidades a blg c then cuotaGeneralConAnualidades escala a blg minimoAutonomico
  else cuotaEscala escala blg (minimoEnGeneral minimoAutonomico blg)

example : cuotaGeneralConAnualidades escalaGeneralEstatal (anualidadesJudiciales (euros 12000))
    (euros 30000) (euros 5550) = 227340 := by decide
example : cuotaIntegraGeneralEstatalConAnualidades (anualidadesJudiciales (euros 12000))
    (euros 30000) (euros 5550) = 227340 := by decide
example : cuotaIntegraGeneralEstatalConAnualidades (anualidadesJudiciales (euros 40000))
    (euros 30000) (euros 5550) = 305550 := by decide
example : cuotaGeneralConAnualidades escalaGeneralEstatal (anualidadesJudiciales (euros 12000))
    (euros 60000) (euros 5550) = 715540 := by decide

/-- [LIRPF 64, LIRPF 75] El suelo «sin que pueda resultar negativa como consecuencia de tal minoración»
opera de verdad: cuando la cuota de la escala sobre el mínimo incrementado en 1.980 € iguala o supera la
suma de las cuotas de las anualidades y del resto de la base liquidable general, la cuantía es cero, y no
una cuantía negativa ni un resto de la minoración. -/
theorem cuotaGeneralConAnualidades_nula (escala : List TramoEscala) (a : AnualidadesAlimentos)
    (blg minimo : Centimos)
    (h : aplicarEscala escala a.importe + aplicarEscala escala (blg - a.importe)
      ≤ aplicarEscala escala (minCentimos (minimo + incrementoMinimoAnualidades) blg)) :
    cuotaGeneralConAnualidades escala a blg minimo = 0 := by
  unfold cuotaGeneralConAnualidades
  exact Nat.sub_eq_zero_of_le h

example : cuotaGeneralConAnualidades [⟨0, 0, 1000⟩] (anualidadesJudiciales 10000) (euros 30000)
    (euros 30000) = 0 := by decide
example : cuotaGeneralConAnualidades [⟨0, 0, 1000⟩] (anualidadesJudiciales 10000) (euros 30000)
    (euros 20000) = 80200 := by decide
example : ¬ (cuotaGeneralConAnualidades [⟨0, 0, 1000⟩] (anualidadesJudiciales 10000) (euros 30000)
    (euros 20000) = 0) := by decide

/-- [LIRPF 64] Si el importe de las anualidades no es inferior a la base liquidable general, la especialidad
no procede y rige la regla general del art. 63.1. -/
theorem anualidades_noProceden (a : AnualidadesAlimentos) (blg : Centimos) (c : Criterios)
    (h : blg ≤ a.importe) : procedeAnualidades a blg c = false := by
  unfold procedeAnualidades
  rw [decide_eq_false (Nat.not_lt.mpr h)]
  simp

/-- [LIRPF 64] Con base liquidable general 0 tampoco procede la especialidad: el importe de las anualidades
nunca es inferior a cero. -/
theorem anualidades_noProceden_conBaseCero (a : AnualidadesAlimentos) (c : Criterios) :
    procedeAnualidades a 0 c = false := by
  unfold procedeAnualidades
  rw [decide_eq_false (Nat.not_lt.mpr (Nat.zero_le a.importe))]
  simp

/-- [LIRPF 64] El incremento del mínimo es de 1.980 € (198.000 céntimos), no de un porcentaje. -/
theorem incrementoMinimoAnualidades_valor : incrementoMinimoAnualidades = 198000 := by decide

/-- [LIRPF 64] Con anualidades de 0 € la fórmula legal del art. 64 da una cuota menor que la regla general
del art. 63.1 (2.867,40 € frente a 3.055,50 €), que es la laguna que resuelve
`Criterios.anualidadesRequierenImportePositivo`. -/
theorem anualidades_cero_rebajanLaCuota :
    cuotaGeneralConAnualidades escalaGeneralEstatal (anualidadesJudiciales 0) (euros 30000)
        (euros 5550) = 286740
      ∧ cuotaIntegraGeneralEstatal (euros 30000) (euros 5550) = 305550 := by decide

/-! ## Normas comunes del gravamen autonómico (art. 71) -/

/-- [LIRPF 71] Títulos de la Ley cuyas normas rigen la determinación del gravamen autonómico: los de
sujeción al impuesto y determinación de la capacidad económica (I a V) y los de tributación familiar y
regímenes especiales (IX y X). -/
def titulosDelGravamenAutonomico : List Nat := [1, 2, 3, 4, 5, 9, 10]

example : 1 ∈ titulosDelGravamenAutonomico := by decide
example : 10 ∈ titulosDelGravamenAutonomico := by decide

/-- [LIRPF 71] Las normas del Título VI (cálculo del impuesto estatal) no rigen el gravamen autonómico: la
escala autonómica es la del art. 74.1 y no la del art. 63.1. -/
theorem calculoDelImpuestoEstatal_noRigeElGravamenAutonomico :
    6 ∉ titulosDelGravamenAutonomico := by decide

/-- [LIRPF 71] El Título VII (gravamen autonómico) no se remite a sí mismo. -/
theorem gravamenAutonomico_noSeRigePorSiMismo : 7 ∉ titulosDelGravamenAutonomico := by decide

/-- [LIRPF 71] El Título VIII (cuota diferencial) no rige la determinación del gravamen autonómico. -/
theorem cuotaDiferencial_noRigeElGravamenAutonomico : 8 ∉ titulosDelGravamenAutonomico := by decide

/-- [LIRPF 71] Las normas de gestión (Título XI), responsabilidad y sanción (XII) y orden jurisdiccional
(XIII) quedan fuera de la remisión del art. 71. -/
theorem titulosDeGestionYSancion_fuera :
    11 ∉ titulosDelGravamenAutonomico ∧ 12 ∉ titulosDelGravamenAutonomico
      ∧ 13 ∉ titulosDelGravamenAutonomico := by decide

/-- [LIRPF 71] La remisión alcanza a siete títulos: los cinco primeros y los dos de tributación familiar y
regímenes especiales. -/
theorem titulosDelGravamenAutonomico_longitud : titulosDelGravamenAutonomico.length = 7 := by decide

/-! ## Residencia habitual en el territorio de una comunidad autónoma (art. 72) -/

/-- Identificador de una comunidad autónoma o ciudad con Estatuto de Autonomía. La ley no enumera códigos;
el modelo usa un número y recibe la residencia ya imputada. -/
abbrev ComunidadAutonoma := Nat

/-- [LIRPF 72.1.1.º] Días de permanencia en cada comunidad autónoma durante el período impositivo,
computadas las ausencias temporales. -/
structure Permanencia where
  /-- Pares (comunidad, días de permanencia). -/
  dias : List (ComunidadAutonoma × Nat) := []
  deriving Repr, DecidableEq

/-- [LIRPF 72.1.1.º] Días de permanencia acumulados en una comunidad autónoma. -/
def diasEn (p : Permanencia) (ca : ComunidadAutonoma) : Nat :=
  (p.dias.filter (fun x => x.1 == ca)).foldl (fun acc x => acc + x.2) 0

/-- [LIRPF 72.1.1.º] Mayor número de días de permanencia en una comunidad autónoma. -/
def maxDias (p : Permanencia) : Nat :=
  p.dias.foldl (fun acc x => max acc x.2) 0

/-- [LIRPF 72.1.1.º] Comunidad autónoma en cuyo territorio el contribuyente permanece un mayor número de
días del período impositivo; `none` si no hay un máximo único o si no consta permanencia alguna, en cuyo
caso hay que acudir a los ordinales siguientes. -/
def residenciaPorPermanencia (p : Permanencia) : Option ComunidadAutonoma :=
  let m := maxDias p
  if m = 0 then none
  else
    match ((p.dias.filter (fun x => x.2 == m)).map (fun x => x.1)).eraseDups with
    | [ca] => some ca
    | _ => none

/-- [LIRPF 72.1.2.º] Componentes de renta que determinan el principal centro de intereses, cada uno en la
comunidad donde se entiende obtenido: rendimientos del trabajo (centro de trabajo), rendimientos del
capital inmobiliario y ganancias patrimoniales de inmuebles (donde radican) y rendimientos de actividades
económicas (centro de gestión). -/
structure CentroIntereses where
  /-- Rendimientos del trabajo por comunidad del centro de trabajo. -/
  trabajo : List (ComunidadAutonoma × Centimos) := []
  /-- Rendimientos del capital inmobiliario y ganancias de bienes inmuebles por comunidad. -/
  inmuebles : List (ComunidadAutonoma × Centimos) := []
  /-- Rendimientos de actividades económicas por comunidad del centro de gestión. -/
  actividades : List (ComunidadAutonoma × Centimos) := []
  deriving Repr, DecidableEq

/-- [LIRPF 72.1.2.º] Todos los componentes de renta del principal centro de intereses. -/
def CentroIntereses.componentes (c : CentroIntereses) : List (ComunidadAutonoma × Centimos) :=
  c.trabajo ++ c.inmuebles ++ c.actividades

/-- [LIRPF 72.1.2.º] Parte de la base imponible del Impuesto obtenida en una comunidad autónoma. -/
def baseImponibleEn (c : CentroIntereses) (ca : ComunidadAutonoma) : Centimos :=
  (c.componentes.filter (fun x => x.1 == ca)).foldl (fun acc x => acc + x.2) 0

/-- [LIRPF 72.1.2.º] Mayor parte de la base imponible obtenida en una comunidad autónoma. -/
def maxBaseImponible (c : CentroIntereses) : Centimos :=
  c.componentes.foldl (fun acc x => max acc x.2) 0

/-- [LIRPF 72.1.2.º] Comunidad autónoma del principal centro de intereses: aquella en la que se obtiene la
mayor parte de la base imponible del Impuesto por los componentes de renta del precepto; `none` si no hay
una mayoría única. -/
def residenciaPorCentroDeIntereses (c : CentroIntereses) : Option ComunidadAutonoma :=
  let m := maxBaseImponible c
  if m = 0 then none
  else
    match ((c.componentes.filter (fun x => x.2 == m)).map (fun x => x.1)).eraseDups with
    | [ca] => some ca
    | _ => none

/-- [LIRPF 72.1] Criterio por el que se determina la residencia habitual en el territorio de una comunidad
autónoma. -/
inductive CriterioResidencia where
  /-- Ordinal 1.º: mayor número de días de permanencia. -/
  | permanencia
  /-- Ordinal 1.º, último párrafo: presunción de la vivienda habitual. -/
  | viviendaHabitual
  /-- Ordinal 2.º: principal centro de intereses. -/
  | centroDeIntereses
  /-- Ordinal 3.º: última residencia declarada a efectos del Impuesto. -/
  | ultimaResidencia
  deriving Repr, DecidableEq

/-- [LIRPF 72.1] Residencia habitual determinada y criterio por el que se ha determinado. -/
structure ResidenciaHabitual where
  /-- Comunidad autónoma de residencia habitual. -/
  comunidad : ComunidadAutonoma := 0
  /-- Criterio aplicado. -/
  criterio : CriterioResidencia := .ultimaResidencia
  deriving Repr, DecidableEq

/-- [LIRPF 72.1.2.º y 72.1.3.º] Si no hay centro de intereses determinable, la residencia es la última
declarada a efectos del Impuesto. -/
def porCentroDeInteresesOUltima (c : CentroIntereses) (ultima : ComunidadAutonoma) :
    ResidenciaHabitual :=
  match residenciaPorCentroDeIntereses c with
  | some ca => ⟨ca, .centroDeIntereses⟩
  | none => ⟨ultima, .ultimaResidencia⟩

/-- [LIRPF 72.1] Residencia habitual en el territorio de una comunidad autónoma: se aplica, por este orden,
la permanencia del ordinal 1.º, el principal centro de intereses del ordinal 2.º y la última residencia
declarada del ordinal 3.º. El empate de días lo resuelve el criterio
`empateDeDiasSeResuelvePorViviendaHabitual`. -/
def residenciaHabitual (p : Permanencia) (viviendaHabitual : Option ComunidadAutonoma)
    (c : CentroIntereses) (ultima : ComunidadAutonoma) (cr : Criterios := {}) : ResidenciaHabitual :=
  match residenciaPorPermanencia p with
  | some ca => ⟨ca, .permanencia⟩
  | none =>
    match viviendaHabitual with
    | some ca =>
      if cr.empateDeDiasSeResuelvePorViviendaHabitual then ⟨ca, .viviendaHabitual⟩
      else porCentroDeInteresesOUltima c ultima
    | none => porCentroDeInteresesOUltima c ultima

example : residenciaPorPermanencia { dias := [(1, 200), (2, 165)] } = some 1 := by decide
example : residenciaPorPermanencia { dias := [(1, 180), (2, 180)] } = none := by decide
example : residenciaPorPermanencia { dias := [] } = none := by decide
example : residenciaPorPermanencia { dias := [(1, 300), (1, 10), (2, 200)] } = some 1 := by decide
example : diasEn { dias := [(1, 300), (1, 10), (2, 200)] } 1 = 310 := by decide
example : maxDias { dias := [(1, 300), (1, 10), (2, 200)] } = 300 := by decide
example : residenciaPorCentroDeIntereses
    { trabajo := [(1, euros 20000)]
    , inmuebles := [(2, euros 5000)]
    , actividades := [(1, euros 3000)] } = some 1 := by decide
example : baseImponibleEn
    { trabajo := [(1, euros 20000)]
    , inmuebles := [(2, euros 5000)]
    , actividades := [(1, euros 3000)] } 1 = euros 23000 := by decide
example : residenciaPorCentroDeIntereses
    { trabajo := [(1, euros 20000)], inmuebles := [(2, euros 20000)] } = none := by decide
example : residenciaHabitual { dias := [(1, 200), (2, 165)] } (some 2) {} 3 = ⟨1, .permanencia⟩ := by
  decide
example : residenciaHabitual { dias := [(1, 180), (2, 180)] } (some 2) {} 3 =
    ⟨2, .viviendaHabitual⟩ := by decide
example : residenciaHabitual { dias := [(1, 180), (2, 180)] } (some 2)
    { trabajo := [(3, euros 1000)] } 3 { empateDeDiasSeResuelvePorViviendaHabitual := false } =
      ⟨3, .centroDeIntereses⟩ := by decide
example : residenciaHabitual { dias := [(1, 180), (2, 180)] } none {} 4 =
    ⟨4, .ultimaResidencia⟩ := by decide

/-- [LIRPF 72.1] Si hay un número de días estrictamente mayor en una comunidad, la residencia es esa y el
criterio aplicado es el ordinal 1.º, sin necesidad de acudir a los demás. -/
theorem residenciaHabitual_porPermanencia (p : Permanencia) (viviendaHabitual : Option ComunidadAutonoma)
    (c : CentroIntereses) (ultima ca : ComunidadAutonoma) (cr : Criterios)
    (h : residenciaPorPermanencia p = some ca) :
    residenciaHabitual p viviendaHabitual c ultima cr = ⟨ca, .permanencia⟩ := by
  unfold residenciaHabitual
  rw [h]

/-- [LIRPF 72.2] Autoliquidación complementaria que debe presentarse cuando, por aplicación del apartado 3,
se considere que no ha existido cambio de residencia. -/
structure AutoliquidacionComplementaria where
  /-- Año al que se refieren las circunstancias que determinan que no hubo cambio. -/
  anioDeLasCircunstancias : Nat := 0
  /-- ¿Se liquidan intereses de demora junto con la cuota? -/
  conInteresesDeDemora : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 72.2] Año en que termina el plazo de presentación de las autoliquidaciones complementarias: el
mismo en que concluya el plazo de presentación de las declaraciones por el Impuesto correspondientes al año
en que concurran las circunstancias del apartado 3. -/
def anioLimiteAutoliquidacionesComplementarias (a : AutoliquidacionComplementaria) : Nat :=
  a.anioDeLasCircunstancias

example : anioLimiteAutoliquidacionesComplementarias { anioDeLasCircunstancias := 2027 } = 2027 := by
  decide

/-- [LIRPF 72.2] El plazo de las autoliquidaciones complementarias cierra con el de las declaraciones del año
en que concurren las circunstancias, no con el del año del cambio. -/
theorem autoliquidacionesComplementarias_plazo (a : AutoliquidacionComplementaria) :
    anioLimiteAutoliquidacionesComplementarias a = a.anioDeLasCircunstancias := rfl

/-- [LIRPF 72.3] Datos del cambio de residencia de una comunidad autónoma a otra. -/
structure CambioResidencia where
  /-- Base imponible del año anterior al cambio. -/
  baseImponibleAnioAnterior : Centimos := 0
  /-- Base imponible del año en que se produce el cambio. -/
  baseImponibleAnioDelCambio : Centimos := 0
  /-- Base imponible del año siguiente al del cambio. -/
  baseImponibleAnioSiguiente : Centimos := 0
  /-- Tributación efectiva en la nueva comunidad. -/
  tributacionEfectivaEnLaNueva : Centimos := 0
  /-- Tributación efectiva que habría correspondido en la comunidad anterior. -/
  tributacionEfectivaEnLaAnterior : Centimos := 0
  /-- Meses de permanencia continuada en la nueva comunidad. -/
  mesesDeNuevaResidencia : Nat := 0
  /-- ¿Vuelve a la comunidad anterior en el año siguiente al de la circunstancia del párrafo a)? -/
  vuelveElAnioSiguiente : Bool := false
  /-- ¿Vuelve a la comunidad anterior en el año siguiente a ese? -/
  vuelveDosAniosDespues : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 72.3.a)] «superior en, al menos, un 50 por ciento»: la base imponible del año del cambio alcanza
a una vez y media la del año anterior, sin truncamiento (`2 × actual ≥ 3 × anterior`). -/
def superaEnCincuentaPorCiento (anterior actual : Centimos) : Bool :=
  anterior * 3 ≤ actual * 2

/-- [LIRPF 72.3] Meses que debe prolongarse la nueva residencia de manera continuada para que la presunción
de no cambio no opere: «al menos, tres años». -/
def mesesParaConsolidarLaNuevaResidencia : Nat := 36

/-- [LIRPF 72.3] No produce efecto el cambio de residencia que tenga por objeto principal lograr una menor
tributación efectiva: la presunción de que no ha existido cambio exige que concurran las tres circunstancias
de las letras a), b) y c) y que la nueva residencia no se prolongue tres años. -/
def cambioDeResidenciaSinEfecto (d : CambioResidencia) : Bool :=
  decide (d.mesesDeNuevaResidencia < mesesParaConsolidarLaNuevaResidencia)
    && (superaEnCincuentaPorCiento d.baseImponibleAnioAnterior d.baseImponibleAnioDelCambio
      || superaEnCincuentaPorCiento d.baseImponibleAnioAnterior d.baseImponibleAnioSiguiente)
    && decide (d.tributacionEfectivaEnLaNueva < d.tributacionEfectivaEnLaAnterior)
    && (d.vuelveElAnioSiguiente || d.vuelveDosAniosDespues)

/-- Caso del art. 72.3 con las tres circunstancias y sin consolidar la nueva residencia. -/
def cambioQueNoProduceEfecto : CambioResidencia :=
  { baseImponibleAnioAnterior := euros 100000
  , baseImponibleAnioDelCambio := euros 160000
  , baseImponibleAnioSiguiente := euros 90000
  , tributacionEfectivaEnLaNueva := euros 30000
  , tributacionEfectivaEnLaAnterior := euros 40000
  , mesesDeNuevaResidencia := 20
  , vuelveElAnioSiguiente := true
  , vuelveDosAniosDespues := false }

example : cambioDeResidenciaSinEfecto cambioQueNoProduceEfecto = true := by decide
example : cambioDeResidenciaSinEfecto
    { cambioQueNoProduceEfecto with mesesDeNuevaResidencia := 36 } = false := by decide
example : cambioDeResidenciaSinEfecto
    { cambioQueNoProduceEfecto with
      baseImponibleAnioDelCambio := euros 140000
      baseImponibleAnioSiguiente := euros 140000 } = false := by decide
example : cambioDeResidenciaSinEfecto
    { cambioQueNoProduceEfecto with tributacionEfectivaEnLaNueva := euros 40000 } = false := by decide
example : cambioDeResidenciaSinEfecto
    { cambioQueNoProduceEfecto with vuelveElAnioSiguiente := false } = false := by decide
example : superaEnCincuentaPorCiento (euros 100000) (euros 150000) = true := by decide
example : superaEnCincuentaPorCiento (euros 100000) (euros 149900) = false := by decide

/-- [LIRPF 72.3] Cuando la nueva residencia se prolonga tres años o más, el cambio produce efectos y la
presunción de no cambio no opera. -/
theorem cambioDeResidencia_consolidado (d : CambioResidencia)
    (h : mesesParaConsolidarLaNuevaResidencia ≤ d.mesesDeNuevaResidencia) :
    cambioDeResidenciaSinEfecto d = false := by
  unfold cambioDeResidenciaSinEfecto
  rw [decide_eq_false (Nat.not_lt.mpr h)]
  simp

/-- [LIRPF 72.3.a)] El umbral del 50 % se computa sobre la base imponible del año anterior: 150.000 €
respecto de 100.000 € lo alcanzan exactamente y 149.900 € no. -/
theorem umbralCincuentaPorCiento_exacto :
    superaEnCincuentaPorCiento (euros 100000) (euros 150000) = true
      ∧ superaEnCincuentaPorCiento (euros 100000) (euros 149900) = false := by decide

/-- [LIRPF 72.4] Personas físicas residentes en territorio español que no permanecen en él más de 183 días
durante el año natural: se consideran residentes en la comunidad autónoma en que radique el núcleo principal
o la base de sus actividades o de sus intereses económicos. -/
def residenciaSinPermanenciaSuficiente (diasEnEspana : Nat)
    (nucleoDeActividades : ComunidadAutonoma) : Option ComunidadAutonoma :=
  if diasEnEspana ≤ 183 then some nucleoDeActividades else none

example : residenciaSinPermanenciaSuficiente 183 5 = some 5 := by decide
example : residenciaSinPermanenciaSuficiente 180 5 = some 5 := by decide
example : residenciaSinPermanenciaSuficiente 184 5 = none := by decide

/-- [LIRPF 72.4] La regla del apartado 4 solo se aplica cuando la permanencia en España no supera los 183
días del año natural. -/
theorem residenciaSinPermanenciaSuficiente_noAplica (dias : Nat) (nucleo : ComunidadAutonoma)
    (h : 183 < dias) : residenciaSinPermanenciaSuficiente dias nucleo = none := by
  unfold residenciaSinPermanenciaSuficiente
  rw [ite_eq_right (Nat.not_le.mpr h)]

/-- [LIRPF 72.5] Núcleo familiar a efectos de la presunción del último párrafo del art. 9.1. -/
structure NucleoFamiliar where
  /-- Comunidad de residencia habitual del cónyuge no separado legalmente, si lo hay. -/
  comunidadDelConyuge : Option ComunidadAutonoma := none
  /-- Comunidades de residencia habitual de los hijos menores de edad que dependan del contribuyente. -/
  comunidadesDeLosHijosMenores : List ComunidadAutonoma := []
  deriving Repr, DecidableEq

/-- [LIRPF 72.5, LIRPF 9.1] Personas físicas residentes en España por la presunción del último párrafo del
art. 9.1: se consideran residentes en la comunidad autónoma en que residan habitualmente el cónyuge no
separado legalmente y los hijos menores de edad que dependan de ellas. -/
def residenciaPorPresuncionArt9 (n : NucleoFamiliar) : Option ComunidadAutonoma :=
  match n.comunidadDelConyuge with
  | none => none
  | some ca => if n.comunidadesDeLosHijosMenores.all (fun x => x == ca) then some ca else none

example : residenciaPorPresuncionArt9
    { comunidadDelConyuge := some 4, comunidadesDeLosHijosMenores := [4, 4] } = some 4 := by decide
example : residenciaPorPresuncionArt9
    { comunidadDelConyuge := some 4, comunidadesDeLosHijosMenores := [4, 6] } = none := by decide
example : residenciaPorPresuncionArt9 { comunidadDelConyuge := some 4 } = some 4 := by decide
example : residenciaPorPresuncionArt9 { comunidadesDeLosHijosMenores := [4, 4] } = none := by decide

/-- [LIRPF 72.5] Si el cónyuge y los hijos menores no residen habitualmente en la misma comunidad, la
presunción del art. 9.1 no determina una comunidad única. -/
theorem presuncionArt9_noDetermina (n : NucleoFamiliar) (ca cb : ComunidadAutonoma)
    (h1 : n.comunidadDelConyuge = some ca) (h2 : cb ∈ n.comunidadesDeLosHijosMenores) (h3 : cb ≠ ca) :
    residenciaPorPresuncionArt9 n = none := by
  unfold residenciaPorPresuncionArt9
  rw [h1]
  dsimp only
  by_cases hall : n.comunidadesDeLosHijosMenores.all (fun x => x == ca) = true
  · have hcb : (cb == ca) = true := (List.all_eq_true.mp hall) cb h2
    exact absurd (by simpa using hcb) h3
  · rw [ite_eq_right hall]

/-! ## Cuota íntegra autonómica (arts. 73, 74 y DA 32.ª) -/

/-- [LIRPF 74.1.1.º, LIRPF 76, LIRPF DA32] Escalas del gravamen autonómico: la escala general que haya
aprobado la comunidad autónoma y la escala del ahorro del art. 76. -/
structure EscalasAutonomicas where
  /-- Escala general aprobada por la comunidad autónoma (art. 74.1.1.º). -/
  general : List TramoEscala := []
  /-- Escala del ahorro (art. 76). -/
  ahorro : List TramoEscala := escalaAhorroAutonomica
  deriving Repr

/-- [LIRPF DA32] Escala autonómica aplicable a los contribuyentes con residencia habitual en Ceuta o
Melilla: la prevista en el art. 65. -/
def escalasCeutaYMelilla : EscalasAutonomicas :=
  { general := escalaGeneralResidentesExtranjero, ahorro := escalaAhorroAutonomica }

/-- [LIRPF DA32] La escala autonómica de Ceuta y Melilla es la del art. 65, no una escala propia de la
ciudad. -/
theorem escalasCeutaYMelilla_general :
    escalasCeutaYMelilla.general = escalaGeneralResidentesExtranjero := rfl

/-- [LIRPF 73], [LIRPF 74.1], [LIRPF 76] Cuota íntegra autonómica: la suma de las cuantías resultantes de aplicar
los tipos de
gravamen de los arts. 74 y 76 a las bases liquidables general y del ahorro. El mínimo personal y familiar es
el que resulta de los incrementos o disminuciones del art. 56.3. -/
def cuotaIntegraAutonomica (e : EscalasAutonomicas) (bl : BasesLiquidables)
    (minimoAutonomico : Centimos) : Centimos :=
  cuotaEscala e.general bl.general (minimoEnGeneral minimoAutonomico bl.general)
    + cuotaEscala e.ahorro bl.ahorro (minimoEnAhorro minimoAutonomico bl.general bl.ahorro)

example :
    cuotaIntegraAutonomica escalasCeutaYMelilla
      { general := euros 60000, ahorro := euros 20000 } (euros 5550) = 842350 + 204000 := by decide
example :
    cuotaIntegraAutonomica { general := escalaGeneralEstatal }
      { general := euros 30000 } (euros 5550) = 305550 := by decide
example : cuotaIntegraAutonomica {} {} (euros 5550) = 0 := by decide

/-- [LIRPF 73] La cuota íntegra autonómica es exactamente la suma de las cuotas de las dos bases. -/
theorem cuotaIntegraAutonomica_suma (e : EscalasAutonomicas) (bl : BasesLiquidables)
    (minimoAutonomico : Centimos) :
    cuotaIntegraAutonomica e bl minimoAutonomico =
      cuotaEscala e.general bl.general (minimoEnGeneral minimoAutonomico bl.general)
        + cuotaEscala e.ahorro bl.ahorro (minimoEnAhorro minimoAutonomico bl.general bl.ahorro) := rfl

/-- [LIRPF DA32] Con base liquidable general de hasta 60.000 €, la cuota íntegra autonómica de un residente
en Ceuta o Melilla coincide con la cuota íntegra estatal del art. 62: la escala del art. 65 es la del
art. 63.1 sin el tramo del 24,50 % y la escala del ahorro es la misma en los dos gravámenes. -/
theorem ceutaYMelilla_cuotaAutonomica_eq_estatal (bl : BasesLiquidables) (minimo : Centimos)
    (h : bl.general ≤ euros 60000) :
    cuotaIntegraAutonomica escalasCeutaYMelilla bl minimo = cuotaIntegraEstatal bl minimo := by
  have hmin : minimoEnGeneral minimo bl.general ≤ euros 60000 :=
    Nat.le_trans (minimoEnGeneral_le_base minimo bl.general) h
  unfold cuotaIntegraAutonomica cuotaIntegraEstatal cuotaIntegraGeneralEstatal
    cuotaIntegraAhorroEstatal cuotaEscala escalasCeutaYMelilla
  rw [escalaGeneralResidentesExtranjero_igual_hasta_60000 bl.general h,
    escalaGeneralResidentesExtranjero_igual_hasta_60000 (minimoEnGeneral minimo bl.general) hmin,
    escalaAhorroAutonomica_eq_estatal]

/-! ## Cuota líquida autonómica (art. 77) -/

/-- [LIRPF 77.1.a)] La mitad del importe total de las deducciones de los apartados 2, 3, 4 y 5 del art. 68
que minora la cuota íntegra autonómica; el reparto del céntimo impar lo decide
`Criterios.centimoImparDeLaMitadAlEstado`. -/
def mitadDeduccionesAutonomica (x : Centimos) (c : Criterios := {}) : Centimos :=
  if c.centimoImparDeLaMitadAlEstado then x / 2 else (x + 1) / 2

/-- [LIRPF 67.1.a), LIRPF 77.1.a)] La mitad del importe total de esas deducciones que minora la cuota íntegra
estatal. -/
def mitadDeduccionesEstatal (x : Centimos) (c : Criterios := {}) : Centimos :=
  x - mitadDeduccionesAutonomica x c

/-- El céntimo impar de la mitad de un importe no puede rebasar ese importe: `(x + 1) / 2 ≤ x`. -/
theorem div2_succ_le (x : Centimos) : (x + 1) / 2 ≤ x := by
  cases x with
  | zero => decide
  | succ n =>
    have h : n + 1 + 1 ≤ 2 * (n + 1) := by omega
    exact Nat.div_le_of_le_mul h

/-- [LIRPF 67.1.a), LIRPF 77.1.a)] Las dos mitades de las deducciones de los apartados 2 a 5 del art. 68
reconstruyen su importe total: la comunidad autónoma resta la mitad que no resta el Estado. -/
theorem mitadDeducciones_suman (x : Centimos) (c : Criterios) :
    mitadDeduccionesEstatal x c + mitadDeduccionesAutonomica x c = x := by
  unfold mitadDeduccionesEstatal
  by_cases h : c.centimoImparDeLaMitadAlEstado
  · rw [show mitadDeduccionesAutonomica x c = x / 2 from by
        unfold mitadDeduccionesAutonomica; exact ite_eq_left h]
    exact Nat.sub_add_cancel (Nat.div_le_self x 2)
  · rw [show mitadDeduccionesAutonomica x c = (x + 1) / 2 from by
        unfold mitadDeduccionesAutonomica; exact ite_eq_right h]
    exact Nat.sub_add_cancel (div2_succ_le x)

/-- [LIRPF 77.1] Deducciones que disminuyen la cuota íntegra autonómica: la mitad de las deducciones de los
apartados 2, 3, 4 y 5 del art. 68 y las deducciones establecidas por la comunidad autónoma. -/
structure DeduccionesAutonomicas where
  /-- Importe total de las deducciones de los apartados 2, 3, 4 y 5 del art. 68. -/
  estatalesAp2a5 : Centimos := 0
  /-- Deducciones establecidas por la comunidad autónoma (art. 77.1.b). -/
  autonomicas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 77.1] Importe total que se resta de la cuota íntegra autonómica. -/
def DeduccionesAutonomicas.total (d : DeduccionesAutonomicas) (c : Criterios := {}) : Centimos :=
  mitadDeduccionesAutonomica d.estatalesAp2a5 c + d.autonomicas

/-- [LIRPF 77.1, LIRPF 77.2] Cuota líquida autonómica: la cuota íntegra autonómica minorada en la mitad de
las deducciones de los apartados 2 a 5 del art. 68 y en las deducciones autonómicas, sin que el resultado
pueda ser negativo. -/
def cuotaLiquidaAutonomica (cuotaIntegra : Centimos) (d : DeduccionesAutonomicas)
    (c : Criterios := {}) : Centimos :=
  cuotaIntegra - d.total c

example : cuotaLiquidaAutonomica 1046350
    { estatalesAp2a5 := euros 1000, autonomicas := euros 200 } = 976350 := by decide
example : cuotaLiquidaAutonomica 100 { estatalesAp2a5 := euros 1000 } = 0 := by decide
example : mitadDeduccionesAutonomica 5 = 2 := by decide
example : mitadDeduccionesEstatal 5 = 3 := by decide
example : mitadDeduccionesAutonomica 5 { centimoImparDeLaMitadAlEstado := false } = 3 := by decide
example : mitadDeduccionesAutonomica (euros 1000) = euros 500 := by decide
example : mitadDeduccionesEstatal (euros 1000) = euros 500 := by decide

/-- [LIRPF 77.2] La cuota líquida autonómica nunca supera la cuota íntegra autonómica. -/
theorem cuotaLiquidaAutonomica_le (ci : Centimos) (d : DeduccionesAutonomicas) (c : Criterios) :
    cuotaLiquidaAutonomica ci d c ≤ ci :=
  Nat.sub_le ci (d.total c)

/-- [LIRPF 77.2] La cuota líquida autonómica es cero exactamente cuando las deducciones alcanzan la cuota
íntegra autonómica: el resultado de la operación no puede ser negativo. -/
theorem cuotaLiquidaAutonomica_eq_cero_iff (ci : Centimos) (d : DeduccionesAutonomicas)
    (c : Criterios) :
    cuotaLiquidaAutonomica ci d c = 0 ↔ ci ≤ d.total c :=
  ⟨Nat.le_of_sub_eq_zero, Nat.sub_eq_zero_of_le⟩

/-- [LIRPF 77.1.a)] La deducción autonómica del art. 68.3 efectivamente resta la mitad de su importe:
1.000 € de donativos restan 500 € de la cuota líquida autonómica. -/
theorem mitadDeduccionesAutonomica_donativos :
    mitadDeduccionesAutonomica (euros 1000) = euros 500 := by decide

/-! ## Cuota diferencial (art. 79) -/

/-- [LIRPF 79] Cuota líquida total del Impuesto: la suma de las cuotas líquidas estatal y autonómica. -/
def cuotaLiquidaTotal (estatal autonomica : Centimos) : Centimos :=
  estatal + autonomica

/-- [LIRPF 79] Importes que minoran la cuota líquida total para obtener la cuota diferencial, en las letras
del precepto. -/
structure MinoracionesCuotaDiferencial where
  /-- Letra a): deducción por doble imposición internacional del art. 80. -/
  dobleImposicionInternacional : Centimos := 0
  /-- Letra b): deducción del art. 91.10. -/
  deduccionArt9110 : Centimos := 0
  /-- Letra b): deducción del art. 92.4. -/
  deduccionArt924 : Centimos := 0
  /-- Letra c): retenciones del art. 99.11. -/
  retencionesArt9911 : Centimos := 0
  /-- Letra d): retenciones e ingresos a cuenta del art. 99.8 por cambio de residencia. -/
  retencionesPorCambioDeResidencia : Centimos := 0
  /-- Letra d): cuotas satisfechas del Impuesto sobre la Renta de no Residentes devengadas en el período en
  que se produce el cambio de residencia. -/
  cuotasIRNRCambioDeResidencia : Centimos := 0
  /-- Letra e): retenciones e ingresos a cuenta. -/
  retencionesEIngresosACuenta : Centimos := 0
  /-- Letra e): pagos fraccionados. -/
  pagosFraccionados : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 79] Suma de los importes que minoran la cuota líquida total. -/
def MinoracionesCuotaDiferencial.total (m : MinoracionesCuotaDiferencial) : Centimos :=
  m.dobleImposicionInternacional + m.deduccionArt9110 + m.deduccionArt924 + m.retencionesArt9911
    + m.retencionesPorCambioDeResidencia + m.cuotasIRNRCambioDeResidencia
    + m.retencionesEIngresosACuenta + m.pagosFraccionados

/-- [LIRPF 79] Cuota diferencial: el resultado de minorar la cuota líquida total del Impuesto en los importes
de las letras a) a e). Puede resultar negativa —y entonces procede la devolución—, porque el precepto no fija
un suelo a la operación. -/
def cuotaDiferencial (clt : Centimos) (m : MinoracionesCuotaDiferencial) : Saldo :=
  (clt : Saldo) - (m.total : Saldo)

/-- [LIRPF 79] Resultado a ingresar: la parte no negativa de la cuota diferencial. -/
def aIngresar (clt : Centimos) (m : MinoracionesCuotaDiferencial) : Centimos :=
  clt - m.total

/-- [LIRPF 79] Resultado a devolver: el exceso de las minoraciones sobre la cuota líquida total. -/
def aDevolver (clt : Centimos) (m : MinoracionesCuotaDiferencial) : Centimos :=
  m.total - clt

/-- La cuota diferencial es negativa exactamente cuando los importes satisfechos exceden la cuota líquida
total (comparación entre el saldo con signo y el importe en céntimos). -/
theorem int_sub_neg_iff_lt {a b : Nat} : ((a : Int) - (b : Int) < 0) ↔ a < b := by omega

/-- La cuota diferencial es nula exactamente cuando los importes satisfechos igualan la cuota líquida
total. -/
theorem int_sub_eq_zero_iff {a b : Nat} : ((a : Int) - (b : Int) = 0) ↔ a = b := by omega

example : cuotaLiquidaTotal (euros 10000) 976350 = 1976350 := by decide
example : cuotaDiferencial 1976350
    { dobleImposicionInternacional := euros 4000
    , retencionesEIngresosACuenta := euros 5000 } = 1076350 := by decide
example : cuotaDiferencial (euros 5000) { retencionesEIngresosACuenta := euros 6200 } =
    (-120000 : Saldo) := by decide
example : aIngresar (euros 5000) { retencionesEIngresosACuenta := euros 6200 } = 0 := by decide
example : aDevolver (euros 5000) { retencionesEIngresosACuenta := euros 6200 } = euros 1200 := by
  decide
example : MinoracionesCuotaDiferencial.total {} = 0 := by decide

/-- [LIRPF 79] La cuota diferencial es exactamente la cuota líquida total menos la suma de las letras a) a
e). -/
theorem cuotaDiferencial_total (clt : Centimos) (m : MinoracionesCuotaDiferencial) :
    cuotaDiferencial clt m = (clt : Saldo) - (m.total : Saldo) := rfl

/-- [LIRPF 79] La cuota diferencial es cero exactamente cuando las minoraciones igualan la cuota líquida
total. -/
theorem cuotaDiferencial_cero_iff (clt : Centimos) (m : MinoracionesCuotaDiferencial) :
    cuotaDiferencial clt m = 0 ↔ clt = m.total := by
  unfold cuotaDiferencial
  rw [int_sub_eq_zero_iff]

/-- [LIRPF 79] Cuando las minoraciones superan la cuota líquida total, el resultado a ingresar es cero y el
exceso se devuelve: las dos cantidades no pueden ser positivas a la vez. -/
theorem aIngresar_aDevolver_excluyentes (clt : Centimos) (m : MinoracionesCuotaDiferencial)
    (h : 0 < aIngresar clt m) : aDevolver clt m = 0 := by
  unfold aIngresar at h
  unfold aDevolver
  exact Nat.sub_eq_zero_of_le (Nat.le_of_lt (Nat.sub_pos_iff_lt.mp h))

/-- [LIRPF 79] Si las minoraciones no alcanzan la cuota líquida total, no hay nada que devolver. -/
theorem aDevolver_cero (clt : Centimos) (m : MinoracionesCuotaDiferencial)
    (h : m.total ≤ clt) : aDevolver clt m = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [LIRPF 79] La cuota diferencial es negativa exactamente cuando procede devolver: 5.000 € de cuota líquida
total con 6.200 € de retenciones arrojan 1.200 € a devolver. -/
theorem cuotaDiferencial_negativa_esDevolucion (clt : Centimos) (m : MinoracionesCuotaDiferencial)
    (h : clt < m.total) : cuotaDiferencial clt m < 0 := by
  unfold cuotaDiferencial
  rw [int_sub_neg_iff_lt]
  exact h

/-- [LIRPF 79] Si la cuota diferencial es positiva, el resultado a ingresar coincide con ella. -/
theorem cuotaDiferencial_positiva_esAIngresar (clt : Centimos) (m : MinoracionesCuotaDiferencial)
    (h : m.total ≤ clt) : cuotaDiferencial clt m = (aIngresar clt m : Saldo) := by
  unfold cuotaDiferencial aIngresar
  rw [Int.ofNat_sub h]

/-! ## Deducción por doble imposición internacional (art. 80) -/

/-- [LIRPF 80.1] Rentas obtenidas y gravadas en el extranjero, por clases de renta. -/
structure RentaGravadaEnElExtranjero where
  /-- Parte de base liquidable gravada en el extranjero. -/
  baseGravadaEnElExtranjero : Centimos := 0
  /-- Importe efectivo de lo satisfecho en el extranjero por un impuesto de naturaleza idéntica o análoga
  (art. 80.1.a). -/
  impuestoSatisfechoEnElExtranjero : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 80.2] Cuota líquida atribuida a una clase de renta: la parte de la cuota líquida total que
corresponde a la cuota íntegra de esa clase, en proporción a la cuota íntegra total, truncada al céntimo. Si
la cuota íntegra total es cero, no hay cuota que atribuir.

Interpretación: el art. 80.2 manda «diferenciar el tipo de gravamen que corresponda a las rentas generales y
del ahorro», pero no dice cómo se reparte entre las dos clases la cuota líquida total. Se adopta el reparto
con el que opera el Modelo 100: la cuota líquida de cada clase es la cuota líquida total multiplicada por el
cociente entre su cuota íntegra y la cuota íntegra total.
Caso: cuota líquida total de 7.330,25 € y cuotas íntegras general de 6.430,25 € y total de 8.830,25 €: la
clase general recibe 5.337,93 € y la del ahorro 1.992,31 €. Sin atribuir, cada clase partiría de los
7.330,25 € y el ejemplo del Manual daría 2.180 € de deducción en vez de 1.885,20 €.
Fuente: LIRPF art. 80.2 (BOE-A-2006-20764); Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por
doble imposición internacional», letras B.1 y B.2, de la sede electrónica de la AEAT
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c18-cuota-liquida-resultante-autoliquidacion/deducciones-cuota-liquida-total/deduccion-doble-imposicion-internacional/ejemplo-deduccion-doble-imposicion-internacional.html). -/
def cuotaLiquidaAtribuida (cuotaLiquidaTotal cuotaIntegraDeLaClase cuotaIntegraTotal : Centimos) :
    Centimos :=
  if cuotaIntegraTotal = 0 then 0 else cuotaLiquidaTotal * cuotaIntegraDeLaClase / cuotaIntegraTotal

/-- [LIRPF 80.2] Tipo medio efectivo de gravamen de una clase de renta: el resultado de dividir la cuota
líquida atribuida a esa clase por su base liquidable y multiplicarlo por 100, expresado en puntos básicos con
dos decimales y truncado.

Interpretación: el apartado 2 divide «la cuota líquida total» por «la base liquidable» sin decir de qué clase;
en la lectura por clases de renta que adopta `Criterios.tipoMedioDeDobleImposicionPorClaseDeRenta` se toma la
base liquidable de la propia clase, que es la que el Manual emplea para la general (31.200 €) y para el ahorro
(12.000 €).
Caso: con la base del ahorro (12.000 €) el tipo del ejemplo del Manual es el 16,60 %; con la base general
(31.200 €), el 6,38 %.
Fuente: LIRPF art. 80.2 (BOE-A-2006-20764): «multiplicar por 100 el cociente obtenido de dividir la cuota
líquida total por la base liquidable»; Manual práctico de Renta 2025, cap. 18, «Ejemplo: Deducción por doble
imposición internacional», letras B.1 y B.2. -/
def tipoMedioEfectivoDeLaClase (cuotaLiquidaTotal cuotaIntegraDeLaClase cuotaIntegraTotal
    baseLiquidableDeLaClase : Centimos) : PuntosBasicos :=
  tipoMedio (cuotaLiquidaAtribuida cuotaLiquidaTotal cuotaIntegraDeLaClase cuotaIntegraTotal)
    baseLiquidableDeLaClase

/-- [LIRPF 80.2] Tipo medio efectivo de gravamen sobre el conjunto de la base liquidable: la cuota líquida
total dividida por la base liquidable total. Es la lectura alternativa de
`Criterios.tipoMedioDeDobleImposicionPorClaseDeRenta`; la lectura adoptada atribuye antes a cada clase su
parte de la cuota líquida (`tipoMedioEfectivoDeLaClase`). -/
def tipoMedioEfectivoDelConjunto (cuotaLiquidaTotal baseLiquidableTotal : Centimos) : PuntosBasicos :=
  tipoMedio cuotaLiquidaTotal baseLiquidableTotal

/-- [LIRPF 80.1.b), LIRPF 80.2] Límite de la deducción por doble imposición internacional de una clase de
renta: el tipo medio efectivo atribuido a esa clase aplicado a la parte de base liquidable de esa clase
gravada en el extranjero. -/
def limiteDobleImposicion (r : RentaGravadaEnElExtranjero) (cuotaLiquidaTotal cuotaIntegraDeLaClase
    cuotaIntegraTotal baseLiquidableDeLaClase : Centimos) : Centimos :=
  aplicarPB r.baseGravadaEnElExtranjero
    (tipoMedioEfectivoDeLaClase cuotaLiquidaTotal cuotaIntegraDeLaClase cuotaIntegraTotal
      baseLiquidableDeLaClase)

/-- [LIRPF 80.1.b), LIRPF 80.2] Límite de la deducción en la lectura del conjunto: el tipo medio efectivo de
toda la base liquidable aplicado a la parte de base liquidable gravada en el extranjero. -/
def limiteDobleImposicionDelConjunto (r : RentaGravadaEnElExtranjero) (cuotaLiquidaTotal
    baseLiquidableTotal : Centimos) : Centimos :=
  aplicarPB r.baseGravadaEnElExtranjero
    (tipoMedioEfectivoDelConjunto cuotaLiquidaTotal baseLiquidableTotal)

/-- [LIRPF 80.1] Deducción por doble imposición internacional de una clase de renta: la menor de las dos
cantidades de las letras a) y b), con el límite del tipo medio efectivo atribuido a esa clase. -/
def deduccionDobleImposicion (r : RentaGravadaEnElExtranjero) (cuotaLiquidaTotal cuotaIntegraDeLaClase
    cuotaIntegraTotal baseLiquidableDeLaClase : Centimos) : Centimos :=
  minCentimos r.impuestoSatisfechoEnElExtranjero
    (limiteDobleImposicion r cuotaLiquidaTotal cuotaIntegraDeLaClase cuotaIntegraTotal
      baseLiquidableDeLaClase)

/-- [LIRPF 80.1] Deducción por doble imposición internacional de una clase de renta en la lectura del
conjunto: la menor de las dos cantidades de las letras a) y b) con el tipo medio único. -/
def deduccionDobleImposicionDelConjunto (r : RentaGravadaEnElExtranjero) (cuotaLiquidaTotal
    baseLiquidableTotal : Centimos) : Centimos :=
  minCentimos r.impuestoSatisfechoEnElExtranjero
    (limiteDobleImposicionDelConjunto r cuotaLiquidaTotal baseLiquidableTotal)

/-- [LIRPF 80.1, LIRPF 80.2] Rentas gravadas en el extranjero por clases de renta, general y del ahorro. -/
structure DobleImposicion where
  /-- Rentas generales gravadas en el extranjero. -/
  general : RentaGravadaEnElExtranjero := {}
  /-- Rentas del ahorro gravadas en el extranjero. -/
  ahorro : RentaGravadaEnElExtranjero := {}
  deriving Repr, DecidableEq

/-- [LIRPF 80.1, LIRPF 80.2] Deducción por doble imposición internacional: con el criterio
`tipoMedioDeDobleImposicionPorClaseDeRenta` se atribuye a cada clase de renta (general y del ahorro) su parte
de la cuota líquida total en proporción a su cuota íntegra y se aplica el tipo medio efectivo de esa clase a
su parte de base liquidable gravada en el extranjero; en otro caso se aplica un tipo medio único al conjunto.
Las cuotas íntegras de las clases se suman para obtener la cuota íntegra total con la que se reparte. -/
def deduccionDobleImposicionInternacional (d : DobleImposicion) (cuotaIntegraGeneral cuotaIntegraAhorro
    cuotaLiquidaTotal baseGeneral baseAhorro : Centimos) (c : Criterios := {}) : Centimos :=
  if c.tipoMedioDeDobleImposicionPorClaseDeRenta then
    let cuotaIntegraTotal := cuotaIntegraGeneral + cuotaIntegraAhorro
    deduccionDobleImposicion d.general cuotaLiquidaTotal cuotaIntegraGeneral cuotaIntegraTotal baseGeneral
      + deduccionDobleImposicion d.ahorro cuotaLiquidaTotal cuotaIntegraAhorro cuotaIntegraTotal baseAhorro
  else
    deduccionDobleImposicionDelConjunto
      { baseGravadaEnElExtranjero :=
          d.general.baseGravadaEnElExtranjero + d.ahorro.baseGravadaEnElExtranjero
      , impuestoSatisfechoEnElExtranjero :=
          d.general.impuestoSatisfechoEnElExtranjero + d.ahorro.impuestoSatisfechoEnElExtranjero }
      cuotaLiquidaTotal (baseGeneral + baseAhorro)

/-- [LIRPF 80.3] Con rentas obtenidas a través de un establecimiento permanente se practica esta deducción y
en ningún caso la exención del art. 22 de la Ley del Impuesto sobre Sociedades. -/
def aplicaExencionArt22LIS (_conEstablecimientoPermanente : Bool) : Bool :=
  false

/-- [LIRPF 80.3] Con establecimiento permanente se practica la deducción del art. 80. -/
def aplicaDeduccionArt80 (_conEstablecimientoPermanente : Bool) : Bool :=
  true

/-- Caso del art. 80 con el impuesto extranjero por debajo del límite: 20.000 € de renta general gravada en
el extranjero y 4.000 € satisfechos allí. -/
def dobleImposicionGeneral : DobleImposicion :=
  { general := { baseGravadaEnElExtranjero := euros 20000
               , impuestoSatisfechoEnElExtranjero := euros 4000 } }

/-- Ejemplo del Manual práctico de Renta 2025: 5.200 € de base liquidable general y 6.000 € de base liquidable
del ahorro gravadas en el extranjero, con 1.100 € y 1.080 € satisfechos allí. -/
def dobleImposicionManual : DobleImposicion :=
  { general := { baseGravadaEnElExtranjero := euros 5200
               , impuestoSatisfechoEnElExtranjero := euros 1100 }
  , ahorro := { baseGravadaEnElExtranjero := euros 6000
              , impuestoSatisfechoEnElExtranjero := euros 1080 } }

/-- El reparto del art. 80.2 en el ejemplo del Manual: la clase general se lleva 5.337,93 € de los 7.330,25 €
de cuota líquida total y la del ahorro, 1.992,31 €; el truncamiento al céntimo deja un céntimo sin repartir. -/
example : cuotaLiquidaAtribuida 733025 643025 883025 = 533793 := by decide
example : cuotaLiquidaAtribuida 733025 240000 883025 = 199231 := by decide
example : cuotaLiquidaAtribuida (euros 1000) 0 0 = 0 := by decide

/-- Tipos medios del ejemplo del Manual: 17,10 % para la renta general y 16,60 % para la del ahorro, y
16,96 % para el conjunto. -/
example : tipoMedioEfectivoDeLaClase 733025 643025 883025 (euros 31200) = 1710 := by decide
example : tipoMedioEfectivoDeLaClase 733025 240000 883025 (euros 12000) = 1660 := by decide
example : tipoMedioEfectivoDelConjunto 733025 (euros 43200) = 1696 := by decide

/-- La base liquidable del denominador cambia el tipo: la misma cuota del ahorro sobre la base general da el
6,38 %, no el 16,60 %. -/
example : tipoMedioEfectivoDeLaClase 733025 240000 883025 (euros 31200) = 638 := by decide

/-- Límites de las letras B.3 a B.5 del ejemplo del Manual: 5.200 € × 17,10 % = 889,20 € y
6.000 € × 16,60 % = 996,00 €. -/
example : limiteDobleImposicion { baseGravadaEnElExtranjero := euros 5200 } 733025 643025 883025
    (euros 31200) = 88920 := by decide
example : limiteDobleImposicion { baseGravadaEnElExtranjero := euros 6000 } 733025 240000 883025
    (euros 12000) = 99600 := by decide

/-- En el ejemplo del Manual la deducción queda limitada por el tipo medio en las dos clases, porque el
impuesto satisfecho en el extranjero (1.100 € y 1.080 €) excede el límite (889,20 € y 996,00 €). -/
example : deduccionDobleImposicion
    { baseGravadaEnElExtranjero := euros 5200, impuestoSatisfechoEnElExtranjero := euros 1100 }
    733025 643025 883025 (euros 31200) = 88920 := by decide
example : deduccionDobleImposicion
    { baseGravadaEnElExtranjero := euros 6000, impuestoSatisfechoEnElExtranjero := euros 1080 }
    733025 240000 883025 (euros 12000) = 99600 := by decide

/-- Caso en que la deducción no queda limitada por el tipo medio: con una sola clase de renta y 19.763,50 € de
cuota líquida atribuida a la base general de 80.000 €, el tipo medio del art. 80.2 es el 24,70 % y el límite
(4.940 €) supera los 4.000 € satisfechos en el extranjero, que se deducen íntegramente. -/
example : tipoMedioEfectivoDeLaClase 1976350 1976350 1976350 (euros 80000) = 2470 := by decide
example : limiteDobleImposicion { baseGravadaEnElExtranjero := euros 20000 } 1976350 1976350 1976350
    (euros 80000) = euros 4940 := by decide
example : deduccionDobleImposicion
    { baseGravadaEnElExtranjero := euros 20000, impuestoSatisfechoEnElExtranjero := euros 4000 }
    1976350 1976350 1976350 (euros 80000) = euros 4000 := by decide

/-- La lectura del conjunto, con el tipo medio de toda la base liquidable, da los mismos importes cuando no hay
más que una clase de renta; con 1.000 € de cuota líquida sobre 100.000 € de base el tipo medio es el 1 %. -/
example : tipoMedioEfectivoDelConjunto 1976350 (euros 80000) = 2470 := by decide
example : tipoMedioEfectivoDelConjunto (euros 1000) (euros 100000) = 100 := by decide
example : limiteDobleImposicionDelConjunto { baseGravadaEnElExtranjero := euros 20000 } 1976350
    (euros 80000) = euros 4940 := by decide
example : deduccionDobleImposicionDelConjunto
    { baseGravadaEnElExtranjero := euros 20000, impuestoSatisfechoEnElExtranjero := euros 4000 }
    1976350 (euros 80000) = euros 4000 := by decide

/-- Caso en que el tipo medio corta la deducción: 20.000 € gravados en el extranjero sobre una base de
100.000 € con un tipo medio del 1 % dan un límite de 200 € frente a 3.000 € satisfechos allí. -/
example : deduccionDobleImposicion
    { baseGravadaEnElExtranjero := euros 20000, impuestoSatisfechoEnElExtranjero := euros 3000 }
    (euros 1000) (euros 1000) (euros 1000) (euros 100000) = euros 200 := by decide

/-- El total del ejemplo del Manual con las cifras brutas: 6.430,25 € y 2.400 € de cuota íntegra,
7.330,25 € de cuota líquida total y bases de 31.200 € y 12.000 € dan 1.885,20 €. -/
example : deduccionDobleImposicionInternacional dobleImposicionManual 643025 240000 733025 (euros 31200)
    (euros 12000) = 188520 := by decide
example : deduccionDobleImposicionInternacional dobleImposicionManual 643025 240000 733025 (euros 31200)
    (euros 12000) { tipoMedioDeDobleImposicionPorClaseDeRenta := false } = 189952 := by decide

/-- La ruta que el modelo ya no ofrece, como contraste: aplicar a cada clase el tipo medio de la cuota líquida
total sin atribuirla (23,49 % en la general y 61,08 % en el ahorro) da 1.100 € + 1.080 € = 2.180 €, 294,80 €
más que el resultado oficial del Manual. -/
example :
    minCentimos (euros 1100)
        (aplicarPB (euros 5200) (tipoMedioEfectivoDelConjunto 733025 (euros 31200)))
      + minCentimos (euros 1080)
        (aplicarPB (euros 6000) (tipoMedioEfectivoDelConjunto 733025 (euros 12000)))
      = euros 2180 := by decide
example : deduccionDobleImposicionInternacional dobleImposicionGeneral 1976350 0 1976350 (euros 80000) 0 =
    euros 4000 := by decide
example : deduccionDobleImposicionInternacional dobleImposicionGeneral 1976350 0 1976350 (euros 80000) 0
    { tipoMedioDeDobleImposicionPorClaseDeRenta := false } = euros 4000 := by decide
example : aplicaExencionArt22LIS true = false := by decide
example : aplicaDeduccionArt80 true = true := by decide

/-- La suma de los cocientes enteros de dos números por el mismo divisor no excede el cociente de la suma. -/
theorem div_add_div_le (a b n : Centimos) (h : 0 < n) : a / n + b / n ≤ (a + b) / n := by
  have hmul : (a / n + b / n) * n ≤ a + b := by
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a n) (Nat.div_mul_le_self b n)
  calc a / n + b / n = (a / n + b / n) * n / n := (Nat.mul_div_cancel _ h).symm
    _ ≤ (a + b) / n := Nat.div_le_div_right hmul

/-- [LIRPF 80.2] El reparto de la cuota líquida entre la clase general y la del ahorro nunca excede la cuota
líquida total: el truncamiento al céntimo de cada clase puede dejar céntimos sin repartir, pero no crea cuota.
Con 7.330,25 € de cuota líquida total y cuotas íntegras de 6.430,25 € y 2.400 €, las dos clases suman
7.330,24 € —un céntimo perdido— y en ningún caso 14.660,50 €. -/
theorem cuotaLiquidaAtribuida_suma (clt ciGeneral ciAhorro : Centimos)
    (h : 0 < ciGeneral + ciAhorro) :
    cuotaLiquidaAtribuida clt ciGeneral (ciGeneral + ciAhorro)
      + cuotaLiquidaAtribuida clt ciAhorro (ciGeneral + ciAhorro) ≤ clt := by
  have hdiv := div_add_div_le (clt * ciGeneral) (clt * ciAhorro) (ciGeneral + ciAhorro) h
  rw [← Nat.mul_add, Nat.mul_div_cancel _ h] at hdiv
  simp only [cuotaLiquidaAtribuida, Nat.ne_of_gt h, ↓reduceIte]
  exact hdiv

/-- [LIRPF 80.1] La deducción de una clase de renta nunca supera el importe efectivamente satisfecho en el
extranjero: es la menor de las dos cantidades. -/
theorem deduccionDobleImposicion_le_impuesto (r : RentaGravadaEnElExtranjero) (clt ciClase ciTotal
    base : Centimos) :
    deduccionDobleImposicion r clt ciClase ciTotal base ≤ r.impuestoSatisfechoEnElExtranjero := by
  unfold deduccionDobleImposicion minCentimos
  split
  · exact Nat.le_refl _
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- [LIRPF 80.1.b)] La deducción de una clase de renta nunca supera el límite del tipo medio efectivo
atribuido a esa clase aplicado a la base gravada en el extranjero. -/
theorem deduccionDobleImposicion_le_limite (r : RentaGravadaEnElExtranjero) (clt ciClase ciTotal
    base : Centimos) :
    deduccionDobleImposicion r clt ciClase ciTotal base
      ≤ limiteDobleImposicion r clt ciClase ciTotal base := by
  unfold deduccionDobleImposicion minCentimos
  split
  · rename_i h
    exact h
  · exact Nat.le_refl _

/-- [LIRPF 80.1] Si el impuesto satisfecho en el extranjero no excede el límite del tipo medio efectivo, se
deduce íntegramente. -/
theorem deduccionDobleImposicion_integra (r : RentaGravadaEnElExtranjero) (clt ciClase ciTotal
    base : Centimos)
    (h : r.impuestoSatisfechoEnElExtranjero ≤ limiteDobleImposicion r clt ciClase ciTotal base) :
    deduccionDobleImposicion r clt ciClase ciTotal base = r.impuestoSatisfechoEnElExtranjero := by
  unfold deduccionDobleImposicion minCentimos
  rw [ite_eq_left h]

/-- [LIRPF 80.1.b)] Si el impuesto satisfecho en el extranjero excede el límite, la deducción se corta en el
límite del tipo medio efectivo atribuido a la clase. -/
theorem deduccionDobleImposicion_limitada (r : RentaGravadaEnElExtranjero) (clt ciClase ciTotal
    base : Centimos)
    (h : limiteDobleImposicion r clt ciClase ciTotal base < r.impuestoSatisfechoEnElExtranjero) :
    deduccionDobleImposicion r clt ciClase ciTotal base
      = limiteDobleImposicion r clt ciClase ciTotal base := by
  unfold deduccionDobleImposicion minCentimos
  rw [ite_eq_right (Nat.not_le.mpr h)]

/-- [LIRPF 80.1] Sin impuesto satisfecho en el extranjero no hay nada que deducir. -/
theorem deduccionDobleImposicion_sinImpuesto (clt ciClase ciTotal base : Centimos)
    (r : RentaGravadaEnElExtranjero) (h : r.impuestoSatisfechoEnElExtranjero = 0) :
    deduccionDobleImposicion r clt ciClase ciTotal base = 0 := by
  unfold deduccionDobleImposicion minCentimos
  rw [h]
  exact ite_eq_left (Nat.zero_le _)

/-- [LIRPF 80.1] La deducción en la lectura del conjunto tampoco supera el impuesto satisfecho en el
extranjero: es la menor de las dos cantidades. -/
theorem deduccionDobleImposicionDelConjunto_le_impuesto (r : RentaGravadaEnElExtranjero)
    (clt base : Centimos) :
    deduccionDobleImposicionDelConjunto r clt base ≤ r.impuestoSatisfechoEnElExtranjero := by
  unfold deduccionDobleImposicionDelConjunto minCentimos
  split
  · exact Nat.le_refl _
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- [LIRPF 80.1] La deducción por doble imposición internacional nunca supera el impuesto efectivamente
satisfecho en el extranjero por las dos clases de renta juntas: con 1.100 € y 1.080 € satisfechos, no puede
pasar de 2.180 € sean cuales sean las cuotas. -/
theorem deduccionInternacional_le_impuestoTotal (d : DobleImposicion) (ciGeneral ciAhorro clt baseGeneral
    baseAhorro : Centimos) (c : Criterios) :
    deduccionDobleImposicionInternacional d ciGeneral ciAhorro clt baseGeneral baseAhorro c
      ≤ d.general.impuestoSatisfechoEnElExtranjero + d.ahorro.impuestoSatisfechoEnElExtranjero := by
  unfold deduccionDobleImposicionInternacional
  split
  · exact Nat.add_le_add (deduccionDobleImposicion_le_impuesto _ _ _ _ _)
      (deduccionDobleImposicion_le_impuesto _ _ _ _ _)
  · exact deduccionDobleImposicionDelConjunto_le_impuesto _ _ _

/-- [LIRPF 80.1.b), LIRPF 80.2] El ejemplo del Manual práctico de Renta 2025 da la deducción oficial partiendo
de las cifras brutas: 889,20 € por la renta general y 996,00 € por la del ahorro, 1.885,20 € en total. -/
theorem deduccionManual_resultadoOficial :
    deduccionDobleImposicionInternacional dobleImposicionManual 643025 240000 733025 (euros 31200)
      (euros 12000) = 188520 := by decide

/-- [LIRPF 80.1.b), LIRPF 80.2] En el ejemplo del Manual la atribución rebaja la deducción: con el tipo medio
único del conjunto el límite sería 11.200 € × 16,96 % = 1.899,52 €, mayor que los 1.885,20 € que resultan del
reparto, porque la base del ahorro está gravada en el extranjero en el 50 % de su importe y su tipo medio
(16,60 %) es menor que el del conjunto (16,97 %). En los dos casos la deducción queda por debajo de los
2.180 € satisfechos en el extranjero. -/
theorem atribucionReduceLaDeduccion :
    deduccionDobleImposicionInternacional dobleImposicionManual 643025 240000 733025 (euros 31200)
        (euros 12000)
      < deduccionDobleImposicionInternacional dobleImposicionManual 643025 240000 733025 (euros 31200)
          (euros 12000) { tipoMedioDeDobleImposicionPorClaseDeRenta := false } := by decide

/-- [LIRPF 80.3] Con establecimiento permanente la exención del art. 22 de la Ley del Impuesto sobre
Sociedades no resulta de aplicación en ningún caso. -/
theorem exencionArt22LIS_noAplica (b : Bool) : aplicaExencionArt22LIS b = false := rfl

/-- [LIRPF 80.3] Con establecimiento permanente se practica la deducción por doble imposición internacional
del art. 80, sin perjuicio de que la exención del art. 22 de la Ley del Impuesto sobre Sociedades no se
aplique. -/
theorem establecimientoPermanente_deduceSinExencion :
    aplicaDeduccionArt80 true = true ∧ aplicaExencionArt22LIS true = false := by decide

/-! ## Cierre del cálculo -/

/-- [LIRPF 62, LIRPF 73, LIRPF 77, LIRPF 79, LIRPF 80] Cuota diferencial de una liquidación completa: cuota
líquida total menos la deducción por doble imposición internacional del art. 80 y las demás minoraciones del
art. 79. La deducción se calcula con la misma cuota líquida total que minora el resultado y con las cuotas
íntegras de las dos clases de renta, que son las que fijan el reparto del art. 80.2. -/
def cuotaDiferencialConDobleImposicion (clt : Centimos) (m : MinoracionesCuotaDiferencial)
    (d : DobleImposicion) (cuotaIntegraGeneral cuotaIntegraAhorro baseGeneral baseAhorro : Centimos)
    (c : Criterios := {}) : Saldo :=
  cuotaDiferencial clt
    { m with
      dobleImposicionInternacional :=
        deduccionDobleImposicionInternacional d cuotaIntegraGeneral cuotaIntegraAhorro clt baseGeneral
          baseAhorro c }

/-- Liquidación de ejemplo: cuota líquida total de 19.763,50 € y base liquidable de 80.000 € toda ella de la
base general, con 20.000 € de renta general gravada en el extranjero y 4.000 € de impuesto satisfecho allí,
1.000 € de deducciones de los apartados 2 a 5 del art. 68, 200 € de deducciones autonómicas y 5.000 € de
retenciones e ingresos a cuenta. -/
def liquidacionDeEjemplo : Saldo :=
  cuotaDiferencialConDobleImposicion 1976350
    { retencionesEIngresosACuenta := euros 5000 } dobleImposicionGeneral 1976350 0 (euros 80000) 0

example : cuotaIntegraEstatal { general := euros 60000, ahorro := euros 20000 } (euros 5550) =
    842350 + 204000 := by decide
example : cuotaIntegraAutonomica escalasCeutaYMelilla
    { general := euros 60000, ahorro := euros 20000 } (euros 5550) = 842350 + 204000 := by decide
example : cuotaLiquidaAutonomica 1046350
    { estatalesAp2a5 := euros 1000, autonomicas := euros 200 } = 976350 := by decide
example : cuotaLiquidaTotal (euros 10000)
    (cuotaLiquidaAutonomica 1046350
      { estatalesAp2a5 := euros 1000, autonomicas := euros 200 }) = 1976350 := by decide
example : liquidacionDeEjemplo = 1076350 := by decide

/-- [LIRPF 62, LIRPF 73] La cuota íntegra estatal y la autonómica tienen la misma estructura: dos escalas
aplicadas a las bases general y del ahorro con la minoración de la parte del mínimo que corresponde a cada
base. -/
theorem cuotasIntegras_mismaEstructura (bl : BasesLiquidables) (minimo minimoAutonomico : Centimos)
    (e : EscalasAutonomicas) :
    cuotaIntegraEstatal bl minimo + cuotaIntegraAutonomica e bl minimoAutonomico =
      (cuotaEscala escalaGeneralEstatal bl.general (minimoEnGeneral minimo bl.general)
        + cuotaEscala escalaAhorroEstatal bl.ahorro (minimoEnAhorro minimo bl.general bl.ahorro))
      + (cuotaEscala e.general bl.general (minimoEnGeneral minimoAutonomico bl.general)
        + cuotaEscala e.ahorro bl.ahorro (minimoEnAhorro minimoAutonomico bl.general bl.ahorro)) := rfl

/-- [LIRPF 79] Sin minoraciones, la cuota diferencial es exactamente la cuota líquida total: todo lo
liquidado se ingresa. -/
theorem cuotaDiferencial_sinMinoraciones (clt : Centimos) :
    cuotaDiferencial clt {} = (clt : Saldo) := by
  unfold cuotaDiferencial MinoracionesCuotaDiferencial.total
  simp

/-- [LIRPF 79.a), LIRPF 80.1] La deducción por doble imposición internacional entra en la cuota diferencial por
la letra a) del art. 79 y minora el resultado a ingresar en su importe: con una cuota líquida total de
19.763,50 €, 4.000 € de deducción por doble imposición y 5.000 € de retenciones, el resultado a ingresar
baja de 14.763,50 € a 10.763,50 €. -/
theorem deduccionDobleImposicion_minoraElResultado :
    aIngresar 1976350 { retencionesEIngresosACuenta := euros 5000 } = 1476350
      ∧ aIngresar 1976350
          { dobleImposicionInternacional := euros 4000
          , retencionesEIngresosACuenta := euros 5000 } = 1076350 := by decide

end LeyEspanola.IRPF.CuotaYEscalas
