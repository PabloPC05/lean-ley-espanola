import LeyEspanola.IRPF.Liquidacion
import LeyEspanola.IRPF.RegimenesTransitorios
import LeyEspanola.Territorial.MinimosIRPFMadrid
import Lean.Data.Json

/-!
# Arnés de prueba de la liquidación del IRPF, Comunidad de Madrid, ejercicio 2025

Este fichero no formaliza nada: es un **banco de pruebas** que lee las entradas de un contribuyente
desde un JSON cuya ruta se pasa como argumento, las convierte en `Liquidacion.Datos` y escribe, clave
a clave, el resultado de cada paso de `Liquidacion.liquidacion`. Sirve para contrastar la formalización
con una declaración real sin meter ni un dato del contribuyente en el repositorio: aquí no hay cifras
ni identificadores, solo la traducción del JSON a las estructuras de `LeyEspanola/IRPF/`.

Uso:

```
lake build LeyEspanola.IRPF.Liquidacion LeyEspanola.IRPF.RegimenesTransitorios \
  LeyEspanola.Territorial.MinimosIRPFMadrid
lake env lean --run tools/k6/arnes.lean /ruta/al/fichero.json
```

El contrato del JSON y las claves que imprime están en `tools/k6/README.md`. Todos los importes van en
céntimos de euro y el fichero de datos debe vivir **fuera del repositorio**.

## Qué se toma de la formalización y qué del JSON

Las escalas y el mínimo del gravamen autonómico son los de la Comunidad de Madrid: se toman de los
módulos de `LeyEspanola/Territorial/` (`escalaAutonomicaMadrid`, `parametrosMadrid2025`), no del JSON.
El JSON solo trae los datos del contribuyente.

Dos pasos no encajan en `Liquidacion.Datos` y el arnés los resuelve antes de llamar al flujo, porque el
flujo no tiene dónde recibirlos:

* la reducción por prestaciones de sistemas de previsión social con aportaciones anteriores a 2007
  (DT 11.ª y DT 12.ª), que `RegimenesTransitorios.reduccionDelArt17` calcula y que el arnés resta del
  rendimiento íntegro antes de pasarlo como `trabajoIntegro`, porque `Datos` no tiene campo para ella;
* el reparto del mínimo autonómico, que entra por `Circunstancias.ajusteAutonomico` como diferencia
  entre el mínimo del contribuyente de Madrid y el estatal (art. 56.3).

Las dos cosas se imprimen en la salida (`entrada.reduccionRegimenTransitorio` y
`entrada.ajusteAutonomico`) para que el contraste se pueda leer.
-/

namespace LeyEspanola.IRPF.K6

open Lean (Json)

/-! ## Lectura del JSON -/

/-- El objeto JSON del campo `k`; un objeto vacío si el campo no está, de modo que todos los campos de
dentro quedan en su valor por defecto. -/
def objeto (j : Json) (k : String) : Json :=
  match j.getObjVal? k with
  | .ok v => v
  | .error _ => Json.mkObj []

/-- Número natural del campo `k`, o `porDefecto` si el campo no está. -/
def natDe (j : Json) (k : String) (porDefecto : Nat := 0) : Except String Nat :=
  match j.getObjVal? k with
  | .error _ => .ok porDefecto
  | .ok v => v.getNat?

/-- Número entero del campo `k`, o `porDefecto` si el campo no está. -/
def intDe (j : Json) (k : String) (porDefecto : Int := 0) : Except String Int :=
  match j.getObjVal? k with
  | .error _ => .ok porDefecto
  | .ok v => v.getInt?

/-- Booleano del campo `k`, o `porDefecto` si el campo no está. -/
def boolDe (j : Json) (k : String) (porDefecto : Bool := false) : Except String Bool :=
  match j.getObjVal? k with
  | .error _ => .ok porDefecto
  | .ok v => v.getBool?

/-- Cadena del campo `k`, o `porDefecto` si el campo no está. -/
def textoDe (j : Json) (k : String) (porDefecto : String := "") : Except String String :=
  match j.getObjVal? k with
  | .error _ => .ok porDefecto
  | .ok v => v.getStr?

