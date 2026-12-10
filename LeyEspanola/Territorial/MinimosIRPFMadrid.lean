import LeyEspanola.Territorial.IRPFAutonomico

/-!
# IRPF: mínimos propios de la Comunidad de Madrid por ascendientes (art. 2 ter) y por discapacidad
(art. 2 quáter)

`LeyEspanola.Territorial.IRPFAutonomico` formaliza la capa paramétrica del gravamen autonómico del IRPF
y, para Madrid, la escala del art. 1 y los cuatro mínimos que el art. 46.1.a) de la Ley 22/2009 deja
mover a la comunidad en `parametrosMadrid`. Este módulo fija en una parametrización propia,
`parametrosMadrid2025`, los importes que los arts. 2 ter y 2 quáter del texto refundido madrileño tienen
vigentes en el ejercicio 2025 —los de la redacción de la Ley 13/2023, de 15 de diciembre—, comprueba cada
cuantía contra el texto y mide su entrada en el mínimo personal y familiar autonómico del art. 74.1.2.º
de la LIRPF.

Citas que se abrevian en los docstrings ([LIRPF] y [Ley22/2009] son las del repositorio):

* [Madrid] Decreto Legislativo 1/2010, de 21 de octubre, del Consejo de Gobierno, por el que se aprueba
  el Texto Refundido de las Disposiciones Legales de la Comunidad de Madrid en materia de tributos
  cedidos por el Estado (`BOCM-m-2010-90068`), en el texto consolidado de la API de legislación
  consolidada del BOE.
* [Madrid 2] art. 2, mínimo del contribuyente, en la redacción del art. único.2 de la Ley 13/2023
  (`BOE-A-2024-5610`), aplicable a los períodos impositivos iniciados desde el 1 de enero de 2023:
  5.956,65 € anuales, 1.234,26 € más desde los 65 años y otros 1.502,58 € desde los 75.
* [Madrid 2 bis] art. 2 bis, mínimo por descendientes, en la redacción del art. único.3 de la
  Ley 13/2023: 2.575,85 €, 2.897,83 €, 4.400 € y 4.950 € por el primero a cuarto y siguientes, con
  3.005,16 € más por menor de tres años.
* [Madrid 2 ter] art. 2 ter, mínimo por ascendientes, en la redacción del art. único.4 de la
  Ley 13/2023: 1.234,26 € anuales por ascendiente y 1.502,58 € más cuando el ascendiente sea mayor de
  75 años.
* [Madrid 2 quater] art. 2 quáter, mínimo por discapacidad, en la redacción del art. único.5 de la
  Ley 13/2023: 3.219,81 € por el contribuyente que sea persona con discapacidad y 9.659,44 € si acredita
  un grado igual o superior al 65 por ciento, 3.219,81 € más en concepto de gastos de asistencia, y las
  mismas cuantías por cada ascendiente o descendiente con discapacidad. El BOE escribe el precepto «2
  quater», sin tilde, y así se cita en este módulo; `LeyEspanola.Territorial.IRPFAutonomico` lo cita
  para el mismo artículo como [Madrid 2 quáter].
* [Ley22/2009 46.1.a)] art. 46.1.a) de la Ley 22/2009, de 18 de diciembre (`BOE-A-2009-20375`), que deja
  a la comunidad mover las cuantías de los cuatro mínimos, y art. 46.2.e), que le veda cambiar los
  conceptos, las situaciones personales y familiares y las normas de aplicación del art. 61 de la LIRPF.

Formalizado:

* `parametrosMadrid2025`, la parametrización madrileña del ejercicio 2025 como extensión de
  `parametrosMadrid` con las ocho cuantías de los dos preceptos —las dos del art. 2 ter y las seis del
  art. 2 quáter— y la comprobación de que la extensión no cambia ningún otro campo;
* el mínimo por ascendientes del art. 2 ter con sus dos cuantías ([LIRPF 59]): una madre de 80 años a
  cargo suma 2.736,84 €, dos ascendientes de 70 y de 80 suman 3.971,10 € y el de 75 años justos no suma
  el incremento;
