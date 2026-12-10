import LeyEspanola.Nucleo.Calendario
import LeyEspanola.OtrosTributos.Tipos

/-!
# Impuesto Complementario (Ley 7/2024) — nivel mínimo global de imposición (Pilar 2)

Se formaliza el núcleo comprobable de la **Ley 7/2024, de 20 de diciembre, por la que se establecen
un Impuesto Complementario para garantizar un nivel mínimo global de imposición para los grupos
multinacionales y los grupos nacionales de gran magnitud, un Impuesto sobre el margen de intereses y
comisiones de determinadas entidades financieras y un Impuesto sobre los líquidos para cigarrillos
electrónicos y otros productos relacionados con el tabaco, y se modifican otras normas tributarias**
(en las citas, [LIC]): `fuentes/es/BOE-A-2024-26694.md`, texto consolidado a 25/11/2026.

De la ley se toma solo el Impuesto Complementario; el impuesto sobre el margen de intereses y
comisiones y el impuesto sobre los líquidos para cigarrillos electrónicos, que la misma ley crea en
artículos posteriores, quedan fuera de este módulo.

## Qué se formaliza

* el ámbito territorial y la salvaguarda de los regímenes forales ([LIC 2.1], [LIC 2.2]);
* la naturaleza del tributo y las **tres modalidades** —nacional, primario y secundario—
  ([LIC 1.1], [LIC 1.2.a], [LIC 1.2.b], [LIC 1.2.c]);
* el hecho imponible y la imputación de rentas a las entidades constitutivas ([LIC 4.1], [LIC 4.2]);
* el **umbral de 750 millones de euros** de cifra de negocios consolidada en **al menos dos de los
  cuatro períodos impositivos inmediatamente anteriores** y su ajuste proporcional cuando el período
  no dura doce meses ([LIC 6.1]);
* el **catálogo de entidades excluidas** del art. 7: las seis clases de la letra a), la regla del
  95 por ciento de la letra b) y la del 85 por ciento de la letra c), con la opción de no tratarlas
  como excluidas ([LIC 7.1.a], [LIC 7.1.b], [LIC 7.1.c], [LIC 7.2]);
* quién es sujeto pasivo, quién es contribuyente del nacional, del primario y del secundario, y el
  orden de prelación del sustituto ([LIC 6.1], [LIC 6.2], [LIC 6.3], [LIC 6.4], [LIC 6.5],
  [LIC 6.6]);
* el **tipo impositivo mínimo del 15 por ciento** ([LIC 5]) y el **tipo impositivo efectivo** como
  cociente entre impuestos cubiertos ajustados y ganancias admisibles netas, en puntos básicos
  ([LIC 22.1], [LIC 22.2], [LIC 22.3]);
* el **tipo de gravamen** como diferencia positiva entre el 15 por ciento y el tipo efectivo
  ([LIC 23], [LIC 24.3]) y la **cuota** de la jurisdicción y de cada entidad ([LIC 24.1] a
  [LIC 24.9]);
* el **impuesto complementario nacional** como cálculo con «jurisdicción = territorio español»
  ([LIC 25.1], [LIC 25.2], [LIC 25.4]);
* la **exclusión de rentas vinculadas a la sustancia económica**: 5 por ciento de los costes
  salariales admisibles más 5 por ciento del valor contable de los activos materiales admisibles,
  con la tabla transitoria de porcentajes ([LIC 14.1] a [LIC 14.10], [LIC DT2.1], [LIC DT2.2]);
* la **base imponible** de la jurisdicción y sus repartos proporcionales ([LIC 15.1] a [LIC 15.3]);
* la atribución del **impuesto complementario primario** y la compensación con las reglas de
  inclusión de rentas admisibles ([LIC 26.1], [LIC 26.2], [LIC 27]);
* la sujeción al **impuesto complementario secundario** y la fórmula 50/50 de trabajadores y activos
  materiales que reparte su importe total ([LIC 28.1] a [LIC 28.4], [LIC 29.1] a [LIC 29.10]);
* el período impositivo y el devengo ([LIC 31], [LIC 32]);
* la **exclusión *de minimis*** —medias de ingresos admisibles por debajo de 10 millones de euros y
  de ganancias o pérdidas admisibles por debajo de 1 millón— y su cómputo trienal ([LIC 33.1] a
  [LIC 33.5]);
* la **no exigibilidad** del primario y del resto del impuesto por impuestos nacionales admisibles
  ajenos y por acuerdos internacionales sobre puertos seguros ([LIC 34.1] a [LIC 34.4]);
* las **obligaciones formales**: declaración informativa, contenido, plazo de 15 meses y régimen
  sancionador ([LIC 47.1] a [LIC 47.6], [LIC 48.1], [LIC 48.2]);
* el **ejercicio de las opciones** y sus reglas de renuncia ([LIC 49.1] a [LIC 49.4]);
* la gestión: declaración tributaria a los 25 días naturales siguientes al decimoquinto mes —o al
  decimoctavo del período de transición—, autoliquidación e ingreso de la deuda que el sujeto pasivo
  determina, sin que haya de coincidir con la liquidación provisional de los órganos de gestión
  ([LIC 47.6], [LIC 50.1], [LIC 50.2], [LIC 51.1], [LIC 51.2], [LIC 52], [LIC DT5.1], [LIC DT5.2]);
* la no exigibilidad temporal del secundario para los períodos iniciados antes de 2026 con tipo
  nominal de la matriz de al menos el 20 por ciento ([LIC DT6]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los porcentajes en puntos básicos
  (`PuntosBasicos`): el 15 por ciento es 1500 y el 5 por ciento, 500. El [LIC 22.1] manda redondear el
  tipo efectivo a cuatro decimales —centésimas de punto básico— y el modelo trunca a puntos básicos
  enteros: la truncatura nunca sube, pero puede quedarse hasta casi un punto básico por debajo del
  valor legal y, en el límite, dejar un tipo de gravamen que el redondeo anula.
  Caso: 3.749.990 € de impuestos cubiertos ajustados sobre 25.000.000 € de ganancias admisibles netas
  dan un 14,99996 por ciento: el texto lo redondea al 15,0000 por ciento y no hay tipo de gravamen;
  el modelo trunca a 1499 puntos básicos y grava 1 punto básico.
  Fuente: [LIC 22.1], segundo párrafo («expresado en términos porcentuales, redondeado a cuatro
  decimales»); [LIC 23]; `LeyEspanola/OtrosTributos/Tipos.lean` (`aplicarPuntosBasicos`).
* La exclusión de rentas vinculadas a la sustancia económica se calcula por entidad y se suma por
  jurisdicción, que es lo que ordena el [LIC 14.2]; el modelo no consolida estados financieros ni
  reparte costes entre establecimientos permanentes y entidades transparentes más allá de la
  proporción que se les da como dato ([LIC 14.7] no se desarrolla).
  Caso: dos entidades con 5.000.000 € y 3.000.000 € de costes salariales en 2034 excluyen
  250.000 € y 150.000 €, es decir, 400.000 € en la jurisdicción.
  Fuente: [LIC 14.2], [LIC 14.8].
* El porcentaje de propiedad del [LIC 7.1.b], el de fondos propios del [LIC 7.1.c] y el número de
  trabajadores y el valor de los activos materiales del [LIC 29.5] entran como datos ya calculados:
  la ley no fija en estos preceptos cómo se computan.
  Caso: una entidad participada al 96 por ciento por un fondo de pensiones que solo posee activos
  para él está excluida; al 94 por ciento, no.
  Fuente: [LIC 7.1.b], [LIC 29.6].
* La tabla de la [LIC DT2.1] figura en el «Boletín Oficial del Estado» con un espacio en las celdas
  «9, 6» y «7, 6» de la [LIC DT2.2]; se leen como 9,6 y 7,6 por ciento, que es la serie decreciente
  que continúa la tabla.
  Caso: 10.000.000 € de costes salariales en un período que comienza en 2026 excluyen 960.000 € y no
  900.000 €: el 9,6 por ciento es el de la fila del año natural 2025, que rige para los períodos que
  empiecen a partir del 31 de diciembre de ese año.
  Fuente: [LIC DT2.1], [LIC DT2.2], tablas de la disposición transitoria segunda.
* Los años de la tabla de la [LIC DT2] se comparan por año natural y no por día: la fila del año
  natural X rige para los períodos impositivos que comiencen a partir del 31 de diciembre de X, esto
  es, los que se inician en X+1, que es la misma fecha de efectos de la [LIC DF22]. El modelo toma el
  año en que empieza el período y le aplica la fila anterior.
  Caso: un período que comenzara el 31 de diciembre de 2025 recibe en el texto la fila 2025 (9,6 por
  ciento de las nóminas) y en el modelo la fila 2024 (9,8 por ciento), porque el modelo solo mira el
  año del inicio.
  Fuente: [LIC DT2.1], [LIC DF22] («tendrá efectos para los períodos impositivos que se inicien a
  partir del 31 de diciembre de 2023»).
* La tabla transitoria de porcentajes de la exclusión de sustancia está en la disposición transitoria
  segunda ([LIC DT2.1], [LIC DT2.2]); la disposición transitoria primera regula los activos y pasivos
  por impuestos diferidos del período de transición y queda fuera de este módulo.
  Caso: 100.000.000 € de activos materiales en un período que comienza en 2033 excluyen 5.400.000 €,
  y en 2034, 5.000.000 €.
  Fuente: [LIC DT2.2], tabla de la disposición transitoria segunda; [LIC DT1], que no fija porcentaje
  alguno de sustancia.
* Los años de la [LIC DT6] se comparan por año natural y no por día: «se inicie antes del 31 de
  diciembre de 2025» se modela como inicio anterior a 2026.
  Caso: un período de doce meses que va del 1 de enero al 31 de diciembre de 2025 no soporta el
  secundario si la matriz tributó al 20 por ciento; uno que empieza en 2026, sí.
  Fuente: [LIC DT6].
* Los vencimientos de las dos declaraciones se comparan en días naturales desde el último día del
  período impositivo con el calendario de `Nucleo/Calendario.lean`, en el que un mes son treinta días:
  basta para lo que la ley enfrenta —las dos cuelgan del mismo mes y la tributaria se desplaza
  veinticinco días—, pero la fecha real de vencimiento depende del calendario de cada año.
  Caso: para un período que acaba el 31 de diciembre de 2024, la informativa vence el 31 de marzo de
  2026 y la tributaria, el 25 de abril de 2026; el modelo los sitúa a 450 y 475 días naturales.
  Fuente: [LIC 47.6], [LIC 50.1]; `LeyEspanola/Nucleo/Calendario.lean` (`Calendario.naturales`).

## Interpretaciones

* El [LIC 33.1.b] exige que la media de las ganancias o pérdidas admisibles «dé lugar a una pérdida o
  un beneficio inferior a un 1 millón de euros». La lectura adoptada compara el valor absoluto de la
  media: una pérdida de 5 millones no es una pérdida «inferior a 1 millón». La alternativa —comparar
  el importe con signo— dejaría fuera del impuesto a cualquier jurisdicción en pérdidas, por grandes
  que fueran; la bifurcación queda en `Criterios.deMinimisPorValorAbsoluto`.
  Caso: una jurisdicción con 9.000.000 € de ingresos medios y 5.000.000 € de pérdidas medias no
  queda excluida con la lectura adoptada y sí con la literal.
  Fuente: BOE-A-2024-26694, art. 33.1.b), que acumula el requisito de ingresos con el de resultado y
  lo limita a un millón de euros en ambos sentidos («una pérdida o un beneficio»).
* El [LIC 6.1] cuenta los cuatro períodos «inmediatamente anteriores al inicio del período
  impositivo»; el período en curso no entra en el cómputo, de modo que el umbral se comprueba con
  cuatro datos y no con cinco.
  Caso: una cifra de negocios de 800 millones solo en el período en curso y de 700 millones en los
  cuatro anteriores no sujeta al impuesto.
  Fuente: [LIC 6.1], primer párrafo, que sitúa los períodos de referencia antes del inicio del
  período impositivo.

## No formalizado

- [LIC 3] no formalizado: cláusula de prevalencia de los tratados y convenios internacionales
  incorporados conforme al art. 96 de la Constitución; no fija una regla propia del tributo.
- [LIC 14.7] no formalizado: el reparto de costes y activos de las entidades transparentes se remite
  a los porcentajes de atribución del art. 13, que no se formaliza en este módulo.
- [LIC 22.4] no formalizado: excluye del cálculo los impuestos y las ganancias de las entidades de
  inversión, que se determinan por el régimen especial del título X (arts. 43 a 45), fuera de este
  módulo; el modelo recibe ya depurados los importes de la jurisdicción.
- [LIC 22.5] no formalizado: la regla de cálculo individual para las entidades sin residencia no
  cambia la fórmula del tipo efectivo, que ya se calcula entidad a entidad.
- [LIC 25.3] no formalizado: los ajustes de atribución de impuestos cubiertos de las letras a) a d)
  remiten a los apartados del art. 20, que no se formalizan.
- [LIC 28.2] no formalizado en parte: la matriz última radicada en una jurisdicción con nivel
  impositivo bajo se recoge como motivo de sujeción
  (`MotivoDelSecundario.matrizUltimaEnJurisdiccionDeBajoNivel`); no se comprueba el cierre del
  apartado —que la matriz esté sujeta a una regla de inclusión de rentas admisible en relación
  consigo misma y con sus entidades de esa jurisdicción— ni se recalcula su impuesto.
- [LIC 28.3] no formalizado en parte: la aplicación diferida del art. 50 de la Directiva (UE)
  2022/2523 se recoge como motivo de sujeción
  (`MotivoDelSecundario.matrizUltimaEnEstadoMiembroConOpcionDiferida`), sin desarrollo propio.
- [LIC 29.3] no formalizado: la puesta a cero del secundario cuando todas las participaciones las
  ostenta una matriz obligada a aplicar una regla de inclusión de rentas admisible se recoge como
  dato de la entidad, porque exige recorrer la cadena de participaciones.
- [LIC 29.8] no formalizado: el porcentaje cero del ejercicio anterior exige la historia de
  atribuciones del grupo, que el módulo no arrastra.
- [LIC 29.9] no formalizado: la excepción al apartado 8 depende igualmente de esa historia.

## Fuera de este módulo

Quedan fuera, por no formar parte del núcleo del impuesto o por remitir a desarrollos que el módulo
no formaliza: las definiciones del art. 5 salvo los puntos 25, 26, 43 y 44 ([LIC 5]), las reglas de
localización del art. 8, los ajustes a las ganancias admisibles de los arts. 9 a 13, la determinación
de los impuestos cubiertos y sus ajustes de los arts. 16 a 21, el impuesto complementario adicional
del art. 30, los regímenes especiales de los arts. 35 a 46, las facultades de la Administración para
determinar la base imponible del art. 53, la evaluación de la equivalencia del art. 54 y el orden
jurisdiccional del art. 55, las disposiciones adicionales y las disposiciones finales, y las
disposiciones transitorias primera, tercera y cuarta.
-/

namespace LeyEspanola.OtrosTributos.ImpuestoComplementario

open LeyEspanola.OtrosTributos

/-- Diferencia no negativa: la resta se trunca en cero, que es lo que la ley pide cuando habla de
«importe positivo». -/
def restarTruncado (a b : Centimos) : Centimos := a - b

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LIC 33.1.b] ¿La media de las ganancias o pérdidas admisibles se compara en valor absoluto?
  `true` = sí, de modo que una pérdida de más de un millón de euros impide la exclusión (lectura
  adoptada); `false` = se compara el importe con signo, de modo que cualquier pérdida, por grande que
  sea, queda por debajo de un millón.
  Caso: una jurisdicción con 9.000.000 € de ingresos medios y 5.000.000 € de pérdidas medias no está
  excluida con `true` y sí con `false`.
  Fuente: BOE-A-2024-26694, art. 33.1.b), que exige a la vez ingresos medios por debajo de diez
  millones y un resultado —«una pérdida o un beneficio»— inferior a un millón. -/
  deMinimisPorValorAbsoluto : Bool := true

/-! ## Ámbito territorial (art. 2) -/

/-- Territorios con régimen tributario propio a los que remite el [LIC 2.2]. -/
inductive Territorio where
  /-- Territorio en el que rige la ley estatal sin régimen foral. -/
  | regimenComun
  /-- Territorios Históricos del País Vasco (Concierto Económico, Ley 12/2002). -/
  | paisVasco
  /-- Comunidad Foral de Navarra (Convenio Económico, Ley 28/1990). -/
  | navarra
  deriving Repr, DecidableEq

/-- [LIC 2.1] El Impuesto Complementario se aplica en todo el territorio español. -/
def SeAplicaEn (_t : Territorio) : Prop := True

instance (t : Territorio) : Decidable (SeAplicaEn t) := inferInstanceAs (Decidable True)

/-- [LIC 2.2] La aplicación en todo el territorio se entiende sin perjuicio de los regímenes
tributarios forales de concierto y convenio económico en vigor. -/
def TieneRegimenForal : Territorio → Bool
  | .regimenComun => false
  | .paisVasco => true
  | .navarra => true

example : SeAplicaEn .regimenComun := by decide
example : SeAplicaEn .paisVasco := by decide
example : TieneRegimenForal .navarra = true := by decide
example : ¬ (TieneRegimenForal .regimenComun = true) := by decide

theorem los_forales_son_paisVasco_y_navarra :
    [Territorio.paisVasco, .navarra].all TieneRegimenForal = true ∧
      TieneRegimenForal .regimenComun = false := by
  decide

/-- [LIC 2.1] [LIC 2.2] El único territorio sin régimen foral es el de régimen común, y el impuesto
se aplica en todos. -/
theorem regimen_foral_solo_en_los_forales (t : Territorio) :
    TieneRegimenForal t = true ↔ t ≠ .regimenComun := by
  cases t <;> decide

/-! ## Naturaleza, hecho imponible y modalidades (arts. 1 y 4) -/

/-- [LIC 5] Punto 43: el tipo impositivo mínimo es el 15 por ciento (1500 puntos básicos). -/
def tipoImpositivoMinimo : PuntosBasicos := 1500

/-- [LIC 5] Punto 44: el valor neto contable de los activos materiales es la media de los valores
inicial y final de los activos materiales, una vez consideradas la depreciación, el agotamiento o el
deterioro que consten en los estados financieros. -/
def valorNetoContableDeLosActivosMateriales (valorInicial valorFinal : Centimos) : Centimos :=
  (valorInicial + valorFinal) / 2

example : tipoImpositivoMinimo = 1500 := by decide
example : valorNetoContableDeLosActivosMateriales (euros 1000) (euros 3000) = euros 2000 := by decide

/-- [LIC 1.1] [LIC 4.1] El impuesto grava la renta de las entidades constitutivas cuando radican en
una jurisdicción cuyo tipo impositivo efectivo es inferior al tipo impositivo mínimo; la renta ha de
ser positiva para que haya algo que gravar. -/
def RentaGravada (renta : Centimos) (tipoEfectivoDeLaJurisdiccion : PuntosBasicos) : Prop :=
  0 < renta ∧ tipoEfectivoDeLaJurisdiccion < tipoImpositivoMinimo

instance (renta : Centimos) (tipoEfectivo : PuntosBasicos) : Decidable (RentaGravada renta tipoEfectivo) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIC 4.2] Las rentas imputadas a las entidades constitutivas se entienden obtenidas por ellas, de
modo que se gravan con la misma regla que las propias. -/
def rentaImputada (renta : Centimos) : Centimos := renta

example : RentaGravada (euros 1000000) 1400 := by decide
example : ¬ RentaGravada (euros 1000000) 1500 := by decide
example : ¬ RentaGravada 0 1400 := by decide
example : RentaGravada (euros 1000000) 0 := by decide
example : RentaGravada (rentaImputada (euros 1000000)) 1400 := by decide

