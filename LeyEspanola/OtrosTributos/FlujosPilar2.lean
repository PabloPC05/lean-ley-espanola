import LeyEspanola.OtrosTributos.ImpuestoComplementario

/-!
# Flujos completos del Impuesto Complementario (Ley 7/2024) — Pilar 2

Este módulo no formaliza preceptos nuevos. Compone, en escenarios de extremo a extremo, las
definiciones de `LeyEspanola/OtrosTributos/ImpuestoComplementario.lean` (Ley 7/2024, de 20 de
diciembre, `BOE-A-2024-26694`) para comprobar que la cadena entera no esconde contradicciones: que
cada paso consume de verdad el resultado del anterior y que una entidad que no es sujeto pasivo, o
cuya jurisdicción está excluida, no genera cuota alguna por bajo que sea su tipo efectivo.

El flujo es el de la liquidación de un grupo con entidades en territorio español:

1. **Ámbito del art. 6.1** ([LIC 6.1]): la entidad radica en España, no es entidad excluida y el
   grupo alcanza los 750 millones de euros de cifra de negocios consolidada en **al menos dos de los
   cuatro períodos impositivos inmediatamente anteriores**, con la anualización de los que no duran
   doce meses.
2. **Tipo impositivo efectivo de la jurisdicción** ([LIC 22.1], [LIC 22.2], [LIC 22.3]): los
   impuestos cubiertos ajustados sobre las ganancias admisibles netas —ganancias menos pérdidas,
   truncadas en cero—, y el tipo de gravamen como diferencia positiva con el 15 por ciento
   ([LIC 23]).
3. **Exclusión de rentas vinculadas a la sustancia económica** ([LIC 14.2], [LIC 14.3], [LIC 14.4],
   [LIC DT2.1], [LIC DT2.2]): las nóminas y los activos materiales de las entidades de la
   jurisdicción minoran las ganancias admisibles netas para dar la base imponible del art. 15.1. La
   tabla transitoria llega **desplazada una fila**: el período que empieza en el año natural X toma el
   porcentaje de la fila X−1.
4. **Exclusión *de minimis*** ([LIC 33.1] a [LIC 33.5]): si la entidad constitutiva declarante
   ejercita la opción y las medias del período en curso y los dos anteriores quedan por debajo de los
   diez y del millón de euros, el impuesto que corresponde a las entidades de esa jurisdicción es
   cero.
5. **Modalidad** ([LIC 6.2], [LIC 6.3], [LIC 6.4], [LIC 24.1]): cuál de las tres —nacional, primaria
   y secundaria— se exige, con la prelación de sujetos del art. 6 y el límite de que el secundario
   solo alcanza a los grupos multinacionales.
6. **Cuota y plazos** ([LIC 24.1], [LIC 24.5], [LIC 26.1], [LIC 26.2], [LIC 27], [LIC 29.1],
   [LIC 29.2], [LIC 29.5], [LIC 29.10], [LIC 47.6], [LIC 50.1], [LIC DT5.1], [LIC DT5.2]): la cuota
   como suma de las tres modalidades exigibles, el reparto de la jurisdiccional entre sus entidades y el
   vencimiento de las dos declaraciones, que en el período de transición se desplaza del decimoquinto
   mes al decimoctavo.

Las secciones de escenarios comprueban cada paso con `example … := by decide` y los teoremas de
integración demuestran que la cadena no admite atajos: sin ámbito no hay cuota, el *de minimis* apaga
la cuota sin tocar el tipo efectivo, el grupo nacional no tiene secundario y el período de transición
es el que alarga los plazos.

## Desajustes del modelo, interpretaciones y simplificaciones encontrados

Desajuste del modelo: el módulo de la ley da cada paso suelto y ninguno de sus cálculos comprueba los
presupuestos del anterior. `impuestoComplementarioNacionalCompleto` liquida 425.000 € sobre
10.000.000 € de ganancias con un tipo efectivo del 10 por ciento sin preguntar si el grupo alcanza el
umbral del art. 6.1 ni si la jurisdicción está excluida por *de minimis*; `plazoDeLaDeclaracionInformativa`
recibe el indicador de período de transición como un dato que nadie ata al art. 6.1; y
`EsContribuyenteDelSecundario` no distingue la clase de grupo. Este flujo añade la cadena y la somete
a prueba; no toca el otro módulo.
Caso: con 10.000.000 € de ganancias admisibles netas, 1.000.000 € de impuestos cubiertos ajustados y
una cifra de negocios de 700 millones en los cuatro períodos anteriores, el módulo devuelve
`impuestoComplementarioNacionalCompleto = 425.000` y `AlcanzaElUmbral = false` por separado, sin que
ninguna definición diga que lo segundo anula lo primero; el flujo devuelve `cuotaDelFlujo = 0`.
Fuente: [LIC 6.1], [LIC 22.1], [LIC 25.1] y [LIC 33.1].

Desajuste del modelo: el [LIC 6.4] y el [LIC 28.1] sujetan al impuesto complementario secundario a
«las entidades constitutivas de un grupo multinacional», de modo que un grupo nacional de gran
magnitud —el del punto 26 del art. 5— no queda sujeto a la regla de beneficios insuficientemente
gravados; `EsContribuyenteDelSecundario` recibe la entidad y los motivos, pero no la clase de grupo, y
devuelve `true` para un grupo nacional con motivos. El flujo lo comprueba antes.
Caso: un grupo nacional de gran magnitud con la matriz última fuera de toda regla de inclusión de
rentas —único motivo de la lista— es contribuyente del secundario según el módulo y no lo es en el
flujo.
Fuente: [LIC 6.4], primer párrafo («las entidades constitutivas de un grupo multinacional»), y
[LIC 28.1].

Desajuste del modelo: los dos plazos del art. 47.6 y del art. 50.1 dependen del período de transición
de la disposición transitoria quinta, que no es un dato libre sino el «primer período impositivo en el
que un grupo multinacional o nacional de gran magnitud entra por primera vez en el ámbito de aplicación
de un impuesto complementario de conformidad con una regla de inclusión de rentas admisible o de una
regla de beneficios insuficientemente gravados admisible». El flujo deriva el indicador del art. 6.1 en
lugar de recibirlo.
Caso: un grupo que lleva seis períodos en el ámbito que se declare «de transición» obtiene del módulo
los 540 y 565 días naturales del decimoctavo mes; el flujo, con los mismos datos, le da los 450 y 475
del decimoquinto.
Fuente: [LIC DT5.1], primer párrafo, y [LIC 47.6], [LIC 50.1].

Interpretación: el [LIC 33.1] dice que, ejercitada la opción, «el impuesto complementario que
corresponda a las entidades constitutivas que radiquen en una jurisdicción será cero», sin distinguir
la modalidad. Como el impuesto complementario primario del art. 26 «corresponde» a las entidades de la
jurisdicción de bajo nivel, la lectura adoptada le aplica también la exclusión; la alternativa —que el
*de minimis* solo apague la cuota nacional— dejaría gravadas las rentas de una jurisdicción cuyas
entidades la ley declara fuera del impuesto. La bifurcación queda en
`Criterios.deMinimisAlcanzaAlPrimario`.
Caso: una jurisdicción de bajo nivel con 9.000.000 € de ingresos medios y 500.000 € de resultado medio
—excluida— cuyas entidades soportan 50.000 € de impuesto complementario: con la lectura adoptada el
primario es cero y con la literal, 20.000 €.
Fuente: [LIC 33.1], [LIC 26.1] y [LIC 29.2], que suma los impuestos «calculados … de conformidad con lo
dispuesto en el artículo 24» después de la exclusión del art. 33.

Interpretación: el [LIC DT5.1] cuenta el período de transición desde que el grupo «entra por primera
vez en el ámbito de aplicación de un impuesto complementario de conformidad con una regla de inclusión
de rentas admisible o de una regla de beneficios insuficientemente gravados admisible», que no es lo
mismo que entrar en el ámbito de esta ley: un grupo que ya soporta una regla de inclusión admisible en
otro Estado miembro desde 2024 no estrena el decimoctavo mes español cuando en 2026 empieza a tributar
aquí. La bifurcación queda en `Criterios.transicionDesdeLaPrimeraReglaAdmisible`, y el flujo recibe
los dos hechos como datos separados.
Caso: un grupo que tribute por una regla de inclusión admisible ajena desde 2024 y entre en el ámbito
de esta ley en 2026: con `true` la informativa vence a los 450 días naturales y con `false`, a los
540.
Fuente: [LIC DT5.1], primer párrafo, y [LIC DT5.2].

Simplificación: los importes van en céntimos (`Centimos`) y los porcentajes en puntos básicos, como en
el módulo que este flujo compone, y el tipo efectivo llega truncado a puntos básicos enteros por
`tipoImpositivoEfectivo`, aunque el [LIC 22.1] manda redondearlo a cuatro decimales. El flujo no
vuelve a redondear: hereda la truncatura y con ella el caso límite que el módulo documenta.
Caso: 3.749.990 € de impuestos cubiertos ajustados sobre 25.000.000 € de ganancias admisibles netas
dan 1499 puntos básicos en el flujo, de modo que la cuota nacional es 1 punto básico de la base y no
cero como con el 15,0000 por ciento redondeado.
Fuente: [LIC 22.1], segundo párrafo; [LIC 23]; `LeyEspanola/OtrosTributos/Tipos.lean`.

Simplificación: la tabla de la [LIC DT2] llega a este flujo tal como la lee el módulo, con la fila del
año natural anterior a aquel en que comienza el período. El flujo lo hace explícito en
`porcentajesDelPeriodo` y en los escenarios, pero no corrige la lectura: volver a la fila literal
exigiría distinguir el día del inicio, que el modelo no maneja.
Caso: el período que empieza en 2026 excluye el 9,6 por ciento de las nóminas —la fila 2025, la celda
«9, 6» de la tabla— y no el 9,4 por ciento de la fila 2026.
Fuente: [LIC DT2.1], [LIC DT2.2] y el docstring de
`LeyEspanola/OtrosTributos/ImpuestoComplementario.lean`, que documenta el desplazamiento.

