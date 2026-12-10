import LeyEspanola.IRPF.Tipos

/-!
# Autónomos: cotización al RETA por ingresos reales (art. 308 TRLGSS)

Real Decreto-ley 13/2022, de 26 de julio, por el que se establece un nuevo sistema de cotización para
los trabajadores por cuenta propia o autónomos (BOE-A-2022-12482), que redacta de nuevo el artículo
308 del texto refundido de la Ley General de la Seguridad Social (BOE-A-2015-11724), y Ley 20/2007,
de 11 de julio, del Estatuto del trabajo autónomo (LETA, BOE-A-2007-13409), artículo 38 ter. Las
cifras concretas de bases y tipos son las del ejercicio 2025, fijadas por la Orden PJC/178/2025, de
25 de febrero (BOE-A-2025-3780).

Se formaliza:
* el rendimiento neto computable de cada actividad: en estimación directa, el rendimiento neto
  incrementado en las cuotas de la Seguridad Social; en estimación objetiva, el rendimiento neto previo,
  y en las actividades agrícolas, forestales y ganaderas, el rendimiento neto minorado; en todos los
  casos minorado en la deducción por gastos genéricos del 7 % (3 % para el autónomo societario con
  noventa días en alta) y repartido en doce mensualidades ([TRLGSS 308.1.c.1.ª],
  [TRLGSS 308.1.c.2.ª], [TRLGSS 308.1.c.3.ª]);
* la tabla de tramos vigente: tres tramos de tabla reducida y doce de tabla general, cada uno con su
  intervalo de rendimientos netos mensuales, su base mínima y su base máxima, y la regla de que la
  tabla reducida solo se usa por debajo del límite inferior de rendimientos de la tabla general
  ([TRLGSS 308.1.a.1.ª], [TRLGSS 308.1.a.2.ª], [RDLEY13/2022 DT1.2]);
* el tipo total de cotización y la cuota mensual y anual ([TRLGSS 308.1.b)], [ORDEN-PJC-178/2025 18.2],
  [ORDEN-PJC-178/2025 37.5], [ORDEN-PJC-178/2025 37.6]);
* la cuota reducida por inicio de actividad: 80 € al mes durante doce meses naturales completos,
  prorrogables otros doce si los rendimientos quedan por debajo del salario mínimo interprofesional
  anual en cada uno de los años naturales que abarque el segundo periodo, con exoneración de cese de
  actividad y formación profesional y con la regla de que no se regulariza durante el primer periodo
  ([LETA 38ter.1], [LETA 38ter.2], [LETA 38ter.6], [RDLEY13/2022 DT5]);
* la regularización anual: diferencia a ingresar si la base provisional queda por debajo de la mínima
  del tramo, devolución de oficio si queda por encima de la máxima, ausencia de ajuste dentro del
  tramo y conservación de una base superior, que solo alcanza a quien cotizaba por ella a 31 de
  diciembre de 2022 y no la ha modificado después ([TRLGSS 308.1.c.4.ª], [RDLEY13/2022 DT6],
  [ORDEN-PJC-178/2025 18.5]).

Simplificaciones:
* El modelo no calcula el rendimiento neto ni el rendimiento neto previo o minorado del IRPF: llegan
  ya calculados desde `LeyEspanola/IRPF/ActividadesEconomicas.lean`, y aquí solo se aplican el
  incremento en cuotas de la estimación directa y la deducción del 7 % o del 3 %.
  Caso: un autónomo con 15.000 € de rendimiento neto y 3.000 € de cuotas computa 18.000 € y deduce
  1.260 €, no 1.050 €.
  Fuente: [TRLGSS 308.1.c.1.ª], párrafo tercero: «el rendimiento computable será el rendimiento neto,
  incrementado en el importe de las cuotas de la Seguridad Social y aportaciones a mutualidades
  alternativas del titular de la actividad».
* Para los autónomos del art. 305.2.b), c), d) y e) el rendimiento computable no es el rendimiento neto
  del IRPF: el art. 308.1.c).1.ª, párrafos quinto a séptimo, manda computar la totalidad de los
  rendimientos íntegros, dinerarios o en especie, derivados de la participación en el capital de la
  entidad y la totalidad de los rendimientos de trabajo derivados de la actividad en ella. El módulo
  recibe ya calculado ese importe y sobre él aplica la deducción del 3 % o del 7 % y el reparto
  mensual.
  Caso: un socio del art. 305.2.b) con 20.000 € de rendimientos íntegros de la entidad computa
  20.000 €, no el rendimiento neto que declare en el IRPF.
  Fuente: [TRLGSS 308.1.c.1.ª], párrafos quinto, sexto y séptimo: «se computarán ... la totalidad de
  los rendimientos íntegros, dinerarios o en especie, derivados de la participación en los fondos
  propios de aquellas entidades» y «se computarán además la totalidad de los rendimientos íntegros de
  trabajo o capital mobiliario, dinerarios o en especie, derivados de su condición de socios o
  comuneros en las entidades a las que se refiere dicho artículo».
* Los tramos se modelan con céntimos enteros, así que un intervalo como «> 900 y < 1.166,70» se
  escribe «90.001 a 116.669» céntimos: el límite superior abierto del texto queda en el céntimo
  anterior. El redondeo al céntimo es el de `LeyEspanola/IRPF/Tipos.lean` (división entera truncada).
  Caso: 1.166,70 € de rendimiento mensual cae en el tramo 1 de la tabla general y no en el tramo 3 de
  la reducida.
  Fuente: Orden PJC/178/2025, art. 18.1, tabla de 2025: «Tramo 3 [reducida] > 900 y < 1.166,70» y
  «Tramo 1 [general] ≥ 1.166,70 y ≤ 1.300».
* Las bases de la tabla y los tipos son los del ejercicio 2025 y se dan como constantes del módulo; el
  texto los remite cada año a la Ley de Presupuestos Generales del Estado ([TRLGSS 308.1] y
  [TRLGSS 308.1.b)]), de modo que un ejercicio distinto exige sustituir las constantes, no rehacer las
  reglas.
  Caso: en 2025 la base máxima del régimen es 4.909,50 €/mes y la cuota de esa base, 1.541,58 €/mes.
  Fuente: Orden PJC/178/2025, art. 18.1 y 18.2.
  Alcance: el módulo describe el ejercicio 2025. Sus cifras rigen la regularización de ese ejercicio, que
  se practica a partir de 2026 con los rendimientos que comunique la Administración tributaria
  ([TRLGSS 308.1.c)]), y no pretenden describir el ejercicio corriente.

Interpretaciones:
* El art. 308.1.c).2.ª manda aplicar la deducción del 7 % «a los rendimientos indicados en la regla
  anterior», y la regla anterior define el rendimiento computable como el neto ya incrementado en las
  cuotas; la lectura contraria deduce solo sobre el rendimiento neto. La bifurcación queda en
  `Criterios.deduccionSobreCuotas`, con la lectura literal (deducir también sobre las cuotas) por
  defecto.
  Caso: 15.054 € de rendimiento neto y 4.000 € de cuotas dan 1.476,68 € mensuales (tramo 2 de la tabla
  general) si la deducción va sobre el computable, y 1.500,01 € (tramo 3) si va solo sobre el neto.
  Fuente: [TRLGSS 308.1.c.1.ª], párrafo tercero, y [TRLGSS 308.1.c.2.ª], párrafo primero; la Orden
  PJC/178/2025 no aclara el punto porque no calcula rendimientos.
* La LETA exige para la prórroga de la cuota reducida unos rendimientos netos anuales «en los términos
  del artículo 308.1.c)» del TRLGSS; puede entenderse el rendimiento neto de la actividad o el
  computable (con cuotas y deducción). La bifurcación queda en `Criterios.prorrogaSobreComputable`,
  con la lectura literal (el computable) por defecto.
  Caso: 15.000 € de rendimiento neto y 3.000 € de cuotas sobre un salario mínimo de 16.576 €: con el
  computable (16.740 €) no hay prórroga; con el neto (15.000 €) sí.
  Fuente: [LETA 38ter.2], y [TRLGSS 308.1.c)], que solo usa el término «rendimientos computables» en
  la regla 1.ª de la letra c) para la base de cotización.

No formalizado:
- [TRLGSS 308.2] no formalizado: remite en bloque al capítulo III del título I del TRLGSS en materia de
  cotización, liquidación y recaudación; no contiene regla de cálculo propia de este módulo.
- [TRLGSS 308.1.c.6.ª] no formalizado: prevé la devolución de lo ingresado de más y la nueva
  regularización por la Inspección si la Administración tributaria modifica después los rendimientos;
  es un procedimiento administrativo, sin regla de cuantía que añadir a la del apartado c).4.ª.
- [LETA 38ter.3] no formalizado: exige solicitud del interesado en el alta y antes del segundo
  periodo, con declaración de previsión, y regula la renuncia; son requisitos de procedimiento.
- [LETA 38ter.4] no formalizado en la extinción del derecho: la baja durante el periodo de reducción
  extingue la cuota reducida, que es una consecuencia del alta y no un cálculo; los años de baja
  exigidos sí se formalizan en `aniosDeBajaExigidos`.
- [LETA 38ter.7] no formalizado: aclara que la reducción se mantiene aunque se empleen trabajadores por
  cuenta ajena; no añade ninguna regla de cuantía.
