import LeyEspanola.Presupuestaria.Tipos
import LeyEspanola.Nucleo.Votacion

/-!
# Estabilidad presupuestaria y sostenibilidad financiera (LO 2/2012)

Formaliza la **Ley Orgánica 2/2012, de 27 de abril, de Estabilidad Presupuestaria y Sostenibilidad
Financiera** (LOEPSF, `fuentes/es/BOE-A-2012-5730.md`, texto consolidado a 18/11/2026) sobre el
vocabulario de importes de `LeyEspanola.Presupuestaria.Tipos` y las mayorías de
`LeyEspanola.Nucleo.Votacion` (regla 7 de `AGENTS.md`: la mayoría absoluta y la simple del Congreso y
del Senado ya están formalizadas allí).

Se formaliza:

* el objeto y el ámbito subjetivo ([LOEPSF 1], [LOEPSF 2.1], [LOEPSF 2.2]): los cuatro subsectores de
  las Administraciones Públicas y los entes dependientes que solo quedan sujetos a los preceptos que
  se refieren expresamente a ellos;
* los principios generales ([LOEPSF 3.2], [LOEPSF 3.3], [LOEPSF 4.2], [LOEPSF 4.3], [LOEPSF 5],
  [LOEPSF 6.1], [LOEPSF 6.3], [LOEPSF 7.3], [LOEPSF 8.1], [LOEPSF 8.2], [LOEPSF 9], [LOEPSF 10.1],
  [LOEPSF 10.2], [LOEPSF 10.3]): estabilidad, sostenibilidad financiera —deuda pública y deuda
  comercial, con el periodo medio de pago frente al plazo de la normativa sobre morosidad—,
  plurianualidad, transparencia, eficiencia, responsabilidad y lealtad institucional;
* la instrumentación de la estabilidad ([LOEPSF 11.1] a [LOEPSF 11.6]): déficit estructural cero, el
  0,4 por ciento del PIB cuando hay reformas estructurales —o el límite europeo si es inferior—, la
  excepción del art. 11.3 con la mayoría absoluta de los miembros del Congreso, el equilibrio o
  superávit de las Corporaciones Locales ([LOEPSF 11.4]) y de la Seguridad Social ([LOEPSF 11.5]) con la
  excepción del Fondo de Reserva y la minoración del límite de la Administración central por el déficit
  de la Seguridad Social;
* la regla de gasto ([LOEPSF 12.1] a [LOEPSF 12.5]): gasto computable con las cuatro exclusiones del
  art. 12.2, la comparación con la tasa de referencia sin divisiones, la senda del plan cuando hay
  desequilibrio estructural o deuda pública por encima del objetivo, los ajustes por cambios
  normativos y el destino íntegro a deuda de los ingresos por encima de lo previsto;
* la sostenibilidad de la deuda pública ([LOEPSF 13.1] a [LOEPSF 13.6]): límite global del 60 por
  ciento del PIB, repartido en 44 por ciento para la Administración central, 13 por ciento para el
  conjunto de las Comunidades Autónomas y 3 por ciento para el conjunto de las Corporaciones Locales —con
  el mismo reparto proporcional cuando la normativa europea fija un límite distinto del 60 por ciento—,
  el 13 por ciento del PIB regional de cada Comunidad, la prohibición de endeudamiento neto al
  superar el límite, la autorización por ley y el periodo medio de pago con plan de tesorería;
* la prioridad absoluta del pago de intereses y capital de la deuda pública ([LOEPSF 14]);
* los objetivos de estabilidad y de deuda y su tramitación ([LOEPSF 15.1] a [LOEPSF 15.8],
  [LOEPSF 16], [LOEPSF 17.1] a [LOEPSF 17.5]); el límite de gasto no financiero ([LOEPSF 30.1] a
  [LOEPSF 30.3]), el fondo de contingencia ([LOEPSF 31]) y el destino del superávit ([LOEPSF 32.1] a
  [LOEPSF 32.3]);
* las medidas preventivas ([LOEPSF 18.1] a [LOEPSF 18.5], [LOEPSF 19.1], [LOEPSF 19.2]), correctivas
  ([LOEPSF 20.1] a [LOEPSF 20.7], con la excepción del crédito a corto plazo que no es financiación
  exterior cuando el plan económico-financiero ha sido considerado idóneo por el Consejo de Política
  Fiscal y Financiera, [LOEPSF 21.1] a [LOEPSF 21.3], [LOEPSF 22.1] a [LOEPSF 22.3], con el contenido
  específico del plan de reequilibrio según el supuesto que lo motiva, [LOEPSF 23.1] a [LOEPSF 23.5],
  [LOEPSF 24.1] a [LOEPSF 24.5]) y coercitivas ([LOEPSF 25.1], [LOEPSF 25.2], [LOEPSF 26.1] a
  [LOEPSF 26.3]);
* la transparencia ([LOEPSF 27.1] a [LOEPSF 27.7], [LOEPSF 28.1] a [LOEPSF 28.5]) y el plan
  presupuestario a medio plazo ([LOEPSF 29.1] a [LOEPSF 29.4]);
* las disposiciones adicionales ([LOEPSF DA1.1] a [LOEPSF DA1.9], [LOEPSF DA2.1] a [LOEPSF DA2.3],
  [LOEPSF DA3.1], [LOEPSF DA3.2], [LOEPSF DA4.1], [LOEPSF DA4.2], [LOEPSF DA5], [LOEPSF DA6.1] a
  [LOEPSF DA6.5], [LOEPSF DA7]), transitorias ([LOEPSF DT1.1] a [LOEPSF DT1.4], [LOEPSF DT2],
  [LOEPSF DT3], [LOEPSF DT4]) y finales ([LOEPSF DF1], [LOEPSF DF2.1] a [LOEPSF DF2.5], [LOEPSF DF3.1],
  [LOEPSF DF3.2], [LOEPSF DF5], [LOEPSF DF6], [LOEPSF DF7]).

Simplificaciones:

* Los saldos se reciben ya calculados en céntimos de euro (`Saldo := Int`, negativo = déficit) o en
  puntos básicos del PIB (`PuntosBasicos`, 100 % = 10000); el módulo no rehace la contabilidad
  nacional ni el Sistema Europeo de Cuentas al que remiten los arts. 11.6, 12.2 y 32.3.
  Caso: un déficit estructural del 0,4 por ciento del PIB de una economía de un billón de euros entra
  como 40 puntos básicos y el límite del art. 11.2 se compara con ese entero.
  Fuente: LOEPSF arts. 11.6 y 32.3, texto consolidado BOE-A-2012-5730.
* La variación del gasto computable del art. 12.1 se comprueba multiplicando en lugar de dividir
  (`cumpleReglaDeGasto`), para que sea exacta y decidible.
  Caso: con una tasa de referencia del 2,5 por ciento (250 puntos básicos) un gasto computable que
  pasa de 1.000 a 1.025 euros cumple y uno que pasa a 1.026 no cumple.
  Fuente: LOEPSF art. 12.1 y art. 12.3, texto consolidado BOE-A-2012-5730.
* La resta de las exclusiones del art. 12.2 y del reparto del superávit del art. 32.1 es la resta
  truncada de `Nat`: si las exclusiones superasen el total, el gasto computable sería cero.
  Caso: unos empleos no financieros de 1.000 euros con 1.200 de intereses dan gasto computable 0 y no
  un número negativo.
  Fuente: LOEPSF arts. 12.2 y 32.1, texto consolidado BOE-A-2012-5730.
* Los meses se convierten en días con el parámetro `diasPorMes` (30) cuando la ley fija un plazo en
  meses y hay que compararlo con días; el texto no hace esa conversión.
  Caso: el plazo de un mes del art. 19.2 para adoptar medidas se comprueba con 30 días.
  Fuente: LOEPSF arts. 19.2 y 23.1, texto consolidado BOE-A-2012-5730.
* El plazo máximo de pago a proveedores es el parámetro `plazoMaximoMorosidad` (30 días), porque el
  art. 4.2 y el art. 13.6 remiten al plazo «que en cada momento establezca» la normativa sobre
  morosidad y la disposición adicional quinta precisa que al entrar en vigor la ley era de treinta
  días.
  Caso: con el valor por defecto un periodo medio de pago de 30 días es sostenible y uno de 31 no lo
  es.
  Fuente: LOEPSF arts. 4.2, 13.6 y DA5, texto consolidado BOE-A-2012-5730.
* El procedimiento parlamentario del art. 15.6 se modela como una función de las tres votaciones
  (Congreso, Senado y ratificación del Congreso), no como una tramitación con fechas de Pleno.
  Caso: Senado que rechaza con 140 votos a favor y 125 en contra y Congreso que ratifica con 176
  votos a favor sobre 350 diputados: los objetivos quedan aprobados.
  Fuente: LOEPSF art. 15.6, texto consolidado BOE-A-2012-5730 (redacción de la disposición final 4 de
  la LO 2/2024).

Interpretaciones:

* [LOEPSF 3.3] El art. 3.3 llama estabilidad de los entes del art. 2.2 «posición de equilibrio
  financiero», frente al «equilibrio o superávit estructural» del art. 3.2. Se adopta que el superávit
  también cumple; la lectura contraria queda en `Criterios.equilibrioFinancieroAdmiteSuperavit`.
  Caso: una sociedad mercantil dependiente con 1.000 euros de superávit: con la lectura adoptada tiene
  estabilidad; con la estricta no.
  Fuente: LOEPSF arts. 3.2 y 3.3, texto consolidado BOE-A-2012-5730.
* [LOEPSF 11.3] «En cualquier caso, será necesario que se de una tasa de crecimiento real anual
  negativa del Producto Interior Bruto» se lee como requisito de la recesión económica grave, que es
  el supuesto al que sigue inmediatamente; la lectura de que se exige también para las catástrofes
  naturales y las emergencias queda en `Criterios.pibNegativoExigibleATodasLasCircunstancias`.
  Caso: una catástrofe natural en un año con el PIB creciendo el 1 por ciento: con la lectura adoptada
  el Congreso puede apreciar la excepción; con la otra, no.
  Fuente: LOEPSF art. 11.3, párrafos primero y segundo, texto consolidado BOE-A-2012-5730.
* [LOEPSF 12.4] El aumento del nivel de gasto computable por cambios normativos que elevan la
  recaudación se reconoce «en los años en que se obtengan los aumentos». Se adopta que el aumento
  permanente se mantiene en los ejercicios posteriores; la lectura de que solo se reconoce en el año del
  cambio queda en `Criterios.aumentoDeGastoPorCambioNormativoSeMantiene`.
  Caso: una subida permanente de impuestos que recauda 1.000 millones en 2026: con la lectura adoptada el
  nivel de gasto computable de 2027 también sube 1.000 millones y con la otra no.
  Fuente: LOEPSF art. 12.4, párrafo primero, texto consolidado BOE-A-2012-5730.
* [LOEPSF 11.2] La primera frase prohíbe el déficit estructural a cada Administración Pública y el
  párrafo segundo permite el 0,4 por ciento «en el conjunto». Se adopta que el margen se distribuye
  entre las Administraciones al fijar los objetivos del art. 15, de modo que cada una puede llegar a su
  parte; la lectura estricta (cada Administración siempre a cero y el margen solo en el conjunto) queda
  en `Criterios.elMargenDel04SeDistribuyeEntreAdministraciones`. El módulo comprueba además el límite del
  conjunto (`cumpleLimiteEstructuralDelConjunto`).
  Caso: dos Administraciones con un 0,3 por ciento cada una respectan su parte, pero el conjunto suma un
  0,6 por ciento y supera el 0,4: el conjunto incumple.
  Fuente: LOEPSF art. 11.2, párrafos primero y segundo, texto consolidado BOE-A-2012-5730.
* [LOEPSF 13.1] La Seguridad Social no recibe cupo propio de deuda: el reparto del art. 13.1 suma
  exactamente el 60 por ciento (44 + 13 + 3), de modo que su deuda se computa dentro del 44 por ciento
  de la Administración central.
  Caso: una deuda de la Seguridad Social de 1.000 millones de euros no añade límite: consume el cupo
  de la Administración central.
  Fuente: LOEPSF arts. 2.1.d y 13.1, texto consolidado BOE-A-2012-5730.
* [LOEPSF 15.6] El art. 15.6 no fija la mayoría del primer pronunciamiento del Congreso y sí la simple
  para la ratificación posterior al rechazo del Senado; se adopta la mayoría simple también para el
  primer pronunciamiento, y la alternativa (absoluta) queda en
  `Criterios.mayoriaSimpleParaAprobarObjetivos`.
  Caso: 176 votos a favor y 174 en contra sobre 350 diputados: con la lectura adoptada los objetivos
  quedan aprobados; con la absoluta, rechazados.
  Fuente: LOEPSF art. 15.6, texto consolidado BOE-A-2012-5730.

No formalizado:

- [LOEPSF 1] no formalizado en parte: el objeto de la ley es una proclamación de principios rectores
  que vinculan a todos los poderes públicos; se formaliza su consecuencia, el ámbito subjetivo del
  art. 2 (`Subsector`, `Sujeto`), pero no la cláusula de estilo.
- [LOEPSF 6.2] no formalizado: la disponibilidad pública de la información económico-financiera se
  atribuye al Ministerio de Hacienda y Administraciones Públicas y se remite a las normas y acuerdos
  nacionales y comunitarios; se formaliza solo el deber de información del art. 6.1.
- [LOEPSF 7.1] no formalizado: la planificación plurianual de las políticas de gasto y la ponderación
  de la situación económica son mandatos de orientación sin umbral comprobable; el marco de tres años
  se formaliza en el art. 29.2.
- [LOEPSF 7.2] no formalizado: la eficacia, eficiencia, economía y calidad de la gestión son criterios
  de valoración sin regla cuantificada; el art. 7.3, que sí impone una obligación, se formaliza.
- [LOEPSF 10.2] no formalizado: el deber del Gobierno de velar por la aplicación de los principios
  respetando la autonomía financiera se modela como el resultado (`AplicacionDeLosPrincipios`), sin
  repartir competencias entre el Consejo de Política Fiscal y Financiera y la Comisión Nacional de
  Administración Local, que son órganos de composición ajena a esta ley.
- [LOEPSF 17.1] no formalizado en parte: se formalizan las fechas y los destinatarios, pero la
  facultad del Ministerio de formular «recomendaciones adicionales» no tiene consecuencia jurídica
  comprobable.
- [LOEPSF 23.2] no formalizado: la remisión a las Cortes Generales del plan de la Administración
  central «siguiendo el procedimiento establecido en el artículo 15.6» se resuelve reutilizando
  `tramitacion`, sin duplicar el procedimiento parlamentario.
- [LOEPSF 25.1.b] no formalizado en parte: el depósito se constituye «con intereses en el Banco de
  España»; el tipo de interés no lo fija la ley y no se modela.
- [LOEPSF 27.4] no formalizado: la concreción, el procedimiento y el plazo de remisión de la información
  de Comunidades Autónomas y Corporaciones Locales se remiten a una Orden del Ministro; se formalizan los
  deberes sustantivos de los apartados 1 a 3 y 6.
- [LOEPSF 27.5] no formalizado: la publicación de información económico-financiera por el Ministerio se
  remite a los acuerdos y normas nacionales y a las disposiciones comunitarias.
- [LOEPSF 28.5] no formalizado: los datos y documentos que integran la central de información, sus plazos
  y su publicación se determinan por Orden del Ministro; se formalizan los apartados 1 a 4.
- [LOEPSF DA2.3] no formalizado: la habilitación al Gobierno para desarrollar reglamentariamente el
  procedimiento de responsabilidad por incumplimiento del derecho europeo no fija una regla de conducta;
  se formalizan los apartados 1 y 2 de la disposición.
- [LOEPSF DF4] no formalizado: la disposición final cuarta modifica la Ley Orgánica 8/1980, de
  financiación de las Comunidades Autónomas; es materia de otra ley orgánica.
- [LOEPSF DD.1] y [LOEPSF DD.2] no formalizados: la disposición derogatoria deroga la Ley Orgánica 5/2001
  y el texto refundido de 2007 y deroga las disposiciones que se opongan a la ley; no contiene una regla
  de conducta que comprobar.
-/

open LeyEspanola.Presupuestaria

namespace LeyEspanola.Presupuestaria.EstabilidadPresupuestaria

/-! ## Tipos de base -/

/-- [LOEPSF 2.1] Los cuatro subsectores en que el ámbito subjetivo divide el sector Administraciones
Públicas: Administración central (el Estado y los organismos de la administración central), Comunidades
Autónomas, Corporaciones Locales y Administraciones de Seguridad Social. -/
inductive Subsector where
  /-- Art. 2.1.a): el Estado y los organismos de la administración central. -/
  | administracionCentral
  /-- Art. 2.1.b). -/
  | comunidadesAutonomas
  /-- Art. 2.1.c). -/
  | corporacionesLocales
  /-- Art. 2.1.d). -/
  | seguridadSocial
  deriving Repr, DecidableEq

/-- [LOEPSF 2.2] Los sujetos de la ley: las Administraciones Públicas de los cuatro subsectores del
art. 2.1 y, además, las entidades públicas empresariales, sociedades mercantiles y demás entes de
derecho público dependientes de ellas, que solo quedan sujetos a los preceptos que se refieren
expresamente a los mismos. -/
inductive Sujeto where
  /-- Una Administración Pública del art. 2.1. -/
  | administracion (subsector : Subsector)
  /-- Un ente del art. 2.2 dependiente del subsector indicado. -/
  | enteDependiente (de : Subsector)
  deriving Repr, DecidableEq

namespace Sujeto

/-- Subsector del que depende el sujeto. -/
def subsector : Sujeto → Subsector
  | .administracion s => s
  | .enteDependiente s => s

/-- [LOEPSF 2.1] Solo los sujetos del art. 2.1 son Administraciones Públicas; los del art. 2.2 no. -/
def esAdministracionPublica : Sujeto → Bool
  | .administracion _ => true
  | .enteDependiente _ => false

theorem enteDependiente_no_esAdministracionPublica (s : Subsector) :
    (enteDependiente s).esAdministracionPublica = false := rfl

theorem administracion_esAdministracionPublica (s : Subsector) :
    (administracion s).esAdministracionPublica = true := rfl

end Sujeto

/-- [LOEPSF 2.2] Los entes dependientes quedan sujetos solo a las normas de la ley que se refieran
expresamente a ellos; las Administraciones Públicas del art. 2.1 lo están a todas. -/
def sujetoALaNorma (s : Sujeto) (laNormaSeRefiereALosEntesDelArt2_2 : Bool) : Prop :=
  if s.esAdministracionPublica then True else laNormaSeRefiereALosEntesDelArt2_2 = true

instance (s : Sujeto) (b : Bool) : Decidable (sujetoALaNorma s b) := by
  unfold sujetoALaNorma
  split <;> infer_instance

/-- Una norma que no se refiere expresamente a los entes del art. 2.2 no les obliga. -/
example : ¬ sujetoALaNorma (.enteDependiente .corporacionesLocales) false := by decide

/-- Pero sí les obliga cuando se refiere expresamente a ellos. -/
example : sujetoALaNorma (.enteDependiente .corporacionesLocales) true := by decide

/-- Las Administraciones Públicas del art. 2.1 están sujetas a todas las normas de la ley. -/
example : sujetoALaNorma (.administracion .corporacionesLocales) false := by decide

/-- Saldo presupuestario en céntimos de euro: negativo es déficit y positivo superávit. -/
abbrev Saldo := Int

/-- Fecha del calendario (mes y día) para los plazos que la ley fija por fechas. -/
structure Fecha where
  /-- Mes, de 1 a 12. -/
  mes : Nat
  /-- Día del mes. -/
  dia : Nat
  deriving Repr, DecidableEq

/-- Una fecha es anterior a otra comparando mes y día. -/
def Fecha.antesDe (a b : Fecha) : Prop := a.mes * 100 + a.dia < b.mes * 100 + b.dia

instance (a b : Fecha) : Decidable (a.antesDe b) := inferInstanceAs (Decidable (_ < _))

/-- [LOEPSF DA5] Plazo máximo de pago a proveedores: treinta días. La disposición adicional quinta
remite al plazo que «en cada momento establezca» la normativa sobre morosidad y precisa que al entrar
en vigor esta ley era de treinta días; por eso es un parámetro con ese valor por defecto, no una
constante legal. -/
def plazoMaximoMorosidad : Nat := 30

/-- Días que se toman por mes cuando la ley habla de meses. El texto no convierte meses en días: es un
parámetro de cómputo, no una cifra legal. -/
def diasPorMes : Nat := 30

example : plazoMaximoMorosidad = 30 := rfl

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 15.6: el primer pronunciamiento del Congreso sobre los objetivos no tiene mayoría fijada.
  `true` = mayoría simple (lectura adoptada), coherente con la simple que el mismo apartado exige para
  la ratificación; `false` = mayoría absoluta.
  Caso: 176 votos a favor y 174 en contra sobre 350 diputados: con `true` los objetivos quedan
  aprobados y con `false` rechazados.
  Fuente: LOEPSF art. 15.6, párrafos segundo a cuarto, texto consolidado BOE-A-2012-5730. -/
  mayoriaSimpleParaAprobarObjetivos : Bool := true
  /-- Art. 3.3: la «posición de equilibrio financiero» de los entes del art. 2.2. `true` = el superávit
  también cumple (lectura adoptada); `false` = el saldo ha de ser exactamente cero, porque el art. 3.3
  no menciona el superávit que sí añade el art. 3.2.
  Caso: un ente con 1.000 euros de superávit: con `true` está en equilibrio financiero y con `false`
  no lo está.
  Fuente: LOEPSF arts. 3.2 y 3.3, texto consolidado BOE-A-2012-5730. -/
  equilibrioFinancieroAdmiteSuperavit : Bool := true
  /-- Art. 12.4: el aumento del nivel de gasto computable por cambios normativos que elevan la
  recaudación se reconoce «en los años en que se obtengan los aumentos». `true` = el aumento
  permanente se traslada también a los ejercicios posteriores (lectura adoptada); `false` = solo al
  año en que se obtiene la recaudación.
  Caso: una subida permanente de impuestos que recauda 1.000 millones en 2026: con `true` el nivel de
  gasto computable de 2027 también sube 1.000 millones y con `false` no.
  Fuente: LOEPSF art. 12.4, párrafo primero, texto consolidado BOE-A-2012-5730. -/
  aumentoDeGastoPorCambioNormativoSeMantiene : Bool := true
  /-- Art. 11.3: «En cualquier caso, será necesario que se de una tasa de crecimiento real anual
  negativa del Producto Interior Bruto». `false` = el requisito se predica de la recesión económica
  grave, que es el supuesto al que sigue la frase (lectura adoptada); `true` = se exige también para
  las catástrofes naturales y las emergencias extraordinarias.
  Caso: una catástrofe natural en un ejercicio con el PIB creciendo el 1 por ciento: con `false` el
  Congreso puede apreciar la excepción y con `true` no.
  Fuente: LOEPSF art. 11.3, párrafos primero y segundo, texto consolidado BOE-A-2012-5730. -/
  pibNegativoExigibleATodasLasCircunstancias : Bool := false
  /-- Art. 11.2: el 0,4 por ciento se predica «en el conjunto de las Administraciones Públicas», mientras
  que la prohibición inicial se predica de cada Administración Pública. `true` = el margen se distribuye
  entre las Administraciones al fijar los objetivos y cada una puede llegar a su parte (lectura
  adoptada); `false` = el margen solo se comprueba en el conjunto y cada Administración ha de tener
  déficit estructural cero.
  Caso: con reformas estructurales, la Administración central con un déficit estructural del 0,2 por
  ciento: con `true` cumple su parte del margen y con `false` incumple siempre.
  Fuente: LOEPSF art. 11.2, párrafos primero y segundo, texto consolidado BOE-A-2012-5730. -/
  elMargenDel04SeDistribuyeEntreAdministraciones : Bool := true

/-! ## Principios generales (arts. 3 a 10) -/

/-- [LOEPSF 3.1] La elaboración, aprobación y ejecución de los Presupuestos se realiza en un marco de
estabilidad presupuestaria coherente con la normativa europea. -/
def enUnMarcoDeEstabilidad (coherenteConLaNormativaEuropea : Bool) : Prop :=
  coherenteConLaNormativaEuropea = true

instance (b : Bool) : Decidable (enUnMarcoDeEstabilidad b) :=
  inferInstanceAs (Decidable (_ = _))

example : enUnMarcoDeEstabilidad true := by decide
example : ¬ enUnMarcoDeEstabilidad false := by decide

/-- [LOEPSF 3.2] Estabilidad presupuestaria de las Administraciones Públicas: situación de equilibrio o
superávit estructural. -/
def estabilidadEstructural (saldoEstructural : Saldo) : Prop := 0 ≤ saldoEstructural

instance (s : Saldo) : Decidable (estabilidadEstructural s) :=
  inferInstanceAs (Decidable (0 ≤ s))

/-- [LOEPSF 3.3] Estabilidad presupuestaria de los sujetos del art. 2.2: posición de equilibrio
financiero. El texto no dice si un superávit la cumple; lo decide
`Criterios.equilibrioFinancieroAdmiteSuperavit`. -/
def equilibrioFinanciero (saldo : Saldo) (c : Criterios := {}) : Prop :=
  if c.equilibrioFinancieroAdmiteSuperavit then 0 ≤ saldo else saldo = 0

instance (s : Saldo) (c : Criterios) : Decidable (equilibrioFinanciero s c) := by
  unfold equilibrioFinanciero
  split <;> infer_instance

example : estabilidadEstructural 0 := by decide
example : estabilidadEstructural (euros 1000 : Saldo) := by decide
example : ¬ estabilidadEstructural (-1) := by decide
example : equilibrioFinanciero 0 := by decide
example : equilibrioFinanciero (euros 500 : Saldo) := by decide
example : ¬ equilibrioFinanciero (euros 500 : Saldo)
    { equilibrioFinancieroAdmiteSuperavit := false } := by decide
