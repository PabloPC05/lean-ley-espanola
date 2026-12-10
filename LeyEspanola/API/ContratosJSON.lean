import Lean.Data.Json
import LeyEspanola.IRPF.Liquidacion

/-!
# Contrato JSON de la liquidación del IRPF

Superficie de servicio del motor de liquidación: traduce una solicitud JSON a
`Liquidacion.Datos`, ejecuta `Liquidacion.liquidacion` y devuelve todas las magnitudes del resultado
en céntimos, junto con la lista de preceptos que la solicitud activa (`citasAplicadas`). No formaliza
ningún precepto nuevo: cada magnitud es la que ya calcula el módulo que la declara, y el contrato solo
fija cómo entra y cómo sale.

El módulo no lo importa `LeyEspanola.lean`, porque no forma parte de la formalización de la ley sino de
su uso: un `[[lean_exe]]` futuro importa `LeyEspanola.API.ContratosJSON` y llama a
`procesarSolicitudJson` con el texto de la entrada estándar.

## Convenios del contrato

* **Unidades.** Todos los importes van en céntimos de euro enteros, sin decimales, que es la unidad de
  `Tipos.Centimos` (`abbrev Centimos := Nat`). Los saldos que el modelo lleva con signo —rendimientos
  netos, bases imponibles y liquidables generales, cuota diferencial— se devuelven como enteros con
  signo, que es el tipo `Tipos.Saldo` (`abbrev Saldo := Int`). Una base liquidable general negativa
  sigue siendo negativa en la respuesta, como en `Liquidacion.baseLiquidable`, y no se trunca a cero:
  esa pérdida es la que el art. 50.3 permite compensar en los cuatro ejercicios siguientes.
* **Qué significa «céntimos» en un campo negativo.** El signo es del saldo, no de la moneda: `-114900`
  son menos 1.149 euros.
* **Ausencia de un campo.** Toda clave es opcional y su ausencia equivale al valor por defecto con el
  que el módulo correspondiente declara el campo (`{}` en las estructuras, `0` en las cuantías,
  `false` en los interruptores), que es el que la propia formalización usa en sus ejemplos.
* **Enumeraciones.** Se codifican como el nombre del constructor en texto (`"valoresNegociables"`,
  `"grado65OMas"`, `"hijo"`), o como objeto `{"capitalMobiliario": "dos"}` cuando el constructor lleva
  parámetro, como `BaseImponibleYLiquidable.OrigenRenta.capitalMobiliario`. Un texto desconocido es
  error de la solicitud, no se ignora.
* **Listas con constructor.** Los gastos del capital inmobiliario son un tipo inductivo con aridad
  distinta por constructor y se codifican como objeto con la clave `"clase"`:
  `{"clase": "amortizacionDelInmueble", "importe": 300000, "costeDeAdquisicionSatisfecho": 20000000,
  "valorCatastralSinSuelo": 6000000}`.
* **Instancias JSON.** Las de los tipos del modelo (`Fecha`, `GradoDiscapacidad`, `TramoEscala`,
  `GastosDeducibles`, `CapitalInmobiliario.Gasto`, `OrigenRenta` y los demás que aparecen en
  `Liquidacion.Datos`) se declaran en este módulo, porque los módulos de `LeyEspanola/IRPF/` no traen
  ninguna: solo están en contexto en quien importe `LeyEspanola.API.ContratosJSON`.
* **Los criterios interpretativos viajan en la solicitud.** Los que el modelo deja abiertos y cambian
  el resultado se exponen como campos: `centimoImparDelArt68ALaComunidad` (`Liquidacion.Criterios`,
  arts. 67.1.b) y 77.1.a)), `gastosDelEjercicioPrimero`, `prorrogaTacitaEntraEnElMaximo` y
  `arrendamientoDeViviendaAntesQueIrregularidad` (`CapitalInmobiliario.Criterios`, arts. 23.1.a.1.º,
  23.2 y 23.3). Ausentes, rigen los del módulo, que son los que el propio modelo adopta por defecto.

## Las citas que devuelve `citasAplicadas`

La lista dice qué preceptos ha activado la solicitud, con el formato de cita del repositorio
(`[LIRPF 17]`). Se activa una cita cuando la solicitud **declara** la clave que ese precepto consume,
aunque el importe sea cero, o cuando el campo lleva un valor distinto del de por defecto construido a
mano, sin JSON de por medio. Se devuelven en el orden de los artículos: primero las que dependen de los
campos presentes y después las que el flujo ejecuta siempre, porque `Liquidacion.liquidacion` encadena
todos los pasos del art. 15.2 sin atajos.

Decisión del contrato: la activación es por presencia de la clave y no por importe, para que un cero
explícito no se confunda con una renta que el contribuyente no tiene.
Caso: la solicitud `{"trabajoIntegro": 0}` devuelve `[LIRPF 17]`, `[LIRPF 19.2.f]` y `[LIRPF 20]`, porque
el contribuyente declara la fuente de renta aunque el rendimiento sea nulo; la solicitud `{}` no devuelve
ninguna de las tres, porque no declara ninguna renta del trabajo.
Fuente: LIRPF art. 15.2 (BOE-A-2006-20764), que ordena calificar e integrar las rentas antes de
cuantificar la deuda, y `LeyEspanola/IRPF/Liquidacion.lean`, que encadena esos pasos.

## Simplificaciones y lagunas del contrato

Simplificación: las escalas autonómicas se piden como lista de tramos (`TramoEscala`: `hasta`,
`cuotaPrevia`, `tipoPB` en puntos básicos) y la del ahorro es opcional; ausente, se toma la del art. 76
que fija `CuotaYEscalas.escalaAhorroAutonomica`, mientras que la escala general ausente queda vacía y no
se sustituye por la estatal.
Caso: una solicitud sin `escalaGeneral` devuelve cuota íntegra autonómica 0 y cuota íntegra estatal
242550 con los datos del escenario `asalariadoSimple`; con `escalaGeneral` igual a la estatal, las dos
cuotas valen 242550.
Fuente: LIRPF art. 74.1.1.º, que remite a las escalas «aprobadas por la Comunidad Autónoma» conforme a
la Ley 22/2009, frente al art. 76, que sí fija la escala del ahorro; lo razona `Liquidacion.lean` en su
sección de desajustes.

Laguna: el contrato no expone la parte del mínimo personal y familiar que no encuentra base liquidable
como saldo aprovechable en otro ejercicio, porque el modelo no la traslada a ningún sitio (art. 56.2
frente a los arts. 63.1.1.º y 74.1.1.º). Se devuelve en `minimoSinBase` para que el llamante la vea, con
el mismo papel que tiene en `Liquidacion.minimoSinBase`.
Caso: base liquidable general de 1.698 euros, base del ahorro de 1.000 y mínimo de 5.550: la respuesta da
`minimoSinBase` 285.200 céntimos (2.852 euros) y no lo resta de ninguna otra magnitud.
Fuente: `LeyEspanola/IRPF/Liquidacion.lean`, sección «Desajustes del modelo y lagunas encontrados».

## Comprobaciones

Los ejemplos del final encadenan JSON → `Datos` → `liquidacion` y comprueban, con `decide`, que los
importes coinciden con los de los escenarios de `LeyEspanola/IRPF/Liquidacion.lean`, que la ida y vuelta
`toJson`/`fromJson?` conserva la solicitud y que las citas se activan como dice este docstring.
-/

namespace LeyEspanola.API.ContratosJSON

open Lean (Json FromJson ToJson)
open LeyEspanola.IRPF

/-! ## Utilidades de lectura y escritura del JSON -/

/-- Falla si el valor no es un objeto JSON. -/
def exigirObjeto (j : Json) : Except String Unit := do
  let _ ← j.getObj?
  return ()

/-- Lee la clave `k` del objeto `j`; si no está, devuelve el valor por defecto del contrato. -/
def campo [FromJson α] (j : Json) (k : String) (porDefecto : α) : Except String α :=
  match j.getObjVal? k with
  | .error _ => .ok porDefecto
  | .ok v => FromJson.fromJson? v

/-- Lee la clave `k` del objeto `j`, que el contrato exige: sin ella la solicitud no se puede liquidar. -/
def campoRequerido [FromJson α] (j : Json) (k : String) : Except String α := do
  FromJson.fromJson? (← j.getObjVal? k)

/-- Rutas con puntos de las claves de un objeto JSON, hasta `n` niveles de anidamiento. Los elementos
de un array no se recorren: para activar una cita basta la clave de la lista. -/
def rutasHasta : Nat → Json → List String
  | 0, _ => []
  | n + 1, .obj kvs =>
    kvs.toList.flatMap (fun (k, v) => k :: (rutasHasta n v).map (fun r => k ++ "." ++ r))
  | _, _ => []

/-- Claves declaradas por el JSON de entrada, con puntos para las anidadas (`trabajoGastos.cuotasColegiales`).
El contrato anida como mucho tres niveles, de modo que ocho bastan. -/
def clavesDe (j : Json) : List String := rutasHasta 8 j

/-! Las listas se escriben y se leen con `List.map` y `Array.mk` en vez de con `Array.map` y
`Array.mapM`, que el kernel no reduce: con las de la biblioteca, `decide` no puede ver el valor de un
array y las comprobaciones de este módulo se quedarían en un término sin reducir. El texto JSON que
sale es el mismo `Json.arr` de los mismos elementos. -/

/-- Escribe una lista como array JSON. -/
def listaATextoJson [ToJson α] (l : List α) : Json :=
  Json.arr (Array.mk (l.map ToJson.toJson))

/-- Escribe una lista opcional: `null` cuando no hay. -/
def listaOpcionalATextoJson [ToJson α] : Option (List α) → Json
  | none => Json.null
  | some l => listaATextoJson l

/-- Lee un array JSON como lista. -/
def listaDeArray [FromJson α] (j : Json) : Except String (List α) := do
  match j with
  | .arr a => a.toList.mapM FromJson.fromJson?
  | _ => throw "se esperaba un array"

/-- Lee la clave `k` como lista; si no está, la lista por defecto del contrato. -/
def campoLista [FromJson α] (j : Json) (k : String) (porDefecto : List α) : Except String (List α) :=
  match j.getObjVal? k with
  | .error _ => .ok porDefecto
  | .ok v => listaDeArray v

/-- Lee la clave `k` como lista opcional: ausente o `null` es `none`. -/
def campoListaOpcional [FromJson α] (j : Json) (k : String) : Except String (Option (List α)) :=
  match j.getObjVal? k with
  | .error _ => .ok none
  | .ok v =>
    match v with
    | .null => .ok none
    | v => Except.map some (listaDeArray v)

/-! ## Etiquetas de las enumeraciones -/

instance : ToJson GradoDiscapacidad where
  toJson
    | .ninguna => Json.str "ninguna"
    | .grado33 => Json.str "grado33"
    | .grado33MovilidadOAsistencia => Json.str "grado33MovilidadOAsistencia"
    | .grado65OMas => Json.str "grado65OMas"

instance : FromJson GradoDiscapacidad where
  fromJson? j := do
    match (← j.getStr?) with
    | "ninguna" => return .ninguna
    | "grado33" => return .grado33
    | "grado33MovilidadOAsistencia" => return .grado33MovilidadOAsistencia
    | "grado65OMas" => return .grado65OMas
    | s => throw s!"grado de discapacidad desconocido: {s}"

instance : ToJson CapitalMobiliario.ClaseGasto where
  toJson
    | .administracionYDeposito => Json.str "administracionYDeposito"
    | .gestionDiscrecionalDeCarteras => Json.str "gestionDiscrecionalDeCarteras"
    | .necesarioParaLaObtencion => Json.str "necesarioParaLaObtencion"
    | .deterioroDeBienes => Json.str "deterioroDeBienes"
    | .otro => Json.str "otro"

