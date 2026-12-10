import LeyEspanola.HaciendasLocales.Tipos
import LeyEspanola.HaciendasLocales.TributosLocales
import LeyEspanola.HaciendasLocales.TasasYContribuciones

/-!
# Flujos completos de liquidación de las haciendas locales

Este módulo no formaliza preceptos nuevos. Encadena, en escenarios de extremo a extremo, las
definiciones que ya declaran `LeyEspanola/HaciendasLocales/Tipos.lean`,
`LeyEspanola/HaciendasLocales/TributosLocales.lean` y
`LeyEspanola/HaciendasLocales/TasasYContribuciones.lean`, para comprobar que la liquidación local
se sostiene: que el resultado de cada paso alimenta al siguiente sin que ninguna definición se dé
por cumplida en falso y sin que la cadena pierda ni invente un céntimo. Cuando un paso no se puede
encadenar con la definición que lo formaliza, se dice aquí —y no se toca el otro módulo—.

Los flujos del texto refundido de la Ley Reguladora de las Haciendas Locales
(Real Decreto Legislativo 2/2004, de 5 de marzo, `BOE-A-2004-4214`, texto consolidado a
07/10/2026) son:

1. **IBI** ([TRLRHL 62], [TRLRHL 65], [TRLRHL 66.1], [TRLRHL 71.1], [TRLRHL 71.2], [TRLRHL 72.1],
   [TRLRHL 72.2], [TRLRHL 73]): valor catastral → reducción → base liquidable → tipo de gravamen →
   cuota íntegra → bonificación obligatoria → cuota líquida, con la exención del art. 62
   ([TRLRHL 62.1], [TRLRHL 62.2]) como primera puerta.
2. **IAE** ([TRLRHL 82.1.c)], [TRLRHL 84], [TRLRHL 86], [TRLRHL 87], [TRLRHL 88], [TRLRHL 89.2]):
   exención —en particular la del millón de euros de cifra de negocios ([TRLRHL 82.1.c), segundo
   guion])—, coeficiente de ponderación por tramos de cifra de negocios ([TRLRHL 86]), coeficiente
   de situación ([TRLRHL 87]), cuota tributaria ([TRLRHL 84]) y bonificación ([TRLRHL 88]); y, en su
   caso, prorrateo del alta ([TRLRHL 89.2]).
3. **ICIO** ([TRLRHL 100], [TRLRHL 101], [TRLRHL 102], [TRLRHL 103]): sujeción y exención → base
   imponible (coste de ejecución material) → tipo → bonificaciones sucesivas → liquidación
   definitiva sobre el coste real.
4. **IVTM** ([TRLRHL 92], [TRLRHL 93], [TRLRHL 95], [TRLRHL 96.3]): sujeción → exención → tarifa →
   coeficiente municipal → bonificación → prorrateo de la primera adquisición.
5. **IIVTNU o plusvalía municipal** ([TRLRHL 104], [TRLRHL 107], [TRLRHL 108]): no sujeción por el
   título → incremento real → valores del suelo → base objetiva frente a base real
   ([TRLRHL 107.5]) → base imponible → cuota, y el caso de la inexistencia de incremento
   ([TRLRHL 104.5]).
6. **Tasas** ([TRLRHL 20.1], [TRLRHL 23], [TRLRHL 24]): hecho imponible → cuantía —la del 1,5 por
   ciento de los ingresos brutos en las empresas de suministros ([TRLRHL 24.1.c)]) o la que fija la
   ordenanza ([TRLRHL 24.3.b)])— → tope del coste real o previsible ([TRLRHL 24.2]).
7. **Recurso de reposición local** ([TRLRHL 14.2]): acto de aplicación → vías de impugnación →
   plazo de interposición → suspensión → resolución y silencio.

Cada flujo se comprueba con escenarios concretos —un urbano con reducción y bonificación de
vivienda de protección oficial, un bien de interés cultural exento solo si se solicita, una sociedad
que no llega al millón y otra que lo alcanza justo, una obra con dos bonificaciones, un turismo con
el coeficiente máximo, una plusvalía con ganancia por encima y por debajo de la base objetiva y otra
sin incremento, una tasa de suministros y un recurso en plazo y fuera de él— y con los teoremas de
la última sección, «El expediente de liquidación local y la integración entre flujos», que van de un
paso al siguiente y de un flujo al otro.

Simplificación: la cuantía de las tasas que no son del régimen especial del art. 24.1.c) entra en el
flujo como un importe ya fijado por la ordenanza ([TRLRHL 24.3.b)]), porque el texto no da la tarifa:
la fija cada ayuntamiento. El flujo comprueba lo que sí dice la ley, que ese importe no exceda del
coste real o previsible del servicio ([TRLRHL 24.2]).
Caso: una tasa de 80 € sobre un servicio que cuesta 100 € cabe; la misma tasa sobre un servicio que
cuesta 60 € no cabe, y el flujo la rechaza con `una_tasa_por_encima_del_coste_no_cabe_en_el_tope`.
Fuente: TRLRHL arts. 24.2 y 24.3.b).

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: `cuotaLiquidaIBI` recibe las bonificaciones como un importe en céntimos
([TRLRHL 71.2]), pero el módulo solo formaliza los porcentajes de las bonificaciones obligatorias
([TRLRHL 73.1] a [TRLRHL 73.3]) y no la conversión de porcentaje a importe. El flujo la hace en
`LiquidacionIBI.importeDeLaBonificacion` con `aplicarPuntosBasicos` sobre la cuota íntegra y no toca
el otro módulo.
Caso: 150.000 € de base liquidable al 0,4 % dan 600 € de cuota íntegra; la bonificación del 50 % de
vivienda de protección oficial son 300 € y la cuota líquida 300 €.
Fuente: TRLRHL arts. 71.1, 71.2 y 73.2.

Desajuste del modelo: `cuotaIIVTNU` devuelve cero cuando no hay incremento ([TRLRHL 104.5]) y aplica
la base del art. 107.5, pero no consulta las no sujeciones por el título de los apartados 3 y 4 del
art. 104: `NoSujetaPorElTitulo` no aparece en ninguna definición de cuota. El flujo las consume en
`LiquidacionIIVTNU.cuotaDelFlujo`.
Caso: una aportación a la sociedad conyugal con un incremento real de 3.000 € y una base objetiva de
13.200 € al 30 % daría 3.960 € con `cuotaIIVTNU` y da 0 € en el flujo, porque el art. 104.3 la
declara no sujeta.
Fuente: TRLRHL arts. 104.3, 104.4 y 108.2.

Desajuste del modelo: ni `cuotaIVTMConCoeficiente` ([TRLRHL 95.4]) ni `cuotaTributariaIAE`
([TRLRHL 84]) consultan la exención del sujeto: reciben la cuota de tarifa y la multiplican. El
flujo pone la exención antes de la tarifa —`ExentoIVTM` en `LiquidacionIVTM.cuotaAnual` y
`ExentoIAE` en `LiquidacionIAE.cuotaLiquida`— para que un vehículo exento o una sociedad que no
llega al millón no devenguen cuota.
Caso: un turismo de 1.500 centésimas de caballo fiscal con el coeficiente 2,0 da 143,88 €; con la
exención por movilidad reducida del art. 93.1.e) da 0 €.
Fuente: TRLRHL arts. 84, 93.1 y 95.4.

Desajuste del modelo: `bonificacionMaximaObligatoria` y `maximoBonificacionIAE` dan los topes, pero
nada impide aplicar un porcentaje por encima en las cuentas del flujo. Los flujos de IBI e IAE
comprueban la admisibilidad con `BonificacionObligatoriaAdmisible` y `BonificacionIAEAdmisible` en
sus teoremas —`la_bonificacion_del_ibi_no_pasa_del_cien_por_cien` y
`la_bonificacion_del_iae_no_pasa_del_cien_por_cien`—; el dato sigue siendo un parámetro.
Caso: la bonificación de cooperativas agrarias del IBI admite hasta el 95 %; un 96 % no es admisible
y el teorema lo impide.
Fuente: TRLRHL arts. 73.3 y 88.

Interpretación: el flujo del ICIO aplica las bonificaciones en el orden en que las recibe
([TRLRHL 103.2]) porque el texto no fija un orden entre ellas y cada una opera sobre la cuota
resultante de la anterior, como ya hace `cuotaTrasLasBonificaciones`. Con dos bonificaciones del
95 % y del 90 % el resultado no es el 99,5 % sino el que deja la aplicación sucesiva.
Caso: 4.000 € de cuota íntegra con las bonificaciones [95 %, 90 %] dan 20 €; aplicadas sobre la
cuota íntegra por separado darían 0 €.
Fuente: TRLRHL art. 103.2.
-/

namespace LeyEspanola.HaciendasLocales.FlujosHHLL

open LeyEspanola.HaciendasLocales
open LeyEspanola.HaciendasLocales.TributosLocales
open LeyEspanola.HaciendasLocales.TasasYContribuciones

/-! ## Auxiliares de encadenamiento

La aritmética de minorar una cuota en un porcentaje de bonificación es la misma en el IBI
([TRLRHL 71.2]), en el IAE ([TRLRHL 88]) y en el IVTM ([TRLRHL 95.6]). El módulo del ICIO la
declara como `aplicarBonificacionICIO` ([TRLRHL 103.2]); aquí se le da el nombre neutro que usan
los demás flujos y se demuestra que es la misma función. -/

/-- [TRLRHL 71.2] [TRLRHL 88] [TRLRHL 95.6] [TRLRHL 103.2] Minorar una cuota en un porcentaje de
bonificación: la cuota menos su porcentaje, truncando a cero. -/
def minorarEnPorcentaje (cuota : Centimos) (bonificacion : PuntosBasicos) : Centimos :=
  restarTruncado cuota (aplicarPuntosBasicos cuota bonificacion)

/-- [TRLRHL 103.2] El auxiliar de los flujos y el del ICIO son la misma función: no hay dos
aritméticas de la bonificación en el módulo. -/
theorem minorarEnPorcentaje_eq_aplicarBonificacionICIO (cuota : Centimos)
    (bonificacion : PuntosBasicos) :
    minorarEnPorcentaje cuota bonificacion = aplicarBonificacionICIO cuota bonificacion := rfl

/-- [TRLRHL 71.2] Una bonificación nunca aumenta la cuota. -/
theorem minorarEnPorcentaje_le (cuota : Centimos) (bonificacion : PuntosBasicos) :
    minorarEnPorcentaje cuota bonificacion ≤ cuota :=
  restarTruncado_le cuota _

/-- [TRLRHL 71.2] Sin bonificación la cuota no se minora. -/
theorem sin_bonificacion_la_cuota_no_se_minora (cuota : Centimos) :
    minorarEnPorcentaje cuota 0 = cuota := by
  unfold minorarEnPorcentaje aplicarPuntosBasicos restarTruncado
  simp

/-- [TRLRHL 95.6.c)] Una bonificación del cien por cien anula la cuota. -/
theorem una_bonificacion_del_cien_por_cien_anula_la_cuota (cuota : Centimos) :
    minorarEnPorcentaje cuota 10000 = 0 := by
  unfold minorarEnPorcentaje aplicarPuntosBasicos restarTruncado
  rw [Nat.mul_comm]
  rw [Nat.mul_div_cancel_left cuota (by decide : 0 < 10000)]
  exact Nat.sub_self cuota

/-- [TRLRHL 103.2] Una bonificación del ICIO nunca aumenta la cuota sobre la que opera. -/
theorem aplicarBonificacionICIO_le (cuota : Centimos) (bonificacion : PuntosBasicos) :
    aplicarBonificacionICIO cuota bonificacion ≤ cuota :=
  restarTruncado_le cuota _

