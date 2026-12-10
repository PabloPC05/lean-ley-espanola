import LeyEspanola.OtrosTributos.DigitalesYFinancieras

/-!
# Flujos completos del IDSD y del ITF

Este módulo no formaliza preceptos nuevos. Encadena, en escenarios de extremo a extremo, las
definiciones que ya declara `LeyEspanola/OtrosTributos/DigitalesYFinancieras.lean`, para comprobar
que los dos tributos se liquidan de punta a punta: que el resultado de cada paso alimenta al
siguiente sin que ninguna definición se dé por cumplida en falso y sin que la cadena pierda ni
invente un céntimo. Cuando un paso no se puede encadenar con la definición que lo formaliza, se dice
aquí —y no se toca el otro módulo—.

Los dos recorridos son la cadena de los arts. 5 a 15 de la Ley 4/2020 y la de los arts. 2 a 7 de la
Ley 5/2020:

1. **IDSD** ([IDSD 8.1], [IDSD 8.3], [IDSD 7.1], [IDSD 7.2], [IDSD 6], [IDSD 5], [IDSD 10.2],
   [IDSD 11], [IDSD 12], [IDSD 15.2]): los umbrales de 750.000.000 € de cifra de negocios y de
   3.000.000 € de ingresos digitales, con la elevación al año del párrafo segundo del art. 8.1 y con
   los importes del grupo del art. 8.3 → condición de contribuyente → localización de la prestación
   en el territorio por el dispositivo del usuario, en el momento que el art. 7.2 fija para cada
   servicio → supuestos de no sujeción del art. 6 → base imponible del art. 10.2 según el servicio →
   tipo del 3 por ciento → cuota íntegra, más la sanción del art. 15.2 por incumplir la obligación de
   localizar los dispositivos del art. 13.1.h).
2. **ITF** ([ITF 2.1], [ITF 2.1.b], [ITF 3.1], [ITF 3.2], [ITF 5.1], [ITF 5.3], [ITF 7]): la
   capitalización bursátil superior a 1.000 millones de euros a 1 de diciembre del año anterior →
   sujeción de la adquisición → exención del art. 3, con la comunicación al sujeto pasivo del art. 3.2
   cuando la exención la exige → base imponible, que es la contraprestación del art. 5.1 salvo que
   concurra el supuesto de hecho del art. 5.3, en cuyo caso es el saldo neto intradía multiplicado por
   la contraprestación media → tipo del 0,2 por ciento → cuota íntegra.

Cada flujo se comprueba con escenarios concretos —una plataforma que supera los dos umbrales, otra
que se queda en el umbral exacto, una intermediación no sujeta por el art. 6.c) con las dos lecturas
del criterio, una prestación que no se localiza en el territorio, el año de arranque de la actividad
con 365 y con 366 días, dos años de incumplimiento del art. 13.1.h), la entidad de un grupo del art.
8.3 y una transmisión de datos del art. 10.2.c); y, en el ITF, una compra ordinaria, la sociedad que
capitaliza exactamente 1.000 millones, el saldo neto intradía con y sin exenciones, la regla intradía
que no se aplica porque el sujeto pasivo no es el mismo y el día en que se compra y se vende lo
mismo— y con los teoremas de las secciones «Integración del flujo del IDSD», «Integración del flujo
del ITF» e «Integración entre los dos flujos», que van de un paso al siguiente y de una definición a
la otra.

Simplificación: las magnitudes del año natural anterior entran en el flujo ya calculadas —la cifra de
negocios y los ingresos digitales del art. 8.1, propios o del grupo—, y lo único que el flujo rehace
es la elevación al año del párrafo segundo del art. 8.1, que se aplica a la magnitud computable —la
del grupo si la hay— multiplicando por los días del año y dividiendo por los días de actividad. Los
días de actividad y los días del año son datos del expediente y no cifras que el flujo invente.
Caso: 500.000.000 € de cifra de negocios y 1.800.000 € de ingresos digitales en 219 días se
elevan a 833.333.333,33 € y 3.000.000 € con 365 días del año: el primer umbral se supera y el segundo
no, de modo que la entidad no es contribuyente y no paga; con 366 días los ingresos se elevan a
3.008.219,17 € y la misma entidad pasa a ser contribuyente.
Fuente: [IDSD 8.1, párrafo 2] y [IDSD DT]; [IDSD 8.3], que remite a los importes del grupo.

Simplificación: el expediente del ITF recibe la contraprestación del art. 5.1 ya formada —importe,
gastos y, en su caso, valor de cierre— y el supuesto intradía como la lista de adquisiciones y de
transmisiones del día; el flujo no reconstruye los precios de cada operación ni el cociente medio a
partir de las series de mercado.
Caso: una adquisición de 10.000 € con 50 € de comisión y 20 € de costes de infraestructura entra en
el flujo como una base de 10.000 € y una cuota de 20 €, no de 10.070 €.
Fuente: [ITF 5.1], párrafo primero.

## Desajustes del modelo encontrados

Desajuste del modelo: el interruptor de la sujeción del IDSD es un dato —el campo `porContribuyente`
de `Operacion`— y el art. 8 no lo alimenta, de modo que nada impide declarar sujeto a quien no supera
los umbrales ni dejar fuera a quien los supera. El flujo lo deriva en `Expediente.contribuyente` con
`superaLosUmbrales`, sobre las magnitudes ya elevadas al año, y no toca el otro módulo.
Caso: una entidad con 800.000.000 € de cifra de negocios y 4.000.000 € de ingresos digitales paga
22.500 € por una publicidad con base de 750.000 €; la misma entidad con 700.000.000 € de cifra de
negocios paga 0 € por la misma publicidad, porque el primer umbral no se alcanza.
Fuente: [IDSD 5] y [IDSD 8.1].

Desajuste del modelo: `cuotaIntegra` ([IDSD 12]) y `sancion` ([IDSD 15.2]) reciben la base y las
cifras de negocios sin consultar si la prestación está sujeta ni si la entidad es contribuyente. El
flujo pone la sujeción delante en `Expediente.cuota` —cero si la prestación no está sujeta— y calcula
la sanción sobre la magnitud del art. 8, que es la que el art. 15.2 manda tomar «tal y como se
establece en el artículo 8».
Caso: una publicidad con base de 750.000 € que no se localiza en el territorio paga 0 € de cuota en el
flujo, aunque `cuotaIntegra (euros 750000)` valga 22.500 €; y dos años de incumplimiento de una entidad
que supera los 750.000.000 € cuestan 800.000 € de sanción, calculados sobre la magnitud del art. 8 y no
sobre una cifra de negocios cualquiera.
Fuente: [IDSD 15.1], [IDSD 15.2] y [IDSD 13.1.h)].

Desajuste del modelo: `baseIntradia` ([ITF 5.3]) aplica el saldo neto y la contraprestación media sin
comprobar el supuesto de hecho del precepto —que las adquisiciones y transmisiones sean de un mismo
valor sujeto, las ordene o ejecute el mismo sujeto pasivo, se refieran a un mismo adquirente y se
liquiden en la misma fecha—. El flujo lo comprueba en `SupuestoIntradia.Aplica` y solo entonces
sustituye la base del art. 5.1.
Caso: las mismas 8.000 y 3.000 valores del día dan 125.000 € de base y 250 € de cuota si concurre el
supuesto, y 10.000 € de base y 20 € de cuota —la contraprestación del art. 5.1— si la adquisición la
ordena otro sujeto pasivo.
Fuente: [ITF 5.3], párrafo único, primera oración.