* el mínimo por discapacidad del art. 2 quáter ([LIRPF 60]): 3.219,81 € con el grado del 40 por ciento,
  12.879,25 € con el del 70 —los 9.659,44 € de la letra a) más los 3.219,81 € de la letra b)— y
  6.439,62 € con el 40 por ciento y ayuda de terceras personas;
* el mínimo por discapacidad de cada ascendiente o descendiente (`FamiliarConDiscapacidad`), con las
  mismas cuantías que las del contribuyente, sin que la edad altere el importe, y su coincidencia con
  `minimoPorDiscapacidadAutonomico` contado como el art. 61 de la LIRPF obliga a declararlo;
* el efecto en el mínimo personal y familiar autonómico: sin cargas sigue en 5.956,65 €, los
  descendientes del art. 2 bis no cambian y un hijo menor de tres años con una madre de 80 años a cargo
  lleva el mínimo a 14.274,50 €, 2.736,84 € más que el mismo mínimo sin la ascendiente.

Interpretación: el incremento del art. 2 ter b) se suma por cada ascendiente mayor de 75 años y no una
sola vez por unidad familiar.
Caso: dos ascendientes, de 80 y de 82 años, suman 1.234,26 € más 1.502,58 € por cada uno, 5.473,68 €; con
un solo incremento sumarían 3.971,10 €.
Fuente: la letra b) aumenta «el mínimo a que se refiere la letra anterior», que es una cuantía por
ascendiente, igual que el art. 59.2 de la LIRPF (`BOE-A-2006-20764`); el Manual práctico de Renta 2025 de
la AEAT, «Mínimo por ascendientes», lo dice del precepto estatal sin ambigüedad —«1.400 euros anuales
adicionales, por cada ascendiente de edad superior a 75 años»—
(https://sede.agenciatributaria.gob.es/Sede/ayuda/manuales-videos-folletos/manuales-practicos/irpf-2025/c14-adecuacion-impuesto-circunstancias-personales/minimo-ascendientes.html).

Interpretación: el contribuyente que acredita un grado igual o superior al 65 por ciento suma además los
3.219,81 € en concepto de gastos de asistencia, porque la letra b) del art. 2 quáter los reconoce también
«o un grado de discapacidad igual o superior al 65 por ciento»; los 9.659,44 € de la letra a) son la
cuantía del mínimo, no su total.
Caso: un contribuyente con el 70 por ciento tiene un mínimo por discapacidad de 12.879,25 € y no de
9.659,44 €.
Fuente: [Madrid 2 quater] letras a) y b), y `Minimos.Discapacidad.gastosDeAsistencia` de
`LeyEspanola.IRPF.Minimos`, que aplica la misma regla al mínimo estatal del art. 60.1 de la LIRPF
(`BOE-A-2006-20764`).

Simplificaciones:

* Los requisitos de quién genera derecho a los mínimos —los ascendientes del art. 59.1 de la LIRPF y los
  parientes con discapacidad del art. 60.2, que la letra c) del art. 2 quáter exige que generen derecho a
  los mínimos de los arts. 58 y 59— no se rehacen aquí: los fija el art. 61 de la LIRPF, los veda a la
  comunidad el art. 46.2.e) de la Ley 22/2009 y los formaliza `LeyEspanola.IRPF.Minimos`. Las funciones
  reciben ya contados los ascendientes, los que superan los 75 años y los familiares con discapacidad.
  Caso: un ascendiente con 9.000 € de rentas no genera mínimo por ascendientes y este módulo no puede
  sumarlo, porque `minimoPorAscendientesAutonomico` recibe el número de los que sí lo generan.
  Fuente: LIRPF arts. 58, 59, 60 y 61 (`BOE-A-2006-20764`); Ley 22/2009, art. 46.2.e)
  (`BOE-A-2009-20375`).