instance : FromJson CapitalMobiliario.ClaseGasto where
  fromJson? j := do
    match (← j.getStr?) with
    | "administracionYDeposito" => return .administracionYDeposito
    | "gestionDiscrecionalDeCarteras" => return .gestionDiscrecionalDeCarteras
    | "necesarioParaLaObtencion" => return .necesarioParaLaObtencion
    | "deterioroDeBienes" => return .deterioroDeBienes
    | "otro" => return .otro
    | s => throw s!"clase de gasto del capital mobiliario desconocida: {s}"

instance : ToJson CapitalMobiliario.ClaseRendimientoNeto where
  toJson
    | .valoresNegociables => Json.str "valoresNegociables"
    | .asistenciaTecnica => Json.str "asistenciaTecnica"
    | .arrendamientoDeBienesMueblesNegociosOMinas => Json.str "arrendamientoDeBienesMueblesNegociosOMinas"
    | .subarrendamiento => Json.str "subarrendamiento"
    | .propiedadIntelectualOIndustrial => Json.str "propiedadIntelectualOIndustrial"
    | .derechoALaImagen => Json.str "derechoALaImagen"
    | .segurosYRentas => Json.str "segurosYRentas"

instance : FromJson CapitalMobiliario.ClaseRendimientoNeto where
  fromJson? j := do
    match (← j.getStr?) with
    | "valoresNegociables" => return .valoresNegociables
    | "asistenciaTecnica" => return .asistenciaTecnica
    | "arrendamientoDeBienesMueblesNegociosOMinas" => return .arrendamientoDeBienesMueblesNegociosOMinas
    | "subarrendamiento" => return .subarrendamiento
    | "propiedadIntelectualOIndustrial" => return .propiedadIntelectualOIndustrial
    | "derechoALaImagen" => return .derechoALaImagen
    | "segurosYRentas" => return .segurosYRentas
    | s => throw s!"clase de rendimiento neto desconocida: {s}"

instance : ToJson Minimos.VinculoDescendiente where
  toJson
    | .hijo => Json.str "hijo"
    | .tutela => Json.str "tutela"
    | .acogimiento => Json.str "acogimiento"

instance : FromJson Minimos.VinculoDescendiente where
  fromJson? j := do
    match (← j.getStr?) with
    | "hijo" => return .hijo
    | "tutela" => return .tutela
    | "acogimiento" => return .acogimiento
    | s => throw s!"vínculo del descendiente desconocido: {s}"

instance : ToJson BaseImponibleYLiquidable.Apartado25 where
  toJson
    | .uno => Json.str "uno"
    | .dos => Json.str "dos"
    | .tres => Json.str "tres"

instance : FromJson BaseImponibleYLiquidable.Apartado25 where
  fromJson? j := do
    match (← j.getStr?) with
    | "uno" => return .uno
    | "dos" => return .dos
    | "tres" => return .tres
    | s => throw s!"apartado del art. 25 desconocido: {s}"

instance : ToJson BaseImponibleYLiquidable.OrigenRenta where
  toJson
    | .trabajo => Json.str "trabajo"
    | .capitalInmobiliario => Json.str "capitalInmobiliario"
    | .capitalMobiliario a => Json.mkObj [("capitalMobiliario", ToJson.toJson a)]
    | .capitalMobiliarioOtros => Json.str "capitalMobiliarioOtros"
    | .actividadesEconomicas => Json.str "actividadesEconomicas"
    | .imputacionArt45 => Json.str "imputacionArt45"
    | .gananciaTransmision => Json.str "gananciaTransmision"
    | .gananciaNoTransmision => Json.str "gananciaNoTransmision"
    | .perdidaTransmision => Json.str "perdidaTransmision"
    | .perdidaNoTransmision => Json.str "perdidaNoTransmision"

instance : FromJson BaseImponibleYLiquidable.OrigenRenta where
  fromJson? j := do
    match j with
    | .str s =>
      match s with
      | "trabajo" => return .trabajo
      | "capitalInmobiliario" => return .capitalInmobiliario
      | "capitalMobiliarioOtros" => return .capitalMobiliarioOtros
      | "actividadesEconomicas" => return .actividadesEconomicas
      | "imputacionArt45" => return .imputacionArt45
      | "gananciaTransmision" => return .gananciaTransmision
      | "gananciaNoTransmision" => return .gananciaNoTransmision
      | "perdidaTransmision" => return .perdidaTransmision
      | "perdidaNoTransmision" => return .perdidaNoTransmision
      | s => throw s!"origen de renta desconocido: {s}"
    | .obj _ =>
      return .capitalMobiliario (← campoRequerido j "capitalMobiliario")
    | _ => throw "origen de renta: se esperaba texto u objeto con capitalMobiliario"

/-! ## Estructuras de entrada: art. 19.2, art. 23, arts. 25 a 26, arts. 56 a 61 y arts. 62 a 79 -/

instance : ToJson Fecha where
  toJson f :=
    Json.mkObj [("anio", ToJson.toJson f.anio), ("mes", ToJson.toJson f.mes),
      ("dia", ToJson.toJson f.dia)]

instance : FromJson Fecha where
  fromJson? j := do
    exigirObjeto j
    return { anio := ← campoRequerido j "anio", mes := ← campoRequerido j "mes",
             dia := ← campoRequerido j "dia" }

instance : ToJson RendimientosTrabajo.GastosDeducibles where
  toJson g :=
    Json.mkObj [
      ("cotizacionesSeguridadSocial", ToJson.toJson g.cotizacionesSeguridadSocial),
      ("derechosPasivos", ToJson.toJson g.derechosPasivos),
      ("colegiosDeHuerfanos", ToJson.toJson g.colegiosDeHuerfanos),
      ("cuotasSindicales", ToJson.toJson g.cuotasSindicales),
      ("cuotasColegiales", ToJson.toJson g.cuotasColegiales),
      ("colegiacionObligatoria", ToJson.toJson g.colegiacionObligatoria),
      ("gastosDefensaJuridica", ToJson.toJson g.gastosDefensaJuridica),
      ("desempleadoQueAceptaTraslado", ToJson.toJson g.desempleadoQueAceptaTraslado),
      ("periodoDelCambioOElSiguiente", ToJson.toJson g.periodoDelCambioOElSiguiente),
      ("gradoDiscapacidad", ToJson.toJson g.gradoDiscapacidad),
      ("trabajadorActivo", ToJson.toJson g.trabajadorActivo)]

instance : FromJson RendimientosTrabajo.GastosDeducibles where
  fromJson? j := do
    exigirObjeto j
    return {
      cotizacionesSeguridadSocial := ← campo j "cotizacionesSeguridadSocial" 0
      derechosPasivos := ← campo j "derechosPasivos" 0
      colegiosDeHuerfanos := ← campo j "colegiosDeHuerfanos" 0
      cuotasSindicales := ← campo j "cuotasSindicales" 0
      cuotasColegiales := ← campo j "cuotasColegiales" 0
      colegiacionObligatoria := ← campo j "colegiacionObligatoria" false
      gastosDefensaJuridica := ← campo j "gastosDefensaJuridica" 0
      desempleadoQueAceptaTraslado := ← campo j "desempleadoQueAceptaTraslado" false
      periodoDelCambioOElSiguiente := ← campo j "periodoDelCambioOElSiguiente" false
      gradoDiscapacidad := ← campo j "gradoDiscapacidad" .ninguna
      trabajadorActivo := ← campo j "trabajadorActivo" false }

instance : ToJson CapitalInmobiliario.Gasto where
  toJson
    | .interesesYFinanciacion importe =>
      Json.mkObj [("clase", Json.str "interesesYFinanciacion"), ("importe", ToJson.toJson importe)]
    | .reparacionYConservacion importe =>
      Json.mkObj [("clase", Json.str "reparacionYConservacion"), ("importe", ToJson.toJson importe)]
    | .tributosTasasYRecargos importe incide caracter =>
      Json.mkObj [("clase", Json.str "tributosTasasYRecargos"), ("importe", ToJson.toJson importe),
        ("incideSobreLosRendimientosOElBien", ToJson.toJson incide),
        ("caracterSancionador", ToJson.toJson caracter)]
    | .saldoDeDudosoCobro importe justificado =>
      Json.mkObj [("clase", Json.str "saldoDeDudosoCobro"), ("importe", ToJson.toJson importe),
        ("justificado", ToJson.toJson justificado)]
    | .serviciosPersonalesDeTerceros importe =>
      Json.mkObj [("clase", Json.str "serviciosPersonalesDeTerceros"),
        ("importe", ToJson.toJson importe)]
    | .amortizacionDelInmueble importe coste valorCatastral =>
      Json.mkObj [("clase", Json.str "amortizacionDelInmueble"), ("importe", ToJson.toJson importe),
        ("costeDeAdquisicionSatisfecho", ToJson.toJson coste),
        ("valorCatastralSinSuelo", ToJson.toJson valorCatastral)]
    | .amortizacionDeBienesCedidos importe depreciacion =>
      Json.mkObj [("clase", Json.str "amortizacionDeBienesCedidos"), ("importe", ToJson.toJson importe),
        ("depreciacionEfectiva", ToJson.toJson depreciacion)]
    | .depreciacionDeDerechoDeUso parteProporcional =>
      Json.mkObj [("clase", Json.str "depreciacionDeDerechoDeUso"),
        ("parteProporcionalDelValorDeAdquisicion", ToJson.toJson parteProporcional)]

instance : FromJson CapitalInmobiliario.Gasto where
  fromJson? j := do
    exigirObjeto j
    let clase : String ← campoRequerido j "clase"
    match clase with
    | "interesesYFinanciacion" =>
      return .interesesYFinanciacion (← campoRequerido j "importe")
    | "reparacionYConservacion" =>
      return .reparacionYConservacion (← campoRequerido j "importe")
    | "tributosTasasYRecargos" =>
      return .tributosTasasYRecargos (← campoRequerido j "importe")
        (← campo j "incideSobreLosRendimientosOElBien" false) (← campo j "caracterSancionador" false)
    | "saldoDeDudosoCobro" =>
      return .saldoDeDudosoCobro (← campoRequerido j "importe") (← campo j "justificado" false)
    | "serviciosPersonalesDeTerceros" =>
      return .serviciosPersonalesDeTerceros (← campoRequerido j "importe")
    | "amortizacionDelInmueble" =>
      return .amortizacionDelInmueble (← campoRequerido j "importe")
        (← campoRequerido j "costeDeAdquisicionSatisfecho")
        (← campoRequerido j "valorCatastralSinSuelo")
    | "amortizacionDeBienesCedidos" =>
      return .amortizacionDeBienesCedidos (← campoRequerido j "importe")
        (← campo j "depreciacionEfectiva" false)
    | "depreciacionDeDerechoDeUso" =>
      return .depreciacionDeDerechoDeUso (← campoRequerido j "parteProporcionalDelValorDeAdquisicion")
    | s => throw s!"gasto del capital inmobiliario desconocido: {s}"

instance : ToJson CapitalInmobiliario.ExcesosPendientes where
  toJson e :=
    Json.mkObj [("deHace1", ToJson.toJson e.deHace1), ("deHace2", ToJson.toJson e.deHace2),
      ("deHace3", ToJson.toJson e.deHace3), ("deHace4", ToJson.toJson e.deHace4)]

instance : FromJson CapitalInmobiliario.ExcesosPendientes where
  fromJson? j := do
    exigirObjeto j
    return { deHace1 := ← campo j "deHace1" 0, deHace2 := ← campo j "deHace2" 0,
             deHace3 := ← campo j "deHace3" 0, deHace4 := ← campo j "deHace4" 0 }