/-- [TRLRHL 103.2] La aplicación sucesiva de bonificaciones nunca deja la cuota por encima de la de
partida: cada paso resta y ninguno suma. -/
theorem cuotaTrasLasBonificaciones_le (cuota : Centimos) (bonificaciones : List PuntosBasicos) :
    cuotaTrasLasBonificaciones cuota bonificaciones ≤ cuota := by
  unfold cuotaTrasLasBonificaciones
  induction bonificaciones generalizing cuota with
  | nil => exact Nat.le_refl cuota
  | cons p ps ih =>
      simp only [List.foldl_cons]
      exact Nat.le_trans (ih (aplicarBonificacionICIO cuota p))
        (aplicarBonificacionICIO_le cuota p)

/-- Aplicar un porcentaje crece con el porcentaje, a igual base. El módulo solo declara la monotonía
en la base (`aplicarPuntosBasicos_mono`), que no sirve para comparar dos tipos de gravamen. -/
theorem aplicarPuntosBasicos_mono_en_el_porcentaje (x a b : PuntosBasicos) (h : a ≤ b) :
    aplicarPuntosBasicos x a ≤ aplicarPuntosBasicos x b := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-! ## Flujo del IBI: base liquidable, tipo y bonificaciones

La cadena de los arts. 62, 65, 66, 71, 72 y 73. La exención se consulta antes de girar la cuota;
después, el valor catastral se minora con la reducción del art. 66.1 y sirve de base liquidable al
tipo del art. 72; la cuota íntegra del art. 71.1 se minora con la bonificación del art. 73. -/

/-- [TRLRHL 62.1] [TRLRHL 62.2] [TRLRHL 65] [TRLRHL 66.1] [TRLRHL 71.1] [TRLRHL 72.1]
[TRLRHL 72.2] [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Datos de una liquidación del IBI: clase y
tipo del inmueble, valor catastral y reducción de la base, exención concurrente y su solicitud, y
bonificación obligatoria con el porcentaje que la ordenanza haya acordado. -/
structure LiquidacionIBI where
  /-- [TRLRHL 72.1] [TRLRHL 72.2] Clase del inmueble, que fija los límites del tipo. -/
  clase : ClaseInmueble := .urbano
  /-- [TRLRHL 65] Valor catastral, que es la base imponible. -/
  valorCatastral : Centimos := 0
  /-- [TRLRHL 66.1] Reducción de los arts. 67 a 70 que se practica en la base imponible. -/
  reduccion : Centimos := 0
  /-- [TRLRHL 72.1] [TRLRHL 72.2] Tipo de gravamen acordado por el ayuntamiento. -/
  tipo : PuntosBasicos := 40
  /-- [TRLRHL 62.1] [TRLRHL 62.2] Exención que concurre, si alguna. -/
  exencion : Option ExencionIBI := none
  /-- [TRLRHL 62.2] El interesado ha instado la exención rogada. -/
  exencionSolicitada : Bool := false
  /-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Bonificación obligatoria y su porcentaje. -/
  bonificacion : Option (BonificacionObligatoriaIBI × PuntosBasicos) := none
  deriving Repr, DecidableEq

/-- [TRLRHL 62.1] [TRLRHL 62.2] ¿Está exento el inmueble? Las exenciones del apartado 1 se aplican
de oficio; las del apartado 2, previa solicitud. -/
def LiquidacionIBI.estaExenta (l : LiquidacionIBI) : Prop :=
  ExentoIBI l.exencion l.exencionSolicitada

instance (l : LiquidacionIBI) : Decidable l.estaExenta :=
  inferInstanceAs (Decidable (ExentoIBI l.exencion l.exencionSolicitada))

/-- [TRLRHL 72.1] [TRLRHL 72.2] ¿Está el tipo dentro de los límites legales de su clase? -/
def LiquidacionIBI.tipoAdmisible (l : LiquidacionIBI) : Prop :=
  TipoValido l.clase l.tipo

instance (l : LiquidacionIBI) : Decidable l.tipoAdmisible :=
  inferInstanceAs (Decidable (TipoValido l.clase l.tipo))

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] ¿Es admisible el porcentaje de la bonificación
obligatoria que se pretende aplicar? Sin bonificación, el paso no se plantea. -/
def LiquidacionIBI.bonificacionAdmisible (l : LiquidacionIBI) : Prop :=
  match l.bonificacion with
  | none => True
  | some (b, p) => BonificacionObligatoriaAdmisible b p

instance (l : LiquidacionIBI) : Decidable l.bonificacionAdmisible := by
  unfold LiquidacionIBI.bonificacionAdmisible
  split <;> infer_instance

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Porcentaje de la bonificación obligatoria aplicada;
sin bonificación, cero. -/
def LiquidacionIBI.porcentajeDeBonificacion (l : LiquidacionIBI) : PuntosBasicos :=
  match l.bonificacion with
  | none => 0
  | some (_, p) => p

/-- [TRLRHL 65] [TRLRHL 66.1] Paso primero: la base imponible es el valor catastral y la base
liquidable, ese valor minorado en la reducción, sin bajar de cero. -/
def LiquidacionIBI.baseLiquidable (l : LiquidacionIBI) : Centimos :=
  baseLiquidableIBI l.valorCatastral l.reduccion

/-- [TRLRHL 71.1] Paso segundo: la cuota íntegra aplica el tipo a la base liquidable. -/
def LiquidacionIBI.cuotaIntegra (l : LiquidacionIBI) : Centimos :=
  cuotaIntegraIBI l.baseLiquidable l.tipo

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Paso tercero: el importe de la bonificación
obligatoria sobre la cuota íntegra. -/
def LiquidacionIBI.importeDeLaBonificacion (l : LiquidacionIBI) : Centimos :=
  aplicarPuntosBasicos l.cuotaIntegra l.porcentajeDeBonificacion

/-- [TRLRHL 62.1] [TRLRHL 62.2] [TRLRHL 71.2] Paso cuarto: la cuota líquida. Es cero si el inmueble
está exento y, si no lo está, la cuota íntegra minorada en la bonificación. -/
def LiquidacionIBI.cuotaLiquida (l : LiquidacionIBI) : Centimos :=
  if ExentoIBI l.exencion l.exencionSolicitada then 0
  else cuotaLiquidaIBI l.cuotaIntegra l.importeDeLaBonificacion

/-- Escenario 1: urbano de 200.000 € con una reducción de 50.000 €, tipo del 0,4 % y bonificación
del 50 % por vivienda de protección oficial ([TRLRHL 66.1], [TRLRHL 73.2]). -/
def escenarioIBIUrbanoConVPO : LiquidacionIBI :=
  { clase := .urbano
    valorCatastral := euros 200000
    reduccion := euros 50000
    tipo := 40
    bonificacion := some (.viviendaDeProteccionOficial, 5000) }

/-- Escenario 2: monumento declarado bien de interés cultural, con el tipo máximo del urbano
([TRLRHL 62.2.b)], [TRLRHL 72.1]). -/
def escenarioIBIBienInteresCultural : LiquidacionIBI :=
  { clase := .urbano
    valorCatastral := euros 300000
    tipo := 110
    exencion := some .bienInteresCultural }

example : escenarioIBIUrbanoConVPO.baseLiquidable = euros 150000 := by decide
example : escenarioIBIUrbanoConVPO.cuotaIntegra = euros 600 := by decide
example : escenarioIBIUrbanoConVPO.importeDeLaBonificacion = euros 300 := by decide
example : escenarioIBIUrbanoConVPO.cuotaLiquida = euros 300 := by decide
example : escenarioIBIUrbanoConVPO.tipoAdmisible := by decide
example : escenarioIBIUrbanoConVPO.bonificacionAdmisible := by decide
example : ¬ escenarioIBIBienInteresCultural.estaExenta := by decide
example : escenarioIBIBienInteresCultural.cuotaLiquida = euros 3300 := by decide
example : { escenarioIBIBienInteresCultural with exencionSolicitada := true }.estaExenta := by
  decide
example : { escenarioIBIBienInteresCultural with exencionSolicitada := true }.cuotaLiquida = 0 := by
  decide
example : ¬ ({ escenarioIBIUrbanoConVPO with tipo := 111 } : LiquidacionIBI).tipoAdmisible := by
  decide
example : ¬ ({ escenarioIBIUrbanoConVPO with
      bonificacion := some (.promotoras, 4000) } : LiquidacionIBI).bonificacionAdmisible := by
  decide

/-- [TRLRHL 62.1] [TRLRHL 62.2] La exención, de oficio o rogada y solicitada, deja la cuota en cero:
no se gira sobre un inmueble exento. -/
theorem la_exencion_del_ibi_anula_la_cuota (l : LiquidacionIBI) (h : l.estaExenta) :
    l.cuotaLiquida = 0 := by
  unfold LiquidacionIBI.cuotaLiquida LiquidacionIBI.estaExenta at *
  simp [h]

/-- [TRLRHL 71.1] [TRLRHL 71.2] La cuota líquida del IBI nunca supera la íntegra: la bonificación
resta y la exención deja el cero. -/
theorem la_cuota_liquida_del_ibi_no_supera_la_integra (l : LiquidacionIBI) :
    l.cuotaLiquida ≤ l.cuotaIntegra := by
  unfold LiquidacionIBI.cuotaLiquida
  split
  · exact Nat.zero_le _
  · unfold cuotaLiquidaIBI
    exact restarTruncado_le _ _

/-- [TRLRHL 71.2] [TRLRHL 73.1] Sin exención y con una bonificación que no excede la cuota íntegra,
la cuota líquida más la bonificación reconstruyen exactamente la cuota íntegra: la cadena no pierde
ni inventa céntimos. -/
theorem la_bonificacion_mas_la_cuota_liquida_reconstruyen_la_integra (l : LiquidacionIBI)
    (h : ¬ l.estaExenta) (himp : l.importeDeLaBonificacion ≤ l.cuotaIntegra) :
    l.cuotaLiquida + l.importeDeLaBonificacion = l.cuotaIntegra := by
  unfold LiquidacionIBI.cuotaLiquida LiquidacionIBI.estaExenta at *
  rw [ite_eq_right h]
  unfold cuotaLiquidaIBI restarTruncado
  rw [Nat.sub_add_cancel himp]

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Ninguna bonificación obligatoria admisible pasa del
cien por cien de la cuota: los topes del art. 73 llegan al 95 %. -/
theorem la_bonificacion_del_ibi_no_pasa_del_cien_por_cien (b : BonificacionObligatoriaIBI)
    (p : PuntosBasicos) (h : BonificacionObligatoriaAdmisible b p) : p ≤ 10000 := by
  cases b
  · simp only [BonificacionObligatoriaAdmisible, bonificacionMaximaObligatoria,
      bonificacionMinimaPromotoras] at h
    exact Nat.le_trans h.2 (by decide)
  · simp only [BonificacionObligatoriaAdmisible, bonificacionMaximaObligatoria] at h
    exact Nat.le_trans h (by decide)
  · simp only [BonificacionObligatoriaAdmisible, bonificacionMaximaObligatoria] at h
    exact Nat.le_trans h (by decide)