* La frontera de los 75 años del art. 2 ter b) no es un parámetro de este módulo: entra con
  `ascendientesMayoresDe75`, la regla del gravamen estatal, porque el art. 46.2.e) de la Ley 22/2009 veda
  a la comunidad cambiar las normas de aplicación del mínimo.
  Caso: el ascendiente de 75 años justos se queda en 1.234,26 € y el de 76 suma 2.736,84 €.
  Fuente: LIRPF arts. 59.2 y 61 norma 3.ª (`BOE-A-2006-20764`); Ley 22/2009, art. 46.2.e)
  (`BOE-A-2009-20375`).

Ningún apartado de los arts. 2 ter y 2 quáter —letras a) y b) del primero; a), b), c) y d) del segundo—
queda sin formalizar.
-/

namespace LeyEspanola.Territorial.MinimosIRPFMadrid

open LeyEspanola.IRPF
open LeyEspanola.Territorial.IRPFAutonomico

/-! ## La parametrización madrileña del ejercicio 2025 -/

/-- [Madrid 2 ter] [Madrid 2 quater] Parámetros de la Comunidad de Madrid para el ejercicio 2025 con los
mínimos propios de los arts. 2 ter y 2 quáter del texto refundido, escritos como extensión de
`parametrosMadrid` para que el resto de la parametrización —escala del art. 1, mínimo del contribuyente y
mínimos por descendientes del art. 2 bis, deducción por nacimiento o adopción del art. 4— sea la misma:

* mínimo por ascendientes de 1.234,26 € por ascendiente (art. 2 ter a) y 1.502,58 € más por cada uno que
  sea mayor de 75 años (art. 2 ter b);
* mínimo por discapacidad del contribuyente de 3.219,81 € y de 9.659,44 € si acredita un grado igual o
  superior al 65 por ciento (art. 2 quáter a), más 3.219,81 € en concepto de gastos de asistencia cuando
  acredite necesitar ayuda de terceras personas, movilidad reducida o el grado del 65 por ciento
  (art. 2 quáter b);
* las mismas cuantías por cada ascendiente o descendiente con discapacidad que genere derecho a los
  mínimos de los arts. 58 y 59 de la LIRPF, cualquiera que sea su edad —3.219,81 €, 9.659,44 € con el
  grado del 65 por ciento y 3.219,81 € más por gastos de asistencia— (art. 2 quáter c) y d).

[LIRPF 59] [LIRPF 60] La comunidad sustituye las cuantías de los arts. 59 y 60 de la LIRPF, no sus
conceptos: qué ascendiente genera derecho, cuándo se acredita la discapacidad y cuándo proceden los gastos
de asistencia siguen siendo los del art. 61 de la LIRPF ([Ley22/2009 46.2.e)]). -/
def parametrosMadrid2025 : ParametrosIRPFAutonomico :=
  { parametrosMadrid with
    minimoPorAscendientes := eurosConCentimos 1234 26
    incrementoAscendienteMayorDe75 := eurosConCentimos 1502 58
    minimoDiscapacidadContribuyente := eurosConCentimos 3219 81
    minimoDiscapacidadContribuyente65 := eurosConCentimos 9659 44
    incrementoGastosDeAsistencia := eurosConCentimos 3219 81
    incrementoGastosDeAsistenciaFamiliar := eurosConCentimos 3219 81
    minimoDiscapacidadFamiliar := eurosConCentimos 3219 81
    minimoDiscapacidadFamiliar65 := eurosConCentimos 9659 44 }

/-- [Madrid 2 ter] [Madrid 2 quater] La extensión no cambia nada: `parametrosMadrid` ya traía los ocho
importes de los dos preceptos en la redacción vigente en 2025, de modo que la parametrización de este
módulo es la misma y la coincidencia con el texto se comprueba sin tocar el resto de los campos. -/
theorem parametrosMadrid2025_noCambiaNingunCampo :
    parametrosMadrid2025 = parametrosMadrid := by decide

/-! ## Mínimo por ascendientes (art. 2 ter) -/

