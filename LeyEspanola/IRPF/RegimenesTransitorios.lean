import LeyEspanola.IRPF.Tipos

/-!
# Regímenes transitorios de la LIRPF: disposiciones transitorias 2.ª, 9.ª, 12.ª y 22.ª

Formaliza, sobre el texto consolidado de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la
Renta de las Personas Físicas (`fuentes/es/BOE-A-2006-20764.md`, última actualización 25/11/2026,
vigente a 1 de enero de 2027), los cuatro regímenes transitorios que la ley dedica a las rentas
generadas antes de las reformas de 1999, 2007 y 2012:

* [LIRPF DT2] el régimen transitorio de las mutualidades de previsión social: qué prestaciones se
  integran en la base imponible como rendimientos del trabajo (apartado 1), en qué medida —el exceso
  sobre las aportaciones que no pudieron minorar la base y por tanto ya tributaron— (apartado 2) y la
  regla del 75 por ciento cuando no se acredita la cuantía de esas aportaciones (apartado 3);
* [LIRPF DT9] los coeficientes de abatimiento de las ganancias patrimoniales de elementos adquiridos
  antes del 31 de diciembre de 1994: el reparto de la ganancia por días con el corte del 20 de enero
  de 2006 (regla 1.ª), el período de permanencia anterior a 31-12-1996 redondeado por exceso y su
  herencia en derechos de suscripción y mejoras (letra a), la acumulación de las transmisiones
  anteriores desde el 1 de enero de 2015 (letra b), los coeficientes del 11,11, 25 y 14,28 por ciento
  por cada año de permanencia que exceda de dos (letra c), la no sujeción por permanencia superior a
  diez, cinco y ocho años, el límite de 400.000 euros (letras c, d y e), la regla especial de los
  valores admitidos a negociación y de las instituciones de inversión colectiva con el valor del
  Impuesto sobre el Patrimonio de 2005 (regla 2.ª), el reparto del valor de enajenación por
  componentes cuando hay mejoras (regla 3.ª) y la desafectación con más de tres años de antelación
  (apartado 2);
* [LIRPF DT12] el régimen transitorio de los planes de pensiones, mutualidades de previsión social y
  planes de previsión asegurados: la reducción del art. 17 del texto refundido vigente a 31 de
  diciembre de 2006 para las contingencias anteriores al 1 de enero de 2007 (apartado 1) y para la
  parte de aportaciones anteriores al 1 de enero de 2007 de las contingencias posteriores (apartado
  2), la inaplicación del límite del art. 52.1.a) a las cantidades pendientes de reducción (apartado
  3) y la ventana temporal de ejercicios en que cabe aplicarlo (apartado 4);
* [LIRPF DT22] las indemnizaciones por despido exentas: los despidos producidos entre la entrada en
  vigor del Real Decreto-ley 3/2012 y la de la Ley 3/2012 (apartado 1), las indemnizaciones de los
  expedientes de regulación de empleo aprobados desde el 8 de marzo de 2009 con 45 días de salario
  por año de servicio y 42 mensualidades (apartado 2) y la inaplicación del límite de 180.000 euros
  del último párrafo del art. 7.e) (apartado 3).

Todas las fechas y cuantías que figuran en el código están tomadas literalmente del texto
consolidado; las que la disposición remite a otra norma y esta no fija en su texto se reciben como
parámetro y se documentan.

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, con división entera
  truncada, como el resto de `LeyEspanola/IRPF/`.
  Caso: una parte de ganancia anterior al 20 de enero de 2006 de 3,33 € (333 céntimos) reducida en el
  11,11 por ciento da 36 céntimos y no 37; la diferencia de un céntimo no alcanza ninguno de los
  umbrales de años ni el límite de 400.000 euros, que se comprueban sobre importes sin redondeo.
  Fuente: `LeyEspanola/IRPF/Tipos.lean`, que documenta la convención con el art. 11 de la Ley 46/1998,
  de 17 de diciembre, sobre introducción del euro (redondeo al céntimo más próximo); BOE-A-2006-20764,
  DT 9.ª, apartados 1 y 2, que no fija regla de redondeo de los coeficientes.
* Los días de permanencia que la regla 1.ª de la DT 9.ª prorratea se reciben como dos números —días
  hasta el 19 de enero de 2006, ambos inclusive, y días totales de permanencia— en lugar de
  calcularse de las fechas: el reparto es una proporción y el cómputo de días entre dos fechas
  depende del calendario (años bisiestos), no del precepto.
  Caso: 2.000 días anteriores al 20 de enero de 2006 sobre 5.000 días de permanencia dan el 40 por
  ciento de la ganancia; con 1.000 sobre 5.000, el 20 por ciento.
  Fuente: BOE-A-2006-20764, DT 9.ª, regla 1.ª, párrafo segundo: «el número de días transcurridos entre
  la fecha de adquisición y el 19 de enero de 2006, ambos inclusive, respecto del número total de
  días que hubiera permanecido en el patrimonio del contribuyente».
* La delimitación material de las clases de elemento patrimonial de la DT 9.ª —qué es un «valor de
  las entidades comprendidas en el artículo 108 de la Ley 24/1988, de 28 de julio, del Mercado de
  Valores» y qué una «acción admitida a negociación en alguno de los mercados secundarios oficiales
  de valores definidos en la Directiva 2004/39/CE»— se recibe como dato del contribuyente
  (`ClaseElemento`), porque remite a normas que no están en `fuentes/`.
  Caso: unas acciones de sociedad inmobiliaria no cotizada se clasifican como `resto` (14,28 por ciento)
  y no como `inmueble` (11,11 por ciento): con ocho años de permanencia a 31-12-1996 la reducción pasa
  del 66,66 al 85,68 por ciento, y con once años ambas clases llegan a la no sujeción (las restantes ya
  con nueve).
  Fuente: BOE-A-2006-20764, DT 9.ª, regla 1.ª, letra c), números 1.º, 2.º y 3.º, que remiten a la
  Ley 24/1988, de 28 de julio, del Mercado de Valores, y a la Directiva 2004/39/CE.
* El último día de la ventana de la DT 22.ª.1 —la entrada en vigor de la Ley 3/2012, de 6 de julio—
  se recibe como parámetro de la ventana (`ventanaDelApartado1`): el texto consolidado no lo escribe y
  remite a la entrada en vigor de esa ley.
  Caso: con la ventana cerrada el 8 de julio de 2012, un despido del 1 de marzo de 2012 está dentro y
  uno del 11 de febrero de 2012, víspera de la entrada en vigor del Real Decreto-ley 3/2012, queda
  fuera.
  Fuente: BOE-A-2006-20764, DT 22.ª, apartado 1: «desde la entrada en vigor del Real Decreto-ley
  3/2012, de 10 de febrero ... y hasta el día de la entrada en vigor de la Ley, de medidas urgentes
  para la reforma del mercado laboral», sin fecha.
* El importe de la «mensualidad» de la DT 22.ª.2 se recibe como dato (`mensualidad`): el precepto
  limita el número de mensualidades, no la forma de calcular su importe.
  Caso: un salario diario de 60 € y una mensualidad de 1.800 € con 20 años de servicio dan 45 × 20 =
  900 días (54.000 €), por debajo de las 42 mensualidades (75.600 €), de modo que el tope que opera es
  el de los días.
  Fuente: BOE-A-2006-20764, DT 22.ª, apartado 2: «cuarenta y cinco días de salario, por año de
  servicio, prorrateándose por meses los periodos de tiempo inferiores a un año hasta un máximo de
  cuarenta y dos mensualidades».
* La reducción del art. 17 del texto refundido de 2004 exigía además «que hayan transcurrido más de
  dos años desde la primera aportación»; el módulo no recibe la fecha de la primera aportación y
  aplica la reducción a toda prestación en forma de capital que entre en el régimen transitorio.
  Caso: una prestación en forma de capital por una contingencia de 2005 con primera aportación de 2004
  se reduce en el 40 por ciento, igual que si la aportación fuera de 2006.
  Fuente: art. 17.2.b) del texto refundido aprobado por el Real Decreto Legislativo 3/2004
  (BOE-A-2004-4347), transcrito en la primera entrada de `Interpretaciones`, y LIRPF DT 12.ª.1 y
  DT 12.ª.2, que remiten a él «en su caso».

Interpretaciones:
* La DT 12.ª remite a «la reducción prevista en el artículo 17 del texto refundido ... vigente a 31 de
  diciembre de 2006» sin reproducir su cuantía ni sus requisitos: el 40 por ciento y la exigencia de
  percibir la prestación en forma de capital están en el art. 17.2.b) de ese texto refundido, que no
  está en `fuentes/` y se ha comprobado en el BOE. El porcentaje se recibe como parámetro
  (`porcentaje`), con el 40 por ciento como valor del régimen anterior, y la reducción se aplica solo a
  las prestaciones percibidas en forma de capital.
  Caso: 100.000 € de prestación en forma de capital correspondientes a aportaciones de 2005 se reducen
  en 40.000 €; percibidos como renta vitalicia, la reducción es cero aunque la contingencia sea de
  2005.
  Fuente: art. 17.2.b) del texto refundido aprobado por el Real Decreto Legislativo 3/2004, de 5 de
  marzo (BOE-A-2004-4347, https://www.boe.es/buscar/act.php?id=BOE-A-2004-4347&tn=1): «El 40 por ciento
  de reducción en el caso de las prestaciones establecidas en el artículo 16.2.a) de esta ley,
  excluidas las previstas en el apartado 5.o, que se perciban en forma de capital, siempre que hayan
  transcurrido más de dos años desde la primera aportación»; y BOE-A-2006-20764, exposición de motivos
  IV («se elimina la reducción del 40 por ciento anteriormente vigente para las retiradas del sistema
  del capital acumulado en forma de pago único»), en relación con la DT 12.ª, apartados 1 y 2, y su
  inciso «en su caso».

No formalizado:
* [LIRPF DT9.1.1.a] no formalizado en su párrafo sobre los derechos de suscripción en cuanto al
  régimen registral de la transmisión parcial: el texto resuelve el orden de imputación (los
  transmitidos son los de los valores adquiridos en primer lugar) y eso sí se formaliza, pero la
  identificación registral de qué derechos concretos se transmiten es una cuestión de hecho.
* [LIRPF DT22.1] no formalizado el «acto de conciliación» como hito procedimental: se modela como
  límite temporal del reconocimiento empresarial (`reconocimientoEmpresarial`), porque su
  celebración y su fecha dependen de la Ley 36/2011, reguladora de la jurisdicción social, que no
  está en `fuentes/`.
-/

namespace LeyEspanola.IRPF.RegimenesTransitorios

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- DT 9.ª.1, regla 1.ª: la letra c) exige que la suma del valor de transmisión y de la cuantía de
  la letra b) sea «inferior a 400.000 euros» y la letra d) que sea «superior»; el caso de una suma
  exactamente igual a 400.000 euros no está previsto. `true` = se aplica la letra c) y la parte
  anterior a 2006 se reduce entera, porque no hay exceso sobre el límite (lectura adoptada);
  `false` = no se practica reducción alguna, porque ninguna de las dos letras lo autoriza.
  Caso: una ganancia anterior al 20 de enero de 2006 de 100.000 € de un inmueble con 15 años de
  permanencia a 31-12-1996, un valor de transmisión de 300.000 € y 100.000 € ya consumidos en
  transmisiones desde 2015 (suma exacta de 400.000 €): con `true` la parte queda no sujeta y no se
  integra nada; con `false` se integra la totalidad de los 100.000 €.
  Fuente: BOE-A-2006-20764, DT 9.ª, regla 1.ª, letras c) («cuando sea inferior a 400.000 euros la
  suma del valor de transmisión del elemento patrimonial y la cuantía a que se refiere la letra b)
  anterior») y d) («cuando sea superior a 400.000 euros la suma ... pero el resultado de lo dispuesto
  en la letra b) anterior sea inferior a 400.000 euros»). -/
  sumaExactaDeCuatrocientosMilSeReduceEntera : Bool := true
  /-- DT 22.ª.1: los despidos comprendidos son los producidos «desde la entrada en vigor del Real
  Decreto-ley 3/2012 ... y hasta el día de la entrada en vigor de la Ley, de medidas urgentes para la
  reforma del mercado laboral». `false` = el último día queda fuera del régimen, porque desde esa
  fecha rige ya la Ley 3/2012 (lectura adoptada); `true` = el día de la entrada en vigor se incluye.
  Caso: un despido comunicado el mismo día de la entrada en vigor de la Ley 3/2012 con reconocimiento
  de improcedencia: con `false` queda fuera de la DT 22.ª.1 y solo cabe el art. 7.e); con `true`, se
  le aplica la exención de la DT 22.ª.1.
  Fuente: BOE-A-2006-20764, DT 22.ª, apartado 1, y nota de la disposición final 11.2 de la Ley 3/2012,
  de 6 de julio, que lo añade «con efectos desde el 12 de febrero de 2012». -/
  ventanaDeLaDT22IncluyeElUltimoDia : Bool := false

/-! ## Utilidades de fechas y de importes

Vocabulario común a las cuatro disposiciones: años completos entre dos fechas, el redondeo por exceso
que la DT 9.ª exige, el desplazamiento de una fecha en años y las cotas de los importes. -/

/-- Años completos transcurridos de `a` a `b`; cero si `b` es anterior a `a`. -/
def aniosTranscurridos (a b : Fecha) : Nat :=
  if b.anio < a.anio then 0
  else if a.mes < b.mes || (a.mes == b.mes && a.dia ≤ b.dia) then b.anio - a.anio
  else b.anio - a.anio - 1

/-- ¿Coinciden el mes y el día de dos fechas? -/
def mismoMesYDia (a b : Fecha) : Bool :=
  a.mes == b.mes && a.dia == b.dia

/-- [LIRPF DT9.1.1.a)] Años entre `a` y `b` redondeados por exceso: los años completos y uno más
salvo que `b` caiga en el aniversario exacto de `a`. -/
def aniosRedondeadosPorExceso (a b : Fecha) : Nat :=
  if b.anio < a.anio then 0
  else if mismoMesYDia a b then b.anio - a.anio
  else b.anio - a.anio + 1

/-- La fecha `f` desplazada `n` años, con el mismo mes y día. -/
def masAnios (f : Fecha) (n : Nat) : Fecha := ⟨f.anio + n, f.mes, f.dia⟩

/-- Mínimo de dos importes: nunca supera al primero. -/
theorem minCentimos_cotaIzquierda (a b : Centimos) : minCentimos a b ≤ a := by
  unfold minCentimos
  split
  · exact Nat.le_refl a
  · rename_i h
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-- Mínimo de dos importes: nunca supera al segundo. -/
theorem minCentimos_cotaDerecha (a b : Centimos) : minCentimos a b ≤ b := by
  unfold minCentimos
  split
  · assumption
  · exact Nat.le_refl b

/-- El mínimo con cero es cero. -/
theorem minCentimos_ceroDerecha (a : Centimos) : minCentimos a 0 = 0 := by
  unfold minCentimos
  split
  · rename_i h
    exact Nat.le_zero.mp h
  · rfl

/-- Una parte alícuota `parte * b / c` no supera `parte` cuando el numerador de la fracción no supera
el denominador. Es la cota que hace falta para la letra d) de la regla 1.ª de la DT 9.ª. -/
theorem parte_alicuota_cota (parte b c : Nat) (h : b ≤ c) (hc : 0 < c) : parte * b / c ≤ parte :=
  calc parte * b / c ≤ parte * c / c := Nat.div_le_div_right (Nat.mul_le_mul_left parte h)
    _ = parte := Nat.mul_div_left parte hc

/-! ## DT 2.ª. Mutualidades de previsión social -/

/-- Clase de prestación percibida de la mutualidad de previsión social. -/
inductive ClaseDePrestacion where
  /-- Prestación por jubilación. -/
  | jubilacion
  /-- Prestación por invalidez. -/
  | invalidez
  /-- Cualquier otra prestación de la mutualidad. -/
  | otra
  deriving Repr, DecidableEq

/-- Grado en que las aportaciones anteriores a 1999 minoraron la base imponible. -/
inductive MinoracionEnBase where
  /-- Ninguna aportación pudo reducir o minorar la base: todas tributaron al aportarse. -/
  | ninguna
  /-- Al menos una parte de las aportaciones minoró la base imponible. -/
  | alMenosEnParte
  deriving Repr, DecidableEq

