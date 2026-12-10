import LeyEspanola.LGT.Tipos
import LeyEspanola.LGT.PrincipiosYFuentes
import LeyEspanola.LGT.ObligacionesYRecargos
import LeyEspanola.LGT.ObligadosYResponsables
import LeyEspanola.LGT.CuantificacionYDeuda
import LeyEspanola.LGT.Prescripcion
import LeyEspanola.LGT.NormasComunesProcedimientos
import LeyEspanola.LGT.GestionTributaria
import LeyEspanola.LGT.Inspeccion
import LeyEspanola.LGT.Recaudacion
import LeyEspanola.LGT.SancionesPrincipiosYCuantificacion
import LeyEspanola.LGT.SancionesTipificacionYProcedimiento
import LeyEspanola.LGT.RevisionYReposicion
import LeyEspanola.LGT.EconomicoAdministrativa
import LeyEspanola.LGT.DelitoFiscalYAyudasEstado

/-!
# Flujos completos: procedimientos encadenados de la Ley 58/2003

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones que cada módulo de la ley declara, para comprobar que la conjunción de las estructuras
no esconde contradicciones: que un paso cuyo resultado alimenta al siguiente no se da por cumplido en
un módulo y en el otro no. Cuando un paso no se puede encadenar con la definición del módulo que lo
formaliza, se dice aquí —y no se toca el otro módulo—.

Se formalizan cuatro flujos:

1. Autoliquidación extemporánea sin requerimiento previo ([LGT 27]): la presentación fuera de plazo
   ([LGT 122.1]), el requerimiento previo del apartado 1, el recargo del apartado 2 y los intereses
   de demora que ese mismo apartado exige pasado el año, al tipo del [LGT 26.6].
2. Impago en período voluntario y recargos del período ejecutivo ([LGT 28]): el inicio del período
   ejecutivo ([LGT 161.1]), los tres recargos del 5, 10 y 20 por ciento, las cargas del [LGT 161.4],
   la providencia de apremio del [LGT 167.1] y la incompatibilidad del [LGT 28.5] entre los recargos
   reducidos y los intereses.
3. Inspección, infracción, graduación y reducciones: el acta y sus menciones ([LGT 153], [LGT 154]),
   el concepto de infracción ([LGT 183]), la calificación y la multa del [LGT 191], los criterios de
   graduación del [LGT 187] —conformidad del interesado incluida— y las reducciones de los apartados
   1, 2 y 3 del [LGT 188].
4. Prescripción de cuatro años e interrupción: los cuatro derechos del [LGT 66], el cómputo del
   [LGT 67.1] con su regla del cobro periódico por recibo, las causas del [LGT 68.1] a [LGT 68.4] y el
   reinicio del cómputo de los apartados 6 y 7.

Cada flujo tiene un escenario concreto —importes redondos en euros, días y años numerados—, un
`example` probado con `decide` que demuestra que el escenario completo es conforme, y variantes con un
solo fallo que cortan el flujo en el paso que falla. Los escenarios se declaran como `def` para que la
variante se obtenga con `{ … with … }` de un solo campo.

Los importes van en céntimos (`Tipos.Centimos`), los porcentajes en puntos básicos y los días y años
como números naturales: día 0 es el primer día del cómputo y año 0 el primero del plazo.

## Desajustes del modelo y lagunas encontrados

Desajuste del modelo: en `ObligacionesYRecargos`, el dato `DeclaracionExtemporanea.requerimientoPrevio`
(art. 27.2) y la actuación administrativa que el mismo módulo califica de requerimiento previo
(`RequerimientoPrevio.EsRequerimientoPrevio`, art. 27.1) son campos independientes: nada obliga a que
la declaración diga lo mismo que la actuación. Este módulo los ata con
`EscenarioExtemporanea.RequerimientoCoherente`; la comprobación debería vivir en el módulo del
precepto.
Caso: una comprobación de la Administración realizada con conocimiento formal del obligado
(`actuacion := .comprobacion`, `conocimientoFormalDelObligado := true`) con la declaración presentada
con `requerimientoPrevio := false`: el recargo sale 240 € sobre 3.000 € al 8 por ciento, cuando el
art. 27.1 lo excluye por haber requerimiento previo. Solo la comprobación de coherencia del flujo lo
detiene.
Fuente: texto del art. 27.1, párrafo 2.º («se considera requerimiento previo cualquier actuación
administrativa realizada con conocimiento formal del obligado tributario conducente al reconocimiento
…»).

Desajuste del modelo: la reducción del [LGT 188.1] se declara dos veces y con dos enumeraciones
distintas: `Inspeccion.reduccionDeLaSancion` la da como porcentaje de cada `ClaseActa` del art. 154.1
(65, 30 y 0 por ciento) y `SancionesPrincipiosYCuantificacion.porcentaje1881` la da como porcentaje de
cada `ViaReduccion188` (65, 30 y 0 por ciento). Además, `Inspeccion.sancionTrasLaReduccion` y
`SancionesPrincipiosYCuantificacion.SancionTras1881` son dos formas de restar la misma reducción y
nada las obliga a coincidir. Este módulo las ata con `viaReduccion`,
`las_dos_reducciones_coinciden` y `las_dos_formas_de_reducir_la_sancion_coinciden`; el puente debería
estar en uno de los dos módulos y no aquí.
Caso: un acta de conformidad con una sanción de 100 €: los dos módulos dan 30 € de reducción y 70 € de
sanción, pero son dos definiciones separadas y una reforma del porcentaje en un solo módulo los
separaría sin que el kernel lo notara.
Fuente: arts. 154.1, 155.2.c) y 188.1, LGT (BOE-A-2003-23186); redacción del apartado 1 del art. 188
por el art. 13.18 de la Ley 11/2021, de 9 de julio (BOE-A-2021-11473).

Desajuste del modelo: los dos recargos que pueden pesar a la vez sobre la misma autoliquidación no
están conectados. `ObligacionesYRecargos.DeclaracionExtemporanea` mide el retraso en «meses completos»
y «días adicionales» —art. 27.2—, mientras que `Recaudacion.inicioEjecutivoAutoliquidada` necesita el
fin del plazo y el día de presentación —art. 161.1.b)— y `ObligacionesYRecargos.SituacionDeRecaudacion`
el hecho del pago —art. 28—. No hay ninguna función que lleve de los meses de retraso del art. 27 a los
días del art. 161.1.b): el escenario del flujo 2 pone el día de presentación a mano.
Caso: autoliquidación de 3.000 € presentada el día 130 con plazo que vencía el día 100 y sin ingreso:
el art. 27.2 devenga el recargo del 8 por ciento y el art. 161.1.b inicia el período ejecutivo el día
131, con lo que el recargo del art. 28 se acumula sobre el mismo importe. El modelo solo lo permite
poniendo a mano los dos datos que la ley relaciona.
Fuente: arts. 27.3 y 161.1.b), LGT («no impedirá la exigencia de los recargos e intereses del período
ejecutivo que correspondan sobre el importe de la autoliquidación»).

Laguna: el art. 187.1 incrementa «la sanción mínima» en puntos porcentuales sin decir qué ocurre si el
incremento la lleva por encima del máximo de la multa que fija el precepto que la tipifica. El art.
191.2 fija la multa por infracción leve en el 50 por ciento exacto y el art. 191.3 la grave entre el 50
y el 100 por ciento; como en la leve el mínimo y el máximo coinciden, en cuanto concurre un solo
criterio la sanción mínima graduada pasa del máximo de su propia banda. El modelo no tiene tope y este módulo tampoco lo inventa: el flujo usa
una infracción grave, en la que la suma cabe dentro de la banda, y comprueba el exceso en un ejemplo
aparte.
Caso: infracción leve del art. 191.2 (50 por ciento) con comisión repetida por infracción grave (+15
puntos) y perjuicio económico del 50 por ciento (+15): la sanción mínima graduada sería del 80 por
ciento, por encima del 50 que el art. 191.2 fija para la leve. Es el enunciado que comprueba
`sin_tope_la_graduacion_sale_de_la_banda` con los treinta puntos del escenario del flujo 3.
Fuente: arts. 187.1 y 191.2 a 191.4, LGT (BOE-A-2003-23186).

Fricción: el art. 187.1.d) y el art. 188.1.b) usan dos veces la palabra «conformidad» con alcances
distintos. El criterio de graduación concurre, fuera de la inspección, con el simple silencio —no
recurrir la liquidación— y en la inspección con el acta de conformidad; la reducción del 30 por ciento,
en cambio, se llama «supuestos de conformidad» sin definirlos. El modelo lo resuelve con dos
estructuras distintas (`ConcurreConformidad187`, que admite la conformidad presunta, y
`ViaReduccion188`, que solo tiene las tres vías del art. 188.1). El flujo ata las dos por la clase de
acta.
Caso: una liquidación de comprobación limitada no recurrida hace concurrir el criterio del art. 187.1.d
y, sin embargo, no hay acta de conformidad que reduzca el 30 por ciento: la reducción del art. 188.1.b
no alcanza a ese procedimiento.
Fuente: art. 187.1.d), párrafos 2.º y 3.º, y art. 188.1.b), LGT (BOE-A-2003-23186).

Interpretación: el recargo del art. 28 se calcula sobre el importe de la autoliquidación y no sobre ese
importe incrementado con el recargo del art. 27. El art. 28.1 dice «sobre la totalidad de la deuda no
ingresada en período voluntario» y el art. 27.3 concreta que los recargos del período ejecutivo se
exigen «sobre el importe de la autoliquidación».
Caso: autoliquidación de 3.000 € presentada tarde y sin ingreso: el 20 por ciento del art. 28 son 600 €
sobre los 3.000 € y no 648 € sobre los 3.000 más el recargo del 8 por ciento. El escenario del flujo 2
toma como deuda no ingresada el importe de la autoliquidación.
Fuente: arts. 27.3 y 28.1, LGT (BOE-A-2003-23186).