Simplificación: las magnitudes de cada jurisdicción extranjera —los impuestos de las entidades de bajo
nivel del art. 29.2, las ganancias de la entidad participada del art. 26.2 y los factores de reparto
del art. 29.5— llegan ya calculadas. El flujo no reconstruye la liquidación de cada jurisdicción: solo
encadena la exclusión de sustancia y la de *de minimis* de la jurisdicción española y de la de bajo
nivel, que son las que la cadena necesita.
Caso: el importe total del secundario se recibe como la lista de los impuestos ya liquidados —600.000 €
y 400.000 €—, de modo que el flujo reparte 1.000.000 € y no vuelve a aplicar el art. 24 a cada
entidad.
Fuente: [LIC 29.2], [LIC 29.5] y [LIC 26.2].
-/

namespace LeyEspanola.OtrosTributos.FlujosPilar2

open LeyEspanola.OtrosTributos
open LeyEspanola.OtrosTributos.ImpuestoComplementario

/-! ## Criterios interpretativos

Los del propio flujo y los que hereda el módulo que compone, que se pasan juntos para que un
escenario se declare una sola vez. -/

/-- Bifurcaciones interpretativas de este módulo y del de la Ley 7/2024. -/
structure Criterios where
  /-- Criterios del módulo de la ley: el art. 33.1.b), sobre el signo del resultado medio. -/
  deLaLey : ImpuestoComplementario.Criterios := {}
  /-- [LIC 33.1] ¿La exclusión *de minimis* alcanza al impuesto complementario primario que
  corresponde a las entidades de la jurisdicción excluida? `true` = sí, de modo que el primario del
  art. 26 sobre las rentas de esa jurisdicción es cero (lectura adoptada); `false` = solo alcanza a
  la cuota nacional.
  Caso: una jurisdicción de bajo nivel con 9.000.000 € de ingresos medios y 500.000 € de resultado
  medio, cuyas entidades soportan 50.000 € de impuesto complementario del art. 24: con `true` el
  primario es cero y con `false`, 20.000 €.
  Fuente: [LIC 33.1], que manda poner a cero «el impuesto complementario que corresponda a las
  entidades constitutivas que radiquen en una jurisdicción» sin distinguir la modalidad, y
  [LIC 29.2], que suma los impuestos «calculados … de conformidad con lo dispuesto en el artículo 24»
  una vez aplicada la exclusión. -/
  deMinimisAlcanzaAlPrimario : Bool := true
  /-- [LIC DT5.1] ¿El período de transición del art. 47.6 y del art. 50.1 se cuenta desde que el grupo
  entra por primera vez en el ámbito de una regla de inclusión de rentas o de beneficios
  insuficientemente gravados admisible —cualquiera, también la de otro Estado miembro— o solo desde
  que entra en el ámbito de esta ley? `true` = lo primero, que es lo que dice el texto (lectura
  adoptada); `false` = lo segundo.
  Caso: un grupo que soporta una regla de inclusión admisible ajena desde 2024 y entra en el ámbito de
  esta ley en 2026: con `true` la declaración informativa vence a los 450 días naturales —el
  decimoquinto mes— y con `false`, a los 540 del decimoctavo.
  Fuente: [LIC DT5.1], primer párrafo, que sitúa el decimoctavo mes en el «primer período impositivo
  en el que un grupo multinacional o nacional de gran magnitud entra por primera vez en el ámbito de
  aplicación de un impuesto complementario de conformidad con una regla de inclusión de rentas
  admisible o de una regla de beneficios insuficientemente gravados admisible». -/
  transicionDesdeLaPrimeraReglaAdmisible : Bool := true

/-! ## La jurisdicción

Las magnitudes que la ley pide para liquidar el impuesto de una jurisdicción, sirvan para la española
o para una de bajo nivel. -/

/-- [LIC 14.2] [LIC 22.2] [LIC 22.3] [LIC 33.3] Una jurisdicción con las magnitudes que la ley pide
para liquidar el impuesto: sus impuestos cubiertos ajustados, sus ganancias y pérdidas admisibles, la
sustancia de sus entidades y las medias trienales de la exclusión *de minimis*. -/
structure Jurisdiccion where
  /-- [LIC 22.2] Suma de los impuestos cubiertos ajustados de las entidades constitutivas que radican
  en ella. -/
  impuestosCubiertosAjustados : Centimos := 0
  /-- [LIC 22.3] Suma positiva de las ganancias admisibles de sus entidades constitutivas. -/
  gananciasAdmisibles : Centimos := 0
  /-- [LIC 22.3] Suma de las pérdidas admisibles de sus entidades constitutivas. -/
  perdidasAdmisibles : Centimos := 0
  /-- [LIC 14.2] Sustancia económica de sus entidades constitutivas, entidad por entidad. -/
  sustancia : List Sustancia := []
  /-- [LIC 14.2] La entidad constitutiva declarante opta por no aplicar la exclusión de sustancia. -/
  optaPorNoAplicarLaSustancia : Bool := false
  /-- [LIC 33.1.a] [LIC 33.3] Media de los ingresos admisibles del período en curso y los dos
  anteriores. -/
  ingresosMedios : Centimos := 0
  /-- [LIC 33.1.b] [LIC 33.4] Media de las ganancias o pérdidas admisibles del mismo trienio, con
  signo. -/
  gananciasMedias : Int := 0
  deriving Repr, DecidableEq

/-- [LIC 22.3] Ganancia o pérdida admisible neta de la jurisdicción: las ganancias admisibles menos
las pérdidas admisibles, sin bajar de cero. -/
def Jurisdiccion.gananciasAdmisiblesNetas (j : Jurisdiccion) : Centimos :=
  gananciaAdmisibleNeta j.gananciasAdmisibles j.perdidasAdmisibles

/-- [LIC 22.1] Tipo impositivo efectivo de la jurisdicción, en puntos básicos; `none` cuando no hay
ganancias admisibles netas sobre las que calcularlo, porque el precepto solo lo calcula «en cada
jurisdicción en la que existan ganancias admisibles netas». -/
def Jurisdiccion.tipoEfectivo (j : Jurisdiccion) : Option PuntosBasicos :=
  tipoImpositivoEfectivo j.impuestosCubiertosAjustados j.gananciasAdmisiblesNetas

/-- [LIC 23] [LIC 24.3] Tipo de gravamen de la jurisdicción: la diferencia positiva entre el 15 por
ciento y su tipo efectivo. -/
def Jurisdiccion.tipoDeGravamen (j : Jurisdiccion) : PuntosBasicos :=
  ImpuestoComplementario.tipoDeGravamen j.tipoEfectivo

/-- [LIC 14.2] Exclusión de rentas vinculadas a la sustancia económica de la jurisdicción. -/
def Jurisdiccion.exclusion (j : Jurisdiccion) : Centimos :=
  exclusionDeLaJurisdiccion j.sustancia j.optaPorNoAplicarLaSustancia

/-- [LIC 15.1] Base imponible de la jurisdicción: las ganancias admisibles netas minoradas en la
exclusión de rentas vinculadas a la sustancia económica, sin bajar de cero. -/
def Jurisdiccion.base (j : Jurisdiccion) : Centimos :=
  baseImponibleDeLaJurisdiccion j.gananciasAdmisiblesNetas j.sustancia j.optaPorNoAplicarLaSustancia

/-- [LIC 24.4] Impuesto complementario de la jurisdicción: el tipo de gravamen sobre la base, sin
impuesto complementario adicional y sin impuesto nacional admisible exigido fuera, que el flujo no
arrastra. -/
def Jurisdiccion.impuesto (j : Jurisdiccion) : Centimos :=
  impuestoComplementarioDeLaJurisdiccion j.base j.tipoDeGravamen

/-- [LIC 33.1] La jurisdicción cumple los dos requisitos de la exclusión *de minimis*: media de
ingresos admisibles por debajo de diez millones de euros y media de ganancias o pérdidas admisibles que
no llega al millón. -/
def Jurisdiccion.cumpleElDeMinimis (j : Jurisdiccion) (c : Criterios := {}) : Prop :=
  ExclusionDeMinimis j.ingresosMedios j.gananciasMedias c.deLaLey

instance (j : Jurisdiccion) (c : Criterios) : Decidable (j.cumpleElDeMinimis c) := by
  unfold Jurisdiccion.cumpleElDeMinimis
  infer_instance

/-! ## El escenario

Los datos de una liquidación: el grupo, la jurisdicción española, la de bajo nivel y los importes que
la ley pide ya calculados. -/

/-- [LIC 6.1] [LIC 6.3] [LIC 29.5] Datos de una liquidación del Impuesto Complementario. -/
structure Escenario where
  /-- [LIC 6.1] Cifra de negocios consolidada de los cuatro períodos impositivos inmediatamente
  anteriores, con su duración. -/
  periodosPrevios : List PeriodoPrevio := []
  /-- [LIC 6.1] La entidad constitutiva radicada en España cuya sujeción se comprueba. -/
  entidad : Entidad := {}
  /-- [LIC 25.1] La jurisdicción española, con las magnitudes del art. 22 y las medias del art. 33. -/
  jurisdiccionEspanola : Jurisdiccion := {}
  /-- [LIC 26.1] Una jurisdicción de bajo nivel cuyas rentas ha de incluir la matriz. -/
  jurisdiccionDeBajoNivel : Jurisdiccion := {}
  /-- [LIC 6.3] Datos del primario: reglas de inclusión admisibles y rentas de bajo nivel ajenas. -/
  primario : DatosDelPrimario := {}
  /-- [LIC 26.2] Ganancias admisibles de la entidad constitutiva de bajo nivel. -/
  gananciasDeLaEntidadDeBajoNivel : Centimos := 0
  /-- [LIC 26.2] Ganancias admisibles de esa entidad imputables a otros titulares. -/
  gananciasDeOtrosTitulares : Centimos := 0
  /-- [LIC 27] Parte del primario que corresponde a otra matriz sujeta a una regla de inclusión
  admisible. -/
  parteAtribuibleALaIntermedia : Centimos := 0
  /-- [LIC 6.4] Motivos por los que procede el impuesto complementario secundario. -/
  motivosDelSecundario : List MotivoDelSecundario := []
  /-- [LIC 29.2] Impuestos complementarios ya calculados para las entidades de las jurisdicciones de
  bajo nivel, una vez aplicada la exclusión *de minimis* de cada una. -/
  impuestosDeLasEntidadesDeBajoNivel : List Centimos := []
  /-- [LIC 29.5] Trabajadores en territorio español. -/
  trabajadoresEnEspana : Nat := 0
  /-- [LIC 29.5] Trabajadores de todas las jurisdicciones con la regla. -/
  trabajadoresTotales : Nat := 0
  /-- [LIC 29.5] Valor neto contable de los activos materiales en territorio español. -/
  activosEnEspana : Nat := 0
  /-- [LIC 29.5] Valor neto contable de los activos materiales de todas las jurisdicciones con la
  regla. -/
  activosTotales : Nat := 0
  /-- [LIC 33.1] La entidad constitutiva declarante ejercita la opción de *de minimis* en el período,
  que el art. 49.2 mantiene hasta la renuncia. -/
  ejercitaLaOpcionDeMinimis : Bool := true
  /-- [LIC 5] Puntos 25 y 26: es un grupo multinacional o un grupo nacional de gran magnitud. -/
  claseDeGrupo : ModalidadGrupo := .multinacional
  /-- [LIC DT5.1] En este período el grupo entra por primera vez en el ámbito de una regla de
  inclusión de rentas o de beneficios insuficientemente gravados admisible. -/
  primerPeriodoEnReglaAdmisible : Bool := false
  /-- [LIC DT5.1] En este período el grupo entra por primera vez en el ámbito de esta ley. -/
  primerPeriodoEnLaLey : Bool := false
  deriving Repr, DecidableEq

