import LeyEspanola.FinanciacionCCAA.ConciertoVasco
import LeyEspanola.FinanciacionCCAA.ConvenioNavarra
import LeyEspanola.IS.TiposCuotaYDeducciones
import LeyEspanola.Patrimonio.ImpuestoPatrimonio
import LeyEspanola.IRPF.CuotaYEscalas

/-!
# Las cuatro Haciendas Forales: la capa paramétrica diferencial

Formaliza la **capa de parámetros diferenciales** que el Concierto Económico con el País Vasco
(Ley 12/2002, `BOE-A-2002-9969`, texto consolidado a 01/05/2025) y el Convenio Económico con
Navarra (Ley 28/1990, `BOE-A-1990-31117`, texto consolidado a 26/07/2025) habilitan para las
cuatro Haciendas Forales —Álava, Bizkaia, Gipuzkoa y Navarra—, enlazada con las reglas de
competencia que ya formalizan `LeyEspanola/FinanciacionCCAA/ConciertoVasco.lean` (sigla `CEPV`) y
`LeyEspanola/FinanciacionCCAA/ConvenioNavarra.lean` (sigla `CEN`).

El objeto del módulo no es transcribir las normas forales, que no están en `fuentes/`, sino separar
**lo que deciden los textos estatales** —quién aplica los parámetros forales y con qué límite— de
**lo que es parámetro**: los tipos, escalas, mínimos y bonificaciones que cada Hacienda aprueba en
ejercicio de su normativa autónoma. Cada cifra foral entra como campo de `ParametrosForales` y
ninguna se presenta como precepto.

## Lo que se formaliza

* Las cuatro Haciendas Forales, su régimen (`conciertoVasco` / `convenioNavarro`) y su Comunidad
  Autónoma ([CEPV 1.Uno], [CEN 1]), con la comprobación de que ninguna es de régimen común y de que
  las tres del Concierto están en el mismo territorio foral ([CEPV 1.Dos]).
* La **regla de competencia** que ata los parámetros al sujeto: solo los aplica quien tiene
  normativa foral ([CEPV 14.Uno], [CEN 18.1], [CEN 18.2]) —no quien meramente tributa en parte a la
  Diputación ([CEPV 15.Dos], [CEN 19.2])—, con las reglas del 75 % y del grupo fiscal y con la
  residencia habitual del IRPF ([CEPV 6.Uno], [CEPV 6.Dos], [CEN 9.1], [CEN 9.2]).
* El **Impuesto sobre Sociedades foral**: tipo general, tipo de pymes y tercer escalón por volumen
  de operaciones, con el suelo de la tributación mínima ([LIS 29.1], [LIS 30 bis]), y su comparación
  con los tipos estatales que formaliza `LeyEspanola/IS/TiposCuotaYDeducciones.lean`.
* El **Impuesto sobre el Patrimonio foral** ([CEPV 24], [CEN 17.1]): el mínimo exento que aprueba
  cada Hacienda —800.000 € en Álava y en Bizkaia, 700.000 € en Gipuzkoa y 550.000 € en Navarra— y la
  escala como parámetro abierto, porque `fuentes/` no contiene las normas forales.
* El **Impuesto sobre Sucesiones y Donaciones foral** ([CEPV 25.Uno], [CEN 31.1]) entre familiares
  directos, con la deuda tributaria que fija cada norma foral: en los Territorios Históricos, la
  reducción de 400.000 € del grupo I y el 1,5 % sobre el exceso; en Navarra, el 0 % hasta 250.000 € y
  los tipos por vínculo y título del art. 34.1.a) del Decreto Foral Legislativo 250/2002.
* Las **especialidades del IRPF foral**: una sola escala frente a las dos del régimen común
  ([LIRPF 63.1], [LIRPF 74.1]) y la competencia en la tributación conjunta con residencias distintas
  ([CEPV 6.Dos], [CEN 9.2]); las escalas y el mínimo personal forales son parámetros abiertos.
* El **límite de la armonización**: la presión fiscal efectiva global equivalente ([CEPV 3.b)],
  [CEN 7.b)]), que se mide sobre el conjunto del sistema y no impuesto a impuesto, con la libertad de
  circulación y la prohibición de distorsionar la competencia ([CEPV 3.c)], [CEN 7.c)]) y la
  clasificación común de actividades ([CEPV 3.d)], [CEN 7.d)]).

## Simplificaciones

* Las magnitudes monetarias son `Centimos` (`Nat`), los tipos `PuntosBasicos` (`1 % = 100`) y los
  porcentajes `Porcentaje`, con la aritmética de `LeyEspanola/FinanciacionCCAA/Tipos.lean`, que ya
  usa el tronco del Concierto y del Convenio; los importes se truncan al céntimo inferior en lugar de
  redondearse al más próximo.
  Caso: el 0,2 % de 200.000,00 € da 400,00 € exactos, pero el 0,3 % de 32.870,55 € da 98,61 €
  (9.861 céntimos) y no 98,62 €.
  Fuente: la Ley 12/2002 y la Ley 28/1990 no fijan regla de redondeo; la del céntimo más próximo es
  la del art. 11 de la Ley 46/1998, que ya documenta `LeyEspanola/IRPF/Tipos.lean`.
* El volumen de operaciones se recibe ya cerrado en el sujeto pasivo de cada régimen: no se
  recalcula el cómputo del [CEPV 14.Dos] ni el del [CEN 19.5], ni la elevación al año del ejercicio
  inferior a doce meses ([CEPV 14.Dos], [CEN 19.4]), que ya formaliza
  `ConvenioNavarra.volumenElevadoAlAnio`.
  Caso: una sociedad que inició la actividad en septiembre llega al modelo con el volumen ya elevado
  al año.
  Fuente: Ley 12/2002, art. 14.Dos y 14.Cuatro; Ley 28/1990, art. 19.3 y 19.4.
* El Impuesto sobre Sociedades foral se modela con tres escalones de tipo por volumen de operaciones
  (general, pymes y, donde exista, un tercer escalón más reducido). La norma foral puede articular
  el beneficio de otra forma —por ejemplo, exigiendo además los requisitos de la entidad de reducida
  dimensión del art. 101 LIS— y eso no se modela.
  Caso: una sociedad con 900.000 € de volumen en Navarra tributa por el tercer escalón; si la norma
  foral exigiera además no ser entidad patrimonial, el modelo no lo comprobaría.
  Fuente: Ley 27/2014, arts. 29.1 y 101.1 (BOE-A-2014-12328), de los que el modelo toma los umbrales
  de 1 y 10 millones de euros como escalones de referencia.
* La tributación mínima se aplica sobre la base imponible: `max cuotaLiquida (base × suelo)`. No se
  modelan las minoraciones e incrementos de la base que el [LIS 30 bis] manda considerar (art. 105 y
  reserva por inversiones de la Ley 19/1994), ni el distinto suelo de las entidades de nueva creación
  y de las cooperativas.
  Caso: una sociedad con 1.000.000 € de base y una cuota líquida de 50.000 € (el 5 %) satisface un
  suelo del 15 % con 150.000 €, sin descontar ninguna Reserva por Inversiones.
  Fuente: Ley 27/2014, art. 30 bis, apartados 1 y 2 (BOE-A-2014-12328).
* Del Impuesto sobre el Patrimonio se modela el mínimo exento y se recibe la escala como parámetro;
  no se modelan las exenciones del [LIP 4], la afectación de bienes a actividades económicas del
  [LIP 5] ni los límites de la cuota del [LIP 31], que ya formaliza
  `LeyEspanola/Patrimonio/ImpuestoPatrimonio.lean`.
  Caso: una vivienda habitual de 500.000 € no se descuenta aquí de la base imponible aunque el
  art. 4 la declare exenta hasta 300.000 €.
  Fuente: Ley 19/1991, arts. 4, 5 y 31 (BOE-A-1991-14392).
* Del Impuesto sobre Sucesiones y Donaciones solo se modela la deuda tributaria entre familiares
  directos (cónyuge, descendientes y ascendientes). Los vínculos colaterales y extraños, las demás
  reducciones del [LISD 20], los coeficientes por patrimonio preexistente, las bonificaciones
  autonómicas y la tarifa del [LISD 21] quedan fuera: el Concierto y el Convenio se limitan a
  declarar el impuesto de normativa autónoma.
  Caso: un sobrino que hereda 500.000 € en Bizkaia no queda cubierto por el modelo, que solo alcanza
  a cónyuge, descendientes y ascendientes.
  Fuente: Ley 12/2002, art. 25.Uno; Ley 28/1990, art. 31.1; Ley 29/1987, arts. 20 y 21
  (BOE-A-1987-28141).
* Del IRPF foral se modelan la escala de la base general, la del ahorro y el mínimo personal; no se
  modelan las reducciones de la base, las deducciones de la cuota ni los regímenes especiales, que
  son de la LIRPF y de la norma foral.
  Caso: una aportación a un plan de pensiones no reduce la base en este módulo.
  Fuente: Ley 35/2006, arts. 51 y 57 (BOE-A-2006-20764), que el modelo cita solo para el mínimo
  personal.
* Las **cifras forales** son de las normas forales y no del Concierto ni del Convenio, que solo
  atribuyen la potestad (Ley 12/2002, arts. 1.Uno, 3 y 14.Uno; Ley 28/1990, arts. 1 y 2.1). El módulo
  separa dos clases:
  - las que **transcribe con su norma**, porque pudo contrastarlas contra ella: los tipos del
    Impuesto sobre Sociedades, el mínimo exento del Impuesto sobre el Patrimonio de cada Hacienda y la
    deuda tributaria del Impuesto sobre Sucesiones y Donaciones;
  - las que deja **abiertas**, sin valor por defecto y sin teorema que las fije: las escalas del
    Impuesto sobre el Patrimonio y del IRPF foral. `ParametrosIP` no tiene campo de escala —se recibe
    en cada cálculo— y `ParametrosForales.irpf` es `none`.
  Caso: si Gipuzkoa cambiara su mínimo exento del Patrimonio, el modelo solo exigiría cambiar
  `parametrosIPGipuzkoa`; ninguna escala foral se rompería, porque ninguna está transcrita.
  Fuente: Ley 12/2002, arts. 1.Uno, 3 y 14.Uno, y Ley 28/1990, arts. 1 y 2.1; y, para cada cifra, la
  norma foral que cita su propia declaración.

## Interpretaciones

* [CEPV 3.b)] y [CEN 7.b)] mandan mantener «una presión fiscal efectiva global equivalente»: el
  módulo entiende «global» como el conjunto del sistema tributario, no impuesto a impuesto, y deja la
  otra lectura como `Criterios.presionEnElConjunto`.
  Caso: el tipo general del Impuesto sobre Sociedades está un punto por debajo del estatal en el País
  Vasco y tres por encima en Navarra; con la lectura del conjunto, la diferencia vasca de un punto
  cabe en un margen de uno y la navarra de tres no cabe en ese mismo margen, pero la navarra sí
  cabría si otro impuesto la compensara.
  Fuente: Ley 12/2002, art. 3.b); Ley 28/1990, art. 7.b).
* [LIP 28.Uno] y [LIP 28.Dos] se aplican al Impuesto sobre el Patrimonio foral por remisión del
  [CEPV 24] y del [CEN 17.1]: el mínimo exento minora la base imponible y la cuota se calcula sobre
  la base liquidable resultante. La otra lectura —minorar la cuota con la tarifa aplicada al
  mínimo— no es equivalente en una escala progresiva y se deja como
  `Criterios.elMinimoExentoReduceLaBase`.
  Caso: con una base de 1.000.000 €, un mínimo de 800.000 € y la tarifa del art. 30, minorar la base
  da 432,87 € y minorar la cuota da 1.800,00 €; la diferencia de 1.367,13 € sale del escalón del
  0,2 % al 0,3 %.
  Fuente: Ley 19/1991, art. 28, apartados Uno y Dos, y art. 30.2 (BOE-A-1991-14392).