- [LETA 38ter.8] no formalizado: finalizado el periodo máximo de disfrute de las reducciones, procede la
  cotización por todas las contingencias protegidas a partir del día primero del mes siguiente a aquel
  en que se produzca esa finalización; es una regla de reanudación de la cotización ordinaria, sin
  cuantía propia que añadir a la del art. 308.1.
- [LETA 38ter.9] no formalizado: extiende las reducciones, cumplidos sus requisitos, a los autónomos del
  grupo primero de cotización del Régimen Especial de los Trabajadores del Mar y a los socios de
  sociedades de capital, de sociedades laborales y de cooperativas de trabajo asociado encuadrados en
  el RETA o en aquel grupo primero; es una regla de ámbito subjetivo.
- [LETA 38ter.10] no formalizado: con un grado de discapacidad igual o superior al 33 %, o para las
  víctimas de violencia de género o de terrorismo, los periodos de los apartados 1 y 2 pasan a
  veinticuatro y treinta y seis meses naturales completos, y la cuantía es de 80 € al mes hasta el mes
  veinticuatro y de 160 € a partir del vigesimoquinto ([RDLEY13/2022 DT5], párrafo segundo); el módulo
  no amplía los periodos ni distingue esa cuantía.
- [LETA 38ter.11] no formalizado: excluye de las reducciones a los familiares del autónomo por
  consanguinidad o afinidad hasta el segundo grado inclusive y a los miembros de institutos de vida
  consagrada; es una regla de exclusión subjetiva.
- [LETA 38ter.12] no formalizado: la financiación de las reducciones de cuotas con cargo a las
  aportaciones del Estado a los presupuestos de la Seguridad Social destinadas a financiar reducciones
  en la cotización no contiene regla de cómputo para el contribuyente.
-/

namespace LeyEspanola.Autonomos.CotizacionRETA

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [TRLGSS 308.1.c.2.ª] ¿La deducción por gastos genéricos se aplica sobre el rendimiento neto ya
  incrementado en las cuotas de la Seguridad Social? `true` = sí, porque la regla 1.ª define así el
  rendimiento computable (lectura adoptada); `false` = solo sobre el rendimiento neto.
  Caso: 15.054 € de rendimiento neto y 4.000 € de cuotas dan 1.476,68 € mensuales, tramo 2 de la tabla
  general, con `true`; con `false` dan 1.500,01 €, tramo 3.
  Fuente: [TRLGSS 308.1.c.1.ª], párrafo tercero, y [TRLGSS 308.1.c.2.ª], párrafo primero. -/
  deduccionSobreCuotas : Bool := true
  /-- [LETA 38ter.2] ¿La prórroga de la cuota reducida se mide con los rendimientos netos
  computables del art. 308.1.c) o con el rendimiento neto de la actividad? `true` = con el computable
  (lectura adoptada); `false` = con el neto.
  Caso: 15.000 € de rendimiento neto y 3.000 € de cuotas sobre un salario mínimo anual de 16.576 €:
  con `true` el computable son 16.740 € y no hay prórroga; con `false` el neto son 15.000 € y sí.
  Fuente: [LETA 38ter.2] («en los términos del artículo 308.1.c)») y [TRLGSS 308.1.c.1.ª]. -/
  prorrogaSobreComputable : Bool := true

/-! ## Rendimiento neto mensual computable -/

/-- [TRLGSS 305.2.b), 305.2.e)] Clase de autónomo a efectos de la deducción por gastos genéricos:
persona física o socio de una entidad (autónomo societario). -/
inductive ClaseAutonomo where
  /-- Autónomo persona física: deducción del 7 %. -/
  | personaFisica
  /-- Autónomo societario, letras b) y e) del art. 305.2: deducción del 3 %. -/
  | societario
  deriving Repr, DecidableEq

/-- [TRLGSS 308.1.c.2.ª] Porcentaje de deducción por gastos genéricos: 3 % para el autónomo
societario que haya figurado al menos noventa días en alta en el periodo a regularizar y 7 % en el
resto de casos. -/
def deduccionGastosGenericos (clase : ClaseAutonomo) (diasAlta : Nat) : PuntosBasicos :=
  match clase with
  | .personaFisica => 700
  | .societario => if 90 ≤ diasAlta then 300 else 700

/-- [TRLGSS 308.1.c.2.ª] Cuantía de la deducción por gastos genéricos. Con
`Criterios.deduccionSobreCuotas = true` se aplica al rendimiento neto incrementado en las cuotas
(lectura literal de la regla 1.ª); con `false`, solo al rendimiento neto. -/
def deduccionGastos (c : Criterios := {}) (pb : PuntosBasicos) (rendimientoNeto cuotasSS : Centimos) :
    Centimos :=
  if c.deduccionSobreCuotas then aplicarPB (rendimientoNeto + cuotasSS) pb
  else aplicarPB rendimientoNeto pb

/-- [TRLGSS 308.1.c.1.ª] Método de determinación del rendimiento neto de la actividad: estimación
directa o estimación objetiva, con la variante de las actividades agrícolas, forestales y ganaderas. -/
inductive MetodoEstimacion where
  /-- Estimación directa: el rendimiento computable es el neto incrementado en las cuotas. -/
  | directa
  /-- Estimación objetiva: el rendimiento computable es el rendimiento neto previo. -/
  | objetiva
  /-- Estimación objetiva en actividades agrícolas, forestales y ganaderas: el rendimiento neto
  minorado. -/
  | objetivaAgraria
  deriving Repr, DecidableEq

/-- [TRLGSS 308.1.c.1.ª] [TRLGSS 308.1.c.2.ª] Rendimiento neto computable de una actividad según su
método de determinación: en estimación directa, el rendimiento neto incrementado en las cuotas de la
Seguridad Social; en estimación objetiva, el rendimiento neto previo, y en las actividades agrícolas,
forestales y ganaderas, el rendimiento neto minorado; en todos los casos, minorado en la deducción por
gastos genéricos. La resta no baja de cero. -/
def rendimientoComputableDe (c : Criterios := {}) (m : MetodoEstimacion) (clase : ClaseAutonomo)
    (diasAlta : Nat) (rendimientoNeto cuotasSS rendimientoNetoPrevio rendimientoNetoMinorado : Centimos) :
    Centimos :=
  match m with
  | .directa =>
    rendimientoNeto + cuotasSS -
      deduccionGastos c (deduccionGastosGenericos clase diasAlta) rendimientoNeto cuotasSS
  | .objetiva =>
    rendimientoNetoPrevio - aplicarPB rendimientoNetoPrevio (deduccionGastosGenericos clase diasAlta)
  | .objetivaAgraria =>
    rendimientoNetoMinorado - aplicarPB rendimientoNetoMinorado (deduccionGastosGenericos clase diasAlta)

/-- [TRLGSS 308.1.c.1.ª] [TRLGSS 308.1.c.2.ª] Rendimiento neto computable anual en estimación directa:
rendimiento neto de todas las actividades incrementado en las cuotas de la Seguridad Social y minorado
en la deducción por gastos genéricos. -/
def rendimientoComputable (c : Criterios := {}) (clase : ClaseAutonomo) (diasAlta : Nat)
    (rendimientoNeto cuotasSS : Centimos) : Centimos :=
  rendimientoComputableDe c .directa clase diasAlta rendimientoNeto cuotasSS 0 0

/-- [TRLGSS 308.1.c.3.ª] Promedio mensual del rendimiento neto computable: se distribuye
proporcionalmente en el periodo a regularizar, que es el año natural, en doce mensualidades. -/
def promedioMensual (computable : Centimos) : Centimos :=
  computable / 12

/-- [LETA 38ter.2] Rendimiento anual con el que se decide la prórroga de la cuota reducida: el
computable o el neto según `Criterios.prorrogaSobreComputable`. -/
def rendimientoParaProrroga (c : Criterios := {}) (clase : ClaseAutonomo) (diasAlta : Nat)
    (rendimientoNeto cuotasSS : Centimos) : Centimos :=
  if c.prorrogaSobreComputable then
    rendimientoComputable c clase diasAlta rendimientoNeto cuotasSS
  else rendimientoNeto

/-- El rendimiento computable nunca supera el rendimiento neto más las cuotas: la deducción por
gastos genéricos solo resta. -/
theorem computable_no_supera_neto_mas_cuotas (c : Criterios) (clase : ClaseAutonomo) (diasAlta : Nat)
    (rendimientoNeto cuotasSS : Centimos) :
    rendimientoComputable c clase diasAlta rendimientoNeto cuotasSS ≤ rendimientoNeto + cuotasSS := by
  simp only [rendimientoComputable, rendimientoComputableDe]
  exact Nat.sub_le _ _

/-- El promedio mensual nunca supera el rendimiento anual computable. -/
theorem promedioMensual_no_supera_el_anual (computable : Centimos) :
    promedioMensual computable ≤ computable := by
  unfold promedioMensual
  exact Nat.div_le_self _ _

/-- `aplicarPB` es monótona en el tipo: a igual base, un tipo mayor da una cuota mayor. -/
theorem aplicarPB_monotona_en_tipo {base : Centimos} {p q : PuntosBasicos} (h : p ≤ q) :
    aplicarPB base p ≤ aplicarPB base q := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- [TRLGSS 308.1.c.2.ª] El autónomo societario nunca deduce más que el autónomo persona física. -/