/-! ## Escenarios

Cada escenario es un `def` para que las variantes se obtengan con `{ … with … }` de un solo campo.
-/

/-- [LIC 22.2] [LIC 22.3] [LIC 33.1] La jurisdicción española con 10.000.000 € de ganancias
admisibles, 1.000.000 € de impuestos cubiertos ajustados —un tipo efectivo del 10 por ciento—, la
sustancia general del período que empieza en 2034 y unas medias que no llegan al *de minimis*. -/
def jurisdiccionEspanolaConTipoBajo : Jurisdiccion where
  impuestosCubiertosAjustados := euros 1000000
  gananciasAdmisibles := euros 10000000
  sustancia := [sustanciaGeneral]
  ingresosMedios := euros 90000000
  gananciasMedias := 5000000

/-- [LIC 33.1] La misma jurisdicción con las dos medias del trienio por debajo de los umbrales. -/
def jurisdiccionEspanolaDeMinimis : Jurisdiccion :=
  { jurisdiccionEspanolaConTipoBajo with ingresosMedios := euros 9000000, gananciasMedias := 500000 }

/-- [LIC DT2.1] Sustancia de 10.000.000 € de nóminas y 20.000.000 € de activos materiales para un
período que empieza en 2024, el primero al que alcanza la tabla. -/
def sustanciaDe2024 : Sustancia :=
  { costesSalariales := euros 10000000, activosMateriales := euros 20000000, anioDeInicio := 2024 }

/-- [LIC DT2.1] La misma jurisdicción con la sustancia del período que empieza en 2024, la primera fila
de la tabla. -/
def jurisdiccionConSustanciaDe2024 : Jurisdiccion :=
  { jurisdiccionEspanolaConTipoBajo with sustancia := [sustanciaDe2024] }

/-- [LIC 14.2] La misma jurisdicción sin la exclusión de rentas vinculadas a la sustancia económica. -/
def jurisdiccionSinSustancia : Jurisdiccion :=
  { jurisdiccionEspanolaConTipoBajo with sustancia := [] }

/-- [LIC 22.1] La misma jurisdicción con 2.000.000 € de impuestos cubiertos: el 20 por ciento. -/
def jurisdiccionConTipoAlto : Jurisdiccion :=
  { jurisdiccionEspanolaConTipoBajo with impuestosCubiertosAjustados := euros 2000000 }

/-- [LIC 22.3] La misma jurisdicción con pérdidas que superan las ganancias admisibles. -/
def jurisdiccionConPerdidasQueSuperanLasGanancias : Jurisdiccion :=
  { jurisdiccionEspanolaConTipoBajo with perdidasAdmisibles := euros 20000000 }

/-- [LIC 33.1.a] La jurisdicción de *de minimis* con diez millones de euros exactos de ingresos
medios. -/
def jurisdiccionConDiezMillonesDeIngresosMedios : Jurisdiccion :=
  { jurisdiccionEspanolaDeMinimis with ingresosMedios := euros 10000000 }

/-- [LIC 33.1.b] La jurisdicción de *de minimis* con una pérdida media de cinco millones. -/
def jurisdiccionConPerdidaMediaDeCincoMillones : Jurisdiccion :=
  { jurisdiccionEspanolaDeMinimis with gananciasMedias := -(euros 5000000 : Int) }

/-- [LIC 7] Una entidad excluida del art. 7. -/
def entidadExcluida : Entidad := { matrizUltimaEnEspana with esEntidadExcluida := true }

/-- Escenario 1: un grupo nacional de gran magnitud con dos de los cuatro períodos por encima de los
750 millones, que liquida por el impuesto complementario nacional. -/
def escenarioNacional : Escenario where
  periodosPrevios := periodosEnAmbito
  entidad := matrizUltimaEnEspana
  jurisdiccionEspanola := jurisdiccionEspanolaConTipoBajo
  claseDeGrupo := .nacionalDeGranMagnitud

/-- Escenario 2: el escenario 1 con la jurisdicción española excluida por *de minimis*. -/
def escenarioDeMinimis : Escenario :=
  { escenarioNacional with jurisdiccionEspanola := jurisdiccionEspanolaDeMinimis }

/-- Escenario 3: el escenario 1 con la sustancia del período que empieza en 2024, la primera fila de la
tabla de la disposición transitoria segunda. -/
def escenarioSustanciaDe2024 : Escenario :=
  { escenarioNacional with jurisdiccionEspanola := jurisdiccionConSustanciaDe2024 }

/-- Escenario 4: el escenario 1 sin aplicar la exclusión de rentas vinculadas a la sustancia
económica. -/
def escenarioSinSustancia : Escenario :=
  { escenarioNacional with jurisdiccionEspanola := jurisdiccionSinSustancia }

/-- Escenario 5: un grupo que solo alcanza los 750 millones en uno de los cuatro períodos anteriores y
queda fuera del ámbito. -/
def escenarioFueraDelAmbito : Escenario :=
  { escenarioNacional with
    periodosPrevios := cuatroPeriodos (euros 800000000) (euros 100) (euros 100) (euros 100) }

/-- Escenario 6: el escenario 1 con la entidad excluida del art. 7. -/
def escenarioEntidadExcluida : Escenario :=
  { escenarioNacional with entidad := entidadExcluida }

/-- Escenario 7: el escenario 1 con 2.000.000 € de impuestos cubiertos ajustados, es decir, un tipo
efectivo del 20 por ciento. -/
def escenarioTipoAlto : Escenario :=
  { escenarioNacional with jurisdiccionEspanola := jurisdiccionConTipoAlto }

/-- Escenario 8: un grupo multinacional cuya matriz última radica en España, con rentas de bajo nivel
en una jurisdicción ajena y el tipo efectivo español justo en el 15 por ciento. -/
def escenarioPrimario : Escenario where
  periodosPrevios := periodosEnAmbito
  entidad := matrizUltimaEnEspana
  jurisdiccionEspanola :=
    { impuestosCubiertosAjustados := euros 1500000
      gananciasAdmisibles := euros 10000000
      ingresosMedios := euros 90000000
      gananciasMedias := 5000000 }
  primario := primarioConRentasBajoNivel
  jurisdiccionDeBajoNivel :=
    { impuestosCubiertosAjustados := euros 100000
      gananciasAdmisibles := euros 1000000
      ingresosMedios := euros 50000000
      gananciasMedias := 2000000 }
  gananciasDeLaEntidadDeBajoNivel := euros 1000000
  gananciasDeOtrosTitulares := euros 400000
  parteAtribuibleALaIntermedia := euros 10000

/-- [LIC 33.1] La jurisdicción de bajo nivel del escenario 8 con las medias del trienio por debajo de
los umbrales. -/
def jurisdiccionDeBajoNivelDeMinimis : Jurisdiccion :=
  { impuestosCubiertosAjustados := euros 100000, gananciasAdmisibles := euros 1000000,
    ingresosMedios := euros 9000000, gananciasMedias := 500000 }

/-- Escenario 9: el escenario 8 con la jurisdicción de bajo nivel excluida por *de minimis*. -/
def escenarioPrimarioDeMinimis : Escenario :=
  { escenarioPrimario with jurisdiccionDeBajoNivel := jurisdiccionDeBajoNivelDeMinimis }

/-- Escenario 10: un grupo multinacional cuya matriz última radica fuera de toda regla de inclusión de
rentas admisible, con dos jurisdicciones de bajo nivel y la mitad de su plantilla y de sus activos en
España. -/
def escenarioSecundario : Escenario where
  periodosPrevios := periodosEnAmbito
  entidad := { radicaEnEspana := true }
  jurisdiccionEspanola :=
    { impuestosCubiertosAjustados := euros 1500000
      gananciasAdmisibles := euros 10000000
      ingresosMedios := euros 90000000
      gananciasMedias := 5000000 }
  motivosDelSecundario := [.matrizUltimaSinReglaAdmisible]
  impuestosDeLasEntidadesDeBajoNivel := [euros 600000, euros 400000]
  trabajadoresEnEspana := 500
  trabajadoresTotales := 1000
  activosEnEspana := 200
  activosTotales := 400

/-- Escenario 11: el escenario 1 en el período impositivo de transición, que es el primero en el que el
grupo entra en el ámbito de una regla admisible. -/
def escenarioDeTransicion : Escenario :=
  { escenarioNacional with primerPeriodoEnReglaAdmisible := true }

/-- Escenario 12: un grupo que ya soporta desde 2024 una regla de inclusión de rentas admisible ajena
y que en 2026 entra en el ámbito de esta ley. -/
def escenarioConReglaAjenaPrevia : Escenario :=
  { escenarioNacional with primerPeriodoEnLaLey := true }

/-! ## Paso 1: el ámbito de los 750 millones (art. 6.1) -/