* Los tres Territorios Históricos del Concierto aprueban sus normas forales coordinadamente
  ([CEPV 2.Uno.Cuarto]) y el modelo les asigna los mismos parámetros del Impuesto sobre Sociedades y
  del Impuesto sobre Sucesiones; que la coordinación exija identidad no lo dice el texto, y la lectura
  contraria se deja como `Criterios.losTerritoriosHistoricosCoinciden`. La coordinación no alcanza al
  mínimo exento del Patrimonio, que difiere de hecho entre Gipuzkoa y los otros dos territorios.
  Caso: con la lectura coordinada, Álava y Bizkaia aplican el mismo 24 %; sin ella, `parametrosDe`
  devuelve la instancia divergente y Bizkaia tributa al 22 %.
  Fuente: Ley 12/2002, art. 2.Uno, principio Cuarto, y art. 3.d).

## Duda

* Ninguna norma foral está en `fuentes/`, así que el módulo no puede contrastar sus cifras con
  `scripts/norma.py desfase`: las que transcribe lo hacen contra la norma foral citada en su
  docstring, que es un contraste manual y no automático.
  Caso: el mínimo exento del Patrimonio de Gipuzkoa figura aquí como 700.000 € —Norma Foral 2/2018,
  de 11 de junio—; si una norma posterior lo hubiera elevado a 800.000 €, ningún contraste automático
  lo detectaría.
  Fuente: `fuentes/` no contiene ninguna norma foral; `scripts/norma.py desfase` solo cubre la
  Constitución.

## No formalizado

- [CEPV 3.a)] no formalizado: impone a los Territorios Históricos adecuar la terminología y los
  conceptos de su normativa a la Ley General Tributaria, mandato que no produce una regla comprobable
  sobre datos.
- [CEPV 3.c)] no formalizado: prohíbe los efectos discriminatorios, el menoscabo de la competencia
  empresarial y la distorsión en la asignación de recursos sin fijar magnitudes, de modo que no hay
  término sobre el que operar con `decide`; el módulo no lo sustituye por una etiqueta que diga
  «conforme».
- [CEN 7.c)] no formalizado: el Convenio reproduce la misma prohibición, también sin magnitudes.

## Laguna

* [CEPV 3.b)] y [CEN 7.b)] no dicen cómo se mide la «presión fiscal efectiva global» ni qué margen de
  desviación admiten: no hay en los textos un porcentaje, un índice ni un periodo de referencia. El
  módulo recibe el margen como parámetro y no lo elige.
  Caso: con un margen de cien puntos básicos la diferencia vasca de un punto en el Impuesto sobre
  Sociedades se admite y con cincuenta no; el texto no dice cuál de los dos márgenes es el suyo.
  Fuente: Ley 12/2002, art. 3.b); Ley 28/1990, art. 7.b).
-/

namespace LeyEspanola.Territorial.RegimenesForales

open LeyEspanola.FinanciacionCCAA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que los textos no resuelven. -/
structure Criterios where
  /-- [CEPV 3.b)] [CEN 7.b)] ¿La «presión fiscal efectiva global equivalente» se mide sobre el
  conjunto del sistema tributario (`true`, lectura adoptada) o impuesto a impuesto (`false`)?
  Caso: con diferencias de −300 y +300 puntos básicos en dos impuestos, la lectura del conjunto da una
  diferencia nula y admite el margen cero; la lectura por impuestos rechaza las dos.
  Fuente: Ley 12/2002, art. 3.b), y Ley 28/1990, art. 7.b), que dicen «global» y no «por cada figura
  tributaria». -/
  presionEnElConjunto : Bool := true
  /-- [LIP 28.Uno] [CEPV 24] [CEN 17.1] ¿El mínimo exento minora la base imponible antes de aplicar
  la escala (`true`, lectura adoptada) o minora la cuota con la tarifa aplicada al mínimo (`false`)?
  Caso: base de 1.000.000 €, mínimo de 800.000 € y la tarifa del art. 30: con `true` la cuota es
  432,87 €; con `false`, 1.800,00 €.
  Fuente: Ley 19/1991, art. 28.Uno y 28.Dos (BOE-A-1991-14392). -/
  elMinimoExentoReduceLaBase : Bool := true
  /-- [CEPV 2.Uno.Cuarto] ¿La coordinación entre los Territorios Históricos obliga a que aprueben los
  mismos parámetros (`true`, lectura adoptada) o solo a que colaboren (`false`)?
  Caso: con `true`, Álava, Bizkaia y Gipuzkoa comparten el tipo general del 24 %; con `false`,
  `parametrosDe` devuelve la instancia divergente y Bizkaia tributa al 22 %.
  Fuente: Ley 12/2002, art. 2.Uno, principio Cuarto, y art. 3.d). -/
  losTerritoriosHistoricosCoinciden : Bool := true
  deriving DecidableEq, Repr

/-! ## Las cuatro Haciendas Forales y su régimen -/

/-- [CEPV 1.Uno] [CEN 1] Los dos regímenes de financiación foral: el Concierto Económico con el País
Vasco y el Convenio Económico con Navarra. -/
inductive RegimenForal where
  | conciertoVasco
  | convenioNavarro
  deriving DecidableEq, Repr

/-- [CEPV 1.Uno] [CEN 1] La norma que aprueba cada régimen. -/
def RegimenForal.norma : RegimenForal → String
  | .conciertoVasco => "Ley 12/2002, de 23 de mayo (BOE-A-2002-9969)"
  | .convenioNavarro => "Ley 28/1990, de 26 de diciembre (BOE-A-1990-31117)"

/-- [CEPV 1.Dos] Las cuatro Haciendas Forales: las tres Diputaciones Forales de los Territorios
Históricos y la Hacienda Pública de Navarra. -/
inductive HaciendaForal where
  | alava
  | bizkaia
  | gipuzkoa
  | navarra
  deriving DecidableEq, Repr

/-- [CEPV 1.Uno] [CEN 1] El régimen de cada Hacienda: Navarra se rige por el Convenio y los tres
Territorios Históricos por el Concierto. -/
def HaciendaForal.regimen : HaciendaForal → RegimenForal
  | .alava => .conciertoVasco
  | .bizkaia => .conciertoVasco
  | .gipuzkoa => .conciertoVasco
  | .navarra => .convenioNavarro

/-- [CEPV 1.Uno] `true` para los Territorios Históricos del País Vasco. -/
def HaciendaForal.esVasca : HaciendaForal → Bool
  | .alava => true
  | .bizkaia => true
  | .gipuzkoa => true
  | .navarra => false

/-- [CEPV 1.Uno] [CEN 1] La Comunidad Autónoma a la que pertenece la Hacienda, con el vocabulario de
`LeyEspanola/FinanciacionCCAA/Tipos.lean`. -/
def HaciendaForal.comunidadAutonoma : HaciendaForal → ComunidadAutonoma
  | .alava => .paisVasco
  | .bizkaia => .paisVasco
  | .gipuzkoa => .paisVasco
  | .navarra => .navarra

/-- [CEPV 1.Dos] El territorio del Concierto en el que opera la Hacienda; `none` si no forma parte del
Concierto. -/
def HaciendaForal.territorioDelConcierto : HaciendaForal → Option ConciertoVasco.Territorio
  | .alava => some ConciertoVasco.Territorio.vasco
  | .bizkaia => some ConciertoVasco.Territorio.vasco
  | .gipuzkoa => some ConciertoVasco.Territorio.vasco
  | .navarra => none

/-- [CEN 8.1] El territorio del Convenio en el que opera la Hacienda; `none` si no forma parte del
Convenio. -/
def HaciendaForal.territorioDelConvenio : HaciendaForal → Option ConvenioNavarra.Territorio
  | .alava => none
  | .bizkaia => none
  | .gipuzkoa => none
  | .navarra => some ConvenioNavarra.Territorio.navarra

/-- [CEPV 1.Dos] [CEN 1] Las cuatro Haciendas Forales. -/
def todasLasHaciendasForales : List HaciendaForal :=
  [.alava, .bizkaia, .gipuzkoa, .navarra]

theorem hay_cuatro_haciendas_forales : todasLasHaciendasForales.length = 4 := by decide

/-- [CEPV 1.Uno] [CEN 1] Ninguna Hacienda Foral pertenece al régimen común de financiación
autonómica de la Ley 22/2009. -/
theorem ninguna_hacienda_foral_es_de_regimen_comun (h : HaciendaForal) :
    h.comunidadAutonoma.esRegimenComun = false := by
  cases h <;> decide

/-- [CEPV 1.Dos] Los tres Territorios Históricos operan en el territorio vasco del Concierto. -/
theorem los_tres_territorios_historicos_estan_en_el_territorio_vasco :
    HaciendaForal.alava.territorioDelConcierto = some ConciertoVasco.Territorio.vasco ∧
      HaciendaForal.bizkaia.territorioDelConcierto = some ConciertoVasco.Territorio.vasco ∧
      HaciendaForal.gipuzkoa.territorioDelConcierto
        = some ConciertoVasco.Territorio.vasco := by
  decide

/-- [CEPV 1.Dos] [CEN 8.1] Navarra no forma parte del Concierto Económico: su Hacienda no tiene
territorio en él, sino en el Convenio. -/
theorem navarra_no_esta_en_el_concierto :
    HaciendaForal.navarra.territorioDelConcierto = none ∧
      HaciendaForal.navarra.territorioDelConvenio
        = some ConvenioNavarra.Territorio.navarra := by
  decide

/-- [CEN 1] Los tres Territorios Históricos no son parte del Convenio de Navarra: su contraparte es
el territorio común. -/
theorem los_territorios_historicos_no_estan_en_el_convenio :
    HaciendaForal.alava.territorioDelConvenio = none ∧
      HaciendaForal.bizkaia.territorioDelConvenio = none ∧
      HaciendaForal.gipuzkoa.territorioDelConvenio = none := by
  decide

/-! ## A quién se aplican los parámetros: la regla de competencia -/

/-- [CEPV 14.Uno] [CEN 18.1] Los datos del sujeto pasivo del Impuesto sobre Sociedades, en el régimen
del Concierto o en el del Convenio. -/
inductive SujetoIS where
  /-- Sujeto pasivo regido por el Concierto (País Vasco). -/
  | delConcierto (sp : ConciertoVasco.SujetoPasivoIS)
  /-- Sujeto pasivo regido por el Convenio (Navarra). -/
  | delConvenio (sp : ConvenioNavarra.SujetoPorVolumenDeOperaciones)
  deriving DecidableEq, Repr

/-- [CEPV 14.Uno] [CEN 18.1] [CEN 18.2] `true` si al sujeto se le aplica normativa foral del
Impuesto sobre Sociedades, que es la condición para que rijan los parámetros de este módulo. -/
def SujetoIS.aplicaNormativaForal (s : SujetoIS)
    (c : ConciertoVasco.Criterios := {}) : Bool :=
  match s with
  | .delConcierto sp => decide (ConciertoVasco.normativaDelIS sp c = .autonoma)
  | .delConvenio sp => decide (ConvenioNavarra.normativaAplicable sp = .foralNavarra)

/-- [CEPV 15.Dos] [CEN 19.2] `true` si el sujeto tributa a las dos Administraciones por razón del
volumen de operaciones, que es lo que no le da normativa foral. -/
def SujetoIS.tributaEnParteALaHaciendaForal : SujetoIS → Bool
  | .delConcierto sp =>
      decide ((ConciertoVasco.exaccionDelIS sp).alEstado ≠ 0) &&
        decide ((ConciertoVasco.exaccionDelIS sp).aLaDiputacion ≠ 0)
  | .delConvenio sp => decide (ConvenioNavarra.regimenDeExaccion sp = .conjunta)