Desajuste del modelo: `ComunicacionDeExencion.Suficiente` ([ITF 3.2]) mide si la comunicación sirve y
`ExigeComunicacion` ([ITF 3.2]) dice qué exenciones la exigen, pero ninguna definición del módulo
cruza las dos piezas. El flujo las une en `exencionAplicable`: la exención se aplica si el precepto no
exige comunicación o si la comunicación es suficiente.
Caso: la creación de mercado ([ITF 3.1.g]) exime sin comunicación y la reestructuración empresarial
([ITF 3.1.i]) no exime si el adquirente no comunica; con los mismos valores del día, una paga 0 € y la
otra 250 €.
Fuente: [ITF 3.2], letras a) a i) del apartado 2, que nombran las exenciones con comunicación.

Interpretación: cuando concurre el supuesto del art. 5.3, la base intradía sustituye a la base del
art. 5.1 respecto de esas adquisiciones, y no se suma a ella. El precepto dice que «la base imponible
respecto de dichas adquisiciones se calculará multiplicando», de modo que es la regla de cálculo de
esas adquisiciones y no un recargo.
Caso: adquisiciones de 8.000 valores por 200.000 € y transmisiones de 3.000 el mismo día, sin
exenciones: la base es 125.000 € —5.000 valores netos a 25 €—, y 325.000 € si la regla se sumara a los
200.000 € de la contraprestación del art. 5.1.
Fuente: [ITF 5.3], primera oración, frente a [ITF 5.1].

Interpretación: la sanción del art. 15.2 se gira sobre la magnitud del art. 8 —la del grupo si la
entidad forma parte de uno y elevada al año si la actividad se inició el año anterior—, y no sobre la
cifra de negocios individual y sin elevar. El precepto remite expresamente al art. 8.
Caso: una entidad de un grupo con 100.000.000 € de cifra propia y 800.000.000 € de cifra de grupo
paga el máximo de 400.000 € por año, porque el 0,5 por ciento se calcula sobre la cifra del grupo.
Fuente: [IDSD 15.2], párrafo segundo, y [IDSD 8.3].

Interpretación: la sanción del art. 15.2 solo se gira a quien es contribuyente del impuesto, porque el
art. 13.1 impone la obligación de localizar los dispositivos a «los contribuyentes del impuesto»; el
flujo mide esa condición con las magnitudes del propio expediente, que es la única condición de
contribuyente que declara.
Caso: una entidad con 700.000.000 € de cifra de negocios y dos años de incumplimiento del art. 13.1.h)
no paga sanción —el flujo le da 0 €—, y la misma entidad con 800.000.000 € paga los 800.000 € de los dos
años.
Fuente: [IDSD 13.1], párrafo primero, y [IDSD 15.2], párrafo segundo.
-/

namespace LeyEspanola.OtrosTributos.FlujosDigitalesYFinancieras

open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.DigitalesYFinancieras

/-! ## Auxiliares de encadenamiento -/

/-- [IDSD 8.1] [IDSD 8.3] ¿Supera la entidad los dos umbrales del art. 8.1 con las magnitudes
computables —las del grupo cuando forma parte de uno ([IDSD 8.3])—? Es la condición de contribuyente
en forma calculable: la conjunción, en sentido estricto, de los dos umbrales. -/
def superaLosUmbrales (m : Magnitudes) : Bool :=
  decide (umbralDeCifraDeNegocios < m.cifraComputable ∧
    umbralDeIngresosDigitales < m.ingresosComputables)

/-- [IDSD 8.1] El interruptor del flujo y la condición de contribuyente del módulo son la misma cosa:
`true` si y solo si se superan los dos umbrales. -/
theorem superaLosUmbrales_iff (m : Magnitudes) :
    superaLosUmbrales m = true ↔ m.SuperaUmbrales := by
  unfold superaLosUmbrales Magnitudes.SuperaUmbrales
  exact decide_eq_true_iff

/-- La aplicación de un porcentaje que no pasa del cien por cien no supera el importe sobre el que
opera. El módulo declara la monotonía en la base; esta es la que necesitan los dos flujos para decir
que ni el 3 ni el 0,2 por ciento se comen la base. -/
theorem aplicarPuntosBasicos_le_la_base (importe : Centimos) (pb : PuntosBasicos)
    (h : pb ≤ 10000) : aplicarPuntosBasicos importe pb ≤ importe := by
  unfold aplicarPuntosBasicos
  calc importe * pb / 10000 ≤ importe * 10000 / 10000 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left importe h)
    _ = importe := Nat.mul_div_cancel importe (by decide)

/-! ## Flujo del IDSD: umbrales, localización, no sujeción, base, tipo y sanción

La cadena de los arts. 5 a 15 de la Ley 4/2020 sobre un expediente. La condición de contribuyente y
la localización se consultan antes de girar la cuota; después, la base del art. 10.2 se lleva al tipo
del art. 11, y la sanción del art. 15.2 se calcula aparte, sobre los años de incumplimiento. -/

/-- [IDSD 8.1] [IDSD 8.3] [IDSD 5] [IDSD 7.1] [IDSD 7.2] [IDSD 10.2] [IDSD 15.2] Datos de un
expediente del IDSD: las magnitudes del año natural anterior que deciden la condición de
contribuyente, con los días de actividad si la actividad se inició en el año inmediato anterior; la
prestación del art. 5 y los hechos de localización del art. 7.2 del mismo servicio; los datos de la
base del art. 10.2; y los años naturales en que se incumplió la obligación del art. 13.1.h). -/
structure Expediente where
  /-- [IDSD 8.1] [IDSD 8.3] Magnitudes del año natural anterior, con los importes del grupo. -/
  magnitudes : Magnitudes := {}
  /-- [IDSD 5] [IDSD 6] Prestación del servicio digital y supuestos de no sujeción que concurren. -/
  prestacion : Prestacion := {}
  /-- [IDSD 7.1] [IDSD 7.2] Dispositivos del usuario en el momento que el art. 7.2 fija. -/
  localizacion : Localizacion := {}
  /-- [IDSD 10.1] [IDSD 10.2] Ingresos y reparto de la base imponible. -/
  datosBase : DatosBase := {}
  /-- [IDSD 8.1, párrafo 2] Días de actividad del año inmediato anterior, si la actividad se inició
  ese año. -/
  diasDeActividad : Option Nat := none
  /-- [IDSD 8.1, párrafo 2] Días del año natural a efectos de la elevación al año. -/
  diasDelAnio : Nat := 365
  /-- [IDSD 15.2] Años naturales en que se incumplió la obligación del art. 13.1.h). -/
  aniosDeIncumplimiento : Nat := 0
  deriving Repr

/-- [IDSD 8.1, párrafo 2] Paso primero: si la actividad se inició en el año inmediato anterior, los
importes se elevan al año; si no, valen los declarados. La elevación se practica sobre las magnitudes
computables —las del grupo, si lo hay ([IDSD 8.3])— y deja las magnitudes con los importes ya elevados
y sin grupo, para que la condición de contribuyente se mida sobre ellas. -/
def Expediente.magnitudesDelAnio (e : Expediente) : Magnitudes :=
  match e.diasDeActividad with
  | none => e.magnitudes
  | some dias =>
    { e.magnitudes with
      cifraDeNegocios := elevarAlAnio e.magnitudes.cifraComputable dias e.diasDelAnio
      ingresosDigitales := elevarAlAnio e.magnitudes.ingresosComputables dias e.diasDelAnio
      enGrupo := false }

/-- [IDSD 8.1] [IDSD 8.3] Condición de contribuyente del expediente: se superan los dos umbrales
sobre las magnitudes ya elevadas al año. -/
def Expediente.contribuyente (e : Expediente) : Bool := superaLosUmbrales e.magnitudesDelAnio