/-- [LIC 6.1] Períodos inmediatamente anteriores cuya cifra de negocios computa al umbral. -/
def periodosQueComputan (e : Escenario) : Nat :=
  NumeroQueComputan e.periodosPrevios

/-- [LIC 6.1] El grupo alcanza el umbral de 750 millones de euros en al menos dos de los cuatro
períodos impositivos inmediatamente anteriores. -/
def alcanzaElUmbral (e : Escenario) : Prop :=
  AlcanzaElUmbral e.periodosPrevios

instance (e : Escenario) : Decidable (alcanzaElUmbral e) := by
  unfold alcanzaElUmbral
  infer_instance

/-- [LIC 6.1] Es sujeto pasivo del impuesto la entidad constitutiva radicada en territorio español que
no es entidad excluida y forma parte de un grupo que alcanza el umbral. -/
def EsSujetoPasivoDelFlujo (e : Escenario) : Prop :=
  EsSujetoPasivo e.entidad e.periodosPrevios

instance (e : Escenario) : Decidable (EsSujetoPasivoDelFlujo e) := by
  unfold EsSujetoPasivoDelFlujo
  infer_instance

/-- [LIC 6.1] El grupo entra en el ámbito del impuesto: la entidad radica en España, no es excluida y
la cifra de negocios consolidada alcanza los 750 millones en dos de los cuatro períodos anteriores. -/
def enElAmbito (e : Escenario) : Bool :=
  decide (EsSujetoPasivoDelFlujo e)

theorem enElAmbito_iff (e : Escenario) : enElAmbito e = true ↔ EsSujetoPasivoDelFlujo e := by
  unfold enElAmbito
  exact decide_eq_true_iff

/-- [LIC 6.1] El umbral se alcanza con dos períodos de doce meses por encima de los 750 millones y no
con uno: la cifra de negocios del período en curso no entra en el cómputo. -/
example : periodosQueComputan escenarioNacional = 2 := by decide
example : ¬ alcanzaElUmbral escenarioFueraDelAmbito := by decide
example : enElAmbito escenarioNacional = true := by decide
example : enElAmbito escenarioFueraDelAmbito = false := by decide
/-- [LIC 6.1] Una entidad excluida del art. 7 no es sujeto pasivo aunque el grupo alcance el
umbral. -/
example : enElAmbito escenarioEntidadExcluida = false := by decide
/-- [LIC 6.1] La entidad que no radica en España no es sujeto pasivo del impuesto español. -/
example : enElAmbito { escenarioNacional with entidad := { esMatrizUltima := true } } = false := by
  decide

/-- [LIC 6.1] Sin dos períodos por encima del umbral no hay sujeto pasivo. -/
theorem fuera_del_umbral_no_hay_sujeto_pasivo (e : Escenario)
    (h : ¬ alcanzaElUmbral e) : enElAmbito e = false := by
  unfold enElAmbito
  by_cases hs : EsSujetoPasivoDelFlujo e
  · unfold EsSujetoPasivoDelFlujo EsSujetoPasivo at hs
    exact absurd hs.2.2 h
  · exact decide_eq_false_iff_not.mpr hs

/-- [LIC 6.1] La anualización de un período que no dura doce meses decide el ámbito: seis meses con
375 millones computan al umbral y un solo período de dos años con 1.000 millones, no. -/
theorem la_anualizacion_decide_el_ambito :
    enElAmbito escenarioNacional = true ∧
      enElAmbito { escenarioNacional with
        periodosPrevios := [{ ingresos := euros 375000000, meses := 6 }] } = false := by
  decide

/-! ## Paso 2: el tipo impositivo efectivo de la jurisdicción (art. 22) -/

/-- [LIC 22.1] Tipo impositivo efectivo de la jurisdicción española. -/
def tipoEfectivoEnEspana (e : Escenario) : Option PuntosBasicos :=
  e.jurisdiccionEspanola.tipoEfectivo

/-- [LIC 23] Tipo de gravamen que corresponde a la jurisdicción española. -/
def tipoDeGravamenEnEspana (e : Escenario) : PuntosBasicos :=
  e.jurisdiccionEspanola.tipoDeGravamen

example : escenarioNacional.jurisdiccionEspanola.gananciasAdmisiblesNetas = euros 10000000 := by
  decide
example : tipoEfectivoEnEspana escenarioNacional = some 1000 := by decide
example : tipoDeGravamenEnEspana escenarioNacional = 500 := by decide
/-- [LIC 22.3] Las pérdidas por encima de las ganancias dejan la ganancia neta en cero y con ella
desaparece el tipo efectivo. -/
example : tipoEfectivoEnEspana { escenarioNacional with
    jurisdiccionEspanola := jurisdiccionConPerdidasQueSuperanLasGanancias } = none := by decide
/-- [LIC 22.1] Un tipo efectivo del 20 por ciento deja el tipo de gravamen en cero. -/
example : tipoDeGravamenEnEspana escenarioTipoAlto = 0 := by decide

/-- [LIC 22.3] [LIC 23] El tipo efectivo es el cociente entre los impuestos cubiertos ajustados y las
ganancias admisibles netas, y el tipo de gravamen su diferencia con el 15 por ciento: doblar los
impuestos cubiertos del 10 al 20 por ciento anula el tipo de gravamen. -/
theorem el_tipo_efectivo_manda_sobre_el_gravamen :
    tipoEfectivoEnEspana escenarioNacional = some 1000 ∧
      tipoDeGravamenEnEspana escenarioNacional = 500 ∧
        tipoDeGravamenEnEspana escenarioTipoAlto = 0 := by
  decide

/-- [LIC 22.1] Sin ganancias admisibles netas no hay tipo efectivo. -/
theorem sin_ganancias_netas_no_hay_tipo_efectivo (e : Escenario)
    (h : e.jurisdiccionEspanola.gananciasAdmisiblesNetas = 0) :
    tipoEfectivoEnEspana e = none := by
  unfold tipoEfectivoEnEspana Jurisdiccion.tipoEfectivo
  rw [h]
  exact ImpuestoComplementario.sin_ganancias_netas_no_hay_tipo_efectivo _

/-- [LIC 23] El tipo de gravamen nunca supera el 15 por ciento. -/
theorem el_tipo_de_gravamen_no_pasa_del_quince (e : Escenario) :
    tipoDeGravamenEnEspana e ≤ tipoImpositivoMinimo :=
  el_tipo_de_gravamen_no_supera_el_minimo _

/-! ## Paso 3: la exclusión de rentas vinculadas a la sustancia económica (art. 14 y DT 2ª) -/

/-- [LIC DT2.1] [LIC DT2.2] Porcentajes de la exclusión que rigen para el período impositivo que
comienza en el año natural indicado: la fila del año anterior de la tabla, que es la que el texto
asigna a los períodos que comienzan a partir del 31 de diciembre de ese año anterior. -/
def porcentajesDelPeriodo (anioDeInicio : Nat) : PuntosBasicos × PuntosBasicos :=
  (porcentajeDeNominas anioDeInicio, porcentajeDeActivosMateriales anioDeInicio)

/-- [LIC DT2.1] [LIC DT2.2] El período que empieza en 2024 —el primero que la ley alcanza— toma el 10
y el 8 por ciento de la fila 2023, y el de 2034 ya el 5 por ciento general. -/
example : porcentajesDelPeriodo 2024 = (1000, 800) := by decide
example : porcentajesDelPeriodo 2034 = (500, 500) := by decide
/-- [LIC DT2.1] El período que empieza en 2026 toma el 9,6 por ciento de la fila 2025. -/
example : porcentajesDelPeriodo 2026 = (960, 760) := by decide

/-- [LIC DT2.1] [LIC DT2.2] La tabla de la disposición transitoria segunda llega desplazada una fila:
el 10 y el 8 por ciento que el texto rotula como año 2023 rigen para el período que empieza en 2024, y
el 9,6 y el 7,6 —la celda «9, 6» de la tabla— para el de 2026. -/
theorem la_dt2_llega_desplazada :
    porcentajesDelPeriodo 2024 = (1000, 800) ∧ porcentajesDelPeriodo 2025 = (980, 780) ∧
      porcentajesDelPeriodo 2026 = (960, 760) := by
  decide

example : escenarioNacional.jurisdiccionEspanola.exclusion = euros 1500000 := by decide
example : escenarioNacional.jurisdiccionEspanola.base = euros 8500000 := by decide
/-- [LIC DT2.1] [LIC DT2.2] El mismo grupo con los porcentajes de 2024 excluye 2.600.000 € en lugar
de 1.500.000. -/
example : escenarioSustanciaDe2024.jurisdiccionEspanola.exclusion = euros 2600000 := by decide
example : escenarioSustanciaDe2024.jurisdiccionEspanola.base = euros 7400000 := by decide
/-- [LIC 14.2] Ejercitada la opción de no aplicar la exclusión, la base vuelve a ser la ganancia
admisible neta. -/
example : escenarioSinSustancia.jurisdiccionEspanola.exclusion = 0 := by decide
example : escenarioSinSustancia.jurisdiccionEspanola.base = euros 10000000 := by decide
/-- [LIC 14.9] La sustancia de las entidades de inversión no entra en la exclusión de la
jurisdicción. -/
example : ({ escenarioNacional.jurisdiccionEspanola with
    sustancia := [{ sustanciaGeneral with esEntidadDeInversion := true }] } : Jurisdiccion).exclusion =
    0 := by decide

/-- [LIC DT2.1] [LIC DT2.2] La exclusión de sustancia es mayor cuanto antes empieza el período: los
mismos 10.000.000 € de nóminas y 20.000.000 € de activos excluyen 2.600.000 € en el período que
empieza en 2024, 1.500.000 € en el de 2034 y nada si el grupo no la aplica. -/
theorem mas_sustancia_cuanto_antes_empieza_el_periodo :
    escenarioSustanciaDe2024.jurisdiccionEspanola.exclusion = euros 2600000 ∧
      escenarioNacional.jurisdiccionEspanola.exclusion = euros 1500000 ∧
        escenarioSinSustancia.jurisdiccionEspanola.exclusion = 0 := by
  decide