Simplificación: los intereses de demora del período ejecutivo y los de la presentación extemporánea se
reciben como importes del escenario, ya devengados, en lugar de calcularse día a día. Los dos preceptos
cuentan días naturales sobre un capital y un tipo (`interesDevengado`, con año de 365 días), pero el
número de días depende del calendario del tributo y de las fechas de cada actuación, que el modelo
recibe como parámetro; el flujo comprueba el encadenamiento —que solo se exigen con el recargo
ordinario y solo desde el mes decimotercero— y no la aritmética de días, que ya comprueba cada módulo.
Caso: con un tipo del 4,0625 por ciento y 60 días de retraso sobre 3.000 €, el interés del art. 27.2 son
20,03 €, que el flujo toma como dato; lo que el flujo demuestra es que no se devenga ni un día antes de
los doce meses.
Fuente: art. 26.6 y art. 27.2, párrafo 3.º, LGT (BOE-A-2003-23186).
-/

namespace LeyEspanola.LGT.FlujosLGT

open LeyEspanola
open LeyEspanola.LGT

/-! ## Utilidades de encadenamiento -/

/-- [LGT 27.2] El umbral del 15 por ciento nunca pasa de trece meses completos: doce en la lectura que
aplica el 15 por ciento en cuanto se cumplen los doce meses y trece en la que lo mantiene en el 13 por
ciento el día exacto del aniversario. -/
theorem mesesParaElQuince_le_trece (c : ObligacionesYRecargos.Criterios) :
    ObligacionesYRecargos.mesesParaElQuince c ≤ 13 := by
  unfold ObligacionesYRecargos.mesesParaElQuince
  split <;> decide

/-- [LGT 27.2] El recargo por declaración extemporánea nunca supera el 15 por ciento del importe a
ingresar: la escala crece un punto por mes hasta doce y ahí se detiene. -/
theorem porcentajeRecargoExtemporaneo_le_quince (meses dias : Nat)
    (c : ObligacionesYRecargos.Criterios) :
    ObligacionesYRecargos.porcentajeRecargoExtemporaneo meses dias c ≤ 1500 := by
  unfold ObligacionesYRecargos.porcentajeRecargoExtemporaneo
  split
  · exact Nat.le_refl 1500
  · split
    · exact Nat.le_refl 1500
    · rename_i h1 _
      have hm : meses < ObligacionesYRecargos.mesesParaElQuince c := Nat.lt_of_not_le h1
      have h13 := mesesParaElQuince_le_trece c
      have hb : meses ≤ 12 := by omega
      calc
        100 + 100 * meses ≤ 100 + 100 * 12 := Nat.add_le_add_left (Nat.mul_le_mul_left 100 hb) 100
        _ = 1300 := by decide
        _ ≤ 1500 := by decide

/-! ## Flujo 1. Autoliquidación extemporánea sin requerimiento previo ([LGT 27]) con los intereses de
demora del [LGT 26]

El orden de los pasos es el del precepto: la presentación fuera de plazo tiene que ser admisible
([LGT 122.1], que solo la cierra la prescripción), no debe haber requerimiento previo ([LGT 27.1]), el
recargo se calcula sobre el importe a ingresar ([LGT 27.2]) y los intereses de demora solo se devengan
desde el día siguiente al término de los doce meses, al tipo del [LGT 26.6]. -/

/-- Escenario completo de una autoliquidación presentada fuera de plazo: la presentación del
[LGT 122.1], la actuación de la Administración que podría ser requerimiento previo del [LGT 27.1], el
retraso y el importe del [LGT 27.2] y el tipo del [LGT 26.6]. -/
structure EscenarioExtemporanea where
  /-- [LGT 122.1] Si la presentación cae dentro del plazo y si ha prescrito el derecho a determinar la
  deuda. -/
  presentacion : GestionTributaria.PresentacionPosterior
  /-- [LGT 27.1] Actuación administrativa realizada antes de la presentación. -/
  requerimiento : ObligacionesYRecargos.RequerimientoPrevio
  /-- [LGT 27.2] Meses completos de retraso, días que los exceden e importe a ingresar. -/
  declaracion : ObligacionesYRecargos.DeclaracionExtemporanea
  /-- [LGT 26.6] Interés legal del dinero y, en su caso, el que fije la Ley de Presupuestos. -/
  tipo : ObligacionesYRecargos.DatosTipoInteres
  deriving Repr

namespace EscenarioExtemporanea

/-- [LGT 27.1] [LGT 27.2] La declaración y la actuación de la Administración dicen lo mismo sobre el
requerimiento previo. Es la comprobación que el modelo no trae: `DeclaracionExtemporanea` guarda un
`Bool` y `RequerimientoPrevio` una actuación con su conocimiento formal, sin nada que los ate. -/
def RequerimientoCoherente (e : EscenarioExtemporanea) : Prop :=
  e.declaracion.requerimientoPrevio = decide e.requerimiento.EsRequerimientoPrevio

instance (e : EscenarioExtemporanea) : Decidable e.RequerimientoCoherente :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 27.2] Porcentaje del recargo que la declaración devenga según los meses completos de retraso. -/
def porcentaje (e : EscenarioExtemporanea) : PuntosBasicos :=
  ObligacionesYRecargos.porcentajeRecargoExtemporaneo e.declaracion.mesesCompletosDeRetraso
    e.declaracion.diasAdicionalesSobreMeses

/-- [LGT 27.2] Recargo por declaración extemporánea, calculado sobre el importe a ingresar. -/
def recargo (e : EscenarioExtemporanea) : Centimos :=
  ObligacionesYRecargos.importeRecargoExtemporaneo e.declaracion

/-- [LGT 26.6] Tipo del interés de demora: el legal incrementado en el 25 por ciento, salvo la Ley de
Presupuestos o la garantía total del aplazamiento. -/
def tipoDeInteres (e : EscenarioExtemporanea) : ObligacionesYRecargos.Diezmilesimas :=
  ObligacionesYRecargos.tipoInteresDemora e.tipo

/-- [LGT 27.2] Intereses de demora de la presentación extemporánea: solo el período que empieza el día
siguiente al término de los doce meses posteriores al fin del plazo. -/
def intereses (e : EscenarioExtemporanea) : Centimos :=
  ObligacionesYRecargos.interesDeDemoraDeLaExtemporanea e.declaracion e.tipoDeInteres

/-- [LGT 27.2] Total a ingresar por la autoliquidación extemporánea: el importe, el recargo y los
intereses. -/
def totalAIngresar (e : EscenarioExtemporanea) : Centimos :=
  e.declaracion.importeAIngresar + e.recargo + e.intereses

/-- [LGT 122.1] [LGT 27.1] [LGT 27.2] El escenario es conforme si la presentación es extemporánea —fuera
de plazo y con el derecho a determinar la deuda sin prescribir—, la declaración y la actuación de la
Administración coinciden en el requerimiento previo y no lo hay, y hay un importe que ingresar. La
conjunción no admite ningún paso saltado: cada campo se evalúa con la definición del módulo que lo
formaliza. -/
def Conforme (e : EscenarioExtemporanea) : Prop :=
  e.presentacion.Extemporanea ∧ e.RequerimientoCoherente ∧
    ¬ e.requerimiento.EsRequerimientoPrevio ∧ 0 < e.declaracion.importeAIngresar

instance (e : EscenarioExtemporanea) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioExtemporanea

/-- [LGT 27.2] Autoliquidación de 3.000 € presentada siete meses después del término del plazo, sin
requerimiento previo y con el derecho a determinar la deuda sin prescribir: el recargo es del 8 por
ciento —uno más uno por cada uno de los siete meses completos— y no hay intereses, porque el párrafo
2.º los excluye hasta que transcurren los doce meses. -/
def extemporaneaSieteMeses : EscenarioExtemporanea where
  presentacion := { dentroDelPlazo := false, prescritoElDerecho := false }
  requerimiento := {}
  declaracion :=
    { mesesCompletosDeRetraso := 7
      diasAdicionalesSobreMeses := 0
      importeAIngresar := euros 3000
      requerimientoPrevio := false }
  tipo := { interesLegalDelDinero := ObligacionesYRecargos.enDiezmilesimas 325 }

example : extemporaneaSieteMeses.Conforme := by decide

/-- [LGT 27.2] Siete meses completos de retraso: siete puntos sobre el uno inicial, el 8 por ciento de
3.000 € son 240 €. -/
example : extemporaneaSieteMeses.porcentaje = 800 := by decide
example : extemporaneaSieteMeses.recargo = euros 240 := by decide

/-- [LGT 27.2] Antes de los doce meses no hay intereses de demora: el recargo los excluye. -/
example : extemporaneaSieteMeses.intereses = 0 := by decide

/-- [LGT 27.2] El total a ingresar es el importe más el recargo: 3.240 €. -/
example : extemporaneaSieteMeses.totalAIngresar = euros 3240 := by decide

/-- [LGT 27.2] La misma autoliquidación presentada catorce meses después: el recargo se detiene en el
15 por ciento y los intereses se devengan por los dos meses completos que exceden de los doce —sesenta
días—, a los que no se suman días adicionales. -/
def extemporaneaCatorceMeses : EscenarioExtemporanea :=
  { extemporaneaSieteMeses with
    declaracion :=
      { extemporaneaSieteMeses.declaracion with
        mesesCompletosDeRetraso := 14
        diasAdicionalesSobreMeses := 0 } }