/-- Predicado decidible: el sujeto aplica normativa foral. -/
def AplicaNormativaForal (s : SujetoIS) : Prop := s.aplicaNormativaForal = true

instance (s : SujetoIS) : Decidable (AplicaNormativaForal s) := by
  unfold AplicaNormativaForal
  infer_instance

/-- Predicado decidible: el sujeto tributa solo a la Hacienda Foral. -/
def TributaSoloALaHaciendaForal (s : SujetoIS) : Prop :=
  s.tributaEnParteALaHaciendaForal = false

instance (s : SujetoIS) : Decidable (TributaSoloALaHaciendaForal s) := by
  unfold TributaSoloALaHaciendaForal
  infer_instance

/-- [CEPV 15.Uno] Sociedad domiciliada en el País Vasco con un volumen de operaciones por debajo de
los doce millones de euros: la Diputación la exacciona en exclusiva. -/
def sociedadVascaPequenia : SujetoIS :=
  .delConcierto
    { domicilioFiscal := .vasco, volumenEjercicioAnterior := euros 5000000,
      volumenVasco := euros 5000000 }

/-- [CEPV 14.Uno] [CEPV 15.Dos] Sociedad domiciliada en territorio común que supera los doce millones
de euros y realiza en el País Vasco el 40 % de sus operaciones: tributa a las dos Administraciones en
proporción y queda bajo normativa común. -/
def sociedadComunConElCuarentaPorCientoEnElPaisVasco : SujetoIS :=
  .delConcierto
    { domicilioFiscal := .comun, volumenEjercicioAnterior := euros 20000000,
      volumenVasco := euros 8000000, volumenComun := euros 12000000 }

/-- [CEPV 14.Uno] Sociedad domiciliada en territorio común que realiza en el País Vasco el 80 % de sus
operaciones: la normativa es la autónoma aunque el domicilio esté en territorio común. -/
def sociedadComunConElOchentaPorCientoEnElPaisVasco : SujetoIS :=
  .delConcierto
    { domicilioFiscal := .comun, volumenEjercicioAnterior := euros 100000000,
      volumenVasco := euros 80000000, volumenComun := euros 20000000 }

/-- [CEN 19.1.a] Sociedad domiciliada en Navarra con un volumen por debajo de los doce millones:
tributa en exclusiva a Navarra. -/
def sociedadNavarraPequenia : SujetoIS :=
  .delConvenio
    { domicilio := .navarra, operaEnNavarra := true, operaEnComun := false,
      volumenDelEjercicioAnterior := euros 5000000 }

example : AplicaNormativaForal sociedadVascaPequenia := by decide
example : AplicaNormativaForal sociedadNavarraPequenia := by decide
example : ¬ AplicaNormativaForal sociedadComunConElCuarentaPorCientoEnElPaisVasco := by decide
example : AplicaNormativaForal sociedadComunConElOchentaPorCientoEnElPaisVasco := by decide

/-- [CEPV 14.Uno] [CEPV 15.Dos] Tributar en parte a la Diputación por el volumen de operaciones no da
derecho a los parámetros forales: la sociedad domiciliada en territorio común con el 40 % de sus
operaciones en el País Vasco ingresa parte de su cuota a la Diputación y se liquida, sin embargo, con
la normativa de territorio común. -/
theorem la_exaccion_proporcional_no_da_derecho_a_los_parametros_forales :
    sociedadComunConElCuarentaPorCientoEnElPaisVasco.tributaEnParteALaHaciendaForal = true ∧
      sociedadComunConElCuarentaPorCientoEnElPaisVasco.aplicaNormativaForal = false := by
  decide

/-- [CEPV 14.Uno] [CEPV 15.Uno] La sociedad domiciliada en el País Vasco por debajo del umbral aplica
normativa foral y tributa en exclusiva a la Diputación: en ella coinciden competencia y parámetros. -/
theorem la_sociedad_vasca_pequenia_aplica_los_parametros_y_tributa_solo_a_la_diputacion :
    sociedadVascaPequenia.aplicaNormativaForal = true ∧
      sociedadVascaPequenia.tributaEnParteALaHaciendaForal = false := by
  decide

/-- [CEN 18.2] La entidad de un grupo fiscal domiciliada en territorio común con el 80 % de sus
operaciones en Navarra queda bajo normativa común pese a superar el 75 %: la salvedad del grupo fiscal
le cierra el acceso a los parámetros forales. -/
theorem el_grupo_fiscal_no_accede_a_los_parametros_forales :
    (SujetoIS.delConvenio
        { domicilio := .comun, operaEnNavarra := true, operaEnComun := true,
          volumenDelEjercicioAnterior := euros 100000000,
          operacionesRealizadasEnComun := euros 20000000,
          esParteDeUnGrupoFiscal := true }).aplicaNormativaForal = false := by
  decide

/-- [CEPV 6.Uno] [CEN 9.1] El IRPF es de normativa autónoma y lo exacciona la Hacienda del territorio
de residencia habitual: los parámetros del IRPF foral solo rigen para quien reside en el territorio. -/
def aplicaParametrosDelIRPFForal (resideEnElPaisVasco resideEnNavarra : Bool) : Bool :=
  resideEnElPaisVasco || resideEnNavarra

example : aplicaParametrosDelIRPFForal true false = true := by decide
example : aplicaParametrosDelIRPFForal false true = true := by decide
example : aplicaParametrosDelIRPFForal false false = false := by decide

/-- [CEPV 6.Dos] La unidad familiar con residencias distintas que opta por la tributación conjunta se
liquida con los parámetros del territorio del miembro con mayor base liquidable, que aquí es el País
Vasco. -/
theorem la_conjunta_aplica_los_parametros_del_miembro_con_mayor_base :
    ConciertoVasco.territorioDeLaUnidadFamiliar
        { residenciaHabitual := .comun, baseLiquidable := euros 20000 }
        { residenciaHabitual := .vasco, baseLiquidable := euros 30000 }
      = ConciertoVasco.Territorio.vasco := by
  decide

/-- [CEN 9.2] La unidad familiar navarra con residencias distintas se liquida con los parámetros de
Navarra solo si allí reside el miembro con mayor base liquidable. -/
theorem la_conjunta_navarra_no_sigue_al_conyuge_sino_a_la_mayor_base :
    ConvenioNavarra.exaccionEnTributacionConjunta
        { todosResidenEnNavarra := false, optanPorLaTributacionConjunta := true,
          elMiembroConMayorBaseLiquidableResideEnNavarra := false }
      = ConvenioNavarra.Exaccion.administracionDelEstado := by
  decide

/-! ## Impuesto sobre Sociedades foral -/

/-- Los tipos del Impuesto sobre Sociedades de una Hacienda Foral, por escalón de volumen de
operaciones. El tipo general y el de pymes son obligatorios; el tercer escalón y el suelo de la
tributación mínima se desactivan con `tieneTipoDeMicroempresa := false` y `tributacionMinima := 0`. -/
structure ParametrosIS where
  /-- [CEPV 14.Uno] [CEN 18.1] Tipo general de gravamen, en puntos básicos. -/
  tipoGeneral : PuntosBasicos
  /-- [CEPV 14.Uno] [CEN 18.1] Tipo de las pymes, en puntos básicos. -/
  tipoPymes : PuntosBasicos
  /-- Volumen de operaciones hasta el que se aplica el tipo de pymes. El modelo toma el umbral de la
  entidad de reducida dimensión del art. 101.1 LIS como escalón de referencia; la norma foral puede
  fijar otro. -/
  umbralPymes : Centimos := LeyEspanola.IS.TiposCuotaYDeducciones.umbralDeReducidaDimension
  /-- `true` si la Hacienda tiene un tercer escalón de tipo para los volúmenes menores. -/
  tieneTipoDeMicroempresa : Bool := false
  /-- Tercer escalón de tipo, en puntos básicos. -/
  tipoMicroempresa : PuntosBasicos := 0
  /-- Volumen de operaciones hasta el que se aplica el tercer escalón; el modelo toma el umbral de la
  microempresa del art. 29.1 LIS como escalón de referencia. -/
  umbralMicroempresa : Centimos := LeyEspanola.IS.TiposCuotaYDeducciones.umbralDeMicroempresa
  /-- [LIS 30 bis] Suelo de la tributación mínima, en puntos básicos sobre la base imponible; `0`
  significa que la Hacienda no tiene tributación mínima. -/
  tributacionMinima : PuntosBasicos := 0
  deriving DecidableEq, Repr

/-- Tipo aplicable según el volumen de operaciones del ejercicio anterior. -/
def ParametrosIS.tipoPorVolumen (p : ParametrosIS) (volumen : Centimos) : PuntosBasicos :=
  if p.tieneTipoDeMicroempresa && volumen ≤ p.umbralMicroempresa then p.tipoMicroempresa
  else if volumen ≤ p.umbralPymes then p.tipoPymes
  else p.tipoGeneral

/-- Cuota íntegra del Impuesto sobre Sociedades foral: el tipo del escalón que corresponde al volumen
de operaciones aplicado a la base imponible. -/
def ParametrosIS.cuotaIntegra (p : ParametrosIS) (volumen base : Centimos) : Centimos :=
  aplicarPuntosBasicos base (p.tipoPorVolumen volumen)

/-- [LIS 30 bis] Cuota líquida con el suelo de la tributación mínima: la cuota líquida no puede quedar
por debajo del tipo mínimo aplicado a la base imponible. -/
def ParametrosIS.cuotaConTributacionMinima (p : ParametrosIS) (base cuotaLiquida : Centimos) :
    Centimos :=
  LeyEspanola.IS.maxCentimos cuotaLiquida (aplicarPuntosBasicos base p.tributacionMinima)

/-- `max a b ≤ c` cuando los dos están por debajo de `c`. -/
theorem maxCentimos_le_de_le (a b c : Centimos) (ha : a ≤ c) (hb : b ≤ c) :
    LeyEspanola.IS.maxCentimos a b ≤ c := by
  unfold LeyEspanola.IS.maxCentimos
  split
  · exact hb
  · exact ha

/-- Aplicar un tipo menor no puede dar una cuota mayor: `aplicarPuntosBasicos` es monótono en el
tipo. -/
theorem aplicarPuntosBasicos_monotonoEnElTipo (x : Centimos) (a b : PuntosBasicos) (h : a ≤ b) :
    aplicarPuntosBasicos x a ≤ aplicarPuntosBasicos x b := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-- El tipo de pymes rige hasta su umbral cuando la Hacienda no tiene tercer escalón. -/
theorem el_tipo_de_pymes_rige_hasta_el_umbral (p : ParametrosIS) (v : Centimos)
    (hmicro : p.tieneTipoDeMicroempresa = false) (hv : v ≤ p.umbralPymes) :
    p.tipoPorVolumen v = p.tipoPymes := by
  simp [ParametrosIS.tipoPorVolumen, hmicro, hv]

/-- Por encima del umbral de pymes rige el tipo general. -/
theorem por_encima_del_umbral_rige_el_tipo_general (p : ParametrosIS) (v : Centimos)
    (hmicro : p.tieneTipoDeMicroempresa = false) (hv : ¬ v ≤ p.umbralPymes) :
    p.tipoPorVolumen v = p.tipoGeneral := by
  simp [ParametrosIS.tipoPorVolumen, hmicro, hv]