/-- [IDSD 5] La operación del art. 5 con la condición de contribuyente que el flujo acaba de decidir. -/
def Expediente.operacion (e : Expediente) : Operacion :=
  { prestacion := e.prestacion
    localizacion := e.localizacion
    porContribuyente := e.contribuyente }

/-- [IDSD 7.1] [IDSD 7.2] Paso segundo: ¿está la prestación realizada en el territorio de aplicación?
Es el dispositivo del usuario en el momento que el art. 7.2 fija para el servicio. -/
def Expediente.localizada (e : Expediente) : Prop :=
  e.operacion.localizacion.RealizadaEnTerritorio

instance (e : Expediente) : Decidable e.localizada :=
  inferInstanceAs (Decidable e.operacion.localizacion.RealizadaEnTerritorio)

/-- [IDSD 6] Paso tercero: ¿concurre algún supuesto de no sujeción de los seis del art. 6? -/
def Expediente.noSujeta (e : Expediente) (c : Criterios := {}) : Prop :=
  e.prestacion.NoSujeta c

instance (e : Expediente) (c : Criterios) : Decidable (e.noSujeta c) :=
  inferInstanceAs (Decidable (e.prestacion.NoSujeta c))

/-- [IDSD 5] Paso cuarto: la prestación está sujeta si la hace un contribuyente, si está localizada en
el territorio por la regla del mismo servicio y si no concurre un supuesto de no sujeción. -/
def Expediente.sujeta (e : Expediente) (c : Criterios := {}) : Prop :=
  e.prestacion.servicio = e.localizacion.servicio ∧
    e.contribuyente = true ∧ e.localizacion.RealizadaEnTerritorio ∧ e.prestacion.Sujeta c

instance (e : Expediente) (c : Criterios) : Decidable (e.sujeta c) := by
  unfold Expediente.sujeta
  infer_instance

/-- [IDSD 5] La conjunción del flujo es exactamente la operación sujeta del módulo: el flujo no
declara una sujeción distinta de la del art. 5, solo la escribe con sus propios pasos. -/
theorem el_flujo_reproduce_la_operacion_sujeta (e : Expediente) (c : Criterios) :
    e.sujeta c ↔ e.operacion.Sujeta c :=
  Iff.rfl

/-- [IDSD 10.2] Paso quinto: la base imponible, con la regla del art. 10.2 que corresponde al servicio
prestado. -/
def Expediente.base (e : Expediente) : Centimos :=
  e.datosBase.base e.prestacion.servicio

/-- [IDSD 11] [IDSD 12] Paso sexto: la cuota íntegra es el 3 por ciento de la base si la prestación
está sujeta y cero si no lo está. Es la puerta que el módulo deja abierta —`cuotaIntegra` no consulta
la sujeción— y el flujo cierra. -/
def Expediente.cuota (e : Expediente) (c : Criterios := {}) : Centimos :=
  if e.sujeta c then cuotaIntegra e.base else 0

/-- [IDSD 15.2] Sanción por el incumplimiento del art. 13.1.h): el 0,5 por ciento de la cifra de
negocios del art. 8 del año natural anterior —la del grupo, si lo hay—, con su mínimo y su máximo por
cada año natural de incumplimiento. Solo alcanza a los contribuyentes, porque el art. 13.1 impone la
obligación a «los contribuyentes del impuesto». -/
def Expediente.sancion (e : Expediente) : Centimos :=
  match e.contribuyente with
  | true => e.aniosDeIncumplimiento * multaPorAnio e.magnitudesDelAnio.cifraComputable
  | false => 0

/-- [IDSD 12] [IDSD 15.2] Cuota más sanción: lo que el expediente arroja a ingresar por cuota y por la
infracción formal del art. 13.1.h). -/
def Expediente.cuotaMasSancion (e : Expediente) (c : Criterios := {}) : Centimos :=
  e.cuota c + e.sancion

/-! ## Escenarios del IDSD

Nueve expedientes con la cadena entera: la plataforma que supera los dos umbrales, la que se queda en
el umbral exacto, la intermediación que el art. 6.c) declara no sujeta, la que no se localiza en el
territorio, el año de arranque de la actividad, el incumplimiento de la obligación de localización del
art. 13.1.h), la entidad de un grupo, la transmisión de datos y los hechos de localización de un
servicio aplicados a otro. -/

/-- Escenario 1: plataforma de publicidad en línea que supera los dos umbrales del art. 8.1 —800
millones de euros de cifra de negocios y 4 millones de ingresos digitales—, localiza la publicidad en
dispositivos del territorio por la dirección IP ([IDSD 7.1]) y obtiene un millón de euros de ingresos
de los que tres cuartas partes de las apariciones son españolas ([IDSD 10.2.a]). -/
def escenarioPublicidadGravada : Expediente :=
  { magnitudes := { cifraDeNegocios := euros 800000000, ingresosDigitales := euros 4000000 }
    prestacion := { servicio := .publicidad }
    localizacion := { servicio := .publicidad, momentoDeLaPublicidad := { ipEnTerritorio := true } }
    datosBase :=
      { ingresosTotales := euros 1000000
        reparto := { aparicionesEnTerritorio := 3, aparicionesTotales := 4 } } }

example : escenarioPublicidadGravada.contribuyente = true := by decide
example : escenarioPublicidadGravada.localizada := by decide
example : ¬ escenarioPublicidadGravada.noSujeta := by decide
example : escenarioPublicidadGravada.sujeta := by decide
example : escenarioPublicidadGravada.base = euros 750000 := by decide
example : escenarioPublicidadGravada.cuota = euros 22500 := by decide
example : escenarioPublicidadGravada.cuotaMasSancion = euros 22500 := by decide

/-- Escenario 2: la misma plataforma con exactamente 750.000.000 € de cifra de negocios: el umbral se
alcanza pero no se supera, de modo que no hay condición de contribuyente ([IDSD 8.1.a]). -/
def escenarioEnElPrimerUmbral : Expediente :=
  { escenarioPublicidadGravada with
    magnitudes := { cifraDeNegocios := euros 750000000, ingresosDigitales := euros 4000000 } }

example : escenarioEnElPrimerUmbral.contribuyente = false := by decide
example : ¬ escenarioEnElPrimerUmbral.sujeta := by decide
example : escenarioEnElPrimerUmbral.base = euros 750000 := by decide
example : escenarioEnElPrimerUmbral.cuota = 0 := by decide

/-- Escenario 3: intermediación en línea que obtiene el 40 por ciento de sus ingresos por contenidos,
el 35 por ciento por publicidad y el 25 por ciento por pagos, con medio millón de euros de ingresos de
cuentas abiertas en el territorio ([IDSD 10.2.b], párrafo segundo). -/
def escenarioIntermediacionConContenidos : Expediente :=
  { magnitudes := { cifraDeNegocios := euros 800000000, ingresosDigitales := euros 4000000 }
    prestacion := interfazContenidosPublicidadPagos
    localizacion :=
      { servicio := .intermediacion, momentoDeLaAperturaDeLaCuenta := { ipEnTerritorio := true } }
    datosBase :=
      { ingresosTotales := euros 500000
        reparto := { ingresosDeCuentasAbiertasEnTerritorio := euros 500000 } } }

/-- [IDSD 6.c] Con la lectura amplia del criterio la finalidad de contenidos es la más relevante y la
prestación no está sujeta: no hay cuota aunque la base sea de 500.000 €. -/
example : escenarioIntermediacionConContenidos.noSujeta := by decide
example : ¬ escenarioIntermediacionConContenidos.sujeta := by decide
example : escenarioIntermediacionConContenidos.base = euros 500000 := by decide
example : escenarioIntermediacionConContenidos.cuota = 0 := by decide