example : extemporaneaCatorceMeses.Conforme := by decide
example : extemporaneaCatorceMeses.porcentaje = 1500 := by decide
example : extemporaneaCatorceMeses.recargo = euros 450 := by decide

/-- [LGT 27.2] Pasados los doce meses el recargo ya no crece y los intereses sí: sesenta días al 4,0625
por ciento sobre 3.000 € son 20,03 €, y no se devengan dos meses más por mediar catorce meses completos
en lugar de doce. -/
example : extemporaneaCatorceMeses.declaracion.diasConInteresesDeDemora = 60 := by decide
example : extemporaneaCatorceMeses.intereses = 2003 := by decide
example : extemporaneaCatorceMeses.totalAIngresar = euros 3000 + euros 450 + 2003 := by decide

/-- [LGT 27.1] La misma autoliquidación, pero después de una inspección con conocimiento formal del
obligado: hay requerimiento previo, la declaración lo declara y el recargo es cero. -/
def extemporaneaTrasInspeccion : EscenarioExtemporanea :=
  { extemporaneaSieteMeses with
    requerimiento := { actuacion := .inspeccion, conocimientoFormalDelObligado := true }
    declaracion := { extemporaneaSieteMeses.declaracion with requerimientoPrevio := true } }

/-- [LGT 27.1] Con requerimiento previo no hay recargo ni, con él, intereses de la extemporánea: el flujo
se corta en el paso del apartado 1. -/
example : extemporaneaTrasInspeccion.recargo = 0 := by decide
example : ¬ extemporaneaTrasInspeccion.Conforme := by decide

/-- [LGT 27.1] Variante con un solo fallo: la comprobación de la Administración se realizó con
conocimiento formal del obligado, pero la declaración sigue declarando que no hubo requerimiento previo.
El recargo —240 €— se devenga en el modelo porque el dato manda, y solo la comprobación de coherencia
del flujo detiene el escenario. -/
def extemporaneaIncoherente : EscenarioExtemporanea :=
  { extemporaneaSieteMeses with
    requerimiento := { actuacion := .comprobacion, conocimientoFormalDelObligado := true } }

/-- [LGT 27.1] El desajuste, en un solo enunciado: la actuación es requerimiento previo, la declaración
dice que no lo hubo, y el modelo calcula el recargo de todos modos. -/
example :
    extemporaneaIncoherente.requerimiento.EsRequerimientoPrevio ∧
      ¬ extemporaneaIncoherente.RequerimientoCoherente ∧
        extemporaneaIncoherente.recargo = euros 240 ∧
          ¬ extemporaneaIncoherente.Conforme := by
  decide

/-- [LGT 122.1] Prescrito el derecho a determinar la deuda, la presentación extemporánea deja de ser
admisible y el flujo del art. 27 no llega a empezar. -/
def extemporaneaPrescrita : EscenarioExtemporanea :=
  { extemporaneaSieteMeses with
    presentacion := { dentroDelPlazo := false, prescritoElDerecho := true } }

example : ¬ extemporaneaPrescrita.presentacion.Admisible := by decide
example : ¬ extemporaneaPrescrita.Conforme := by decide

/-- [LGT 27.1] Una actuación distinta de las del precepto no es requerimiento previo y no priva del
recargo: la lista del art. 27.1 es cerrada. -/
example :
    ¬ ({ actuacion := .otra, conocimientoFormalDelObligado := true } :
        ObligacionesYRecargos.RequerimientoPrevio).EsRequerimientoPrevio := by
  decide

/-- [LGT 27.2] El recargo nunca supera el 15 por ciento del importe a ingresar, cualquiera que sea el
retraso: pasado el año la escala se detiene y no crece un punto por mes indefinidamente. -/
theorem el_recargo_no_supera_el_quince (d : ObligacionesYRecargos.DeclaracionExtemporanea)
    (c : ObligacionesYRecargos.Criterios) :
    ObligacionesYRecargos.importeRecargoExtemporaneo d c ≤ aplicarPB d.importeAIngresar 1500 := by
  unfold ObligacionesYRecargos.importeRecargoExtemporaneo
  split
  · exact Nat.zero_le _
  · exact SancionesPrincipiosYCuantificacion.aplicarPB_mono_umbral d.importeAIngresar
      (porcentajeRecargoExtemporaneo_le_quince d.mesesCompletosDeRetraso
        d.diasAdicionalesSobreMeses c)

/-- [LGT 27.1] Con requerimiento previo el escenario no es conforme por mucho que el importe, el
retraso y el tipo estén bien: el recargo del art. 27 es la prestación que sustituye a la sanción
precisamente cuando la Administración no ha requerido antes. -/
theorem con_requerimiento_previo_no_hay_flujo (e : EscenarioExtemporanea)
    (h : e.requerimiento.EsRequerimientoPrevio) : ¬ e.Conforme := by
  intro hc
  exact hc.2.2.1 h

/-- [LGT 27.2] Mientras el retraso no llega a los doce meses el escenario no devenga intereses, el total
a ingresar es el importe más el recargo y hay algo que ingresar: el escenario conforme no calcula el
recargo sobre una base vacía. -/
theorem hasta_los_doce_meses_no_hay_intereses (e : EscenarioExtemporanea) (h : e.Conforme)
    (hm : e.declaracion.mesesCompletosDeRetraso < 12) :
    e.intereses = 0 ∧ e.totalAIngresar = e.declaracion.importeAIngresar + e.recargo ∧
      0 < e.declaracion.importeAIngresar := by
  have hdias : e.declaracion.diasConInteresesDeDemora = 0 :=
    (ObligacionesYRecargos.hasta_los_doce_meses_no_hay_intereses e.declaracion hm).2
  have hcero : e.intereses = 0 := by
    unfold EscenarioExtemporanea.intereses ObligacionesYRecargos.interesDeDemoraDeLaExtemporanea
    rw [hdias]
    simp [ObligacionesYRecargos.interesDevengado]
  exact ⟨hcero, by
    unfold EscenarioExtemporanea.totalAIngresar
    rw [hcero, Nat.add_zero], h.2.2.2⟩
/-! ## Flujo 2. Impago en período voluntario y recargos del período ejecutivo ([LGT 28])

El flujo empieza donde termina el plazo de pago en período voluntario ([LGT 62]), sigue con el inicio
del período ejecutivo ([LGT 161.1]), aplica el recargo del [LGT 28] y exige la providencia de apremio
del [LGT 167.1]. El paso que más se rompe es el del apartado 5: el recargo ejecutivo y el reducido
excluyen los intereses de demora devengados desde el inicio del período ejecutivo y el ordinario los
admite. -/

/-- Escenario completo del impago de una deuda ya liquidada o autoliquidada: el inicio del período
ejecutivo, el recargo, las cargas del [LGT 161.4] y la providencia de apremio. Los días se cuentan
desde el vencimiento del plazo de pago en período voluntario. -/
structure EscenarioApremio where
  /-- [LGT 161.1] Clase de deuda, que decide cuál de las dos reglas de inicio se aplica. -/
  clase : Recaudacion.ClaseDeuda
  /-- [LGT 62.2] [LGT 62.5] Día en que vence el plazo de pago en período voluntario. -/
  vencimiento : Nat
  /-- [LGT 161.1.b)] Día en que se presentó la autoliquidación, cuando la deuda es autoliquidada. -/
  presentacionDeLaAutoliquidacion : Nat := 0
  /-- [LGT 28.1] Deuda no ingresada en período voluntario, sobre la que se calcula el recargo. -/
  deudaNoIngresada : Centimos
  /-- [LGT 28.2] [LGT 28.3] [LGT 28.4] [LGT 28.6] Circunstancias del pago y del devengo. -/
  situacion : ObligacionesYRecargos.SituacionDeRecaudacion
  /-- [LGT 28.5] Intereses de demora devengados desde el inicio del período ejecutivo. -/
  interesesDesdeElInicio : Centimos := 0
  /-- [LGT 161.4] Costas del procedimiento de apremio, en su caso. -/
  costasDelApremio : Centimos := 0
  /-- [LGT 167.1] [LGT 167.4] Providencia de apremio notificada al obligado. -/
  providencia : Recaudacion.ProvidenciaApremio
  deriving Repr

namespace EscenarioApremio

/-- [LGT 161.1] Día en que se inicia el período ejecutivo: el siguiente al vencimiento si la deuda la
liquidó la Administración y el siguiente al mayor de los dos hitos si es una autoliquidación. -/
def inicioDelPeriodoEjecutivo (e : EscenarioApremio) : Nat :=
  match e.clase with
  | .liquidadaPorLaAdministracion => Recaudacion.inicioEjecutivoLiquidada e.vencimiento
  | .autoliquidada =>
      Recaudacion.inicioEjecutivoAutoliquidada e.vencimiento e.presentacionDeLaAutoliquidacion

/-- [LGT 28.1] [LGT 28.2] [LGT 28.3] [LGT 28.4] [LGT 28.6] Recargo del período ejecutivo sobre la
totalidad de la deuda no ingresada: 5, 10 o 20 por ciento según el apartado que concurra. -/
def recargo (e : EscenarioApremio) : Centimos :=
  ObligacionesYRecargos.importeRecargoDelPeriodoEjecutivo e.situacion e.deudaNoIngresada