/-- [LIC 15.1] La exclusión de sustancia minora la base sin mover el tipo efectivo: mientras quepa en
las ganancias admisibles netas, lo que se resta de ellas es exactamente lo que se excluye, de modo que
base y exclusión suman la ganancia admisible neta. -/
theorem la_sustancia_minora_la_base_sin_tocar_el_tipo (j : Jurisdiccion)
    (h : j.exclusion ≤ j.gananciasAdmisiblesNetas) :
    j.base + j.exclusion = j.gananciasAdmisiblesNetas ∧
      j.tipoEfectivo = tipoImpositivoEfectivo j.impuestosCubiertosAjustados
        j.gananciasAdmisiblesNetas := by
  refine ⟨?_, rfl⟩
  unfold Jurisdiccion.base Jurisdiccion.exclusion baseImponibleDeLaJurisdiccion restarTruncado
  exact Nat.sub_add_cancel h

/-- [LIC 15.1] La base nunca supera las ganancias admisibles netas: el precepto pide «el importe
positivo» y la exclusión que no cabe se trunca en cero. -/
theorem la_base_no_supera_las_ganancias_netas (j : Jurisdiccion) :
    j.base ≤ j.gananciasAdmisiblesNetas :=
  la_base_no_supera_las_ganancias _ _ _

/-! ## Paso 4: la exclusión *de minimis* (art. 33) -/

/-- [LIC 33.1] [LIC 49.2] La exclusión *de minimis* juega cuando la entidad constitutiva declarante
ejercita la opción del art. 33.1 —que el art. 49.2 mantiene hasta la renuncia— y la jurisdicción
cumple las dos medias del apartado 1. -/
def excluidaPorDeMinimis (e : Escenario) (j : Jurisdiccion) (c : Criterios := {}) : Bool :=
  e.ejercitaLaOpcionDeMinimis && decide (j.cumpleElDeMinimis c)

example : excluidaPorDeMinimis escenarioDeMinimis escenarioDeMinimis.jurisdiccionEspanola = true := by
  decide
example : excluidaPorDeMinimis escenarioNacional escenarioNacional.jurisdiccionEspanola = false := by
  decide
/-- [LIC 33.1] Sin ejercitar la opción no hay exclusión, por pequeña que sea la jurisdicción. -/
example : excluidaPorDeMinimis { escenarioDeMinimis with ejercitaLaOpcionDeMinimis := false }
    escenarioDeMinimis.jurisdiccionEspanola = false := by decide
/-- [LIC 33.1.a] Diez millones de euros exactos de ingresos medios no quedan por debajo del
umbral. -/
example : excluidaPorDeMinimis escenarioDeMinimis
    jurisdiccionConDiezMillonesDeIngresosMedios = false := by decide
/-- [LIC 33.1.b] Una pérdida media de cinco millones de euros tampoco es un resultado «inferior a un
millón». -/
example : excluidaPorDeMinimis escenarioDeMinimis jurisdiccionConPerdidaMediaDeCincoMillones =
    false := by decide
/-- [LIC 33.1.b] Con la lectura literal del criterio —el importe con signo— esa pérdida sí
excluye. -/
example : excluidaPorDeMinimis escenarioDeMinimis jurisdiccionConPerdidaMediaDeCincoMillones
    { deLaLey := { deMinimisPorValorAbsoluto := false } } = true := by decide

/-- [LIC 33.1] Sin la opción no hay exclusión por *de minimis*: la entidad declarante la ejercita
anualmente y el flujo no la presume. -/
theorem sin_la_opcion_no_hay_de_minimis (e : Escenario) (j : Jurisdiccion) (c : Criterios)
    (h : e.ejercitaLaOpcionDeMinimis = false) : excluidaPorDeMinimis e j c = false := by
  simp [excluidaPorDeMinimis, h]

/-- [LIC 33.1] Las dos medias del precepto son conjuntas: cumplir la de ingresos no basta. -/
theorem las_dos_medias_son_conjuntas (e : Escenario) (j : Jurisdiccion) (c : Criterios)
    (h : ¬ ExclusionDeMinimis j.ingresosMedios j.gananciasMedias c.deLaLey) :
    excluidaPorDeMinimis e j c = false := by
  unfold excluidaPorDeMinimis
  by_cases ho : e.ejercitaLaOpcionDeMinimis = true
  · rw [ho]
    simp [Jurisdiccion.cumpleElDeMinimis, h]
  · simp [ho]

/-! ## Paso 5: la modalidad (arts. 6, 24, 26 y 28) -/

/-- [LIC 6.2] [LIC 24.2] Es contribuyente del impuesto complementario nacional la entidad sujeto pasivo
cuyo tipo efectivo en territorio español existe, queda por debajo del 15 por ciento y no está excluida
por *de minimis*. -/
def esContribuyenteDelNacional (e : Escenario) (c : Criterios := {}) : Bool :=
  (match tipoEfectivoEnEspana e with
    | none => false
    | some t =>
      decide (ImpuestoComplementario.EsContribuyenteDelNacional e.entidad e.periodosPrevios t)) &&
    !excluidaPorDeMinimis e e.jurisdiccionEspanola c

/-- [LIC 6.3] Es contribuyente del impuesto complementario primario la entidad que lo es por la matriz
última, por una intermedia o por una parcialmente participada, con rentas de bajo nivel en otras
jurisdicciones. -/
def esContribuyenteDelPrimario (e : Escenario) : Bool :=
  decide (ImpuestoComplementario.EsContribuyenteDelPrimario e.entidad e.periodosPrevios e.primario)

/-- [LIC 6.4] [LIC 28.1] Es contribuyente del impuesto complementario secundario la entidad de un grupo
**multinacional** —el apartado 4 no alcanza a los grupos nacionales de gran magnitud— no excluida y no
inversora, cuando concurre alguno de los motivos del apartado 4. -/
def esContribuyenteDelSecundario (e : Escenario) : Bool :=
  decide (e.claseDeGrupo = ModalidadGrupo.multinacional) &&
    decide (ImpuestoComplementario.EsContribuyenteDelSecundario e.entidad e.periodosPrevios
      e.motivosDelSecundario)

example : esContribuyenteDelNacional escenarioNacional = true := by decide
/-- [LIC 6.2] Con un tipo efectivo del 15 por ciento no hay contribuyente del nacional. -/
example : esContribuyenteDelNacional escenarioTipoAlto = false := by decide
/-- [LIC 33.1] Excluida la jurisdicción por *de minimis*, tampoco. -/
example : esContribuyenteDelNacional escenarioDeMinimis = false := by decide
/-- [LIC 6.3] La matriz última con rentas de bajo nivel ajenas es contribuyente del primario. -/
example : esContribuyenteDelPrimario escenarioPrimario = true := by decide
/-- [LIC 6.3] La misma matriz sin rentas de bajo nivel en otras jurisdicciones, no. -/
example : esContribuyenteDelPrimario { escenarioPrimario with primario := {} } = false := by decide
/-- [LIC 6.4] El grupo multinacional con la matriz fuera de toda regla admisible es contribuyente del
secundario. -/
example : esContribuyenteDelSecundario escenarioSecundario = true := by decide
/-- [LIC 6.4] El mismo grupo sin motivos del apartado 4, no. -/
example : esContribuyenteDelSecundario { escenarioSecundario with motivosDelSecundario := [] } =
    false := by decide
/-- [LIC 28.4] La entidad de inversión tampoco queda sujeta al secundario. -/
example : esContribuyenteDelSecundario { escenarioSecundario with
    entidad := { escenarioSecundario.entidad with esEntidadDeInversion := true } } = false := by decide

/-- [LIC 6.4] El grupo nacional de gran magnitud no está sujeto al impuesto complementario secundario:
el apartado 4 habla de las entidades de «un grupo multinacional», y el punto 26 del art. 5 define el
grupo nacional de gran magnitud como aquel en el que todas las entidades radican en territorio
español. -/
theorem el_grupo_nacional_no_tiene_secundario (e : Escenario)
    (h : e.claseDeGrupo = ModalidadGrupo.nacionalDeGranMagnitud) :
    esContribuyenteDelSecundario e = false := by
  simp [esContribuyenteDelSecundario, h]

/-- [LIC 22.1] Sin tipo efectivo —porque no hay ganancias admisibles netas— no hay contribuyente del
impuesto complementario nacional: el art. 22.1 no calcula tipo para esa jurisdicción. -/
theorem sin_tipo_efectivo_no_hay_nacional (e : Escenario) (c : Criterios)
    (h : tipoEfectivoEnEspana e = none) : esContribuyenteDelNacional e c = false := by
  simp [esContribuyenteDelNacional, h]

/-- [LIC 6.2] Un tipo efectivo que llega al 15 por ciento deja fuera al contribuyente del nacional. -/
theorem con_tipo_efectivo_alto_no_hay_nacional (e : Escenario) (c : Criterios) (t : PuntosBasicos)
    (ht : tipoEfectivoEnEspana e = some t) (h : tipoImpositivoMinimo ≤ t) :
    esContribuyenteDelNacional e c = false := by
  unfold esContribuyenteDelNacional
  rw [ht]
  simp [ImpuestoComplementario.EsContribuyenteDelNacional, Nat.not_lt_of_le h]

/-- [LIC 6.2] [LIC 6.3] [LIC 6.4] Las modalidades que el flujo declara exigibles en el período, en el
orden de prelación de los apartados 2, 3 y 4 del art. 6. -/
def modalidadesExigibles (e : Escenario) (c : Criterios := {}) : List Modalidad :=
  (if enElAmbito e && esContribuyenteDelNacional e c then [Modalidad.nacional] else []) ++
    (if enElAmbito e && esContribuyenteDelPrimario e then [Modalidad.primario] else []) ++
      (if enElAmbito e && esContribuyenteDelSecundario e then [Modalidad.secundario] else [])

example : modalidadesExigibles escenarioNacional = [.nacional] := by decide
example : modalidadesExigibles escenarioPrimario = [.primario] := by decide
example : modalidadesExigibles escenarioSecundario = [.secundario] := by decide
/-- [LIC 6.1] Fuera del ámbito no se exige ninguna modalidad. -/
example : modalidadesExigibles escenarioFueraDelAmbito = [] := by decide

/-! ## Paso 6: la cuota complementaria (arts. 24, 26, 27 y 29) -/

