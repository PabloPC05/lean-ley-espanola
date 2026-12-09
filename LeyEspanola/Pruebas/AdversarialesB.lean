import LeyEspanola.Nucleo.Votacion
import LeyEspanola.Nucleo.Quorum
import LeyEspanola.Nucleo.Tiempo
import LeyEspanola.Nucleo.Calendario
import LeyEspanola.Nucleo.TribunalConstitucional
import LeyEspanola.Nucleo.Derechos
import LeyEspanola.CE.TituloIV
import LeyEspanola.CE.TituloV
import LeyEspanola.CE.TituloVI
import LeyEspanola.CE.TituloVII
import LeyEspanola.CE.TituloVIII
import LeyEspanola.CE.TituloIX
import LeyEspanola.CE.Disposiciones
import LeyEspanola.CE.TituloI.Capitulo5

/-!
# Pruebas adversariales B (Títulos IV a IX y disposiciones)

Casos escritos sin leer los `example` de los módulos probados. El resultado esperado de cada caso
sale del texto oficial (`scripts/norma.py`), de las leyes de desarrollo (LOTC, LO 4/1981, Reglamento
del Congreso), de la Sinopsis del Congreso o de un hecho público que se cita en el comentario que
precede al caso. Los casos que el modelo resuelve mal no están aquí: están en
`revision/adversariales-B.md`.

Fechas reales: el módulo trae un calendario gregoriano (`calendarioReal`) con fines de semana
inhábiles y meses de fecha a fecha; no incluye festivos, que no afectan a ninguna de las fechas usadas.
-/

namespace LeyEspanola.Pruebas.AdversarialesB

open LeyEspanola LeyEspanola.CE


/-- Día contado desde el 1-III-0000 (calendario gregoriano) para la fecha `a`-`m`-`d`: sirve para
escribir las fechas reales de los casos. -/
def dia (a m d : Nat) : Dia :=
  let a' := if m ≤ 2 then a - 1 else a
  let era := a' / 400
  let yoe := a' - era * 400
  let mp := if m > 2 then m - 3 else m + 9
  let doy := (153 * mp + 2) / 5 + d - 1
  let doe := yoe * 365 + yoe / 4 - yoe / 100 + doy
  era * 146097 + doe