/-- [LIC 4.2] La renta imputada a la entidad se grava exactamente igual que la renta propia. -/
theorem la_renta_imputada_se_grava_igual (renta : Centimos) (tipo : PuntosBasicos) :
    RentaGravada (rentaImputada renta) tipo ↔ RentaGravada renta tipo := Iff.rfl

/-- [LIC 1.2] Las tres modalidades del Impuesto Complementario. -/
inductive Modalidad where
  /-- [LIC 1.2.a] Impuesto complementario nacional (regla nacional, *QDMTT*). -/
  | nacional
  /-- [LIC 1.2.b] Impuesto complementario primario (regla de inclusión de rentas, *IIR*). -/
  | primario
  /-- [LIC 1.2.c] Impuesto complementario secundario (regla de beneficios insuficientemente
  gravados, *UTPR*). -/
  | secundario
  deriving Repr, DecidableEq

/-- [LIC 1.2] Las modalidades previstas son exactamente tres. -/
def Modalidades : List Modalidad := [.nacional, .primario, .secundario]

theorem hay_exactamente_tres_modalidades : Modalidades.length = 3 := by decide

/-- [LIC 1.2.a] El impuesto complementario nacional grava la base imponible obtenida por las
entidades que radican en territorio español, aplicando el tipo de gravamen del art. 23. -/
def GravaLaBaseEspanola (baseEnEspana : Centimos) (tipoDeGravamen : PuntosBasicos) : Prop :=
  0 < baseEnEspana ∧ 0 < tipoDeGravamen

instance (base : Centimos) (tipo : PuntosBasicos) : Decidable (GravaLaBaseEspanola base tipo) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : GravaLaBaseEspanola (euros 100) 500 := by decide
example : ¬ GravaLaBaseEspanola (euros 100) 0 := by decide
example : ¬ GravaLaBaseEspanola 0 500 := by decide

/-! ## Grupo y umbral de 750 millones de euros (arts. 5 y 6.1) -/

/-- [LIC 6.1] Cifra de negocios consolidada de un período impositivo inmediatamente anterior y su
duración en meses. -/
structure PeriodoPrevio where
  /-- Importe neto de la cifra de negocios del conjunto de entidades del grupo, incluidas las
  excluidas, según los estados financieros consolidados de la entidad matriz última. -/
  ingresos : Centimos := 0
  /-- Duración del período impositivo en meses, para el ajuste proporcional. -/
  meses : Nat := 12
  deriving Repr, DecidableEq

/-- [LIC 6.1] El umbral de sujeción: 750 millones de euros. -/
def umbralDeLaCifraDeNegocios : Centimos := euros 750000000

/-- [LIC 6.1] Cuando la duración del período no es de doce meses, la cifra de negocios se ajusta
proporcionalmente (`ingresos × 12 / meses`). -/
def importeAnualizado (ingresos : Centimos) (meses : Nat) : Centimos :=
  ingresos * 12 / meses

/-- [LIC 6.1] Cifra de negocios del período ya ajustada a doce meses. -/
def PeriodoPrevio.importeAjustado (p : PeriodoPrevio) : Centimos :=
  importeAnualizado p.ingresos p.meses

/-- [LIC 6.1] Un período impositivo computa al umbral cuando su cifra de negocios ajustada es igual o
superior a 750 millones de euros. -/
def ComputaAlUmbral (p : PeriodoPrevio) : Prop :=
  umbralDeLaCifraDeNegocios ≤ p.importeAjustado

instance (p : PeriodoPrevio) : Decidable (ComputaAlUmbral p) :=
  inferInstanceAs (Decidable (_ ≤ _))

example : ComputaAlUmbral { ingresos := euros 750000000 } := by decide
example : ¬ ComputaAlUmbral { ingresos := euros 749999999 } := by decide
/-- [LIC 6.1] Un período de seis meses con 375 millones se anualiza a 750 millones. -/
example : ComputaAlUmbral { ingresos := euros 375000000, meses := 6 } := by decide
/-- [LIC 6.1] Un período de veinticuatro meses con 1.000 millones se anualiza a 500 millones. -/
example : ¬ ComputaAlUmbral { ingresos := euros 1000000000, meses := 24 } := by decide

/-- [LIC 6.1] Número de períodos inmediatamente anteriores que computan al umbral. -/
def NumeroQueComputan (periodos : List PeriodoPrevio) : Nat :=
  (periodos.filter (fun p => decide (ComputaAlUmbral p))).length

/-- [LIC 6.1] El grupo está en el ámbito del impuesto cuando computan al menos dos de los cuatro
períodos impositivos inmediatamente anteriores. -/
def AlcanzaElUmbral (periodos : List PeriodoPrevio) : Prop :=
  2 ≤ NumeroQueComputan periodos

instance (periodos : List PeriodoPrevio) : Decidable (AlcanzaElUmbral periodos) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Cuatro períodos con la cifra de negocios indicada, todos de doce meses. -/
def cuatroPeriodos (a b c d : Centimos) : List PeriodoPrevio :=
  [{ ingresos := a }, { ingresos := b }, { ingresos := c }, { ingresos := d }]

/-- Dos de los cuatro períodos alcanzan el umbral: el grupo está sujeto. -/
example : AlcanzaElUmbral (cuatroPeriodos (euros 800000000) (euros 700000000)
    (euros 750000000) (euros 100000000)) := by decide
/-- Uno de los cuatro no basta para sujetar al grupo. -/
example : ¬ AlcanzaElUmbral (cuatroPeriodos (euros 800000000) (euros 700000000)
    (euros 700000000) (euros 100000000)) := by decide
/-- Tres de los cuatro también sujetan. -/
example : AlcanzaElUmbral (cuatroPeriodos (euros 800000000) (euros 900000000)
    (euros 750000000) (euros 100000000)) := by decide

/-- [LIC 6.1] El umbral exige haber informado al menos dos períodos previos: si computan dos, la
lista tiene al menos dos elementos. -/
theorem el_umbral_exige_dos_periodos (periodos : List PeriodoPrevio)
    (h : AlcanzaElUmbral periodos) : 2 ≤ periodos.length :=
  Nat.le_trans h (List.length_filter_le _ _)

/-- [LIC 5] Puntos 25 y 26: las dos clases de grupo a las que se aplica el impuesto. -/
inductive ModalidadGrupo where
  /-- Grupo con al menos una entidad o establecimiento permanente fuera de la jurisdicción de la
  matriz última. -/
  | multinacional
  /-- Grupo en el que todas las entidades constitutivas radican en territorio español. -/
  | nacionalDeGranMagnitud
  deriving Repr, DecidableEq

/-- [LIC 5] Puntos 25 y 26: el grupo es multinacional cuando alguna entidad o establecimiento
permanente no radica en la jurisdicción de la entidad matriz última, y nacional de gran magnitud
cuando todas radican en territorio español. -/
def claseDeGrupoSegunRadicacion (hayEntidadesFueraDeLaJurisdiccionDeLaMatriz : Bool) : ModalidadGrupo :=
  if hayEntidadesFueraDeLaJurisdiccionDeLaMatriz = true then .multinacional else .nacionalDeGranMagnitud

example : claseDeGrupoSegunRadicacion true = .multinacional := by decide
example : claseDeGrupoSegunRadicacion false = .nacionalDeGranMagnitud := by decide

/-! ## Entidades excluidas (art. 7) -/

/-- [LIC 7.1.a] Las seis clases de entidades excluidas de la letra a). -/
inductive ClaseExcluida where
  /-- Entidad pública. -/
  | entidadPublica
  /-- Organización internacional. -/
  | organizacionInternacional
  /-- Organización sin ánimo de lucro. -/
  | organizacionSinAnimoDeLucro
  /-- Fondo de pensiones. -/
  | fondoDePensiones
  /-- Fondo de inversión que sea entidad matriz última. -/
  | fondoDeInversionMatrizUltima
  /-- Instrumento de inversión inmobiliaria que sea entidad matriz última. -/
  | instrumentoDeInversionInmobiliariaMatrizUltima
  deriving Repr, DecidableEq

/-- [LIC 7.1] Datos de una entidad para decidir si es excluida. -/
structure DatosDeExclusion where
  /-- [LIC 7.1.a] Clase de la letra a) en la que encaja la entidad, si encaja en alguna. -/
  claseDeLaLetraA : Option ClaseExcluida := none
  /-- [LIC 7.1.b] [LIC 7.1.c] La entidad es una entidad de servicios de pensiones. -/
  esEntidadDeServiciosDePensiones : Bool := false
  /-- [LIC 7.1.b] Porcentaje de su valor que pertenece a entidades de la letra a), directa o
  indirectamente a través de entidades excluidas. -/
  porcentajeDeValorEnManosDeLaLetraA : PuntosBasicos := 0
  /-- [LIC 7.1.b.i] Opera exclusiva o casi exclusivamente para poseer activos o invertir fondos en
  beneficio de las entidades de la letra a). -/
  operaParaPoseerActivosOInvertirFondos : Bool := false
  /-- [LIC 7.1.b.ii] Realiza exclusivamente actividades auxiliares a las de las entidades de la
  letra a). -/
  realizaActividadesAuxiliares : Bool := false
  /-- [LIC 7.1.c] Porcentaje de sus fondos propios que pertenece a entidades de la letra a). -/
  porcentajeDeFondosPropiosEnManosDeLaLetraA : PuntosBasicos := 0
  /-- [LIC 7.1.c] La totalidad de sus beneficios procede sustancialmente de dividendos o de
  ganancias o pérdidas de capital excluidos del cálculo de las ganancias admisibles. -/
  beneficiosSustancialmenteDeDividendosOGananciasDeCapital : Bool := false
  deriving Repr, DecidableEq

/-- [LIC 7.1.b] Es excluida la entidad participada al menos en un 95 por ciento por entidades de la
letra a), sin ser entidad de servicios de pensiones, cuando opera para poseer activos o invertir
fondos en su beneficio o realiza exclusivamente actividades auxiliares. -/
def ExcluidaPorLaLetraB (d : DatosDeExclusion) : Prop :=
  9500 ≤ d.porcentajeDeValorEnManosDeLaLetraA ∧
    d.esEntidadDeServiciosDePensiones = false ∧
    (d.operaParaPoseerActivosOInvertirFondos = true ∨ d.realizaActividadesAuxiliares = true)

instance (d : DatosDeExclusion) : Decidable (ExcluidaPorLaLetraB d) := by
  unfold ExcluidaPorLaLetraB
  infer_instance

/-- [LIC 7.1.c] Es excluida la entidad cuyos fondos propios pertenecen al menos en un 85 por ciento a
entidades de la letra a), sin ser entidad de servicios de pensiones, cuando todos sus beneficios
proceden sustancialmente de dividendos o de ganancias o pérdidas de capital excluidos. -/
def ExcluidaPorLaLetraC (d : DatosDeExclusion) : Prop :=
  8500 ≤ d.porcentajeDeFondosPropiosEnManosDeLaLetraA ∧
    d.esEntidadDeServiciosDePensiones = false ∧
    d.beneficiosSustancialmenteDeDividendosOGananciasDeCapital = true

instance (d : DatosDeExclusion) : Decidable (ExcluidaPorLaLetraC d) := by
  unfold ExcluidaPorLaLetraC
  infer_instance

/-- [LIC 7.1] [LIC 7.2] Es entidad excluida la de la letra a) y, salvo que la entidad constitutiva
declarante opte por no considerarlas excluidas, la de las letras b) y c). -/
def EsEntidadExcluida (d : DatosDeExclusion) (optaPorNoConsiderarlasExcluidas : Bool := false) : Prop :=
  d.claseDeLaLetraA ≠ none ∨
    (optaPorNoConsiderarlasExcluidas = false ∧ (ExcluidaPorLaLetraB d ∨ ExcluidaPorLaLetraC d))

instance (d : DatosDeExclusion) (opta : Bool) : Decidable (EsEntidadExcluida d opta) := by
  unfold EsEntidadExcluida
  infer_instance

/-- [LIC 7.1.b] Entidad cuyo valor pertenece al 96 por ciento a un fondo de pensiones y que solo posee
activos para él. -/
def participadaAlNoventaYSeis : DatosDeExclusion :=
  { porcentajeDeValorEnManosDeLaLetraA := 9600, operaParaPoseerActivosOInvertirFondos := true }

/-- [LIC 7.1.b] La misma entidad con el 94 por ciento de su valor en manos de la letra a). -/
def participadaAlNoventaYCuatro : DatosDeExclusion :=
  { porcentajeDeValorEnManosDeLaLetraA := 9400, operaParaPoseerActivosOInvertirFondos := true }

/-- [LIC 7.1.b] Entidad de servicios de pensiones participada al cien por cien. -/
def serviciosDePensionesAlCien : DatosDeExclusion :=
  { porcentajeDeValorEnManosDeLaLetraA := 10000, operaParaPoseerActivosOInvertirFondos := true,
    esEntidadDeServiciosDePensiones := true }

/-- [LIC 7.1.c] Entidad con el 85 por ciento de sus fondos propios en manos de la letra a) y
beneficios procedentes de dividendos y ganancias de capital excluidos. -/
def fondosPropiosAlOchentaYCinco : DatosDeExclusion :=
  { porcentajeDeFondosPropiosEnManosDeLaLetraA := 8500,
    beneficiosSustancialmenteDeDividendosOGananciasDeCapital := true }

example : EsEntidadExcluida { claseDeLaLetraA := some .entidadPublica } := by decide
example : EsEntidadExcluida { claseDeLaLetraA := some .fondoDePensiones } := by decide
example : ¬ EsEntidadExcluida {} := by decide
/-- [LIC 7.1.b] El 95 por ciento de propiedad con la finalidad de la letra b.i) excluye. -/
example : EsEntidadExcluida participadaAlNoventaYSeis := by decide
/-- [LIC 7.1.b] Con el 94 por ciento no se llega al umbral. -/
example : ¬ EsEntidadExcluida participadaAlNoventaYCuatro := by decide
/-- [LIC 7.1.b] Una entidad de servicios de pensiones no queda excluida por la letra b). -/
example : ¬ EsEntidadExcluida serviciosDePensionesAlCien := by decide
/-- [LIC 7.1.c] El 85 por ciento de los fondos propios con beneficios de dividendos excluye. -/
example : EsEntidadExcluida fondosPropiosAlOchentaYCinco := by decide
/-- [LIC 7.2] La opción de no considerarlas excluidas alcanza a las letras b) y c). -/
example : ¬ EsEntidadExcluida fondosPropiosAlOchentaYCinco true := by decide
/-- [LIC 7.2] La opción no alcanza a las entidades de la letra a). -/
example : EsEntidadExcluida { claseDeLaLetraA := some .organizacionSinAnimoDeLucro } true := by decide

/-- [LIC 7.1.a] Las entidades de la letra a) están excluidas aunque el grupo no ejerza la opción del
[LIC 7.2]. -/
theorem la_letra_a_no_depende_de_la_opcion (d : DatosDeExclusion)
    (h : d.claseDeLaLetraA ≠ none) (opta : Bool) : EsEntidadExcluida d opta :=
  Or.inl h

/-- [LIC 7.2] Las entidades de las letras b) y c) están excluidas mientras el grupo no ejerza la
opción, y dejan de estarlo en cuanto la ejerce. -/
theorem la_opcion_reenvia_las_letras_b_y_c_a_la_sujeccion (d : DatosDeExclusion)
    (hnone : d.claseDeLaLetraA = none) (h : ExcluidaPorLaLetraB d ∨ ExcluidaPorLaLetraC d) :
    EsEntidadExcluida d false ∧ ¬ EsEntidadExcluida d true := by
  constructor
  · exact Or.inr ⟨rfl, h⟩
  · intro hcontra
    rcases hcontra with hletraA | hresto
    · exact hletraA hnone
    · exact absurd hresto.1 (by decide)

/-! ## Sujetos pasivos, contribuyentes y sustituto (art. 6) -/

/-- [LIC 6.1] Datos de una entidad constitutiva que deciden su sujeción. -/
structure Entidad where
  /-- [LIC 6.1] Radica en territorio español (art. 8, fuera de este módulo). -/
  radicaEnEspana : Bool := false
  /-- [LIC 7] Es una entidad excluida. -/
  esEntidadExcluida : Bool := false
  /-- [LIC 6.3.i] Es la entidad matriz última. -/
  esMatrizUltima : Bool := false
  /-- [LIC 6.3.ii] Es una entidad matriz intermedia. -/
  esMatrizIntermedia : Bool := false
  /-- [LIC 6.3.iii] Es una entidad matriz parcialmente participada. -/
  esMatrizParcialmenteParticipada : Bool := false
  /-- [LIC 6.4] [LIC 22.4] Es una entidad de inversión. -/
  esEntidadDeInversion : Bool := false
  /-- [LIC 22.5] [LIC 33.5] Es una entidad constitutiva sin residencia. -/
  sinResidencia : Bool := false
  /-- [LIC 6.5.ii] [LIC 6.5.iii] Valor neto contable de sus activos materiales. -/
  valorActivosMateriales : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIC 6.1] Es sujeto pasivo la entidad constitutiva radicada en territorio español que forma
parte de un grupo multinacional o nacional de gran magnitud que alcanza el umbral de 750 millones de
euros en al menos dos de los cuatro períodos impositivos inmediatamente anteriores. -/
def EsSujetoPasivo (e : Entidad) (periodos : List PeriodoPrevio) : Prop :=
  e.radicaEnEspana = true ∧ e.esEntidadExcluida = false ∧ AlcanzaElUmbral periodos

instance (e : Entidad) (periodos : List PeriodoPrevio) : Decidable (EsSujetoPasivo e periodos) := by
  unfold EsSujetoPasivo
  infer_instance

example : EsSujetoPasivo { radicaEnEspana := true }
    (cuatroPeriodos (euros 800000000) (euros 900000000) (euros 100) (euros 100)) := by decide
example : ¬ EsSujetoPasivo { radicaEnEspana := true }
    (cuatroPeriodos (euros 800000000) (euros 100) (euros 100) (euros 100)) := by decide
example : ¬ EsSujetoPasivo { esEntidadExcluida := true }
    (cuatroPeriodos (euros 800000000) (euros 900000000) (euros 100) (euros 100)) := by decide

/-- [LIC 6.2] Es contribuyente del impuesto complementario nacional la entidad sujeto pasivo cuando
el tipo impositivo efectivo del grupo en territorio español es inferior al tipo mínimo. -/
def EsContribuyenteDelNacional (e : Entidad) (periodos : List PeriodoPrevio)
    (tipoEfectivoEnEspana : PuntosBasicos) : Prop :=
  EsSujetoPasivo e periodos ∧ tipoEfectivoEnEspana < tipoImpositivoMinimo

instance (e : Entidad) (periodos : List PeriodoPrevio) (tipo : PuntosBasicos) :
    Decidable (EsContribuyenteDelNacional e periodos tipo) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIC 6.3] Datos del grupo que condicionan la sujeción al impuesto complementario primario. -/
structure DatosDelPrimario where
  /-- [LIC 6.3.ii] La entidad matriz última está sujeta y aplica una regla de inclusión de rentas
  admisible. -/
  laMatrizUltimaAplicaUnaReglaDeInclusionAdmisible : Bool := false
  /-- [LIC 6.3.ii] Otra entidad matriz intermedia ostenta una participación de control sobre la que
  radica en España y está sujeta a una regla de inclusión de rentas admisible en su jurisdicción. -/
  otraMatrizIntermediaAplicaUnaReglaDeInclusionAdmisible : Bool := false
  /-- [LIC 6.3.iii] Otra entidad matriz parcialmente participada ostenta la totalidad de las
  participaciones y está sujeta a una regla de inclusión de rentas admisible. -/
  otraParcialmenteParticipadaConTodaLaParticipacionAplicaUnaReglaAdmisible : Bool := false
  /-- [LIC 6.3] Hay rentas de entidades constitutivas sin residencia o radicadas en otras
  jurisdicciones gravadas a un tipo efectivo inferior al mínimo. -/
  hayRentasDeBajoNivelEnOtrasJurisdicciones : Bool := false
  deriving Repr, DecidableEq