/-- [Madrid 2 ter] Las dos cuantías del precepto: 1.234,26 € por cada ascendiente que genere derecho al
mínimo del art. 59 de la LIRPF y 1.502,58 € más por cada uno que sea mayor de 75 años. -/
theorem lasCuantiasDelArt2Ter :
    parametrosMadrid2025.minimoPorAscendientes = eurosConCentimos 1234 26
      ∧ parametrosMadrid2025.incrementoAscendienteMayorDe75 = eurosConCentimos 1502 58 := by decide

/-- [Madrid 2 ter] [LIRPF 59] Un contribuyente con su madre de 80 años a cargo suma 2.736,84 € por ella:
los 1.234,26 € de la letra a) más los 1.502,58 € de la letra b), que se aplican porque la edad supera los
75 años. -/
theorem laMadreDeOchentaSumaDosMilSetecientosTreintaYSeis :
    parametrosMadrid2025.minimoPorAscendientesAutonomico 1 1 = eurosConCentimos 2736 84 := by decide

/-- [Madrid 2 ter] [LIRPF 59] Con una madre de 70 años el mínimo se queda en la cuantía general: el
incremento de la letra b) solo entra por encima de los 75. -/
theorem laMadreDeSetentaSumaSoloLaCuantiaGeneral :
    parametrosMadrid2025.minimoPorAscendientesAutonomico 1 (ascendientesMayoresDe75 [70]) =
      eurosConCentimos 1234 26 := by decide

/-- [Madrid 2 ter] [LIRPF 59] Con dos ascendientes, uno de 70 y otro de 80 años, el mínimo por
ascendientes es 3.971,10 €: 1.234,26 € por cada uno más los 1.502,58 € del que supera los 75. -/
theorem dosAscendientesDeSetentaYOchenta :
    parametrosMadrid2025.minimoPorAscendientesAutonomico 2 (ascendientesMayoresDe75 [70, 80]) =
      eurosConCentimos 3971 10 := by decide

/-- [Madrid 2 ter] [LIRPF 59.2] El incremento se suma por cada ascendiente mayor de 75 años: dos
ascendientes, de 80 y de 82, suman 5.473,68 €, y no 3.971,10 €. -/
theorem elIncrementoSeSumaPorCadaAscendienteMayorDeSetentaYCinco :
    parametrosMadrid2025.minimoPorAscendientesAutonomico 2 (ascendientesMayoresDe75 [80, 82]) =
        eurosConCentimos 5473 68
      ∧ parametrosMadrid2025.minimoPorAscendientesAutonomico 2 1 = eurosConCentimos 3971 10 := by
  decide

/-- [Madrid 2 ter] [LIRPF 59.2] [LIRPF 61] El ascendiente de 75 años justos no suma el incremento —la
frontera es la del gravamen estatal, que la comunidad no puede mover (art. 46.2.e) de la Ley 22/2009)— y
el de 76 sí. -/
theorem elAscendienteDeSetentaYCincoJustosNoSumaElIncremento :
    parametrosMadrid2025.minimoPorAscendientesAutonomico 1 (ascendientesMayoresDe75 [75]) =
        eurosConCentimos 1234 26
      ∧ parametrosMadrid2025.minimoPorAscendientesAutonomico 1 (ascendientesMayoresDe75 [76]) =
        eurosConCentimos 2736 84 := by decide

example : parametrosMadrid2025.minimoPorAscendientesAutonomico 0 0 = 0 := by decide

/-- [Madrid 2 ter] [LIRPF 59] El mínimo por ascendientes madrileño de 2.736,84 € supera en 186,84 € el
estatal del art. 59 de la LIRPF —1.150 € más 1.400 €, 2.550 €—, que es la diferencia que el art. 2 ter
madrileño introduce en el mínimo del contribuyente con un ascendiente mayor de 75 años. -/
theorem elMinimoMadrilenoSuperaElEstatal :
    Minimos.importeGeneralArt59 + Minimos.incrementoMayorDe75Art592 = euros 2550
      ∧ parametrosMadrid2025.minimoPorAscendientesAutonomico 1 1 =
          Minimos.importeGeneralArt59 + Minimos.incrementoMayorDe75Art592 +
            eurosConCentimos 186 84 := by decide