def civil (z : Dia) : Nat × Nat × Nat :=
  let era := z / 146097
  let doe := z % 146097
  let yoe := (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
  let y := yoe + era * 400
  let doy := doe - (365 * yoe + yoe / 4 - yoe / 100)
  let mp := (5 * doy + 2) / 153
  let d := doy - (153 * mp + 2) / 5 + 1
  let m := if mp < 10 then mp + 3 else mp - 9
  (if m ≤ 2 then y + 1 else y, m, d)

def bisiesto (a : Nat) : Bool := (a % 4 == 0 && a % 100 != 0) || a % 400 == 0

def diasDelMes (a m : Nat) : Nat :=
  match m with
  | 2 => if bisiesto a then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

def sumaMeses (z : Dia) (n : Nat) : Dia :=
  let c := civil z
  let t := c.1 * 12 + (c.2.1 - 1) + n
  let a2 := t / 12
  let m2 := t % 12 + 1
  dia a2 m2 (min c.2.2 (diasDelMes a2 m2))

def semana (z : Dia) : Nat := (z + 7 - dia 2018 6 1 % 7 + 4) % 7

def calendarioReal : Calendario := { habil := fun z => semana z < 5, masMeses := sumaMeses }

example : semana (dia 2018 6 1) = 4 := by decide
example : semana (dia 2000 1 1) = 5 := by decide
example : semana (dia 1978 12 29) = 4 := by decide
example : civil (dia 2019 9 24) = (2019, 9, 24) := by decide
example : civil (dia 2024 2 29) = (2024, 2, 29) := by decide
example : sumaMeses (dia 2019 7 23) 2 = dia 2019 9 23 := by decide
example : sumaMeses (dia 2019 12 31) 2 = dia 2020 2 29 := by decide
example : sumaMeses (dia 2016 3 2) 2 = dia 2016 5 2 := by decide
example : dia 2017 9 7 + 153 = dia 2018 2 7 := by decide

/-! ## A. Mayorías: umbrales exactos -/

-- Fuente: CE 79.2 y Sinopsis art. 113: mayoría absoluta = más de la mitad; con 350 diputados, 176.
example : Mayoria.absoluta.Alcanza { miembros := 350, aFavor := 176, enContra := 174 } := by decide
example : ¬ Mayoria.absoluta.Alcanza { miembros := 350, aFavor := 175, enContra := 175 } := by decide
-- Fuente: Sinopsis art. 113 (mayoría sobre el número efectivo): moción de 2023, 349 diputados (una
-- vacante), la absoluta es 175.
example : Mayoria.absoluta.Alcanza { miembros := 349, aFavor := 175, enContra := 174 } := by decide
example : ¬ Mayoria.absoluta.Alcanza { miembros := 349, aFavor := 174, enContra := 175 } := by decide
-- Fuente: aritmética de «tres quintos» (CE 122.3, 159.1): 3/5 de 12 = 7,2 (hacen falta 8) y de 20 = 12.
example : Mayoria.tresQuintos.Alcanza { miembros := 12, aFavor := 8, enContra := 4 } := by decide
example : ¬ Mayoria.tresQuintos.Alcanza { miembros := 12, aFavor := 7, enContra := 5 } := by decide
example : Mayoria.tresQuintos.Alcanza { miembros := 20, aFavor := 12, enContra := 8 } := by decide
example : ¬ Mayoria.tresQuintos.Alcanza { miembros := 20, aFavor := 11, enContra := 9 } := by decide
-- Fuente: LOPJ 599.1.1.ª (tres quintos) sobre el Pleno de 21 miembros (CE 122.3): 12,6 → 13 votos.
example : Mayoria.tresQuintos.Alcanza { miembros := 21, aFavor := 13, enContra := 8 } := by decide
example : ¬ Mayoria.tresQuintos.Alcanza { miembros := 21, aFavor := 12, enContra := 9 } := by decide
-- Fuente: aritmética: dos tercios de 12 = 8 exacto.
example : Mayoria.dosTercios.Alcanza { miembros := 12, aFavor := 8, enContra := 4 } := by decide
example : ¬ Mayoria.dosTercios.Alcanza { miembros := 12, aFavor := 7, enContra := 5 } := by decide
-- Votación incoherente: más votos que miembros (la definición de coherencia del núcleo).
example : ¬ Votacion.Coherente { miembros := 350, aFavor := 200, enContra := 200 } := by decide
example : Votacion.Coherente { miembros := 350, aFavor := 180, enContra := 169, abstenciones := 1 } := by
  decide
-- Fuente: Reglamento del Congreso, art. 79 / Nucleo.Quorum: el quórum exige votación coherente.
example : ¬ Votacion.ConQuorum { miembros := 350, aFavor := 400, enContra := 0 } := by decide
-- Una votación incoherente no alcanza ninguna mayoría: `Mayoria.Alcanza` exige coherencia en sus tres
-- ramas, así que la absoluta y la simple caen juntas (antes solo lo veía el quórum).
example : ¬ Mayoria.absoluta.Alcanza { miembros := 350, aFavor := 176, enContra := 200 } ∧
    ¬ Mayoria.simple.Alcanza { miembros := 350, aFavor := 176, enContra := 200 } := by decide

/-! ## B. Plazos exactos -/

-- Fuente: CE 99.3 y RC 171.5: segunda votación a las cuarenta y ocho horas (dos días).
def propuestaConSegundaEn (n : Nat) : TituloIV.Propuesta :=
  { candidato := 1
    primera := ⟨1, .primera, 10, { miembros := 350, aFavor := 130, enContra := 219, abstenciones := 1 }⟩
    segunda := [⟨1, .segunda, 10 + n, { miembros := 350, aFavor := 131, enContra := 219 }⟩] }
example : (propuestaConSegundaEn 2).SegundaConforme {} := by decide
example : ¬ (propuestaConSegundaEn 1).SegundaConforme {} := by decide
example : ¬ (propuestaConSegundaEn 0).SegundaConforme {} := by decide
-- Fuente: Sinopsis art. 99: las 48 horas son un plazo mínimo, de modo que cabe el día 3 (lectura
-- adoptada); con la lectura literal estricta solo vale el día 2.
example : (propuestaConSegundaEn 3).SegundaConforme {} := by decide
example : ¬ (propuestaConSegundaEn 3).SegundaConforme
    { segundaVotacionPuedeSerPosterior := false } := by decide
example : ¬ (propuestaConSegundaEn 1).SegundaConforme {} := by
  decide
-- Fuente: CE 99.3: la segunda votación solo se hace si la primera no obtuvo la mayoría absoluta.
example : ¬ ({ candidato := 1
               primera := ⟨1, .primera, 10, { miembros := 350, aFavor := 176, enContra := 174 }⟩
               segunda := [⟨1, .segunda, 12, { miembros := 350, aFavor := 200, enContra := 150 }⟩] } :
             TituloIV.Propuesta).Coherente {} := by decide

-- Fuente: CE 113.3 y RC 177.4/90.1: cinco días hábiles; moción presentada el viernes 25-V-2018.
example : TituloV.votacionProcede calendarioReal
    { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := dia 2018 5 25,
      sesion := 1 } (dia 2018 6 1) := by decide
example : ¬ TituloV.votacionProcede calendarioReal
    { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := dia 2018 5 25,
      sesion := 1 } (dia 2018 5 31) := by decide
-- Fuente: Sinopsis art. 113 (registro 23-III-1987, votación 30-III-1987): lunes a lunes = 5 hábiles.
example : TituloV.votacionProcede calendarioReal
    { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := dia 1987 3 23,
      sesion := 1 } (dia 1987 3 30) := by decide
example : ¬ TituloV.votacionProcede calendarioReal
    { candidato := 1, firmantes := List.range 35, diputados := 350, presentacion := dia 1987 3 23,
      sesion := 1 } (dia 1987 3 27) := by decide
-- Fuente: CE 113.3 (alternativas en los dos primeros días, RC 176.2): presentada el viernes, el lunes
-- y el martes sí, el miércoles no; el sábado (inhábil) no cuenta.
example : TituloV.Mocion.AdmiteAlternativaEn
    { candidato := 1, firmantes := [], diputados := 350, presentacion := dia 2018 5 25, sesion := 1 }
    calendarioReal (dia 2018 5 29) := by decide
example : ¬ TituloV.Mocion.AdmiteAlternativaEn
    { candidato := 1, firmantes := [], diputados := 350, presentacion := dia 2018 5 25, sesion := 1 }
    calendarioReal (dia 2018 5 30) := by decide
-- Fuente: CE 99.5 y Sinopsis art. 99 (RD 184/2016 de 3-V; RD 551/2019 de 24-IX): dos meses de fecha
-- a fecha desde la primera votación: 2-III-2016 → 2-V-2016; 23-VII-2019 → 23-IX-2019.
example : Calendario.DentroDeMeses calendarioReal (dia 2016 3 2) (dia 2016 5 2) 2 := by decide
example : ¬ Calendario.DentroDeMeses calendarioReal (dia 2016 3 2) (dia 2016 5 3) 2 := by decide
example : Calendario.DentroDeMeses calendarioReal (dia 2019 7 23) (dia 2019 9 23) 2 := by decide
example : ¬ Calendario.DentroDeMeses calendarioReal (dia 2019 7 23) (dia 2019 9 24) 2 := by decide
-- Fuente: CE 116.2: alarma, máximo quince días.
example : TituloV.Alarma.Conforme ⟨true, 15, true, true⟩ := by decide
example : ¬ TituloV.Alarma.Conforme ⟨true, 16, true, true⟩ := by decide
-- Fuente: CE 116.3: excepción, treinta días y prórroga de otros treinta.
example : TituloV.Excepcion.Conforme ⟨true, true, true, true, 30⟩ := by decide
example : ¬ TituloV.Excepcion.Conforme ⟨true, true, true, true, 31⟩ := by decide
example : TituloV.ProrrogaExcepcion.Conforme ⟨true, true, true, true, 30⟩ := by decide
example : ¬ TituloV.ProrrogaExcepcion.Conforme ⟨true, true, true, true, 31⟩ := by decide
-- Fuente: LO 4/1981, art. 15.3 («no podrá exceder de treinta días»): 30 + 30 = 60, no 90.
example : (TituloV.Excepcion.duracionConProrroga ⟨true, true, true, true, 30⟩ ⟨true, true, true, true, 30⟩)
    = 60 := by decide
-- Fuente: CE 161.2 (cinco meses) con meses de fecha a fecha (RC 90.1 aplicado por analogía; LOTC 80
-- remite a LOPJ/LEC). Impugnación de la Ley 19/2017 el 7-IX-2017: vence el 7-II-2018 (153 días).
def cincoMeses (d : Dia) : Nat := sumaMeses d 5 - d
example : cincoMeses (dia 2017 9 7) = 153 := by decide
example : TituloIX.ImpugnacionDelGobierno.ResueltaEnPlazo
    { diasHastaLaDecisionDelTribunal := dia 2018 2 7 - dia 2017 9 7 } (cincoMeses (dia 2017 9 7)) := by
  decide
example : ¬ TituloIX.ImpugnacionDelGobierno.ResueltaEnPlazo
    { diasHastaLaDecisionDelTribunal := dia 2018 2 8 - dia 2017 9 7 } (cincoMeses (dia 2017 9 7)) := by
  decide
-- Fuente: STC 114/2017 (17-X-2017) resolvió esa impugnación en 40 días: dentro de plazo.
example : TituloIX.ImpugnacionDelGobierno.ResueltaEnPlazo
    { diasHastaLaDecisionDelTribunal := dia 2017 10 17 - dia 2017 9 7 } (cincoMeses (dia 2017 9 7)) := by
  decide
-- Fuente: CE 115.3: un año desde la disolución anterior. 2024 fue bisiesto: del 15-II-2024 al
-- 14-II-2025 hay 365 días y el año de fecha a fecha son 366.
def unAnio (d : Dia) : Nat := sumaMeses d 12 - d
example : unAnio (dia 2024 2 15) = 366 := by decide
example : ¬ TituloV.Disolucion.PermitidaPorPlazo
    { objeto := .congreso, quienPropone := .presidenteGobierno, deliberacionConsejo := true,
      fechaEleccionesFijada := true, huboAnterior := true,
      diasDesdeLaAnterior := dia 2025 2 14 - dia 2024 2 15 } (unAnio (dia 2024 2 15)) := by decide
example : TituloV.Disolucion.PermitidaPorPlazo
    { objeto := .congreso, quienPropone := .presidenteGobierno, deliberacionConsejo := true,
      fechaEleccionesFijada := true, huboAnterior := true,
      diasDesdeLaAnterior := dia 2025 2 15 - dia 2024 2 15 } (unAnio (dia 2024 2 15)) := by decide
-- Fuente: CE 134.3 («al menos tres meses antes de la expiración»): de fecha a fecha, 30-IX-2025 →
-- 31-XII-2025 son 92 días.
example : dia 2025 12 31 - dia 2025 9 30 = 92 := by decide
example : TituloVII.Presentacion.EnPlazo 92
    { diaDePresentacion := dia 2025 9 30, diaDeExpiracion := dia 2025 12 31 } := by decide
example : ¬ TituloVII.Presentacion.EnPlazo 92
    { diaDePresentacion := dia 2025 10 1, diaDeExpiracion := dia 2025 12 31 } := by decide
-- Fuente: CE 143.2 (seis meses desde el primer acuerdo): 15-I-2026 → 15-VII-2026, 181 días.
def seisMeses (d : Dia) : Nat := sumaMeses d 6 - d
example : seisMeses (dia 2026 1 15) = 181 := by decide
example : TituloVIII.Iniciativa143.EnPlazo (seisMeses (dia 2026 1 15))
    { diputacionesInteresadas := 1, diputacionesQueAcuerdan := 1, provincias := [],
      diaPrimerAcuerdo := dia 2026 1 15, diaCumplimiento := dia 2026 7 15 } := by decide
example : ¬ TituloVIII.Iniciativa143.EnPlazo (seisMeses (dia 2026 1 15))
    { diputacionesInteresadas := 1, diputacionesQueAcuerdan := 1, provincias := [],
      diaPrimerAcuerdo := dia 2026 1 15, diaCumplimiento := dia 2026 7 16 } := by decide
-- Fuente: CE DT8.2 (período de treinta días).
example : Disposiciones.PeriodoDelArt99.PuedeOptar ⟨30, none⟩ := by decide
example : ¬ Disposiciones.PeriodoDelArt99.PuedeOptar ⟨31, none⟩ := by decide
-- Fuente: CE DT8.1 (mandato hasta el 15-VI-1981).
example : Disposiciones.DentroDelMandato ⟨1981, 6, 15⟩ := by decide
example : ¬ Disposiciones.DentroDelMandato ⟨1981, 6, 16⟩ := by decide
-- Fuente: CE 143.3, 148.2 y DT4.2: cinco años cumplidos, no cuatro.
example : CincoAniosCumplidos 5 := by decide
example : ¬ CincoAniosCumplidos 4 := by decide

/-! ## C. Umbrales de personas -/

-- Fuente: CE 113.2 y RC 175.2: la décima parte; con 350 diputados, 35 firmantes distintos.
def mocionCon (firmantes : List Nat) (diputados : Nat := 350) : TituloV.Mocion :=
  { candidato := 1, firmantes := firmantes, diputados := diputados, presentacion := 0, sesion := 1 }
example : (mocionCon (List.range 35)).BienPropuesta := by decide
example : ¬ (mocionCon (List.range 34)).BienPropuesta := by decide
-- Con 349 diputados de pleno derecho (Sinopsis art. 113: número efectivo) siguen haciendo falta 35.
example : (mocionCon (List.range 35) 349).BienPropuesta := by decide
example : ¬ (mocionCon (List.range 34) 349).BienPropuesta := by decide
-- Firmantes repetidos: 35 firmas del mismo diputado, o 34 distintos más una repetición, no bastan.
example : ¬ (mocionCon (List.replicate 35 7)).BienPropuesta := by decide
example : ¬ (mocionCon (7 :: List.range 34)).BienPropuesta := by decide
example : (mocionCon (7 :: List.range 35)).BienPropuesta := by decide
-- Fuente: RC 175.2: el candidato ha de haber aceptado la candidatura.
example : ¬ ({ mocionCon (List.range 35) with candidatoHaAceptado := false } : TituloV.Mocion).BienPropuesta := by
  decide
-- Fuente: CE 162.1.a y LOTC 32.1.c/d: cincuenta diputados o senadores.
example : PuedeInterponerRecurso (.diputados 50) := by decide
example : ¬ PuedeInterponerRecurso (.diputados 49) := by decide
example : PuedeInterponerRecurso (.senadores 50) := by decide
example : ¬ PuedeInterponerRecurso (.senadores 49) := by decide
-- Fuente: STC 148/2021: recurso de los 52 diputados del Grupo Vox contra el RD 463/2020.
example : PuedeInterponerRecurso (.diputados 52) := by decide
-- Fuente: LOTC 32.1.a/b: el Presidente del Gobierno y el Defensor del Pueblo; el «Gobierno» como
-- órgano y un particular, no.
example : PuedeInterponerRecurso .presidenteDelGobierno := by decide
example : PuedeInterponerRecurso .defensorDelPueblo := by decide
example : ¬ PuedeInterponerRecurso .particular := by decide
-- Fuente: LOTC 32.2: el Gobierno de una Comunidad solo si afecta a su autonomía y con acuerdo previo.
example : PuedeInterponerRecurso (.organoColegiadoEjecutivoDeUnaComunidad true true) := by decide
example : ¬ PuedeInterponerRecurso (.organoColegiadoEjecutivoDeUnaComunidad true false) := by decide
example : ¬ PuedeInterponerRecurso (.asambleaDeUnaComunidad false true) := by decide
-- Fuente: CE 102.2 y RC 169: la cuarta parte de 350 son 88 diputados; mayoría absoluta del Congreso.
def acusacion (ini aFavor : Nat) : TituloIV.Acusacion :=
  { delito := .traicion, enEjercicioDeFunciones := true, iniciativa := ini,
    votacion := { miembros := 350, aFavor := aFavor, enContra := 350 - aFavor } }
example : (acusacion 88 176).Procedente {} := by decide
example : ¬ (acusacion 87 350).Procedente {} := by decide
example : ¬ (acusacion 88 175).Procedente {} := by decide
-- Fuente: CE 143.2: dos terceras partes de los municipios; con 10, siete sí y seis no.
example : TituloVIII.Provincia143.DosTercios ⟨10, 7, 0, 0⟩ := by decide
example : ¬ TituloVIII.Provincia143.DosTercios ⟨10, 6, 0, 0⟩ := by decide
example : TituloVIII.Provincia143.DosTercios ⟨9, 6, 0, 0⟩ := by decide
example : ¬ TituloVIII.Provincia143.DosTercios ⟨9, 5, 0, 0⟩ := by decide
-- «al menos la mayoría del censo»: más de la mitad (501 de 1000 sí, 500 no).
example : TituloVIII.Provincia143.MayoriaDelCenso ⟨10, 7, 501, 1000⟩ := by decide
example : ¬ TituloVIII.Provincia143.MayoriaDelCenso ⟨10, 7, 500, 1000⟩ := by decide
-- Fuente: CE 151.1: tres cuartas partes de los municipios y mayoría absoluta de los electores en el
-- referéndum.
example : TituloVIII.Provincia151.TresCuartos ⟨100, 75, 0, 0, 0⟩ := by decide
example : ¬ TituloVIII.Provincia151.TresCuartos ⟨100, 74, 0, 0, 0⟩ := by decide
example : TituloVIII.Provincia151.Ratificada ⟨100, 75, 600, 1000, 501⟩ := by decide
example : ¬ TituloVIII.Provincia151.Ratificada ⟨100, 75, 600, 1000, 500⟩ := by decide
-- Fuente: CE 151.2.5.º: en el referéndum del estatuto basta la mayoría de los votos válidos.
example : TituloVIII.ReferendumProvincial.Aprobado ⟨1000, 501⟩ := by decide
example : ¬ TituloVIII.ReferendumProvincial.Aprobado ⟨1000, 500⟩ := by decide
-- Fuente: CE 150.3: mayoría absoluta de cada Cámara (Congreso 350, Senado 265) y norma de cierre
-- (STC 76/1983, FJ 3: solo si el Estado no tiene otro título).
def armonizacion (c s : Nat) : TituloVIII.Armonizacion :=
  { interesGeneral := true, elEstadoCareceDeTitulo := true,
    congreso := { miembros := 350, aFavor := c, enContra := 350 - c },
    senado := { miembros := 265, aFavor := s, enContra := 265 - s } }
example : (armonizacion 176 133).NecesidadApreciada := by decide
example : ¬ (armonizacion 175 133).NecesidadApreciada := by decide
example : ¬ (armonizacion 176 132).NecesidadApreciada := by decide
-- LOAPA, título VI (función pública): el 149.1.18.ª bastaba, así que no había armonización aunque
-- las dos Cámaras votaran a favor.
example : ¬ ({ armonizacion 176 133 with elEstadoCareceDeTitulo := false }).NecesidadApreciada := by
  decide
-- Fuente: CE 116.4: el estado de sitio lo declara la mayoría absoluta del Congreso.
def sitio (aFavor : Nat) : TituloV.Sitio :=
  { propuestaExclusivaGobierno := true, determinadosPorElCongreso := true,
    votacion := { miembros := 350, aFavor := aFavor, enContra := 350 - aFavor } }
example : (sitio 176).Conforme := by decide
example : ¬ (sitio 175).Conforme := by decide
-- DT1, DT5: mayoría absoluta de un órgano de 30 o de un Ayuntamiento de 25.
example : Disposiciones.SustitucionDeLaIniciativa.Valida (Disposiciones.sustitucionDePrueba 16 14) := by
  decide
example : ¬ Disposiciones.SustitucionDeLaIniciativa.Valida (Disposiciones.sustitucionDePrueba 15 15) := by
  decide
example : Disposiciones.ConstitucionCeutaYMelilla.Conforme
    (Disposiciones.ceutaYMelillaDePrueba 13 12 true .leyOrganica) := by decide
example : ¬ Disposiciones.ConstitucionCeutaYMelilla.Conforme
    (Disposiciones.ceutaYMelillaDePrueba 12 13 true .leyOrganica) := by decide
-- Fuente: CE DT4.1 «mayoría de los miembros que lo componen»: 26 de 50, no 25.
example : Disposiciones.IniciativaNavarra.Valida
    (Disposiciones.iniciativaNavarraDePrueba 26 24 true 100 51) := by decide
example : ¬ Disposiciones.IniciativaNavarra.Valida
    (Disposiciones.iniciativaNavarraDePrueba 25 25 true 100 51) := by decide
example : ¬ Disposiciones.IniciativaNavarra.Valida
    (Disposiciones.iniciativaNavarraDePrueba 26 24 true 100 50) := by decide
-- Fuente: CE 159.1: tres quintos de cada Cámara: 210/350 y 159/265.
example : TituloIX.Propuesta.Valida { origen := .congreso, votacion := { miembros := 350, aFavor := 210, enContra := 140 } } := by
  decide
example : ¬ TituloIX.Propuesta.Valida { origen := .congreso, votacion := { miembros := 350, aFavor := 209, enContra := 141 } } := by
  decide
example : TituloIX.Propuesta.Valida { origen := .senado, votacion := { miembros := 265, aFavor := 159, enContra := 106 } } := by
  decide
example : ¬ TituloIX.Propuesta.Valida { origen := .senado, votacion := { miembros := 265, aFavor := 158, enContra := 107 } } := by
  decide
-- Fuente: CE 159.1 y LOPJ 599.1.1.ª: dos magistrados por el CGPJ, tres quintos de 21.
example : TituloIX.Propuesta.Valida (TituloIX.propuestaDelConsejo 13) := by decide
example : ¬ TituloIX.Propuesta.Valida (TituloIX.propuestaDelConsejo 12) := by decide
-- Fuente: CE 159.1: el Gobierno propone dos sin mayoría cualificada.
example : TituloIX.Propuesta.Valida { origen := .gobierno } := by decide
-- Fuente: CE 159.1 (4+4+2+2) y 159.3 (renovación por terceras partes cada tres años = 4 miembros).
example : TituloIX.miembros = 12 := by decide
example : TituloIX.miembrosPorRenovacion = 4 := by decide
example : (Reparto.De [.congreso, .congreso, .congreso, .congreso, .senado, .senado, .senado, .senado,
    .gobierno, .gobierno, .consejoGeneralPoderJudicial, .consejoGeneralPoderJudicial]).Correcto := by
  decide
example : ¬ (Reparto.De [.congreso, .congreso, .congreso, .congreso, .congreso, .senado, .senado, .senado,
    .gobierno, .gobierno, .consejoGeneralPoderJudicial, .consejoGeneralPoderJudicial]).Correcto := by
  decide
-- Los tres grupos del sorteo de la DT9 (Congreso 4, Senado 4, Gobierno+CGPJ 4) son cada uno un tercio.
example : Disposiciones.miembrosDelGrupo .congreso = TituloIX.miembrosPorRenovacion ∧
    Disposiciones.miembrosDelGrupo .senado = TituloIX.miembrosPorRenovacion ∧
    Disposiciones.miembrosDelGrupo .gobiernoYConsejo = TituloIX.miembrosPorRenovacion := by decide
-- Fuente: CE 159.2 y LOTC 18: más de quince años.
example : ¬ TituloIX.Requisitos.Cumple ⟨.abogado, true, 15⟩ := by decide
example : TituloIX.Requisitos.Cumple ⟨.abogado, true, 16⟩ := by decide
-- Fuente: CE 122.3: más de quince años, tres quintos y nombramiento por el Rey por cinco años.
example : ¬ TituloVI.Vocal.Valido { TituloVI.vocalDelSenado with aniosEjercicio := 15 } := by decide
example : TituloVI.Vocal.Valido { TituloVI.vocalDelSenado with aniosEjercicio := 16 } := by decide
example : TituloVI.Consejo.Valido TituloVI.consejoDelTexto := by decide
example : ¬ TituloVI.Consejo.Valido { TituloVI.consejoDelTexto with
    vocales := TituloVI.consejoDelTexto.vocales.drop 1 } := by decide
-- Fuente: CE 122.3: 12 + 4 + 4; cinco del Senado y tres del Congreso no es el reparto.
def consejoDescompensado : TituloVI.Consejo :=
  { vocales := List.replicate 12 TituloVI.vocalDeLaCarrera ++
      List.replicate 3 TituloVI.vocalDelCongreso ++ List.replicate 5 TituloVI.vocalDelSenado }
example : ¬ consejoDescompensado.Valido := by decide

/-! ## D. Supuestos reales -/

-- Moción de censura de 2018. Fuente: Sinopsis art. 113 (registrada el 25-V-2018, votada el
-- 1-VI-2018) y votos: 350 emitidos, 180 a favor, 169 en contra, 1 abstención.
-- Fuente (votos): DSCD, XII Legislatura, Pleno y Diputación Permanente, núm. 127, sesión plenaria 122,
-- 1-VI-2018, p. 23 (https://www.congreso.es/public_oficiales/L12/CONG/DS/PL/DSCD-12-PL-127.PDF); coincide con
-- https://www.congreso.es/es/cem/mociones-de-censura.
def mocion2018 : TituloV.Mocion :=
  { candidato := 1, firmantes := List.range 84, diputados := 350, presentacion := dia 2018 5 25,
    sesion := 2 }
def votos2018 : Votacion := { miembros := 350, aFavor := 180, enContra := 169, abstenciones := 1 }
example : TituloV.transicion calendarioReal mocion2018 [] mocion2018 .presentada (.votar (dia 2018 6 1) votos2018)
    = some .aprobada := by decide
-- El candidato pasa a ser Presidente, nombrado por el Rey (CE 114.2).
example : TituloV.nombramientoTrasVotar calendarioReal mocion2018 [] mocion2018 (dia 2018 6 1) votos2018
    = some ⟨1, .mocionDeCensura, .rey⟩ := by decide
example : TituloV.efectoTrasVotar calendarioReal mocion2018 [] mocion2018 (dia 2018 6 1) votos2018
    = some ⟨true, 1⟩ := by decide
-- Votada antes de los cinco días hábiles, no se somete a votación.
example : TituloV.transicion calendarioReal mocion2018 [] mocion2018 .presentada (.votar (dia 2018 5 31) votos2018)
    = none := by decide
-- Con un voto menos que la absoluta (175), se habría rechazado.
example : TituloV.transicion calendarioReal mocion2018 [] mocion2018 .presentada
    (.votar (dia 2018 6 1) { miembros := 350, aFavor := 175, enContra := 174, abstenciones := 1 })
    = some .rechazada := by decide
-- Una moción reiterada por los mismos firmantes en el mismo período de sesiones no se vota (CE 113.4):
-- no inviste a su candidato aunque la votación alcance la absoluta, porque la moción anterior de esos
-- firmantes fue rechazada.
example : TituloV.transicion calendarioReal mocion2018 [mocion2018] mocion2018 .presentada
    (.votar (dia 2018 6 1) votos2018) = none := by decide
example : TituloV.nombramientoTrasVotar calendarioReal mocion2018 [mocion2018] mocion2018
    (dia 2018 6 1) votos2018 = none := by decide
-- Mociones rechazadas. Fuente: fechas de registro de la Sinopsis art. 113; votos (a favor-en contra-abstenciones)
-- de los Diarios de Sesiones del Congreso (resultado anunciado por la Presidencia al final de la votación):
--   1980: 152-166-21 (11 ausencias), DSCD, I Leg., Pleno, núm. 95, 30-V-1980 ("Queda rechazada la moción de censura",
--     sumario de la sesión) (https://www.congreso.es/public_oficiales/L1/CONG/DS/PL/PL_095.PDF).
--   1987: 66-195-71 (332 emitidos), DSCD, III Leg., Pleno, núm. 40, 30-III-1987 (https://www.congreso.es/public_oficiales/L3/CONG/DS/PL/PL_040.PDF).
--   2017: 82-170-97 (349 emitidos), DSCD, XII Leg., Pleno, núm. 61, 14-VI-2017, p. 59 (https://www.congreso.es/public_oficiales/L12/CONG/DS/PL/DSCD-12-PL-61.PDF).
--   2020: 52-298-0 (350 emitidos), DSCD, XIV Leg., Pleno, núm. 56, 22-X-2020, p. 56 (https://www.congreso.es/public_oficiales/L14/CONG/DS/PL/DSCD-14-PL-56.PDF).
--   2023: 53-201-91 (345 emitidos), DSCD, XIV Leg., Pleno, núm. 256, 22-III-2023, p. 36 (https://www.congreso.es/public_oficiales/L14/CONG/DS/PL/DSCD-14-PL-256.PDF).
-- Cotejadas también con https://www.congreso.es/es/cem/mociones-de-censura. Los Diarios no consignan el total de miembros de
-- la Cámara: en 2023 se usa 349 (número efectivo, Sinopsis art. 113, ver arriba); en los demás casos `miembros := 350` es un
-- parámetro uniforme (la mayoría absoluta, 176, no cambia el resultado de ninguno).
def mocionRechazada (presentacion : Dia) (miembros : Nat) : TituloV.Mocion :=
  { candidato := 1, firmantes := List.range 35, diputados := miembros, presentacion := presentacion,
    sesion := 1 }
def rechazo (pres voto : Dia) (miembros a c ab : Nat) : Option TituloV.Fase :=
  TituloV.transicion calendarioReal (mocionRechazada pres miembros) []
    (mocionRechazada pres miembros)
    .presentada (.votar voto { miembros := miembros, aFavor := a, enContra := c, abstenciones := ab })
example : rechazo (dia 1980 5 21) (dia 1980 5 30) 350 152 166 21 = some .rechazada := by decide
example : rechazo (dia 1987 3 23) (dia 1987 3 30) 350 66 195 71 = some .rechazada := by decide
example : rechazo (dia 2017 5 19) (dia 2017 6 14) 350 82 170 97 = some .rechazada := by decide
example : rechazo (dia 2020 9 29) (dia 2020 10 22) 350 52 298 0 = some .rechazada := by decide
example : rechazo (dia 2023 2 27) (dia 2023 3 22) 349 53 201 91 = some .rechazada := by decide
-- Rechazada, no hay nombramiento ni efecto sobre el Gobierno.
example : TituloV.nombramientoTrasVotar calendarioReal (mocionRechazada (dia 2023 2 27) 349) []
    (mocionRechazada (dia 2023 2 27) 349) (dia 2023 3 22)
    { miembros := 349, aFavor := 53, enContra := 201, abstenciones := 91 } = none := by decide
-- La moción de Vox de 2020 (período sept.-dic. 2020) bloqueaba a sus firmantes hasta el siguiente
-- período; la de 2023 es de otro período (Fuente: CE 113.4).
example : ¬ (TituloV.Mocion.Admisible { mocionRechazada (dia 2020 10 1) 350 with sesion := 5 }
    [{ mocionRechazada (dia 2020 9 29) 350 with sesion := 5 }]) := by decide
example : TituloV.Mocion.Admisible { mocionRechazada (dia 2023 2 27) 349 with sesion := 6 }
    [{ mocionRechazada (dia 2020 9 29) 350 with sesion := 5 }] := by decide
-- Un solo firmante en común basta para bloquear dentro del mismo período.
example : ¬ (TituloV.Mocion.Admisible { mocionCon (List.range 35 |>.map (· + 34)) with sesion := 5 }
    [{ mocionCon (List.range 35) with sesion := 5 }]) := by decide
example : TituloV.Mocion.Admisible { mocionCon (List.range 35 |>.map (· + 35)) with sesion := 5 }
    [{ mocionCon (List.range 35) with sesion := 5 }] := by decide

-- Investidura fallida de Sánchez en 2016 y disolución automática (RD 184/2016, de 3-V).
-- Fuente: Sinopsis art. 99 (votaciones del 2 y 4-III-2016, disolución por el 99.5) y votos
-- (350 emitidos en ambas): 130-219-1 y 131-219-0. Fuente (votos): DSCD, XI Legislatura, Pleno y Diputación Permanente,
-- núm. 3, 2-III-2016, p. 104 (https://www.congreso.es/public_oficiales/L11/CONG/DS/PL/DSCD-11-PL-3.PDF) y núm. 4, 4-III-2016,
-- p. 28 (https://www.congreso.es/public_oficiales/L11/CONG/DS/PL/DSCD-11-PL-4.PDF).
def proceso2016 : TituloIV.Proceso :=
  { primera :=
      { candidato := 1
        primera := ⟨1, .primera, dia 2016 3 2, { miembros := 350, aFavor := 130, enContra := 219, abstenciones := 1 }⟩
        segunda := [⟨1, .segunda, dia 2016 3 4, { miembros := 350, aFavor := 131, enContra := 219 }⟩] }
    disolucion := true, convocatoria := true, refrendo := true }
example : proceso2016.primera.Fallida {} := by decide
example : ¬ proceso2016.primera.ObtuvoConfianza {} := by decide
example : TituloIV.EfectoConfianza.De {} proceso2016.primera = .sucesivasPropuestas := by decide
example : proceso2016.ProcedeDisolucion {} calendarioReal (dia 2016 5 3) := by decide
example : ¬ proceso2016.ProcedeDisolucion {} calendarioReal (dia 2016 5 2) := by decide
example : proceso2016.DisolucionConforme := by decide
-- La disolución del 3-V-2016 es posible aunque la anterior fuera el 26-X-2015 (RD 977/2015, de 26-X, BOE 27-X-2015,
-- https://www.boe.es/eli/es/rd/2015/10/26/977):
-- el art. 115.3 exceptúa el 99.5.
def disolucion99_5 (anterior hoy : Dia) : TituloV.Disolucion :=
  { objeto := .cortesGenerales, causa := .porAgotamientoDelPlazo, quienPropone := .rey,
    deliberacionConsejo := false, fechaEleccionesFijada := true, refrendoPresidenteCongreso := true,
    huboAnterior := true, diasDesdeLaAnterior := hoy - anterior }
example : (disolucion99_5 (dia 2015 10 26) (dia 2016 5 3)).Posible
    (TituloV.Contexto.porAgotamiento {} proceso2016 calendarioReal (dia 2016 5 3)) 365 := by decide
-- Si el plazo de investidura no ha vencido (2-V), el art. 99.5 no autoriza todavía.
example : ¬ (disolucion99_5 (dia 2015 10 26) (dia 2016 5 2)).Posible
    (TituloV.Contexto.porAgotamiento {} proceso2016 calendarioReal (dia 2016 5 2)) 365 := by decide
-- Con la causa ordinaria del 115.1 la misma disolución a 190 días de la anterior no cabe (115.3).
def comoOrdinaria (d : TituloV.Disolucion) : TituloV.Disolucion :=
  { d with causa := .propuestaDelPresidente, quienPropone := .presidenteGobierno,
           deliberacionConsejo := true }
example : ¬ (comoOrdinaria (disolucion99_5 (dia 2015 10 26) (dia 2016 5 3))).Posible {} 365 := by
  decide

-- Disolución automática de 2019 (RD 551/2019, de 24-IX). Fuente: Sinopsis art. 99 (primera votación
-- el 23-VII-2019, segunda dos días después) y votos (346 emitidos en ambas):
-- 124-170-52 el 23-VII (DSCD, XIII Legislatura, Pleno y Diputación Permanente, núm. 3, 23-VII-2019, p. 56,
-- https://www.congreso.es/public_oficiales/L13/CONG/DS/PL/DSCD-13-PL-3.PDF) y 124-155-67 el 25-VII (núm. 5, 25-VII-2019,
-- p. 25, https://www.congreso.es/public_oficiales/L13/CONG/DS/PL/DSCD-13-PL-5.PDF). La primera votación difería de la cifra que
-- figuraba antes (155 en contra y 67 abstenciones): corregida con el Diario.
def proceso2019 : TituloIV.Proceso :=
  { primera :=
      { candidato := 1
        primera := ⟨1, .primera, dia 2019 7 23, { miembros := 350, aFavor := 124, enContra := 170, abstenciones := 52 }⟩
        segunda := [⟨1, .segunda, dia 2019 7 25, { miembros := 350, aFavor := 124, enContra := 155, abstenciones := 67 }⟩] }
    disolucion := true, convocatoria := true, refrendo := true }
example : proceso2019.ProcedeDisolucion {} calendarioReal (dia 2019 9 24) := by decide
example : ¬ proceso2019.ProcedeDisolucion {} calendarioReal (dia 2019 9 23) := by decide
-- Disuelta el 4-III-2019 (RD 129/2019, de 4-III, BOE 5-III-2019, https://www.boe.es/eli/es/rd/2019/03/04/129) y otra vez el 24-IX-2019, a 204 días: solo por el 99.5.
example : (disolucion99_5 (dia 2019 3 4) (dia 2019 9 24)).Posible
    (TituloV.Contexto.porAgotamiento {} proceso2019 calendarioReal (dia 2019 9 24)) 365 := by decide
example : ¬ (comoOrdinaria (disolucion99_5 (dia 2019 3 4) (dia 2019 9 24))).Posible {} 365 := by
  decide

-- Investidura de Rajoy en 2016. Fuente: Sinopsis art. 99: primera propuesta denegada el 31-VIII y
-- el 2-IX; segunda propuesta con confianza el 29-X-2016 (la primera votación fue 48 h antes, el
-- 27-X, por CE 99.3). Votos (a favor-en contra-abstenciones), todos de
-- DSCD, XII Legislatura, Pleno y Diputación Permanente: 170-180-0 (350 emitidos) en las tres primeras votaciones, el
-- 31-VIII-2016 (núm. 4, p. 108, https://www.congreso.es/public_oficiales/L12/CONG/DS/PL/DSCD-12-PL-4.PDF), el 2-IX-2016 (núm. 5, p. 24,
-- https://www.congreso.es/public_oficiales/L12/CONG/DS/PL/DSCD-12-PL-5.PDF) y el 27-X-2016 (núm. 13, p. 103,
-- https://www.congreso.es/public_oficiales/L12/CONG/DS/PL/DSCD-12-PL-13.PDF); y 170-111-68 (349 emitidos) el 29-X-2016 (núm. 14, p. 22,
-- https://www.congreso.es/public_oficiales/L12/CONG/DS/PL/DSCD-12-PL-14.PDF).
def propuestaRajoyOctubre2016 : TituloIV.Propuesta :=
  { candidato := 2
    primera := ⟨2, .primera, dia 2016 10 27, { miembros := 350, aFavor := 170, enContra := 180 }⟩
    segunda := [⟨2, .segunda, dia 2016 10 29,
      { miembros := 350, aFavor := 170, enContra := 111, abstenciones := 68 }⟩] }
def procesoRajoy2016 : TituloIV.Proceso :=
  { primera :=
      { candidato := 2
        primera := ⟨2, .primera, dia 2016 8 31, { miembros := 350, aFavor := 170, enContra := 180 }⟩
        segunda := [⟨2, .segunda, dia 2016 9 2, { miembros := 350, aFavor := 170, enContra := 180 }⟩] }
    sucesivas := [propuestaRajoyOctubre2016] }
example : procesoRajoy2016.primera.Fallida {} := by decide
example : propuestaRajoyOctubre2016.ObtuvoConfianza {} := by decide
example : TituloIV.EfectoConfianza.De {} propuestaRajoyOctubre2016 = .nombradoPresidente 2 := by
  decide
example : procesoRajoy2016.PropuestasSucesivas {} := by decide
-- El plazo de 99.5 corre desde el 31-VIII (hasta el 31-X): la investidura del 29-X llega a tiempo.
example : ¬ procesoRajoy2016.ProcedeDisolucion {} calendarioReal (dia 2016 11 1) := by decide
-- Contrafáctico (CE 99.5): si Rajoy no hubiera sido investido, el 1-XI procedería disolver.
example : ({ procesoRajoy2016 with sucesivas := [] } : TituloIV.Proceso).ProcedeDisolucion {}
    calendarioReal (dia 2016 11 1) := by decide
-- La segunda propuesta no puede abrirse si la primera no agotó sus dos votaciones.
example : ¬ ({ primera := { procesoRajoy2016.primera with segunda := [] },
               sucesivas := procesoRajoy2016.sucesivas } : TituloIV.Proceso).PropuestasSucesivas {} := by
  decide

-- Art. 155 en 2017. Fuente: Sinopsis art. 155 (requerimiento de 11-X-2017, aprobación del Pleno del
-- Senado el 27-X) y votos del Senado: 214 a favor, 47 en contra, 1 abstención (262 presentes y 262 votos
-- emitidos). Fuente (votos): DSSenado, XII Legislatura, Pleno, núm. 45, 27-X-2017, p. 67
-- (https://www.senado.es/legis12/publicaciones/pdf/senado/ds/DS_P_12_45.PDF); aprobada "con la requerida mayoría absoluta de
-- la Cámara", publicada en BOE-A-2017-12327 (https://www.boe.es/buscar/doc.php?id=BOE-A-2017-12327). El Diario no consigna
-- el total de miembros: `miembros := 266` es un parámetro (la mayoría absoluta, 134, no cambia el resultado: 214 la supera).
def coaccion2017 : TituloVIII.Coaccion :=
  { incumplimiento := true, atentaAlInteresGeneral := true, requerimientoAlPresidente := true,
    atendidoElRequerimiento := false,
    senado := { miembros := 266, aFavor := 214, enContra := 47, abstenciones := 1 } }
example : coaccion2017.Habilitada := by decide
example : ¬ { coaccion2017 with requerimientoAlPresidente := false }.Habilitada := by decide
example : ¬ { coaccion2017 with atendidoElRequerimiento := true }.Habilitada := by decide
-- Mayoría absoluta de 266: 134 sí y 133 no.
example : { coaccion2017 with senado := { miembros := 266, aFavor := 134, enContra := 132 } }.Habilitada := by
  decide
example : ¬ { coaccion2017 with senado := { miembros := 266, aFavor := 133, enContra := 133 } }.Habilitada := by
  decide
-- Sin incumplimiento ni atentado al interés general no hay supuesto (CE 155.1).
example : ¬ { coaccion2017 with incumplimiento := false, atentaAlInteresGeneral := false }.Habilitada := by
  decide

-- Estado de alarma de 2020. Fuente: Sinopsis art. 116 (RD 463/2020 de 14-III; seis prórrogas
-- autorizadas por el Congreso: 25-III, 9-IV, 22-IV, 6-V, 20-V y 3-VI) y CE 116.2.
def alarma2020 : TituloV.Alarma :=
  { acuerdoConsejo := true, duracion := 15, cuentaAlCongreso := true, ambitoDeterminado := true }
example : alarma2020.Conforme := by decide
-- La prórroga es un acto del Congreso con sus propios datos (CE 116.2, LO 4/1981 art. 6.2,
-- STC 183/2021 FJ 8): autorización expresa, duración y alcance/condiciones fijados por la Cámara.
example : alarma2020.Prorrogable
    { autorizacionExpresaDelCongreso := true, dias := 15,
      duracionDeterminadaPorElCongreso := true, alcanceYCondicionesDelCongreso := true } := by decide
example : ¬ alarma2020.Prorrogable
    { autorizacionExpresaDelCongreso := true, dias := 181,
      duracionDeterminadaPorElCongreso := true, alcanceYCondicionesDelCongreso := false } := by decide
example : ¬ alarma2020.Prorrogable {} := by decide
-- Sin dar cuenta al Congreso (o sin Consejo de Ministros), el decreto no es conforme.
example : ¬ TituloV.Alarma.Conforme ⟨true, 15, false, true⟩ := by decide
example : ¬ TituloV.Alarma.Conforme ⟨false, 15, true, true⟩ := by decide
-- Quién declara cada estado (CE 116.2-4) y duración máxima constitucional.
example : TituloV.Declarante .alarma = .gobierno ∧ TituloV.Declarante .excepcion = .gobierno ∧
    TituloV.Declarante .sitio = .camara .congreso := by decide
example : TituloV.DuracionMaxima .alarma = some (Plazo.dias 15) ∧
    TituloV.DuracionMaxima .excepcion = some (Plazo.dias 30) ∧ TituloV.DuracionMaxima .sitio = none := by
  decide
-- STC 148/2021 (anulación de la limitación de la libertad de circulación del RD 463/2020, art. 7):
-- la libertad de circulación (art. 19) no se suspende en estado de alarma, sí en excepción y sitio.
example : TituloI.Capitulo5.suspendibleEn .alarma { articulo := 19 } = false := by decide
example : TituloI.Capitulo5.suspendibleEn .excepcion { articulo := 19 } = true := by decide
example : TituloI.Capitulo5.suspendibleEn .sitio { articulo := 19 } = true := by decide
-- Y la sentencia declara inconstitucionalidad con efectos frente a todos (CE 164.1).
example : TituloIX.TieneEfectosFrenteATodos .declaraInconstitucionalidad := by decide
-- CE 116.5: bajo alarma no se disuelve el Congreso ni las Cortes; el Senado solo, sí.
def disolucionDe (o : TituloV.ObjetoDisolucion) : TituloV.Disolucion :=
  { objeto := o, quienPropone := .presidenteGobierno, deliberacionConsejo := true,
    fechaEleccionesFijada := true }
example : ¬ (disolucionDe .congreso).PermitidaPorEstado { estado := some .alarma } := by decide
example : ¬ (disolucionDe .cortesGenerales).PermitidaPorEstado { estado := some .alarma } := by decide
example : (disolucionDe .senado).PermitidaPorEstado { estado := some .alarma } := by decide
example : (disolucionDe .congreso).PermitidaPorEstado {} := by decide
-- CE 115.2: con una moción de censura en trámite no cabe proponer la disolución.
example : ¬ (disolucionDe .congreso).PermitidaPorCensura true := by decide
-- CE 116.5: la Diputación Permanente solo asume las competencias con el Congreso disuelto (o
-- expirado) y una situación excepcional.
example : TituloV.titularCompetencias true false true = .diputacionPermanente := by decide
example : TituloV.titularCompetencias false true true = .diputacionPermanente := by decide
example : TituloV.titularCompetencias true false false = .elCongreso := by decide
example : TituloV.titularCompetencias false false true = .elCongreso := by decide

-- Cuestión de confianza (CE 112) y negativa (114.1).
def confianzaCon (a c : Nat) : TituloV.CuestionDeConfianza :=
  { quienPlantea := .presidenteGobierno, deliberacionConsejo := true, camara := .congreso,
    votacion := { miembros := 350, aFavor := a, enContra := c } }
example : ¬ (confianzaCon 175 175).Otorgada := by decide
-- 176 a favor y 174 en contra: los 350 diputados. Con 176 y 175 la votación tendría 351 votos sobre
-- 350 miembros, sería incoherente y no alcanzaría ninguna mayoría.
example : (confianzaCon 176 174).Otorgada := by decide
example : (confianzaCon 160 100).Otorgada := by decide

/-! ## E. Hacienda, reparto de competencias y otros supuestos -/

-- Fuente: CE 135.3: los créditos de la deuda se entienden siempre incluidos en el estado de gastos y su
-- pago goza de prioridad absoluta; no se enmiendan mientras se ajusten a la ley de emisión.
example : TituloVII.GozaDePrioridadAbsoluta .deudaPublica := by decide
example : ¬ TituloVII.GozaDePrioridadAbsoluta .cualquierOtroGasto := by decide
example : TituloVII.incluyeElCreditoDeLaDeuda [.otrosGastos, .interesesYCapitalDeDeuda] := by decide
example : ¬ TituloVII.incluyeElCreditoDeLaDeuda [.otrosGastos] := by decide
example : ¬ TituloVII.Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, true⟩ := by decide
example : TituloVII.Credito.AdmiteEnmienda ⟨.interesesYCapitalDeDeuda, false⟩ := by decide
example : TituloVII.Credito.AdmiteEnmienda ⟨.otrosGastos, true⟩ := by decide
-- Fuente: CE 135.3: el Estado y las Comunidades necesitan ley para emitir deuda; una Entidad Local, no
-- según este apartado.
example : ¬ TituloVII.EmisionDeDeuda.Autorizada ⟨.estado, false⟩ := by decide
example : ¬ TituloVII.EmisionDeDeuda.Autorizada ⟨.comunidadAutonoma, false⟩ := by decide
example : TituloVII.EmisionDeDeuda.Autorizada ⟨.estado, true⟩ := by decide
example : TituloVII.EmisionDeDeuda.Autorizada ⟨.entidadLocal, false⟩ := by decide
-- Fuente: CE 135.4: absoluta del Congreso (176 de 350) y causa de las del precepto. Con la lectura
-- adoptada, las condiciones se exigen solo a la emergencia extraordinaria: la catástrofe natural
-- autoriza aunque no escape al control del Estado, y la emergencia no si no escapa.
example : (TituloVII.catastrofeApreciada 176).Autorizada {} := by decide
example : ¬ (TituloVII.catastrofeApreciada 175).Autorizada {} := by decide
example : ¬ TituloVII.superacionSinCausa.Autorizada {} := by decide
example : TituloVII.superacionBajoControl.Autorizada {} := by decide
example : ¬ TituloVII.superacionBajoControl.Autorizada
    { condicionesDel1354ParaTodasLasCausas := true } := by decide
example : ¬ TituloVII.emergenciaBajoControl.Autorizada {} := by decide
example : ¬ TituloVII.apreciacionIncoherente.Autorizada {} := by decide
-- Fuente: CE 135.2 y Sinopsis art. 135 (LO 2/2012: 0,4 % del PIB = 4 décimas, sin margen europeo).
def deficit (d : Nat) : TituloVII.SituacionPresupuestaria :=
  { deficitEstructural := d, margenDeLaLeyOrganica := 4 }
example : (deficit 4).Conforme := by decide
example : ¬ (deficit 5).Conforme := by decide
example : ¬ { deficit 3 with margenDeLaUnionEuropea := some 2 }.Conforme := by decide
-- Fuente: CE 135.2: la Seguridad Social no tiene límite cifrado.
example : { deficit 50 with administracion := .seguridadSocial }.Conforme := by decide
-- Fuente: CE 134.7: la Ley de Presupuestos no crea tributos; solo los modifica si lo prevé la ley.
example : ¬ TituloVII.LeyDePresupuestos.Conforme ⟨true, false, false⟩ := by decide
example : ¬ TituloVII.LeyDePresupuestos.Conforme ⟨false, true, false⟩ := by decide
example : TituloVII.LeyDePresupuestos.Conforme ⟨false, true, true⟩ := by decide
-- Fuente: CE 134.2: los presupuestos son anuales; un año o doce meses, no dos años.
example : Plazo.EsAnual (Plazo.anios 1) := by decide
example : Plazo.EsAnual (Plazo.meses 12) := by decide
example : ¬ Plazo.EsAnual (Plazo.anios 2) := by decide
example : ¬ Plazo.EsAnual (Plazo.meses 11) := by decide
-- Fuente: CE 134.4: sin aprobación antes del primer día del ejercicio, se prorrogan los anteriores.
example : TituloVII.vigencia false = .prorrogadosLosAnteriores := by decide
example : TituloVII.vigencia true = .nuevos := by decide
-- Fuente: CE 134.6: toda enmienda que aumente créditos o reduzca ingresos exige conformidad del Gobierno.
example : ¬ TituloVII.Iniciativa.Tramitable { clase := .enmienda, aumentaCreditos := true } := by decide
example : TituloVII.Iniciativa.Tramitable
    { clase := .enmienda, aumentaCreditos := true, conformidadDelGobierno := true } := by decide
example : ¬ TituloVII.Iniciativa.Tramitable { clase := .proposicionDeLey, disminuyeIngresos := true } := by decide
example : TituloVII.Iniciativa.Tramitable { clase := .proyectoDeLey, aumentaCreditos := true } := by decide
-- Fuente: CE 133.1 y 133.3 y Sinopsis art. 133: la reserva tributaria es relativa; el reglamento y la
-- ley autonómica no bastan para los tributos del Estado.
example : TituloVII.PotestadOriginaria .estado .leyOrdinaria false := by decide
example : TituloVII.PotestadOriginaria .estado .decretoLey true := by decide
example : ¬ TituloVII.PotestadOriginaria .estado .decretoLey false := by decide
example : ¬ TituloVII.PotestadOriginaria .estado .reglamento true := by decide
example : ¬ TituloVII.PotestadOriginaria .comunidadAutonoma .leyOrdinaria true := by decide
example : ¬ TituloVII.BeneficioFiscal.Valido
    { afectaATributosDelEstado := true, establecidoPor := .leyAutonomica } := by decide

-- Reparto de competencias (CE 148.1, 149.1 y 149.3). Fuente: texto de los arts. 148.1.5.ª y 149.1.21.ª
-- (carreteras cuyo itinerario transcurre íntegramente en la Comunidad), 149.1.16.ª y 149.3.
example : TituloVIII.exclusivaDeLaComunidad TituloVIII.carreteraDeLaComunidad = true := by decide
example : TituloVIII.prevaleceLaNormaEstatal TituloVIII.carreteraDeLaComunidad = false := by decide
example : TituloVIII.titular TituloVIII.carreteraDeLaComunidad .legislacion = .comunidad := by decide
example : TituloVIII.exclusivaDeLaComunidad TituloVIII.carreteraInterautonomica = false := by decide
example : TituloVIII.prevaleceLaNormaEstatal TituloVIII.carreteraInterautonomica = true := by decide
-- Si el Estatuto no la asume, la competencia es del Estado por la cláusula residual (CE 149.3).
example : TituloVIII.titular ⟨.del148 .ferrocarrilesYCable, false, false⟩ .legislacion = .estado := by decide
-- Bases de la sanidad (149.1.16.ª): bases del Estado, desarrollo y ejecución de la Comunidad que las
-- asume; sanidad exterior: del Estado entera.
def basesSanidad (asumida : Bool) : TituloVIII.Reparto :=
  ⟨.del149 .basesYCoordinacionDeLaSanidad, asumida, false⟩
def sanidadExterior (asumida : Bool) : TituloVIII.Reparto := ⟨.del149 .sanidadExterior, asumida, false⟩
example : TituloVIII.titular (basesSanidad true) .bases = .estado := by decide
example : TituloVIII.titular (basesSanidad true) .desarrollo = .comunidad := by decide
example : TituloVIII.titular (basesSanidad true) .ejecucion = .comunidad := by decide
example : TituloVIII.titular (basesSanidad false) .desarrollo = .estado := by decide
example : TituloVIII.titular (sanidadExterior true) .desarrollo = .estado := by decide
example : TituloVIII.titular (sanidadExterior true) .ejecucion = .estado := by decide
example : TituloVIII.titular (sanidadExterior true) .legislacion = .estado := by decide
-- Ni siquiera las bases son exclusivas de la Comunidad (CE 149.3: prevalece la norma estatal).
example : TituloVIII.prevaleceLaNormaEstatal (basesSanidad true) = true := by decide
-- Defensa: del Estado aunque el Estatuto «asuma» algo.
example : TituloVIII.titular ⟨.del149 .defensa, true, false⟩ .ejecucion = .estado := by decide
-- Legislación laboral: legislación del Estado, ejecución de la Comunidad (CE 149.1.7.ª).
example : TituloVIII.titular ⟨.del149 .legislacionLaboral, true, false⟩ .legislacion = .estado := by decide
example : TituloVIII.titular ⟨.del149 .legislacionLaboral, true, false⟩ .ejecucion = .comunidad := by decide
-- Turismo (CE 148.1.18.ª, sin título estatal): exclusiva de la Comunidad que lo asume.
example : TituloVIII.exclusivaDeLaComunidad ⟨.del148 .turismo, true, false⟩ = true := by decide
-- Una materia no enumerada que el Estatuto no asume es del Estado (CE 149.3, último inciso).
example : TituloVIII.titular ⟨.noEnumerada, false, false⟩ .legislacion = .estado := by decide
example : TituloVIII.titular ⟨.noEnumerada, true, false⟩ .legislacion = .comunidad := by decide
-- Supletoriedad (CE 149.3), rama competencial —*dictar* derecho supletorio—: el Estado no puede dictar
-- normas supletorias en la materia de exclusiva competencia autonómica, porque la cláusula no le da
-- título (SSTC 118/1996 y 61/1997); con la lectura literal, sí.
example : TituloVIII.estadoPuedeDictarDerechoSupletorio {} ⟨.del148 .turismo, true, false⟩ = false :=
  by decide
example : TituloVIII.estadoPuedeDictarDerechoSupletorio { supletoriedadSinExcepciones := true }
    ⟨.del148 .turismo, true, false⟩ = true := by decide
-- Rama aplicativa: el derecho estatal preexistente y válido (CC, LEC, LRJSP) se aplica como cláusula
-- de cierre incluso en la materia de exclusiva competencia autonómica (STC 147/1991, FJ 7).
example : TituloVIII.derechoEstatalSupletorio ⟨.del148 .turismo, true, false⟩ = true := by decide
-- Estatutos: reforma por ley orgánica (CE 147.3).
example : TituloVIII.ReformaEstatuto.Valida ⟨true, true, .leyOrganica⟩ := by decide
example : ¬ TituloVIII.ReformaEstatuto.Valida ⟨true, true, .leyOrdinaria⟩ := by decide
-- Federación de Comunidades: nunca (CE 145.1).
example : ¬ TituloVIII.OrganizacionTerritorial.Admisible ⟨true⟩ := by decide
-- Convenios entre Comunidades (CE 145.2).
example : ¬ TituloVIII.Convenio.NecesitaAutorizacionDeLasCortes ⟨.convenio, true, false⟩ := by decide
example : TituloVIII.Convenio.NecesitaAutorizacionDeLasCortes ⟨.acuerdoDeCooperacion, true, false⟩ := by decide
-- Ley marco, transferencia (CE 150.1 y 150.2).
example : ¬ TituloVIII.Transferencia.Valida ⟨true, true, .leyOrdinaria, true, true⟩ := by decide
example : TituloVIII.Transferencia.Valida ⟨true, true, .leyOrganica, true, true⟩ := by decide
-- Las Cortes, mediante ley orgánica y por interés nacional (CE 144).
example : ¬ TituloVIII.LeyDel144.Conforme { interesNacional := false } := by decide
example : TituloVIII.LeyDel144.Conforme { interesNacional := true } := by decide
-- Control de las Comunidades (CE 153).
example : TituloVIII.controla .disposicionesConFuerzaDeLey .tribunalConstitucional := by decide
example : ¬ TituloVIII.controla .disposicionesConFuerzaDeLey .gobierno := by decide
example : ¬ TituloVIII.ControlDelGobierno.Valido ⟨.funcionesDelegadas, false⟩ := by decide
-- Hacienda autonómica (CE 157.2).
example : TituloVIII.MedidaTributaria.Prohibida ⟨true, false⟩ := by decide
example : ¬ TituloVIII.MedidaTributaria.Prohibida ⟨false, false⟩ := by decide

-- Poder Judicial y Gobierno: umbrales y reglas de texto.
-- Fuente: CE 117.2, 117.6, 118, 120.3, 121, 122.3, 123.2, 124.4, 127.1.
example : ¬ TituloVI.MedidaJudicial.Admisible ⟨.traslado, true, false⟩ := by decide
example : TituloVI.TribunalProhibido .excepcion := by decide
example : ¬ TituloVI.TribunalProhibido .militar := by decide
example : TituloVI.DebeCumplirse { firme := true } := by decide
example : ¬ TituloVI.Sentencia.Valida { motivada := true, publica := false } := by decide
example : TituloVI.Dano.derechoAIndemnizacion { funcionamientoAnormal := true } := by decide
example : TituloVI.NombramientoPresidenteTS.Valido ⟨.consejoGeneralPoderJudicial, .rey⟩ := by decide
example : ¬ TituloVI.NombramientoPresidenteTS.Valido ⟨.gobierno, .rey⟩ := by decide
example : TituloVI.NombramientoFiscalGeneral.Valido ⟨.gobierno, true, .rey⟩ := by decide
example : ¬ TituloVI.NombramientoFiscalGeneral.Valido ⟨.gobierno, false, .rey⟩ := by decide
example : TituloVI.Situacion.Prohibida { perteneceAPartidoPolitico := true } := by decide
example : ¬ TituloVI.Situacion.Prohibida { asociacionProfesional := true } := by decide
example : ¬ TituloVI.Situacion.Prohibida { perteneceAPartidoPolitico := true, enActivo := false } := by decide
-- Fuente: CE 124.3 y Sinopsis art. 124: la ley estatal; ni el reglamento ni la ley autonómica.
example : TituloVI.RegulaEstatutoFiscal {} .leyOrdinaria := by decide
example : ¬ TituloVI.RegulaEstatutoFiscal {} .reglamento := by decide
example : ¬ TituloVI.RegulaEstatutoFiscal {} .leyAutonomica := by decide
-- Fuente: CE 98.1/98.3/98.4/100/101/102/107.
example : ¬ TituloIV.Composicion.Valida ⟨true, 2, 0, 0⟩ false := by decide
example : TituloIV.Composicion.Valida ⟨true, 0, 1, 0⟩ false := by decide
example : ¬ TituloIV.Composicion.Valida ⟨true, 0, 1, 2⟩ false := by decide
example : ¬ TituloIV.ActividadAdicional.Compatible .actividadProfesional := by decide
example : TituloIV.ActividadAdicional.Compatible .mandatoParlamentario := by decide
example : ¬ TituloIV.ReservaEstatutoMiembros .reglamento := by decide
example : TituloIV.ReservaEstatutoMiembros .leyOrdinaria := by decide
example : ¬ TituloIV.Suceso.Cesa .disolucionDeLasCamaras := by decide
example : TituloIV.Suceso.Cesa .eleccionesGenerales := by decide
-- Fuente: CE 102.3 y STC 137/2025, FJ 10.2: la gracia no alcanza a ningún supuesto «del presente
-- artículo». Con la lectura adoptada, tampoco a los demás delitos en el ejercicio de las funciones;
-- con la estricta, sí.
example : ¬ TituloIV.AdmiteGracia {} .traicionOSeguridadDelEstado := by decide
example : ¬ TituloIV.AdmiteGracia {} .otroDelitoEnElEjercicioDeFunciones := by decide
example : TituloIV.AdmiteGracia { laGraciaSeExcluyeEnTodoElArticulo := false }
    .otroDelitoEnElEjercicioDeFunciones := by decide
example : TituloIV.ReservaFuerzasSeguridad .leyOrganica := by decide
example : ¬ TituloIV.ReservaFuerzasSeguridad .leyOrdinaria := by decide
example : ¬ TituloIV.RequierePropuestaDelPresidente .presidente .nombramiento := by decide
example : TituloIV.RequierePropuestaDelPresidente .vicepresidente .separacion := by decide

/-! ## F. Propiedades generales -/

-- Ningún plazo se cumple antes de empezar.
theorem dentroDeDias_no_antes (a d n : Nat) (h : d < a) : ¬ DentroDeDias a d n := by
  intro h1
  have h2 : a ≤ d := h1.1
  omega
theorem alMenosDias_no_antes (a d n : Nat) (hn : 0 < n) (h : d ≤ a) : ¬ AlMenosDias a d n := by
  intro h1
  have h2 : a + n ≤ d := h1
  omega
theorem dentroDeHabiles_no_antes (cal : Calendario) (a d n : Nat) (h : d ≤ a) :
    ¬ cal.DentroDeHabiles a d n := by
  intro h1
  have h2 : a < d := h1.1
  omega
theorem dentroDeMeses_no_antes (cal : Calendario) (a d m : Nat) (h : d < a) :
    ¬ cal.DentroDeMeses a d m := by
  intro h1
  have h2 : a ≤ d := h1.1
  omega
-- Contar días hábiles nunca da más que restar fechas.
theorem habilesEntre_le (cal : Calendario) (a b : Dia) : cal.habilesEntre a b ≤ b - a := by
  unfold Calendario.habilesEntre
  have := List.length_filter_le (fun i => cal.habil (a + 1 + i)) (List.range (b - a))
  simpa using this
theorem transcurridosHabiles_no_antes (cal : Calendario) (a d n : Nat) (hn : 0 < n) (h : d ≤ a) :
    ¬ cal.TranscurridosHabiles a d n := by
  intro h1
  have h3 := habilesEntre_le cal a d
  have h4 : n ≤ cal.habilesEntre a d := h1
  have : d - a = 0 := by omega
  omega
-- Un plazo de días hábiles es más largo que el de días naturales: lo que cabe en días naturales cabe
-- en hábiles, y lo que transcurre en hábiles ha transcurrido en naturales.
theorem naturales_dentro_implica_habiles (cal : Calendario) (a d n : Nat) (h : DentroDeDias a d n)
    (hlt : a < d) (hh : cal.habil d = true) : cal.DentroDeHabiles a d n := by
  have h2 : d ≤ a + n := h.2
  have := habilesEntre_le cal a d
  exact ⟨hlt, by omega, Or.inl hh⟩
theorem habiles_transcurridos_implica_naturales (cal : Calendario) (a d n : Nat) (hn : 0 < n)
    (h : cal.TranscurridosHabiles a d n) : AlMenosDias a d n := by
  have h3 := habilesEntre_le cal a d
  have h4 : n ≤ cal.habilesEntre a d := h
  show a + n ≤ d
  omega
-- Dos mayorías absolutas contrarias no pueden darse a la vez en una votación coherente.
theorem no_hay_dos_absolutas (v : Votacion) (hc : v.Coherente)
    (h1 : Mayoria.absoluta.Alcanza v)
    (h2 : Mayoria.absoluta.Alcanza { v with aFavor := v.enContra }) : False := by
  simp only [Votacion.Coherente, Mayoria.Alcanza] at *
  omega
-- Una moción rechazada nunca cambia al Presidente: ni nombramiento ni efectos de la censura.
-- La votación ha de ser coherente para que se cuente: sin eso no hay desenlace que sacar.
theorem mocion_rechazada_no_cambia_el_presidente (cal : Calendario) (primera m : TituloV.Mocion)
    (rechazadas : List TituloV.Mocion) (dia : Dia) (votos : Votacion)
    (h : ¬ Mayoria.absoluta.Alcanza votos) :
    TituloV.nombramientoTrasVotar cal primera rechazadas m dia votos = none ∧
      TituloV.efectoTrasVotar cal primera rechazadas m dia votos = none := by
  unfold TituloV.nombramientoTrasVotar TituloV.efectoTrasVotar TituloV.transicion
  by_cases hc : m.BienPropuesta ∧ m.Admisible rechazadas ∧ TituloV.votacionProcede cal primera dia ∧
      votos.Coherente
  · simp [hc, h, TituloV.nombramientoPorCensura, TituloV.EfectoCensura.De]
  · simp [hc]
-- Y solo hay nombramiento si la moción estaba bien propuesta, era admisible —sus firmantes no
-- firmaron otra rechazada en el mismo período—, había transcurrido el plazo, la votación era coherente
-- y se alcanzó la absoluta.
theorem nombramiento_exige_todo (cal : Calendario) (primera m : TituloV.Mocion)
    (rechazadas : List TituloV.Mocion) (dia : Dia)
    (votos : Votacion) (n : TituloV.Nombramiento)
    (h : TituloV.nombramientoTrasVotar cal primera rechazadas m dia votos = some n) :
    m.BienPropuesta ∧ TituloV.votacionProcede cal primera dia ∧ Mayoria.absoluta.Alcanza votos := by
  unfold TituloV.nombramientoTrasVotar TituloV.transicion at h
  by_cases hc : m.BienPropuesta ∧ m.Admisible rechazadas ∧ TituloV.votacionProcede cal primera dia ∧
      votos.Coherente
  · by_cases ha : Mayoria.absoluta.Alcanza votos
    · exact ⟨hc.1, hc.2.2.1, ha⟩
    · simp [hc, ha, TituloV.nombramientoPorCensura] at h
  · simp [hc] at h
-- Con 99.5 y 115.3: una disolución ordinaria no es posible dentro del año.
theorem disolucion_ordinaria_no_dentro_del_ano (d : TituloV.Disolucion) (dpa : Nat)
    (hc : d.causa = .propuestaDelPresidente) (ha : d.huboAnterior = true)
    (hd : d.diasDesdeLaAnterior < dpa) : ¬ d.PermitidaPorPlazo dpa := by
  unfold TituloV.Disolucion.PermitidaPorPlazo
  intro h
  rcases h with h | h | h
  · rw [hc] at h; exact TituloV.CausaDisolucion.noConfusion h
  · rw [ha] at h; exact Bool.noConfusion h
  · omega
-- Bajo un estado del art. 116 no se disuelve el Congreso (ni las Cortes).
theorem sin_disolver_el_congreso_bajo_estado (d : TituloV.Disolucion) (c : Coyuntura)
    (hs : d.objeto ≠ .senado) (he : c.estado ≠ none) : ¬ d.PermitidaPorEstado c := by
  unfold TituloV.Disolucion.PermitidaPorEstado
  intro h
  rcases h with h | h
  · exact hs h
  · exact he h
-- La excepción con su prórroga dura como mucho sesenta días.
theorem excepcion_con_prorroga_a_lo_sumo_60 (e : TituloV.Excepcion) (p : TituloV.ProrrogaExcepcion)
    (h : e.Prorrogable p) : e.duracionConProrroga p ≤ 60 := by
  obtain ⟨⟨_, _, _, _, h1⟩, ⟨_, _, _, _, _, h2⟩⟩ := h
  unfold TituloV.Excepcion.duracionConProrroga
  omega
-- Una superación de los límites autorizada exige votación coherente y mayoría absoluta.
theorem superacion_exige_absoluta (c : TituloVII.Criterios) (s : TituloVII.SuperacionDeLimites)
    (h : s.Autorizada c) :
    Mayoria.absoluta.Alcanza s.apreciacionDelCongreso ∧ s.apreciacionDelCongreso.Coherente :=
  ⟨h.2.2.1, h.2.2.2⟩
-- Cada tercio del Tribunal Constitucional son cuatro miembros: tres tandas hacen los doce.
theorem tres_tandas_son_los_doce : 3 * TituloIX.miembrosPorRenovacion = TituloIX.miembros := by decide
-- Lo asumido por una Comunidad sin título estatal es de la Comunidad en todas las funciones.
theorem exclusiva_de_la_comunidad_todas_las_funciones (r : TituloVIII.Reparto)
    (h : TituloVIII.exclusivaDeLaComunidad r = true) (f : TituloVIII.Funcion) :
    TituloVIII.titular r f = .comunidad := by
  unfold TituloVIII.exclusivaDeLaComunidad at h
  simp only [Bool.and_eq_true, Option.isNone_iff_eq_none] at h
  obtain ⟨h1, h2⟩ := h
  unfold TituloVIII.titular
  rw [h1]
  simp [h2]
-- Y entonces no prevalece la norma estatal.
theorem exclusiva_no_prevalece (r : TituloVIII.Reparto) (h : TituloVIII.exclusivaDeLaComunidad r = true) :
    TituloVIII.prevaleceLaNormaEstatal r = false := by
  unfold TituloVIII.prevaleceLaNormaEstatal; rw [h]; rfl
-- Ninguna materia del art. 149.1 es exclusiva de la Comunidad.
theorem del149_nunca_exclusiva_de_la_comunidad (m : TituloVIII.Materia149) (a b : Bool) :
    TituloVIII.exclusivaDeLaComunidad ⟨.del149 m, a, b⟩ = false := by
  cases m <;> simp [TituloVIII.exclusivaDeLaComunidad, TituloVIII.alcanceDelEstado]

end LeyEspanola.Pruebas.AdversarialesB