/-- [LIRPF DT2.1] Contrato de seguro concertado con una mutualidad de previsión social y datos de sus
aportaciones. -/
structure ContratoConMutualidad where
  /-- El contrato se concertó con una mutualidad de previsión social. -/
  conMutualidadDePrevisionSocial : Bool
  /-- Clase de la prestación percibida. -/
  clase : ClaseDePrestacion
  /-- Las aportaciones se realizaron con anterioridad al 1 de enero de 1999. -/
  aportacionesAnterioresA1999 : Bool
  /-- Grado en que esas aportaciones minoraron la base imponible. -/
  minoracion : MinoracionEnBase
  /-- [LIRPF DT2.3] Puede acreditarse la cuantía de las aportaciones que no pudieron minorar la
  base. -/
  acreditaLaCuantia : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DT2.1] ¿La prestación debe integrarse en la base imponible en concepto de rendimientos del
trabajo? Exige contrato con mutualidad, prestación por jubilación o invalidez, aportaciones anteriores
a 1-1-1999 y que estas hayan minorado la base al menos en parte. -/
def sujetaAIntegracion (m : ContratoConMutualidad) : Bool :=
  m.conMutualidadDePrevisionSocial && (m.clase == ClaseDePrestacion.jubilacion ||
    m.clase == ClaseDePrestacion.invalidez) && m.aportacionesAnterioresA1999 &&
    m.minoracion == MinoracionEnBase.alMenosEnParte

/-- [LIRPF DT2.1] La prestación se integra en la base imponible como rendimiento del trabajo. -/
def SujetaAIntegracion (m : ContratoConMutualidad) : Prop := sujetaAIntegracion m = true

instance (m : ContratoConMutualidad) : Decidable (SujetaAIntegracion m) :=
  inferInstanceAs (Decidable (sujetaAIntegracion m = true))

/-- [LIRPF DT2.1] Una prestación por jubilación de un mutualista con aportaciones anteriores a 1999
que minoraron la base al menos en parte se integra. -/
example : SujetaAIntegracion
    { conMutualidadDePrevisionSocial := true, clase := .jubilacion, aportacionesAnterioresA1999 := true,
      minoracion := .alMenosEnParte, acreditaLaCuantia := true } := by decide

/-- [LIRPF DT2.1] Una prestación por jubilación de aportaciones que nunca minoraron la base no se
integra: ya tributaron al aportarse. -/
example : ¬ SujetaAIntegracion
    { conMutualidadDePrevisionSocial := true, clase := .jubilacion, aportacionesAnterioresA1999 := true,
      minoracion := .ninguna, acreditaLaCuantia := true } := by decide

/-- [LIRPF DT2.1] Las aportaciones posteriores a 1998 quedan fuera del régimen transitorio. -/
example : ¬ SujetaAIntegracion
    { conMutualidadDePrevisionSocial := true, clase := .invalidez, aportacionesAnterioresA1999 := false,
      minoracion := .alMenosEnParte, acreditaLaCuantia := true } := by decide

/-- [LIRPF DT2.1] Las prestaciones distintas de jubilación e invalidez no se integran por esta
disposición. -/
example : ¬ SujetaAIntegracion
    { conMutualidadDePrevisionSocial := true, clase := .otra, aportacionesAnterioresA1999 := true,
      minoracion := .alMenosEnParte, acreditaLaCuantia := true } := by decide

/-- [LIRPF DT2.1] Sin mutualidad de previsión social no hay régimen transitorio, aunque la prestación
sea por jubilación. -/
example : ¬ SujetaAIntegracion
    { conMutualidadDePrevisionSocial := false, clase := .jubilacion, aportacionesAnterioresA1999 := true,
      minoracion := .alMenosEnParte, acreditaLaCuantia := true } := by decide

/-- [LIRPF DT2.1] La integración exige las cuatro condiciones a la vez. -/
theorem sujetaAIntegracion_iff (m : ContratoConMutualidad) :
    SujetaAIntegracion m ↔
      m.conMutualidadDePrevisionSocial = true ∧
      (m.clase = ClaseDePrestacion.jubilacion ∨ m.clase = ClaseDePrestacion.invalidez) ∧
      m.aportacionesAnterioresA1999 = true ∧ m.minoracion = MinoracionEnBase.alMenosEnParte := by
  unfold SujetaAIntegracion sujetaAIntegracion
  cases m with
  | mk con clase ap min acr =>
    cases con <;> cases clase <;> cases ap <;> cases min <;> simp

/-- [LIRPF DT2.2] [LIRPF DT2.3] Cuantía que se integra en la base imponible como rendimiento del
trabajo. Sin sujeción, cero. Con la cuantía de las aportaciones no minoradas acreditada, el exceso de
la prestación sobre esas aportaciones. Sin acreditarla, el 75 por ciento de la prestación percibida. -/
def importeAIntegrar (m : ContratoConMutualidad) (prestacion aportacionesQueYaTributaron : Centimos) :
    Centimos :=
  if !sujetaAIntegracion m then 0
  else if m.acreditaLaCuantia then restarSinNegativo prestacion aportacionesQueYaTributaron
  else aplicarPorcentaje prestacion 75

/-- [LIRPF DT2.2] Una prestación de 30.000 € con 12.000 € de aportaciones que ya tributaron integra
18.000 €. -/
example : importeAIntegrar
    { conMutualidadDePrevisionSocial := true, clase := .jubilacion, aportacionesAnterioresA1999 := true,
      minoracion := .alMenosEnParte, acreditaLaCuantia := true } (euros 30000) (euros 12000) =
    euros 18000 := by decide

/-- [LIRPF DT2.2] Si las aportaciones que ya tributaron superan la prestación no se integra nada: el
exceso no genera base negativa. -/
example : importeAIntegrar
    { conMutualidadDePrevisionSocial := true, clase := .jubilacion, aportacionesAnterioresA1999 := true,
      minoracion := .alMenosEnParte, acreditaLaCuantia := true } (euros 10000) (euros 12000) = 0 := by
  decide

/-- [LIRPF DT2.3] Sin acreditar la cuantía se integra el 75 por ciento de la prestación: 30.000 € dan
22.500 €, con independencia del importe de las aportaciones. -/
example : importeAIntegrar
    { conMutualidadDePrevisionSocial := true, clase := .invalidez, aportacionesAnterioresA1999 := true,
      minoracion := .alMenosEnParte, acreditaLaCuantia := false } (euros 30000) (euros 1000) =
    euros 22500 := by decide

/-- [LIRPF DT2.2] El exceso se integra íntegro, también el que excede de las aportaciones que no
minoraron la base. -/
theorem importeAIntegrar_exceso (m : ContratoConMutualidad) (prestacion aportaciones : Centimos)
    (hSujeto : sujetaAIntegracion m = true) (hAcredita : m.acreditaLaCuantia = true) :
    importeAIntegrar m prestacion aportaciones = restarSinNegativo prestacion aportaciones := by
  unfold importeAIntegrar
  rw [hSujeto, hAcredita]
  simp

/-- [LIRPF DT2.3] Acreditada la cuantía, la regla del 75 por ciento no juega: el importe integrado es
el exceso y no el 75 por ciento de la prestación. -/
theorem importeAIntegrar_setentaYCinco (m : ContratoConMutualidad) (prestacion aportaciones : Centimos)
    (hSujeto : sujetaAIntegracion m = true) (hNoAcredita : m.acreditaLaCuantia = false) :
    importeAIntegrar m prestacion aportaciones = aplicarPorcentaje prestacion 75 := by
  unfold importeAIntegrar
  rw [hSujeto, hNoAcredita]
  simp

/-- [LIRPF DT2.1] Una prestación no sujeta a la disposición no integra cantidad alguna. -/
theorem importeAIntegrar_noSujeta (m : ContratoConMutualidad) (prestacion aportaciones : Centimos)
    (h : sujetaAIntegracion m = false) : importeAIntegrar m prestacion aportaciones = 0 := by
  unfold importeAIntegrar
  rw [h]
  simp

/-- [LIRPF DT2.2] [LIRPF DT2.3] Lo integrado nunca supera la prestación percibida: la disposición no
convierte en renta más de lo cobrado. -/
theorem importeAIntegrar_cota (m : ContratoConMutualidad) (prestacion aportaciones : Centimos) :
    importeAIntegrar m prestacion aportaciones ≤ prestacion := by
  unfold importeAIntegrar
  split
  · exact Nat.zero_le prestacion
  · split
    · exact Nat.sub_le prestacion aportaciones
    · unfold aplicarPorcentaje
      exact parte_alicuota_cota prestacion 75 100 (by decide) (by decide)

/-- [LIRPF DT2.3] El 75 por ciento de la prestación deja siempre una parte sujeta: la regla no exime
nada. -/
theorem importeAIntegrar_setentaYCinco_cota (m : ContratoConMutualidad) (prestacion aportaciones :
    Centimos) (hSujeto : sujetaAIntegracion m = true) (hNoAcredita : m.acreditaLaCuantia = false) :
    importeAIntegrar m prestacion aportaciones = prestacion * 75 / 100 := by
  rw [importeAIntegrar_setentaYCinco m prestacion aportaciones hSujeto hNoAcredita]
  rfl

/-! ## DT 9.ª. Coeficientes de abatimiento de los elementos adquiridos antes de 1995 -/

/-- [LIRPF DT9.1] La adquisición del elemento patrimonial debe ser anterior al 31 de diciembre de
1994: ese mismo día queda fuera. -/
def treintaYUnoDeDiciembreDe1994 : Fecha := ⟨1994, 12, 31⟩

/-- [LIRPF DT9.1.1.a)] Fecha de referencia del período de permanencia anterior a 1996. -/
def treintaYUnoDeDiciembreDe1996 : Fecha := ⟨1996, 12, 31⟩

/-- [LIRPF DT9.1] ¿Cae la transmisión en el ámbito de la disposición? Exige elemento no afecto a
actividades económicas y adquisición anterior al 31 de diciembre de 1994. -/
def enElAmbito (fechaDeAdquisicion : Fecha) (noAfectoAActividadesEconomicas : Bool) : Bool :=
  fechaDeAdquisicion.lt treintaYUnoDeDiciembreDe1994 && noAfectoAActividadesEconomicas

/-- [LIRPF DT9.1] La transmisión está sujeta a los coeficientes de abatimiento de la disposición. -/
def EnElAmbito (fechaDeAdquisicion : Fecha) (noAfectoAActividadesEconomicas : Bool) : Prop :=
  enElAmbito fechaDeAdquisicion noAfectoAActividadesEconomicas = true

instance (f : Fecha) (b : Bool) : Decidable (EnElAmbito f b) :=
  inferInstanceAs (Decidable (enElAmbito f b = true))

/-- [LIRPF DT9.1] Un elemento adquirido en 1990 y no afecto queda dentro. -/
example : EnElAmbito ⟨1990, 6, 15⟩ true := by decide

/-- [LIRPF DT9.1] El elemento adquirido el propio 31 de diciembre de 1994 queda fuera: la disposición
exige adquisición «con anterioridad». -/
example : ¬ EnElAmbito ⟨1994, 12, 31⟩ true := by decide

/-- [LIRPF DT9.1] Un elemento adquirido en 1990 pero afecto a una actividad económica queda fuera. -/
example : ¬ EnElAmbito ⟨1990, 6, 15⟩ false := by decide

/-- [LIRPF DT9.1.1.a)] Período de permanencia en el patrimonio del contribuyente anterior al 31 de
diciembre de 1996: número de años entre la fecha de adquisición y esa fecha, redondeado por exceso. -/
def permanenciaHasta1996 (adquisicion : Fecha) : Nat :=
  aniosRedondeadosPorExceso adquisicion treintaYUnoDeDiciembreDe1996

/-- [LIRPF DT9.1.1.a)] Un elemento adquirido el 15 de junio de 1990 permaneció seis años y medio antes
de 1997: el redondeo por exceso da siete años. -/
example : permanenciaHasta1996 ⟨1990, 6, 15⟩ = 7 := by decide

/-- [LIRPF DT9.1.1.a)] Un elemento adquirido el 31 de diciembre de 1993 permaneció exactamente tres
años: el redondeo por exceso no añade ninguno. -/
example : permanenciaHasta1996 ⟨1993, 12, 31⟩ = 3 := by decide

/-- [LIRPF DT9.1.1.a)] Un elemento adquirido el 30 de diciembre de 1994 permaneció dos años y un día:
el redondeo por exceso da tres años, no dos. -/
example : permanenciaHasta1996 ⟨1994, 12, 30⟩ = 3 := by decide

/-- [LIRPF DT9.1.1.a)] Si la fecha de adquisición cae en el aniversario exacto del 31 de diciembre de
1996, el redondeo por exceso no añade ningún año. -/
theorem permanenciaHasta1996_enElAniversario (adquisicion : Fecha)
    (h : mismoMesYDia adquisicion treintaYUnoDeDiciembreDe1996 = true) :
    permanenciaHasta1996 adquisicion = 1996 - adquisicion.anio := by
  simp only [permanenciaHasta1996, aniosRedondeadosPorExceso, treintaYUnoDeDiciembreDe1996,
    mismoMesYDia] at h ⊢
  by_cases hy : 1996 < adquisicion.anio
  · have hz : 1996 - adquisicion.anio = 0 := by omega
    simp [hy, hz]
  · simp [hy, h]

/-- [LIRPF DT9.1.1.a)] Fuera del aniversario exacto, el redondeo por exceso añade un año a los años
completos. -/
theorem permanenciaHasta1996_fueraDelAniversario (adquisicion : Fecha)
    (h : mismoMesYDia adquisicion treintaYUnoDeDiciembreDe1996 = false)
    (hy : adquisicion.anio ≤ 1996) :
    permanenciaHasta1996 adquisicion = 1996 - adquisicion.anio + 1 := by
  have hlt : ¬ 1996 < adquisicion.anio := by omega
  simp only [permanenciaHasta1996, aniosRedondeadosPorExceso, treintaYUnoDeDiciembreDe1996,
    mismoMesYDia] at h ⊢
  simp [hlt, h]

/-- [LIRPF DT9.1.1.a)] El período de permanencia anterior a 1996 queda entre los años completos y un
año más: el redondeo por exceso no puede desviarse más. -/
theorem permanenciaHasta1996_cota (adquisicion : Fecha) (hy : adquisicion.anio ≤ 1996) :
    1996 - adquisicion.anio ≤ permanenciaHasta1996 adquisicion ∧
      permanenciaHasta1996 adquisicion ≤ 1996 - adquisicion.anio + 1 := by
  by_cases h : mismoMesYDia adquisicion treintaYUnoDeDiciembreDe1996 = true
  · rw [permanenciaHasta1996_enElAniversario adquisicion h]
    omega
  · have hf : mismoMesYDia adquisicion treintaYUnoDeDiciembreDe1996 = false := by
      simpa using h
    rw [permanenciaHasta1996_fueraDelAniversario adquisicion hf hy]
    omega

/-! ### Clases de elemento y coeficientes -/

/-- Clase del elemento patrimonial transmitido a efectos de la letra c) de la regla 1.ª. Las dos
excepciones del texto —acciones y participaciones de sociedades y fondos de inversión inmobiliaria
excluidas del número 1.º y acciones de sociedades de inversión mobiliaria e inmobiliaria excluidas del
número 2.º— tienen clase propia y caen en el número 3.º, «restantes ganancias patrimoniales». -/
inductive ClaseElemento where
  /-- Bienes inmuebles. -/
  | inmueble
  /-- Derechos sobre bienes inmuebles. -/
  | derechoSobreInmueble
  /-- Valores de las entidades comprendidas en el art. 108 de la Ley 24/1988, del Mercado de Valores. -/
  | valorDelArticulo108
  /-- Acciones o participaciones representativas del capital o patrimonio de sociedades o fondos de
  inversión inmobiliaria (excepción del número 1.º). -/
  | participacionDeInversionInmobiliaria
  /-- Acciones admitidas a negociación en mercados secundarios oficiales de valores, representativas
  de la participación en fondos propios de sociedades o entidades. -/
  | accionAdmitidaANegociacion
  /-- Acciones representativas del capital de sociedades de inversión mobiliaria e inmobiliaria
  (excepción del número 2.º). -/
  | accionDeInversionMobiliaria
  /-- Restantes ganancias patrimoniales. -/
  | resto
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1.1.c)] Porcentaje de reducción por cada año de permanencia anterior a 31-12-1996 que
exceda de dos: 11,11 por ciento para inmuebles, derechos sobre ellos y valores del art. 108 de la Ley
del Mercado de Valores; 25 por ciento para acciones admitidas a negociación; 14,28 por ciento para las
restantes ganancias, incluida la excepción del número 2.º. -/
def coeficienteDeAbatimiento : ClaseElemento → PuntosBasicos
  | .inmueble => 1111
  | .derechoSobreInmueble => 1111
  | .valorDelArticulo108 => 1111
  | .accionAdmitidaANegociacion => 2500
  | .participacionDeInversionInmobiliaria => 1428
  | .accionDeInversionMobiliaria => 1428
  | .resto => 1428