/-- [LIC 6.2] [LIC 25.1] Cuota del impuesto complementario nacional: el impuesto de la jurisdicción
española, que es el tipo de gravamen sobre la base del art. 15.1. -/
def cuotaNacional (e : Escenario) (c : Criterios := {}) : Centimos :=
  if enElAmbito e && esContribuyenteDelNacional e c then e.jurisdiccionEspanola.impuesto else 0

/-- [LIC 26.1] [LIC 26.2] Impuesto complementario de la jurisdicción de bajo nivel que sirve de base al
primario, ya pasado por la exclusión *de minimis* de esa jurisdicción cuando el criterio la extiende al
primario. -/
def impuestoDeLaJurisdiccionDeBajoNivel (e : Escenario) (c : Criterios := {}) : Centimos :=
  if c.deMinimisAlcanzaAlPrimario && excluidaPorDeMinimis e e.jurisdiccionDeBajoNivel c then 0
  else e.jurisdiccionDeBajoNivel.impuesto

/-- [LIC 26.1] [LIC 26.2] [LIC 27] Cuota del impuesto complementario primario: el impuesto de la
entidad de bajo nivel en la proporción que corresponde a la matriz, minorado en la parte atribuible a
otra matriz sujeta a una regla de inclusión admisible. -/
def cuotaPrimaria (e : Escenario) (c : Criterios := {}) : Centimos :=
  if enElAmbito e && esContribuyenteDelPrimario e then
    primarioTrasCompensacion
      (impuestoComplementarioPrimarioDeLaEntidad (impuestoDeLaJurisdiccionDeBajoNivel e c)
        e.gananciasDeLaEntidadDeBajoNivel e.gananciasDeOtrosTitulares)
      e.parteAtribuibleALaIntermedia
  else 0

/-- [LIC 29.1] [LIC 29.2] [LIC 29.5] Cuota del impuesto complementario secundario: el importe total de
los impuestos de las entidades de bajo nivel multiplicado por el porcentaje de la regla de beneficios
insuficientemente gravados de territorio español, el 50 por ciento de los trabajadores más el 50 por
ciento de los activos materiales. -/
def cuotaSecundaria (e : Escenario) : Centimos :=
  if enElAmbito e && esContribuyenteDelSecundario e then
    impuestoSecundarioAtribuidoAEspana (importeTotalDelSecundario e.impuestosDeLasEntidadesDeBajoNivel)
      e.trabajadoresEnEspana e.trabajadoresTotales e.activosEnEspana e.activosTotales
  else 0

/-- [LIC 24.1] Cuota del Impuesto Complementario de la entidad radicada en territorio español: la suma
de las cuotas del nacional, del primario y del secundario que la cadena declara exigibles. -/
def cuotaDelFlujo (e : Escenario) (c : Criterios := {}) : Centimos :=
  cuotaDelImpuestoComplementario (cuotaNacional e c) (cuotaPrimaria e c) (cuotaSecundaria e)

example : cuotaNacional escenarioNacional = euros 425000 := by decide
/-- [LIC 33.1] El *de minimis* deja la cuota nacional en cero sin tocar la base ni el tipo. -/
example : cuotaNacional escenarioDeMinimis = 0 := by decide
/-- [LIC 23] Con un tipo efectivo del 20 por ciento no hay cuota nacional. -/
example : cuotaNacional escenarioTipoAlto = 0 := by decide
/-- [LIC 6.1] Fuera del ámbito tampoco. -/
example : cuotaNacional escenarioFueraDelAmbito = 0 := by decide
/-- [LIC 26.1] [LIC 26.2] [LIC 27] El primario: 50.000 € de impuesto de la entidad de bajo nivel al 60
por ciento que corresponde a la matriz, menos 10.000 € de compensación. -/
example : cuotaPrimaria escenarioPrimario = euros 20000 := by decide
/-- [LIC 29.1] [LIC 29.5] El secundario: 1.000.000 € de importe total al 50 por ciento de
porcentaje. -/
example : cuotaSecundaria escenarioSecundario = euros 500000 := by decide
example : cuotaDelFlujo escenarioNacional = euros 425000 := by decide
example : cuotaDelFlujo escenarioPrimario = euros 20000 := by decide
example : cuotaDelFlujo escenarioSecundario = euros 500000 := by decide
/-- [LIC 33.1] [LIC 26.1] Con la exclusión extendida al primario, la cuota de una jurisdicción de bajo
nivel excluida es cero. -/
example : cuotaDelFlujo escenarioPrimarioDeMinimis = 0 := by decide

/-- [LIC 24.1] La cuota del flujo es la suma de las tres modalidades, sin ninguna otra partida. -/
theorem la_cuota_suma_las_tres_modalidades (e : Escenario) (c : Criterios) :
    cuotaDelFlujo e c = cuotaNacional e c + (cuotaPrimaria e c + cuotaSecundaria e) := by
  unfold cuotaDelFlujo cuotaDelImpuestoComplementario
  exact Nat.add_assoc _ _ _

/-- [LIC 24.5] Cuota del Impuesto Complementario que corresponde a cada entidad constitutiva radicada en
territorio español: el impuesto de la jurisdicción por la proporción entre sus ganancias admisibles y
las ganancias admisibles agregadas de la jurisdicción. -/
def cuotaDeLaEntidad (e : Escenario) (gananciasDeLaEntidad : Centimos) (c : Criterios := {}) :
    Centimos :=
  impuestoComplementarioDeLaEntidad (cuotaNacional e c) gananciasDeLaEntidad
    e.jurisdiccionEspanola.gananciasAdmisibles

/-- [LIC 24.5] Una entidad con 2.000.000 € de los 10.000.000 € de ganancias agregadas soporta el 20 por
ciento de los 425.000 € de la jurisdicción. -/
example : cuotaDeLaEntidad escenarioNacional (euros 2000000) = euros 85000 := by decide
/-- [LIC 24.5] [LIC 33.1] Excluida la jurisdicción por *de minimis*, ninguna de sus entidades soporta
cuota. -/
example : cuotaDeLaEntidad escenarioDeMinimis (euros 2000000) = 0 := by decide

/-- [LIC 24.5] La cuota de una entidad constitutiva no supera el impuesto de su jurisdicción mientras sus
ganancias admisibles no superen las agregadas: es un reparto, no una suma. -/
theorem la_cuota_de_la_entidad_no_supera_la_de_la_jurisdiccion (e : Escenario) (c : Criterios)
    (ganancias : Centimos) (h : ganancias ≤ e.jurisdiccionEspanola.gananciasAdmisibles) :
    cuotaDeLaEntidad e ganancias c ≤ cuotaNacional e c := by
  unfold cuotaDeLaEntidad impuestoComplementarioDeLaEntidad parteProporcional
  by_cases hga : e.jurisdiccionEspanola.gananciasAdmisibles = 0
  · simp [hga]
  · rw [ite_eq_right (c := e.jurisdiccionEspanola.gananciasAdmisibles = 0) hga]
    refine Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left _ h)) (Nat.le_of_eq ?_)
    exact Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hga)

/-- [LIC 33.1] Excluida la jurisdicción española por *de minimis*, la cuota nacional es cero aunque el
tipo efectivo esté por debajo del mínimo y la base sea positiva. -/
theorem el_de_minimis_apaga_el_nacional (e : Escenario) (c : Criterios)
    (h : excluidaPorDeMinimis e e.jurisdiccionEspanola c = true) : cuotaNacional e c = 0 := by
  simp [cuotaNacional, esContribuyenteDelNacional, h]

/-- [LIC 6.1] Sin ámbito no hay cuota de ninguna de las tres modalidades. -/
theorem sin_ambito_no_hay_cuota (e : Escenario) (c : Criterios) (h : enElAmbito e = false) :
    cuotaDelFlujo e c = 0 ∧ modalidadesExigibles e c = [] := by
  have h1 : (enElAmbito e && esContribuyenteDelNacional e c) = false := by simp [h]
  have h2 : (enElAmbito e && esContribuyenteDelPrimario e) = false := by simp [h]
  have h3 : (enElAmbito e && esContribuyenteDelSecundario e) = false := by simp [h]
  refine ⟨?_, by simp [modalidadesExigibles, h1, h2, h3]⟩
  simp [cuotaDelFlujo, cuotaNacional, cuotaPrimaria, cuotaSecundaria, h1, h2, h3,
    cuotaDelImpuestoComplementario]

/-- [LIC 6.1] [LIC 6.2] [LIC 6.3] [LIC 6.4] Si no hay contribuyente por ninguna de las tres
modalidades, no se exige ninguna y la cuota es cero. -/
theorem sin_contribuyente_no_hay_modalidad_ni_cuota (e : Escenario) (c : Criterios)
    (hn : esContribuyenteDelNacional e c = false) (hp : esContribuyenteDelPrimario e = false)
    (hs : esContribuyenteDelSecundario e = false) :
    modalidadesExigibles e c = [] ∧ cuotaDelFlujo e c = 0 := by
  have h1 : (enElAmbito e && esContribuyenteDelNacional e c) = false := by simp [hn]
  have h2 : (enElAmbito e && esContribuyenteDelPrimario e) = false := by simp [hp]
  have h3 : (enElAmbito e && esContribuyenteDelSecundario e) = false := by simp [hs]
  refine ⟨by simp [modalidadesExigibles, h1, h2, h3], ?_⟩
  simp [cuotaDelFlujo, cuotaNacional, cuotaPrimaria, cuotaSecundaria, h1, h2, h3,
    cuotaDelImpuestoComplementario]

/-- `aplicarPuntosBasicos` no decrece al crecer el importe: es un producto truncado al céntimo, de modo
que minorar la base nunca aumenta la cuota. -/
theorem aplicarPuntosBasicos_mono (a b : Centimos) (pb : PuntosBasicos) (h : a ≤ b) :
    aplicarPuntosBasicos a pb ≤ aplicarPuntosBasicos b pb := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- [LIC 24.4] La cuota nacional nunca supera el tipo de gravamen aplicado a las ganancias admisibles