example : equilibrioFinanciero (0 : Saldo) { equilibrioFinancieroAdmiteSuperavit := false } := by
  decide

/-- Una situación financiera a los efectos del art. 4.2, ya cuantificada. -/
structure SituacionFinanciera where
  /-- Déficit estructural en puntos básicos del PIB. -/
  deficitEstructural : PuntosBasicos
  /-- Límite de déficit estructural aplicable, en puntos básicos del PIB. -/
  limiteDeDeficit : PuntosBasicos
  /-- Deuda pública en céntimos. -/
  deudaPublica : Centimos
  /-- Límite de deuda pública en céntimos. -/
  limiteDeDeuda : Centimos
  /-- Periodo medio de pago a proveedores en días. -/
  periodoMedioDePago : Nat
  /-- Plazo máximo de la normativa sobre morosidad en días. -/
  plazoDeMorosidad : Nat := plazoMaximoMorosidad
  /-- Cumplimiento del principio de prudencia financiera del art. 4.3. -/
  prudenciaFinanciera : Bool := true

/-- [LOEPSF 4.1] Las actuaciones de las Administraciones Públicas y demás sujetos están sujetas al
principio de sostenibilidad financiera. [LOEPSF 4.2] Sostenibilidad financiera: capacidad para financiar
compromisos de gasto presentes y futuros dentro de los límites de déficit, deuda pública y morosidad de
la deuda comercial. [LOEPSF 4.3] Las operaciones financieras se someten además al principio de prudencia
financiera. -/
def sostenibilidadFinanciera (f : SituacionFinanciera) : Prop :=
  f.deficitEstructural ≤ f.limiteDeDeficit ∧ f.deudaPublica ≤ f.limiteDeDeuda ∧
  f.periodoMedioDePago ≤ f.plazoDeMorosidad ∧ f.prudenciaFinanciera = true

instance (f : SituacionFinanciera) : Decidable (sostenibilidadFinanciera f) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LOEPSF 4.2] Sostenibilidad de la deuda comercial: el periodo medio de pago a los proveedores no
supera el plazo máximo previsto en la normativa sobre morosidad. -/
def sostenibilidadDeudaComercial (pmp : Nat) (plazo : Nat := plazoMaximoMorosidad) : Prop :=
  pmp ≤ plazo

instance (pmp : Nat) (plazo : Nat) : Decidable (sostenibilidadDeudaComercial pmp plazo) :=
  inferInstanceAs (Decidable (_ ≤ _))

theorem deudaComercialSostenible_si_noSuperaElPlazo {pmp plazo : Nat}
    (h : pmp ≤ plazo) : sostenibilidadDeudaComercial pmp plazo := h

theorem deudaComercialSostenible_alLimite : sostenibilidadDeudaComercial 30 := by decide

/-- Con el plazo por defecto, un periodo medio de pago de 31 días no es sostenible. -/
theorem deudaComercialNoSostenible (pmp : Nat) (h : 30 < pmp) :
    ¬ sostenibilidadDeudaComercial pmp := by
  unfold sostenibilidadDeudaComercial plazoMaximoMorosidad
  omega

example : sostenibilidadDeudaComercial 30 := by decide
example : sostenibilidadDeudaComercial 30 45 := by decide
example : ¬ sostenibilidadDeudaComercial 31 := by decide
example : ¬ sostenibilidadDeudaComercial 76 45 := by decide

/-- Situación financiera dentro de todos los límites: hay sostenibilidad. -/
example : sostenibilidadFinanciera
    { deficitEstructural := 0, limiteDeDeficit := 40, deudaPublica := euros 550000,
      limiteDeDeuda := euros 600000, periodoMedioDePago := 30 } := by decide

/-- El mismo caso con 31 días de periodo medio de pago: no hay sostenibilidad. -/
example : ¬ sostenibilidadFinanciera
    { deficitEstructural := 0, limiteDeDeficit := 40, deudaPublica := euros 550000,
      limiteDeDeuda := euros 600000, periodoMedioDePago := 31 } := by decide

/-- El mismo caso sin prudencia financiera: no hay sostenibilidad. -/
example : ¬ sostenibilidadFinanciera
    { deficitEstructural := 0, limiteDeDeficit := 40, deudaPublica := euros 550000,
      limiteDeDeuda := euros 600000, periodoMedioDePago := 30, prudenciaFinanciera := false } := by
  decide

/-- [LOEPSF 5] Marco presupuestario a medio plazo, compatible con el principio de anualidad. -/
structure MarcoPresupuestario where
  /-- Años que abarca el marco. -/
  aniosDelMarco : Nat
  /-- La aprobación y ejecución anuales de los Presupuestos se mantienen. -/
  respetaLaAnualidad : Bool

/-- [LOEPSF 5] El marco presupuestario de los Presupuestos es a medio plazo y compatible con la
anualidad; [LOEPSF 29.2] fija el periodo mínimo de tres años. -/
def esMarcoAMedioPlazo (m : MarcoPresupuestario) : Prop :=
  3 ≤ m.aniosDelMarco ∧ m.respetaLaAnualidad = true

instance (m : MarcoPresupuestario) : Decidable (esMarcoAMedioPlazo m) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : esMarcoAMedioPlazo { aniosDelMarco := 3, respetaLaAnualidad := true } := by decide
example : ¬ esMarcoAMedioPlazo { aniosDelMarco := 2, respetaLaAnualidad := true } := by decide
example : ¬ esMarcoAMedioPlazo { aniosDelMarco := 4, respetaLaAnualidad := false } := by decide

/-- Las cuentas públicas a los efectos del principio de transparencia. -/
structure CuentasPublicas where
  /-- Contienen información suficiente y adecuada sobre la situación financiera. -/
  informacionSuficienteYAdecuada : Bool
  /-- Integran información de todos los sujetos y entidades del ámbito de aplicación. -/
  incluyeTodosLosSujetos : Bool
  /-- Las normas y procedimientos contables son coherentes. -/
  coherenciaContable : Bool
  /-- Los sistemas de recopilación y tratamiento de datos son íntegros. -/
  integridadDeLosSistemas : Bool
  /-- Se publican las previsiones, la metodología, los supuestos y los parámetros. -/
  previsionesYMetodologiaPublicadas : Bool

/-- [LOEPSF 6.1] La contabilidad, los Presupuestos y las liquidaciones han de contener información
suficiente y adecuada, integrando a todos los sujetos del ámbito, con coherencia contable e integridad
de los sistemas. [LOEPSF 6.3] Las previsiones de planificación presupuestaria y su metodología son
públicas. -/
def cumpleTransparencia (c : CuentasPublicas) : Prop :=
  c.informacionSuficienteYAdecuada = true ∧ c.incluyeTodosLosSujetos = true ∧
  c.coherenciaContable = true ∧ c.integridadDeLosSistemas = true ∧
  c.previsionesYMetodologiaPublicadas = true

instance (c : CuentasPublicas) : Decidable (cumpleTransparencia c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Unas cuentas completas cumplen el principio de transparencia. -/
example : cumpleTransparencia
    { informacionSuficienteYAdecuada := true, incluyeTodosLosSujetos := true,
      coherenciaContable := true, integridadDeLosSistemas := true,
      previsionesYMetodologiaPublicadas := true } := by decide

/-- Si las previsiones y la metodología no se publican, no se cumple el art. 6.3. -/
example : ¬ cumpleTransparencia
    { informacionSuficienteYAdecuada := true, incluyeTodosLosSujetos := true,
      coherenciaContable := true, integridadDeLosSistemas := true,
      previsionesYMetodologiaPublicadas := false } := by decide

theorem transparencia_exige_publicar_las_previsiones {c : CuentasPublicas}
    (h : cumpleTransparencia c) : c.previsionesYMetodologiaPublicadas = true :=
  h.2.2.2.2

/-- Una actuación con efectos sobre los gastos o ingresos públicos presentes o futuros. -/
structure Actuacion where
  /-- Valora sus repercusiones y efectos. -/
  valoraRepercusiones : Bool
  /-- Se supedita al cumplimiento de la estabilidad y la sostenibilidad financiera. -/
  seSupeditaALosPrincipios : Bool

/-- [LOEPSF 7.3] Las disposiciones legales y reglamentarias, los actos administrativos, los contratos y
los convenios que afecten a gastos o ingresos públicos presentes o futuros han de valorar sus
repercusiones y supeditarse estrictamente a los principios de estabilidad y sostenibilidad. -/
def conformePrincipioDeEficiencia (a : Actuacion) : Prop :=
  a.valoraRepercusiones = true ∧ a.seSupeditaALosPrincipios = true

instance (a : Actuacion) : Decidable (conformePrincipioDeEficiencia a) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : conformePrincipioDeEficiencia
    { valoraRepercusiones := true, seSupeditaALosPrincipios := true } := by decide
example : ¬ conformePrincipioDeEficiencia
    { valoraRepercusiones := true, seSupeditaALosPrincipios := false } := by decide

/-- [LOEPSF 8.2] El Estado no asume ni responde de los compromisos de las Comunidades Autónomas ni de
las Corporaciones Locales, ni de los entes del art. 2.2 vinculados o dependientes de ellas, y las
Comunidades Autónomas no asumen ni responden de los de las Corporaciones Locales ni de los suyos. Se
exceptúan las garantías financieras mutuas para la realización conjunta de proyectos específicos. -/
def prohibidoAsumir (garantiaMutua : Bool) (acreedor deudor : Subsector) : Prop :=
  garantiaMutua = false ∧
    ((acreedor = .administracionCentral ∧ deudor = .comunidadesAutonomas) ∨
     (acreedor = .administracionCentral ∧ deudor = .corporacionesLocales) ∨
     (acreedor = .comunidadesAutonomas ∧ deudor = .corporacionesLocales))

instance (g : Bool) (a d : Subsector) : Decidable (prohibidoAsumir g a d) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- El Estado no responde de los compromisos de las Comunidades Autónomas. -/
example : prohibidoAsumir false .administracionCentral .comunidadesAutonomas := by decide

/-- Ni de los de las Corporaciones Locales. -/
example : prohibidoAsumir false .administracionCentral .corporacionesLocales := by decide

/-- Las Comunidades Autónomas no responden de las Corporaciones Locales. -/
example : prohibidoAsumir false .comunidadesAutonomas .corporacionesLocales := by decide

/-- Con garantía financiera mutua para un proyecto conjunto, la asunción está permitida. -/
example : ¬ prohibidoAsumir true .administracionCentral .comunidadesAutonomas := by decide

/-- El Estado responde de sus propios compromisos: la prohibición no le alcanza. -/
example : ¬ prohibidoAsumir false .administracionCentral .administracionCentral := by decide

theorem garantiaMutuaLevantaLaProhibicion (a d : Subsector) :
    ¬ prohibidoAsumir true a d := by
  unfold prohibidoAsumir
  intro h
  exact Bool.noConfusion h.1

theorem elEstadoNoRespondeDeLosCompromisosAjenos :
    prohibidoAsumir false .administracionCentral .comunidadesAutonomas ∧
    prohibidoAsumir false .administracionCentral .corporacionesLocales := by decide

/-- [LOEPSF 8.1] y [LOEPSF DA2.1] Cada Administración asume, en la parte que le sea imputable, las
responsabilidades derivadas del incumplimiento de la ley y de las obligaciones del derecho de la Unión
Europea o de tratados internacionales que den lugar a una sanción o condena al Reino de España. -/
def cuantiaImputable (sancion : Centimos) (parteImputable : PuntosBasicos) : Centimos :=
  aplicarPuntosBasicos sancion parteImputable

/-- La parte imputable no puede exceder la sanción: los porcentajes suman como mucho el 100 por
ciento. -/
theorem cuantiaImputable_noExcedeLaSancion (sancion parte : Centimos)
    (h : parte ≤ 10000) : cuantiaImputable sancion parte ≤ sancion := by
  unfold cuantiaImputable aplicarPuntosBasicos
  calc sancion * parte / 10000 ≤ sancion * 10000 / 10000 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left sancion h)
    _ = sancion := Nat.mul_div_cancel sancion (by decide : 0 < 10000)

example : cuantiaImputable (euros 1000000) 4000 = euros 400000 := by decide

/-- El procedimiento de asunción de responsabilidad del art. 8.1 y de la disposición adicional
segunda: imputación acreditada, audiencia de la Administración afectada, declaración del Consejo de
Ministros y publicación en el «Boletín Oficial del Estado». -/
structure ProcedimientoDeResponsabilidad where
  /-- La parte imputable está acreditada. -/
  imputacionAcreditada : Bool
  /-- Se ha dado audiencia a la Administración o entidad afectada. -/
  audienciaPrevia : Bool
  /-- El Consejo de Ministros declara la responsabilidad (DA2.2). -/
  declaracionDelConsejoDeMinistros : Bool
  /-- El acuerdo se publica en el «Boletín Oficial del Estado» (DA2.2). -/
  publicadoEnElBOE : Bool

/-- [LOEPSF 8.1] La asunción de responsabilidad exige imputación acreditada y audiencia previa de la
Administración afectada; [LOEPSF DA2.2] añade la declaración por el Consejo de Ministros y su
publicación en el «Boletín Oficial del Estado». -/
def procedimientoConforme (p : ProcedimientoDeResponsabilidad) : Prop :=
  p.imputacionAcreditada = true ∧ p.audienciaPrevia = true ∧
  p.declaracionDelConsejoDeMinistros = true ∧ p.publicadoEnElBOE = true

instance (p : ProcedimientoDeResponsabilidad) : Decidable (procedimientoConforme p) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : procedimientoConforme
    { imputacionAcreditada := true, audienciaPrevia := true,
      declaracionDelConsejoDeMinistros := true, publicadoEnElBOE := true } := by decide

/-- Sin audiencia previa no hay asunción de responsabilidad conforme al art. 8.1. -/
example : ¬ procedimientoConforme
    { imputacionAcreditada := true, audienciaPrevia := false,
      declaracionDelConsejoDeMinistros := true, publicadoEnElBOE := true } := by decide

theorem responsabilidad_exige_audiencia {p : ProcedimientoDeResponsabilidad}
    (h : procedimientoConforme p) : p.audienciaPrevia = true := h.2.1

/-- [LOEPSF 9] Deberes del principio de lealtad institucional. -/
structure DeberesDeLealtad where
  /-- a) Valorar el impacto de las actuaciones sobre el resto de Administraciones. -/
  valoraElImpacto : Bool
  /-- b) Respetar el ejercicio legítimo de las competencias ajenas. -/
  respetaLasCompetencias : Bool
  /-- c) Ponderar la totalidad de los intereses públicos implicados. -/
  ponderaLosIntereses : Bool
  /-- d) Facilitar la información que precisen las demás Administraciones. -/
  facilitaLaInformacion : Bool
  /-- e) Prestar cooperación y asistencia activas. -/
  prestaCooperacion : Bool

/-- [LOEPSF 9] Las Administraciones Públicas adecúan sus actuaciones al principio de lealtad
institucional: han de cumplir los cinco deberes de las letras a) a e). -/
def cumpleLealtadInstitucional (d : DeberesDeLealtad) : Prop :=
  d.valoraElImpacto = true ∧ d.respetaLasCompetencias = true ∧ d.ponderaLosIntereses = true ∧
  d.facilitaLaInformacion = true ∧ d.prestaCooperacion = true

instance (d : DeberesDeLealtad) : Decidable (cumpleLealtadInstitucional d) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : cumpleLealtadInstitucional
    { valoraElImpacto := true, respetaLasCompetencias := true, ponderaLosIntereses := true,
      facilitaLaInformacion := true, prestaCooperacion := true } := by decide

/-- Si no se facilita información, no se cumple el art. 9.d). -/
example : ¬ cumpleLealtadInstitucional
    { valoraElImpacto := true, respetaLasCompetencias := true, ponderaLosIntereses := true,
      facilitaLaInformacion := false, prestaCooperacion := true } := by decide

theorem lealtad_exige_facilitar_informacion {d : DeberesDeLealtad}
    (h : cumpleLealtadInstitucional d) : d.facilitaLaInformacion = true := h.2.2.2.1

/-- [LOEPSF 10.1] Cada sujeto establece en sus normas reguladoras los instrumentos y procedimientos
necesarios. [LOEPSF 10.2] El Gobierno vela por la aplicación de los principios respetando la autonomía
financiera de Comunidades Autónomas y Corporaciones Locales. [LOEPSF 10.3] Establece mecanismos de
coordinación coherentes con la normativa europea. -/
structure AplicacionDeLosPrincipios where
  /-- Las normas presupuestarias propias incorporan los instrumentos y procedimientos. -/
  normasInternasAdaptadas : Bool
  /-- El Gobierno vela por la aplicación respetando la autonomía financiera. -/
  respetaLaAutonomiaFinanciera : Bool
  /-- Existen mecanismos de coordinación entre todas las Administraciones Públicas. -/
  mecanismosDeCoordinacion : Bool

/-- [LOEPSF 10.1], [LOEPSF 10.2] y [LOEPSF 10.3]: aplicación efectiva de los principios. -/
def aplicacionEfectiva (a : AplicacionDeLosPrincipios) : Prop :=
  a.normasInternasAdaptadas = true ∧ a.respetaLaAutonomiaFinanciera = true ∧
  a.mecanismosDeCoordinacion = true

instance (a : AplicacionDeLosPrincipios) : Decidable (aplicacionEfectiva a) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : aplicacionEfectiva
    { normasInternasAdaptadas := true, respetaLaAutonomiaFinanciera := true,
      mecanismosDeCoordinacion := true } := by decide

/-- Sin mecanismos de coordinación no hay aplicación efectiva del art. 10.3. -/
example : ¬ aplicacionEfectiva
    { normasInternasAdaptadas := true, respetaLaAutonomiaFinanciera := true,
      mecanismosDeCoordinacion := false } := by decide

/-! ## Estabilidad presupuestaria (art. 11) -/

/-- [LOEPSF 11.1] Fases de los Presupuestos y actuaciones que afectan a los gastos o ingresos del sector
público. -/
structure PresupuestosSometidosALaEstabilidad where
  /-- La elaboración se sujeta al principio. -/
  elaboracion : Bool
  /-- La aprobación se sujeta al principio. -/
  aprobacion : Bool
  /-- La ejecución se sujeta al principio. -/
  ejecucion : Bool

/-- [LOEPSF 11.1] La elaboración, la aprobación y la ejecución se someten al principio de estabilidad
presupuestaria. -/
def sometidoAlPrincipioDeEstabilidad (p : PresupuestosSometidosALaEstabilidad) : Prop :=
  p.elaboracion = true ∧ p.aprobacion = true ∧ p.ejecucion = true

instance (p : PresupuestosSometidosALaEstabilidad) :
    Decidable (sometidoAlPrincipioDeEstabilidad p) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : sometidoAlPrincipioDeEstabilidad
    { elaboracion := true, aprobacion := true, ejecucion := true } := by decide

/-- Una ejecución que no se sujeta al principio incumple el art. 11.1. -/
example : ¬ sometidoAlPrincipioDeEstabilidad
    { elaboracion := true, aprobacion := true, ejecucion := false } := by decide

/-- [LOEPSF 11.2] El déficit estructural es el déficit ajustado del ciclo, neto de medidas
excepcionales y temporales, en puntos básicos del PIB. [LOEPSF 11.6] Para su cálculo se aplica la
metodología de la Comisión Europea en el marco de la normativa de estabilidad presupuestaria, que el
módulo recibe ya aplicada. -/
structure DeficitEstructural where
  /-- Déficit ajustado del ciclo. -/
  ajustadoDelCiclo : PuntosBasicos
  /-- Medidas excepcionales y temporales que se detraen. -/
  medidasExcepcionalesYTemporales : PuntosBasicos

/-- [LOEPSF 11.2] Déficit estructural resultante de descontar las medidas excepcionales y temporales
al déficit ajustado del ciclo. -/
def DeficitEstructural.deficit (d : DeficitEstructural) : PuntosBasicos :=
  d.ajustadoDelCiclo - d.medidasExcepcionalesYTemporales

/-- [LOEPSF 11.2] Déficit estructural máximo: cero con carácter general; el 0,4 por ciento del PIB (40
puntos básicos) cuando hay reformas estructurales con efectos presupuestarios a largo plazo, y nunca por
encima del límite de la normativa europea cuando este sea inferior. Se aplica al conjunto
(`cumpleLimiteEstructuralDelConjunto`) y, distribuido entre las Administraciones, a cada una
(`cumpleLimiteEstructural`, con el criterio `elMargenDel04SeDistribuyeEntreAdministraciones`). -/
def limiteDeficitEstructural (reformasEstructurales : Bool) (limiteEuropeo : PuntosBasicos) :
    PuntosBasicos :=
  if reformasEstructurales then min 40 limiteEuropeo else 0

/-- Sin reformas estructurales el límite es cero. -/
theorem limite_sinReformas (limiteEuropeo : PuntosBasicos) :
    limiteDeficitEstructural false limiteEuropeo = 0 := by
  unfold limiteDeficitEstructural
  rw [ite_eq_right (by simp)]

/-- Con reformas estructurales el límite es el 0,4 por ciento del PIB. -/
theorem limite_conReformas (limiteEuropeo : PuntosBasicos) (h : 40 ≤ limiteEuropeo) :
    limiteDeficitEstructural true limiteEuropeo = 40 := by
  unfold limiteDeficitEstructural
  rw [ite_eq_left (by simp), Nat.min_eq_left h]

/-- Nunca se admite más déficit que el que permite la normativa europea. -/
theorem limite_noSuperaElEuropeo (reformasEstructurales : Bool)
    (limiteEuropeo : PuntosBasicos) :
    limiteDeficitEstructural reformasEstructurales limiteEuropeo ≤ limiteEuropeo := by
  unfold limiteDeficitEstructural
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

example : limiteDeficitEstructural false 40 = 0 := by decide
example : limiteDeficitEstructural true 40 = 40 := by decide
example : limiteDeficitEstructural true 30 = 30 := by decide
example : limiteDeficitEstructural true 50 = 40 := by decide

/-- Un déficit estructural de 40 puntos básicos (0,4 por ciento) con medidas excepcionales de 10 puntos
es un déficit ajustado del 0,5 por ciento. -/
example : (DeficitEstructural.deficit { ajustadoDelCiclo := 50, medidasExcepcionalesYTemporales := 10 })
    = 40 := by decide

/-- [LOEPSF 11.3] Circunstancias que permiten apartarse del límite de déficit estructural. -/
inductive Circunstancia where
  /-- Catástrofe natural. -/
  | catastrofeNatural
  /-- Recesión económica grave. -/
  | recesionEconomicaGrave
  /-- Situación de emergencia extraordinaria que escape al control de las Administraciones Públicas. -/
  | emergenciaExtraordinaria
  deriving Repr, DecidableEq

/-- [LOEPSF 11.3] Apreciación de la situación excepcional por el Congreso de los Diputados. -/
structure Excepcion where
  /-- Circunstancia invocada. -/
  circunstancia : Circunstancia
  /-- Votación del Congreso de los Diputados que aprecia la situación. -/
  votacionDelCongreso : Votacion
  /-- Tasa de crecimiento real anual del PIB en puntos básicos (negativa si el PIB cae). -/
  crecimientoRealDelPIB : Int
  /-- Plan de reequilibrio aprobado para corregir el déficit estructural. -/
  planDeReequilibrio : Bool
  /-- La desviación temporal no pone en peligro la sostenibilidad fiscal a medio plazo. -/
  sostenibilidadAMedioPlazo : Bool

/-- [LOEPSF 11.3] Procede el déficit estructural excepcional cuando la situación es apreciada por la
mayoría absoluta de los miembros del Congreso de los Diputados, hay plan de reequilibrio, no se pone en
peligro la sostenibilidad fiscal a medio plazo y, en la recesión económica grave (o en cualquier
circunstancia, según el criterio adoptado), la tasa de crecimiento real anual del PIB es negativa. -/
def procedeDeficitExcepcional (e : Excepcion) (c : Criterios := {}) : Prop :=
  Mayoria.absoluta.Alcanza e.votacionDelCongreso ∧
  e.planDeReequilibrio = true ∧ e.sostenibilidadAMedioPlazo = true ∧
  ((c.pibNegativoExigibleATodasLasCircunstancias = true ∨
      e.circunstancia = .recesionEconomicaGrave) → e.crecimientoRealDelPIB < 0)

instance (e : Excepcion) (c : Criterios) : Decidable (procedeDeficitExcepcional e c) := by
  unfold procedeDeficitExcepcional
  infer_instance

/-- [LOEPSF 11.3] La excepción alcanza solo al Estado y a las Comunidades Autónomas. -/
def puedeAcogerseALaExcepcion : Subsector → Prop
  | .administracionCentral => True
  | .comunidadesAutonomas => True
  | .corporacionesLocales => False
  | .seguridadSocial => False

instance : DecidablePred puedeAcogerseALaExcepcion := fun s => by
  cases s <;> simp only [puedeAcogerseALaExcepcion] <;> infer_instance

/-- Las Corporaciones Locales no pueden acogerse a la excepción del art. 11.3. -/
theorem corporacionesLocales_sinExcepcion :
    ¬ puedeAcogerseALaExcepcion .corporacionesLocales := by decide

/-- La Seguridad Social tampoco. -/
theorem seguridadSocial_sinExcepcion : ¬ puedeAcogerseALaExcepcion .seguridadSocial := by decide

/-- [LOEPSF 11.4, 11.5] Las Corporaciones Locales y las Administraciones de Seguridad Social han de
mantener una posición de equilibrio o superávit presupuestario. -/
def exigeEquilibrioPresupuestario : Subsector → Bool
  | .corporacionesLocales => true
  | .seguridadSocial => true
  | .administracionCentral => false
  | .comunidadesAutonomas => false