/-- [IDSD 6.c] Con la lectura estricta —la finalidad ha de superar la mitad— la misma prestación está
sujeta y paga los 15.000 € del 3 por ciento de 500.000 €. -/
example : (escenarioIntermediacionConContenidos.cuota { finalidadPrincipalAmplia := false }) =
  euros 15000 := by decide

/-- Escenario 4: publicidad localizada por dirección IP pero con prueba admisible de que el
dispositivo estaba fuera del territorio: la presunción del art. 7.4 cede y no hay localización. -/
def escenarioSinUsuariosEnElTerritorio : Expediente :=
  { escenarioPublicidadGravada with
    localizacion :=
      { servicio := .publicidad
        momentoDeLaPublicidad := { ipEnTerritorio := true, pruebaDeOtroLugar := true } } }

example : ¬ escenarioSinUsuariosEnElTerritorio.localizada := by decide
example : ¬ escenarioSinUsuariosEnElTerritorio.sujeta := by decide
example : escenarioSinUsuariosEnElTerritorio.cuota = 0 := by decide

/-- Escenario 5: año de arranque de la actividad. La entidad facturó 500 millones de euros de cifra de
negocios y 1.800.000 € de ingresos digitales en 219 días; los días del año son parámetro ([IDSD 8.1,
párrafo 2]). -/
def escenarioArranqueDeLaActividad (diasDelAnio : Nat) : Expediente :=
  { magnitudes := { cifraDeNegocios := euros 500000000, ingresosDigitales := euros 1800000 }
    prestacion := { servicio := .publicidad }
    localizacion := { servicio := .publicidad, momentoDeLaPublicidad := { ipEnTerritorio := true } }
    datosBase :=
      { ingresosTotales := euros 1000000
        reparto := { aparicionesEnTerritorio := 3, aparicionesTotales := 4 } }
    diasDeActividad := some 219
    diasDelAnio := diasDelAnio }

/-- [IDSD 8.1, párrafo 2] Los 500 millones de cifra de negocios de 219 días se elevan a 833.333.333,33 €
sobre un año de 365 días: el primer umbral se supera. -/
example : (escenarioArranqueDeLaActividad 365).magnitudesDelAnio.cifraComputable = 83333333333 := by
  decide

/-- [IDSD 8.1, párrafo 2] Los 1.800.000 € de ingresos digitales de esos 219 días se elevan exactamente a
3.000.000 €: el segundo umbral se alcanza y no se supera, de modo que no hay condición de
contribuyente y no se paga. -/
example : (escenarioArranqueDeLaActividad 365).magnitudesDelAnio.ingresosComputables = 300000000 := by
  decide
example : (escenarioArranqueDeLaActividad 365).contribuyente = false := by decide
example : (escenarioArranqueDeLaActividad 365).cuota = 0 := by decide

/-- [IDSD DT] [IDSD 8.1, párrafo 2] Con los 366 días de un año bisiesto los mismos 1.800.000 € se elevan
a 3.008.219,17 €: el umbral se supera y la misma plataforma pasa a ser contribuyente y a pagar los
22.500 € de su base. -/
example : (escenarioArranqueDeLaActividad 366).magnitudesDelAnio.ingresosComputables = 300821917 := by
  decide
example : (escenarioArranqueDeLaActividad 366).contribuyente = true := by decide
example : (escenarioArranqueDeLaActividad 366).cuota = euros 22500 := by decide

/-- Escenario 6: dos años de incumplimiento de la obligación de localizar los dispositivos del art.
13.1.h) por la plataforma del escenario 1. -/
def escenarioConIncumplimiento (anios : Nat) : Expediente :=
  { escenarioPublicidadGravada with aniosDeIncumplimiento := anios }

/-- [IDSD 15.2] El 0,5 por ciento de 800.000.000 € son 4.000.000 €, muy por encima del máximo, de modo
que cada año aporta los 400.000 € del tope. -/
example : (escenarioConIncumplimiento 0).sancion = 0 := by decide
example : (escenarioConIncumplimiento 1).sancion = euros 400000 := by decide
example : (escenarioConIncumplimiento 2).sancion = euros 800000 := by decide
example : (escenarioConIncumplimiento 2).cuotaMasSancion = euros 822500 := by decide

/-- [IDSD 13.1] [IDSD 15.2] La sanción no alcanza a quien no es contribuyente: sin obligación no hay
infracción por incumplirla. -/
example : ({ escenarioEnElPrimerUmbral with aniosDeIncumplimiento := 2 }).sancion = 0 := by decide

/-- [IDSD 8.3] Escenario 7: entidad de un grupo con solo 100 millones de cifra de negocios propia que
forma parte de un grupo de 800 millones; el 0,5 por ciento se calcula sobre la magnitud del art. 8, que
es la del grupo. -/
def escenarioDeGrupo : Expediente :=
  { escenarioPublicidadGravada with
    magnitudes :=
      { cifraDeNegocios := euros 100000000
        ingresosDigitales := euros 1000000
        enGrupo := true
        cifraDeNegociosDelGrupo := euros 800000000
        ingresosDigitalesDelGrupo := euros 4000000 }
    aniosDeIncumplimiento := 1 }

example : escenarioDeGrupo.contribuyente = true := by decide
example : escenarioDeGrupo.sancion = euros 400000 := by decide

/-- [IDSD 10.2.c] Escenario 8: transmisión de datos con dos millones de euros de ingresos, de los que
una de cada cuatro generaciones ha sido de usuarios situados en el territorio. -/
def escenarioTransmisionDeDatos : Expediente :=
  { magnitudes := { cifraDeNegocios := euros 800000000, ingresosDigitales := euros 4000000 }
    prestacion := { servicio := .transmisionDatos }
    localizacion :=
      { servicio := .transmisionDatos
        momentoDeLaGeneracionDeLosDatos := { ipEnTerritorio := true } }
    datosBase :=
      { ingresosTotales := euros 2000000
        reparto := { generadoresEnTerritorio := 1, generadoresTotales := 4 } } }

example : escenarioTransmisionDeDatos.base = euros 500000 := by decide
example : escenarioTransmisionDeDatos.cuota = euros 15000 := by decide

/-- [IDSD 7.2] Escenario 9: los hechos de localización de la publicidad no localizan una transmisión de
datos, porque cada servicio tiene su momento. -/
example : ¬ ({ escenarioPublicidadGravada with prestacion := transmisionGravada }).sujeta := by decide
example : ({ escenarioPublicidadGravada with prestacion := transmisionGravada }).cuota = 0 := by decide

/-! ## Integración del flujo del IDSD

Los teoremas que van de un paso al siguiente: de los umbrales a la condición de contribuyente, de ahí
a la sujeción, de la sujeción a la base y al tipo, y de la sanción a los años de incumplimiento. -/

/-- [IDSD 8.1] [IDSD 8.3] Paso primero: la condición de contribuyente del flujo es la del art. 8.1 sobre
las magnitudes del art. 8.3, ya elevadas al año. -/
theorem el_expediente_es_contribuyente (e : Expediente) :
    e.contribuyente = true ↔ e.magnitudesDelAnio.SuperaUmbrales :=
  superaLosUmbrales_iff e.magnitudesDelAnio

/-- [IDSD 8.1, párrafo 2] Sin año de arranque no hay elevación que practicar: las magnitudes del año son
las declaradas y no se reescala nada. -/
theorem sin_arranque_las_magnitudes_son_las_declaradas (e : Expediente)
    (h : e.diasDeActividad = none) : e.magnitudesDelAnio = e.magnitudes := by
  unfold Expediente.magnitudesDelAnio
  rw [h]