/-- [LIRPF DT9.1.1.c)] Años de permanencia a 31-12-1996 por encima de los cuales la parte de ganancia
anterior al 20 de enero de 2006 queda «no sujeta»: diez para el número 1.º, cinco para el 2.º y ocho
para el 3.º, en el mismo orden en que el texto dice «superior a diez, cinco y ocho años,
respectivamente». -/
def aniosDeNoSujecion : ClaseElemento → Nat
  | .inmueble => 10
  | .derechoSobreInmueble => 10
  | .valorDelArticulo108 => 10
  | .accionAdmitidaANegociacion => 5
  | .participacionDeInversionInmobiliaria => 8
  | .accionDeInversionMobiliaria => 8
  | .resto => 8

/-- [LIRPF DT9.1.1.c)] La no sujeción exige un período de permanencia «superior» al umbral: con diez
años justos de un inmueble todavía se reduce, no se declara no sujeta. -/
def noSujetaPorPermanencia (clase : ClaseElemento) (permanencia : Nat) : Bool :=
  aniosDeNoSujecion clase < permanencia

/-- [LIRPF DT9.1.1.c)] La parte de ganancia anterior al 20 de enero de 2006 del elemento queda no
sujeta. -/
def NoSujetaPorPermanencia (clase : ClaseElemento) (permanencia : Nat) : Prop :=
  noSujetaPorPermanencia clase permanencia = true

instance (clase : ClaseElemento) (permanencia : Nat) : Decidable (NoSujetaPorPermanencia clase permanencia) :=
  inferInstanceAs (Decidable (noSujetaPorPermanencia clase permanencia = true))

/-- [LIRPF DT9.1.1.c)] Un inmueble con once años de permanencia a 31-12-1996 queda no sujeto. -/
example : NoSujetaPorPermanencia .inmueble 11 := by decide

/-- [LIRPF DT9.1.1.c)] Un inmueble con diez años justos no alcanza la no sujeción: el texto exige
«superior a diez». -/
example : ¬ NoSujetaPorPermanencia .inmueble 10 := by decide

/-- [LIRPF DT9.1.1.c).2.º] Las acciones admitidas a negociación quedan no sujetas con seis años. -/
example : NoSujetaPorPermanencia .accionAdmitidaANegociacion 6 := by decide

/-- [LIRPF DT9.1.1.c).2.º] Las acciones admitidas a negociación con cinco años justos no quedan no
sujetas. -/
example : ¬ NoSujetaPorPermanencia .accionAdmitidaANegociacion 5 := by decide

/-- [LIRPF DT9.1.1.c).3.º] Las restantes ganancias quedan no sujetas con nueve años. -/
example : NoSujetaPorPermanencia .resto 9 := by decide

/-- [LIRPF DT9.1.1.c).3.º] Las restantes ganancias con ocho años justos no quedan no sujetas. -/
example : ¬ NoSujetaPorPermanencia .resto 8 := by decide

/-- [LIRPF DT9.1.1.c)] Los umbrales de no sujeción nunca bajan de los dos años que la letra c) exime de
computar. -/
theorem dos_le_aniosDeNoSujecion (clase : ClaseElemento) : 2 ≤ aniosDeNoSujecion clase := by
  cases clase <;> decide

/-- [LIRPF DT9.1.1.c)] Años de permanencia que exceden de dos: son los que devengan coeficiente. -/
def aniosQueExcedenDeDos (permanencia : Nat) : Nat :=
  permanencia - 2

/-- [LIRPF DT9.1.1.c)] Con dos años o menos de permanencia anterior a 31-12-1996 no se reduce nada. -/
example : aniosQueExcedenDeDos 2 = 0 := by decide

/-- [LIRPF DT9.1.1.c)] Con siete años de permanencia se computan cinco. -/
example : aniosQueExcedenDeDos 7 = 5 := by decide

/-- [LIRPF DT9.1.1.c)] Aplicación del coeficiente de abatimiento a la parte de ganancia anterior al
20 de enero de 2006, sin la regla de no sujeción del párrafo final de la letra c). -/
def reducirConCoeficiente (clase : ClaseElemento) (permanencia : Nat) (parte : Centimos) : Centimos :=
  aplicarPB parte (aniosQueExcedenDeDos permanencia * coeficienteDeAbatimiento clase)

/-- [LIRPF DT9.1.1.c)] Reducción de la parte de ganancia anterior al 20 de enero de 2006: se aplica el
coeficiente de la clase por cada año que exceda de dos y, si la permanencia supera el umbral de no
sujeción, la parte queda íntegramente no sujeta. -/
def reduccionPorAbatimiento (clase : ClaseElemento) (permanencia : Nat) (parte : Centimos) : Centimos :=
  if noSujetaPorPermanencia clase permanencia then parte
  else minCentimos parte (reducirConCoeficiente clase permanencia parte)

/-- [LIRPF DT9.1.1.c).1.º] Un inmueble con siete años de permanencia reduce cinco años al 11,11 por
ciento: 100.000 € quedan reducidos en 55.550 €. -/
example : reduccionPorAbatimiento .inmueble 7 (euros 100000) = euros 55550 := by decide

/-- [LIRPF DT9.1.1.c).2.º] Una acción admitida a negociación con siete años de permanencia reduce cinco
años al 25 por ciento, pero con seis años ya queda no sujeta y la reducción alcanza los 100.000 €. -/
example : reduccionPorAbatimiento .accionAdmitidaANegociacion 7 (euros 100000) = euros 100000 := by
  decide

/-- [LIRPF DT9.1.1.c).2.º] Con cinco años justos no hay no sujeción: se reducen tres años al 25 por
ciento, 75.000 € de 100.000 €. -/
example : reduccionPorAbatimiento .accionAdmitidaANegociacion 5 (euros 100000) = euros 75000 := by
  decide

/-- [LIRPF DT9.1.1.c).3.º] Las restantes ganancias con ocho años justos reducen seis años al 14,28 por
ciento: 85.680 € de 100.000 €. -/
example : reduccionPorAbatimiento .resto 8 (euros 100000) = euros 85680 := by decide

/-- [LIRPF DT9.1.1.c)] El 11,11 por ciento por nueve años se queda en el 99,99 por ciento, de modo que
la no sujeción del párrafo final no es un adorno: sin ella la parte no quedaría íntegramente reducida. -/
example : aniosQueExcedenDeDos 11 * coeficienteDeAbatimiento .inmueble = 9999 := by decide

/-- [LIRPF DT9.1.1.c)] El 14,28 por ciento por siete años se queda en el 99,96 por ciento. -/
example : aniosQueExcedenDeDos 9 * coeficienteDeAbatimiento .resto = 9996 := by decide

/-- [LIRPF DT9.1.1.c)] La reducción nunca supera la parte sobre la que se practica. -/
theorem reduccionPorAbatimiento_cota (clase : ClaseElemento) (permanencia : Nat) (parte : Centimos) :
    reduccionPorAbatimiento clase permanencia parte ≤ parte := by
  unfold reduccionPorAbatimiento
  split
  · exact Nat.le_refl parte
  · exact minCentimos_cotaIzquierda _ _

/-- [LIRPF DT9.1.1.c)] Con dos años o menos de permanencia la reducción es cero: no se ha devengado
ningún año que exceda de dos. -/
theorem reduccionPorAbatimiento_dos_anios (clase : ClaseElemento) (permanencia : Nat) (parte : Centimos)
    (h : permanencia ≤ 2) : reduccionPorAbatimiento clase permanencia parte = 0 := by
  have hNo : noSujetaPorPermanencia clase permanencia = false := by
    unfold noSujetaPorPermanencia
    refine decide_eq_false_iff_not.mpr ?_
    have h2 := dos_le_aniosDeNoSujecion clase
    omega
  have hExceso : permanencia - 2 = 0 := by omega
  simp [reduccionPorAbatimiento, reducirConCoeficiente, aniosQueExcedenDeDos, hNo, hExceso,
    aplicarPB_cero, minCentimos_ceroDerecha]

/-- [LIRPF DT9.1.1.c)] Sobre una parte nula no cabe reducción alguna. -/
theorem reduccionPorAbatimiento_cero (clase : ClaseElemento) (permanencia : Nat) :
    reduccionPorAbatimiento clase permanencia 0 = 0 := by
  unfold reduccionPorAbatimiento reducirConCoeficiente
  by_cases h : noSujetaPorPermanencia clase permanencia = true
  · simp [h]
  · simp [h, minCentimos]

/-- [LIRPF DT9.1.1.c)] Más años de permanencia nunca reducen menos. -/
theorem reduccionPorAbatimiento_monotona (clase : ClaseElemento) {p q : Nat} (h : p ≤ q)
    (parte : Centimos) :
    reducirConCoeficiente clase p parte ≤ reducirConCoeficiente clase q parte := by
  unfold reducirConCoeficiente
  exact Nat.div_le_div_right
    (Nat.mul_le_mul_left parte (Nat.mul_le_mul_right _ (Nat.sub_le_sub_right h 2)))

/-! ### Reparto de la ganancia por días (regla 1.ª) -/

/-- [LIRPF DT9.1.1.1.ª] Días de permanencia del elemento en el patrimonio del contribuyente, con el
corte del 20 de enero de 2006. -/
structure RepartoDeLaGanancia where
  /-- Días transcurridos entre la fecha de adquisición y el 19 de enero de 2006, ambos inclusive. -/
  diasAnterioresAl20DeEneroDe2006 : Nat
  /-- Días totales que el elemento permaneció en el patrimonio del contribuyente. -/
  diasDePermanencia : Nat
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1.1.1.ª] El reparto exige días totales positivos y que los anteriores al 20 de enero de
2006 no superen el total. -/
def repartoValido (r : RepartoDeLaGanancia) : Bool :=
  0 < r.diasDePermanencia && r.diasAnterioresAl20DeEneroDe2006 ≤ r.diasDePermanencia

/-- [LIRPF DT9.1.1.1.ª] El reparto de días es coherente. -/
def RepartoValido (r : RepartoDeLaGanancia) : Prop := repartoValido r = true

instance (r : RepartoDeLaGanancia) : Decidable (RepartoValido r) :=
  inferInstanceAs (Decidable (repartoValido r = true))

/-- [LIRPF DT9.1.1.1.ª] Un reparto de 2.000 días sobre 5.000 es válido. -/
example : RepartoValido ⟨2000, 5000⟩ := by decide

/-- [LIRPF DT9.1.1.1.ª] Un reparto con más días anteriores a 2006 que días de permanencia no lo es. -/
example : ¬ RepartoValido ⟨6000, 5000⟩ := by decide

/-- [LIRPF DT9.1.1.1.ª] Un reparto sin días de permanencia no es válido. -/
example : ¬ RepartoValido ⟨0, 0⟩ := by decide

/-- [LIRPF DT9.1.1.1.ª] Parte de la ganancia generada con anterioridad al 20 de enero de 2006: la que
proporcionalmente corresponde a los días anteriores al 20 de enero de 2006 sobre los días totales de
permanencia. -/
def parteAnteriorA2006 (r : RepartoDeLaGanancia) (ganancia : Centimos) : Centimos :=
  if r.diasDePermanencia = 0 then 0
  else ganancia * r.diasAnterioresAl20DeEneroDe2006 / r.diasDePermanencia

/-- [LIRPF DT9.1.1.1.ª] 2.000 días de 5.000 son el 40 por ciento: de 100.000 € corresponden 40.000 €. -/
example : parteAnteriorA2006 ⟨2000, 5000⟩ (euros 100000) = euros 40000 := by decide

/-- [LIRPF DT9.1.1.1.ª] Sin días anteriores al 20 de enero de 2006 no hay parte que reducir. -/
example : parteAnteriorA2006 ⟨0, 5000⟩ (euros 100000) = 0 := by decide

/-- [LIRPF DT9.1.1.1.ª] Si toda la permanencia es anterior al 20 de enero de 2006, la parte coincide
con la ganancia. -/
theorem parteAnteriorA2006_todo (r : RepartoDeLaGanancia) (ganancia : Centimos)
    (h : r.diasAnterioresAl20DeEneroDe2006 = r.diasDePermanencia) (hpos : 0 < r.diasDePermanencia) :
    parteAnteriorA2006 r ganancia = ganancia := by
  unfold parteAnteriorA2006
  split
  · rename_i h0
    omega
  · simp only [h]
    exact Nat.mul_div_left ganancia hpos

/-- [LIRPF DT9.1.1.1.ª] La parte anterior a 2006 nunca supera la ganancia total, porque el reparto es
una proporción de días. -/
theorem parteAnteriorA2006_cota (r : RepartoDeLaGanancia) (ganancia : Centimos)
    (h : repartoValido r = true) : parteAnteriorA2006 r ganancia ≤ ganancia := by
  have hd : 0 < r.diasDePermanencia := by
    unfold repartoValido at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.1
  have hle : r.diasAnterioresAl20DeEneroDe2006 ≤ r.diasDePermanencia := by
    unfold repartoValido at h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact h.2
  unfold parteAnteriorA2006
  split
  · exact Nat.zero_le ganancia
  · exact parte_alicuota_cota ganancia _ _ hle hd

/-! ### El límite de 400.000 euros (letras b) a e) de la regla 1.ª) -/

/-- [LIRPF DT9.1.1.c)-e)] Límite conjunto del valor de transmisión del elemento y de las transmisiones
anteriores desde 2015: 400.000 euros. -/
def limiteDeCuatrocientosMil : Centimos := euros 400000

/-- Si la cuantía de la letra b) no supera el límite y la suma lo supera, el valor de transmisión del
elemento es necesariamente positivo. -/
theorem valorDeTransmisionPositivo (valor limiteDesde2015 limite : Nat)
    (hb : limiteDesde2015 ≤ limite) (hs : limite < valor + limiteDesde2015) : 0 < valor := by
  omega

/-- El tramo del valor de transmisión que cabe bajo el límite no supera el propio valor. -/
theorem tramoBajoElLimite_cota (valor limiteDesde2015 limite : Nat)
    (hs : limite < valor + limiteDesde2015) : limite - limiteDesde2015 ≤ valor := by
  omega

/-- [LIRPF DT9.1.1.b)] [LIRPF DT9.1.1.c)] Datos de las letras b) y c) para el elemento que se
transmite. -/
structure TransmisionesAcumuladas where
  /-- Valor de transmisión del elemento patrimonial. -/
  valorDeTransmisionDelElemento : Centimos
  /-- Letra b): suma de los valores de transmisión de todos los elementos a cuya ganancia se aplicó
  esta disposición, transmitidos desde el 1 de enero de 2015 hasta la fecha de esta transmisión. -/
  valorDeLasTransmisionesDesde2015 : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1.1.b)] Suma del valor de transmisión del elemento y de la cuantía de la letra b). -/
def sumaDeValores (t : TransmisionesAcumuladas) : Centimos :=
  t.valorDeTransmisionDelElemento + t.valorDeLasTransmisionesDesde2015

/-- [LIRPF DT9.1.1.d)] Parte de la ganancia anterior a 2006 que proporcionalmente corresponde a la
parte del valor de transmisión que, sumada a la cuantía de la letra b), no supera los 400.000 euros. -/
def proporcionDelValor (t : TransmisionesAcumuladas) (parte : Centimos) : Centimos :=
  parte * (limiteDeCuatrocientosMil - t.valorDeLasTransmisionesDesde2015) /
    t.valorDeTransmisionDelElemento