instance : ToJson CapitalInmobiliario.ArrendamientoDeVivienda where
  toJson a :=
    Json.mkObj [
      ("fechaDeCelebracion", ToJson.toJson a.fechaDeCelebracion),
      ("rentaInicial", ToJson.toJson a.rentaInicial),
      ("ultimaRentaDelContratoAnteriorActualizada",
        ToJson.toJson a.ultimaRentaDelContratoAnteriorActualizada),
      ("nuevoContratoDelMismoArrendador", ToJson.toJson a.nuevoContratoDelMismoArrendador),
      ("primeraVezQueSeAlquila", ToJson.toJson a.primeraVezQueSeAlquila),
      ("granTenedor", ToJson.toJson a.granTenedor),
      ("zonaDeMercadoResidencialTensionado", ToJson.toJson a.zonaDeMercadoResidencialTensionado),
      ("arrendatarioEntre18y35", ToJson.toJson a.arrendatarioEntre18y35),
      ("proporcionDelRendimientoDeArrendatariosEntre18y35",
        ToJson.toJson a.proporcionDelRendimientoDeArrendatariosEntre18y35),
      ("rentaPorDebajoDelLimiteMaximoDePrecios",
        ToJson.toJson a.rentaPorDebajoDelLimiteMaximoDePrecios),
      ("rentaNoExcedeDelLimiteMaximoDePrecios",
        ToJson.toJson a.rentaNoExcedeDelLimiteMaximoDePrecios),
      ("plazoMinimoDeCincoAniosFinalizado", ToJson.toJson a.plazoMinimoDeCincoAniosFinalizado),
      ("mismoArrendatario", ToJson.toJson a.mismoArrendatario),
      ("arrendatarioAdministracionOEntidadSinFinesLucrativos",
        ToJson.toJson a.arrendatarioAdministracionOEntidadSinFinesLucrativos),
      ("destinoSocialOAlojamientoDeVulnerables",
        ToJson.toJson a.destinoSocialOAlojamientoDeVulnerables),
      ("programaPublicoDeViviendaConLimitacionDeRenta",
        ToJson.toJson a.programaPublicoDeViviendaConLimitacionDeRenta),
      ("rehabilitacionFinalizadaEnLosDosAniosAnteriores",
        ToJson.toJson a.rehabilitacionFinalizadaEnLosDosAniosAnteriores),
      ("prorrogaTacitaDelArt10LAU", ToJson.toJson a.prorrogaTacitaDelArt10LAU),
      ("plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026",
        ToJson.toJson a.plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026),
      ("cumpleElArt17punto6LAU", ToJson.toJson a.cumpleElArt17punto6LAU),
      ("autoliquidacionPresentadaAntesDelProcedimiento",
        ToJson.toJson a.autoliquidacionPresentadaAntesDelProcedimiento)]

instance : FromJson CapitalInmobiliario.ArrendamientoDeVivienda where
  fromJson? j := do
    exigirObjeto j
    return {
      fechaDeCelebracion := ← campoRequerido j "fechaDeCelebracion"
      rentaInicial := ← campoRequerido j "rentaInicial"
      ultimaRentaDelContratoAnteriorActualizada :=
        ← campo j "ultimaRentaDelContratoAnteriorActualizada" 0
      nuevoContratoDelMismoArrendador := ← campo j "nuevoContratoDelMismoArrendador" false
      primeraVezQueSeAlquila := ← campo j "primeraVezQueSeAlquila" false
      granTenedor := ← campo j "granTenedor" false
      zonaDeMercadoResidencialTensionado := ← campo j "zonaDeMercadoResidencialTensionado" false
      arrendatarioEntre18y35 := ← campo j "arrendatarioEntre18y35" false
      proporcionDelRendimientoDeArrendatariosEntre18y35 :=
        ← campo j "proporcionDelRendimientoDeArrendatariosEntre18y35" 10000
      rentaPorDebajoDelLimiteMaximoDePrecios :=
        ← campo j "rentaPorDebajoDelLimiteMaximoDePrecios" false
      rentaNoExcedeDelLimiteMaximoDePrecios :=
        ← campo j "rentaNoExcedeDelLimiteMaximoDePrecios" false
      plazoMinimoDeCincoAniosFinalizado := ← campo j "plazoMinimoDeCincoAniosFinalizado" false
      mismoArrendatario := ← campo j "mismoArrendatario" false
      arrendatarioAdministracionOEntidadSinFinesLucrativos :=
        ← campo j "arrendatarioAdministracionOEntidadSinFinesLucrativos" false
      destinoSocialOAlojamientoDeVulnerables :=
        ← campo j "destinoSocialOAlojamientoDeVulnerables" false
      programaPublicoDeViviendaConLimitacionDeRenta :=
        ← campo j "programaPublicoDeViviendaConLimitacionDeRenta" false
      rehabilitacionFinalizadaEnLosDosAniosAnteriores :=
        ← campo j "rehabilitacionFinalizadaEnLosDosAniosAnteriores" false
      prorrogaTacitaDelArt10LAU := ← campo j "prorrogaTacitaDelArt10LAU" false
      plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 :=
        ← campo j "plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026" false
      cumpleElArt17punto6LAU := ← campo j "cumpleElArt17punto6LAU" true
      autoliquidacionPresentadaAntesDelProcedimiento :=
        ← campo j "autoliquidacionPresentadaAntesDelProcedimiento" true }

instance : ToJson CapitalMobiliario.Gasto where
  toJson g :=
    Json.mkObj [("clase", ToJson.toJson g.clase), ("importe", ToJson.toJson g.importe)]

instance : FromJson CapitalMobiliario.Gasto where
  fromJson? j := do
    exigirObjeto j
    return { clase := ← campoRequerido j "clase", importe := ← campoRequerido j "importe" }

instance : ToJson BaseImponibleYLiquidable.Reducciones where
  toJson r :=
    Json.mkObj [
      ("previsionSocial", ToJson.toJson r.previsionSocial),
      ("discapacidad", ToJson.toJson r.discapacidad),
      ("patrimonioProtegido", ToJson.toJson r.patrimonioProtegido),
      ("pensionCompensatoria", ToJson.toJson r.pensionCompensatoria),
      ("mutualidadDeportistas", ToJson.toJson r.mutualidadDeportistas)]

instance : FromJson BaseImponibleYLiquidable.Reducciones where
  fromJson? j := do
    exigirObjeto j
    return { previsionSocial := ← campo j "previsionSocial" 0
             discapacidad := ← campo j "discapacidad" 0
             patrimonioProtegido := ← campo j "patrimonioProtegido" 0
             pensionCompensatoria := ← campo j "pensionCompensatoria" 0
             mutualidadDeportistas := ← campo j "mutualidadDeportistas" 0 }

instance : ToJson Minimos.Discapacidad where
  toJson d :=
    Json.mkObj [
      ("grado", ToJson.toJson d.grado),
      ("ayudaDeTercerasPersonas", ToJson.toJson d.ayudaDeTercerasPersonas),
      ("movilidadReducida", ToJson.toJson d.movilidadReducida),
      ("pensionIncapacidadPermanente", ToJson.toJson d.pensionIncapacidadPermanente),
      ("pensionClasesPasivas", ToJson.toJson d.pensionClasesPasivas),
      ("incapacidadDeclaradaJudicialmente", ToJson.toJson d.incapacidadDeclaradaJudicialmente),
      ("curatelaRepresentativa", ToJson.toJson d.curatelaRepresentativa),
      ("curatelaMeramenteAsistencial", ToJson.toJson d.curatelaMeramenteAsistencial)]

instance : FromJson Minimos.Discapacidad where
  fromJson? j := do
    exigirObjeto j
    return {
      grado := ← campo j "grado" .ninguna
      ayudaDeTercerasPersonas := ← campo j "ayudaDeTercerasPersonas" false
      movilidadReducida := ← campo j "movilidadReducida" false
      pensionIncapacidadPermanente := ← campo j "pensionIncapacidadPermanente" false
      pensionClasesPasivas := ← campo j "pensionClasesPasivas" false
      incapacidadDeclaradaJudicialmente := ← campo j "incapacidadDeclaradaJudicialmente" false
      curatelaRepresentativa := ← campo j "curatelaRepresentativa" false
      curatelaMeramenteAsistencial := ← campo j "curatelaMeramenteAsistencial" false }

instance : ToJson Minimos.Descendiente where
  toJson d :=
    Json.mkObj [
      ("edad", ToJson.toJson d.edad),
      ("vinculo", ToJson.toJson d.vinculo),
      ("discapacidad", ToJson.toJson d.discapacidad),
      ("convive", ToJson.toJson d.convive),
      ("dependeDelContribuyente", ToJson.toJson d.dependeDelContribuyente),
      ("anualidadesPorAlimentosArt64o75", ToJson.toJson d.anualidadesPorAlimentosArt64o75),
      ("rentasAnuales", ToJson.toJson d.rentasAnuales),
      ("presentaDeclaracion", ToJson.toJson d.presentaDeclaracion),
      ("rentasDeclaracion", ToJson.toJson d.rentasDeclaracion),
      ("aniosDesdeInscripcionOResolucion", ToJson.toJson d.aniosDesdeInscripcionOResolucion),
      ("adopcionOAcogimiento", ToJson.toJson d.adopcionOAcogimiento),
      ("fallecioEnElPeriodo", ToJson.toJson d.fallecioEnElPeriodo)]

instance : FromJson Minimos.Descendiente where
  fromJson? j := do
    exigirObjeto j
    return {
      edad := ← campo j "edad" 0
      vinculo := ← campo j "vinculo" .hijo
      discapacidad := ← campo j "discapacidad" {}
      convive := ← campo j "convive" true
      dependeDelContribuyente := ← campo j "dependeDelContribuyente" false
      anualidadesPorAlimentosArt64o75 := ← campo j "anualidadesPorAlimentosArt64o75" false
      rentasAnuales := ← campo j "rentasAnuales" 0
      presentaDeclaracion := ← campo j "presentaDeclaracion" false
      rentasDeclaracion := ← campo j "rentasDeclaracion" 0
      aniosDesdeInscripcionOResolucion := ← campo j "aniosDesdeInscripcionOResolucion" none
      adopcionOAcogimiento := ← campo j "adopcionOAcogimiento" false
      fallecioEnElPeriodo := ← campo j "fallecioEnElPeriodo" false }

instance : ToJson Minimos.Ascendiente where
  toJson a :=
    Json.mkObj [
      ("edad", ToJson.toJson a.edad),
      ("discapacidad", ToJson.toJson a.discapacidad),
      ("convive", ToJson.toJson a.convive),
      ("diasDeConvivencia", ToJson.toJson a.diasDeConvivencia),
      ("diasDelPeriodo", ToJson.toJson a.diasDelPeriodo),
      ("diaDeFallecimiento", ToJson.toJson a.diaDeFallecimiento),
      ("dependeDelContribuyente", ToJson.toJson a.dependeDelContribuyente),
      ("internadoEnCentroEspecializado", ToJson.toJson a.internadoEnCentroEspecializado),
      ("rentasAnuales", ToJson.toJson a.rentasAnuales),
      ("presentaDeclaracion", ToJson.toJson a.presentaDeclaracion),
      ("rentasDeclaracion", ToJson.toJson a.rentasDeclaracion)]

instance : FromJson Minimos.Ascendiente where
  fromJson? j := do
    exigirObjeto j
    return {
      edad := ← campo j "edad" 0
      discapacidad := ← campo j "discapacidad" {}
      convive := ← campo j "convive" true
      diasDeConvivencia := ← campo j "diasDeConvivencia" 365
      diasDelPeriodo := ← campo j "diasDelPeriodo" 365
      diaDeFallecimiento := ← campo j "diaDeFallecimiento" none
      dependeDelContribuyente := ← campo j "dependeDelContribuyente" false
      internadoEnCentroEspecializado := ← campo j "internadoEnCentroEspecializado" false
      rentasAnuales := ← campo j "rentasAnuales" 0
      presentaDeclaracion := ← campo j "presentaDeclaracion" false
      rentasDeclaracion := ← campo j "rentasDeclaracion" 0 }