/-- [LGT 28.5] Intereses exigibles: solo el recargo de apremio ordinario es compatible con los
devengados desde el inicio del período ejecutivo; con el ejecutivo y el reducido no se exigen. -/
def interesesExigibles (e : EscenarioApremio) : Centimos :=
  if e.situacion.recargo.compatibleConInteresesDeDemora = true then e.interesesDesdeElInicio else 0

/-- [LGT 161.4] Cargas del período ejecutivo que la providencia de apremio liquida. -/
def cargas (e : EscenarioApremio) : Recaudacion.CargasEjecutivas :=
  { interesesDeDemora := e.interesesExigibles
    recargosDelPeriodoEjecutivo := e.recargo
    costasDelApremio := e.costasDelApremio }

/-- [LGT 28] [LGT 161.4] Total a ingresar una vez iniciado el período ejecutivo: la deuda no ingresada,
el recargo, los intereses exigibles y las costas. -/
def total (e : EscenarioApremio) : Centimos :=
  e.deudaNoIngresada + Recaudacion.CargasEjecutivas.total e.cargas

/-- [LGT 161.1] [LGT 161.3] [LGT 28.1] [LGT 28.5] [LGT 28.6] [LGT 167.1] [LGT 167.4] El escenario es
conforme si la providencia de apremio es completa, el período ejecutivo se inicia después del
vencimiento, el recargo se devenga y no se declaran intereses que el apartado 5 excluye con el recargo
aplicable. -/
def Conforme (e : EscenarioApremio) : Prop :=
  e.providencia.completa ∧ e.vencimiento < e.inicioDelPeriodoEjecutivo ∧
    e.situacion.DevengaElRecargo ∧
      (e.situacion.recargo.compatibleConInteresesDeDemora = false → e.interesesDesdeElInicio = 0)

instance (e : EscenarioApremio) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioApremio

/-- [LGT 161.1.a)] [LGT 28.4] Deuda de 1.000 € liquidada por la Administración, con plazo de pago que
vence el día 100 e impagada: el período ejecutivo se inicia el 101, no concurren las circunstancias de
los apartados 2 y 3 y el recargo de apremio ordinario es del 20 por ciento, 200 €, compatible con los
40 € de intereses ya devengados. -/
def apremioOrdinario : EscenarioApremio where
  clase := .liquidadaPorLaAdministracion
  vencimiento := 100
  deudaNoIngresada := euros 1000
  situacion := {}
  interesesDesdeElInicio := euros 40
  costasDelApremio := 0
  providencia := {}

example : apremioOrdinario.Conforme := by decide
example : apremioOrdinario.inicioDelPeriodoEjecutivo = 101 := by decide
example : apremioOrdinario.situacion.recargo = .apremioOrdinario := by decide

/-- [LGT 28.4] El recargo ordinario es del 20 por ciento de la deuda no ingresada: 200 €. -/
example : apremioOrdinario.recargo = euros 200 := by decide

/-- [LGT 161.4] El total con el apremio ordinario es la deuda, el recargo y los intereses: 1.240 €. -/
example : apremioOrdinario.total = euros 1240 := by decide

/-- [LGT 28.2] La misma deuda satisfecha antes de la notificación de la providencia de apremio: el
recargo es el ejecutivo del 5 por ciento y, conforme al apartado 5, no se exigen los intereses
devengados desde el inicio del período ejecutivo. -/
def apremioConPagoAntesDeLaProvidencia : EscenarioApremio :=
  { apremioOrdinario with
    situacion := { pagoAntesDeLaProvidenciaDeApremio := true }
    interesesDesdeElInicio := 0 }

example : apremioConPagoAntesDeLaProvidencia.Conforme := by decide
example : apremioConPagoAntesDeLaProvidencia.recargo = euros 50 := by decide
example : apremioConPagoAntesDeLaProvidencia.total = euros 1050 := by decide

/-- [LGT 28.3] La deuda satisfecha junto con el recargo antes de la finalización del plazo del art. 62.5
para las deudas apremiadas: el recargo de apremio reducido del 10 por ciento. -/
def apremioReducido : EscenarioApremio :=
  { apremioOrdinario with
    situacion := { pagoDentroDelPlazoDel62_5ConElRecargo := true }
    interesesDesdeElInicio := 0 }

example : apremioReducido.Conforme := by decide
example : apremioReducido.recargo = euros 100 := by decide
example : apremioReducido.total = euros 1100 := by decide

/-- [LGT 28.5] Variante con un solo fallo: se paga antes de la providencia —recargo ejecutivo del 5 por
ciento— y, sin embargo, el escenario declara 40 € de intereses del período ejecutivo. El recargo del
apartado 2 los excluye y el flujo se corta en el apartado 5: el escenario no es conforme y los
intereses exigibles son cero. -/
def apremioEjecutivoConIntereses : EscenarioApremio :=
  { apremioOrdinario with situacion := { pagoAntesDeLaProvidenciaDeApremio := true } }

/-- [LGT 28.5] El fallo, en un solo enunciado: el recargo es el ejecutivo, el escenario declara intereses
y el flujo los anula y rechaza el escenario. -/
example :
    apremioEjecutivoConIntereses.recargo = euros 50 ∧
      apremioEjecutivoConIntereses.interesesDesdeElInicio = euros 40 ∧
        apremioEjecutivoConIntereses.interesesExigibles = 0 ∧
          ¬ apremioEjecutivoConIntereses.Conforme := by
  decide

/-- [LGT 28.5] El recargo de apremio ordinario sí admite los intereses: el mismo escenario con el
ordinario es conforme y los exige. -/
example :
    apremioOrdinario.situacion.recargo.compatibleConInteresesDeDemora = true ∧
      apremioOrdinario.interesesExigibles = euros 40 := by
  decide

/-- [LGT 28.6] Deuda de titularidad de otro Estado cuya actuación recaudatoria se realiza en el marco de
la asistencia mutua: no se devenga recargo alguno. -/
def apremioDeOtroEstado : EscenarioApremio :=
  { apremioOrdinario with
    situacion := { deudaDeOtroEstadoOEntidadInternacional := true }
    interesesDesdeElInicio := euros 40 }

example : apremioDeOtroEstado.recargo = 0 := by decide
example : apremioDeOtroEstado.total = euros 1040 := by decide

/-- [LGT 28.6] La excepción del apartado 6 la levanta la propia normativa de la asistencia mutua: con ella
el recargo vuelve al 20 por ciento sobre la misma deuda de titularidad de otro Estado. -/
def apremioDeOtroEstadoConRecargo : EscenarioApremio :=
  { apremioDeOtroEstado with
    situacion :=
      { deudaDeOtroEstadoOEntidadInternacional := true,
        laNormativaDeAsistenciaMutuaEstableceElRecargo := true } }

example : apremioDeOtroEstadoConRecargo.recargo = euros 200 := by decide

/-- [LGT 161.1.b)] [LGT 27.3] Autoliquidación de 3.000 € presentada el día 130 con el plazo vencido el
100 y sin ingreso: el período ejecutivo se inicia el 131 y el 20 por ciento se calcula sobre el importe
de la autoliquidación, no sobre ese importe incrementado con el recargo por extemporaneidad. -/
def apremioDeAutoliquidacionExtemporanea : EscenarioApremio where
  clase := .autoliquidada
  vencimiento := 100
  presentacionDeLaAutoliquidacion := 130
  deudaNoIngresada := extemporaneaSieteMeses.declaracion.importeAIngresar
  situacion := {}
  interesesDesdeElInicio := euros 55
  costasDelApremio := 0
  providencia := {}

example : apremioDeAutoliquidacionExtemporanea.Conforme := by decide
example : apremioDeAutoliquidacionExtemporanea.inicioDelPeriodoEjecutivo = 131 := by decide
example : apremioDeAutoliquidacionExtemporanea.recargo = euros 600 := by decide

/-- [LGT 27.3] [LGT 28.4] Los dos recargos que la ley permite acumular sobre la misma autoliquidación: el
del art. 27 por los siete meses de retraso y el del art. 28 por el impago. El del art. 28 se calcula
sobre los 3.000 € y no sobre los 3.240 € del art. 27. -/
example :
    extemporaneaSieteMeses.recargo = euros 240 ∧
      apremioDeAutoliquidacionExtemporanea.recargo = euros 600 ∧
        apremioDeAutoliquidacionExtemporanea.deudaNoIngresada = euros 3000 := by
  decide

/-- [LGT 167.1] [LGT 167.4] Variante con un solo fallo: la providencia de apremio no advierte del embargo.
Los recargos, el inicio del período ejecutivo y los intereses están bien; el paso que corta el flujo es
la providencia. -/
def apremioSinAdvertenciaDeEmbargo : EscenarioApremio :=
  { apremioOrdinario with providencia := { advierteElEmbargo := false } }

example :
    ¬ apremioSinAdvertenciaDeEmbargo.providencia.completa ∧
      apremioSinAdvertenciaDeEmbargo.recargo = euros 200 ∧
        ¬ apremioSinAdvertenciaDeEmbargo.Conforme := by
  decide

/-- [LGT 167.1] Sin providencia completa no hay apremio: la deuda y los recargos pueden estar bien
calculados y el procedimiento no empieza. -/
theorem sin_providencia_completa_no_hay_apremio (e : EscenarioApremio)
    (h : ¬ e.providencia.completa) : ¬ e.Conforme := fun hc => h hc.1

/-- [LGT 161.1] [LGT 161.3] Iniciado el período ejecutivo, la vía de recaudación es el apremio: el
escenario conforme no puede acabar en pago voluntario. -/
theorem el_escenario_conforme_va_por_la_via_de_apremio (e : EscenarioApremio) (h : e.Conforme) :
    e.vencimiento < e.inicioDelPeriodoEjecutivo ∧
      Recaudacion.viaIniciadoElPeriodoEjecutivo.esApremio = true :=
  ⟨h.2.1, rfl⟩