/-! ## Mínimo por discapacidad (art. 2 quáter) -/

/-- [Madrid 2 quater] Ascendiente o descendiente con discapacidad que genera derecho al mínimo de las
letras c) y d) del art. 2 quáter: la discapacidad acreditada y la edad, que el precepto declara
indiferente («cualquiera que sea su edad»). El requisito de que el pariente genere derecho a los mínimos
de los arts. 58 y 59 de la LIRPF no se rehace aquí —lo formaliza `LeyEspanola.IRPF.Minimos`—, de modo que
la estructura describe a quien ya lo cumple. -/
structure FamiliarConDiscapacidad where
  /-- Edad del ascendiente o descendiente en la fecha de devengo; no altera el importe del mínimo. -/
  edad : Nat := 0
  /-- Discapacidad acreditada del ascendiente o descendiente (arts. 60.2 y 60.3 LIRPF). -/
  discapacidad : Minimos.Discapacidad := {}
  deriving Repr, DecidableEq

/-- [Madrid 2 quater] [LIRPF 60.2] Mínimo por discapacidad de un ascendiente o descendiente con las
cuantías de las letras c) y d): 3.219,81 €, 9.659,44 € si acredita el grado igual o superior al 65 por
ciento y 3.219,81 € más en concepto de gastos de asistencia cuando los acredite. -/
def minimoPorDiscapacidadDelFamiliar (p : ParametrosIRPFAutonomico)
    (f : FamiliarConDiscapacidad) : Centimos :=
  (if f.discapacidad.alcanzaElSesentaYCinco then p.minimoDiscapacidadFamiliar65
    else p.minimoDiscapacidadFamiliar) +
    (if f.discapacidad.gastosDeAsistencia then p.incrementoGastosDeAsistenciaFamiliar else 0)

/-- [Madrid 2 quater] Mínimo por discapacidad de los ascendientes o descendientes de una unidad familiar:
la suma de lo que aporta cada uno, «por cada uno de ellos» (letras c) y d)). -/
def minimoPorDiscapacidadDeLosFamiliares (p : ParametrosIRPFAutonomico)
    (familiares : List FamiliarConDiscapacidad) : Centimos :=
  (familiares.map (minimoPorDiscapacidadDelFamiliar p)).sum

/-- [Madrid 2 quater] Las seis cuantías del precepto: 3.219,81 € y 9.659,44 € para el contribuyente,
3.219,81 € en concepto de gastos de asistencia, y las mismas tres cuantías para cada ascendiente o
descendiente. -/
theorem lasCuantiasDelArt2Quater :
    parametrosMadrid2025.minimoDiscapacidadContribuyente = eurosConCentimos 3219 81
      ∧ parametrosMadrid2025.minimoDiscapacidadContribuyente65 = eurosConCentimos 9659 44
      ∧ parametrosMadrid2025.incrementoGastosDeAsistencia = eurosConCentimos 3219 81
      ∧ parametrosMadrid2025.minimoDiscapacidadFamiliar = eurosConCentimos 3219 81
      ∧ parametrosMadrid2025.minimoDiscapacidadFamiliar65 = eurosConCentimos 9659 44
      ∧ parametrosMadrid2025.incrementoGastosDeAsistenciaFamiliar = eurosConCentimos 3219 81 := by decide

/-- [Madrid 2 quater] [LIRPF 60.1] El contribuyente con una discapacidad del 40 por ciento, que no alcanza
el grado del 65 por ciento ni acredita ayuda de terceras personas ni movilidad reducida, suma los
3.219,81 € de la letra a). -/
theorem elContribuyenteConElCuarentaSumaTresMilDoscientos :
    parametrosMadrid2025.minimoPorDiscapacidadAutonomico
        ({ grado := .grado33 } : Minimos.Discapacidad) 0 0 = eurosConCentimos 3219 81 := by decide