/-- [TRLRHL 73.1] [TRLRHL 73.2] [TRLRHL 73.3] Una bonificación admisible no supera la cuota íntegra
sobre la que se aplica. -/
theorem la_bonificacion_admisible_no_supera_la_cuota_integra (b : BonificacionObligatoriaIBI)
    (p : PuntosBasicos) (cuota : Centimos) (h : BonificacionObligatoriaAdmisible b p) :
    aplicarPuntosBasicos cuota p ≤ cuota :=
  aplicarPuntosBasicos_le_base cuota p (la_bonificacion_del_ibi_no_pasa_del_cien_por_cien b p h)

/-- [TRLRHL 72.1] [TRLRHL 72.2] Un tipo válido no supera el máximo legal de su clase, y por eso la
cuota íntegra nunca excede la base liquidable. -/
theorem la_cuota_integra_del_ibi_no_supera_la_base (l : LiquidacionIBI)
    (h : l.tipoAdmisible) : l.cuotaIntegra ≤ l.baseLiquidable := by
  have h1 := h
  unfold LiquidacionIBI.tipoAdmisible TipoValido at h1
  have hmax : l.tipo ≤ 10000 :=
    Nat.le_trans h1.2 (by
      unfold tipoMaximoIBI
      cases l.clase <;> decide)
  unfold LiquidacionIBI.cuotaIntegra cuotaIntegraIBI
  exact aplicarPuntosBasicos_le_base l.baseLiquidable l.tipo hmax

/-! ## Flujo del IAE: la exención del millón de euros y la cuota ponderada

La cadena de los arts. 82, 84, 86, 88 y 89.2. La exención del art. 82.1.c), segundo guion, se
consulta antes de la tarifa; después, el coeficiente de ponderación sale de la cifra de negocios y
la cuota de tarifa se pondera dos veces —por el coeficiente de ponderación y por el de situación—,
y la bonificación del art. 88 minora el resultado. -/

/-- [TRLRHL 82.1] [TRLRHL 84] [TRLRHL 86] [TRLRHL 87] [TRLRHL 88] [TRLRHL 89.2] Datos de una
liquidación del IAE: el sujeto y su cifra de negocios, la cuota de tarifa, el coeficiente de
situación, la bonificación y, en su caso, el trimestre del alta. -/
structure LiquidacionIAE where
  /-- [TRLRHL 82.1] Datos del sujeto a efectos de la exención. -/
  sujeto : DatosSujetoIAE := {}
  /-- [TRLRHL 84] Cuota de tarifa antes de los coeficientes. -/
  cuotaDeTarifa : Centimos := 0
  /-- [TRLRHL 87.1] Coeficiente de situación de la calle; 1,0 si no se aplica. -/
  coeficienteDeSituacion : PuntosBasicos := 10000
  /-- [TRLRHL 86] El sujeto no tiene cifra neta de negocio: se aplica el 1,31. -/
  sinCifraDeNegocios : Bool := false
  /-- [TRLRHL 88] Bonificación de la cuota y su porcentaje. -/
  bonificacion : Option (BonificacionIAE × PuntosBasicos) := none
  /-- [TRLRHL 89.2] Trimestre natural en que comienza la actividad, si comienza en el ejercicio. -/
  trimestreDeAlta : Option Nat := none
  deriving Repr, DecidableEq

/-- [TRLRHL 82.1] ¿Está exenta la actividad por el sujeto? Comprende la exención del millón de euros
de cifra de negocios del segundo guion de la letra c). -/
def LiquidacionIAE.estaExenta (l : LiquidacionIAE) : Prop :=
  ExentoIAE l.sujeto

instance (l : LiquidacionIAE) : Decidable l.estaExenta :=
  inferInstanceAs (Decidable (ExentoIAE l.sujeto))

/-- [TRLRHL 86] El coeficiente de ponderación aplicable según la cifra de negocios. -/
def LiquidacionIAE.coeficienteDePonderacion (l : LiquidacionIAE) : PuntosBasicos :=
  coeficienteAplicableIAE l.sinCifraDeNegocios l.sujeto.incn

/-- [TRLRHL 84] La cuota tributaria: la tarifa ponderada por el coeficiente de ponderación y por el
de situación. -/
def LiquidacionIAE.cuotaTributaria (l : LiquidacionIAE) : Centimos :=
  cuotaTributariaIAE l.cuotaDeTarifa l.coeficienteDePonderacion l.coeficienteDeSituacion

/-- [TRLRHL 88] Porcentaje de la bonificación aplicada; sin bonificación, cero. -/
def LiquidacionIAE.porcentajeDeBonificacion (l : LiquidacionIAE) : PuntosBasicos :=
  match l.bonificacion with
  | none => 0
  | some (_, p) => p

/-- [TRLRHL 82.1] [TRLRHL 88] La cuota líquida: cero si el sujeto está exento y, si no, la cuota
tributaria minorada en la bonificación. -/
def LiquidacionIAE.cuotaLiquida (l : LiquidacionIAE) : Centimos :=
  if ExentoIAE l.sujeto then 0
  else minorarEnPorcentaje l.cuotaTributaria l.porcentajeDeBonificacion

/-- [TRLRHL 89.2] La cuota del alta, prorrateada por los trimestres naturales que restan del año,
incluido el del comienzo. -/
def LiquidacionIAE.cuotaDelAlta (l : LiquidacionIAE) : Centimos :=
  match l.trimestreDeAlta with
  | none => l.cuotaLiquida
  | some t => cuotaProrrateadaIAE l.cuotaLiquida (trimestresQueRestanDelAlta t)

/-- Escenario 3: sociedad que no llega al millón de euros de cifra de negocios ([TRLRHL 82.1.c),
segundo guion]). -/
def escenarioIAESociedadBajoElMillon : LiquidacionIAE :=
  { sujeto :=
      { clase := .sociedadCivilOEntidad354, incn := euros 900000, periodosDeActividad := 6 }
    cuotaDeTarifa := euros 1000 }

/-- Escenario 4: la misma sociedad con una cifra de negocios de exactamente 1.000.000 de euros y una
bonificación del 50 % por inicio de actividad empresarial ([TRLRHL 86], [TRLRHL 88.2.a)]). -/
def escenarioIAESociedadEnElMillon : LiquidacionIAE :=
  { sujeto :=
      { clase := .sociedadCivilOEntidad354, incn := euros 1000000, periodosDeActividad := 6 }
    cuotaDeTarifa := euros 1000
    bonificacion := some (.inicioDeActividadEmpresarial, 5000) }

example : escenarioIAESociedadBajoElMillon.estaExenta := by decide
example : escenarioIAESociedadBajoElMillon.cuotaLiquida = 0 := by decide
example : ¬ escenarioIAESociedadEnElMillon.estaExenta := by decide
example : escenarioIAESociedadEnElMillon.coeficienteDePonderacion = 12900 := by decide
example : escenarioIAESociedadEnElMillon.cuotaTributaria = euros 1290 := by decide
example : escenarioIAESociedadEnElMillon.cuotaLiquida = euros 645 := by decide
example : { escenarioIAESociedadEnElMillon with trimestreDeAlta := some 2 }.cuotaDelAlta =
    eurosC 483 75 := by decide
example : escenarioIAESociedadBajoElMillon.cuotaDelAlta = 0 := by decide

/-- [TRLRHL 82.1.c), primer guion] La persona física está exenta sin límite de cifra de negocios, y
el flujo no le gira cuota aunque facture muy por encima del millón. -/
theorem la_persona_fisica_no_paga_iae_en_el_flujo (l : LiquidacionIAE)
    (h : l.sujeto.clase = .personaFisica) : l.cuotaLiquida = 0 := by
  unfold LiquidacionIAE.cuotaLiquida
  simp [la_persona_fisica_esta_exenta_sin_limite_de_cifra l.sujeto h]

/-- [TRLRHL 82.1.c), segundo guion] Quien alcanza el millón de euros no está exento por la cifra y,
si tampoco lo está por otra causa, el flujo le gira la cuota ponderada minorada. -/
theorem la_sociedad_que_llega_al_millon_paga_en_el_flujo (l : LiquidacionIAE)
    (h : ¬ ExentoIAE l.sujeto) :
    l.cuotaLiquida = minorarEnPorcentaje l.cuotaTributaria l.porcentajeDeBonificacion := by
  unfold LiquidacionIAE.cuotaLiquida
  rw [ite_eq_right h]

/-- [TRLRHL 82.1] La exención del IAE, cualquiera que sea su causa, deja la cuota en cero: no se
gira sobre un sujeto exento. -/
theorem la_exencion_del_iae_anula_la_cuota (l : LiquidacionIAE) (h : ExentoIAE l.sujeto) :
    l.cuotaLiquida = 0 := by
  unfold LiquidacionIAE.cuotaLiquida
  simp [h]

/-- [TRLRHL 82.1.b)] La sociedad que ya lleva dos períodos no reabre la exención de inicio: si
además alcanza el millón, el flujo le gira cuota. -/
theorem la_sociedad_del_millon_con_dos_periodos_no_esta_exenta (l : LiquidacionIAE)
    (hclase : l.sujeto.clase = .sociedadCivilOEntidad354)
    (hincn : euros 1000000 ≤ l.sujeto.incn)
    (hper : 2 ≤ l.sujeto.periodosDeActividad) (hsol : l.sujeto.solicitada = false) :
    ¬ ExentoIAE l.sujeto := by
  unfold ExentoIAE ExentoPorClase ExencionRogadaIAE ExentoPorInicioDeActividad
    ExentoPorCifraDeNegocios
  rw [hclase]
  simp [hsol, Nat.not_lt.mpr hincn, Nat.not_lt.mpr hper]

/-- [TRLRHL 88] El tope de la bonificación de cooperativas se remite a la Ley 20/1990: el módulo no
tiene máximo propio para ella. -/
theorem la_bonificacion_de_cooperativas_del_iae_no_tiene_tope : maximoBonificacionIAE
    .cooperativas = none := rfl

/-- [TRLRHL 88] Ningún máximo de bonificación del IAE pasa del cien por cien; el más alto es el 95 %
de las actividades de especial interés o utilidad municipal. -/
theorem maximoBonificacionIAE_le (b : BonificacionIAE) (p : PuntosBasicos)
    (h : maximoBonificacionIAE b = some p) : p ≤ 10000 := by
  cases b <;> simp [maximoBonificacionIAE] at h ⊢ <;>
    exact Nat.le_trans (Nat.le_of_eq h.symm) (by decide)

/-- [TRLRHL 88] Ninguna bonificación admisible del IAE pasa del cien por cien de la cuota. -/
theorem la_bonificacion_del_iae_no_pasa_del_cien_por_cien (b : BonificacionIAE)
    (p : PuntosBasicos) (h : BonificacionIAEAdmisible b p) : p ≤ 10000 := by
  unfold BonificacionIAEAdmisible at h
  cases hb : maximoBonificacionIAE b with
  | none =>
      rw [hb] at h
      exact absurd h (by simp)
  | some m =>
      rw [hb] at h
      exact Nat.le_trans h (maximoBonificacionIAE_le b m hb)

/-- [TRLRHL 89.2] El prorrateo del alta no supera la cuota líquida del ejercicio. -/
theorem el_prorrateo_del_iae_no_supera_la_cuota (l : LiquidacionIAE) (t : Nat)
    (h : l.trimestreDeAlta = some t) (ht1 : 1 ≤ t) (ht4 : t ≤ 4) :
    l.cuotaDelAlta ≤ l.cuotaLiquida := by
  unfold LiquidacionIAE.cuotaDelAlta
  rw [h]
  exact la_cuota_prorrateada_no_supera_la_anual l.cuotaLiquida _
    (by unfold trimestresQueRestanDelAlta; omega)

/-! ## Flujo del ICIO: coste de la obra, tipo y bonificaciones sucesivas