/-- [LGT 28.5] Con los recargos del apartado 2 o del apartado 3 los intereses del período ejecutivo no
llegan a exigirse, aunque el escenario los declare: el apartado 5 los excluye para los dos. -/
theorem con_los_recargos_reducidos_los_intereses_no_se_exigen (e : EscenarioApremio)
    (h : e.situacion.pagoAntesDeLaProvidenciaDeApremio = true ∨
      e.situacion.pagoDentroDelPlazoDel62_5ConElRecargo = true) : e.interesesExigibles = 0 := by
  have hincompatible : e.situacion.recargo.compatibleConInteresesDeDemora = false := by
    rcases h with h | h
    · rw [ObligacionesYRecargos.el_pago_antes_de_la_providencia_da_el_recargo_ejecutivo _ h]
      rfl
    · by_cases hp : e.situacion.pagoAntesDeLaProvidenciaDeApremio = true
      · rw [ObligacionesYRecargos.el_pago_antes_de_la_providencia_da_el_recargo_ejecutivo _ hp]
        rfl
      · have hf : e.situacion.pagoAntesDeLaProvidenciaDeApremio = false := by
          cases hh : e.situacion.pagoAntesDeLaProvidenciaDeApremio <;> simp_all
        rw [ObligacionesYRecargos.el_pago_en_el_plazo_del_62_5_da_el_recargo_de_apremio_reducido _
          hf h]
        rfl
  unfold EscenarioApremio.interesesExigibles
  rw [hincompatible]
  rfl

/-- [LGT 28.1] Los tres recargos son incompatibles entre sí: por muchas vueltas que dé el escenario, el
importe del recargo no pasa del 20 por ciento de la deuda no ingresada. -/
theorem el_recargo_no_pasa_del_veinte_por_ciento (e : EscenarioApremio) :
    e.recargo ≤ aplicarPB e.deudaNoIngresada 2000 :=
  ObligacionesYRecargos.los_recargos_son_incompatibles e.situacion e.deudaNoIngresada
/-! ## Flujo 3. Inspección, infracción tributaria, graduación y reducciones ([LGT 153] → [LGT 183] →
[LGT 191] → [LGT 187] → [LGT 188])

El flujo recorre lo que la ley ordena en cuatro preceptos encadenados: el acta con sus menciones
([LGT 153] y [LGT 154]), el concepto de infracción ([LGT 183]), la calificación y la multa del
[LGT 191], los criterios de graduación del [LGT 187] —con el de acuerdo o conformidad del apartado 1.d,
que no añade puntos sino que abre la reducción del artículo siguiente— y las tres reducciones del
[LGT 188]: la del 65 o 30 por ciento del apartado 1, la exigencia de esa misma reducción del apartado 2
y el 40 por ciento del apartado 3. -/

/-- [LGT 154.1] [LGT 188.1] Puente entre las dos enumeraciones de los mismos tres supuestos: la clase de
acta del art. 154.1 y la vía de reducción del art. 188.1. -/
def viaReduccion : Inspeccion.ClaseActa → SancionesPrincipiosYCuantificacion.ViaReduccion188
  | .conAcuerdo => .actaConAcuerdo
  | .deConformidad => .conformidad
  | .deDisconformidad => .sinReduccion1881

/-- [LGT 154.1] El acta se suscribió con acuerdo. -/
def esConAcuerdo : Inspeccion.ClaseActa → Bool
  | .conAcuerdo => true
  | _ => false

/-- [LGT 154.1] El acta se suscribió de conformidad. -/
def esDeConformidad : Inspeccion.ClaseActa → Bool
  | .deConformidad => true
  | _ => false

/-- [LGT 187.1] Los incrementos de los criterios de graduación se miden en puntos porcentuales y las bandas
del art. 191 en puntos básicos: un punto es cien puntos básicos. -/
def enPuntosBasicos (puntos : Nat) : PuntosBasicos := puntos * 100

/-- [LGT 155.2.c)] [LGT 188.1] Las dos reducciones que el modelo declara por separado coinciden para las
tres clases de acta: el 65, el 30 y el 0 por ciento. -/
theorem las_dos_reducciones_coinciden (c : Inspeccion.ClaseActa) :
    Inspeccion.reduccionDeLaSancion c =
      SancionesPrincipiosYCuantificacion.porcentaje1881 (viaReduccion c) := by
  cases c <;> rfl

/-- [LGT 155.2.c)] [LGT 188.1] Y las dos formas de restar la reducción dan el mismo importe, sea cual sea
la sanción de partida. -/
theorem las_dos_formas_de_reducir_la_sancion_coinciden (sancion : Centimos)
    (c : Inspeccion.ClaseActa) :
    Inspeccion.sancionTrasLaReduccion sancion c =
      SancionesPrincipiosYCuantificacion.SancionTras1881 sancion (viaReduccion c) := by
  cases c <;> rfl

/-- Escenario completo de una comprobación de la inspección que termina en acta y en sanción: las
menciones del [LGT 153], la conducta del [LGT 183], los hechos y la base del [LGT 191], los criterios
del [LGT 187] y las reducciones del [LGT 188]. -/
structure EscenarioSancion where
  /-- [LGT 154.1] Clase del acta que se suscribe. -/
  acta : Inspeccion.ClaseActa
  /-- [LGT 153] Menciones que el acta contiene. -/
  menciones : Inspeccion.MencionesDelActa
  /-- [LGT 183.1] Conducta enjuiciada por el concepto de infracción. -/
  hecho183 : SancionesPrincipiosYCuantificacion.Hecho183
  /-- [LGT 191.1] [LGT 191.2] Base de la sanción, ocultación y demás hechos del precepto. -/
  hechos : SancionesTipificacionYProcedimiento.Hechos
  /-- [LGT 187.1.b)] Cuantía total que hubiera debido ingresarse, con la que se mide el perjuicio. -/
  cuantiaQueDeberiaIngresarse : Centimos
  /-- [LGT 187.1.a)] Antecedente sancionador, si lo hay. -/
  antecedente : SancionesPrincipiosYCuantificacion.AntecedenteSancionador
  /-- [LGT 187.1.a)] Fecha de comisión de la infracción. -/
  fechaComision : Fecha
  /-- [LGT 188.2] [LGT 188.3] Reducción practicada, perdida y exigida de nuevo. -/
  perdida : SancionesPrincipiosYCuantificacion.Perdida1882
  deriving Repr

namespace EscenarioSancion

/-- [LGT 187.1.d)] El criterio de acuerdo o conformidad tal como lo aprecia el art. 187 en el
procedimiento de inspección: el acta con acuerdo o el acta de conformidad. -/
def conformidad (e : EscenarioSancion) : SancionesPrincipiosYCuantificacion.Conformidad187 :=
  { procedimiento := .inspeccion
    actaConAcuerdo := esConAcuerdo e.acta
    actaDeConformidad := esDeConformidad e.acta }

/-- [LGT 191.2] [LGT 191.3] [LGT 191.4] Calificación de la infracción por los umbrales del art. 191. -/
def calificacion (e : EscenarioSancion) : CalificacionInfraccion :=
  SancionesTipificacionYProcedimiento.calificar191 e.hechos

/-- [LGT 187.1.a)] [LGT 187.1.b)] Puntos que aportan los dos criterios cuantificados. El criterio del
apartado 1.d no aporta puntos: el precepto lo resuelve remitiendo al artículo siguiente. -/
def puntos (e : EscenarioSancion) : List Nat :=
  [SancionesPrincipiosYCuantificacion.puntosRepeticion187 e.antecedente e.fechaComision,
    SancionesPrincipiosYCuantificacion.puntosPerjuicio e.hechos.base e.cuantiaQueDeberiaIngresarse]

/-- [LGT 187.2] Incremento total de la sanción mínima por los criterios de graduación, en puntos
porcentuales. -/
def incremento (e : EscenarioSancion) : Nat :=
  SancionesPrincipiosYCuantificacion.incrementoTotal187 e.puntos

/-- [LGT 191.2] Sanción mínima de la banda que fija la calificación. -/
def porcentajeMinimo (e : EscenarioSancion) : PuntosBasicos :=
  (SancionesTipificacionYProcedimiento.sancion191 e.hechos).porcentajeMinimo

/-- [LGT 187.1] Sanción mínima incrementada en los puntos de los criterios de graduación. -/
def porcentajeGraduado (e : EscenarioSancion) : PuntosBasicos :=
  e.porcentajeMinimo + enPuntosBasicos e.incremento

/-- [LGT 187.1] Sanción graduada, sobre la base de la sanción del art. 191. -/
def sancionGraduada (e : EscenarioSancion) : Centimos :=
  aplicarPB e.hechos.base e.porcentajeGraduado

/-- [LGT 188.1] [LGT 188.2] [LGT 188.3] Importe final de la sanción con las reducciones practicadas y con
las que se exigen de nuevo. -/
def sancionFinal (e : EscenarioSancion) : Centimos :=
  SancionesPrincipiosYCuantificacion.ImporteFinal188 e.sancionGraduada e.perdida

/-- [LGT 153] [LGT 183.1] [LGT 188.1] El escenario es conforme si el acta contiene las menciones de las
letras a) a f) y declara los indicios de la letra g), la conducta es infracción del art. 183 y la
reducción practicada es la que corresponde a la clase de acta. -/
def Conforme (e : EscenarioSancion) : Prop :=
  e.menciones.Completas ∧ Inspeccion.MencionesDelActa.DeclaraLosIndicios e.menciones = true ∧
    SancionesPrincipiosYCuantificacion.EsInfraccionTributaria183 e.hecho183 ∧ e.perdida.via = viaReduccion e.acta