/-- [Madrid 2 quater] [LIRPF 60.1] El contribuyente con una discapacidad del 70 por ciento sumaría los
9.659,44 € de la letra a) y, además, los 3.219,81 € que la letra b) reconoce por el grado igual o superior
al 65 por ciento, es decir 12.879,25 €. -/
theorem elContribuyenteConElSetentaSumaDoceMilOchocientos :
    parametrosMadrid2025.minimoPorDiscapacidadAutonomico
        ({ grado := .grado65OMas } : Minimos.Discapacidad) 0 0 = eurosConCentimos 12879 25 := by decide

/-- [Madrid 2 quater] [LIRPF 60.1] La ayuda de terceras personas suma los 3.219,81 € de la letra b) sin
necesidad de alcanzar el grado del 65 por ciento: con el 40 por ciento y ayuda, el mínimo del
contribuyente es 6.439,62 €. -/
theorem laAyudaDeTercerasPersonasSumaElIncremento :
    parametrosMadrid2025.minimoPorDiscapacidadAutonomico
        ({ grado := .grado33, ayudaDeTercerasPersonas := true } : Minimos.Discapacidad) 0 0 =
      eurosConCentimos 6439 62 := by decide

/-- [Madrid 2 quater] [LIRPF 60.1] [LIRPF 60.2] Las cuantías del contribuyente y las de sus ascendientes y
descendientes son las mismas: 3.219,81 € por el mínimo, 9.659,44 € con el grado del 65 por ciento y
3.219,81 € de gastos de asistencia en los dos casos (letras a) a d)). -/
theorem lasMismasCuantiasParaElContribuyenteYLosFamiliares :
    parametrosMadrid2025.minimoDiscapacidadFamiliar =
        parametrosMadrid2025.minimoDiscapacidadContribuyente
      ∧ parametrosMadrid2025.minimoDiscapacidadFamiliar65 =
          parametrosMadrid2025.minimoDiscapacidadContribuyente65
      ∧ parametrosMadrid2025.incrementoGastosDeAsistenciaFamiliar =
          parametrosMadrid2025.incrementoGastosDeAsistencia := by decide

/-- [Madrid 2 quater] [LIRPF 60.2] Un hijo con discapacidad del 33 por ciento suma 3.219,81 € por él, y un
hijo con el grado del 65 por ciento suma 9.659,44 € más los 3.219,81 € de gastos de asistencia, que la
letra d) reconoce también por el grado. -/
theorem unHijoConDiscapacidadSumaTresMilDoscientos :
    parametrosMadrid2025.minimoPorDiscapacidadAutonomico
        ({} : Minimos.Discapacidad) 1 0 0 = eurosConCentimos 3219 81
      ∧ parametrosMadrid2025.minimoPorDiscapacidadAutonomico ({} : Minimos.Discapacidad) 1 1 1 =
        eurosConCentimos 12879 25 := by decide

/-- [Madrid 2 quater] [LIRPF 60.2] Un hijo con el 33 por ciento y movilidad reducida suma 6.439,62 €: el
mínimo de la letra c) más los 3.219,81 € de gastos de asistencia de la letra d). -/
theorem unHijoConMovilidadReducidaSumaTambienLosGastos :
    parametrosMadrid2025.minimoPorDiscapacidadAutonomico ({} : Minimos.Discapacidad) 1 0 1 =
      eurosConCentimos 6439 62 := by decide