/-- Array del campo `k`; vacío si el campo no está. -/
def arrayDe (j : Json) (k : String) : Except String (Array Json) :=
  match j.getObjVal? k with
  | .error _ => .ok #[]
  | .ok v => v.getArr?

/-- Fecha `[año, mes, día]` del campo `k`. -/
def fechaDe (j : Json) (k : String) : Except String Fecha := do
  let v ← j.getObjVal? k
  let xs ← v.getArr?
  let uno (i : Nat) : Except String Nat :=
    match xs[i]? with
    | some x => x.getNat?
    | none => .error s!"{k}: se esperaban tres números [año, mes, día]"
  let anio ← uno 0
  let mes ← uno 1
  let dia ← uno 2
  pure { anio := anio, mes := mes, dia := dia }

/-! ## Enumeraciones del modelo por su nombre -/

/-- Sistema de previsión social de la DT 11.ª y la DT 12.ª por su nombre. -/
def sistemaDe (s : String) : Except String RegimenesTransitorios.SistemaDePrevision :=
  match s with
  | "planDePensiones" => .ok .planDePensiones
  | "mutualidadDePrevisionSocial" => .ok .mutualidadDePrevisionSocial
  | "planDePrevisionAsegurado" => .ok .planDePrevisionAsegurado
  | "otro" => .ok .otro
  | _ => .error s!"sistema de previsión social desconocido: {s}"

/-- Clase de gasto del art. 26.1 (capital mobiliario) por su nombre. -/
def claseDeGasto (s : String) : Except String CapitalMobiliario.ClaseGasto :=
  match s with
  | "administracionYDeposito" => .ok .administracionYDeposito
  | "gestionDiscrecionalDeCarteras" => .ok .gestionDiscrecionalDeCarteras
  | "necesarioParaLaObtencion" => .ok .necesarioParaLaObtencion
  | "deterioroDeBienes" => .ok .deterioroDeBienes
  | "otro" => .ok .otro
  | _ => .error s!"clase de gasto del capital mobiliario desconocida: {s}"

/-- Clase de rendimiento neto del art. 26.1 por su nombre. -/
def claseDeRendimiento (s : String) : Except String CapitalMobiliario.ClaseRendimientoNeto :=
  match s with
  | "valoresNegociables" => .ok .valoresNegociables
  | "asistenciaTecnica" => .ok .asistenciaTecnica
  | "arrendamientoDeBienesMueblesNegociosOMinas" => .ok .arrendamientoDeBienesMueblesNegociosOMinas
  | "subarrendamiento" => .ok .subarrendamiento
  | "propiedadIntelectualOIndustrial" => .ok .propiedadIntelectualOIndustrial
  | "derechoALaImagen" => .ok .derechoALaImagen
  | "segurosYRentas" => .ok .segurosYRentas
  | _ => .error s!"clase de rendimiento del capital mobiliario desconocida: {s}"

/-- Origen de los rendimientos del capital mobiliario: los apartados 1 a 3 del art. 25 van a la renta
del ahorro (art. 46.a) y el resto, a la general (art. 45). -/
def origenDe (s : String) (apartado : String) : Except String BaseImponibleYLiquidable.OrigenRenta :=
  match s with
  | "ahorro" =>
    match apartado with
    | "uno" => .ok (.capitalMobiliario .uno)
    | "dos" => .ok (.capitalMobiliario .dos)
    | "tres" => .ok (.capitalMobiliario .tres)
    | _ => .error s!"apartado del art. 25 desconocido: {apartado}"
  | "general" => .ok .capitalMobiliarioOtros
  | _ => .error s!"origen del capital mobiliario desconocido: {s}"

/-! ## Gastos del capital inmobiliario (art. 23.1) -/