theorem societario_no_deduce_mas_que_persona_fisica (c : Criterios)
    (rendimientoNeto cuotasSS : Centimos) :
    deduccionGastos c 300 rendimientoNeto cuotasSS ≤
      deduccionGastos c 700 rendimientoNeto cuotasSS := by
  by_cases h : c.deduccionSobreCuotas
  · simp only [deduccionGastos, h, ite_true]
    exact aplicarPB_monotona_en_tipo (by decide)
  · simp only [deduccionGastos, h]
    exact aplicarPB_monotona_en_tipo (by decide)

/-- [TRLGSS 308.1.c.1.ª] En estimación objetiva las cuotas de la Seguridad Social no entran en el
cómputo: el rendimiento computable es el mismo cualquiera que sea la cuota satisfecha. -/
theorem objetiva_no_suma_las_cuotas (c : Criterios) (clase : ClaseAutonomo) (diasAlta : Nat)
    (cuotasSS rendimientoNetoPrevio : Centimos) :
    rendimientoComputableDe c .objetiva clase diasAlta 0 cuotasSS rendimientoNetoPrevio 0 =
      rendimientoComputableDe c .objetiva clase diasAlta 0 0 rendimientoNetoPrevio 0 :=
  rfl

/-! ## Tramos de rendimientos netos y bases de cotización -/

/-- Un tramo de la tabla del art. 308.1: intervalo cerrado de rendimientos netos mensuales (`desde`,
con 0 como «sin límite inferior», y `hasta`, con `none` en el último tramo) y las bases mínima y
máxima mensuales que le corresponden. -/
structure Tramo where
  /-- Rendimiento neto mensual desde el que se aplica el tramo, en céntimos. -/
  desde : Centimos
  /-- Rendimiento neto mensual hasta el que se aplica el tramo, en céntimos; `none` = sin tope. -/
  hasta : Option Centimos
  /-- Base de cotización mínima mensual del tramo, en céntimos. -/
  baseMinima : Centimos
  /-- Base de cotización máxima mensual del tramo, en céntimos. -/
  baseMaxima : Centimos
  deriving Repr, DecidableEq

/-- ¿Cae el rendimiento neto mensual `r` en este tramo? -/
def Tramo.contiene (t : Tramo) (r : Centimos) : Bool :=
  t.desde ≤ r && (match t.hasta with
    | none => true
    | some h => r ≤ h)

/-- [TRLGSS 308.1.a.1.ª] [TRLGSS 308.1.a.2.ª] La base elegida tiene que estar dentro de los límites
del tramo en el que caen los rendimientos. -/
def Tramo.admiteBase (t : Tramo) (base : Centimos) : Prop :=
  t.baseMinima ≤ base ∧ base ≤ t.baseMaxima

instance (t : Tramo) (base : Centimos) : Decidable (t.admiteBase base) := by
  unfold Tramo.admiteBase
  infer_instance

/-- ¿Empieza `t2` justo donde termina `t1`? Los tramos de la tabla son consecutivos, sin hueco ni
solape. -/
def Tramo.siguienteA (t1 t2 : Tramo) : Bool :=
  match t1.hasta with
  | none => false
  | some h => t2.desde = h + 1

/-- ¿Es la lista de tramos una cadena consecutiva de intervalos? -/
def tramosConsecutivos : List Tramo → Bool
  | [] => true
  | [_] => true
  | t :: t2 :: ts => t.siguienteA t2 && tramosConsecutivos (t2 :: ts)

/-- [ORDEN-PJC-178/2025 3] Base de cotización mínima mensual por contingencias comunes del grupo de
cotización 7 del Régimen General en 2025: 1.381,20 €. -/
def baseMinimaGrupo7RG2025 : Centimos := 138120

/-- [TRLGSS 308.1] [ORDEN-PJC-178/2025 18.1] Límite inferior de rendimientos del tramo 1 de la tabla
general: 1.166,70 €/mes, valor fijado en la tabla de 2025 (Orden PJC/178/2025, art. 18.1;
[RDLEY13/2022 DT1.2]) y coincidente con el extremo superior del tramo 3 de la tabla reducida. El art.
308.1, párrafo cuarto, remite ese límite a la base mínima de cotización del Régimen General, que en 2025
es 1.381,20 €/mes para el grupo 7 (Orden PJC/178/2025, art. 3); la tabla de 2025 mantiene el importe de
2023. -/
def limiteInferiorTablaGeneral2025 : Centimos := 116670

/-- [RDLEY13/2022 DT7] Base de cotización mínima de 2025 para los familiares del art. 305.2.k), los
autónomos de las letras b) y e) del art. 305.2 y los de la regla 5.ª del art. 308.1.c): 1.000 €/mes. -/
def baseMinimaSocietario2025 : Centimos := 100000

/-- [TRLGSS 308.1.a.4.ª] Regla de la base mínima del autónomo societario y de los familiares: no puede
elegirse una base por debajo de la mínima de cotización que la Ley de Presupuestos fija para el grupo
de cotización 7 del Régimen General, pero solo a partir de los noventa días en alta en el régimen
durante el periodo a regularizar: «para la aplicación de esta base de cotización mínima bastará con
haber figurado noventa días en alta en este régimen especial» (párrafo segundo). La Orden de 2025 lo
confirma al supeditar la base de 1.000 € a «una vez que se acrediten los noventa días»
([ORDEN-PJC-178/2025 18.4]). Antes de esos noventa días no se aplica ese suelo: rige la base elegida,
dentro de los límites de su tramo. -/
def baseMinimaSocietario (diasAlta : Nat) (baseMinimaRG7 baseElegida : Centimos) : Centimos :=
  if 90 ≤ diasAlta then max baseMinimaRG7 baseElegida else baseElegida

/-- [TRLGSS 308.1.a.5.ª] Base de cotización del alta de oficio y del periodo anterior a la solicitud
de alta: la base mínima del tramo 1 de la tabla general. -/
def baseProvisionalDeOficio : Centimos := 95098

-- Tabla reducida de 2025 (Orden PJC/178/2025, art. 18.1)