/-- [Madrid 2 quater] [LIRPF 60.2] La edad del ascendiente o descendiente con discapacidad no altera el
importe de su mínimo: el precepto lo reconoce «cualquiera que sea su edad», de modo que un hijo de tres
años con el grado del 65 por ciento aporta lo mismo que uno de treinta con el mismo grado. -/
theorem laEdadDelFamiliarNoCambiaSuMinimo (f : FamiliarConDiscapacidad) (e e' : Nat) :
    minimoPorDiscapacidadDelFamiliar parametrosMadrid2025 ⟨e, f.discapacidad⟩ =
      minimoPorDiscapacidadDelFamiliar parametrosMadrid2025 ⟨e', f.discapacidad⟩ := by
  simp [minimoPorDiscapacidadDelFamiliar]

/-- [Madrid 2 quater] [LIRPF 60.2] Dos hijos con discapacidad —uno con el grado del 33 por ciento y otro
con el del 65— suman 16.099,06 €: 3.219,81 € por el primero y 9.659,44 € más 3.219,81 € por el segundo. -/
theorem dosHijosConDiscapacidadSumanSusCuantias :
    minimoPorDiscapacidadDeLosFamiliares parametrosMadrid2025
        [ ⟨30, { grado := .grado33 }⟩, ⟨3, { grado := .grado65OMas }⟩ ] =
      eurosConCentimos 16099 06 := by decide

/-- [Madrid 2 quater] [LIRPF 60.2] [LIRPF 61] La cuenta por cada pariente coincide con la del motor
autonómico cuando se le pasan los recuentos que el art. 61 de la LIRPF obliga a declarar: dos familiares
con discapacidad, uno de ellos con el grado del 65 por ciento y uno con gastos de asistencia. -/
theorem laCuentaPorParienteCoincideConElMotor :
    minimoPorDiscapacidadDeLosFamiliares parametrosMadrid2025
        [ ⟨30, { grado := .grado33 }⟩, ⟨3, { grado := .grado65OMas }⟩ ] =
      parametrosMadrid2025.minimoPorDiscapacidadAutonomico ({} : Minimos.Discapacidad) 2 1 1 := by
  decide

/-- [Madrid 2 quater] [LIRPF 60.1] El mínimo por discapacidad del contribuyente crece con el grado: 0 € sin
discapacidad, 3.219,81 € con el 40 por ciento y 12.879,25 € con el 70. -/
theorem elMinimoDelContribuyenteCreceConElGrado :
    parametrosMadrid2025.minimoPorDiscapacidadAutonomico ({} : Minimos.Discapacidad) 0 0 = 0
      ∧ parametrosMadrid2025.minimoPorDiscapacidadAutonomico
          ({ grado := .grado33 } : Minimos.Discapacidad) 0 0 = eurosConCentimos 3219 81
      ∧ parametrosMadrid2025.minimoPorDiscapacidadAutonomico
          ({ grado := .grado65OMas } : Minimos.Discapacidad) 0 0 = eurosConCentimos 12879 25 := by decide

/-! ## El mínimo personal y familiar autonómico resultante (art. 74.1.2.º LIRPF) -/

/-- [Madrid 2] [Madrid 2 ter] [Madrid 2 quater] Sin cargas el mínimo personal y familiar autonómico sigue
siendo el del contribuyente, 5.956,65 € del art. 2: los mínimos por ascendientes y por discapacidad solo
suman cuando hay ascendientes o discapacidad que los generen. -/
theorem sinCargasElMinimoDelContribuyenteNoCambia :
    parametrosMadrid2025.minimoPersonalYFamiliarAutonomico 0 0 = eurosConCentimos 5956 65 := by decide

/-- [Madrid 2 bis] Los mínimos por descendientes y el incremento por menor de tres años son los del art.
2 bis y no cambian: ni el art. 2 ter ni el art. 2 quáter los tocan, y cuatro descendientes con uno menor
de tres años siguen sumando 14.823,68 € más 3.005,16 €. -/
theorem losDescendientesDelArt2BisNoCambian :
    parametrosMadrid2025.minimoPorDescendientesPorOrden =
        parametrosMadrid.minimoPorDescendientesPorOrden
      ∧ parametrosMadrid2025.incrementoMenorDeTres = parametrosMadrid.incrementoMenorDeTres
      ∧ parametrosMadrid2025.minimoPorDescendientesAutonomico 4 1 =
          eurosConCentimos 14823 68 + eurosConCentimos 3005 16 := by decide

/-- [Madrid 2] [Madrid 2 bis] [Madrid 2 ter] El mínimo personal y familiar autonómico de un contribuyente
con un hijo menor de tres años y su madre de 80 años a cargo es de 14.274,50 €: 5.956,65 € del
contribuyente, 2.575,85 € del hijo, 3.005,16 € del menor de tres años y 2.736,84 € de la madre. -/
theorem elMinimoConHijoMenorDeTresYMadreDeOchenta :
    parametrosMadrid2025.minimoPersonalYFamiliarAutonomico 1 1
        { ascendientes := 1, ascendientesMayoresDe75 := 1 } = eurosConCentimos 14274 50 := by decide

/-- [Madrid 2 ter] [LIRPF 59] El mínimo autonómico de un contribuyente con un hijo menor de tres años y
una madre de 80 años a cargo supera en 2.736,84 € el mismo mínimo calculado sin la ascendiente, que es
exactamente lo que el art. 2 ter añade por ella: 1.234,26 € de la letra a) más 1.502,58 € de la letra b).
Sin el mínimo por ascendientes ese mismo contribuyente tiene un mínimo de 11.537,66 € y no de
14.274,50 €. -/
theorem elAscendienteDeOchentaSumaDosMilSetecientosEnElMinimoFamiliar :
    parametrosMadrid2025.minimoPersonalYFamiliarAutonomico 1 1
        { ascendientes := 1, ascendientesMayoresDe75 := 1 } =
      parametrosMadrid2025.minimoPersonalYFamiliarAutonomico 1 1
          ({} : DatosFamiliaresAutonomicos) + eurosConCentimos 2736 84 := by decide