La cadena de los arts. 100 a 103. La sujeción y la exención se consultan antes de girar; la base es
el coste de ejecución material; el tipo no puede pasar del 4 %; las bonificaciones del art. 103.2
operan en sucesión; y la liquidación definitiva compara el coste provisional con el real. -/

/-- [TRLRHL 100.1] [TRLRHL 100.2] [TRLRHL 101] [TRLRHL 102.1] [TRLRHL 102.3] [TRLRHL 103.1]
[TRLRHL 103.2] Datos de una liquidación del ICIO: la obra, su coste, el tipo, las bonificaciones
potestativas con sus porcentajes y, en su caso, la base definitiva. -/
structure LiquidacionICIO where
  /-- [TRLRHL 100.1] [TRLRHL 100.2] La obra y las circunstancias de sujeción y exención. -/
  obra : Obra := {}
  /-- [TRLRHL 102.1] El coste de la obra, con los conceptos que integran y no integran la base. -/
  coste : CosteObra := {}
  /-- [TRLRHL 102.3] Tipo de gravamen acordado por el ayuntamiento. -/
  tipo : PuntosBasicos := 400
  /-- [TRLRHL 103.2] Bonificaciones potestativas y sus porcentajes. -/
  bonificaciones : List (BonificacionICIO × PuntosBasicos) := []
  /-- [TRLRHL 103.1] Base de la liquidación definitiva, si ya se conoce el coste real. -/
  baseDefinitiva : Option Centimos := none
  deriving Repr, DecidableEq

/-- [TRLRHL 100.1] [TRLRHL 100.2] ¿Está la obra sujeta y no exenta? -/
def LiquidacionICIO.gravable (l : LiquidacionICIO) : Prop :=
  SujetaICIO l.obra ∧ ¬ ExentaICIO l.obra

instance (l : LiquidacionICIO) : Decidable l.gravable :=
  inferInstanceAs (Decidable (SujetaICIO l.obra ∧ ¬ ExentaICIO l.obra))

/-- [TRLRHL 102.3] ¿Está el tipo dentro del máximo del 4 %? -/
def LiquidacionICIO.tipoAdmisible (l : LiquidacionICIO) : Prop :=
  TipoICIOValido l.tipo

instance (l : LiquidacionICIO) : Decidable l.tipoAdmisible :=
  inferInstanceAs (Decidable (TipoICIOValido l.tipo))

/-- [TRLRHL 103.2] ¿Es admisible cada porcentaje de las bonificaciones aplicadas? -/
def LiquidacionICIO.bonificacionesAdmisibles (l : LiquidacionICIO) : Prop :=
  ∀ b ∈ l.bonificaciones, BonificacionICIOAdmisible b.1 b.2

instance (l : LiquidacionICIO) : Decidable l.bonificacionesAdmisibles := by
  unfold LiquidacionICIO.bonificacionesAdmisibles
  infer_instance

/-- [TRLRHL 102.1] Paso primero: la base imponible es el coste real y efectivo de la obra, entendido
como su coste de ejecución material. -/
def LiquidacionICIO.baseImponible (l : LiquidacionICIO) : Centimos :=
  baseImponibleICIO l.coste

/-- [TRLRHL 102.2] [TRLRHL 102.3] Paso segundo: la cuota íntegra aplica el tipo a la base. -/
def LiquidacionICIO.cuotaIntegra (l : LiquidacionICIO) : Centimos :=
  cuotaICIO l.baseImponible l.tipo

/-- [TRLRHL 103.2] Los porcentajes de las bonificaciones, en el orden de aplicación. -/
def LiquidacionICIO.porcentajes (l : LiquidacionICIO) : List PuntosBasicos :=
  l.bonificaciones.map (fun b => b.2)

/-- [TRLRHL 100.1] [TRLRHL 100.2] [TRLRHL 103.2] Paso tercero: la cuota líquida. Cero si la obra no
está sujeta o está exenta; si no, la cuota íntegra tras las bonificaciones sucesivas. -/
def LiquidacionICIO.cuotaLiquida (l : LiquidacionICIO) : Centimos :=
  if SujetaICIO l.obra ∧ ¬ ExentaICIO l.obra then
    cuotaTrasLasBonificaciones l.cuotaIntegra l.porcentajes
  else 0

/-- [TRLRHL 103.1] Resultado de la liquidación definitiva: la diferencia entre la base provisional y
la real, que se exige o se reintegra. -/
def LiquidacionICIO.resultadoDefinitivo (l : LiquidacionICIO) :
    Option ResultadoLiquidacionDefinitiva :=
  l.baseDefinitiva.map (fun b => resultadoDeLaLiquidacion l.baseImponible b)

/-- Escenario 5: obra de 100.000 € de ejecución material al 4 %, con la bonificación del 95 % por
energía solar y la del 90 % por accesibilidad ([TRLRHL 103.2.b)], [TRLRHL 103.2.e)]). -/
def escenarioICIOConDosBonificaciones : LiquidacionICIO :=
  { obra := { exigeLicenciaODeclaracionResponsable := true, competenciaMunicipal := true }
    coste := { ejecucionMaterial := euros 100000, iva := euros 21000 }
    tipo := 400
    bonificaciones := [(.energiaSolar, 9500), (.accesibilidadDePersonasConDiscapacidad, 9000)] }

/-- Escenario 6: la misma obra con un coste real de 120.000 € para la liquidación definitiva
([TRLRHL 103.1]). -/
def escenarioICIOLiquidacionDefinitiva : LiquidacionICIO :=
  { escenarioICIOConDosBonificaciones with baseDefinitiva := some (euros 120000) }

/-- Escenario 7: obra pública del Estado destinada a carreteras ([TRLRHL 100.2]). -/
def escenarioICIOObraPublicaExenta : LiquidacionICIO :=
  { obra :=
      { exigeLicenciaODeclaracionResponsable := true
        competenciaMunicipal := true
        titularidadPublica := true
        destinadaAInfraestructuraPublica := true }
    coste := { ejecucionMaterial := euros 1000000 }
    tipo := 400 }

example : escenarioICIOConDosBonificaciones.gravable := by decide
example : escenarioICIOConDosBonificaciones.baseImponible = euros 100000 := by decide
example : escenarioICIOConDosBonificaciones.cuotaIntegra = euros 4000 := by decide
example : escenarioICIOConDosBonificaciones.cuotaLiquida = euros 20 := by decide
example : escenarioICIOConDosBonificaciones.bonificacionesAdmisibles := by decide
example : escenarioICIOConDosBonificaciones.resultadoDefinitivo = none := by decide
example : escenarioICIOLiquidacionDefinitiva.resultadoDefinitivo = some .seExige := by decide
example : ¬ escenarioICIOObraPublicaExenta.gravable := by decide
example : escenarioICIOObraPublicaExenta.cuotaLiquida = 0 := by decide
example : ¬ ({ escenarioICIOConDosBonificaciones with tipo := 401 } : LiquidacionICIO).tipoAdmisible := by
  decide

/-- [TRLRHL 100.2] La obra pública exenta no se gira: el flujo la deja en cero antes de calcular la
base. -/
theorem la_obra_publica_exenta_no_paga_icio (l : LiquidacionICIO) (h : ExentaICIO l.obra) :
    l.cuotaLiquida = 0 := by
  unfold LiquidacionICIO.cuotaLiquida
  rw [ite_eq_right]
  intro hg
  exact hg.2 h

/-- [TRLRHL 102.1] El IVA y los demás conceptos excluidos no engordan la base del ICIO, y por eso la
cuota del flujo no los alcanza. -/
theorem el_iva_no_engorda_la_cuota_del_icio (l : LiquidacionICIO) :
    l.cuotaIntegra = cuotaICIO l.coste.ejecucionMaterial l.tipo := by
  unfold LiquidacionICIO.cuotaIntegra LiquidacionICIO.baseImponible
  rw [baseImponibleICIO]

/-- [TRLRHL 103.2] Las bonificaciones sucesivas nunca dejan la cuota del ICIO por encima de la
íntegra. -/
theorem la_cuota_liquida_del_icio_no_supera_la_integra (l : LiquidacionICIO) :
    l.cuotaLiquida ≤ l.cuotaIntegra := by
  unfold LiquidacionICIO.cuotaLiquida
  split
  · exact cuotaTrasLasBonificaciones_le _ _
  · exact Nat.zero_le _

/-- [TRLRHL 102.3] Un tipo válido no pasa del 4 % y, por eso, la cuota íntegra del ICIO no supera la
base imponible. -/
theorem la_cuota_integra_del_icio_no_supera_la_base (l : LiquidacionICIO)
    (h : l.tipoAdmisible) : l.cuotaIntegra ≤ l.baseImponible := by
  have h1 := h
  unfold LiquidacionICIO.tipoAdmisible TipoICIOValido at h1
  unfold LiquidacionICIO.cuotaIntegra cuotaICIO
  exact aplicarPuntosBasicos_le_base l.baseImponible l.tipo
    (Nat.le_trans h1 (by decide : tipoMaximoICIO ≤ 10000))

/-- [TRLRHL 103.1] Si el coste real supera el provisional, la liquidación definitiva exige la
diferencia; si baja, la reintegra. -/
theorem la_liquidacion_definitiva_compara_el_coste_real (l : LiquidacionICIO)
    (b : Centimos) (h : l.baseDefinitiva = some b) :
    l.resultadoDefinitivo = some (resultadoDeLaLiquidacion l.baseImponible b) := by
  unfold LiquidacionICIO.resultadoDefinitivo
  rw [h]
  rfl

/-! ## Flujo del IVTM: tarifa, coeficiente municipal y bonificación

La cadena de los arts. 92, 93, 95 y 96.3. La sujeción y la exención se consultan antes de la
tarifa; la cuota de tarifa se multiplica por el coeficiente municipal —que no puede pasar de 2—; la
bonificación del art. 95.6 minora el resultado; y la primera adquisición prorratea por trimestres
naturales. -/

/-- [TRLRHL 92] [TRLRHL 93] [TRLRHL 95.1] [TRLRHL 95.4] [TRLRHL 95.6] [TRLRHL 96.3] Datos de una
liquidación del IVTM: el vehículo y la magnitud de la tarifa, la exención invocada, el coeficiente
municipal, la bonificación y el trimestre de la primera adquisición. -/
structure LiquidacionIVTM where
  /-- [TRLRHL 92] El vehículo y las circunstancias de sujeción. -/
  vehiculo : Vehiculo := {}
  /-- [TRLRHL 93] Datos de la exención invocada y de su solicitud. -/
  exencion : DatosExencionIVTM := {}
  /-- [TRLRHL 95.1] Magnitud de la tarifa: centésimas de caballo fiscal, plazas, kilos o cilindrada. -/
  magnitud : Nat := 0
  /-- [TRLRHL 95.4] Coeficiente municipal que incrementa la tarifa; no puede pasar de 2. -/
  coeficiente : PuntosBasicos := 10000
  /-- [TRLRHL 95.6] Bonificación de la cuota. -/
  bonificacion : PuntosBasicos := 0
  /-- [TRLRHL 96.3] Trimestre natural de la primera adquisición, si la hay. -/
  trimestreDeLaPrimeraAdquisicion : Option Nat := none
  deriving Repr, DecidableEq

/-- [TRLRHL 92.2] [TRLRHL 92.3] ¿Está el vehículo sujeto al impuesto? -/
def LiquidacionIVTM.sujetoAlImpuesto (l : LiquidacionIVTM) : Prop :=
  SujetoIVTM l.vehiculo

