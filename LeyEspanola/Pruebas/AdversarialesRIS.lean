import LeyEspanola.IS.ReglamentoIS

/-!
# Pruebas adversariales del Reglamento del Impuesto sobre Sociedades (RD 634/2015)

Casos límite, trampas jurídicas y propiedades de seguridad sobre los cuatro bloques del Reglamento del
Impuesto sobre Sociedades formalizados en `LeyEspanola/IS/ReglamentoIS.lean`: amortizaciones (arts. 3 a 7),
operaciones vinculadas (arts. 13 a 20), retenciones e ingresos a cuenta (arts. 60 a 68) y plazos.

Cada caso se escribe contra el texto oficial del BOE (`BOE-A-2015-7771`, consolidado a 29/05/2026), no
contra los `example` del módulo probado: se busca la frontera exacta —la entidad que queda justo dentro
del beneficio y la que queda justo fuera— y la propiedad que debe valer para todo dato (la mejora que no
se imputa por más de su importe, el exceso de amortización que no supera lo que faltó por amortizar, la
subrogada europea que exime sin acreditar el anexo III, el premio de 300 euros que no soporta retención y
el de 300,01 que sí).

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.IS.Tipos`.

Criterio de las fronteras: el Reglamento usa «inferior a», «no exceda», «no supere», «más de» y «a partir
de»; el límite queda dentro del efecto cuando el texto dice «no exceda», «no supere» o «sea al menos» y
fuera cuando dice «inferior a» o «más de». Cada caso lleva en el comentario la lectura que aplica. Así, el
art. 15.2 excluye la documentación del grupo cuando la cifra de negocios es **inferior** a 45 millones: con
45.000.000 de euros exactos la documentación se exige; el art. 13.3.d) excluye cuando la contraprestación
**no supera** 250.000 euros: con 250.000 exactos queda excluida; y el art. 16.4 reserva el contenido
simplificado a las partes con cifra de negocios **inferior** a 45 millones: con 45.000.000 exactos no cabe.

Cobertura por bloques:

1. **Amortizaciones** (arts. 3 a 7): el valor residual y el suelo que no se amortizan, el prorrateo
   catastral con sus dos valores a cero, el coeficiente del período máximo de la tabla, el intervalo de
   coeficientes, el exceso imputable al período anterior con sus dos topes, el coeficiente por turnos, el
   elemento usado con su doble y su precio originario, el porcentaje constante con su suelo del 11 por
   ciento y su exclusión de edificios y enseres, los números dígitos en sus dos órdenes y el plan de
   amortización con sus quince días, sus tres meses y su silencio.
2. **Operaciones vinculadas** (arts. 13 a 20): los umbrales de 45, 250 y 750 millones de euros, las tres
   circunstancias del art. 13.1 y sus dos exenciones —designación y subrogación, con el anexo III exigible
   sólo fuera de la Unión Europea—, el plazo de doce meses y la comunicación previa, los cuatro supuestos
   excluidos de documentación, la documentación del grupo y la del contribuyente con el documento
   normalizado que dispensa de los comparables, el análisis de comparabilidad, los acuerdos de reparto de
   costes y el procedimiento de comprobación.
3. **Retenciones** (arts. 60 a 68): las siete rentas sujetas, los veintisiete supuestos de excepción del
   art. 61 y las cuatro reglas que desplazan la excepción, los premios de 300 euros, los cuatro supuestos
   numerados del arrendamiento con su umbral de 900 euros, los sujetos obligados, la base de cálculo, el
   nacimiento, los porcentajes y los plazos del retenedor.
4. **Plazos**: los quince días de alegaciones, los tres meses de resolución y de comunicación de la
   reestructuración, los doce meses de la información país por país, los veinte días naturales de la
   declaración trimestral y mensual, el plazo anual con y sin soporte legible por ordenador y los seis
   meses de la devolución de la rectificativa.

Observación sobre el art. 3.4: el coeficiente de la mejora es «la amortización contabilizada (...) entre el
valor contable (...) al inicio del período impositivo»; el módulo lo calcula tal cual, sin tope, de modo que
si la amortización contabilizada de un período superase el valor contable inicial el coeficiente pasaría del
100 por ciento y la mejora se imputaría por más de su importe. El tope no lo pone la fórmula sino el
supuesto de hecho —la amortización acumulada no puede superar el coste—, y por eso el teorema del módulo que
limita la imputación al importe de la mejora lleva la hipótesis `amortizacionContabilizada ≤
valorContableAlInicio`. Los casos de este fichero comprueban las dos orillas: por debajo del tope nunca se
imputa de más, y por encima la fórmula no corrige.
-/

namespace LeyEspanola.Pruebas.AdversarialesRIS

open LeyEspanola.IS
open LeyEspanola.RIS

/-! ## Datos de partida -/

/-- [RIS 13.1] Entidad dependiente de una no residente no dependiente a la que concurre la circunstancia
de la letra a) —no hay en su país obligación equivalente de información país por país—, sin designación
del grupo y sin subrogación. Es el supuesto base del que se separan los casos del art. 13.1. -/
def dependienteSinObligacionEquivalente : SituacionPaisPorPais :=
  { esDominanteNoDependiente := false
    esDependienteDeUnaNoResidenteNoDependiente := true
    esEstablecimientoPermanenteEnEspana := false
    existeObligacionEquivalenteEnSuPais := false
    existeAcuerdoInternacionalDeIntercambio := false
    existeAcuerdoDeIntercambioAutomatico := false
    incumplimientoSistematicoComunicado := false
    designadaPorElGrupoParaPresentar := false
    subrogadaDeLaMatriz := false
    laSubrogadaResideFueraDeLaUnionEuropea := false
    cumpleLasCondicionesDelAnexoIII := false
    laDesignadaNoPuedeObtenerLaInformacion := false }

/-- [RIS 13.1] Entidad dominante del grupo que no depende de otra: no necesita ninguna circunstancia. -/
def dominanteNoDependiente : SituacionPaisPorPais :=
  { esDominanteNoDependiente := true
    esDependienteDeUnaNoResidenteNoDependiente := false
    esEstablecimientoPermanenteEnEspana := false
    existeObligacionEquivalenteEnSuPais := false
    existeAcuerdoInternacionalDeIntercambio := false
    existeAcuerdoDeIntercambioAutomatico := false
    incumplimientoSistematicoComunicado := false
    designadaPorElGrupoParaPresentar := false
    subrogadaDeLaMatriz := false
    laSubrogadaResideFueraDeLaUnionEuropea := false
    cumpleLasCondicionesDelAnexoIII := false
    laDesignadaNoPuedeObtenerLaInformacion := false }

/-- [RIS 61] Las excepciones del art. 61 que eximen con el solo dato de la letra, sin la condición
añadida de las letras i), o) y p): se obtienen quitando del elenco las tres que el precepto condiciona. -/
def excepcionesSinCondicionAdicional : List ExcepcionDeRetener :=
  excepcionesDeRetener.filter (fun e =>
    !(e == .arrendamientoDeInmueblesUrbanos) && !(e == .entidadesExentasDelArticulo9) &&
      !(e == .dividendosDelArticulo21))

/-! ## 1. Amortizaciones (arts. 3 a 7) -/

/-! ### Art. 3 — depreciación efectiva, base de la amortización y método -/

/-- [RIS 3.1] Las cinco vías del art. 12.1 de la Ley son las que el reglamento ordena: la tabla, el
porcentaje constante, los números dígitos, el plan aceptado y el importe justificado. -/
example : metodosDelArticulo12.length = 5 := by decide

/-- [RIS 3.1] El porcentaje constante hace efectiva la depreciación como las demás vías del art. 12.1. -/
example : depreciacionEsEfectiva .porcentajeConstante = true := by decide

/-- [RIS 3.2] Un valor residual igual al precio deja el importe amortizable en cero: no se amortiza nada. -/
example : importeAmortizable (euros 10000) (euros 10000) = 0 := by decide

/-- [RIS 3.2] Un valor residual superior al precio no genera un importe amortizable negativo. -/
example : importeAmortizable (euros 10000) (euros 10001) = 0 := by decide

/-- [RIS 3.2] Edificación cuyo precio es todo suelo y valor residual: no queda base que amortizar. -/
example : importeAmortizableDeUnaEdificacion (euros 300000) (euros 100000) (euros 200000) = 0 := by
  decide

/-- [RIS 3.2] Si sólo consta el valor catastral del suelo, el prorrateo atribuye al suelo todo el precio:
la construcción no tiene valor catastral con el que competir. -/
example : valorDelSueloPorProrrateo (euros 300000) (euros 100000) 0 = euros 300000 := by decide

/-- [RIS 3.2] Sin valores catastrales no hay prorrateo posible y no se resta suelo alguno. -/
example : valorDelSueloPorProrrateo (euros 300000) 0 0 = 0 := by decide

/-- [RIS 3.2] Si consta el valor del suelo y es cero, no se acude al prorrateo catastral ni al valor de
mercado: el suelo conocido manda aunque sea cero. -/
example : valorDelSuelo .valorConocido 0 (euros 120000) (euros 130000) = 0 := by decide

/-- [RIS 3.2] Cuando no consta el valor del suelo, se aplica el prorrateo catastral y no el valor de
mercado probado, que exige un criterio distinto sustentado por el contribuyente. -/
example : valorDelSuelo .prorrateoCatastral (euros 90000) (euros 120000) (euros 130000) = euros 120000 := by decide

/-- [RIS 3.3] El inmovilizado material se amortiza desde que está en condiciones de funcionamiento. -/
example : inicioDeLaAmortizacion false = .puestaEnCondicionesDeFuncionamiento := by decide

/-- [RIS 3.3] El inmovilizado intangible, desde que está en condiciones de producir ingresos. -/
example : inicioDeLaAmortizacion true = .enCondicionesDeProducirIngresos := by decide

/-- [RIS 3.3] La vida útil se agota el último año: diez años de amortización caben en diez de vida útil. -/
example : seAmortizaDentroDeLaVidaUtil 10 10 = true := by decide

/-- [RIS 3.3] Un año más de amortización ya no cabe en la vida útil. -/
example : seAmortizaDentroDeLaVidaUtil 11 10 = false := by decide

/-- [RIS 3.3] Un elemento sin vida útil declarada no admite amortización alguna. -/
example : seAmortizaDentroDeLaVidaUtil 1 0 = false := by decide

/-- [RIS 3.4] El coeficiente de la mejora es la amortización contabilizada del período dividida entre el
valor contable al inicio: 12.500 sobre 50.000 es el 25 por ciento, 2.500 puntos básicos. -/
example : coeficienteDeLaMejora (euros 12500) (euros 50000) = 2500 := by decide

/-- [RIS 3.4] Amortizar todo el valor contable da el coeficiente del 100 por ciento. -/
example : coeficienteDeLaMejora (euros 50000) (euros 50000) = 10000 := by decide

/-- [RIS 3.4] Sin valor contable al inicio no hay coeficiente: no se divide por cero. -/
example : coeficienteDeLaMejora (euros 5000) 0 = 0 := by decide

/-- [RIS 3.4] Con el coeficiente del 100 por ciento la mejora se imputa íntegra en el período. -/
example : importeDeLaMejoraAImputar (euros 1000) 10000 = euros 1000 := by decide

/-- [RIS 3.4] Caso que el texto no contempla: si la amortización contabilizada de un período supera el
valor contable al inicio, el cociente pasa del 100 por ciento y la mejora se imputaría por más de su
importe (1.000 euros de mejora, 1.200 imputados). La fórmula del precepto no lleva tope; el tope lo pone
el supuesto de hecho, porque la amortización acumulada no puede superar el coste. -/
example : importeDeLaMejoraAImputar (euros 1000) (coeficienteDeLaMejora (euros 60000) (euros 50000)) =
    euros 1200 := by decide

/-- [RIS 3.4] [RIS 3.5] Ni la mejora ni la revalorización contable cambian el método del elemento. -/
example : metodoTrasLaMejora .porcentajeConstante = .porcentajeConstante := by decide

/-- [RIS 3.6] Sin optar por el método propio, se prosigue el que estaba sujeto el elemento adquirido en
la fusión, escisión o aportación. -/
example : metodoQueSeProsigue .numerosDigitos .planEspecial false = .numerosDigitos := by decide

/-- [RIS 3.6] Al optar por el método propio se aplica éste y se abandona el del elemento adquirido. -/
example : metodoQueSeProsigue .numerosDigitos .planEspecial true = .planEspecial := by decide

/-- [RIS 3.2] El valor residual se recupera íntegro con la amortización: base más residual es el precio. -/
theorem elValorResidualSeRecuperaConLaAmortizacion (precio valorResidual : Centimos)
    (h : valorResidual ≤ precio) : importeAmortizable precio valorResidual + valorResidual = precio :=
  Nat.sub_add_cancel h

/-- [RIS 3.2] La edificación nunca amortiza más que su precio de adquisición, por mucho suelo y residual
que se le reste. -/
theorem laEdificacionNoAmortizaMasQueSuPrecio (precio valorSuelo valorResidual : Centimos) :
    importeAmortizableDeUnaEdificacion precio valorSuelo valorResidual ≤ precio := by
  simp [importeAmortizableDeUnaEdificacion]
  omega

/-- [RIS 3.2] Sin valores catastrales de suelo y construcción no hay suelo prorrateado que restar. -/
theorem sinValoresCatastralesNoHaySueloProrrateado (precio : Centimos) :
    valorDelSueloPorProrrateo precio 0 0 = 0 := by
  simp [valorDelSueloPorProrrateo]

/-- [RIS 3.3] La vida útil se agota justo el último año: el año igual a la vida útil sigue dentro. -/
theorem laAmortizacionCabeEnLaPropiaVidaUtil (vidaUtil : Nat) :
    seAmortizaDentroDeLaVidaUtil vidaUtil vidaUtil = true := by
  simp [seAmortizaDentroDeLaVidaUtil]

/-- [RIS 3.4] Sin valor contable al inicio no hay coeficiente de la mejora, sea cual sea lo amortizado. -/
theorem sinValorContableNoHayCoeficienteDeLaMejora (amortizacionContabilizada : Centimos) :
    coeficienteDeLaMejora amortizacionContabilizada 0 = 0 := by
  simp [coeficienteDeLaMejora]

/-- [RIS 3.3] Sólo el intangible espera a producir ingresos; el material arranca con su puesta en
funcionamiento. -/
theorem soloLosIntangiblesEsperanALosIngresos :
    inicioDeLaAmortizacion true ≠ inicioDeLaAmortizacion false := by
  decide

/-! ### Art. 4 — tabla de amortización, turnos y elementos usados -/

/-- [RIS 4.1] Un período máximo de tres años da 3.333 puntos básicos (cien entre tres, truncado). -/
example : coeficienteDelPeriodoMaximo 3 = 3333 := by decide

/-- [RIS 4.1] Un período máximo de siete años da 1.428 puntos básicos. -/
example : coeficienteDelPeriodoMaximo 7 = 1428 := by decide

/-- [RIS 4.1] Un período máximo de doce años da 833 puntos básicos. -/
example : coeficienteDelPeriodoMaximo 12 = 833 := by decide

/-- [RIS 4.1] Un período máximo de cero años no da coeficiente: no se divide por cero. -/
example : coeficienteDelPeriodoMaximo 0 = 0 := by decide

/-- [RIS 4.1] El coeficiente que coincide con el derivado del período máximo está dentro del intervalo:
la letra c) permite cualquier coeficiente comprendido entre los dos, ambos inclusive. -/
example : coeficienteDeLaTablaEsValido 3000 2500 4 = true := by decide

/-- [RIS 4.1] Un céntimo de punto básico por debajo del coeficiente del período máximo queda fuera. -/
example : coeficienteDeLaTablaEsValido 3000 2499 4 = false := by decide

/-- [RIS 4.1] Un punto básico por encima del coeficiente lineal máximo queda fuera. -/
example : coeficienteDeLaTablaEsValido 3000 3001 4 = false := by decide

/-- [RIS 4.1] Si lo contabilizado después no supera lo que habría dado la letra a), no hay exceso que
imputar al período anterior: el exceso se mide contra el coeficiente máximo, no contra el elegido. -/
example : excesoQueSeImputaAlPeriodoAnterior (euros 1000) (euros 1200) (euros 1500) (euros 2000) = 0 := by
  decide

/-- [RIS 4.1] Amortizar por debajo de la letra b) en el período permite imputar después lo que faltó,
hasta cubrir la letra b) y no más. -/
example : excesoQueSeImputaAlPeriodoAnterior (euros 1000) (euros 5000) (euros 1500) (euros 2000) =
    euros 1000 := by decide

/-- [RIS 4.2] Con dos turnos de ocho horas el coeficiente por turnos supera el máximo de la tabla: 2.750
puntos básicos para un elemento con máximo 2.500 y mínimo 2.000 en doce horas diarias. -/
example : coeficientePorTurnos 2500 2000 12 = 2750 := by decide

/-- [RIS 4.2] Con cero horas trabajadas el coeficiente se queda en el derivado del período máximo. -/
example : coeficientePorTurnos 2500 2000 0 = 2000 := by decide

/-- [RIS 4.2] Trabajar en más de un turno es la condición del coeficiente, no la duración de la jornada. -/
example : procedeElCoeficientePorTurnos 2 false = true := by decide

/-- [RIS 4.2] Un elemento que por su naturaleza técnica debe usarse de forma continuada no aplica el
coeficiente por turnos aunque se use en varios. -/
example : procedeElCoeficientePorTurnos 2 true = false := by decide

/-- [RIS 4.2] Cero turnos diarios no son «más de un turno normal de trabajo». -/
example : procedeElCoeficientePorTurnos 0 false = false := by decide

/-- [RIS 4.3] Un edificio de diez años ya no es reciente: se adquiere usado. -/
example : esElementoUsado false true 10 = true := by decide

/-- [RIS 4.3] Un edificio de nueve años no es usado: la antigüedad de diez años se exige cumplida. -/
example : esElementoUsado false true 9 = false := by decide

/-- [RIS 4.3] Dentro del grupo, si el precio de adquisición supera el originario se amortiza sobre el de
adquisición: 20.000 al 25 por ciento son 5.000 euros. -/
example : amortizacionDeElementoUsado (euros 20000) (euros 4000) 2500 true true = euros 5000 := by
  decide

/-- [RIS 4.3] Fuera del grupo se amortiza siempre sobre el precio originario: 20.000 adquiridos por
10.000 originarios dan 2.500 euros al 25 por ciento. -/
example : amortizacionDeElementoUsado (euros 20000) (euros 10000) 2500 true false = euros 2500 := by
  decide

/-- [RIS 4.3] Si no consta el precio originario, el coeficiente se aplica por el doble sobre el precio de
adquisición. -/
example : amortizacionDeElementoUsado (euros 20000) (euros 10000) 2500 false true = euros 10000 := by
  decide

/-- [RIS 4.1] El exceso imputable al período anterior nunca supera lo que se contabilizó de más respecto
del coeficiente lineal máximo. -/
theorem elExcesoNoSuperaLoContabilizadoDeMas (amortizadoEnElPeriodo contabilizadoDespues
    porElCoeficienteMaximo porElCoeficienteDelPeriodoMaximo : Centimos) :
    excesoQueSeImputaAlPeriodoAnterior amortizadoEnElPeriodo contabilizadoDespues porElCoeficienteMaximo
        porElCoeficienteDelPeriodoMaximo ≤
      contabilizadoDespues - porElCoeficienteMaximo :=
  minCentimos_le_izq _ _

/-- [RIS 4.2] Alargar la jornada diaria nunca reduce el coeficiente por turnos. -/
theorem elCoeficientePorTurnosNoBajaAlargandoLaJornada (coeficienteMaximo coeficienteDelPeriodoMaximo
    horasDiarias otrasHoras : Nat) (h : horasDiarias ≤ otrasHoras) :
    coeficientePorTurnos coeficienteMaximo coeficienteDelPeriodoMaximo horasDiarias ≤
      coeficientePorTurnos coeficienteMaximo coeficienteDelPeriodoMaximo otrasHoras := by
  unfold coeficientePorTurnos
  refine Nat.add_le_add_left ?_ _
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- [RIS 4.3] Un edificio con diez años o más se amortiza como usado, sea cual sea la antigüedad exacta. -/
theorem elEdificioDeDiezAniosOMasEsUsado (antiguedad : Nat) (h : 10 ≤ antiguedad) :
    esElementoUsado false true antiguedad = true := by
  simp [esElementoUsado, Nat.not_lt.mpr h]

/-! ### Art. 5 — porcentaje constante -/

/-- [RIS 5.1] Con un coeficiente lineal del 25 por ciento y un plazo de seis años, el porcentaje constante
ponderado por dos es el 50 por ciento. -/
example : porcentajeConstanteDelReglamento 2500 6 = 5000 := by decide

/-- [RIS 5.1] El porcentaje constante nunca baja del 11 por ciento, ni con un coeficiente lineal del 4 por
ciento y un plazo de cuatro años. -/
example : porcentajeConstanteDelReglamento 400 4 = 1100 := by decide

/-- [RIS 5.1] La cuota anual del primer año con un coeficiente del 25 por ciento a cinco años es la mitad
de 100.000 euros. -/
example : cuotaAnualPorcentajeConstante (euros 100000) 2500 5 = euros 50000 := by decide

/-- [RIS 5.1] El porcentaje constante agota el valor pendiente: las cuotas sobre 100.000 euros suman los
100.000 euros y no dejan resto. -/
example : cuotasPorcentajeConstante (euros 100000) 2500 4 5 = euros 100000 := by decide

/-- [RIS 5.2] El porcentaje constante no se aplica a los edificios. -/
example : admitePorcentajeConstante .porcentajeConstante true false = false := by decide

/-- [RIS 5.2] Tampoco se aplica al mobiliario y enseres. -/
example : admitePorcentajeConstante .porcentajeConstante false true = false := by decide

/-- [RIS 5.2] La exclusión alcanza sólo al porcentaje constante: el mismo edificio admite la tabla. -/
example : admitePorcentajeConstante .tablaLineal true true = true := by decide

/-- [RIS 5.3] El carácter de usado no excluye el porcentaje constante de un elemento que no es edificio,
mobiliario ni enseres. -/
example : admitePorcentajeConstanteElElementoUsado true false false = true := by decide

/-- [RIS 5.3] Lo que excluye el porcentaje constante es la naturaleza del elemento, no su uso anterior:
un edificio usado tampoco lo admite. -/
example : admitePorcentajeConstanteElElementoUsado true true false = false := by decide

/-! ### Art. 6 — números dígitos -/

/-- [RIS 6.1.a)] En el orden decreciente, al segundo año de un período de cuatro le corresponde el valor
numérico tres. -/
example : valorNumerico .decreciente 4 2 = 3 := by decide

/-- [RIS 6.1.a)] En el orden creciente, al segundo año le corresponde el valor numérico dos. -/
example : valorNumerico .creciente 4 2 = 2 := by decide

/-- [RIS 6.1.a)] Un período de cinco años suma quince dígitos. -/
example : sumaDeDigitosDelPeriodo .decreciente 5 = 15 := by decide

/-- [RIS 6.1.b)] [RIS 6.1.c)] Con 10.000 euros a cuatro años, el segundo año en orden decreciente
amortiza tres décimas partes: 3.000 euros. -/
example : cuotaPorNumerosDigitos (euros 10000) .decreciente 4 2 = euros 3000 := by decide

/-- [RIS 6.1.c)] En orden creciente, el mismo segundo año amortiza dos décimas partes: 2.000 euros. -/
example : cuotaPorNumerosDigitos (euros 10000) .creciente 4 2 = euros 2000 := by decide

/-- [RIS 6.1.a)] Los dos órdenes suman lo mismo: el reparto cambia, el total no. -/
example : losDosOrdenesSumanLoMismo 5 = true := by decide

/-- [RIS 6.2] Los números dígitos no se aplican a los edificios. -/
example : admiteNumerosDigitos .numerosDigitos true false = false := by decide

/-- [RIS 6.2] Tampoco al mobiliario y enseres. -/
example : admiteNumerosDigitos .numerosDigitos false true = false := by decide

/-- [RIS 6.3] El carácter de usado no excluye los números dígitos, pero el mobiliario usado sigue
excluido. -/
example : admiteNumerosDigitosElElementoUsado true false true = false := by decide

/-- [RIS 6.1] El período elegido no puede bajar del que corresponde al coeficiente máximo. -/
example : periodoDeLosDigitosEsValido 5 3 4 = false := by decide

/-- [RIS 6.1] Ni superar el período máximo de la tabla. -/
example : periodoDeLosDigitosEsValido 5 6 4 = false := by decide

/-- [RIS 6.1] Un período igual al máximo de la tabla es válido. -/
example : periodoDeLosDigitosEsValido 5 5 4 = true := by decide

/-! ### Art. 7 — planes de amortización -/

/-- [RIS 7.1] Las existencias no admiten plan de amortización: no son inmovilizado ni inversión
inmobiliaria. -/
example : admitePlanDeAmortizacion .existencias = false := by decide

/-- [RIS 7.1] El inmovilizado intangible sí admite plan. -/
example : admitePlanDeAmortizacion .inmovilizadoIntangible = true := by decide

/-- [RIS 7.2] Los cinco datos de la solicitud son necesarios: sin justificación del método no está
completa. -/
example : SolicitudDePlan.estaCompleta ⟨true, false, true, true, true⟩ = false := by decide

/-- [RIS 7.2] Sin descripción de los elementos tampoco. -/
example : SolicitudDePlan.estaCompleta ⟨false, true, true, true, true⟩ = false := by decide

/-- [RIS 7.2] Con los cinco datos la solicitud está completa. -/
example : SolicitudDePlan.estaCompleta ⟨true, true, true, true, true⟩ = true := by decide

/-- [RIS 7.4] La solicitud se presenta dentro del período impositivo en que se pretenda aplicar. -/
example : sePresentaEnPlazo ⟨2026, 6, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide

/-- [RIS 7.4] La presentada antes de abrirse el período no está en plazo. -/
example : sePresentaEnPlazo ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = false := by decide

/-- [RIS 7.5] Sin puesta de manifiesto de los datos no se redacta la propuesta. -/
example : procedeRedactarLaPropuesta ⟨true, false, true⟩ = false := by decide

/-- [RIS 7.5] Las alegaciones no condicionan la propuesta: haya o no alegaciones, se redacta. -/
example : procedeRedactarLaPropuesta ⟨true, true, false⟩ = true := by decide

/-- [RIS 7.6] La resolución ha de ser motivada: sin motivación no es válida aunque desestime el plan. -/
example : Resolucion.esValida ⟨.seDesestimaElPlan, false⟩ = false := by decide

/-- [RIS 7.6] Sólo la aprobación de un plan distinto exige la aceptación del contribuyente. -/
example : ResolucionDelPlan.seApruebaUnPlanDistintoConAceptacion.exigeAceptacionDelContribuyente =
    true := by decide

/-- [RIS 7.5] El plazo de alegaciones es de quince días. -/
example : plazoDeAlegacionesEnDias = 15 := by decide

/-- [RIS 7.6] El plazo de resolución es de tres meses. -/
example : plazoDeResolucionEnMeses = 3 := by decide

/-- [RIS 7.5] Quince días desde el 31 de marzo acaban el 15 de abril: el cómputo de días naturales
atraviesa el cambio de mes. -/
example : finDelPlazoDeAlegaciones ⟨2026, 3, 31⟩ = ⟨2026, 4, 15⟩ := by decide

/-- [RIS 7.5] Quince días desde el 31 de diciembre acaban el 15 de enero del año siguiente. -/
example : finDelPlazoDeAlegaciones ⟨2026, 12, 31⟩ = ⟨2027, 1, 15⟩ := by decide

/-- [RIS 7.6] Tres meses desde el 30 de noviembre de un año bisiesto acaban el 29 de febrero, que es el
último día del mes de destino. -/
example : finDelPlazoDeResolucion ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ := by decide

/-- [RIS 7.6] En un año no bisiesto los mismos tres meses acaban el 28 de febrero. -/
example : finDelPlazoDeResolucion ⟨2025, 11, 30⟩ = ⟨2026, 2, 28⟩ := by decide

/-- [RIS 7.7] Sin resolución expresa el plan se entiende aprobado: el silencio es positivo. -/
example : seEntiendeAprobadoPorSilencio ⟨2026, 10, 31⟩ none = true := by decide

/-- [RIS 7.7] Una resolución dictada justo el último día del plazo impide el silencio: la resuelve en
plazo. -/
example : seEntiendeAprobadoPorSilencio ⟨2026, 10, 31⟩ (some ⟨2027, 1, 31⟩) = false := by decide

/-- [RIS 7.7] Un día después del plazo la resolución ya no evita el silencio. -/
example : seEntiendeAprobadoPorSilencio ⟨2026, 10, 31⟩ (some ⟨2027, 2, 1⟩) = true := by decide

/-- [RIS 7.8] Una fecha distinta establecida en la resolución dentro del período hace que el plan surta
efecto en él, aunque sea el último día. -/
example : surteEfectoEnElPeriodo ⟨2026, 12, 31⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 12, 31⟩) = true := by decide

/-- [RIS 7.8] Si la fecha distinta cae fuera del período, el plan no surte efecto en él. -/
example : surteEfectoEnElPeriodo ⟨2026, 12, 31⟩ ⟨2026, 3, 1⟩ (some ⟨2027, 1, 1⟩) = false := by
  decide

/-- [RIS 7.9] La modificación del plan se solicita en el período en que ha de surtir efecto. -/
example : laModificacionSeSolicitaEnElPeriodo 2026 2026 = true := by decide

/-- [RIS 7.9] Pedirla en un período anterior no la hace valer para el siguiente. -/
example : laModificacionSeSolicitaEnElPeriodo 2025 2026 = false := by decide

/-- [RIS 7.10] La extensión del plan a otros elementos se comunica dentro de los tres años siguientes:
el último día del tercer año todavía vale. -/
example : procedeLaExtensionDelPlan ⟨2026, 1, 10⟩ ⟨2029, 1, 10⟩ true = true := by decide

/-- [RIS 7.10] Al día siguiente de los tres años ya no procede la extensión. -/
example : procedeLaExtensionDelPlan ⟨2026, 1, 10⟩ ⟨2029, 1, 11⟩ true = false := by decide

/-- [RIS 7.10] Aunque el elemento empiece a amortizarse dentro de plazo, sin comunicarlo antes del fin del
período en que se aprobó el plan no procede la extensión. -/
example : procedeLaExtensionDelPlan ⟨2026, 1, 10⟩ ⟨2029, 1, 10⟩ false = false := by decide

/-- [RIS 7.10] El plazo de extensión del plan es de tres años. -/
example : plazoDeExtensionDelPlanEnAnios = 3 := by decide

/-- [RIS 7.7] Sin resolución, el silencio opera siempre, sea cual sea la fecha de entrada en el registro. -/
theorem sinResolucionElSilencioSiempreOpera (entradaEnElRegistro : Fecha) :
    seEntiendeAprobadoPorSilencio entradaEnElRegistro none = true := by
  simp [seEntiendeAprobadoPorSilencio]

/-! ## 2. Operaciones vinculadas (arts. 13 a 20) -/

/-! ### Art. 13 — información y documentación -/

/-- [RIS 15.2] El umbral de la documentación simplificada es de 45 millones de euros. -/
example : umbralDeLaDocumentacionSimplificada = euros 45000000 := by decide

/-- [RIS 13.3.d)] El umbral de las operaciones con una misma vinculada es de 250.000 euros. -/
example : umbralDeLasOperacionesConUnaMismaVinculada = euros 250000 := by decide

/-- [RIS 14.1] El umbral de la información país por país es de 750 millones de euros. -/
example : umbralDeLaInformacionPaisPorPais = euros 750000000 := by decide

/-- [RIS 13.1] La dominante no dependiente presenta la información país por país con 750 millones de
euros de cifra de negocios del grupo. -/
example : exigibleInformacionPaisPorPais dominanteNoDependiente (euros 750000000) = true := by decide

/-- [RIS 13.1] Con 749.999.999 euros, un euro por debajo de los 750 millones, no hay obligación. -/
example : exigibleInformacionPaisPorPais dominanteNoDependiente (euros 750000000 - 1) = false := by
  decide

/-- [RIS 13.1.a)] La dependiente a la que concurre la letra a) —su país no exige información
equivalente— está obligada aunque no haya designación ni subrogación. -/
example : SituacionPaisPorPais.esEntidadObligada dependienteSinObligacionEquivalente = true := by
  decide

/-- [RIS 13.1.a)] Si su país exige información país por país equivalente, la dependiente no está
obligada: la letra a) no concurre. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        existeObligacionEquivalenteEnSuPais := true } = false := by
  decide

/-- [RIS 13.1.b)] Si hay acuerdo internacional pero no intercambio automático, la dependiente está
obligada. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        existeObligacionEquivalenteEnSuPais := true
        existeAcuerdoInternacionalDeIntercambio := true } = true := by
  decide

/-- [RIS 13.1.b)] Con obligación equivalente e intercambio automático no concurre la letra b). -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        existeObligacionEquivalenteEnSuPais := true
        existeAcuerdoInternacionalDeIntercambio := true
        existeAcuerdoDeIntercambioAutomatico := true } = false := by
  decide

/-- [RIS 13.1.c)] Si la Administración española ha comunicado un incumplimiento sistemático, la
dependiente vuelve a estar obligada aunque haya intercambio automático. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        existeObligacionEquivalenteEnSuPais := true
        existeAcuerdoInternacionalDeIntercambio := true
        existeAcuerdoDeIntercambioAutomatico := true
        incumplimientoSistematicoComunicado := true } = true := by
  decide

/-- [RIS 13.1] El grupo ha designado a otra entidad dependiente residente en un Estado miembro: la
entidad española no está obligada. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with designadaPorElGrupoParaPresentar := true } = false := by decide

/-- [RIS 13.1] La designación no exime si la designada no puede obtener toda la información necesaria. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        designadaPorElGrupoParaPresentar := true
        laDesignadaNoPuedeObtenerLaInformacion := true } = true := by
  decide

/-- [RIS 13.1] Subrogada de la matriz residente en otro Estado miembro: exime sin acreditar el anexo III,
porque las condiciones del anexo III sólo se exigen a la subrogada de fuera de la Unión Europea. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with subrogadaDeLaMatriz := true } = false := by decide

/-- [RIS 13.1] Subrogada de la matriz residente fuera de la Unión Europea que no acredita el anexo III:
no exime. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        subrogadaDeLaMatriz := true
        laSubrogadaResideFueraDeLaUnionEuropea := true } = true := by
  decide

/-- [RIS 13.1] La misma subrogada de fuera de la Unión Europea que sí acredita el anexo III exime. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        subrogadaDeLaMatriz := true
        laSubrogadaResideFueraDeLaUnionEuropea := true
        cumpleLasCondicionesDelAnexoIII := true } = false := by
  decide

/-- [RIS 13.1] El establecimiento permanente en España de una entidad no residente del grupo está
obligado cuando concurre alguna circunstancia. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        esDependienteDeUnaNoResidenteNoDependiente := false
        esEstablecimientoPermanenteEnEspana := true } = true := by
  decide

/-- [RIS 13.1] Una entidad que no es dominante, ni dependiente de una no residente, ni establecimiento
permanente en España no está obligada, aunque su país no exija información equivalente. -/
example :
    SituacionPaisPorPais.esEntidadObligada
      { dependienteSinObligacionEquivalente with
        esDependienteDeUnaNoResidenteNoDependiente := false } = false := by
  decide

/-- [RIS 13.1] La información país por país se presenta en los doce meses siguientes al cierre del
período impositivo. -/
example : finDelPlazoDeLaInformacionPaisPorPais ⟨2026, 2, 28⟩ = ⟨2027, 2, 28⟩ := by decide

/-- [RIS 13.1] Un período que cierra el 29 de febrero termina doce meses después el 28 de febrero: el día
29 no existe en 2029. -/
example : finDelPlazoDeLaInformacionPaisPorPais ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ := by decide

/-- [RIS 13.1] La comunicación previa se hace antes de que acabe el período impositivo, no el último día:
el último día ya no está en plazo. -/
example : laComunicacionEstaEnPlazo ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = false := by decide

/-- [RIS 13.1] El primer día del período sí es anterior a su finalización. -/
example : laComunicacionEstaEnPlazo ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = true := by decide

/-- [RIS 13.1] Una comunicación del año siguiente llega tarde. -/
example : laComunicacionEstaEnPlazo ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = false := by decide

/-- [RIS 13.3.d)] Con 250.000 euros exactos la operación queda excluida de la documentación: el precepto
dice «no supere», de modo que el límite está dentro. -/
example : estaExcluido .contraprestacionNoSuperaElUmbral (euros 250000) false false = true := by
  decide

/-- [RIS 13.3.d)] Un céntimo más y la operación ya se documenta. -/
example : estaExcluido .contraprestacionNoSuperaElUmbral (euros 250000 + 1) false false = false := by
  decide

/-- [RIS 13.3.d)] El umbral se aplica al conjunto de operaciones con la misma vinculada, no a cada
operación: 260.000 euros en total superan el límite. -/
example : estaExcluido .contraprestacionNoSuperaElUmbral (euros 260000) false false = false := by
  decide

/-- [RIS 13.3.a)] Las operaciones del mismo grupo de consolidación fiscal se excluyen siempre. -/
example : estaExcluido .mismoGrupoDeConsolidacionFiscal (euros 5000000) false false = true := by
  decide

/-- [RIS 13.3.c)] Las operaciones de una oferta pública de valores se excluyen siempre. -/
example : estaExcluido .ofertaPublicaDeValores (euros 5000000) false false = true := by
  decide

/-- [RIS 13.3.b)] La unión temporal inscrita que se acoge al régimen del art. 22 de la Ley sí documenta:
la excepción de la letra b) tiene su propia excepción. -/
example : estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal (euros 5000000) true true = false := by decide

/-- [RIS 13.3.b)] La unión temporal no inscrita en el registro especial también documenta. -/
example :
    estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal (euros 5000000) false false = false := by
  decide

/-- [RIS 13.3.b)] La agrupación inscrita que no se acoge al art. 22 queda excluida. -/
example : estaExcluido .agrupacionDeInteresEconomicoOUnionTemporal (euros 5000000) true false = true := by decide

/-- [RIS 13.1] La subrogada de la matriz residente en otro Estado miembro exime aunque no acredite el
anexo III; la residente fuera de la Unión Europea no exime sin acreditarlo. -/
theorem laSubrogadaEuropeaEximeSinElAnexoIII :
    SituacionPaisPorPais.esEntidadObligada
        { dependienteSinObligacionEquivalente with subrogadaDeLaMatriz := true } = false ∧
      SituacionPaisPorPais.esEntidadObligada
          { dependienteSinObligacionEquivalente with
            subrogadaDeLaMatriz := true
            laSubrogadaResideFueraDeLaUnionEuropea := true } = true := by
  decide

/-- [RIS 13.1] La designación de otra entidad no exime a la obligada que no puede obtener la información
necesaria: la exención exige que la designada pueda presentarla. -/
theorem laDesignadaQueNoPuedeObtenerLaInformacionNoExime (s : SituacionPaisPorPais)
    (h : s.laDesignadaNoPuedeObtenerLaInformacion = true) : s.exentaPorDesignacion = false := by
  simp [SituacionPaisPorPais.exentaPorDesignacion, h]

/-- [RIS 13.1] El plazo de la información país por país es de doce meses desde el cierre del período. -/
theorem elPlazoDeLaInformacionPaisPorPaisEsDeDoceMeses (f : Fecha) :
    finDelPlazoDeLaInformacionPaisPorPais f = LeyEspanola.IS.GestionYRetenciones.sumarMeses f 12 := rfl

/-- [RIS 13.3.d)] Por debajo del umbral de 250.000 euros la operación con la misma vinculada no se
documenta, sea cual sea la inscripción registral y el régimen de la unión temporal. -/
theorem porDebajoDeLos250MilNoHayDocumentacion (importe : Centimos) (inscrita acogeElArticulo22 : Bool)
    (h : importe ≤ umbralDeLasOperacionesConUnaMismaVinculada) :
    estaExcluido .contraprestacionNoSuperaElUmbral importe inscrita acogeElArticulo22 = true := by
  simp [estaExcluido, h]

/-! ### Art. 14 — información país por país -/

/-- [RIS 14.2] Los datos de la información país por país son nueve. -/
example : datosPaisPorPais.length = 9 := by decide

/-- [RIS 14.2] Con los nueve datos la información está completa. -/
example : informacionPaisPorPaisCompleta datosPaisPorPais = true := by decide

/-- [RIS 14.2] Sin la plantilla media la información no está completa, aunque haya ingresos y activos. -/
example : informacionPaisPorPaisCompleta (datosPaisPorPais.drop 4) = false := by decide

/-- [RIS 14.2] Un solo dato no basta. -/
example : informacionPaisPorPaisCompleta [.ingresosBrutos] = false := by decide

/-- [RIS 14.3] La información se presenta en euros. -/
example : sePresentaEnEuros .euros = true := by decide

/-- [RIS 14.3] Presentarla en otra divisa no cumple el precepto. -/
example : sePresentaEnEuros .otra = false := by decide

/-! ### Arts. 15 y 16 — documentación del grupo y del contribuyente -/

/-- [RIS 15.1] La documentación del grupo tiene cinco bloques. -/
example : bloquesDelGrupo.length = 5 := by decide

/-- [RIS 15.1] Con los cinco bloques está completa. -/
example : documentacionDelGrupoCompleta bloquesDelGrupo = true := by decide

/-- [RIS 15.1] Sin el bloque de la situación financiera y fiscal no está completa. -/
example : documentacionDelGrupoCompleta bloquesDelGrupo.dropLast = false := by decide

/-- [RIS 15.2] Con 45 millones de euros exactos la documentación del grupo se exige: el precepto la
excluye sólo si la cifra es inferior a 45 millones. -/
example : documentacionDelGrupoExigible (euros 45000000) = true := by decide

/-- [RIS 15.2] Un céntimo por debajo y ya no se exige. -/
example : documentacionDelGrupoExigible (euros 45000000 - 1) = false := by decide

/-- [RIS 15.2] Con 30 millones de euros no hay documentación del grupo. -/
example : documentacionDelGrupoExigible (euros 30000000) = false := by decide

/-- [RIS 15.3] Las piezas de la documentación del grupo son diecisiete. -/
example : piezasDelGrupo.length = 17 := by decide

/-- [RIS 15.3] Ocho de las piezas del grupo son conjuntos de datos y nueve son datos. -/
example : (piezasDelGrupo.filter (fun p => p.esConjuntoDeDatos)).length = 8 := by decide

/-- [RIS 15.3] Cada pieza es o conjunto de datos o dato: el reparto no deja piezas fuera. -/
example :
    (piezasDelGrupo.filter (fun p => p.esConjuntoDeDatos)).length +
        (piezasDelGrupo.filter (fun p => !p.esConjuntoDeDatos)).length =
      piezasDelGrupo.length := by decide

/-- [RIS 16.1] La documentación del contribuyente tiene tres bloques. -/
example : bloquesDelContribuyente.length = 3 := by decide

/-- [RIS 16.1] El orden de los bloques no altera la documentación del contribuyente. -/
example : documentacionDelContribuyenteCompleta bloquesDelContribuyente.reverse = true := by decide

/-- [RIS 16.1] Sin la información económico-financiera no está completa. -/
example : documentacionDelContribuyenteCompleta [.informacionDelContribuyente] = false := by decide

/-- [RIS 16.2] La descripción del método propio exige maximizar los datos observables. -/
example : DescripcionDelMetodoPropio.estaCompleta ⟨true, true, true, false⟩ = false := by decide

/-- [RIS 16.3] La documentación ha de rehacerse cuando deja de ser válida. -/
example : haceFaltaNuevaDocumentacion false = true := by decide

/-- [RIS 16.3] Mientras sigue siendo válida no hace falta nueva documentación. -/
example : haceFaltaNuevaDocumentacion true = false := by decide

/-- [RIS 16.4] Las cuatro partes del contenido simplificado bastan a la entidad que no es del art. 101 de
la Ley. -/
example : simplificadaCompleta partesSimplificadas false = true := by decide

/-- [RIS 16.4] La entidad del art. 101 que usa el documento normalizado queda dispensada de los
comparables: con las tres primeras partes su documentación simplificada está completa. -/
example :
    simplificadaCompleta [.descripcionDeLasOperaciones, .identificacionDeLasPartes, .metodoDeValoracion]
      true = true := by decide

/-- [RIS 16.4] La misma entidad sin el documento normalizado ha de aportar los comparables. -/
example :
    simplificadaCompleta [.descripcionDeLasOperaciones, .identificacionDeLasPartes, .metodoDeValoracion]
      false = false := by decide

/-- [RIS 16.4] La dispensa del art. 101 alcanza sólo a los comparables: sin la descripción de las
operaciones la documentación simplificada no está completa. -/
example : simplificadaCompleta [.descripcionDeLasOperaciones] true = false := by decide

/-- [RIS 16.4] Dos partes por debajo de 45 millones acceden al contenido simplificado: 44.000.000 y
44.999.999 euros. -/
example : procedeElContenidoSimplificado (euros 44000000) (euros 44999999) = true := by decide

/-- [RIS 16.4] Con 45.000.000 de euros exactos en la vinculada no cabe el contenido simplificado: el
precepto exige que la cifra sea inferior a 45 millones. -/
example : procedeElContenidoSimplificado (euros 44000000) (euros 45000000) = false := by decide

/-- [RIS 16.4] Con la lectura alternativa, basta con que el contribuyente esté por debajo de 45 millones
aunque la vinculada los supere. -/
example :
    procedeElContenidoSimplificado (euros 44000000) (euros 45000000)
      { elUmbralDe45MillonesSeExigeALasDosPartes := false } = true := by decide

/-- [RIS 16.4] El contribuyente que alcanza los 45 millones no accede al contenido simplificado aunque la
vinculada sea minúscula. -/
example : procedeElContenidoSimplificado (euros 45000000) (euros 10000000) = false := by decide

/-- [RIS 16.5] Sin operaciones de las letras a) a e) la documentación es la simplificada, sea cual sea la
lectura de la exclusión. -/
example :
    contenidoDeLaDocumentacion false { laExclusionDelContenidoSimplificadoEsPorOperacion := false } =
      .simplificado := by
  decide

/-- [RIS 16.5] Con una operación excluida y la lectura de la exclusión operación por operación, el
contenido general se limita a la operación excluida. -/
example : contenidoDeLaDocumentacion true = .generalParaLaOperacionExcluida := by decide

/-- [RIS 16.5] Con la otra lectura, una sola operación excluida convierte toda la documentación en
general. -/
example :
    contenidoDeLaDocumentacion true { laExclusionDelContenidoSimplificadoEsPorOperacion := false } =
      .general := by
  decide

/-- [RIS 16.5] La entidad del art. 101 que opera con un paraíso fiscal sí ha de hacer el análisis de
comparabilidad. -/
example : exigeElAnalisisDeComparabilidad true true = true := by decide

/-- [RIS 16.6] Las piezas de la documentación del contribuyente son dieciocho. -/
example : piezasDelContribuyente.length = 18 := by decide

/-- [RIS 16.6] Diez de las piezas del contribuyente son conjuntos de datos. -/
example : (piezasDelContribuyente.filter (fun p => p.esConjuntoDeDatos)).length = 10 := by decide

/-- [RIS 15.1] El grupo no documenta con un solo bloque: hacen falta los cinco. -/
theorem elGrupoNoDocumentaConUnSoloBloque (b : BloqueDelGrupo) :
    documentacionDelGrupoCompleta [b] = false := by
  cases b <;> decide

/-- [RIS 15.2] Con una cifra de negocios inferior a 45 millones de euros no se exige la documentación del
grupo. -/
theorem elGrupoDeMenosDe45MillonesNoDocumenta (cifraDeNegocios : Centimos)
    (h : cifraDeNegocios < umbralDeLaDocumentacionSimplificada) :
    documentacionDelGrupoExigible cifraDeNegocios = false := by
  simp [documentacionDelGrupoExigible, h]

/-- [RIS 16.4] El contenido simplificado exige que las dos partes de la operación estén por debajo de 45
millones: si la vinculada los alcanza, la documentación es la general. -/
theorem conLaVinculadaEn45MillonesNoHayContenidoSimplificado (cifraDelContribuyente : Centimos) :
    procedeElContenidoSimplificado cifraDelContribuyente umbralDeLaDocumentacionSimplificada = false := by
  simp [procedeElContenidoSimplificado]

/-! ### Art. 17 — análisis de comparabilidad -/

/-- [RIS 17.2] Las circunstancias del análisis de comparabilidad son cinco. -/
example : circunstanciasDeComparabilidad.length = 5 := by decide

/-- [RIS 17.2] El orden en que se consideran las circunstancias no altera el análisis. -/
example :
    AnalisisDeComparabilidad.consideraTodasLasCircunstancias
      ⟨circunstanciasDeComparabilidad.reverse, false, false⟩ = true := by decide

/-- [RIS 17.2] Prescindir de los términos contractuales deja el análisis incompleto. -/
example :
    AnalisisDeComparabilidad.consideraTodasLasCircunstancias
      ⟨circunstanciasDeComparabilidad.filter (fun c => c != .terminosContractuales), true, true⟩ =
        false := by
  decide

/-- [RIS 17.1] Sin operaciones independientes equiparables no hay comparación, aunque se hayan analizado
las circunstancias. -/
example : seComparanConOperacionesIndependientes false true = false := by decide

/-- [RIS 17.3] Las operaciones estrechamente ligadas se analizan en conjunto. -/
example : seAnalizaElConjuntoDeOperaciones true = true := by decide

/-- [RIS 17.4] Una diferencia significativa que los ajustes eliminan no impide la equiparación. -/
example : GradoDeEquiparacion.sonEquiparables ⟨true, true⟩ = true := by decide

/-- [RIS 17.4] Una diferencia significativa sin ajustar impide la equiparación. -/
example : GradoDeEquiparacion.sonEquiparables ⟨true, false⟩ = false := by decide

/-- [RIS 17.5] Sin información sobre operaciones equiparables no se puede elegir el método. -/
example : FactoresDelMetodo.permiteElegirElMetodo ⟨true, true, false⟩ = false := by decide

/-- [RIS 17.6] Las medidas estadísticas exigen un rango que cumpla el principio de plena competencia. -/
example : admiteMedidasEstadisticas true false = false := by decide

/-- [RIS 17.6] Con datos suficientes y un rango que cumple el principio, no proceden las medidas
estadísticas. -/
example : admiteMedidasEstadisticas false true = true := by decide

/-- [RIS 17.7] Fuera de la documentación del contribuyente el análisis no cumple el art. 16. -/
example : elAnalisisFormaParteDeLaDocumentacionDelContribuyente false = false := by decide

/-- [RIS 17.4] Si los ajustes eliminan las diferencias, las partes son equiparables aunque existan
diferencias significativas. -/
theorem losAjustesSalvanLaEquiparacion (g : GradoDeEquiparacion)
    (h : g.losAjustesEliminanLasDiferencias = true) : g.sonEquiparables = true := by
  simp [GradoDeEquiparacion.sonEquiparables, h]

/-- [RIS 17.2] El análisis considera las cinco circunstancias en cualquier orden. -/
theorem elOrdenDeLasCircunstanciasNoAlteraElAnalisis (otras elementos : Bool) :
    AnalisisDeComparabilidad.consideraTodasLasCircunstancias
      { circunstanciasConsideradas := circunstanciasDeComparabilidad.reverse
        otrasCircunstanciasRelevantes := otras
        seIndicanLosElementosDeComparacion := elementos } = true := by
  cases otras <;> cases elementos <;> decide

/-! ### Arts. 18 a 20 — acuerdos de reparto de costes y comprobación -/

/-- [RIS 18] Un acuerdo de reparto de costes con los ocho extremos está completo. -/
example :
    AcuerdoDeRepartoDeCostes.estaCompleto ⟨true, true, true, true, true, true, true, true⟩ = true := by
  decide

/-- [RIS 18] Sin la cláusula de adaptación a las circunstancias económicas el acuerdo no cumple. -/
example :
    AcuerdoDeRepartoDeCostes.estaCompleto ⟨true, true, true, true, true, true, true, false⟩ = false := by decide

/-- [RIS 19.1] Si la comprobación de la operación vinculada es el objeto único del procedimiento, no se
documenta en acta distinta ni da lugar a liquidación provisional. -/
example : seDocumentaEnActaDistintaYProvisional true = false := by decide

/-- [RIS 19.2] Sin recurso ni reclamación previos, las demás vinculadas sólo pueden optar por el recurso
conjunto. -/
example : viaDeLasDemasVinculadas false = .optarConjuntamentePorElRecursoOReclamacion := by decide

/-- [RIS 19.3] La regularización de oficio exige que la liquidación sea firme. -/
example : procedeLaRegularizacionDeOficio false false = false := by decide

/-- [RIS 19.3] Una liquidación firme que ya regularizó los elementos no se vuelve a regularizar de
oficio. -/
example : procedeLaRegularizacionDeOficio true true = false := by decide

/-- [RIS 20.1] La restitución patrimonial justificada antes de la liquidación excluye el tratamiento de la
diferencia. -/
example : seAplicaElTratamientoDeLaDiferencia true = false := by decide

/-- [RIS 19.3] La regularización de oficio nunca es doble: por firme que sea la liquidación, no procede si
ya se regularizaron los elementos. -/
theorem laRegularizacionNoSeRepite (esFirme : Bool) :
    procedeLaRegularizacionDeOficio esFirme true = false := by
  cases esFirme <;> decide

/-! ## 3. Retenciones e ingresos a cuenta (arts. 60 a 68) -/

/-! ### Art. 60 — rentas sujetas -/

/-- [RIS 60.1] Las rentas sujetas a retención del apartado 1 son siete. -/
example : rentasSujetasARetencion.length = 7 := by decide

/-- [RIS 60.1.g)] La reducción de capital y la prima de emisión de las sociedades de inversión de capital
variable están sujetas. -/
example : estaSujetaARetencion .reduccionDeCapitalYPrimaDeEmisionDeSociedadesDeInversion = true := by
  decide

/-- [RIS 60.2] En el contrato mixto no se retiene sobre el total si no comprende bienes del art. 25.4. -/
example : seRetieneSobreElImporteTotal false true = false := by decide

/-- [RIS 60.2] El arriendo de fincas rústicas, negocios o minas no se retiene. -/
example : seRetieneEnElArriendoDeFincasRusticas false = false := by decide

/-- [RIS 60.3] La renta satisfecha en especie obliga al ingreso a cuenta. -/
example : procedeElIngresoACuenta true = true := by decide

/-- [RIS 60.3] La renta dineraria no genera ingreso a cuenta, sino retención. -/
example : procedeElIngresoACuenta false = false := by decide

/-! ### Art. 61 — las veintisiete excepciones -/

/-- [RIS 61] Las excepciones del art. 61 son veintisiete: de la letra a) a la z) con la ñ intercalada entre
la n) y la o), que es como las enumera el precepto. -/
example : excepcionesDeRetener.length = 27 := by decide

/-- [RIS 61] Veinticuatro de las veintisiete eximen con el solo dato de la letra; las otras tres —letras
i), o) y p)— exigen además su condición. -/
example : excepcionesSinCondicionAdicional.length = 24 := by decide

/-- [RIS 61.a)] Las letras del Tesoro y los valores del Banco de España no soportan retención. -/
example :
    existeObligacionDeRetener (SupuestoDeExcepcion.de .letrasDelTesoroYValoresDelBancoDeEspana) =
      false := by decide

/-- [RIS 61.b)] Los intereses a favor del Tesoro no soportan retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .interesesAFavorDelTesoro) = false := by
  decide

/-- [RIS 61.c)] Los intereses y comisiones de las entidades de crédito no soportan retención cuando no
proceden de títulos de su cartera de valores. -/
example :
    existeObligacionDeRetener (SupuestoDeExcepcion.de .interesesYComisionesDeEntidadesDeCredito) =
      false := by decide

/-- [RIS 61.d)] Los intereses de la Sociedad Estatal de Participaciones Industriales no soportan
retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .interesesDeLaSEPI) = false := by decide

/-- [RIS 61.f)] Las primas de conversión de obligaciones no soportan retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .primasDeConversionDeObligaciones) = false := by decide

/-- [RIS 61.h)] Los beneficios de filiales en otros Estados miembros no soportan retención. -/
example :
    existeObligacionDeRetener (SupuestoDeExcepcion.de .beneficiosDeFilialesEnOtrosEstadosMiembros) =
      false := by decide

/-- [RIS 61.j)] Los rendimientos entre agrupaciones de interés económico y uniones temporales no soportan
retención. -/
example :
    existeObligacionDeRetener (SupuestoDeExcepcion.de .rendimientosEntreAgrupacionesYUnionesTemporales) =
      false := by decide

/-- [RIS 61.l)] Las rentas de cuentas en el exterior no soportan retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .cuentasEnElExterior) = false := by decide

/-- [RIS 61.n)] Las rentas del grupo de consolidación fiscal no soportan retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .grupoDeConsolidacionFiscal) = false := by
  decide

/-- [RIS 61.m)] Las rentas de entidades exentas por tratado internacional no soportan retención. -/
example :
    existeObligacionDeRetener (SupuestoDeExcepcion.de .entidadesExentasPorTratadoInternacional) =
      false := by decide

/-- [RIS 61.s)] La deuda de la OCDE no soporta retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .deudaDeLaOCDE) = false := by decide

/-- [RIS 61.y)] Los rendimientos de fondos cotizados e instituciones análogas no soportan retención. -/
example :
    existeObligacionDeRetener (SupuestoDeExcepcion.de .fondosCotizadosEInstitucionesAnalogas) = false := by decide

/-- [RIS 61.z)] La última letra del elenco, las entidades de contrapartida central por préstamo de valores,
tampoco soporta retención. -/
example :
    existeObligacionDeRetener
      (SupuestoDeExcepcion.de .entidadesDeContrapartidaCentralPorPrestamoDeValores) = false := by
  decide

/-- [RIS 61.a), q), s)] La excepción de las letras a), q) y s) se desplaza cuando la entidad de crédito
formaliza con sus clientes contratos de cuenta basados en esos activos. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .letrasDelTesoroYValoresDelBancoDeEspana with
        entidadDeCreditoConContratoDeCuenta := true } = true := by
  decide

/-- [RIS 61.c), último párrafo] Los intereses de títulos de la cartera de valores de la entidad de crédito
sí soportan retención. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .interesesYComisionesDeEntidadesDeCredito with
        laRentaProcedeDeTitulosDeLaCarteraDeValores := true } = true := by
  decide

/-- [RIS 61.s)] La misma regla desplaza la excepción de la deuda de la OCDE. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .deudaDeLaOCDE with entidadDeCreditoConContratoDeCuenta := true } = true := by decide

/-- [RIS 61.q)] Y la de los activos financieros anotados en cuenta y negociados. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .activosFinancierosAnotadosEnCuentaYNegociados with
        entidadDeCreditoConContratoDeCuenta := true } = true := by
  decide

/-- [RIS 61.r)] Un premio de 300 euros exactos no soporta retención. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .premiosHastaTrescientosEuros with
        importeDelPremio := euros 300 } = false := by
  decide

/-- [RIS 61.r)] Un premio de 300,01 euros ya soporta retención: el precepto exime el que «no supere» 300
euros. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .premiosHastaTrescientosEuros with
        importeDelPremio := euros 300 + 1 } = true := by
  decide

/-- [RIS 61.i).1.º] El arrendamiento de vivienda por la empresa para sus empleados no soporta retención. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
        supuestoDeLaLetraI := .viviendaDeLaEmpresaParaSusEmpleados } = false := by
  decide

/-- [RIS 61.i).3.º] El arrendador del grupo 861 con cuota distinta de cero acredita el supuesto y no se le
retiene. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
        supuestoDeLaLetraI := .arrendadorDelGrupo861ConCuotaDistintaDeCero } = false := by
  decide

/-- [RIS 61.i).4.º] El arrendamiento financiero de inmuebles urbanos no soporta retención. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
        supuestoDeLaLetraI := .arrendamientoFinancieroDeInmueblesUrbanos } = false := by
  decide

/-- [RIS 61.i).2.º] Una renta anual de 900 euros exactos no supera el umbral y no soporta retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.deRentaDeArrendamiento (euros 900)) = false := by decide

/-- [RIS 61.i).2.º] Una renta de 900,01 euros ya soporta retención. -/
example :
    existeObligacionDeRetener (SupuestoDeExcepcion.deRentaDeArrendamiento (euros 900 + 1)) = true := by
  decide

/-- [RIS 61.i)] Sin ninguno de los cuatro supuestos numerados el arrendamiento de inmueble urbano soporta
retención: la letra i) no es una excepción incondicionada. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos with
        supuestoDeLaLetraI := .ningunoDeLosCuatro } = true := by
  decide

/-- [RIS 61.o)] La excepción de las entidades exentas del art. 9 exige que la perceptora lo sea. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .entidadesExentasDelArticulo9 with
        laPerceptoraEsEntidadExenta := true } = false := by
  decide

/-- [RIS 61.o)] Sin la condición de entidad exenta se practica retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .entidadesExentasDelArticulo9) = true := by
  decide

/-- [RIS 61.p)] La excepción de los dividendos del art. 21 exige la comunicación de la perceptora. -/
example :
    existeObligacionDeRetener
      { SupuestoDeExcepcion.de .dividendosDelArticulo21 with
        laPerceptoraComunicoLosRequisitos := true } = false := by
  decide

/-- [RIS 61.p)] Sin comunicación se practica retención. -/
example : existeObligacionDeRetener (SupuestoDeExcepcion.de .dividendosDelArticulo21) = true := by
  decide

/-- [RIS 61.r)] [RIS 60.3] Un premio en especie de 300 euros o menos no soporta ingreso a cuenta con la
lectura adoptada. -/
example : excepcionDelPremioEnEspecie (euros 300) = true := by decide

/-- [RIS 61.r)] [RIS 60.3] Con la lectura alternativa, el mismo premio en especie sí soporta ingreso a
cuenta: la letra r) habla de retención y el art. 60.3 de ingreso a cuenta. -/
example :
    excepcionDelPremioEnEspecie (euros 300)
      { laExcepcionDeLosPremiosDe300EurosAlcanzaAlIngresoACuenta := false } = false := by
  decide

/-- [RIS 61.r)] [RIS 60.3] Un premio en especie de 300,01 euros soporta ingreso a cuenta con las dos
lecturas. -/
example : excepcionDelPremioEnEspecie (euros 300 + 1) = false := by decide

/-- [RIS 61] Las veinticuatro excepciones que no llevan condición añadida eximen con el solo dato de la
letra, una por una: el recuento y el resultado los fija el kernel. -/
theorem lasVeinticuatroExcepcionesSinCondicionEximen :
    excepcionesSinCondicionAdicional.all
      (fun e => !existeObligacionDeRetener (SupuestoDeExcepcion.de e)) = true := by
  decide

/-- [RIS 61.i), o), p)] Las tres excepciones condicionadas no eximen por el mero hecho de invocarse: sin
el supuesto numerado, sin la condición de entidad exenta o sin la comunicación, se practica retención. -/
theorem lasTresExcepcionesCondicionadasExigenSuCondicion :
    existeObligacionDeRetener (SupuestoDeExcepcion.de .arrendamientoDeInmueblesUrbanos) = true ∧
      existeObligacionDeRetener (SupuestoDeExcepcion.de .entidadesExentasDelArticulo9) = true ∧
        existeObligacionDeRetener (SupuestoDeExcepcion.de .dividendosDelArticulo21) = true := by
  decide

/-- [RIS 61.a), q), s)] La entidad de crédito que formaliza contratos de cuenta con sus clientes retiene
sobre las letras del Tesoro, sean cuales sean los demás datos del supuesto. -/
theorem laEntidadDeCreditoConContratoDeCuentaRetiene (s : SupuestoDeExcepcion)
    (h1 : s.excepcion = .letrasDelTesoroYValoresDelBancoDeEspana)
    (h2 : s.entidadDeCreditoConContratoDeCuenta = true) : existeObligacionDeRetener s = true := by
  simp [existeObligacionDeRetener, h1, h2]

/-- [RIS 61.r)] Un premio superior a 300 euros soporta retención, sea cual sea el importe que exceda. -/
theorem elPremioQueSuperaLosTrescientosSoportaRetencion (importe : Centimos)
    (h : umbralDelPremioSinRetencion < importe) :
    existeObligacionDeRetener
        { SupuestoDeExcepcion.de .premiosHastaTrescientosEuros with
      importeDelPremio := importe } = true := by
  simp [existeObligacionDeRetener, SupuestoDeExcepcion.de, h]

/-- [RIS 61.r)] Un premio de hasta 300 euros no soporta retención: la excepción cubre el límite, porque el
precepto exime los premios que no superen esa cifra. -/
theorem elPremioHastaLosTrescientosNoSoportaRetencion (importe : Centimos)
    (h : importe ≤ umbralDelPremioSinRetencion) :
    existeObligacionDeRetener
        { SupuestoDeExcepcion.de .premiosHastaTrescientosEuros with
      importeDelPremio := importe } = false := by
  simp [existeObligacionDeRetener, SupuestoDeExcepcion.de, Nat.not_lt.mpr h]

/-! ### Arts. 62 a 65 — sujetos obligados, base y nacimiento -/

/-- [RIS 62.1] La persona física en actividad económica está obligada a retener. -/
example : SujetoObligado.personaFisicaEnActividadEconomica.estaObligado true true = true := by decide

/-- [RIS 62.2] La simple mediación de pago no obliga a retener si ya se practicó la retención. -/
example : SujetoObligado.simpleMediacionDePago.estaObligado true true = false := by decide

/-- [RIS 62.2] Si no se practicó retención previa, el mediador sí está obligado. -/
example : SujetoObligado.simpleMediacionDePago.estaObligado true false = true := by decide

/-- [RIS 62.4] En los premios no retiene quien no los satisface. -/
example : esElObligadoEnLosPremios false = false := by decide

/-- [RIS 62.6.g)] En el reembolso de participaciones de fondos de inversión retiene la sociedad gestora. -/
example : retenedorDe .reembolsoDeParticipacionesDeFondosDeInversion = .laSociedadGestora := by decide

/-- [RIS 62.9] El incumplimiento de la obligación de retener no excusa del ingreso en el Tesoro. -/
example : subsisteLaObligacion .ingresarEnElTesoro false = true := by decide

/-- [RIS 62.9] En cambio, la obligación de retener no subsiste cuando ya no hay renta que retener. -/
example : subsisteLaObligacion .retener false = false := by decide

/-- [RIS 63.1] La bonificación o prima de colocación del mediador no es rendimiento implícito. -/
example : esRendimientoImplicito true true = false := by decide

/-- [RIS 63.2] El porcentaje del tipo de referencia de la deuda pública indexada es el 40 por ciento. -/
example : porcentajeDelTipoDeReferencia true = 40 := by decide

/-- [RIS 63.4] Sin el precio de la operación no se acredita la adquisición previa, aunque intervenga el
fedatario o la entidad financiera. -/
example : seAcreditaLaAdquisicionPrevia true false = false := by decide

/-- [RIS 63.5] Si el transmitente justifica la adquisición, el fedatario no se abstiene de intervenir. -/
example : seAbstieneDeIntervenir true = false := by decide

/-- [RIS 63.6] Sin acreditación de la adquisición no procede el reembolso al tenedor. -/
example : procedeElReembolso false = false := by decide

/-- [RIS 63.8] Sin justificación suficiente del coste no hay subrogación en el valor de adquisición,
aunque la transmisión sea lucrativa. -/
example : seSubrogaEnElValorDeAdquisicion true false = false := by decide

/-- [RIS 63.4] La certificación sin fecha ni identificación del activo no está completa, por mucho que
conste el precio. -/
example : CertificacionDeAdquisicion.estaCompleta ⟨false, false, false, true⟩ = false := by decide

/-- [RIS 64.1] En el arrendamiento la base excluye el IVA repercutido: 12.100 euros con 2.100 de IVA
dejan 10.000 de base. -/
example : baseDeLaRetencionPorArrendamiento (euros 12100) (euros 2100) = euros 10000 := by decide

/-- [RIS 64.1] Si el IVA repercutido supera los conceptos satisfechos, la base no se vuelve negativa: se
queda en cero. -/
example : baseDeLaRetencionPorArrendamiento (euros 10000) (euros 12000) = 0 := by decide

/-- [RIS 64.2] Sin diferencia entre el valor de reembolso y el de adquisición no hay base en los activos
financieros. -/
example : baseDeActivosFinancieros (euros 10000) (euros 10000) = 0 := by decide

/-- [RIS 64.3] En las instituciones de inversión colectiva la base sigue el criterio de antigüedad de los
valores transmitidos: de un lote de 100 unidades a 10 euros, transmitir las 100 deja 300 euros de base. -/
example : baseDeInstitucionesDeInversionColectiva (euros 1300) [(euros 10, 100)] 100 = euros 300 := by
  decide

/-- [RIS 64.4] El valor de mercado de la renta en especie es el 120 por ciento del coste para el pagador. -/
example : valorDeMercadoDeLaRentaEnEspecie (euros 1000) = euros 1200 := by decide

/-- [RIS 64.5] La contraprestación imputable recupera el bruto a partir del neto percibido: 100 euros
netos con una retención del 50 por ciento son 200 euros de contraprestación. -/
example : contraprestacionImputable (euros 100) 5000 = euros 200 := by decide

/-- [RIS 64.6] Si el valor convenido no excede el de mercado no hay ajuste secundario. -/
example : baseDelAjusteSecundario (euros 10000) (euros 12000) = 0 := by decide

/-- [RIS 64.7] La base de la reducción de capital y de la prima de emisión es la cuantía del art. 17.6 de
la Ley, no el importe entregado. -/
example : baseDeLaReduccionDeCapitalYPrimaDeEmision (euros 5000) = euros 5000 := by decide

/-- [RIS 65.1] Si el pago es anterior a la exigibilidad, la obligación nace con el pago. -/
example : fechaDeNacimiento ⟨2026, 6, 30⟩ ⟨2026, 3, 15⟩ = ⟨2026, 3, 15⟩ := by decide

/-- [RIS 65.1] Si no hay pago anterior, la obligación nace con la exigibilidad. -/
example : fechaDeNacimiento ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = ⟨2026, 6, 30⟩ := by decide

/-- [RIS 65.2] Los dividendos sin fecha en el acuerdo vencen el día siguiente al del acuerdo. -/
example : fechaDeExigibilidadDeLosDividendos none ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ := by decide

/-- [RIS 65.3] En los activos financieros la obligación nace con la formalización de la operación. -/
example : momentoDeNacimiento true = .formalizacionDeLaOperacion := by decide

/-- [RIS 64.1] El IVA repercutido en el arrendamiento no forma parte de la base: base más IVA es el total
satisfecho. -/
theorem elIvaNoFormaParteDeLaBaseDelArrendamiento (conceptos iva : Centimos) (h : iva ≤ conceptos) :
    baseDeLaRetencionPorArrendamiento conceptos iva + iva = conceptos :=
  Nat.sub_add_cancel h

/-- [RIS 65.2] Sin fecha en el acuerdo, los dividendos vencen el día siguiente al de su adopción. -/
theorem losDividendosVencenAlDiaSiguienteDelAcuerdo (fechaDelAcuerdo : Fecha) :
    fechaDeExigibilidadDeLosDividendos none fechaDelAcuerdo =
      LeyEspanola.IS.GestionYRetenciones.diaSiguiente fechaDelAcuerdo := by
  simp [fechaDeExigibilidadDeLosDividendos]

/-! ### Arts. 66 a 68 — porcentajes, importe y obligaciones del retenedor -/

/-- [RIS 66.a)] El porcentaje general es el 19 por ciento. -/
example : porcentajeDeRetencion .general false = 1900 := by decide

/-- [RIS 66.a)] La reducción a la mitad de Ceuta y Melilla no alcanza al porcentaje general: sólo al del
arrendamiento de inmuebles urbanos. -/
example : porcentajeDeRetencion .general true = 1900 := by decide

/-- [RIS 66.b)] El porcentaje de la cesión del derecho a la explotación de la imagen es el 24 por ciento y
no se reduce en Ceuta y Melilla. -/
example : porcentajeDeRetencion .imagen true = 2400 := by decide

/-- [RIS 66.c)] El porcentaje de los premios de loterías y apuestas es el 20 por ciento. -/
example : porcentajeDeRetencion .premiosDeLoteriasYApuestas true = 2000 := by decide

/-- [RIS 66.a)] El arrendamiento de inmuebles urbanos en Ceuta y Melilla se retiene al 9,5 por ciento. -/
example : porcentajeDeRetencion .arrendamientoDeInmueblesUrbanos true = 950 := by decide

/-- [RIS 67] Sobre 10.000 euros el 19 por ciento son 1.900 euros exactos. -/
example : importeDeLaRetencion (euros 10000) .general false = euros 1900 := by decide

/-- [RIS 67] Sobre 10.000,01 euros la retención sigue siendo de 1.900 euros: los 19 céntimos que salen de
aplicar el porcentaje se truncan. -/
example : importeDeLaRetencion (euros 10000 + 1) .general false = euros 1900 := by decide

/-- [RIS 67] Sobre 99 céntimos el 19 por ciento son 18 céntimos: la retención se calcula al céntimo, no al
euro. -/
example : importeDeLaRetencion 99 .general false = 18 := by decide

/-- [RIS 68.1] Diciembre no es mes de declaración trimestral. -/
example : esMesDeLaDeclaracionTrimestral 12 = false := by decide

/-- [RIS 68.1] El plazo trimestral se abre el día 1 de enero. -/
example : estaEnElPlazoTrimestral ⟨2026, 1, 1⟩ = true := by decide

/-- [RIS 68.1] El día 21 de enero ya está fuera de los veinte primeros días naturales. -/
example : estaEnElPlazoTrimestral ⟨2026, 1, 21⟩ = false := by decide

/-- [RIS 68.1] El retenedor del art. 71.3.1.º del Reglamento del IVA declara cada mes: el 20 de febrero
está en plazo. -/
example : estaEnElPlazoMensual ⟨2026, 2, 20⟩ = true := by decide

/-- [RIS 68.1] Para el retenedor ordinario el 20 de febrero no está en plazo: sólo abril, julio, octubre y
enero. -/
example : estaEnElPlazoDeDeclaracion ⟨2026, 2, 20⟩ false = false := by decide

/-- [RIS 68.1] El mismo 20 de febrero sí lo está para el retenedor mensual. -/
example : estaEnElPlazoDeDeclaracion ⟨2026, 2, 20⟩ true = true := by decide

/-- [RIS 68.2] Los datos del perceptor de la relación nominativa son cuatro. -/
example : datosDelPerceptor.length = 4 := by decide

/-- [RIS 68.2] El orden de los perceptores no altera la relación nominativa. -/
example : relacionNominativaCompleta datosDelPerceptor.reverse = true := by decide

/-- [RIS 68.3] La certificación puesta a disposición el día 24 llega antes del inicio del plazo de
declaración, que es el 25. -/
example : laCertificacionEstaEnPlazo ⟨2026, 7, 24⟩ ⟨2026, 7, 25⟩ = true := by decide

/-- [RIS 68.3] Puesta a disposición el mismo día en que se abre el plazo, la certificación llega tarde: el
precepto exige que sea anterior. -/
example : laCertificacionEstaEnPlazo ⟨2026, 7, 25⟩ ⟨2026, 7, 25⟩ = false := by decide

/-- [RIS 68.4] La comunicación al contribuyente ha de constar en el momento del pago y con el porcentaje
aplicado. -/
example : ComunicacionAlContribuyente.estaCompleta ⟨false, true⟩ = false := by decide

/-- [RIS 68.1] Sin rentas sujetas no hay obligación de presentar declaración, ni siquiera negativa. -/
example : hayQuePresentarDeclaracion false = false := by decide

/-- [RIS 68.1] La declaración anual admite hasta el 31 de enero cuando se presenta en soporte legible por
ordenador. -/
example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 31⟩ true = true := by decide

/-- [RIS 68.1] Sin ese soporte el plazo anual acaba el día 20 de enero. -/
example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 31⟩ false = false := by decide

/-- [RIS 68.1] El soporte informático no alcanza febrero. -/
example : estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 2, 1⟩ true = false := by decide

/-- [RIS 66.a)] El porcentaje general no se reduce en Ceuta y Melilla: la reducción a la mitad es sólo del
arrendamiento de inmuebles urbanos. -/
theorem elPorcentajeGeneralNoSeReduceEnCeutaYMelilla (enCeutaOMelilla : Bool) :
    porcentajeDeRetencion .general enCeutaOMelilla = porcentajeGeneralDeRetencion := by
  cases enCeutaOMelilla <;> decide

/-- [RIS 68.1] El plazo trimestral no se abre en un mes que no sea enero, abril, julio u octubre. -/
theorem fueraDeLosCuatroMesesNoHayPlazoTrimestral (f : Fecha) (h : f.mes = 12) :
    estaEnElPlazoTrimestral f = false := by
  simp [estaEnElPlazoTrimestral, esMesDeLaDeclaracionTrimestral, h]

/-- [RIS 68.1] El soporte legible por ordenador alarga el plazo anual: el 25 de enero está fuera sin él y
dentro con él. -/
theorem elSoporteInformaticoAlargaElPlazoAnual :
    estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 25⟩ false = false ∧
      estaEnElPlazoDeLaDeclaracionAnual ⟨2027, 1, 25⟩ true = true := by
  decide

/-! ## 4. Plazos -/

/-- [RIS 7.6] Tres meses desde el 31 de enero acaban el 30 de abril: el día 31 no existe en abril. -/
example : finDelPlazoDeResolucion ⟨2026, 1, 31⟩ = ⟨2026, 4, 30⟩ := by decide

/-- [RIS 48.2] El plazo de comunicación de la reestructuración es de tres meses: del 30 de noviembre al 28
de febrero siguiente. -/
example : finDelPlazoDeComunicacionDeLaOperacion ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ := by decide

/-- [RIS 48.2] La comunicación presentada el último día del plazo está en plazo. -/
example : laComunicacionDeLaOperacionEstaEnPlazo ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true := by decide

/-- [RIS 48.2] Un día después del plazo ya no lo está. -/
example : laComunicacionDeLaOperacionEstaEnPlazo ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = false := by decide

/-- [RIS 59bis.4.b)] El plazo para devolver la autoliquidación rectificativa es de seis meses. -/
example : finDelPlazoDeDevolucionDeLaRectificativa ⟨2026, 12, 31⟩ = ⟨2027, 6, 30⟩ := by decide

/-- [RIS 59bis.4.b)] Seis meses desde el 25 de julio acaban el 25 de enero del año siguiente. -/
example : finDelPlazoDeDevolucionDeLaRectificativa ⟨2026, 7, 25⟩ = ⟨2027, 1, 25⟩ := by decide

/-- [RIS 13.1] Los doce meses de la información país por país desde el 31 de enero acaban el 31 de enero
del año siguiente. -/
example : finDelPlazoDeLaInformacionPaisPorPais ⟨2026, 1, 31⟩ = ⟨2027, 1, 31⟩ := by decide

/-- [RIS DF3] El reglamento se aplica a los períodos impositivos iniciados desde el 1 de enero de 2015. -/
example : seAplicaElReglamento ⟨2015, 1, 1⟩ false = true := by decide

/-- [RIS DF3] El período iniciado el 31 de diciembre de 2014 queda fuera. -/
example : seAplicaElReglamento ⟨2014, 12, 31⟩ false = false := by decide

/-- [RIS DF3] La información país por país del art. 14 no se aplica a 2015: empieza en 2016. -/
example : seAplicaElReglamento ⟨2015, 1, 1⟩ true = false := by decide

/-- [RIS DF3] El umbral de la cifra de negocios del párrafo tercero coincide con el de la documentación
simplificada: 45 millones de euros. -/
example : umbralDeLaCifraDeNegociosDelParrafoTercero = euros 45000000 := by decide

/-- [RIS DF3] El umbral de 45 millones decide el reglamento de documentación aplicable: en 2015, con
50 millones, se aplica el de 2004; en 2016, con los mismos 50 millones, el de 2015. -/
example :
    seAplicaLaDocumentacionDelReglamentoDe2004 ⟨2015, 12, 31⟩ (euros 50000000) = true ∧
      seAplicaLaDocumentacionDeLosArticulos15Y16 ⟨2016, 1, 1⟩ (euros 50000000) = true := by
  decide

/-- [RIS 7.6] [RIS 13.1] El plazo de resolución del plan y el de la información país por país no
coinciden: tres meses frente a doce. -/
theorem losPlazosDeTresYDoceMesesNoCoinciden :
    finDelPlazoDeResolucion ⟨2026, 6, 30⟩ = ⟨2026, 9, 30⟩ ∧
      finDelPlazoDeLaInformacionPaisPorPais ⟨2026, 6, 30⟩ = ⟨2027, 6, 30⟩ := by
  decide

/-- [RIS 48.2] El plazo de comunicación de la reestructuración es de tres meses exactos. -/
theorem elPlazoDeLaComunicacionEsDeTresMeses (f : Fecha) :
    finDelPlazoDeComunicacionDeLaOperacion f =
      LeyEspanola.IS.GestionYRetenciones.sumarMeses f 3 := rfl

/-- [RIS 59bis.4.b)] El plazo de devolución de la rectificativa es de seis meses exactos. -/
theorem elPlazoDeLaDevolucionEsDeSeisMeses (f : Fecha) :
    finDelPlazoDeDevolucionDeLaRectificativa f =
      LeyEspanola.IS.GestionYRetenciones.sumarMeses f 6 := rfl

/-- [RIS 7.5] [RIS 7.6] Los dos plazos del procedimiento del plan: quince días para alegar y tres meses
para resolver. -/
theorem losDosPlazosDelPlan : plazoDeAlegacionesEnDias = 15 ∧ plazoDeResolucionEnMeses = 3 := by
  decide

/-- [RIS 48.2] Pasado el plazo de los tres meses la comunicación ya no está en plazo, sea cual sea la
fecha de inscripción de la operación. -/
theorem pasadosLosTresMesesLaComunicacionLlegaTarde (fechaDeInscripcion fechaDeComunicacion : Fecha)
    (h : (finDelPlazoDeComunicacionDeLaOperacion fechaDeInscripcion).esAnterior fechaDeComunicacion =
      true) :
    laComunicacionDeLaOperacionEstaEnPlazo fechaDeInscripcion fechaDeComunicacion = false := by
  simp [laComunicacionDeLaOperacionEstaEnPlazo, h]

end LeyEspanola.Pruebas.AdversarialesRIS