/-- Un gasto del art. 23.1 desde su objeto JSON. -/
def gastoInmobiliario (j : Json) : Except String CapitalInmobiliario.Gasto := do
  let tipo ← textoDe j "tipo"
  let importe ← natDe j "importe"
  match tipo with
  | "interesesYFinanciacion" => pure (.interesesYFinanciacion importe)
  | "reparacionYConservacion" => pure (.reparacionYConservacion importe)
  | "tributosTasasYRecargos" =>
    let incide ← boolDe j "incideSobreElBien" true
    let sancionador ← boolDe j "caracterSancionador" false
    pure (.tributosTasasYRecargos importe incide sancionador)
  | "saldoDeDudosoCobro" =>
    let justificado ← boolDe j "justificado" false
    pure (.saldoDeDudosoCobro importe justificado)
  | "serviciosPersonalesDeTerceros" => pure (.serviciosPersonalesDeTerceros importe)
  | "amortizacionDelInmueble" =>
    let coste ← natDe j "costeDeAdquisicionSatisfecho"
    let valorCatastral ← natDe j "valorCatastralSinSuelo"
    pure (.amortizacionDelInmueble importe coste valorCatastral)
  | "amortizacionDeBienesCedidos" =>
    let efectiva ← boolDe j "depreciacionEfectiva" true
    pure (.amortizacionDeBienesCedidos importe efectiva)
  | "depreciacionDeDerechoDeUso" => pure (.depreciacionDeDerechoDeUso importe)
  | _ => throw s!"tipo de gasto del capital inmobiliario desconocido: {tipo}"

/-- Los gastos del art. 23.1 del array `gastos`. -/
def gastosInmobiliarios (j : Json) : Except String (List CapitalInmobiliario.Gasto) := do
  let xs ← arrayDe j "gastos"
  xs.toList.mapM gastoInmobiliario

/-! ## Gastos del capital mobiliario (art. 26.1) -/

/-- Un gasto del art. 26.1 desde su objeto JSON. -/
def gastoMobiliario (j : Json) : Except String CapitalMobiliario.Gasto := do
  let nombre ← textoDe j "clase"
  let clase ← claseDeGasto nombre
  let importe ← natDe j "importe"
  pure { clase := clase, importe := importe }

/-- Los gastos del art. 26.1 del array `gastos`. -/
def gastosMobiliarios (j : Json) : Except String (List CapitalMobiliario.Gasto) := do
  let xs ← arrayDe j "gastos"
  xs.toList.mapM gastoMobiliario

/-! ## Las entradas de cada bloque -/

/-- Gastos deducibles del trabajo del art. 19.2 desde el objeto `trabajo.gastos`. -/
def gastosDelTrabajo (j : Json) : Except String RendimientosTrabajo.GastosDeducibles := do
  let g := objeto j "gastos"
  let cotizaciones ← natDe g "cotizacionesSeguridadSocial"
  let derechos ← natDe g "derechosPasivos"
  let huerfanos ← natDe g "colegiosDeHuerfanos"
  let sindicales ← natDe g "cuotasSindicales"
  let colegiales ← natDe g "cuotasColegiales"
  let obligatoria ← boolDe g "colegiacionObligatoria" false
  let defensa ← natDe g "gastosDefensaJuridica"
  let traslado ← boolDe g "desempleadoQueAceptaTraslado" false
  let periodo ← boolDe g "periodoDelCambioOElSiguiente" false
  let activo ← boolDe g "trabajadorActivo" false
  pure
    { cotizacionesSeguridadSocial := cotizaciones
      derechosPasivos := derechos
      colegiosDeHuerfanos := huerfanos
      cuotasSindicales := sindicales
      cuotasColegiales := colegiales
      colegiacionObligatoria := obligatoria
      gastosDefensaJuridica := defensa
      desempleadoQueAceptaTraslado := traslado
      periodoDelCambioOElSiguiente := periodo
      trabajadorActivo := activo }

/-- Reducción de la DT 11.ª y la DT 12.ª de una prestación de previsión social, o cero si el objeto
`trabajo.reduccionRegimenTransitorio` no está. -/
def reduccionDelRegimenTransitorio (trabajo : Json) (integro : Centimos) :
    Except String Centimos := do
  match trabajo.getObjVal? "reduccionRegimenTransitorio" with
  | .error _ => pure 0
  | .ok r =>
    let nombreSistema ← textoDe r "sistema" "planDePensiones"
    let sistema ← sistemaDe nombreSistema
    let contingencia ← natDe r "anioDeLaContingencia"
    let cobro ← natDe r "anioDeCobro"
    let importe ← natDe r "importe" integro
    let parte ← natDe r "parteDeAportacionesHasta2006"
    let capital ← boolDe r "enFormaDeCapital" true
    pure (RegimenesTransitorios.reduccionDelArt17
      { sistema := sistema
        anioDeLaContingencia := contingencia
        anioDeCobro := cobro
        importe := importe
        parteDeAportacionesHasta2006 := parte
        enFormaDeCapital := capital })