/-- [LIRPF DT9.1.1.d)] La parte proporcional de la letra d) nunca supera la parte anterior a 2006: el
reparto se hace con el tramo del valor de transmisión que cabe bajo el límite. -/
theorem proporcionDelValor_cota (t : TransmisionesAcumuladas) (parte : Centimos)
    (hb : t.valorDeLasTransmisionesDesde2015 ≤ limiteDeCuatrocientosMil)
    (hs : limiteDeCuatrocientosMil < sumaDeValores t) : proporcionDelValor t parte ≤ parte := by
  have hvt : 0 < t.valorDeTransmisionDelElemento := by
    unfold sumaDeValores at hs
    exact valorDeTransmisionPositivo t.valorDeTransmisionDelElemento
      t.valorDeLasTransmisionesDesde2015 limiteDeCuatrocientosMil hb hs
  have hd : limiteDeCuatrocientosMil - t.valorDeLasTransmisionesDesde2015 ≤
      t.valorDeTransmisionDelElemento := by
    unfold sumaDeValores at hs
    exact tramoBajoElLimite_cota t.valorDeTransmisionDelElemento
      t.valorDeLasTransmisionesDesde2015 limiteDeCuatrocientosMil hs
  exact parte_alicuota_cota parte _ _ hd hvt

/-- [LIRPF DT9.1.1.c)-e)] Parte de la ganancia anterior al 20 de enero de 2006 sobre la que cabe
practicar la reducción: entera si la suma de valores no alcanza los 400.000 euros (letra c), la
proporcional de la letra d) si los supera sin que la cuantía de la letra b) llegue al límite, y ninguna
si la letra b) ya lo supera (letra e). -/
def parteReducible (t : TransmisionesAcumuladas) (parte : Centimos) (c : Criterios := {}) : Centimos :=
  if limiteDeCuatrocientosMil < t.valorDeLasTransmisionesDesde2015 then 0
  else if c.sumaExactaDeCuatrocientosMilSeReduceEntera then
    (if sumaDeValores t ≤ limiteDeCuatrocientosMil then parte else proporcionDelValor t parte)
  else if sumaDeValores t < limiteDeCuatrocientosMil then parte
  else if limiteDeCuatrocientosMil < sumaDeValores t then proporcionDelValor t parte
  else 0

/-- [LIRPF DT9.1.1.e)] Una letra b) que ya supera los 400.000 euros deja la reducción en cero. -/
theorem parteReducible_letraE (t : TransmisionesAcumuladas) (parte : Centimos) (c : Criterios)
    (h : limiteDeCuatrocientosMil < t.valorDeLasTransmisionesDesde2015) :
    parteReducible t parte c = 0 := by
  simp [parteReducible, h]

/-- [LIRPF DT9.1.1.c)] Por debajo del límite la parte anterior a 2006 se reduce entera. -/
theorem parteReducible_letraC (t : TransmisionesAcumuladas) (parte : Centimos) (c : Criterios)
    (hb : t.valorDeLasTransmisionesDesde2015 ≤ limiteDeCuatrocientosMil)
    (hs : sumaDeValores t < limiteDeCuatrocientosMil) :
    parteReducible t parte c = parte := by
  have h1 : ¬ (limiteDeCuatrocientosMil < t.valorDeLasTransmisionesDesde2015) :=
    Nat.not_lt.mpr hb
  have h2 : sumaDeValores t ≤ limiteDeCuatrocientosMil := Nat.le_of_lt hs
  unfold parteReducible
  rw [ite_eq_right h1]
  by_cases hc : c.sumaExactaDeCuatrocientosMilSeReduceEntera = true
  · rw [ite_eq_left hc, ite_eq_left h2]
  · rw [ite_eq_right hc, ite_eq_left hs]

/-- [LIRPF DT9.1.1.d)] Por encima del límite pero con la letra b) por debajo, se reduce la parte
proporcional del valor de transmisión que cabe bajo los 400.000 euros. -/
theorem parteReducible_letraD (t : TransmisionesAcumuladas) (parte : Centimos) (c : Criterios)
    (hb : t.valorDeLasTransmisionesDesde2015 ≤ limiteDeCuatrocientosMil)
    (hs : limiteDeCuatrocientosMil < sumaDeValores t) :
    parteReducible t parte c = proporcionDelValor t parte := by
  have h1 : ¬ (limiteDeCuatrocientosMil < t.valorDeLasTransmisionesDesde2015) :=
    Nat.not_lt.mpr hb
  have h2 : ¬ (sumaDeValores t ≤ limiteDeCuatrocientosMil) :=
    fun h => Nat.lt_irrefl (sumaDeValores t) (Nat.lt_of_le_of_lt h hs)
  have h3 : ¬ (sumaDeValores t < limiteDeCuatrocientosMil) :=
    fun h => Nat.lt_irrefl limiteDeCuatrocientosMil (Nat.lt_of_lt_of_le hs (Nat.le_of_lt h))
  unfold parteReducible
  rw [ite_eq_right h1]
  by_cases hc : c.sumaExactaDeCuatrocientosMilSeReduceEntera = true
  · rw [ite_eq_left hc, ite_eq_right h2]
  · rw [ite_eq_right hc, ite_eq_right h3, ite_eq_left hs]

/-- [LIRPF DT9.1.1.c)] [LIRPF DT9.1.1.d)] La suma exactamente igual a 400.000 euros no está prevista:
la letra c) exige que sea «inferior» y la letra d) que sea «superior». Con el criterio adoptado la
parte se reduce entera; sin él, no se reduce nada. -/
theorem parteReducible_enElLimiteExacto (t : TransmisionesAcumuladas) (parte : Centimos)
    (hb : t.valorDeLasTransmisionesDesde2015 ≤ limiteDeCuatrocientosMil)
    (hs : sumaDeValores t = limiteDeCuatrocientosMil) :
    parteReducible t parte { sumaExactaDeCuatrocientosMilSeReduceEntera := true } = parte ∧
      parteReducible t parte { sumaExactaDeCuatrocientosMilSeReduceEntera := false } = 0 := by
  have h1 : ¬ (limiteDeCuatrocientosMil < t.valorDeLasTransmisionesDesde2015) :=
    Nat.not_lt.mpr hb
  have h2 : sumaDeValores t ≤ limiteDeCuatrocientosMil := Nat.le_of_eq hs
  have h3 : ¬ (sumaDeValores t < limiteDeCuatrocientosMil) := by
    rw [hs]; exact Nat.lt_irrefl _
  have h4 : ¬ (limiteDeCuatrocientosMil < sumaDeValores t) := by
    rw [hs]; exact Nat.lt_irrefl _
  constructor
  · unfold parteReducible
    rw [ite_eq_right h1, ite_eq_left rfl, ite_eq_left h2]
  · unfold parteReducible
    rw [ite_eq_right h1, ite_eq_right (by decide), ite_eq_right h3, ite_eq_right h4]

/-- [LIRPF DT9.1.1.c)-e)] La parte sobre la que cabe reducir nunca supera la parte anterior a 2006. -/
theorem parteReducible_cota (t : TransmisionesAcumuladas) (parte : Centimos) (c : Criterios) :
    parteReducible t parte c ≤ parte := by
  unfold parteReducible
  by_cases h1 : limiteDeCuatrocientosMil < t.valorDeLasTransmisionesDesde2015
  · rw [ite_eq_left h1]
    exact Nat.zero_le parte
  · rw [ite_eq_right h1]
    by_cases hc : c.sumaExactaDeCuatrocientosMilSeReduceEntera = true
    · rw [ite_eq_left hc]
      by_cases h2 : sumaDeValores t ≤ limiteDeCuatrocientosMil
      · rw [ite_eq_left h2]
        exact Nat.le_refl parte
      · rw [ite_eq_right h2]
        exact proporcionDelValor_cota t parte (Nat.le_of_not_lt h1) (Nat.lt_of_not_le h2)
    · rw [ite_eq_right hc]
      by_cases h3 : sumaDeValores t < limiteDeCuatrocientosMil
      · rw [ite_eq_left h3]
        exact Nat.le_refl parte
      · rw [ite_eq_right h3]
        by_cases h4 : limiteDeCuatrocientosMil < sumaDeValores t
        · rw [ite_eq_left h4]
          exact proporcionDelValor_cota t parte (Nat.le_of_not_lt h1) h4
        · rw [ite_eq_right h4]
          exact Nat.zero_le parte

/-! ### Reducción total de la regla 1.ª -/

/-- [LIRPF DT9.1.1] Reducción de la ganancia patrimonial de un elemento adquirido antes de 1995: se
toma la parte generada antes del 20 de enero de 2006, se limita según las letras b) a e) y se reduce
con los coeficientes de la letra c) o se declara no sujeta. -/
def reduccionDT9 (t : TransmisionesAcumuladas) (clase : ClaseElemento) (permanencia : Nat)
    (r : RepartoDeLaGanancia) (ganancia : Centimos) (c : Criterios := {}) : Centimos :=
  reduccionPorAbatimiento clase permanencia (parteReducible t (parteAnteriorA2006 r ganancia) c)

/-- [LIRPF DT9.1.1] Un inmueble adquirido en 1985 por 30.000 € y transmitido por 100.000 €, con toda la
permanencia anterior a 2006 y el límite libre, queda no sujeto: 70.000 € de ganancia anterior a 2006
sin integrar. -/
example : reduccionDT9 ⟨euros 100000, 0⟩ .inmueble 12 ⟨5000, 5000⟩ (euros 70000) = euros 70000 := by
  decide

/-- [LIRPF DT9.1.1] El mismo inmueble adquirido en 1990 (siete años de permanencia) reduce cinco años al
11,11 por ciento: 38.885 € de los 70.000 €. -/
example : reduccionDT9 ⟨euros 100000, 0⟩ .inmueble 7 ⟨5000, 5000⟩ (euros 70000) = euros 38885 := by
  decide

/-- [LIRPF DT9.1.1.e)] Las transmisiones anteriores desde 2015 que ya suman más de 400.000 euros dejan
la reducción en cero, aunque el elemento tenga veinte años de permanencia. -/
example : reduccionDT9 ⟨euros 100000, euros 500000⟩ .inmueble 20 ⟨5000, 5000⟩ (euros 70000) = 0 := by
  decide

/-- [LIRPF DT9.1.1] La reducción nunca supera la parte de la ganancia anterior al 20 de enero de 2006. -/
theorem reduccionDT9_cota (t : TransmisionesAcumuladas) (clase : ClaseElemento) (permanencia : Nat)
    (r : RepartoDeLaGanancia) (ganancia : Centimos) (c : Criterios) :
    reduccionDT9 t clase permanencia r ganancia c ≤ parteAnteriorA2006 r ganancia :=
  Nat.le_trans (reduccionPorAbatimiento_cota clase permanencia _)
    (parteReducible_cota t (parteAnteriorA2006 r ganancia) c)

/-- [LIRPF DT9.1.1.e)] Superado el límite por la letra b), no hay reducción que declarar. -/
theorem reduccionDT9_letraE (t : TransmisionesAcumuladas) (clase : ClaseElemento) (permanencia : Nat)
    (r : RepartoDeLaGanancia) (ganancia : Centimos) (c : Criterios)
    (h : limiteDeCuatrocientosMil < t.valorDeLasTransmisionesDesde2015) :
    reduccionDT9 t clase permanencia r ganancia c = 0 := by
  unfold reduccionDT9
  rw [parteReducible_letraE t _ c h]
  exact reduccionPorAbatimiento_cero clase permanencia

/-- [LIRPF DT9.1.1.c)] Bajo el límite, un elemento con permanencia superior al umbral de su clase deja
la parte anterior a 2006 íntegramente no sujeta. -/
theorem reduccionDT9_noSujeta (t : TransmisionesAcumuladas) (clase : ClaseElemento)
    (permanencia : Nat) (r : RepartoDeLaGanancia) (ganancia : Centimos) (c : Criterios)
    (hb : t.valorDeLasTransmisionesDesde2015 ≤ limiteDeCuatrocientosMil)
    (hs : sumaDeValores t < limiteDeCuatrocientosMil)
    (hNo : noSujetaPorPermanencia clase permanencia = true) :
    reduccionDT9 t clase permanencia r ganancia c = parteAnteriorA2006 r ganancia := by
  unfold reduccionDT9
  rw [parteReducible_letraC t _ c hb hs]
  simp [reduccionPorAbatimiento, hNo]

/-- [LIRPF DT9.1.1.c)] Con dos años o menos de permanencia anterior a 1996 no hay reducción, aunque el
límite esté libre. -/
theorem reduccionDT9_dos_anios (t : TransmisionesAcumuladas) (clase : ClaseElemento)
    (permanencia : Nat) (r : RepartoDeLaGanancia) (ganancia : Centimos) (c : Criterios)
    (h : permanencia ≤ 2) : reduccionDT9 t clase permanencia r ganancia c = 0 := by
  unfold reduccionDT9
  rw [reduccionPorAbatimiento_dos_anios clase permanencia _ h]

/-! ### Regla 2.ª: valores admitidos a negociación e instituciones de inversión colectiva -/

/-- Ganancia o pérdida patrimonial por diferencia entre el valor de transmisión y el de adquisición
(Sección 4.ª del capítulo II del título III, a la que remite la regla 1.ª de la DT 9.ª). -/
def gananciaPatrimonial (valorDeTransmision valorDeAdquisicion : Centimos) : Centimos :=
  restarSinNegativo valorDeTransmision valorDeAdquisicion

/-- [LIRPF DT9.1.2.ª] Valor admitido a negociación en un mercado regulado o participación en una
institución de inversión colectiva del art. 37.1.a) y c), con el valor que le corresponde a efectos del
Impuesto sobre el Patrimonio del año 2005. -/
structure ValorAdmitidoANegociacion where
  valorDeTransmision : Centimos
  valorDeAdquisicion : Centimos
  valorAEfectosDelImpuestoSobreElPatrimonioDe2005 : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1.2.ª] Parte de la ganancia generada con anterioridad al 20 de enero de 2006. Si el
valor de transmisión es igual o superior al del Impuesto sobre el Patrimonio de 2005 (letra a), se toma
ese valor como valor de transmisión; si es inferior (letra b), se entiende que toda la ganancia se
generó antes del 20 de enero de 2006. Las dos letras se reducen al menor de los dos valores. -/
def parteAnteriorA2006DelValor (v : ValorAdmitidoANegociacion) : Centimos :=
  gananciaPatrimonial
    (min v.valorDeTransmision v.valorAEfectosDelImpuestoSobreElPatrimonioDe2005)
    v.valorDeAdquisicion

/-- [LIRPF DT9.1.2.ª.a)] 80.000 € de valor de transmisión, 20.000 € de adquisición y 60.000 € de valor
a efectos del Impuesto sobre el Patrimonio de 2005: se toma ese valor como valor de transmisión y la
parte anterior a 2006 es de 40.000 €, no de los 60.000 € de la ganancia total. -/
example : parteAnteriorA2006DelValor
    { valorDeTransmision := euros 80000, valorDeAdquisicion := euros 20000,
      valorAEfectosDelImpuestoSobreElPatrimonioDe2005 := euros 60000 } = euros 40000 := by decide

/-- [LIRPF DT9.1.2.ª.b)] 50.000 € de transmisión, 20.000 € de adquisición y 60.000 € de valor del
Impuesto sobre el Patrimonio de 2005: al ser inferior el valor de transmisión, toda la ganancia (30.000
€) se entiende generada antes del 20 de enero de 2006. -/
example : parteAnteriorA2006DelValor
    { valorDeTransmision := euros 50000, valorDeAdquisicion := euros 20000,
      valorAEfectosDelImpuestoSobreElPatrimonioDe2005 := euros 60000 } = euros 30000 := by decide

/-- [LIRPF DT9.1.2.ª.a)] Si el valor de transmisión no baja del valor del Impuesto sobre el Patrimonio
de 2005, la parte anterior a 2006 se calcula con ese valor como valor de transmisión. -/
theorem parteAnteriorA2006DelValor_letraA (v : ValorAdmitidoANegociacion)
    (h : v.valorAEfectosDelImpuestoSobreElPatrimonioDe2005 ≤ v.valorDeTransmision) :
    parteAnteriorA2006DelValor v =
      gananciaPatrimonial v.valorAEfectosDelImpuestoSobreElPatrimonioDe2005 v.valorDeAdquisicion := by
  unfold parteAnteriorA2006DelValor
  rw [Nat.min_eq_right h]