/-- [LOEPSF 11.2] Cumplimiento del límite de déficit estructural por cada Administración Pública. La
primera frase del precepto prohíbe a «ninguna Administración Pública» incurrir en déficit estructural; el
margen del 0,4 por ciento que abre el párrafo segundo se predica del conjunto, y su distribución entre
Administraciones lo decide `Criterios.elMargenDel04SeDistribuyeEntreAdministraciones`. -/
def cumpleLimiteEstructural (deficitEstructural : PuntosBasicos) (reformasEstructurales : Bool)
    (limiteEuropeo : PuntosBasicos) (c : Criterios := {}) : Prop :=
  if c.elMargenDel04SeDistribuyeEntreAdministraciones then
    deficitEstructural ≤ limiteDeficitEstructural reformasEstructurales limiteEuropeo
  else deficitEstructural ≤ 0

instance (d : PuntosBasicos) (r : Bool) (l : PuntosBasicos) (c : Criterios) :
    Decidable (cumpleLimiteEstructural d r l c) := by
  unfold cumpleLimiteEstructural
  split <;> infer_instance

/-- [LOEPSF 11.2] Cumplimiento del límite de déficit estructural por el conjunto de las Administraciones
Públicas: cero o, con reformas estructurales, el 0,4 por ciento del PIB (o el límite europeo inferior). -/
def cumpleLimiteEstructuralDelConjunto (deficitDelConjunto : PuntosBasicos)
    (reformasEstructurales : Bool) (limiteEuropeo : PuntosBasicos) : Prop :=
  deficitDelConjunto ≤ limiteDeficitEstructural reformasEstructurales limiteEuropeo

instance (d : PuntosBasicos) (r : Bool) (l : PuntosBasicos) :
    Decidable (cumpleLimiteEstructuralDelConjunto d r l) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LOEPSF 11.4, 11.5] Posición de equilibrio o superávit presupuestario. -/
def mantieneEquilibrioPresupuestario (saldo : Saldo) : Prop := 0 ≤ saldo

instance (s : Saldo) : Decidable (mantieneEquilibrioPresupuestario s) :=
  inferInstanceAs (Decidable (0 ≤ s))

/-- [LOEPSF 11.5] La Seguridad Social puede apartarse del equilibrio cuando lo permite la normativa del
Fondo de Reserva. -/
def excepcionDelFondoDeReserva (s : Subsector) (fondoDeReserva : Bool) : Prop :=
  s = .seguridadSocial ∧ fondoDeReserva = true

instance (s : Subsector) (f : Bool) : Decidable (excepcionDelFondoDeReserva s f) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : excepcionDelFondoDeReserva .seguridadSocial true := by decide
example : ¬ excepcionDelFondoDeReserva .administracionCentral true := by decide

/-- [LOEPSF 11.2 a 11.5] Cumplimiento del principio de estabilidad por cada subsector: las
Corporaciones Locales y la Seguridad Social han de mantener equilibrio o superávit presupuestario, y la
Administración central y las Comunidades Autónomas han de respetar el límite de déficit estructural.
[LOEPSF 11.5] La Seguridad Social cumple además con déficit presupuestario cuando lo permite la
excepción del Fondo de Reserva y el déficit cabe en el límite estructural.
Interpretación: el art. 11.5 remite las finalidades y condiciones de esa excepción a la normativa del
Fondo de Reserva, que no está en `fuentes/`; se modela con el indicador `fondoDeReserva` y con la misma
comprobación del límite estructural que se aplica al resto de las Administraciones.
Caso: la Seguridad Social con un déficit presupuestario de 1.000 euros y el Fondo de Reserva
habilitado cumple el art. 11.5; sin habilitarlo, lo incumple.
Fuente: LOEPSF art. 11.5, párrafos primero y segundo, texto consolidado BOE-A-2012-5730. -/
def cumpleEstabilidad (s : Subsector) (deficitEstructural : PuntosBasicos) (saldo : Saldo)
    (reformasEstructurales : Bool) (limiteEuropeo : PuntosBasicos) (fondoDeReserva : Bool := false)
    (c : Criterios := {}) : Prop :=
  if exigeEquilibrioPresupuestario s then
    mantieneEquilibrioPresupuestario saldo ∨
      (excepcionDelFondoDeReserva s fondoDeReserva ∧
        cumpleLimiteEstructural deficitEstructural reformasEstructurales limiteEuropeo c)
  else cumpleLimiteEstructural deficitEstructural reformasEstructurales limiteEuropeo c

instance (s : Subsector) (d : PuntosBasicos) (saldo : Saldo) (r : Bool) (l : PuntosBasicos)
    (f : Bool) (c : Criterios) : Decidable (cumpleEstabilidad s d saldo r l f c) := by
  unfold cumpleEstabilidad
  split <;> infer_instance

/-- La Administración central sin reformas estructurales no puede incurrir en déficit estructural. -/
example : cumpleEstabilidad .administracionCentral 0 0 false 40 := by decide

/-- Un déficit estructural del 0,4 por ciento sí cabe con reformas estructurales. -/
example : cumpleEstabilidad .administracionCentral 40 0 true 40 := by decide

/-- Sin reformas estructurales ese mismo déficit incumple. -/
example : ¬ cumpleEstabilidad .administracionCentral 40 0 false 40 := by decide

/-- Las Corporaciones Locales no tienen margen estructural: con déficit presupuestario incumplen aunque
su déficit estructural esté dentro del 0,4 por ciento. -/
example : ¬ cumpleEstabilidad .corporacionesLocales 40 (-1) true 40 := by decide

/-- Con equilibrio presupuestario sí cumplen. -/
example : cumpleEstabilidad .corporacionesLocales 40 0 true 40 := by decide

/-- La Seguridad Social con déficit incumple el art. 11.5 mientras no actúe la excepción del Fondo de
Reserva. -/
example : ¬ cumpleEstabilidad .seguridadSocial 0 (-1) false 40 := by decide

/-- Con la excepción del Fondo de Reserva ese mismo déficit cumple el art. 11.5. -/
example : cumpleEstabilidad .seguridadSocial 0 (-1) false 40 true := by decide

/-- El Fondo de Reserva no ampara un déficit estructural que supera el límite. -/
example : ¬ cumpleEstabilidad .seguridadSocial 10 (-1) false 40 true := by decide

/-- La excepción del Fondo de Reserva no alcanza a las Corporaciones Locales. -/
example : ¬ cumpleEstabilidad .corporacionesLocales 0 (-1) false 40 true := by decide

/-- Sin la excepción del Fondo de Reserva, un déficit presupuestario de la Seguridad Social incumple el
art. 11.5 por mucha holgura estructural que tenga. -/
theorem sinFondoDeReserva_laSeguridadSocialHaDeTenerEquilibrio (d l : PuntosBasicos) (saldo : Saldo)
    (r : Bool) (c : Criterios) (hsaldo : saldo < 0) :
    ¬ cumpleEstabilidad .seguridadSocial d saldo r l false c := by
  have hid : ¬ mantieneEquilibrioPresupuestario saldo := Int.not_le.mpr hsaldo
  simp [cumpleEstabilidad, exigeEquilibrioPresupuestario, excepcionDelFondoDeReserva, hid]

/-- El Fondo de Reserva habilita a la Seguridad Social a incurrir en déficit, pero no exonera del límite
de déficit estructural. -/
theorem conFondoDeReserva_cabeElDeficitDentroDelLimite (d l : PuntosBasicos) (saldo : Saldo)
    (r : Bool) (c : Criterios) (hsaldo : saldo < 0) :
    cumpleEstabilidad .seguridadSocial d saldo r l true c ↔
      cumpleLimiteEstructural d r l c := by
  have hid : ¬ mantieneEquilibrioPresupuestario saldo := Int.not_le.mpr hsaldo
  simp [cumpleEstabilidad, exigeEquilibrioPresupuestario, excepcionDelFondoDeReserva, hid]

/-- Con la lectura de que el margen del 0,4 por ciento solo se comprueba en el conjunto, una
Administración con un 0,4 por ciento de déficit estructural incumple aunque haya reformas. -/
example : ¬ cumpleEstabilidad .administracionCentral 40 0 true 40
    (c := { elMargenDel04SeDistribuyeEntreAdministraciones := false }) := by decide

/-- Dos Administraciones con un 0,3 por ciento cada una respectan su parte del margen del 0,4 por ciento,
pero el conjunto (un 0,6 por ciento) lo supera: por eso el art. 11.2 exige también el límite del
conjunto. -/
example : cumpleLimiteEstructural 30 true 40 ∧ cumpleLimiteEstructural 30 true 40 ∧
    ¬ cumpleLimiteEstructuralDelConjunto 60 true 40 := by decide

/-- El conjunto sin reformas estructurales no admite déficit estructural alguno. -/
example : ¬ cumpleLimiteEstructuralDelConjunto 10 false 40 := by decide

/-- Con reformas y un límite europeo inferior, el conjunto se limita al europeo. -/
example : cumpleLimiteEstructuralDelConjunto 30 true 30 := by decide

/-- El Congreso aprecia la recesión económica grave con mayoría absoluta, el PIB cae y hay plan de
reequilibrio: procede el déficit excepcional. -/
example : procedeDeficitExcepcional
    { circunstancia := .recesionEconomicaGrave,
      votacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 },
      crecimientoRealDelPIB := -150, planDeReequilibrio := true,
      sostenibilidadAMedioPlazo := true } := by decide

/-- Sin la mayoría absoluta del Congreso no procede, aunque haya recesión y plan. -/
example : ¬ procedeDeficitExcepcional
    { circunstancia := .recesionEconomicaGrave,
      votacionDelCongreso := { miembros := 350, aFavor := 175, enContra := 175 },
      crecimientoRealDelPIB := -150, planDeReequilibrio := true,
      sostenibilidadAMedioPlazo := true } := by decide

/-- Sin plan de reequilibrio tampoco procede. -/
example : ¬ procedeDeficitExcepcional
    { circunstancia := .recesionEconomicaGrave,
      votacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 },
      crecimientoRealDelPIB := -150, planDeReequilibrio := false,
      sostenibilidadAMedioPlazo := true } := by decide

/-- Una recesión con el PIB creciendo no es recesión a los efectos del art. 11.3. -/
example : ¬ procedeDeficitExcepcional
    { circunstancia := .recesionEconomicaGrave,
      votacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 },
      crecimientoRealDelPIB := 150, planDeReequilibrio := true,
      sostenibilidadAMedioPlazo := true } := by decide

/-- Una catástrofe natural en un año de crecimiento del PIB: con la lectura adoptada procede. -/
example : procedeDeficitExcepcional
    { circunstancia := .catastrofeNatural,
      votacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 },
      crecimientoRealDelPIB := 150, planDeReequilibrio := true,
      sostenibilidadAMedioPlazo := true } := by decide

/-- Con la lectura que exige PIB negativo en cualquier circunstancia, no procede. -/
example : ¬ procedeDeficitExcepcional
    { circunstancia := .catastrofeNatural,
      votacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 },
      crecimientoRealDelPIB := 150, planDeReequilibrio := true,
      sostenibilidadAMedioPlazo := true }
    { pibNegativoExigibleATodasLasCircunstancias := true } := by decide

/-- Sin mayoría absoluta del Congreso no hay excepción posible. -/
theorem excepcion_exigeMayoriaAbsoluta {e : Excepcion} {c : Criterios}
    (h : procedeDeficitExcepcional e c) : Mayoria.absoluta.Alcanza e.votacionDelCongreso := h.1

/-- El art. 11.3 exige plan de reequilibrio. -/
theorem excepcion_exigePlanDeReequilibrio {e : Excepcion} {c : Criterios}
    (h : procedeDeficitExcepcional e c) : e.planDeReequilibrio = true := h.2.1

/-- [LOEPSF 11.5, párrafo segundo] El déficit estructural máximo admitido para la Administración
central se minora en la cuantía equivalente al déficit de la Seguridad Social. -/
def limiteCentralConDeficitDeLaSeguridadSocial (limite deficitSeguridadSocial : PuntosBasicos) :
    PuntosBasicos :=
  limite - deficitSeguridadSocial

/-- Si el déficit de la Seguridad Social cabe en el límite, la minoración lo deja justo en el resto. -/
theorem minoracion_del_limiteCentral (limite deficit : PuntosBasicos) (h : deficit ≤ limite) :
    limiteCentralConDeficitDeLaSeguridadSocial limite deficit + deficit = limite := by
  unfold limiteCentralConDeficitDeLaSeguridadSocial
  exact Nat.sub_add_cancel h

/-- Sin déficit de la Seguridad Social no hay minoración. -/
theorem sin_deficitDeLaSeguridadSocial (limite : PuntosBasicos) :
    limiteCentralConDeficitDeLaSeguridadSocial limite 0 = limite := by
  unfold limiteCentralConDeficitDeLaSeguridadSocial
  exact Nat.sub_zero limite

example : limiteCentralConDeficitDeLaSeguridadSocial 40 15 = 25 := by decide
example : limiteCentralConDeficitDeLaSeguridadSocial 40 50 = 0 := by decide

/-! ## Regla de gasto (art. 12) -/

/-- [LOEPSF 12.2] Empleos no financieros en términos del Sistema Europeo de Cuentas y las cuatro
partidas que se excluyen para obtener el gasto computable. -/
structure EmpleosNoFinancieros where
  /-- Empleos no financieros totales. -/
  total : Centimos
  /-- Intereses de la deuda. -/
  interesesDeLaDeuda : Centimos
  /-- Gasto no discrecional en prestaciones por desempleo. -/
  desempleoNoDiscrecional : Centimos
  /-- Parte del gasto financiada con fondos finalistas de la Unión Europea o de otras Administraciones
  Públicas. -/
  fondosFinalistas : Centimos
  /-- Transferencias a Comunidades Autónomas y Corporaciones Locales vinculadas a los sistemas de
  financiación. -/
  transferenciasDeLosSistemasDeFinanciacion : Centimos

/-- [LOEPSF 12.2] Gasto computable: empleos no financieros menos los intereses de la deuda, el gasto no
discrecional en desempleo, la parte financiada con fondos finalistas y las transferencias vinculadas a
los sistemas de financiación. -/
def gastoComputable (e : EmpleosNoFinancieros) : Centimos :=
  e.total - e.interesesDeLaDeuda - e.desempleoNoDiscrecional - e.fondosFinalistas -
    e.transferenciasDeLosSistemasDeFinanciacion

/-- Sin exclusiones, el gasto computable es el total. -/
theorem gastoComputable_sinExclusiones (total : Centimos) :
    gastoComputable ⟨total, 0, 0, 0, 0⟩ = total := by
  unfold gastoComputable
  simp

/-- Los intereses de la deuda quedan fuera del gasto computable: con 1.000 de empleos y 100 de
intereses, computan 900. -/
theorem gastoComputable_excluyeLosIntereses (base intereses : Centimos) :
    gastoComputable ⟨base + intereses, intereses, 0, 0, 0⟩ = base := by
  unfold gastoComputable
  simp [Nat.add_sub_cancel]

example : gastoComputable
    { total := euros 1000, interesesDeLaDeuda := euros 100, desempleoNoDiscrecional := euros 50,
      fondosFinalistas := euros 20, transferenciasDeLosSistemasDeFinanciacion := euros 30 }
    = euros 800 := by decide

example : gastoComputable
    { total := euros 1000, interesesDeLaDeuda := euros 1200, desempleoNoDiscrecional := 0,
      fondosFinalistas := 0, transferenciasDeLosSistemasDeFinanciacion := 0 } = 0 := by decide

/-- [LOEPSF 12.1] La variación del gasto computable no puede superar la tasa de referencia de
crecimiento del PIB de medio plazo. Se comprueba multiplicando por 10.000 para no dividir. -/
def cumpleReglaDeGasto (gastoAnterior gastoActual : Centimos) (tasaReferencia : PuntosBasicos) :
    Prop :=
  gastoActual * 10000 ≤ gastoAnterior * (10000 + tasaReferencia)

instance (a b : Centimos) (t : PuntosBasicos) : Decidable (cumpleReglaDeGasto a b t) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Con tasa de referencia cero no cabe crecimiento alguno del gasto computable. -/
theorem reglaDeGasto_tasaCero {anterior actual : Centimos}
    (h : cumpleReglaDeGasto anterior actual 0) : actual ≤ anterior := by
  unfold cumpleReglaDeGasto at h
  exact Nat.le_of_mul_le_mul_right (by simpa using h) (by decide : 0 < 10000)

/-- Una tasa de referencia mayor admite todo lo que admitía la menor. -/
theorem reglaDeGasto_monotona {anterior actual : Centimos} {t1 t2 : PuntosBasicos}
    (h12 : t1 ≤ t2) (h : cumpleReglaDeGasto anterior actual t1) :
    cumpleReglaDeGasto anterior actual t2 := by
  unfold cumpleReglaDeGasto at *
  exact Nat.le_trans h (Nat.mul_le_mul_left anterior (Nat.add_le_add_left h12 10000))

/-- Con una tasa del 2,5 por ciento, un gasto computable de 1.000 euros puede llegar a 1.025. -/
example : cumpleReglaDeGasto (euros 1000) (euros 1025) 250 := by decide

/-- Un euro más ya incumple la regla de gasto. -/
example : ¬ cumpleReglaDeGasto (euros 1000) (euros 1026) 250 := by decide

/-- Un gasto computable que se reduce siempre cumple la regla. -/
example : cumpleReglaDeGasto (euros 1000) (euros 900) 0 := by decide

/-- [LOEPSF 12.1, párrafo segundo] Cuando existe un desequilibrio estructural en las cuentas públicas o una
deuda pública superior al objetivo establecido, el crecimiento del gasto computable se ajusta a la senda
del plan económico-financiero o del plan de reequilibrio. Basta uno de los dos disparadores. -/
def tasaAplicable (hayDesequilibrioEstructural : Bool) (deudaPublicaSuperaElObjetivo : Bool)
    (tasaDeReferencia tasaDelPlan : PuntosBasicos) : PuntosBasicos :=
  if hayDesequilibrioEstructural || deudaPublicaSuperaElObjetivo then tasaDelPlan
  else tasaDeReferencia

/-- Sin desequilibrio estructural ni deuda pública por encima del objetivo rige la tasa de referencia del
art. 12.1. -/
theorem sinDisparadoresRigeLaTasaDeReferencia (tasaDeReferencia tasaDelPlan : PuntosBasicos) :
    tasaAplicable false false tasaDeReferencia tasaDelPlan = tasaDeReferencia := by
  unfold tasaAplicable
  rw [ite_eq_right (by simp)]

/-- Con desequilibrio estructural rige la senda del plan, haya o no exceso de deuda. -/
theorem conDesequilibrioRigeLaSendaDelPlan (deudaPublicaSuperaElObjetivo : Bool)
    (tasaDeReferencia tasaDelPlan : PuntosBasicos) :
    tasaAplicable true deudaPublicaSuperaElObjetivo tasaDeReferencia tasaDelPlan = tasaDelPlan := by
  unfold tasaAplicable
  rw [ite_eq_left (by simp)]

/-- Una deuda pública superior al objetivo basta por sí sola para que rija la senda del plan. -/
theorem conDeudaSuperiorAlObjetivoRigeLaSendaDelPlan (tasaDeReferencia tasaDelPlan : PuntosBasicos) :
    tasaAplicable false true tasaDeReferencia tasaDelPlan = tasaDelPlan := by
  unfold tasaAplicable
  rw [ite_eq_left (by simp)]

example : tasaAplicable false false 250 300 = 250 := by decide
example : tasaAplicable true false 250 300 = 300 := by decide

/-- Sin desequilibrio estructural, la deuda por encima del objetivo obliga a la senda del plan. -/
example : tasaAplicable false true 250 300 = 300 := by decide

/-- [LOEPSF 12.3] Tasa de referencia de crecimiento del PIB de medio plazo de la economía española: la
calcula el Ministerio de Economía y Competitividad con la metodología de la Comisión Europea y se publica
en el informe de situación de la economía española del art. 15.5. -/
structure TasaDeReferencia where
  /-- Valor en puntos básicos. -/
  valor : PuntosBasicos
  /-- La calcula el Ministerio de Economía y Competitividad. -/
  calculadaPorElMinisterioDeEconomia : Bool
  /-- Se publica en el informe de situación de la economía española. -/
  publicadaEnElInformeDeSituacion : Bool

/-- [LOEPSF 12.3] La tasa de referencia es conforme si la calcula el Ministerio con la metodología europea
y se publica en el informe del art. 15.5. -/
def tasaDeReferenciaConforme (t : TasaDeReferencia) : Prop :=
  t.calculadaPorElMinisterioDeEconomia = true ∧ t.publicadaEnElInformeDeSituacion = true

instance (t : TasaDeReferencia) : Decidable (tasaDeReferenciaConforme t) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : tasaDeReferenciaConforme
    { valor := 250, calculadaPorElMinisterioDeEconomia := true,
      publicadaEnElInformeDeSituacion := true } := by decide

/-- Una tasa que no se publica en el informe del art. 15.5 no cumple el art. 12.3. -/
example : ¬ tasaDeReferenciaConforme
    { valor := 250, calculadaPorElMinisterioDeEconomia := true,
      publicadaEnElInformeDeSituacion := false } := by decide

/-- [LOEPSF 12.4] Cambios normativos con efectos permanentes en la recaudación. -/
structure CambioNormativo where
  /-- Aumento permanente de la recaudación. -/
  aumentoPermanenteDeRecaudacion : Centimos
  /-- Disminución de la recaudación. -/
  disminucionDeRecaudacion : Centimos

/-- [LOEPSF 12.4] Ajuste del nivel de gasto computable por cambios normativos: en los años en que se
obtienen los aumentos de recaudación el nivel puede aumentar en la cuantía equivalente y ha de
disminuirse en la cuantía de las disminuciones. Fuera del año del cambio decide el criterio
`aumentoDeGastoPorCambioNormativoSeMantiene`. -/
def ajustePorCambiosNormativos (cambio : CambioNormativo) (anioEnQueSeObtiene : Bool)
    (c : Criterios := {}) : Saldo :=
  if anioEnQueSeObtiene || c.aumentoDeGastoPorCambioNormativoSeMantiene then
    (cambio.aumentoPermanenteDeRecaudacion : Saldo) - (cambio.disminucionDeRecaudacion : Saldo)
  else 0

/-- En el año en que se obtiene el aumento de recaudación el ajuste es su cuantía neta. -/
theorem ajuste_enElAnioDelCambio (cambio : CambioNormativo) (c : Criterios) :
    ajustePorCambiosNormativos cambio true c =
      (cambio.aumentoPermanenteDeRecaudacion : Saldo) -
        (cambio.disminucionDeRecaudacion : Saldo) := by
  unfold ajustePorCambiosNormativos
  rw [ite_eq_left (by simp)]

/-- Fuera del año del cambio, con la lectura adoptada el aumento permanente se mantiene. -/
theorem ajuste_fueraDelAnio_seMantieneSiElCambioEsPermanente (cambio : CambioNormativo) :
    ajustePorCambiosNormativos cambio false =
      (cambio.aumentoPermanenteDeRecaudacion : Saldo) -
        (cambio.disminucionDeRecaudacion : Saldo) := by
  unfold ajustePorCambiosNormativos
  rw [ite_eq_left (by simp)]

/-- Con la lectura contraria, fuera del año del cambio no hay ajuste. -/
theorem ajuste_fueraDelAnio_soloEnElAnio (cambio : CambioNormativo) :
    ajustePorCambiosNormativos cambio false
      { aumentoDeGastoPorCambioNormativoSeMantiene := false } = 0 := by
  unfold ajustePorCambiosNormativos
  rw [ite_eq_right (by simp)]

example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := euros 1000, disminucionDeRecaudacion := 0 } true
    = (euros 1000 : Saldo) := by decide

example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := 0, disminucionDeRecaudacion := euros 500 } true
    = (-(euros 500) : Saldo) := by decide

/-- [LOEPSF 12.5] Los ingresos que se obtengan por encima de lo previsto se destinan íntegramente a
reducir el nivel de deuda pública: no financian gasto. -/
def destinoDelExcesoDeIngresos (exceso : Centimos) : Centimos := exceso

/-- Gasto que puede financiarse con los ingresos por encima de lo previsto: ninguno. -/
def gastoFinanciadoConExcesoDeIngresos : Centimos := 0

theorem elExcesoDeIngresosNoFinanciaGasto (exceso : Centimos) :
    gastoFinanciadoConExcesoDeIngresos = 0 ∧ destinoDelExcesoDeIngresos exceso = exceso :=
  ⟨rfl, rfl⟩

example : destinoDelExcesoDeIngresos (euros 1200) = euros 1200 := by decide

/-! ## Sostenibilidad de la deuda pública (art. 13) -/

/-- [LOEPSF 13.1] Límite global de deuda pública del conjunto de las Administraciones Públicas: 60 por
ciento del PIB nacional nominal (6.000 puntos básicos). -/
def limiteDeudaGlobal : PuntosBasicos := 6000

/-- [LOEPSF 13.1] Reparto del límite de deuda en términos del PIB nacional nominal: 44 por ciento para la
Administración central, 13 por ciento para el conjunto de Comunidades Autónomas y 3 por ciento para el
conjunto de Corporaciones Locales. El reparto se calcula sobre el límite que se reciba, porque el párrafo
segundo, segunda frase, manda respetar esas proporciones cuando la normativa europea fija un límite
distinto del 60 por ciento; con el valor por defecto reproduce el 44, el 13 y el 3 por ciento. La
Seguridad Social no recibe cupo propio: su deuda se computa dentro del 44 por ciento de la Administración
central, porque los tres porcentajes suman exactamente el límite global (Interpretación del docstring del
módulo). -/
def cupoDeDeuda (limite : PuntosBasicos := limiteDeudaGlobal) : Subsector → PuntosBasicos
  | .administracionCentral => limite * 44 / 60
  | .comunidadesAutonomas => limite * 13 / 60
  | .corporacionesLocales => limite * 3 / 60
  | .seguridadSocial => 0