/-- [ORDEN-PJC-178/2025 18.1] Tramo 1 de la tabla reducida de 2025: rendimientos hasta 670 €/mes, base
mínima 653,59 € y base máxima 718,94 €. -/
def reducida1 : Tramo :=
  { desde := 0, hasta := some 67000, baseMinima := 65359, baseMaxima := 71894 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 2 de la tabla reducida de 2025: más de 670 y hasta 900 €/mes, base
mínima 718,95 € y base máxima 900 €. -/
def reducida2 : Tramo :=
  { desde := 67001, hasta := some 90000, baseMinima := 71895, baseMaxima := 90000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 3 de la tabla reducida de 2025: más de 900 y menos de 1.166,70
€/mes, base mínima 849,67 € y base máxima 1.166,70 €. -/
def reducida3 : Tramo :=
  { desde := 90001, hasta := some 116669, baseMinima := 84967, baseMaxima := 116670 }

/-- [ORDEN-PJC-178/2025 18.1] Tabla reducida de 2025: tres tramos. -/
def tablaReducida2025 : List Tramo :=
  [reducida1, reducida2, reducida3]

-- Tabla general de 2025 (Orden PJC/178/2025, art. 18.1)

/-- [ORDEN-PJC-178/2025 18.1] Tramo 1 de la tabla general de 2025: de 1.166,70 a 1.300 €/mes, base
mínima 950,98 € y base máxima 1.300 €. -/
def general1 : Tramo :=
  { desde := 116670, hasta := some 130000, baseMinima := 95098, baseMaxima := 130000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 2 de la tabla general de 2025: más de 1.300 y hasta 1.500 €/mes,
base mínima 960,78 € y base máxima 1.500 €. -/
def general2 : Tramo :=
  { desde := 130001, hasta := some 150000, baseMinima := 96078, baseMaxima := 150000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 3 de la tabla general de 2025: más de 1.500 y hasta 1.700 €/mes,
base mínima 960,78 € y base máxima 1.700 €. -/
def general3 : Tramo :=
  { desde := 150001, hasta := some 170000, baseMinima := 96078, baseMaxima := 170000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 4 de la tabla general de 2025: más de 1.700 y hasta 1.850 €/mes,
base mínima 1.143,79 € y base máxima 1.850 €. -/
def general4 : Tramo :=
  { desde := 170001, hasta := some 185000, baseMinima := 114379, baseMaxima := 185000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 5 de la tabla general de 2025: más de 1.850 y hasta 2.030 €/mes,
base mínima 1.209,15 € y base máxima 2.030 €. -/
def general5 : Tramo :=
  { desde := 185001, hasta := some 203000, baseMinima := 120915, baseMaxima := 203000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 6 de la tabla general de 2025: más de 2.030 y hasta 2.330 €/mes,
base mínima 1.274,51 € y base máxima 2.330 €. -/
def general6 : Tramo :=
  { desde := 203001, hasta := some 233000, baseMinima := 127451, baseMaxima := 233000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 7 de la tabla general de 2025: más de 2.330 y hasta 2.760 €/mes,
base mínima 1.356,21 € y base máxima 2.760 €. -/
def general7 : Tramo :=
  { desde := 233001, hasta := some 276000, baseMinima := 135621, baseMaxima := 276000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 8 de la tabla general de 2025: más de 2.760 y hasta 3.190 €/mes,
base mínima 1.437,91 € y base máxima 3.190 €. -/
def general8 : Tramo :=
  { desde := 276001, hasta := some 319000, baseMinima := 143791, baseMaxima := 319000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 9 de la tabla general de 2025: más de 3.190 y hasta 3.620 €/mes,
base mínima 1.519,61 € y base máxima 3.620 €. -/
def general9 : Tramo :=
  { desde := 319001, hasta := some 362000, baseMinima := 151961, baseMaxima := 362000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 10 de la tabla general de 2025: más de 3.620 y hasta 4.050 €/mes,
base mínima 1.601,31 € y base máxima 4.050 €. -/
def general10 : Tramo :=
  { desde := 362001, hasta := some 405000, baseMinima := 160131, baseMaxima := 405000 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 11 de la tabla general de 2025: más de 4.050 y hasta 6.000 €/mes,
base mínima 1.732,03 € y base máxima 4.909,50 € (la base máxima del régimen). -/
def general11 : Tramo :=
  { desde := 405001, hasta := some 600000, baseMinima := 173203, baseMaxima := 490950 }

/-- [ORDEN-PJC-178/2025 18.1] Tramo 12 de la tabla general de 2025: más de 6.000 €/mes, sin tope de
rendimientos, base mínima 1.928,10 € y base máxima 4.909,50 €. -/
def general12 : Tramo :=
  { desde := 600001, hasta := none, baseMinima := 192810, baseMaxima := 490950 }

/-- [ORDEN-PJC-178/2025 18.1] Tabla general de 2025: doce tramos. -/
def tablaGeneral2025 : List Tramo :=
  [general1, general2, general3, general4, general5, general6, general7, general8, general9,
    general10, general11, general12]

/-- [TRLGSS 308.1.a.2.ª] ¿Se aplica la tabla reducida? Solo cuando el promedio mensual de los
rendimientos netos anuales queda por debajo del límite inferior de rendimientos de la tabla general. -/
def usaTablaReducida (mensual : Centimos) : Bool :=
  mensual < limiteInferiorTablaGeneral2025

/-- [TRLGSS 308.1.a.1.ª] [TRLGSS 308.1.a.2.ª] Tabla aplicable al promedio mensual de rendimientos. -/
def tablaAplicable (mensual : Centimos) : List Tramo :=
  if usaTablaReducida mensual then tablaReducida2025 else tablaGeneral2025

/-- [TRLGSS 308.1.a.1.ª] Tramo de una tabla en el que caen los rendimientos netos mensuales. -/
def tramoDe (tabla : List Tramo) (mensual : Centimos) : Option Tramo :=
  tabla.find? (fun t => t.contiene mensual)

/-- [TRLGSS 308.1.a.1.ª] [TRLGSS 308.1.a.2.ª] Tramo que corresponde al promedio mensual de
rendimientos, en la tabla reducida o en la general según su importe. -/
def tramoAplicable (mensual : Centimos) : Option Tramo :=
  tramoDe (tablaAplicable mensual) mensual

/-- [TRLGSS 308.1.a.1.ª] Base mínima del tramo que corresponde a esos rendimientos. -/
def baseMinimaAplicable (mensual : Centimos) : Option Centimos :=
  (tramoAplicable mensual).map (fun t => t.baseMinima)

/-- [TRLGSS 308.1.a.1.ª] Base máxima del tramo que corresponde a esos rendimientos. -/
def baseMaximaAplicable (mensual : Centimos) : Option Centimos :=
  (tramoAplicable mensual).map (fun t => t.baseMaxima)

/-- [TRLGSS 308.1.a.1.ª] En todos los tramos de la tabla general la base mínima es menor o igual que
la máxima; sin esa condición no habría base que elegir. -/
theorem general_minima_no_supera_maxima :
    (tablaGeneral2025.all (fun t => t.baseMinima ≤ t.baseMaxima)) = true := by
  decide

/-- [TRLGSS 308.1.a.2.ª] Lo mismo en la tabla reducida. -/
theorem reducida_minima_no_supera_maxima :
    (tablaReducida2025.all (fun t => t.baseMinima ≤ t.baseMaxima)) = true := by
  decide

/-- [TRLGSS 308.1.a.1.ª] La tabla general no deja huecos ni solapes: cada tramo empieza donde acaba el
anterior. -/
theorem general_tramos_consecutivos : tramosConsecutivos tablaGeneral2025 = true := by
  decide

/-- [TRLGSS 308.1.a.2.ª] La tabla reducida tampoco deja huecos ni solapes. -/
theorem reducida_tramos_consecutivos : tramosConsecutivos tablaReducida2025 = true := by
  decide

/-- La tabla reducida termina justo antes del tramo 1 de la general, de modo que no hay rendimiento
mensual que caiga en las dos tablas ni en ninguna. -/
theorem reducida_termina_antes_de_la_general :
    reducida3.siguienteA general1 = true := by
  decide

/-! ## Tipo de cotización y cuota -/

/-- Tipos de cotización del RETA: contingencias comunes, contingencias profesionales (1,30 %, del que
0,66 % es incapacidad temporal y 0,64 % incapacidad permanente y muerte y supervivencia), cese de
actividad, formación profesional y mecanismo de equidad intergeneracional. -/
structure Tipos where
  /-- [ORDEN-PJC-178/2025 18.2.a)] Tipo de contingencias comunes, en puntos básicos. -/
  contingenciasComunes : PuntosBasicos
  /-- [ORDEN-PJC-178/2025 18.2.b)] Tipo de contingencias profesionales, en puntos básicos. -/
  contingenciasProfesionales : PuntosBasicos
  /-- [ORDEN-PJC-178/2025 37.5.a)] Tipo de la protección por cese de actividad, en puntos básicos. -/
  ceseActividad : PuntosBasicos
  /-- [ORDEN-PJC-178/2025 37.6] Tipo de formación profesional, en puntos básicos. -/
  formacionProfesional : PuntosBasicos
  /-- [ORDEN-PJC-178/2025 18.2.c)] Tipo del mecanismo de equidad intergeneracional, a cargo del
  autónomo, en puntos básicos. -/
  mecanismoEquidadIntergeneracional : PuntosBasicos
  deriving Repr, DecidableEq

/-- [TRLGSS 308.1.b)] Tipo total de cotización: la suma de los cinco conceptos. -/
def Tipos.total (t : Tipos) : PuntosBasicos :=
  t.contingenciasComunes + t.contingenciasProfesionales + t.ceseActividad +
    t.formacionProfesional + t.mecanismoEquidadIntergeneracional

/-- [ORDEN-PJC-178/2025 18.2] [ORDEN-PJC-178/2025 37.5] [ORDEN-PJC-178/2025 37.6] Tipos del RETA de
2025: 28,30 % de contingencias comunes, 1,30 % de profesionales, 0,90 % de cese de actividad, 0,10 % de
formación profesional y 0,80 % de mecanismo de equidad intergeneracional; en total, 31,40 %. -/
def tipos2025 : Tipos where
  contingenciasComunes := 2830
  contingenciasProfesionales := 130
  ceseActividad := 90
  formacionProfesional := 10
  mecanismoEquidadIntergeneracional := 80

/-- [TRLGSS 308.1.b)] Cuota mensual: el tipo total aplicado a la base de cotización elegida. -/
def cuotaMensual (t : Tipos) (base : Centimos) : Centimos :=
  aplicarPB base t.total

/-- [TRLGSS 308.1.b)] Cuota anual: doce mensualidades. -/
def cuotaAnual (t : Tipos) (base : Centimos) : Centimos :=
  12 * cuotaMensual t base

/-- [ORDEN-PJC-178/2025 18.2] En 2025 el tipo total es el 31,40 % de la base. -/
theorem tipo_total_2025 : tipos2025.total = 3140 := by
  decide

/-- [TRLGSS 308.1.b)] La cuota mensual es monótona en la base: cotizar por una base mayor nunca da una
cuota menor. -/
theorem cuotaMensual_monotona (t : Tipos) {a b : Centimos} (h : a ≤ b) :
    cuotaMensual t a ≤ cuotaMensual t b := by
  unfold cuotaMensual
  exact Nat.div_le_div_right (Nat.mul_le_mul_right t.total h)

/-- [TRLGSS 308.1.b)] La cuota anual es monótona en la base, por serlo la mensual. -/
theorem cuotaAnual_monotona (t : Tipos) {a b : Centimos} (h : a ≤ b) :
    cuotaAnual t a ≤ cuotaAnual t b := by
  unfold cuotaAnual
  exact Nat.mul_le_mul_left 12 (cuotaMensual_monotona t h)

/-! ## Cuota reducida por inicio de actividad (tarifa plana) -/

/-- [LETA 38ter.1] [LETA 38ter.2] [RDLEY13/2022 DT5] Cuota reducida por inicio de actividad: 80 € al
mes durante los doce primeros meses, prorrogables otros doce si los rendimientos quedan por debajo del
salario mínimo interprofesional anual. -/
structure CuotaReducida where
  /-- [RDLEY13/2022 DT5] Cuantía mensual de la cuota reducida: 80 € para los ejercicios 2023 a 2025. -/
  cuantiaMensual : Centimos := 8000
  /-- [LETA 38ter.1] Meses del primer periodo de cuota reducida. -/
  mesesIniciales : Nat := 12
  /-- [LETA 38ter.2] Meses de la prórroga, si los rendimientos no llegan al salario mínimo. -/
  mesesProrroga : Nat := 12
  deriving Repr, DecidableEq

/-- [RDLEY13/2022 DT5] Cuota reducida del periodo 2023 a 2025. -/
def cuotaReducida2025 : CuotaReducida := {}

/-- [LETA 38ter.2] Salario mínimo anual frente a los rendimientos de los dos años naturales que puede
abarcar el segundo periodo de cuota reducida: el párrafo segundo exige que el requisito «se deba cumplir
en cada uno de ellos» cuando ese periodo abarque parte de dos años naturales. Si el periodo cae entero
en un año natural, los dos rendimientos son el del mismo año. -/
structure AniosDeProrroga where
  /-- Salario mínimo interprofesional en cómputo anual: 16.576 € en 2025 (Real Decreto 87/2025, de 11
  de febrero; BOE-A-2025-2576). -/
  smiAnual : Centimos := 1657600
  /-- Rendimientos netos anuales del primer año natural que abarca el segundo periodo. -/
  rendimientoPrimerAnio : Centimos
  /-- Rendimientos netos anuales del segundo año natural; coincide con el primero si el periodo no cruza
  de año. -/
  rendimientoSegundoAnio : Centimos
  deriving Repr, DecidableEq

/-- [LETA 38ter.2] ¿Quedan los rendimientos por debajo del salario mínimo anual en **cada uno** de los
años naturales del segundo periodo? Basta con superarlo en uno para que decaiga la prórroga. -/
def AniosDeProrroga.bajoElSmi (a : AniosDeProrroga) : Bool :=
  a.rendimientoPrimerAnio < a.smiAnual && a.rendimientoSegundoAnio < a.smiAnual

/-- [LETA 38ter.1] [LETA 38ter.2] Meses de cuota reducida: doce, más otros doce si los rendimientos
netos anuales quedan por debajo del salario mínimo interprofesional anual en cada uno de los años que
abarca el segundo periodo. -/
def mesesConCuotaReducida (c : CuotaReducida) (a : AniosDeProrroga) : Nat :=
  if a.bajoElSmi then c.mesesIniciales + c.mesesProrroga else c.mesesIniciales

/-- [LETA 38ter.1] [LETA 38ter.2] Meses de cuota reducida que corresponden a un año natural: los que
restan del periodo de reducción —doce meses naturales completos, o veinticuatro con la prórroga— una
vez descontados los ya disfrutados en años anteriores, sin pasar de los doce meses del año. -/
def mesesReducidosEnElAnio (c : CuotaReducida) (a : AniosDeProrroga) (mesesYaDisfrutados : Nat) : Nat :=
  min 12 (mesesConCuotaReducida c a - mesesYaDisfrutados)

/-- [LETA 38ter.1] [LETA 38ter.2] Cuota de un año natural con la cuota reducida: los meses de reducción
que caen en el año a 80 € y los restantes a la cuota ordinaria. Un año natural solo tiene doce
mensualidades, así que los dos periodos de reducción —1.920 € en total— se reparten en dos años. -/
def cuotaAnualConCuotaReducida (c : CuotaReducida) (t : Tipos) (base : Centimos)
    (a : AniosDeProrroga) (mesesYaDisfrutados : Nat := 0) : Centimos :=
  let meses := mesesReducidosEnElAnio c a mesesYaDisfrutados
  meses * c.cuantiaMensual + (12 - meses) * cuotaMensual t base

/-- [LETA 38ter.6] [TRLGSS 308.1.c.3.ª] ¿Se regulariza la cuota reducida de un mes? Durante el primer
periodo no se regulariza; durante la prórroga, solo si los rendimientos del año natural en que cae el mes
alcanzan el salario mínimo anual, porque «la cotización reducida en el año en que concurra esta
circunstancia será objeto de la regularización correspondiente» (párrafos segundo y tercero). Agotado el
periodo, la cotización vuelve a la regla general y siempre se regulariza. La función dice solo si
procede, no por cuánto: el importe se calcula en `rendimientoImputableRegularizacion` sobre los meses
afectados de ese año. -/
def sujetoARegularizacion (c : CuotaReducida) (smiAnual rendimientoDelAnioDelMes : Centimos)
    (mes : Nat) : Bool :=
  if mes ≤ c.mesesIniciales then false
  else if mes ≤ c.mesesIniciales + c.mesesProrroga then smiAnual ≤ rendimientoDelAnioDelMes
  else true

/-- [LETA 38ter.6] Rendimientos que se toman en consideración para regularizar el año en que se supera el
salario mínimo durante la prórroga: «de los rendimientos obtenidos durante el año en que se supere dicho
importe, para la regularización se tomará en consideración la parte proporcional, de dichos rendimientos,
correspondiente a los meses afectados por la reducción». -/
def rendimientoImputableRegularizacion (rendimientoAnual : Centimos) (mesesAfectados : Nat) : Centimos :=
  rendimientoAnual * mesesAfectados / 12

/-- [LETA 38ter, párrafo introductorio] [LETA 38ter.4] Años de baja exigidos para volver a la cuota
reducida: dos con carácter general y tres si se disfrutaron las reducciones en el alta anterior. -/
def aniosDeBajaExigidos (disfrutoReduccionesAntes : Bool) : Nat :=
  if disfrutoReduccionesAntes then 3 else 2

/-- [LETA 38ter.5] Base de las prestaciones durante la cuota reducida: la base mínima del tramo inferior
de la tabla general. -/
def basePrestacionesCuotaReducida : Centimos := general1.baseMinima

/-- [LETA 38ter.2] Si en alguno de los dos años naturales se alcanza el salario mínimo anual no hay
prórroga: solo doce meses, porque el requisito se exige en cada uno de ellos. -/
theorem sin_prorroga_si_algun_anio_alcanza_el_smi (c : CuotaReducida) (a : AniosDeProrroga)
    (h : a.smiAnual ≤ a.rendimientoPrimerAnio ∨ a.smiAnual ≤ a.rendimientoSegundoAnio) :
    mesesConCuotaReducida c a = c.mesesIniciales := by
  have hb : a.bajoElSmi = false := by
    rcases h with h' | h' <;> simp [AniosDeProrroga.bajoElSmi, Nat.not_lt.mpr h']
  simp [mesesConCuotaReducida, hb]

/-- [LETA 38ter.2] Con rendimientos por debajo del salario mínimo en cada uno de los dos años la cuota
reducida dura los dos periodos. -/
theorem con_prorroga_bajo_el_smi (c : CuotaReducida) (a : AniosDeProrroga)
    (h1 : a.rendimientoPrimerAnio < a.smiAnual) (h2 : a.rendimientoSegundoAnio < a.smiAnual) :
    mesesConCuotaReducida c a = c.mesesIniciales + c.mesesProrroga := by
  have hb : a.bajoElSmi = true := by
    simp [AniosDeProrroga.bajoElSmi, h1, h2]
  simp [mesesConCuotaReducida, hb]

/-- [LETA 38ter.1] Un año natural no admite más de doce mensualidades de cuota reducida. -/
theorem mesesReducidosEnElAnio_no_supera_doce (c : CuotaReducida) (a : AniosDeProrroga)
    (mesesYaDisfrutados : Nat) :
    mesesReducidosEnElAnio c a mesesYaDisfrutados ≤ 12 := by
  unfold mesesReducidosEnElAnio
  exact Nat.min_le_left _ _

/-- [LETA 38ter.6] La prorrata del año en que se supera el salario mínimo nunca imputa más rendimientos
que los del propio año. -/
theorem rendimientoImputable_no_supera_el_anual (rendimientoAnual : Centimos) {mesesAfectados : Nat}
    (h : mesesAfectados ≤ 12) :
    rendimientoImputableRegularizacion rendimientoAnual mesesAfectados ≤ rendimientoAnual := by
  unfold rendimientoImputableRegularizacion
  calc rendimientoAnual * mesesAfectados / 12
      ≤ rendimientoAnual * 12 / 12 := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
    _ = rendimientoAnual := Nat.mul_div_cancel rendimientoAnual (by decide)

/-- [LETA 38ter.1] La cuota reducida es más barata que la cuota ordinaria de la base mínima más baja de
la tabla: es la razón de ser de la reducción. -/
theorem cuota_reducida_menor_que_la_ordinaria :
    cuotaReducida2025.cuantiaMensual < cuotaMensual tipos2025 general1.baseMinima := by
  decide

/-- [LETA 38ter.6] Durante los doce primeros meses de cuota reducida no hay regularización. -/
theorem cuota_reducida_sin_regularizacion (c : CuotaReducida) (smiAnual rendimientoDelAnioDelMes : Centimos)
    {mes : Nat} (h : mes ≤ c.mesesIniciales) :
    sujetoARegularizacion c smiAnual rendimientoDelAnioDelMes mes = false := by
  unfold sujetoARegularizacion
  rw [ite_eq_left h]

/-! ## Regularización anual -/

/-- Resultado de la regularización del art. 308.1.c): nada que ajustar, diferencia a ingresar o
devolución de oficio. -/
inductive Regularizacion where
  /-- La base provisional ya está dentro de los límites del tramo. -/
  | ninguna
  /-- Diferencia a ingresar porque la base provisional era inferior a la mínima del tramo. -/
  | aIngresar (importe : Centimos)
  /-- Devolución de oficio porque la base provisional era superior a la máxima del tramo. -/
  | aDevolver (importe : Centimos)
  deriving Repr, DecidableEq

/-- Importe de la regularización, sea a ingresar o a devolver. -/
def Regularizacion.importe : Regularizacion → Centimos
  | .ninguna => 0
  | .aIngresar i => i
  | .aDevolver i => i

/-- Saldo de la regularización: positivo si hay que ingresar y negativo si hay que devolver. -/
def Regularizacion.saldo : Regularizacion → Saldo
  | .ninguna => 0
  | .aIngresar i => (i : Int)
  | .aDevolver i => -(i : Int)

/-- [RDLEY13/2022 DT6] [ORDEN-PJC-178/2025 18.5] Requisitos para conservar una base de cotización
superior a la que correspondería por razón de los rendimientos sin que se practique la devolución.
No son una opción general: la DT 6.ª solo alcanza a «los trabajadores por cuenta propia o autónomos que
a 31 de diciembre de 2022 vinieren cotizando por una base de cotización superior a la que les
correspondería por razón de sus rendimientos», y el art. 18.5 de la Orden añade «y no hayan modificado
su base con posterioridad». -/
structure BaseSuperiorDT6 where
  /-- A 31 de diciembre de 2022 cotizaba por una base superior a la que le correspondía por razón de sus
  rendimientos ([RDLEY13/2022 DT6]). -/
  cotizabaSuperiorA312122 : Bool
  /-- No ha modificado su base de cotización con posterioridad ([ORDEN-PJC-178/2025 18.5]). -/
  sinModificacionPosterior : Bool
  deriving Repr, DecidableEq

/-- [RDLEY13/2022 DT6] [ORDEN-PJC-178/2025 18.5] ¿Se cumplen los dos requisitos de la DT 6.ª? -/
def BaseSuperiorDT6.conservable (b : BaseSuperiorDT6) : Bool :=
  b.cotizabaSuperiorA312122 && b.sinModificacionPosterior

/-- ¿Inhibe la devolución la base superior conservada? Solo si se conserva y cumple los dos requisitos
de la DT 6.ª. -/
def conservaBaseSuperiorValida (conservada : Option BaseSuperiorDT6) : Bool :=
  match conservada with
  | none => false
  | some b => b.conservable

/-- [TRLGSS 308.1.c.3.ª] [TRLGSS 308.1.c.4.ª] [RDLEY13/2022 DT6] Regularización: si la base
provisional queda por debajo de la mínima del tramo se ingresa la diferencia de cuotas; si queda por
encima de la máxima se devuelve de oficio la diferencia, salvo que el autónomo conserve una base
superior al amparo de la DT 6.ª, que exige haber cotizado por base superior a 31 de diciembre de 2022 y
no haberla modificado después. Quien no cumple esos requisitos no puede oponerse a la devolución:
mantener una base superior no es una opción general. Dentro del tramo no hay ajuste. -/
def regularizacion (t : Tipos) (baseProvisional : Centimos) (tramo : Tramo)
    (conservada : Option BaseSuperiorDT6) : Regularizacion :=
  if baseProvisional < tramo.baseMinima then
    .aIngresar (cuotaMensual t tramo.baseMinima - cuotaMensual t baseProvisional)
  else if tramo.baseMaxima < baseProvisional then
    if conservaBaseSuperiorValida conservada then .ninguna
    else .aDevolver (cuotaMensual t baseProvisional - cuotaMensual t tramo.baseMaxima)
  else .ninguna

/-- [TRLGSS 308.1.c.5.ª] Base de cotización definitiva de quien no presenta la declaración del IRPF o no
declara ingresos en estimación directa: la base mínima del grupo de cotización 7 del Régimen General. -/
def baseDefinitivaSinDeclaracion (baseMinimaRG7 : Centimos) : Centimos :=
  baseMinimaRG7

/-- [TRLGSS 308.1.c.3.ª] Si la base provisional está dentro de los límites del tramo no hay nada que
regularizar. -/
theorem regularizacion_sin_ajuste (t : Tipos) (b : Centimos) (tramo : Tramo)
    (conservada : Option BaseSuperiorDT6) (hmin : tramo.baseMinima ≤ b) (hmax : b ≤ tramo.baseMaxima) :
    regularizacion t b tramo conservada = .ninguna := by
  unfold regularizacion
  rw [ite_eq_right (Nat.not_lt.mpr hmin), ite_eq_right (Nat.not_lt.mpr hmax)]

/-- [TRLGSS 308.1.c.4.ª] Si la base provisional era inferior a la mínima del tramo, la diferencia se
ingresa: la cuota de la base mínima menos la cuota efectivamente pagada. -/
theorem regularizacion_a_ingresar (t : Tipos) (b : Centimos) (tramo : Tramo)
    (conservada : Option BaseSuperiorDT6) (h : b < tramo.baseMinima) :
    regularizacion t b tramo conservada =
      .aIngresar (cuotaMensual t tramo.baseMinima - cuotaMensual t b) := by
  unfold regularizacion
  rw [ite_eq_left h]

/-- [TRLGSS 308.1.c.4.ª] Si la base provisional era superior a la máxima del tramo, la Tesorería
devuelve de oficio la diferencia. -/
theorem regularizacion_a_devolver (t : Tipos) (b : Centimos) (tramo : Tramo)
    (hmin : tramo.baseMinima ≤ b) (h : tramo.baseMaxima < b) :
    regularizacion t b tramo none =
      .aDevolver (cuotaMensual t b - cuotaMensual t tramo.baseMaxima) := by
  unfold regularizacion
  rw [ite_eq_right (Nat.not_lt.mpr hmin), ite_eq_left h]
  simp [conservaBaseSuperiorValida]

/-- [RDLEY13/2022 DT6] [ORDEN-PJC-178/2025 18.5] Quien conserva una base superior cumpliendo los dos
requisitos de la DT 6.ª mantiene su base y no recibe la devolución aunque supere la máxima del tramo. -/
theorem mantener_base_superior_no_devuelve (t : Tipos) (b : Centimos) (tramo : Tramo)
    (bs : BaseSuperiorDT6) (hcons : bs.conservable = true)
    (hmin : tramo.baseMinima ≤ b) (h : tramo.baseMaxima < b) :
    regularizacion t b tramo (some bs) = .ninguna := by
  unfold regularizacion
  rw [ite_eq_right (Nat.not_lt.mpr hmin), ite_eq_left h]
  simp [conservaBaseSuperiorValida, hcons]

/-- [RDLEY13/2022 DT6] [ORDEN-PJC-178/2025 18.5] Sin los requisitos de la DT 6.ª la base superior no
ampara al autónomo: la devolución se practica igual y no puede oponerse a ella. -/
theorem sin_requisitos_dt6_se_devuelve (t : Tipos) (b : Centimos) (tramo : Tramo)
    (bs : BaseSuperiorDT6) (hcons : bs.conservable = false)
    (hmin : tramo.baseMinima ≤ b) (h : tramo.baseMaxima < b) :
    regularizacion t b tramo (some bs) =
      .aDevolver (cuotaMensual t b - cuotaMensual t tramo.baseMaxima) := by
  unfold regularizacion
  rw [ite_eq_right (Nat.not_lt.mpr hmin), ite_eq_left h]
  simp [conservaBaseSuperiorValida, hcons]

/-- [TRLGSS 308.1.c.4.ª] La diferencia a ingresar nunca supera la cuota de la base mínima del tramo:
solo se paga lo que faltó. -/
theorem ingreso_no_supera_cuota_de_la_minima (t : Tipos) (b : Centimos) (tramo : Tramo)
    (h : b < tramo.baseMinima) :
    (regularizacion t b tramo none).importe ≤ cuotaMensual t tramo.baseMinima := by
  rw [regularizacion_a_ingresar t b tramo none h]
  exact Nat.sub_le _ _

/-- [TRLGSS 308.1.c.4.ª] La devolución nunca supera lo cotizado de más respecto de la cuota de la base
máxima del tramo. -/
theorem devolucion_no_supera_lo_cotizado (t : Tipos) (b : Centimos) (tramo : Tramo)
    (hmin : tramo.baseMinima ≤ b) (h : tramo.baseMaxima < b) :
    (regularizacion t b tramo none).importe ≤ cuotaMensual t b := by
  rw [regularizacion_a_devolver t b tramo hmin h]
  exact Nat.sub_le _ _

/-- [TRLGSS 308.1.c.4.ª] Con la base por debajo de la mínima del tramo solo cabe ingresar: la
regularización no puede ser una devolución. -/
theorem bajo_la_minima_no_devuelve (t : Tipos) (b : Centimos) (tramo : Tramo)
    (conservada : Option BaseSuperiorDT6) (h : b < tramo.baseMinima) (i : Centimos) :
    regularizacion t b tramo conservada ≠ .aDevolver i := by
  rw [regularizacion_a_ingresar t b tramo conservada h]
  intro hc
  cases hc

/-- [TRLGSS 308.1.c.4.ª] Con la base por encima de la máxima del tramo solo cabe devolver: la
regularización no puede ser un ingreso. -/
theorem sobre_la_maxima_no_ingresa (t : Tipos) (b : Centimos) (tramo : Tramo)
    (hmin : tramo.baseMinima ≤ b) (h : tramo.baseMaxima < b) (i : Centimos) :
    regularizacion t b tramo none ≠ .aIngresar i := by
  rw [regularizacion_a_devolver t b tramo hmin h]
  intro hc
  cases hc

/-! ## Plazos -/

/-- Año bisiesto según la regla del calendario gregoriano: los múltiplos de cuatro lo son, salvo los
múltiplos de cien que no lo son de cuatrocientos. -/
def esBisiesto (anio : Nat) : Bool :=
  anio % 4 == 0 && (anio % 100 != 0 || anio % 400 == 0)

/-- Días del mes `mes` del año `anio`; cero si el mes no existe. -/
def diasDelMes (anio mes : Nat) : Nat :=
  match mes with
  | 1 => 31
  | 2 => if esBisiesto anio then 29 else 28
  | 3 => 31
  | 4 => 30
  | 5 => 31
  | 6 => 30
  | 7 => 31
  | 8 => 31
  | 9 => 30
  | 10 => 31
  | 11 => 30
  | 12 => 31
  | _ => 0

/-- [TRLGSS 308.1.c.4.ª] Último día del mes siguiente al de una fecha. -/
def ultimoDiaDelMesSiguiente (f : Fecha) : Fecha :=
  let anio := if f.mes = 12 then f.anio + 1 else f.anio
  let mes := if f.mes = 12 then 1 else f.mes + 1
  ⟨anio, mes, diasDelMes anio mes⟩

/-- [TRLGSS 308.1.c.4.ª] La diferencia se ingresa «hasta el último día del mes siguiente a aquel en que
se le notifique el resultado de la regularización»: el vencimiento es el último día de ese mes, no el
mismo día del mes siguiente. -/
def plazoIngresoDiferencia (notificacion : Fecha) : Fecha :=
  ultimoDiaDelMesSiguiente notificacion

/-- [TRLGSS 308.1.c.4.ª] La devolución se efectúa «antes del 30 de abril del ejercicio siguiente a aquel
en que la correspondiente Administración tributaria haya comunicado los rendimientos computables». -/
def fechaLimiteDevolucion (anioComunicacion : Nat) : Fecha :=
  ⟨anioComunicacion + 1, 4, 30⟩

/-! ## Comprobaciones -/

-- Rendimiento neto computable

/-- 15.000 € de rendimiento neto y 3.000 € de cuotas: computable de 18.000 €, deducción del 7 % de
1.260 € y 16.740 € computables. -/
example : rendimientoComputable {} .personaFisica 365 1500000 300000 = 1674000 := by decide

/-- El autónomo societario con noventa días en alta deduce el 3 %: 540 € sobre 18.000 €. -/
example : rendimientoComputable {} .societario 90 1500000 300000 = 1746000 := by decide

/-- Con ochenta y nueve días en alta el societario no llega al 3 % y deduce el 7 %. -/
example : rendimientoComputable {} .societario 89 1500000 300000 = 1674000 := by decide

/-- La deducción genérica del societario es del 3 % sobre el rendimiento computable. -/
example : deduccionGastos {} 300 1500000 300000 = 54000 := by decide

/-- Con la lectura contraria la deducción se calcula solo sobre el rendimiento neto. -/
example : deduccionGastos { deduccionSobreCuotas := false } 700 1500000 300000 = 105000 := by decide

/-- El porcentaje aplicable pasa de 300 a 700 puntos básicos justo al llegar a los noventa días. -/
example : deduccionGastosGenericos .societario 90 = 300 := by decide
example : deduccionGastosGenericos .societario 89 = 700 := by decide

/-- En estimación objetiva no se suman las cuotas: 10.000 € de rendimiento neto previo dan 9.300 €
computables. -/
example : rendimientoComputableDe {} .objetiva .personaFisica 365 0 300000 1000000 0 = 930000 := by
  decide

/-- En las actividades agrícolas de estimación objetiva se parte del rendimiento neto minorado y se
aplica el 3 % del societario: 4.850 € sobre 5.000 €. -/
example : rendimientoComputableDe {} .objetivaAgraria .societario 120 0 0 0 500000 = 485000 := by
  decide

/-- El promedio mensual reparte el computable en doce mensualidades, con truncamiento al céntimo. -/
example : promedioMensual 1674000 = 139500 := by decide
example : promedioMensual 1674050 = 139504 := by decide

-- Tablas

/-- Por debajo de 670 €/mes se aplica el tramo 1 de la tabla reducida. -/
example : tramoDe tablaReducida2025 50000 = some reducida1 := by decide

/-- 1.166,69 €/mes sigue en el tramo 3 de la tabla reducida. -/
example : tramoDe tablaReducida2025 116669 = some reducida3 := by decide

/-- 1.166,70 €/mes ya no cae en la tabla reducida: es el límite inferior de la general. -/
example : tramoDe tablaReducida2025 116670 = none := by decide

/-- 1.166,70 €/mes cae en el tramo 1 de la tabla general. -/
example : tramoDe tablaGeneral2025 116670 = some general1 := by decide

/-- 4.050 €/mes es el último rendimiento del tramo 10; 4.050,01 € pasa al tramo 11. -/
example : tramoDe tablaGeneral2025 405000 = some general10 := by decide
example : tramoDe tablaGeneral2025 405001 = some general11 := by decide

/-- Por encima de 6.000 €/mes se aplica el tramo 12, que no tiene tope de rendimientos. -/
example : tramoDe tablaGeneral2025 700000 = some general12 := by decide

/-- Con la deducción sobre el computable, 15.054 € de rendimiento neto y 4.000 € de cuotas dan un
promedio de 1.476,68 € y el tramo 2 de la tabla general. -/
example : tramoAplicable (promedioMensual (rendimientoComputable {} .personaFisica 365 1505400 400000)) =
    some general2 := by decide

/-- Con la deducción solo sobre el rendimiento neto, el mismo autónomo sube al tramo 3. -/
example : tramoAplicable
    (promedioMensual (rendimientoComputable { deduccionSobreCuotas := false } .personaFisica 365
      1505400 400000)) = some general3 := by decide

/-- La tabla reducida se usa por debajo del límite de la general y no a partir de él. -/
example : tablaAplicable 116669 = tablaReducida2025 := by decide
example : tablaAplicable 116670 = tablaGeneral2025 := by decide

/-- Los tramos 11 y 12 de la tabla general comparten la base máxima del régimen, 4.909,50 €/mes. -/
example : general11.baseMaxima = 490950 := by decide
example : general12.baseMaxima = 490950 := by decide

/-- La base mínima del tramo 12 supera la del tramo 11: cotizar más arriba nunca es más barato. -/
example : general11.baseMinima < general12.baseMinima := by decide

/-- Cada tramo contiene su base mínima y su base máxima, de modo que siempre hay base elegible. -/
example : general4.admiteBase general4.baseMinima := by decide
example : ¬ general4.admiteBase 200000 := by decide

/-- El límite inferior de la tabla general de 2025 no es la base mínima del grupo 7 del Régimen
General de ese año: la tabla mantiene el importe de 2023, pese a que el art. 308.1 remite al de la base
mínima del Régimen General. -/
example : limiteInferiorTablaGeneral2025 = 116670 := by decide
example : limiteInferiorTablaGeneral2025 < baseMinimaGrupo7RG2025 := by decide

/-- El tramo del societario con noventa días se rebaja al 3 % y el suelo de su base es la mínima del
grupo 7 del Régimen General; antes de esos noventa días rige la base elegida. -/
example : baseMinimaSocietario 90 baseMinimaGrupo7RG2025 (euros 800) = baseMinimaGrupo7RG2025 := by
  decide
example : baseMinimaSocietario 89 baseMinimaGrupo7RG2025 (euros 800) = euros 800 := by decide
example : baseMinimaSocietario 90 baseMinimaGrupo7RG2025 (euros 1500) = euros 1500 := by decide

/-- El suelo transitorio de 2025 para el societario es la base de 1.000 € de la DT 7.ª, no la mínima del
grupo 7 del Régimen General: solo se aplica acreditados los noventa días en alta. -/
example : baseMinimaSocietario 90 baseMinimaSocietario2025 (euros 800) = euros 1000 := by decide
example : baseMinimaSocietario 89 baseMinimaSocietario2025 (euros 800) = euros 800 := by decide
example : baseMinimaSocietario 90 baseMinimaSocietario2025 (euros 1200) = euros 1200 := by decide

-- Tipos y cuota

/-- El tipo total de 2025 es el 31,40 % de la base. -/
example : tipos2025.total = 3140 := by decide

/-- Cuota mensual de la base mínima más baja (653,59 €): 205,22 €. -/
example : cuotaMensual tipos2025 65359 = 20522 := by decide

/-- Cuota mensual de la base mínima del tramo 1 de la tabla general (950,98 €): 298,60 €. -/
example : cuotaMensual tipos2025 95098 = 29860 := by decide

/-- Cuota mensual de la base máxima del régimen (4.909,50 €): 1.541,58 €. -/
example : cuotaMensual tipos2025 490950 = 154158 := by decide

/-- Cuota anual de la base mínima del tramo 1 de la tabla general: doce mensualidades. -/
example : cuotaAnual tipos2025 95098 = 358320 := by decide

/-- El mecanismo de equidad intergeneracional se suma a los cuatro conceptos clásicos. -/
example : tipos2025.contingenciasComunes + tipos2025.contingenciasProfesionales +
    tipos2025.ceseActividad + tipos2025.formacionProfesional = 3060 := by decide

-- Cuota reducida

/-- La cuota reducida de 2025 son 80 € al mes. -/
example : cuotaReducida2025.cuantiaMensual = 8000 := by decide

/-- Con rendimientos por debajo del salario mínimo de 2025 (16.576 €) en los dos años naturales, la
cuota reducida dura veinticuatro meses. -/
example : mesesConCuotaReducida cuotaReducida2025
    { rendimientoPrimerAnio := 1200000, rendimientoSegundoAnio := 1200000 } = 24 := by decide

/-- Alcanzado el salario mínimo en uno de los dos años, la cuota reducida se queda en doce meses. -/
example : mesesConCuotaReducida cuotaReducida2025
    { rendimientoPrimerAnio := 1657600, rendimientoSegundoAnio := 1657600 } = 12 := by decide

/-- El requisito se exige en cada año: basta con superar el salario mínimo en el segundo para que no
haya prórroga, aunque en el primero se quede muy por debajo. -/
example : mesesConCuotaReducida cuotaReducida2025
    { rendimientoPrimerAnio := 1200000, rendimientoSegundoAnio := 1700000 } = 12 := by decide

/-- Doce meses de cuota reducida: 960 € de cuota anual, sin cuota ordinaria. -/
example : cuotaAnualConCuotaReducida cuotaReducida2025 tipos2025 95098
    { rendimientoPrimerAnio := 2000000, rendimientoSegundoAnio := 2000000 } = 96000 := by decide

/-- Los dos periodos de reducción —veinticuatro mensualidades de 80 €— suman 1.920 € que se reparten en
dos años naturales: 960 € por año, porque un año solo tiene doce mensualidades. -/
example : 12 * cuotaReducida2025.cuantiaMensual = 96000 := by decide
example : 2 * (12 * cuotaReducida2025.cuantiaMensual) = 192000 := by decide
example : cuotaAnualConCuotaReducida cuotaReducida2025 tipos2025 95098
    { rendimientoPrimerAnio := 1200000, rendimientoSegundoAnio := 1200000 } 12 = 96000 := by decide

/-- El año en que se agota la reducción paga solo los meses que le quedan: con diecinueve ya disfrutados
quedan cinco a 80 € y siete a la cuota ordinaria de 298,60 €. -/
example : cuotaAnualConCuotaReducida cuotaReducida2025 tipos2025 95098
    { rendimientoPrimerAnio := 1200000, rendimientoSegundoAnio := 1200000 } 19 =
      5 * 8000 + 7 * 29860 := by decide

/-- Agotado el periodo de reducción, el año se paga entero a la cuota ordinaria. -/
example : cuotaAnualConCuotaReducida cuotaReducida2025 tipos2025 95098
    { rendimientoPrimerAnio := 1200000, rendimientoSegundoAnio := 1200000 } 24 = 12 * 29860 := by
  decide

/-- Con el rendimiento computable (16.740 €) se supera el salario mínimo anual de 16.576 € y la cuota
reducida no se prorroga. -/
example : mesesConCuotaReducida cuotaReducida2025
    { rendimientoPrimerAnio := rendimientoParaProrroga {} .personaFisica 365 1500000 300000
      rendimientoSegundoAnio := rendimientoParaProrroga {} .personaFisica 365 1500000 300000 } =
      12 := by decide

/-- Con la lectura del rendimiento neto (15.000 €), el mismo autónomo sí prorroga doce meses más. -/
example : mesesConCuotaReducida cuotaReducida2025
    { rendimientoPrimerAnio :=
        rendimientoParaProrroga { prorrogaSobreComputable := false } .personaFisica 365 1500000 300000
      rendimientoSegundoAnio :=
        rendimientoParaProrroga { prorrogaSobreComputable := false } .personaFisica 365 1500000 300000 } =
      24 := by decide

/-- Los seis primeros meses no se regularizan; en la prórroga, tampoco los de un año que se queda por
debajo del salario mínimo. -/
example : sujetoARegularizacion cuotaReducida2025 1657600 1200000 6 = false := by decide
example : sujetoARegularizacion cuotaReducida2025 1657600 1200000 13 = false := by decide

/-- La cuota reducida de los meses del año que supera el salario mínimo sí se regulariza, aunque el otro
año del segundo periodo se quede por debajo. -/
example : sujetoARegularizacion cuotaReducida2025 1657600 1700000 13 = true := by decide

/-- Agotados los dos periodos, la cotización vuelve a la regla general y sí se regulariza. -/
example : sujetoARegularizacion cuotaReducida2025 1657600 1200000 25 = true := by decide

/-- La prorrata del art. 38 ter.6 se aplica solo a los meses afectados por la reducción: los ocho meses
de un año de 20.000 € que computan son 13.333,33 €. -/
example : rendimientoImputableRegularizacion 2000000 8 = 1333333 := by decide
example : rendimientoImputableRegularizacion 2000000 12 = 2000000 := by decide

/-- Quien disfrutó antes de la cuota reducida espera tres años de baja, no dos. -/
example : aniosDeBajaExigidos true = 3 := by decide
example : aniosDeBajaExigidos false = 2 := by decide

-- Regularización

/-- Base provisional de 900 € en el tramo 1 de la general (mínima 950,98 €): se ingresa la diferencia. -/
example : (regularizacion tipos2025 90000 general1 none).importe =
    cuotaMensual tipos2025 95098 - cuotaMensual tipos2025 90000 := by decide

/-- 900 € de base en el tramo 1 dan una diferencia a ingresar de 16 € al mes. -/
example : (regularizacion tipos2025 90000 general1 none).importe = 1600 := by decide

/-- Base provisional de 1.200 € en el tramo 1 (950,98 € a 1.300 €): está dentro y no hay ajuste. -/
example : regularizacion tipos2025 120000 general1 none = .ninguna := by decide

/-- Base provisional de 2.000 € en el tramo 1 (máxima 1.300 €): se devuelve la diferencia. -/
example : (regularizacion tipos2025 200000 general1 none).importe =
    cuotaMensual tipos2025 200000 - cuotaMensual tipos2025 130000 := by decide

/-- 2.000 € de base en el tramo 1 dan una devolución de 219,80 € al mes. -/
example : (regularizacion tipos2025 200000 general1 none).importe = 21980 := by decide

/-- Con la base superior de la DT 6.ª —cotizaba por encima a 31 de diciembre de 2022 y no la ha
modificado después— no hay devolución. -/
example : regularizacion tipos2025 200000 general1
    (some { cotizabaSuperiorA312122 := true, sinModificacionPosterior := true }) = .ninguna := by decide

/-- No basta con haber cotizado por base superior en 2022: si después se modificó la base, la devolución
se practica igual ([ORDEN-PJC-178/2025 18.5]). -/
example : (regularizacion tipos2025 200000 general1
    (some { cotizabaSuperiorA312122 := true, sinModificacionPosterior := false })).importe = 21980 := by
  decide

/-- Tampoco basta con no haber modificado la base si en 2022 no se cotizaba por encima de lo que
correspondía: mantener la base superior no es una opción general. -/
example : (regularizacion tipos2025 200000 general1
    (some { cotizabaSuperiorA312122 := false, sinModificacionPosterior := true })).importe = 21980 := by
  decide

/-- El saldo es positivo si se ingresa y negativo si se devuelve. -/
example : (regularizacion tipos2025 90000 general1 none).saldo = 1600 := by decide
example : (regularizacion tipos2025 200000 general1 none).saldo = -21980 := by decide

/-- El alta de oficio cotiza por la base mínima del tramo 1 de la tabla general. -/
example : baseProvisionalDeOficio = general1.baseMinima := by decide

/-- Quien no presenta la declaración del IRPF cotiza por la base mínima del grupo 7. -/
example : baseDefinitivaSinDeclaracion baseMinimaSocietario2025 = euros 1000 := by decide

-- Plazos

/-- Notificado en junio, el plazo de ingreso vence el último día de julio: no el 30, sino el 31. -/
example : plazoIngresoDiferencia ⟨2025, 6, 30⟩ = ⟨2025, 7, 31⟩ := by decide

/-- Notificado en diciembre, el plazo vence el último día de enero del año siguiente. -/
example : plazoIngresoDiferencia ⟨2025, 12, 15⟩ = ⟨2026, 1, 31⟩ := by decide

/-- Notificado en abril, el plazo vence el 31 de mayo. -/
example : plazoIngresoDiferencia ⟨2025, 4, 1⟩ = ⟨2025, 5, 31⟩ := by decide

/-- Notificado en enero de un año bisiesto, el plazo vence el 29 de febrero. -/
example : plazoIngresoDiferencia ⟨2024, 1, 10⟩ = ⟨2024, 2, 29⟩ := by decide

/-- Notificado en enero de un año no bisiesto, el plazo vence el 28 de febrero. -/
example : plazoIngresoDiferencia ⟨2025, 1, 10⟩ = ⟨2025, 2, 28⟩ := by decide

/-- El año 2100 no es bisiesto: es múltiplo de cien y no de cuatrocientos. -/
example : esBisiesto 2100 = false := by decide
example : esBisiesto 2000 = true := by decide

/-- Los rendimientos de 2024, comunicados por la Administración tributaria en 2025, se devuelven antes
del 30 de abril de 2026. -/
example : fechaLimiteDevolucion 2025 = ⟨2026, 4, 30⟩ := by decide

/-- La devolución de un ejercicio se cierra antes de que venza el plazo de ingreso de la regularización
del ejercicio siguiente. -/
example : Fecha.lt (fechaLimiteDevolucion 2024) ⟨2025, 6, 15⟩ = true := by decide

end LeyEspanola.Autonomos.CotizacionRETA