/-- [TRLRHL 93.1] [TRLRHL 93.2] ¿Está el vehículo exento? -/
def LiquidacionIVTM.estaExento (l : LiquidacionIVTM) : Prop :=
  ExentoIVTM l.exencion

instance (l : LiquidacionIVTM) : Decidable l.estaExento :=
  inferInstanceAs (Decidable (ExentoIVTM l.exencion))

/-- [TRLRHL 95.4] ¿Es admisible el coeficiente que aplica el ayuntamiento? -/
def LiquidacionIVTM.coeficienteAdmisible (l : LiquidacionIVTM) : Prop :=
  CoeficienteIVTMValido l.coeficiente

instance (l : LiquidacionIVTM) : Decidable l.coeficienteAdmisible :=
  inferInstanceAs (Decidable (CoeficienteIVTMValido l.coeficiente))

/-- [TRLRHL 95.1] La cuota de tarifa según la clase del vehículo y su magnitud. -/
def LiquidacionIVTM.cuotaDeTarifa (l : LiquidacionIVTM) : Centimos :=
  tarifaIVTM l.vehiculo.clase l.magnitud

/-- [TRLRHL 92] [TRLRHL 93] [TRLRHL 95.4] [TRLRHL 95.6] La cuota anual: cero si el vehículo no
está sujeto o está exento y, si no, la tarifa multiplicada por el coeficiente municipal y minorada
en la bonificación. -/
def LiquidacionIVTM.cuotaAnual (l : LiquidacionIVTM) : Centimos :=
  if SujetoIVTM l.vehiculo ∧ ¬ ExentoIVTM l.exencion then
    minorarEnPorcentaje (cuotaIVTMConCoeficiente l.cuotaDeTarifa l.coeficiente) l.bonificacion
  else 0

/-- [TRLRHL 96.3] La cuota del período de la primera adquisición, prorrateada por los trimestres
naturales que restan del año. -/
def LiquidacionIVTM.cuotaDelPeriodo (l : LiquidacionIVTM) : Centimos :=
  match l.trimestreDeLaPrimeraAdquisicion with
  | none => l.cuotaAnual
  | some t => cuotaProrrateadaIVTM l.cuotaAnual (trimestresDeLaPrimeraAdquisicion {} t)

/-- Escenario 8: turismo de 1.500 centésimas de caballo fiscal con el coeficiente municipal máximo
([TRLRHL 95.4]). -/
def escenarioIVTMTurismoCoeficienteMaximo : LiquidacionIVTM :=
  { vehiculo := { matriculado := true, clase := .turismo }
    magnitud := 1500
    coeficiente := 20000 }

/-- Escenario 9: turismo de 1.500 centésimas de caballo fiscal con la bonificación del cien por cien
de vehículo histórico ([TRLRHL 95.6.c)]). -/
def escenarioIVTMVehiculoHistorico : LiquidacionIVTM :=
  { vehiculo := { matriculado := true, clase := .turismo }
    magnitud := 1500
    bonificacion := 10000 }

/-- Escenario 10: turismo de una persona con un grado de discapacidad del 33 % que ya tiene otro
vehículo exento ([TRLRHL 93.1.e)]). -/
def escenarioIVTMMovilidadReducida : LiquidacionIVTM :=
  { vehiculo := { matriculado := true, clase := .turismo }
    magnitud := 1500
    exencion :=
      { exencion := some .movilidadReducida
        gradoDeDiscapacidad := some 33
        vehiculosYaExentosDelTitular := 1
        solicitada := true } }

example : escenarioIVTMTurismoCoeficienteMaximo.cuotaDeTarifa = 7194 := by decide
example : escenarioIVTMTurismoCoeficienteMaximo.cuotaAnual = 14388 := by decide
example : escenarioIVTMVehiculoHistorico.cuotaAnual = 0 := by decide
example : ¬ escenarioIVTMMovilidadReducida.estaExento := by decide
example : escenarioIVTMMovilidadReducida.cuotaAnual = 7194 := by decide
/-- Escenario 10 bis: la misma persona con un solo vehículo, que sí está exenta
([TRLRHL 93.1.e)]). -/
def escenarioIVTMMovilidadReducidaUnSoloVehiculo : LiquidacionIVTM :=
  { vehiculo := { matriculado := true, clase := .turismo }
    magnitud := 1500
    exencion :=
      { exencion := some .movilidadReducida
        gradoDeDiscapacidad := some 33
        vehiculosYaExentosDelTitular := 0
        solicitada := true } }

example : escenarioIVTMMovilidadReducidaUnSoloVehiculo.cuotaAnual = 0 := by decide
/-- Escenario 8 bis: remolque de 700 kilogramos de carga útil, no sujeto ([TRLRHL 92.3.b)]). -/
def escenarioIVTMRemolqueLigero : LiquidacionIVTM :=
  { vehiculo := { matriculado := true, clase := .remolque, cargaUtilKg := 700 }
    magnitud := 700 }

example : escenarioIVTMRemolqueLigero.cuotaAnual = 0 := by decide
example : ({ escenarioIVTMTurismoCoeficienteMaximo with
      trimestreDeLaPrimeraAdquisicion := some 2 } : LiquidacionIVTM).cuotaDelPeriodo = 10791 := by
  decide

/-- [TRLRHL 93.1] El vehículo exento no paga, cualquiera que sea su tarifa. -/
theorem el_vehiculo_exento_no_paga_ivtm (l : LiquidacionIVTM)
    (h : ExentoIVTM l.exencion) : l.cuotaAnual = 0 := by
  unfold LiquidacionIVTM.cuotaAnual
  simp [h]

/-- [TRLRHL 92.3.b)] El remolque de carga útil no superior a 750 kilogramos no está sujeto y el
flujo no le gira cuota. -/
theorem el_remolque_ligero_no_paga_ivtm (l : LiquidacionIVTM)
    (hclase : l.vehiculo.clase = .remolque) (hcarga : l.vehiculo.cargaUtilKg ≤ 750) :
    l.cuotaAnual = 0 := by
  unfold LiquidacionIVTM.cuotaAnual
  rw [ite_eq_right]
  intro hc
  exact hc.1.2.2 (by
    unfold NoSujetoRemolqueLigero
    exact ⟨hclase, hcarga⟩)

/-- [TRLRHL 95.4] Un coeficiente admisible no multiplica la tarifa por más de dos. -/
theorem el_coeficiente_del_ivtm_no_pasa_del_doble (l : LiquidacionIVTM)
    (h : l.coeficienteAdmisible) :
    cuotaIVTMConCoeficiente l.cuotaDeTarifa l.coeficiente ≤
      aplicarPuntosBasicos l.cuotaDeTarifa 20000 := by
  have h1 := h
  unfold LiquidacionIVTM.coeficienteAdmisible CoeficienteIVTMValido coeficienteIVTMMaximo at h1
  unfold cuotaIVTMConCoeficiente
  exact aplicarPuntosBasicos_mono_en_el_porcentaje _ _ _ h1

/-- [TRLRHL 95.6] La bonificación nunca deja la cuota del IVTM por encima de la cuota con el
coeficiente y sin bonificar. -/
theorem la_bonificacion_no_agrava_la_cuota_del_ivtm (l : LiquidacionIVTM) :
    l.cuotaAnual ≤ cuotaIVTMConCoeficiente l.cuotaDeTarifa l.coeficiente := by
  unfold LiquidacionIVTM.cuotaAnual
  split
  · exact minorarEnPorcentaje_le _ _
  · exact Nat.zero_le _

/-- Un prorrateo por trimestres naturales no supera la cuota anual de la que sale. -/
theorem el_prorrateo_no_supera_la_cuota (cuota : Centimos) (trimestres : Nat)
    (h : trimestres ≤ 4) : cuota * trimestres / 4 ≤ cuota := by
  have hmul : cuota * trimestres ≤ cuota * 4 := Nat.mul_le_mul_left cuota h
  have hdiv : cuota * trimestres / 4 ≤ cuota * 4 / 4 := Nat.div_le_div_right hmul
  have h4 : cuota * 4 / 4 = cuota := by
    rw [Nat.mul_comm]
    exact Nat.mul_div_cancel_left cuota (by decide : 0 < 4)
  rwa [h4] at hdiv

/-- [TRLRHL 96.3] El prorrateo de la primera adquisición no supera la cuota anual. -/
theorem el_prorrateo_del_ivtm_no_supera_la_cuota (l : LiquidacionIVTM) (t : Nat)
    (h : l.trimestreDeLaPrimeraAdquisicion = some t) (ht1 : 1 ≤ t) (ht4 : t ≤ 4) :
    l.cuotaDelPeriodo ≤ l.cuotaAnual := by
  unfold LiquidacionIVTM.cuotaDelPeriodo
  rw [h]
  exact el_prorrateo_no_supera_la_cuota l.cuotaAnual _
    (by unfold trimestresDeLaPrimeraAdquisicion; split <;> omega)

/-! ## Flujo del IIVTNU: la comparación entre el método objetivo y el real

La cadena de los arts. 104, 107 y 108. La no sujeción por el título se consulta primero; después se
constata el incremento real de valor del suelo —sin el cual no hay sujeción—; la base objetiva sale
del valor del terreno corregido por el coeficiente del período de generación; el art. 107.5 permite
al sujeto pasivo instar el incremento real, que solo se toma si resulta inferior; y sobre la base
elegida se aplica el tipo. -/

/-- [TRLRHL 104.3] [TRLRHL 104.4] [TRLRHL 104.5] [TRLRHL 107] [TRLRHL 108] Datos de una liquidación
del IIVTNU: los valores del terreno y del período de generación, la no sujeción por el título, el
tipo y la bonificación. -/
structure LiquidacionIIVTNU where
  /-- [TRLRHL 104.5] [TRLRHL 107] Valores del terreno, período de generación y opción por la base
  real. -/
  datos : DatosIIVTNU := {}
  /-- [TRLRHL 107.4] Criterios interpretativos del coeficiente del período inferior a un año. -/
  criterios : TributosLocales.Criterios := {}
  /-- [TRLRHL 104.3] [TRLRHL 104.4] No sujeción por el título de la operación, si concurre. -/
  noSujecion : Option NoSujecionIIVTNU := none
  /-- [TRLRHL 108.1] Tipo de gravamen, que no puede pasar del 30 %. -/
  tipo : PuntosBasicos := 3000
  /-- [TRLRHL 108.3] [TRLRHL 108.4] [TRLRHL 108.5] Bonificación aplicada a la cuota íntegra. -/
  bonificacion : PuntosBasicos := 0

/-- [TRLRHL 104.3] [TRLRHL 104.4] ¿Está sujeta la operación por su título? -/
def LiquidacionIIVTNU.sujetaPorElTitulo (l : LiquidacionIIVTNU) : Prop :=
  ¬ NoSujetaPorElTitulo l.noSujecion

/-- [TRLRHL 104.5] [TRLRHL 107.5] El incremento real de valor del suelo, que es el que decide si hay
sujeción y el que el art. 107.5 permite oponer a la base objetiva. -/
def LiquidacionIIVTNU.incrementoRealDelFlujo (l : LiquidacionIIVTNU) : Centimos :=
  incrementoRealDelSuelo l.datos.valores

/-- [TRLRHL 107.1] La base objetiva: el valor del terreno por el coeficiente del período de
generación. -/
def LiquidacionIIVTNU.baseObjetivaDelFlujo (l : LiquidacionIIVTNU) : Centimos :=
  TributosLocales.baseObjetiva l.criterios l.datos