/-- [LIRPF DT9.1.2.ª.b)] Si el valor de transmisión es inferior al del Impuesto sobre el Patrimonio de
2005, toda la ganancia se entiende generada antes del 20 de enero de 2006. -/
theorem parteAnteriorA2006DelValor_letraB (v : ValorAdmitidoANegociacion)
    (h : v.valorDeTransmision ≤ v.valorAEfectosDelImpuestoSobreElPatrimonioDe2005) :
    parteAnteriorA2006DelValor v = gananciaPatrimonial v.valorDeTransmision v.valorDeAdquisicion := by
  unfold parteAnteriorA2006DelValor
  rw [Nat.min_eq_left h]

/-- [LIRPF DT9.1.2.ª] La parte anterior a 2006 de un valor admitido a negociación nunca supera la
ganancia total de la transmisión. -/
theorem parteAnteriorA2006DelValor_cota (v : ValorAdmitidoANegociacion) :
    parteAnteriorA2006DelValor v
      ≤ gananciaPatrimonial v.valorDeTransmision v.valorDeAdquisicion := by
  unfold parteAnteriorA2006DelValor gananciaPatrimonial restarSinNegativo
  exact Nat.sub_le_sub_right (Nat.min_le_left _ _) _

/-- [LIRPF DT9.1.2.ª] Reducción aplicable a un valor admitido a negociación o a una participación en
una institución de inversión colectiva: la regla 1.ª sobre la parte anterior a 2006 calculada con el
valor del Impuesto sobre el Patrimonio de 2005. -/
def reduccionDT9DeValor (t : TransmisionesAcumuladas) (clase : ClaseElemento) (permanencia : Nat)
    (v : ValorAdmitidoANegociacion) (c : Criterios := {}) : Centimos :=
  reduccionPorAbatimiento clase permanencia (parteReducible t (parteAnteriorA2006DelValor v) c)

/-- [LIRPF DT9.1.2.ª] Una participación en una institución de inversión colectiva con ocho años de
permanencia, 60.000 € de valor del Impuesto sobre el Patrimonio de 2005 y 20.000 € de adquisición
transmite 30.000 € de ganancia y reduce seis años al 14,28 por ciento: 25.704 €. -/
example : reduccionDT9DeValor ⟨euros 50000, 0⟩ .resto 8
    { valorDeTransmision := euros 50000, valorDeAdquisicion := euros 20000,
      valorAEfectosDelImpuestoSobreElPatrimonioDe2005 := euros 60000 } = euros 25704 := by decide

/-- [LIRPF DT9.1.2.ª] La reducción de un valor admitido a negociación nunca supera la ganancia de la
transmisión. -/
theorem reduccionDT9DeValor_cota (t : TransmisionesAcumuladas) (clase : ClaseElemento)
    (permanencia : Nat) (v : ValorAdmitidoANegociacion) (c : Criterios) :
    reduccionDT9DeValor t clase permanencia v c ≤
      gananciaPatrimonial v.valorDeTransmision v.valorDeAdquisicion := by
  unfold reduccionDT9DeValor
  exact Nat.le_trans (reduccionPorAbatimiento_cota clase permanencia _)
    (Nat.le_trans (parteReducible_cota t (parteAnteriorA2006DelValor v) c)
      (parteAnteriorA2006DelValor_cota v))

/-! ### Regla 3.ª: mejoras y reparto por componentes -/

/-- [LIRPF DT9.1.3.ª] Componente del elemento patrimonial transmitido —el bien o cada una de sus
mejoras— con el valor de enajenación que le corresponde. -/
structure ComponenteTransmitido where
  /-- Parte del valor de enajenación del elemento que corresponde al componente. -/
  valorDeEnajenacion : Centimos
  /-- Valor de adquisición del componente (el del bien o el coste de la mejora). -/
  valorDeAdquisicion : Centimos
  /-- Clase del componente a efectos de la letra c) de la regla 1.ª. -/
  clase : ClaseElemento
  /-- [LIRPF DT9.1.1.a)] Período de permanencia anterior a 31-12-1996 del componente: el del bien o el
  de la mejora desde la fecha en que se realizó. -/
  permanencia : Nat
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1.3.ª] Ganancia del componente: la diferencia entre la parte del valor de enajenación
que se le atribuye y su valor de adquisición. -/
def gananciaDelComponente (x : ComponenteTransmitido) : Centimos :=
  gananciaPatrimonial x.valorDeEnajenacion x.valorDeAdquisicion

/-- [LIRPF DT9.1.3.ª] Reducción del componente, aplicando la regla 1.ª a la ganancia que se le atribuye
y con su propio período de permanencia. -/
def reduccionDelComponente (t : TransmisionesAcumuladas) (x : ComponenteTransmitido)
    (c : Criterios := {}) : Centimos :=
  reduccionPorAbatimiento x.clase x.permanencia
    (parteReducible t (gananciaDelComponente x) c)

/-- [LIRPF DT9.1.3.ª] Suma de las ganancias de los componentes del elemento. -/
def gananciaDeLosComponentes (cs : List ComponenteTransmitido) : Centimos :=
  (cs.map gananciaDelComponente).sum

/-- [LIRPF DT9.1.3.ª] Suma de las reducciones de los componentes: el reparto del valor de enajenación por
componentes se hace para aplicar a cada uno las reglas de la disposición. -/
def reduccionDeLosComponentes (t : TransmisionesAcumuladas) (cs : List ComponenteTransmitido)
    (c : Criterios := {}) : Centimos :=
  (cs.map (fun x => reduccionDelComponente t x c)).sum

/-- [LIRPF DT9.1.3.ª] Un inmueble adquirido en 1985 con una mejora de 1993: el bien llega a los doce
años de permanencia y queda no sujeto por sus 60.000 €, mientras que la mejora solo tiene cuatro años y
reduce dos al 11,11 por ciento de sus 30.000 €, 6.666 €: en total 66.666 € de 90.000 €. -/
example : reduccionDeLosComponentes ⟨euros 100000, 0⟩
    [ { valorDeEnajenacion := euros 70000, valorDeAdquisicion := euros 10000, clase := .inmueble,
        permanencia := permanenciaHasta1996 ⟨1985, 3, 1⟩ },
      { valorDeEnajenacion := euros 30000, valorDeAdquisicion := 0, clase := .inmueble,
        permanencia := permanenciaHasta1996 ⟨1993, 3, 1⟩ } ] = euros 66666 := by decide

/-- [LIRPF DT9.1.3.ª] La reducción de un componente nunca supera su ganancia. -/
theorem reduccionDelComponente_cota (t : TransmisionesAcumuladas) (c : Criterios)
    (x : ComponenteTransmitido) : reduccionDelComponente t x c ≤ gananciaDelComponente x := by
  unfold reduccionDelComponente
  exact Nat.le_trans (reduccionPorAbatimiento_cota x.clase x.permanencia _)
    (parteReducible_cota t (gananciaDelComponente x) c)

/-- [LIRPF DT9.1.3.ª] La suma de las reducciones de los componentes nunca supera la suma de sus
ganancias: el reparto del valor de enajenación no crea reducción de la nada. -/
theorem reduccionDeLosComponentes_cota (t : TransmisionesAcumuladas) (c : Criterios) :
    ∀ cs : List ComponenteTransmitido, reduccionDeLosComponentes t cs c ≤ gananciaDeLosComponentes cs
  | [] => by simp [reduccionDeLosComponentes, gananciaDeLosComponentes]
  | x :: xs => by
    simp only [reduccionDeLosComponentes, gananciaDeLosComponentes, List.map_cons, List.sum_cons]
    exact Nat.add_le_add (reduccionDelComponente_cota t c x) (reduccionDeLosComponentes_cota t c xs)

/-! ### Período de permanencia de los derechos de suscripción y de las mejoras -/

/-- [LIRPF DT9.1.1.a)] Valor del que proceden unos derechos de suscripción. -/
structure ValorConDerechos where
  /-- Fecha de adquisición del valor del que proceden los derechos. -/
  fechaDeAdquisicion : Fecha
  /-- Número de derechos de suscripción que corresponden al valor. -/
  derechosDeSuscripcion : Nat
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1.1.a)] Derechos de suscripción imputados a un valor. -/
structure DerechosImputados where
  /-- Valor del que proceden los derechos. -/
  valor : ValorConDerechos
  /-- Derechos transmitidos que se imputan a ese valor. -/
  transmitidos : Nat
  deriving Repr, DecidableEq

/-- [LIRPF DT9.1.1.a)] Cuando no se transmiten todos los derechos de suscripción, se entiende que los
transmitidos correspondieron a los valores adquiridos en primer lugar: los derechos se imputan en el
orden de la lista, que es el de adquisición. -/
def repartoDeDerechos : List ValorConDerechos → Nat → List DerechosImputados
  | [], _ => []
  | v :: vs, n => ⟨v, min n v.derechosDeSuscripcion⟩ :: repartoDeDerechos vs (n - v.derechosDeSuscripcion)

/-- [LIRPF DT9.1.1.a)] Sin derechos transmitidos, a ningún valor se le imputa derecho alguno. -/
theorem repartoDeDerechos_cero : ∀ (vs : List ValorConDerechos),
    (repartoDeDerechos vs 0).map (fun d => d.transmitidos) = vs.map (fun _ => 0)
  | [] => rfl
  | v :: vs => by
    simp [repartoDeDerechos, repartoDeDerechos_cero vs]

/-- [LIRPF DT9.1.1.a)] Los derechos transmitidos se agotan en el valor adquirido en primer lugar: si no
llegan a los suyos, los valores adquiridos después no aportan ninguno. -/
theorem repartoDeDerechos_agotaElPrimero (v : ValorConDerechos) (vs : List ValorConDerechos) (n : Nat)
    (h : n ≤ v.derechosDeSuscripcion) :
    repartoDeDerechos (v :: vs) n = ⟨v, n⟩ :: repartoDeDerechos vs 0 := by
  simp [repartoDeDerechos, Nat.min_eq_left h, Nat.sub_eq_zero_of_le h]

/-- [LIRPF DT9.1.1.a)] El primer valor de la lista es el primero en aportar derechos: el reparto empieza
siempre por él. -/
theorem repartoDeDerechos_empiezaPorElPrimero (v : ValorConDerechos) (vs : List ValorConDerechos)
    (n : Nat) :
    (repartoDeDerechos (v :: vs) n).head? = some ⟨v, min n v.derechosDeSuscripcion⟩ := rfl

/-- [LIRPF DT9.1.1.a)] Con dos valores de 100 y 50 derechos, transmitir 30 derechos los imputa
íntegramente al adquirido en primer lugar: el segundo no aporta ninguno. -/
example : (repartoDeDerechos [⟨⟨1990, 1, 1⟩, 100⟩, ⟨⟨1992, 1, 1⟩, 50⟩] 30).map (·.transmitidos) =
    [30, 0] := by decide

/-- [LIRPF DT9.1.1.a)] Transmitir 120 derechos agota los 100 del primer valor y toma 20 del segundo. -/
example : (repartoDeDerechos [⟨⟨1990, 1, 1⟩, 100⟩, ⟨⟨1992, 1, 1⟩, 50⟩] 120).map (·.transmitidos) =
    [100, 20] := by decide

/-- [LIRPF DT9.1.1.a)] El período de permanencia de los derechos de suscripción es el que corresponde a
los valores de los cuales proceden. -/
def permanenciaDeLosDerechos (v : ValorConDerechos) : Nat :=
  permanenciaHasta1996 v.fechaDeAdquisicion

/-- [LIRPF DT9.1.1.a)] Los derechos no tienen permanencia propia: heredan la del valor de procedencia. -/
theorem permanenciaDeLosDerechos_heredaLaDelValor (v : ValorConDerechos) :
    permanenciaDeLosDerechos v = permanenciaHasta1996 v.fechaDeAdquisicion := rfl

/-- [LIRPF DT9.1.1.a)] Unos derechos de suscripción de un valor adquirido el 15 de junio de 1990 tienen
siete años de permanencia, los mismos que el valor. -/
example : permanenciaDeLosDerechos ⟨⟨1990, 6, 15⟩, 100⟩ = 7 := by decide

/-- [LIRPF DT9.1.1.a)] Período de permanencia de una mejora: los años entre la fecha en que se realizó y
el 31 de diciembre de 1996, redondeados por exceso. -/
def permanenciaDeLaMejora (fechaDeLaMejora : Fecha) : Nat :=
  permanenciaHasta1996 fechaDeLaMejora

/-- [LIRPF DT9.1.1.a)] Una mejora de 1985 tiene doce años de permanencia a 31-12-1996 y una de 1990,
siete: no heredan la fecha del bien mejorado. -/
theorem mejora_cuentaDesdeSuPropiaFecha :
    permanenciaDeLaMejora ⟨1985, 3, 1⟩ = 12 ∧ permanenciaDeLaMejora ⟨1990, 3, 1⟩ = 7 := by
  constructor <;> decide

/-- [LIRPF DT9.1.1.a)] La mejora de 1985 deja su parte no sujeta y la de 1990 la reduce en cinco años al
11,11 por ciento: la misma clase de elemento da resultados distintos por la fecha de la mejora. -/
theorem mejora_reduceSegunSuFecha :
    reduccionPorAbatimiento .inmueble (permanenciaDeLaMejora ⟨1985, 3, 1⟩) (euros 30000) =
      euros 30000 ∧
    reduccionPorAbatimiento .inmueble (permanenciaDeLaMejora ⟨1990, 3, 1⟩) (euros 30000) =
      euros 16665 := by
  constructor <;> decide

/-! ### Elementos no afectos a actividades económicas (apartado 2) -/

/-- [LIRPF DT9.2] La desafectación de la actividad económica se produjo con más de tres años de
antelación a la transmisión: se toma la desafectación desplazada tres años, que ha de ser anterior a la
transmisión. -/
def masDeTresAniosDeAntelacion (desafectacion fechaDeTransmision : Fecha) : Bool :=
  (masAnios desafectacion 3).lt fechaDeTransmision

/-- [LIRPF DT9.2] El elemento es no afecto a actividades económicas si nunca estuvo afecto o si la
desafectación se produjo con más de tres años de antelación a la transmisión. -/
def esNoAfecto (desafectacion : Option Fecha) (fechaDeTransmision : Fecha) : Bool :=
  match desafectacion with
  | none => true
  | some f => masDeTresAniosDeAntelacion f fechaDeTransmision

/-- [LIRPF DT9.2] El elemento patrimonial se considera no afecto a actividades económicas. -/
def EsNoAfecto (desafectacion : Option Fecha) (fechaDeTransmision : Fecha) : Prop :=
  esNoAfecto desafectacion fechaDeTransmision = true

instance (d : Option Fecha) (t : Fecha) : Decidable (EsNoAfecto d t) :=
  inferInstanceAs (Decidable (esNoAfecto d t = true))

/-- [LIRPF DT9.2] Un elemento que nunca estuvo afecto es no afecto. -/
example : EsNoAfecto none ⟨2016, 5, 20⟩ := by decide

/-- [LIRPF DT9.2] Una desafectación del 15 de junio de 2010 con transmisión del 16 de junio de 2013
antecede en más de tres años: el elemento es no afecto. -/
example : EsNoAfecto (some ⟨2010, 6, 15⟩) ⟨2013, 6, 16⟩ := by decide

/-- [LIRPF DT9.2] La misma desafectación con transmisión del 15 de junio de 2013 solo antecede en tres
años justos: el elemento sigue afecto y queda fuera del régimen transitorio. -/
example : ¬ EsNoAfecto (some ⟨2010, 6, 15⟩) ⟨2013, 6, 15⟩ := by decide

/-- [LIRPF DT9.2] Una desafectación un año antes de la transmisión deja el elemento afecto. -/
example : ¬ EsNoAfecto (some ⟨2012, 1, 1⟩) ⟨2013, 1, 1⟩ := by decide

/-- [LIRPF DT9.2] Lo que nunca estuvo afecto a una actividad económica es no afecto en cualquier fecha. -/
theorem esNoAfecto_de_loQueNuncaEstuvoAfecto (fechaDeTransmision : Fecha) :
    esNoAfecto none fechaDeTransmision = true := rfl

/-- [LIRPF DT9.2] Una desafectación del mismo día de la transmisión nunca antecede en más de tres años. -/
theorem desafectacion_elMismoDia (f : Fecha) : masDeTresAniosDeAntelacion f f = false := by
  have h1 : ¬ (f.anio + 3 < f.anio) := by omega
  unfold masDeTresAniosDeAntelacion masAnios Fecha.lt
  simp [h1]