/-- Los tres cupos del art. 13.1 agotan el límite global del 60 por ciento del PIB. -/
theorem elRepartoAgotaElLimiteGlobal :
    cupoDeDeuda limiteDeudaGlobal .administracionCentral +
      cupoDeDeuda limiteDeudaGlobal .comunidadesAutonomas +
      cupoDeDeuda limiteDeudaGlobal .corporacionesLocales = limiteDeudaGlobal := by decide

/-- Con cualquier límite expresado sobre la base del 60 por ciento el reparto es proporcional y agota el
límite: `60 * k` da 44k, 13k y 3k puntos básicos. -/
theorem elRepartoAgotaElLimite (k : PuntosBasicos) :
    cupoDeDeuda (60 * k) .administracionCentral + cupoDeDeuda (60 * k) .comunidadesAutonomas +
      cupoDeDeuda (60 * k) .corporacionesLocales = 60 * k := by
  simp only [cupoDeDeuda]
  rw [Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide : 0 < 60),
    Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide : 0 < 60),
    Nat.mul_assoc, Nat.mul_div_cancel_left _ (by decide : 0 < 60),
    Nat.mul_comm k 44, Nat.mul_comm k 13, Nat.mul_comm k 3,
    ← Nat.add_mul, ← Nat.add_mul]

/-- Un límite europeo más bajo nunca amplía el cupo de ningún subsector: el reparto se contrae en la misma
proporción. -/
theorem elRepartoSeContraeConElLimite {l1 l2 : PuntosBasicos} (h : l1 ≤ l2) (s : Subsector) :
    cupoDeDeuda l1 s ≤ cupoDeDeuda l2 s := by
  cases s <;> simp only [cupoDeDeuda]
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  · exact Nat.zero_le 0

/-- [LOEPSF 13.1] El límite de deuda de un subsector en céntimos, aplicado al PIB nacional nominal y al
límite de deuda que se reciba (el 60 por ciento del PIB o el que se establezca por la normativa europea).
La Seguridad Social no tiene cupo propio: su deuda consume el de la Administración central, de modo que se
le aplica el mismo límite del 44 por ciento (Interpretación del docstring del módulo). -/
def limiteDeDeuda (s : Subsector) (pibNacional : Centimos)
    (limite : PuntosBasicos := limiteDeudaGlobal) : Centimos :=
  match s with
  | .seguridadSocial => aplicarPuntosBasicos pibNacional (cupoDeDeuda limite .administracionCentral)
  | _ => aplicarPuntosBasicos pibNacional (cupoDeDeuda limite s)

/-- La Seguridad Social consume el cupo de la Administración central: su límite es el mismo. -/
theorem laSeguridadSocialConsumeElCupoCentral (pibNacional : Centimos)
    (limite : PuntosBasicos := limiteDeudaGlobal) :
    limiteDeDeuda .seguridadSocial pibNacional limite =
      limiteDeDeuda .administracionCentral pibNacional limite :=
  rfl

/-- [LOEPSF 13.1, párrafo tercero] El límite de deuda de cada Comunidad Autónoma no puede superar el 13
por ciento de su PIB regional. -/
def limiteDeDeudaDeCadaComunidad (pibRegional : Centimos) : Centimos :=
  aplicarPuntosBasicos pibRegional 1300

example : limiteDeudaGlobal = 6000 := rfl
example (l : PuntosBasicos) : cupoDeDeuda l .seguridadSocial = 0 := rfl
example : cupoDeDeuda limiteDeudaGlobal .administracionCentral = 4400 := by decide
example : cupoDeDeuda limiteDeudaGlobal .comunidadesAutonomas = 1300 := by decide
example : cupoDeDeuda limiteDeudaGlobal .corporacionesLocales = 300 := by decide

/-- Con un límite europeo del 55 por ciento del PIB el reparto respeta las proporciones del art. 13.1:
4.033 puntos básicos para la Administración central, 1.191 para las Comunidades Autónomas y 275 para las
Corporaciones Locales. -/
example : cupoDeDeuda 5500 .administracionCentral = 4033 := by decide
example : cupoDeDeuda 5500 .comunidadesAutonomas = 1191 := by decide
example : cupoDeDeuda 5500 .corporacionesLocales = 275 := by decide

/-- Con un PIB de un millón de euros, el límite del conjunto son 600.000 euros y el de la Administración
central 440.000. -/
example : limiteDeDeuda .administracionCentral (euros 1000000) = euros 440000 := by decide

example : limiteDeDeuda .comunidadesAutonomas (euros 1000000) = euros 130000 := by decide

example : limiteDeDeuda .corporacionesLocales (euros 1000000) = euros 30000 := by decide

/-- Con el límite europeo del 55 por ciento y el mismo PIB, la Administración central baja a 403.300
euros. -/
example : limiteDeDeuda .administracionCentral (euros 1000000) 5500 = euros 403300 := by decide

/-- El límite de cada Comunidad es el 13 por ciento de su PIB regional. -/
example : limiteDeDeudaDeCadaComunidad (euros 200000) = euros 26000 := by decide

/-- [LOEPSF 13.2] La Administración que supera su límite de deuda no puede realizar operaciones de
endeudamiento neto. -/
def puedeEndeudarseNetamente (deuda limite : Centimos) : Prop := deuda ≤ limite

instance (d l : Centimos) : Decidable (puedeEndeudarseNetamente d l) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : puedeEndeudarseNetamente (euros 440000) (euros 440000) := by decide
example : ¬ puedeEndeudarseNetamente (euros 440001) (euros 440000) := by decide

/-- [LOEPSF 13.3] Solo cabe superar el límite de deuda por las circunstancias y en los términos del
art. 11.3, con plan de reequilibrio. -/
def puedeSuperarElLimiteDeDeuda (e : Excepcion) (c : Criterios := {}) : Prop :=
  procedeDeficitExcepcional e c

instance (e : Excepcion) (c : Criterios) : Decidable (puedeSuperarElLimiteDeDeuda e c) :=
  inferInstanceAs (Decidable (procedeDeficitExcepcional e c))

/-- [LOEPSF 13.4] El Estado y las Comunidades Autónomas han de estar autorizados por ley para emitir
deuda pública o contraer crédito. -/
def exigeAutorizacionLegalParaEndeudarse : Subsector → Bool
  | .administracionCentral => true
  | .comunidadesAutonomas => true
  | .corporacionesLocales => false
  | .seguridadSocial => false

/-- [LOEPSF 13.4] Emisión de deuda conforme a la autorización legal. -/
def emisionAutorizada (s : Subsector) (autorizadoPorLey : Bool) : Prop :=
  if exigeAutorizacionLegalParaEndeudarse s then autorizadoPorLey = true else True

instance (s : Subsector) (a : Bool) : Decidable (emisionAutorizada s a) := by
  unfold emisionAutorizada
  split <;> infer_instance

example : emisionAutorizada .comunidadesAutonomas true := by decide
example : ¬ emisionAutorizada .comunidadesAutonomas false := by decide
example : emisionAutorizada .corporacionesLocales false := by decide

/-- [LOEPSF 13.5] La autorización del Estado, o en su caso de las Comunidades Autónomas, a las
Corporaciones Locales para realizar operaciones de crédito y emisiones de deuda tiene en cuenta el
cumplimiento de los objetivos de estabilidad y de deuda y el resto de obligaciones de la ley. -/
structure AutorizacionALasCorporacionesLocales where
  /-- Se tiene en cuenta el objetivo de estabilidad presupuestaria. -/
  cumpleElObjetivoDeEstabilidad : Bool
  /-- Se tiene en cuenta el objetivo de deuda pública. -/
  cumpleElObjetivoDeDeuda : Bool
  /-- Se tienen en cuenta los principios y el resto de obligaciones de la ley. -/
  cumpleLasObligacionesDeLaLey : Bool

/-- [LOEPSF 13.5] La autorización es conforme con los tres extremos que el precepto manda tener en
cuenta. -/
def autorizacionLocalConforme (a : AutorizacionALasCorporacionesLocales) : Prop :=
  a.cumpleElObjetivoDeEstabilidad = true ∧ a.cumpleElObjetivoDeDeuda = true ∧
  a.cumpleLasObligacionesDeLaLey = true

instance (a : AutorizacionALasCorporacionesLocales) : Decidable (autorizacionLocalConforme a) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : autorizacionLocalConforme
    { cumpleElObjetivoDeEstabilidad := true, cumpleElObjetivoDeDeuda := true,
      cumpleLasObligacionesDeLaLey := true } := by decide

/-- Una autorización que prescinde del objetivo de deuda no cumple el art. 13.5. -/
example : ¬ autorizacionLocalConforme
    { cumpleElObjetivoDeEstabilidad := true, cumpleElObjetivoDeDeuda := false,
      cumpleLasObligacionesDeLaLey := true } := by decide

/-- [LOEPSF 13.6] Plan de tesorería con la previsión de pago a proveedores. -/
structure PlanDeTesoreria where
  /-- Incluye información sobre la previsión de pago a proveedores. -/
  previsionDePagoAProveedores : Bool
  /-- Importe que se dedica mensualmente al pago a proveedores. -/
  importeMensualDedicado : Centimos
  /-- Compromiso de adoptar medidas cuantificadas de reducción de gastos o incremento de ingresos. -/
  compromisoDeMedidas : Bool

/-- [LOEPSF 13.6] El plan de tesorería ha de prever el pago a proveedores y, cuando el periodo medio de
pago supera el plazo máximo de la normativa sobre morosidad, ha de incluir el importe mensual dedicado y
el compromiso de medidas. -/
def planDeTesoreriaConforme (pmp : Nat) (p : PlanDeTesoreria)
    (plazo : Nat := plazoMaximoMorosidad) : Prop :=
  p.previsionDePagoAProveedores = true ∧
  (plazo < pmp → 0 < p.importeMensualDedicado ∧ p.compromisoDeMedidas = true)

instance (pmp : Nat) (p : PlanDeTesoreria) (plazo : Nat) :
    Decidable (planDeTesoreriaConforme pmp p plazo) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un plan sin previsión de pago a proveedores no cumple el art. 13.6. -/
example : ¬ planDeTesoreriaConforme 30
    { previsionDePagoAProveedores := false, importeMensualDedicado := euros 100,
      compromisoDeMedidas := true } := by decide

/-- Con el periodo medio de pago en plazo basta la previsión. -/
example : planDeTesoreriaConforme 20
    { previsionDePagoAProveedores := true, importeMensualDedicado := 0,
      compromisoDeMedidas := false } := by decide

/-- Superado el plazo, el plan ha de incluir importe mensual y compromiso de medidas. -/
example : ¬ planDeTesoreriaConforme 45
    { previsionDePagoAProveedores := true, importeMensualDedicado := 0,
      compromisoDeMedidas := false } := by decide

example : planDeTesoreriaConforme 45
    { previsionDePagoAProveedores := true, importeMensualDedicado := euros 100,
      compromisoDeMedidas := true } := by decide

/-! ## Prioridad absoluta de pago de la deuda pública (art. 14) -/

/-- [LOEPSF 14] Crédito presupuestario para intereses y capital de la deuda pública. -/
structure CreditoDeDeuda where
  /-- Está incluido en el estado de gastos de los Presupuestos. -/
  incluidoEnElEstadoDeGastos : Bool
  /-- Se ajusta a las condiciones de la ley de emisión. -/
  seAjustaALaLeyDeEmision : Bool
  /-- Ha sido objeto de enmienda o modificación. -/
  enmendadoOModificado : Bool

/-- [LOEPSF 14, párrafo primero] Los créditos para intereses y capital de la deuda pública se entienden
siempre incluidos en el estado de gastos y no pueden ser objeto de enmienda o modificación mientras se
ajusten a las condiciones de la ley de emisión. -/
def creditoDeDeudaConforme (c : CreditoDeDeuda) : Prop :=
  c.incluidoEnElEstadoDeGastos = true ∧
  (c.seAjustaALaLeyDeEmision = true → c.enmendadoOModificado = false)

instance (c : CreditoDeDeuda) : Decidable (creditoDeDeudaConforme c) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : creditoDeDeudaConforme
    { incluidoEnElEstadoDeGastos := true, seAjustaALaLeyDeEmision := true,
      enmendadoOModificado := false } := by decide

/-- Un crédito conforme con la ley de emisión que se enmienda incumple el art. 14. -/
example : ¬ creditoDeDeudaConforme
    { incluidoEnElEstadoDeGastos := true, seAjustaALaLeyDeEmision := true,
      enmendadoOModificado := true } := by decide

/-- [LOEPSF 14, párrafo segundo] El pago de los intereses y el capital de la deuda pública goza de
prioridad absoluta frente a cualquier otro gasto: se atiende primero y solo el resto queda disponible. -/
def pagoDeLaDeudaPublica (recursos deuda : Centimos) : Centimos := min recursos deuda

/-- Lo que queda para los demás gastos después de atender la deuda pública. -/
def disponibleParaLosDemasGastos (recursos deuda : Centimos) : Centimos :=
  recursos - pagoDeLaDeudaPublica recursos deuda

/-- Con prioridad absoluta, si los recursos alcanzan, la deuda se paga entera. -/
theorem laDeudaPublicaSePagaEntera {recursos deuda : Centimos} (h : deuda ≤ recursos) :
    pagoDeLaDeudaPublica recursos deuda = deuda := by
  unfold pagoDeLaDeudaPublica
  exact Nat.min_eq_right h

/-- Los demás gastos solo reciben el remanente que deja la deuda pública. -/
theorem losDemasGastosSoloRecibenElRemanente (recursos deuda : Centimos) (h : deuda ≤ recursos) :
    pagoDeLaDeudaPublica recursos deuda + disponibleParaLosDemasGastos recursos deuda = recursos := by
  have hpago : pagoDeLaDeudaPublica recursos deuda = deuda := laDeudaPublicaSePagaEntera h
  unfold disponibleParaLosDemasGastos
  rw [hpago]
  exact Nat.add_sub_of_le h

/-- Con 1.000 euros de recursos y 800 de deuda, solo quedan 200 para el resto de gastos: un gasto de 500
no puede anteponerse. -/
example : disponibleParaLosDemasGastos (euros 1000) (euros 800) = euros 200 := by decide

/-- Si los recursos no alcanzan, la deuda se lleva todo: no queda nada para otros gastos. -/
example : disponibleParaLosDemasGastos (euros 500) (euros 800) = 0 := by decide

/-- Si no hay deuda que pagar, todo queda disponible. -/
example : disponibleParaLosDemasGastos (euros 500) 0 = euros 500 := by decide

/-! ## Objetivos de estabilidad y de deuda (arts. 15 a 17) -/

/-- [LOEPSF 15.1] Los objetivos de estabilidad presupuestaria y de deuda pública se fijan para los tres
ejercicios siguientes, para el conjunto de las Administraciones Públicas y para cada subsector, en
términos porcentuales del PIB nacional nominal. -/
structure Objetivos where
  /-- Ejercicio en que se fijan. -/
  anioDeFijacion : Nat
  /-- Ejercicios a que se refieren. -/
  ejercicios : List Nat
  /-- Objetivo de estabilidad, en capacidad o necesidad de financiación, por ejercicio. -/
  objetivoDeEstabilidad : List PuntosBasicos
  /-- Objetivo de deuda pública por ejercicio. -/
  objetivoDeDeuda : List PuntosBasicos
  /-- El acuerdo del Consejo de Ministros incluye el límite de gasto no financiero del Presupuesto del
  Estado (art. 15.1, párrafo tercero). -/
  incluyeLimiteDeGastoNoFinanciero : Bool

/-- [LOEPSF 15.1] Los objetivos han de cubrir los tres ejercicios siguientes, con un objetivo de
estabilidad y otro de deuda para cada uno. -/
def Objetivos.cubreLosTresEjerciciosSiguientes (o : Objetivos) : Prop :=
  o.ejercicios = [o.anioDeFijacion + 1, o.anioDeFijacion + 2, o.anioDeFijacion + 3] ∧
  o.objetivoDeEstabilidad.length = 3 ∧ o.objetivoDeDeuda.length = 3

instance (o : Objetivos) : Decidable o.cubreLosTresEjerciciosSiguientes := by
  unfold Objetivos.cubreLosTresEjerciciosSiguientes
  infer_instance

example : Objetivos.cubreLosTresEjerciciosSiguientes
    { anioDeFijacion := 2027, ejercicios := [2028, 2029, 2030],
      objetivoDeEstabilidad := [30, 20, 10], objetivoDeDeuda := [5900, 5800, 5700],
      incluyeLimiteDeGastoNoFinanciero := true } := by decide

/-- Unos objetivos que solo cubren dos ejercicios no cumplen el art. 15.1. -/
example : ¬ Objetivos.cubreLosTresEjerciciosSiguientes
    { anioDeFijacion := 2027, ejercicios := [2028, 2029],
      objetivoDeEstabilidad := [30, 20], objetivoDeDeuda := [5900, 5800],
      incluyeLimiteDeGastoNoFinanciero := true } := by decide

/-- [LOEPSF 15.2] Para la fijación del objetivo de estabilidad presupuestaria se tiene en cuenta la regla
de gasto del art. 12 y el saldo estructural alcanzado en el ejercicio inmediato anterior. -/
structure FijacionDelObjetivoDeEstabilidad where
  /-- Se tiene en cuenta la regla de gasto. -/
  tieneEnCuentaLaReglaDeGasto : Bool
  /-- Se tiene en cuenta el saldo estructural del ejercicio inmediato anterior. -/
  tieneEnCuentaElSaldoEstructuralAnterior : Bool

/-- [LOEPSF 15.2] La fijación del objetivo es conforme si tiene en cuenta los dos extremos. -/
def fijacionDelObjetivoConforme (f : FijacionDelObjetivoDeEstabilidad) : Prop :=
  f.tieneEnCuentaLaReglaDeGasto = true ∧ f.tieneEnCuentaElSaldoEstructuralAnterior = true

instance (f : FijacionDelObjetivoDeEstabilidad) : Decidable (fijacionDelObjetivoConforme f) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una fijación que prescinde del saldo estructural incumple el art. 15.2. -/
example : ¬ fijacionDelObjetivoConforme
    { tieneEnCuentaLaReglaDeGasto := true, tieneEnCuentaElSaldoEstructuralAnterior := false } := by
  decide

/-- [LOEPSF 15.3] El objetivo de deuda pública ha de ser coherente con el objetivo de estabilidad y, si se
superan los límites del art. 13.1, ha de garantizar una senda de reducción acorde con la normativa
europea. -/
structure FijacionDelObjetivoDeDeuda where
  /-- Es coherente con el objetivo de estabilidad presupuestaria. -/
  coherenteConElObjetivoDeEstabilidad : Bool
  /-- Garantiza una senda de reducción de la deuda. -/
  sendaDeReduccion : Bool

/-- [LOEPSF 15.3] La fijación del objetivo de deuda es conforme si es coherente con el objetivo de
estabilidad y, cuando se superan los límites del art. 13.1, garantiza la senda de reducción. -/
def fijacionDelObjetivoDeDeudaConforme (f : FijacionDelObjetivoDeDeuda)
    (seSuperanLosLimites : Bool) : Prop :=
  f.coherenteConElObjetivoDeEstabilidad = true ∧
  (seSuperanLosLimites = true → f.sendaDeReduccion = true)

instance (f : FijacionDelObjetivoDeDeuda) (b : Bool) :
    Decidable (fijacionDelObjetivoDeDeudaConforme f b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Sin superar los límites basta la coherencia con el objetivo de estabilidad. -/
example : fijacionDelObjetivoDeDeudaConforme
    { coherenteConElObjetivoDeEstabilidad := true, sendaDeReduccion := false } false := by decide

/-- Superados los límites, la senda de reducción es obligatoria. -/
example : ¬ fijacionDelObjetivoDeDeudaConforme
    { coherenteConElObjetivoDeEstabilidad := true, sendaDeReduccion := false } true := by decide

/-- [LOEPSF 15.4] Se tienen en cuenta las recomendaciones y opiniones de las instituciones de la Unión
Europea sobre el Programa de Estabilidad y los demás mecanismos de supervisión. -/
def tieneEnCuentaLasRecomendacionesEuropeas (recomendaciones : Bool) : Prop := recomendaciones = true

instance (b : Bool) : Decidable (tieneEnCuentaLasRecomendacionesEuropeas b) :=
  inferInstanceAs (Decidable (_ = _))

example : tieneEnCuentaLasRecomendacionesEuropeas true := by decide

/-- [LOEPSF 15.5] Informe que acompaña a la propuesta de objetivos: cuadro económico de horizonte
plurianual con la previsión de evolución del PIB, la brecha de producción, la tasa de referencia del art.
12 y el saldo cíclico del conjunto distribuido entre subsectores, previa consulta al Banco de España. -/
structure InformeDeSituacionEconomica where
  /-- Previsión de evolución del PIB. -/
  previsionDeEvolucionDelPIB : Bool
  /-- Brecha de producción. -/
  brechaDeProduccion : Bool
  /-- Tasa de referencia del art. 12. -/
  tasaDeReferenciaDelArticulo12 : Bool
  /-- Saldo cíclico del conjunto distribuido entre subsectores. -/
  saldoCiclicoPorSubsectores : Bool
  /-- Se ha consultado al Banco de España. -/
  consultaAlBancoDeEspana : Bool

/-- [LOEPSF 15.5] El informe de situación económica es completo con las cuatro variables y la consulta al
Banco de España. -/
def informeDeSituacionCompleto (i : InformeDeSituacionEconomica) : Prop :=
  i.previsionDeEvolucionDelPIB = true ∧ i.brechaDeProduccion = true ∧
  i.tasaDeReferenciaDelArticulo12 = true ∧ i.saldoCiclicoPorSubsectores = true ∧
  i.consultaAlBancoDeEspana = true

instance (i : InformeDeSituacionEconomica) : Decidable (informeDeSituacionCompleto i) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : informeDeSituacionCompleto
    { previsionDeEvolucionDelPIB := true, brechaDeProduccion := true,
      tasaDeReferenciaDelArticulo12 := true, saldoCiclicoPorSubsectores := true,
      consultaAlBancoDeEspana := true } := by decide

/-- [LOEPSF 15.1] El acuerdo se adopta en el primer semestre de cada año. -/
def enElPrimerSemestre (f : Fecha) : Prop := 1 ≤ f.mes ∧ f.mes ≤ 6

instance (f : Fecha) : Decidable (enElPrimerSemestre f) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LOEPSF 15.1] Tramitación del acuerdo de objetivos. -/
structure TramitacionDeObjetivos where
  /-- Fecha del acuerdo del Consejo de Ministros. -/
  fechaDelAcuerdo : Fecha
  /-- Fecha de remisión de las propuestas al Consejo de Política Fiscal y Financiera y a la Comisión
  Nacional de Administración Local. -/
  fechaDeRemisionDeLasPropuestas : Fecha
  /-- Los dos órganos han emitido sus informes. -/
  informesEmitidos : Bool
  /-- Días que han tardado los informes. -/
  plazoDeLosInformesEnDias : Nat
  /-- El acuerdo incluye el límite de gasto no financiero del Estado. -/
  incluyeLimiteDeGastoNoFinanciero : Bool
  /-- El informe del Consejo de Política Fiscal y Financiera se publica (art. 15.8). -/
  informeDelCPFFPublicado : Bool

/-- [LOEPSF 15.1] El acuerdo se adopta en el primer semestre, las propuestas se remiten antes del 1 de
abril, los informes se emiten en un plazo máximo de quince días, el acuerdo incluye el límite de gasto
no financiero y el informe del Consejo de Política Fiscal y Financiera se publica ([LOEPSF 15.8]). -/
def tramitacionConforme (t : TramitacionDeObjetivos) : Prop :=
  enElPrimerSemestre t.fechaDelAcuerdo ∧
  t.fechaDeRemisionDeLasPropuestas.antesDe { mes := 4, dia := 1 } ∧
  t.informesEmitidos = true ∧ t.plazoDeLosInformesEnDias ≤ 15 ∧
  t.incluyeLimiteDeGastoNoFinanciero = true ∧ t.informeDelCPFFPublicado = true

instance (t : TramitacionDeObjetivos) : Decidable (tramitacionConforme t) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Acuerdo de marzo, propuestas de febrero, informes en quince días, con límite de gasto y publicado:
conforme. -/
example : tramitacionConforme
    { fechaDelAcuerdo := { mes := 3, dia := 20 },
      fechaDeRemisionDeLasPropuestas := { mes := 2, dia := 15 }, informesEmitidos := true,
      plazoDeLosInformesEnDias := 15, incluyeLimiteDeGastoNoFinanciero := true,
      informeDelCPFFPublicado := true } := by decide

/-- Un acuerdo de julio no está en el primer semestre. -/
example : ¬ tramitacionConforme
    { fechaDelAcuerdo := { mes := 7, dia := 1 },
      fechaDeRemisionDeLasPropuestas := { mes := 2, dia := 15 }, informesEmitidos := true,
      plazoDeLosInformesEnDias := 15, incluyeLimiteDeGastoNoFinanciero := true,
      informeDelCPFFPublicado := true } := by decide

/-- Unas propuestas remitidas el 1 de abril llegan tarde: el plazo es «antes del 1 de abril». -/
example : ¬ ({ mes := 4, dia := 1 } : Fecha).antesDe { mes := 4, dia := 1 } := by decide

/-- [LOEPSF 15.6] Resultado de la tramitación parlamentaria de los objetivos. -/
inductive ResultadoDeLosObjetivos where
  /-- Aprobados por las Cortes Generales. -/
  | aprobados
  /-- Rechazados: el Gobierno ha de remitir un nuevo acuerdo en el plazo máximo de un mes. -/
  | devueltosAlGobierno
  deriving Repr, DecidableEq