instance (e : EscenarioSancion) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioSancion

/-- [LGT 153] [LGT 183.1] [LGT 187.1] [LGT 188.1] Acta de conformidad de una comprobación de la
inspección sobre una base de 5.000 € ocultada al fisco —infracción grave del art. 191.3, con multa del
50 al 100 por ciento—, con un antecedente firme por infracción grave dentro de los cuatro años y un
perjuicio económico del 50 por ciento: quince puntos por comisión repetida y quince por perjuicio. -/
def actaDeConformidadGraduada : EscenarioSancion where
  acta := .deConformidad
  menciones := Inspeccion.actaCompleta
  hecho183 := { dolo := false, negligencia := 2 }
  hechos := { base := euros 5000, ocultacion := true }
  cuantiaQueDeberiaIngresarse := euros 10000
  antecedente := { firme := true, fechaResolucion := ⟨2021, 6, 15⟩, calificacion := .grave }
  fechaComision := ⟨2024, 3, 1⟩
  perdida := {}

example : actaDeConformidadGraduada.Conforme := by decide

/-- [LGT 191.3] La base supera los 3.000 € y hay ocultación: la infracción es grave y la multa va del 50
al 100 por ciento. -/
example : actaDeConformidadGraduada.calificacion = .grave := by decide
example :
    (SancionesTipificacionYProcedimiento.sancion191 actaDeConformidadGraduada.hechos).porcentajeMinimo =
        5000 ∧
      (SancionesTipificacionYProcedimiento.sancion191
          actaDeConformidadGraduada.hechos).porcentajeMaximo = 10000 := by
  decide

/-- [LGT 187.1.a)] [LGT 187.1.b)] Los quince puntos de la comisión repetida por infracción grave y los
quince del perjuicio del 50 por ciento. -/
example : actaDeConformidadGraduada.puntos = [15, 15] := by decide

/-- [LGT 187.2] Los criterios se aplican simultáneamente: treinta puntos sobre el 50 por ciento mínimo
llevan la sanción al 80 por ciento, que sigue dentro de la banda del art. 191.3. -/
example : actaDeConformidadGraduada.incremento = 30 := by decide
example : actaDeConformidadGraduada.porcentajeGraduado = 8000 := by decide
example : actaDeConformidadGraduada.sancionGraduada = euros 4000 := by decide

/-- [LGT 188.1.b)] [LGT 188.3] El acta de conformidad reduce el 30 por ciento y, con el ingreso íntegro
en el plazo del art. 62.2 y sin recurso, el 40 por ciento del resto: 4.000 € se quedan en 1.680 €. -/
example : actaDeConformidadGraduada.sancionFinal = euros 1680 := by decide

/-- [LGT 187.1.d)] En el procedimiento de inspección, el acta de conformidad hace concurrir el criterio
de acuerdo o conformidad, que no añade puntos y abre la reducción del artículo siguiente. -/
example :
    SancionesPrincipiosYCuantificacion.ConcurreConformidad187 actaDeConformidadGraduada.conformidad := by
  decide

/-- [LGT 155.2.c)] [LGT 188.1.a)] La misma infracción con acta con acuerdo: el 65 por ciento de reducción
y, como el apartado 3 no se aplica a las actas con acuerdo, los 4.000 € se quedan en 1.400 €. -/
def actaConAcuerdoGraduada : EscenarioSancion :=
  { actaDeConformidadGraduada with
    acta := .conAcuerdo
    perdida := { via := .actaConAcuerdo } }

example : actaConAcuerdoGraduada.Conforme := by decide
example : actaConAcuerdoGraduada.sancionFinal = euros 1400 := by decide

/-- [LGT 188.3] Con acta de disconformidad no hay reducción del apartado 1 y el 40 por ciento se calcula
sobre la sanción íntegra: 4.000 € se quedan en 2.400 €. -/
def actaDeDisconformidadGraduada : EscenarioSancion :=
  { actaDeConformidadGraduada with
    acta := .deDisconformidad
    perdida := { via := .sinReduccion1881 } }

example : actaDeDisconformidadGraduada.Conforme := by decide
example : actaDeDisconformidadGraduada.sancionFinal = euros 2400 := by decide

/-- [LGT 188.2.b)] La misma acta de conformidad recurrida en la regularización: la reducción del 30 por
ciento se exige de nuevo, el 40 por ciento no se aplica y la sanción vuelve a los 4.000 € íntegros. -/
def actaDeConformidadRecurridaEnLaRegularizacion : EscenarioSancion :=
  { actaDeConformidadGraduada with
    perdida := { via := .conformidad, recursoOReclamacionContraLaRegularizacion := true } }

example : actaDeConformidadRecurridaEnLaRegularizacion.Conforme := by decide
example : actaDeConformidadRecurridaEnLaRegularizacion.sancionFinal = euros 4000 := by decide

/-- [LGT 188.3.b)] Recurrida solo la sanción, la reducción del 30 por ciento se conserva y solo se pierde
el 40 por ciento: la sanción se queda en los 2.800 € de la conformidad. -/
def actaDeConformidadRecurridaSoloEnLaSancion : EscenarioSancion :=
  { actaDeConformidadGraduada with
    perdida := { via := .conformidad, recursoOReclamacionContraLaSancion := true } }

example : actaDeConformidadRecurridaSoloEnLaSancion.sancionFinal = euros 2800 := by decide

/-- [LGT 222.1] [LGT 188.2.b)] La liquidación derivada del acta es acto susceptible de reclamación
económico-administrativa, y es justamente su impugnación la que hace exigible la reducción del 30 por
ciento: los dos módulos se enlazan por el acto recurrible. -/
example :
    RevisionYReposicion.ActoRecurrible.EsObjetoDeReposicion {} ∧
      SancionesPrincipiosYCuantificacion.SeExigeLaReduccion1882
        actaDeConformidadRecurridaEnLaRegularizacion.perdida := by
  decide

/-- [LGT 188.1] Variante con un solo fallo: el acta es de conformidad pero la reducción practicada es la
del 65 por ciento de las actas con acuerdo. Las menciones, la conducta y la graduación se cumplen; el
paso que corta el flujo es el enlace entre la clase de acta y la vía de reducción. -/
def conformidadConLaReduccionDelAcuerdo : EscenarioSancion :=
  { actaDeConformidadGraduada with perdida := { via := .actaConAcuerdo } }

example :
    conformidadConLaReduccionDelAcuerdo.menciones.Completas ∧
      SancionesPrincipiosYCuantificacion.EsInfraccionTributaria183 conformidadConLaReduccionDelAcuerdo.hecho183 ∧
        ¬ conformidadConLaReduccionDelAcuerdo.Conforme := by
  decide

/-- [LGT 183.1] Variante con un solo fallo anterior: la conducta no es dolosa ni negligente. El acta, las
menciones y la reducción se cumplen y, sin embargo, no hay infracción que sancionar. -/
def hechoSinCulpa : EscenarioSancion :=
  { actaDeConformidadGraduada with hecho183 := { dolo := false, negligencia := 0 } }

example :
    hechoSinCulpa.menciones.Completas ∧ ¬ SancionesPrincipiosYCuantificacion.EsInfraccionTributaria183 hechoSinCulpa.hecho183 ∧
      ¬ hechoSinCulpa.Conforme := by
  decide

/-- [LGT 153] Variante con un solo fallo en el acta: calla sobre los indicios de infracción de la letra
g). Las demás menciones y toda la cadena de la sanción se cumplen y el flujo se corta en el acta. -/
def actaQueCalla : EscenarioSancion :=
  { actaDeConformidadGraduada with menciones := Inspeccion.actaSinIndicios }

example : actaQueCalla.menciones.Completas ∧ ¬ actaQueCalla.Conforme := by decide

/-- [LGT 154.2] El acta de conformidad que el obligado se niega a suscribir se tramita como de
disconformidad: se pierde la reducción del 30 por ciento y la sanción se calcula sin ella. -/
example :
    Inspeccion.tramitacionEfectiva .deConformidad true = .deDisconformidad ∧
      Inspeccion.reduccionDeLaSancion (Inspeccion.tramitacionEfectiva .deConformidad true) = 0 ∧
        viaReduccion (Inspeccion.tramitacionEfectiva .deConformidad true) = .sinReduccion1881 := by
  decide

/-- [LGT 187.1] [LGT 191.2] La laguna del tope, en un solo enunciado: sobre la infracción leve del art.
191.2, cuyo máximo es el 50 por ciento, los treinta puntos de graduación del escenario llevan la sanción
mínima al 80 por ciento, por encima de la banda que el precepto fija. -/
theorem sin_tope_la_graduacion_sale_de_la_banda :
    (SancionesTipificacionYProcedimiento.sancion191
        { base := euros 1000, ocultacion := false }).porcentajeMaximo = 5000 ∧
      (SancionesTipificacionYProcedimiento.sancion191
          { base := euros 1000, ocultacion := false }).porcentajeMinimo +
          enPuntosBasicos actaDeConformidadGraduada.incremento = 8000 := by
  decide

/-- [LGT 183.1] Sin dolo ni negligencia no hay infracción y, sin infracción, la graduación no tiene sobre
qué operar: el escenario no es conforme por muy bien calculados que estén los puntos. -/
theorem sin_infraccion_no_hay_sancion (e : EscenarioSancion)
    (h : ¬ SancionesPrincipiosYCuantificacion.EsInfraccionTributaria183 e.hecho183) : ¬ e.Conforme :=
  fun hc => h hc.2.2.1