/-- [LIRPF DT9.2] Una desafectación con tres años o menos de antelación deja el elemento afecto, y
entonces la disposición no se aplica aunque se hubiera adquirido antes de 1995: el apartado 2 no es un
requisito de la ganancia, sino de la propia entrada en el régimen. -/
theorem desafectacionSinAntelacion_excluyeElRegimen (adquisicion f fechaDeTransmision : Fecha)
    (h : masDeTresAniosDeAntelacion f fechaDeTransmision = false) :
    enElAmbito adquisicion (esNoAfecto (some f) fechaDeTransmision) = false := by
  unfold enElAmbito esNoAfecto
  simp [h]

/-! ## DT 12.ª. Planes de pensiones, mutualidades de previsión social y planes de previsión asegurados -/

/-- [LIRPF DT12] Sistemas de previsión social a los que alcanza el régimen transitorio: los tres del
título de la disposición. -/
inductive SistemaDePrevision where
  /-- Plan de pensiones (art. 51.1 LIRPF). -/
  | planDePensiones
  /-- Mutualidad de previsión social (art. 51.2 LIRPF). -/
  | mutualidadDePrevisionSocial
  /-- Plan de previsión asegurado (art. 51.3 LIRPF). -/
  | planDePrevisionAsegurado
  /-- Cualquier otro instrumento de previsión. -/
  | otro
  deriving Repr, DecidableEq

/-- [LIRPF DT12] El sistema es uno de los tres que la disposición regula. -/
def esSistemaDePrevisionSocial : SistemaDePrevision → Bool
  | .otro => false
  | _ => true

/-- [LIRPF DT12] ¿Estamos ante un sistema de previsión social de los del régimen transitorio? -/
def EsSistemaDePrevisionSocial (s : SistemaDePrevision) : Prop := esSistemaDePrevisionSocial s = true

instance (s : SistemaDePrevision) : Decidable (EsSistemaDePrevisionSocial s) :=
  inferInstanceAs (Decidable (esSistemaDePrevisionSocial s = true))

/-- [LIRPF DT12] Un plan de previsión asegurado está cubierto. -/
example : EsSistemaDePrevisionSocial .planDePrevisionAsegurado := by decide

/-- [LIRPF DT12] Un plan individual de ahorro sistemático no es un sistema de previsión social de esta
disposición. -/
example : ¬ EsSistemaDePrevisionSocial .otro := by decide

/-- [LIRPF DT12] Prestación percibida de un sistema de previsión social. -/
structure PrestacionDePrevision where
  /-- Sistema del que procede la prestación. -/
  sistema : SistemaDePrevision
  /-- Ejercicio en que acaeció la contingencia. -/
  anioDeLaContingencia : Nat
  /-- Ejercicio en que se percibe la prestación. -/
  anioDeCobro : Nat
  /-- Importe percibido. -/
  importe : Centimos
  /-- [LIRPF DT12.2] Parte del importe correspondiente a aportaciones realizadas hasta el 31 de
  diciembre de 2006. -/
  parteDeAportacionesHasta2006 : Centimos
  /-- La prestación se percibe en forma de capital (pago único). -/
  enFormaDeCapital : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DT12.4] Último ejercicio en que cabe aplicar el régimen transitorio: el de la contingencia o
los dos siguientes; para las contingencias de los ejercicios 2011 a 2014, hasta la finalización del
octavo ejercicio siguiente; y para las de 2010 o anteriores, hasta el 31 de diciembre de 2018. -/
def ultimoEjercicioDelRegimen (anioDeLaContingencia : Nat) : Nat :=
  if anioDeLaContingencia ≤ 2010 then 2018
  else if anioDeLaContingencia ≤ 2014 then anioDeLaContingencia + 8
  else anioDeLaContingencia + 2

/-- [LIRPF DT12.4] Una contingencia de 2014 se admite hasta 2022 (el octavo ejercicio siguiente). -/
example : ultimoEjercicioDelRegimen 2014 = 2022 := by decide

/-- [LIRPF DT12.4] Una contingencia de 2015 solo se admite hasta 2017: los dos ejercicios siguientes. -/
example : ultimoEjercicioDelRegimen 2015 = 2017 := by decide

/-- [LIRPF DT12.4] Una contingencia de 2009 se admite hasta el 31 de diciembre de 2018. -/
example : ultimoEjercicioDelRegimen 2009 = 2018 := by decide

/-- [LIRPF DT12.4] El régimen alcanza siempre el ejercicio de la contingencia y los dos siguientes. -/
theorem ultimoEjercicioDelRegimen_cubreDos (anioDeLaContingencia : Nat) :
    anioDeLaContingencia + 2 ≤ ultimoEjercicioDelRegimen anioDeLaContingencia := by
  unfold ultimoEjercicioDelRegimen
  by_cases h1 : anioDeLaContingencia ≤ 2010
  · rw [ite_eq_left h1]
    omega
  · rw [ite_eq_right h1]
    by_cases h2 : anioDeLaContingencia ≤ 2014
    · rw [ite_eq_left h2]
      omega
    · rw [ite_eq_right h2]
      omega

/-- [LIRPF DT12.4] El plazo no crece con el año de la contingencia: una contingencia de 2014 admite la
prestación hasta 2022 y una de 2015, posterior, solo hasta 2017. -/
theorem ultimoEjercicioDelRegimen_no_es_monotono :
    ultimoEjercicioDelRegimen 2015 < ultimoEjercicioDelRegimen 2014 := by decide

/-- [LIRPF DT12.4] Una contingencia de 2015 percibida en 2018 queda fuera del régimen, aunque una de 2014
percibida en 2022 quede dentro. -/
theorem plazo_delQuince_frente_al_delCatorce :
    ultimoEjercicioDelRegimen 2015 < 2018 ∧ 2022 ≤ ultimoEjercicioDelRegimen 2014 := by
  constructor <;> decide

/-- [LIRPF DT12] ¿Se admite la prestación en el régimen transitorio? Exige un sistema de previsión
social de los del título y que la prestación se perciba en el ejercicio de la contingencia, en los dos
siguientes o dentro del plazo especial del apartado 4. -/
def admiteElRegimen (p : PrestacionDePrevision) : Bool :=
  esSistemaDePrevisionSocial p.sistema && p.anioDeLaContingencia ≤ p.anioDeCobro &&
    p.anioDeCobro ≤ ultimoEjercicioDelRegimen p.anioDeLaContingencia

/-- [LIRPF DT12] La prestación se admite en el régimen transitorio. -/
def AdmiteElRegimen (p : PrestacionDePrevision) : Prop := admiteElRegimen p = true

instance (p : PrestacionDePrevision) : Decidable (AdmiteElRegimen p) :=
  inferInstanceAs (Decidable (admiteElRegimen p = true))

/-- [LIRPF DT12.4] Una contingencia de 2005 percibida en 2018 se admite: las contingencias de 2010 o
anteriores llegan hasta el 31 de diciembre de 2018. -/
example : AdmiteElRegimen
    { sistema := .planDePensiones, anioDeLaContingencia := 2005, anioDeCobro := 2018,
      importe := euros 100000, parteDeAportacionesHasta2006 := euros 100000,
      enFormaDeCapital := true } := by decide

/-- [LIRPF DT12.4] La misma contingencia de 2005 percibida en 2019 ya no se admite. -/
example : ¬ AdmiteElRegimen
    { sistema := .planDePensiones, anioDeLaContingencia := 2005, anioDeCobro := 2019,
      importe := euros 100000, parteDeAportacionesHasta2006 := euros 100000,
      enFormaDeCapital := true } := by decide

/-- [LIRPF DT12.4] Una contingencia de 2016 percibida en 2019 está fuera: solo alcanza hasta 2018. -/
example : ¬ AdmiteElRegimen
    { sistema := .mutualidadDePrevisionSocial, anioDeLaContingencia := 2016, anioDeCobro := 2019,
      importe := euros 50000, parteDeAportacionesHasta2006 := euros 20000,
      enFormaDeCapital := true } := by decide

/-- [LIRPF DT12] Un instrumento de previsión distinto de los tres del título no entra en el régimen. -/
example : ¬ AdmiteElRegimen
    { sistema := .otro, anioDeLaContingencia := 2005, anioDeCobro := 2006,
      importe := euros 50000, parteDeAportacionesHasta2006 := euros 50000,
      enFormaDeCapital := true } := by decide

/-- [LIRPF DT12.1] [LIRPF DT12.2] Base de la reducción del art. 17 del texto refundido vigente a 31 de
diciembre de 2006: la prestación íntegra si la contingencia acaeció antes del 1 de enero de 2007
(apartado 1) y solo la parte correspondiente a aportaciones realizadas hasta el 31 de diciembre de 2006
si acaeció después (apartado 2). -/
def baseDeLaReduccion (p : PrestacionDePrevision) : Centimos :=
  if p.anioDeLaContingencia < 2007 then p.importe else p.parteDeAportacionesHasta2006

/-- [LIRPF DT12.1] Una contingencia anterior a 2007 se reduce sobre la prestación íntegra. -/
theorem baseDeLaReduccion_contingenciaAnteriorA2007 (p : PrestacionDePrevision)
    (h : p.anioDeLaContingencia < 2007) : baseDeLaReduccion p = p.importe := by
  unfold baseDeLaReduccion
  rw [ite_eq_left h]

/-- [LIRPF DT12.2] Una contingencia de 2007 o posterior se reduce solo sobre la parte de aportaciones
hasta el 31 de diciembre de 2006. -/
theorem baseDeLaReduccion_contingenciaDesde2007 (p : PrestacionDePrevision)
    (h : ¬ (p.anioDeLaContingencia < 2007)) :
    baseDeLaReduccion p = p.parteDeAportacionesHasta2006 := by
  unfold baseDeLaReduccion
  rw [ite_eq_right h]

/-- [LIRPF DT12.1] Porcentaje de reducción del art. 17 del texto refundido vigente a 31 de diciembre de
2006 para las prestaciones percibidas en forma de capital: el 40 por ciento, que es el que el propio
texto consolidado identifica en su exposición de motivos como la reducción que esta ley eliminó.
Interpretación: la DT 12.ª no reproduce la cuantía ni los requisitos de la reducción del art. 17: remite
a ellos. El porcentaje se recibe como parámetro (`porcentaje`) en `reduccionDelArt17` y este valor es el
del régimen anterior; la exigencia de percibir la prestación en forma de capital se apoya en el mismo
pasaje, que la refiere a «las retiradas del sistema del capital acumulado en forma de pago único».
Caso: 100.000 € percibidos en forma de capital de una prestación con aportaciones de 2005 se reducen en
40.000 €; los mismos 100.000 € percibidos como renta vitalicia no admiten reducción alguna.
Fuente: art. 17.2.b) del texto refundido aprobado por el Real Decreto Legislativo 3/2004
(BOE-A-2004-4347): «El 40 por ciento de reducción en el caso de las prestaciones establecidas en el
artículo 16.2.a) de esta ley, excluidas las previstas en el apartado 5.o, que se perciban en forma de
capital»; BOE-A-2006-20764, exposición de motivos IV: «se elimina la reducción del 40 por ciento
anteriormente vigente para las retiradas del sistema del capital acumulado en forma de pago único», y
DT 12.ª, apartados 1 y 2 («podrán aplicar el régimen financiero y, en su caso, aplicar la reducción»). -/
def porcentajeDelRegimenAnterior : PuntosBasicos := 4000

/-- [LIRPF DT12.1] [LIRPF DT12.2] [LIRPF DT12.4] Reducción del art. 17 del texto refundido vigente a 31
de diciembre de 2006: solo si la prestación se admite en el régimen transitorio, se percibe en forma de
capital y sobre la base del apartado 1 o del apartado 2. -/
def reduccionDelArt17 (p : PrestacionDePrevision) (porcentaje : PuntosBasicos :=
    porcentajeDelRegimenAnterior) : Centimos :=
  if !admiteElRegimen p then 0
  else if p.enFormaDeCapital then aplicarPB (baseDeLaReduccion p) porcentaje
  else 0

/-- [LIRPF DT12.1] Una prestación de 100.000 € con contingencia de 2005 percibida en forma de capital se
reduce en 40.000 €. -/
example : reduccionDelArt17
    { sistema := .planDePensiones, anioDeLaContingencia := 2005, anioDeCobro := 2006,
      importe := euros 100000, parteDeAportacionesHasta2006 := euros 100000,
      enFormaDeCapital := true } = euros 40000 := by decide

/-- [LIRPF DT12] La misma prestación percibida como renta no admite la reducción. -/
example : reduccionDelArt17
    { sistema := .planDePensiones, anioDeLaContingencia := 2005, anioDeCobro := 2006,
      importe := euros 100000, parteDeAportacionesHasta2006 := euros 100000,
      enFormaDeCapital := false } = 0 := by decide

/-- [LIRPF DT12.2] Una contingencia de 2010 con 30.000 € de aportaciones hasta 2006 sobre una prestación
de 100.000 € se reduce solo sobre esos 30.000 €: 12.000 € y no 40.000 €. -/
example : reduccionDelArt17
    { sistema := .planDePrevisionAsegurado, anioDeLaContingencia := 2010, anioDeCobro := 2011,
      importe := euros 100000, parteDeAportacionesHasta2006 := euros 30000,
      enFormaDeCapital := true } = euros 12000 := by decide

/-- [LIRPF DT12.1] La reducción nunca supera la prestación percibida: es un porcentaje de la base del
apartado 1 o de la parte de aportaciones del apartado 2. -/
theorem reduccionDelArt17_cota (p : PrestacionDePrevision) (porcentaje : PuntosBasicos)
    (hporcentaje : porcentaje ≤ 10000) (hparte : p.parteDeAportacionesHasta2006 ≤ p.importe) :
    reduccionDelArt17 p porcentaje ≤ p.importe := by
  unfold reduccionDelArt17
  by_cases h1 : admiteElRegimen p = true
  · rw [ite_eq_right (by simp [h1])]
    by_cases h2 : p.enFormaDeCapital = true
    · rw [ite_eq_left h2]
      unfold baseDeLaReduccion aplicarPB
      by_cases h3 : p.anioDeLaContingencia < 2007
      · rw [ite_eq_left h3]
        exact parte_alicuota_cota p.importe porcentaje 10000 hporcentaje (by decide)
      · rw [ite_eq_right h3]
        exact Nat.le_trans
          (parte_alicuota_cota p.parteDeAportacionesHasta2006 porcentaje 10000 hporcentaje (by decide))
          hparte
    · rw [ite_eq_right h2]
      exact Nat.zero_le p.importe
  · rw [ite_eq_left (by simp [h1])]
    exact Nat.zero_le p.importe

/-- [LIRPF DT12.4] Fuera del plazo del apartado 4 no hay reducción, aunque la prestación venga de
aportaciones de 2005 percibidas en forma de capital. -/
theorem reduccionDelArt17_fueraDelPlazo (p : PrestacionDePrevision) (porcentaje : PuntosBasicos)
    (h : admiteElRegimen p = false) : reduccionDelArt17 p porcentaje = 0 := by
  unfold reduccionDelArt17
  simp [h]

/-! ### Aportaciones pendientes de reducción (apartado 3) -/

/-- [LIRPF DT12.3] Cantidades aportadas a sistemas de previsión social antes del 1 de enero de 2007 y
pendientes a esa fecha de reducción en la base imponible por insuficiencia de la misma. -/
structure AportacionPendiente where
  /-- Ejercicio en que se realizó la aportación. -/
  anioDeLaAportacion : Nat
  /-- A 1 de enero de 2007 la aportación seguía pendiente de reducción por insuficiencia de la base
  imponible. -/
  pendienteDeReduccionA1DeEneroDe2007 : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DT12.3] El límite del art. 52.1.a) no se aplica a las cantidades aportadas antes de 2007 que
seguían pendientes de reducción a 1 de enero de 2007. -/
def sinElLimiteDelArt52 (a : AportacionPendiente) : Bool :=
  a.anioDeLaAportacion < 2007 && a.pendienteDeReduccionA1DeEneroDe2007

/-- [LIRPF DT12.3] La aportación queda fuera del límite del art. 52.1.a). -/
def SinElLimiteDelArt52 (a : AportacionPendiente) : Prop := sinElLimiteDelArt52 a = true