/-- [LIC 6.3.i] Es contribuyente del primario la entidad matriz última por la parte atribuible a sus
participaciones en otras entidades de bajo nivel. -/
def EsContribuyenteDelPrimarioComoMatrizUltima (e : Entidad) (periodos : List PeriodoPrevio)
    (d : DatosDelPrimario) : Prop :=
  EsSujetoPasivo e periodos ∧ e.esMatrizUltima = true ∧
    d.hayRentasDeBajoNivelEnOtrasJurisdicciones = true

instance (e : Entidad) (periodos : List PeriodoPrevio) (d : DatosDelPrimario) :
    Decidable (EsContribuyenteDelPrimarioComoMatrizUltima e periodos d) := by
  unfold EsContribuyenteDelPrimarioComoMatrizUltima
  infer_instance

/-- [LIC 6.3.ii] Es contribuyente del primario la entidad matriz intermedia radicada en España,
salvo que la matriz última esté sujeta y aplique una regla de inclusión de rentas admisible o que
otra matriz intermedia con participación de control lo esté en su jurisdicción. -/
def EsContribuyenteDelPrimarioComoMatrizIntermedia (e : Entidad) (periodos : List PeriodoPrevio)
    (d : DatosDelPrimario) : Prop :=
  EsSujetoPasivo e periodos ∧ e.esMatrizIntermedia = true ∧
    d.hayRentasDeBajoNivelEnOtrasJurisdicciones = true ∧
    d.laMatrizUltimaAplicaUnaReglaDeInclusionAdmisible = false ∧
    d.otraMatrizIntermediaAplicaUnaReglaDeInclusionAdmisible = false

instance (e : Entidad) (periodos : List PeriodoPrevio) (d : DatosDelPrimario) :
    Decidable (EsContribuyenteDelPrimarioComoMatrizIntermedia e periodos d) := by
  unfold EsContribuyenteDelPrimarioComoMatrizIntermedia
  infer_instance

/-- [LIC 6.3.iii] Es contribuyente del primario la entidad matriz parcialmente participada, salvo que
otra matriz parcialmente participada ostente la totalidad de las participaciones y esté sujeta a una
regla de inclusión de rentas admisible. -/
def EsContribuyenteDelPrimarioComoParcialmenteParticipada (e : Entidad)
    (periodos : List PeriodoPrevio) (d : DatosDelPrimario) : Prop :=
  EsSujetoPasivo e periodos ∧ e.esMatrizParcialmenteParticipada = true ∧
    d.hayRentasDeBajoNivelEnOtrasJurisdicciones = true ∧
    d.otraParcialmenteParticipadaConTodaLaParticipacionAplicaUnaReglaAdmisible = false

instance (e : Entidad) (periodos : List PeriodoPrevio) (d : DatosDelPrimario) :
    Decidable (EsContribuyenteDelPrimarioComoParcialmenteParticipada e periodos d) := by
  unfold EsContribuyenteDelPrimarioComoParcialmenteParticipada
  infer_instance

/-- [LIC 6.3] Es contribuyente del primario la entidad que lo es por cualquiera de los tres incisos
del apartado 3. -/
def EsContribuyenteDelPrimario (e : Entidad) (periodos : List PeriodoPrevio)
    (d : DatosDelPrimario) : Prop :=
  EsContribuyenteDelPrimarioComoMatrizUltima e periodos d ∨
    EsContribuyenteDelPrimarioComoMatrizIntermedia e periodos d ∨
    EsContribuyenteDelPrimarioComoParcialmenteParticipada e periodos d

instance (e : Entidad) (periodos : List PeriodoPrevio) (d : DatosDelPrimario) :
    Decidable (EsContribuyenteDelPrimario e periodos d) := by
  unfold EsContribuyenteDelPrimario
  infer_instance

/-- Dos períodos que superan el umbral, para las comprobaciones de sujeción. -/
def periodosEnAmbito : List PeriodoPrevio :=
  cuatroPeriodos (euros 800000000) (euros 900000000) (euros 100) (euros 100)

/-- Entidad matriz última radicada en territorio español. -/
def matrizUltimaEnEspana : Entidad := { radicaEnEspana := true, esMatrizUltima := true }

/-- Entidad matriz intermedia radicada en territorio español. -/
def matrizIntermediaEnEspana : Entidad := { radicaEnEspana := true, esMatrizIntermedia := true }

/-- Entidad matriz parcialmente participada radicada en territorio español. -/
def parcialmenteParticipadaEnEspana : Entidad :=
  { radicaEnEspana := true, esMatrizParcialmenteParticipada := true }

/-- [LIC 6.3] Grupo con rentas de bajo nivel en otras jurisdicciones. -/
def primarioConRentasBajoNivel : DatosDelPrimario :=
  { hayRentasDeBajoNivelEnOtrasJurisdicciones := true }

/-- [LIC 6.3.ii] Grupo en el que la matriz última aplica una regla de inclusión de rentas admisible. -/
def primarioConReglaDeLaMatrizUltima : DatosDelPrimario :=
  { hayRentasDeBajoNivelEnOtrasJurisdicciones := true,
    laMatrizUltimaAplicaUnaReglaDeInclusionAdmisible := true }

/-- [LIC 6.3.iii] Grupo en el que otra matriz parcialmente participada ostenta toda la participación
con una regla de inclusión de rentas admisible. -/
def primarioConOtraParticipadaTotal : DatosDelPrimario :=
  { hayRentasDeBajoNivelEnOtrasJurisdicciones := true,
    otraParcialmenteParticipadaConTodaLaParticipacionAplicaUnaReglaAdmisible := true }

example : EsContribuyenteDelNacional { radicaEnEspana := true } periodosEnAmbito 1400 := by decide
example : ¬ EsContribuyenteDelNacional { radicaEnEspana := true } periodosEnAmbito 1500 := by decide
/-- [LIC 6.3.i] La matriz última es contribuyente del primario por las rentas de bajo nivel ajenas. -/
example : EsContribuyenteDelPrimario matrizUltimaEnEspana periodosEnAmbito primarioConRentasBajoNivel := by
  decide
/-- [LIC 6.3.ii] La matriz intermedia no es contribuyente si la última aplica una regla admisible. -/
example : ¬ EsContribuyenteDelPrimario matrizIntermediaEnEspana periodosEnAmbito
    primarioConReglaDeLaMatrizUltima := by decide
/-- [LIC 6.3.ii] Sin esa regla, la matriz intermedia sí es contribuyente del primario. -/
example : EsContribuyenteDelPrimario matrizIntermediaEnEspana periodosEnAmbito
    primarioConRentasBajoNivel := by decide
/-- [LIC 6.3.iii] La matriz parcialmente participada deja de serlo si otra ostenta toda la
participación con regla admisible. -/
example : ¬ EsContribuyenteDelPrimario parcialmenteParticipadaEnEspana periodosEnAmbito
    primarioConOtraParticipadaTotal := by decide

/-- [LIC 6.3.ii] Una entidad matriz intermedia en la que la matriz última aplica una regla de
inclusión admisible no es contribuyente del primario, aunque tenga rentas de bajo nivel en otras
jurisdicciones. -/
theorem la_regla_admisible_de_la_matriz_ultima_libera_a_la_intermedia
    (e : Entidad) (periodos : List PeriodoPrevio) (d : DatosDelPrimario)
    (h : d.laMatrizUltimaAplicaUnaReglaDeInclusionAdmisible = true) :
    ¬ EsContribuyenteDelPrimarioComoMatrizIntermedia e periodos d := by
  intro hcontra
  exact absurd h (by rw [hcontra.2.2.2.1]; decide)

/-- [LIC 6.4] Motivos por los que las entidades constitutivas quedan sujetas al impuesto
complementario secundario. -/
inductive MotivoDelSecundario where
  /-- [LIC 6.4] [LIC 28.1] La matriz última radica en una jurisdicción que no aplica una regla de
  inclusión de rentas admisible. -/
  | matrizUltimaSinReglaAdmisible
  /-- [LIC 6.4] [LIC 28.2] La matriz última radica en una jurisdicción con un nivel impositivo bajo. -/
  | matrizUltimaEnJurisdiccionDeBajoNivel
  /-- [LIC 6.4] La matriz última es una entidad excluida. -/
  | matrizUltimaEsEntidadExcluida
  /-- [LIC 28.3] La matriz última radica en un Estado miembro que ha optado por no aplicar la regla
  de inclusión de rentas ni la de beneficios insuficientemente gravados al amparo del art. 50 de la
  Directiva (UE) 2022/2523. -/
  | matrizUltimaEnEstadoMiembroConOpcionDiferida
  deriving Repr, DecidableEq

/-- [LIC 6.4] [LIC 28.1] [LIC 28.4] Son contribuyentes del secundario las entidades constitutivas del
grupo por la parte del impuesto atribuible a otras entidades con nivel impositivo bajo, cuando
concurre alguno de los motivos del apartado 4; las entidades de inversión quedan fuera. -/
def EsContribuyenteDelSecundario (e : Entidad) (periodos : List PeriodoPrevio)
    (motivos : List MotivoDelSecundario) : Prop :=
  EsSujetoPasivo e periodos ∧ e.esEntidadDeInversion = false ∧ motivos ≠ []

instance (e : Entidad) (periodos : List PeriodoPrevio) (motivos : List MotivoDelSecundario) :
    Decidable (EsContribuyenteDelSecundario e periodos motivos) := by
  unfold EsContribuyenteDelSecundario
  infer_instance

example : EsContribuyenteDelSecundario { radicaEnEspana := true } periodosEnAmbito
    [.matrizUltimaSinReglaAdmisible] := by decide
example : ¬ EsContribuyenteDelSecundario { radicaEnEspana := true } periodosEnAmbito [] := by decide
/-- [LIC 28.4] La entidad de inversión no queda sujeta al secundario. -/
example : ¬ EsContribuyenteDelSecundario { radicaEnEspana := true, esEntidadDeInversion := true }
    periodosEnAmbito [.matrizUltimaEnJurisdiccionDeBajoNivel] := by decide

/-- [LIC 28.4] El secundario no alcanza nunca a una entidad de inversión. -/
theorem las_entidades_de_inversion_no_estan_sujetas_al_secundario (e : Entidad)
    (periodos : List PeriodoPrevio) (motivos : List MotivoDelSecundario)
    (h : e.esEntidadDeInversion = true) : ¬ EsContribuyenteDelSecundario e periodos motivos := by
  intro hcontra
  exact absurd hcontra.2.1 (by rw [h]; decide)

/-- [LIC 6.5] Candidata a sustituta del contribuyente. -/
structure CandidataASustituto where
  /-- Radica en territorio español. -/
  radicaEnEspana : Bool := false
  /-- [LIC 6.5.i] Es una entidad excluida. -/
  esEntidadExcluida : Bool := false
  /-- [LIC 6.5.i] Es la entidad matriz última. -/
  esMatrizUltima : Bool := false
  /-- [LIC 6.5.ii] Es una entidad matriz. -/
  esMatriz : Bool := false
  /-- [LIC 6.5] Valor neto contable de sus activos materiales en el período impositivo. -/
  valorActivosMateriales : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIC 6.5] Escalón de prelación del sustituto: 3 para la matriz última residente no excluida, 2
para otra matriz residente no excluida, 1 para cualquier otra entidad constitutiva residente no
excluida y 0 para quien no puede ser sustituto. -/
def escalonDePrelacion (c : CandidataASustituto) : Nat :=
  if c.radicaEnEspana = true ∧ c.esEntidadExcluida = false then
    (if c.esMatrizUltima = true then 3 else if c.esMatriz = true then 2 else 1)
  else 0

/-- [LIC 6.5] Escalón más alto al que llega una lista de candidatas. -/
def mayorEscalon (cs : List CandidataASustituto) : Nat :=
  cs.foldr (fun c acc => max (escalonDePrelacion c) acc) 0

/-- [LIC 6.5] Mayor valor neto contable de los activos materiales entre las candidatas que están en
ese escalón. -/
def mayorActivoEnElEscalon (cs : List CandidataASustituto) (escalon : Nat) : Centimos :=
  cs.foldr (fun c acc => if escalonDePrelacion c = escalon then max c.valorActivosMateriales acc else acc) 0

/-- [LIC 6.5] Es sustituto del contribuyente quien ocupa el escalón más alto de la prelación y, dentro
de él, tiene el mayor valor neto contable de activos materiales. -/
def EsSustitutoDelContribuyente (c : CandidataASustituto) (cs : List CandidataASustituto) : Prop :=
  escalonDePrelacion c = mayorEscalon cs ∧ 0 < mayorEscalon cs ∧
    c.valorActivosMateriales = mayorActivoEnElEscalon cs (mayorEscalon cs)

instance (c : CandidataASustituto) (cs : List CandidataASustituto) :
    Decidable (EsSustitutoDelContribuyente c cs) := by
  unfold EsSustitutoDelContribuyente
  infer_instance

example : escalonDePrelacion { radicaEnEspana := true, esMatrizUltima := true } = 3 := by decide
example : escalonDePrelacion { radicaEnEspana := true, esMatriz := true } = 2 := by decide
example : escalonDePrelacion { radicaEnEspana := true } = 1 := by decide
example : escalonDePrelacion { esMatrizUltima := true } = 0 := by decide
/-- [LIC 6.5] Una entidad excluida no puede ser sustituto aunque sea matriz. -/
example : escalonDePrelacion { radicaEnEspana := true, esEntidadExcluida := true, esMatriz := true } = 0 := by
  decide

/-- [LIC 6.5] La matriz última residente no excluida es la primera de la prelación. -/
theorem la_matriz_ultima_es_el_primer_escalon (c : CandidataASustituto)
    (h1 : c.radicaEnEspana = true) (h2 : c.esEntidadExcluida = false)
    (h3 : c.esMatrizUltima = true) : escalonDePrelacion c = 3 := by
  unfold escalonDePrelacion
  rw [ite_eq_left (c := c.radicaEnEspana = true ∧ c.esEntidadExcluida = false) ⟨h1, h2⟩]
  rw [ite_eq_left (c := c.esMatrizUltima = true) h3]

/-- [LIC 6.5] Solo puede ser sustituto quien radica en territorio español. -/
theorem el_sustituto_radica_en_espana (c : CandidataASustituto) (h : 0 < escalonDePrelacion c) :
    c.radicaEnEspana = true := by
  unfold escalonDePrelacion at h
  split at h
  · rename_i hc
    exact hc.1
  · exact absurd h (Nat.lt_irrefl 0)

/-- [LIC 6.5] El escalón de cada candidata no supera el mayor de la lista. -/
theorem escalon_no_supera_el_mayor (c : CandidataASustituto) (cs : List CandidataASustituto)
    (hmem : c ∈ cs) : escalonDePrelacion c ≤ mayorEscalon cs := by
  induction cs with
  | nil => simp at hmem
  | cons d ds ih =>
    simp only [mayorEscalon, List.foldr_cons]
    rcases List.mem_cons.mp hmem with h | h
    · rw [h]
      exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

/-- [LIC 6.5] El sustituto radica en territorio español. -/
theorem el_sustituto_radica_en_espana_por_el_escalon (c : CandidataASustituto)
    (cs : List CandidataASustituto) (h : EsSustitutoDelContribuyente c cs) :
    c.radicaEnEspana = true := by
  have hpos : 0 < escalonDePrelacion c := by
    rw [h.1]
    exact h.2.1
  exact el_sustituto_radica_en_espana c hpos

/-- [LIC 6.6] Las entidades constitutivas que son contribuyentes y no están obligadas al pago
responden solidariamente del pago de todas las deudas del grupo. -/
def RespondeSolidariamente (esContribuyenteYNoObligadaAlPago : Bool) : Prop :=
  esContribuyenteYNoObligadaAlPago = true

instance (b : Bool) : Decidable (RespondeSolidariamente b) :=
  inferInstanceAs (Decidable (b = true))

example : RespondeSolidariamente true := by decide
example : ¬ RespondeSolidariamente false := by decide

/-! ## Tipo impositivo efectivo y tipo de gravamen (arts. 22, 23 y 24.3) -/

/-- [LIC 22.1] El tipo impositivo efectivo de una jurisdicción es el cociente entre los impuestos
cubiertos ajustados y las ganancias admisibles netas, en puntos básicos. Si no hay ganancias
admisibles netas, el precepto no calcula tipo efectivo para esa jurisdicción y el resultado es
`none`. -/
def tipoImpositivoEfectivo (impuestosCubiertosAjustados gananciasAdmisiblesNetas : Centimos) :
    Option PuntosBasicos :=
  if gananciasAdmisiblesNetas = 0 then none
  else some (impuestosCubiertosAjustados * 10000 / gananciasAdmisiblesNetas)

/-- [LIC 22.1] El tipo efectivo con la regla literal del precepto —«redondeado a cuatro decimales»—,
en centésimas de punto básico (150000 es el 15 por ciento). El modelo de `tipoImpositivoEfectivo`
trunca a puntos básicos enteros; esta definición sirve para comprobar en qué casos la truncatura se
aparta de lo que manda el texto. -/
def tipoEfectivoRedondeado (impuestosCubiertosAjustados gananciasAdmisiblesNetas : Centimos) :
    Option Nat :=
  if gananciasAdmisiblesNetas = 0 then none
  else
    some ((impuestosCubiertosAjustados * 1000000 + gananciasAdmisiblesNetas / 2) /
      gananciasAdmisiblesNetas)

/-- [LIC 22.2] Los impuestos cubiertos ajustados de la jurisdicción son la suma de los de todas las
entidades constitutivas que radican en ella. -/
def impuestosCubiertosAjustadosDeLaJurisdiccion (impuestosDeLasEntidades : List Centimos) : Centimos :=
  impuestosDeLasEntidades.foldr (fun x acc => x + acc) 0

/-- [LIC 22.3] [LIC 33.4] La ganancia o pérdida admisible neta de la jurisdicción es la diferencia
entre las ganancias admisibles y las pérdidas admisibles de sus entidades. -/
def gananciaAdmisibleNeta (gananciasAdmisibles perdidasAdmisibles : Centimos) : Centimos :=
  restarTruncado gananciasAdmisibles perdidasAdmisibles

example : tipoImpositivoEfectivo (euros 1000000) (euros 10000000) = some 1000 := by decide
example : tipoImpositivoEfectivo (euros 1500000) (euros 10000000) = some 1500 := by decide
example : tipoImpositivoEfectivo (euros 1000000) 0 = none := by decide
example : tipoImpositivoEfectivo (euros 3000000) (euros 10000000) = some 3000 := by decide
example : impuestosCubiertosAjustadosDeLaJurisdiccion [euros 100, euros 250] = euros 350 := by decide
example : gananciaAdmisibleNeta (euros 1000) (euros 400) = euros 600 := by decide
/-- [LIC 22.3] Las pérdidas por encima de las ganancias dejan la ganancia neta en cero. -/
example : gananciaAdmisibleNeta (euros 400) (euros 1000) = 0 := by decide
/-- [LIC 22.1] La regla de los cuatro decimales del precepto: 3.749.990 € de impuestos sobre
25.000.000 € de ganancias es un 14,99996 por ciento, que redondeado es el 15 por ciento. -/
example : tipoEfectivoRedondeado (euros 3749990) (euros 25000000) = some 150000 := by decide
/-- [LIC 22.1] Un tercio del cien por cien: 33,3333 por ciento, sin más decimales que redondear. -/
example : tipoEfectivoRedondeado (euros 1000000) (euros 3000000) = some 333333 := by decide
example : tipoEfectivoRedondeado (euros 1000000) 0 = none := by decide