/-- [LOEPSF 15.6] Mayoría del primer pronunciamiento del Congreso sobre los objetivos. El texto no la
fija; la decide el criterio `mayoriaSimpleParaAprobarObjetivos`. -/
def mayoriaSuficienteParaAprobar (v : Votacion) (c : Criterios := {}) : Prop :=
  if c.mayoriaSimpleParaAprobarObjetivos then Mayoria.simple.Alcanza v
  else Mayoria.absoluta.Alcanza v

instance (v : Votacion) (c : Criterios) : Decidable (mayoriaSuficienteParaAprobar v c) := by
  unfold mayoriaSuficienteParaAprobar
  split <;> infer_instance

/-- [LOEPSF 15.6] Tramitación: el Congreso se pronuncia primero; si aprueba y el Senado también, quedan
aprobados; si el Senado los rechaza, se someten a nueva votación del Congreso, que los aprueba si los
ratifica por mayoría simple. En los demás casos se devuelven al Gobierno, que ha de remitir un nuevo
acuerdo en el plazo máximo de un mes. -/
def tramitacion (congreso senado ratificacion : Votacion) (c : Criterios := {}) :
    ResultadoDeLosObjetivos :=
  if mayoriaSuficienteParaAprobar congreso c then
    if Mayoria.simple.Alcanza senado then .aprobados
    else if Mayoria.simple.Alcanza ratificacion then .aprobados
    else .devueltosAlGobierno
  else .devueltosAlGobierno

/-- Si el Congreso aprueba y el Senado también, los objetivos quedan aprobados. -/
theorem aprobacion_porAmbasCamaras {congreso senado ratificacion : Votacion} {c : Criterios}
    (hc : mayoriaSuficienteParaAprobar congreso c) (hs : Mayoria.simple.Alcanza senado) :
    tramitacion congreso senado ratificacion c = .aprobados := by
  unfold tramitacion
  rw [ite_eq_left hc, ite_eq_left hs]

/-- Si el Congreso rechaza los objetivos, el acuerdo vuelve al Gobierno. -/
theorem rechazo_delCongreso {congreso senado ratificacion : Votacion} {c : Criterios}
    (hc : ¬ mayoriaSuficienteParaAprobar congreso c) :
    tramitacion congreso senado ratificacion c = .devueltosAlGobierno := by
  unfold tramitacion
  rw [ite_eq_right hc]

/-- El rechazo del Senado no impide la aprobación si el Congreso ratifica por mayoría simple. -/
theorem elSenadoNoImpideLaAprobacion {congreso senado ratificacion : Votacion} {c : Criterios}
    (hc : mayoriaSuficienteParaAprobar congreso c) (hs : ¬ Mayoria.simple.Alcanza senado)
    (hr : Mayoria.simple.Alcanza ratificacion) :
    tramitacion congreso senado ratificacion c = .aprobados := by
  unfold tramitacion
  rw [ite_eq_left hc, ite_eq_right hs, ite_eq_left hr]

/-- Sin ratificación del Congreso tras el rechazo del Senado, el acuerdo vuelve al Gobierno. -/
theorem sinRatificacion_vuelveAlGobierno {congreso senado ratificacion : Votacion} {c : Criterios}
    (hc : mayoriaSuficienteParaAprobar congreso c) (hs : ¬ Mayoria.simple.Alcanza senado)
    (hr : ¬ Mayoria.simple.Alcanza ratificacion) :
    tramitacion congreso senado ratificacion c = .devueltosAlGobierno := by
  unfold tramitacion
  rw [ite_eq_left hc, ite_eq_right hs, ite_eq_right hr]

/-- Congreso y Senado aprueban: objetivos aprobados. -/
example : tramitacion { miembros := 350, aFavor := 176, enContra := 174 }
    { miembros := 265, aFavor := 140, enContra := 125 }
    { miembros := 350, aFavor := 176, enContra := 174 } = .aprobados := by decide

/-- El Senado rechaza y el Congreso ratifica con mayoría simple: aprobados. -/
example : tramitacion { miembros := 350, aFavor := 176, enContra := 174 }
    { miembros := 265, aFavor := 130, enContra := 135 }
    { miembros := 350, aFavor := 176, enContra := 174 } = .aprobados := by decide

/-- El Senado rechaza y el Congreso no ratifica: el acuerdo vuelve al Gobierno. -/
example : tramitacion { miembros := 350, aFavor := 176, enContra := 174 }
    { miembros := 265, aFavor := 130, enContra := 135 }
    { miembros := 350, aFavor := 100, enContra := 250 } = .devueltosAlGobierno := by decide

/-- Un Congreso que rechaza los objetivos los devuelve al Gobierno. -/
example : tramitacion { miembros := 350, aFavor := 100, enContra := 250 }
    { miembros := 265, aFavor := 265, enContra := 0 }
    { miembros := 350, aFavor := 350, enContra := 0 } = .devueltosAlGobierno := by decide

/-- [LOEPSF 15.7] Aprobados los objetivos, la elaboración de los proyectos de Presupuesto ha de
acomodarse a ellos. -/
def presupuestoAcomodadoAlObjetivo (objetivoDeEstabilidad previsionDeEstabilidad : PuntosBasicos) :
    Prop :=
  previsionDeEstabilidad ≤ objetivoDeEstabilidad

instance (o p : PuntosBasicos) : Decidable (presupuestoAcomodadoAlObjetivo o p) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Un presupuesto que prevé un déficit del 2,5 por ciento cumple un objetivo del 3 por ciento. -/
example : presupuestoAcomodadoAlObjetivo 300 250 := by decide

/-- Pero no un objetivo del 2 por ciento. -/
example : ¬ presupuestoAcomodadoAlObjetivo 200 250 := by decide

/-- [LOEPSF 16] Objetivos individuales de las Comunidades Autónomas: propuesta del Ministerio de
Hacienda y Administraciones Públicas previo informe de la Autoridad Independiente de Responsabilidad
Fiscal y fijación por el Gobierno previo informe del Consejo de Política Fiscal y Financiera, que ha de
pronunciarse en el plazo improrrogable de quince días. -/
structure ObjetivosIndividuales where
  /-- Hay propuesta del Ministerio con informe de la Autoridad Independiente de Responsabilidad
  Fiscal. -/
  propuestaConInformeDeLaAIReF : Bool
  /-- Hay informe del Consejo de Política Fiscal y Financiera. -/
  informeDelCPFF : Bool
  /-- Días que tarda el informe del Consejo. -/
  plazoDelInformeDelCPFF : Nat
  /-- El plazo es improrrogable. -/
  prorrogado : Bool

/-- [LOEPSF 16] El procedimiento es conforme si hay propuesta con informe de la Autoridad Independiente
de Responsabilidad Fiscal, informe del Consejo de Política Fiscal y Financiera dentro de los quince días
improrrogables y no se ha prorrogado. -/
def objetivosIndividualesConformes (o : ObjetivosIndividuales) : Prop :=
  o.propuestaConInformeDeLaAIReF = true ∧ o.informeDelCPFF = true ∧
  o.plazoDelInformeDelCPFF ≤ 15 ∧ o.prorrogado = false

instance (o : ObjetivosIndividuales) : Decidable (objetivosIndividualesConformes o) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : objetivosIndividualesConformes
    { propuestaConInformeDeLaAIReF := true, informeDelCPFF := true,
      plazoDelInformeDelCPFF := 15, prorrogado := false } := by decide

/-- Una prórroga del plazo del informe del Consejo incumple el carácter improrrogable del art. 16. -/
example : ¬ objetivosIndividualesConformes
    { propuestaConInformeDeLaAIReF := true, informeDelCPFF := true,
      plazoDelInformeDelCPFF := 15, prorrogado := true } := by decide

/-- [LOEPSF 17.1] Informe de la Autoridad Independiente de Responsabilidad Fiscal sobre el proyecto de
Presupuestos Generales del Estado: antes del 15 de octubre. -/
def fechaInformeAIReFDelProyecto : Fecha := { mes := 10, dia := 15 }

/-- [LOEPSF 17.2] Informe de la Autoridad Independiente de Responsabilidad Fiscal sobre el grado de
cumplimiento en los Presupuestos iniciales: antes del 1 de abril. -/
def fechaInformeAIReFDePresupuestosIniciales : Fecha := { mes := 4, dia := 1 }

/-- [LOEPSF 17.3] Primer informe del Ministro de Hacienda y Administraciones Públicas: antes del 15 de
abril. -/
def fechaPrimerInformeDelMinistro : Fecha := { mes := 4, dia := 15 }

/-- [LOEPSF 17.4] Segundo informe del Ministro: antes del 15 de octubre. -/
def fechaSegundoInformeDelMinistro : Fecha := { mes := 10, dia := 15 }

/-- [LOEPSF 17] Informe sobre el grado de cumplimiento de los objetivos y de la regla de gasto. -/
structure InformeDeCumplimiento where
  /-- Fecha en que se eleva o se hace público. -/
  fecha : Fecha
  /-- Fecha límite que le corresponde. -/
  limite : Fecha

/-- [LOEPSF 17.1 a 17.4] El informe está en plazo si se eleva antes de la fecha límite. -/
def informeEnPlazo (i : InformeDeCumplimiento) : Prop := i.fecha.antesDe i.limite

instance (i : InformeDeCumplimiento) : Decidable (informeEnPlazo i) :=
  inferInstanceAs (Decidable (_ < _))

example : informeEnPlazo
    { fecha := { mes := 10, dia := 14 }, limite := fechaSegundoInformeDelMinistro } := by decide
example : ¬ informeEnPlazo
    { fecha := { mes := 10, dia := 15 }, limite := fechaSegundoInformeDelMinistro } := by decide
example : informeEnPlazo
    { fecha := { mes := 3, dia := 31 }, limite := fechaPrimerInformeDelMinistro } := by decide

/-- [LOEPSF 17.3] El primer informe se elabora con un margen razonable que cubra las variaciones
derivadas del calendario de disponibilidad de los datos. -/
def aplicaMargenRazonable (margenRazonable : Bool) : Prop := margenRazonable = true

instance (b : Bool) : Decidable (aplicaMargenRazonable b) := inferInstanceAs (Decidable (_ = _))

example : aplicaMargenRazonable true := by decide

/-- [LOEPSF 17.5] El Ministro de Hacienda y Administraciones Públicas informa al Consejo de Política
Fiscal y Financiera y a la Comisión Nacional de Administración Local del grado de cumplimiento de los
objetivos y de la regla de gasto, y los informes se publican para general conocimiento. -/
structure DifusionDeLosInformes where
  /-- Se informa al Consejo de Política Fiscal y Financiera. -/
  informaAlCPFF : Bool
  /-- Se informa a la Comisión Nacional de Administración Local. -/
  informaALaCNAL : Bool
  /-- Los informes se publican. -/
  informesPublicados : Bool

/-- [LOEPSF 17.5] La difusión es conforme con las dos comunicaciones y la publicación. -/
def difusionDeLosInformesConforme (d : DifusionDeLosInformes) : Prop :=
  d.informaAlCPFF = true ∧ d.informaALaCNAL = true ∧ d.informesPublicados = true

instance (d : DifusionDeLosInformes) : Decidable (difusionDeLosInformesConforme d) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : difusionDeLosInformesConforme
    { informaAlCPFF := true, informaALaCNAL := true, informesPublicados := true } := by decide

/-- Un informe que no se publica incumple el art. 17.5. -/
example : ¬ difusionDeLosInformesConforme
    { informaAlCPFF := true, informaALaCNAL := true, informesPublicados := false } := by decide

/-! ## Medidas preventivas (arts. 18 y 19) -/

/-- [LOEPSF 18.1] Seguimiento de los datos de ejecución presupuestaria, ajuste del gasto para no
incumplir el objetivo al cierre del ejercicio y seguimiento del riesgo y coste de avales, reavales y
demás garantías. -/
structure SeguimientoPresupuestario where
  /-- Se siguen los datos de ejecución presupuestaria. -/
  sigueLaEjecucion : Bool
  /-- Se ajusta el gasto público para cerrar el ejercicio sin incumplir el objetivo. -/
  ajustaElGastoParaCerrarEnElObjetivo : Bool
  /-- Se sigue el riesgo y coste asumido en avales, reavales y otras garantías. -/
  sigueAvalesYGarantias : Bool

/-- [LOEPSF 18.1] Seguimiento conforme al art. 18.1. -/
def cumpleSeguimientoPresupuestario (s : SeguimientoPresupuestario) : Prop :=
  s.sigueLaEjecucion = true ∧ s.ajustaElGastoParaCerrarEnElObjetivo = true ∧
  s.sigueAvalesYGarantias = true

instance (s : SeguimientoPresupuestario) : Decidable (cumpleSeguimientoPresupuestario s) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : cumpleSeguimientoPresupuestario
    { sigueLaEjecucion := true, ajustaElGastoParaCerrarEnElObjetivo := true,
      sigueAvalesYGarantias := true } := by decide

/-- Sin seguimiento de avales y garantías no se cumple el art. 18.1. -/
example : ¬ cumpleSeguimientoPresupuestario
    { sigueLaEjecucion := true, ajustaElGastoParaCerrarEnElObjetivo := true,
      sigueAvalesYGarantias := false } := by decide

/-- [LOEPSF 18.2] Cuando el volumen de deuda pública se sitúa por encima del 95 por ciento de los
límites del art. 13.1 para cada Administración, las únicas operaciones de endeudamiento permitidas son
las de tesorería. -/
def soloOperacionesDeTesoria (deuda limite : Centimos) : Prop := 95 * limite < 100 * deuda

instance (d l : Centimos) : Decidable (soloOperacionesDeTesoria d l) :=
  inferInstanceAs (Decidable (_ < _))

/-- Con la deuda exactamente en el 95 por ciento del límite no se activa la restricción. -/
example : ¬ soloOperacionesDeTesoria (euros 570000) (euros 600000) := by decide

/-- Un euro por encima del 95 por ciento y ya solo caben operaciones de tesorería. -/
example : soloOperacionesDeTesoria (euros 570001) (euros 600000) := by decide

/-- [LOEPSF 13.2 y 18.2] Superar el límite de deuda del art. 13.1 es un caso de superar el 95 por
ciento: la restricción del art. 18.2 alcanza a quien ya no puede endeudarse netamente. -/
theorem porEncimaDelLimiteTambienSeAplicaEl95PorCiento {deuda limite : Centimos}
    (h : ¬ puedeEndeudarseNetamente deuda limite) : soloOperacionesDeTesoria deuda limite := by
  have hlt : limite < deuda := Nat.lt_of_not_le h
  have h1 : 95 * limite ≤ 100 * limite := Nat.mul_le_mul_right limite (by decide : 95 ≤ 100)
  have h2 : 100 * limite < 100 * deuda := Nat.mul_lt_mul_of_pos_left hlt (by decide : 0 < 100)
  unfold soloOperacionesDeTesoria
  exact Nat.lt_of_le_of_lt h1 h2

/-- [LOEPSF 18.3] Los mecanismos de revalorización y ajuste del sistema de Seguridad Social se
establecen mediante norma con rango de ley y el Gobierno hace seguimiento de su aplicación. -/
structure MecanismosDelSistemaDePensiones where
  /-- Se establecen por norma con rango de ley. -/
  normaConRangoDeLey : Bool
  /-- El Gobierno hace seguimiento de su aplicación. -/
  seguimientoDelGobierno : Bool

/-- [LOEPSF 18.3] Mecanismos conformes. -/
def mecanismosDePensionesConformes (m : MecanismosDelSistemaDePensiones) : Prop :=
  m.normaConRangoDeLey = true ∧ m.seguimientoDelGobierno = true

instance (m : MecanismosDelSistemaDePensiones) : Decidable (mecanismosDePensionesConformes m) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : mecanismosDePensionesConformes
    { normaConRangoDeLey := true, seguimientoDelGobierno := true } := by decide
example : ¬ mecanismosDePensionesConformes
    { normaConRangoDeLey := false, seguimientoDelGobierno := true } := by decide

/-- [LOEPSF 18.4, 18.5, 20.5 y 25.1] Alerta por periodo medio de pago: se supera en más de treinta días
el plazo máximo de la normativa sobre morosidad durante dos meses consecutivos. -/
def alertaPorPeriodoMedioDePago (pmp : Nat) (mesesConsecutivos : Nat)
    (plazo : Nat := plazoMaximoMorosidad) : Prop :=
  plazo + 30 < pmp ∧ 2 ≤ mesesConsecutivos

instance (pmp : Nat) (meses : Nat) (plazo : Nat) :
    Decidable (alertaPorPeriodoMedioDePago pmp meses plazo) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Superar el plazo en exactamente treinta días no activa la alerta: ha de superarlo en más de treinta. -/
example : ¬ alertaPorPeriodoMedioDePago 60 2 := by decide

/-- Sesenta y un días de periodo medio de pago durante dos meses consecutivos: alerta. -/
example : alertaPorPeriodoMedioDePago 61 2 := by decide

/-- La alerta exige dos meses consecutivos, no uno. -/
example : ¬ alertaPorPeriodoMedioDePago 61 1 := by decide

/-- [LOEPSF 18.5] El órgano interventor de la Corporación Local comunica la alerta en el plazo de quince
días desde que la detecta. -/
def alertaLocalEnPlazo (diasParaComunicar : Nat) : Prop := diasParaComunicar ≤ 15

instance (d : Nat) : Decidable (alertaLocalEnPlazo d) := inferInstanceAs (Decidable (_ ≤ _))

example : alertaLocalEnPlazo 15 := by decide
example : ¬ alertaLocalEnPlazo 16 := by decide

/-- [LOEPSF 18.4] La alerta se mantiene hasta que la Comunidad Autónoma cumple el plazo máximo de pago. -/
def seMantieneLaAlerta (pmp : Nat) (plazo : Nat := plazoMaximoMorosidad) : Prop := plazo < pmp

instance (pmp : Nat) (plazo : Nat) : Decidable (seMantieneLaAlerta pmp plazo) :=
  inferInstanceAs (Decidable (_ < _))

example : seMantieneLaAlerta 45 := by decide
example : ¬ seMantieneLaAlerta 30 := by decide

/-- [LOEPSF 19.1] Advertencia motivada de riesgo de incumplimiento. -/
structure Advertencia where
  /-- Se aprecia riesgo de incumplimiento del objetivo o de la regla de gasto. -/
  riesgoApreciado : Bool
  /-- Se ha dado audiencia a la Administración responsable. -/
  audienciaPrevia : Bool
  /-- La advertencia es motivada. -/
  motivada : Bool
  /-- La advertencia se hace pública. -/
  publicada : Bool

/-- [LOEPSF 19.1] La advertencia exige riesgo apreciado, audiencia previa, motivación y publicación. -/
def advertenciaConforme (a : Advertencia) : Prop :=
  a.riesgoApreciado = true ∧ a.audienciaPrevia = true ∧ a.motivada = true ∧
  a.publicada = true

instance (a : Advertencia) : Decidable (advertenciaConforme a) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : advertenciaConforme
    { riesgoApreciado := true, audienciaPrevia := true, motivada := true, publicada := true } := by
  decide

/-- Una advertencia no motivada incumple el art. 19.1. -/
example : ¬ advertenciaConforme
    { riesgoApreciado := true, audienciaPrevia := true, motivada := false, publicada := true } := by
  decide

/-- [LOEPSF 19.2] La Administración advertida tiene el plazo de un mes para adoptar las medidas
necesarias. -/
def plazoParaAdoptarMedidas : Nat := diasPorMes

/-- [LOEPSF 19.2] Si no se adoptan las medidas o el Ministro las aprecia insuficientes, se aplican las
medidas correctivas de los arts. 20 y 21 y la del art. 25.1.a). -/
def seAplicanLasMedidasCorrectivas (medidasAdoptadas medidasSuficientes : Bool) : Prop :=
  medidasAdoptadas = false ∨ medidasSuficientes = false

instance (a b : Bool) : Decidable (seAplicanLasMedidasCorrectivas a b) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : seAplicanLasMedidasCorrectivas false true := by decide
example : seAplicanLasMedidasCorrectivas true false := by decide
example : ¬ seAplicanLasMedidasCorrectivas true true := by decide

theorem elPlazoDeLaAdvertenciaEsDeUnMes : plazoParaAdoptarMedidas = 30 := rfl

/-! ## Medidas automáticas de corrección (art. 20) -/

/-- [LOEPSF 20] Autorizaciones que el incumplimiento del objetivo de estabilidad, del objetivo de deuda
o de la regla de gasto añade a las operaciones de cada Administración. -/
inductive Autorizacion where
  /-- Art. 20.1: todas las operaciones de endeudamiento de la Comunidad Autónoma incumplidora, salvo el
  crédito a corto plazo que no sea financiación exterior cuando su plan económico-financiero haya sido
  considerado idóneo por el Consejo de Política Fiscal y Financiera
  (`creditoACortoPlazoPrecisaAutorizacion`). -/
  | endeudamientoDeLaComunidadAutonoma
  /-- Art. 20.1: concesión de avales, reavales u otras garantías por la Comunidad Autónoma. -/
  | avalesYGarantiasDeLaComunidadAutonoma
  /-- Art. 20.2: operaciones de endeudamiento a largo plazo de la Corporación Local incumplidora. -/
  | endeudamientoALargoPlazoDeLaCorporacionLocal
  /-- Art. 20.3: subvenciones y convenios de la Administración central con Comunidades Autónomas
  incumplidoras, que precisan informe favorable previo. -/
  | subvencionesYConveniosConLaAdministracionCentral
  deriving Repr, DecidableEq

/-- [LOEPSF 20.1, 20.2 y 20.3] Autorizaciones que exige el incumplimiento según el subsector. La
Comunidad Autónoma necesita autorización del Estado para todo su endeudamiento —salvo el crédito a corto
plazo que no sea financiación exterior con el plan económico-financiero ya considerado idóneo por el
Consejo de Política Fiscal y Financiera, `creditoACortoPlazoPrecisaAutorizacion`— y para avalar, y la
Administración central ha de informar favorablemente sus subvenciones y convenios; la Corporación Local
solo para el endeudamiento a largo plazo. -/
def autorizacionesExigidas : Subsector → List Autorizacion
  | .comunidadesAutonomas =>
      [.endeudamientoDeLaComunidadAutonoma, .avalesYGarantiasDeLaComunidadAutonoma,
       .subvencionesYConveniosConLaAdministracionCentral]
  | .corporacionesLocales => [.endeudamientoALargoPlazoDeLaCorporacionLocal]
  | .administracionCentral => []
  | .seguridadSocial => []

/-- La Comunidad Autónoma incumplidora necesita autorización del Estado para endeudarse. -/
theorem laComunidadIncumplidoraNecesitaAutorizacion :
    Autorizacion.endeudamientoDeLaComunidadAutonoma ∈
      autorizacionesExigidas .comunidadesAutonomas := by decide

/-- La Corporación Local incumplidora solo precisa autorización para el endeudamiento a largo plazo. -/
theorem laCorporacionLocalSoloParaElLargoPlazo :
    autorizacionesExigidas .corporacionesLocales =
      [Autorizacion.endeudamientoALargoPlazoDeLaCorporacionLocal] := by decide

/-- La Administración central no necesita autorización de nadie para endeudarse. -/
theorem laAdministracionCentralNoNecesitaAutorizacion :
    autorizacionesExigidas .administracionCentral = [] := by decide

/-- [LOEPSF 20.1, párrafo segundo] Una vez que el plan económico-financiero de la Comunidad Autónoma ha
sido considerado idóneo por el Consejo de Política Fiscal y Financiera, las operaciones de crédito a corto
plazo que no sean consideradas financiación exterior no precisan de autorización del Estado. El resto de
las operaciones de endeudamiento sigue precisándola. -/
def creditoACortoPlazoPrecisaAutorizacion (planIdoneoPorElCPFF : Bool)
    (esFinanciacionExterior : Bool) : Prop :=
  planIdoneoPorElCPFF = false ∨ esFinanciacionExterior = true

instance (p : Bool) (e : Bool) : Decidable (creditoACortoPlazoPrecisaAutorizacion p e) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Con el plan considerado idóneo, el crédito a corto plazo que no es financiación exterior no precisa
autorización del Estado. -/
example : ¬ creditoACortoPlazoPrecisaAutorizacion true false := by decide

/-- Sin plan idóneo, el crédito a corto plazo sigue precisando autorización. -/
example : creditoACortoPlazoPrecisaAutorizacion false false := by decide

/-- La financiación exterior queda fuera de la excepción: precisa autorización aunque el plan sea idóneo. -/
example : creditoACortoPlazoPrecisaAutorizacion true true := by decide

/-- La excepción del párrafo segundo exige las dos condiciones: el crédito a corto plazo que no precisa
autorización del Estado es el que no es financiación exterior y tiene plan idóneo. -/
theorem creditoACortoPlazoExentoExigePlanIdoneo {planIdoneo esFinanciacionExterior : Bool}
    (h : ¬ creditoACortoPlazoPrecisaAutorizacion planIdoneo esFinanciacionExterior) :
    planIdoneo = true ∧ esFinanciacionExterior = false := by
  cases planIdoneo <;> cases esFinanciacionExterior <;> simp_all [creditoACortoPlazoPrecisaAutorizacion]

/-- [LOEPSF 20.4] Las medidas de corrección se aplican también cuando se ha formulado la advertencia
previa del art. 19. -/
def seAplicanLasMedidasDelArt20 (incumplimiento : Bool) (advertenciaDelArt19 : Bool) : Prop :=
  incumplimiento = true ∨ advertenciaDelArt19 = true

instance (a b : Bool) : Decidable (seAplicanLasMedidasDelArt20 a b) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : seAplicanLasMedidasDelArt20 true false := by decide
example : seAplicanLasMedidasDelArt20 false true := by decide
example : ¬ seAplicanLasMedidasDelArt20 false false := by decide