/-- [IDSD 8.1, párrafo 2] En el año de arranque la elevación alcanza a las dos magnitudes computables
—las del grupo, si lo hay—, que son las que miden los dos umbrales. -/
theorem la_elevacion_alcanza_a_los_dos_umbrales (e : Expediente) (dias : Nat)
    (h : e.diasDeActividad = some dias) :
    e.magnitudesDelAnio.cifraComputable =
        elevarAlAnio e.magnitudes.cifraComputable dias e.diasDelAnio ∧
      e.magnitudesDelAnio.ingresosComputables =
        elevarAlAnio e.magnitudes.ingresosComputables dias e.diasDelAnio := by
  unfold Expediente.magnitudesDelAnio
  rw [h]
  exact ⟨rfl, rfl⟩

/-- [IDSD 8.1] Sin superar los dos umbrales no hay contribuyente y, por tanto, no hay cuota: la primera
puerta del flujo está antes que la base y que el tipo. -/
theorem sin_umbrales_no_hay_cuota (e : Expediente) (c : Criterios)
    (h : e.contribuyente = false) : e.cuota c = 0 := by
  unfold Expediente.cuota
  rw [ite_eq_right]
  intro hs
  exact absurd hs.2.1 (by rw [h]; decide)

/-- [IDSD 7.1] [IDSD 7.2] Sin dispositivo del usuario en el territorio no hay localización y, sin
localización, no hay sujeción: la cuota es cero aunque la base esté calculada y el tipo sea el del 3 por
ciento. -/
theorem sin_localizacion_no_hay_cuota (e : Expediente) (c : Criterios) (h : ¬ e.localizada) :
    e.cuota c = 0 := by
  unfold Expediente.cuota
  rw [ite_eq_right]
  intro hs
  exact h hs.2.2.1

/-- [IDSD 6] Un supuesto de no sujeción de los seis del art. 6 deja la cuota en cero: no hay hecho
imponible que girar. -/
theorem la_no_sujecion_anula_la_cuota (e : Expediente) (c : Criterios) (h : e.noSujeta c) :
    e.cuota c = 0 := by
  unfold Expediente.cuota
  rw [ite_eq_right]
  intro hs
  exact hs.2.2.2 h

/-- [IDSD 7.2] Si los hechos de localización son de otro servicio que el prestado, la prestación no está
sujeta: el art. 7.2 tiene una regla por servicio y ninguna prevé este cruce. -/
theorem el_servicio_de_la_localizacion_ha_de_ser_el_prestado (e : Expediente) (c : Criterios)
    (h : e.prestacion.servicio ≠ e.localizacion.servicio) : e.cuota c = 0 := by
  unfold Expediente.cuota
  rw [ite_eq_right]
  intro hs
  exact h hs.1

/-- [IDSD 11] [IDSD 12] Sujeta la prestación, la cuota es exactamente el 3 por ciento de la base del art.
10.2: el flujo no añade ni quita nada al tipo del precepto. -/
theorem la_cuota_es_el_tres_por_ciento (e : Expediente) (c : Criterios) (h : e.sujeta c) :
    e.cuota c = aplicarPuntosBasicos e.base 300 := by
  unfold Expediente.cuota cuotaIntegra tipoImpositivo
  rw [ite_eq_left h]

/-- [IDSD 12] El 3 por ciento no se come la base: la cuota del IDSD nunca supera la base imponible, ni con
la prestación sujeta ni sin ella. -/
theorem la_cuota_no_alcanza_la_base (e : Expediente) (c : Criterios) : e.cuota c ≤ e.base := by
  unfold Expediente.cuota
  split
  · exact aplicarPuntosBasicos_le_la_base e.base 300 (by decide)
  · exact Nat.zero_le _

/-- [IDSD 13.1] [IDSD 15.2] La obligación del art. 13.1.h) alcanza solo a los contribuyentes: quien no lo
es no puede incumplirla y no se le gira sanción. -/
theorem sin_contribuyente_no_hay_sancion (e : Expediente) (h : e.contribuyente = false) :
    e.sancion = 0 := by
  unfold Expediente.sancion
  rw [h]

/-- [IDSD 15.2] Para un contribuyente cada año de incumplimiento aporta el máximo de 400.000 €: el 0,5
por ciento de una cifra de negocios superior a 750.000.000 € supera siempre el tope del precepto. -/
theorem la_sancion_del_contribuyente_es_el_maximo (e : Expediente)
    (h : e.magnitudesDelAnio.SuperaUmbrales) :
    e.sancion = e.aniosDeIncumplimiento * euros 400000 := by
  have hc : e.contribuyente = true := (superaLosUmbrales_iff e.magnitudesDelAnio).mpr h
  unfold Expediente.sancion
  rw [hc]
  rw [multa_es_el_maximo _ (el_medio_por_ciento_supera_el_maximo h.1)]

/-- [IDSD 12] [IDSD 15.2] Un expediente no sujeto no paga cuota y solo arroja la sanción de los años de
incumplimiento: la cadena termina en la infracción formal, no en el impuesto. -/
theorem el_expediente_no_sujeto_solo_paga_la_sancion (e : Expediente) (c : Criterios)
    (h : ¬ e.sujeta c) : e.cuotaMasSancion c = e.sancion := by
  unfold Expediente.cuotaMasSancion Expediente.cuota
  rw [ite_eq_right h]
  exact Nat.zero_add _

/-- [IDSD 12] [IDSD 15.2] Un expediente sujeto paga la cuota del 3 por ciento y, además, la sanción: los
dos conceptos se suman sin que uno absorba al otro. -/
theorem el_expediente_sujeto_paga_cuota_y_sancion (e : Expediente) (c : Criterios)
    (h : e.sujeta c) : e.cuotaMasSancion c = aplicarPuntosBasicos e.base 300 + e.sancion := by
  unfold Expediente.cuotaMasSancion
  rw [la_cuota_es_el_tres_por_ciento e c h]

/-! ## Flujo del ITF: capitalización, exenciones, saldo neto intradía y tipo

La cadena de los arts. 2 a 7 de la Ley 5/2020. La capitalización y la cotización deciden la sujeción;
la exención del art. 3 se consulta antes de girar la cuota, con la comunicación del art. 3.2 cuando la
exención la exige; después, el supuesto de hecho del art. 5.3 decide si la base es la contraprestación
del art. 5.1 o el saldo neto del día, y el tipo del 0,2 por ciento cierra la cadena. -/

/-- [ITF 5.3] Supuesto de hecho de la regla intradía: que en un mismo día se efectúen adquisiciones y
transmisiones de un mismo valor sujeto al impuesto, ordenadas o ejecutadas por el mismo sujeto pasivo,
respecto de un mismo adquirente y que se liquiden en la misma fecha. El apartado exige las cuatro
condiciones a la vez. -/
structure SupuestoIntradia where
  /-- [ITF 5.3] Las adquisiciones y las transmisiones son del mismo valor sujeto al impuesto. -/
  mismoValor : Bool := false
  /-- [ITF 5.3] Las ordena o ejecuta el mismo sujeto pasivo. -/
  mismoSujetoPasivo : Bool := false
  /-- [ITF 5.3] Se refieren a un mismo adquirente. -/
  mismoAdquirente : Bool := false
  /-- [ITF 5.3] Se liquidan en la misma fecha. -/
  seLiquidanEnLaMismaFecha : Bool := false
  deriving Repr, DecidableEq

/-- [ITF 5.3] ¿Concurre el supuesto de hecho de la regla intradía? Han de darse las cuatro condiciones
del párrafo único. -/
def SupuestoIntradia.Aplica (s : SupuestoIntradia) : Bool :=
  s.mismoValor && s.mismoSujetoPasivo && s.mismoAdquirente && s.seLiquidanEnLaMismaFecha