/-- Arrendamiento de vivienda del art. 23.2, o `none` si el JSON no lo trae. -/
def arrendamientoDeVivienda (j : Json) :
    Except String (Option CapitalInmobiliario.ArrendamientoDeVivienda) := do
  match j.getObjVal? "arrendamiento" with
  | .error _ => pure none
  | .ok a =>
    let fecha ← fechaDe a "fecha"
    let rentaInicial ← natDe a "rentaInicial"
    let ultimaRenta ← natDe a "ultimaRentaDelContratoAnteriorActualizada"
    let nuevoContrato ← boolDe a "nuevoContratoDelMismoArrendador" false
    let primeraVez ← boolDe a "primeraVezQueSeAlquila" false
    let granTenedor ← boolDe a "granTenedor" false
    let tensionado ← boolDe a "zonaDeMercadoResidencialTensionado" false
    let joven ← boolDe a "arrendatarioEntre18y35" false
    let proporcion ← natDe a "proporcionDelRendimientoDeArrendatariosEntre18y35" 10000
    let porDebajo ← boolDe a "rentaPorDebajoDelLimiteMaximoDePrecios" false
    let noExcede ← boolDe a "rentaNoExcedeDelLimiteMaximoDePrecios" false
    let cincoAnios ← boolDe a "plazoMinimoDeCincoAniosFinalizado" false
    let mismoArrendatario ← boolDe a "mismoArrendatario" false
    let administracion ← boolDe a "arrendatarioAdministracionOEntidadSinFinesLucrativos" false
    let vulnerables ← boolDe a "destinoSocialOAlojamientoDeVulnerables" false
    let programaPublico ← boolDe a "programaPublicoDeViviendaConLimitacionDeRenta" false
    let rehabilitacion ← boolDe a "rehabilitacionFinalizadaEnLosDosAniosAnteriores" false
    let prorroga ← boolDe a "prorrogaTacitaDelArt10LAU" false
    let vencidoTras2026 ←
      boolDe a "plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026" false
    let cumpleLAU ← boolDe a "cumpleElArt17punto6LAU" true
    let presentadaAntes ← boolDe a "autoliquidacionPresentadaAntesDelProcedimiento" true
    pure (some
      { fechaDeCelebracion := fecha
        rentaInicial := rentaInicial
        ultimaRentaDelContratoAnteriorActualizada := ultimaRenta
        nuevoContratoDelMismoArrendador := nuevoContrato
        primeraVezQueSeAlquila := primeraVez
        granTenedor := granTenedor
        zonaDeMercadoResidencialTensionado := tensionado
        arrendatarioEntre18y35 := joven
        proporcionDelRendimientoDeArrendatariosEntre18y35 := proporcion
        rentaPorDebajoDelLimiteMaximoDePrecios := porDebajo
        rentaNoExcedeDelLimiteMaximoDePrecios := noExcede
        plazoMinimoDeCincoAniosFinalizado := cincoAnios
        mismoArrendatario := mismoArrendatario
        arrendatarioAdministracionOEntidadSinFinesLucrativos := administracion
        destinoSocialOAlojamientoDeVulnerables := vulnerables
        programaPublicoDeViviendaConLimitacionDeRenta := programaPublico
        rehabilitacionFinalizadaEnLosDosAniosAnteriores := rehabilitacion
        prorrogaTacitaDelArt10LAU := prorroga
        plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 := vencidoTras2026
        cumpleElArt17punto6LAU := cumpleLAU
        autoliquidacionPresentadaAntesDelProcedimiento := presentadaAntes })

/-- Mínimo del contribuyente de Madrid para una edad, con las cuantías de `parametrosMadrid2025`. -/
def minimoDelContribuyenteMadrid (edad : Nat) : Centimos :=
  LeyEspanola.Territorial.MinimosIRPFMadrid.parametrosMadrid2025.minimoDelContribuyenteDeEdad edad