/-- [LIC 22.1] La truncatura del modelo no es el redondeo que manda el texto: el mismo cociente da
1499 puntos básicos truncado y 15,0000 por ciento redondeado. -/
theorem la_truncatura_no_es_el_redondeo_legal :
    tipoImpositivoEfectivo (euros 3749990) (euros 25000000) = some 1499 ∧
    tipoEfectivoRedondeado (euros 3749990) (euros 25000000) = some 150000 := by
  decide

/-- [LIC 22.1] Sin ganancias admisibles netas no hay tipo efectivo que calcular. -/
theorem sin_ganancias_netas_no_hay_tipo_efectivo (impuestos : Centimos) :
    tipoImpositivoEfectivo impuestos 0 = none := by
  unfold tipoImpositivoEfectivo
  rw [ite_eq_left (c := (0 : Centimos) = 0) rfl]

/-- [LIC 22.1] Si los impuestos cubiertos igualan las ganancias admisibles netas, el tipo efectivo es
del cien por cien. -/
theorem tipo_efectivo_de_la_totalidad (ganancias : Centimos) (h : 0 < ganancias) :
    tipoImpositivoEfectivo ganancias ganancias = some 10000 := by
  unfold tipoImpositivoEfectivo
  rw [ite_eq_right (c := ganancias = 0) (Nat.pos_iff_ne_zero.mp h)]
  rw [Nat.mul_div_right 10000 h]

/-- [LIC 23] [LIC 24.3] El tipo de gravamen es la diferencia positiva entre el tipo impositivo mínimo
y el tipo efectivo de la jurisdicción, expresado en puntos básicos. -/
def tipoDeGravamen (tipoEfectivoDeLaJurisdiccion : Option PuntosBasicos) : PuntosBasicos :=
  match tipoEfectivoDeLaJurisdiccion with
  | none => 0
  | some tipo => restarTruncado tipoImpositivoMinimo tipo

example : tipoDeGravamen (some 1000) = 500 := by decide
example : tipoDeGravamen (some 0) = 1500 := by decide
example : tipoDeGravamen (some 1500) = 0 := by decide
/-- [LIC 24.3] Un tipo efectivo superior al mínimo no genera tipo de gravamen negativo. -/
example : tipoDeGravamen (some 2000) = 0 := by decide
example : tipoDeGravamen none = 0 := by decide
/-- [LIC 22.1] [LIC 23] El caso límite del docstring del módulo: el tipo efectivo truncado en 1499
puntos básicos deja un punto básico de gravamen que el redondeo legal del 15 por ciento no deja. -/
theorem el_redondeo_legal_anula_el_gravamen_del_caso_limite :
    tipoDeGravamen (tipoImpositivoEfectivo (euros 3749990) (euros 25000000)) = 1 := by
  decide

/-- [LIC 23] El tipo de gravamen nunca supera el tipo impositivo mínimo. -/
theorem el_tipo_de_gravamen_no_supera_el_minimo (tipo : Option PuntosBasicos) :
    tipoDeGravamen tipo ≤ tipoImpositivoMinimo := by
  cases tipo with
  | none => decide
  | some t =>
    unfold tipoDeGravamen restarTruncado
    exact Nat.sub_le _ _

/-- [LIC 23] El tipo de gravamen de una jurisdicción con un tipo efectivo conocido es la diferencia
entre el 15 por ciento y ese tipo, truncada en cero. -/
theorem tipoDeGravamen_de_alguno (t : PuntosBasicos) :
    tipoDeGravamen (some t) = restarTruncado tipoImpositivoMinimo t := rfl

/-- [LIC 23] Solo hay tipo de gravamen positivo si el tipo efectivo queda por debajo del 15 por
ciento. -/
theorem tipo_de_gravamen_positivo_exige_tipo_bajo (t : PuntosBasicos)
    (h : 0 < tipoDeGravamen (some t)) : t < tipoImpositivoMinimo := by
  rw [tipoDeGravamen_de_alguno, restarTruncado] at h
  by_cases hc : tipoImpositivoMinimo ≤ t
  · rw [Nat.sub_eq_zero_of_le hc] at h
    exact absurd h (Nat.lt_irrefl 0)
  · exact Nat.lt_of_not_le hc

/-! ## Exclusión de rentas vinculadas a la sustancia económica (art. 14 y DT 2ª) -/

/-- [LIC DT2.1] Porcentaje de la exclusión de las nóminas del art. 14.3 para el período impositivo que
comienza en el año natural indicado. La tabla del precepto se indexa por el año natural del 31 de
diciembre a partir del cual comienza el período —la misma fecha de efectos de la [LIC DF22]—, de modo
que un período que empieza en 2024 toma la fila 2023 (10 por ciento) y uno que empieza en 2025 la fila
2024 (9,8 por ciento). Desde 2034 rige el 5 por ciento general, que es también el que resulta fuera de
la tabla: antes del ámbito temporal de la ley y después de 2033. -/
def porcentajeDeNominas (anioDeInicio : Nat) : PuntosBasicos :=
  match anioDeInicio with
  | 2024 => 1000
  | 2025 => 980
  | 2026 => 960
  | 2027 => 940
  | 2028 => 920
  | 2029 => 900
  | 2030 => 820
  | 2031 => 740
  | 2032 => 660
  | 2033 => 580
  | _ => 500

/-- [LIC DT2.2] Porcentaje de la exclusión de los activos materiales del art. 14.4 para el período
impositivo que comienza en el año natural indicado: la fila del año anterior de la tabla, y desde 2034
el 5 por ciento general. -/
def porcentajeDeActivosMateriales (anioDeInicio : Nat) : PuntosBasicos :=
  match anioDeInicio with
  | 2024 => 800
  | 2025 => 780
  | 2026 => 760
  | 2027 => 740
  | 2028 => 720
  | 2029 => 700
  | 2030 => 660
  | 2031 => 620
  | 2032 => 580
  | 2033 => 540
  | _ => 500

/-- [LIC 14.10] Retribuciones de los socios trabajadores y socios de trabajo de las sociedades
cooperativas que se computan como costes salariales admisibles. -/
structure RetribucionDeSocioTrabajador where
  /-- Anticipos laborales. -/
  anticiposLaborales : Centimos := 0
  /-- Cotizaciones a la seguridad social, incluidas las abonadas al régimen especial de trabajadores
  autónomos en representación de los socios. -/
  cotizacionesALaSeguridadSocial : Centimos := 0
  /-- Remuneración de las aportaciones al capital social. -/
  remuneracionDeLasAportacionesAlCapital : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIC 14.10] Costes salariales admisibles del socio trabajador: las tres retribuciones que el
apartado 10 enumera. -/
def costesSalarialesDelSocioTrabajador (r : RetribucionDeSocioTrabajador) : Centimos :=
  r.anticiposLaborales + r.cotizacionesALaSeguridadSocial + r.remuneracionDeLasAportacionesAlCapital

example : costesSalarialesDelSocioTrabajador
    { anticiposLaborales := euros 1000, cotizacionesALaSeguridadSocial := euros 300,
      remuneracionDeLasAportacionesAlCapital := euros 200 } = euros 1500 := by decide
/-- [LIC 14.10] Una cooperativa sin retribuciones de socios no computa costes salariales por ellos. -/
example : costesSalarialesDelSocioTrabajador {} = 0 := by decide

/-- [LIC 14.1] [LIC 14.3] [LIC 14.4] [LIC 14.6] Datos de sustancia económica de una entidad
constitutiva en una jurisdicción. -/
structure Sustancia where
  /-- [LIC 14.1.b] [LIC 14.3] Costes salariales admisibles de los trabajadores admisibles que no
  están capitalizados ni corresponden a rentas excluidas. -/
  costesSalariales : Centimos := 0
  /-- [LIC 14.1.c] [LIC 14.4] [LIC 14.5] Valor contable medio de los activos materiales admisibles,
  sin los destinados a la venta, al arrendamiento o a la inversión ni los usados para rentas
  excluidas. -/
  activosMateriales : Centimos := 0
  /-- Año natural en que comienza el período impositivo, que fija el porcentaje transitorio de la
  disposición transitoria segunda: le corresponde la fila del año anterior de la tabla de la
  [LIC DT2]. -/
  anioDeInicio : Nat := 2034
  /-- [LIC 14.9] La entidad es una entidad de inversión, cuya sustancia no entra en la exclusión de
  la jurisdicción. -/
  esEntidadDeInversion : Bool := false
  /-- [LIC 14.6] Proporción de los costes y activos del establecimiento permanente que se computa,
  una vez descontada la parte de rentas excluidas en la misma proporción. -/
  proporcionComputableDelEstablecimiento : PuntosBasicos := 10000
  deriving Repr, DecidableEq

/-- [LIC 14.3] Exclusión de las nóminas: el porcentaje transitorio sobre los costes salariales
admisibles. -/
def exclusionDeNominas (s : Sustancia) : Centimos :=
  aplicarPuntosBasicos s.costesSalariales (porcentajeDeNominas s.anioDeInicio)

/-- [LIC 14.4] Exclusión de los activos materiales: el porcentaje transitorio sobre su valor contable
medio. -/
def exclusionDeActivosMateriales (s : Sustancia) : Centimos :=
  aplicarPuntosBasicos s.activosMateriales (porcentajeDeActivosMateriales s.anioDeInicio)

/-- [LIC 14.6] Los costes y activos de un establecimiento permanente se computan en la proporción que
resulte una vez descontadas las rentas excluidas; no se computan además en la entidad principal. -/
def exclusionDelEstablecimientoPermanente (s : Sustancia) : Centimos :=
  aplicarPuntosBasicos (exclusionDeNominas s + exclusionDeActivosMateriales s)
    s.proporcionComputableDelEstablecimiento

/-- [LIC 14.2] [LIC 14.8] Exclusión de rentas vinculadas a la sustancia económica de una entidad: la
suma de la exclusión de las nóminas y de la de los activos materiales. -/
def exclusionDeLaEntidad (s : Sustancia) : Centimos :=
  exclusionDeNominas s + exclusionDeActivosMateriales s

/-- [LIC 14.2] La exclusión de la jurisdicción es la suma de las exclusiones de sus entidades
constitutivas, salvo que la entidad declarante opte por no aplicarla. -/
def exclusionDeLaJurisdiccion (entidades : List Sustancia) (optaPorNoAplicarla : Bool := false) :
    Centimos :=
  if optaPorNoAplicarla = true then 0
  else (entidades.filter (fun s => !s.esEntidadDeInversion)).foldr
    (fun s acc => exclusionDeLaEntidad s + acc) 0

/-- [LIC DT2.1] Sustancia de 10.000.000 € de nóminas y 20.000.000 € de activos para un período que
comienza en 2034, ya con los porcentajes generales del 5 por ciento. -/
def sustanciaGeneral : Sustancia :=
  { costesSalariales := euros 10000000, activosMateriales := euros 20000000, anioDeInicio := 2034 }

example : exclusionDeNominas { costesSalariales := euros 10000000, anioDeInicio := 2034 } =
    euros 500000 := by decide
/-- [LIC DT2.1] El último año transitorio es 2033: el 5,8 por ciento de la fila 2032. -/
example : exclusionDeNominas { costesSalariales := euros 10000000, anioDeInicio := 2033 } =
    euros 580000 := by decide
/-- [LIC DT2.2] Los 100.000.000 € de activos de 2033 excluyen el 5,4 por ciento: 5.400.000 €. -/
example : exclusionDeActivosMateriales { activosMateriales := euros 100000000, anioDeInicio := 2033 } =
    euros 5400000 := by decide
/-- [LIC DT2.1] Un período que empieza en 2025 toma la fila 2024: 9,8 por ciento de 10.000.000 €. -/
example : exclusionDeNominas { costesSalariales := euros 10000000, anioDeInicio := 2025 } =
    euros 980000 := by decide
/-- [LIC DT2.1] Un período que empieza en 2026 toma la fila 2025: 9,6 por ciento, la celda «9, 6». -/
example : exclusionDeNominas { costesSalariales := euros 10000000, anioDeInicio := 2026 } =
    euros 960000 := by decide
/-- [LIC DT2.1] Un período que empieza en 2024 toma la fila 2023: el 10 por ciento. -/
example : exclusionDeNominas { costesSalariales := euros 10000000, anioDeInicio := 2024 } =
    euros 1000000 := by decide
/-- [LIC DT2.1] Cinco millones de nóminas en 2034 excluyen 250.000 €: el 5 por ciento general. -/
example : exclusionDeNominas { costesSalariales := euros 5000000, anioDeInicio := 2034 } =
    euros 250000 := by decide
example : exclusionDeActivosMateriales { activosMateriales := euros 100000000, anioDeInicio := 2024 } =
    euros 8000000 := by decide
example : exclusionDeActivosMateriales { activosMateriales := euros 100000000, anioDeInicio := 2034 } =
    euros 5000000 := by decide
example : exclusionDeLaEntidad sustanciaGeneral = euros 1500000 := by decide
/-- [LIC 14.2] Dos entidades con 5.000.000 € y 3.000.000 € de nóminas excluyen 400.000 € en conjunto. -/
example : exclusionDeLaJurisdiccion [{ costesSalariales := euros 5000000, anioDeInicio := 2034 },
    { costesSalariales := euros 3000000, anioDeInicio := 2034 }] = euros 400000 := by decide
/-- [LIC 14.2] La opción de no aplicar la exclusión la deja en cero. -/
example : exclusionDeLaJurisdiccion [{ costesSalariales := euros 5000000 }] true = 0 := by decide
/-- [LIC 14.9] La sustancia de las entidades de inversión no entra en la exclusión. -/
example : exclusionDeLaJurisdiccion [{ costesSalariales := euros 5000000, esEntidadDeInversion := true }] =
    0 := by decide
/-- [LIC 14.6] Un establecimiento permanente computable al 50 por ciento excluye la mitad. -/
example : exclusionDelEstablecimientoPermanente
    { costesSalariales := euros 10000000, anioDeInicio := 2034,
      proporcionComputableDelEstablecimiento := 5000 } = euros 250000 := by decide

theorem exclusionDeLaJurisdiccion_vacia : exclusionDeLaJurisdiccion [] = 0 := by
  decide

/-- [LIC 14.9] La sustancia de una entidad de inversión no se tiene en cuenta al calcular la
exclusión de la jurisdicción. -/
theorem la_sustancia_de_la_entidad_de_inversion_no_computa (s : Sustancia)
    (h : s.esEntidadDeInversion = true) : exclusionDeLaJurisdiccion [s] = 0 := by
  simp [exclusionDeLaJurisdiccion, h]

/-- [LIC 14.2] Ejercitada la opción de no aplicar la exclusión, el importe es nulo cualquiera que sea
la sustancia de las entidades. -/
theorem la_opcion_de_no_aplicar_la_exclusion_la_anula (entidades : List Sustancia) :
    exclusionDeLaJurisdiccion entidades true = 0 := by
  unfold exclusionDeLaJurisdiccion
  rw [ite_eq_left (c := (true : Bool) = true) rfl]

/-- [LIC DT2.1] La tabla transitoria de las nóminas no baja nunca del 5 por ciento. -/
theorem la_tabla_de_nominas_nunca_baja_del_cinco (anio : Nat) : 500 ≤ porcentajeDeNominas anio := by
  unfold porcentajeDeNominas
  split <;> decide

/-- [LIC DT2.2] La tabla transitoria de los activos materiales no baja nunca del 5 por ciento. -/
theorem la_tabla_de_activos_nunca_baja_del_cinco (anio : Nat) :
    500 ≤ porcentajeDeActivosMateriales anio := by
  unfold porcentajeDeActivosMateriales
  split <;> decide

/-- [LIC DT2.1] [LIC DF22] El primer período impositivo al que la ley alcanza —el que se inicia a
partir del 31 de diciembre de 2023— toma la primera fila de la tabla, el 10 y el 8 por ciento. -/
theorem el_primer_periodo_de_aplicacion_lleva_el_diez_por_ciento :
    porcentajeDeNominas 2024 = 1000 ∧ porcentajeDeActivosMateriales 2024 = 800 := by
  decide

/-- [LIC DT2.1] [LIC DT2.2] El último período con porcentajes transitorios es el que empieza en 2033,
que toma la fila 2032: el 5,8 y el 5,4 por ciento. -/
theorem el_ultimo_periodo_transitorio_es_2033 :
    porcentajeDeNominas 2033 = 580 ∧ porcentajeDeActivosMateriales 2033 = 540 := by
  decide

/-- [LIC DT2.1] [LIC DT2.2] Desde los períodos que comienzan en 2034 rige el porcentaje general del
art. 14: el 5 por ciento. -/
theorem desde_2034_rige_el_cinco_por_ciento :
    porcentajeDeNominas 2034 = 500 ∧ porcentajeDeActivosMateriales 2034 = 500 := by
  decide

/-- [LIC 14.5] El valor contable de los activos materiales admisibles es la media entre el valor neto
contable al inicio y al final del período impositivo. -/
theorem el_valor_de_los_activos_es_la_media (inicial final : Centimos) :
    valorNetoContableDeLosActivosMateriales inicial final = (inicial + final) / 2 := rfl

/-! ## Base imponible (art. 15) -/

/-- [LIC 15.1] La base imponible de una jurisdicción con nivel impositivo bajo es el importe positivo
que resulta de minorar las ganancias admisibles netas en la exclusión de rentas vinculada a la
sustancia económica. -/
def baseImponibleDeLaJurisdiccion (gananciasAdmisiblesNetas : Centimos) (entidades : List Sustancia)
    (optaPorNoAplicarLaExclusion : Bool := false) : Centimos :=
  restarTruncado gananciasAdmisiblesNetas
    (exclusionDeLaJurisdiccion entidades optaPorNoAplicarLaExclusion)

example : baseImponibleDeLaJurisdiccion (euros 10000000) [sustanciaGeneral] = euros 8500000 := by decide
/-- [LIC 15.1] Si la exclusión supera las ganancias, la base es cero: nunca es negativa. -/
example : baseImponibleDeLaJurisdiccion (euros 100000)
    [{ costesSalariales := euros 10000000, anioDeInicio := 2033 }] = 0 := by decide
/-- [LIC 15.1] Sin exclusión, la base es la ganancia admisible neta. -/
example : baseImponibleDeLaJurisdiccion (euros 1000000) [] = euros 1000000 := by decide

/-- [LIC 15.1] La base imponible nunca supera las ganancias admisibles netas. -/
theorem la_base_no_supera_las_ganancias (ganancias : Centimos) (entidades : List Sustancia)
    (opta : Bool) :
    baseImponibleDeLaJurisdiccion ganancias entidades opta ≤ ganancias :=
  Nat.sub_le _ _

/-- [LIC 15.2] [LIC 24.5] Parte proporcional de un importe según las ganancias admisibles: la del
contribuyente respecto de las ganancias admisibles agregadas. -/
def parteProporcional (importe : Centimos) (gananciaDeLaParte gananciaAgregada : Centimos) : Centimos :=
  if gananciaAgregada = 0 then 0 else importe * gananciaDeLaParte / gananciaAgregada

example : parteProporcional (euros 1000) (euros 250) (euros 1000) = euros 250 := by decide
example : parteProporcional (euros 1000) (euros 400) (euros 800) = euros 500 := by decide
/-- [LIC 15.2] Sin ganancias agregadas no hay parte que atribuir. -/
example : parteProporcional (euros 1000) (euros 400) 0 = 0 := by decide