instance : ToJson Minimos.Circunstancias where
  toJson c :=
    Json.mkObj [
      ("edadDelContribuyente", ToJson.toJson c.edadDelContribuyente),
      ("discapacidadDelContribuyente", ToJson.toJson c.discapacidadDelContribuyente),
      ("descendientes", listaATextoJson c.descendientes),
      ("ascendientes", listaATextoJson c.ascendientes),
      ("ajusteAutonomico", ToJson.toJson c.ajusteAutonomico)]

instance : FromJson Minimos.Circunstancias where
  fromJson? j := do
    exigirObjeto j
    return {
      edadDelContribuyente := ← campo j "edadDelContribuyente" 30
      discapacidadDelContribuyente := ← campo j "discapacidadDelContribuyente" {}
      descendientes := ← campoLista j "descendientes" []
      ascendientes := ← campoLista j "ascendientes" []
      ajusteAutonomico := ← campo j "ajusteAutonomico" 0 }

instance : ToJson TramoEscala where
  toJson t :=
    Json.mkObj [("hasta", ToJson.toJson t.hasta), ("cuotaPrevia", ToJson.toJson t.cuotaPrevia),
      ("tipoPB", ToJson.toJson t.tipoPB)]

instance : FromJson TramoEscala where
  fromJson? j := do
    exigirObjeto j
    return { hasta := ← campoRequerido j "hasta", cuotaPrevia := ← campoRequerido j "cuotaPrevia",
             tipoPB := ← campoRequerido j "tipoPB" }

instance : ToJson Deducciones.DeduccionesArt68 where
  toJson d :=
    Json.mkObj [
      ("nuevaEmpresa", ToJson.toJson d.nuevaEmpresa),
      ("actividadesEconomicas", ToJson.toJson d.actividadesEconomicas),
      ("donativos", ToJson.toJson d.donativos),
      ("ceutaMelilla", ToJson.toJson d.ceutaMelilla),
      ("patrimonioHistorico", ToJson.toJson d.patrimonioHistorico),
      ("alquilerVivienda", ToJson.toJson d.alquilerVivienda)]

instance : FromJson Deducciones.DeduccionesArt68 where
  fromJson? j := do
    exigirObjeto j
    return { nuevaEmpresa := ← campo j "nuevaEmpresa" 0
             actividadesEconomicas := ← campo j "actividadesEconomicas" 0
             donativos := ← campo j "donativos" 0
             ceutaMelilla := ← campo j "ceutaMelilla" 0
             patrimonioHistorico := ← campo j "patrimonioHistorico" 0
             alquilerVivienda := ← campo j "alquilerVivienda" 0 }

instance : ToJson CuotaYEscalas.MinoracionesCuotaDiferencial where
  toJson m :=
    Json.mkObj [
      ("dobleImposicionInternacional", ToJson.toJson m.dobleImposicionInternacional),
      ("deduccionArt9110", ToJson.toJson m.deduccionArt9110),
      ("deduccionArt924", ToJson.toJson m.deduccionArt924),
      ("retencionesArt9911", ToJson.toJson m.retencionesArt9911),
      ("retencionesPorCambioDeResidencia", ToJson.toJson m.retencionesPorCambioDeResidencia),
      ("cuotasIRNRCambioDeResidencia", ToJson.toJson m.cuotasIRNRCambioDeResidencia),
      ("retencionesEIngresosACuenta", ToJson.toJson m.retencionesEIngresosACuenta),
      ("pagosFraccionados", ToJson.toJson m.pagosFraccionados)]

instance : FromJson CuotaYEscalas.MinoracionesCuotaDiferencial where
  fromJson? j := do
    exigirObjeto j
    return {
      dobleImposicionInternacional := ← campo j "dobleImposicionInternacional" 0
      deduccionArt9110 := ← campo j "deduccionArt9110" 0
      deduccionArt924 := ← campo j "deduccionArt924" 0
      retencionesArt9911 := ← campo j "retencionesArt9911" 0
      retencionesPorCambioDeResidencia := ← campo j "retencionesPorCambioDeResidencia" 0
      cuotasIRNRCambioDeResidencia := ← campo j "cuotasIRNRCambioDeResidencia" 0
      retencionesEIngresosACuenta := ← campo j "retencionesEIngresosACuenta" 0
      pagosFraccionados := ← campo j "pagosFraccionados" 0 }

/-! ## La solicitud

Cada campo es el homónimo de `Liquidacion.Datos`, salvo cuatro casos: `declaradas`, que no existe en el
modelo y recoge las claves que traía el JSON de entrada; las dos listas de tramos, que en
`Liquidacion.Datos` viven dentro de `CuotaYEscalas.EscalasAutonomicas`; los tres interruptores del
capital inmobiliario, que allí son un `CapitalInmobiliario.Criterios`; y `centimoImparDelArt68ALaComunidad`,
que allí es un `Liquidacion.Criterios` y aquí es un campo suelto. -/

/-- Solicitud de liquidación: los datos del contribuyente tal como llegan por JSON. -/
structure SolicitudLiquidacionIRPF where
  /-- Claves que declaraba el JSON de entrada, con puntos para las anidadas; vacía en las solicitudes
  construidas a mano. `citasAplicadas` la usa para saber qué preceptos activa la solicitud. -/
  declaradas : List String := []
  /-- [LIRPF 17] Rendimiento íntegro del trabajo. -/
  trabajoIntegro : Centimos := 0
  /-- [LIRPF 19.2] Gastos deducibles del trabajo y circunstancias del art. 19.2.f). -/
  trabajoGastos : RendimientosTrabajo.GastosDeducibles := {}
  /-- [LIRPF 20] Rentas distintas del trabajo, excluidas las exentas, que condicionan la reducción. -/
  rentasDistintasDelTrabajoNoExentas : Centimos := 0
  /-- [LIRPF 22.2] Rendimiento íntegro del capital inmobiliario. -/
  inmobiliarioIntegros : Centimos := 0
  /-- [LIRPF 23.1] Gastos deducibles del capital inmobiliario. -/
  inmobiliarioGastos : List CapitalInmobiliario.Gasto := []
  /-- [LIRPF 23.1.a.1.º] Excesos de los cuatro ejercicios anteriores pendientes de deducir. -/
  inmobiliarioExcesosPendientes : CapitalInmobiliario.ExcesosPendientes := {}
  /-- [LIRPF 23.2] Contrato de arrendamiento de vivienda, si el inmueble se destina a ella. -/
  inmobiliarioArrendamiento : Option CapitalInmobiliario.ArrendamientoDeVivienda := none
  /-- [LIRPF 23.2] Parte del rendimiento neto regularizada en un procedimiento de comprobación. -/
  inmobiliarioRegularizado : Centimos := 0
  /-- [LIRPF 23.1.a.1.º] Criterio del capital inmobiliario
  `CapitalInmobiliario.Criterios.gastosDelEjercicioPrimero`: `true` = el límite lo consumen primero los
  gastos del ejercicio y después los excesos pendientes. -/
  gastosDelEjercicioPrimero : Bool := true
  /-- [LIRPF 23.2] Criterio `CapitalInmobiliario.Criterios.prorrogaTacitaEntraEnElMaximo`: `true` = la
  reducción del 80 por ciento de la prórroga tácita entra en el máximo y solo se aplica si no procede
  otra mayor. -/
  prorrogaTacitaEntraEnElMaximo : Bool := true
  /-- [LIRPF 23.2] [LIRPF 23.3] Criterio
  `CapitalInmobiliario.Criterios.arrendamientoDeViviendaAntesQueIrregularidad`: `true` = primero la
  reducción del art. 23.2 y después la del 23.3. -/
  arrendamientoDeViviendaAntesQueIrregularidad : Bool := true
  /-- [LIRPF 25] Rendimiento íntegro del capital mobiliario. -/
  capitalMobiliarioIntegros : Centimos := 0
  /-- [LIRPF 26.1] Gastos del capital mobiliario, de los que solo se deducen los admitidos. -/
  capitalMobiliarioGastos : List CapitalMobiliario.Gasto := []
  /-- [LIRPF 26.1] Clase de rendimiento del capital mobiliario, que decide qué gastos son deducibles. -/
  claseCapitalMobiliario : CapitalMobiliario.ClaseRendimientoNeto := .valoresNegociables
  /-- [LIRPF 46] Origen del capital mobiliario: decide si va a la renta general o a la del ahorro. -/
  origenCapitalMobiliario : BaseImponibleYLiquidable.OrigenRenta := .capitalMobiliario .uno
  /-- [LIRPF 33] [LIRPF 35] Valor de transmisión de los elementos patrimoniales transmitidos. -/
  valorDeTransmision : Centimos := 0
  /-- [LIRPF 35] Valor de adquisición de los elementos patrimoniales transmitidos. -/
  valorDeAdquisicion : Centimos := 0
  /-- [LIRPF 33.4] La ganancia o pérdida de la transmisión está exenta y no se integra. -/
  gananciaExenta : Bool := false
  /-- [LIRPF 33] [LIRPF 45] Ganancia o pérdida patrimonial no derivada de una transmisión. -/
  gananciaSinTransmision : Saldo := 0
  /-- [LIRPF 50.1] Reducciones de la base imponible general, en el orden de los arts. 51, 53, 54 y 55 y
  la disposición adicional undécima. -/
  reducciones : BaseImponibleYLiquidable.Reducciones := {}
  /-- [LIRPF 56] [LIRPF 57-61] Circunstancias que fijan el mínimo personal y familiar. -/
  circunstancias : Minimos.Circunstancias := {}
  /-- [LIRPF 74.1.1.º] Escala general de la comunidad autónoma. Vacía, la cuota íntegra autonómica de
  la base general es cero: el art. 74.1.1.º remite a la escala que apruebe cada comunidad. -/
  escalaGeneral : List TramoEscala := []
  /-- [LIRPF 76] Escala del ahorro de la comunidad autónoma; ausente, la que fija el art. 76. -/
  escalaAhorro : Option (List TramoEscala) := none
  /-- [LIRPF 68] Deducciones de la cuota íntegra con el reparto del art. 67.1. -/
  deduccionesArt68 : Deducciones.DeduccionesArt68 := {}
  /-- [LIRPF 77.1.b)] Deducciones establecidas por la comunidad autónoma. -/
  deduccionesDeLaComunidad : Centimos := 0
  /-- [LIRPF 79] Pagos a cuenta y demás importes que minoran la cuota líquida total. -/
  minoraciones : CuotaYEscalas.MinoracionesCuotaDiferencial := {}
  /-- [LIRPF 67.1.b)] [LIRPF 77.1.a)] Reparto del céntimo impar de la mitad del art. 68 entre las dos
  cuotas: `Liquidacion.Criterios.centimoImparDelArt68ALaComunidad`. `true` = lo resta la comunidad, que
  es el complemento exacto de la mitad truncada del Estado. -/
  centimoImparDelArt68ALaComunidad : Bool := true
  deriving Repr, DecidableEq