/-- Ajuste del art. 56.3: la diferencia entre el mínimo del contribuyente de Madrid y el estatal. -/
def ajusteAutonomicoMadrid (edad : Nat) : Saldo :=
  (minimoDelContribuyenteMadrid edad : Saldo) - (Minimos.minimoDelContribuyente edad : Saldo)

/-- Los datos de la liquidación desde el JSON. -/
def datosDelJson (j : Json) : Except String Liquidacion.Datos := do
  let trabajo := objeto j "trabajo"
  let integro ← natDe trabajo "integro"
  let reduccion ← reduccionDelRegimenTransitorio trabajo integro
  let gastosTrabajo ← gastosDelTrabajo trabajo
  let rentasOtras ← natDe j "rentasDistintasDelTrabajoNoExentas"
  let inmobiliario := objeto j "inmobiliario"
  let inmobIntegros ← natDe inmobiliario "integros"
  let inmobGastos ← gastosInmobiliarios inmobiliario
  let inmobRegularizado ← natDe inmobiliario "regularizado"
  let arrendamiento ← arrendamientoDeVivienda inmobiliario
  let imputaciones ← natDe j "imputacionesInmobiliarias"
  let actividades ← intDe j "actividadesEconomicas"
  let mobiliario := objeto j "capitalMobiliario"
  let mobIntegros ← natDe mobiliario "integros"
  let mobGastos ← gastosMobiliarios mobiliario
  let nombreClase ← textoDe mobiliario "clase" "valoresNegociables"
  let claseMob ← claseDeRendimiento nombreClase
  let nombreOrigen ← textoDe mobiliario "origen" "ahorro"
  let apartado ← textoDe mobiliario "apartado" "uno"
  let origenMob ← origenDe nombreOrigen apartado
  let ganancias := objeto j "ganancias"
  let valorTransmision ← natDe ganancias "valorDeTransmision"
  let valorAdquisicion ← natDe ganancias "valorDeAdquisicion"
  let exenta ← boolDe ganancias "exenta" false
  let sinTransmision ← intDe ganancias "sinTransmision"
  let circunstancias := objeto j "circunstancias"
  let edad ← natDe circunstancias "edadDelContribuyente" 30
  let minoraciones := objeto j "minoraciones"
  let retenciones ← natDe minoraciones "retencionesEIngresosACuenta"
  let pagosFraccionados ← natDe minoraciones "pagosFraccionados"
  let dobleImposicion ← natDe minoraciones "dobleImposicionInternacional"
  let retenciones9911 ← natDe minoraciones "retencionesArt9911"
  let retencionesCambioResidencia ← natDe minoraciones "retencionesPorCambioDeResidencia"
  let deduccionesComunidad ← natDe j "deduccionesDeLaComunidad"
  let ejercicio ← natDe j "ejercicio" 2025
  pure
    { trabajoIntegro := restarSinNegativo integro reduccion
      trabajoGastos := gastosTrabajo
      rentasDistintasDelTrabajoNoExentas := rentasOtras
      inmobiliarioIntegros := inmobIntegros
      inmobiliarioGastos := inmobGastos
      inmobiliarioRegularizado := inmobRegularizado
      inmobiliarioArrendamiento := arrendamiento
      imputacionesInmobiliarias := imputaciones
      actividadesEconomicas := actividades
      capitalMobiliarioIntegros := mobIntegros
      capitalMobiliarioGastos := mobGastos
      claseCapitalMobiliario := claseMob
      origenCapitalMobiliario := origenMob
      valorDeTransmision := valorTransmision
      valorDeAdquisicion := valorAdquisicion
      gananciaExenta := exenta
      gananciaSinTransmision := sinTransmision
      circunstancias :=
        { edadDelContribuyente := edad, ajusteAutonomico := ajusteAutonomicoMadrid edad }
      escalas := { general := LeyEspanola.Territorial.IRPFAutonomico.escalaAutonomicaMadrid }
      deduccionesDeLaComunidad := deduccionesComunidad
      anioImpositivo := ejercicio
      minoraciones :=
        { retencionesEIngresosACuenta := retenciones
          pagosFraccionados := pagosFraccionados
          dobleImposicionInternacional := dobleImposicion
          retencionesArt9911 := retenciones9911
          retencionesPorCambioDeResidencia := retencionesCambioResidencia } }