/-- [LIS 30 bis] [CEPV 14.Uno] [CEN 18.1] El suelo de la tributación mínima, cuando no excede del tipo
que corresponde al volumen de operaciones, nunca lleva la cuota líquida por encima de la cuota íntegra
del Impuesto. -/
theorem la_tributacion_minima_no_excede_la_cuota_del_tipo_general
    (p : ParametrosIS) (volumen base cuotaLiquida : Centimos)
    (hmin : p.tributacionMinima ≤ p.tipoPorVolumen volumen)
    (hcuota : cuotaLiquida ≤ p.cuotaIntegra volumen base) :
    p.cuotaConTributacionMinima base cuotaLiquida ≤ p.cuotaIntegra volumen base := by
  unfold ParametrosIS.cuotaConTributacionMinima ParametrosIS.cuotaIntegra
  exact maxCentimos_le_de_le cuotaLiquida _ _ hcuota
    (aplicarPuntosBasicos_monotonoEnElTipo base _ _ hmin)

/-- [CEPV 14.Uno] Los tipos del Impuesto sobre Sociedades de los Territorios Históricos: 24 % de tipo
general y 20 % para las pymes hasta el umbral del art. 101.1 LIS. -/
def parametrosISVasco : ParametrosIS where
  tipoGeneral := 2400
  tipoPymes := 2000
  umbralPymes := LeyEspanola.IS.TiposCuotaYDeducciones.umbralDeReducidaDimension
  tieneTipoDeMicroempresa := false
  tributacionMinima := 1500

/-- [CEN 18.1] Los tipos del Impuesto sobre Sociedades de Navarra: 28 % de tipo general, 23 % para las
pymes y un tercer escalón del 19 % para los volúmenes menores. -/
def parametrosISNavarra : ParametrosIS where
  tipoGeneral := 2800
  tipoPymes := 2300
  umbralPymes := LeyEspanola.IS.TiposCuotaYDeducciones.umbralDeReducidaDimension
  tieneTipoDeMicroempresa := true
  tipoMicroempresa := 1900
  umbralMicroempresa := LeyEspanola.IS.TiposCuotaYDeducciones.umbralDeMicroempresa
  tributacionMinima := 1700

/-- [CEPV 14.Uno] [LIS 29.1] El tipo general de los Territorios Históricos está un punto por debajo
del tipo general estatal. -/
theorem el_tipo_general_vasco_es_inferior_al_estatal :
    parametrosISVasco.tipoGeneral < LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral := by decide

/-- [CEPV 14.Uno] [LIS 29.1] El tipo de pymes del Concierto coincide con el tipo del 20 % que el
art. 29.1, párrafo cuarto, reserva a la entidad de reducida dimensión: la diferencia foral en las pymes
no está en el tipo, sino en el general. -/
theorem el_tipo_de_pymes_vasco_coincide_con_el_estatal_de_reducida_dimension :
    parametrosISVasco.tipoPymes = LeyEspanola.IS.TiposCuotaYDeducciones.tipoDeReducidaDimension := by decide

/-- [CEN 18.1] [LIS 29.1] Navarra grava por encima del tipo general estatal en su tipo general. -/
theorem navarra_grava_por_encima_del_tipo_general_estatal :
    LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral < parametrosISNavarra.tipoGeneral := by decide

/-- [CEN 18.1] [LIS 29.1] El tipo navarro de pymes del 23 % supera el tipo estatal del 20 % de la
entidad de reducida dimensión y el del 17 % del primer tramo de la microempresa. -/
theorem navarra_grava_por_encima_de_los_tipos_reducidos_estatales :
    LeyEspanola.IS.TiposCuotaYDeducciones.tipoDeReducidaDimension < parametrosISNavarra.tipoPymes ∧
      (LeyEspanola.IS.TiposCuotaYDeducciones.escalaDelArt29).tipoDelPrimerTramo
        < parametrosISNavarra.tipoPymes := by
  decide

/-- [CEPV 14.Uno] [CEN 18.1] Los escalones reducidos quedan por debajo del tipo general de su propia
Hacienda: la progresión 19 % < 23 % < 28 % de Navarra y 20 % < 24 % del Concierto. -/
theorem los_escalones_reducidos_quedan_por_debajo_del_tipo_general :
    parametrosISVasco.tipoPymes < parametrosISVasco.tipoGeneral ∧
      parametrosISNavarra.tipoPymes < parametrosISNavarra.tipoGeneral ∧
      parametrosISNavarra.tipoMicroempresa < parametrosISNavarra.tipoPymes := by
  decide

/-- [LIS 30 bis] Los suelos de tributación mínima de las dos Haciendas quedan por debajo de su tipo
general y de su escalón más reducido, de modo que la regla del art. 30 bis nunca convierte la cuota
mínima en una cuota superior a la íntegra. -/
theorem los_suelos_minimos_caben_dentro_de_los_tipos :
    parametrosISVasco.tributacionMinima ≤ parametrosISVasco.tipoPymes ∧
      parametrosISNavarra.tributacionMinima ≤ parametrosISNavarra.tipoMicroempresa := by
  decide

/-- [CEPV 14.Uno] Una sociedad vasca con 2.000.000 € de volumen y 1.000.000 € de base tributa al 20 %:
200.000 €. -/
example : parametrosISVasco.cuotaIntegra (euros 2000000) (euros 1000000) = euros 200000 := by
  decide

/-- [CEPV 14.Uno] La misma sociedad con 20.000.000 € de volumen tributa al 24 %: 240.000 €. -/
example : parametrosISVasco.cuotaIntegra (euros 20000000) (euros 1000000) = euros 240000 := by
  decide

/-- [CEN 18.1] En Navarra los tres escalones dan 19 %, 23 % y 28 % sobre una base de 1.000.000 €. -/
theorem los_tres_escalones_navarros_sobre_un_millon :
    parametrosISNavarra.cuotaIntegra (euros 500000) (euros 1000000) = euros 190000 ∧
      parametrosISNavarra.cuotaIntegra (euros 5000000) (euros 1000000) = euros 230000 ∧
      parametrosISNavarra.cuotaIntegra (euros 20000000) (euros 1000000) = euros 280000 := by
  decide

/-- [CEN 19.1.a] El umbral que separa los escalones se mide con «no exceder»: exactamente diez
millones de euros cae en el escalón de pymes y un céntimo más en el general. -/
theorem el_umbral_se_mide_por_no_exceder :
    parametrosISVasco.tipoPorVolumen (euros 10000000) = parametrosISVasco.tipoPymes ∧
      parametrosISVasco.tipoPorVolumen (euros 10000000 + 1) = parametrosISVasco.tipoGeneral := by
  decide

/-- [LIS 30 bis] Con un suelo del 15 %, una sociedad vasca con 1.000.000 € de base y una cuota líquida
de 50.000 € (el 5 %) satisface el mínimo con 150.000 €. -/
example :
    parametrosISVasco.cuotaConTributacionMinima (euros 1000000) (euros 50000) = euros 150000 := by
  decide

/-- [LIS 30 bis] La misma sociedad con una cuota líquida de 300.000 € no sufre corrección: el suelo no
la alcanza. -/
example :
    parametrosISVasco.cuotaConTributacionMinima (euros 1000000) (euros 300000) = euros 300000 := by
  decide

/-- [LIS 30 bis] Una Hacienda sin suelo de tributación mínima no corrige la cuota líquida. -/
example :
    ({ parametrosISVasco with tributacionMinima := 0 }).cuotaConTributacionMinima
        (euros 1000000) (euros 50000) = euros 50000 := by
  decide

/-! ## Impuesto sobre el Patrimonio foral -/

/-- [CEPV 24] [CEN 17.1] [LIP 28] Mínimo exento del Impuesto sobre el Patrimonio de una Hacienda
Foral. Es el dato del impuesto que el módulo transcribe de la norma foral; la escala no se transcribe
y se recibe en cada cálculo, porque `fuentes/` no contiene esas normas. -/
structure ParametrosIP where
  /-- [LIP 28.Uno] Importe del mínimo exento, en céntimos. -/
  minimoExento : Centimos
  deriving DecidableEq, Repr

/-- [LIP 28.Uno] [CEPV 24] [CEN 17.1] Base liquidable: la base imponible minorada en el mínimo
exento, o la base imponible entera si se adopta la lectura de la minoración de la cuota. -/
def ParametrosIP.baseLiquidable (p : ParametrosIP) (c : Criterios) (baseImponible : Centimos) :
    Centimos :=
  if c.elMinimoExentoReduceLaBase then baseImponible - p.minimoExento else baseImponible

/-- [LIP 28] [LIP 30] [CEPV 24] [CEN 17.1] Cuota íntegra del Impuesto sobre el Patrimonio foral con
la escala que se reciba, según la lectura del mínimo exento que fije
`Criterios.elMinimoExentoReduceLaBase`. La escala es un parámetro abierto: cada norma foral aprueba
la suya y `fuentes/` no las contiene, de modo que el módulo no la identifica con la del [LIP 30.2]. -/
def cuotaDelPatrimonioForal (p : ParametrosIP) (c : Criterios)
    (escala : List LeyEspanola.Patrimonio.Tramo) (baseImponible : Centimos) : Centimos :=
  let cuotaSobreLaBase :=
    LeyEspanola.Patrimonio.aplicarTarifa escala (p.baseLiquidable c baseImponible)
  if c.elMinimoExentoReduceLaBase then cuotaSobreLaBase
  else cuotaSobreLaBase - LeyEspanola.Patrimonio.aplicarTarifa escala p.minimoExento

/-- [LIP 28.Uno] Con la lectura adoptada, el mínimo exento minora la base imponible. -/
theorem el_minimo_exento_minora_la_base (p : ParametrosIP) (base : Centimos) :
    p.baseLiquidable {} base = base - p.minimoExento := rfl

/-- [LIP 28.Uno] Con la lectura contraria, la base liquidable es la base imponible entera y el mínimo
exento opera después, sobre la cuota: el criterio cambia la base sobre la que se aplica la escala. -/
theorem sin_la_lectura_de_la_base_el_minimo_no_se_resta (p : ParametrosIP) (base : Centimos) :
    p.baseLiquidable { elMinimoExentoReduceLaBase := false } base = base := rfl

/-- [LIP 28] Una base imponible que no alcanza el mínimo exento deja la base liquidable a cero y no
devenga cuota. -/
theorem por_debajo_del_minimo_exento_la_base_liquidable_es_cero (p : ParametrosIP)
    (base : Centimos) (h : base ≤ p.minimoExento) : p.baseLiquidable {} base = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [CEPV 24] Mínimo exento del Impuesto sobre el Patrimonio de Álava: 800.000 €. Norma Foral 9/2013,
de 11 de marzo, del Impuesto sobre el Patrimonio. -/
def parametrosIPAlava : ParametrosIP where
  minimoExento := euros 800000

/-- [CEPV 24] Mínimo exento del Impuesto sobre el Patrimonio de Bizkaia: 800.000 €. Norma Foral
2/2013, de 27 de febrero, del Impuesto sobre el Patrimonio, art. 30. -/
def parametrosIPBizkaia : ParametrosIP where
  minimoExento := euros 800000

/-- [CEPV 24] Mínimo exento del Impuesto sobre el Patrimonio de Gipuzkoa: 700.000 €, cien mil euros
menos que los otros dos Territorios Históricos. Norma Foral 2/2018, de 11 de junio, del Impuesto sobre
el Patrimonio. -/
def parametrosIPGipuzkoa : ParametrosIP where
  minimoExento := euros 700000

/-- [CEN 17.1] Mínimo exento del Impuesto sobre el Patrimonio de Navarra: 550.000 €. Ley Foral
13/1992, de 19 de noviembre, del Impuesto sobre el Patrimonio, art. 28. -/
def parametrosIPNavarra : ParametrosIP where
  minimoExento := euros 550000