/-- [LOEPSF 20.5] Efectos de que el periodo medio de pago supere en más de treinta días el plazo máximo
durante dos meses consecutivos. -/
structure EfectosDeLaSuperacionDelPlazo where
  /-- a) Las modificaciones que aumenten el gasto no financiero exigen acuerdo de no disponibilidad. -/
  noDisponibilidadParaLasModificaciones : Bool
  /-- b) Las operaciones de endeudamiento a largo plazo precisan autorización del Estado. -/
  autorizacionParaElEndeudamientoALargoPlazo : Bool
  /-- c) Nuevas medidas en la actualización del plan de tesorería. -/
  nuevasMedidasEnElPlanDeTesoria : Bool

/-- [LOEPSF 20.5] Los tres efectos han de concurrir. -/
def efectosDelArt20_5 (e : EfectosDeLaSuperacionDelPlazo) : Prop :=
  e.noDisponibilidadParaLasModificaciones = true ∧
  e.autorizacionParaElEndeudamientoALargoPlazo = true ∧
  e.nuevasMedidasEnElPlanDeTesoria = true

instance (e : EfectosDeLaSuperacionDelPlazo) : Decidable (efectosDelArt20_5 e) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : efectosDelArt20_5
    { noDisponibilidadParaLasModificaciones := true,
      autorizacionParaElEndeudamientoALargoPlazo := true,
      nuevasMedidasEnElPlanDeTesoria := true } := by decide

example : ¬ efectosDelArt20_5
    { noDisponibilidadParaLasModificaciones := true,
      autorizacionParaElEndeudamientoALargoPlazo := true,
      nuevasMedidasEnElPlanDeTesoria := false } := by decide

/-- [LOEPSF 20.6] Si persisten las medidas del art. 20.5, el Ministerio inicia el procedimiento de
retención de los importes de los regímenes de financiación para pagar directamente a los proveedores. -/
def procedeLaRetencionDeRecursos (pmp : Nat) (mesesConsecutivos : Nat)
    (plazo : Nat := plazoMaximoMorosidad) : Prop :=
  plazo + 30 < pmp ∧ 2 ≤ mesesConsecutivos

instance (pmp : Nat) (meses : Nat) (plazo : Nat) : Decidable (procedeLaRetencionDeRecursos pmp meses plazo) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : procedeLaRetencionDeRecursos 91 2 := by decide
example : ¬ procedeLaRetencionDeRecursos 60 2 := by decide

/-- [LOEPSF 20.7] Las medidas de los arts. 20.5 y 20.6 se mantienen hasta que la Comunidad Autónoma
cumpla el plazo máximo de pago durante seis meses consecutivos. -/
def seLevantanLasMedidas (pmp mesesCumpliendo : Nat) (plazo : Nat := plazoMaximoMorosidad) : Prop :=
  pmp ≤ plazo ∧ 6 ≤ mesesCumpliendo

instance (pmp : Nat) (meses : Nat) (plazo : Nat) : Decidable (seLevantanLasMedidas pmp meses plazo) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Cumplir el plazo durante seis meses consecutivos levanta las medidas. -/
example : seLevantanLasMedidas 30 6 := by decide

/-- Cumplirlo durante cinco meses todavía no. -/
example : ¬ seLevantanLasMedidas 30 5 := by decide

/-- Un solo mes de cumplimiento no basta aunque el periodo medio de pago esté en plazo. -/
example : ¬ seLevantanLasMedidas 30 1 := by decide

theorem sinSeisMesesNoSeLevantanLasMedidas {pmp meses : Nat}
    (hmeses : meses < 6) : ¬ seLevantanLasMedidas pmp meses := by
  intro h
  unfold seLevantanLasMedidas at h
  omega

/-! ## Planes económico-financieros y de reequilibrio (arts. 21 a 24) -/

/-- [LOEPSF 21.2] Contenido mínimo del plan económico-financiero. -/
structure PlanEconomicoFinanciero where
  /-- a) Causas del incumplimiento. -/
  causasDelIncumplimiento : Bool
  /-- b) Previsiones tendenciales de ingresos y gastos sin cambios de políticas. -/
  previsionesTendenciales : Bool
  /-- c) Descripción, cuantificación y calendario de las medidas. -/
  medidasCuantificadasYCalendario : Bool
  /-- d) Previsiones de las variables económicas y presupuestarias y sus supuestos. -/
  previsionesDeVariablesYSupuestos : Bool
  /-- e) Análisis de sensibilidad con escenarios alternativos. -/
  analisisDeSensibilidad : Bool
  /-- [LOEPSF 21.1] El plan permite cumplir en el año en curso y el siguiente. -/
  cubreElAnioEnCursoYElSiguiente : Bool
  /-- [LOEPSF 21.3] Información adicional exigida por la Unión Europea. -/
  informacionAdicionalEuropea : Bool := true

/-- [LOEPSF 21.1] y [LOEPSF 21.2] El plan es completo si contiene la información mínima de las letras
a) a e) y permite cumplir en el año en curso y el siguiente; [LOEPSF 21.3] exige además la información
adicional europea cuando se está en procedimiento de déficit excesivo. -/
def planEconomicoFinancieroCompleto (p : PlanEconomicoFinanciero) : Prop :=
  p.causasDelIncumplimiento = true ∧ p.previsionesTendenciales = true ∧
  p.medidasCuantificadasYCalendario = true ∧ p.previsionesDeVariablesYSupuestos = true ∧
  p.analisisDeSensibilidad = true ∧ p.cubreElAnioEnCursoYElSiguiente = true ∧
  p.informacionAdicionalEuropea = true

instance (p : PlanEconomicoFinanciero) : Decidable (planEconomicoFinancieroCompleto p) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un plan con todo el contenido del art. 21.2 y la información europea es completo. -/
example : planEconomicoFinancieroCompleto
    { causasDelIncumplimiento := true, previsionesTendenciales := true,
      medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
      analisisDeSensibilidad := true, cubreElAnioEnCursoYElSiguiente := true } := by decide

/-- Sin análisis de sensibilidad el plan no cumple el art. 21.2.e). -/
example : ¬ planEconomicoFinancieroCompleto
    { causasDelIncumplimiento := true, previsionesTendenciales := true,
      medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
      analisisDeSensibilidad := false, cubreElAnioEnCursoYElSiguiente := true } := by decide

/-- [LOEPSF 22] El supuesto que motiva el plan de reequilibrio: la Administración incurrió en los
supuestos del art. 11.3 o superó un límite de deuda de los del art. 13.3. De él depende el contenido
específico que el plan ha de recoger. -/
inductive SupuestoDeReequilibrio where
  /-- [LOEPSF 22.1] Déficit estructural excepcional del art. 11.3. -/
  | deficitEstructuralDelArt11_3
  /-- [LOEPSF 22.2] Límite de deuda superado en los términos del art. 13.3. -/
  | limiteDeDeudaDelArt13_3
  deriving Repr, DecidableEq

/-- [LOEPSF 22] Plan de reequilibrio: incluye el contenido del art. 21.2 y, según el supuesto que lo
motiva, la senda prevista para alcanzar el objetivo de estabilidad ([LOEPSF 22.1]) o la senda y el
análisis de la dinámica de la deuda ([LOEPSF 22.2]). -/
structure PlanDeReequilibrio extends PlanEconomicoFinanciero where
  /-- [LOEPSF 22.1] Senda prevista para alcanzar el objetivo de estabilidad presupuestaria. -/
  sendaParaAlcanzarElObjetivo : Bool
  /-- [LOEPSF 22.2.a)] Senda para alcanzar el objetivo de deuda. -/
  sendaParaAlcanzarElObjetivoDeDeuda : Bool
  /-- [LOEPSF 22.2.b)] Análisis de la dinámica de la deuda y de su vida media. -/
  analisisDeLaDinamicaDeLaDeuda : Bool

/-- [LOEPSF 22.1] y [LOEPSF 22.2] El plan de reequilibrio es completo si, además del contenido del art.
21.2, recoge lo que exige el supuesto que lo motiva: la senda prevista para alcanzar el objetivo de
estabilidad cuando se ha incurrido en el art. 11.3, o la senda del objetivo de deuda y el análisis de la
dinámica de la deuda —con sus factores de riesgo y su vida media— cuando se ha superado el límite del art.
13.3. [LOEPSF 22.3] Cuando se está en procedimiento de déficit excesivo el plan incluye la información
adicional exigida, que es el campo `informacionAdicionalEuropea` heredado del art. 21.3. -/
def planDeReequilibrioCompleto (p : PlanDeReequilibrio)
    (supuesto : SupuestoDeReequilibrio) : Prop :=
  planEconomicoFinancieroCompleto p.toPlanEconomicoFinanciero ∧
    (match supuesto with
      | .deficitEstructuralDelArt11_3 => p.sendaParaAlcanzarElObjetivo = true
      | .limiteDeDeudaDelArt13_3 =>
          p.sendaParaAlcanzarElObjetivoDeDeuda = true ∧ p.analisisDeLaDinamicaDeLaDeuda = true)

instance (p : PlanDeReequilibrio) (s : SupuestoDeReequilibrio) :
    Decidable (planDeReequilibrioCompleto p s) := by
  cases s <;> exact inferInstanceAs (Decidable (_ ∧ _))

/-- Un plan motivado por el art. 11.3 es completo con la senda del objetivo de estabilidad: no ha de
llevar la senda de la deuda ni el análisis de su dinámica. -/
example : planDeReequilibrioCompleto
    { causasDelIncumplimiento := true, previsionesTendenciales := true,
      medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
      analisisDeSensibilidad := true, cubreElAnioEnCursoYElSiguiente := true,
      sendaParaAlcanzarElObjetivo := true, sendaParaAlcanzarElObjetivoDeDeuda := false,
      analisisDeLaDinamicaDeLaDeuda := false }
    .deficitEstructuralDelArt11_3 := by decide

/-- Sin la senda del objetivo de estabilidad el plan del art. 11.3 no cumple el art. 22.1. -/
example : ¬ planDeReequilibrioCompleto
    { causasDelIncumplimiento := true, previsionesTendenciales := true,
      medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
      analisisDeSensibilidad := true, cubreElAnioEnCursoYElSiguiente := true,
      sendaParaAlcanzarElObjetivo := false, sendaParaAlcanzarElObjetivoDeDeuda := true,
      analisisDeLaDinamicaDeLaDeuda := true }
    .deficitEstructuralDelArt11_3 := by decide

/-- Un plan motivado por el art. 13.3 es completo con la senda del objetivo de deuda y el análisis de su
dinámica. -/
example : planDeReequilibrioCompleto
    { causasDelIncumplimiento := true, previsionesTendenciales := true,
      medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
      analisisDeSensibilidad := true, cubreElAnioEnCursoYElSiguiente := true,
      sendaParaAlcanzarElObjetivo := false, sendaParaAlcanzarElObjetivoDeDeuda := true,
      analisisDeLaDinamicaDeLaDeuda := true }
    .limiteDeDeudaDelArt13_3 := by decide

/-- Sin análisis de la dinámica de la deuda no cumple el art. 22.2.b). -/
example : ¬ planDeReequilibrioCompleto
    { causasDelIncumplimiento := true, previsionesTendenciales := true,
      medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
      analisisDeSensibilidad := true, cubreElAnioEnCursoYElSiguiente := true,
      sendaParaAlcanzarElObjetivo := true, sendaParaAlcanzarElObjetivoDeDeuda := true,
      analisisDeLaDinamicaDeLaDeuda := false }
    .limiteDeDeudaDelArt13_3 := by decide

/-- Faltando el contenido mínimo del art. 21.2 el plan no es completo en ninguno de los dos supuestos. -/
example : ¬ planDeReequilibrioCompleto
    { causasDelIncumplimiento := true, previsionesTendenciales := true,
      medidasCuantificadasYCalendario := true, previsionesDeVariablesYSupuestos := true,
      analisisDeSensibilidad := false, cubreElAnioEnCursoYElSiguiente := true,
      sendaParaAlcanzarElObjetivo := true, sendaParaAlcanzarElObjetivoDeDeuda := true,
      analisisDeLaDinamicaDeLaDeuda := true }
    .deficitEstructuralDelArt11_3 := by decide

/-- [LOEPSF 23.1] Plazos de tramitación de los planes: presentación en el plazo máximo de un mes desde
que se constata el incumplimiento, aprobación en el máximo de dos meses desde la presentación y puesta
en marcha que no exceda de tres meses desde la constatación. -/
structure PlazosDeLosPlanes where
  /-- Días que tarda el informe de la Autoridad Independiente de Responsabilidad Fiscal, que no se
  computan en el plazo de presentación. -/
  diasDelInformeDeLaAIReF : Nat
  /-- Plazo de presentación. -/
  plazoDePresentacion : Nat := diasPorMes
  /-- Plazo de aprobación. -/
  plazoDeAprobacion : Nat := 2 * diasPorMes
  /-- Plazo de puesta en marcha. -/
  plazoDePuestaEnMarcha : Nat := 3 * diasPorMes

/-- [LOEPSF 23.1] Plazos con el efecto del informe de la Autoridad Independiente de Responsabilidad
Fiscal: el tiempo transcurrido hasta su emisión no se computa en el plazo de un mes. -/
def plazosDeLosPlanes (diasDelInforme : Nat) : PlazosDeLosPlanes :=
  { diasDelInformeDeLaAIReF := diasDelInforme
    plazoDePresentacion := diasPorMes + diasDelInforme }

/-- El plazo de aprobación (dos meses) cabe dentro del de puesta en marcha (tres meses). -/
theorem laAprobacionCabeEnLaPuestaEnMarcha (dias : Nat) :
    (plazosDeLosPlanes dias).plazoDeAprobacion ≤
      (plazosDeLosPlanes dias).plazoDePuestaEnMarcha := by
  unfold plazosDeLosPlanes
  exact Nat.mul_le_mul_right diasPorMes (by decide : 2 ≤ 3)

/-- El informe de la Autoridad Independiente de Responsabilidad Fiscal amplía el plazo de presentación
en los días que tarde. -/
theorem elInformeDeLaAIReFAmpliaElPlazoDePresentacion (dias : Nat) :
    (plazosDeLosPlanes 0).plazoDePresentacion ≤
      (plazosDeLosPlanes dias).plazoDePresentacion := by
  unfold plazosDeLosPlanes
  exact Nat.add_le_add_left (Nat.zero_le dias) diasPorMes

example : (plazosDeLosPlanes 0).plazoDePresentacion = 30 := by decide
example : (plazosDeLosPlanes 0).plazoDeAprobacion = 60 := by decide
example : (plazosDeLosPlanes 0).plazoDePuestaEnMarcha = 90 := by decide
example : (plazosDeLosPlanes 20).plazoDePresentacion = 50 := by decide

/-- [LOEPSF 23.4] Los planes de las Corporaciones Locales han de estar aprobados por el Pleno y se remiten
al Ministerio para su aprobación definitiva y seguimiento, salvo que la Comunidad Autónoma tenga
atribuida la tutela financiera, en cuyo caso se remiten a ella. -/
structure TramitacionDelPlanLocal where
  /-- El plan está aprobado por el Pleno de la Corporación. -/
  aprobadoPorElPleno : Bool
  /-- Se remite al Ministerio de Hacienda y Administraciones Públicas. -/
  remitidoAlMinisterio : Bool
  /-- La Comunidad Autónoma tiene atribuida la tutela financiera. -/
  laComunidadTieneLaTutelaFinanciera : Bool

/-- [LOEPSF 23.4] La tramitación es conforme si el Pleno aprueba el plan y se remite a quien tiene la
tutela financiera. -/
def tramitacionDelPlanLocalConforme (t : TramitacionDelPlanLocal) : Prop :=
  t.aprobadoPorElPleno = true ∧
  (if t.laComunidadTieneLaTutelaFinanciera then True else t.remitidoAlMinisterio = true)

instance (t : TramitacionDelPlanLocal) : Decidable (tramitacionDelPlanLocalConforme t) := by
  unfold tramitacionDelPlanLocalConforme
  split <;> infer_instance

/-- Sin tutela financiera autonómica, el plan ha de remitirse al Ministerio. -/
example : ¬ tramitacionDelPlanLocalConforme
    { aprobadoPorElPleno := true, remitidoAlMinisterio := false,
      laComunidadTieneLaTutelaFinanciera := false } := by decide

/-- Con tutela financiera autonómica no hace falta remitirlo al Ministerio. -/
example : tramitacionDelPlanLocalConforme
    { aprobadoPorElPleno := true, remitidoAlMinisterio := false,
      laComunidadTieneLaTutelaFinanciera := true } := by decide

/-- [LOEPSF 23.5] El Ministerio de Hacienda y Administraciones Públicas da publicidad a los planes
económico-financieros, a los planes de reequilibrio y a la adopción efectiva de las medidas aprobadas,
con seguimiento del impacto efectivamente observado. -/
def publicidadDeLosPlanes (planesPublicados impactoObservado : Bool) : Prop :=
  planesPublicados = true ∧ impactoObservado = true

instance (a b : Bool) : Decidable (publicidadDeLosPlanes a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : publicidadDeLosPlanes true true := by decide
example : ¬ publicidadDeLosPlanes true false := by decide

/-- [LOEPSF 24.1, 24.4] Periodicidad de los informes de seguimiento: trimestral para la Administración
central, las Comunidades Autónomas y la Seguridad Social, y semestral para las Corporaciones Locales. -/
def periodicidadDelInformeDeSeguimiento : Subsector → Nat
  | .administracionCentral => 4
  | .comunidadesAutonomas => 4
  | .corporacionesLocales => 2
  | .seguridadSocial => 4

example : periodicidadDelInformeDeSeguimiento .corporacionesLocales = 2 := rfl
example : periodicidadDelInformeDeSeguimiento .comunidadesAutonomas = 4 := rfl

/-- [LOEPSF 24.2] El informe de seguimiento se remite al Consejo de Política Fiscal y Financiera y a la
Comisión Nacional de Administración Local en sus ámbitos respectivos. -/
def seRemiteElInformeDeSeguimiento (alCPFF alCNAL : Bool) : Prop :=
  alCPFF = true ∧ alCNAL = true

instance (a b : Bool) : Decidable (seRemiteElInformeDeSeguimiento a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : seRemiteElInformeDeSeguimiento true true := by decide
example : ¬ seRemiteElInformeDeSeguimiento true false := by decide

/-- [LOEPSF 24.5] Los informes de seguimiento se publican para general conocimiento. -/
def sePublicaElInformeDeSeguimiento (publicado : Bool) : Prop := publicado = true

instance (b : Bool) : Decidable (sePublicaElInformeDeSeguimiento b) :=
  inferInstanceAs (Decidable (_ = _))

example : sePublicaElInformeDeSeguimiento true := by decide
example : ¬ sePublicaElInformeDeSeguimiento false := by decide

/-- [LOEPSF 24.3] Si en el informe del trimestre siguiente persiste la desviación, se aplican las
medidas coercitivas del art. 25. -/
def procedeElArt25PorPersistencia (desviacion : Bool) (persisteEnElTrimestreSiguiente : Bool) : Prop :=
  desviacion = true ∧ persisteEnElTrimestreSiguiente = true

instance (a b : Bool) : Decidable (procedeElArt25PorPersistencia a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : procedeElArt25PorPersistencia true true := by decide
example : ¬ procedeElArt25PorPersistencia true false := by decide

/-! ## Medidas coercitivas (arts. 25 y 26) -/

/-- [LOEPSF 25.1] Hechos que desencadenan las medidas coercitivas. -/
structure HechosCoercitivos where
  /-- Falta de presentación del plan económico-financiero o del plan de reequilibrio. -/
  faltaDePresentacionDelPlan : Bool
  /-- Falta de aprobación del plan. -/
  faltaDeAprobacionDelPlan : Bool
  /-- Incumplimiento del plan. -/
  incumplimientoDelPlan : Bool
  /-- El periodo medio de pago supera en más de treinta días el plazo máximo durante dos meses
  consecutivos. -/
  periodoMedioDePagoExcesivo : Bool

/-- [LOEPSF 25.1] Basta uno de los cuatro hechos para que la Administración haya de aprobar la no
disponibilidad de créditos y, en su caso, constituir el depósito. -/
def procedeLaMedidaCoercitiva (h : HechosCoercitivos) : Prop :=
  h.faltaDePresentacionDelPlan = true ∨ h.faltaDeAprobacionDelPlan = true ∨
  h.incumplimientoDelPlan = true ∨ h.periodoMedioDePagoExcesivo = true

instance (h : HechosCoercitivos) : Decidable (procedeLaMedidaCoercitiva h) :=
  inferInstanceAs (Decidable (_ ∨ _))

example : procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := false, faltaDeAprobacionDelPlan := false,
      incumplimientoDelPlan := true, periodoMedioDePagoExcesivo := false } := by decide

example : ¬ procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := false, faltaDeAprobacionDelPlan := false,
      incumplimientoDelPlan := false, periodoMedioDePagoExcesivo := false } := by decide

/-- [LOEPSF 25.1.a)] Plazo de quince días desde el incumplimiento para aprobar la no disponibilidad de
créditos y efectuar la retención. -/
def plazoDeNoDisponibilidad : Nat := 15

/-- [LOEPSF 25.1.b)] Depósito con intereses en el Banco de España equivalente al 0,2 por ciento del PIB
nominal (20 puntos básicos). -/
def importeDelDeposito (pibNominal : Centimos) : Centimos := aplicarPuntosBasicos pibNominal 20

/-- [LOEPSF DF6] En el caso de las entidades locales el depósito del art. 25.1 es el 2,8 por ciento de
sus ingresos no financieros (280 puntos básicos). -/
def importeDelDepositoDeUnaEntidadLocal (ingresosNoFinancieros : Centimos) : Centimos :=
  aplicarPuntosBasicos ingresosNoFinancieros 280

/-- El 0,2 por ciento de un PIB de un billón de euros son 2.000 millones. -/
example : importeDelDeposito (euros 1000000000000) = euros 2000000000 := by decide

/-- El 2,8 por ciento de 1.000 millones de ingresos no financieros son 28 millones: la base de la entidad
local no es el PIB. -/
example : importeDelDepositoDeUnaEntidadLocal (euros 1000000000) = euros 28000000 := by decide

/-- El depósito devenga intereses mientras no transcurra el primer plazo de tres meses. -/
def devengaIntereses (diasDesdeLaConstitucion : Nat) : Prop :=
  diasDesdeLaConstitucion < 3 * diasPorMes

instance (d : Nat) : Decidable (devengaIntereses d) := inferInstanceAs (Decidable (_ < _))

/-- Transcurridos tres meses sin presentar o aprobar el plan, el depósito no devenga intereses. -/
theorem elDepositoNoDevengaInteresesPasadoElPrimerPlazo (dias : Nat)
    (h : 3 * diasPorMes ≤ dias) : ¬ devengaIntereses dias := by
  unfold devengaIntereses diasPorMes at *
  omega

/-- [LOEPSF 25.1.b)] Transcurrido un nuevo plazo de tres meses persistiendo el incumplimiento, el
depósito puede convertirse en multa coercitiva. -/
def seConvierteEnMultaCoercitiva (diasDesdeLaConstitucion : Nat) : Prop :=
  6 * diasPorMes ≤ diasDesdeLaConstitucion

instance (d : Nat) : Decidable (seConvierteEnMultaCoercitiva d) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Si el depósito puede convertirse en multa coercitiva ya han pasado los dos plazos de tres meses y,
por tanto, tampoco devenga intereses. -/
theorem laMultaCoercitivaLlegaSinIntereses {dias : Nat}
    (h : seConvierteEnMultaCoercitiva dias) : ¬ devengaIntereses dias := by
  unfold seConvierteEnMultaCoercitiva at h
  unfold devengaIntereses diasPorMes at *
  omega

example : devengaIntereses 89 := by decide
example : ¬ devengaIntereses 90 := by decide
example : seConvierteEnMultaCoercitiva 180 := by decide
example : ¬ seConvierteEnMultaCoercitiva 179 := by decide

/-- [LOEPSF 25.1.a)] Cuando resulte necesario para cumplir los compromisos de consolidación fiscal con la
Unión Europea, las competencias normativas sobre tributos cedidos pasan a ejercerse por el Estado. -/
def elEstadoEjerceLasCompetenciasNormativas (necesarioParaLosCompromisosEuropeos : Bool) : Prop :=
  necesarioParaLosCompromisosEuropeos = true

instance (b : Bool) : Decidable (elEstadoEjerceLasCompetenciasNormativas b) :=
  inferInstanceAs (Decidable (_ = _))

example : elEstadoEjerceLasCompetenciasNormativas true := by decide
example : ¬ elEstadoEjerceLasCompetenciasNormativas false := by decide

/-- [LOEPSF 25.2] Comisión de expertos: propone medidas, sus conclusiones se hacen públicas en una
semana y las medidas son de obligado cumplimiento. -/
structure ComisionDeExpertos where
  /-- Días que tarda en presentar sus conclusiones. -/
  diasParaPresentarConclusiones : Nat
  /-- Las conclusiones se hacen públicas. -/
  conclusionesPublicadas : Bool

/-- [LOEPSF 25.2] La comisión presenta sus conclusiones en el plazo de una semana y las publica. -/
def comisionDeExpertosConforme (c : ComisionDeExpertos) : Prop :=
  c.diasParaPresentarConclusiones ≤ 7 ∧ c.conclusionesPublicadas = true

instance (c : ComisionDeExpertos) : Decidable (comisionDeExpertosConforme c) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : comisionDeExpertosConforme
    { diasParaPresentarConclusiones := 7, conclusionesPublicadas := true } := by decide
example : ¬ comisionDeExpertosConforme
    { diasParaPresentarConclusiones := 8, conclusionesPublicadas := true } := by decide

/-- [LOEPSF 26.1] Ejecución forzosa frente a una Comunidad Autónoma: requerimiento al Presidente y, si
no se atiende, acuerdo del Gobierno con la aprobación por mayoría absoluta del Senado, de conformidad
con el art. 155 de la Constitución. -/
structure EjecucionForzosa where
  /-- Se ha requerido al Presidente de la Comunidad Autónoma. -/
  requerimientoAlPresidente : Bool
  /-- Votación del Senado que aprueba las medidas. -/
  votacionDelSenado : Votacion