/-- [ITF 5.3] El interruptor del flujo exige las cuatro condiciones: falta una y la regla del saldo neto
no entra. -/
theorem el_supuesto_intradia_exige_las_cuatro_condiciones (s : SupuestoIntradia) :
    s.Aplica = true ↔
      (s.mismoValor = true ∧ s.mismoSujetoPasivo = true ∧ s.mismoAdquirente = true ∧
        s.seLiquidanEnLaMismaFecha = true) := by
  cases s with
  | mk a b c d => cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- [ITF 3.2] ¿Se aplica la exención invocada? Solo si el art. 3.2 no le exige comunicación al adquirente
o si la comunicación que se prestó es suficiente: identificar el supuesto, aportar el identificador de
entidad jurídica cuando sea exigible y conservar los justificantes. -/
def exencionAplicable (x : ITF.Exencion) (c : ITF.ComunicacionDeExencion) : Prop :=
  ITF.ExigeComunicacion x = false ∨ c.Suficiente

instance (x : ITF.Exencion) (c : ITF.ComunicacionDeExencion) : Decidable (exencionAplicable x c) :=
  inferInstanceAs (Decidable (ITF.ExigeComunicacion x = false ∨ c.Suficiente))

/-- [ITF 2.1] [ITF 2.2.b] [ITF 3.1] [ITF 3.2] [ITF 5.1] [ITF 5.3] Datos de un expediente del ITF: la
adquisición del art. 2 con la capitalización a 1 de diciembre; la exención del art. 3 que se invoca y la
comunicación del art. 3.2 que la acompaña; la contraprestación del art. 5.1 con el valor de cierre si no
se expresa; y las adquisiciones y transmisiones del día con las condiciones del art. 5.3. -/
structure ExpedienteITF where
  /-- [ITF 2.1] Adquisición de acciones de una sociedad española cotizada. -/
  adquisicion : ITF.Adquisicion := {}
  /-- [ITF 3.1] Exención que se invoca, si alguna. -/
  exencion : Option ITF.Exencion := none
  /-- [ITF 3.2] Comunicación de la exención al sujeto pasivo. -/
  comunicacion : ITF.ComunicacionDeExencion := {}
  /-- [ITF 5.1] Contraprestación de la operación. -/
  contraprestacion : ITF.Contraprestacion := {}
  /-- [ITF 5.1] Valor de cierre del mercado regulado más relevante por liquidez, si la contraprestación
  no se expresa. -/
  valorDeCierre : Centimos := 0
  /-- [ITF 5.3] Condiciones del supuesto intradía del día. -/
  intradia : SupuestoIntradia := {}
  /-- [ITF 5.3] Adquisiciones del mismo valor el mismo día. -/
  adquisicionesDelDia : List ITF.ValoresDelDia := []
  /-- [ITF 5.3] Transmisiones del mismo valor el mismo día. -/
  transmisionesDelDia : List ITF.ValoresDelDia := []
  deriving Repr

/-- [ITF 2.1] Paso primero: la adquisición está sujeta si es onerosa, de acciones de una sociedad
española admitidas a negociación y con capitalización superior a 1.000 millones de euros a 1 de
diciembre. -/
def ExpedienteITF.sujeta (e : ExpedienteITF) : Prop :=
  e.adquisicion.Sujeta

instance (e : ExpedienteITF) : Decidable e.sujeta :=
  inferInstanceAs (Decidable e.adquisicion.Sujeta)

/-- [ITF 3.1] [ITF 3.2] Paso segundo: ¿se aplica la exención del art. 3 que el expediente invoca, con la
comunicación del art. 3.2 cuando el precepto la exige? -/
def ExpedienteITF.exenta (e : ExpedienteITF) : Bool :=
  match e.exencion with
  | none => false
  | some x => decide (exencionAplicable x e.comunicacion)

/-- [ITF 5.1] [ITF 5.3] Paso tercero: la base imponible. Con el supuesto del art. 5.3 es el saldo neto
del día por la contraprestación media; sin él, la contraprestación del art. 5.1 —sin gastos— o, si no se
expresa, el valor de cierre. -/
def ExpedienteITF.base (e : ExpedienteITF) : Centimos :=
  match e.intradia.Aplica with
  | true => ITF.baseIntradia e.adquisicionesDelDia e.transmisionesDelDia
  | false => e.contraprestacion.BaseImponible e.valorDeCierre

/-- [ITF 7] Paso cuarto: la cuota es el 0,2 por ciento de la base si la adquisición está sujeta y no
exenta, y cero si está exenta o no sujeta. -/
def ExpedienteITF.cuota (e : ExpedienteITF) : Centimos :=
  if e.sujeta ∧ e.exenta = false then ITF.cuotaIntegra e.base else 0

/-! ## Escenarios del ITF -/

/-- Escenario 1: adquisición onerosa de acciones de una sociedad española cotizada con 1.200 millones de
euros de capitalización, por 10.000 € de contraprestación, 50 € de comisión y 20 € de costes de
infraestructura ([ITF 2.1], [ITF 5.1]). -/
def escenarioAdquisicionGravada : ExpedienteITF :=
  { adquisicion :=
      { onerosa := true
        sociedadEspaniola := true
        admitidaANegociacionEnMercadoRegulado := true
        capitalizacion := euros 1200000000 }
    contraprestacion :=
      { importe := euros 10000
        comisionesDeIntermediacion := euros 50
        costesDeInfraestructuraDeMercado := euros 20 } }

example : escenarioAdquisicionGravada.sujeta := by decide
example : escenarioAdquisicionGravada.exenta = false := by decide
example : escenarioAdquisicionGravada.base = euros 10000 := by decide
example : escenarioAdquisicionGravada.cuota = euros 20 := by decide

/-- Escenario 2: la misma adquisición sobre una sociedad que capitaliza exactamente 1.000 millones de
euros: el umbral se alcanza y no se supera ([ITF 2.1.b]). -/
def escenarioEnElUmbralDeCapitalizacion : ExpedienteITF :=
  { escenarioAdquisicionGravada with
    adquisicion :=
      { escenarioAdquisicionGravada.adquisicion with capitalizacion := euros 1000000000 } }

example : ¬ escenarioEnElUmbralDeCapitalizacion.sujeta := by decide
example : escenarioEnElUmbralDeCapitalizacion.base = euros 10000 := by decide
example : escenarioEnElUmbralDeCapitalizacion.cuota = 0 := by decide

/-- Escenario 3: 10.000 valores adquiridos —2.000 de ellos exentos— por 200.000 € y 4.000 transmitidos
—1.000 exentos— el mismo día, concurriendo el supuesto del art. 5.3 ([ITF 5.3], [ITF 3.1]). -/
def escenarioIntradia : ExpedienteITF :=
  { escenarioAdquisicionGravada with
    intradia :=
      { mismoValor := true
        mismoSujetoPasivo := true
        mismoAdquirente := true
        seLiquidanEnLaMismaFecha := true }
    adquisicionesDelDia :=
      [{ valores := 8000, contraprestacion := euros 200000 }, { valores := 2000, exenta := true }]
    transmisionesDelDia :=
      [{ valores := 3000, contraprestacion := euros 60000 }, { valores := 1000, exenta := true }] }

/-- [ITF 5.3] Quedan 5.000 valores netos a 25 € de contraprestación media computable: 125.000 € de base
y 250 € de cuota al 0,2 por ciento. -/
example : escenarioIntradia.base = euros 125000 := by decide
example : escenarioIntradia.cuota = euros 250 := by decide

/-- [ITF 5.3] Con el divisor de todos los valores adquiridos la contraprestación media baja a 20 € y la
base a 100.000 €, de modo que la cuota son 200 €: la duda del criterio cambia lo que se paga. -/
example : ITF.baseIntradia escenarioIntradia.adquisicionesDelDia escenarioIntradia.transmisionesDelDia
    { denominadorDelCocienteSinExentas := false } = euros 100000 := by decide