instance (a : AportacionPendiente) : Decidable (SinElLimiteDelArt52 a) :=
  inferInstanceAs (Decidable (sinElLimiteDelArt52 a = true))

/-- [LIRPF DT12.3] Una aportación de 2005 pendiente a 1 de enero de 2007 queda fuera del límite. -/
example : SinElLimiteDelArt52
    { anioDeLaAportacion := 2005, pendienteDeReduccionA1DeEneroDe2007 := true } := by decide

/-- [LIRPF DT12.3] Una aportación de 2007 no queda fuera del límite: la disposición exige aportaciones
anteriores al 1 de enero de 2007. -/
example : ¬ SinElLimiteDelArt52
    { anioDeLaAportacion := 2007, pendienteDeReduccionA1DeEneroDe2007 := true } := by decide

/-- [LIRPF DT12.3] Una aportación de 2005 que ya se redujo entonces no queda fuera del límite. -/
example : ¬ SinElLimiteDelArt52
    { anioDeLaAportacion := 2005, pendienteDeReduccionA1DeEneroDe2007 := false } := by decide

/-- [LIRPF DT12.3] Reducción aplicable a la cantidad pendiente: íntegra si la aportación queda fuera del
límite del art. 52.1.a) y limitada por él en otro caso. -/
def reduccionAplicable (a : AportacionPendiente) (pendiente limiteDelArt52 : Centimos) : Centimos :=
  if sinElLimiteDelArt52 a then pendiente else minCentimos pendiente limiteDelArt52

/-- [LIRPF DT12.3] Con la aportación a cubierto, los 8.000 € pendientes de una aportación de 2005 se
reducen íntegros aunque el límite del art. 52.1.a) sea de 3.000 €. -/
example : reduccionAplicable
    { anioDeLaAportacion := 2005, pendienteDeReduccionA1DeEneroDe2007 := true } (euros 8000) (euros 3000) =
    euros 8000 := by decide

/-- [LIRPF DT12.3] Sin el régimen transitorio, los mismos 8.000 € se reducen solo hasta el límite de
3.000 €. -/
example : reduccionAplicable
    { anioDeLaAportacion := 2008, pendienteDeReduccionA1DeEneroDe2007 := true } (euros 8000) (euros 3000) =
    euros 3000 := by decide

/-- [LIRPF DT12.3] Fuera del límite se reduce la cantidad pendiente íntegra. -/
theorem reduccionAplicable_sinLimite (a : AportacionPendiente) (pendiente limiteDelArt52 : Centimos)
    (h : sinElLimiteDelArt52 a = true) : reduccionAplicable a pendiente limiteDelArt52 = pendiente := by
  unfold reduccionAplicable
  rw [ite_eq_left h]

/-- [LIRPF DT12.3] Con límite se reduce lo menor entre lo pendiente y el límite del art. 52.1.a). -/
theorem reduccionAplicable_conLimite (a : AportacionPendiente) (pendiente limiteDelArt52 : Centimos)
    (h : sinElLimiteDelArt52 a = false) :
    reduccionAplicable a pendiente limiteDelArt52 = minCentimos pendiente limiteDelArt52 := by
  unfold reduccionAplicable
  rw [ite_eq_right (by simpa using h)]

/-- [LIRPF DT12.3] La reducción nunca supera la cantidad pendiente. -/
theorem reduccionAplicable_cota (a : AportacionPendiente) (pendiente limiteDelArt52 : Centimos) :
    reduccionAplicable a pendiente limiteDelArt52 ≤ pendiente := by
  unfold reduccionAplicable
  by_cases h : sinElLimiteDelArt52 a = true
  · rw [ite_eq_left h]
    exact Nat.le_refl pendiente
  · rw [ite_eq_right (by simpa using h)]
    exact minCentimos_cotaIzquierda _ _

/-- [LIRPF DT12.3] Cuando el límite del art. 52.1.a) juega, la reducción no lo supera. -/
theorem reduccionAplicable_cotaDelLimite (a : AportacionPendiente) (pendiente limiteDelArt52 : Centimos)
    (h : sinElLimiteDelArt52 a = false) :
    reduccionAplicable a pendiente limiteDelArt52 ≤ limiteDelArt52 := by
  rw [reduccionAplicable_conLimite a pendiente limiteDelArt52 h]
  exact minCentimos_cotaDerecha _ _

/-! ## DT 22.ª. Indemnizaciones por despido exentas -/

/-- [LIRPF DT22.1] Fecha de entrada en vigor del Real Decreto-ley 3/2012, de 10 de febrero, de medidas
urgentes para la reforma del mercado laboral: el 12 de febrero de 2012.
Interpretación: la disposición no escribe la fecha de entrada en vigor del Real Decreto-ley, sino que
remite a ella; se toma el 12 de febrero de 2012, que es el que el propio texto consolidado declara como
fecha de efectos de la norma que introdujo este apartado, y el día de la publicación del Real Decreto-ley
(11 de febrero de 2012) más uno, conforme a su propia disposición final.
Caso: un despido comunicado el 11 de febrero de 2012 queda fuera del apartado 1 y otro el 12 de febrero
de 2012 queda dentro.
Fuente: BOE-A-2006-20764, DT 22.ª, apartado 1 («desde la entrada en vigor del Real Decreto-ley 3/2012, de
10 de febrero»), y nota de la disposición final 11.2 de la Ley 3/2012, de 6 de julio, que lo añade «con
efectos desde el 12 de febrero de 2012» (BOE-A-2012-9110); Real Decreto-ley 3/2012, de 10 de febrero
(BOE-A-2012-2466), disposición final quinta. -/
def entradaEnVigorDelRDL3de2012 : Fecha := ⟨2012, 2, 12⟩

/-- [LIRPF DT22.1] Ventana de los despidos comprendidos: desde la entrada en vigor del Real Decreto-ley
3/2012 y hasta el día de la entrada en vigor de la Ley 3/2012, de 6 de julio, de medidas urgentes para la
reforma del mercado laboral. -/
structure VentanaDelDespido where
  /-- Primer día comprendido. -/
  desde : Fecha
  /-- Día de entrada en vigor de la Ley 3/2012, a la que remite el final de la ventana. -/
  hasta : Fecha
  deriving Repr, DecidableEq

/-- [LIRPF DT22.1] Ventana del apartado 1 con la entrada en vigor del Real Decreto-ley 3/2012 como primer
día; el último lo fija la entrada en vigor de la Ley 3/2012, que el texto no escribe. -/
def ventanaDelApartado1 (hasta : Fecha) : VentanaDelDespido :=
  { desde := entradaEnVigorDelRDL3de2012, hasta := hasta }

/-- [LIRPF DT22.1] ¿Cae el despido dentro de la ventana? El último día queda dentro solo si el criterio
`ventanaDeLaDT22IncluyeElUltimoDia` lo admite. -/
def enLaVentana (v : VentanaDelDespido) (fecha : Fecha) (c : Criterios := {}) : Bool :=
  v.desde.le fecha &&
    (if c.ventanaDeLaDT22IncluyeElUltimoDia then fecha.le v.hasta else fecha.lt v.hasta)

/-- [LIRPF DT22.1] El despido cae dentro de la ventana del apartado 1. -/
def EnLaVentana (v : VentanaDelDespido) (fecha : Fecha) (c : Criterios := {}) : Prop :=
  enLaVentana v fecha c = true

instance (v : VentanaDelDespido) (f : Fecha) (c : Criterios) : Decidable (EnLaVentana v f c) :=
  inferInstanceAs (Decidable (enLaVentana v f c = true))

/-- [LIRPF DT22.1] Con la ventana cerrada el 8 de julio de 2012, un despido del 1 de marzo de 2012 está
dentro. -/
example : EnLaVentana (ventanaDelApartado1 ⟨2012, 7, 8⟩) ⟨2012, 3, 1⟩ := by decide

/-- [LIRPF DT22.1] Un despido del 11 de febrero de 2012 queda fuera: el Real Decreto-ley 3/2012 aún no
estaba en vigor. -/
example : ¬ EnLaVentana (ventanaDelApartado1 ⟨2012, 7, 8⟩) ⟨2012, 2, 11⟩ := by decide

/-- [LIRPF DT22.1] El propio día del cierre de la ventana queda fuera con el criterio adoptado, porque
desde esa fecha rige ya la Ley 3/2012. -/
example : ¬ EnLaVentana (ventanaDelApartado1 ⟨2012, 7, 8⟩) ⟨2012, 7, 8⟩ := by decide

/-- [LIRPF DT22.1] Con el otro criterio, el día del cierre de la ventana se incluye. -/
example : EnLaVentana (ventanaDelApartado1 ⟨2012, 7, 8⟩) ⟨2012, 7, 8⟩
    { ventanaDeLaDT22IncluyeElUltimoDia := true } := by decide

/-- [LIRPF DT22.1] Despido con la cuantía que habría correspondido por improcedente y el reconocimiento
empresarial. -/
structure DespidoConReconocimiento where
  /-- Fecha del despido. -/
  fechaDelDespido : Fecha
  /-- Cuantía de la indemnización percibida. -/
  cuantiaPercibida : Centimos
  /-- Cuantía que habría correspondido si el despido se hubiera declarado improcedente. -/
  cuantiaQueHabriaCorrespondidoPorImprocedente : Centimos
  /-- El empresario reconoce la improcedencia en el momento de la comunicación del despido o en otro
  anterior al acto de conciliación. -/
  reconocimientoEmpresarialAntesDeLaConciliacion : Bool
  /-- Extinción de mutuo acuerdo en el marco de planes o sistemas colectivos de bajas incentivadas. -/
  mutuoAcuerdoEnPlanDeBajasIncentivadas : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DT22.1] Procede la exención del apartado 1: despido dentro de la ventana, con reconocimiento
empresarial y sin extinción de mutuo acuerdo en un plan o sistema colectivo de bajas incentivadas. -/
def procedeLaExencion (v : VentanaDelDespido) (d : DespidoConReconocimiento) (c : Criterios := {}) :
    Bool :=
  enLaVentana v d.fechaDelDespido c && d.reconocimientoEmpresarialAntesDeLaConciliacion &&
    !d.mutuoAcuerdoEnPlanDeBajasIncentivadas

/-- [LIRPF DT22.1] Procede la exención del apartado 1. -/
def ProcedeLaExencion (v : VentanaDelDespido) (d : DespidoConReconocimiento) (c : Criterios := {}) :
    Prop :=
  procedeLaExencion v d c = true

instance (v : VentanaDelDespido) (d : DespidoConReconocimiento) (c : Criterios) :
    Decidable (ProcedeLaExencion v d c) :=
  inferInstanceAs (Decidable (procedeLaExencion v d c = true))

/-- [LIRPF DT22.1] Procede la exención con reconocimiento empresarial, dentro de la ventana y sin plan de
bajas incentivadas. -/
example : ProcedeLaExencion (ventanaDelApartado1 ⟨2012, 7, 8⟩)
    { fechaDelDespido := ⟨2012, 3, 1⟩, cuantiaPercibida := euros 40000,
      cuantiaQueHabriaCorrespondidoPorImprocedente := euros 45000,
      reconocimientoEmpresarialAntesDeLaConciliacion := true,
      mutuoAcuerdoEnPlanDeBajasIncentivadas := false } := by decide

/-- [LIRPF DT22.1] Un despido de 2011, anterior a la entrada en vigor del Real Decreto-ley 3/2012, no
tiene la exención del apartado 1 aunque el empresario reconozca la improcedencia. -/
example : ¬ ProcedeLaExencion (ventanaDelApartado1 ⟨2012, 7, 8⟩)
    { fechaDelDespido := ⟨2011, 3, 1⟩, cuantiaPercibida := euros 40000,
      cuantiaQueHabriaCorrespondidoPorImprocedente := euros 45000,
      reconocimientoEmpresarialAntesDeLaConciliacion := true,
      mutuoAcuerdoEnPlanDeBajasIncentivadas := false } := by decide

/-- [LIRPF DT22.1] Cuantía exenta de la indemnización: la que no exceda de la que habría correspondido si
el despido se hubiera declarado improcedente, y cero si no procede la exención. -/
def exencionPorDespido (v : VentanaDelDespido) (d : DespidoConReconocimiento) (c : Criterios := {}) :
    Centimos :=
  if procedeLaExencion v d c then
    minCentimos d.cuantiaPercibida d.cuantiaQueHabriaCorrespondidoPorImprocedente
  else 0

/-- [LIRPF DT22.1] 40.000 € percibidos con una improcedencia de 45.000 € quedan exentos por los 40.000 €
íntegros: la exención no distingue la cuantía efectivamente cobrada. -/
example : exencionPorDespido (ventanaDelApartado1 ⟨2012, 7, 8⟩)
    { fechaDelDespido := ⟨2012, 3, 1⟩, cuantiaPercibida := euros 40000,
      cuantiaQueHabriaCorrespondidoPorImprocedente := euros 45000,
      reconocimientoEmpresarialAntesDeLaConciliacion := true,
      mutuoAcuerdoEnPlanDeBajasIncentivadas := false } = euros 40000 := by decide

/-- [LIRPF DT22.1] 40.000 € percibidos con una improcedencia de 30.000 € quedan exentos solo por los
30.000 €: el exceso tributa. -/
example : exencionPorDespido (ventanaDelApartado1 ⟨2012, 7, 8⟩)
    { fechaDelDespido := ⟨2012, 3, 1⟩, cuantiaPercibida := euros 40000,
      cuantiaQueHabriaCorrespondidoPorImprocedente := euros 30000,
      reconocimientoEmpresarialAntesDeLaConciliacion := true,
      mutuoAcuerdoEnPlanDeBajasIncentivadas := false } = euros 30000 := by decide

/-- [LIRPF DT22.1] Sin reconocimiento empresarial no hay exención, aunque la cuantía sea la de la
improcedencia. -/
example : exencionPorDespido (ventanaDelApartado1 ⟨2012, 7, 8⟩)
    { fechaDelDespido := ⟨2012, 3, 1⟩, cuantiaPercibida := euros 40000,
      cuantiaQueHabriaCorrespondidoPorImprocedente := euros 45000,
      reconocimientoEmpresarialAntesDeLaConciliacion := false,
      mutuoAcuerdoEnPlanDeBajasIncentivadas := false } = 0 := by decide

/-- [LIRPF DT22.1] El mutuo acuerdo en un plan de bajas incentivadas excluye la exención aunque haya
reconocimiento. -/
example : exencionPorDespido (ventanaDelApartado1 ⟨2012, 7, 8⟩)
    { fechaDelDespido := ⟨2012, 3, 1⟩, cuantiaPercibida := euros 40000,
      cuantiaQueHabriaCorrespondidoPorImprocedente := euros 45000,
      reconocimientoEmpresarialAntesDeLaConciliacion := true,
      mutuoAcuerdoEnPlanDeBajasIncentivadas := true } = 0 := by decide

/-- [LIRPF DT22.1] La exención del apartado 1 nunca supera la cuantía que habría correspondido por
improcedente: el precepto iguala el trato del despido reconocido y del declarado improcedente. -/
theorem exencionPorDespido_cotaImprocedente (v : VentanaDelDespido) (d : DespidoConReconocimiento)
    (c : Criterios) :
    exencionPorDespido v d c ≤ d.cuantiaQueHabriaCorrespondidoPorImprocedente := by
  unfold exencionPorDespido
  split
  · exact minCentimos_cotaDerecha _ _
  · exact Nat.zero_le _

/-- [LIRPF DT22.1] La exención tampoco supera lo efectivamente percibido. -/
theorem exencionPorDespido_cotaPercibida (v : VentanaDelDespido) (d : DespidoConReconocimiento)
    (c : Criterios) : exencionPorDespido v d c ≤ d.cuantiaPercibida := by
  unfold exencionPorDespido
  split
  · exact minCentimos_cotaIzquierda _ _
  · exact Nat.zero_le _

/-- [LIRPF DT22.1] El despido de mutuo acuerdo en un plan de bajas incentivadas no se exime: la
disposición lo excluye expresamente. -/
theorem mutuoAcuerdoEnPlanDeBajas_noSeExime (v : VentanaDelDespido) (d : DespidoConReconocimiento)
    (c : Criterios) (h : d.mutuoAcuerdoEnPlanDeBajasIncentivadas = true) :
    exencionPorDespido v d c = 0 := by
  simp [exencionPorDespido, procedeLaExencion, h]