/-- [LOEPSF 26.1] Procede la ejecución forzosa con el requerimiento previo y la mayoría absoluta del
Senado. -/
def procedeLaEjecucionForzosa (e : EjecucionForzosa) : Prop :=
  e.requerimientoAlPresidente = true ∧ Mayoria.absoluta.Alcanza e.votacionDelSenado

instance (e : EjecucionForzosa) : Decidable (procedeLaEjecucionForzosa e) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un Senado de 265 miembros con 133 votos a favor alcanza la mayoría absoluta. -/
example : procedeLaEjecucionForzosa
    { requerimientoAlPresidente := true,
      votacionDelSenado := { miembros := 265, aFavor := 133, enContra := 132 } } := by decide

/-- Con 132 votos a favor no la alcanza y no hay ejecución forzosa. -/
example : ¬ procedeLaEjecucionForzosa
    { requerimientoAlPresidente := true,
      votacionDelSenado := { miembros := 265, aFavor := 132, enContra := 133 } } := by decide

/-- Sin requerimiento previo al Presidente tampoco. -/
example : ¬ procedeLaEjecucionForzosa
    { requerimientoAlPresidente := false,
      votacionDelSenado := { miembros := 265, aFavor := 200, enContra := 65 } } := by decide

theorem laEjecucionForzosaExigeMayoriaAbsolutaDelSenado {e : EjecucionForzosa}
    (h : procedeLaEjecucionForzosa e) : Mayoria.absoluta.Alcanza e.votacionDelSenado := h.2

/-- [LOEPSF 26.2] Frente a una Corporación Local basta el requerimiento al Presidente: no hay mayoría
absoluta del Senado. -/
def procedeLaEjecucionForzosaLocal (requerimientoAlPresidente : Bool) : Prop :=
  requerimientoAlPresidente = true

instance (b : Bool) : Decidable (procedeLaEjecucionForzosaLocal b) :=
  inferInstanceAs (Decidable (_ = _))

example : procedeLaEjecucionForzosaLocal true := by decide
example : ¬ procedeLaEjecucionForzosaLocal false := by decide

/-- [LOEPSF 26.3] La persistencia en el incumplimiento puede considerarse gestión gravemente dañosa para
los intereses generales y permitir la disolución de los órganos de la Corporación Local. -/
structure DisolucionDeLosOrganos where
  /-- Persiste el incumplimiento de las obligaciones del art. 26.2. -/
  incumplimientoPersistente : Bool
  /-- Se califica como gestión gravemente dañosa para los intereses generales. -/
  gestionGravementeDanosa : Bool

/-- [LOEPSF 26.3] Procede la disolución con la persistencia del incumplimiento y la calificación de
gestión gravemente dañosa. -/
def puedeAcordarseLaDisolucion (d : DisolucionDeLosOrganos) : Prop :=
  d.incumplimientoPersistente = true ∧ d.gestionGravementeDanosa = true

instance (d : DisolucionDeLosOrganos) : Decidable (puedeAcordarseLaDisolucion d) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : puedeAcordarseLaDisolucion
    { incumplimientoPersistente := true, gestionGravementeDanosa := true } := by decide
example : ¬ puedeAcordarseLaDisolucion
    { incumplimientoPersistente := true, gestionGravementeDanosa := false } := by decide

/-! ## Transparencia (arts. 27 y 28) -/

/-- [LOEPSF 27] Deberes de transparencia de una Administración Pública. -/
structure DeberesDeTransparencia where
  /-- [LOEPSF 27.1] Los Presupuestos se acompañan de la información que relaciona el saldo presupuestario
  con la capacidad o necesidad de financiación del Sistema Europeo de Cuentas. -/
  conciliacionConElSistemaEuropeoDeCuentas : Bool
  /-- [LOEPSF 27.2] Se remiten las líneas fundamentales de los Presupuestos. -/
  lineasFundamentalesRemitidas : Bool
  /-- [LOEPSF 27.2] Fecha de remisión de esa información. -/
  fechaDeRemision : Fecha
  /-- [LOEPSF 27.3] Se atienden los requerimientos de información del Ministerio. -/
  atiendeLosRequerimientosDeInformacion : Bool
  /-- [LOEPSF 27.6] Se publica el periodo medio de pago a los proveedores. -/
  periodoMedioDePagoPublicado : Bool

/-- [LOEPSF 27.1 a 27.6] Cumplimiento de los deberes de transparencia, con la remisión de las líneas
fundamentales antes del 1 de octubre. -/
def cumpleLosDeberesDeTransparencia (d : DeberesDeTransparencia) : Prop :=
  d.conciliacionConElSistemaEuropeoDeCuentas = true ∧ d.lineasFundamentalesRemitidas = true ∧
  d.fechaDeRemision.antesDe { mes := 10, dia := 1 } ∧
  d.atiendeLosRequerimientosDeInformacion = true ∧ d.periodoMedioDePagoPublicado = true

instance (d : DeberesDeTransparencia) : Decidable (cumpleLosDeberesDeTransparencia d) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Una Administración que remite sus líneas fundamentales el 30 de septiembre y publica su periodo medio
de pago cumple los deberes de transparencia. -/
example : cumpleLosDeberesDeTransparencia
    { conciliacionConElSistemaEuropeoDeCuentas := true, lineasFundamentalesRemitidas := true,
      fechaDeRemision := { mes := 9, dia := 30 }, atiendeLosRequerimientosDeInformacion := true,
      periodoMedioDePagoPublicado := true } := by decide

/-- Remitirlas el 1 de octubre es tarde. -/
example : ¬ cumpleLosDeberesDeTransparencia
    { conciliacionConElSistemaEuropeoDeCuentas := true, lineasFundamentalesRemitidas := true,
      fechaDeRemision := { mes := 10, dia := 1 }, atiendeLosRequerimientosDeInformacion := true,
      periodoMedioDePagoPublicado := true } := by decide

/-- [LOEPSF 27.7] El incumplimiento de las obligaciones de transparencia puede llevar aparejada la
imposición de las medidas previstas en el art. 20. -/
def elIncumplimientoDeTransparenciaAplicaLasMedidasDelArt20 (incumplimiento : Bool) : Prop :=
  incumplimiento = true

instance (b : Bool) : Decidable (elIncumplimientoDeTransparenciaAplicaLasMedidasDelArt20 b) :=
  inferInstanceAs (Decidable (_ = _))

example : elIncumplimientoDeTransparenciaAplicaLasMedidasDelArt20 true := by decide
example : ¬ elIncumplimientoDeTransparenciaAplicaLasMedidasDelArt20 false := by decide

/-- [LOEPSF 28] Central de información del Ministerio de Hacienda y Administraciones Públicas. -/
structure CentralDeInformacion where
  /-- Tiene carácter público. -/
  caracterPublico : Bool
  /-- Recibe los datos de bancos, cajas de ahorros y demás entidades financieras. -/
  recibeDatosDeLasEntidadesFinancieras : Bool
  /-- El Banco de España colabora suministrando la información de las operaciones de crédito. -/
  colaboracionDelBancoDeEspana : Bool
  /-- La información está a disposición del Consejo de Política Fiscal y Financiera y de la Comisión
  Nacional de Administración Local. -/
  aDisposicionDeLosOrganosDeCoordinacion : Bool

/-- [LOEPSF 28.1 a 28.4] La central de información es conforme si es pública, recibe los datos de las
entidades financieras, cuenta con la colaboración del Banco de España y está a disposición de los
órganos de coordinación. -/
def centralDeInformacionConforme (c : CentralDeInformacion) : Prop :=
  c.caracterPublico = true ∧ c.recibeDatosDeLasEntidadesFinancieras = true ∧
  c.colaboracionDelBancoDeEspana = true ∧ c.aDisposicionDeLosOrganosDeCoordinacion = true

instance (c : CentralDeInformacion) : Decidable (centralDeInformacionConforme c) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : centralDeInformacionConforme
    { caracterPublico := true, recibeDatosDeLasEntidadesFinancieras := true,
      colaboracionDelBancoDeEspana := true, aDisposicionDeLosOrganosDeCoordinacion := true } := by
  decide

/-- Una central de información que no es pública incumple el art. 28.1. -/
example : ¬ centralDeInformacionConforme
    { caracterPublico := false, recibeDatosDeLasEntidadesFinancieras := true,
      colaboracionDelBancoDeEspana := true, aDisposicionDeLosOrganosDeCoordinacion := true } := by
  decide

/-! ## Gestión presupuestaria (arts. 29 a 32) -/

/-- [LOEPSF 29.2] Plan presupuestario a medio plazo, con un periodo mínimo de tres años. -/
structure PlanPresupuestarioAMedioPlazo where
  /-- [LOEPSF 29.1] Se incluye en el Programa de Estabilidad. -/
  incluidoEnElProgramaDeEstabilidad : Bool
  /-- Años que abarca el plan. -/
  aniosDelPeriodo : Nat
  /-- a) Objetivos de estabilidad, de deuda y regla de gasto. -/
  incluyeLosObjetivosYLaReglaDeGasto : Bool
  /-- b) Proyecciones de las principales partidas de ingresos y gastos. -/
  proyeccionesDeIngresosYGastos : Bool
  /-- c) Supuestos en que se basan las proyecciones. -/
  supuestosDeLasProyecciones : Bool
  /-- d) Evaluación de la sostenibilidad a largo plazo de las finanzas públicas. -/
  evaluacionDeLaSostenibilidadALargoPlazo : Bool
  /-- [LOEPSF 29.4] Toda modificación o desviación se explica. -/
  explicaLasModificacionesYDesviaciones : Bool

/-- [LOEPSF 29.1 a 29.4] El plan presupuestario a medio plazo es completo si está en el Programa de
Estabilidad, abarca al menos tres años, contiene las letras a) a d) y explica sus modificaciones. -/
def planPresupuestarioCompleto (p : PlanPresupuestarioAMedioPlazo) : Prop :=
  p.incluidoEnElProgramaDeEstabilidad = true ∧ 3 ≤ p.aniosDelPeriodo ∧
  p.incluyeLosObjetivosYLaReglaDeGasto = true ∧ p.proyeccionesDeIngresosYGastos = true ∧
  p.supuestosDeLasProyecciones = true ∧ p.evaluacionDeLaSostenibilidadALargoPlazo = true ∧
  p.explicaLasModificacionesYDesviaciones = true

instance (p : PlanPresupuestarioAMedioPlazo) : Decidable (planPresupuestarioCompleto p) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Un plan de tres años con todo el contenido es completo. -/
example : planPresupuestarioCompleto
    { incluidoEnElProgramaDeEstabilidad := true, aniosDelPeriodo := 3,
      incluyeLosObjetivosYLaReglaDeGasto := true, proyeccionesDeIngresosYGastos := true,
      supuestosDeLasProyecciones := true, evaluacionDeLaSostenibilidadALargoPlazo := true,
      explicaLasModificacionesYDesviaciones := true } := by decide

/-- Un plan de dos años no cumple el periodo mínimo del art. 29.2. -/
example : ¬ planPresupuestarioCompleto
    { incluidoEnElProgramaDeEstabilidad := true, aniosDelPeriodo := 2,
      incluyeLosObjetivosYLaReglaDeGasto := true, proyeccionesDeIngresosYGastos := true,
      supuestosDeLasProyecciones := true, evaluacionDeLaSostenibilidadALargoPlazo := true,
      explicaLasModificacionesYDesviaciones := true } := by decide

/-- [LOEPSF 29.3] Las proyecciones del plan presupuestario a medio plazo se basan en previsiones
macroeconómicas y presupuestarias elaboradas conforme a las metodologías y procedimientos del proceso
presupuestario anual. -/
def proyeccionesConformeAlProcesoAnual (conforme : Bool) : Prop := conforme = true

instance (b : Bool) : Decidable (proyeccionesConformeAlProcesoAnual b) :=
  inferInstanceAs (Decidable (_ = _))

example : proyeccionesConformeAlProcesoAnual true := by decide
example : ¬ proyeccionesConformeAlProcesoAnual false := by decide

/-- [LOEPSF 30.1] Límite máximo de gasto no financiero (techo de gasto) de cada Administración, que
excluye las transferencias vinculadas a los sistemas de financiación. -/
structure LimiteDeGastoNoFinanciero where
  /-- Gasto no financiero total antes de la exclusión. -/
  gastoNoFinancieroTotal : Centimos
  /-- Transferencias vinculadas a los sistemas de financiación de Comunidades Autónomas y Corporaciones
  Locales. -/
  transferenciasDeLosSistemasDeFinanciacion : Centimos
  /-- Es coherente con el objetivo de estabilidad y con la regla de gasto. -/
  coherenteConElObjetivoYLaReglaDeGasto : Bool

/-- [LOEPSF 30.1] Techo de asignación de recursos: el gasto no financiero excluidas las transferencias
vinculadas a los sistemas de financiación. -/
def techoDeGasto (l : LimiteDeGastoNoFinanciero) : Centimos :=
  l.gastoNoFinancieroTotal - l.transferenciasDeLosSistemasDeFinanciacion

/-- [LOEPSF 30.1] El techo de gasto excluye las transferencias de los sistemas de financiación. -/
theorem elTechoDeGastoExcluyeLasTransferencias (l : LimiteDeGastoNoFinanciero)
    (h : l.transferenciasDeLosSistemasDeFinanciacion ≤ l.gastoNoFinancieroTotal) :
    techoDeGasto l + l.transferenciasDeLosSistemasDeFinanciacion = l.gastoNoFinancieroTotal := by
  unfold techoDeGasto
  exact Nat.sub_add_cancel h

/-- El techo de gasto nunca supera el gasto no financiero total. -/
theorem elTechoDeGastoNoSuperaElTotal (l : LimiteDeGastoNoFinanciero) :
    techoDeGasto l ≤ l.gastoNoFinancieroTotal := by
  unfold techoDeGasto
  exact Nat.sub_le _ _

/-- [LOEPSF 30.1] El límite ha de ser coherente con el objetivo de estabilidad y la regla de gasto. -/
def limiteDeGastoCoherente (l : LimiteDeGastoNoFinanciero) : Prop :=
  l.coherenteConElObjetivoYLaReglaDeGasto = true

instance (l : LimiteDeGastoNoFinanciero) : Decidable (limiteDeGastoCoherente l) :=
  inferInstanceAs (Decidable (_ = _))

/-- Con 100.000 de gasto no financiero y 20.000 de transferencias de financiación, el techo es 80.000. -/
example : techoDeGasto
    { gastoNoFinancieroTotal := euros 100000, transferenciasDeLosSistemasDeFinanciacion := euros 20000,
      coherenteConElObjetivoYLaReglaDeGasto := true } = euros 80000 := by decide

/-- [LOEPSF 30.2, 30.3] Antes del 1 de agosto se informa al Consejo de Política Fiscal y Financiera del
límite del Estado y las Comunidades Autónomas remiten el suyo. -/
def fechaDeInformacionDelLimiteDeGasto : Fecha := { mes := 8, dia := 1 }

/-- [LOEPSF 30.2, 30.3] La información del límite de gasto está en plazo si se remite antes del 1 de
agosto. -/
def limiteDeGastoInformadoEnPlazo (f : Fecha) : Prop := f.antesDe fechaDeInformacionDelLimiteDeGasto

instance (f : Fecha) : Decidable (limiteDeGastoInformadoEnPlazo f) :=
  inferInstanceAs (Decidable (_ < _))

example : limiteDeGastoInformadoEnPlazo { mes := 7, dia := 31 } := by decide
example : ¬ limiteDeGastoInformadoEnPlazo { mes := 8, dia := 1 } := by decide

/-- [LOEPSF 31] Fondo de contingencia: dotación diferenciada de créditos para necesidades no
discrecionales y no previstas. -/
structure FondoDeContingencia where
  /-- Hay una dotación diferenciada de créditos en los Presupuestos. -/
  dotacionDiferenciada : Bool
  /-- Se destina a necesidades de carácter no discrecional y no previstas. -/
  destinoNoDiscrecionalYNoPrevisto : Bool

/-- [LOEPSF 31] El fondo de contingencia es conforme con una dotación diferenciada destinada a
necesidades no discrecionales y no previstas; la cuantía la determina cada Administración. -/
def fondoDeContingenciaConforme (f : FondoDeContingencia) : Prop :=
  f.dotacionDiferenciada = true ∧ f.destinoNoDiscrecionalYNoPrevisto = true

instance (f : FondoDeContingencia) : Decidable (fondoDeContingenciaConforme f) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : fondoDeContingenciaConforme
    { dotacionDiferenciada := true, destinoNoDiscrecionalYNoPrevisto := true } := by decide
example : ¬ fondoDeContingenciaConforme
    { dotacionDiferenciada := false, destinoNoDiscrecionalYNoPrevisto := true } := by decide

/-- [LOEPSF 32.1] Reducción del nivel de endeudamiento neto con cargo al superávit, con el límite del
volumen de endeudamiento cuando este sea inferior al superávit. -/
def reduccionDelEndeudamientoNeto (superavit volumenDeEndeudamiento : Centimos) : Centimos :=
  min superavit volumenDeEndeudamiento

/-- [LOEPSF 32.2] El superávit de la Seguridad Social se aplica prioritariamente al Fondo de Reserva. -/
def aportacionAlFondoDeReserva (s : Subsector) (superavit : Centimos) : Centimos :=
  if s = .seguridadSocial then superavit else 0

/-- [LOEPSF 32.1] y [LOEPSF 32.2] Destino del superávit: reducción del endeudamiento neto en el Estado,
las Comunidades Autónomas y las Corporaciones Locales; Fondo de Reserva en la Seguridad Social. -/
def reduccionDeDeudaPorSuperavit (s : Subsector) (superavit volumenDeEndeudamiento : Centimos) :
    Centimos :=
  if s = .seguridadSocial then 0 else reduccionDelEndeudamientoNeto superavit volumenDeEndeudamiento

/-- El superávit tiene un solo destino: o reduce deuda o va al Fondo de Reserva. -/
theorem elSuperavitTieneUnSoloDestino (s : Subsector) (superavit volumen : Centimos) :
    reduccionDeDeudaPorSuperavit s superavit volumen + aportacionAlFondoDeReserva s superavit =
      (if s = .seguridadSocial then superavit else min superavit volumen) := by
  by_cases h : s = .seguridadSocial
  · simp [reduccionDeDeudaPorSuperavit, aportacionAlFondoDeReserva, h]
  · simp [reduccionDeDeudaPorSuperavit, aportacionAlFondoDeReserva, reduccionDelEndeudamientoNeto, h]

/-- La reducción del endeudamiento nunca excede el superávit. -/
theorem laReduccionNoExcedeElSuperavit (superavit volumen : Centimos) :
    reduccionDelEndeudamientoNeto superavit volumen ≤ superavit := by
  unfold reduccionDelEndeudamientoNeto
  exact Nat.min_le_left _ _

/-- Ni excede el volumen de endeudamiento. -/
theorem laReduccionNoExcedeElVolumenDeEndeudamiento (superavit volumen : Centimos) :
    reduccionDelEndeudamientoNeto superavit volumen ≤ volumen := by
  unfold reduccionDelEndeudamientoNeto
  exact Nat.min_le_right _ _

/-- Si el superávit es menor que el volumen de endeudamiento, se aplica íntegro a reducir deuda. -/
theorem elSuperavitMenorQueElEndeudamientoSeAplicaIntegro {superavit volumen : Centimos}
    (h : superavit ≤ volumen) : reduccionDelEndeudamientoNeto superavit volumen = superavit := by
  unfold reduccionDelEndeudamientoNeto
  exact Nat.min_eq_left h

/-- Un superávit de 500 euros con un endeudamiento vivo de un millón se aplica íntegro. -/
example : reduccionDelEndeudamientoNeto (euros 500) (euros 1000000) = euros 500 := by decide

/-- Un superávit de 2.000 euros con 600 de endeudamiento vivo se limita a los 600. -/
example : reduccionDelEndeudamientoNeto (euros 2000) (euros 600) = euros 600 := by decide

/-- El superávit de la Seguridad Social no reduce el endeudamiento: va al Fondo de Reserva. -/
example : reduccionDeDeudaPorSuperavit .seguridadSocial (euros 2000) (euros 600) = 0 := by decide

/-- Y se aplica íntegro al Fondo de Reserva. -/
example : aportacionAlFondoDeReserva .seguridadSocial (euros 2000) = euros 2000 := by decide

/-- [LOEPSF 32.3] Se entiende por superávit la capacidad de financiación según el Sistema Europeo de
Cuentas y por endeudamiento la deuda pública a efectos del procedimiento de déficit excesivo. -/
structure SuperavitYEndeudamiento where
  /-- Capacidad de financiación según el Sistema Europeo de Cuentas. -/
  capacidadDeFinanciacion : Centimos
  /-- Deuda pública a efectos del procedimiento de déficit excesivo. -/
  deudaDelProcedimientoDeDeficitExcesivo : Centimos

/-- [LOEPSF 32.3] El destino del superávit se calcula con las magnitudes del Sistema Europeo de Cuentas. -/
def destinoDelSuperavit (d : SuperavitYEndeudamiento) : Centimos :=
  reduccionDelEndeudamientoNeto d.capacidadDeFinanciacion d.deudaDelProcedimientoDeDeficitExcesivo

example : destinoDelSuperavit
    { capacidadDeFinanciacion := euros 800, deudaDelProcedimientoDeDeficitExcesivo := euros 5000 }
    = euros 800 := by decide

/-! ## Disposiciones adicionales -/

/-- [LOEPSF DA1.2] Condiciones del plan de ajuste que acompaña al acceso a los mecanismos adicionales de
apoyo a la liquidez. -/
structure PlanDeAjuste where
  /-- Se aceptan las condiciones particulares de seguimiento y remisión de información. -/
  aceptaElSeguimientoYLaInformacion : Bool
  /-- Se adoptan medidas de ajuste extraordinarias. -/
  medidasDeAjusteExtraordinarias : Bool
  /-- Se cumple el plan de tesorería y los plazos legales de pago a proveedores. -/
  cumpleLosPlazosDePagoAProveedores : Bool
  /-- Se remite información trimestral. -/
  informacionTrimestral : Bool

/-- [LOEPSF DA1.1 a DA1.4] El plan de ajuste es conforme con la aceptación de condiciones, las medidas
extraordinarias, el cumplimiento de los plazos de pago y la información trimestral. -/
def planDeAjusteConforme (p : PlanDeAjuste) : Prop :=
  p.aceptaElSeguimientoYLaInformacion = true ∧ p.medidasDeAjusteExtraordinarias = true ∧
  p.cumpleLosPlazosDePagoAProveedores = true ∧ p.informacionTrimestral = true

instance (p : PlanDeAjuste) : Decidable (planDeAjusteConforme p) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LOEPSF DA1.5] El incumplimiento del plan de ajuste da lugar a las medidas coercitivas de los arts.
25 y 26. -/
def elIncumplimientoDelPlanDeAjusteAplicaLosArts25y26 (incumplimiento : Bool) : Prop :=
  incumplimiento = true

instance (b : Bool) : Decidable (elIncumplimientoDelPlanDeAjusteAplicaLosArts25y26 b) :=
  inferInstanceAs (Decidable (_ = _))

example : planDeAjusteConforme
    { aceptaElSeguimientoYLaInformacion := true, medidasDeAjusteExtraordinarias := true,
      cumpleLosPlazosDePagoAProveedores := true, informacionTrimestral := true } := by decide

example : ¬ planDeAjusteConforme
    { aceptaElSeguimientoYLaInformacion := true, medidasDeAjusteExtraordinarias := true,
      cumpleLosPlazosDePagoAProveedores := false, informacionTrimestral := true } := by decide

/-- [LOEPSF DA1.7] Transcurrido un mes desde la propuesta del Ministerio sin rechazo justificado, la
Comunidad Autónoma queda automáticamente incluida en el mecanismo adicional de financiación. -/
def inclusionAutomaticaEnElMecanismo (rechazoJustificadoEnElPlazo : Bool) : Prop :=
  rechazoJustificadoEnElPlazo = false

instance (b : Bool) : Decidable (inclusionAutomaticaEnElMecanismo b) :=
  inferInstanceAs (Decidable (_ = _))

/-- [LOEPSF DA1.7] El rechazo solo se justifica acreditando que se puede obtener la liquidez y a un precio
menor que el del mecanismo propuesto. -/
structure JustificacionDelRechazo where
  /-- Se acredita la obtención de liquidez por otra vía. -/
  acreditaLaLiquidez : Bool
  /-- El precio es menor que el del mecanismo propuesto. -/
  precioMenor : Bool

/-- [LOEPSF DA1.7] El rechazo está justificado con las dos acreditaciones. -/
def rechazoJustificado (j : JustificacionDelRechazo) : Prop :=
  j.acreditaLaLiquidez = true ∧ j.precioMenor = true

instance (j : JustificacionDelRechazo) : Decidable (rechazoJustificado j) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LOEPSF DA1.6] Periodicidad, en meses, de la información del plan de ajuste: mensual para las
Comunidades Autónomas; anual para las Corporaciones Locales, salvo las incluidas en el ámbito de los arts.
111 y 135 del texto refundido de la Ley Reguladora de las Haciendas Locales, que la remiten
trimestralmente. -/
def periodicidadDeLaInformacionDelPlanDeAjuste (s : Subsector)
    (enElAmbitoDeLosArticulos111y135 : Bool) : Nat :=
  match s with
  | .administracionCentral => 1
  | .comunidadesAutonomas => 1
  | .corporacionesLocales => if enElAmbitoDeLosArticulos111y135 then 3 else 12
  | .seguridadSocial => 1

/-- [LOEPSF DA1.6] La información es conforme si se remite con la periodicidad del subsector y con informe
del interventor. -/
def informacionDelPlanDeAjusteConforme (s : Subsector) (enElAmbitoDeLosArticulos111y135 : Bool)
    (meses : Nat) (informeDelInterventor : Bool) : Prop :=
  meses = periodicidadDeLaInformacionDelPlanDeAjuste s enElAmbitoDeLosArticulos111y135 ∧
  informeDelInterventor = true