/-- [LGT 154.1] [LGT 188.1.b)] El acta manda sobre la reducción: con acta de disconformidad la vía de
reducción del escenario conforme es la que no reduce nada. -/
theorem el_acta_manda_sobre_la_reduccion (e : EscenarioSancion) (h : e.Conforme)
    (ha : e.acta = .deDisconformidad) : e.perdida.via = .sinReduccion1881 := by
  rw [h.2.2.2, ha]
  rfl

/-- [LGT 188.1.b)] El acta de conformidad conserva la reducción del 30 por ciento en el escenario
conforme. -/
theorem la_conformidad_conserva_el_treinta (e : EscenarioSancion) (h : e.Conforme)
    (ha : e.acta = .deConformidad) : e.perdida.via = .conformidad := by
  rw [h.2.2.2, ha]
  rfl

/-- [LGT 187.1] La graduación nunca rebaja la sanción mínima de la banda: los criterios solo suman. -/
theorem la_graduacion_no_rebaja_la_minima (e : EscenarioSancion) :
    e.porcentajeMinimo ≤ e.porcentajeGraduado :=
  Nat.le_add_right _ _

/-- [LGT 187.1] [LGT 188.1] La reducción del art. 188 se practica sobre la sanción ya graduada, no sobre la
mínima de la banda: el escenario que no aplica la graduación se queda en los 2.500 € del mínimo del
art. 191.3 en lugar de los 4.000 € que resultan de los treinta puntos. -/
theorem la_reduccion_se_practica_sobre_la_sancion_graduada :
    aplicarPB actaDeConformidadGraduada.hechos.base actaDeConformidadGraduada.porcentajeMinimo =
        euros 2500 ∧
      actaDeConformidadGraduada.sancionGraduada = euros 4000 := by
  decide

/-! ## Flujo 4. Prescripción de cuatro años e interrupción ([LGT 66] → [LGT 67] → [LGT 68])

El flujo encadena el plazo del [LGT 66] con el hecho que abre el cómputo del [LGT 67.1] —y con su regla
del cobro periódico por recibo, que adelanta el cómputo al día del devengo— y con la interrupción del
[LGT 68], que devuelve el plazo a su punto de partida y no suma los años corridos antes. -/

/-- [LGT 66] Un derecho cuyo cómputo empieza hoy no ha prescrito hoy: hacen falta los cuatro años. -/
theorem no_prescribe_el_dia_del_reinicio (d : Prescripcion.Derecho) (i : Prescripcion.FechaAnual) :
    Prescripcion.HaPrescritoEn d i i = false := by
  have h := Prescripcion.plazoAnios_eq_general d
  refine Prescripcion.no_prescribe_antes_del_vencimiento d i i ?_
  omega

/-- Escenario completo del cómputo de un plazo de prescripción: el derecho del [LGT 66], el hecho que
abre el cómputo del [LGT 67.1], el acto que puede interrumpirlo del [LGT 68] y el día del reinicio. -/
structure EscenarioPrescripcion where
  /-- [LGT 66] Derecho cuyo plazo se computa. -/
  derecho : Prescripcion.Derecho
  /-- [LGT 67.1] Hecho que abre el cómputo. -/
  hechoInicial : Prescripcion.HechoInicial
  /-- [LGT 67.1] Día del año en que se produce ese hecho. -/
  diaDelHecho : Prescripcion.FechaAnual
  /-- [LGT 67.1, párrafo 3.º] El tributo es de cobro periódico por recibo y no exige declaración ni
  autoliquidación: el cómputo empieza el día del devengo. -/
  cobroPeriodicoPorRecibo : Bool := false
  /-- [LGT 68.1] [LGT 68.2] [LGT 68.3] [LGT 68.4] Acto realizado, con su causa y su conocimiento formal. -/
  acto : Prescripcion.Acto := {}
  /-- [LGT 68] Hubo acto de los del art. 68. -/
  huboActo : Bool := false
  /-- [LGT 68.6] [LGT 68.7] Día en que se inicia de nuevo el cómputo tras la interrupción. -/
  diaDelReinicio : Prescripcion.FechaAnual := ⟨2020, 1⟩
  deriving Repr

namespace EscenarioPrescripcion

/-- [LGT 67.1] Primer día del cómputo: el siguiente al hecho que lo abre o, en los tributos de cobro
periódico por recibo sin declaración, el día del propio devengo. -/
def inicioDelComputo (e : EscenarioPrescripcion) : Prescripcion.FechaAnual :=
  Prescripcion.inicioDelComputo e.diaDelHecho e.cobroPeriodicoPorRecibo

/-- [LGT 66] [LGT 67.1] Día en que vence el plazo: el mismo día del año, los cuatro años del art. 66
después del inicio del cómputo. -/
def vencimiento (e : EscenarioPrescripcion) : Prescripcion.FechaAnual :=
  (e.inicioDelComputo).venceA (Prescripcion.plazoAnios e.derecho)

/-- [LGT 68] El acto realizado interrumpe el plazo del derecho, si lo hubo y si su causa y su
conocimiento formal son los del precepto. -/
def interrumpe (e : EscenarioPrescripcion) : Prop :=
  e.huboActo = true ∧ e.acto.interrumpe e.derecho

instance (e : EscenarioPrescripcion) : Decidable e.interrumpe := by
  unfold interrumpe
  infer_instance

/-- [LGT 68.6] [LGT 68.7] Inicio del cómputo vigente: el del art. 67.1 si no hubo interrupción y el día
del reinicio que fija el art. 68 si la hubo. -/
def inicioVigente (e : EscenarioPrescripcion) : Prescripcion.FechaAnual :=
  if e.huboActo = true then e.diaDelReinicio else e.inicioDelComputo

/-- [LGT 66] [LGT 68.6] Día en que vence el plazo del cómputo vigente, contado de nuevo y por entero
desde el reinicio. -/
def vencimientoVigente (e : EscenarioPrescripcion) : Prescripcion.FechaAnual :=
  (e.inicioVigente).venceA (Prescripcion.plazoAnios e.derecho)

/-- [LGT 66] [LGT 67.1] ¿Ha prescrito el derecho en el día `hoy`, contado desde el inicio del cómputo
original? -/
def prescribe (e : EscenarioPrescripcion) (hoy : Prescripcion.FechaAnual) : Bool :=
  Prescripcion.HaPrescritoEn e.derecho e.inicioDelComputo hoy

/-- [LGT 66] [LGT 68.6] ¿Ha prescrito el derecho en el día `hoy`, contado desde el cómputo vigente? -/
def prescribeVigente (e : EscenarioPrescripcion) (hoy : Prescripcion.FechaAnual) : Bool :=
  Prescripcion.HaPrescritoEn e.derecho e.inicioVigente hoy

/-- [LGT 67.1] [LGT 68] El escenario es conforme si el hecho inicial abre el cómputo del derecho, si el
devengo solo se admite cuando el tributo es de cobro periódico por recibo —la excepción del párrafo
tercero del apartado 1— y si el acto declarado interrumpe el plazo. -/
def Conforme (e : EscenarioPrescripcion) : Prop :=
  Prescripcion.AbreElComputo e.derecho e.hechoInicial ∧
    (e.hechoInicial = .devengoDelTributo → e.cobroPeriodicoPorRecibo = true) ∧
      (e.huboActo = true → e.acto.interrumpe e.derecho)

instance (e : EscenarioPrescripcion) : Decidable e.Conforme := by
  unfold Conforme
  infer_instance

end EscenarioPrescripcion

/-- [LGT 66] [LGT 67.1] Plazo de prescripción del derecho a determinar la deuda abierto por el fin del
plazo reglamentario de la declaración el día 182 de 2016: el cómputo empieza el 183 y vence el 183 de
2020. -/
def prescripcionSinInterrupcion : EscenarioPrescripcion where
  derecho := .determinarDeuda
  hechoInicial := .finPlazoReglamentarioDeclaracion
  diaDelHecho := ⟨2016, 182⟩
  cobroPeriodicoPorRecibo := false
  acto := {}
  huboActo := false
  diaDelReinicio := ⟨2020, 1⟩

example : prescripcionSinInterrupcion.inicioDelComputo = ⟨2016, 183⟩ := by decide
example : prescripcionSinInterrupcion.vencimiento = ⟨2020, 183⟩ := by decide
example : prescripcionSinInterrupcion.prescribe ⟨2020, 183⟩ = true := by decide
example : prescripcionSinInterrupcion.prescribe ⟨2020, 182⟩ = false := by decide

/-- [LGT 67.1] En los tributos de cobro periódico por recibo sin obligación de declarar el cómputo empieza
el día del devengo, no el siguiente: el devengo del último día de 2016 prescribe el último día de 2020. -/
def prescripcionPorRecibo : EscenarioPrescripcion where
  derecho := .determinarDeuda
  hechoInicial := .devengoDelTributo
  diaDelHecho := ⟨2016, 365⟩
  cobroPeriodicoPorRecibo := true
  acto := {}
  huboActo := false
  diaDelReinicio := ⟨2020, 1⟩

example : prescripcionPorRecibo.Conforme := by decide
example : prescripcionPorRecibo.inicioDelComputo = ⟨2016, 365⟩ := by decide
example : prescripcionPorRecibo.prescribe ⟨2020, 365⟩ = true := by decide
example : prescripcionPorRecibo.prescribe ⟨2020, 364⟩ = false := by decide