/-! ## La salida -/

/-- Escribe una línea `clave=valor` en céntimos de un importe con signo. -/
def linea (clave : String) (valor : Int) : IO Unit :=
  IO.println s!"{clave}={valor}"

/-- Escribe una línea `clave=valor` en céntimos de un importe sin signo. -/
def lineaNat (clave : String) (valor : Nat) : IO Unit :=
  IO.println s!"{clave}={valor}"

/-- Escribe la liquidación completa clave a clave, con los importes en céntimos. -/
def escribirLiquidacion (d : Liquidacion.Datos) : IO Unit := do
  let l := Liquidacion.liquidacion d
  -- rendimientos de cada fuente
  linea "trabajo.neto" (RendimientosTrabajo.rendimientoNeto d.trabajoGastos d.trabajoIntegro)
  linea "trabajo.rendimientoNeto" l.rendimientoTrabajo
  linea "inmobiliario.neto"
    (CapitalInmobiliario.rendimientoNetoDel23punto1 d.inmobiliarioIntegros d.inmobiliarioGastos
      d.inmobiliarioExcesosPendientes)
  lineaNat "inmobiliario.reduccionArt232"
    (match d.inmobiliarioArrendamiento with
      | none => 0
      | some a =>
        CapitalInmobiliario.reduccionPorArrendamientoDeVivienda a
          (partePositiva (CapitalInmobiliario.rendimientoNetoDel23punto1 d.inmobiliarioIntegros
            d.inmobiliarioGastos d.inmobiliarioExcesosPendientes))
          d.inmobiliarioRegularizado)
  linea "inmobiliario.rendimientoNeto" l.rendimientoInmobiliario
  linea "capitalMobiliario.neto"
    (CapitalMobiliario.rendimientoNeto d.claseCapitalMobiliario d.capitalMobiliarioIntegros
      d.capitalMobiliarioGastos)
  linea "capitalMobiliario.general" l.capitalMobiliarioGeneral
  -- bases
  linea "baseImponible.general" l.baseImponible.general
  lineaNat "baseImponible.ahorro" l.baseImponible.ahorro
  linea "baseLiquidable.general" l.baseLiquidable.general
  lineaNat "baseLiquidable.ahorro" l.baseLiquidable.ahorro
  lineaNat "minimo" l.minimo
  lineaNat "minimoAutonomico" l.minimoAutonomico
  lineaNat "minimoSinBase" l.minimoSinBase
  lineaNat "baseGravamen.general" l.bases.general
  lineaNat "baseGravamen.ahorro" l.bases.ahorro
  -- cuotas
  lineaNat "cuotaEstatal.general" (aplicarEscala CuotaYEscalas.escalaGeneralEstatal l.bases.general)
  lineaNat "cuotaAutonomica.general"
    (aplicarEscala LeyEspanola.Territorial.IRPFAutonomico.escalaAutonomicaMadrid l.bases.general)
  lineaNat "cuotaEstatal.minimoGeneral"
    (aplicarEscala CuotaYEscalas.escalaGeneralEstatal
      (CuotaYEscalas.minimoEnGeneral l.minimo l.bases.general))
  lineaNat "cuotaAutonomica.minimoGeneral"
    (aplicarEscala LeyEspanola.Territorial.IRPFAutonomico.escalaAutonomicaMadrid
      (CuotaYEscalas.minimoEnGeneral l.minimoAutonomico l.bases.general))
  lineaNat "cuotaEstatal.generalNeta"
    (CuotaYEscalas.cuotaIntegraGeneralEstatal l.bases.general l.minimo)
  lineaNat "cuotaAutonomica.generalNeta"
    (CuotaYEscalas.cuotaEscala LeyEspanola.Territorial.IRPFAutonomico.escalaAutonomicaMadrid
      l.bases.general (CuotaYEscalas.minimoEnGeneral l.minimoAutonomico l.bases.general))
  lineaNat "cuotaEstatal.ahorro" (aplicarEscala CuotaYEscalas.escalaAhorroEstatal l.bases.ahorro)
  lineaNat "cuotaAutonomica.ahorro"
    (aplicarEscala CuotaYEscalas.escalaAhorroAutonomica l.bases.ahorro)
  lineaNat "cuotaEstatal.minimoAhorro"
    (aplicarEscala CuotaYEscalas.escalaAhorroEstatal
      (CuotaYEscalas.minimoEnAhorro l.minimo l.bases.general l.bases.ahorro))
  lineaNat "cuotaAutonomica.minimoAhorro"
    (aplicarEscala CuotaYEscalas.escalaAhorroAutonomica
      (CuotaYEscalas.minimoEnAhorro l.minimoAutonomico l.bases.general l.bases.ahorro))
  lineaNat "cuotaEstatal.ahorroNeta"
    (CuotaYEscalas.cuotaIntegraAhorroEstatal l.bases.ahorro l.minimo l.bases.general)
  lineaNat "cuotaAutonomica.ahorroNeta"
    (CuotaYEscalas.cuotaEscala CuotaYEscalas.escalaAhorroAutonomica l.bases.ahorro
      (CuotaYEscalas.minimoEnAhorro l.minimoAutonomico l.bases.general l.bases.ahorro))
  lineaNat "cuotaIntegraEstatal" l.cuotaIntegraEstatal
  lineaNat "cuotaIntegraAutonomica" l.cuotaIntegraAutonomica
  lineaNat "cuotaIntegraTotal" l.cuotaIntegraTotal
  lineaNat "cuotaLiquidaEstatal" l.cuotaLiquidaEstatal
  lineaNat "cuotaLiquidaAutonomica" l.cuotaLiquidaAutonomica
  lineaNat "cuotaLiquidaTotal" l.cuotaLiquidaTotal
  lineaNat "retencionesEIngresosACuenta"
    (LeyEspanola.IRPF.CuotaYEscalas.MinoracionesCuotaDiferencial.total d.minoraciones)
  linea "cuotaDiferencial" l.cuotaDiferencial
  lineaNat "aIngresar" l.aIngresar
  lineaNat "aDevolver" l.aDevolver