instance (s : Subsector) (b : Bool) (m : Nat) (i : Bool) :
    Decidable (informacionDelPlanDeAjusteConforme s b m i) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : informacionDelPlanDeAjusteConforme .comunidadesAutonomas false 1 true := by decide
example : informacionDelPlanDeAjusteConforme .corporacionesLocales true 3 true := by decide
example : informacionDelPlanDeAjusteConforme .corporacionesLocales false 12 true := by decide
example : ¬ informacionDelPlanDeAjusteConforme .corporacionesLocales true 12 true := by decide

/-- [LOEPSF DA1.8] Si a partir de la aplicación del art. 18.5 las Corporaciones Locales persisten en el
incumplimiento del plazo máximo de pago, el Ministerio puede determinar el acceso obligatorio a los
mecanismos adicionales de financiación vigentes. -/
def accesoObligatorioAlMecanismo (persisteElIncumplimiento : Bool) : Prop :=
  persisteElIncumplimiento = true

instance (b : Bool) : Decidable (accesoObligatorioAlMecanismo b) :=
  inferInstanceAs (Decidable (_ = _))

example : accesoObligatorioAlMecanismo true := by decide
example : ¬ accesoObligatorioAlMecanismo false := by decide

/-- [LOEPSF DA1.9] Las operaciones de crédito con cargo a los mecanismos adicionales cuyas condiciones
financieras hayan sido previamente aprobadas por la Comisión Delegada del Gobierno para Asuntos
Económicos quedan exceptuadas de la autorización preceptiva del Estado. -/
def exentaDeAutorizacion (condicionesAprobadasPorLaComisionDelegada : Bool) : Prop :=
  condicionesAprobadasPorLaComisionDelegada = true

instance (b : Bool) : Decidable (exentaDeAutorizacion b) := inferInstanceAs (Decidable (_ = _))

example : exentaDeAutorizacion true := by decide
example : ¬ exentaDeAutorizacion false := by decide

example : inclusionAutomaticaEnElMecanismo false := by decide
example : ¬ inclusionAutomaticaEnElMecanismo true := by decide
example : ¬ rechazoJustificado { acreditaLaLiquidez := true, precioMenor := false } := by decide

/-- [LOEPSF DA2.2] Compensación o retención de las deudas con las cantidades que el Estado deba
transferir a la Administración responsable: la retención no puede exceder lo que se ha de transferir. -/
def compensacionDeLaResponsabilidad (deuda transferencias : Centimos) : Centimos :=
  min deuda transferencias

/-- [LOEPSF DA2.2] La retención no excede la deuda declarada. -/
theorem laCompensacionNoExcedeLaDeuda (deuda transferencias : Centimos) :
    compensacionDeLaResponsabilidad deuda transferencias ≤ deuda :=
  Nat.min_le_left _ _

/-- [LOEPSF DA2.2] Ni excede las transferencias que se han de hacer. -/
theorem laCompensacionNoExcedeLasTransferencias (deuda transferencias : Centimos) :
    compensacionDeLaResponsabilidad deuda transferencias ≤ transferencias :=
  Nat.min_le_right _ _

/-- Una sanción de un millón compensada con 300.000 de transferencias retiene solo 300.000. -/
example : compensacionDeLaResponsabilidad (euros 1000000) (euros 300000) = euros 300000 := by decide

/-- [LOEPSF DA3.1] Las leyes y disposiciones normativas de las Comunidades Autónomas que vulneren los
principios del art. 135 de la Constitución y de esta ley pueden impugnarse ante el Tribunal
Constitucional. -/
def impugnableAnteElTribunalConstitucional (vulneraElArt135 : Bool) : Prop :=
  vulneraElArt135 = true

instance (b : Bool) : Decidable (impugnableAnteElTribunalConstitucional b) :=
  inferInstanceAs (Decidable (_ = _))

/-- [LOEPSF DA3.2] Si la impugnación de una Ley de Presupuestos suspende su vigencia, se entienden
prorrogados los Presupuestos del ejercicio anterior. -/
def seProrroganLosPresupuestos (suspendidaLaVigencia : Bool) : Prop :=
  suspendidaLaVigencia = true

instance (b : Bool) : Decidable (seProrroganLosPresupuestos b) :=
  inferInstanceAs (Decidable (_ = _))

example : impugnableAnteElTribunalConstitucional true := by decide
example : ¬ impugnableAnteElTribunalConstitucional false := by decide
example : seProrroganLosPresupuestos true := by decide

/-- [LOEPSF DA4.1] Las Administraciones Públicas han de disponer de planes de tesorería que acrediten su
capacidad para atender los vencimientos de deuda financiera, con especial previsión de los pagos de
intereses y capital de la deuda pública. -/
structure PlanDeTesoriaDeVencimientos where
  /-- Acredita la capacidad de atender los vencimientos. -/
  acreditaCapacidadDePago : Bool
  /-- Prevé especialmente los pagos de intereses y capital de la deuda pública. -/
  preveInteresesYCapital : Bool

/-- [LOEPSF DA4.1] Plan de tesorería conforme. -/
def planDeTesoriaDeVencimientosConforme (p : PlanDeTesoriaDeVencimientos) : Prop :=
  p.acreditaCapacidadDePago = true ∧ p.preveInteresesYCapital = true

instance (p : PlanDeTesoriaDeVencimientos) : Decidable (planDeTesoriaDeVencimientosConforme p) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : planDeTesoriaDeVencimientosConforme
    { acreditaCapacidadDePago := true, preveInteresesYCapital := true } := by decide

/-- [LOEPSF DA4.2] La situación de riesgo de incumplimiento de los vencimientos de deuda financiera se
considera que atenta gravemente al interés general y se procede conforme al art. 26. -/
def elRiesgoDeImpagoAtenetaAlInteresGeneral (riesgoApreciado : Bool) : Prop :=
  riesgoApreciado = true

instance (b : Bool) : Decidable (elRiesgoDeImpagoAtenetaAlInteresGeneral b) :=
  inferInstanceAs (Decidable (_ = _))

example : elRiesgoDeImpagoAtenetaAlInteresGeneral true := by decide

/-- [LOEPSF DA6.1] Requisitos y magnitudes del destino del superávit de las Corporaciones Locales. -/
structure SuperavitLocal where
  /-- a) Se cumplen o no se superan los límites de endeudamiento de la legislación de haciendas
  locales. -/
  cumpleLosLimitesDeEndeudamiento : Bool
  /-- b) Superávit en términos de contabilidad nacional del ejercicio anterior. -/
  superavitEnContabilidadNacional : Centimos
  /-- b) Remanente de tesorería positivo para gastos generales. -/
  remanenteDeTesoreriaParaGastosGenerales : Centimos
  /-- Obligaciones pendientes de aplicar a presupuesto al cierre del ejercicio anterior. -/
  obligacionesPendientesDeAplicarAPresupuesto : Centimos
  /-- Resto de obligaciones pendientes de pago con proveedores. -/
  obligacionesPendientesDePagoAProveedores : Centimos

/-- [LOEPSF DA6.1] Concurren las dos circunstancias: se cumplen los límites de endeudamiento y hay
superávit en contabilidad nacional y remanente de tesorería positivo. -/
def concurrenLasCircunstanciasDeLaDA6 (l : SuperavitLocal) : Prop :=
  l.cumpleLosLimitesDeEndeudamiento = true ∧ 0 < l.superavitEnContabilidadNacional ∧
  0 < l.remanenteDeTesoreriaParaGastosGenerales

instance (l : SuperavitLocal) : Decidable (concurrenLasCircunstanciasDeLaDA6 l) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LOEPSF DA6.2.a)] Importe aplicable: el superávit en contabilidad nacional o, si fuera menor, el
remanente de tesorería para gastos generales. -/
def importeAplicable (l : SuperavitLocal) : Centimos :=
  min l.superavitEnContabilidadNacional l.remanenteDeTesoreriaParaGastosGenerales

/-- [LOEPSF DA6.2.a)] Saldo que queda tras atender las obligaciones pendientes de aplicar a presupuesto y
el resto de obligaciones pendientes de pago con proveedores. -/
def saldoTrasAtenderLasObligaciones (l : SuperavitLocal) : Centimos :=
  importeAplicable l - l.obligacionesPendientesDeAplicarAPresupuesto -
    l.obligacionesPendientesDePagoAProveedores

/-- [LOEPSF DA6.2.c)] El saldo positivo puede destinarse a financiar inversiones financieramente
sostenibles, siempre que el periodo medio de pago no supere el plazo máximo de la normativa sobre
morosidad. -/
def puedeFinanciarInversiones (l : SuperavitLocal) (pmp : Nat)
    (plazo : Nat := plazoMaximoMorosidad) : Prop :=
  0 < saldoTrasAtenderLasObligaciones l ∧ pmp ≤ plazo

instance (l : SuperavitLocal) (pmp : Nat) (plazo : Nat) :
    Decidable (puedeFinanciarInversiones l pmp plazo) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Superávit de 10.000 y remanente de 8.000: el importe aplicable es 8.000 y, atendidas 3.000 de
obligaciones, quedan 5.000. -/
example : saldoTrasAtenderLasObligaciones
    { cumpleLosLimitesDeEndeudamiento := true, superavitEnContabilidadNacional := euros 10000,
      remanenteDeTesoreriaParaGastosGenerales := euros 8000,
      obligacionesPendientesDeAplicarAPresupuesto := euros 2000,
      obligacionesPendientesDePagoAProveedores := euros 1000 } = euros 5000 := by decide

/-- Con un periodo medio de pago de 31 días no puede financiar inversiones, aunque el saldo sea positivo. -/
example : ¬ puedeFinanciarInversiones
    { cumpleLosLimitesDeEndeudamiento := true, superavitEnContabilidadNacional := euros 10000,
      remanenteDeTesoreriaParaGastosGenerales := euros 8000,
      obligacionesPendientesDeAplicarAPresupuesto := euros 2000,
      obligacionesPendientesDePagoAProveedores := euros 1000 } 31 := by decide

/-- [LOEPSF DA6.2.b)] Amortización mínima que ha de destinarse, antes de financiar inversiones, para que la
Corporación Local no incurra en déficit en términos de contabilidad nacional. -/
def amortizacionMinimaParaNoIncurrirEnDeficit (saldo deficitPrevisto : Centimos) : Centimos :=
  min saldo deficitPrevisto

/-- [LOEPSF DA6.2.b)] La amortización mínima no excede el saldo disponible. -/
theorem laAmortizacionMinimaNoExcedeElSaldo (saldo deficit : Centimos) :
    amortizacionMinimaParaNoIncurrirEnDeficit saldo deficit ≤ saldo :=
  Nat.min_le_left _ _

/-- [LOEPSF DA6.2.b)] Sin déficit previsto no hay amortización mínima. -/
theorem sinDeficitPrevistoNoHayAmortizacionMinima (saldo : Centimos) :
    amortizacionMinimaParaNoIncurrirEnDeficit saldo 0 = 0 := by
  unfold amortizacionMinimaParaNoIncurrirEnDeficit
  exact Nat.min_zero saldo

example : amortizacionMinimaParaNoIncurrirEnDeficit (euros 5000) (euros 1200) = euros 1200 := by decide

/-- [LOEPSF DA6.3] Excepcionalmente, las Corporaciones Locales que cumplan en 2013 respecto de la
liquidación de 2012 y en 2014 pueden aplicar en 2014 el superávit o el remanente de 2012 conforme a las
reglas de la disposición, si lo acuerda su órgano de gobierno. -/
def puedeAplicarseElSuperavitDeEjerciciosAnteriores (cumpleLosRequisitos
    acuerdoDelOrganoDeGobierno : Bool) : Prop :=
  cumpleLosRequisitos = true ∧ acuerdoDelOrganoDeGobierno = true

instance (a b : Bool) : Decidable (puedeAplicarseElSuperavitDeEjerciciosAnteriores a b) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : puedeAplicarseElSuperavitDeEjerciciosAnteriores true true := by decide
example : ¬ puedeAplicarseElSuperavitDeEjerciciosAnteriores true false := by decide

/-- [LOEPSF DA6.4] El gasto realizado conforme a la DA6 se detrae del gasto computable: no se considera
gasto computable a efectos de la regla de gasto del art. 12. -/
def gastoComputableSinLaDA6 (e : EmpleosNoFinancieros) (gastoDeLaDA6 : Centimos) : Centimos :=
  gastoComputable e - gastoDeLaDA6

/-- [LOEPSF DA6.4] El gasto de la DA6 no computa: el gasto computable resultante nunca es mayor. -/
theorem elGastoDeLaDA6NoComputa (e : EmpleosNoFinancieros) (gastoDeLaDA6 : Centimos) :
    gastoComputableSinLaDA6 e gastoDeLaDA6 ≤ gastoComputable e := by
  unfold gastoComputableSinLaDA6
  exact Nat.sub_le _ _

/-- Con 1.000 de gasto computable y 200 de gasto de la DA6, computan 800. -/
example : gastoComputableSinLaDA6
    { total := euros 1000, interesesDeLaDeuda := 0, desempleoNoDiscrecional := 0,
      fondosFinalistas := 0, transferenciasDeLosSistemasDeFinanciacion := 0 } (euros 200)
    = euros 800 := by decide

/-- [LOEPSF DA6.5] Ejercicios a los que se ha prorrogado la aplicación de las reglas: 2025, 2026 y 2027
por el Real Decreto-ley 15/2025 y el Real Decreto-ley 38/2026 (para el superávit de 2026). -/
def ejerciciosConRegimenEspecialDeSuperavit : List Nat := [2025, 2026, 2027]

/-- [LOEPSF DA6.5] El régimen especial de destino del superávit se aplica en los ejercicios prorrogados. -/
def aplicaElRegimenEspecialDeSuperavit (ejercicio : Nat) : Prop :=
  ejercicio ∈ ejerciciosConRegimenEspecialDeSuperavit

instance (e : Nat) : Decidable (aplicaElRegimenEspecialDeSuperavit e) :=
  inferInstanceAs (Decidable (_ ∈ _))

example : aplicaElRegimenEspecialDeSuperavit 2026 := by decide
example : ¬ aplicaElRegimenEspecialDeSuperavit 2024 := by decide

/-- [LOEPSF DA7] Cuando el Gobierno está en funciones y una decisión de la Unión Europea obliga a revisar
los objetivos, el Acuerdo del art. 15.1 no incluye el límite de gasto no financiero del Presupuesto del
Estado. -/
def elAcuerdoIncluyeLimiteDeGasto (gobiernoEnFunciones : Bool) : Bool := !gobiernoEnFunciones

/-- [LOEPSF DA7] El Gobierno en funciones adopta el acuerdo sin el límite de gasto no financiero. -/
theorem elGobiernoEnFuncionesNoIncluyeElLimite :
    elAcuerdoIncluyeLimiteDeGasto true = false := rfl

/-- [LOEPSF DA7] El Gobierno que no está en funciones sí lo incluye. -/
theorem elGobiernoNoEnFuncionesIncluyeElLimite :
    elAcuerdoIncluyeLimiteDeGasto false = true := rfl

/-! ## Disposiciones transitorias -/

/-- [LOEPSF DT1.1.a).2.º] A partir del momento en que la economía alcanza una tasa de crecimiento real de
al menos el 2 por ciento anual o genera empleo neto con ese crecimiento, la ratio de deuda pública se
reduce anualmente como mínimo en 2 puntos porcentuales del PIB (200 puntos básicos). -/
def reduccionAnualMinimaDeDeuda (crecimientoReal : PuntosBasicos) (empleoNeto : Bool) :
    PuntosBasicos :=
  if 200 ≤ crecimientoReal || empleoNeto then 200 else 0

theorem conCrecimientoDel2PorCientoSeReduceLaDeuda (crecimientoReal : PuntosBasicos)
    (h : 200 ≤ crecimientoReal) : reduccionAnualMinimaDeDeuda crecimientoReal false = 200 := by
  unfold reduccionAnualMinimaDeDeuda
  rw [ite_eq_left (by simp [h])]

theorem sinCrecimientoNiEmpleoNoHayReduccionMinima (crecimientoReal : PuntosBasicos)
    (h : crecimientoReal < 200) : reduccionAnualMinimaDeDeuda crecimientoReal false = 0 := by
  unfold reduccionAnualMinimaDeDeuda
  rw [ite_eq_right (by simp [Nat.not_le.mpr h])]

example : reduccionAnualMinimaDeDeuda 250 false = 200 := by decide
example : reduccionAnualMinimaDeDeuda 150 true = 200 := by decide
example : reduccionAnualMinimaDeDeuda 150 false = 0 := by decide

/-- [LOEPSF DT1.1.b)] El déficit estructural del conjunto se reduce al menos un 0,8 por ciento del PIB
nacional en promedio anual (80 puntos básicos). -/
def reduccionAnualDelDeficitEstructural : PuntosBasicos := 80

/-- [LOEPSF DT1.4] La senda se revisa en 2015 y en 2018 para alcanzar en 2020 los límites de los arts. 11
y 13. -/
def anioFinalDelPeriodoTransitorio : Nat := 2020

example : reduccionAnualDelDeficitEstructural = 80 := rfl
example : anioFinalDelPeriodoTransitorio = 2020 := rfl

/-- [LOEPSF DT1.2] Los límites del periodo transitorio no se aplican cuando concurren las circunstancias
de los arts. 11.3 y 13.3. -/
def seExceptuanLosLimitesTransitorios (excepcionDelArt11_3 : Bool) : Prop :=
  excepcionDelArt11_3 = true

instance (b : Bool) : Decidable (seExceptuanLosLimitesTransitorios b) :=
  inferInstanceAs (Decidable (_ = _))

example : seExceptuanLosLimitesTransitorios true := by decide

/-- [LOEPSF DT1.3] Los límites del periodo transitorio tienen los mismos efectos y consecuencias que la ley
prevé para los límites de los arts. 11 y 13, en particular los mecanismos preventivos y correctivos. -/
def mismosEfectosQueLosLimitesDefinitivos (cumpleElLimiteTransitorio : Bool) : Prop :=
  cumpleElLimiteTransitorio = true

instance (b : Bool) : Decidable (mismosEfectosQueLosLimitesDefinitivos b) :=
  inferInstanceAs (Decidable (_ = _))

example : mismosEfectosQueLosLimitesDefinitivos true := by decide
example : ¬ mismosEfectosQueLosLimitesDefinitivos false := by decide

/-- [LOEPSF DT2] En los quince días siguientes a la aprobación de la ley el Ministerio de Economía y
Competitividad desarrolla la metodología de las previsiones tendenciales y de la tasa de referencia. -/
def plazoParaDesarrollarLaMetodologia : Nat := 15

example : plazoParaDesarrollarLaMetodologia = 15 := rfl

/-- [LOEPSF DT3] Hasta 2020 pueden concertarse operaciones de crédito por plazo superior a un año y no
superior a diez, autorizadas por el Estado. -/
def plazoMaximoDeLasOperacionesExtraordinarias : Nat := 10

/-- [LOEPSF DT3] La operación extraordinaria ha de tener plazo superior a un año y no superior a diez. -/
def plazoValidoDeLaOperacionExtraordinaria (anios : Nat) : Prop := 1 < anios ∧ anios ≤ 10

instance (n : Nat) : Decidable (plazoValidoDeLaOperacionExtraordinaria n) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : plazoValidoDeLaOperacionExtraordinaria 10 := by decide
example : ¬ plazoValidoDeLaOperacionExtraordinaria 1 := by decide
example : ¬ plazoValidoDeLaOperacionExtraordinaria 11 := by decide

/-- [LOEPSF DT4] Los mecanismos adicionales de financiación habilitados para atender obligaciones
pendientes de pago, vencimientos de deuda o liquidez quedan excluidos del ámbito del art. 8.2. -/
def excluidoDelArt8_2 (esMecanismoAdicionalDeFinanciacion : Bool) : Prop :=
  esMecanismoAdicionalDeFinanciacion = true

instance (b : Bool) : Decidable (excluidoDelArt8_2 b) :=
  inferInstanceAs (Decidable (_ = _))

example : excluidoDelArt8_2 true := by decide
example : ¬ excluidoDelArt8_2 false := by decide

/-! ## Disposiciones finales -/

/-- [LOEPSF DF1] La ley orgánica se aprueba en desarrollo del art. 135 de la Constitución. -/
def articulosConstitucionalesQueDesarrolla : List Nat := [135]

theorem desarrollaElArticulo135 : 135 ∈ articulosConstitucionalesQueDesarrolla := by decide

/-- [LOEPSF DF2] Desarrollo reglamentario de la ley. -/
structure DesarrolloReglamentario where
  /-- [LOEPSF DF2.1] Se ha aprobado el procedimiento de retención de los recursos de los regímenes de
  financiación para pagar directamente a los proveedores. -/
  procedimientoDeRetencionAprobado : Bool
  /-- [LOEPSF DF2.3] Se ha desarrollado por Orden la metodología de cálculo del periodo medio de pago. -/
  metodologiaDelPeriodoMedioDePagoAprobada : Bool
  /-- [LOEPSF DF2.2] Se ha aprobado la Orden que determina los datos y documentos de publicación
  periódica. -/
  ordenDePublicacionAprobada : Bool := true
  /-- [LOEPSF DF2.4] Se han aprobado las normas de elaboración de los Presupuestos Generales del Estado y
  de los escenarios presupuestarios plurianuales. -/
  normasDeElaboracionDeLosPresupuestos : Bool := true
  /-- [LOEPSF DF2.5] Las disposiciones básicas lo indican expresamente. -/
  lasDisposicionesBasicasSeIdentifican : Bool

/-- [LOEPSF DF2.1 a DF2.5] El desarrollo reglamentario es conforme si está el procedimiento de retención,
la metodología del periodo medio de pago y se identifican las disposiciones básicas. -/
def desarrolloReglamentarioConforme (d : DesarrolloReglamentario) : Prop :=
  d.procedimientoDeRetencionAprobado = true ∧ d.metodologiaDelPeriodoMedioDePagoAprobada = true ∧
  d.ordenDePublicacionAprobada = true ∧ d.normasDeElaboracionDeLosPresupuestos = true ∧
  d.lasDisposicionesBasicasSeIdentifican = true

instance (d : DesarrolloReglamentario) : Decidable (desarrolloReglamentarioConforme d) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : desarrolloReglamentarioConforme
    { procedimientoDeRetencionAprobado := true,
      metodologiaDelPeriodoMedioDePagoAprobada := true,
      lasDisposicionesBasicasSeIdentifican := true } := by decide

/-- [LOEPSF DF3] Territorios con régimen foral a los que la ley se aplica con las especialidades de su
norma de concierto. -/
inductive TerritorioForal where
  /-- Comunidad Foral de Navarra. -/
  | navarra
  /-- Comunidad Autónoma del País Vasco. -/
  | paisVasco
  deriving Repr, DecidableEq

/-- [LOEPSF DF3.1] La aplicación a la Comunidad Foral de Navarra se lleva a cabo conforme a lo dispuesto en
el Convenio Económico entre el Estado y la Comunidad Foral de Navarra. [LOEPSF DF3.2] La aplicación a la
Comunidad Autónoma del País Vasco se entiende sin perjuicio de lo dispuesto en la Ley del Concierto
Económico. -/
def regimenForalDeAplicacion : TerritorioForal → String
  | .navarra => "Convenio Economico entre el Estado y la Comunidad Foral de Navarra"
  | .paisVasco => "Ley del Concierto Economico"

theorem elRegimenForalSeIdentifica (t : TerritorioForal) :
    (regimenForalDeAplicacion t).length > 0 := by
  cases t <;> decide

/-- [LOEPSF DF5] Las Ciudades con Estatuto de Autonomía de Ceuta y Melilla se rigen en materia de
estabilidad presupuestaria por las disposiciones aplicables a las Corporaciones Locales. -/
def regimenDeLasCiudadesAutonomas : Subsector := .corporacionesLocales

theorem ceutaYMelillaSeRigenComoCorporacionesLocales :
    regimenDeLasCiudadesAutonomas = .corporacionesLocales := rfl

/-- [LOEPSF DF6] El depósito del art. 25.1 en el caso de las entidades locales es el 2,8 por ciento de sus
ingresos no financieros. -/
theorem elDepositoDeLasEntidadesLocalesNoEsElDelPib (ingresos : Centimos) :
    importeDelDepositoDeUnaEntidadLocal ingresos = aplicarPuntosBasicos ingresos 280 := rfl

/-- [LOEPSF DF7] La ley entró en vigor el día siguiente al de su publicación, pero los límites de los
arts. 11 y 13 lo hacen el 1 de enero de 2020. -/
def fechaDeVigenciaDeLosLimites : Fecha := { mes := 1, dia := 1 }

/-- [LOEPSF DF7] Año a partir del cual se exigen los límites de los arts. 11 y 13. -/
def anioDeVigenciaDeLosLimites : Nat := 2020

/-- [LOEPSF DF7] Los límites de los arts. 11 y 13 solo se exigen a partir de 2020. -/
def limitesExigibles (anio : Nat) : Prop := 2020 ≤ anio

instance (a : Nat) : Decidable (limitesExigibles a) := inferInstanceAs (Decidable (_ ≤ _))

example : limitesExigibles 2020 := by decide
example : ¬ limitesExigibles 2019 := by decide
example : fechaDeVigenciaDeLosLimites = { mes := 1, dia := 1 } := rfl

/-! ## Propuestas para el núcleo

`Sujeto.esAdministracionPublica`, el subsector y los estados de un sujeto de la LOEPSF son vocabulario
que compartirán la Ley 47/2003 (General Presupuestaria) y las normas de haciendas locales si llegan a
formalizarse en este repositorio; hoy los usa un solo módulo y viven aquí.
-/

end LeyEspanola.Presupuestaria.EstabilidadPresupuestaria