instance : ToJson SolicitudLiquidacionIRPF where
  toJson s :=
    Json.mkObj [
      ("trabajoIntegro", ToJson.toJson s.trabajoIntegro),
      ("trabajoGastos", ToJson.toJson s.trabajoGastos),
      ("rentasDistintasDelTrabajoNoExentas", ToJson.toJson s.rentasDistintasDelTrabajoNoExentas),
      ("inmobiliarioIntegros", ToJson.toJson s.inmobiliarioIntegros),
      ("inmobiliarioGastos", listaATextoJson s.inmobiliarioGastos),
      ("inmobiliarioExcesosPendientes", ToJson.toJson s.inmobiliarioExcesosPendientes),
      ("inmobiliarioArrendamiento", ToJson.toJson s.inmobiliarioArrendamiento),
      ("inmobiliarioRegularizado", ToJson.toJson s.inmobiliarioRegularizado),
      ("gastosDelEjercicioPrimero", ToJson.toJson s.gastosDelEjercicioPrimero),
      ("prorrogaTacitaEntraEnElMaximo", ToJson.toJson s.prorrogaTacitaEntraEnElMaximo),
      ("arrendamientoDeViviendaAntesQueIrregularidad",
        ToJson.toJson s.arrendamientoDeViviendaAntesQueIrregularidad),
      ("capitalMobiliarioIntegros", ToJson.toJson s.capitalMobiliarioIntegros),
      ("capitalMobiliarioGastos", listaATextoJson s.capitalMobiliarioGastos),
      ("claseCapitalMobiliario", ToJson.toJson s.claseCapitalMobiliario),
      ("origenCapitalMobiliario", ToJson.toJson s.origenCapitalMobiliario),
      ("valorDeTransmision", ToJson.toJson s.valorDeTransmision),
      ("valorDeAdquisicion", ToJson.toJson s.valorDeAdquisicion),
      ("gananciaExenta", ToJson.toJson s.gananciaExenta),
      ("gananciaSinTransmision", ToJson.toJson s.gananciaSinTransmision),
      ("reducciones", ToJson.toJson s.reducciones),
      ("circunstancias", ToJson.toJson s.circunstancias),
      ("escalaGeneral", listaATextoJson s.escalaGeneral),
      ("escalaAhorro", listaOpcionalATextoJson s.escalaAhorro),
      ("deduccionesArt68", ToJson.toJson s.deduccionesArt68),
      ("deduccionesDeLaComunidad", ToJson.toJson s.deduccionesDeLaComunidad),
      ("minoraciones", ToJson.toJson s.minoraciones),
      ("centimoImparDelArt68ALaComunidad", ToJson.toJson s.centimoImparDelArt68ALaComunidad)]

instance : FromJson SolicitudLiquidacionIRPF where
  fromJson? j := do
    exigirObjeto j
    return {
      declaradas := clavesDe j
      trabajoIntegro := ← campo j "trabajoIntegro" 0
      trabajoGastos := ← campo j "trabajoGastos" {}
      rentasDistintasDelTrabajoNoExentas := ← campo j "rentasDistintasDelTrabajoNoExentas" 0
      inmobiliarioIntegros := ← campo j "inmobiliarioIntegros" 0
      inmobiliarioGastos := ← campoLista j "inmobiliarioGastos" []
      inmobiliarioExcesosPendientes := ← campo j "inmobiliarioExcesosPendientes" {}
      inmobiliarioArrendamiento := ← campo j "inmobiliarioArrendamiento" none
      inmobiliarioRegularizado := ← campo j "inmobiliarioRegularizado" 0
      gastosDelEjercicioPrimero := ← campo j "gastosDelEjercicioPrimero" true
      prorrogaTacitaEntraEnElMaximo := ← campo j "prorrogaTacitaEntraEnElMaximo" true
      arrendamientoDeViviendaAntesQueIrregularidad :=
        ← campo j "arrendamientoDeViviendaAntesQueIrregularidad" true
      capitalMobiliarioIntegros := ← campo j "capitalMobiliarioIntegros" 0
      capitalMobiliarioGastos := ← campoLista j "capitalMobiliarioGastos" []
      claseCapitalMobiliario := ← campo j "claseCapitalMobiliario" .valoresNegociables
      origenCapitalMobiliario := ← campo j "origenCapitalMobiliario" (.capitalMobiliario .uno)
      valorDeTransmision := ← campo j "valorDeTransmision" 0
      valorDeAdquisicion := ← campo j "valorDeAdquisicion" 0
      gananciaExenta := ← campo j "gananciaExenta" false
      gananciaSinTransmision := ← campo j "gananciaSinTransmision" 0
      reducciones := ← campo j "reducciones" {}
      circunstancias := ← campo j "circunstancias" {}
      escalaGeneral := ← campoLista j "escalaGeneral" []
      escalaAhorro := ← campoListaOpcional j "escalaAhorro"
      deduccionesArt68 := ← campo j "deduccionesArt68" {}
      deduccionesDeLaComunidad := ← campo j "deduccionesDeLaComunidad" 0
      minoraciones := ← campo j "minoraciones" {}
      centimoImparDelArt68ALaComunidad := ← campo j "centimoImparDelArt68ALaComunidad" true }

/-- La solicitud sin las claves declaradas: lo que se compara en la ida y vuelta JSON, porque
`toJson` emite el objeto canónico y `fromJson?` vuelve a leer sus claves. -/
def sinDeclaradas (s : SolicitudLiquidacionIRPF) : SolicitudLiquidacionIRPF :=
  { s with declaradas := [] }

/-- [LIRPF 23.1.a.1.º] [LIRPF 23.2] [LIRPF 23.3] Criterios del capital inmobiliario que fija la
solicitud. -/
def aCriteriosInmobiliarios (s : SolicitudLiquidacionIRPF) : CapitalInmobiliario.Criterios :=
  { gastosDelEjercicioPrimero := s.gastosDelEjercicioPrimero
    prorrogaTacitaEntraEnElMaximo := s.prorrogaTacitaEntraEnElMaximo
    arrendamientoDeViviendaAntesQueIrregularidad := s.arrendamientoDeViviendaAntesQueIrregularidad }

/-- [LIRPF 67.1.b)] [LIRPF 77.1.a)] Criterios del flujo que la solicitud puede fijar. -/
def aCriterios (s : SolicitudLiquidacionIRPF) : Liquidacion.Criterios :=
  { centimoImparDelArt68ALaComunidad := s.centimoImparDelArt68ALaComunidad }

/-- [LIRPF 15.2] Traduce la solicitud a los datos que consume `Liquidacion.liquidacion`, campo a campo
y con las escalas del art. 74.1.1.º y del art. 76. -/
def aDatos (s : SolicitudLiquidacionIRPF) : Liquidacion.Datos where
  trabajoIntegro := s.trabajoIntegro
  trabajoGastos := s.trabajoGastos
  rentasDistintasDelTrabajoNoExentas := s.rentasDistintasDelTrabajoNoExentas
  inmobiliarioIntegros := s.inmobiliarioIntegros
  inmobiliarioGastos := s.inmobiliarioGastos
  inmobiliarioExcesosPendientes := s.inmobiliarioExcesosPendientes
  inmobiliarioArrendamiento := s.inmobiliarioArrendamiento
  inmobiliarioRegularizado := s.inmobiliarioRegularizado
  inmobiliarioCriterios := aCriteriosInmobiliarios s
  capitalMobiliarioIntegros := s.capitalMobiliarioIntegros
  capitalMobiliarioGastos := s.capitalMobiliarioGastos
  claseCapitalMobiliario := s.claseCapitalMobiliario
  origenCapitalMobiliario := s.origenCapitalMobiliario
  valorDeTransmision := s.valorDeTransmision
  valorDeAdquisicion := s.valorDeAdquisicion
  gananciaExenta := s.gananciaExenta
  gananciaSinTransmision := s.gananciaSinTransmision
  reducciones := s.reducciones
  circunstancias := s.circunstancias
  escalas :=
    { general := s.escalaGeneral
      ahorro := s.escalaAhorro.getD CuotaYEscalas.escalaAhorroAutonomica }
  deduccionesArt68 := s.deduccionesArt68
  deduccionesDeLaComunidad := s.deduccionesDeLaComunidad
  minoraciones := s.minoraciones

/-! ## Las citas

La tabla se lee de arriba abajo y devuelve las citas en ese orden, que es el de los artículos. -/

/-- ¿Declara la solicitud esta clave del contrato, aunque el importe sea cero? -/
def declara (s : SolicitudLiquidacionIRPF) (clave : String) : Bool :=
  s.declaradas.contains clave

/-- La solicitud declara rentas del trabajo. -/
def trabaja (s : SolicitudLiquidacionIRPF) : Bool :=
  s.trabajoIntegro != 0 || s.rentasDistintasDelTrabajoNoExentas != 0 ||
    declara s "trabajoIntegro" || declara s "trabajoGastos"

/-- La solicitud declara rentas del capital inmobiliario. -/
def arrienda (s : SolicitudLiquidacionIRPF) : Bool :=
  s.inmobiliarioIntegros != 0 || !s.inmobiliarioGastos.isEmpty ||
    s.inmobiliarioArrendamiento.isSome || s.inmobiliarioRegularizado != 0 ||
    declara s "inmobiliarioIntegros" || declara s "inmobiliarioGastos" ||
    declara s "inmobiliarioArrendamiento" || declara s "inmobiliarioRegularizado"

/-- La solicitud declara rentas del capital mobiliario. -/
def capitalMobiliarioDeclarado (s : SolicitudLiquidacionIRPF) : Bool :=
  s.capitalMobiliarioIntegros != 0 || !s.capitalMobiliarioGastos.isEmpty ||
    declara s "capitalMobiliarioIntegros" || declara s "capitalMobiliarioGastos"

/-- La solicitud declara una transmisión de elemento patrimonial. -/
def transmite (s : SolicitudLiquidacionIRPF) : Bool :=
  s.valorDeTransmision != 0 || s.valorDeAdquisicion != 0 ||
    declara s "valorDeTransmision" || declara s "valorDeAdquisicion"

/-- Preceptos que la solicitud activa, en el orden de los artículos. `[LIRPF 50.1]` cubre la solicitud
que declara cualquier reducción de la base imponible general, porque es el precepto que las ordena; el
bloque de los arts. 51 a 55 solo se activa con las reducciones que esos artículos regulan, y no con la
mutualidad de deportistas profesionales, que es la disposición adicional undécima. -/
def tablaDeCitas : List (String × (SolicitudLiquidacionIRPF → Bool)) :=
  [ ("[LIRPF 17]", trabaja)
  , ("[LIRPF 19.2.a]", fun s => declara s "trabajoGastos.cotizacionesSeguridadSocial")
  , ("[LIRPF 19.2.b]", fun s => declara s "trabajoGastos.derechosPasivos")
  , ("[LIRPF 19.2.c]", fun s => declara s "trabajoGastos.colegiosDeHuerfanos")
  , ("[LIRPF 19.2.d]", fun s =>
      declara s "trabajoGastos.cuotasSindicales" || declara s "trabajoGastos.cuotasColegiales" ||
        declara s "trabajoGastos.colegiacionObligatoria")
  , ("[LIRPF 19.2.e]", fun s => declara s "trabajoGastos.gastosDefensaJuridica")
  , ("[LIRPF 19.2.f]", fun s =>
      trabaja s || declara s "trabajoGastos.desempleadoQueAceptaTraslado" ||
        declara s "trabajoGastos.periodoDelCambioOElSiguiente" ||
        declara s "trabajoGastos.gradoDiscapacidad" || declara s "trabajoGastos.trabajadorActivo")
  , ("[LIRPF 20]", fun s => trabaja s || declara s "rentasDistintasDelTrabajoNoExentas")
  , ("[LIRPF 22]", fun s => arrienda s)
  , ("[LIRPF 23.1]", fun s => arrienda s)
  , ("[LIRPF 23.1.a.1.º]", fun s =>
      declara s "inmobiliarioGastos" || declara s "inmobiliarioExcesosPendientes" ||
        decide (s.inmobiliarioExcesosPendientes ≠ {}))
  , ("[LIRPF 23.2]", fun s =>
      s.inmobiliarioArrendamiento.isSome || s.inmobiliarioRegularizado != 0 ||
        declara s "inmobiliarioArrendamiento" || declara s "inmobiliarioRegularizado")
  , ("[LIRPF 25]", capitalMobiliarioDeclarado)
  , ("[LIRPF 26.1]", fun s =>
      capitalMobiliarioDeclarado s || declara s "claseCapitalMobiliario")
  , ("[LIRPF 33]", fun s => transmite s || s.gananciaExenta || s.gananciaSinTransmision != 0)
  , ("[LIRPF 33.4]", fun s => s.gananciaExenta || declara s "gananciaExenta")
  , ("[LIRPF 35]", transmite)
  , ("[LIRPF 45]", fun s =>
      s.gananciaSinTransmision != 0 || declara s "gananciaSinTransmision")
  , ("[LIRPF 46]", fun s => capitalMobiliarioDeclarado s || declara s "origenCapitalMobiliario")
  , ("[LIRPF 50.1]", fun s => decide (s.reducciones ≠ {}) || declara s "reducciones")
  , ("[LIRPF 51-55]", fun s =>
      s.reducciones.previsionSocial != 0 || s.reducciones.discapacidad != 0 ||
        s.reducciones.patrimonioProtegido != 0 || s.reducciones.pensionCompensatoria != 0 ||
        declara s "reducciones.previsionSocial" || declara s "reducciones.discapacidad" ||
        declara s "reducciones.patrimonioProtegido" || declara s "reducciones.pensionCompensatoria")
  , ("[LIRPF 68]", fun s => decide (s.deduccionesArt68 ≠ {}) || declara s "deduccionesArt68")
  , ("[LIRPF 77.1.b)]", fun s =>
      s.deduccionesDeLaComunidad != 0 || declara s "deduccionesDeLaComunidad")]