/-- [LIC 15.2] Si la entidad tiene todas las ganancias agregadas, se le atribuye el importe entero. -/
theorem la_parte_total_es_el_importe_entero (importe : Centimos) (ganancia : Centimos)
    (h : 0 < ganancia) : parteProporcional importe ganancia ganancia = importe := by
  unfold parteProporcional
  rw [ite_eq_right (c := ganancia = 0) (Nat.pos_iff_ne_zero.mp h), Nat.mul_comm importe ganancia]
  exact Nat.mul_div_right importe h

/-- [LIC 15.3] La base imponible de los contribuyentes del secundario es la cuantía que se les atribuye
dividida entre el tipo de gravamen de la jurisdicción con nivel impositivo bajo. -/
def baseImponibleDelSecundario (cuantiaAtribuida : Centimos)
    (tipoDeGravamenDeLaJurisdiccion : PuntosBasicos) : Centimos :=
  if tipoDeGravamenDeLaJurisdiccion = 0 then 0
  else cuantiaAtribuida * 10000 / tipoDeGravamenDeLaJurisdiccion

example : baseImponibleDelSecundario (euros 500000) 500 = euros 10000000 := by decide
example : baseImponibleDelSecundario (euros 500000) 0 = 0 := by decide

/-! ## Cuota del impuesto (arts. 24 y 25) -/

/-- [LIC 23] [LIC 24.4] Impuesto complementario de una jurisdicción: el tipo de gravamen aplicado a la
base imponible, incrementado en el impuesto complementario adicional y minorado en el impuesto
complementario nacional admisible exigido en otras jurisdicciones, con el resultado truncado en cero
porque el precepto pide «el importe positivo, en su caso». -/
def impuestoComplementarioDeLaJurisdiccion (base : Centimos) (tipo : PuntosBasicos)
    (adicional : Centimos := 0) (nacionalAdmisibleDeOtrasJurisdicciones : Centimos := 0) : Centimos :=
  restarTruncado (aplicarPuntosBasicos base tipo + adicional) nacionalAdmisibleDeOtrasJurisdicciones

example : impuestoComplementarioDeLaJurisdiccion (euros 8500000) 500 = euros 425000 := by decide
/-- [LIC 24.4] El impuesto complementario adicional se suma al de la jurisdicción. -/
example : impuestoComplementarioDeLaJurisdiccion (euros 8500000) 500 (euros 100000) =
    euros 525000 := by decide
/-- [LIC 24.4] El impuesto nacional admisible exigido fuera minora el importe. -/
example : impuestoComplementarioDeLaJurisdiccion (euros 8500000) 500 (euros 100000) (euros 25000) =
    euros 500000 := by decide
/-- [LIC 24.4] Si lo minorado supera el importe, el impuesto queda en cero. -/
example : impuestoComplementarioDeLaJurisdiccion (euros 1000) 500 0 (euros 100000) = 0 := by decide
/-- [LIC 24.4] Con tipo de gravamen nulo no hay impuesto de la jurisdicción. -/
example : impuestoComplementarioDeLaJurisdiccion (euros 8500000) 0 = 0 := by decide

/-- [LIC 24.4] Sin impuesto nacional admisible ajeno, el impuesto de la jurisdicción es exactamente
el tipo aplicado a la base más el adicional. -/
theorem impuesto_sin_nacional_ajeno (base : Centimos) (tipo : PuntosBasicos) (adicional : Centimos) :
    impuestoComplementarioDeLaJurisdiccion base tipo adicional 0 =
      aplicarPuntosBasicos base tipo + adicional := by
  unfold impuestoComplementarioDeLaJurisdiccion restarTruncado
  exact Nat.sub_zero _

/-- [LIC 24.4] El impuesto de la jurisdicción no supera la suma del tipo aplicado a la base y el
impuesto complementario adicional. -/
theorem el_impuesto_no_supera_la_suma (base : Centimos) (tipo : PuntosBasicos) (adicional nacionalAjena :
    Centimos) : impuestoComplementarioDeLaJurisdiccion base tipo adicional nacionalAjena ≤
      aplicarPuntosBasicos base tipo + adicional :=
  Nat.sub_le _ _

/-- [LIC 24.5] El impuesto complementario de una entidad es el de la jurisdicción multiplicado por la
proporción entre sus ganancias admisibles y las ganancias admisibles agregadas. -/
def impuestoComplementarioDeLaEntidad (impuestoDeLaJurisdiccion gananciasDeLaEntidad
    gananciasAgregadas : Centimos) : Centimos :=
  parteProporcional impuestoDeLaJurisdiccion gananciasDeLaEntidad gananciasAgregadas

example : impuestoComplementarioDeLaEntidad (euros 425000) (euros 2000000) (euros 8500000) =
    euros 100000 := by decide
/-- [LIC 24.7] Cada entidad sin residencia se calcula de forma individual: con todas las ganancias, se
le atribuye el impuesto entero. -/
example : impuestoComplementarioDeLaEntidad (euros 425000) (euros 8500000) (euros 8500000) =
    euros 425000 := by decide

/-- [LIC 24.5] [LIC 24.7] Una entidad sin ganancias admisibles no soporta cuota. -/
theorem sin_ganancias_no_hay_cuota_de_la_entidad (impuesto agregadas : Centimos) :
    impuestoComplementarioDeLaEntidad impuesto 0 agregadas = 0 := by
  unfold impuestoComplementarioDeLaEntidad parteProporcional
  split
  · rfl
  · simp

/-- [LIC 24.1] La cuota del Impuesto Complementario de una entidad radicada en territorio español es
la suma de la cuota del nacional, la del primario y la del secundario. -/
def cuotaDelImpuestoComplementario (nacional primario secundario : Centimos) : Centimos :=
  nacional + primario + secundario

example : cuotaDelImpuestoComplementario (euros 100) (euros 200) (euros 300) = euros 600 := by decide
/-- [LIC 24.1] Sin las tres modalidades no hay cuota. -/
example : cuotaDelImpuestoComplementario 0 0 0 = 0 := by decide

/-- [LIC 24.1] La cuota agrupa las tres modalidades. -/
theorem la_cuota_suma_las_tres_modalidades (nacional primario secundario : Centimos) :
    cuotaDelImpuestoComplementario nacional primario secundario =
      nacional + (primario + secundario) := by
  unfold cuotaDelImpuestoComplementario
  exact Nat.add_assoc nacional primario secundario

/-- [LIC 24.2] Los contribuyentes del nacional y del primario calculan el impuesto complementario de
una jurisdicción cuando su tipo efectivo es inferior al tipo mínimo. -/
def CalculaElImpuestoDeLaJurisdiccion (tipoEfectivo : Option PuntosBasicos) : Prop :=
  match tipoEfectivo with
  | none => False
  | some t => t < tipoImpositivoMinimo

instance (tipoEfectivo : Option PuntosBasicos) :
    Decidable (CalculaElImpuestoDeLaJurisdiccion tipoEfectivo) := by
  cases tipoEfectivo with
  | none => exact isFalse (fun h => h)
  | some t => exact inferInstanceAs (Decidable (_ < _))

example : CalculaElImpuestoDeLaJurisdiccion (some 1400) := by decide
example : ¬ CalculaElImpuestoDeLaJurisdiccion (some 1500) := by decide
example : ¬ CalculaElImpuestoDeLaJurisdiccion none := by decide

/-- [LIC 24.2] Un tipo efectivo igual o superior al mínimo no obliga a calcular impuesto de la
jurisdicción. -/
theorem tipo_efectivo_alto_no_genera_calculo (t : PuntosBasicos) (h : tipoImpositivoMinimo ≤ t) :
    ¬ CalculaElImpuestoDeLaJurisdiccion (some t) :=
  Nat.not_lt_of_le h

/-- [LIC 24.9] Fecha a la que se aplica el tipo de cambio. -/
inductive FechaDelTipoDeCambio where
  /-- El último día del plazo del art. 50 para el pago en período voluntario. -/
  | ultimoDiaDelPlazoDelArt50
  /-- La fecha de pago, si es anterior. -/
  | fechaDePagoSiEsAnterior
  deriving Repr, DecidableEq

/-- [LIC 24.9] Se usa el tipo de cambio del último día del plazo de pago en período voluntario o el de
la fecha de pago si esta fuera anterior. -/
def fechaDelTipoDeCambio (pagaAntesDeTerminarElPlazo : Bool) : FechaDelTipoDeCambio :=
  if pagaAntesDeTerminarElPlazo = true then .fechaDePagoSiEsAnterior else .ultimoDiaDelPlazoDelArt50

example : fechaDelTipoDeCambio true = .fechaDePagoSiEsAnterior := by decide
example : fechaDelTipoDeCambio false = .ultimoDiaDelPlazoDelArt50 := by decide

/-- [LIC 24.6] Cuando el impuesto se recalcula y no hay ganancias admisibles netas, el adicional se
atribuye a cada entidad con la fórmula del apartado 5, tomando las ganancias de los períodos
afectados por el nuevo cálculo. -/
def atribucionDelAdicionalSinGananciasNetas (adicional : Centimos) (gananciasDeLaEntidad
    gananciasAgregadasDelPeriodoAfectado : Centimos) : Centimos :=
  parteProporcional adicional gananciasDeLaEntidad gananciasAgregadasDelPeriodoAfectado

example : atribucionDelAdicionalSinGananciasNetas (euros 100000) (euros 300) (euros 1000) = euros 30000 := by
  decide

/-- [LIC 24.8] La cuota del territorio español es el impuesto de la jurisdicción española —nacional o
primario— más el impuesto complementario secundario atribuido a España. -/
def cuotaDelTerritorioEspanol (impuestoDeLaJurisdiccionEspanola secundarioAtribuidoAEspana : Centimos) :
    Centimos :=
  impuestoDeLaJurisdiccionEspanola + secundarioAtribuidoAEspana

example : cuotaDelTerritorioEspanol (euros 425000) (euros 75000) = euros 500000 := by decide

/-- [LIC 25.1] El impuesto complementario nacional se determina con la regla del art. 24 tomando
«jurisdicción» como territorio español. -/
def impuestoComplementarioNacional (baseEnEspana : Centimos) (tipoEfectivoEnEspana : Option PuntosBasicos)
    (adicional : Centimos := 0) (nacionalAdmisibleDeOtrasJurisdicciones : Centimos := 0) : Centimos :=
  impuestoComplementarioDeLaJurisdiccion baseEnEspana (tipoDeGravamen tipoEfectivoEnEspana) adicional
    nacionalAdmisibleDeOtrasJurisdicciones

/-- [LIC 25.1] Cálculo completo del impuesto complementario nacional del territorio español: base del
art. 15 con la exclusión de sustancia ya descontada y tipo efectivo del art. 22. -/
def impuestoComplementarioNacionalCompleto (gananciasAdmisiblesNetas : Centimos)
    (entidades : List Sustancia) (impuestosCubiertosAjustados : Centimos) : Centimos :=
  impuestoComplementarioNacional
    (baseImponibleDeLaJurisdiccion gananciasAdmisiblesNetas entidades)
    (tipoImpositivoEfectivo impuestosCubiertosAjustados gananciasAdmisiblesNetas)

example : impuestoComplementarioNacional (euros 8500000) (some 1000) = euros 425000 := by decide
/-- [LIC 25.1] Con un tipo efectivo del 15 por ciento no hay impuesto nacional que liquidar. -/
example : impuestoComplementarioNacional (euros 8500000) (some 1500) = 0 := by decide
/-- [LIC 25.1] Cálculo completo: 10 millones de ganancias, 1,5 millones de exclusión y 1 millón de
impuestos cubiertos dan un tipo efectivo del 10 por ciento y 425.000 € de impuesto nacional. -/
example : impuestoComplementarioNacionalCompleto (euros 10000000) [sustanciaGeneral] (euros 1000000) =
    euros 425000 := by decide

/-- [LIC 25.1] Sin base imponible no hay impuesto nacional que liquidar, sea cual sea el tipo
efectivo. -/
theorem sin_base_no_hay_impuesto_nacional (tipo : Option PuntosBasicos) :
    impuestoComplementarioNacional 0 tipo = 0 := by
  unfold impuestoComplementarioNacional impuestoComplementarioDeLaJurisdiccion restarTruncado
    aplicarPuntosBasicos
  simp

/-- [LIC 25.4] El impuesto complementario nacional que corresponde a las entidades o mecanismos de
titulización lo satisfacen las restantes entidades con ganancias admisibles del período, salvo que no
exista ninguna otra. -/
def impuestoDeLasTitulizaciones (cuotaDeLasTitulizaciones : Centimos)
    (hayOtrasEntidadesConGanancias : Bool) : Centimos :=
  if hayOtrasEntidadesConGanancias = true then 0 else cuotaDeLasTitulizaciones

example : impuestoDeLasTitulizaciones (euros 1000) true = 0 := by decide
example : impuestoDeLasTitulizaciones (euros 1000) false = euros 1000 := by decide

/-! ## Impuesto complementario primario (arts. 26 y 27) -/

/-- [LIC 26.2] Proporción atribuible a la entidad matriz, en puntos básicos: las ganancias admisibles
de la entidad de bajo nivel minoradas en las imputables a otros titulares, sobre las ganancias
admisibles de la entidad. -/
def proporcionAtribuibleALaMatriz (gananciasDeLaEntidad gananciasDeOtrosTitulares : Centimos) :
    PuntosBasicos :=
  if gananciasDeLaEntidad = 0 then 0
  else restarTruncado gananciasDeLaEntidad gananciasDeOtrosTitulares * 10000 / gananciasDeLaEntidad

/-- [LIC 26.1] El impuesto complementario primario de una entidad constitutiva de bajo nivel es el
impuesto de esa entidad en la proporción que corresponda a la entidad matriz. -/
def impuestoComplementarioPrimarioDeLaEntidad (impuestoDeLaEntidadConstitutiva : Centimos)
    (gananciasDeLaEntidad gananciasDeOtrosTitulares : Centimos) : Centimos :=
  aplicarPuntosBasicos impuestoDeLaEntidadConstitutiva
    (proporcionAtribuibleALaMatriz gananciasDeLaEntidad gananciasDeOtrosTitulares)

example : proporcionAtribuibleALaMatriz (euros 1000000) (euros 400000) = 6000 := by decide
/-- [LIC 26.2] Sin otros titulares, la proporción es el cien por cien. -/
example : proporcionAtribuibleALaMatriz (euros 1000000) 0 = 10000 := by decide
example : proporcionAtribuibleALaMatriz 0 (euros 1000000) = 0 := by decide
example : impuestoComplementarioPrimarioDeLaEntidad (euros 100000) (euros 1000000) (euros 400000) =
    euros 60000 := by decide

/-- [LIC 26.2] Si no hay otros titulares, el impuesto primario atribuible es el impuesto entero de la
entidad de bajo nivel. -/
theorem primario_de_la_totalidad (impuesto : Centimos) (ganancias : Centimos) (h : 0 < ganancias) :
    impuestoComplementarioPrimarioDeLaEntidad impuesto ganancias 0 = impuesto := by
  unfold impuestoComplementarioPrimarioDeLaEntidad proporcionAtribuibleALaMatriz restarTruncado
  rw [ite_eq_right (c := ganancias = 0) (Nat.pos_iff_ne_zero.mp h)]
  rw [Nat.sub_zero, Nat.mul_div_right 10000 h]
  unfold aplicarPuntosBasicos
  rw [Nat.mul_comm impuesto 10000]
  exact Nat.mul_div_right impuesto (by decide : 0 < 10000)

/-- [LIC 27] Norma de compensación: el impuesto primario del contribuyente se reduce en la parte del
impuesto que deba atribuirse a la entidad matriz intermedia o parcialmente participada sujeta a una
regla de inclusión de rentas admisible. -/
def primarioTrasCompensacion (primarioDeudor parteAtribuibleALaIntermedia : Centimos) : Centimos :=
  restarTruncado primarioDeudor parteAtribuibleALaIntermedia

example : primarioTrasCompensacion (euros 100000) (euros 40000) = euros 60000 := by decide
example : primarioTrasCompensacion (euros 100000) (euros 150000) = 0 := by decide

/-- [LIC 27] La compensación no puede hacer negativo el impuesto primario. -/
theorem la_compensacion_no_es_negativa (deudor parte : Centimos) :
    primarioTrasCompensacion deudor parte ≤ deudor :=
  Nat.sub_le _ _

/-! ## Impuesto complementario secundario (arts. 28 y 29 y DT 6ª) -/

/-- [LIC 29.2] Importe total del impuesto complementario secundario: la suma de los impuestos
calculados para cada entidad constitutiva de las jurisdicciones con nivel impositivo bajo. -/
def importeTotalDelSecundario (impuestosDeLasEntidadesDeBajoNivel : List Centimos) : Centimos :=
  impuestosDeLasEntidadesDeBajoNivel.foldr (fun x acc => x + acc) 0

example : importeTotalDelSecundario [euros 100, euros 250] = euros 350 := by decide

/-- [LIC 29.4] El impuesto secundario de una entidad de bajo nivel se reduce en la parte atribuible a
la matriz última que ya se grava con una regla de inclusión de rentas admisible. -/
def secundarioTrasReduccion (secundario parteGravadaConReglaAdmisible : Centimos) : Centimos :=
  restarTruncado secundario parteGravadaConReglaAdmisible

example : secundarioTrasReduccion (euros 100000) (euros 30000) = euros 70000 := by decide
example : secundarioTrasReduccion (euros 100000) (euros 130000) = 0 := by decide

/-- [LIC 29.4] La reducción no puede hacer negativo el impuesto secundario. -/
theorem la_reduccion_del_secundario_no_es_negativa (secundario parte : Centimos) :
    secundarioTrasReduccion secundario parte ≤ secundario :=
  Nat.sub_le _ _

/-- [LIC 29.5] Cociente en puntos básicos de uno de los dos factores del reparto: trabajadores o
activos materiales de la jurisdicción sobre los de todas las jurisdicciones con la regla. -/
def cocienteEnPuntosBasicos (parte total : Nat) : PuntosBasicos :=
  if total = 0 then 0 else parte * 10000 / total

/-- [LIC 29.5] Porcentaje de la regla de beneficios insuficientemente gravados que corresponde a
territorio español: el 50 por ciento del cociente de trabajadores más el 50 por ciento del cociente
de activos materiales. -/
def porcentajeDeBeneficiosInsuficientementeGravados (trabajadoresEnEspana trabajadoresTotales
    activosEnEspana activosTotales : Nat) : PuntosBasicos :=
  (cocienteEnPuntosBasicos trabajadoresEnEspana trabajadoresTotales +
      cocienteEnPuntosBasicos activosEnEspana activosTotales) / 2

/-- [LIC 29.1] El impuesto complementario secundario atribuido a territorio español es el importe total
multiplicado por el porcentaje del apartado 5. -/
def impuestoSecundarioAtribuidoAEspana (importeTotal : Centimos) (trabajadoresEnEspana trabajadoresTotales
    activosEnEspana activosTotales : Nat) : Centimos :=
  aplicarPuntosBasicos importeTotal
    (porcentajeDeBeneficiosInsuficientementeGravados trabajadoresEnEspana trabajadoresTotales
      activosEnEspana activosTotales)

/-- [LIC 29.10] El importe atribuido a territorio español se reparte entre las entidades constitutivas
con la misma fórmula del apartado 5, con el numerador referido a cada entidad. -/
def secundarioDeLaEntidad (importeAtribuidoAEspana : Centimos) (trabajadoresDeLaEntidad
    trabajadoresDeLasEntidades activosDeLaEntidad activosDeLasEntidades : Nat) : Centimos :=
  aplicarPuntosBasicos importeAtribuidoAEspana
    (porcentajeDeBeneficiosInsuficientementeGravados trabajadoresDeLaEntidad trabajadoresDeLasEntidades
      activosDeLaEntidad activosDeLasEntidades)