/-! ### Expedientes de regulación de empleo (apartado 2) -/

/-- [LIRPF DT22.2] Primera fecha de aprobación por la autoridad competente comprendida: 8 de marzo de
2009. -/
def ochoDeMarzoDe2009 : Fecha := ⟨2009, 3, 8⟩

/-- [LIRPF DT22.2] Días de salario por año de servicio: cuarenta y cinco. -/
def diasDeSalarioPorAnioDeServicio : Nat := 45

/-- [LIRPF DT22.2] Máximo de mensualidades: cuarenta y dos. -/
def maximoDeMensualidades : Nat := 42

/-- [LIRPF DT22.2] Indemnización por despido o cese consecuencia de un expediente de regulación de empleo
aprobado por la autoridad competente. -/
structure CesePorExpediente where
  /-- Fecha de la aprobación del expediente por la autoridad competente. -/
  fechaDeAprobacion : Fecha
  /-- Cuantía de la indemnización percibida. -/
  cuantiaPercibida : Centimos
  /-- Salario diario. -/
  salarioDiario : Centimos
  /-- Años de servicio completos. -/
  aniosDeServicio : Nat
  /-- Meses de los períodos de tiempo inferiores a un año, que se prorratean. -/
  mesesInferioresAlAnio : Nat
  /-- Importe de una mensualidad de salario. -/
  mensualidad : Centimos
  deriving Repr, DecidableEq

/-- [LIRPF DT22.2] El expediente se aprobó por la autoridad competente a partir del 8 de marzo de 2009. -/
def aprobadoDesdeElOchoDeMarzoDe2009 (fechaDeAprobacion : Fecha) : Bool :=
  ochoDeMarzoDe2009.le fechaDeAprobacion

/-- [LIRPF DT22.2] El expediente se aprobó por la autoridad competente a partir del 8 de marzo de 2009. -/
def AprobadoDesdeElOchoDeMarzoDe2009 (fechaDeAprobacion : Fecha) : Prop :=
  aprobadoDesdeElOchoDeMarzoDe2009 fechaDeAprobacion = true

instance (f : Fecha) : Decidable (AprobadoDesdeElOchoDeMarzoDe2009 f) :=
  inferInstanceAs (Decidable (aprobadoDesdeElOchoDeMarzoDe2009 f = true))

/-- [LIRPF DT22.2] Un expediente aprobado el 8 de marzo de 2009 está comprendido: el texto dice «a partir
de». -/
example : AprobadoDesdeElOchoDeMarzoDe2009 ⟨2009, 3, 8⟩ := by decide

/-- [LIRPF DT22.2] Un expediente aprobado el 7 de marzo de 2009 queda fuera. -/
example : ¬ AprobadoDesdeElOchoDeMarzoDe2009 ⟨2009, 3, 7⟩ := by decide

/-- [LIRPF DT22.2] Días de salario computables: cuarenta y cinco por año de servicio, prorrateándose por
meses los períodos inferiores a un año. -/
def diasComputables (d : CesePorExpediente) : Nat :=
  d.aniosDeServicio * diasDeSalarioPorAnioDeServicio +
    d.mesesInferioresAlAnio * diasDeSalarioPorAnioDeServicio / 12

/-- [LIRPF DT22.2] Veinte años y seis meses dan 900 días más 22: 922 días de salario. -/
example : diasComputables
    { fechaDeAprobacion := ⟨2010, 1, 1⟩, cuantiaPercibida := euros 60000, salarioDiario := euros 60,
      aniosDeServicio := 20, mesesInferioresAlAnio := 6, mensualidad := euros 1800 } = 922 := by decide

/-- [LIRPF DT22.2] Cuantía exenta: la que no supere los días de salario computables, con el tope de
cuarenta y dos mensualidades, y sin exceder de lo percibido. Cero si el expediente es anterior al 8 de
marzo de 2009. -/
def exencionPorExpediente (d : CesePorExpediente) : Centimos :=
  if !aprobadoDesdeElOchoDeMarzoDe2009 d.fechaDeAprobacion then 0
  else
    minCentimos
      (minCentimos (d.salarioDiario * diasComputables d) (d.mensualidad * maximoDeMensualidades))
      d.cuantiaPercibida

/-- [LIRPF DT22.2] Un salario diario de 60 € con veinte años y seis meses da 922 días, 55.320 €, por
debajo de las 42 mensualidades de 1.800 € (75.600 €): se eximen los 55.320 €. -/
example : exencionPorExpediente
    { fechaDeAprobacion := ⟨2010, 1, 1⟩, cuantiaPercibida := euros 60000, salarioDiario := euros 60,
      aniosDeServicio := 20, mesesInferioresAlAnio := 6, mensualidad := euros 1800 } = euros 55320 := by
  decide

/-- [LIRPF DT22.2] Con un salario diario de 300 € y veinte años de servicio los 900 días darían 270.000
€, pero el tope de cuarenta y dos mensualidades de 6.000 € deja la exención en 252.000 €. -/
example : exencionPorExpediente
    { fechaDeAprobacion := ⟨2010, 1, 1⟩, cuantiaPercibida := euros 300000, salarioDiario := euros 300,
      aniosDeServicio := 20, mesesInferioresAlAnio := 0, mensualidad := euros 6000 } = euros 252000 := by
  decide

/-- [LIRPF DT22.2] Un expediente aprobado en 2008 no da derecho a la exención del apartado 2. -/
example : exencionPorExpediente
    { fechaDeAprobacion := ⟨2008, 6, 1⟩, cuantiaPercibida := euros 60000, salarioDiario := euros 60,
      aniosDeServicio := 20, mesesInferioresAlAnio := 6, mensualidad := euros 1800 } = 0 := by decide

/-- [LIRPF DT22.2] La exención del apartado 2 nunca supera las cuarenta y dos mensualidades. -/
theorem exencionPorExpediente_cotaMensualidades (d : CesePorExpediente) :
    exencionPorExpediente d ≤ d.mensualidad * maximoDeMensualidades := by
  unfold exencionPorExpediente
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (minCentimos_cotaIzquierda _ _) (minCentimos_cotaDerecha _ _)

/-- [LIRPF DT22.2] La exención tampoco supera lo percibido. -/
theorem exencionPorExpediente_cotaPercibida (d : CesePorExpediente) :
    exencionPorExpediente d ≤ d.cuantiaPercibida := by
  unfold exencionPorExpediente
  split
  · exact Nat.zero_le _
  · exact minCentimos_cotaDerecha _ _

/-- [LIRPF DT22.2] Sin superar el tope de las mensualidades, la exención es el importe de los días de
salario computables. -/
theorem exencionPorExpediente_dias (d : CesePorExpediente)
    (hAprobado : aprobadoDesdeElOchoDeMarzoDe2009 d.fechaDeAprobacion = true)
    (hTope : d.salarioDiario * diasComputables d ≤ d.mensualidad * maximoDeMensualidades)
    (hPercibido : d.salarioDiario * diasComputables d ≤ d.cuantiaPercibida) :
    exencionPorExpediente d = d.salarioDiario * diasComputables d := by
  unfold exencionPorExpediente
  rw [ite_eq_right (by simp [hAprobado])]
  simp only [minCentimos]
  simp [hTope, hPercibido]

/-! ### Límite de 180.000 euros del art. 7.e) (apartado 3) -/

/-- [LIRPF DT22.3] Fecha de referencia: 1 de agosto de 2014. -/
def unoDeAgostoDe2014 : Fecha := ⟨2014, 8, 1⟩

/-- [LIRPF DT22.3] Límite de la indemnización exenta del último párrafo del art. 7.e): 180.000 euros. -/
def limiteDeLaIndemnizacionExenta : Centimos := euros 180000

/-- [LIRPF DT22.3] Despido o cese con los datos que deciden si juega el límite de 180.000 euros. -/
structure DespidoYLimite where
  /-- Fecha del despido o cese. -/
  fechaDelDespido : Fecha
  /-- Deriva de un expediente de regulación de empleo aprobado con anterioridad al 1 de agosto de 2014. -/
  ereAprobadoAntesDel1DeAgostoDe2014 : Bool
  /-- Deriva de un despido colectivo en el que se comunicó la apertura del período de consultas a la
  autoridad laboral con anterioridad al 1 de agosto de 2014. -/
  consultasComunicadasAntesDel1DeAgostoDe2014 : Bool
  deriving Repr, DecidableEq

/-- [LIRPF DT22.3] El límite del último párrafo del art. 7.e) se aplica solo a los despidos producidos a
partir del 1 de agosto de 2014 que no deriven de un expediente aprobado ni de un despido colectivo con el
período de consultas comunicado antes de esa fecha. -/
def aplicaElLimiteDe180000 (l : DespidoYLimite) : Bool :=
  unoDeAgostoDe2014.le l.fechaDelDespido &&
    !(l.ereAprobadoAntesDel1DeAgostoDe2014 || l.consultasComunicadasAntesDel1DeAgostoDe2014)

/-- [LIRPF DT22.3] El límite de 180.000 euros del art. 7.e) se aplica al despido. -/
def AplicaElLimiteDe180000 (l : DespidoYLimite) : Prop := aplicaElLimiteDe180000 l = true

instance (l : DespidoYLimite) : Decidable (AplicaElLimiteDe180000 l) :=
  inferInstanceAs (Decidable (aplicaElLimiteDe180000 l = true))

/-- [LIRPF DT22.3] Un despido del 31 de julio de 2014 queda fuera del límite: el apartado 3 lo excluye
para los despidos producidos con anterioridad al 1 de agosto de 2014. -/
example : ¬ AplicaElLimiteDe180000
    { fechaDelDespido := ⟨2014, 7, 31⟩, ereAprobadoAntesDel1DeAgostoDe2014 := false,
      consultasComunicadasAntesDel1DeAgostoDe2014 := false } := by decide

/-- [LIRPF DT22.3] Un despido del 1 de agosto de 2014 sin expediente previo sí tiene el límite. -/
example : AplicaElLimiteDe180000
    { fechaDelDespido := ⟨2014, 8, 1⟩, ereAprobadoAntesDel1DeAgostoDe2014 := false,
      consultasComunicadasAntesDel1DeAgostoDe2014 := false } := by decide

/-- [LIRPF DT22.3] Un despido de 2015 que deriva de un expediente aprobado en 2013 queda fuera del
límite, aunque se produzca después del 1 de agosto de 2014. -/
example : ¬ AplicaElLimiteDe180000
    { fechaDelDespido := ⟨2015, 3, 1⟩, ereAprobadoAntesDel1DeAgostoDe2014 := true,
      consultasComunicadasAntesDel1DeAgostoDe2014 := false } := by decide

/-- [LIRPF DT22.3] Un despido colectivo de 2015 con el período de consultas comunicado en mayo de 2014
queda fuera del límite. -/
example : ¬ AplicaElLimiteDe180000
    { fechaDelDespido := ⟨2015, 3, 1⟩, ereAprobadoAntesDel1DeAgostoDe2014 := false,
      consultasComunicadasAntesDel1DeAgostoDe2014 := true } := by decide

/-- [LIRPF DT22.3] Cuantía exenta de la indemnización con el límite del art. 7.e): la menor entre la
exención procedente y los 180.000 euros cuando el límite se aplica, y la exención íntegra cuando no. -/
def exencionConElLimite (l : DespidoYLimite) (exencion : Centimos) : Centimos :=
  if aplicaElLimiteDe180000 l then minCentimos exencion limiteDeLaIndemnizacionExenta else exencion

/-- [LIRPF DT22.3] Una indemnización exenta de 250.000 € de un despido de 2015 queda en 180.000 €. -/
example : exencionConElLimite
    { fechaDelDespido := ⟨2015, 3, 1⟩, ereAprobadoAntesDel1DeAgostoDe2014 := false,
      consultasComunicadasAntesDel1DeAgostoDe2014 := false } (euros 250000) = euros 180000 := by decide

/-- [LIRPF DT22.3] La misma indemnización de un despido de 2013 no tiene límite. -/
example : exencionConElLimite
    { fechaDelDespido := ⟨2013, 3, 1⟩, ereAprobadoAntesDel1DeAgostoDe2014 := false,
      consultasComunicadasAntesDel1DeAgostoDe2014 := false } (euros 250000) = euros 250000 := by decide

/-- [LIRPF DT22.3] El límite solo puede aplicarse a despidos producidos a partir del 1 de agosto de 2014:
es requisito de su aplicación, no de su exclusión. -/
theorem aplicaElLimite_exigeFechaDesdeEl1DeAgosto (l : DespidoYLimite)
    (h : aplicaElLimiteDe180000 l = true) : unoDeAgostoDe2014.le l.fechaDelDespido = true := by
  have h' := h
  simp only [aplicaElLimiteDe180000, Bool.and_eq_true] at h'
  exact h'.1

/-- [LIRPF DT22.3] El límite solo puede aplicarse si no hay expediente aprobado ni período de consultas
comunicado antes del 1 de agosto de 2014. -/
theorem aplicaElLimite_exigeSinAntecedente (l : DespidoYLimite)
    (h : aplicaElLimiteDe180000 l = true) :
    (l.ereAprobadoAntesDel1DeAgostoDe2014 || l.consultasComunicadasAntesDel1DeAgostoDe2014) = false := by
  have h' := h
  simp only [aplicaElLimiteDe180000, Bool.and_eq_true] at h'
  simpa using h'.2

/-- [LIRPF DT22.3] Cumplidos los dos requisitos, el límite se aplica. -/
theorem aplicaElLimite_de (l : DespidoYLimite)
    (h1 : unoDeAgostoDe2014.le l.fechaDelDespido = true)
    (h2 : l.ereAprobadoAntesDel1DeAgostoDe2014 = false)
    (h3 : l.consultasComunicadasAntesDel1DeAgostoDe2014 = false) : aplicaElLimiteDe180000 l = true := by
  unfold aplicaElLimiteDe180000
  rw [h1, h2, h3]
  rfl

/-- [LIRPF DT22.3] El límite no amplía nunca la exención: solo la recorta hasta los 180.000 euros. -/
theorem exencionConElLimite_cota (l : DespidoYLimite) (exencion : Centimos) :
    exencionConElLimite l exencion ≤ exencion := by
  unfold exencionConElLimite
  split
  · exact minCentimos_cotaIzquierda _ _
  · exact Nat.le_refl exencion

/-- [LIRPF DT22.3] Aplicado el límite, la exención no supera los 180.000 euros. -/
theorem exencionConElLimite_cotaDelLimite (l : DespidoYLimite) (exencion : Centimos)
    (h : aplicaElLimiteDe180000 l = true) :
    exencionConElLimite l exencion ≤ limiteDeLaIndemnizacionExenta := by
  unfold exencionConElLimite
  rw [ite_eq_left h]
  exact minCentimos_cotaDerecha _ _

/-- [LIRPF DT22.3] Sin el límite, la exención queda como estaba: el apartado 3 solo excluye el límite,
no la exención del art. 7.e). -/
theorem exencionConElLimite_sinLimite (l : DespidoYLimite) (exencion : Centimos)
    (h : aplicaElLimiteDe180000 l = false) : exencionConElLimite l exencion = exencion := by
  unfold exencionConElLimite
  rw [ite_eq_right (by simpa using h)]

/-! ## Propuestas para el núcleo -/

/-- Las cuatro disposiciones comparten el cómputo de años entre dos fechas y el redondeo por exceso, que
este módulo define (`aniosTranscurridos`, `aniosRedondeadosPorExceso`, `masAnios`, `mismoMesYDia`). Si
otro módulo del IRPF necesita la misma aritmética de fechas —la DT 15.ª, la DT 18.ª y la DA 55.ª cuentan
plazos en años—, conviene moverla a `LeyEspanola/Nucleo/Calendario.lean` o a un `LeyEspanola/IRPF/`
compartido: hoy `LeyEspanola/Nucleo/Calendario.lean` solo tiene días hábiles y meses de fecha a fecha, y
no el cómputo de años ni el redondeo por exceso. No se mueve aquí porque AGENTS.md prohíbe tocar
`Nucleo/` desde un módulo de título. -/
theorem propuestaNucleo_aritmeticaDeFechas (a : Fecha) :
    aniosRedondeadosPorExceso a a = 0 := by
  unfold aniosRedondeadosPorExceso
  simp [mismoMesYDia, Nat.lt_irrefl]