netas: la exclusión de sustancia solo puede reducir la base del art. 15.1. -/
theorem la_cuota_nacional_no_supera_el_tipo_por_las_ganancias (e : Escenario) (c : Criterios) :
    cuotaNacional e c ≤
      aplicarPuntosBasicos e.jurisdiccionEspanola.gananciasAdmisiblesNetas
        e.jurisdiccionEspanola.tipoDeGravamen := by
  unfold cuotaNacional Jurisdiccion.impuesto
  split
  · rw [impuesto_sin_nacional_ajeno]
    simp only [Nat.add_zero]
    exact aplicarPuntosBasicos_mono _ _ _ (la_base_no_supera_las_ganancias _ _ _)
  · exact Nat.zero_le _

/-- [LIC 27] La cuota del primario no supera el impuesto que corresponde a las rentas de la
jurisdicción de bajo nivel, porque la compensación se trunca en cero. -/
theorem la_cuota_primaria_no_supera_el_impuesto_de_bajo_nivel (e : Escenario) (c : Criterios) :
    cuotaPrimaria e c ≤
      impuestoComplementarioPrimarioDeLaEntidad (impuestoDeLaJurisdiccionDeBajoNivel e c)
        e.gananciasDeLaEntidadDeBajoNivel e.gananciasDeOtrosTitulares := by
  unfold cuotaPrimaria
  split
  · exact la_compensacion_no_es_negativa _ _
  · exact Nat.zero_le _

/-- [LIC 29.10] Con toda la plantilla y todos los activos materiales en territorio español el
porcentaje de la regla es el cien por cien, de modo que el secundario atribuido es el importe
total. -/
theorem con_todo_en_espana_el_secundario_es_el_importe_total (importe : Centimos)
    (trabajadores activos : Nat) (h1 : 0 < trabajadores) (h2 : 0 < activos) :
    impuestoSecundarioAtribuidoAEspana importe trabajadores trabajadores activos activos =
      importe := by
  unfold impuestoSecundarioAtribuidoAEspana
  rw [ImpuestoComplementario.todo_en_espana_atribuye_el_importe_total trabajadores activos h1 h2]
  unfold aplicarPuntosBasicos
  exact Nat.mul_div_cancel importe (by decide : 0 < 10000)

/-! ## Paso 7: los plazos de la DT 5ª (arts. 47.6 y 50.1) -/

/-- [LIC DT5.1] [LIC DT5.2] El período es el de transición —el que alarga las dos declaraciones al
decimoctavo mes— cuando es el primero en el que el grupo entra en el ámbito de una regla de inclusión
de rentas o de beneficios insuficientemente gravados admisible. -/
def esPeriodoDeTransicion (e : Escenario) (c : Criterios := {}) : Bool :=
  if c.transicionDesdeLaPrimeraReglaAdmisible then e.primerPeriodoEnReglaAdmisible
  else e.primerPeriodoEnLaLey

/-- [LIC 47.6] [LIC DT5.1] Vencimiento de la declaración informativa, en días naturales desde el último
día del período impositivo. -/
def vencimientoDeLaInformativa (e : Escenario) (c : Criterios := {}) : Nat :=
  diasNaturalesHastaElVencimientoDeLaInformativa (esPeriodoDeTransicion e c)

/-- [LIC 50.1] [LIC DT5.2] Vencimiento de la declaración tributaria, veinticinco días naturales después
del de la informativa. -/
def vencimientoDeLaTributaria (e : Escenario) (c : Criterios := {}) : Nat :=
  diasNaturalesHastaElVencimientoDeLaTributaria (esPeriodoDeTransicion e c)

example : esPeriodoDeTransicion escenarioNacional = false := by decide
example : vencimientoDeLaInformativa escenarioNacional = 450 := by decide
example : vencimientoDeLaTributaria escenarioNacional = 475 := by decide
example : esPeriodoDeTransicion escenarioDeTransicion = true := by decide
example : vencimientoDeLaInformativa escenarioDeTransicion = 540 := by decide
example : vencimientoDeLaTributaria escenarioDeTransicion = 565 := by decide
/-- [LIC 50.1] También en el período de transición lo que separa las dos declaraciones son los
veinticinco días naturales del art. 50.1. -/
example : vencimientoDeLaTributaria escenarioDeTransicion - vencimientoDeLaInformativa
    escenarioDeTransicion = 25 := by decide

/-- [LIC DT5.1] [LIC DT5.2] En el período de transición la informativa vence a los 540 días naturales y
la tributaria a los 565, frente a los 450 y 475 del período ordinario. -/
theorem los_plazos_de_la_cadena :
    vencimientoDeLaInformativa escenarioNacional = 450 ∧
      vencimientoDeLaTributaria escenarioNacional = 475 ∧
        vencimientoDeLaInformativa escenarioDeTransicion = 540 ∧
          vencimientoDeLaTributaria escenarioDeTransicion = 565 := by
  decide

/-- [LIC 47.6] [LIC 50.1] [LIC DT5.1] [LIC DT5.2] La declaración tributaria vence siempre veinticinco
días naturales después de la informativa, sea cual sea el período. -/
theorem la_tributaria_vence_veinticinco_dias_despues (e : Escenario) (c : Criterios) :
    vencimientoDeLaTributaria e c = vencimientoDeLaInformativa e c + 25 := by
  unfold vencimientoDeLaTributaria vencimientoDeLaInformativa
  rw [diasNaturalesHastaElVencimientoDeLaTributaria, diasNaturalesDeLaDeclaracionTributaria]

/-- [LIC DT5.1] [LIC DT5.2] El período de transición alarga los dos plazos al decimoctavo mes. -/
theorem el_periodo_de_transicion_alarga_los_plazos (e : Escenario) (c : Criterios)
    (h : esPeriodoDeTransicion e c = true) :
    vencimientoDeLaInformativa e c = 540 ∧ vencimientoDeLaTributaria e c = 565 := by
  have hi : vencimientoDeLaInformativa e c = 540 := by
    unfold vencimientoDeLaInformativa
    rw [h]
    decide
  have ht : vencimientoDeLaTributaria e c = 565 := by
    unfold vencimientoDeLaTributaria
    rw [h]
    decide
  exact ⟨hi, ht⟩

/-- [LIC DT5.1] El criterio de la transición cambia el vencimiento: un grupo que soporta una regla de
inclusión admisible ajena desde 2024 y entra en el ámbito de esta ley en 2026 no estrena el
decimoctavo mes, y si se le concediera la declaración informativa vencería 90 días naturales más
tarde. -/
theorem el_criterio_de_la_transicion_cambia_el_plazo :
    vencimientoDeLaInformativa escenarioConReglaAjenaPrevia = 450 ∧
      vencimientoDeLaInformativa escenarioConReglaAjenaPrevia
        { transicionDesdeLaPrimeraReglaAdmisible := false } = 540 := by
  decide

/-! ## Escenario 1: la cadena completa de un grupo nacional que liquida por el nacional

El recorrido en un solo escenario: dos períodos de 800 y 900 millones sobre el umbral, un tipo
efectivo del 10 por ciento, la exclusión de sustancia del período que empieza en 2034 y 425.000 € de
cuota nacional dentro del plazo ordinario. -/

example : escenarioNacional.jurisdiccionEspanola.impuesto = euros 425000 := by decide
example : excluidaPorDeMinimis escenarioNacional escenarioNacional.jurisdiccionEspanola = false := by
  decide

/-- [LIC 6.1] [LIC 22.1] [LIC 15.1] [LIC 24.4] [LIC 47.6] El flujo completo del grupo nacional: entra
en el ámbito por dos de cuatro períodos, tiene un tipo efectivo del 10 por ciento, la exclusión de
sustancia le deja una base de 8.500.000 €, la cuota nacional es de 425.000 € y la declaración
informativa vence a los 450 días naturales. -/
theorem el_flujo_completo_del_grupo_nacional :
    enElAmbito escenarioNacional = true ∧
      tipoEfectivoEnEspana escenarioNacional = some 1000 ∧
        escenarioNacional.jurisdiccionEspanola.base = euros 8500000 ∧
          cuotaDelFlujo escenarioNacional = euros 425000 ∧
            vencimientoDeLaInformativa escenarioNacional = 450 := by
  decide

/-- [LIC 22.1] [LIC 23] [LIC 24.4] La cuota nacional es el producto del tipo de gravamen por la base:
el 5 por ciento —la diferencia entre el 15 y el 10— de los 8.500.000 € que quedan tras la
exclusión. -/
theorem la_cuota_es_el_tipo_por_la_base :
    cuotaDelFlujo escenarioNacional =
      aplicarPuntosBasicos escenarioNacional.jurisdiccionEspanola.base (1500 - 1000) := by
  decide

/-! ## Escenario 2: la exclusión *de minimis* apaga la cuota sin tocar el tipo ni la base

La misma jurisdicción con 9.000.000 € de ingresos medios y 500.000 € de resultado medio: el tipo
efectivo sigue en el 10 por ciento y la base en 8.500.000 €, pero la cuota es cero. -/

example : tipoEfectivoEnEspana escenarioDeMinimis = some 1000 := by decide
example : escenarioDeMinimis.jurisdiccionEspanola.base = euros 8500000 := by decide
example : enElAmbito escenarioDeMinimis = true := by decide

/-- [LIC 33.1] La exclusión *de minimis* no cambia el tipo efectivo ni la base: solo pone a cero el
impuesto que corresponde a las entidades de la jurisdicción. -/
theorem el_de_minimis_no_cambia_el_tipo_ni_la_base :
    tipoEfectivoEnEspana escenarioDeMinimis = tipoEfectivoEnEspana escenarioNacional ∧
      escenarioDeMinimis.jurisdiccionEspanola.base =
        escenarioNacional.jurisdiccionEspanola.base ∧
        cuotaDelFlujo escenarioDeMinimis = 0 ∧ cuotaDelFlujo escenarioNacional = euros 425000 := by
  decide

/-! ## Escenarios 3 y 4: la tabla de la DT 2ª desplazada y la opción de no aplicar la exclusión

La misma sustancia —10.000.000 € de nóminas y 20.000.000 € de activos materiales— excluye 2.600.000 €
si el período empieza en 2024, 1.500.000 € si empieza en 2034 y nada si el grupo opta por no
aplicarla. -/

example : cuotaDelFlujo escenarioSustanciaDe2024 = euros 370000 := by decide
example : cuotaDelFlujo escenarioSinSustancia = euros 500000 := by decide