/-- [CEPV 24] El mínimo exento del Patrimonio no es el mismo en las cuatro Haciendas, ni siquiera
dentro del Concierto: Gipuzkoa lo tiene 100.000 € por debajo de Álava y de Bizkaia, y Navarra 250.000 €
por debajo de Álava. La coordinación del [CEPV 2.Uno.Cuarto] no llega a esta cifra. -/
theorem el_minimo_exento_del_patrimonio_difiere_entre_haciendas :
    parametrosIPGipuzkoa.minimoExento = parametrosIPBizkaia.minimoExento - euros 100000 ∧
      parametrosIPNavarra.minimoExento = parametrosIPAlava.minimoExento - euros 250000 ∧
      parametrosIPGipuzkoa.minimoExento ≠ parametrosIPAlava.minimoExento := by
  decide

/-- [CEPV 24] [CEN 17.1] [LIP 28.Dos] Solo el mínimo exento de Gipuzkoa coincide con el supletorio de
700.000 € del art. 28.Dos: Álava y Bizkaia lo superan en 100.000 € y Navarra se queda 150.000 € por
debajo. Donde la norma foral habla, el artículo estatal no fija la cifra. -/
theorem solo_el_minimo_exento_de_gipuzkoa_es_el_supletorio :
    parametrosIPAlava.minimoExento
        = LeyEspanola.Patrimonio.ImpuestoPatrimonio.MinimoExentoEstatal + euros 100000 ∧
      parametrosIPGipuzkoa.minimoExento
        = LeyEspanola.Patrimonio.ImpuestoPatrimonio.MinimoExentoEstatal ∧
      parametrosIPNavarra.minimoExento + euros 150000
        = LeyEspanola.Patrimonio.ImpuestoPatrimonio.MinimoExentoEstatal := by
  decide

/-- [LIP 28] Con la tarifa del [LIP 30.2], que es la que el modelo conoce, el mismo patrimonio de
750.000 € no paga en Bizkaia —el mínimo de 800.000 € lo cubre— y paga los 50.000 € que exceden del
mínimo de Gipuzkoa al 0,2 %: 100 €. La diferencia sale del mínimo exento y no de la escala. -/
theorem el_mismo_patrimonio_medio_paga_en_gipuzkoa_y_no_en_bizkaia :
    cuotaDelPatrimonioForal parametrosIPBizkaia {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 750000) = 0 ∧
      cuotaDelPatrimonioForal parametrosIPGipuzkoa {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 750000) = euros 100 := by
  decide

/-- [LIP 28] El mínimo navarro de 550.000 € deja 450.000 € de base liquidable en un patrimonio de un
millón, que con la tarifa del [LIP 30.2] dan 1.414,36 €; los 200.000 € que deja el mínimo de 800.000 €
de Álava y Bizkaia dan 432,87 €. -/
theorem el_mismo_millon_tributa_distinto_segun_el_minimo_exento :
    cuotaDelPatrimonioForal parametrosIPAlava {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 1000000) = 43287 ∧
      cuotaDelPatrimonioForal parametrosIPNavarra {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 1000000) = 141436 := by
  decide

/-- [LIP 28] Con la lectura de la minoración de la cuota, el mismo millón paga 1.800 € en Álava en
vez de 432,87 €: 1.367,13 € de diferencia por el escalón del 0,2 % al 0,3 %. -/
example :
    cuotaDelPatrimonioForal parametrosIPAlava { elMinimoExentoReduceLaBase := false }
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 1000000) = euros 1800 := by
  decide

/-! ## Impuesto sobre Sucesiones y Donaciones foral -/

/-- Los vínculos con el causante o donante que el módulo considera familiares directos. -/
inductive Vinculo where
  | conyuge
  | descendiente
  | ascendiente
  deriving DecidableEq, Repr

/-- [CEPV 25.Uno] [CEN 31.1] El título de la adquisición. La norma foral no grava igual una herencia
que una donación entre los mismos parientes: en Navarra el cónyuge que recibe «mortis causa» no
tributa por los primeros 250.000 € y el que recibe por donación paga el 0,80 % desde el primer euro
(art. 34.1.a), ordinales 1.º y 2.º, del Decreto Foral Legislativo 250/2002). -/
inductive Titulo where
  | mortisCausa
  | donacion
  deriving DecidableEq, Repr

/-- [CEPV 25.Uno] [CEN 31.1] La deuda tributaria de un vínculo para un título: la reducción que
minora la base imponible y la tarifa que grava lo que queda. -/
structure TarifaVinculo where
  /-- Reducción de la base imponible por razón del vínculo, en céntimos. -/
  reduccion : Centimos
  /-- Tarifa aplicable a la base liquidable, con la semántica de `LeyEspanola.Patrimonio.Tramo`:
  `hasta` es el extremo inferior del tramo, `cuotaAcumulada` la cuota íntegra en ese extremo y
  `tipoRestoPB` el tipo en puntos básicos que grava el exceso. Una sola fila con `hasta = 0` es un
  tipo único. -/
  escala : List LeyEspanola.Patrimonio.Tramo
  deriving DecidableEq, Repr

/-- Las tres tarifas de un título, una por vínculo. -/
structure TarifasPorTitulo where
  conyuge : TarifaVinculo
  descendiente : TarifaVinculo
  ascendiente : TarifaVinculo
  deriving DecidableEq, Repr

/-- Tarifa que corresponde a un vínculo. -/
def TarifasPorTitulo.paraVinculo : TarifasPorTitulo → Vinculo → TarifaVinculo
  | t, .conyuge => t.conyuge
  | t, .descendiente => t.descendiente
  | t, .ascendiente => t.ascendiente

/-- [CEPV 25.Uno] [CEN 31.1] La deuda tributaria entre familiares directos de una Hacienda Foral: una
tarifa por título y por vínculo. No hay campo de «exención plena»: en los Territorios Históricos la
cuota es cero por debajo de 400.000 € porque la tarifa se aplica a una base liquidable nula, no porque
el impuesto esté declarado exento. -/
structure ParametrosISD where
  mortisCausa : TarifasPorTitulo
  donacion : TarifasPorTitulo
  deriving DecidableEq, Repr

/-- Tarifa de un título y un vínculo. -/
def ParametrosISD.paraVinculo (p : ParametrosISD) (t : Titulo) (v : Vinculo) : TarifaVinculo :=
  match t with
  | .mortisCausa => p.mortisCausa.paraVinculo v
  | .donacion => p.donacion.paraVinculo v

/-- [CEPV 25.Uno] [CEN 31.1] Base liquidable entre familiares directos: la base imponible minorada en
la reducción del vínculo, sin poder quedar negativa. -/
def ParametrosISD.baseLiquidable (p : ParametrosISD) (t : Titulo) (v : Vinculo)
    (baseImponible : Centimos) : Centimos :=
  baseImponible - (p.paraVinculo t v).reduccion

/-- [CEPV 25.Uno] [CEN 31.1] Cuota íntegra del Impuesto sobre Sucesiones y Donaciones entre familiares
directos: la tarifa del vínculo aplicada a la base liquidable. -/
def ParametrosISD.cuota (p : ParametrosISD) (t : Titulo) (v : Vinculo) (base : Centimos) : Centimos :=
  LeyEspanola.Patrimonio.aplicarTarifa (p.paraVinculo t v).escala (p.baseLiquidable t v base)

/-- Una tarifa de una sola fila que arranca en cero es un tipo único sobre toda la base. -/
theorem aplicarTarifa_unaSolaFila (pb : PuntosBasicos) (base : Centimos) :
    LeyEspanola.Patrimonio.aplicarTarifa [⟨0, 0, pb⟩] base = aplicarPuntosBasicos base pb := by
  simp only [LeyEspanola.Patrimonio.aplicarTarifa, LeyEspanola.Patrimonio.aplicarTarifa.aux,
    LeyEspanola.Patrimonio.aplicarPuntosBasicos, aplicarPuntosBasicos]
  split <;> simp_all

/-- Una tarifa que arranca con un tramo a cuota cero y cuyo segundo tramo también deja la cuota en cero
no grava nada por debajo de ese segundo umbral, sea cual sea el resto de la tabla. -/
theorem aplicarTarifa_nadaPorDebajoDelPrimerUmbral (umbral : Centimos) (pb : PuntosBasicos)
    (resto : List LeyEspanola.Patrimonio.Tramo) (base : Centimos) (h : base < umbral) :
    LeyEspanola.Patrimonio.aplicarTarifa (⟨0, 0, 0⟩ :: ⟨umbral, 0, pb⟩ :: resto) base = 0 := by
  simp only [LeyEspanola.Patrimonio.aplicarTarifa, LeyEspanola.Patrimonio.aplicarTarifa.aux,
    LeyEspanola.Patrimonio.aplicarPuntosBasicos]
  split
  · simp_all
  · rename_i h2
    exact absurd h h2

/-- [CEPV 25.Uno] La tarifa del grupo I en los Territorios Históricos: el 1,5 % sobre el exceso de la
reducción de 400.000 € por cada sucesor o donatario. -/
def tarifaVascaGrupoI : TarifaVinculo where
  reduccion := euros 400000
  escala := [⟨0, 0, 150⟩]

/-- [CEPV 25.Uno] La deuda tributaria de los Territorios Históricos entre familiares directos: los tres
vínculos y los dos títulos tienen la misma reducción de 400.000 € y el mismo 1,5 % sobre el exceso.
Norma Foral 4/2015, de 25 de marzo, del Impuesto sobre Sucesiones y Donaciones de Bizkaia —reducción en
el art. 42, tipo en el art. 47—; Norma Foral 2/2022, de 10 de marzo, del Impuesto sobre Sucesiones y
Donaciones de Gipuzkoa; Norma Foral 11/2005, de 16 de mayo, del Impuesto sobre Sucesiones y Donaciones
de Álava. El art. 25.Uno del Concierto solo declara el impuesto de normativa autónoma: las cifras son
de la norma foral, no del Concierto. -/
def parametrosISDVasco : ParametrosISD where
  mortisCausa :=
    { conyuge := tarifaVascaGrupoI
      descendiente := tarifaVascaGrupoI
      ascendiente := tarifaVascaGrupoI }
  donacion :=
    { conyuge := tarifaVascaGrupoI
      descendiente := tarifaVascaGrupoI
      ascendiente := tarifaVascaGrupoI }

/-- [CEPV 25.Uno] En los Territorios Históricos la cuota del grupo I es el 1,5 % del exceso sobre
400.000 €, cualquiera que sea el vínculo y el título. -/
theorem la_tarifa_del_concierto_es_el_uno_y_medio_por_ciento_del_exceso (t : Titulo) (v : Vinculo)
    (base : Centimos) :
    parametrosISDVasco.cuota t v base = aplicarPuntosBasicos (base - euros 400000) 150 := by
  cases t <;> cases v <;>
    simp [ParametrosISD.cuota, ParametrosISD.baseLiquidable, ParametrosISD.paraVinculo,
      TarifasPorTitulo.paraVinculo, parametrosISDVasco, tarifaVascaGrupoI, aplicarTarifa_unaSolaFila]

/-- [CEPV 25.Uno] Por debajo de la reducción de 400.000 € no hay cuota: no es una exención declarada,
sino una base liquidable nula. -/
theorem en_el_concierto_no_se_tributa_hasta_cuatrocientos_mil (t : Titulo) (v : Vinculo)
    (base : Centimos) (h : base ≤ euros 400000) : parametrosISDVasco.cuota t v base = 0 := by
  rw [la_tarifa_del_concierto_es_el_uno_y_medio_por_ciento_del_exceso, Nat.sub_eq_zero_of_le h]
  simp [aplicarPuntosBasicos]