/-- Preceptos que `Liquidacion.liquidacion` ejecuta en toda liquidación, porque encadena todos los
pasos del art. 15.2 sin atajos: bases, mínimo, cuotas íntegras —las definen los arts. 62 y 73, y las
escalas los arts. 63, 66.1, 74 y 76—, cuotas líquidas y cuota diferencial. `[LIRPF 74]` viaja aunque la
escala autonómica venga vacía y la cuota sea cero, porque el paso se ejecuta igual y la solicitud decide
la escala, no la cita. -/
def citasSiempre : List String :=
  [ "[LIRPF 47-49]"
  , "[LIRPF 50]"
  , "[LIRPF 56]"
  , "[LIRPF 57-61]"
  , "[LIRPF 62]"
  , "[LIRPF 63]"
  , "[LIRPF 66.1]"
  , "[LIRPF 67.1]"
  , "[LIRPF 73]"
  , "[LIRPF 74]"
  , "[LIRPF 76]"
  , "[LIRPF 77.1]"
  , "[LIRPF 79]" ]

/-- Preceptos activados por la solicitud: primero los que dependen de los campos presentes, en el orden
de los artículos, y después los que el flujo ejecuta siempre. -/
def citasAplicadas (s : SolicitudLiquidacionIRPF) : List String :=
  (tablaDeCitas.filter (fun entrada => entrada.2 s)).map (fun entrada => entrada.1) ++ citasSiempre

/-! ## La respuesta -/

/-- Resultado de la liquidación en céntimos, con las magnitudes de todos los pasos del art. 15.2. Los
campos con signo son los que el modelo lleva como `Saldo`; los demás son cuantías no negativas. -/
structure RespuestaLiquidacionIRPF where
  /-- [LIRPF 17] [LIRPF 19] [LIRPF 20] Rendimiento neto del trabajo tras la reducción del art. 20. -/
  rendimientoTrabajo : Saldo
  /-- [LIRPF 22] [LIRPF 23] Rendimiento neto del capital inmobiliario, ya reducido por el art. 23.2. -/
  rendimientoInmobiliario : Saldo
  /-- [LIRPF 25] [LIRPF 26] Capital mobiliario que se integra en la renta general. -/
  capitalMobiliarioGeneral : Saldo
  /-- [LIRPF 33] Ganancia o pérdida patrimonial no derivada de una transmisión. -/
  gananciaNoTransmision : Saldo
  /-- [LIRPF 47.2] Base imponible general (art. 48). -/
  baseImponibleGeneral : Saldo
  /-- [LIRPF 47.2] Base imponible del ahorro (art. 49). -/
  baseImponibleAhorro : Centimos
  /-- [LIRPF 50] Base liquidable general, con signo. -/
  baseLiquidableGeneral : Saldo
  /-- [LIRPF 50] Base liquidable del ahorro. -/
  baseLiquidableAhorro : Centimos
  /-- [LIRPF 55] Remanente de la reducción por pensiones compensatorias que pasa al ahorro. -/
  baseLiquidableRemanente : Centimos
  /-- [LIRPF 56.1] Mínimo personal y familiar. -/
  minimo : Centimos
  /-- [LIRPF 56.3] Mínimo personal y familiar del gravamen autonómico. -/
  minimoAutonomico : Centimos
  /-- Parte del mínimo que no encuentra base liquidable a la que imputarse. -/
  minimoSinBase : Centimos
  /-- [LIRPF 62] [LIRPF 73] Base liquidable general sobre la que se aplican los tipos. -/
  baseGeneralGravada : Centimos
  /-- [LIRPF 62] [LIRPF 73] Base liquidable del ahorro sobre la que se aplican los tipos. -/
  baseAhorroGravada : Centimos
  /-- [LIRPF 62] [LIRPF 63] Cuota íntegra estatal. -/
  cuotaIntegraEstatal : Centimos
  /-- [LIRPF 73] [LIRPF 74] Cuota íntegra autonómica. -/
  cuotaIntegraAutonomica : Centimos
  /-- Suma de las dos cuotas íntegras. -/
  cuotaIntegraTotal : Centimos
  /-- [LIRPF 67.1] Cuota líquida estatal. -/
  cuotaLiquidaEstatal : Centimos
  /-- [LIRPF 77.1] Cuota líquida autonómica. -/
  cuotaLiquidaAutonomica : Centimos
  /-- [LIRPF 79] Cuota líquida total. -/
  cuotaLiquidaTotal : Centimos
  /-- [LIRPF 79] Cuota diferencial, con signo: negativa si sale a devolver. -/
  cuotaDiferencial : Saldo
  /-- [LIRPF 79] Resultado a ingresar. -/
  aIngresar : Centimos
  /-- [LIRPF 79] Resultado a devolver. -/
  aDevolver : Centimos
  /-- Preceptos que la solicitud activa, en el orden de los artículos. -/
  citasAplicadas : List String
  deriving Repr, DecidableEq

instance : ToJson RespuestaLiquidacionIRPF where
  toJson r :=
    Json.mkObj [
      ("rendimientoTrabajo", ToJson.toJson r.rendimientoTrabajo),
      ("rendimientoInmobiliario", ToJson.toJson r.rendimientoInmobiliario),
      ("capitalMobiliarioGeneral", ToJson.toJson r.capitalMobiliarioGeneral),
      ("gananciaNoTransmision", ToJson.toJson r.gananciaNoTransmision),
      ("baseImponibleGeneral", ToJson.toJson r.baseImponibleGeneral),
      ("baseImponibleAhorro", ToJson.toJson r.baseImponibleAhorro),
      ("baseLiquidableGeneral", ToJson.toJson r.baseLiquidableGeneral),
      ("baseLiquidableAhorro", ToJson.toJson r.baseLiquidableAhorro),
      ("baseLiquidableRemanente", ToJson.toJson r.baseLiquidableRemanente),
      ("minimo", ToJson.toJson r.minimo),
      ("minimoAutonomico", ToJson.toJson r.minimoAutonomico),
      ("minimoSinBase", ToJson.toJson r.minimoSinBase),
      ("baseGeneralGravada", ToJson.toJson r.baseGeneralGravada),
      ("baseAhorroGravada", ToJson.toJson r.baseAhorroGravada),
      ("cuotaIntegraEstatal", ToJson.toJson r.cuotaIntegraEstatal),
      ("cuotaIntegraAutonomica", ToJson.toJson r.cuotaIntegraAutonomica),
      ("cuotaIntegraTotal", ToJson.toJson r.cuotaIntegraTotal),
      ("cuotaLiquidaEstatal", ToJson.toJson r.cuotaLiquidaEstatal),
      ("cuotaLiquidaAutonomica", ToJson.toJson r.cuotaLiquidaAutonomica),
      ("cuotaLiquidaTotal", ToJson.toJson r.cuotaLiquidaTotal),
      ("cuotaDiferencial", ToJson.toJson r.cuotaDiferencial),
      ("aIngresar", ToJson.toJson r.aIngresar),
      ("aDevolver", ToJson.toJson r.aDevolver),
      ("citasAplicadas", listaATextoJson r.citasAplicadas)]

/-- Despliega el resultado de `Liquidacion.liquidacion` en las magnitudes del contrato. -/
def deLiquidacion (l : Liquidacion.Liquidacion) (citas : List String) : RespuestaLiquidacionIRPF where
  rendimientoTrabajo := l.rendimientoTrabajo
  rendimientoInmobiliario := l.rendimientoInmobiliario
  capitalMobiliarioGeneral := l.capitalMobiliarioGeneral
  gananciaNoTransmision := l.gananciaNoTransmision
  baseImponibleGeneral := l.baseImponible.general
  baseImponibleAhorro := l.baseImponible.ahorro
  baseLiquidableGeneral := l.baseLiquidable.general
  baseLiquidableAhorro := l.baseLiquidable.ahorro
  baseLiquidableRemanente := l.baseLiquidable.remanente
  minimo := l.minimo
  minimoAutonomico := l.minimoAutonomico
  minimoSinBase := l.minimoSinBase
  baseGeneralGravada := l.bases.general
  baseAhorroGravada := l.bases.ahorro
  cuotaIntegraEstatal := l.cuotaIntegraEstatal
  cuotaIntegraAutonomica := l.cuotaIntegraAutonomica
  cuotaIntegraTotal := l.cuotaIntegraTotal
  cuotaLiquidaEstatal := l.cuotaLiquidaEstatal
  cuotaLiquidaAutonomica := l.cuotaLiquidaAutonomica
  cuotaLiquidaTotal := l.cuotaLiquidaTotal
  cuotaDiferencial := l.cuotaDiferencial
  aIngresar := l.aIngresar
  aDevolver := l.aDevolver
  citasAplicadas := citas

/-- Liquida la solicitud: ejecuta `Liquidacion.liquidacion` con los datos y criterios que trae. -/
def liquidar (s : SolicitudLiquidacionIRPF) : RespuestaLiquidacionIRPF :=
  deLiquidacion (Liquidacion.liquidacion (aDatos s) (aCriterios s)) (citasAplicadas s)

/-! ## El servicio -/

/-- Respuesta de error del servicio, con el motivo en la clave `error`. -/
def respuestaDeError (mensaje : String) : Json :=
  Json.mkObj [("error", Json.str mensaje)]

/-- Contesta a un JSON ya leído: si es una solicitud válida, la liquida; si no, devuelve el error de
validación. -/
def procesarJson (j : Json) : Json :=
  match FromJson.fromJson? (α := SolicitudLiquidacionIRPF) j with
  | .error e => respuestaDeError e
  | .ok s => ToJson.toJson (liquidar s)

/-- Servicio completo: texto JSON de entrada, texto JSON de salida. Es la función que un `[[lean_exe]]`
conectará a la entrada y la salida estándar. Un JSON mal formado no aborta: devuelve `{"error": ...}`. -/
def procesarSolicitudJson (raw : String) : String :=
  match Json.parse raw with
  | .error e => Json.compress (respuestaDeError s!"JSON mal formado: {e}")
  | .ok j => Json.compress (procesarJson j)

/-! ## Comprobaciones

Se comprueban cinco cosas: que el JSON se lee como la solicitud que dice, que la solicitud se traduce
a los mismos datos que usan los escenarios de `Liquidacion.lean`, que la liquidación da los importes
que allí se comprueban, que las citas se activan por los campos presentes, y que los hechos que el
contrato tiene que exponer —los del art. 23.2, los del mínimo por descendientes y las letras del art.
79— mueven el resultado como dice el precepto. -/