/-- [LIC DT2.1] [LIC DT2.2] La tabla transitoria cambia la cuota: la misma sustancia deja 425.000 € de
cuota en el período que empieza en 2034, 370.000 € en el de 2024 y 500.000 € si no se aplica. -/
theorem la_dt2_cambia_la_cuota :
    cuotaDelFlujo escenarioSustanciaDe2024 = euros 370000 ∧
      cuotaDelFlujo escenarioNacional = euros 425000 ∧
        cuotaDelFlujo escenarioSinSustancia = euros 500000 := by
  decide

/-! ## Escenarios 5 y 6: lo que deja fuera del ámbito

Un solo período por encima de los 750 millones, o una entidad excluida del art. 7, apagan la cadena
entera. -/

example : modalidadesExigibles escenarioFueraDelAmbito = [] := by decide
example : cuotaDelFlujo escenarioFueraDelAmbito = 0 := by decide
example : cuotaDelFlujo escenarioEntidadExcluida = 0 := by decide
example : cuotaNacional escenarioEntidadExcluida = 0 := by decide

/-- [LIC 6.1] [LIC 7] Ni el grupo que solo supera el umbral en uno de los cuatro períodos ni la entidad
excluida liquidan nada, aunque el tipo efectivo sea del 10 por ciento y la base de 8.500.000 €. -/
theorem sin_ambito_la_cadena_no_liquida :
    cuotaDelFlujo escenarioFueraDelAmbito = 0 ∧ cuotaDelFlujo escenarioEntidadExcluida = 0 ∧
      tipoEfectivoEnEspana escenarioFueraDelAmbito = some 1000 := by
  decide

/-! ## Escenario 7: el tipo efectivo por encima del mínimo

2.000.000 € de impuestos cubiertos ajustados sobre 10.000.000 € de ganancias dan un 20 por ciento: no
hay tipo de gravamen y la cuota se apaga sin que la base cambie. -/

example : escenarioTipoAlto.jurisdiccionEspanola.base = euros 8500000 := by decide
example : escenarioTipoAlto.jurisdiccionEspanola.tipoDeGravamen = 0 := by decide
example : modalidadesExigibles escenarioTipoAlto = [] := by decide

/-- [LIC 23] Un tipo efectivo por encima del mínimo deja la base intacta y el tipo de gravamen en
cero: el impuesto no se liquida. -/
theorem con_tipo_por_encima_del_minimo_no_hay_cuota :
    escenarioTipoAlto.jurisdiccionEspanola.base = euros 8500000 ∧
      escenarioTipoAlto.jurisdiccionEspanola.tipoDeGravamen = 0 ∧
        cuotaDelFlujo escenarioTipoAlto = 0 := by
  decide

/-! ## Escenario 8: el impuesto complementario primario de la matriz última

La matriz española tributa al 15 por ciento y no debe nada por sus propias rentas; por las de la
jurisdicción de bajo nivel —50.000 € de impuesto complementario— responde del 60 por ciento que le
corresponde, menos 10.000 € de compensación. -/

example : tipoDeGravamenEnEspana escenarioPrimario = 0 := by decide
example : escenarioPrimario.jurisdiccionDeBajoNivel.tipoEfectivo = some 1000 := by decide
example : escenarioPrimario.jurisdiccionDeBajoNivel.impuesto = euros 50000 := by decide
example : proporcionAtribuibleALaMatriz (euros 1000000) (euros 400000) = 6000 := by decide
example : modalidadesExigibles escenarioPrimario = [.primario] := by decide

/-- [LIC 6.3] [LIC 26.1] [LIC 26.2] [LIC 27] El primario de la matriz última: 50.000 € de impuesto de
la entidad de bajo nivel, el 60 por ciento que le corresponde —30.000 €— y 10.000 € de compensación
por la parte atribuible a la intermedia, es decir, 20.000 €. -/
theorem el_primario_de_la_matriz :
    escenarioPrimario.jurisdiccionDeBajoNivel.impuesto = euros 50000 ∧
      cuotaPrimaria escenarioPrimario = euros 20000 ∧
        cuotaNacional escenarioPrimario = 0 := by
  decide

/-- [LIC 6.3] La matriz última no es contribuyente del primario sin rentas de bajo nivel en otras
jurisdicciones: la cuota primaria se apaga aunque el impuesto de la jurisdicción ajena sea
positivo. -/
theorem sin_rentas_de_bajo_nivel_ajenas_no_hay_primario :
    cuotaPrimaria { escenarioPrimario with primario := {} } = 0 := by
  decide

/-! ## Escenario 9: el *de minimis* de la jurisdicción de bajo nivel y el primario

La misma cadena con la jurisdicción de bajo nivel excluida: el criterio decide si el primario se
apaga. -/

example : excluidaPorDeMinimis escenarioPrimarioDeMinimis
    escenarioPrimarioDeMinimis.jurisdiccionDeBajoNivel = true := by decide
example : impuestoDeLaJurisdiccionDeBajoNivel escenarioPrimarioDeMinimis = 0 := by decide
example : cuotaPrimaria escenarioPrimarioDeMinimis = 0 := by decide

/-- [LIC 33.1] Las dos lecturas del criterio no coinciden: con la adoptada, la jurisdicción excluida
no genera primario; con la literal, el primario sobre sus rentas sigue siendo 20.000 €. -/
theorem el_criterio_del_de_minimis_cambia_el_primario :
    cuotaPrimaria escenarioPrimarioDeMinimis = 0 ∧
      cuotaPrimaria escenarioPrimarioDeMinimis { deMinimisAlcanzaAlPrimario := false } =
        euros 20000 := by
  decide

/-! ## Escenario 10: el impuesto complementario secundario

La matriz última radica fuera de toda regla de inclusión admisible: el importe total de 1.000.000 € se
reparte por la fórmula 50/50 de trabajadores y activos, y a España le toca la mitad. -/

example : importeTotalDelSecundario escenarioSecundario.impuestosDeLasEntidadesDeBajoNivel =
    euros 1000000 := by decide
example : porcentajeDeBeneficiosInsuficientementeGravados 500 1000 200 400 = 5000 := by decide
example : modalidadesExigibles escenarioSecundario = [.secundario] := by decide
example : cuotaNacional escenarioSecundario = 0 := by decide

/-- [LIC 6.4] [LIC 29.1] [LIC 29.2] [LIC 29.5] El secundario atribuido a España: 1.000.000 € de
importe total por el 50 por ciento de la fórmula —la mitad de la plantilla y la mitad de los activos
materiales—, es decir, 500.000 €. -/
theorem el_secundario_atribuido_a_espana :
    cuotaSecundaria escenarioSecundario = euros 500000 ∧
      cuotaDelFlujo escenarioSecundario = euros 500000 := by
  decide

/-- [LIC 29.5] El porcentaje de la fórmula es la media de los dos cocientes: con la mitad de la
plantilla —5.000 puntos básicos— y un cuarto de los activos materiales —2.500—, el 37,5 por ciento, y
el secundario baja de 500.000 € a 375.000. -/
theorem la_formula_promedia_los_dos_cocientes :
    porcentajeDeBeneficiosInsuficientementeGravados 500 1000 100 400 = 3750 ∧
      cuotaSecundaria { escenarioSecundario with activosEnEspana := 100 } = euros 375000 := by
  decide

/-- [LIC 6.4] El grupo nacional de gran magnitud no liquida por el secundario aunque concurran los
motivos del apartado 4: la cadena lo deja en cero. -/
theorem el_nacional_no_liquida_el_secundario :
    cuotaSecundaria { escenarioSecundario with
      claseDeGrupo := .nacionalDeGranMagnitud } = 0 := by
  decide

/-! ## Escenarios 11 y 12: los plazos de la DT 5ª

El período de transición alarga las dos declaraciones del decimoquinto al decimoctavo mes; el criterio
decide cuándo es de transición. -/

example : vencimientoDeLaInformativa escenarioNacional = 450 := by decide
example : vencimientoDeLaInformativa escenarioDeTransicion = 540 := by decide
example : vencimientoDeLaInformativa escenarioConReglaAjenaPrevia = 450 := by decide
example : vencimientoDeLaInformativa escenarioConReglaAjenaPrevia
    { transicionDesdeLaPrimeraReglaAdmisible := false } = 540 := by decide

/-- [LIC DT5.1] [LIC DT5.2] [LIC 47.6] [LIC 50.1] La cadena de los plazos: el período de transición
lleva la informativa a los 540 días naturales y la tributaria a los 565, y el período ordinario a los
450 y 475. La cuota no cambia con el plazo. -/
theorem la_cadena_de_los_plazos :
    vencimientoDeLaInformativa escenarioDeTransicion = 540 ∧
      vencimientoDeLaTributaria escenarioDeTransicion = 565 ∧
        vencimientoDeLaInformativa escenarioNacional = 450 ∧
          cuotaDelFlujo escenarioDeTransicion = cuotaDelFlujo escenarioNacional := by
  decide

/-- [LIC DT5.1] El período de transición no es un dato libre: se deriva del primer período en el que el
grupo entra en el ámbito de una regla admisible, y el criterio decide si esa regla puede ser ajena. -/
theorem la_transicion_sale_del_ambito_no_del_dato :
    esPeriodoDeTransicion escenarioDeTransicion = true ∧
      esPeriodoDeTransicion escenarioNacional = false ∧
        esPeriodoDeTransicion escenarioConReglaAjenaPrevia
          { transicionDesdeLaPrimeraReglaAdmisible := false } = true := by
  decide

/-! ## Propuestas para el núcleo

`aplicarPuntosBasicos_mono` es la monotonía de `aplicarPuntosBasicos` en el importe: la necesita
cualquiera que compare dos cuotas calculadas con el mismo porcentaje, no solo este flujo. Su sitio
natural es `LeyEspanola/OtrosTributos/Tipos.lean`, junto a `euros`, `aplicarPuntosBasicos` y
`aplicarPuntosBasicos_cero`; se define aquí porque este módulo solo puede editar su propio fichero.

`porcentajesDelPeriodo` no es candidato al núcleo: ata la tabla de la disposición transitoria segunda al
año en que empieza el período, y esa tabla —y su desplazamiento de un año— son de esta ley y de nadie
más.
-/

end LeyEspanola.OtrosTributos.FlujosPilar2