/-- [CEN 31.1] Decreto Foral Legislativo 250/2002, de 16 de diciembre, por el que se aprueba el Texto
Refundido de las disposiciones del Impuesto sobre Sucesiones y Donaciones, art. 34.1.a), ordinal 1.º:
el cónyuge o miembro de una pareja estable no tributa por los primeros 250.000 € de una adquisición
«mortis causa» y paga el 0,80 % sobre el exceso. -/
def tarifaNavarraConyugeMortisCausa : TarifaVinculo where
  reduccion := 0
  escala := [⟨0, 0, 0⟩, ⟨euros 250000, 0, 80⟩]

/-- [CEN 31.1] Art. 34.1.a), ordinal 2.º: la donación entre cónyuges o miembros de una pareja estable
tributa al 0,80 % desde el primer euro. -/
def tarifaNavarraConyugeDonacion : TarifaVinculo where
  reduccion := 0
  escala := [⟨0, 0, 80⟩]

/-- [CEN 31.1] Art. 34.1.a), ordinal 3.º: los ascendientes y descendientes en línea recta por
consanguinidad, adoptantes y adoptados no tributan por los primeros 250.000 € de una adquisición
«mortis causa» y el exceso va al 2 %, 4 %, 8 %, 12 % y 16 %, con cuota íntegra de 5.000, 25.000,
89.000 y 233.000 € en los extremos de 500.000, 1.000.000, 1.800.000 y 3.000.000 €. -/
def tarifaNavarraLineaRectaMortisCausa : TarifaVinculo where
  reduccion := 0
  escala :=
    [ ⟨0, 0, 0⟩
    , ⟨euros 250000, 0, 200⟩
    , ⟨euros 500000, euros 5000, 400⟩
    , ⟨euros 1000000, euros 25000, 800⟩
    , ⟨euros 1800000, euros 89000, 1200⟩
    , ⟨euros 3000000, euros 233000, 1600⟩ ]

/-- [CEN 31.1] Art. 34.1.a), ordinal 4.º: la misma línea recta en donación, del 0,80 % hasta 250.000 €
y del 2 %, 3 %, 4 %, 6 % y 8 % en los tramos siguientes. -/
def tarifaNavarraLineaRectaDonacion : TarifaVinculo where
  reduccion := 0
  escala :=
    [ ⟨0, 0, 80⟩
    , ⟨euros 250000, euros 2000, 200⟩
    , ⟨euros 500000, euros 7000, 300⟩
    , ⟨euros 1000000, euros 22000, 400⟩
    , ⟨euros 1800000, euros 54000, 600⟩
    , ⟨euros 3000000, euros 126000, 800⟩ ]

/-- [CEN 31.1] La deuda tributaria de Navarra entre familiares directos. El art. 34.1.a) del Decreto
Foral Legislativo 250/2002 no tiene reducción por parentesco ni bonificación en cuota: todo el juego
está en el tipo, que depende del título y del vínculo. El Convenio solo declara el impuesto de
normativa autónoma: las cifras son de la norma foral. -/
def parametrosISDNavarra : ParametrosISD where
  mortisCausa :=
    { conyuge := tarifaNavarraConyugeMortisCausa
      descendiente := tarifaNavarraLineaRectaMortisCausa
      ascendiente := tarifaNavarraLineaRectaMortisCausa }
  donacion :=
    { conyuge := tarifaNavarraConyugeDonacion
      descendiente := tarifaNavarraLineaRectaDonacion
      ascendiente := tarifaNavarraLineaRectaDonacion }

/-- [CEN 31.1] El art. 34.1.a) del Decreto Foral Legislativo 250/2002 no tiene reducción por razón del
parentesco: la reducción es cero en los dos títulos y en los tres vínculos, de modo que la base
liquidable de estos parámetros es la base imponible entera. -/
theorem en_navarra_la_reduccion_por_parentesco_es_cero (t : Titulo) (v : Vinculo)
    (base : Centimos) : parametrosISDNavarra.baseLiquidable t v base = base := by
  cases t <;> cases v <;> rfl

/-- [CEN 31.1] El cónyuge navarro no tributa por los primeros 250.000 € de la herencia y paga el
0,80 % del exceso: una herencia de 400.000 € deja 1.200 € de cuota. -/
theorem el_conyuge_navarro_no_tributa_por_los_primeros_doscientos_cincuenta_mil :
    parametrosISDNavarra.cuota .mortisCausa .conyuge (euros 250000) = 0 ∧
      parametrosISDNavarra.cuota .mortisCausa .conyuge (euros 400000) = euros 1200 := by
  decide

/-- [CEN 31.1] El primer tramo del art. 34.1.a), ordinales 1.º y 3.º, está a cuota cero: por debajo de
250.000 € ninguna adquisición «mortis causa» al cónyuge, al descendiente o al ascendiente devenga
cuota, sea cual sea el importe. -/
theorem por_debajo_de_doscientos_cincuenta_mil_la_herencia_navarra_no_tributa (v : Vinculo)
    (base : Centimos) (h : base < euros 250000) :
    parametrosISDNavarra.cuota .mortisCausa v base = 0 := by
  cases v <;>
    simp [ParametrosISD.cuota, ParametrosISD.baseLiquidable, ParametrosISD.paraVinculo,
      TarifasPorTitulo.paraVinculo, parametrosISDNavarra, tarifaNavarraConyugeMortisCausa,
      tarifaNavarraLineaRectaMortisCausa, aplicarTarifa_nadaPorDebajoDelPrimerUmbral, h]

/-- [CEN 31.1] El mismo cónyuge en donación no tiene tramo a cero: paga el 0,80 % desde el primer euro,
de modo que los mismos 400.000 € cuestan 3.200 € y no 1.200 €. -/
theorem el_conyuge_navarro_paga_el_ocho_milesimo_desde_el_primer_euro_en_donacion :
    parametrosISDNavarra.cuota .donacion .conyuge (euros 400000) = euros 3200 ∧
      parametrosISDNavarra.cuota .mortisCausa .conyuge (euros 400000) <
        parametrosISDNavarra.cuota .donacion .conyuge (euros 400000) := by
  decide

/-- [CEN 31.1] La escala del art. 34.1.a), ordinal 3.º, sobre una herencia al hijo: 250.000 € a cero,
400.000 € al 2 % del exceso (3.000 €), 500.000 € al 2 % del tramo entero (5.000 €) y 1.200.000 € al
8 % del último tramo sobre 1.000.000 € (41.000 €). -/
theorem la_escala_navarra_de_la_herencia_al_hijo :
    parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 250000) = 0 ∧
      parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 400000) = euros 3000 ∧
      parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 500000) = euros 5000 ∧
      parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 1200000) = euros 41000 := by
  decide

/-- [CEN 31.1] La escala de la donación al hijo del art. 34.1.a), ordinal 4.º, arranca en el 0,80 % y
no en el 0 %: 250.000 € cuestan 2.000 € y 300.000 € cuestan 3.000 €, cuando la misma herencia no
pagaría nada. -/
theorem la_escala_navarra_de_la_donacion_al_hijo :
    parametrosISDNavarra.cuota .donacion .descendiente (euros 250000) = euros 2000 ∧
      parametrosISDNavarra.cuota .donacion .descendiente (euros 300000) = euros 3000 ∧
      parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 250000) = 0 := by
  decide

/-- [CEN 31.1] El ascendiente tributa en Navarra como el descendiente: el art. 34.1.a) los pone en el
mismo ordinal, de modo que la herencia al padre paga lo mismo que la herencia al hijo. -/
theorem en_navarra_el_ascendiente_tributa_como_el_descendiente :
    parametrosISDNavarra.cuota .mortisCausa .ascendiente (euros 500000) =
        parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 500000) ∧
      parametrosISDNavarra.cuota .donacion .ascendiente (euros 500000) =
        parametrosISDNavarra.cuota .donacion .descendiente (euros 500000) := by
  decide

/-- [CEPV 25.Uno] [CEN 31.1] La misma herencia de 500.000 € al hijo paga 1.500 € en los Territorios
Históricos —el 1,5 % de lo que excede de 400.000 €— y 5.000 € en Navarra: el diferencial del Concierto
en el Impuesto sobre Sucesiones no es una exención, es una reducción mayor. -/
theorem la_herencia_al_hijo_paga_distinto_en_cada_regimen :
    parametrosISDVasco.cuota .mortisCausa .descendiente (euros 500000) = euros 1500 ∧
      parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 500000) = euros 5000 ∧
      parametrosISDVasco.cuota .mortisCausa .descendiente (euros 500000) <
        parametrosISDNavarra.cuota .mortisCausa .descendiente (euros 500000) := by
  decide

/-! ## Impuesto sobre la Renta de las Personas Físicas foral -/

/-- [LIRPF 57.1] Mínimo del contribuyente de 5.550 euros anuales del régimen común. El foral es otra
cifra, y este módulo no la transcribe: `fuentes/` no contiene la norma foral del IRPF. -/
def minimoPersonalGeneral : Centimos := euros 5550

/-- [CEPV 6.Uno] [CEN 9.1] Escala de la base general, escala del ahorro y mínimo personal del IRPF de
una Hacienda Foral. Los tres son parámetros abiertos: la norma foral sustituye las dos escalas del
régimen común por una sola y fija su propio mínimo, y `fuentes/` no contiene esa norma, de modo que el
módulo no presenta la tabla estatal como si fuera la foral. -/
structure ParametrosIRPF where
  /-- Mínimo personal del IRPF foral, en céntimos. -/
  minimoPersonal : Centimos
  /-- Escala de la base liquidable general que aprueba la norma foral. -/
  escalaBaseGeneral : List LeyEspanola.IRPF.TramoEscala
  /-- Escala de la base liquidable del ahorro que aprueba la norma foral. -/
  escalaAhorro : List LeyEspanola.IRPF.TramoEscala
  deriving DecidableEq, Repr

/-- [LIRPF 63.1.1.º, LIRPF 63.1.2.º] Cuota íntegra general foral: la escala aplicada a la base,
minorada en la escala aplicada a la parte de la base que corresponde al mínimo personal. -/
def ParametrosIRPF.cuotaGeneral (p : ParametrosIRPF) (baseLiquidable : Centimos) : Centimos :=
  LeyEspanola.IRPF.CuotaYEscalas.cuotaEscala p.escalaBaseGeneral baseLiquidable p.minimoPersonal

/-- [LIRPF 63.1, LIRPF 74.1] Cuota íntegra general del régimen común: la escala estatal más la escala
que haya aprobado la Comunidad Autónoma. -/
def cuotaGeneralDelRegimenComun (escalaAutonomica : List LeyEspanola.IRPF.TramoEscala)
    (baseLiquidable minimoPersonal : Centimos) : Centimos :=
  LeyEspanola.IRPF.CuotaYEscalas.cuotaEscala LeyEspanola.IRPF.CuotaYEscalas.escalaGeneralEstatal baseLiquidable minimoPersonal
    + LeyEspanola.IRPF.CuotaYEscalas.cuotaEscala escalaAutonomica baseLiquidable minimoPersonal

/-- [LIRPF 63.1, LIRPF 74.1] La cuota del régimen común es la estatal más la autonómica, las dos sobre
la misma base y el mismo mínimo. -/
theorem la_cuota_comun_anade_la_parte_autonomica (e : List LeyEspanola.IRPF.TramoEscala)
    (b m : Centimos) :
    cuotaGeneralDelRegimenComun e b m
      = LeyEspanola.IRPF.CuotaYEscalas.cuotaEscala LeyEspanola.IRPF.CuotaYEscalas.escalaGeneralEstatal b m
        + LeyEspanola.IRPF.CuotaYEscalas.cuotaEscala e b m := rfl