/-- [TRLRHL 104.3] [TRLRHL 104.4] [TRLRHL 107.5] La base imponible: cero si la operación no está
sujeta por su título y, si lo está, la que resulte de comparar la objetiva con el incremento real. -/
def LiquidacionIIVTNU.baseImponibleDelFlujo (l : LiquidacionIIVTNU) : Centimos :=
  if NoSujetaPorElTitulo l.noSujecion then 0
  else baseImponibleIIVTNU l.criterios l.datos

/-- [TRLRHL 104.5] [TRLRHL 108.2] [TRLRHL 108.3] La cuota: cero si la operación no está sujeta por su
título y, si lo está, la del art. 108 —que ya es cero cuando no hay incremento de valor—. -/
def LiquidacionIIVTNU.cuotaDelFlujo (l : LiquidacionIIVTNU) : Centimos :=
  if NoSujetaPorElTitulo l.noSujecion then 0
  else cuotaIIVTNU l.criterios l.datos l.tipo l.bonificacion

/-- Escenario 11: transmisión de un inmueble de 200.000 € de valor catastral —60.000 € de suelo—,
adquirido por 200.000 € y transmitido por 300.000 € a los diez años, con la base real instada
([TRLRHL 104.5], [TRLRHL 107.4], [TRLRHL 107.5]). -/
def escenarioPlusvaliaGanancia : LiquidacionIIVTNU :=
  { datos :=
      { valores :=
          { valorDelTituloDeTransmision := euros 300000
            valorDelTituloDeAdquisicion := euros 200000
            valorCatastralDelTerreno := euros 60000
            valorCatastralTotal := euros 200000 }
        aniosCompletosDeGeneracion := 10
        instadaLaBaseReal := true }
    tipo := 3000 }

/-- Escenario 12: la misma transmisión por 210.000 €, en la que el incremento real queda por debajo
de la base objetiva y por eso desplaza a la objetiva ([TRLRHL 107.5]). -/
def escenarioPlusvaliaRealMenor : LiquidacionIIVTNU :=
  { escenarioPlusvaliaGanancia with
      datos :=
        { escenarioPlusvaliaGanancia.datos with
            valores :=
              { escenarioPlusvaliaGanancia.datos.valores with
                  valorDelTituloDeTransmision := euros 210000 } } }

/-- Escenario 13: la misma transmisión por 190.000 €, en la que no hay incremento de valor
([TRLRHL 104.5]). -/
def escenarioPlusvaliaSinIncremento : LiquidacionIIVTNU :=
  { escenarioPlusvaliaGanancia with
      datos :=
        { escenarioPlusvaliaGanancia.datos with
            valores :=
              { escenarioPlusvaliaGanancia.datos.valores with
                  valorDelTituloDeTransmision := euros 190000 } } }

/-- Escenario 14: aportación del inmueble a la sociedad conyugal, no sujeta por el título
([TRLRHL 104.3]). -/
def escenarioPlusvaliaAportacionConyugal : LiquidacionIIVTNU :=
  { escenarioPlusvaliaGanancia with noSujecion := some .aportacionALaSociedadConyugal }

example : escenarioPlusvaliaGanancia.incrementoRealDelFlujo = euros 30000 := by decide
example : escenarioPlusvaliaGanancia.baseObjetivaDelFlujo = euros 13200 := by decide
example : escenarioPlusvaliaGanancia.baseImponibleDelFlujo = euros 13200 := by decide
example : escenarioPlusvaliaGanancia.cuotaDelFlujo = euros 3960 := by decide
example : escenarioPlusvaliaRealMenor.incrementoRealDelFlujo = euros 3000 := by decide
example : escenarioPlusvaliaRealMenor.baseImponibleDelFlujo = euros 3000 := by decide
example : escenarioPlusvaliaRealMenor.cuotaDelFlujo = euros 900 := by decide
example : escenarioPlusvaliaSinIncremento.incrementoRealDelFlujo = 0 := by decide
example : ¬ ExisteIncremento escenarioPlusvaliaSinIncremento.datos.valores := by decide
example : escenarioPlusvaliaSinIncremento.cuotaDelFlujo = 0 := by decide
example : escenarioPlusvaliaAportacionConyugal.noSujecion ≠ none := by decide
example : escenarioPlusvaliaAportacionConyugal.baseImponibleDelFlujo = 0 := by decide
example : escenarioPlusvaliaAportacionConyugal.cuotaDelFlujo = 0 := by decide

/-- [TRLRHL 104.5] Sin incremento real de valor del suelo no hay sujeción y el flujo no gira cuota,
aunque la base objetiva del art. 107.1 sea positiva. -/
theorem la_plusvalia_no_se_gira_sin_incremento (l : LiquidacionIIVTNU)
    (h : ¬ ExisteIncremento l.datos.valores) : l.cuotaDelFlujo = 0 := by
  unfold LiquidacionIIVTNU.cuotaDelFlujo
  split
  · rfl
  · exact sin_incremento_la_cuota_es_cero l.criterios l.datos l.tipo l.bonificacion h

/-- [TRLRHL 104.3] [TRLRHL 104.4] La operación no sujeta por su título no se gira, tenga o no
incremento de valor. -/
theorem la_no_sujecion_por_el_titulo_anula_la_plusvalia (l : LiquidacionIIVTNU)
    (h : NoSujetaPorElTitulo l.noSujecion) : l.cuotaDelFlujo = 0 := by
  unfold LiquidacionIIVTNU.cuotaDelFlujo
  simp [h]

/-- [TRLRHL 107.5] Cuando el sujeto pasivo insta el incremento real y este resulta inferior a la base
objetiva, la base imponible es el incremento real: la comparación elige la menor. -/
theorem la_comparacion_elige_el_incremento_real (l : LiquidacionIIVTNU)
    (hns : ¬ NoSujetaPorElTitulo l.noSujecion)
    (h : ProcedeLaBaseReal l.criterios l.datos) :
    l.baseImponibleDelFlujo = l.incrementoRealDelFlujo := by
  unfold LiquidacionIIVTNU.baseImponibleDelFlujo LiquidacionIIVTNU.incrementoRealDelFlujo
  rw [ite_eq_right hns]
  exact la_base_real_se_toma_cuando_es_inferior l.criterios l.datos h

/-- [TRLRHL 107.5] La base del flujo nunca supera la objetiva: o es la objetiva, o es un incremento
real que solo se toma por ser inferior. -/
theorem la_base_del_flujo_nunca_supera_la_objetiva (l : LiquidacionIIVTNU) :
    l.baseImponibleDelFlujo ≤ l.baseObjetivaDelFlujo := by
  unfold LiquidacionIIVTNU.baseImponibleDelFlujo LiquidacionIIVTNU.baseObjetivaDelFlujo
  split
  · exact Nat.zero_le _
  · by_cases h : ProcedeLaBaseReal l.criterios l.datos
    · rw [la_base_real_se_toma_cuando_es_inferior l.criterios l.datos h]
      exact Nat.le_of_lt h.2
    · rw [show baseImponibleIIVTNU l.criterios l.datos =
          TributosLocales.baseObjetiva l.criterios l.datos from by
        unfold baseImponibleIIVTNU
        rw [ite_eq_right h]]
      exact Nat.le_refl _

/-- [TRLRHL 107.5] Instar la base real no basta: si el incremento real no es inferior a la base
objetiva, el flujo sigue girando sobre la objetiva. -/
theorem la_instancia_del_sujeto_no_cambia_la_base_del_flujo (l : LiquidacionIIVTNU)
    (hns : ¬ NoSujetaPorElTitulo l.noSujecion)
    (h : l.baseObjetivaDelFlujo ≤ l.incrementoRealDelFlujo) :
    l.baseImponibleDelFlujo = l.baseObjetivaDelFlujo := by
  unfold LiquidacionIIVTNU.baseImponibleDelFlujo LiquidacionIIVTNU.baseObjetivaDelFlujo
    LiquidacionIIVTNU.incrementoRealDelFlujo at *
  rw [ite_eq_right hns]
  exact TributosLocales.la_instancia_sin_incremento_menor_no_cambia_la_base l.criterios l.datos h

/-- [TRLRHL 104.5] Si el valor de transmisión no supera el de adquisición, el flujo constata la
inexistencia de incremento y no hay sujeción. -/
theorem sin_incremento_el_flujo_no_esta_sujeto (l : LiquidacionIIVTNU)
    (h : valorDeTransmision l.datos.valores ≤ valorDeAdquisicion l.datos.valores) :
    ¬ ExisteIncremento l.datos.valores :=
  sin_incremento_no_hay_sujecion l.datos.valores h

/-! ## Flujo de las tasas locales: hecho imponible, cuantía y tope del coste

La cadena de los arts. 20, 23 y 24. El servicio o aprovechamiento determina si hay tasa o precio
público; la cuantía sale de la regla del art. 24 —el 1,5 por ciento de los ingresos brutos en las
empresas de suministros o el importe que fija la ordenanza—; y las tasas por servicios no pueden
exceder, en su conjunto, del coste real o previsible. -/

/-- [TRLRHL 20.1] [TRLRHL 23.2] [TRLRHL 24.1] [TRLRHL 24.2] [TRLRHL 24.3] Datos de una tasa local:
el servicio, la modalidad —que determina el sustituto—, la regla de cuantificación, los ingresos
brutos del régimen especial, el importe de la ordenanza y el coste del servicio. -/
structure LiquidacionTasa where
  /-- [TRLRHL 20.1] El servicio o actividad y las circunstancias que lo convierten en tasa. -/
  servicio : ServicioLocal := {}
  /-- [TRLRHL 23.2] Modalidad de la tasa, que fija el sustituto del contribuyente. -/
  modalidad : ModalidadDeTasa := .otra
  /-- [TRLRHL 24.1] Regla de cuantificación aplicable. -/
  regla : ReglaDeCuantificacion := .servicioPublico
  /-- [TRLRHL 24.1.c)] Ingresos brutos de facturación del régimen especial. -/
  ingresosBrutos : Centimos := 0
  /-- [TRLRHL 24.3.b)] Importe que fija la ordenanza. -/
  importeFijado : Centimos := 0
  /-- [TRLRHL 24.2] Coste real o previsible del servicio o actividad. -/
  costeDelServicio : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 24.1] [TRLRHL 24.3.b)] La cuantía de la tasa: el 1,5 por ciento de los ingresos brutos
en el régimen especial y el importe de la ordenanza en las demás. -/
def LiquidacionTasa.cuantia (l : LiquidacionTasa) : Centimos :=
  match l.regla with
  | .suministrosBasicos => tasaDeSuministros l.ingresosBrutos
  | _ => l.importeFijado

/-- [TRLRHL 20.1.B)] ¿Procede la tasa y no el precio público? -/
def LiquidacionTasa.sujetaALaTasa (l : LiquidacionTasa) : Prop :=
  l.servicio.procedeTasa = true

/-- [TRLRHL 24.2] ¿Cabe la cuantía dentro del coste real o previsible del servicio? -/
def LiquidacionTasa.cabeEnElTopeDeCoste (l : LiquidacionTasa) : Prop :=
  RespetanElTopeDeCoste [l.cuantia] l.costeDelServicio

instance (l : LiquidacionTasa) : Decidable l.cabeEnElTopeDeCoste :=
  inferInstanceAs (Decidable (RespetanElTopeDeCoste [l.cuantia] l.costeDelServicio))

/-- [TRLRHL 20.1.B)] [TRLRHL 41] La cuantía exigible: cero si el servicio genera precio público y no
tasa. -/
def LiquidacionTasa.cuantiaExigible (l : LiquidacionTasa) : Centimos :=
  if l.servicio.procedeTasa then l.cuantia else 0