/-- Asalariado con 30.000 euros de sueldo, 2.000 de cotizaciones y 200 de cuota sindical, sin cargas
familiares: el escenario `Liquidacion.asalariadoSimple` en forma de solicitud JSON. -/
def solicitudAsalariado : SolicitudLiquidacionIRPF :=
  { declaradas := ["trabajoIntegro", "trabajoGastos.cotizacionesSeguridadSocial",
      "trabajoGastos.cuotasSindicales", "escalaGeneral", "minoraciones.retencionesEIngresosACuenta"]
    trabajoIntegro := euros 30000
    trabajoGastos := { cotizacionesSeguridadSocial := euros 2000, cuotasSindicales := euros 200 }
    escalaGeneral := CuotaYEscalas.escalaGeneralEstatal
    minoraciones := { retencionesEIngresosACuenta := euros 6000 } }

/-- El asalariado que además arrienda una vivienda: el escenario
`Liquidacion.asalariadoConAlquilerDeVivienda` en forma de solicitud JSON. -/
def solicitudConArrendamiento : SolicitudLiquidacionIRPF :=
  { declaradas := ["trabajoIntegro", "trabajoGastos.cotizacionesSeguridadSocial",
      "inmobiliarioIntegros", "inmobiliarioGastos", "inmobiliarioArrendamiento", "escalaGeneral"]
    trabajoIntegro := euros 24000
    trabajoGastos := { cotizacionesSeguridadSocial := euros 1800 }
    inmobiliarioIntegros := CapitalInmobiliario.rendimientoIntegro
      { importePorTodosLosConceptos := euros 12000 }
    inmobiliarioGastos :=
      [ .interesesYFinanciacion (euros 1000)
      , .reparacionYConservacion (euros 500)
      , .tributosTasasYRecargos (euros 200) true false
      , .amortizacionDelInmueble (euros 3000) (euros 200000) (euros 60000) ]
    inmobiliarioArrendamiento :=
      some { fechaDeCelebracion := ⟨2026, 1, 1⟩
             rentaInicial := euros 12000
             ultimaRentaDelContratoAnteriorActualizada := euros 12000
             nuevoContratoDelMismoArrendador := true }
    escalaGeneral := CuotaYEscalas.escalaGeneralEstatal
    minoraciones := { retencionesEIngresosACuenta := euros 3000 } }

/-- Caso límite de `Liquidacion.minimoQueNoEncuentraBase`: 12.000 euros de sueldo, 1.000 de capital
mobiliario del ahorro y ningún inmueble, con el mínimo de 5.550 euros por encima de la base liquidable
general de 1.698. -/
def solicitudMinimoSinBase : SolicitudLiquidacionIRPF :=
  { declaradas := ["trabajoIntegro", "trabajoGastos.cotizacionesSeguridadSocial",
      "capitalMobiliarioIntegros", "origenCapitalMobiliario", "escalaGeneral"]
    trabajoIntegro := euros 12000
    trabajoGastos := { cotizacionesSeguridadSocial := euros 1000 }
    capitalMobiliarioIntegros := euros 1000
    origenCapitalMobiliario := .capitalMobiliario .dos
    escalaGeneral := CuotaYEscalas.escalaGeneralEstatal
    minoraciones := { retencionesEIngresosACuenta := euros 600 } }

/-! ### Lectura del JSON -/

example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF)
    (Json.mkObj [("trabajoIntegro", ToJson.toJson (3000000 : Nat))])).toOption.map
    (fun s => s.trabajoIntegro) = some 3000000 := by decide

example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF)
    (Json.mkObj [("trabajoIntegro", ToJson.toJson (3000000 : Nat))])).toOption.map
    (fun s => s.declaradas) = some ["trabajoIntegro"] := by decide

example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF)
    (Json.mkObj [])).toOption.map (fun s => s.trabajoGastos.colegiacionObligatoria) = some false := by
  decide

example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF) (Json.mkObj [])).toOption.map
    (fun s => s.escalaGeneral) = some [] := by decide

/-- El céntimo de la escala del ahorro, cuando no viene, es el del art. 76. -/
example : (aDatos ({} : SolicitudLiquidacionIRPF)).escalas.ahorro =
    CuotaYEscalas.escalaAhorroAutonomica := rfl

/-- Y la escala general que no viene queda vacía: el art. 74.1.1.º la remite a la comunidad. -/
example : (aDatos ({} : SolicitudLiquidacionIRPF)).escalas.general = [] := rfl

/-- Un gasto del art. 23.1.a.1.º escrito como objeto con `clase` se lee como el constructor que dice. -/
example : (FromJson.fromJson? (α := CapitalInmobiliario.Gasto)
    (Json.mkObj [("clase", Json.str "amortizacionDelInmueble"), ("importe", ToJson.toJson (3000 : Nat)),
      ("costeDeAdquisicionSatisfecho", ToJson.toJson (200000 : Nat)),
      ("valorCatastralSinSuelo", ToJson.toJson (60000 : Nat))])).toOption =
    some (.amortizacionDelInmueble 3000 200000 60000) := by decide

/-- Y el origen de renta con parámetro se lee como objeto con la clave del constructor. -/
example : (FromJson.fromJson? (α := BaseImponibleYLiquidable.OrigenRenta)
    (Json.mkObj [("capitalMobiliario", Json.str "dos")])).toOption =
    some (.capitalMobiliario .dos) := by decide

/-- [LIRPF 58.1] Las anualidades por alimentos de los arts. 64 y 75 se leen del descendiente. -/
example : (FromJson.fromJson? (α := Minimos.Descendiente)
    (Json.mkObj [("anualidadesPorAlimentosArt64o75", ToJson.toJson true)])).toOption.map
    (fun d => d.anualidadesPorAlimentosArt64o75) = some true := by decide

/-- [LIRPF 79.b)] [LIRPF 79.c)] Las tres letras que el contrato no exponía se leen y se escriben: las
deducciones de los arts. 91.10 y 92.4 y las retenciones del art. 99.11. -/
example : (FromJson.fromJson? (α := CuotaYEscalas.MinoracionesCuotaDiferencial)
      (ToJson.toJson ({ deduccionArt9110 := euros 500
                        deduccionArt924 := euros 300
                        retencionesArt9911 := euros 100 } :
          CuotaYEscalas.MinoracionesCuotaDiferencial))).toOption =
    some { deduccionArt9110 := euros 500
           deduccionArt924 := euros 300
           retencionesArt9911 := euros 100 } := by decide

/-- [LIRPF 23.2] Los cinco hechos del contrato de arrendamiento que deciden el porcentaje del art. 23.2 se
leen y se escriben: el arrendatario de 18 a 35 años y su parte proporcional, la prórroga tácita del art. 10
de la LAU, el plazo mínimo vencido tras el 1 de diciembre de 2026 y el cumplimiento del art. 17.6 de la
LAU. -/
example : (FromJson.fromJson? (α := CapitalInmobiliario.ArrendamientoDeVivienda)
      (ToJson.toJson ({ fechaDeCelebracion := ⟨2026, 12, 15⟩
                        rentaInicial := euros 12000
                        arrendatarioEntre18y35 := true
                        proporcionDelRendimientoDeArrendatariosEntre18y35 := 6000
                        prorrogaTacitaDelArt10LAU := true
                        plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 := true
                        cumpleElArt17punto6LAU := false } :
          CapitalInmobiliario.ArrendamientoDeVivienda))).toOption =
    some { fechaDeCelebracion := ⟨2026, 12, 15⟩
           rentaInicial := euros 12000
           arrendatarioEntre18y35 := true
           proporcionDelRendimientoDeArrendatariosEntre18y35 := 6000
           prorrogaTacitaDelArt10LAU := true
           plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 := true
           cumpleElArt17punto6LAU := false } := by decide

/-! ### Los hechos que fijan el tipo: arts. 23.2, 58.1 y 79

Las magnitudes de esta sección no son del contrato sino de los módulos que las declaran; se comprueban aquí
porque son la razón de que el contrato tenga que exponer esos campos. -/

/-- [LIRPF 23.2.a).1.º b´)] Un arrendatario de 18 a 35 años en zona de mercado residencial tensionado abre
el 95 por ciento, y la reducción se aplica solo sobre la parte del rendimiento que proporcionalmente le
corresponde. -/
example : (CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
      { fechaDeCelebracion := ⟨2026, 12, 15⟩, rentaInicial := euros 12000,
        ultimaRentaDelContratoAnteriorActualizada := euros 13000,
        nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true,
        arrendatarioEntre18y35 := true } (euros 10000) 0,
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
      { fechaDeCelebracion := ⟨2026, 12, 15⟩, rentaInicial := euros 12000,
        ultimaRentaDelContratoAnteriorActualizada := euros 13000,
        nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true,
        arrendatarioEntre18y35 := true,
        proporcionDelRendimientoDeArrendatariosEntre18y35 := 5000 } (euros 10000) 0) =
    (euros 9500, euros 4750) := by decide

/-- [LIRPF 23.2] El contrato que incumple el art. 17.6 de la LAU no da reducción alguna, y la prórroga
tácita del art. 10 de la LAU abre el 80 por ciento cuando la renta no excede del límite máximo de precios y
el arrendador no es gran tenedor. -/
example : (CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
      { fechaDeCelebracion := ⟨2026, 12, 15⟩, rentaInicial := euros 12000,
        ultimaRentaDelContratoAnteriorActualizada := euros 13000,
        nuevoContratoDelMismoArrendador := true, zonaDeMercadoResidencialTensionado := true,
        cumpleElArt17punto6LAU := false } (euros 10000) 0,
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
      { fechaDeCelebracion := ⟨2026, 12, 15⟩, rentaInicial := euros 12000,
        prorrogaTacitaDelArt10LAU := true,
        rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 10000) 0) =
    (0, euros 8000) := by decide

/-- [LIRPF DT38, párrafo final] El plazo mínimo de cinco años vencido tras el 1 de diciembre de 2026 extiende el 80 por
ciento de la prórroga tácita a un contrato celebrado con la redacción anterior del art. 23.2, que por sí
sola daría el 50 por ciento. -/
example : (CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
      { fechaDeCelebracion := ⟨2024, 1, 10⟩, rentaInicial := euros 12000,
        nuevoContratoDelMismoArrendador := true, prorrogaTacitaDelArt10LAU := true,
        rentaNoExcedeDelLimiteMaximoDePrecios := true } (euros 10000) 0,
    CapitalInmobiliario.reduccionPorArrendamientoDeVivienda
      { fechaDeCelebracion := ⟨2024, 1, 10⟩, rentaInicial := euros 12000,
        nuevoContratoDelMismoArrendador := true, prorrogaTacitaDelArt10LAU := true,
        rentaNoExcedeDelLimiteMaximoDePrecios := true,
        plazoMinimoDeCincoAniosVencidoTrasElUnoDeDiciembreDe2026 := true } (euros 10000) 0) =
    (euros 5000, euros 8000) := by decide

/-- [LIRPF 58.1] Las anualidades por alimentos de los arts. 64 y 75 apagan la asimilación de la dependencia
a la convivencia y, con ella, el mínimo por descendientes: el hijo que no convive pero depende del
contribuyente aporta 2.400 euros, y ninguno si se le satisfacen esas anualidades. -/
example : ((liquidar { circunstancias :=
      { descendientes := [{ edad := 10, convive := false, dependeDelContribuyente := true }] } }).minimo,
    (liquidar { circunstancias :=
      { descendientes := [{ edad := 10, convive := false, dependeDelContribuyente := true,
                            anualidadesPorAlimentosArt64o75 := true }] } }).minimo) =
    (euros 7950, euros 5550) := by decide