/-- [CEPV 6.Uno] [CEN 9.1] La cuota foral se calcula con una sola escala: no lleva la segunda que el
[LIRPF 74.1] añade a la estatal en el régimen común, sea cual sea la escala que apruebe la norma foral.
Es lo único de la cuota del IRPF foral que el módulo puede afirmar: la tabla y el mínimo son parámetros
que la norma foral fija y que `fuentes/` no permite transcribir. -/
theorem la_cuota_foral_no_lleva_la_parte_autonomica (p : ParametrosIRPF) (b : Centimos) :
    p.cuotaGeneral b
      = LeyEspanola.IRPF.CuotaYEscalas.cuotaEscala p.escalaBaseGeneral b p.minimoPersonal := rfl

/-- [LIRPF 63.1.1.º] Parámetros de prueba con la tabla y el mínimo del régimen común. No son los
forales: sirven para comprobar la aritmética de la cuota y por eso no los lleva ninguna Hacienda. -/
def parametrosIRPFDePrueba : ParametrosIRPF where
  minimoPersonal := minimoPersonalGeneral
  escalaBaseGeneral := LeyEspanola.IRPF.CuotaYEscalas.escalaGeneralEstatal
  escalaAhorro := LeyEspanola.IRPF.CuotaYEscalas.escalaAhorroEstatal

/-- [LIRPF 63.1] Con la escala general estatal y el mínimo del art. 57, una base de 30.000 € deja una
cuota de 3.055,50 €. -/
theorem cuotaGeneralSobreTreintaMil :
    parametrosIRPFDePrueba.cuotaGeneral (euros 30000) = 305550 := by
  decide

/-- [LIRPF 74.1] Si la Comunidad Autónoma aprobara la escala estatal, el contribuyente del régimen
común pagaría el doble que quien solo tiene una escala: la segunda escala es la que separa los dos
regímenes, no la tabla. -/
theorem el_mismo_minimo_y_la_misma_escala_duplican_la_cuota_en_el_regimen_comun :
    cuotaGeneralDelRegimenComun LeyEspanola.IRPF.CuotaYEscalas.escalaGeneralEstatal (euros 30000)
        minimoPersonalGeneral
      = 2 * parametrosIRPFDePrueba.cuotaGeneral (euros 30000) := by
  decide

/-- [LIRPF 63.1.2.º] Los mismos parámetros sin mínimo personal. -/
def parametrosIRPFDePruebaSinMinimo : ParametrosIRPF where
  minimoPersonal := 0
  escalaBaseGeneral := LeyEspanola.IRPF.CuotaYEscalas.escalaGeneralEstatal
  escalaAhorro := LeyEspanola.IRPF.CuotaYEscalas.escalaAhorroEstatal

/-- [LIRPF 63.1.2.º] El mínimo personal minora la cuota con la misma escala: sin él, los mismos
30.000 € darían 3.582,75 €. -/
example : parametrosIRPFDePruebaSinMinimo.cuotaGeneral (euros 30000) = 358275 := by decide

/-- [LIRPF 57.1] Los mismos parámetros con un mínimo personal de 6.000 €. -/
def parametrosIRPFDePruebaConMinimoAmpliado : ParametrosIRPF where
  minimoPersonal := euros 6000
  escalaBaseGeneral := LeyEspanola.IRPF.CuotaYEscalas.escalaGeneralEstatal
  escalaAhorro := LeyEspanola.IRPF.CuotaYEscalas.escalaAhorroEstatal

/-- [LIRPF 57.1] Un mínimo personal mayor reduce la cuota de la misma base: 6.000 € en lugar de 5.550 €
rebajan la cuota de los mismos 30.000 €. -/
theorem un_minimo_personal_mayor_reduce_la_cuota :
    parametrosIRPFDePruebaConMinimoAmpliado.cuotaGeneral (euros 30000)
      < parametrosIRPFDePrueba.cuotaGeneral (euros 30000) := by
  decide

/-- [CEPV 6.Uno] [CEN 9.1] El mínimo personal foral es un parámetro de la Hacienda y no una constante:
el módulo no lo identifica con los 5.550 € del art. 57.1, que son los del régimen común. -/
theorem el_minimo_personal_foral_es_independiente_del_general :
    parametrosIRPFDePruebaConMinimoAmpliado.minimoPersonal ≠ minimoPersonalGeneral := by
  decide

/-! ## La capa completa: `ParametrosForales` -/

/-- [CEPV 1.Uno] [CEN 1] La capa paramétrica diferencial de una Hacienda Foral: los grupos de
parámetros que el Concierto y el Convenio dejan a la normativa autónoma. -/
structure ParametrosForales where
  /-- La Hacienda a la que pertenecen los parámetros. -/
  hacienda : HaciendaForal := .alava
  /-- Tipos del Impuesto sobre Sociedades. -/
  impuestoDeSociedades : ParametrosIS
  /-- Mínimo exento del Impuesto sobre el Patrimonio. Su escala no está aquí: se recibe en
  `cuotaDelPatrimonioForal`, porque `fuentes/` no contiene la norma foral que la aprueba. -/
  impuestoDePatrimonio : ParametrosIP
  /-- Deuda tributaria del Impuesto sobre Sucesiones y Donaciones entre familiares directos. -/
  impuestoDeSucesiones : ParametrosISD
  /-- Escalas y mínimo personal del IRPF. `none` mientras el módulo no transcriba la norma foral que
  los fija: `fuentes/` no la contiene y `ParametrosIRPF` no tiene valor por defecto. -/
  irpf : Option ParametrosIRPF := none
  deriving DecidableEq, Repr

/-- [CEPV 14.Uno] Los parámetros de Álava: su mínimo exento del Patrimonio es el de su norma foral y
el IRPF foral queda sin transcribir. -/
def parametrosAlava : ParametrosForales where
  hacienda := .alava
  impuestoDeSociedades := parametrosISVasco
  impuestoDePatrimonio := parametrosIPAlava
  impuestoDeSucesiones := parametrosISDVasco

/-- [CEPV 14.Uno] Los parámetros de Bizkaia. -/
def parametrosBizkaia : ParametrosForales where
  hacienda := .bizkaia
  impuestoDeSociedades := parametrosISVasco
  impuestoDePatrimonio := parametrosIPBizkaia
  impuestoDeSucesiones := parametrosISDVasco

/-- [CEPV 14.Uno] Los parámetros de Gipuzkoa. -/
def parametrosGipuzkoa : ParametrosForales where
  hacienda := .gipuzkoa
  impuestoDeSociedades := parametrosISVasco
  impuestoDePatrimonio := parametrosIPGipuzkoa
  impuestoDeSucesiones := parametrosISDVasco

/-- [CEN 18.1] Los parámetros de Navarra. -/
def parametrosNavarra : ParametrosForales where
  hacienda := .navarra
  impuestoDeSociedades := parametrosISNavarra
  impuestoDePatrimonio := parametrosIPNavarra
  impuestoDeSucesiones := parametrosISDNavarra

/-- [CEPV 2.Uno.Cuarto] Instancia divergente que solo existe para dar contenido a
`Criterios.losTerritoriosHistoricosCoinciden`: si la coordinación del art. 2.Uno no obligara a aprobar
los mismos parámetros, Bizkaia podría separarse. -/
def parametrosBizkaiaDivergente : ParametrosForales :=
  { parametrosBizkaia with
    impuestoDeSociedades := { parametrosISVasco with tipoGeneral := 2200 } }

/-- [CEPV 1.Uno] [CEN 1] Los parámetros que rigen en una Hacienda, según la lectura de la coordinación
entre Territorios Históricos. -/
def parametrosDe (c : Criterios) : HaciendaForal → ParametrosForales
  | .alava => parametrosAlava
  | .bizkaia =>
      if c.losTerritoriosHistoricosCoinciden then parametrosBizkaia
      else parametrosBizkaiaDivergente
  | .gipuzkoa => parametrosGipuzkoa
  | .navarra => parametrosNavarra

/-- [CEPV 2.Uno.Cuarto] Con la lectura coordinada, los tres Territorios Históricos aplican los mismos
tipos del Impuesto sobre Sociedades y la misma deuda tributaria del Impuesto sobre Sucesiones. La
coordinación no alcanza al mínimo exento del Patrimonio: Gipuzkoa lo tiene 100.000 € por debajo de
Álava y de Bizkaia. -/
theorem con_la_lectura_coordinada_los_tres_territorios_coinciden :
    (parametrosDe {} .alava).impuestoDeSociedades
        = (parametrosDe {} .bizkaia).impuestoDeSociedades ∧
      (parametrosDe {} .bizkaia).impuestoDeSociedades
        = (parametrosDe {} .gipuzkoa).impuestoDeSociedades ∧
      (parametrosDe {} .alava).impuestoDeSucesiones
        = (parametrosDe {} .gipuzkoa).impuestoDeSucesiones := by
  decide

/-- [CEPV 2.Uno.Cuarto] Sin la lectura coordinada, la divergencia es posible y Bizkaia tributa al
22 %: el criterio cambia el resultado. -/
theorem sin_la_lectura_coordinada_bizkaia_puede_divergir :
    (parametrosDe { losTerritoriosHistoricosCoinciden := false } .bizkaia).impuestoDeSociedades
      ≠ (parametrosDe { losTerritoriosHistoricosCoinciden := false } .alava).impuestoDeSociedades := by
  decide

/-- [CEPV 1.Uno] [CEN 1] Navarra no comparte los parámetros del Concierto: los tres primeros grupos
difieren de los de Álava. -/
theorem navarra_no_comparte_los_parametros_del_concierto :
    parametrosNavarra.impuestoDeSociedades ≠ parametrosAlava.impuestoDeSociedades ∧
      parametrosNavarra.impuestoDePatrimonio ≠ parametrosAlava.impuestoDePatrimonio ∧
      parametrosNavarra.impuestoDeSucesiones ≠ parametrosAlava.impuestoDeSucesiones := by
  decide

/-- [CEPV 1.Uno] [CEN 1] Cada instancia lleva el régimen de su Hacienda: el módulo no puede aplicar
los parámetros de un territorio a otro. -/
theorem cada_instancia_lleva_su_hacienda :
    parametrosAlava.hacienda.regimen = RegimenForal.conciertoVasco ∧
      parametrosBizkaia.hacienda.regimen = RegimenForal.conciertoVasco ∧
      parametrosGipuzkoa.hacienda.regimen = RegimenForal.conciertoVasco ∧
      parametrosNavarra.hacienda.regimen = RegimenForal.convenioNavarro := by
  decide

/-- [CEPV 14.Uno] [CEPV 25.Uno] El diferencial del Concierto frente a Navarra en los dos impuestos que
el módulo mide con más de un parámetro: el tipo general del Impuesto sobre Sociedades y la cuota
sucesoria de la herencia al hijo. -/
theorem el_diferencial_del_concierto_frente_a_navarra :
    parametrosAlava.impuestoDeSociedades.tipoGeneral
        < parametrosNavarra.impuestoDeSociedades.tipoGeneral ∧
      parametrosAlava.impuestoDeSucesiones.cuota .mortisCausa .descendiente (euros 500000)
        < parametrosNavarra.impuestoDeSucesiones.cuota .mortisCausa .descendiente (euros 500000) := by
  decide

/-- [CEPV 14.Uno] La sociedad vasca pequeña aplica los parámetros de Bizkaia y su Impuesto sobre
Sociedades sale al 20 % de la base. -/
theorem la_sociedad_vasca_pequenia_tributa_con_los_parametros_de_su_hacienda :
    (parametrosDe {} .bizkaia).impuestoDeSociedades.cuotaIntegra (euros 5000000) (euros 100000)
      = euros 20000 := by
  decide