/-- Escenario 15: tasa del régimen especial de las empresas de suministros sobre 400.000 € de
ingresos brutos ([TRLRHL 24.1.c)]). -/
def escenarioTasaDeSuministros : LiquidacionTasa :=
  { servicio := { afectaDeModoParticular := true }
    modalidad := .otra
    regla := .suministrosBasicos
    ingresosBrutos := euros 400000
    costeDelServicio := euros 7000 }

/-- Escenario 16: tasa por un servicio que cuesta 100 € y por el que la ordenanza fija 80 €
([TRLRHL 24.2], [TRLRHL 24.3.b)]). -/
def escenarioTasaDeServicioDentroDelCoste : LiquidacionTasa :=
  { servicio := { impuestaPorLeyOReglamento := true, afectaDeModoParticular := true }
    modalidad := .porLicenciasUrbanisticas
    regla := .servicioPublico
    importeFijado := euros 80
    costeDelServicio := euros 100 }

/-- Escenario 17: la misma tasa por 120 € sobre un servicio que cuesta 100 €, que rompe el tope del
art. 24.2. -/
def escenarioTasaDeServicioPorEncimaDelCoste : LiquidacionTasa :=
  { escenarioTasaDeServicioDentroDelCoste with importeFijado := euros 120 }

example : escenarioTasaDeSuministros.cuantia = euros 6000 := by decide
example : escenarioTasaDeSuministros.cabeEnElTopeDeCoste := by decide
example : escenarioTasaDeServicioDentroDelCoste.cabeEnElTopeDeCoste := by decide
example : ¬ escenarioTasaDeServicioPorEncimaDelCoste.cabeEnElTopeDeCoste := by decide
example : escenarioTasaDeServicioDentroDelCoste.cuantiaExigible = euros 80 := by decide
/-- Escenario 16 bis: el mismo servicio prestado por el sector privado, que genera precio público
y no tasa ([TRLRHL 20.1.B).b)], [TRLRHL 41]). -/
def escenarioTasaDePrecioPublico : LiquidacionTasa :=
  { servicio := { loPrestaElSectorPrivado := true, afectaDeModoParticular := true }
    modalidad := .porLicenciasUrbanisticas
    regla := .servicioPublico
    importeFijado := euros 80
    costeDelServicio := euros 100 }

example : escenarioTasaDePrecioPublico.cuantiaExigible = 0 := by decide
example : sustitutoDelContribuyente .porLicenciasUrbanisticas = .constructorOContratista := by
  decide

/-- [TRLRHL 20.1.B)] [TRLRHL 41] Donde el servicio genera precio público no se exige tasa: la
cuantía exigible es cero. -/
theorem donde_no_hay_tasa_no_se_exige_cuantia (l : LiquidacionTasa)
    (h : l.servicio.procedeTasa = false) : l.cuantiaExigible = 0 := by
  unfold LiquidacionTasa.cuantiaExigible
  simp [h]

/-- [TRLRHL 24.2] Una tasa por encima del coste real o previsible no cabe en el tope legal. -/
theorem una_tasa_por_encima_del_coste_no_cabe_en_el_tope (l : LiquidacionTasa)
    (h : l.costeDelServicio < l.cuantia) : ¬ l.cabeEnElTopeDeCoste :=
  una_tasa_por_encima_rompe_el_tope [l.cuantia] l.costeDelServicio l.cuantia h (by simp)

/-- [TRLRHL 24.2] El tope del coste no rige para las tasas del dominio público: solo para las que
retribuyen un servicio o una actividad. -/
theorem el_aprovechamiento_especial_no_esta_sujeto_al_tope_del_coste (l : LiquidacionTasa)
    (h : l.regla = .suministrosBasicos) : l.regla.aplicaElTopeDeCoste = false := by
  rw [h]
  rfl

/-- [TRLRHL 24.1.c)] La tasa del régimen especial crece con los ingresos brutos de facturación. -/
theorem la_tasa_de_suministros_crece_con_los_ingresos (a b : Centimos) (h : a ≤ b) :
    tasaDeSuministros a ≤ tasaDeSuministros b :=
  la_tasa_de_suministros_es_monotona h

/-- [TRLRHL 20.1.B)] [TRLRHL 41] Tasa y precio público se excluyen sobre el mismo servicio: si
procede la tasa, no procede el precio público. -/
theorem la_tasa_y_el_precio_publico_no_coexisten (l : LiquidacionTasa) :
    l.servicio.procedeTasa = true → l.servicio.procedePrecioPublico = false :=
  tasa_y_precio_publico_se_excluyen l.servicio

/-! ## Flujo del recurso de reposición local

La cadena del art. 14.2. Contra el acto de aplicación solo cabe el recurso de reposición; el
recurso se interpone en el mes siguiente a la notificación o al fin de la exposición pública; su
interposición no suspende el acto salvo sanción o garantía tasada; se resuelve en el mes y, si no
hay resolución, el silencio desestima; y contra la resolución solo queda el
contencioso-administrativo. -/

/-- [TRLRHL 14.2] Una reclamación local: el acto de aplicación impugnado, el recurso interpuesto y la
resolución dictada. -/
structure ReclamacionLocal where
  /-- [TRLRHL 14.2] Acto de aplicación y efectividad del tributo. -/
  acto : ActoDeAplicacion := {}
  /-- [TRLRHL 14.2] Recurso de reposición interpuesto. -/
  recurso : RecursoDeReposicion := {}
  /-- [TRLRHL 14.2.m)] Resolución del recurso. -/
  resolucion : ResolucionDelRecurso := {}

/-- [TRLRHL 14.2] Las vías de impugnación que abre el acto. -/
def ReclamacionLocal.vias (l : ReclamacionLocal) : List ViaDeImpugnacion :=
  ViasDeImpugnacion l.acto

/-- [TRLRHL 14.2.c)] ¿Se ha interpuesto el recurso en el mes de plazo? -/
def ReclamacionLocal.interpuestaEnPlazo (l : ReclamacionLocal) : Prop :=
  l.recurso.interpuestoEnPlazo

instance (l : ReclamacionLocal) : Decidable l.interpuestaEnPlazo :=
  inferInstanceAs (Decidable l.recurso.interpuestoEnPlazo)

/-- [TRLRHL 14.2.a)] ¿Se abre la reclamación económico-administrativa tras la reposición? -/
def ReclamacionLocal.abreLaReclamacion (l : ReclamacionLocal)
    (reposicionInterpuesta : Bool) : Bool :=
  reclamacionEconomicoAdministrativaAdmisible l.acto reposicionInterpuesta

/-- [TRLRHL 14.2.i)] ¿Se suspende la ejecución del acto impugnado? -/
def ReclamacionLocal.suspendeLaEjecucion (l : ReclamacionLocal) : Bool :=
  l.recurso.seSuspendeLaEjecucion

/-- [TRLRHL 14.2.l)] ¿Se ha resuelto en el mes? -/
def ReclamacionLocal.resueltaEnPlazo (l : ReclamacionLocal) : Prop :=
  l.recurso.resueltoEnPlazo

instance (l : ReclamacionLocal) : Decidable l.resueltaEnPlazo :=
  inferInstanceAs (Decidable l.recurso.resueltoEnPlazo)

/-- [TRLRHL 14.2.l)] ¿Se entiende desestimada por silencio? -/
def ReclamacionLocal.desestimadaPorSilencio (l : ReclamacionLocal) : Prop :=
  l.recurso.desestimadoPorSilencio

instance (l : ReclamacionLocal) : Decidable l.desestimadaPorSilencio :=
  inferInstanceAs (Decidable l.recurso.desestimadoPorSilencio)

/-- [TRLRHL 14.2.m)] ¿Reúne la resolución los requisitos de forma y contenido? -/
def ReclamacionLocal.resolucionValida (l : ReclamacionLocal) : Bool :=
  l.resolucion.esValida

/-- Escenario 18: recurso interpuesto a los veinte días de la notificación, resuelto a los veinticinco
y notificado a los cinco ([TRLRHL 14.2.c)], [TRLRHL 14.2.l)], [TRLRHL 14.2.n)]). -/
def escenarioReposicionEnPlazo : ReclamacionLocal :=
  { recurso :=
      { diasDesdeElHechoQueAbreElPlazo := 20
        diasDesdeLaPresentacion := 25
        diasHastaLaNotificacion := 5
        resueltoExpresamente := true } }

/-- Escenario 19: recurso interpuesto a los treinta y un días, fuera del mes del art. 14.2.c). -/
def escenarioReposicionFueraDePlazo : ReclamacionLocal :=
  { escenarioReposicionEnPlazo with
      recurso :=
        { escenarioReposicionEnPlazo.recurso with
            diasDesdeElHechoQueAbreElPlazo := 31 } }

/-- Escenario 20: recurso sin resolver a los cuarenta y cinco días de su presentación
([TRLRHL 14.2.l)]). -/
def escenarioReposicionSinResolver : ReclamacionLocal :=
  { recurso :=
      { diasDesdeElHechoQueAbreElPlazo := 10
        diasDesdeLaPresentacion := 45
        resueltoExpresamente := false } }

example : escenarioReposicionEnPlazo.interpuestaEnPlazo := by decide
example : escenarioReposicionEnPlazo.resueltaEnPlazo := by decide
example : escenarioReposicionEnPlazo.recurso.notificadaEnPlazo := by decide
example : escenarioReposicionEnPlazo.resolucionValida = true := by decide
example : ¬ escenarioReposicionFueraDePlazo.interpuestaEnPlazo := by decide
example : escenarioReposicionSinResolver.desestimadaPorSilencio := by decide
example : escenarioReposicionEnPlazo.suspendeLaEjecucion = false := by decide
example : ({ escenarioReposicionEnPlazo with
      recurso :=
        { escenarioReposicionEnPlazo.recurso with
            solicitoLaSuspension := true
            aportoGarantiaTasada := true } } : ReclamacionLocal).suspendeLaEjecucion = true := by
  decide
example : ({ escenarioReposicionEnPlazo with
      recurso :=
        { escenarioReposicionEnPlazo.recurso with
            diasHastaLaNotificacion := 11 } } : ReclamacionLocal).recurso.notificadaEnPlazo = false := by
  decide

/-- [TRLRHL 14.2] Contra la liquidación local, acto de aplicación, no cabe el recurso de alzada: solo
la reposición y, tras ella, el contencioso. -/
theorem contra_la_liquidacion_local_no_cabe_la_alzada (r : ReclamacionLocal)
    (ha : r.acto.esActoDeAplicacion = true)
    (hc : r.acto.confirmadoPorSentenciaFirme = false) :
    ViaDeImpugnacion.alzada ∉ r.vias :=
  contra_un_acto_de_aplicacion_no_cabe_la_alzada r.acto ha hc

/-- [TRLRHL 14.2.a)] Sin recurso de reposición previo no se abre la reclamación
económico-administrativa contra la liquidación. -/
theorem sin_reposicion_previa_no_hay_reclamacion_local (r : ReclamacionLocal) :
    r.abreLaReclamacion false = false :=
  sin_reposicion_previa_no_hay_reclamacion r.acto

/-- [TRLRHL 14.2.i)] La sola interposición del recurso no suspende la ejecución de la liquidación. -/
theorem interponer_el_recurso_no_suspende_la_liquidacion (r : ReclamacionLocal)
    (h : r.recurso.actoSancionador = false)
    (hs : r.recurso.solicitoLaSuspension = false) : r.suspendeLaEjecucion = false :=
  la_interposicion_no_suspende r.recurso h hs