example : porcentajeDeBeneficiosInsuficientementeGravados 500 1000 200 400 = 5000 := by decide
example : porcentajeDeBeneficiosInsuficientementeGravados 0 1000 0 400 = 0 := by decide
/-- [LIC 29.5] Con toda la plantilla y todos los activos en España, el porcentaje es el cien por
cien. -/
example : porcentajeDeBeneficiosInsuficientementeGravados 1000 1000 400 400 = 10000 := by decide
/-- [LIC 29.5] La fórmula reparte por mitades: la mitad por trabajadores y la mitad por activos. -/
example : porcentajeDeBeneficiosInsuficientementeGravados 1000 1000 0 400 = 5000 := by decide
example : impuestoSecundarioAtribuidoAEspana (euros 1000000) 500 1000 200 400 = euros 500000 := by decide
example : impuestoSecundarioAtribuidoAEspana (euros 1000000) 1000 1000 400 400 = euros 1000000 := by decide
example : secundarioDeLaEntidad (euros 500000) 250 1000 200 400 = euros 187500 := by decide

/-- [LIC 29.5] Sin trabajadores ni activos en España no hay porcentaje ni impuesto atribuible. -/
theorem sin_presencia_en_espana_no_hay_porcentaje (trabajadoresTotales activosTotales : Nat) :
    porcentajeDeBeneficiosInsuficientementeGravados 0 trabajadoresTotales 0 activosTotales = 0 := by
  unfold porcentajeDeBeneficiosInsuficientementeGravados cocienteEnPuntosBasicos
  by_cases h1 : trabajadoresTotales = 0 <;> by_cases h2 : activosTotales = 0 <;> simp [h1, h2]

/-- [LIC 29.5] Con toda la plantilla y todos los activos en España el porcentaje es el cien por cien,
de modo que se atribuye el importe total del secundario. -/
theorem todo_en_espana_atribuye_el_importe_total (trabajadores activos : Nat)
    (h1 : 0 < trabajadores) (h2 : 0 < activos) :
    porcentajeDeBeneficiosInsuficientementeGravados trabajadores trabajadores activos activos = 10000 := by
  unfold porcentajeDeBeneficiosInsuficientementeGravados cocienteEnPuntosBasicos
  rw [ite_eq_right (c := trabajadores = 0) (Nat.pos_iff_ne_zero.mp h1)]
  rw [ite_eq_right (c := activos = 0) (Nat.pos_iff_ne_zero.mp h2)]
  rw [Nat.mul_div_right 10000 h1, Nat.mul_div_right 10000 h2]

/-- [LIC 29.6] Plantilla de una entidad constitutiva: trabajadores a jornada completa, a jornada
parcial y contratistas independientes que participan en las actividades ordinarias. -/
structure Plantilla where
  /-- Trabajadores a jornada completa. -/
  aJornadaCompleta : Nat := 0
  /-- Trabajadores a jornada parcial. -/
  aJornadaParcial : Nat := 0
  /-- Contratistas independientes que participan en las actividades ordinarias de funcionamiento. -/
  contratistasIndependientes : Nat := 0
  deriving Repr, DecidableEq

/-- [LIC 29.6] Número de trabajadores en puestos equivalentes a jornada completa, incluidos los
contratistas independientes. -/
def Plantilla.equivalentesAJornadaCompleta (p : Plantilla) : Nat :=
  p.aJornadaCompleta + p.aJornadaParcial + p.contratistasIndependientes

example : Plantilla.equivalentesAJornadaCompleta
    { aJornadaCompleta := 100, aJornadaParcial := 40, contratistasIndependientes := 10 } = 150 := by decide
/-- [LIC 29.6] Una plantilla sin contratistas no computa ninguno. -/
example : Plantilla.equivalentesAJornadaCompleta { aJornadaCompleta := 100 } = 100 := by decide

/-- [LIC 29.7] Trabajadores y activos que entran en la fórmula de reparto: los de las entidades de
inversión y los de las entidades transparentes no atribuidas a un establecimiento permanente quedan
fuera. -/
def computaEnLaFormulaDelSecundario (esEntidadDeInversion esEntidadTransparenteNoAtribuida : Bool) :
    Bool :=
  !(esEntidadDeInversion || esEntidadTransparenteNoAtribuida)

example : computaEnLaFormulaDelSecundario false false = true := by decide
/-- [LIC 29.7] La entidad de inversión no computa en la fórmula. -/
example : computaEnLaFormulaDelSecundario true false = false := by decide

/-- [LIC 29.7] La entidad de inversión queda siempre fuera de la fórmula de reparto. -/
theorem las_entidades_de_inversion_no_computan_en_la_formula
    (esEntidadTransparenteNoAtribuida : Bool) :
    computaEnLaFormulaDelSecundario true esEntidadTransparenteNoAtribuida = false := by
  cases esEntidadTransparenteNoAtribuida <;> decide

/-- [LIC DT6] No exigibilidad temporal del secundario respecto de la jurisdicción de la matriz última
para los períodos de duración no superior a doce meses que se inicien antes de 2026 y finalicen antes
de 2027, siempre que la matriz haya tributado a un tipo nominal de, al menos, el 20 por ciento. -/
def SecundarioNoExigible (mesesDelPeriodo anioDeInicio anioDeFin : Nat)
    (tipoNominalDeLaMatriz : PuntosBasicos) : Prop :=
  mesesDelPeriodo ≤ 12 ∧ anioDeInicio < 2026 ∧ anioDeFin < 2027 ∧ 2000 ≤ tipoNominalDeLaMatriz

instance (meses anioInicio anioFin : Nat) (tipoNominal : PuntosBasicos) :
    Decidable (SecundarioNoExigible meses anioInicio anioFin tipoNominal) := by
  unfold SecundarioNoExigible
  infer_instance

example : SecundarioNoExigible 12 2025 2025 2000 := by decide
/-- [LIC DT6] Un tipo nominal del 19 por ciento deja el secundario exigible. -/
example : ¬ SecundarioNoExigible 12 2025 2025 1900 := by decide
/-- [LIC DT6] Un período de trece meses deja el secundario exigible. -/
example : ¬ SecundarioNoExigible 13 2025 2025 2000 := by decide
/-- [LIC DT6] Un período iniciado en 2026 deja el secundario exigible. -/
example : ¬ SecundarioNoExigible 12 2026 2026 2000 := by decide
/-- [LIC DT6] Un período que termina en 2027 deja el secundario exigible. -/
example : ¬ SecundarioNoExigible 12 2025 2027 2000 := by decide

/-- [LIC DT6] La no exigibilidad temporal del secundario exige tipo nominal de la matriz de al menos
el 20 por ciento. -/
theorem el_secundario_solo_cede_con_tipo_nominal_del_veinte (meses anioInicio anioFin : Nat)
    (tipoNominal : PuntosBasicos) (h : SecundarioNoExigible meses anioInicio anioFin tipoNominal) :
    2000 ≤ tipoNominal :=
  h.2.2.2

/-- [LIC DT6] La no exigibilidad temporal del secundario exige un período que se inicie antes de
2026. -/
theorem el_periodo_ha_de_iniciarse_antes_de_2026 (meses anioInicio anioFin : Nat)
    (tipoNominal : PuntosBasicos) (h : SecundarioNoExigible meses anioInicio anioFin tipoNominal) :
    anioInicio < 2026 :=
  h.2.1

/-! ## Período impositivo y devengo (arts. 31 y 32) -/

/-- [LIC 31] El período impositivo coincide con el ejercicio económico de la entidad matriz última y,
si esta no formula estados financieros consolidados, con el año natural. -/
def mesesDelPeriodoImpositivo (laMatrizUltimaFormulaConsolidados : Bool) (mesesDelEjercicioEconomico :
    Nat) : Nat :=
  if laMatrizUltimaFormulaConsolidados = true then mesesDelEjercicioEconomico else 12

example : mesesDelPeriodoImpositivo true 18 = 18 := by decide
/-- [LIC 31] Sin estados consolidados, el período es el año natural. -/
example : mesesDelPeriodoImpositivo false 18 = 12 := by decide

/-- [LIC 32] El impuesto se devenga el último día del período impositivo. -/
def DevengoEsElUltimoDiaDelPeriodo : Bool := true

example : DevengoEsElUltimoDiaDelPeriodo = true := by decide

/-! ## Exclusión *de minimis* (art. 33) -/

/-- [LIC 33.1.a] Umbral de ingresos admisibles medios: 10 millones de euros. -/
def umbralDeIngresosDeMinimis : Centimos := euros 10000000

/-- [LIC 33.1.b] Umbral de ganancias o pérdidas admisibles medias: 1 millón de euros. -/
def umbralDeGananciasDeMinimis : Centimos := euros 1000000

/-- Suma de una lista de importes. -/
def suma (importes : List Centimos) : Centimos :=
  importes.foldr (fun x acc => x + acc) 0

/-- [LIC 33.3] Los ingresos admisibles de las entidades de una jurisdicción son la suma de sus
ingresos netos, con los ajustes de los arts. 9 a 13 de la ley. -/
def ingresosAdmisiblesDeLaJurisdiccion (ingresosDeLasEntidades : List Centimos) : Centimos :=
  suma ingresosDeLasEntidades

example : ingresosAdmisiblesDeLaJurisdiccion [euros 300, euros 500] = euros 800 := by decide

/-- [LIC 33.2] Media de una magnitud sobre los períodos computables, excluyendo del denominador los
períodos en los que no hubo ninguna entidad con ingresos o pérdidas admisibles en la jurisdicción. -/
def mediaDeMinimis (periodos : List (Option Centimos)) : Centimos :=
  let computables := periodos.filterMap (fun x => x)
  match computables with
  | [] => 0
  | _ => suma computables / computables.length

/-- [LIC 33.1] [LIC 33.2] [LIC 33.4] La exclusión *de minimis* exige que la media de los ingresos
admisibles de las entidades de la jurisdicción quede por debajo de 10 millones de euros y que la media
de sus ganancias o pérdidas admisibles —las del art. 22.3— dé lugar a un beneficio o una pérdida
inferior a 1 millón, todo ello sobre el período en curso y los dos anteriores. -/
def ExclusionDeMinimis (ingresosMedios : Centimos) (gananciasMedias : Int) (c : Criterios := {}) : Prop :=
  ingresosMedios < umbralDeIngresosDeMinimis ∧
    (if c.deMinimisPorValorAbsoluto = true then
        gananciasMedias.natAbs < (umbralDeGananciasDeMinimis : Int)
     else gananciasMedias < (umbralDeGananciasDeMinimis : Int))

instance (ingresosMedios : Centimos) (gananciasMedias : Int) (c : Criterios) :
    Decidable (ExclusionDeMinimis ingresosMedios gananciasMedias c) := by
  unfold ExclusionDeMinimis
  infer_instance

/-- [LIC 33.5] Una entidad computa para la exclusión de minimis si no es una entidad sin residencia ni
una entidad de inversión. -/
def ComputaParaDeMinimis (e : Entidad) : Prop :=
  e.sinResidencia = false ∧ e.esEntidadDeInversion = false

instance (e : Entidad) : Decidable (ComputaParaDeMinimis e) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ExclusionDeMinimis (euros 9000000) 500000 := by decide
/-- [LIC 33.1.a] Diez millones de euros de ingresos medios quedan fuera del umbral. -/
example : ¬ ExclusionDeMinimis (euros 10000000) 0 := by decide
/-- [LIC 33.1.b] Un millón de euros de ganancias medias queda fuera del umbral. -/
example : ¬ ExclusionDeMinimis 0 (umbralDeGananciasDeMinimis : Int) := by decide
/-- [LIC 33.1.b] Una pérdida media de medio millón de euros también excluye. -/
example : ExclusionDeMinimis (euros 5000000) (-(euros 500000 : Int)) := by decide
/-- [LIC 33.1.b] Una pérdida media de cinco millones no es «inferior a un millón». -/
example : ¬ ExclusionDeMinimis (euros 9000000) (-(euros 5000000 : Int)) := by decide

/-- [LIC 33.1.b] Las dos lecturas del criterio no coinciden: con la literal —importe con signo— una
pérdida de cinco millones queda por debajo del umbral y la jurisdicción sale excluida. -/
theorem las_dos_lecturas_no_coinciden :
    ExclusionDeMinimis (euros 9000000) (-(euros 5000000 : Int)) { deMinimisPorValorAbsoluto := false } ∧
      ¬ ExclusionDeMinimis (euros 9000000) (-(euros 5000000 : Int)) := by
  decide

example : mediaDeMinimis [some (euros 9000000), some (euros 9000000), some (euros 12000000)] =
    euros 10000000 := by decide
/-- [LIC 33.2] Un período sin entidades con ingresos no entra en la media. -/
example : mediaDeMinimis [some (euros 9000000), none, some (euros 9000000)] = euros 9000000 := by decide
example : mediaDeMinimis [] = 0 := by decide

/-- [LIC 33.2] Excluidos los períodos sin entidades, la media se calcula solo sobre los computables. -/
theorem la_media_ignora_los_periodos_sin_entidades (importe : Centimos) :
    mediaDeMinimis [some importe, none] = importe := by
  simp [mediaDeMinimis, suma]

/-- [LIC 33.1] Impuesto complementario que corresponde cuando la exclusión de minimis es aplicable:
cero en el período en que se cumplen los requisitos. -/
def impuestoTrasDeMinimis (importe : Centimos) (seCumplenLosRequisitos : Bool) : Centimos :=
  if seCumplenLosRequisitos = true then 0 else importe

example : impuestoTrasDeMinimis (euros 425000) true = 0 := by decide
example : impuestoTrasDeMinimis (euros 425000) false = euros 425000 := by decide

/-- [LIC 33.1] Cumplidos los requisitos, el impuesto complementario de las entidades que radican en la
jurisdicción es cero. -/
theorem deMinimis_deja_el_impuesto_en_cero (importe : Centimos) :
    impuestoTrasDeMinimis importe true = 0 := by
  unfold impuestoTrasDeMinimis
  rw [ite_eq_left (c := (true : Bool) = true) rfl]

example : ComputaParaDeMinimis {} := by decide
/-- [LIC 33.5] Las entidades sin residencia no computan para la exclusión de minimis. -/
example : ¬ ComputaParaDeMinimis { sinResidencia := true } := by decide
/-- [LIC 33.5] Las entidades de inversión tampoco. -/
example : ¬ ComputaParaDeMinimis { esEntidadDeInversion := true } := by decide

/-- [LIC 33.5] La exclusión de minimis no alcanza a las entidades sin residencia. -/
theorem las_entidades_sin_residencia_no_computan (e : Entidad) (h : e.sinResidencia = true) :
    ¬ ComputaParaDeMinimis e := by
  intro hcontra
  exact absurd hcontra.1 (by rw [h]; decide)

/-! ## No exigibilidad del impuesto (art. 34) -/

/-- [LIC 34.4] Conjunto internacional de normas y condiciones que todas las jurisdicciones han
aceptado y que garantiza a los grupos la posibilidad de optar por uno o más puertos seguros. -/
structure AcuerdoSobrePuertosSeguros where
  /-- Lo han aceptado todas las jurisdicciones. -/
  aceptadoPorTodasLasJurisdicciones : Bool := false
  /-- Garantiza la posibilidad de optar por uno o más puertos seguros para una jurisdicción. -/
  permiteOptarPorPuertosSeguros : Bool := false
  /-- Se aplica a los grupos incluidos en el ámbito de las Normas Modelo de la OCDE. -/
  cubreElAmbitoDeLasNormasModelo : Bool := false
  deriving Repr, DecidableEq

/-- [LIC 34.4] Es un acuerdo internacional admisible sobre puertos seguros el que reúne las tres
condiciones. -/
def EsAcuerdoInternacionalAdmisibleSobrePuertosSeguros (a : AcuerdoSobrePuertosSeguros) : Prop :=
  a.aceptadoPorTodasLasJurisdicciones = true ∧ a.permiteOptarPorPuertosSeguros = true ∧
    a.cubreElAmbitoDeLasNormasModelo = true

instance (a : AcuerdoSobrePuertosSeguros) :
    Decidable (EsAcuerdoInternacionalAdmisibleSobrePuertosSeguros a) := by
  unfold EsAcuerdoInternacionalAdmisibleSobrePuertosSeguros
  infer_instance

/-- [LIC 34.4] Acuerdo que reúne las tres condiciones del apartado 4. -/
def acuerdoSobrePuertosSegurosCompleto : AcuerdoSobrePuertosSeguros :=
  { aceptadoPorTodasLasJurisdicciones := true, permiteOptarPorPuertosSeguros := true,
    cubreElAmbitoDeLasNormasModelo := true }

/-- [LIC 34.4] Acuerdo al que le falta la cobertura de las Normas Modelo de la OCDE. -/
def acuerdoSobrePuertosSegurosIncompleto : AcuerdoSobrePuertosSeguros :=
  { aceptadoPorTodasLasJurisdicciones := true, permiteOptarPorPuertosSeguros := true }

example : EsAcuerdoInternacionalAdmisibleSobrePuertosSeguros acuerdoSobrePuertosSegurosCompleto := by
  decide
example : ¬ EsAcuerdoInternacionalAdmisibleSobrePuertosSeguros acuerdoSobrePuertosSegurosIncompleto := by
  decide

/-- [LIC 34.1] [LIC 34.2] Datos de la jurisdicción ajena que determinan la no exigibilidad del
impuesto complementario primario. -/
structure DatosDeLaJurisdiccionAjena where
  /-- [LIC 34.1] La jurisdicción exige un impuesto complementario nacional admisible. -/
  exigeUnImpuestoNacionalAdmisible : Bool := false
  /-- [LIC 34.1] Ese impuesto se ha determinado con la norma contable financiera aceptable de la
  entidad matriz última o con las NIIF. -/
  determinadoConLaNormaContableDeLaMatriz : Bool := false
  /-- [LIC 34.2] Ese impuesto garantiza que el nivel impositivo efectivo cumpla las condiciones de un
  acuerdo internacional admisible sobre puertos seguros. -/
  garantizaElNivelDeUnPuertoSeguroAdmisible : Bool := false
  /-- [LIC 34.1] Parte del impuesto complementario adicional del art. 30 que no se incluyó en el
  impuesto nacional admisible. -/
  adicionalNoIncluidoEnElImpuestoNacionalAdmisible : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIC 34.1] Jurisdicción con impuesto nacional admisible determinado con la norma contable de la
matriz. -/
def jurisdiccionConImpuestoAdmisible : DatosDeLaJurisdiccionAjena :=
  { exigeUnImpuestoNacionalAdmisible := true, determinadoConLaNormaContableDeLaMatriz := true }

/-- [LIC 34.1] Jurisdicción que exige el impuesto nacional admisible pero lo determina con otra norma
contable. -/
def jurisdiccionConOtraNormaContable : DatosDeLaJurisdiccionAjena :=
  { exigeUnImpuestoNacionalAdmisible := true }

/-- [LIC 34.1] Jurisdicción cuyo impuesto nacional admisible deja fuera 25.000 € de impuesto
complementario adicional. -/
def jurisdiccionConAdicionalNoIncluido : DatosDeLaJurisdiccionAjena :=
  { exigeUnImpuestoNacionalAdmisible := true, determinadoConLaNormaContableDeLaMatriz := true,
    adicionalNoIncluidoEnElImpuestoNacionalAdmisible := euros 25000 }