example : ITF.cuotaIntegra (ITF.baseIntradia escenarioIntradia.adquisicionesDelDia
    escenarioIntradia.transmisionesDelDia { denominadorDelCocienteSinExentas := false }) =
      euros 200 := by decide

/-- Escenario 4: la misma operación intradía, exenta por creación de mercado ([ITF 3.1.g]), que no figura
entre las exenciones con comunicación del art. 3.2. -/
def escenarioCreacionDeMercado : ExpedienteITF :=
  { escenarioIntradia with exencion := some .creacionDeMercado }

example : escenarioCreacionDeMercado.exenta = true := by decide
example : escenarioCreacionDeMercado.base = euros 125000 := by decide
example : escenarioCreacionDeMercado.cuota = 0 := by decide

/-- Escenario 5: la misma operación intradía, exenta por reestructuración empresarial ([ITF 3.1.i]), sin
la comunicación que el art. 3.2 le exige. -/
def escenarioReestructuracionSinComunicacion : ExpedienteITF :=
  { escenarioIntradia with exencion := some .reestructuracionEmpresarial }

example : escenarioReestructuracionSinComunicacion.exenta = false := by decide
example : escenarioReestructuracionSinComunicacion.cuota = euros 250 := by decide

/-- [ITF 3.2] Con la comunicación suficiente —identificación del supuesto y justificantes conservados— la
misma exención se aplica y no se paga. -/
def escenarioReestructuracionConComunicacion : ExpedienteITF :=
  { escenarioReestructuracionSinComunicacion with
    comunicacion := { identificacion := true, justificantesConservados := true } }

example : escenarioReestructuracionConComunicacion.exenta = true := by decide
example : escenarioReestructuracionConComunicacion.cuota = 0 := by decide

/-- Escenario 6: los mismos valores del día, pero la adquisición la ordena otro sujeto pasivo: el
supuesto del art. 5.3 no concurre y la base vuelve a ser la contraprestación del art. 5.1. -/
def escenarioIntradiaDescartado : ExpedienteITF :=
  { escenarioIntradia with
    intradia := { escenarioIntradia.intradia with mismoSujetoPasivo := false } }

example : escenarioIntradiaDescartado.intradia.Aplica = false := by decide
example : escenarioIntradiaDescartado.base = euros 10000 := by decide
example : escenarioIntradiaDescartado.cuota = euros 20 := by decide

/-- Escenario 7: se compran y se venden los mismos 100 valores el mismo día: el saldo neto es nulo y no
hay base intradía, de modo que no se paga nada por las dos operaciones ([ITF 5.3]). -/
def escenarioIntradiaCompensado : ExpedienteITF :=
  { escenarioIntradia with
    adquisicionesDelDia := [{ valores := 100, contraprestacion := euros 200000 }]
    transmisionesDelDia := [{ valores := 100, contraprestacion := euros 210000 }] }

example : escenarioIntradiaCompensado.base = 0 := by decide
example : escenarioIntradiaCompensado.cuota = 0 := by decide

/-- Escenario 8: el primer año de aplicación, con la capitalización un mes antes de la entrada en vigor
([ITF DT.1]). -/
example : ITF.CumpleElRequisitoDelPrimerAnio (euros 1200000001) := by decide
example : ¬ ITF.CumpleElRequisitoDelPrimerAnio (euros 1000000000) := by decide

/-! ## Integración del flujo del ITF

Los teoremas que van de la sujeción a la exención, de la exención a la base y de la base al tipo, con
las condiciones del art. 5.3 en medio. -/

/-- [ITF 5.3] Sin el supuesto de hecho del art. 5.3 la base es la del art. 5.1: la contraprestación sin
gastos o, si no se expresa, el valor de cierre. -/
theorem sin_el_supuesto_no_se_aplica_la_regla_intradia (e : ExpedienteITF)
    (h : e.intradia.Aplica = false) : e.base = e.contraprestacion.BaseImponible e.valorDeCierre := by
  unfold ExpedienteITF.base
  rw [h]

/-- [ITF 5.3] Con el supuesto de hecho, la base es el saldo neto del día por la contraprestación media de
las adquisiciones computables. -/
theorem con_el_supuesto_la_base_es_la_del_saldo_neto (e : ExpedienteITF)
    (h : e.intradia.Aplica = true) :
    e.base = ITF.baseIntradia e.adquisicionesDelDia e.transmisionesDelDia := by
  unfold ExpedienteITF.base
  rw [h]

/-- [ITF 3.2] Las exenciones que el art. 3.2 no somete a comunicación se aplican sin ella: la creación de
mercado y la estabilización de precios no necesitan identificar nada. -/
theorem la_exencion_sin_comunicacion_se_aplica (x : ITF.Exencion)
    (c : ITF.ComunicacionDeExencion) (h : ITF.ExigeComunicacion x = false) :
    exencionAplicable x c :=
  Or.inl h

/-- [ITF 3.2] Las exenciones que sí la exigen no se aplican con una comunicación insuficiente: sin
identificar el supuesto y sin conservar los justificantes, la exención no entra. -/
theorem la_exencion_con_comunicacion_exige_la_comunicacion (x : ITF.Exencion)
    (c : ITF.ComunicacionDeExencion) (h : ITF.ExigeComunicacion x = true)
    (hs : ¬ c.Suficiente) : ¬ exencionAplicable x c := by
  intro ha
  unfold exencionAplicable at ha
  rcases ha with ha | ha
  · rw [h] at ha
    exact absurd ha (by decide)
  · exact hs ha

/-- [ITF 7] Sujeta la adquisición y no exenta, la cuota es exactamente el 0,2 por ciento de la base: el
flujo no añade ni quita nada al tipo del precepto. -/
theorem la_cuota_es_el_cero_dos_por_ciento (e : ExpedienteITF) (hs : e.sujeta)
    (he : e.exenta = false) : e.cuota = aplicarPuntosBasicos e.base 20 := by
  unfold ExpedienteITF.cuota ITF.cuotaIntegra ITF.tipoImpositivo
  rw [ite_eq_left]
  exact ⟨hs, he⟩

/-- [ITF 3.1] La exención anula la cuota aunque la adquisición esté sujeta y la base calculada: el
beneficio del art. 3 no reduce la base, deja la cuota en cero. -/
theorem la_exencion_anula_la_cuota (e : ExpedienteITF) (h : e.exenta = true) : e.cuota = 0 := by
  unfold ExpedienteITF.cuota
  rw [ite_eq_right]
  intro hc
  exact absurd hc.2 (by rw [h]; decide)

/-- [ITF 2.1] Sin sujeción no hay cuota, aunque el expediente tenga base y no invoque exención. -/
theorem sin_sujecion_no_hay_cuota (e : ExpedienteITF) (h : ¬ e.sujeta) : e.cuota = 0 := by
  unfold ExpedienteITF.cuota
  rw [ite_eq_right]
  intro hc
  exact h hc.1

/-- [ITF 2.1.b] Por debajo del umbral de capitalización no hay sujeción: el requisito se mide a 1 de
diciembre del año anterior y exige superar los 1.000 millones de euros. -/
theorem sin_capitalizacion_no_hay_sujecion (a : ITF.Adquisicion)
    (h : a.capitalizacion ≤ ITF.umbralDeCapitalizacion) : ¬ a.Sujeta := by
  intro hs
  exact absurd hs.2.2.2 (Nat.not_lt.mpr h)

/-- [ITF 3.1] [ITF 7] La exención no toca la base: cambia lo que se paga, no lo que se calcula. -/
theorem la_exencion_no_altera_la_base (e : ExpedienteITF) (x : ITF.Exencion)
    (c : ITF.ComunicacionDeExencion) :
    ({ e with exencion := some x, comunicacion := c } : ExpedienteITF).base = e.base :=
  rfl