/-- [TRLRHL 14.2.i)] Fuera del caso de la sanción, la suspensión exige garantía tasada: pedida sin
ella, el acto se ejecuta. -/
theorem la_suspension_exige_garantia_tasada (r : ReclamacionLocal)
    (h : r.recurso.actoSancionador = false) (hg : r.recurso.aportoGarantiaTasada = false)
    (hs : r.recurso.solicitoLaSuspension = true) : r.suspendeLaEjecucion = false :=
  sin_garantia_no_hay_suspension r.recurso h hg hs

/-- [TRLRHL 14.2.l)] Agotado el mes sin resolución expresa, el silencio desestima la reclamación
local. -/
theorem el_silencio_desestima_la_reclamacion_local (r : ReclamacionLocal)
    (h : r.recurso.resueltoExpresamente = false)
    (hm : 30 < r.recurso.diasQueCuentaElPlazoDeResolucion) : r.desestimadaPorSilencio :=
  el_silencio_desestima r.recurso h hm

/-- [TRLRHL 14.2.m)] La resolución sin motivación no vale, aunque esté escrita y refiera los hechos. -/
theorem la_resolucion_sin_motivacion_no_vale_en_la_via_local (r : ReclamacionLocal)
    (h : r.resolucion.motivada = false) : r.resolucionValida = false :=
  la_resolucion_sin_motivacion_no_vale r.resolucion h

/-- [TRLRHL 14.2.ñ)] Tras la resolución del recurso no cabe plantear otro de reposición: solo queda
el contencioso-administrativo. -/
theorem tras_la_reposicion_no_cabe_otra_reposicion :
    ViaDeImpugnacion.reposicion ∉ viasTrasLaResolucion ∧
      cabeSegundoRecursoDeReposicion = false :=
  ⟨tras_la_resolucion_solo_queda_el_contencioso, no_cabe_repetir_el_recurso_de_reposicion⟩

/-! ## El expediente de liquidación local y la integración entre flujos

Los cinco impuestos —IBI, IAE, ICIO, IVTM e IIVTNU— y las tasas del municipio en un solo
expediente: el total es la suma de las cuotas líquidas y de las tasas exigibles, y cada flujo
decide antes si devenga. -/

/-- [TRLRHL 59.1] [TRLRHL 59.2] El expediente de liquidación de un ayuntamiento: los cinco impuestos
municipales y las tasas giradas en el ejercicio. -/
structure ExpedienteLocal where
  /-- [TRLRHL 60] El IBI. -/
  ibi : LiquidacionIBI := {}
  /-- [TRLRHL 78] El IAE. -/
  iae : LiquidacionIAE := {}
  /-- [TRLRHL 100] El ICIO. -/
  icio : LiquidacionICIO := {}
  /-- [TRLRHL 92] El IVTM. -/
  ivtm : LiquidacionIVTM := {}
  /-- [TRLRHL 104] El IIVTNU. -/
  iivtnu : LiquidacionIIVTNU := {}
  /-- [TRLRHL 20] Las tasas y demás prestaciones patrimoniales de carácter público local. -/
  tasas : List LiquidacionTasa := []

/-- [TRLRHL 20] Lo que se exige por tasas, contando solo las que proceden como tasa. -/
def ExpedienteLocal.totalDeTasas (l : ExpedienteLocal) : Centimos :=
  sumaCentimos (l.tasas.map LiquidacionTasa.cuantiaExigible)

/-- [TRLRHL 61] [TRLRHL 78] [TRLRHL 92] [TRLRHL 100] [TRLRHL 104] Lo que se exige por los cinco
impuestos municipales. -/
def ExpedienteLocal.totalDeImpuestos (l : ExpedienteLocal) : Centimos :=
  l.ibi.cuotaLiquida + l.iae.cuotaLiquida + l.icio.cuotaLiquida + l.ivtm.cuotaAnual +
    l.iivtnu.cuotaDelFlujo

/-- [TRLRHL 2.1] El total del expediente: los impuestos más las tasas. -/
def ExpedienteLocal.total (l : ExpedienteLocal) : Centimos :=
  l.totalDeImpuestos + l.totalDeTasas

example : ({} : ExpedienteLocal).total = 0 := by decide

/-- Escenario 21: expediente con los cuatro impuestos que devengan cuota y una tasa de suministros. -/
def escenarioExpedienteConCuotas : ExpedienteLocal :=
  { ibi := escenarioIBIUrbanoConVPO
    iae := escenarioIAESociedadEnElMillon
    icio := escenarioICIOConDosBonificaciones
    ivtm := escenarioIVTMTurismoCoeficienteMaximo
    iivtnu := escenarioPlusvaliaGanancia
    tasas := [escenarioTasaDeSuministros] }

/-- Escenario 22: expediente en el que solo devenga el IBI y una tasa de servicio. -/
def escenarioExpedienteCasiExento : ExpedienteLocal :=
  { ibi := escenarioIBIUrbanoConVPO
    iae := escenarioIAESociedadBajoElMillon
    icio := escenarioICIOObraPublicaExenta
    ivtm := escenarioIVTMVehiculoHistorico
    iivtnu := escenarioPlusvaliaAportacionConyugal
    tasas := [escenarioTasaDeServicioDentroDelCoste] }

example : escenarioExpedienteConCuotas.totalDeImpuestos =
    euros 300 + euros 645 + euros 20 + eurosC 143 88 + euros 3960 := by decide
example : escenarioExpedienteCasiExento.total = euros 300 + euros 80 := by decide

/-- [TRLRHL 71.2] [TRLRHL 88] [TRLRHL 103.2] [TRLRHL 95.6] El expediente suma exactamente lo que
dan los flujos encadenados: ni un céntimo más. -/
theorem el_total_es_la_suma_de_los_flujos (l : ExpedienteLocal) :
    l.total =
      l.ibi.cuotaLiquida + l.iae.cuotaLiquida + l.icio.cuotaLiquida + l.ivtm.cuotaAnual +
        l.iivtnu.cuotaDelFlujo + l.totalDeTasas := by
  unfold ExpedienteLocal.total ExpedienteLocal.totalDeImpuestos
  simp only [Nat.add_assoc]

/-- [TRLRHL 62.1] [TRLRHL 82.1] [TRLRHL 100.2] [TRLRHL 93.1] [TRLRHL 104.5] Un expediente en el que
ningún impuesto devenga cuota solo cobra las tasas. -/
theorem un_expediente_sin_cuotas_solo_cobra_las_tasas (l : ExpedienteLocal)
    (hIbi : l.ibi.cuotaLiquida = 0) (hIae : l.iae.cuotaLiquida = 0)
    (hIcio : l.icio.cuotaLiquida = 0) (hIvtm : l.ivtm.cuotaAnual = 0)
    (hIivtnu : l.iivtnu.cuotaDelFlujo = 0) : l.total = l.totalDeTasas := by
  unfold ExpedienteLocal.total ExpedienteLocal.totalDeImpuestos
  rw [hIbi, hIae, hIcio, hIvtm, hIivtnu]
  simp

/-- [TRLRHL 62.1] Un inmueble exento no aporta nada al expediente, sea cual sea su valor catastral. -/
theorem el_ibi_exento_no_aporta_al_expediente (l : ExpedienteLocal) (h : l.ibi.estaExenta) :
    l.total =
      (l.iae.cuotaLiquida + l.icio.cuotaLiquida + l.ivtm.cuotaAnual + l.iivtnu.cuotaDelFlujo) +
        l.totalDeTasas := by
  unfold ExpedienteLocal.total ExpedienteLocal.totalDeImpuestos
  rw [la_exencion_del_ibi_anula_la_cuota l.ibi h]
  simp

/-- [TRLRHL 82.1.c)] Una sociedad que no llega al millón de euros no aporta cuota de IAE al
expediente. -/
theorem la_exencion_del_millon_no_devenga_cuota (l : ExpedienteLocal)
    (h : l.iae.estaExenta) : l.iae.cuotaLiquida = 0 := by
  unfold LiquidacionIAE.estaExenta at h
  exact la_exencion_del_iae_anula_la_cuota l.iae h

/-- [TRLRHL 104.5] La plusvalía sin incremento no aporta al expediente: no hay sujeción. -/
theorem la_plusvalia_sin_incremento_no_aporta_al_expediente (l : ExpedienteLocal)
    (h : ¬ ExisteIncremento l.iivtnu.datos.valores) : l.iivtnu.cuotaDelFlujo = 0 :=
  la_plusvalia_no_se_gira_sin_incremento l.iivtnu h

/-- [TRLRHL 90.4] [TRLRHL 98.1] [TRLRHL 103.4] [TRLRHL 110.4] De los cinco impuestos, el IBI es el
único que no admite autoliquidación: los otros cuatro se giran por autoliquidación y el flujo no los
trata como si fueran padrones. -/
theorem el_ibi_es_el_unico_que_no_se_autoliquida :
    AdmiteAutoliquidacion .ibi = false ∧ AdmiteAutoliquidacion .iae = true ∧
      AdmiteAutoliquidacion .icio = true ∧ AdmiteAutoliquidacion .ivtm = true ∧
      AdmiteAutoliquidacion .iivtnu = true :=
  ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- [TRLRHL 59.1] Los impuestos obligatorios son tres y los potestativos dos: el expediente puede
carecer de ICIO y de IIVTNU, pero no de IBI, IAE ni IVTM. -/
theorem los_impuestos_del_expediente_son_los_cinco_del_titulo_ii :
    obligatorios = [.ibi, .iae, .ivtm] ∧ potestativos = [.icio, .iivtnu] := ⟨rfl, rfl⟩

/-- [TRLRHL 71.2] [TRLRHL 88] [TRLRHL 103.2] [TRLRHL 95.6] La suma de los cinco impuestos no se
dispara con las bonificaciones: cada cuota líquida es menor o igual que su cuota íntegra y el total
de impuestos no supera la suma de las cuotas íntegras. -/
theorem el_total_no_supera_la_suma_de_las_cuotas_integras (l : ExpedienteLocal) :
    l.totalDeImpuestos ≤
      l.ibi.cuotaIntegra + l.iae.cuotaTributaria + l.icio.cuotaIntegra +
        cuotaIVTMConCoeficiente l.ivtm.cuotaDeTarifa l.ivtm.coeficiente +
        cuotaIIVTNU l.iivtnu.criterios l.iivtnu.datos l.iivtnu.tipo l.iivtnu.bonificacion := by
  unfold ExpedienteLocal.totalDeImpuestos
  have hIbi := la_cuota_liquida_del_ibi_no_supera_la_integra l.ibi
  have hIcio := la_cuota_liquida_del_icio_no_supera_la_integra l.icio
  have hIvtm := la_bonificacion_no_agrava_la_cuota_del_ivtm l.ivtm
  have hIae : l.iae.cuotaLiquida ≤ l.iae.cuotaTributaria := by
    unfold LiquidacionIAE.cuotaLiquida
    split
    · exact Nat.zero_le _
    · exact minorarEnPorcentaje_le _ _
  have hIivtnu : l.iivtnu.cuotaDelFlujo ≤
      cuotaIIVTNU l.iivtnu.criterios l.iivtnu.datos l.iivtnu.tipo l.iivtnu.bonificacion := by
    unfold LiquidacionIIVTNU.cuotaDelFlujo
    split
    · exact Nat.zero_le _
    · exact Nat.le_refl _
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add hIbi hIae) hIcio)
    hIvtm) hIivtnu

end LeyEspanola.HaciendasLocales.FlujosHHLL