/-- [LIC 34.2] Jurisdicción cuyo impuesto nacional admisible garantiza un puerto seguro admisible. -/
def jurisdiccionConPuertoSeguro : DatosDeLaJurisdiccionAjena :=
  { exigeUnImpuestoNacionalAdmisible := true, garantizaElNivelDeUnPuertoSeguroAdmisible := true }

/-- [LIC 34.1] El impuesto complementario primario es cero cuando el Estado miembro exige un impuesto
nacional admisible determinado con la norma contable de la matriz o con las NIIF, salvo la parte del
adicional no incluida en ese impuesto. -/
def ImpuestoPrimarioExigible (primarioCalculado : Centimos) (d : DatosDeLaJurisdiccionAjena) : Centimos :=
  if d.exigeUnImpuestoNacionalAdmisible = true ∧ d.determinadoConLaNormaContableDeLaMatriz = true then
    d.adicionalNoIncluidoEnElImpuestoNacionalAdmisible
  else primarioCalculado

/-- [LIC 34.2] El impuesto complementario primario es cero cuando la jurisdicción ajena exige un
impuesto nacional admisible que garantiza el cumplimiento de un acuerdo internacional admisible sobre
puertos seguros. -/
def ImpuestoPrimarioExigiblePorPuertoSeguro (primarioCalculado : Centimos)
    (d : DatosDeLaJurisdiccionAjena) : Centimos :=
  if d.exigeUnImpuestoNacionalAdmisible = true ∧ d.garantizaElNivelDeUnPuertoSeguroAdmisible = true then
    0
  else primarioCalculado

/-- [LIC 34.3] El impuesto de las entidades radicadas en una jurisdicción que cumple un acuerdo
internacional admisible sobre puertos seguros es cero en los términos de dicho acuerdo. -/
def ImpuestoExigibleEnPuertoSeguro (importe : Centimos) (cumpleElAcuerdo : Bool) : Centimos :=
  if cumpleElAcuerdo = true then 0 else importe

example : ImpuestoPrimarioExigible (euros 100000) jurisdiccionConImpuestoAdmisible = 0 := by decide
example : ImpuestoPrimarioExigible (euros 100000) jurisdiccionConOtraNormaContable = euros 100000 := by
  decide
/-- [LIC 34.1] El adicional no incluido en el impuesto nacional admisible se sigue exigiendo. -/
example : ImpuestoPrimarioExigible (euros 100000) jurisdiccionConAdicionalNoIncluido = euros 25000 := by
  decide
example : ImpuestoPrimarioExigiblePorPuertoSeguro (euros 100000) jurisdiccionConPuertoSeguro = 0 := by
  decide
example : ImpuestoExigibleEnPuertoSeguro (euros 100000) true = 0 := by decide
example : ImpuestoExigibleEnPuertoSeguro (euros 100000) false = euros 100000 := by decide

/-- [LIC 34.1] El impuesto primario exigible con un impuesto nacional admisible ajeno no supera el
primario calculado, siempre que la parte del adicional no incluida no lo supere. -/
theorem la_no_exigibilidad_no_aumenta_el_primario (primario : Centimos) (d : DatosDeLaJurisdiccionAjena)
    (h : d.adicionalNoIncluidoEnElImpuestoNacionalAdmisible ≤ primario) :
    ImpuestoPrimarioExigible primario d ≤ primario := by
  unfold ImpuestoPrimarioExigible
  split
  · exact h
  · exact Nat.le_refl primario

/-- [LIC 34.2] [LIC 34.3] La no exigibilidad por puerto seguro deja el impuesto en cero. -/
theorem el_puerto_seguro_deja_el_impuesto_en_cero (primario : Centimos)
    (d : DatosDeLaJurisdiccionAjena) (h : d.exigeUnImpuestoNacionalAdmisible = true)
    (hp : d.garantizaElNivelDeUnPuertoSeguroAdmisible = true) :
    ImpuestoPrimarioExigiblePorPuertoSeguro primario d = 0 := by
  unfold ImpuestoPrimarioExigiblePorPuertoSeguro
  rw [ite_eq_left (c := d.exigeUnImpuestoNacionalAdmisible = true ∧
    d.garantizaElNivelDeUnPuertoSeguroAdmisible = true) ⟨h, hp⟩]

/-! ## Obligaciones formales y régimen sancionador (arts. 47 y 48) -/

/-- [LIC 47.1.a] Entidad local designada: entidad constitutiva radicada en España designada por las
demás para presentar en su nombre la declaración informativa. -/
structure EntidadLocalDesignada where
  /-- Es una entidad constitutiva del grupo. -/
  esEntidadConstitutiva : Bool := false
  /-- Radica en España. -/
  radicaEnEspana : Bool := false
  /-- La han designado las demás entidades constitutivas radicadas en el mismo territorio. -/
  designadaPorLasDemas : Bool := false
  deriving Repr, DecidableEq

/-- [LIC 47.1.a] Es entidad local designada la que cumple las tres condiciones. -/
def EsEntidadLocalDesignada (e : EntidadLocalDesignada) : Prop :=
  e.esEntidadConstitutiva = true ∧ e.radicaEnEspana = true ∧ e.designadaPorLasDemas = true

instance (e : EntidadLocalDesignada) : Decidable (EsEntidadLocalDesignada e) := by
  unfold EsEntidadLocalDesignada
  infer_instance

/-- [LIC 47.1.b] Acuerdo admisible de la autoridad competente: acuerdo bilateral o multilateral que
prevé el intercambio automático de declaraciones informativas anuales. -/
structure AcuerdoDeAutoridadCompetente where
  /-- Es bilateral o multilateral entre dos o más autoridades competentes. -/
  bilateralOMultilateral : Bool := false
  /-- Prevé el intercambio automático de declaraciones informativas anuales. -/
  intercambioAutomaticoAnualDeDeclaraciones : Bool := false
  deriving Repr, DecidableEq

/-- [LIC 47.1.b] Es acuerdo admisible de la autoridad competente el que reúne las dos condiciones. -/
def EsAcuerdoAdmisibleDeLaAutoridadCompetente (a : AcuerdoDeAutoridadCompetente) : Prop :=
  a.bilateralOMultilateral = true ∧ a.intercambioAutomaticoAnualDeDeclaraciones = true

instance (a : AcuerdoDeAutoridadCompetente) :
    Decidable (EsAcuerdoAdmisibleDeLaAutoridadCompetente a) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIC 47.1.a] Entidad constitutiva radicada en España y designada por las demás. -/
def entidadLocalDesignadaCompleta : EntidadLocalDesignada :=
  { esEntidadConstitutiva := true, radicaEnEspana := true, designadaPorLasDemas := true }

/-- [LIC 47.1.b] Acuerdo bilateral con intercambio automático anual de declaraciones. -/
def acuerdoAdmisibleCompleto : AcuerdoDeAutoridadCompetente :=
  { bilateralOMultilateral := true, intercambioAutomaticoAnualDeDeclaraciones := true }

example : EsEntidadLocalDesignada entidadLocalDesignadaCompleta := by decide
/-- [LIC 47.1.a] Una entidad designada que no radica en España no es entidad local designada. -/
example : ¬ EsEntidadLocalDesignada { esEntidadConstitutiva := true, designadaPorLasDemas := true } := by
  decide
example : EsAcuerdoAdmisibleDeLaAutoridadCompetente acuerdoAdmisibleCompleto := by decide
example : ¬ EsAcuerdoAdmisibleDeLaAutoridadCompetente { bilateralOMultilateral := true } := by decide

/-- [LIC 47.2] [LIC 47.3] Datos de la obligación de presentar la declaración informativa. -/
structure DatosDeLaObligacionDeInformar where
  /-- [LIC 47.2] Es una entidad constitutiva del grupo radicada en territorio español. -/
  esEntidadConstitutivaEnEspana : Bool := false
  /-- [LIC 47.3.a] La declaración la ha presentado la entidad matriz última radicada en España o en
  una jurisdicción con acuerdo admisible en vigor. -/
  presentadaPorLaMatrizUltimaConAcuerdoAdmisible : Bool := false
  /-- [LIC 47.3.b] La ha presentado otra entidad constitutiva radicada en España designada por el
  grupo. -/
  presentadaPorEntidadDesignadaEnEspana : Bool := false
  /-- [LIC 47.3.b] La entidad designada en España puede obtener toda la información necesaria. -/
  laDesignadaPuedeObtenerTodaLaInformacion : Bool := true
  /-- [LIC 47.3.c] La ha presentado una entidad designada radicada en otra jurisdicción con acuerdo
  admisible en vigor con España. -/
  presentadaPorEntidadDesignadaEnOtraJurisdiccionConAcuerdo : Bool := false
  deriving Repr, DecidableEq

/-- [LIC 47.3] Causas que eximen de presentar la declaración informativa. -/
def ExentaDeLaDeclaracionInformativa (d : DatosDeLaObligacionDeInformar) : Prop :=
  d.presentadaPorLaMatrizUltimaConAcuerdoAdmisible = true ∨
    (d.presentadaPorEntidadDesignadaEnEspana = true ∧
      d.laDesignadaPuedeObtenerTodaLaInformacion = true) ∨
    d.presentadaPorEntidadDesignadaEnOtraJurisdiccionConAcuerdo = true

instance (d : DatosDeLaObligacionDeInformar) : Decidable (ExentaDeLaDeclaracionInformativa d) := by
  unfold ExentaDeLaDeclaracionInformativa
  infer_instance

/-- [LIC 47.2] [LIC 47.3] Debe presentar la declaración informativa toda entidad constitutiva radicada
en España, salvo que concurra alguna de las causas de exención del apartado 3. -/
def DebePresentarLaDeclaracionInformativa (d : DatosDeLaObligacionDeInformar) : Prop :=
  d.esEntidadConstitutivaEnEspana = true ∧ ¬ ExentaDeLaDeclaracionInformativa d

instance (d : DatosDeLaObligacionDeInformar) : Decidable (DebePresentarLaDeclaracionInformativa d) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LIC 47.4] Información que ha de contener la declaración informativa. -/
inductive InformacionDeLaDeclaracion where
  /-- [LIC 47.4.a] Identificación de las entidades constitutivas y su categorización. -/
  | identificacionDeLasEntidades
  /-- [LIC 47.4.b] Estructura general del grupo y sus participaciones de control. -/
  | estructuraDelGrupo
  /-- [LIC 47.4.c] Información necesaria para calcular el tipo efectivo y las atribuciones. -/
  | datosParaElCalculo
  /-- [LIC 47.4.d] Registro de las opciones ejercitadas. -/
  | registroDeOpciones
  /-- [LIC 47.4.e] Cualesquiera otros datos relevantes a los efectos de la declaración. -/
  | otrosDatosRelevantes
  deriving Repr, DecidableEq

/-- [LIC 47.4] Los cinco bloques de información que la declaración ha de incluir. -/
def informacionExigida : List InformacionDeLaDeclaracion :=
  [.identificacionDeLasEntidades, .estructuraDelGrupo, .datosParaElCalculo, .registroDeOpciones,
    .otrosDatosRelevantes]

/-- [LIC 47.4] Número de bloques de información exigida que la declaración presentada contiene. -/
def bloquesDeclarados (declarada : List InformacionDeLaDeclaracion) : Nat :=
  (informacionExigida.filter (fun x => decide (x ∈ declarada))).length

/-- [LIC 47.4] La declaración contiene la información exigida si no le falta ninguno de los cinco
bloques. -/
def ContieneLaInformacionExigida (declarada : List InformacionDeLaDeclaracion) : Prop :=
  bloquesDeclarados declarada = informacionExigida.length

instance (declarada : List InformacionDeLaDeclaracion) :
    Decidable (ContieneLaInformacionExigida declarada) :=
  inferInstanceAs (Decidable (_ = _))

/-- [LIC 47.5] Contenido adicional de la declaración cuando la matriz última radica en una tercera
jurisdicción con normas valoradas como equivalentes. -/
structure DatosDeLaMatrizFueraDeLaUnion where
  /-- [LIC 47.5] La matriz última radica en una tercera jurisdicción con normas equivalentes. -/
  radicaEnTerceraJurisdiccionConNormasEquivalentes : Bool := false
  /-- [LIC 47.5.a] Incluye lo necesario para aplicar el inciso iii) del apartado 3 del art. 6. -/
  incluyeLoDelIncisoDeMatricesParcialmenteParticipadas : Bool := false
  /-- [LIC 47.5.b] Incluye lo necesario para aplicar el apartado 2 del art. 28. -/
  incluyeLoDelApartadoDosDelArticuloVeintiocho : Bool := false
  /-- [LIC 47.5.c] Incluye lo necesario para aplicar el impuesto nacional admisible de otra
  jurisdicción. -/
  incluyeLoDelImpuestoNacionalAdmisibleDeOtrasJurisdicciones : Bool := false
  deriving Repr, DecidableEq

/-- [LIC 47.5] Cuando la matriz última radica en una tercera jurisdicción con normas equivalentes, la
declaración ha de añadir a los cinco bloques generales los tres contenidos de las letras a) a c). -/
def ContieneLaInformacionAdicionalDelApartado5 (d : DatosDeLaMatrizFueraDeLaUnion) : Prop :=
  d.radicaEnTerceraJurisdiccionConNormasEquivalentes = true →
    (d.incluyeLoDelIncisoDeMatricesParcialmenteParticipadas = true ∧
      d.incluyeLoDelApartadoDosDelArticuloVeintiocho = true ∧
      d.incluyeLoDelImpuestoNacionalAdmisibleDeOtrasJurisdicciones = true)

instance (d : DatosDeLaMatrizFueraDeLaUnion) :
    Decidable (ContieneLaInformacionAdicionalDelApartado5 d) := by
  unfold ContieneLaInformacionAdicionalDelApartado5
  infer_instance

/-- [LIC 47.2] Entidad constitutiva radicada en España que no tiene excusa de las del apartado 3. -/
def obligacionDeInformarPlena : DatosDeLaObligacionDeInformar :=
  { esEntidadConstitutivaEnEspana := true }

/-- [LIC 47.3.a] La declaración la ha presentado la matriz última con acuerdo admisible. -/
def obligacionConMatrizQuePresenta : DatosDeLaObligacionDeInformar :=
  { esEntidadConstitutivaEnEspana := true, presentadaPorLaMatrizUltimaConAcuerdoAdmisible := true }

/-- [LIC 47.3.b] La declaración la ha presentado otra entidad designada en España. -/
def obligacionConDesignadaEnEspana : DatosDeLaObligacionDeInformar :=
  { esEntidadConstitutivaEnEspana := true, presentadaPorEntidadDesignadaEnEspana := true }

/-- [LIC 47.3.b] La designada en España no puede obtener toda la información necesaria. -/
def obligacionConDesignadaQueNoInforma : DatosDeLaObligacionDeInformar :=
  { esEntidadConstitutivaEnEspana := true, presentadaPorEntidadDesignadaEnEspana := true,
    laDesignadaPuedeObtenerTodaLaInformacion := false }

/-- [LIC 47.3.c] La declaración la ha presentado una entidad designada en otra jurisdicción con
acuerdo admisible. -/
def obligacionConDesignadaFuera : DatosDeLaObligacionDeInformar :=
  { esEntidadConstitutivaEnEspana := true,
    presentadaPorEntidadDesignadaEnOtraJurisdiccionConAcuerdo := true }

example : DebePresentarLaDeclaracionInformativa obligacionDeInformarPlena := by decide
/-- [LIC 47.3.a] No hay que presentarla si la presentó la matriz última con acuerdo admisible. -/
example : ¬ DebePresentarLaDeclaracionInformativa obligacionConMatrizQuePresenta := by decide
/-- [LIC 47.3.b] La designación en España exime solo si la designada obtiene toda la información. -/
example : ¬ DebePresentarLaDeclaracionInformativa obligacionConDesignadaEnEspana := by decide
example : DebePresentarLaDeclaracionInformativa obligacionConDesignadaQueNoInforma := by decide
/-- [LIC 47.3.c] La presentación en otra jurisdicción con acuerdo admisible también exime. -/
example : ¬ DebePresentarLaDeclaracionInformativa obligacionConDesignadaFuera := by decide
example : ContieneLaInformacionExigida informacionExigida := by decide
example : ¬ ContieneLaInformacionExigida [.identificacionDeLasEntidades, .datosParaElCalculo] := by decide
/-- [LIC 47.5] Una matriz en el exterior sin los contenidos adicionales no cumple el apartado 5. -/
example : ¬ ContieneLaInformacionAdicionalDelApartado5
    { radicaEnTerceraJurisdiccionConNormasEquivalentes := true } := by decide
/-- [LIC 47.5] La matriz residente en España no ha de añadir nada. -/
example : ContieneLaInformacionAdicionalDelApartado5 {} := by decide

/-- [LIC 47.3.b] La entidad designada que puede obtener toda la información es la única obligada, y
las demás entidades constitutivas radicadas en España quedan exentas. -/
theorem la_designada_que_puede_obtener_la_informacion_exime (d : DatosDeLaObligacionDeInformar)
    (hDesignada : d.presentadaPorEntidadDesignadaEnEspana = true)
    (hInformacion : d.laDesignadaPuedeObtenerTodaLaInformacion = true) :
    ExentaDeLaDeclaracionInformativa d :=
  Or.inr (Or.inl ⟨hDesignada, hInformacion⟩)

/-- [LIC 47.3.b] Si la designada no puede obtener toda la información, la exención no juega y la
entidad constitutiva radicada en España ha de presentar la declaración. -/
theorem la_designada_sin_informacion_no_exime (d : DatosDeLaObligacionDeInformar)
    (hEspana : d.esEntidadConstitutivaEnEspana = true)
    (hSinInformacion : d.laDesignadaPuedeObtenerTodaLaInformacion = false)
    (hMatriz : d.presentadaPorLaMatrizUltimaConAcuerdoAdmisible = false)
    (hOtra : d.presentadaPorEntidadDesignadaEnOtraJurisdiccionConAcuerdo = false) :
    DebePresentarLaDeclaracionInformativa d := by
  refine ⟨hEspana, ?_⟩
  intro hexenta
  rcases hexenta with hmatriz | hresto
  · exact absurd hMatriz (by rw [hmatriz]; decide)
  · rcases hresto with hconInformacion | hotra
    · exact absurd hSinInformacion (by rw [hconInformacion.2]; decide)
    · exact absurd hOtra (by rw [hotra]; decide)

/-- [LIC 47.6] Plazo de la declaración informativa: hasta el último día del decimoquinto mes posterior
al último día del período impositivo. -/
def mesesDeLaDeclaracionInformativa : Nat := 15

/-- [LIC DT5.1] En el período impositivo de transición el plazo de la declaración informativa se
alarga hasta el decimoctavo mes. -/
def mesesDeLaDeclaracionInformativaDeTransicion : Nat := 18

/-- [LIC 47.6] [LIC DT5.1] Meses de plazo de la declaración informativa según se trate o no del
período de transición. -/
def plazoDeLaDeclaracionInformativa (esPeriodoDeTransicion : Bool) : Nat :=
  if esPeriodoDeTransicion = true then mesesDeLaDeclaracionInformativaDeTransicion
  else mesesDeLaDeclaracionInformativa

example : plazoDeLaDeclaracionInformativa true = 18 := by decide
example : plazoDeLaDeclaracionInformativa false = 15 := by decide

/-- [LIC DT5.1] El plazo del período de transición es mayor que el ordinario. -/
theorem el_plazo_de_transicion_es_mayor :
    plazoDeLaDeclaracionInformativa false < plazoDeLaDeclaracionInformativa true := by
  decide

/-- [LIC 48.1] Sanción por cada dato o conjunto de datos omitido o inexacto en la declaración
informativa: multa fija de 10.000 euros con el límite del 1 por ciento del importe neto de la cifra de
negocios del grupo. -/
def sancionPorDatos (datos : Nat) (cifraDeNegociosDelGrupo : Centimos) : Centimos :=
  min (datos * euros 10000) (cifraDeNegociosDelGrupo / 100)