/-- [LIRPF 79.b)] [LIRPF 79.c)] Las deducciones de los arts. 91.10 y 92.4 y las retenciones del art. 99.11
minoran la cuota líquida total como las demás letras del art. 79. -/
example : (liquidar
      { solicitudAsalariado with
        minoraciones :=
          { solicitudAsalariado.minoraciones with
            deduccionArt9110 := euros 500
            retencionesArt9911 := euros 100 } }).cuotaDiferencial = -174900 := by decide

/-! ### La traducción a `Datos`

`Liquidacion.Datos` no lleva instancia de igualdad decidible, de modo que la fidelidad de la traducción
se comprueba por su efecto: la liquidación de la solicitud es exactamente la del escenario. -/

example : Liquidacion.liquidacion (aDatos solicitudAsalariado) =
    Liquidacion.liquidacion Liquidacion.asalariadoSimple := by decide

example : Liquidacion.liquidacion (aDatos solicitudConArrendamiento) =
    Liquidacion.liquidacion Liquidacion.asalariadoConAlquilerDeVivienda := by decide

example : Liquidacion.liquidacion (aDatos solicitudMinimoSinBase) =
    Liquidacion.liquidacion Liquidacion.minimoQueNoEncuentraBase := by decide

/-! ### La liquidación en la respuesta -/

example : (liquidar solicitudAsalariado).rendimientoTrabajo = 2580000 := by decide

example : (liquidar solicitudAsalariado).baseImponibleGeneral = 2580000 := by decide

example : (liquidar solicitudAsalariado).minimo = 555000 := by decide

example : (liquidar solicitudAsalariado).cuotaIntegraEstatal = 242550 := by decide

example : (liquidar solicitudAsalariado).cuotaIntegraAutonomica = 242550 := by decide

example : (liquidar solicitudAsalariado).cuotaIntegraTotal = 485100 := by decide

example : (liquidar solicitudAsalariado).cuotaLiquidaTotal = 485100 := by decide

example : (liquidar solicitudAsalariado).cuotaDiferencial = -114900 := by decide

example : (liquidar solicitudAsalariado).aIngresar = 0 := by decide

example : (liquidar solicitudAsalariado).aDevolver = 114900 := by decide

example : (liquidar solicitudConArrendamiento).cuotaLiquidaTotal = 426600 := by decide

example : (liquidar solicitudConArrendamiento).cuotaDiferencial = 126600 := by decide

example : (liquidar solicitudConArrendamiento).aIngresar = 126600 := by decide

/-- El mínimo que no encuentra base liquidable no se resta de nada: se expone y ahí se queda. -/
example : (liquidar solicitudMinimoSinBase).minimoSinBase = 285200 := by decide

/-! ### La ida y vuelta JSON -/

example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF) (ToJson.toJson solicitudAsalariado)).toOption.map
    sinDeclaradas = some (sinDeclaradas solicitudAsalariado) := by decide

example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF)
    (ToJson.toJson solicitudConArrendamiento)).toOption.map sinDeclaradas =
    some (sinDeclaradas solicitudConArrendamiento) := by decide

/-- La ida y vuelta conserva la liquidación, no solo la solicitud. No se compara la respuesta entera
porque `citasAplicadas` depende de las claves que declare el JSON, y `toJson` emite el objeto canónico
con todas, mientras que la solicitud de partida solo declara las suyas. -/
example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF)
    (ToJson.toJson solicitudConArrendamiento)).toOption.map
    (fun s => ((liquidar s).cuotaLiquidaTotal, (liquidar s).cuotaDiferencial, (liquidar s).aIngresar)) =
    some ((liquidar solicitudConArrendamiento).cuotaLiquidaTotal,
      (liquidar solicitudConArrendamiento).cuotaDiferencial,
      (liquidar solicitudConArrendamiento).aIngresar) := by decide

/-- El objeto canónico que emite `toJson` declara sus claves anidadas con puntos, que es lo que lee
`clavesDe` al analizar el JSON de entrada. -/
example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF)
    (ToJson.toJson ({} : SolicitudLiquidacionIRPF))).toOption.map
    (fun s => s.declaradas.contains "trabajoGastos.cotizacionesSeguridadSocial") = some true := by
  decide

/-- Y declara las claves de primer nivel y las anidadas de tres niveles del contrato. -/
example : (FromJson.fromJson? (α := SolicitudLiquidacionIRPF)
    (ToJson.toJson ({} : SolicitudLiquidacionIRPF))).toOption.map (fun s =>
      (s.declaradas.contains "escalaGeneral",
       s.declaradas.contains "circunstancias.discapacidadDelContribuyente.grado",
       s.declaradas.contains "circunstancias.descendientes")) =
    some (true, true, true) := by decide

/-- La respuesta se escribe en céntimos, con la clave de cada magnitud. -/
example : ((ToJson.toJson (liquidar solicitudAsalariado)).getObjValD "cuotaLiquidaTotal").getNat?.toOption =
    some 485100 := by decide

example : ((ToJson.toJson (liquidar solicitudAsalariado)).getObjValD "cuotaDiferencial").getInt?.toOption =
    some (-114900) := by decide

/-! ### Las citas -/

example : "[LIRPF 17]" ∈ (liquidar solicitudAsalariado).citasAplicadas := by decide

example : "[LIRPF 19.2.f]" ∈ (liquidar solicitudAsalariado).citasAplicadas := by decide

example : "[LIRPF 20]" ∈ (liquidar solicitudAsalariado).citasAplicadas := by decide

example : "[LIRPF 23.2]" ∉ (liquidar solicitudAsalariado).citasAplicadas := by decide

example : "[LIRPF 23.2]" ∈ (liquidar solicitudConArrendamiento).citasAplicadas := by decide

example : "[LIRPF 25]" ∉ (liquidar solicitudAsalariado).citasAplicadas := by decide

example : "[LIRPF 79]" ∈ (liquidar solicitudAsalariado).citasAplicadas := by decide

example : (liquidar ({} : SolicitudLiquidacionIRPF)).citasAplicadas = citasSiempre := by decide

/-- Un cero explícito declara la fuente de renta y activa su precepto; la ausencia de la clave, no. -/
example : "[LIRPF 17]" ∈ (liquidar { declaradas := ["trabajoIntegro"] }).citasAplicadas := by decide

example : "[LIRPF 17]" ∉ (liquidar ({} : SolicitudLiquidacionIRPF)).citasAplicadas := by decide

/-- Un cero explícito activa también la reducción del art. 20, porque el contribuyente declara renta del
trabajo aunque el rendimiento sea nulo. -/
example : "[LIRPF 20]" ∈ (liquidar { declaradas := ["trabajoIntegro"] }).citasAplicadas := by decide

/-- [LIRPF 19.2.f] La letra f) del art. 19.2 no tiene ordinales: el incremento por discapacidad es su
párrafo tercero y se cita con la letra, que es la única que la solicitud activa aquí. -/
example : (liquidar { declaradas := ["trabajoGastos.trabajadorActivo"] }).citasAplicadas =
    ["[LIRPF 19.2.f]"] ++ citasSiempre := by decide

/-- [LIRPF 62] [LIRPF 73] Las cuotas íntegras estatal y autonómica las definen los arts. 62 y 73, y viajan
en toda liquidación junto con las escalas que las cuantifican. -/
example : (decide ("[LIRPF 62]" ∈ (liquidar ({} : SolicitudLiquidacionIRPF)).citasAplicadas),
    decide ("[LIRPF 73]" ∈ (liquidar ({} : SolicitudLiquidacionIRPF)).citasAplicadas)) = (true, true) := by
  decide

/-- [LIRPF 46] La tabla va en el orden de los artículos: el 46 sale después del 45, no entre el 26.1 y el
33. -/
example : (liquidar { declaradas := ["capitalMobiliarioIntegros", "valorDeTransmision"] }).citasAplicadas =
    ["[LIRPF 25]", "[LIRPF 26.1]", "[LIRPF 33]", "[LIRPF 35]", "[LIRPF 46]"] ++ citasSiempre := by decide

/-- [LIRPF 50.1] La mutualidad de deportistas profesionales es la disposición adicional undécima, a la que
remite el art. 50.1, y no una reducción de los arts. 51 a 55. -/
example : (decide ("[LIRPF 51-55]" ∈ (liquidar
      { declaradas := ["reducciones"]
        reducciones := { mutualidadDeportistas := euros 1000 } }).citasAplicadas),
    decide ("[LIRPF 50.1]" ∈ (liquidar
      { declaradas := ["reducciones"]
        reducciones := { mutualidadDeportistas := euros 1000 } }).citasAplicadas)) = (false, true) := by
  decide

/-- [LIRPF 51-55] Las aportaciones a un plan de pensiones, que son del art. 51, activan el bloque y también
el art. 50.1, que es el que ordena la reducción. -/
example : (decide ("[LIRPF 51-55]" ∈ (liquidar
      { declaradas := ["reducciones"]
        reducciones := { previsionSocial := euros 1000 } }).citasAplicadas),
    decide ("[LIRPF 50.1]" ∈ (liquidar
      { declaradas := ["reducciones"]
        reducciones := { previsionSocial := euros 1000 } }).citasAplicadas)) = (true, true) := by decide

/-- [LIRPF 67.1.b)] [LIRPF 77.1.a)] La mitad del art. 68 que resta cada cuota es la del 67.1.b), y su
céntimo impar lo reparte el criterio: 5 céntimos de donativos se deducen enteros por defecto y dejan uno
sin deducir si la comunidad toma la mitad truncada. Se mide la diferencia entre la cuota íntegra y la
líquida, que es lo que el art. 67.1.b) manda restar. -/
example :
    (let r := liquidar
      { trabajoIntegro := euros 30000
        escalaGeneral := CuotaYEscalas.escalaGeneralEstatal
        deduccionesArt68 := { donativos := 5 } }
     r.cuotaIntegraTotal - r.cuotaLiquidaTotal,
    let r := liquidar
      { trabajoIntegro := euros 30000
        escalaGeneral := CuotaYEscalas.escalaGeneralEstatal
        deduccionesArt68 := { donativos := 5 }
        centimoImparDelArt68ALaComunidad := false }
    r.cuotaIntegraTotal - r.cuotaLiquidaTotal) = (5, 4) := by decide

/-! ### El servicio de texto

`Json.parse` y `Json.compress` son `partial def` de la biblioteca, así que el kernel no los reduce y no
se pueden comprobar con `decide`; se ejecutan con `#eval` sobre una solicitud válida y una inválida, que
es lo que hace el ejecutable. -/

/-- El escenario `solicitudAsalariado` escrito en el formato de texto que consume el servicio, con la
escala general estatal como escala de la comunidad. -/
def jsonDeEjemplo : String :=
  "{\"trabajoIntegro\": 3000000, " ++
    "\"trabajoGastos\": {\"cotizacionesSeguridadSocial\": 200000, \"cuotasSindicales\": 20000}, " ++
    "\"escalaGeneral\": [" ++
      "{\"hasta\": 0, \"cuotaPrevia\": 0, \"tipoPB\": 950}, " ++
      "{\"hasta\": 1245000, \"cuotaPrevia\": 118275, \"tipoPB\": 1200}, " ++
      "{\"hasta\": 2020000, \"cuotaPrevia\": 211275, \"tipoPB\": 1500}, " ++
      "{\"hasta\": 3520000, \"cuotaPrevia\": 436275, \"tipoPB\": 1850}, " ++
      "{\"hasta\": 6000000, \"cuotaPrevia\": 895075, \"tipoPB\": 2250}, " ++
      "{\"hasta\": 30000000, \"cuotaPrevia\": 6295075, \"tipoPB\": 2450}], " ++
    "\"minoraciones\": {\"retencionesEIngresosACuenta\": 600000}}"

#eval procesarSolicitudJson jsonDeEjemplo

#eval procesarSolicitudJson "{\"trabajoGastos\": {\"gradoDiscapacidad\": \"inventado\"}}"

#eval procesarSolicitudJson "esto no es json"

end LeyEspanola.API.ContratosJSON