/-- [CEN 18.1] La sociedad navarra pequeña aplica los parámetros de Navarra y tributa al 19 %. -/
theorem la_sociedad_navarra_microempresa_tributa_con_los_parametros_de_navarra :
    (parametrosDe {} .navarra).impuestoDeSociedades.cuotaIntegra (euros 500000) (euros 100000)
      = euros 19000 := by
  decide

/-- [CEPV 14.Uno] [CEN 18.1] La misma sociedad y la misma base pagan distinto según la Hacienda: el
diferencial de la capa paramétrica es exactamente esto. -/
theorem la_misma_sociedad_paga_distinto_segun_la_hacienda :
    (parametrosDe {} .bizkaia).impuestoDeSociedades.cuotaIntegra (euros 5000000) (euros 100000)
      < (parametrosDe {} .navarra).impuestoDeSociedades.cuotaIntegra (euros 5000000)
        (euros 100000) := by
  decide

/-- [CEPV 24] [CEN 17.1] Un patrimonio de 1.000.000 € paga con la tarifa del [LIP 30.2], que es la
única que el modelo conoce: 432,87 € con los mínimos de 800.000 € de Álava y de Bizkaia, 732,87 € con
los 700.000 € de Gipuzkoa y 1.414,36 € con los 550.000 € de Navarra. La capa de parámetros forales se
distingue aquí solo por el mínimo exento, porque la escala no está transcrita. -/
theorem el_patrimonio_de_un_millon_en_los_dos_regimenes :
    cuotaDelPatrimonioForal (parametrosDe {} .alava).impuestoDePatrimonio {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 1000000) = 43287 ∧
      cuotaDelPatrimonioForal (parametrosDe {} .bizkaia).impuestoDePatrimonio {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 1000000) = 43287 ∧
      cuotaDelPatrimonioForal (parametrosDe {} .gipuzkoa).impuestoDePatrimonio {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 1000000) = 73287 ∧
      cuotaDelPatrimonioForal (parametrosDe {} .navarra).impuestoDePatrimonio {}
        LeyEspanola.Patrimonio.ImpuestoPatrimonio.escalaEstatal (euros 1000000) = 141436 := by
  decide

/-! ## El límite: la presión fiscal efectiva global equivalente -/

/-- [CEPV 3.b)] [CEN 7.b)] Diferencia con signo entre el tipo o la presión de la Hacienda Foral y la
del resto del Estado, en puntos básicos. -/
def diferenciaDePresion (foral comun : PuntosBasicos) : Int :=
  (foral : Int) - (comun : Int)

/-- [CEPV 3.b)] [CEN 7.b)] Suma de las diferencias con signo de todas las figuras del sistema. -/
def presionGlobal (diferencias : List Int) : Int :=
  diferencias.foldl (· + ·) 0

/-- [CEPV 3.b)] [CEN 7.b)] La presión fiscal efectiva global es equivalente cuando la diferencia del
conjunto no excede del margen admitido. -/
def presionEquivalente (diferencias : List Int) (margen : PuntosBasicos) : Bool :=
  decide (Int.natAbs (presionGlobal diferencias) ≤ margen)

/-- [CEPV 3.b)] [CEN 7.b)] La conformidad con la armonización, según la lectura del criterio: sobre el
conjunto de las diferencias o impuesto a impuesto. -/
def conformeConLaArmonizacion (c : Criterios) (diferencias : List Int)
    (margen : PuntosBasicos) : Bool :=
  if c.presionEnElConjunto then presionEquivalente diferencias margen
  else diferencias.all (fun d => decide (Int.natAbs d ≤ margen))

/-- Predicado decidible: el conjunto respeta la presión fiscal equivalente. -/
def PresionEquivalente (diferencias : List Int) (margen : PuntosBasicos) : Prop :=
  presionEquivalente diferencias margen = true

instance (diferencias : List Int) (margen : PuntosBasicos) :
    Decidable (PresionEquivalente diferencias margen) := by
  unfold PresionEquivalente
  infer_instance

/-- Predicado decidible: la capa de parámetros respeta la armonización con la lectura del criterio. -/
def ConformeConLaArmonizacion (c : Criterios) (diferencias : List Int) (margen : PuntosBasicos) :
    Prop :=
  conformeConLaArmonizacion c diferencias margen = true

instance (c : Criterios) (diferencias : List Int) (margen : PuntosBasicos) :
    Decidable (ConformeConLaArmonizacion c diferencias margen) := by
  unfold ConformeConLaArmonizacion
  infer_instance

/-- [CEPV 3.b)] Coincidencia con `ConciertoVasco.presionFiscalEquivalente`, que formaliza el mismo
principio: con una sola diferencia, la lectura de este módulo da lo que da la del Concierto. -/
example :
    presionEquivalente [diferenciaDePresion 2000 2100] 0
      = ConciertoVasco.presionFiscalEquivalente 2000 2100 0 := by
  decide

/-- [CEPV 3.b)] La misma coincidencia con un margen de un punto. -/
example :
    presionEquivalente [diferenciaDePresion 2000 2100] 100
      = ConciertoVasco.presionFiscalEquivalente 2000 2100 100 := by
  decide

/-- [CEPV 3.b)] Y en el sentido contrario, con la presión foral por encima. -/
example :
    presionEquivalente [diferenciaDePresion 2100 2000] 100
      = ConciertoVasco.presionFiscalEquivalente 2100 2000 100 := by
  decide

/-- [CEPV 3.b)] El tipo general vasco está un punto por debajo del estatal: −100 puntos básicos. -/
example : diferenciaDePresion parametrosISVasco.tipoGeneral
    LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral = -100 := by
  decide

/-- [CEN 7.b)] El tipo general navarro está tres puntos por encima del estatal: +300 puntos básicos. -/
example : diferenciaDePresion parametrosISNavarra.tipoGeneral LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral = 300 := by
  decide

/-- [CEPV 3.b)] La diferencia vasca de un punto cabe en un margen de un punto y no en uno de medio
punto: el margen no lo fija el texto, y por eso es un parámetro. -/
theorem la_diferencia_vasca_cabe_en_un_punto_y_no_en_medio :
    presionEquivalente [diferenciaDePresion parametrosISVasco.tipoGeneral
        LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral] 100 = true ∧
      presionEquivalente [diferenciaDePresion parametrosISVasco.tipoGeneral
        LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral] 50 = false := by
  decide

/-- [CEPV 3.b)] [CEN 7.b)] Dos diferencias de signo contrario se compensan: la presión del conjunto es
la misma aunque cada impuesto se aparte tres puntos. -/
theorem las_diferencias_de_signo_contrario_se_compensan :
    presionEquivalente [-300, 300] 0 = true := by
  decide

/-- [CEPV 3.b)] [CEN 7.b)] Una diferencia sin compensación, en cambio, no es equivalente con margen
cero. -/
theorem sin_compensacion_la_presion_no_es_equivalente :
    presionEquivalente [-300, 0] 0 = false := by
  decide

/-- [CEPV 3.b)] [CEN 7.b)] La lectura del conjunto admite lo que la lectura por impuestos rechaza: el
criterio cambia el resultado sobre el mismo conjunto de diferencias. -/
theorem la_lectura_por_impuestos_rechaza_lo_que_el_conjunto_admite :
    conformeConLaArmonizacion {} [-300, 300] 0 = true ∧
      conformeConLaArmonizacion { presionEnElConjunto := false } [-300, 300] 0 = false := by
  decide

/-- [CEPV 3.b)] [CEN 7.b)] Con diferencias del mismo signo la lectura del conjunto puede rechazar lo
que la lectura por impuestos admite: dos diferencias de un punto y medio punto caben cada una en un
margen de un punto y suman dos puntos y medio. -/
theorem la_lectura_del_conjunto_rechaza_lo_que_el_por_impuestos_admite :
    conformeConLaArmonizacion {} [-100, -50] 100 = false ∧
      conformeConLaArmonizacion { presionEnElConjunto := false } [-100, -50] 100 = true := by
  decide

/-- [CEPV 3.b)] [CEN 7.b)] Y con diferencias del mismo signo que caben ambas en el margen, la suma
también cabe: las dos lecturas admiten el caso pequeño. -/
theorem con_diferencias_pequenas_las_dos_lecturas_admiten :
    conformeConLaArmonizacion {} [-50, -50] 100 = true ∧
      conformeConLaArmonizacion { presionEnElConjunto := false } [-50, -50] 100 = true := by
  decide

/-- [CEPV 3.b)] [CEN 7.b)] Los tres Territorios Históricos tienen el mismo diferencial en el Impuesto
sobre Sociedades y Navarra uno distinto: la armonización de una Hacienda no se puede predicar de las
demás. -/
theorem el_diferencial_del_concierto_es_el_mismo_en_sus_tres_haciendas :
    diferenciaDePresion parametrosAlava.impuestoDeSociedades.tipoGeneral
          LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral
        = diferenciaDePresion parametrosBizkaia.impuestoDeSociedades.tipoGeneral
          LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral ∧
      diferenciaDePresion parametrosBizkaia.impuestoDeSociedades.tipoGeneral
          LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral
        = diferenciaDePresion parametrosGipuzkoa.impuestoDeSociedades.tipoGeneral
          LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral ∧
      diferenciaDePresion parametrosGipuzkoa.impuestoDeSociedades.tipoGeneral
          LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral
        ≠ diferenciaDePresion parametrosNavarra.impuestoDeSociedades.tipoGeneral
          LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral := by
  decide

/-- [CEPV 3.d)] [CEN 7.d)] La clasificación común de actividades ganaderas, mineras, industriales,
comerciales, de servicios, profesionales y artísticas tiene siete clases. -/
def clasesDeActividadComun : List String :=
  ["ganadera", "minera", "industrial", "comercial", "de servicios", "profesional", "artísticas"]

/-- [CEPV 3.d)] [CEN 7.d)] La armonización impone la misma clasificación de actividades a las cuatro
Haciendas Forales. -/
theorem la_misma_clasificacion_de_actividades_para_las_cuatro_haciendas :
    clasesDeActividadComun.length = 7 ∧ todasLasHaciendasForales.length = 4 := by
  decide

/-! ## Propuestas para el núcleo -/

/-!
`Centimos`, `PuntosBasicos`, `Saldo`, `euros`, `aplicarPuntosBasicos`, `aplicarPorcentaje`,
`minCentimos` y `maxCentimos` están definidos por separado, con el mismo cuerpo, en
`LeyEspanola/FinanciacionCCAA/Tipos.lean`, `LeyEspanola/IRPF/Tipos.lean`,
`LeyEspanola/IS/Tipos.lean`, `LeyEspanola/ISD/Tipos.lean` y `LeyEspanola/Patrimonio/Tipos.lean`.
Este módulo tiene que importar cuatro de ellos y usar la aritmética de uno con los tipos de otro, lo que
solo funciona porque las cinco definiciones son la misma abreviatura de `Nat`. Convendría un
`Nucleo/Importes.lean` con una sola definición, o al menos con las abreviaturas y las cinco
operaciones, para que la igualdad sea nominal y no accidental.

`ConciertoVasco.presionFiscalEquivalente` y `ConvenioNavarra.presionFiscalEquivalente` formalizan el
mismo principio con firmas distintas ([CEPV 3.b)] y [CEN 7.b)]); `presionGlobal`,
`presionEquivalente` y el margen admitido son candidatos a vivir en `Nucleo/FiscalidadForal.lean`
junto con la lectura del criterio de la presión global, que también es común a los dos regímenes.
-/

end LeyEspanola.Territorial.RegimenesForales