/-- [LIC 48.1] La sanción y el límite máximo se reducen a la mitad cuando la declaración se presenta
fuera de plazo sin requerimiento previo. -/
def sancionPorDatosSinRequerimiento (datos : Nat) (cifraDeNegociosDelGrupo : Centimos) : Centimos :=
  sancionPorDatos datos cifraDeNegociosDelGrupo / 2

example : sancionPorDatos 3 (euros 1000000000) = euros 30000 := by decide
/-- [LIC 48.1] Con una cifra de negocios de un millón, el 1 por ciento limita la multa a 10.000 €. -/
example : sancionPorDatos 3 (euros 1000000) = euros 10000 := by decide
example : sancionPorDatosSinRequerimiento 3 (euros 1000000000) = euros 15000 := by decide
/-- [LIC 48.1] Un único dato omitido se sanciona con 10.000 € si el límite no aprieta. -/
example : sancionPorDatos 1 (euros 1000000000) = euros 10000 := by decide

/-- [LIC 48.1] La sanción por datos nunca supera el 1 por ciento de la cifra de negocios del grupo. -/
theorem la_sancion_no_supera_el_uno_por_ciento (datos : Nat) (cifra : Centimos) :
    sancionPorDatos datos cifra ≤ cifra / 100 :=
  Nat.min_le_right _ _

/-- [LIC 48.1] La reducción a la mitad no aumenta la sanción. -/
theorem la_reduccion_no_aumenta_la_sancion (datos : Nat) (cifra : Centimos) :
    sancionPorDatosSinRequerimiento datos cifra ≤ sancionPorDatos datos cifra :=
  Nat.div_le_self _ _

/-- [LIC 48.1.c] Las sanciones del art. 48.1 son incompatibles con las de los arts. 198 y 199 de la
Ley 58/2003: impuesta una, no cabe la otra. -/
def CabeTambienLaSancionDeLaLgt (seHaImpuestoLaSancionDelArt48 : Bool) : Prop :=
  seHaImpuestoLaSancionDelArt48 = false

instance (b : Bool) : Decidable (CabeTambienLaSancionDeLaLgt b) :=
  inferInstanceAs (Decidable (b = false))

example : CabeTambienLaSancionDeLaLgt false := by decide
example : ¬ CabeTambienLaSancionDeLaLgt true := by decide

/-- [LIC 48.2] Sanción por la falta de presentación en plazo de las comunicaciones del art. 47.3 y del
apartado 5 de la disposición transitoria tercera: multa pecuniaria fija de 10.000 euros. -/
def sancionPorComunicacion : Centimos := euros 10000

example : sancionPorComunicacion = euros 10000 := by decide
/-- [LIC 48.1] [LIC 48.2] La multa fija por la comunicación es el techo de la que corresponde a un
dato omitido en la declaración informativa. -/
theorem la_multa_por_comunicacion_acota_la_de_un_dato (cifraDeNegociosDelGrupo : Centimos) :
    sancionPorDatos 1 cifraDeNegociosDelGrupo ≤ sancionPorComunicacion := by
  unfold sancionPorDatos sancionPorComunicacion
  exact Nat.min_le_left _ _

/-! ## Ejercicio de las opciones (art. 49) -/

/-- [LIC 49.1] [LIC 49.2] [LIC 49.3] Clases de opciones según su régimen de renuncia. -/
inductive ClaseDeOpcion where
  /-- [LIC 49.1] Opciones de los arts. 7.2, 10.2.b), 10.3, 10.6, 10.9, 44 y 45: pueden renunciarse
  transcurridos cinco años. -/
  | conRenunciaALosCincoAnios
  /-- [LIC 49.2] Opciones de los arts. 10.7, 14.2, 18.1.b), 21.1, 33.1 y 42.1: se aplican desde el
  período en que se ejercitan y en los sucesivos hasta que se comunique la renuncia. -/
  | vigenteHastaLaRenuncia
  /-- [LIC 49.3] Opción del art. 17.5: irrevocable. -/
  | irrevocable
  deriving Repr, DecidableEq

/-- [LIC 49.1] Años que han de transcurrir para poder renunciar a una opción. -/
def aniosParaPoderRenunciar : ClaseDeOpcion → Option Nat
  | .conRenunciaALosCincoAnios => some 5
  | .vigenteHastaLaRenuncia => none
  | .irrevocable => none

/-- [LIC 49.1] [LIC 49.3] Solo las opciones del apartado 1 admiten renuncia. -/
def AdmiteRenuncia : ClaseDeOpcion → Bool
  | .conRenunciaALosCincoAnios => true
  | .vigenteHastaLaRenuncia => false
  | .irrevocable => false

/-- [LIC 49.1] Duración mínima de la renuncia: cinco años desde el inicio del período impositivo en
que se produce. -/
def aniosDeDuracionMinimaDeLaRenuncia : Nat := 5

/-- [LIC 49.4] Quién puede ejercitar y renunciar a las opciones. -/
inductive QuienEjercitaLaOpcion where
  /-- La entidad constitutiva declarante. -/
  | entidadConstitutivaDeclarante
  /-- La entidad declarante designada. -/
  | entidadDeclaranteDesignada
  /-- Cualquier otra entidad. -/
  | otraEntidad
  deriving Repr, DecidableEq

/-- [LIC 49.4] Solo la entidad constitutiva declarante y la entidad declarante designada pueden
ejercitar y renunciar a las opciones, con el régimen del art. 119.3 de la Ley 58/2003. -/
def PuedeEjercitarLaOpcion : QuienEjercitaLaOpcion → Prop
  | .entidadConstitutivaDeclarante => True
  | .entidadDeclaranteDesignada => True
  | .otraEntidad => False

instance : DecidablePred PuedeEjercitarLaOpcion := fun q => by
  cases q <;> simp only [PuedeEjercitarLaOpcion] <;> infer_instance

example : aniosParaPoderRenunciar .conRenunciaALosCincoAnios = some 5 := by decide
example : aniosParaPoderRenunciar .irrevocable = none := by decide
example : AdmiteRenuncia .conRenunciaALosCincoAnios = true := by decide
/-- [LIC 49.3] La opción del art. 17.5 es irrevocable. -/
example : ¬ (AdmiteRenuncia .irrevocable = true) := by decide
example : PuedeEjercitarLaOpcion .entidadDeclaranteDesignada := by decide
example : ¬ PuedeEjercitarLaOpcion .otraEntidad := by decide

theorem otra_entidad_no_puede_ejercitar : ¬ PuedeEjercitarLaOpcion .otraEntidad := by decide

/-- [LIC 49.1] [LIC 49.3] Ninguna opción irrevocable admite renuncia. -/
theorem la_opcion_irrevocable_no_admite_renuncia : AdmiteRenuncia .irrevocable = false := rfl

/-- [LIC 49.1] La renuncia a las opciones del apartado 1 exige cinco años y dura al menos otros
cinco. -/
theorem la_renuncia_exige_y_dura_cinco_anios :
    aniosParaPoderRenunciar .conRenunciaALosCincoAnios = some aniosDeDuracionMinimaDeLaRenuncia := by
  decide

/-- [LIC 49.1] La renuncia no puede pactarse por menos años de los que exige la ley. -/
theorem la_renuncia_dura_al_menos_cinco_anios (anios : Nat) (h : 5 ≤ anios) :
    aniosDeDuracionMinimaDeLaRenuncia ≤ anios := h

/-! ## Gestión del impuesto (arts. 50, 51 y 52 y DT 5ª) -/

/-- [LIC 50.1] La declaración tributaria se presenta en el plazo de los 25 días naturales siguientes
al decimoquinto mes posterior a la conclusión del período impositivo. -/
def diasNaturalesDeLaDeclaracionTributaria : Nat := 25

/-- [LIC 50.1] Meses que han de transcurrir antes de la declaración tributaria. -/
def mesesAntesDeLaDeclaracionTributaria : Nat := 15

/-- [LIC DT5.2] En el período de transición, la declaración tributaria se presenta en los 25 días
naturales siguientes al decimoctavo mes. -/
def mesesAntesDeLaDeclaracionTributariaDeTransicion : Nat := 18

/-- [LIC 50.1] [LIC DT5.2] Meses que preceden a la declaración tributaria según el período. -/
def plazoDeLaDeclaracionTributaria (esPeriodoDeTransicion : Bool) : Nat :=
  if esPeriodoDeTransicion = true then mesesAntesDeLaDeclaracionTributariaDeTransicion
  else mesesAntesDeLaDeclaracionTributaria

example : plazoDeLaDeclaracionTributaria false = 15 := by decide
example : plazoDeLaDeclaracionTributaria true = 18 := by decide
example : diasNaturalesDeLaDeclaracionTributaria = 25 := by decide

/-- [LIC 47.6] [LIC DT5.1] Vencimiento de la declaración informativa en días naturales desde el último
día del período impositivo: el último día del decimoquinto mes (o del decimoctavo en el período de
transición), contado con el calendario de días naturales de `Nucleo/Calendario.lean`, que hace un mes
de treinta días. -/
def diasNaturalesHastaElVencimientoDeLaInformativa (esPeriodoDeTransicion : Bool) : Nat :=
  Calendario.naturales.masMeses 0 (plazoDeLaDeclaracionInformativa esPeriodoDeTransicion)

/-- [LIC 50.1] [LIC DT5.2] Vencimiento de la declaración tributaria: el de la informativa más los
veinticinco días naturales que el precepto añade al último día del decimoquinto mes. -/
def diasNaturalesHastaElVencimientoDeLaTributaria (esPeriodoDeTransicion : Bool) : Nat :=
  diasNaturalesHastaElVencimientoDeLaInformativa esPeriodoDeTransicion +
    diasNaturalesDeLaDeclaracionTributaria

/-- [LIC 47.6] [LIC 50.1] Para un período impositivo que acabe el 31 de diciembre de 2024, el modelo
sitúa el vencimiento de la informativa a los 450 días naturales y el de la tributaria a los 475. -/
example : diasNaturalesHastaElVencimientoDeLaInformativa false = 450 := by decide
example : diasNaturalesHastaElVencimientoDeLaTributaria false = 475 := by decide
/-- [LIC DT5.1] [LIC DT5.2] En el período de transición, 540 y 565 días naturales. -/
example : diasNaturalesHastaElVencimientoDeLaInformativa true = 540 := by decide
example : diasNaturalesHastaElVencimientoDeLaTributaria true = 565 := by decide
/-- [LIC 47.6] [LIC 50.1] Los dos vencimientos no caen el mismo día. -/
example : ¬ (diasNaturalesHastaElVencimientoDeLaInformativa false =
    diasNaturalesHastaElVencimientoDeLaTributaria false) := by decide

/-- [LIC 47.6] [LIC 50.1] [LIC DT5.1] [LIC DT5.2] Las dos declaraciones se cuentan desde el mismo mes
—el decimoquinto, o el decimoctavo en el período de transición—: lo único que las separa son los
veinticinco días naturales. -/
theorem las_dos_declaraciones_se_cuentan_desde_el_mismo_mes (esTransicion : Bool) :
    plazoDeLaDeclaracionTributaria esTransicion =
      plazoDeLaDeclaracionInformativa esTransicion := by
  cases esTransicion <;> decide

/-- [LIC 50.1] [LIC DT5.2] La declaración tributaria vence veinticinco días naturales después de la
informativa, no en el mismo plazo: el desplazamiento del art. 50.1 es el que separa los dos
vencimientos. -/
theorem la_declaracion_tributaria_vence_veinticinco_dias_despues (esTransicion : Bool) :
    diasNaturalesHastaElVencimientoDeLaTributaria esTransicion =
      diasNaturalesHastaElVencimientoDeLaInformativa esTransicion +
        diasNaturalesDeLaDeclaracionTributaria := rfl

/-- [LIC 47.6] [LIC 50.1] El vencimiento de la declaración tributaria es posterior al de la
informativa, tanto en el período ordinario como en el de transición. -/
theorem la_declaracion_tributaria_vence_despues_de_la_informativa (esTransicion : Bool) :
    diasNaturalesHastaElVencimientoDeLaInformativa esTransicion <
      diasNaturalesHastaElVencimientoDeLaTributaria esTransicion := by
  cases esTransicion <;> decide

/-- [LIC 50.2] El sustituto del contribuyente puede exigir al contribuyente el importe de las
obligaciones tributarias satisfechas. -/
def PuedeExigirAlContribuyente (esSustituto : Bool) : Prop := esSustituto = true

instance (b : Bool) : Decidable (PuedeExigirAlContribuyente b) :=
  inferInstanceAs (Decidable (b = true))

example : PuedeExigirAlContribuyente true := by decide
example : ¬ PuedeExigirAlContribuyente false := by decide

/-- [LIC 51.2] Medios de pago admitidos para la deuda tributaria. -/
inductive MedioDePago where
  /-- Ingreso en efectivo. -/
  | efectivo
  /-- Entrega de bienes del Patrimonio Histórico Español inscritos en el Inventario general de bienes
  muebles o en el Registro general de bienes de interés cultural. -/
  | bienesDelPatrimonioHistoricoEspanol
  deriving Repr, DecidableEq

/-- [LIC 51.2] El pago puede realizarse en efectivo o mediante entrega de bienes del Patrimonio
Histórico Español. -/
def AdmiteComoPago : MedioDePago → Bool
  | .efectivo => true
  | .bienesDelPatrimonioHistoricoEspanol => true

example : AdmiteComoPago .bienesDelPatrimonioHistoricoEspanol = true := by decide

theorem se_admite_el_pago_en_especie :
    [MedioDePago.efectivo, .bienesDelPatrimonioHistoricoEspanol].all AdmiteComoPago = true := by
  decide

/-- [LIC 51.1] [LIC 50.1] [LIC DT5.2] Autoliquidación del sujeto pasivo obligado a presentar la
declaración tributaria: la deuda que él mismo determina al presentarla y el importe que ingresa. -/
structure Autoliquidacion where
  /-- [LIC 50.1] [LIC DT5.2] Quien presenta la declaración es sujeto pasivo obligado a ello. -/
  esSujetoPasivoObligado : Bool := true
  /-- El sujeto pasivo determina la deuda correspondiente al presentar la declaración. -/
  determinaLaDeuda : Bool := true
  /-- Importe de la deuda que determina. -/
  deudaDeterminada : Centimos := 0
  /-- Importe que ingresa al tiempo de presentar la declaración. -/
  importeIngresado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIC 51.1] El sujeto pasivo cumple el precepto cuando, siendo el obligado a presentar la
declaración, determina la deuda e ingresa su importe exacto. No se le pide que su cifra coincida con la
que la Administración determine después: el [LIC 52] permite a los órganos de gestión girar
liquidación provisional por importe distinto. -/
def DeterminaEIngresaLaDeuda (a : Autoliquidacion) : Prop :=
  a.esSujetoPasivoObligado = true ∧ a.determinaLaDeuda = true ∧
    a.importeIngresado = a.deudaDeterminada

instance (a : Autoliquidacion) : Decidable (DeterminaEIngresaLaDeuda a) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LIC 52] Liquidación provisional que pueden girar los órganos de gestión: la deuda que determina la
Administración, sin perjuicio de la comprobación e investigación posterior de la Inspección. -/
structure LiquidacionProvisional where
  /-- Importe de la deuda que determina la Administración. -/
  deudaDeterminadaPorLaAdministracion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIC 51.1] [LIC 52] Si la deuda que el sujeto pasivo determina coincide con la que fija la
liquidación provisional de los órganos de gestión. Es una pregunta sobre los dos importes, no un
requisito del art. 51.1: el [LIC 52] permite que no coincidan. -/
def CoincidenLasDosDeterminaciones (a : Autoliquidacion) (l : LiquidacionProvisional) : Prop :=
  a.deudaDeterminada = l.deudaDeterminadaPorLaAdministracion

instance (a : Autoliquidacion) (l : LiquidacionProvisional) :
    Decidable (CoincidenLasDosDeterminaciones a l) :=
  inferInstanceAs (Decidable (_ = _))

/-- [LIC 51.1] Una autoliquidación de 425.000 € ingresada íntegramente cumple el precepto. -/
example : DeterminaEIngresaLaDeuda
    { deudaDeterminada := euros 425000, importeIngresado := euros 425000 } := by decide
/-- [LIC 51.1] Ingresar menos de lo que el sujeto pasivo determinó no cumple el precepto. -/
example : ¬ DeterminaEIngresaLaDeuda
    { deudaDeterminada := euros 425000, importeIngresado := euros 400000 } := by decide
/-- [LIC 51.1] Quien no es sujeto pasivo obligado a presentar la declaración no autoliquida. -/
example : ¬ DeterminaEIngresaLaDeuda
    { esSujetoPasivoObligado := false, deudaDeterminada := euros 425000,
      importeIngresado := euros 425000 } := by decide
/-- [LIC 51.1] Tampoco quien no determina la deuda, por mucho que ingrese un importe. -/
example : ¬ DeterminaEIngresaLaDeuda
    { determinaLaDeuda := false, deudaDeterminada := euros 425000,
      importeIngresado := euros 425000 } := by decide

/-- [LIC 51.1] [LIC 52] El cumplimiento del art. 51.1 no exige que las dos determinaciones coincidan:
425.000 € autoliquidados e ingresados y una liquidación provisional de 400.000 € conviven sin
incumplimiento del precepto. -/
theorem la_autoliquidacion_no_exige_que_las_dos_determinaciones_coincidan :
    DeterminaEIngresaLaDeuda
        { deudaDeterminada := euros 425000, importeIngresado := euros 425000 } ∧
      ¬ CoincidenLasDosDeterminaciones
        { deudaDeterminada := euros 425000, importeIngresado := euros 425000 }
        { deudaDeterminadaPorLaAdministracion := euros 400000 } := by
  decide

/-- [LIC 51.1] El ingreso parcial no cumple la autoliquidación, aunque la deuda esté bien determinada. -/
theorem el_ingreso_parcial_no_cumple (a : Autoliquidacion)
    (h : a.importeIngresado < a.deudaDeterminada) : ¬ DeterminaEIngresaLaDeuda a := by
  rintro ⟨-, -, higual⟩
  rw [higual] at h
  exact Nat.lt_irrefl _ h

/-- [LIC 51.1] [LIC 52] Cabe autoliquidar por una deuda distinta de la que fija la liquidación
provisional: para cualquier importe que gire la Administración, el sujeto pasivo cumple el art. 51.1
determinando e ingresando otro. -/
theorem cabe_autoliquidar_por_importe_distinto_del_de_la_liquidacion_provisional
    (l : LiquidacionProvisional) :
    DeterminaEIngresaLaDeuda
      { deudaDeterminada := l.deudaDeterminadaPorLaAdministracion + euros 25000,
        importeIngresado := l.deudaDeterminadaPorLaAdministracion + euros 25000 } :=
  ⟨rfl, rfl, rfl⟩

/-! ## Propuestas para el núcleo

`restarTruncado` y `suma` son aritmética de importes que acaban usando todos los módulos de
`OtrosTributos`: la primera porque la ley pide en varios preceptos «el importe positivo» ([LIC 15.1],
[LIC 24.4], [LIC 26.2], [LIC 27], [LIC 29.4]) y la segunda porque suma magnitudes por jurisdicción
([LIC 22.2], [LIC 29.2], [LIC 33.3]). Su sitio natural es `LeyEspanola/OtrosTributos/Tipos.lean`,
junto a `euros` y `aplicarPuntosBasicos`; se definen aquí porque este módulo solo puede editar su
propio fichero.
-/

end LeyEspanola.OtrosTributos.ImpuestoComplementario