/-- [LGT 67.1] Variante con un solo fallo: el mismo devengo, pero por la regla general. El cómputo empieza
el 1 de enero de 2017 y el plazo no vence hasta el 1 de enero de 2021, de modo que el derecho no ha
prescrito el último día de 2020. -/
def prescripcionPorReciboPorLaReglaGeneral : EscenarioPrescripcion :=
  { prescripcionPorRecibo with cobroPeriodicoPorRecibo := false }

example : prescripcionPorReciboPorLaReglaGeneral.inicioDelComputo = ⟨2017, 1⟩ := by decide
example : prescripcionPorReciboPorLaReglaGeneral.prescribe ⟨2020, 365⟩ = false := by decide

/-- [LGT 67.1] Variante con un solo fallo en el hecho inicial: el devengo no abre el cómputo de un tributo
que no es de cobro periódico por recibo. -/
def prescripcionPorElDevengoDeUnTributoOrdinario : EscenarioPrescripcion :=
  { prescripcionPorRecibo with cobroPeriodicoPorRecibo := false, huboActo := false }

example : ¬ prescripcionPorElDevengoDeUnTributoOrdinario.Conforme := by decide

/-- [LGT 67.1] El caso b) del art. 67.1 solo arranca del fin del plazo de pago en período voluntario: el
devengo no abre el cómputo del derecho a exigir el pago, ni siquiera en un tributo de cobro periódico
por recibo. -/
def prescripcionDelPagoDesdeElDevengo : EscenarioPrescripcion :=
  { prescripcionPorRecibo with derecho := .exigirPago, huboActo := false }

example : ¬ Prescripcion.AbreElComputo .exigirPago .devengoDelTributo := by decide
example : ¬ prescripcionDelPagoDesdeElDevengo.Conforme := by decide

/-- [LGT 67.1] El cómputo del derecho a exigir el pago empieza el día siguiente al fin del plazo de pago en
período voluntario: deuda cuyo plazo vence el día 60 de 2017, que prescribe el 61 de 2021. -/
def prescripcionDelPago : EscenarioPrescripcion where
  derecho := .exigirPago
  hechoInicial := .finPlazoPagoVoluntario
  diaDelHecho := ⟨2017, 60⟩
  acto := {}
  huboActo := false
  diaDelReinicio := ⟨2021, 1⟩

example : prescripcionDelPago.Conforme := by decide
example : prescripcionDelPago.inicioDelComputo = ⟨2017, 61⟩ := by decide
example : prescripcionDelPago.vencimiento = ⟨2021, 61⟩ := by decide

/-- [LGT 68.1.b)] [LGT 68.6] La misma deuda interrumpida por una reclamación: el acto interrumpe el plazo,
el cómputo se inicia de nuevo al producirse la interrupción y el vencimiento se desplaza al día del
reinicio más cuatro años. -/
def prescripcionConReclamacion : EscenarioPrescripcion :=
  { prescripcionDelPago with
    acto := { causa := .interposicionRecurso }
    huboActo := true
    diaDelReinicio := ⟨2020, 50⟩ }

example : prescripcionConReclamacion.interrumpe := by decide
example : prescripcionConReclamacion.Conforme := by decide

/-- [LGT 68.6] Interrumpido el plazo, el cómputo empieza de nuevo y el vencimiento se cuenta desde el
reinicio: 2024 en lugar de 2021. -/
example : prescripcionConReclamacion.inicioVigente = ⟨2020, 50⟩ := by decide
example : prescripcionConReclamacion.vencimientoVigente = ⟨2024, 50⟩ := by decide
example : prescripcionConReclamacion.vencimiento = ⟨2021, 61⟩ := by decide

/-- [LGT 68.6] La interrupción devuelve el plazo a su punto de partida: en 2021, cuando sin interrupción ya
habría prescrito, con la reclamación de 2020 el derecho no ha prescrito. -/
example :
    prescripcionDelPago.prescribe ⟨2021, 61⟩ = true ∧
      prescripcionConReclamacion.prescribeVigente ⟨2021, 61⟩ = false := by
  decide

/-- [LGT 68.6] El momento del reinicio que fija la regla general para la reclamación: al producirse la
interrupción y no con la resolución firme, que es el reinicio diferido del apartado 7. -/
example :
    Prescripcion.momentoDeReinicio prescripcionConReclamacion.derecho false .interposicionRecurso =
      .alProducirseLaInterrupcion := by
  decide

/-- [LGT 68.1.a)] Variante con un solo fallo: la acción liquidatoria se realizó sin conocimiento formal del
obligado. La causa está entre las del precepto, pero la letra a) exige el conocimiento formal y el acto
no interrumpe. -/
def prescripcionConAccionSinConocimiento : EscenarioPrescripcion :=
  { prescripcionSinInterrupcion with
    acto := { causa := .accionLiquidatoria }
    huboActo := true
    diaDelReinicio := ⟨2020, 50⟩ }

example :
    Prescripcion.Interrumpe .determinarDeuda .accionLiquidatoria ∧
      ¬ prescripcionConAccionSinConocimiento.interrumpe ∧
        ¬ prescripcionConAccionSinConocimiento.Conforme := by
  decide

/-- [LGT 68.2.a)] La acción recaudatoria no interrumpe el derecho a determinar la deuda, por mucho que sea
una de las causas del art. 68.2: el plazo de cada derecho tiene su propia lista. -/
def prescripcionConAccionRecaudatoria : EscenarioPrescripcion :=
  { prescripcionSinInterrupcion with
    acto := { causa := .accionRecaudatoria, conocimientoFormal := true }
    huboActo := true
    diaDelReinicio := ⟨2020, 50⟩ }

example :
    ¬ Prescripcion.Interrumpe .determinarDeuda .accionRecaudatoria ∧
      ¬ prescripcionConAccionRecaudatoria.Conforme := by
  decide

/-- [LGT 68.7] El recurso contencioso-administrativo difiere el reinicio hasta la notificación de la
resolución firme: el momento del reinicio no es el de la interrupción. -/
example :
    Prescripcion.momentoDeReinicio .determinarDeuda false .recursoContenciosoAdministrativo =
      .notificacionResolucionFirme := by
  decide

/-- [LGT 68.7] La declaración de concurso reinicia el cómputo con la firmeza de la resolución que lo
concluye, y solo si se acordó la suspensión en vía contencioso-administrativa para el derecho a exigir el
pago. -/
example :
    Prescripcion.momentoDeReinicio .exigirPago true .declaracionDeConcurso =
        .firmezaConclusionDelConcurso ∧
      Prescripcion.momentoDeReinicio .exigirPago false .declaracionDeConcurso =
        .alProducirseLaInterrupcion := by
  decide

/-- [LGT 66] [LGT 67.1] Los cuatro derechos del art. 66 prescriben a los cuatro años y el escenario los
cuenta con el mismo cómputo: el plazo vence siempre el mismo día del año cuatro años después. -/
theorem los_cuatro_derechos_vencen_al_cuarto_anio (e : EscenarioPrescripcion) :
    (e.vencimiento).anio = e.inicioDelComputo.anio + 4 ∧
      (e.vencimiento).dia = e.inicioDelComputo.dia := by
  have h := Prescripcion.plazoAnios_eq_general e.derecho
  constructor
  · unfold EscenarioPrescripcion.vencimiento Prescripcion.FechaAnual.venceA
    simp [h]
  · unfold EscenarioPrescripcion.vencimiento Prescripcion.FechaAnual.venceA
    simp

/-- [LGT 68.6] Producida la interrupción, el cómputo empieza de nuevo desde el día del reinicio y no desde
el hecho que abrió el plazo: el inicio vigente es el del reinicio. -/
theorem la_interrupcion_devuelve_el_plazo (e : EscenarioPrescripcion)
    (h : e.interrumpe) : e.inicioVigente = e.diaDelReinicio := by
  obtain ⟨hh, -⟩ := h
  unfold EscenarioPrescripcion.inicioVigente
  rw [ite_eq_left hh]

/-- [LGT 68.6] Interrumpido el plazo, no hay prescripción por el tiempo anterior: el mismo día del reinicio
el derecho está vivo aunque hayan pasado más de cuatro años desde el hecho inicial. -/
theorem la_interrupcion_reinicia_el_plazo (e : EscenarioPrescripcion) (h : e.interrumpe) :
    e.prescribeVigente e.diaDelReinicio = false := by
  unfold EscenarioPrescripcion.prescribeVigente
  rw [la_interrupcion_devuelve_el_plazo e h]
  exact no_prescribe_el_dia_del_reinicio e.derecho e.diaDelReinicio

/-- [LGT 67.1] [LGT 68] El escenario conforme abre el cómputo con un hecho de los del art. 67.1 y su acto
interrumpe el plazo del derecho: los dos preceptos se encadenan sin que uno dé por cumplido lo que el
otro no. -/
theorem el_escenario_conforme_encadena_los_dos_preceptos (e : EscenarioPrescripcion)
    (h : e.Conforme) (ha : e.huboActo = true) :
    Prescripcion.AbreElComputo e.derecho e.hechoInicial ∧ e.acto.interrumpe e.derecho := by
  obtain ⟨h1, -, h3⟩ := h
  exact ⟨h1, h3 ha⟩

/-- [LGT 67.1] Sin un hecho que abra el cómputo del derecho no hay plazo que correr, por bien que se haya
elegido el día del hecho: el escenario no es conforme. -/
theorem sin_hecho_inicial_no_hay_computo (e : EscenarioPrescripcion)
    (h : ¬ Prescripcion.AbreElComputo e.derecho e.hechoInicial) : ¬ e.Conforme :=
  fun hc => h hc.1

end LeyEspanola.LGT.FlujosLGT