/-- [Madrid 2 ter] [LIRPF 59] La diferencia anterior es la del art. 2 ter y no la del mínimo estatal del
art. 59 de la LIRPF: con las cuantías estatales —1.150 € más 1.400 €— la madre de 80 años solo añadiría
2.550 € al mínimo, 186,84 € menos. -/
theorem laDiferenciaEsLaDelArt2TerYNoLaEstatal :
    parametrosMadrid2025.minimoPersonalYFamiliarAutonomico 1 1
          ({ ascendientes := 1, ascendientesMayoresDe75 := 1 } : DatosFamiliaresAutonomicos) -
        parametrosMadrid2025.minimoPersonalYFamiliarAutonomico 1 1
          ({} : DatosFamiliaresAutonomicos) =
      Minimos.importeGeneralArt59 + Minimos.incrementoMayorDe75Art592 + eurosConCentimos 186 84 := by
  decide

/-- [Madrid 2 quater] [LIRPF 60] Un contribuyente con un hijo menor de tres años y una discapacidad del 70
por ciento tiene un mínimo autonómico de 24.416,91 € (5.956,65 + 2.575,85 + 3.005,16 + 12.879,25): el
mínimo por discapacidad del art. 2 quáter entra íntegro en el mínimo personal y familiar. -/
theorem elMinimoConUnHijoYDiscapacidadDelSetenta :
    parametrosMadrid2025.minimoPersonalYFamiliarAutonomico 1 1
        { discapacidadDelContribuyente := { grado := .grado65OMas } } =
      eurosConCentimos 24416 91 := by decide

/-! ## Propuestas para el núcleo

`minimoPorDiscapacidadDelFamiliar` y `minimoPorDiscapacidadDeLosFamiliares` recorren la lista de
ascendientes y descendientes con discapacidad, mientras que `ParametrosIRPFAutonomico` del motor solo
admite recuentos. El art. 2 quáter c) y d) de Madrid se lee por pariente y el art. 4 bis del texto refundido
gallego cuantifica igualmente por cada familiar con discapacidad, de modo que el módulo de Galicia (a6-002) necesitará la misma función y la duplicará si
no sube. Debería vivir en `LeyEspanola/Territorial/IRPFAutonomico.lean`, junto a
`minimoPorDiscapacidadAutonomico`, con la estructura de datos que la acompañe; se deja aquí, como manda
la regla 8 de `AGENTS.md`, porque moverla exige editar un módulo que este encargo no autoriza a tocar.
-/

end LeyEspanola.Territorial.MinimosIRPFMadrid