/-- La reducción de la DT 11.ª y la DT 12.ª que el arnés aplica antes del flujo, leída otra vez del
JSON con valor cero si no se puede. -/
def reduccionDeLaEntrada (j : Json) : Centimos :=
  match natDe (objeto j "trabajo") "integro" with
  | .ok integro =>
    match reduccionDelRegimenTransitorio (objeto j "trabajo") integro with
    | .ok r => r
    | .error _ => 0
  | .error _ => 0

/-- Ejecuta el arnés sobre la ruta que llega como primer argumento. -/
def ejecutar (args : List String) : IO UInt32 := do
  match args with
  | [] =>
    IO.eprintln "uso: lake env lean --run tools/k6/arnes.lean <ruta del JSON de entradas>"
    return 2
  | ruta :: _ =>
    let texto ← IO.FS.readFile ruta
    match Json.parse texto with
    | .error e =>
      IO.eprintln s!"el JSON no se puede leer: {e}"
      return 1
    | .ok j =>
      match datosDelJson j with
      | .error e =>
        IO.eprintln s!"entradas incorrectas: {e}"
        return 1
      | .ok d =>
        lineaNat "entrada.trabajoIntegro" d.trabajoIntegro
        lineaNat "entrada.reduccionRegimenTransitorio" (reduccionDeLaEntrada j)
        linea "entrada.ajusteAutonomico" d.circunstancias.ajusteAutonomico
        lineaNat "entrada.minimoAutonomico"
          (Minimos.minimoPersonalYFamiliarAutonomico d.circunstancias)
        escribirLiquidacion d
        return 0

end LeyEspanola.IRPF.K6

/-- Punto de entrada del intérprete de Lean (`lean --run`): un argumento, la ruta del JSON. -/
def main (args : List String) : IO UInt32 := LeyEspanola.IRPF.K6.ejecutar args