/-- [ITF 7] El 0,2 por ciento no se come la base: la cuota del ITF nunca supera la base imponible. -/
theorem la_cuota_del_itf_no_alcanza_la_base (e : ExpedienteITF) : e.cuota ≤ e.base := by
  unfold ExpedienteITF.cuota
  split
  · exact aplicarPuntosBasicos_le_la_base e.base 20 (by decide)
  · exact Nat.zero_le _

/-- [ITF 5.3] Los valores computables de una lista —los de las operaciones no exentas— nunca pasan de los
valores totales de sus operaciones: excluir las exentas solo puede rebajar la cifra. -/
theorem valoresComputables_le_valoresTotales (operaciones : List ITF.ValoresDelDia) :
    ITF.valoresComputables operaciones ≤ ITF.valoresTotales operaciones := by
  unfold ITF.valoresComputables ITF.valoresTotales
  induction operaciones with
  | nil => exact Nat.le_refl 0
  | cons v vs ih =>
    simp only [List.map_cons, List.sum_cons]
    have h : (if v.exenta then 0 else v.valores) ≤ v.valores := by
      split <;> simp
    exact Nat.add_le_add h ih

/-- [ITF 5.3] El saldo neto del día nunca supera los valores computables adquiridos: la resta solo puede
rebajar el número de adquiridos. -/
theorem saldoNeto_le_valoresComputables (adquisiciones transmisiones : List ITF.ValoresDelDia) :
    ITF.saldoNeto adquisiciones transmisiones ≤ ITF.valoresComputables adquisiciones :=
  Nat.sub_le _ _

/-- [ITF 5.3] La base intradía no supera la suma de las contraprestaciones computables del día: el cociente
medio trunca al céntimo y el saldo neto no pasa de las adquisiciones, de modo que la regla del saldo neto
nunca grava más de lo que se compró. -/
theorem la_base_intradia_no_supera_las_contraprestaciones
    (adquisiciones transmisiones : List ITF.ValoresDelDia) (c : Criterios) :
    ITF.baseIntradia adquisiciones transmisiones c ≤ ITF.contraprestacionesComputables adquisiciones := by
  have hsaldo : ITF.saldoNeto adquisiciones transmisiones ≤ ITF.valoresComputables adquisiciones :=
    saldoNeto_le_valoresComputables adquisiciones transmisiones
  have hcomputables : ITF.valoresComputables adquisiciones ≤ ITF.valoresTotales adquisiciones :=
    valoresComputables_le_valoresTotales adquisiciones
  unfold ITF.baseIntradia ITF.contraprestacionMedia
  split
  · exact Nat.le_trans (Nat.mul_le_mul_right _ hsaldo) (Nat.mul_div_le _ _)
  · exact Nat.le_trans (Nat.mul_le_mul_right _ (Nat.le_trans hsaldo hcomputables)) (Nat.mul_div_le _ _)

/-- [ITF 5.3] Si todas las adquisiciones del día están exentas no queda saldo que gravar y la cuota es
cero aunque la operación esté sujeta: la exclusión de las exentas es doble, en la base y en la cuota. -/
theorem sin_valores_computables_no_hay_cuota (a t : List ITF.ValoresDelDia) (e : ExpedienteITF)
    (hsup : e.intradia.Aplica = true) (hbase : ITF.baseIntradia a t = 0) (hs : e.sujeta)
    (he : e.exenta = false) :
    ({ e with adquisicionesDelDia := a, transmisionesDelDia := t } : ExpedienteITF).cuota = 0 := by
  have hb : ({ e with adquisicionesDelDia := a, transmisionesDelDia := t } : ExpedienteITF).base = 0 := by
    unfold ExpedienteITF.base
    rw [hsup]
    exact hbase
  unfold ExpedienteITF.cuota
  rw [ite_eq_left (show ({ e with adquisicionesDelDia := a, transmisionesDelDia := t } :
    ExpedienteITF).sujeta ∧ ({ e with adquisicionesDelDia := a, transmisionesDelDia := t } :
      ExpedienteITF).exenta = false from ⟨hs, he⟩), hb]
  exact ITF.la_cuota_de_base_cero

/-! ## Integración entre los dos flujos -/

/-- Los dos tipos están en puntos básicos, la misma unidad de medida con la que los dos flujos aplican la
base: el 3 por ciento del IDSD son 300 y el 0,2 por ciento del ITF, 20. -/
theorem los_dos_tipos_en_puntos_basicos : tipoImpositivo = 300 ∧ ITF.tipoImpositivo = 20 := by
  decide

/-- [IDSD 11] [ITF 7] El tipo del IDSD es quince veces el del ITF: sobre la misma base, el tributo sobre
servicios digitales gira quince veces lo que el de transacciones financieras. -/
theorem el_idsd_grava_quince_veces_mas_que_el_itf :
    tipoImpositivo = 15 * ITF.tipoImpositivo := by
  decide

/-- [IDSD 12] [ITF 7] Ninguno de los dos flujos consume la base: la cuota de cada uno queda siempre por
debajo de su base imponible, sea cual sea el expediente. -/
theorem los_dos_flujos_no_consumen_la_base (e : Expediente) (x : ExpedienteITF)
    (c : Criterios) : e.cuota c ≤ e.base ∧ x.cuota ≤ x.base :=
  ⟨la_cuota_no_alcanza_la_base e c, la_cuota_del_itf_no_alcanza_la_base x⟩

/-- [IDSD 12] [ITF 7] Las dos cadenas terminan en la misma aritmética: sujeta la operación en cada
tributo, la cuota es el tipo del precepto —300 o 20 puntos básicos— aplicado a la base. El flujo del IDSD
y el del ITF son el mismo `aplicarPuntosBasicos` con tipos distintos. -/
theorem las_dos_cuotas_son_la_misma_operacion (e : Expediente) (x : ExpedienteITF) (c : Criterios)
    (he : e.sujeta c) (hs : x.sujeta) (hne : x.exenta = false) :
    e.cuota c = aplicarPuntosBasicos e.base 300 ∧ x.cuota = aplicarPuntosBasicos x.base 20 :=
  ⟨la_cuota_es_el_tres_por_ciento e c he, la_cuota_es_el_cero_dos_por_ciento x hs hne⟩

/-- [IDSD 1] [ITF 1.2] Los dos tributos se aplican en todo el territorio español y los dos dejan a salvo
los regímenes forales: el flujo de cada uno recibe el mismo mapa de territorios. -/
theorem los_dos_tributos_se_aplican_en_el_mismo_territorio (t : Territorio) :
    SeAplicaEn t = true ∧ (TieneRegimenForal t = true ↔ t ≠ .regimenComun) := by
  cases t <;> decide

/-! ## Propuestas para el núcleo

`aplicarPuntosBasicos_le_la_base` completa la monotonía que `aplicarPuntosBasicos` ya tiene en la base
—`aplicarPuntosBasicos_mono`, que el módulo de los dos tributos propone para `Tipos.lean`— con la que
tiene en el porcentaje: si el porcentaje no pasa del cien por cien, la aplicación no supera el importe.
Su sitio es `LeyEspanola/OtrosTributos/Tipos.lean`, junto a la definición, porque la usan los dos flujos
de este fichero y la usará cualquier flujo que aplique un tipo. Se deja aquí porque este módulo no puede
editar `Tipos.lean`; `superaLosUmbrales` y `exencionAplicable`, en cambio, son propios de su tributo y no
suben al núcleo.
-/

end LeyEspanola.OtrosTributos.FlujosDigitalesYFinancieras
