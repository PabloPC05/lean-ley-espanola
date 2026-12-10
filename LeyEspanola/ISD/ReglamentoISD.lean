import LeyEspanola.ISD.Tipos
import LeyEspanola.Nucleo.Calendario

open LeyEspanola.ISD
open LeyEspanola.Calendario

/-!
# Reglamento del Impuesto sobre Sucesiones y Donaciones (Real Decreto 1629/1991)

Formaliza el **Real Decreto 1629/1991, de 8 de noviembre, por el que se aprueba el Reglamento del
Impuesto sobre Sucesiones y Donaciones** (RISD), `BOE-A-1991-27678`, sobre el texto consolidado
publicado por el BOE con última actualización de 05/04/2023, transcrito en
`fuentes/es/BOE-A-1991-27678.md`. Los importes son `Centimos` y los porcentajes `PuntosBasicos` del
módulo `LeyEspanola.ISD.Tipos`; las fechas y los cómputos de plazos son los de
`LeyEspanola.Nucleo.Calendario`, el vocabulario común a todos los títulos.

Se formaliza:

* el tipo medio efectivo de gravamen del art. 46.b) ([RISD 46.b]), que el Reglamento usa en la
  desmembración del dominio ([RISD 51.2]) y en la acumulación de donaciones ([RISD 60.3]);
* la valoración del usufructo y de la nuda propiedad: usufructo temporal al 2 % por año con el tope
  del 70 % y sin computar las fracciones de año ([RISD 49.a]), usufructo vitalicio del 70 %
  minorado en un 1 % por año con el mínimo del 10 % ([RISD 49.b]), nuda propiedad por diferencia y
  usufructo vitalicio que a la vez es temporal ([RISD 49.c]) y usufructo a favor de persona jurídica
  o de duración indeterminada con el tope del 60 % ([RISD 49.d]); uso y habitación sobre el 75 % del
  valor ([RISD 50]); e instituciones equiparables al disfrute de los bienes de una herencia
  ([RISD 52.1]);
* la consolidación del dominio: liquidación al nudo propietario y al extinguirse el usufructo con el
  mismo tipo medio ([RISD 51.2]), consolidación en el nuevo nudo propietario por el porcentaje no
  liquidado ([RISD 51.3]), consolidación por causa distinta del plazo o de la muerte del
  usufructuario, en el usufructuario y en un tercero ([RISD 51.4]), usufructos sucesivos y usufructo
  de los dos cónyuges ([RISD 51.5]), renuncia del usufructo ya aceptado ([RISD 51.6]), condición
  resolutoria distinta de la vida ([RISD 51.7]) y extinción del uso y la habitación ([RISD 51.8]);
* las cargas y gravámenes deducibles ([RISD 31.1]); su duración cuando no consta en los documentos, que
  se tiene por ilimitada y pasa a la valoración ([RISD 31.2]); el valor del censo ([RISD 31.3]) y el de
  las pensiones capitalizadas al interés básico del Banco de España, con la parte del capital que
  corresponda a la edad o a la duración ([RISD 31.4]); las deudas del causante ([RISD 32.1]) y la
  deducción especial de los tributos y de las deudas de la Seguridad Social satisfechas por los
  herederos, albaceas o administradores aunque la liquidación se gire después del fallecimiento
  ([RISD 32.2]); y los gastos deducibles ([RISD 33.1], [RISD 33.2]);
* el ajuar doméstico: la presunción y la adición de oficio ([RISD 34.1], y su inclusión en el caudal
  en [RISD 23.1.a]), el valor declarado frente al que resulta de la regla legal ([RISD 34.2]), la
  base del porcentaje sin adicionados, donaciones acumuladas ni seguros de vida ([RISD 34.3]) y la
  minoración por los bienes que se entregan al cónyuge sobreviviente ([RISD 34.3], [RISD 23.1.a]);
* el caudal hereditario ([RISD 23.1], [RISD 23.2]), el Impuesto que satisface el legatario
  ([RISD 23.3]) y el valor neto de la participación individual con las deducciones del art. 24
  ([RISD 22], [RISD 24.1], [RISD 24.2]);
* las adquisiciones «inter vivos»: base imponible ([RISD 35]), cargas deducibles ([RISD 36.1],
  [RISD 36.2]) y deudas del donante con su derecho a la devolución ([RISD 37.1], [RISD 37.2]);
* la acumulación de donaciones entre sí ([RISD 60.1], [RISD 60.2], [RISD 60.3], [RISD 60.4],
  [RISD 60.5]) y a la herencia del donante ([RISD 61.1], [RISD 61.2], [RISD 61.3], [RISD 61.4],
  [RISD 61.5]);
* los plazos de presentación de seis meses y treinta días hábiles ([RISD 67.1.a], [RISD 67.1.b]) y
  la prórroga de las adquisiciones por causa de muerte ([RISD 68.1], [RISD 68.2], [RISD 68.3],
  [RISD 68.4], [RISD 68.5], [RISD 68.6], [RISD 68.7]);
* la suspensión de los plazos por litigio ([RISD 69.1], [RISD 69.2], [RISD 69.3], [RISD 69.4],
  [RISD 69.5], [RISD 69.6], [RISD 69.7], [RISD 69.8], [RISD 69.9]);
* la prescripción ([RISD 48.1], [RISD 48.2], [RISD 48.3]).

Simplificaciones:

* Las fechas son los días de `LeyEspanola.Nucleo.Calendario` (`Dia := Nat`, contados desde un origen
  arbitrario) y el calendario —qué día es hábil y cuánto dura un mes de fecha a fecha— es un
  parámetro `Calendario`: el Reglamento no fija los festivos ni la equivalencia de los meses.
  Los plazos que el Reglamento cuenta por días se cuentan desde el día siguiente al del acto o
  contrato («a contar desde el siguiente»), que es la convención de `Calendario.DentroDeHabiles`.
  Caso: con un calendario que cuenta los meses como treinta días, el plazo de seis meses del
  art. 67.1.a) vence a los 180 días del fallecimiento; con uno de fecha a fecha vence el mismo día
  del sexto mes.
  Fuente: RISD art. 67.1 (BOE-A-1991-27678), que cuenta «seis meses» y «treinta días hábiles» sin
  fijar el calendario.
* Los intereses de demora y el tipo básico del Banco de España son datos, no constantes: el interés
  básico entra como `PuntosBasicos` en la capitalización de las pensiones del art. 31.4 y el
  Reglamento no lo fija.
  Caso: una pensión vitalicia de 12.000 € al año capitalizada al 3 % vale 400.000 € de capital, y al
  4 %, 300.000 €; la parte deducible cambia en más de 60.000 € según el tipo.
  Fuente: RISD art. 31.4 («capitalizándolas al interés básico del Banco de España»).
* La tarifa y el resto de las reducciones no se modelan aquí: llegan como parámetro
  (`List Tramo` y su importe), porque son los arts. 42 a 44 del propio Reglamento y los arts. 20 a 22
  de la Ley 29/1987, ya formalizados en `LeyEspanola.ISD.SucesionesYDonaciones`.
  Caso: la liquidación al nudo propietario del art. 51.2 se calcula con el tipo medio efectivo, que
  depende de la tarifa; el modelo recibe la tarifa y no la reinventa.
  Fuente: RISD arts. 43 y 44 y LISD arts. 20 a 22 (BOE-A-1987-28141).
* El ajuar se valora al 3 % del caudal relicto porque es lo que fija el art. 15 de la Ley 29/1987,
  no la «regla establecida en el Impuesto sobre el Patrimonio» a la que remite el art. 34.2 del
  Reglamento (ver la tercera de las fricciones del apartado siguiente).
  Caso: un caudal relicto de 200.000 € da un ajuar de 6.000 €; si se aplicara la regla del Impuesto
  sobre el Patrimonio, que excluye el ajuar de su ámbito (art. 4.Cuatro de la Ley 19/1991), no
  habría valor que aplicar y el ajuar quedaría sin determinar.
  Fuente: LISD art. 15, en la redacción de la disposición adicional 3.ª de la Ley 19/1991
  (BOE-A-1991-14392), y art. 4.Cuatro de esa misma Ley.

Fricciones:

* Fricción: el art. 61.1 del Reglamento acumula a la sucesión las donaciones «realizadas en los cinco
  años anteriores al fallecimiento», pero el art. 30.2 de la Ley 29/1987, en la redacción de la Ley
  11/2021, dice «cuatro años». Se modelan los dos plazos y el criterio
  `aniosDeAcumulacionALaSucesionLosDeLaLey` decide cuál se aplica; por jerarquía normativa
  (arts. 9.3 y 103.1 CE y art. 1 LGT) prevalece el de la ley. Consecuencia: una donación hecha cuatro
  años y medio antes del fallecimiento se acumula con el texto del Reglamento y no con el de la ley.
  Fuente: RISD art. 61.1 y LISD art. 30.2 (BOE-A-1987-28141, modificado por la Ley 11/2021).
* Fricción: el art. 48.1 del Reglamento hace prescribir «a los cinco años» el derecho a liquidar y la
  acción para imponer sanciones, pero el art. 66 de la Ley 58/2003, General Tributaria, lo fija en
  «cuatro años», y el art. 25.1 de la Ley 29/1987 remite a esa Ley. Se modelan los dos plazos y el
  criterio `aniosDePrescripcionLosDeLaLeyGeneralTributaria` decide; prevalece el de la LGT.
  Consecuencia: la liquidación girada a los cuatro años y un mes está prescrita con el plazo de la
  LGT y no lo estaría con el del Reglamento.
  Fuente: RISD art. 48.1, LISD art. 25.1 y LGT art. 66.a).
* Fricción: el art. 34.2 del Reglamento valora el ajuar «en el valor declarado, siempre que sea
  superior al que resulte de la aplicación de la regla establecida en el Impuesto sobre el Patrimonio
  para su valoración», pero el Impuesto sobre el Patrimonio excluye el ajuar doméstico de su ámbito
  (art. 4.Cuatro de la Ley 19/1991) y el art. 15 de la Ley 29/1987 lo valora en el 3 % del caudal
  relicto desde la disposición adicional 3.ª de esa misma Ley. Se modela el 3 % de la ley; la
  remisión del Reglamento queda sin término.
  Fuente: RISD art. 34.2, LISD art. 15 y Ley 19/1991 arts. 4.Cuatro y DA 3.ª.

No formalizado:
- [RISD 1] a [RISD 3] no formalizado: aprueban el Reglamento y su entrada en vigor, sin regla de
  aplicación general.
- [RISD 4] a [RISD 20] no formalizado: reproducen el hecho imponible, los contribuyentes y los
  responsables de los arts. 1 a 8 de la Ley 29/1987, que se formalizan en
  `LeyEspanola.ISD.SucesionesYDonaciones`; se citan solo cuando otra regla de este módulo los usa.
- [RISD 21] no formalizado: enumera los regímenes de determinación de la base sin fijar ninguno.
- [RISD 25] a [RISD 28] no formalizado: presunciones de adición de bienes al caudal, con umbrales de
  uno, tres y cinco años y de endoso de valores ajenos a este módulo; el art. 34.3 solo los toma como
  magnitudes dadas (lo que se excluye de la base del ajuar).
- [RISD 29] no formalizado: excluye de la adición los bienes cuyo valor se deduzca como carga del
  Impuesto sobre Transmisiones Patrimoniales, sin regla propia más allá de la remisión.
- [RISD 30] no formalizado: presunción de la proporción atribuible al causante en bienes en
  indivisión, que depende de títulos civiles que el Reglamento no fija.
- [RISD 38] no formalizado: la Sentencia del Tribunal Supremo de 18 de febrero de 2009 lo anuló y el
  texto consolidado lo publica como «(Anulado)».
- [RISD 39] a [RISD 41] no formalizado: régimen de los seguros sobre la vida, de las reducciones y del
  derecho de adquisición por la Administración, fuera del ámbito de este módulo.
- [RISD 42] a [RISD 45] no formalizado: reducciones, tarifa, coeficientes multiplicadores y
  patrimonio preexistente; se reciben como parámetros ([RISD 46.b] usa la cuota y la base).
- [RISD 47] no formalizado: el devengo se formaliza en [LISD 24] (`LeyEspanola.ISD.SucesionesYDonaciones`).
- [RISD 53] a [RISD 59] no formalizado: sustituciones, fideicomisos, reservas, partición y excesos de
  adjudicación, legítima viudal, repudiación y renuncia y donaciones onerosas, que se remiten a las
  reglas civiles y a las del art. 26 de la Ley 29/1987.
- [RISD 62] a [RISD 66] no formalizado: calificación de infracciones, competencia funcional y
  presentación de documentos, sin plazo ni base propia; el art. 64 se cita por ser el que abre la
  interrupción del art. 48.3.
- [RISD 70] a [RISD 105] no formalizado: competencia territorial, tramitación, liquidaciones,
  aplazamiento y fraccionamiento, autoliquidaciones, procedimientos especiales, tasación pericial
  contradictoria y cierre registral, que son procedimiento administrativo y no regla de sujeción.
-/

namespace LeyEspanola.ISD.ReglamentoISD

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 49.b): el usufructo vitalicio vale el 70 % «cuando el usufructuario cuente menos de veinte
  años, minorándose el porcentaje en la proporción de un 1 por 100 por cada año más». `true` = a los
  veinte años ya se descuenta el primer punto, de modo que el valor es `89 - edad` (lectura adoptada,
  que es la de la práctica administrativa); `false` = los veinte años todavía valen el 70 % y el
  primer descuento llega a los veintiuno, de modo que el valor es `90 - edad` (lectura literal).
  Caso: usufructuario vitalicio de 20 años sobre bienes de 100.000 €: con `true` el usufructo vale
  69.000 € y la nuda propiedad 31.000 €; con `false`, 70.000 € y 30.000 €.
  Fuente: RISD art. 49.b) y LISD art. 26.a) (BOE-A-1987-28141), que no precisan si el año vigésimo es
  ya «año más». -/
  usufructoVitalicioDesdeVeinte : Bool := true
  /-- Art. 48.1: el Reglamento hace prescribir el derecho a liquidar «a los cinco años», plazo que
  corresponde a la Ley General Tributaria de 1963, mientras que el art. 66 de la vigente Ley 58/2003
  lo fija en cuatro. `true` = se aplica el plazo de la LGT (lectura adoptada, por jerarquía
  normativa y por la remisión del art. 25.1 de la Ley 29/1987); `false` = se aplica el del Reglamento.
  Caso: liquidación notificada cuatro años y un mes después de que finalizara el plazo de
  presentación: con `true` está prescrita; con `false`, no.
  Fuente: RISD art. 48.1, LISD art. 25.1 y LGT art. 66.a) (BOE-A-2003-23186). -/
  aniosDePrescripcionLosDeLaLeyGeneralTributaria : Bool := true
  /-- Art. 61.1: el Reglamento acumula a la sucesión las donaciones de «los cinco años anteriores al
  fallecimiento», mientras que el art. 30.2 de la Ley 29/1987, en la redacción de la Ley 11/2021,
  dice «cuatro años». `true` = se aplica el plazo de la ley (lectura adoptada); `false` = el del
  Reglamento.
  Caso: donación hecha cuatro años y medio antes del fallecimiento: con `true` no se acumula a la
  sucesión; con `false`, sí.
  Fuente: RISD art. 61.1 y LISD art. 30.2 (BOE-A-1987-28141, modificado por la Ley 11/2021). -/
  aniosDeAcumulacionALaSucesionLosDeLaLey : Bool := true
  /-- Art. 51.2, párrafo primero: el tipo medio efectivo del nudo propietario se calcula sobre «una
  base liquidable teórica, para cuya determinación se haya tomado en cuenta el valor íntegro de los
  bienes». `true` = la base teórica descuenta la reducción del nudo propietario (lectura adoptada: la
  reducción se toma en cuenta al determinar la base); `false` = se calcula sobre el valor íntegro sin
  descontarla.
  Caso: bienes de 300.000 €, usufructo del 30 % y reducción de 60.000 €: con `true` el tipo medio
  sale de una base de 240.000 €; con `false`, de una de 300.000 €, y la liquidación del nudo
  propietario cambia porque el tipo medio es distinto.
  Fuente: RISD art. 51.2 (BOE-A-1991-27678), que no precisa si la reducción entra en la base teórica. -/
  laBaseTeoricaDescuentaLaReduccion : Bool := true
  /-- Art. 31.4: en la valoración de las pensiones temporales que no se extinguen al fallecimiento del
  pensionista «no regirá el límite fijado en la de los usufructos». `false` = se inaplica solo el tope
  del 70 %, de modo que rige el 2 % por año sin límite (lectura adoptada, literal: el precepto inaplica
  «el límite», que es el 70 %); `true` = se inaplica toda la regla del usufructo temporal y se deduce el
  capital íntegro, porque una deducción superior al capital que se capitaliza no tiene sentido.
  Caso: pensión temporal de 60 años capitalizada en 400.000 €: con `false` se deduciría el 120 % del
  capital, 480.000 €, más que la propia pensión; con `true`, los 400.000 € del capital.
  Fuente: RISD art. 31.4 y art. 49.a) (BOE-A-1991-27678). -/
  laPensionTemporalSinLimiteEsElCapitalIntegro : Bool := false

/-! ## Tipo medio efectivo de gravamen (art. 46.b) -/

/-- [RISD 46.b] «El tipo medio efectivo será el que resulte de dividir la cuota tributaria por la
base liquidable, multiplicando el resultado por 100. El tipo medio se expresará incluyendo hasta dos
decimales»: en puntos básicos, los dos decimales del porcentaje son exactos, de modo que el tipo es
la división entera de la cuota por la base en diezmilésimas. Si la base es cero, el tipo es cero. -/
def tipoMedioEfectivo (cuota base : Centimos) : PuntosBasicos :=
  cuota * 10000 / base

/-- [RISD 46.b] El tipo medio efectivo de este Impuesto nunca grava más que la cuota de la que sale:
aplicado a su propia base devuelve, como mucho, esa cuota. -/
theorem el_tipo_medio_aplicado_a_su_base_no_supera_la_cuota (cuota base : Centimos) :
    aplicarPuntosBasicos base (tipoMedioEfectivo cuota base) ≤ cuota := by
  unfold aplicarPuntosBasicos tipoMedioEfectivo
  refine Nat.le_trans (Nat.div_le_div_right (Nat.mul_div_le (cuota * 10000) base)) ?_
  simp [Nat.mul_div_cancel _ (by decide : 0 < 10000)]

example : tipoMedioEfectivo (euros 1000) (euros 10000) = 1000 := by decide
/-- [RISD 46.b] Un tipo medio de un 7,65 % es 765 puntos básicos, con los dos decimales exactos. -/
example : tipoMedioEfectivo (euros 765) (euros 10000) = 765 := by decide

/-! ## Usufructo y nuda propiedad (art. 49) -/

/-- [RISD 49.a)] Porcentaje del valor total que corresponde al usufructo temporal: «en razón de un
2 por 100 por cada período de un año, sin exceder del 70 por 100». -/
def porcentajeUsufructoTemporal (anios : Nat) : PuntosBasicos :=
  if 200 * anios ≤ 7000 then 200 * anios else 7000

/-- [RISD 49.a)] El usufructo temporal nunca pasa del 70 por 100 del valor total. -/
theorem el_porcentaje_temporal_no_excede_del_setenta (anios : Nat) :
    porcentajeUsufructoTemporal anios ≤ 7000 := by
  unfold porcentajeUsufructoTemporal
  split
  · assumption
  · exact Nat.le_refl 7000

/-- [RISD 49.a)] Duración de un usufructo a efectos de su valoración. -/
structure Duracion where
  /-- Años de duración. -/
  anios : Nat := 0
  /-- Queda una fracción de tiempo inferior al año. -/
  fraccionDeAnio : Bool := false
  deriving DecidableEq, Repr

/-- [RISD 49.a)] «No se computarán las fracciones de tiempo inferiores al año, si bien el usufructo
por tiempo inferior a un año se computará en el 2 por 100 del valor de los bienes»: la fracción no
suma años, salvo que sea toda la duración, en cuyo caso cuenta como un año. -/
def Duracion.aniosComputables (d : Duracion) : Nat :=
  match d.fraccionDeAnio with
  | true => Nat.max d.anios 1
  | false => d.anios

/-- [RISD 49.a)] Tres años y medio se computan como tres años: la fracción no suma. -/
example : (Duracion.aniosComputables ⟨3, true⟩) = 3 := by decide
/-- [RISD 49.a)] Un usufructo de nueve meses se computa como un año, el 2 por 100. -/
example : (Duracion.aniosComputables ⟨0, true⟩) = 1 := by decide
/-- [RISD 49.a)] Sin fracción, los años son los que son. -/
example : (Duracion.aniosComputables ⟨7, false⟩) = 7 := by decide

/-- [RISD 49.a)] La fracción de año no aumenta el número de años computables cuando ya hay años
completos. -/
theorem la_fraccion_de_anio_no_suma_anios (anios : Nat) (h : 0 < anios) :
    (Duracion.aniosComputables ⟨anios, true⟩) = anios := by
  unfold Duracion.aniosComputables
  exact Nat.max_eq_left (Nat.succ_le_of_lt h)

/-- [RISD 49.a)] Valor del usufructo temporal sobre un valor total. -/
def usufructoTemporal (d : Duracion) (valorTotal : Centimos) : Centimos :=
  aplicarPuntosBasicos valorTotal (porcentajeUsufructoTemporal d.aniosComputables)

example : usufructoTemporal ⟨10, false⟩ (euros 100000) = euros 20000 := by decide
/-- [RISD 49.a)] A los treinta y cinco años el 2 % anual llega justo al 70 por 100. -/
example : usufructoTemporal ⟨35, false⟩ (euros 100000) = euros 70000 := by decide
/-- [RISD 49.a)] A los cuarenta años el 2 % anual pasaría del 70 por 100 y el Reglamento lo corta. -/
example : usufructoTemporal ⟨40, false⟩ (euros 100000) = euros 70000 := by decide

/-- Aplicar un porcentaje mayor a la misma base nunca da un importe menor. -/
theorem aplicarPuntosBasicos_monotono_en_el_porcentaje (valor : Centimos) (pb1 pb2 : PuntosBasicos)
    (h : pb1 ≤ pb2) : aplicarPuntosBasicos valor pb1 ≤ aplicarPuntosBasicos valor pb2 := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left valor h)

/-- [RISD 49.a)] El usufructo temporal nunca pasa del 70 por 100 del valor total. -/
theorem el_usufructo_temporal_no_pasa_del_setenta (d : Duracion) (valor : Centimos) :
    usufructoTemporal d valor ≤ aplicarPuntosBasicos valor 7000 :=
  aplicarPuntosBasicos_monotono_en_el_porcentaje valor _ 7000
    (el_porcentaje_temporal_no_excede_del_setenta d.aniosComputables)

/-- [RISD 49.a)] El usufructo temporal nunca supera el valor de los bienes. -/
theorem el_usufructo_temporal_no_supera_el_valor (d : Duracion) (valor : Centimos) :
    usufructoTemporal d valor ≤ valor :=
  Nat.le_trans (el_usufructo_temporal_no_pasa_del_setenta d valor)
    (aplicarPuntosBasicos_le_importe valor 7000 (by decide))

/-- Años que se descuentan del 70 por 100 inicial del usufructo vitalicio ([RISD 49.b]), según la
lectura que adopte `Criterios.usufructoVitalicioDesdeVeinte`. -/
def restaDelUsufructoVitalicio (edad : Nat) (c : Criterios := {}) : Nat :=
  if c.usufructoVitalicioDesdeVeinte then edad - 19 else edad - 20

/-- [RISD 49.b)] Porcentaje del usufructo vitalicio: 70 por 100 «cuando el usufructuario cuente menos
de veinte años, minorándose el porcentaje en la proporción de un 1 por 100 por cada año más, con el
límite mínimo del 10 por 100». -/
def porcentajeUsufructoVitalicio (edad : Nat) (c : Criterios := {}) : PuntosBasicos :=
  if edad < 20 then 7000
  else if restaDelUsufructoVitalicio edad c ≤ 60 then 7000 - 100 * restaDelUsufructoVitalicio edad c
  else 1000

example : porcentajeUsufructoVitalicio 19 = 7000 := by decide
/-- [RISD 49.b)] Con la lectura adoptada, a los veinte años el usufructo vale el 69 por 100. -/
example : porcentajeUsufructoVitalicio 20 = 6900 := by decide
/-- [RISD 49.b)] Con la lectura literal, a los veinte años todavía vale el 70 por 100. -/
example : porcentajeUsufructoVitalicio 20 { usufructoVitalicioDesdeVeinte := false } = 7000 := by
  decide
/-- [RISD 49.b)] A los veinte años las dos lecturas difieren en un punto: 69 por 100 y 70 por 100. -/
example : porcentajeUsufructoVitalicio 20 = 6900 ∧
    porcentajeUsufructoVitalicio 20 { usufructoVitalicioDesdeVeinte := false } = 7000 := by decide
/-- [RISD 49.b)] El mínimo del 10 por 100 se alcanza a los setenta y nueve años y se mantiene. -/
example : porcentajeUsufructoVitalicio 79 = 1000 := by decide
example : porcentajeUsufructoVitalicio 90 = 1000 := by decide

/-- [RISD 49.b)] Entre los veinte y los setenta y nueve años el porcentaje es el conocido «89 menos
la edad» en puntos porcentuales, es decir, `8900 - 100 · edad` en puntos básicos. -/
theorem el_porcentaje_vitalicio_es_ochenta_y_nueve_menos_la_edad (edad : Nat)
    (hVeinte : 20 ≤ edad) (hSetentaYNueve : edad ≤ 79) :
    porcentajeUsufructoVitalicio edad = 8900 - 100 * edad := by
  have hNoMenor : ¬ edad < 20 := Nat.not_lt.mpr hVeinte
  have hResta : restaDelUsufructoVitalicio edad = edad - 19 := by
    simp [restaDelUsufructoVitalicio]
  have hRestaLe : restaDelUsufructoVitalicio edad ≤ 60 := by rw [hResta]; omega
  unfold porcentajeUsufructoVitalicio
  rw [ite_eq_right (by simp [hNoMenor]), ite_eq_left hRestaLe, hResta]
  have hcien : 100 * edad = 100 * (edad - 19) + 1900 := by
    have hsplit : edad = (edad - 19) + 19 := by omega
    rw [hsplit, Nat.mul_add]
    omega
  rw [hcien, Nat.add_comm (100 * (edad - 19)) 1900, <- Nat.sub_sub]

/-- [RISD 49.b)] El porcentaje del usufructo vitalicio nunca supera el 70 por 100. -/
theorem el_porcentaje_vitalicio_no_supera_el_setenta (edad : Nat) (c : Criterios) :
    porcentajeUsufructoVitalicio edad c ≤ 7000 := by
  unfold porcentajeUsufructoVitalicio
  split
  · decide
  · split
    · exact Nat.sub_le _ _
    · decide

/-- [RISD 49.b)] El porcentaje del usufructo vitalicio nunca baja del 10 por 100. -/
theorem el_porcentaje_vitalicio_no_baja_del_diez (edad : Nat) (c : Criterios) :
    1000 ≤ porcentajeUsufructoVitalicio edad c := by
  unfold porcentajeUsufructoVitalicio
  split
  · decide
  · split
    · next hle =>
      refine Nat.le_sub_of_add_le ?_
      omega
    · decide

/-- [RISD 49.b)] Valor del usufructo vitalicio. -/
def usufructoVitalicio (edad : Nat) (valorTotal : Centimos) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos valorTotal (porcentajeUsufructoVitalicio edad c)

/-- [RISD 49.c)] «El valor de la nuda propiedad se computará por la diferencia entre el valor del
usufructo y el valor total de los bienes». -/
def nudaPropiedad (valorTotal usufructo : Centimos) : Centimos := valorTotal - usufructo

/-- [RISD 49.c)] Usufructo y nuda propiedad suman el valor total de los bienes. -/
theorem usufructo_mas_nuda_propiedad (valorTotal usufructo : Centimos) (h : usufructo ≤ valorTotal) :
    nudaPropiedad valorTotal usufructo + usufructo = valorTotal := by
  unfold nudaPropiedad
  exact Nat.sub_add_cancel h

/-- [RISD 49.c)] La nuda propiedad nunca supera el valor total de los bienes. -/
theorem la_nuda_propiedad_no_supera_el_valor (valorTotal usufructo : Centimos) :
    nudaPropiedad valorTotal usufructo ≤ valorTotal := Nat.sub_le _ _

/-- [RISD 49.c)] «En los usufructos vitalicios que, a su vez, sean temporales, la nuda propiedad se
valorará aplicando, de las reglas anteriores, aquella que le atribuya menor valor»: se toma el mayor
de los dos usufructos y se resta del valor total. -/
def usufructoVitalicioYTemporal (d : Duracion) (edad : Nat) (valorTotal : Centimos)
    (c : Criterios := {}) : Centimos :=
  maxCentimos (usufructoTemporal d valorTotal) (usufructoVitalicio edad valorTotal c)

/-- [RISD 49.c)] Nuda propiedad del usufructo vitalicio que a la vez es temporal. -/
def nudaPropiedadVitaliciaYTemporal (d : Duracion) (edad : Nat) (valorTotal : Centimos)
    (c : Criterios := {}) : Centimos :=
  nudaPropiedad valorTotal (usufructoVitalicioYTemporal d edad valorTotal c)

/-- Máximo de dos importes en céntimos: no es menor que ninguno de los dos. -/
theorem le_maximo_izquierda (a b : Centimos) : a ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · next h => exact h
  · exact Nat.le_refl a

/-- Máximo de dos importes en céntimos: no es menor que ninguno de los dos. -/
theorem le_maximo_derecha (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

/-- Si `b` no supera a `a`, el máximo de los dos importes es `a`. -/
theorem maxCentimos_es_el_izquierdo (a b : Centimos) (h : b ≤ a) : maxCentimos a b = a := by
  unfold maxCentimos
  split
  · next hle => exact Nat.le_antisymm h hle
  · rfl

/-- Aplicar el mismo porcentaje a una base mayor nunca da un importe menor. -/
theorem aplicarPuntosBasicos_monotono_en_la_base (x y : Centimos) (pb : PuntosBasicos)
    (h : x ≤ y) : aplicarPuntosBasicos x pb ≤ aplicarPuntosBasicos y pb := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

/-- [RISD 49.c)] La nuda propiedad del usufructo vitalicio y temporal a la vez no supera la que
resultaría de aplicar por separado la regla temporal ni la vitalicia: se queda con la que da menor
valor a la nuda propiedad. -/
theorem la_nuda_propiedad_mixta_toma_la_menor (d : Duracion) (edad : Nat) (valorTotal : Centimos)
    (c : Criterios) :
    nudaPropiedadVitaliciaYTemporal d edad valorTotal c ≤
        nudaPropiedad valorTotal (usufructoTemporal d valorTotal) ∧
      nudaPropiedadVitaliciaYTemporal d edad valorTotal c ≤
        nudaPropiedad valorTotal (usufructoVitalicio edad valorTotal c) := by
  constructor
  · unfold nudaPropiedadVitaliciaYTemporal nudaPropiedad usufructoVitalicioYTemporal
    exact Nat.sub_le_sub_left (le_maximo_izquierda _ _) valorTotal
  · unfold nudaPropiedadVitaliciaYTemporal nudaPropiedad usufructoVitalicioYTemporal
    exact Nat.sub_le_sub_left (le_maximo_derecha _ _) valorTotal

/-- [RISD 49.d)] Usufructo constituido a favor de una persona jurídica: se aplican las reglas del
usufructo temporal «sin que, en ningún caso, pueda computarse para el usufructo un valor superior al
60 por 100 del total atribuido a los bienes». -/
def usufructoDePersonaJuridica (d : Duracion) (valorTotal : Centimos) : Centimos :=
  minCentimos (usufructoTemporal d valorTotal) (aplicarPuntosBasicos valorTotal 6000)

/-- [RISD 49.d)] «Este mismo porcentaje se tendrá en cuenta cuando la duración del usufructo sea
indeterminada». -/
def usufructoDeDuracionIndeterminada (valorTotal : Centimos) : Centimos :=
  aplicarPuntosBasicos valorTotal 6000

example : usufructoDePersonaJuridica ⟨10, false⟩ (euros 100000) = euros 20000 := by decide
/-- [RISD 49.d)] El usufructo a favor de una persona jurídica por cuarenta años se corta en el 60 %,
no en el 70 % de la letra a). -/
example : usufructoDePersonaJuridica ⟨40, false⟩ (euros 100000) = euros 60000 := by decide
/-- [RISD 49.d)] Con duración indeterminada el valor es el 60 por 100 del total. -/
example : usufructoDeDuracionIndeterminada (euros 100000) = euros 60000 := by decide

/-- [RISD 49.d)] El usufructo de una persona jurídica o de duración indeterminada nunca pasa del
60 por 100 del valor total, aunque la letra a) permita llegar al 70 por 100. -/
theorem el_usufructo_de_persona_juridica_no_pasa_del_sesenta (d : Duracion) (valorTotal : Centimos) :
    usufructoDePersonaJuridica d valorTotal ≤ aplicarPuntosBasicos valorTotal 6000 :=
  minCentimos_le_der _ _

/-! ## Uso y habitación (art. 50) -/

/-- [RISD 50] Porcentaje que corresponde al uso y a la habitación: el de la regla del usufructo
temporal o vitalicio aplicado al 75 por 100 del valor de los bienes. -/
def porcentajeDelUsoYHabitacion (porcentajeDelUsufructo : PuntosBasicos) : PuntosBasicos :=
  porcentajeDelUsufructo * 7500 / 10000

/-- [RISD 50] Valor de los derechos de uso y habitación. -/
def usoYHabitacion (porcentajeDelUsufructo : PuntosBasicos) (valorTotal : Centimos) : Centimos :=
  aplicarPuntosBasicos valorTotal (porcentajeDelUsoYHabitacion porcentajeDelUsufructo)

example : porcentajeDelUsoYHabitacion 7000 = 5250 := by decide
/-- [RISD 50] El uso y la habitación vitalicios sobre bienes de 100.000 € valen 52.500 €. -/
example : usoYHabitacion (porcentajeUsufructoVitalicio 30) (euros 100000) = euros 44250 := by decide

/-- [RISD 50] El uso y la habitación nunca pasan del 52,5 por 100 del valor, porque se aplican al
75 por 100 del valor con el tope del 70 por 100 del usufructo. -/
theorem el_porcentaje_del_uso_no_pasa_del_cincuenta_y_dos_y_medio (porcentaje : PuntosBasicos)
    (h : porcentaje ≤ 7000) : porcentajeDelUsoYHabitacion porcentaje ≤ 5250 := by
  unfold porcentajeDelUsoYHabitacion
  apply Nat.div_le_of_le_mul
  calc porcentaje * 7500 ≤ 7000 * 7500 := Nat.mul_le_mul_right 7500 h
    _ = 10000 * 5250 := by decide

/-- [RISD 50] El uso y la habitación nunca pasan del 52,5 por 100 del valor, porque se aplican al
75 por 100 del valor con el tope del 70 por 100 del usufructo. -/
theorem el_uso_y_la_habitacion_no_pasa_del_cincuenta_y_dos_y_medio (porcentaje : PuntosBasicos)
    (valor : Centimos) (h : porcentaje ≤ 7000) :
    usoYHabitacion porcentaje valor ≤ aplicarPuntosBasicos valor 5250 :=
  aplicarPuntosBasicos_monotono_en_el_porcentaje valor _
    5250 (el_porcentaje_del_uso_no_pasa_del_cincuenta_y_dos_y_medio porcentaje h)

/-! ## Consolidación del dominio (art. 51) -/

/-- [RISD 51.2] [RISD 51.3] Desmembración del dominio: valor de los bienes, porcentaje que se atribuye
al usufructo y reducción a que tiene derecho el nudo propietario. -/
structure Desmembracion where
  /-- Valor total de los bienes. -/
  valorTotal : Centimos := 0
  /-- Porcentaje del valor total que corresponde al usufructo (100 % = 10000). -/
  porcentajeDelUsufructo : PuntosBasicos := 0
  /-- [RISD 51.2] Reducción a que tiene derecho el nudo propietario por su parentesco con el causante. -/
  reduccionDelNudoPropietario : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 51.2] Valor del usufructo que se constituye. -/
def Desmembracion.valorDelUsufructo (d : Desmembracion) : Centimos :=
  aplicarPuntosBasicos d.valorTotal d.porcentajeDelUsufructo

/-- [RISD 51.2] [RISD 51.3] Valor de la nuda propiedad que se adquiere. -/
def Desmembracion.valorDeLaNudaPropiedad (d : Desmembracion) : Centimos :=
  nudaPropiedad d.valorTotal d.valorDelUsufructo

/-- [RISD 51.2] Base liquidable teórica del tipo medio efectivo: «una base liquidable teórica, para
cuya determinación se haya tomado en cuenta el valor íntegro de los bienes», según la lectura que
adopte `Criterios.laBaseTeoricaDescuentaLaReduccion`. -/
def Desmembracion.baseTeorica (d : Desmembracion) (c : Criterios := {}) : Centimos :=
  if c.laBaseTeoricaDescuentaLaReduccion then restarTruncado d.valorTotal d.reduccionDelNudoPropietario
  else d.valorTotal

/-- [RISD 51.2] Tipo medio efectivo de gravamen de la desmembración, calculado sobre la base teórica
con la tarifa vigente. -/
def Desmembracion.tipoMedioDeGravamen (tarifa : List Tramo) (d : Desmembracion)
    (c : Criterios := {}) : PuntosBasicos :=
  tipoMedioEfectivo (aplicarTarifa tarifa (d.baseTeorica c)) (d.baseTeorica c)

/-- [RISD 51.2] «Al adquirente de la nuda propiedad se le girará una liquidación teniendo en cuenta el
valor correspondiente a aquélla, minorando, en su caso, por el importe de la reducción a que tenga
derecho el nudo propietario [...] y con aplicación del tipo medio efectivo de gravamen
correspondiente al valor íntegro de los bienes». -/
def liquidacionDelNudoPropietario (tarifa : List Tramo) (d : Desmembracion)
    (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos (restarTruncado d.valorDeLaNudaPropiedad d.reduccionDelNudoPropietario)
    (d.tipoMedioDeGravamen tarifa c)

/-- [RISD 51.2] «Al extinguirse el usufructo el primer nudo propietario viene obligado a pagar por
este concepto sobre la base del valor atribuido al mismo en su constitución, minorado, en su caso, en
el resto de la reducción [...] cuando la misma no se hubiese agotado en la liquidación practicada por
la adquisición de la nuda propiedad, y con aplicación del mismo tipo medio efectivo». -/
def liquidacionAlExtinguirseElUsufructo (tarifa : List Tramo) (d : Desmembracion)
    (reduccionAgotada : Centimos) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos
    (restarTruncado d.valorDelUsufructo (restarTruncado d.reduccionDelNudoPropietario reduccionAgotada))
    (d.tipoMedioDeGravamen tarifa c)

/-- [RISD 51.3] «Al consolidarse el pleno dominio en la persona del nuevo nudo propietario, se girará
liquidación sobre el porcentaje del valor total de los bienes por el que no se le liquidó, aplicando la
escala de gravamen correspondiente al título por el que se desmembró el dominio». -/
def liquidacionDelNuevoNudoPropietario (tarifa : List Tramo) (d : Desmembracion) : Centimos :=
  aplicarTarifa tarifa d.valorDelUsufructo

/-- Tarifa mínima de dos tramos para comprobar las reglas que la reciben como parámetro: hasta
100.000 € no hay cuota y el resto tributa al 20 %. No es la tarifa del art. 43 del Reglamento, que se
formaliza en `LeyEspanola.ISD.SucesionesYDonaciones`. -/
def tarifaDePrueba : List Tramo :=
  [{ hasta := euros 100000, cuotaAcumulada := 0, tipoRestoPB := 2000 }]

/-- [RISD 51.2] Con la tarifa de prueba, una desmembración de 300.000 € con usufructo del 30 % y reducción
de 60.000 € da un tipo medio efectivo de 1.166 puntos básicos: el 11,66 %. -/
example : (⟨euros 300000, 3000, euros 60000⟩ : Desmembracion).tipoMedioDeGravamen tarifaDePrueba =
    1166 := by decide

/-- [RISD 51.2] La liquidación al nudo propietario de ese caso: el 11,66 % de 150.000 €, 17.490 €. -/
example : liquidacionDelNudoPropietario tarifaDePrueba ⟨euros 300000, 3000, euros 60000⟩ =
    euros 17490 := by decide

/-- [RISD 51.2] Al extinguirse el usufructo, el primer nudo propietario paga sobre el valor del usufructo
—90.000 €— con el mismo tipo medio, ya agotada la reducción: 10.494 €. -/
example : liquidacionAlExtinguirseElUsufructo tarifaDePrueba ⟨euros 300000, 3000, euros 60000⟩
    (euros 60000) = euros 10494 := by decide

/-- [RISD 51.2] Usufructo y nuda propiedad se reparten el valor total: lo que paga el usufructuario y
lo que paga el nudo propietario cubren juntos el valor de los bienes. -/
theorem la_nuda_propiedad_mas_el_usufructo (d : Desmembracion)
    (h : d.valorDelUsufructo ≤ d.valorTotal) :
    d.valorDeLaNudaPropiedad + d.valorDelUsufructo = d.valorTotal :=
  usufructo_mas_nuda_propiedad d.valorTotal d.valorDelUsufructo h

/-- [RISD 51.3] El valor por el que no se liquidó al nudo propietario y sobre el que se gira la
liquidación de la consolidación es exactamente el del usufructo. -/
theorem el_valor_por_el_que_no_se_liquido_es_el_del_usufructo (d : Desmembracion)
    (h : d.valorDelUsufructo ≤ d.valorTotal) :
    d.valorTotal - d.valorDeLaNudaPropiedad = d.valorDelUsufructo := by
  unfold Desmembracion.valorDeLaNudaPropiedad nudaPropiedad
  exact Nat.sub_sub_self h

/-- [RISD 51.3] La liquidación del nuevo nudo propietario al consolidarse el pleno dominio se gira por
el valor del usufructo: lo que aún no se le había liquidado, ni más ni menos. -/
theorem el_nuevo_nudo_propietario_paga_por_el_usufructo (tarifa : List Tramo) (d : Desmembracion)
    (h : d.valorDelUsufructo ≤ d.valorTotal) :
    liquidacionDelNuevoNudoPropietario tarifa d =
      aplicarTarifa tarifa (d.valorTotal - d.valorDeLaNudaPropiedad) := by
  unfold liquidacionDelNuevoNudoPropietario
  rw [el_valor_por_el_que_no_se_liquido_es_el_del_usufructo d h]

/-- [RISD 51.4] Causa de la consolidación del dominio. -/
inductive CausaDeLaConsolidacion where
  /-- Cumplimiento del plazo previsto para el usufructo. -/
  | cumplimientoDelPlazo
  /-- Muerte del usufructuario. -/
  | muerteDelUsufructuario
  /-- Cualquier otra causa. -/
  | otraCausa
  deriving DecidableEq, Repr

/-- [RISD 51.4] «Si la consolidación del dominio en la persona del primero o sucesivos nudo
propietarios se produjese por una causa distinta al cumplimiento del plazo previsto o a la muerte del
usufructuario, el adquirente sólo pagará la mayor de las liquidaciones entre la que se encuentre
pendiente por la desmembración del dominio y la correspondiente al negocio jurídico en cuya virtud se
extingue el usufructo». -/
def liquidacionAlConsolidarseElDominio (causa : CausaDeLaConsolidacion)
    (pendientePorLaDesmembracion negocioQueExtingueElUsufructo : Centimos) : Centimos :=
  match causa with
  | .cumplimientoDelPlazo => pendientePorLaDesmembracion
  | .muerteDelUsufructuario => pendientePorLaDesmembracion
  | .otraCausa => maxCentimos pendientePorLaDesmembracion negocioQueExtingueElUsufructo

example : liquidacionAlConsolidarseElDominio .otraCausa (euros 30000) (euros 20000) = euros 30000 := by
  decide
example : liquidacionAlConsolidarseElDominio .otraCausa (euros 20000) (euros 30000) = euros 30000 := by
  decide
/-- [RISD 51.4] Por el cumplimiento del plazo o por la muerte del usufructuario se paga la liquidación
pendiente, sin compararla con la del negocio que extingue el usufructo. -/
example : liquidacionAlConsolidarseElDominio .muerteDelUsufructuario (euros 20000) (euros 50000) =
    euros 20000 := by decide

/-- [RISD 51.4] Por una causa distinta del plazo o de la muerte, el nudo propietario paga una sola
liquidación, la mayor, y nunca las dos. -/
theorem por_otra_causa_no_se_pagan_las_dos_liquidaciones (pendiente negocio : Centimos) :
    liquidacionAlConsolidarseElDominio .otraCausa pendiente negocio ≤ pendiente + negocio := by
  unfold liquidacionAlConsolidarseElDominio
  exact Nat.max_le.mpr ⟨Nat.le_add_right pendiente negocio, Nat.le_add_left negocio pendiente⟩

/-- [RISD 51.4] Consolidar por una causa distinta del plazo o de la muerte nunca sale más barato que
consolidar por el cumplimiento del plazo: se paga, como mínimo, la liquidación pendiente. -/
theorem la_consolidacion_por_otra_causa_no_es_mas_barata (pendiente negocio : Centimos) :
    liquidacionAlConsolidarseElDominio .cumplimientoDelPlazo pendiente negocio ≤
      liquidacionAlConsolidarseElDominio .otraCausa pendiente negocio :=
  le_maximo_izquierda pendiente negocio

/-- [RISD 51.4] Sujeto en quien se consolida el pleno dominio. -/
inductive AdquirenteDeLaConsolidacion where
  /-- El primero o sucesivos nudo propietarios. -/
  | nudoPropietario
  /-- El usufructuario. -/
  | usufructuario
  /-- Un tercero que adquiere simultáneamente el usufructo y la nuda propiedad. -/
  | terceroAdquirenteSimultaneo
  deriving DecidableEq, Repr

/-- [RISD 51.4] «Si la consolidación se opera en el usufructuario, pagará éste la liquidación
correspondiente al negocio jurídico en cuya virtud adquiere la nuda propiedad. Si se operase en un
tercero, adquirente simultáneo de los derechos de usufructo y nuda propiedad, se girará únicamente las
liquidaciones correspondientes a tales adquisiciones». -/
def consolidacionEnElUsufructuarioONudoPropietario (adquirente : AdquirenteDeLaConsolidacion)
    (pendientePorLaDesmembracion negocioQueExtingueElUsufructo : Centimos) : Centimos :=
  match adquirente with
  | .nudoPropietario => pendientePorLaDesmembracion
  | .usufructuario => negocioQueExtingueElUsufructo
  | .terceroAdquirenteSimultaneo => 0

/-- [RISD 51.4] Si la consolidación se opera en el usufructuario, paga la liquidación del negocio que
extingue el usufructo y no la que estaba pendiente por la desmembración: si el negocio vale menos, paga
menos que el nudo propietario. -/
theorem el_usufructuario_paga_el_negocio_y_no_lo_pendiente (pendiente negocio : Centimos)
    (h : negocio < pendiente) :
    consolidacionEnElUsufructuarioONudoPropietario .usufructuario pendiente negocio <
      consolidacionEnElUsufructuarioONudoPropietario .nudoPropietario pendiente negocio := by
  unfold consolidacionEnElUsufructuarioONudoPropietario
  exact h

/-- [RISD 51.4] El tercero que adquiere a la vez el usufructo y la nuda propiedad no paga la
liquidación de la consolidación: solo las de sus dos adquisiciones. -/
theorem el_tercero_adquirente_simultaneo_no_paga_la_consolidacion (pendiente negocio : Centimos) :
    consolidacionEnElUsufructuarioONudoPropietario .terceroAdquirenteSimultaneo pendiente negocio = 0 :=
  rfl

/-- [RISD 51.5] «En los usufructos sucesivos el valor de la nuda propiedad se calculará teniendo en
cuenta el usufructo de mayor porcentaje». -/
def porcentajeDelUsufructoDeMayorValor (porcentajes : List PuntosBasicos) : PuntosBasicos :=
  porcentajes.foldl Nat.max 0

/-- [RISD 51.5] Nuda propiedad de unos usufructos sucesivos: la que deja el usufructo de mayor
porcentaje. -/
def nudaPropiedadConUsufructosSucesivos (porcentajes : List PuntosBasicos) (valorTotal : Centimos) :
    Centimos :=
  nudaPropiedad valorTotal
    (aplicarPuntosBasicos valorTotal (porcentajeDelUsufructoDeMayorValor porcentajes))

/-- [RISD 51.5] La nuda propiedad de dos usufructos sucesivos no supera la que dejaría cada uno de
ellos por separado: se toma el de mayor porcentaje. -/
theorem la_nuda_propiedad_de_los_usufructos_sucesivos_toma_el_mayor (p q : PuntosBasicos)
    (valor : Centimos) :
    nudaPropiedadConUsufructosSucesivos [p, q] valor ≤
        nudaPropiedad valor (aplicarPuntosBasicos valor p) ∧
      nudaPropiedadConUsufructosSucesivos [p, q] valor ≤
        nudaPropiedad valor (aplicarPuntosBasicos valor q) := by
  have hpq : p ≤ porcentajeDelUsufructoDeMayorValor [p, q] := by
    unfold porcentajeDelUsufructoDeMayorValor
    simp only [List.foldl_cons, List.foldl_nil]
    exact Nat.le_trans (Nat.le_max_right 0 p) (Nat.le_max_left (Nat.max 0 p) q)
  have hqq : q ≤ porcentajeDelUsufructoDeMayorValor [p, q] := by
    unfold porcentajeDelUsufructoDeMayorValor
    simp only [List.foldl_cons, List.foldl_nil]
    exact Nat.le_max_right (Nat.max 0 p) q
  constructor
  · unfold nudaPropiedadConUsufructosSucesivos nudaPropiedad
    exact Nat.sub_le_sub_left
      (aplicarPuntosBasicos_monotono_en_el_porcentaje valor _ _ hpq) valor
  · unfold nudaPropiedadConUsufructosSucesivos nudaPropiedad
    exact Nat.sub_le_sub_left
      (aplicarPuntosBasicos_monotono_en_el_porcentaje valor _ _ hqq) valor

/-- [RISD 51.5] «La misma norma se aplicará al usufructo constituido en favor de los dos cónyuges
simultáneamente, pero sólo se practicará liquidación por consolidación del dominio cuando fallezca el
último»: solo hay consolidación cuando han fallecido los dos. -/
def hayConsolidacionDelUsufructoDeLosDosConyuges (conyugesFallecidos : Nat) : Prop :=
  conyugesFallecidos = 2

instance (n : Nat) : Decidable (hayConsolidacionDelUsufructoDeLosDosConyuges n) := by
  unfold hayConsolidacionDelUsufructoDeLosDosConyuges; infer_instance

example : hayConsolidacionDelUsufructoDeLosDosConyuges 2 := by decide
example : ¬ hayConsolidacionDelUsufructoDeLosDosConyuges 1 := by decide

/-- [RISD 51.5] Con uno de los dos cónyuges vivo no se practica liquidación por consolidación del
dominio. -/
theorem con_un_conyuge_vivo_no_hay_consolidacion (fallecidos : Nat) (h : fallecidos ≤ 1) :
    ¬ hayConsolidacionDelUsufructoDeLosDosConyuges fallecidos := by
  unfold hayConsolidacionDelUsufructoDeLosDosConyuges
  omega

/-- [RISD 51.6] Concepto fiscal de la renuncia a un usufructo. -/
inductive ConceptoDeLaRenuncia where
  /-- Donación del usufructuario al nudo propietario. -/
  | comoDonacionDelUsufructuarioAlNudoPropietario
  /-- No es este precepto el que la califica (renuncia anterior a la aceptación, art. 58). -/
  | fueraDelSupuesto
  deriving DecidableEq, Repr

/-- [RISD 51.6] «La renuncia de un usufructo ya aceptado, aunque sea pura y simple, se considerará a
efectos fiscales como donación del usufructuario al nudo propietario». -/
def conceptoDeLaRenunciaDelUsufructo (yaAceptado : Bool) : ConceptoDeLaRenuncia :=
  if yaAceptado then .comoDonacionDelUsufructuarioAlNudoPropietario else .fueraDelSupuesto

/-- [RISD 51.6] Que la renuncia sea pura y simple no cambia nada: la de un usufructo ya aceptado
tributa siempre como donación del usufructuario al nudo propietario. -/
theorem la_renuncia_del_usufructo_aceptado_es_donacion_aunque_sea_pura_y_simple :
    conceptoDeLaRenunciaDelUsufructo true = .comoDonacionDelUsufructuarioAlNudoPropietario := by
  decide

/-- [RISD 51.7] Regla de valoración del usufructo con condición resolutoria. -/
inductive ReglaDeValoracion where
  /-- Reglas del usufructo vitalicio. -/
  | vitalicia
  /-- Reglas del usufructo temporal. -/
  | temporal
  deriving DecidableEq, Repr

/-- [RISD 51.7] «Si el usufructo se constituye con condición resolutoria distinta de la vida del
usufructuario se liquidará por las reglas establecidas para los usufructos vitalicios, a reserva de
que, cumplida la condición, se practique nueva liquidación, conforme a las reglas establecidas para el
usufructo temporal, y se hagan las rectificaciones que procedan». -/
def reglaDelUsufructoConCondicionResolutoria (cumplidaLaCondicion : Bool) : ReglaDeValoracion :=
  if cumplidaLaCondicion then .temporal else .vitalicia

example : reglaDelUsufructoConCondicionResolutoria false = .vitalicia := by decide
example : reglaDelUsufructoConCondicionResolutoria true = .temporal := by decide

/-- [RISD 51.7] Mientras la condición resolutoria no se cumple se liquida como usufructo vitalicio, y
solo al cumplirse se reliquida como temporal. -/
theorem se_liquida_como_vitalicio_hasta_que_se_cumple_la_condicion :
    reglaDelUsufructoConCondicionResolutoria false = .vitalicia ∧
      reglaDelUsufructoConCondicionResolutoria true = .temporal := by decide

/-- [RISD 51.8] Sujeto a quien se exige el Impuesto al extinguirse los derechos de uso y habitación. -/
inductive SujetoDeLaExtincion where
  /-- El usufructuario, si lo hubiere. -/
  | usufructuario
  /-- El nudo propietario, cuando no hay usufructo. -/
  | nudoPropietario
  deriving DecidableEq, Repr

/-- [RISD 51.8] «Al extinguirse los derechos de uso y habitación se exigirá el Impuesto al
usufructuario, si lo hubiere, en razón al aumento del valor del usufructo, y si dicho usufructo no
existiese se practicará al nudo propietario la liquidación correspondiente a la extinción de los mismos
derechos». -/
def sujetoDeLaExtincionDelUsoYHabitacion (hayUsufructo : Bool) : SujetoDeLaExtincion :=
  if hayUsufructo then .usufructuario else .nudoPropietario

/-- [RISD 51.8] Sin usufructo, la extinción del uso y la habitación se liquida al nudo propietario. -/
theorem sin_usufructo_paga_el_nudo_propietario :
    sujetoDeLaExtincionDelUsoYHabitacion false = .nudoPropietario := rfl

/-- [RISD 51.8] Si hay usufructo, la extinción del uso y la habitación se liquida al usufructuario. -/
theorem con_usufructo_paga_el_usufructuario :
    sujetoDeLaExtincionDelUsoYHabitacion true = .usufructuario := rfl

/-- [RISD 51.8] Aumento del valor de la nuda propiedad por la extinción del usufructo: es lo que se
liquida al nudo propietario por la consolidación parcial. -/
def aumentoDeLaNudaPropiedad (valorNudaAntes valorNudaDespues : Centimos) : Centimos :=
  restarTruncado valorNudaDespues valorNudaAntes

/-- [RISD 51.8] La consolidación parcial por extinción del usufructo solo alcanza al aumento del valor
de la nuda propiedad: no puede superar el valor de los bienes. -/
theorem la_consolidacion_parcial_no_supera_el_aumento (antes despues : Centimos) :
    aumentoDeLaNudaPropiedad antes despues ≤ despues := by
  unfold aumentoDeLaNudaPropiedad restarTruncado
  exact Nat.sub_le despues antes

/-! ## Instituciones equiparables al disfrute de los bienes de una herencia (art. 52) -/

/-- [RISD 52.1] Derecho a disfrutar en todo o en parte de los bienes de una herencia, temporal o
vitaliciamente. -/
structure DerechoADisfrutar where
  /-- [RISD 52.1] «Si el adquirente tuviese el derecho a disponer de los bienes». -/
  puedeDisponerDeLosBienes : Bool := false
  /-- El disfrute se atribuye vitaliciamente. -/
  vitalicio : Bool := true
  deriving DecidableEq, Repr

/-- [RISD 52.1] Concepto por el que se liquida el derecho a disfrutar. -/
inductive ConceptoDelDisfrute where
  /-- Pleno dominio, si el adquirente puede disponer de los bienes. -/
  | plenoDominio
  /-- Usufructo vitalicio. -/
  | usufructoVitalicio
  /-- Usufructo temporal. -/
  | usufructoTemporal
  deriving DecidableEq, Repr

/-- [RISD 52.1] «Se entenderá a efectos fiscales la existencia de un derecho de usufructo o de uso,
valorándose el respectivo derecho, cualquiera que sea su nombre, conforme a las reglas establecidas
para los usufructos o derechos de uso temporales o vitalicios. No obstante, si el adquirente tuviese el
derecho a disponer de los bienes se le liquidará el Impuesto por el pleno dominio».

52.2 queda fuera: el apartado excluye las instituciones para las que el Reglamento establece un régimen
peculiar (arts. 53 a 57), que no se formalizan en este módulo. -/
def conceptoDelDerechoADisfrutar (d : DerechoADisfrutar) : ConceptoDelDisfrute :=
  if d.puedeDisponerDeLosBienes then .plenoDominio
  else if d.vitalicio then .usufructoVitalicio
  else .usufructoTemporal

example : conceptoDelDerechoADisfrutar ⟨false, true⟩ = .usufructoVitalicio := by decide
example : conceptoDelDerechoADisfrutar ⟨false, false⟩ = .usufructoTemporal := by decide

/-- [RISD 52.1] El disfrute con facultad de disponer se liquida por el pleno dominio, sea cual sea su
duración, y el que no la tiene por usufructo temporal o vitalicio. -/
theorem el_disfrute_con_disposicion_se_liquida_por_el_pleno_dominio (vitalicio : Bool) :
    conceptoDelDerechoADisfrutar ⟨true, vitalicio⟩ = .plenoDominio ∧
      conceptoDelDerechoADisfrutar ⟨false, vitalicio⟩ ≠ .plenoDominio := by
  constructor
  · unfold conceptoDelDerechoADisfrutar
    rw [ite_eq_left rfl]
  · unfold conceptoDelDerechoADisfrutar
    rw [ite_eq_right (by simp)]
    split <;> decide

/-! ## Cargas y gravámenes deducibles (art. 31) -/

/-- [RISD 31.1] Naturaleza de la carga o gravamen que se pretende deducir. -/
inductive NaturalezaDeLaCarga where
  /-- Carga perpetua. -/
  | perpetua
  /-- Carga temporal. -/
  | temporal
  /-- Carga redimible. -/
  | redimible
  /-- Cualquier otra: no es deducible por el art. 31.1. -/
  | otra
  deriving DecidableEq, Repr

/-- [RISD 31.1] Carga o gravamen que pesa sobre los bienes adquiridos. -/
structure Carga where
  naturaleza : NaturalezaDeLaCarga := .otra
  /-- «Aparezcan directamente establecidas sobre los bienes». -/
  establecidaDirectamenteSobreLosBienes : Bool := false
  /-- «Disminuyan realmente su capital y valor». -/
  disminuyeRealmenteElCapitalYValor : Bool := false
  /-- «Obligación personal del adquirente». -/
  esObligacionPersonalDelAdquirente : Bool := false
  /-- Hipoteca o prenda. -/
  esHipotecaOPrenda : Bool := false
  /-- [RISD 31.2] Consta expresamente su duración en los documentos presentados. -/
  constaDuracionEnLosDocumentos : Bool := true
  /-- Importe deducible de la carga. -/
  valor : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 31.1] «En las adquisiciones por causa de muerte, únicamente serán deducibles las cargas o
gravámenes de naturaleza perpetua, temporal o redimible que aparezcan directamente establecidas sobre
los bienes y disminuyan realmente su capital y valor, como los censos y las pensiones, sin que merezcan
tal consideración las que constituyan obligación personal del adquirente ni las que, como las hipotecas
y las prendas, no supongan disminución del valor de lo transmitido». -/
def Carga.Deducible (c : Carga) : Prop :=
  c.naturaleza ≠ .otra ∧ c.establecidaDirectamenteSobreLosBienes = true ∧
    c.disminuyeRealmenteElCapitalYValor = true ∧ c.esObligacionPersonalDelAdquirente = false ∧
    c.esHipotecaOPrenda = false

instance (c : Carga) : Decidable c.Deducible := by unfold Carga.Deducible; infer_instance

/-- Un censo impuesto sobre el inmueble que disminuye su valor, con duración perpetua: deducible. -/
def censoDeducible : Carga :=
  { naturaleza := .perpetua, establecidaDirectamenteSobreLosBienes := true,
    disminuyeRealmenteElCapitalYValor := true, valor := euros 20000 }

/-- Una hipoteca que grava el inmueble: no es carga deducible. -/
def hipoteca : Carga :=
  { naturaleza := .temporal, establecidaDirectamenteSobreLosBienes := true,
    disminuyeRealmenteElCapitalYValor := true, esHipotecaOPrenda := true, valor := euros 20000 }

example : censoDeducible.Deducible := by decide
example : ¬ hipoteca.Deducible := by decide

/-- [RISD 31.1] La hipoteca y la prenda no son cargas deducibles aunque disminuyan el valor: la deuda
que garantizan se deduce por el art. 32, no por el 31. -/
theorem la_hipoteca_no_es_carga_deducible (c : Carga) (h : c.esHipotecaOPrenda = true) :
    ¬ c.Deducible := by
  rintro ⟨-, -, -, -, hprenda⟩
  rw [h] at hprenda
  exact absurd hprenda (by decide)

/-- [RISD 31.1] Una carga que es obligación personal del adquirente no es deducible. -/
theorem la_obligacion_personal_del_adquirente_no_es_deducible (c : Carga)
    (h : c.esObligacionPersonalDelAdquirente = true) : ¬ c.Deducible := by
  rintro ⟨-, -, -, hpersonal, -⟩
  rw [h] at hpersonal
  exact absurd hpersonal (by decide)

/-- [RISD 31.2] Duración de la carga o de la pensión a efectos de su valoración. -/
inductive DuracionDeLaCarga where
  /-- La que consta en los documentos presentados. -/
  | laQueConsta (anios : Nat)
  /-- Ilimitada. -/
  | ilimitada
  deriving DecidableEq, Repr

/-- [RISD 31.2] «Cuando en los documentos presentados no constase expresamente la duración de las
pensiones, cargas o gravámenes deducibles, se considerará ilimitada»: la duración que se toma para
valorar la carga es la que consta en los documentos o, si no consta, la ilimitada. -/
def duracionConsiderada (constaDuracionEnLosDocumentos : Bool) (aniosQueConstan : Nat) :
    DuracionDeLaCarga :=
  if constaDuracionEnLosDocumentos then .laQueConsta aniosQueConstan else .ilimitada

/-- [RISD 31.2] Duración aplicable a la carga o gravamen deducible. -/
def Carga.duracionAplicable (c : Carga) (aniosQueConstan : Nat) : DuracionDeLaCarga :=
  duracionConsiderada c.constaDuracionEnLosDocumentos aniosQueConstan

/-- [RISD 31.2] Si la duración no consta en los documentos, la carga se considera ilimitada. -/
theorem sin_duracion_en_los_documentos_se_considera_ilimitada (anios : Nat) :
    duracionConsiderada false anios = .ilimitada := by
  unfold duracionConsiderada
  rw [ite_eq_right (by simp)]

/-- [RISD 31.2] Una carga cuya duración consta expresamente en los documentos se valora por la que allí
figura, no por la ilimitada. -/
theorem con_duracion_en_los_documentos_se_considera_la_que_consta (c : Carga) (anios : Nat)
    (h : c.constaDuracionEnLosDocumentos = true) :
    c.duracionAplicable anios = .laQueConsta anios := by
  unfold Carga.duracionAplicable duracionConsiderada
  rw [ite_eq_left h]

/-- [RISD 31.3] Censo: se deduce por el capital que deba entregarse para su redención. -/
structure Censo where
  /-- Capital que debe entregarse para su redención. -/
  capitalDeRedencion : Centimos := 0
  /-- Renta anual que satisface el censatario. -/
  rentaAnual : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 31.3] «Se entenderá como valor del censo, a efectos de su deducción, el del capital que deba
entregarse para su redención según las normas del Código Civil o de las legislaciones forales». -/
def Censo.valorDeducible (k : Censo) : Centimos := k.capitalDeRedencion

example : (Censo.mk (euros 20000) (euros 1000)).valorDeducible = euros 20000 := by decide

/-- [RISD 31.3] Lo que se deduce por el censo es su capital de redención, no la renta anual que se
satisface: con una renta distinta, la deducción no cambia. -/
theorem el_censo_se_deduce_por_su_capital_y_no_por_su_renta (capital rentaUno rentaDos : Centimos) :
    (Censo.mk capital rentaUno).valorDeducible = (Censo.mk capital rentaDos).valorDeducible := rfl

/-- [RISD 31.4] Pensión deducible como carga del caudal hereditario. -/
structure Pension where
  /-- Renta anual que se satisface. -/
  rentaAnual : Centimos := 0
  /-- Interés básico del Banco de España, en puntos básicos; es un dato del mercado y no una constante del
  Reglamento. -/
  interesBasicoDelBancoDeEspana : PuntosBasicos
  /-- La pensión es vitalicia. -/
  esVitalicia : Bool := true
  /-- Edad del pensionista, si la pensión es vitalicia. -/
  edadDelPensionista : Nat := 0
  /-- Duración de la pensión, si es temporal: los años completos y si queda una fracción inferior al año,
  que solo se computa cuando es toda la duración ([RISD 49.a]). -/
  duracion : Duracion := {}
  /-- [RISD 31.2] Consta expresamente su duración en los documentos presentados. -/
  constaDuracionEnLosDocumentos : Bool := true
  /-- La pensión temporal se extingue al fallecimiento del pensionista. -/
  seExtingueAlFallecimientoDelPensionista : Bool := true
  deriving DecidableEq, Repr

/-- [RISD 31.2] Duración aplicable a la pensión: la que consta en los documentos o, si no consta, la
ilimitada. Es la que decide la valoración del art. 31.4. -/
def Pension.duracionAplicable (p : Pension) : DuracionDeLaCarga :=
  duracionConsiderada p.constaDuracionEnLosDocumentos p.duracion.anios

/-- [RISD 31.4] «El valor de las pensiones se obtendrá capitalizándolas al interés básico del Banco de
España»: el capital es la renta anual dividida por el tipo de interés. Con un tipo de cero el capital es
cero, porque la división entera de un número natural por cero es cero en Lean; un interés básico real nunca
es cero, de modo que el caso no se da. -/
def Pension.capitalizacion (p : Pension) : Centimos :=
  p.rentaAnual * 10000 / p.interesBasicoDelBancoDeEspana

/-- [RISD 31.4] Parte del capital capitalizado que corresponde a una pensión temporal: si se extingue al
fallecimiento del pensionista, la que dan las reglas del usufructo temporal del art. 49.a), con su cómputo
de la fracción de año; si no se extingue, el 2 por 100 por año «no regirá el límite fijado en la de los
usufructos». -/
def Pension.parteDelCapitalTemporal (p : Pension) (c : Criterios := {}) : Centimos :=
  if p.seExtingueAlFallecimientoDelPensionista then
    aplicarPuntosBasicos p.capitalizacion (porcentajeUsufructoTemporal p.duracion.aniosComputables)
  else if c.laPensionTemporalSinLimiteEsElCapitalIntegro then p.capitalizacion
  else aplicarPuntosBasicos p.capitalizacion (200 * p.duracion.aniosComputables)

/-- [RISD 31.2] [RISD 31.4] «Tomando del capital resultante aquella parte que, según las reglas
establecidas para valorar los usufructos, corresponda a la edad del pensionista, si la pensión es vitalicia,
o la duración de la pensión si es temporal. En la valoración de las pensiones temporales que no se extingan
al fallecimiento del pensionista, no regirá el límite fijado en la de los usufructos». La duración que se
toma es la del art. 31.2: la pensión temporal cuya duración no consta en los documentos se considera
ilimitada y se deduce por el capital íntegro.

Interpretación: la pensión temporal cuya duración no consta se deduce por el capital íntegro y no por el 60
por 100 con que el art. 49.d) valora el usufructo de duración indeterminada. El art. 31.2 no dice
«indeterminada» sino que la considera «ilimitada», y la remisión del art. 31.4 a las reglas del usufructo
alcanza solo a la parte que corresponda a una edad o a una duración, que en este caso no existe; el tope del
art. 49.d) es, además, una regla del usufructo y no de la pensión.
Caso: pensión de 5.000 € al año cuya duración no consta, al interés básico del 3 por 100: el capital es
166.666,66 € y se deduce entero; con la lectura del 60 por 100 se deducirían 99.999,99 €.
Fuente: RISD arts. 31.2, 31.4 y 49.d) (BOE-A-1991-27678). -/
def Pension.valorDeducible (p : Pension) (c : Criterios := {}) : Centimos :=
  if p.esVitalicia then
    aplicarPuntosBasicos p.capitalizacion (porcentajeUsufructoVitalicio p.edadDelPensionista c)
  else
    match p.duracionAplicable with
    | .ilimitada => p.capitalizacion
    | .laQueConsta _ => p.parteDelCapitalTemporal c

/-- [RISD 31.4] Pensión temporal de cuarenta años que no se extingue al fallecer el pensionista: sin el
límite del 70 por 100 de los usufructos, se deduce el 80 por 100 del capital. -/
example : (Pension.mk (euros 12000) 300 false 0 ⟨40, false⟩ true false).valorDeducible =
    euros 320000 := by decide
/-- [RISD 31.4] La misma pensión, si se extinguiera al fallecer el pensionista, quedaría en el 70 por
100 del capital: 280.000 €. -/
example : (Pension.mk (euros 12000) 300 false 0 ⟨40, false⟩ true true).valorDeducible =
    euros 280000 := by decide
/-- [RISD 31.4] Con la lectura del capital íntegro, la pensión temporal sin límite se deduce al 100 por
100: 400.000 €. -/
example : (Pension.mk (euros 12000) 300 false 0 ⟨40, false⟩ true false).valorDeducible
    { laPensionTemporalSinLimiteEsElCapitalIntegro := true } = euros 400000 := by decide
/-- [RISD 31.2] [RISD 31.4] Pensión temporal de 5.000 € al año cuya duración no consta en los documentos,
al interés básico del 3 por 100: se considera ilimitada y se deduce el capital íntegro, 166.666,66 €, y no
cero como si no tuviera duración alguna. -/
example :
    ({ rentaAnual := euros 5000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
       constaDuracionEnLosDocumentos := false } : Pension).valorDeducible = eurosC 166666 66 := by
  decide
/-- [RISD 31.4] [RISD 49.a)] Pensión temporal de ocho meses que se extingue al fallecer el pensionista: se
computa en el 2 por 100 del capital, 8.000 €, porque el usufructo por tiempo inferior a un año cuenta como
un año, y no en cero. -/
example :
    ({ rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
       duracion := ⟨0, true⟩ } : Pension).valorDeducible = euros 8000 := by
  decide
/-- [RISD 31.4] [RISD 49.a)] Una pensión de tres años y siete meses se computa como tres años: 6 por 100
del capital, 24.000 €, porque la fracción solo cuenta cuando es toda la duración. -/
example :
    ({ rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
       duracion := ⟨3, true⟩ } : Pension).valorDeducible = euros 24000 := by
  decide

/-- [RISD 31.2] [RISD 31.4] La pensión vitalicia no pasa por el art. 31.2 aunque la duración no conste en
los documentos: dura la vida del pensionista y el art. 31.4 la valora por su edad. Un pensionista de 65
años sobre un capital de 400.000 € toma el 24 por 100: 96.000 €. -/
example :
    ({ rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := true,
       edadDelPensionista := 65, constaDuracionEnLosDocumentos := false } : Pension).valorDeducible =
      euros 96000 := by
  decide
/-- [RISD 31.4] Pensión temporal de veinte años que no se extingue al fallecer el pensionista: el 2 por 100
por año sin el tope del 70 por 100, 40 por 100 de 400.000 €, 160.000 €. -/
example :
    ({ rentaAnual := euros 12000, interesBasicoDelBancoDeEspana := 300, esVitalicia := false,
       duracion := ⟨20, false⟩, seExtingueAlFallecimientoDelPensionista := false } : Pension).valorDeducible =
      euros 160000 := by
  decide
/-- [RISD 31.2] [RISD 31.4] La pensión temporal cuya duración no consta en los documentos se considera
ilimitada y se deduce por el capital íntegro, no por cero. -/
theorem la_pension_sin_duracion_en_los_documentos_se_deduce_por_el_capital_integro (p : Pension)
    (c : Criterios) (hvitalicia : p.esVitalicia = false)
    (hconsta : p.constaDuracionEnLosDocumentos = false) :
    p.valorDeducible c = p.capitalizacion := by
  unfold Pension.valorDeducible Pension.duracionAplicable
  rw [ite_eq_right (by simp [hvitalicia]), duracionConsiderada,
    ite_eq_right (by simp [hconsta])]

/-- [RISD 31.4] La pensión vitalicia nunca se deduce por más del capital que resulta de capitalizarla al
interés básico. -/
theorem la_pension_vitalicia_no_supera_su_capital (p : Pension) (c : Criterios)
    (h : p.esVitalicia = true) : p.valorDeducible c ≤ p.capitalizacion := by
  unfold Pension.valorDeducible
  rw [ite_eq_left h]
  exact Nat.le_trans
    (aplicarPuntosBasicos_monotono_en_el_porcentaje p.capitalizacion _
      7000 (el_porcentaje_vitalicio_no_supera_el_setenta p.edadDelPensionista c))
    (aplicarPuntosBasicos_le_importe p.capitalizacion 7000 (by decide))

/-! ## Deudas del causante (art. 32) -/

/-- [RISD 32.1] Modo de acreditar la existencia de la deuda del causante. -/
inductive AcreditacionDeLaDeuda where
  /-- Reconocida en sentencia judicial firme. -/
  | sentenciaJudicialFirme
  /-- Acreditada por documento público. -/
  | documentoPublico
  /-- Acreditada por documento privado que reúna los requisitos del art. 1.227 del Código Civil. -/
  | documentoPrivadoConRequisitosDelArticulo1227
  /-- Justificada de otro modo su existencia. -/
  | justificadaDeOtroModo
  /-- No acreditada. -/
  | noAcreditada
  deriving DecidableEq, Repr

/-- [RISD 32.1] Acreedor de la deuda a efectos de su deducción. -/
inductive AcreedorDeLaDeuda where
  /-- Cualquier acreedor distinto de los excluidos. -/
  | tercero
  /-- Heredero del causante. -/
  | heredero
  /-- Legatario de parte alícuota. -/
  | legatarioDeParteAlicuota
  /-- Cónyuge, ascendiente, descendiente o hermano del heredero o del legatario de parte alícuota. -/
  | conyugeAscendienteDescendienteOHermanoDeHerederoOLegatario
  deriving DecidableEq, Repr

/-- [RISD 32.1] [RISD 32.2] Deuda dejada por el causante. -/
structure DeudaDelCausante where
  acreedor : AcreedorDeLaDeuda := .tercero
  acreditacion : AcreditacionDeLaDeuda := .noAcreditada
  /-- [RISD 32.2] Cantidad adeudada por tributos del Estado, de las Comunidades Autónomas, de las
  Corporaciones Locales o por deudas de la Seguridad Social. -/
  esTributoOSeguridadSocial : Bool := false
  /-- [RISD 32.2] Se satisface por los herederos, albaceas o administradores del caudal hereditario. -/
  satisfechaPorLosHerederosAlbaceasOAdministradores : Bool := true
  /-- [RISD 32.2] Corresponde a una liquidación girada después del fallecimiento. -/
  giradaDespuesDelFallecimiento : Bool := false
  importe : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 32.2] Cantidad del apartado 2: la que el causante adeuda «por razón de tributos del Estado, de
las Comunidades Autónomas, de las Corporaciones Locales, o por deudas de la Seguridad Social, y que se
satisfagan por los herederos, albaceas o administradores del caudal hereditario». -/
def DeudaDelCausante.EsTributoOSeguridadSocialSatisfechaPorLosHerederos
    (d : DeudaDelCausante) : Prop :=
  d.esTributoOSeguridadSocial = true ∧ d.satisfechaPorLosHerederosAlbaceasOAdministradores = true

instance (d : DeudaDelCausante) :
    Decidable d.EsTributoOSeguridadSocialSatisfechaPorLosHerederos := by
  unfold DeudaDelCausante.EsTributoOSeguridadSocialSatisfechaPorLosHerederos; infer_instance

/-- [RISD 32.1] [RISD 32.2] «Podrán deducirse, además de las deudas del causante reconocidas en sentencia
judicial firme, las demás que dejase contraídas siempre que su existencia se acredite por documento
público, o por documento privado que reúna los requisitos del artículo 1.227 del Código Civil, o se
justifique de otro modo la existencia de aquéllas, salvo las que lo fueren a favor de los herederos o de
los legatarios de parte alícuota y de los cónyuges, ascendientes, descendientes o hermanos de aquéllos
aunque renuncien a la herencia» ([RISD 32.1]), y «en especial, serán deducibles las cantidades que
adeudare el causante por razón de tributos [...] o por deudas de la Seguridad Social, y que se satisfagan
por los herederos, albaceas o administradores del caudal hereditario, aunque correspondan a liquidaciones
giradas después del fallecimiento» ([RISD 32.2]).

Interpretación: la cantidad del art. 32.2 se deduce por esa sola condición, sin la acreditación documental
del art. 32.1, porque el precepto la declara deducible «en especial» y la propia liquidación del tributo o
de la cuota de la Seguridad Social es el documento que la constata. En cambio sigue rigiendo la exclusión
de acreedores del art. 32.1, que un tributo no puede cumplir nunca. La fecha de la liquidación no es
requisito en ninguno de los dos apartados: el 32.2 lo dice expresamente para los tributos y el 32.1 no la
menciona.
Caso: el IBI de 600 € del inmueble del causante, girado por el ayuntamiento un mes después del
fallecimiento y pagado por los herederos, se deduce sin más prueba; si lo hubiera pagado un legatario, no
sería cantidad del art. 32.2 y solo se deduciría acreditando la deuda conforme al art. 32.1.
Fuente: RISD arts. 32.1 y 32.2 (BOE-A-1991-27678) y LISD art. 13.2 (BOE-A-1987-28141), que contiene la
misma regla. -/
def DeudaDelCausante.Deducible (d : DeudaDelCausante) : Prop :=
  d.acreedor = .tercero ∧
    (d.acreditacion ≠ .noAcreditada ∨ d.EsTributoOSeguridadSocialSatisfechaPorLosHerederos)

instance (d : DeudaDelCausante) : Decidable d.Deducible := by
  unfold DeudaDelCausante.Deducible; infer_instance

example : DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .documentoPublico } := by decide
/-- [RISD 32.1] La deuda a favor de un hermano del heredero queda fuera aunque conste en documento
público. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .conyugeAscendienteDescendienteOHermanoDeHerederoOLegatario,
      acreditacion := .documentoPublico } := by decide
/-- [RISD 32.1] Sin acreditación y sin ser una cantidad del art. 32.2, la deuda no se deduce. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .noAcreditada } := by decide
/-- [RISD 32.2] El tributo girado después del fallecimiento y satisfecho por los herederos se deduce sin
la acreditación documental del art. 32.1. -/
example : DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .noAcreditada, esTributoOSeguridadSocial := true,
      giradaDespuesDelFallecimiento := true } := by decide
/-- [RISD 32.2] Si el tributo no lo satisfacen los herederos, albaceas o administradores no es cantidad
del apartado 2 y, sin acreditación, no se deduce. -/
example : ¬ DeudaDelCausante.Deducible
    { acreedor := .tercero, acreditacion := .noAcreditada, esTributoOSeguridadSocial := true,
      satisfechaPorLosHerederosAlbaceasOAdministradores := false } := by decide

/-- [RISD 32.1] Una deuda a favor de un heredero no se deduce aunque conste en sentencia judicial firme:
la exclusión alcanza a todas las deudas y «aunque renuncien a la herencia». -/
theorem una_deuda_a_favor_de_un_heredero_no_se_deduce (d : DeudaDelCausante)
    (h : d.acreedor ≠ .tercero) : ¬ d.Deducible := by
  rintro ⟨hacreedor, -⟩
  exact h hacreedor

/-- [RISD 32.1] Una deuda cuya existencia no se acredita no es deducible, salvo que sea una de las
cantidades que el art. 32.2 declara deducibles en especial. -/
theorem una_deuda_no_acreditada_no_se_deduce (d : DeudaDelCausante)
    (h : d.acreditacion = .noAcreditada)
    (hno322 : ¬ d.EsTributoOSeguridadSocialSatisfechaPorLosHerederos) : ¬ d.Deducible := by
  rintro ⟨-, hacreditacion | h322⟩
  · exact hacreditacion h
  · exact hno322 h322

/-- [RISD 32.2] Un tributo o una deuda de la Seguridad Social que no satisfacen los herederos, albaceas o
administradores no es cantidad del apartado 2. -/
theorem sin_los_herederos_el_tributo_no_es_cantidad_del_articulo_32_2 (d : DeudaDelCausante)
    (h : d.satisfechaPorLosHerederosAlbaceasOAdministradores = false) :
    ¬ d.EsTributoOSeguridadSocialSatisfechaPorLosHerederos := by
  rintro ⟨-, hsatisfecha⟩
  rw [h] at hsatisfecha
  exact absurd hsatisfecha (by decide)

/-- [RISD 32.2] Que la liquidación del tributo o de la Seguridad Social se haya girado después del
fallecimiento no impide la deducción de la deuda. -/
theorem un_tributo_satisfecho_por_los_herederos_se_deduce_aunque_se_gire_tras_el_fallecimiento
    (d : DeudaDelCausante) (hacreedor : d.acreedor = .tercero)
    (h322 : d.EsTributoOSeguridadSocialSatisfechaPorLosHerederos) :
    ({ d with giradaDespuesDelFallecimiento := true } : DeudaDelCausante).Deducible :=
  ⟨hacreedor, Or.inr h322⟩

/-- [RISD 32.1] [RISD 32.2] La liquidación girada después del fallecimiento no impide la deducción de una
deuda que ya lo era: la fecha de la liquidación no es requisito de ninguno de los dos apartados. -/
theorem la_liquidacion_posterior_al_fallecimiento_no_impide_la_deduccion (d : DeudaDelCausante)
    (h : d.Deducible) :
    ({ d with giradaDespuesDelFallecimiento := true } : DeudaDelCausante).Deducible := by
  obtain ⟨hacreedor, hacreditacion | h322⟩ := h
  · exact ⟨hacreedor, Or.inl hacreditacion⟩
  · exact ⟨hacreedor, Or.inr h322⟩

/-! ## Gastos deducibles (art. 33) -/

/-- [RISD 33.1] Clase de gasto. -/
inductive ClaseDeGasto where
  /-- [RISD 33.1.a)] Gastos del litigio en interés común de todos los herederos. -/
  | litigio
  /-- [RISD 33.1.a)] Gastos de arbitraje. -/
  | arbitraje
  /-- [RISD 33.1.b)] Gastos de última enfermedad. -/
  | ultimaEnfermedad
  /-- [RISD 33.1.c)] Gastos de entierro y funeral. -/
  | entierroYFuneral
  /-- [RISD 33.2] Gastos de administración del caudal relicto. -/
  | administracionDelCaudalRelicto
  deriving DecidableEq, Repr

/-- [RISD 33.1] Gasto del caudal hereditario. -/
structure Gasto where
  clase : ClaseDeGasto := .administracionDelCaudalRelicto
  /-- Consta debidamente probado. -/
  justificado : Bool := false
  /-- [RISD 33.1.a)] Se ocasionó en interés común de todos los herederos. -/
  interesComunDeTodosLosHerederos : Bool := false
  /-- [RISD 33.1.b)] Satisfecho por los herederos. -/
  satisfechoPorLosHerederos : Bool := false
  /-- [RISD 33.1.c)] Guarda la debida proporción con el caudal hereditario, conforme a los usos y
  costumbres de cada localidad. -/
  guardaLaDebidaProporcion : Bool := true
  importe : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 33.1] [RISD 33.2] Deducción del gasto: los del litigio y el arbitraje requieren interés común
de todos los herederos y prueba con testimonio; los de última enfermedad, estar satisfechos por los
herederos y justificarse; los de entierro y funeral, justificarse y guardar la debida proporción; los de
administración del caudal relicto no se deducen nunca.

Interpretación: el gasto del litigio solo nace cuando la testamentaria o el abintestato «adquieran carácter
litigioso»; la clase `.litigio` presupone ya ese carácter, de modo que `Gasto.Deducible` no lo vuelve a
exigir. El Reglamento no dice qué convierte la testamentaria en litigiosa ni quién lo aprecia, de modo que
el modelo no puede comprobarlo: solo ve un gasto que se dice ocasionado en el litigio.
Caso: una comunidad hereditaria pacífica encarga un dictamen sobre la interpretación del testamento —gasto
en interés común de todos los herederos y justificado—; no es gasto del art. 33.1.a) porque no hay
testamentaria litigiosa, y el modelo, que no ve el proceso, lo admitiría como tal.
Fuente: RISD art. 33.1.a) (BOE-A-1991-27678), que exige el carácter litigioso sin definirlo.

Simplificación: el campo `justificado` recoge la prueba que el precepto pide, pero el Reglamento pide para
los gastos del litigio «testimonio de los autos» y para los de arbitraje «testimonio de las actuaciones»,
prueba cualificada, mientras que de los de última enfermedad, entierro y funeral solo dice que «se
justifiquen». El modelo no distingue grados de prueba porque el Reglamento no dice qué otro medio acredita
el gasto del litigio cuando el testimonio no lo acompaña.
Caso: una minuta de abogado por la defensa de la testamentaria, pagada y con factura —justificada—, pero
sin testimonio de los autos: el art. 33.1.a) no la admite y el modelo la deduce.
Fuente: RISD art. 33.1.a), b) y c) (BOE-A-1991-27678). -/
def Gasto.Deducible (g : Gasto) : Prop :=
  g.justificado = true ∧
    match g.clase with
    | .litigio => g.interesComunDeTodosLosHerederos = true
    | .arbitraje => g.interesComunDeTodosLosHerederos = true
    | .ultimaEnfermedad => g.satisfechoPorLosHerederos = true
    | .entierroYFuneral => g.guardaLaDebidaProporcion = true
    | .administracionDelCaudalRelicto => False

instance (g : Gasto) : Decidable g.Deducible := by unfold Gasto.Deducible; split <;> infer_instance

/-- [RISD 33.1] Importe deducible del gasto: lo que el gasto importa si es deducible, y nada si no. -/
def Gasto.importeDeducible (g : Gasto) : Centimos :=
  if g.Deducible then g.importe else 0

example : Gasto.Deducible { clase := .ultimaEnfermedad, justificado := true, satisfechoPorLosHerederos := true } := by
  decide
/-- [RISD 33.1.c)] Los gastos de entierro que no guarden la debida proporción con el caudal no se
deducen. -/
example : ¬ Gasto.Deducible
    { clase := .entierroYFuneral, justificado := true, guardaLaDebidaProporcion := false } := by decide

/-- [RISD 33.2] «No serán deducibles los gastos que tengan su causa en la administración del caudal
relicto», aunque estén justificados. -/
theorem los_gastos_de_administracion_del_caudal_no_se_deducen (importe : Centimos) :
    ¬ Gasto.Deducible
      { clase := .administracionDelCaudalRelicto, justificado := true, importe := importe } := by
  intro h
  exact h.2

/-- [RISD 33.1] Sin justificación no se deduce gasto alguno. -/
theorem sin_justificacion_no_se_deduce_ningun_gasto (g : Gasto) (h : g.justificado = false) :
    g.importeDeducible = 0 := by
  unfold Gasto.importeDeducible
  rw [ite_eq_right (by simp [Gasto.Deducible, h])]

/-! ## Ajuar doméstico (art. 34) -/

/-- [LISD 15] Porcentaje del ajuar doméstico: el tres por ciento del caudal relicto. -/
def porcentajeDelAjuar : PuntosBasicos := 300

/-- [RISD 34.3] Partidas del caudal relicto que el precepto manda tener en cuenta al calcular el ajuar en
función de porcentajes: el inventario de los bienes relictos y las tres magnitudes que excluye de la base.
El `Caudal` del art. 23 no sirve para esto, porque suma el propio ajuar —que es justamente lo que se
calcula— y no tiene donaciones acumuladas ni seguros sobre la vida. -/
structure CaudalRelicto where
  /-- Valor de los bienes y derechos del inventario. -/
  bienesInventariados : Centimos := 0
  /-- [RISD 34.3] «el valor de los bienes adicionados en virtud de lo dispuesto en los artículos 25 a 28 de
  este Reglamento». -/
  bienesAdicionados : Centimos := 0
  /-- [RISD 34.3] «ni, en su caso, el de las donaciones acumuladas». -/
  donacionesAcumuladas : Centimos := 0
  /-- [RISD 34.3] «así como tampoco el importe de las cantidades que procedan de seguros sobre la vida
  contratados por el causante si el seguro es individual o el de los seguros en que figure como asegurado si
  fuere colectivo». -/
  segurosDeVida : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 34.3] Caudal relicto tal como resulta de la suma de sus partidas. -/
def CaudalRelicto.total (r : CaudalRelicto) : Centimos :=
  r.bienesInventariados + r.bienesAdicionados + r.donacionesAcumuladas + r.segurosDeVida

/-- [RISD 34.3] «Para el cálculo del ajuar doméstico en función de porcentajes sobre el resto del caudal
relicto, no se incluirá en éste el valor de los bienes adicionados en virtud de lo dispuesto en los
artículos 25 a 28 de este Reglamento ni, en su caso, el de las donaciones acumuladas, así como tampoco el
importe de las cantidades que procedan de seguros sobre la vida [...]»: la base es el caudal relicto sin
esas tres partidas. -/
def baseDelAjuar (r : CaudalRelicto) : Centimos :=
  restarTruncado
    (restarTruncado (restarTruncado r.total r.bienesAdicionados) r.donacionesAcumuladas) r.segurosDeVida

/-- [RISD 34.2] [LISD 15] Ajuar que resulta de aplicar el porcentaje a la base del art. 34.3. -/
def ajuarSegunLaRegla (base : Centimos) : Centimos :=
  aplicarPuntosBasicos base porcentajeDelAjuar

/-- [RISD 34.1] [RISD 34.2] Manifestación y prueba de los interesados sobre el ajuar. -/
inductive PruebaDelAjuar where
  /-- Sin prueba: se aplica el 3 %, salvo valor declarado superior. -/
  | sinPrueba
  /-- [RISD 34.1] «Salvo que los interesados acreditaren fehacientemente su inexistencia». -/
  | inexistenciaAcreditada
  /-- [RISD 34.2] «Salvo que el inferior declarado se acredite fehacientemente». -/
  | valorInferiorAcreditado (importe : Centimos)
  deriving DecidableEq, Repr

/-- [RISD 34.2] «El ajuar doméstico se estimará en el valor declarado, siempre que sea superior al que
resulte de la aplicación de la regla [...] En otro caso, se estimará en el que resulte de esta regla,
salvo que el inferior declarado se acredite fehacientemente». -/
def valorDeclaradoDelAjuar (base declarado : Centimos) (prueba : PruebaDelAjuar) : Centimos :=
  match prueba with
  | .inexistenciaAcreditada => 0
  | .valorInferiorAcreditado importe => minCentimos importe (ajuarSegunLaRegla base)
  | .sinPrueba => maxCentimos (ajuarSegunLaRegla base) declarado

/-- [RISD 34.1] Ajuar que la oficina gestora adiciona de oficio cuando no está en el inventario: solo la
prueba fehaciente de inexistencia lo evita. -/
def ajuarQueSeAdicionaDeOficio (incluidoEnElInventario : Bool) (prueba : PruebaDelAjuar)
    (ajuarSegunLaReglaBase : Centimos) : Centimos :=
  match prueba with
  | .inexistenciaAcreditada => 0
  | _ => if incluidoEnElInventario then 0 else ajuarSegunLaReglaBase

/-- [RISD 34.3] Acreditación del valor de los bienes que deben entregarse al cónyuge sobreviviente. -/
inductive AcreditacionDelConyuge where
  /-- Sin acreditación: el 3 % del valor catastral de la vivienda habitual del matrimonio. -/
  | sinAcreditacion
  /-- Los interesados acreditan fehacientemente un valor superior. -/
  | acreditadoSuperior (importe : Centimos)
  deriving DecidableEq, Repr

/-- [RISD 34.3] «El valor del ajuar doméstico así calculado se minorará en el de los bienes que, por
disposición del artículo 1.321 del Código Civil [...] deben entregarse al cónyuge sobreviviente, cuyo
valor se fijará en el 3 por 100 del valor catastral de la vivienda habitual del matrimonio, salvo que los
interesados acrediten fehacientemente uno superior». -/
def valorDeLosBienesDelConyuge (valorCatastralDeLaViviendaHabitual : Centimos)
    (a : AcreditacionDelConyuge) : Centimos :=
  match a with
  | .sinAcreditacion => aplicarPuntosBasicos valorCatastralDeLaViviendaHabitual 300
  | .acreditadoSuperior importe =>
    maxCentimos (aplicarPuntosBasicos valorCatastralDeLaViviendaHabitual 300) importe

/-- [RISD 34.3] Ajuar que se imputa a los causahabientes después de minorarlo en lo que se entrega al
cónyuge sobreviviente. -/
def ajuarNeto (base declarado : Centimos) (prueba : PruebaDelAjuar)
    (valorCatastralDeLaViviendaHabitual : Centimos) (a : AcreditacionDelConyuge) : Centimos :=
  restarTruncado (valorDeclaradoDelAjuar base declarado prueba)
    (valorDeLosBienesDelConyuge valorCatastralDeLaViviendaHabitual a)

/-- [RISD 34.2] Un caudal relicto de 200.000 € da un ajuar de 6.000 €. -/
example : valorDeclaradoDelAjuar (euros 200000) 0 .sinPrueba = euros 6000 := by decide
/-- [RISD 34.2] El valor declarado superior sustituye al 3 %. -/
example : valorDeclaradoDelAjuar (euros 200000) (euros 9000) .sinPrueba = euros 9000 := by decide
/-- [RISD 34.2] Un valor declarado inferior, acreditado, rebaja el ajuar. -/
example : valorDeclaradoDelAjuar (euros 200000) 0 (.valorInferiorAcreditado (euros 4000)) =
    euros 4000 := by decide
/-- [RISD 34.3] Ajuar neto de un caudal de 200.000 € con vivienda habitual de 100.000 € de valor
catastral: 6.000 € menos el 3 % del catastro, 3.000 €. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba (euros 100000) .sinAcreditacion = euros 3000 := by decide
/-- [RISD 34.3] Si los interesados acreditan que los bienes entregados al cónyuge valen 5.000 €, el ajuar
neto baja a 1.000 €. -/
example : ajuarNeto (euros 200000) 0 .sinPrueba (euros 100000)
    (.acreditadoSuperior (euros 5000)) = euros 1000 := by decide
/-- [RISD 34.1] La inexistencia acreditada deja el ajuar en cero. -/
example : valorDeclaradoDelAjuar (euros 200000) (euros 9000) .inexistenciaAcreditada = 0 := by decide
/-- [RISD 34.3] Inventario de 200.000 €, 40.000 € de bienes adicionados, 30.000 € de donaciones
acumuladas y 50.000 € de seguros de vida: la base del ajuar son los 200.000 € del inventario y no los
80.000 € que quedan al restar tres partidas que el inventario no contiene. -/
example :
    baseDelAjuar
      { bienesInventariados := euros 200000, bienesAdicionados := euros 40000,
        donacionesAcumuladas := euros 30000, segurosDeVida := euros 50000 } = euros 200000 := by
  decide
/-- [RISD 34.3] Continuando el caso anterior con vivienda habitual de 100.000 € de valor catastral: el
ajuar doméstico es el 3 % de 200.000 €, 6.000 €, y el neto para los causahabientes, descontados los 3.000 €
del cónyuge, 3.000 €. -/
example :
    ajuarNeto
      (baseDelAjuar
        { bienesInventariados := euros 200000, bienesAdicionados := euros 40000,
          donacionesAcumuladas := euros 30000, segurosDeVida := euros 50000 })
      0 .sinPrueba (euros 100000) .sinAcreditacion = euros 3000 := by
  decide

/-- [RISD 34.2] Declarar un valor inferior al de la regla sin acreditarlo no rebaja el ajuar: la ley solo
admite el valor superior que se declare y el inferior que se pruebe. -/
theorem el_inferior_declarado_sin_prueba_no_rebaja_el_ajuar (base declarado : Centimos)
    (h : declarado ≤ ajuarSegunLaRegla base) :
    valorDeclaradoDelAjuar base declarado .sinPrueba = ajuarSegunLaRegla base := by
  unfold valorDeclaradoDelAjuar
  exact maxCentimos_es_el_izquierdo (ajuarSegunLaRegla base) declarado h

/-- [RISD 34.1] Sin prueba de inexistencia, el ajuar se adiciona de oficio aunque no figure en el
inventario. -/
theorem sin_prueba_de_inexistencia_se_adiciona_de_oficio (ajuar : Centimos) (h : ajuar ≠ 0) :
    ajuarQueSeAdicionaDeOficio false .sinPrueba ajuar ≠ 0 := by
  unfold ajuarQueSeAdicionaDeOficio
  simpa using h

/-- Aritmética de la base del ajuar: restar a una suma las tres últimas de sus cuatro partidas deja la
primera. -/
theorem restar_a_la_suma_las_partidas_excluidas (a b c d : Nat) :
    (a + b + c + d) - b - c - d = a := by
  omega

/-- Aritmética de la base del ajuar: la primera de cuatro partidas no supera su suma. -/
theorem la_primera_partida_no_supera_la_suma (a b c d : Nat) : a ≤ a + b + c + d := by
  omega

/-- [RISD 34.3] Excluidas las tres partidas que el precepto aparta, la base del porcentaje son los bienes
inventariados: ni los adicionados, ni las donaciones acumuladas, ni los seguros de vida entran en ella, y
nada más se resta. -/
theorem la_base_del_ajuar_es_el_inventario (r : CaudalRelicto) :
    baseDelAjuar r = r.bienesInventariados := by
  simpa [baseDelAjuar, CaudalRelicto.total, restarTruncado] using
    restar_a_la_suma_las_partidas_excluidas r.bienesInventariados r.bienesAdicionados
      r.donacionesAcumuladas r.segurosDeVida

/-- [RISD 34.3] Los bienes adicionados, las donaciones acumuladas y los seguros de vida no engordan la
base del ajuar: excluirlos nunca aumenta el ajuar. -/
theorem excluir_los_adicionados_y_las_donaciones_no_aumenta_el_ajuar (r : CaudalRelicto) :
    ajuarSegunLaRegla (baseDelAjuar r) ≤ ajuarSegunLaRegla r.total := by
  rw [la_base_del_ajuar_es_el_inventario]
  refine aplicarPuntosBasicos_monotono_en_la_base _ _ porcentajeDelAjuar ?_
  unfold CaudalRelicto.total
  exact la_primera_partida_no_supera_la_suma _ _ _ _

/-- [RISD 34.3] El valor de los bienes entregados al cónyuge sobreviviente nunca baja del 3 por 100 del
valor catastral de la vivienda habitual. -/
theorem el_valor_del_conyuge_no_baja_del_tres_por_ciento (catastral acreditado : Centimos) :
    aplicarPuntosBasicos catastral 300 ≤
      valorDeLosBienesDelConyuge catastral (.acreditadoSuperior acreditado) :=
  le_maximo_izquierda _ _

/-- [RISD 34.3] La minoración por lo que se entrega al cónyuge reduce el ajuar sin hacerlo negativo. -/
theorem la_parte_del_conyuge_minora_el_ajuar_sin_hacerlo_negativo (base declarado catastral : Centimos)
    (prueba : PruebaDelAjuar) (a : AcreditacionDelConyuge) :
    ajuarNeto base declarado prueba catastral a ≤ valorDeclaradoDelAjuar base declarado prueba := by
  unfold ajuarNeto restarTruncado
  exact Nat.sub_le _ _

/-! ## Caudal hereditario y valor neto de la participación individual (arts. 22 a 24) -/

/-- [RISD 23] Caudal hereditario del causante. -/
structure Caudal where
  /-- Valor de los bienes y derechos inventariados. -/
  bienesInventariados : Centimos := 0
  /-- [RISD 23.1.a)] Integrantes del ajuar doméstico, aunque no se hayan declarado. -/
  ajuar : Centimos := 0
  /-- [RISD 23.1.b)] Bienes adicionados por las presunciones de los arts. 25 a 28. -/
  bienesAdicionados : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 23.1] El caudal hereditario incluye también el ajuar y los bienes adicionados. -/
def Caudal.total (c : Caudal) : Centimos := c.bienesInventariados + c.ajuar + c.bienesAdicionados

/-- [RISD 23.1.a)] El ajuar entra en el caudal aunque los interesados no lo hayan declarado: si no está
en el inventario, la oficina gestora lo adiciona. -/
theorem el_ajuar_forma_parte_del_caudal (c : Caudal) : c.ajuar ≤ c.total := by
  unfold Caudal.total
  exact Nat.le_trans (Nat.le_add_left c.ajuar c.bienesInventariados) (Nat.le_add_right _ _)

/-- [RISD 23.2] Situación del causahabiente a efectos del ajuar y de los bienes adicionados. -/
structure Causahabiente where
  /-- El testador le atribuyó bienes determinados con exclusión de cualesquiera otros del caudal. -/
  bienesDeterminadosConExclusionDeLosDemas : Bool := false
  /-- Además, tiene una participación en el resto de la masa hereditaria. -/
  participaEnElRestoDeLaMasa : Bool := false
  /-- Proporción que le corresponde en el resto de la masa hereditaria (100 % = 10000). -/
  proporcionEnElResto : PuntosBasicos := 10000
  deriving DecidableEq, Repr

/-- [RISD 23.2] «Lo dispuesto en el número anterior no se aplicará para determinar la participación
individual de aquellos causahabientes a quienes el testador hubiese atribuido bienes determinados con
exclusión de cualesquiera otros del caudal hereditario. En el caso de que les atribuyera bienes
determinados y una participación en el resto de la masa hereditaria, se les computará la parte del ajuar
y de bienes adicionados que proporcionalmente les corresponda». -/
def imputacionDelAjuarYAdicionados (c : Causahabiente) (importe : Centimos) : Centimos :=
  if c.bienesDeterminadosConExclusionDeLosDemas then
    (if c.participaEnElRestoDeLaMasa then aplicarPuntosBasicos importe c.proporcionEnElResto else 0)
  else importe

/-- [RISD 23.2] Al causahabiente con bienes determinados y sin participación en el resto no se le imputa
ajuar doméstico ni bienes adicionados. -/
theorem al_causahabiente_con_bienes_determinados_no_se_le_imputa_el_ajuar (importe : Centimos) :
    imputacionDelAjuarYAdicionados
      { bienesDeterminadosConExclusionDeLosDemas := true, participaEnElRestoDeLaMasa := false } importe =
      0 := by
  unfold imputacionDelAjuarYAdicionados
  rw [ite_eq_left rfl, ite_eq_right (by simp)]

/-- [RISD 23.2] Si además participa en el resto de la masa, se le computa la parte proporcional. -/
theorem al_causahabiente_con_participacion_en_el_resto_se_le_imputa_la_parte_proporcional
    (importe : Centimos) (proporcion : PuntosBasicos) :
    imputacionDelAjuarYAdicionados
      { bienesDeterminadosConExclusionDeLosDemas := true, participaEnElRestoDeLaMasa := true,
        proporcionEnElResto := proporcion } importe =
      aplicarPuntosBasicos importe proporcion := by
  unfold imputacionDelAjuarYAdicionados
  rw [ite_eq_left rfl, ite_eq_left rfl]

/-- [RISD 23.3] «En el caso de los legados a que se refiere el artículo 16.3 de este Reglamento, el importe del
Impuesto no incrementará la base imponible de la liquidación a girar a cargo del legatario, pero, en ningún
caso, será deducible a los efectos de determinar la de los demás causahabientes». -/
def baseDelLegatario (valorDelLegado _impuestoQueSatisfaceElLegatario : Centimos) : Centimos :=
  valorDelLegado

/-- [RISD 23.3] Base de los demás causahabientes, que no se minora en el Impuesto satisfecho por el
legatario. -/
def baseDeLosDemasCausahabientes (valorQueLesCorresponde _impuestoSatisfechoPorElLegatario : Centimos) :
    Centimos :=
  valorQueLesCorresponde

/-- [RISD 23.3] El Impuesto que satisface el legatario no altera ninguna base: ni la suya, porque no la
incrementa, ni la de los demás, porque no se les deduce. -/
theorem el_impuesto_del_legatario_no_altera_ninguna_base (valor impuesto : Centimos) :
    baseDelLegatario valor impuesto = baseDelLegatario valor 0 ∧
      baseDeLosDemasCausahabientes valor impuesto = baseDeLosDemasCausahabientes valor 0 := ⟨rfl, rfl⟩

/-- [RISD 22] [RISD 24.1] Valor de los bienes y derechos y deducciones de una participación individual. -/
structure Participacion where
  /-- Valor real de los bienes y derechos adquiridos. -/
  valorDeLosBienes : Centimos := 0
  /-- [RISD 24.1.a)] Cargas o gravámenes deducibles que pesan sobre ellos. -/
  cargasDeducibles : Centimos := 0
  /-- [RISD 24.1.b)] Deudas que reúnen las condiciones para su deducción. -/
  deudasDeducibles : Centimos := 0
  /-- [RISD 24.1.d)] Gastos deducibles. -/
  gastosDeducibles : Centimos := 0
  /-- [RISD 24.1.c)] Proporción del valor que disfruta de un beneficio fiscal en su adquisición. -/
  proporcionDelBeneficioFiscal : PuntosBasicos := 0
  deriving DecidableEq, Repr

/-- [RISD 24.1.c)] Parte del valor que no se computa por disfrutar de un beneficio fiscal. -/
def Participacion.descuentoPorBeneficioFiscal (p : Participacion) : Centimos :=
  aplicarPuntosBasicos p.valorDeLosBienes p.proporcionDelBeneficioFiscal

/-- [RISD 24.1] Suma de las deducciones de la participación individual. -/
def Participacion.totalDeducciones (p : Participacion) : Centimos :=
  p.cargasDeducibles + p.deudasDeducibles + p.gastosDeducibles + p.descuentoPorBeneficioFiscal

/-- [RISD 22] «Constituye la base imponible del Impuesto el valor neto de la participación individual de
cada causahabiente en el caudal hereditario, entendiéndose como tal el valor real de los bienes y
derechos adquiridos minorado por las cargas o gravámenes, deudas y gastos que fueren deducibles». -/
def valorNeto (p : Participacion) : Centimos :=
  restarTruncado p.valorDeLosBienes p.totalDeducciones

/-- [RISD 24.1] El orden en que se aplican las deducciones no altera el valor neto: minorar el valor por
la suma de las deducciones es lo mismo que irlas restando una a una. -/
theorem el_orden_de_las_deducciones_no_altera_el_valor_neto (p : Participacion) :
    valorNeto p =
      restarTruncado
        (restarTruncado (restarTruncado (restarTruncado p.valorDeLosBienes p.cargasDeducibles)
          p.deudasDeducibles) p.gastosDeducibles) (p.descuentoPorBeneficioFiscal) := by
  unfold valorNeto Participacion.totalDeducciones Participacion.descuentoPorBeneficioFiscal
    restarTruncado
  rw [Nat.sub_sub, Nat.sub_sub, Nat.sub_sub]
  rw [Nat.add_assoc, Nat.add_assoc]

/-- [RISD 22] El valor neto nunca supera el valor real de los bienes y derechos. -/
theorem el_valor_neto_no_supera_el_valor_real (p : Participacion) :
    valorNeto p ≤ p.valorDeLosBienes := by
  unfold valorNeto restarTruncado
  exact Nat.sub_le _ _

/-- [RISD 24.2] «Cuando los bienes afectados por la carga o los que disfruten del beneficio fiscal en su
adquisición hayan sido atribuidos por el testador en favor de persona determinada o cuando, por
disposición del mismo, el pago de la deuda quede a cargo de uno de los causahabientes, la deducción
afectará sólo a la persona o causahabiente de que se trate»: la deducción solo minora la base de quien
recibió el bien gravado. -/
def deduccionQueAfectaAlCausahabiente (cargas : Centimos) (leFueAtribuidoElBien : Bool) : Centimos :=
  if leFueAtribuidoElBien then cargas else 0

/-- [RISD 24.2] A quien no se le atribuyó el bien gravado no le minora la carga: su valor neto es el
valor de sus bienes. -/
theorem a_quien_no_se_le_atribuyo_el_bien_no_le_afecta_la_deduccion (cargas : Centimos) :
    deduccionQueAfectaAlCausahabiente cargas false = 0 := by
  unfold deduccionQueAfectaAlCausahabiente
  rw [ite_eq_right (by simp)]

/-- [RISD 24.2] La deducción de la carga minora el valor neto solo de la persona a quien se atribuyó el
bien gravado. -/
theorem solo_el_causahabiente_del_bien_soporta_la_carga (cargas : Centimos) (h : 0 < cargas) :
    deduccionQueAfectaAlCausahabiente cargas true ≠
      deduccionQueAfectaAlCausahabiente cargas false := by
  unfold deduccionQueAfectaAlCausahabiente
  rw [ite_eq_left rfl, ite_eq_right (by simp)]
  exact Nat.pos_iff_ne_zero.mp h

/-! ## Adquisiciones «inter vivos»: base, cargas y deudas (arts. 35 a 37) -/

/-- [RISD 35] «En las donaciones y demás transmisiones lucrativas "ínter vivos" equiparables,
constituirá la base imponible el valor neto de los bienes y derechos adquiridos, entendiéndose como tal
el valor real de los bienes y derechos minorado por las cargas y deudas que fueren deducibles». -/
def valorNetoEnDonacion (valorReal cargasDeducibles deudasDeducibles : Centimos) : Centimos :=
  restarTruncado (restarTruncado valorReal cargasDeducibles) deudasDeducibles

/-- [RISD 36.1] «Únicamente serán deducibles las cargas o gravámenes que reúnan los requisitos
establecidos en el artículo 31.1»: en las donaciones rigen los mismos requisitos que en las adquisiciones
por causa de muerte. -/
def cargaDeducibleEnDonacion (c : Carga) : Prop := c.Deducible

instance (c : Carga) : Decidable (cargaDeducibleEnDonacion c) := by
  unfold cargaDeducibleEnDonacion; infer_instance

/-- [RISD 36.1] Una carga es deducible en la donación exactamente cuando lo es por causa de muerte: el
art. 36.1 se remite al art. 31.1. -/
theorem la_carga_deducible_en_la_donacion_es_la_deducible_mortis_causa (c : Carga) :
    cargaDeducibleEnDonacion c ↔ c.Deducible := Iff.rfl

/-- [RISD 36.2] «En la deducción de estas cargas serán aplicables las reglas de los apartados 2, 3 y 4 del
mismo artículo 31»: también en las donaciones, la carga cuya duración no consta se considera ilimitada. -/
def duracionConsideradaEnDonacion (c : Carga) (aniosQueConstan : Nat) : DuracionDeLaCarga :=
  c.duracionAplicable aniosQueConstan

/-- [RISD 36.2] La duración de la carga se computa igual en la donación y por causa de muerte: el art. 36.2
se remite al art. 31. -/
theorem la_duracion_de_la_carga_se_computa_igual_en_la_donacion (c : Carga) (anios : Nat) :
    duracionConsideradaEnDonacion c anios =
      duracionConsiderada c.constaDuracionEnLosDocumentos anios := rfl

/-- [RISD 37.1] Deuda del donante que se pretende deducir. -/
structure DeudaDelDonante where
  /-- Está garantizada con derecho real que recae sobre los mismos bienes o derechos adquiridos. -/
  garantizadaConDerechoRealSobreLosBienesAdquiridos : Bool := false
  /-- El adquirente asumió fehacientemente la obligación de pagar la deuda garantizada. -/
  elAdquirenteAsumioFehacientementeLaObligacion : Bool := false
  /-- La asunción se hizo con liberación del primitivo deudor. -/
  conLiberacionDelPrimitivoDeudor : Bool := false
  importe : Centimos := 0
  deriving DecidableEq, Repr

/-- [RISD 37.1] «Sólo se deducirá el importe de las deudas que estén garantizadas con derecho real que
recaiga sobre los mismos bienes o derechos adquiridos, siempre que el adquirente haya asumido
fehacientemente la obligación de pagar la deuda garantizada con liberación del primitivo deudor». -/
def DeudaDelDonante.Deducible (d : DeudaDelDonante) : Prop :=
  d.garantizadaConDerechoRealSobreLosBienesAdquiridos = true ∧
    d.elAdquirenteAsumioFehacientementeLaObligacion = true ∧
      d.conLiberacionDelPrimitivoDeudor = true

instance (d : DeudaDelDonante) : Decidable d.Deducible := by
  unfold DeudaDelDonante.Deducible; infer_instance

/-- [RISD 37.1] «Si no asumiese fehacientemente esta obligación no será deducible el importe de la
deuda»: sin asunción no hay deducción, aunque la deuda esté garantizada con derecho real. -/
theorem la_deuda_del_donante_sin_asuncion_no_se_deduce (d : DeudaDelDonante)
    (h : d.elAdquirenteAsumioFehacientementeLaObligacion = false) : ¬ d.Deducible := by
  rintro ⟨-, hasuncion, -⟩
  rw [h] at hasuncion
  exact absurd hasuncion (by decide)

/-- [RISD 37.2] «Este plazo no admitirá interrupciones»: el plazo para acreditar el pago de la deuda por
el adquirente es de cinco años. -/
def aniosParaAcreditarElPagoDeLaDeudaDelDonante : Nat := 5

/-- [RISD 37.2] Derecho a la devolución de la porción de Impuesto correspondiente a la deuda pagada por el
adquirente, acreditada dentro del plazo de cinco años. -/
def DeudaDelDonante.DerechoADevolucion (d : DeudaDelDonante) (mesesTranscurridos : Nat)
    (elAdquirenteAcreditoElPago : Bool) : Prop :=
  d.elAdquirenteAsumioFehacientementeLaObligacion = false ∧ elAdquirenteAcreditoElPago = true ∧
    mesesTranscurridos ≤ 12 * aniosParaAcreditarElPagoDeLaDeudaDelDonante

instance (d : DeudaDelDonante) (m : Nat) (b : Bool) : Decidable (d.DerechoADevolucion m b) := by
  unfold DeudaDelDonante.DerechoADevolucion; infer_instance

/-- [RISD 37.1] [RISD 37.2] La deducción y la devolución son alternativas: si el adquirente asumió la
deuda, la deduce y no tiene derecho a la devolución; si no la asumió, no la deduce y puede acreditar el
pago para recuperar la porción de Impuesto. -/
theorem la_deduccion_y_la_devolucion_son_alternativas (d : DeudaDelDonante) (meses : Nat) (pago : Bool) :
    ¬ (d.Deducible ∧ d.DerechoADevolucion meses pago) := by
  rintro ⟨hd, hdev⟩
  have hAsume : d.elAdquirenteAsumioFehacientementeLaObligacion = true := hd.2.1
  rw [hdev.1] at hAsume
  exact absurd hAsume (by decide)

/-- [RISD 37.2] Sin interrupciones, el plazo de la devolución no se alarga: pasados los cinco años no
cabe acreditar el pago. -/
theorem pasado_el_plazo_no_cabe_la_devolucion (d : DeudaDelDonante) (meses : Nat)
    (h : 12 * aniosParaAcreditarElPagoDeLaDeudaDelDonante < meses) :
    ¬ d.DerechoADevolucion meses true := by
  rintro ⟨-, -, hplazo⟩
  omega

/-! ## Acumulación de donaciones entre sí (art. 60) -/

/-- [RISD 60.1] Donación que se pretende acumular a la actual. -/
structure DonacionAcumulable where
  /-- Se otorgó por el mismo donante. -/
  mismoDonante : Bool := true
  /-- Se otorgó al mismo donatario. -/
  mismoDonatario : Bool := true
  /-- Fecha de la donación anterior. -/
  anterior : Dia := 0
  /-- Fecha de la donación actual. -/
  actual : Dia := 0
  /-- [RISD 60.3] Por la donación anterior se satisfizo el Impuesto sobre Sucesiones y Donaciones. -/
  satisfechoElImpuesto : Bool := true
  deriving DecidableEq, Repr

/-- [RISD 60.1] [RISD 60.2] Plazo de acumulación entre donaciones: tres años, que son treinta y seis
meses de fecha a fecha. -/
def mesesDeAcumulacionEntreDonaciones : Nat := 36

/-- [RISD 60.1] [RISD 60.2] «Las donaciones que se otorguen por un mismo donante a un mismo donatario
dentro del plazo de tres años, a contar desde la fecha de cada una, se considerarán como una sola
transmisión»: la acumulación se practica sumando el valor de los bienes donados en los tres años
anteriores a la fecha de la donación actual. -/
def DonacionAcumulable.SeAcumula (cal : Calendario) (d : DonacionAcumulable) : Prop :=
  d.mismoDonante = true ∧ d.mismoDonatario = true ∧
    DentroDeMeses cal d.anterior d.actual mesesDeAcumulacionEntreDonaciones

instance (cal : Calendario) (d : DonacionAcumulable) : Decidable (d.SeAcumula cal) := by
  unfold DonacionAcumulable.SeAcumula; infer_instance

/-- [RISD 60.1] Una donación de 1.080 días antes —tres años de treinta días— se acumula: está dentro del
plazo. -/
example : (DonacionAcumulable.mk true true 0 1080 true).SeAcumula Calendario.conFinesDeSemana := by
  decide
/-- [RISD 60.1] Un día más tarde, ya no se acumula. -/
example : ¬ (DonacionAcumulable.mk true true 0 1081 true).SeAcumula Calendario.conFinesDeSemana := by
  decide
/-- [RISD 60.1] Donaciones de donantes distintos no se acumulan aunque estén dentro del plazo. -/
example : ¬ (DonacionAcumulable.mk false true 0 100 true).SeAcumula Calendario.conFinesDeSemana := by
  decide

/-- [RISD 60.1] Fuera del plazo de tres años no hay acumulación, por mucho que el donante y el donatario
sean los mismos. -/
theorem fuera_del_plazo_de_tres_anios_no_hay_acumulacion (cal : Calendario) (d : DonacionAcumulable)
    (h : ¬ DentroDeMeses cal d.anterior d.actual mesesDeAcumulacionEntreDonaciones) :
    ¬ d.SeAcumula cal := by
  rintro ⟨-, -, hplazo⟩
  exact h hplazo

/-- [RISD 60.1] Base de la acumulación: la suma de todas las bases imponibles. -/
def baseDeLaAcumulacion (basesAnteriores : List Centimos) (baseActual : Centimos) : Centimos :=
  sumaCentimos basesAnteriores + baseActual

/-- [RISD 60.5] [RISD 61.5] «Las donaciones acumuladas se computarán por el valor comprobado en su día para
las mismas, aunque hubiese variado en el momento de la acumulación». -/
def valorDeLaDonacionAcumulada (valorComprobadoEnSuDia _valorEnElMomentoDeLaAcumulacion : Centimos) :
    Centimos :=
  valorComprobadoEnSuDia

/-- [RISD 60.5] La variación posterior del valor no altera la base de la acumulación: se computa el valor
comprobado en su día. -/
theorem la_variacion_del_valor_no_altera_la_base_de_la_acumulacion (comprobado valorUno valorDos : Centimos) :
    baseDeLaAcumulacion [valorDeLaDonacionAcumulada comprobado valorUno] 0 =
      baseDeLaAcumulacion [valorDeLaDonacionAcumulada comprobado valorDos] 0 := rfl

/-- [RISD 60.3] [RISD 61.3] Importe a deducir por las cuotas satisfechas por las donaciones acumuladas: el
tipo medio efectivo de la liquidación por acumulación aplicado al valor comprobado en su día. -/
def deduccionPorLasCuotasSatisfechas (tipoMedio : PuntosBasicos)
    (valoresComprobados : List Centimos) : Centimos :=
  aplicarPuntosBasicos (sumaCentimos valoresComprobados) tipoMedio

/-- [RISD 60.3] «La deducción prevista en el párrafo anterior sólo procederá cuando por la donación o
donaciones anteriores que se acumulan se hubiese satisfecho el Impuesto». -/
def deduccionProcedente (seSatisfechoElImpuesto : Bool) (tipoMedio : PuntosBasicos)
    (valoresComprobados : List Centimos) : Centimos :=
  if seSatisfechoElImpuesto then deduccionPorLasCuotasSatisfechas tipoMedio valoresComprobados else 0

/-- [RISD 60.3] Si por las donaciones anteriores no se satisfizo el Impuesto, no hay nada que deducir. -/
theorem sin_impuesto_satisfecho_no_hay_deduccion (tipoMedio : PuntosBasicos)
    (valores : List Centimos) : deduccionProcedente false tipoMedio valores = 0 := by
  unfold deduccionProcedente
  rw [ite_eq_right (by simp)]

/-- [RISD 60.1] Cuota de la acumulación después de deducir las cuotas satisfechas con anterioridad: la
deducción no puede dejar la cuota en negativo. -/
def cuotaTrasLasCuotasSatisfechas (cuotaDeLaAcumulacion deduccion : Centimos) : Centimos :=
  restarTruncado cuotaDeLaAcumulacion deduccion

/-- [RISD 60.1] Si las cuotas satisfechas superan la cuota de la acumulación, la cuota queda en cero y no
en un importe negativo. -/
theorem la_deduccion_no_hace_negativa_la_cuota (cuota deduccion : Centimos) (h : cuota ≤ deduccion) :
    cuotaTrasLasCuotasSatisfechas cuota deduccion = 0 := by
  unfold cuotaTrasLasCuotasSatisfechas restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-- [RISD 60.4] [RISD 61.4] «Si la donación o donaciones anteriores se hubieren realizado por ambos cónyuges
de bienes comunes de la sociedad conyugal y la nueva la realizase uno solo de ellos de sus bienes privativos,
la acumulación afectará sólo a la parte proporcional del valor de la donación anterior imputable al
cónyuge nuevamente donante»; en la acumulación a la sucesión, «la parte proporcional de su valor imputable
al causante». -/
def parteImputableAlConyugeQueDona (importe : Centimos) (proporcionDelConyuge : PuntosBasicos) :
    Centimos :=
  aplicarPuntosBasicos importe proporcionDelConyuge

/-- [RISD 60.4] De una donación de bienes comunes hecha por los dos cónyuges solo se acumula la mitad si
la nueva donación la hace uno solo. -/
example : parteImputableAlConyugeQueDona (euros 100000) 5000 = euros 50000 := by decide

/-- [RISD 60.4] La parte que se acumula nunca supera el valor de la donación anterior. -/
theorem la_parte_acumulada_no_supera_la_donacion (importe : Centimos) (proporcion : PuntosBasicos)
    (h : proporcion ≤ 10000) : parteImputableAlConyugeQueDona importe proporcion ≤ importe :=
  aplicarPuntosBasicos_le_importe importe proporcion h

/-! ## Acumulación de donaciones a la herencia del donante (art. 61) -/

/-- [RISD 61.1] Plazo de acumulación a la sucesión según el Reglamento: cinco años. -/
def aniosDeAcumulacionALaSucesionEnElReglamento : Nat := 5

/-- [LISD 30.2] Plazo de acumulación a la sucesión según la Ley 29/1987: cuatro años. -/
def aniosDeAcumulacionALaSucesionEnLaLey : Nat := 4

/-- [RISD 61.1] [LISD 30.2] Plazo aplicable, según la fricción 1 del docstring del módulo: el de la ley o
el del Reglamento. -/
def aniosDeAcumulacionALaSucesion (c : Criterios := {}) : Nat :=
  if c.aniosDeAcumulacionALaSucesionLosDeLaLey then aniosDeAcumulacionALaSucesionEnLaLey
  else aniosDeAcumulacionALaSucesionEnElReglamento

/-- [RISD 61.1] [RISD 61.2] «En la sucesión que se cause por el donante a favor del donatario serán
acumulables a la base imponible de la sucesión la de las donaciones realizadas en los cinco años
anteriores al fallecimiento»: la acumulación se efectúa sumando el valor de los bienes donados en el
plazo anterior al devengo. -/
def SeAcumulaALaSucesion (cal : Calendario) (donacion sucesion : Dia) (c : Criterios := {}) : Prop :=
  DentroDeMeses cal donacion sucesion (12 * aniosDeAcumulacionALaSucesion c)

instance (cal : Calendario) (donacion sucesion : Dia) (c : Criterios) :
    Decidable (SeAcumulaALaSucesion cal donacion sucesion c) := by
  unfold SeAcumulaALaSucesion; infer_instance

/-- [RISD 61.1] Con el plazo de la ley, una donación de cuatro años antes se acumula a la sucesión. -/
example : SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1440 := by decide
/-- [RISD 61.1] Un día después de los cuatro años ya no se acumula con el plazo de la ley. -/
example : ¬ SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1441 := by decide
/-- [RISD 61.1] Con el plazo del Reglamento, la donación de cuatro años y un día sí se acumula. -/
example : SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1441
    { aniosDeAcumulacionALaSucesionLosDeLaLey := false } := by decide
/-- [RISD 61.1] [LISD 30.2] La fricción, en un caso: una donación de cuatro años y medio antes del
fallecimiento se acumula con el texto del Reglamento y no con el de la ley. -/
example : ¬ SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1600 ∧
    SeAcumulaALaSucesion Calendario.conFinesDeSemana 0 1600
      { aniosDeAcumulacionALaSucesionLosDeLaLey := false } := by decide

/-- [RISD 61.1] El plazo del Reglamento es más ancho que el de la ley: con la lectura de la ley, lo que se
acumula a la sucesión nunca supera lo que se acumularía con el texto reglamentario, siempre que el
calendario lleve de un plazo al otro. -/
theorem el_plazo_de_la_ley_es_mas_estrecho (cal : Calendario) (donacion sucesion : Dia)
    (h : cal.masMeses donacion (12 * aniosDeAcumulacionALaSucesionEnLaLey) ≤
      cal.masMeses donacion (12 * aniosDeAcumulacionALaSucesionEnElReglamento)) :
    SeAcumulaALaSucesion cal donacion sucesion →
      DentroDeMeses cal donacion sucesion (12 * aniosDeAcumulacionALaSucesionEnElReglamento) := by
  rintro ⟨hdesde, hhasta⟩
  exact ⟨hdesde, Nat.le_trans hhasta h⟩

/-- [RISD 60.1] [RISD 61.1] Lo que se acumula entre donaciones por el plazo de tres años se acumula
también a la sucesión, porque el plazo de cuatro o cinco años es más ancho. -/
theorem lo_acumulable_entre_donaciones_lo_es_a_la_sucesion (cal : Calendario) (a b : Dia)
    (c : Criterios) (h : (DonacionAcumulable.mk true true a b true).SeAcumula cal)
    (hcal : cal.masMeses a mesesDeAcumulacionEntreDonaciones ≤
      cal.masMeses a (12 * aniosDeAcumulacionALaSucesion c)) :
    SeAcumulaALaSucesion cal a b c := by
  obtain ⟨-, -, hdesde, hhasta⟩ := h
  exact ⟨hdesde, Nat.le_trans hhasta hcal⟩

/-- [RISD 61.1] «De la liquidación practicada por la sucesión será deducible, en su caso, el importe de lo
ingresado por las donaciones acumuladas». -/
def devolucionPorLasDonacionesAcumuladas (ingresadoPorLasDonaciones
    liquidacionDeLaSucesionYDonaciones : Centimos) : Centimos :=
  restarTruncado ingresadoPorLasDonaciones liquidacionDeLaSucesionYDonaciones

/-- [RISD 61.1] «Procediéndose a la devolución de todo o parte de lo ingresado por éstas cuando la suma de
sus importes sea superior al de la liquidación que se practique por la sucesión y las donaciones
acumuladas»: sin exceso no hay devolución. -/
theorem sin_exceso_no_hay_devolucion (ingresado liquidacion : Centimos) (h : ingresado ≤ liquidacion) :
    devolucionPorLasDonacionesAcumuladas ingresado liquidacion = 0 := by
  unfold devolucionPorLasDonacionesAcumuladas restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-- [RISD 61.1] Si lo ingresado por las donaciones supera la liquidación de la sucesión, se devuelve el
exceso. -/
example : devolucionPorLasDonacionesAcumuladas (euros 30000) (euros 20000) = euros 10000 := by decide

/-! ## Plazos de presentación (art. 67) -/

/-- [RISD 67.1] Clase de adquisición a efectos del plazo de presentación. -/
inductive Adquisicion where
  /-- [RISD 67.1.a)] Adquisiciones por causa de muerte, incluidas las de los beneficiarios de contratos de
  seguro de vida. -/
  | porCausaDeMuerte
  /-- [RISD 67.1.a)] «Las adquisiciones del usufructo pendientes del fallecimiento del usufructuario,
  aunque la desmembración del dominio se hubiese realizado por acto "inter vivos"». -/
  | usufructoPendienteDelFallecimiento
  /-- [RISD 67.1.b)] «En los demás supuestos». -/
  | interVivos
  deriving DecidableEq, Repr

/-- [RISD 67.1.a)] Meses del plazo de presentación de las adquisiciones por causa de muerte. -/
def mesesDelPlazoMortisCausa : Nat := 6

/-- [RISD 67.1.b)] Días hábiles del plazo de presentación de las demás adquisiciones. -/
def diasHabilesDelPlazoInterVivos : Nat := 30

/-- [RISD 67.1] Cómputo del plazo de presentación: en meses para las adquisiciones por causa de muerte, en
días hábiles para las demás. -/
structure ComputoDelPlazo where
  /-- Días hábiles del plazo; cero si el plazo se cuenta en meses. -/
  diasHabiles : Nat := 0
  /-- Meses del plazo; cero si el plazo se cuenta en días hábiles. -/
  meses : Nat := 0
  deriving DecidableEq, Repr

/-- [RISD 67.1] Plazo de presentación de cada clase de adquisición. -/
def computoDelPlazo : Adquisicion → ComputoDelPlazo
  | .porCausaDeMuerte => { meses := mesesDelPlazoMortisCausa }
  | .usufructoPendienteDelFallecimiento => { meses := mesesDelPlazoMortisCausa }
  | .interVivos => { diasHabiles := diasHabilesDelPlazoInterVivos }

/-- [RISD 67.1] Plazo de presentación, en meses o en días hábiles según la adquisición. -/
def EnPlazoDePresentacion (cal : Calendario) (a : Adquisicion) (inicio presentacion : Dia) : Prop :=
  match a with
  | .porCausaDeMuerte => DentroDeMeses cal inicio presentacion mesesDelPlazoMortisCausa
  | .usufructoPendienteDelFallecimiento => DentroDeMeses cal inicio presentacion mesesDelPlazoMortisCausa
  | .interVivos => DentroDeHabiles cal inicio presentacion diasHabilesDelPlazoInterVivos

instance (cal : Calendario) (a : Adquisicion) (inicio presentacion : Dia) :
    Decidable (EnPlazoDePresentacion cal a inicio presentacion) := by
  unfold EnPlazoDePresentacion; split <;> infer_instance

/-- [RISD 67.1.a)] Seis meses desde el fallecimiento: la presentación al día 180 de un calendario de meses
de treinta días está en plazo. -/
example : EnPlazoDePresentacion Calendario.conFinesDeSemana .porCausaDeMuerte 0 180 := by decide
/-- [RISD 67.1.a)] Al día 181, fuera de plazo. -/
example : ¬ EnPlazoDePresentacion Calendario.conFinesDeSemana .porCausaDeMuerte 0 181 := by decide
/-- [RISD 67.1.b)] Treinta días hábiles desde el día siguiente al del acto: al día 30, en plazo. -/
example : EnPlazoDePresentacion Calendario.conFinesDeSemana .interVivos 0 30 := by decide
/-- [RISD 67.1.b)] Al día 45 ya han transcurrido más de treinta días hábiles, aunque el día 30 lo fuera. -/
example : ¬ EnPlazoDePresentacion Calendario.conFinesDeSemana .interVivos 0 45 := by decide

/-- [RISD 67.1.a)] «El mismo plazo será aplicable a las adquisiciones del usufructo pendientes del
fallecimiento del usufructuario, aunque la desmembración del dominio se hubiese realizado por acto "inter
vivos"»: seis meses y no treinta días hábiles. -/
theorem el_usufructo_pendiente_tiene_el_plazo_de_seis_meses :
    computoDelPlazo .usufructoPendienteDelFallecimiento =
      computoDelPlazo .porCausaDeMuerte := rfl

/-- [RISD 67.1] Los dos plazos no se confunden: el de las adquisiciones «inter vivos» se cuenta en días
hábiles y el de las adquisiciones por causa de muerte en meses. -/
theorem los_dos_plazos_se_cuentan_en_unidades_distintas :
    (computoDelPlazo .interVivos).meses = 0 ∧ (computoDelPlazo .interVivos).diasHabiles = 30 ∧
      (computoDelPlazo .porCausaDeMuerte).diasHabiles = 0 ∧
        (computoDelPlazo .porCausaDeMuerte).meses = 6 := by decide

/-! ## Prórroga de los plazos de presentación (art. 68) -/

/-- [RISD 68] Solicitud de prórroga de los plazos de presentación. -/
structure SolicitudDeProrroga where
  /-- Día de presentación de la solicitud. -/
  fecha : Dia := 0
  /-- [RISD 68.2] La presentan los herederos, albaceas o administradores del caudal relicto. -/
  presentadaPorLosLegitimados : Bool := true
  /-- [RISD 68.3] Meses transcurridos desde la solicitud sin que se haya notificado acuerdo. -/
  mesesSinNotificarAcuerdo : Nat := 0
  /-- [RISD 68.5] Se denegó expresamente y se notificó el acuerdo al solicitante. -/
  denegadaYNotificada : Bool := false
  /-- [RISD 68.5] Días transcurridos desde el día siguiente al de la solicitud hasta el de la notificación
  del acuerdo denegatorio. -/
  diasHastaLaNotificacionDeLaDenegacion : Nat := 0
  deriving DecidableEq, Repr

/-- [RISD 68.2] [RISD 68.4] Meses del plazo de presentación dentro de los cuales ha de presentarse la
solicitud de prórroga: los cinco primeros. -/
def mesesParaSolicitarLaProrroga : Nat := 5

/-- [RISD 68.3] Mes transcurrido sin notificación de acuerdo que basta para entender concedida la prórroga. -/
def mesesParaEntenderConcedidaLaProrroga : Nat := 1

/-- [RISD 68.1] Meses de prórroga: «por un plazo igual al señalado para su presentación». -/
def mesesDeProrroga : Nat := mesesDelPlazoMortisCausa

/-- [RISD 68] Resultado de la solicitud de prórroga. -/
inductive ResultadoDeLaProrroga where
  /-- [RISD 68.4] Se presentó después de los cinco primeros meses: no se concede. -/
  | fueraDePlazo
  /-- [RISD 68.1] Concedida expresamente por la oficina competente. -/
  | concedidaExpresamente
  /-- [RISD 68.3] Entendida concedida por el silencio de un mes. -/
  | concedidaPorSilencio
  /-- [RISD 68.5] Denegada y notificada. -/
  | denegada
  deriving DecidableEq, Repr

/-- [RISD 68.2] [RISD 68.3] [RISD 68.4] Resolución de la solicitud de prórroga: no se concede si la
solicitud se presenta después de los cinco primeros meses; si se deniega y se notifica, se deniega; si pasa
un mes sin notificación, se entiende concedida; en otro caso, se concede expresamente. -/
def resultadoDeLaProrroga (cal : Calendario) (fallecimiento : Dia) (s : SolicitudDeProrroga) :
    ResultadoDeLaProrroga :=
  if ¬ DentroDeMeses cal fallecimiento s.fecha mesesParaSolicitarLaProrroga then .fueraDePlazo
  else if s.denegadaYNotificada then .denegada
  else if mesesParaEntenderConcedidaLaProrroga ≤ s.mesesSinNotificarAcuerdo then .concedidaPorSilencio
  else .concedidaExpresamente

/-- [RISD 67.1.a)] [RISD 68.1] [RISD 68.5] Plazo de presentación resultante de la solicitud de prórroga. -/
structure PlazoDePresentacionConProrroga where
  /-- Meses del plazo desde el fallecimiento. -/
  meses : Nat := 0
  /-- [RISD 68.5] Días de ampliación por la denegación notificada. -/
  diasDeAmpliacion : Nat := 0
  deriving DecidableEq, Repr

/-- [RISD 68] Plazo que resulta del resultado de la solicitud. -/
def plazoResultante (r : ResultadoDeLaProrroga) (s : SolicitudDeProrroga) :
    PlazoDePresentacionConProrroga :=
  match r with
  | .fueraDePlazo => { meses := mesesDelPlazoMortisCausa }
  | .concedidaExpresamente => { meses := mesesDelPlazoMortisCausa + mesesDeProrroga }
  | .concedidaPorSilencio => { meses := mesesDelPlazoMortisCausa + mesesDeProrroga }
  | .denegada => { meses := mesesDelPlazoMortisCausa
                   diasDeAmpliacion := s.diasHastaLaNotificacionDeLaDenegacion }

/-- [RISD 68.5] [RISD 68.6] Día en que vence el plazo de presentación: seis meses desde el fallecimiento,
más la prórroga si se concedió o los días de ampliación si se denegó con notificación. -/
def vencimientoDelPlazo (cal : Calendario) (fallecimiento : Dia)
    (p : PlazoDePresentacionConProrroga) : Dia :=
  cal.masMeses fallecimiento p.meses + p.diasDeAmpliacion

/-- [RISD 68.6] «La prórroga concedida comenzará a contarse desde que finalice el plazo de seis meses
establecido en el artículo 67.1, a)». -/
def EnPlazoConProrroga (cal : Calendario) (fallecimiento presentacion : Dia)
    (p : PlazoDePresentacionConProrroga) : Prop :=
  fallecimiento ≤ presentacion ∧ presentacion ≤ vencimientoDelPlazo cal fallecimiento p

instance (cal : Calendario) (f p : Dia) (q : PlazoDePresentacionConProrroga) :
    Decidable (EnPlazoConProrroga cal f p q) := by
  unfold EnPlazoConProrroga; infer_instance

/-- [RISD 68.3] Solicitud presentada a los cien días del fallecimiento —dentro de los cinco primeros
meses— que pasa un mes sin notificación: se entiende concedida. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0
    { fecha := 100, mesesSinNotificarAcuerdo := 1 } = .concedidaPorSilencio := by decide
/-- [RISD 68.5] La misma solicitud, denegada y notificada a los veinte días, se deniega. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0
    { fecha := 100, denegadaYNotificada := true,
      diasHastaLaNotificacionDeLaDenegacion := 20 } = .denegada := by decide
/-- [RISD 68.4] Presentada a los doscientos días —más de cinco meses—, no se concede. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0 { fecha := 200 } = .fueraDePlazo := by
  decide
/-- [RISD 68.1] Presentada en plazo y sin denegación ni silencio, se concede expresamente. -/
example : resultadoDeLaProrroga Calendario.conFinesDeSemana 0 { fecha := 100 } =
    .concedidaExpresamente := by decide

/-- [RISD 68.1] La prórroga es por un plazo igual al de presentación: con seis meses de plazo, la prórroga
es de otros seis. -/
example : (plazoResultante .concedidaExpresamente {}).meses = 12 := by decide
/-- [RISD 68.4] La solicitud presentada fuera de los cinco primeros meses no prorroga nada. -/
example : plazoResultante .fueraDePlazo {} = { meses := 6 } := by decide

/-- [RISD 68.2] [RISD 68.4] La solicitud presentada dentro de los cinco primeros meses no queda fuera de
plazo, y la presentada después sí. -/
theorem la_solicitud_tardia_no_prorroga (cal : Calendario) (fallecimiento : Dia) (s : SolicitudDeProrroga)
    (h : ¬ DentroDeMeses cal fallecimiento s.fecha mesesParaSolicitarLaProrroga) :
    resultadoDeLaProrroga cal fallecimiento s = .fueraDePlazo := by
  unfold resultadoDeLaProrroga
  rw [ite_eq_left h]

/-- [RISD 68.3] «Transcurrido un mes desde la presentación de la solicitud sin que se hubiese notificado
acuerdo, se entenderá concedida la prórroga». -/
theorem el_silencio_concede_la_prorroga (cal : Calendario) (fallecimiento : Dia)
    (s : SolicitudDeProrroga) (hplazo : DentroDeMeses cal fallecimiento s.fecha mesesParaSolicitarLaProrroga)
    (hdenegada : s.denegadaYNotificada = false)
    (hsilencio : mesesParaEntenderConcedidaLaProrroga ≤ s.mesesSinNotificarAcuerdo) :
    resultadoDeLaProrroga cal fallecimiento s = .concedidaPorSilencio := by
  unfold resultadoDeLaProrroga
  rw [ite_eq_right (by simp [hplazo]), ite_eq_right (by simp [hdenegada]), ite_eq_left hsilencio]

/-- [RISD 68.5] «En caso de denegación de la prórroga solicitada, el plazo de presentación se entenderá
ampliado en los días transcurridos desde el siguiente al de la presentación de la solicitud hasta el de
notificación del acuerdo denegatorio»: esos días se suman al vencimiento. -/
theorem la_denegacion_amplia_el_plazo_en_los_dias_transcurridos (cal : Calendario) (fallecimiento : Dia)
    (s : SolicitudDeProrroga) :
    vencimientoDelPlazo cal fallecimiento (plazoResultante .denegada s) =
      cal.masMeses fallecimiento mesesDelPlazoMortisCausa + s.diasHastaLaNotificacionDeLaDenegacion :=
  rfl

/-- [RISD 68.1] La prórroga concedida desplaza el vencimiento más allá del plazo ordinario, siempre que el
calendario lleve de seis a doce meses. -/
theorem la_prorroga_desplaza_el_vencimiento (cal : Calendario) (fallecimiento : Dia)
    (s : SolicitudDeProrroga)
    (h : cal.masMeses fallecimiento mesesDelPlazoMortisCausa ≤
      cal.masMeses fallecimiento (mesesDelPlazoMortisCausa + mesesDeProrroga)) :
    vencimientoDelPlazo cal fallecimiento (plazoResultante .fueraDePlazo s) ≤
      vencimientoDelPlazo cal fallecimiento (plazoResultante .concedidaExpresamente s) := by
  show cal.masMeses fallecimiento mesesDelPlazoMortisCausa + 0 ≤
    cal.masMeses fallecimiento (mesesDelPlazoMortisCausa + mesesDeProrroga) + 0
  simpa using h

/-- [RISD 68.1] Con prórroga concedida, lo que estaba fuera de plazo sin ella pasa a estar en plazo. -/
theorem con_prorroga_lo_que_estaba_fuera_de_plazo_esta_en_plazo (cal : Calendario)
    (fallecimiento presentacion : Dia) (s : SolicitudDeProrroga)
    (hfuera : ¬ EnPlazoConProrroga cal fallecimiento presentacion (plazoResultante .fueraDePlazo s))
    (hen : EnPlazoConProrroga cal fallecimiento presentacion (plazoResultante .concedidaExpresamente s)) :
    vencimientoDelPlazo cal fallecimiento (plazoResultante .fueraDePlazo s) < presentacion := by
  obtain ⟨hdesde, -⟩ := hen
  unfold EnPlazoConProrroga at hfuera
  have hno : ¬ presentacion ≤
      vencimientoDelPlazo cal fallecimiento (plazoResultante .fueraDePlazo s) := by
    intro hle
    exact hfuera ⟨hdesde, hle⟩
  exact Nat.lt_of_not_ge hno

/-- [RISD 68.6] «La prórroga concedida [...] llevará aparejada la obligación de satisfacer el interés de
demora correspondiente hasta el día en que se presente el documento o la declaración». -/
def devengaInteresesDeDemora : ResultadoDeLaProrroga → Bool
  | .fueraDePlazo => false
  | .concedidaExpresamente => true
  | .concedidaPorSilencio => true
  | .denegada => false

/-- [RISD 68.7] «Si finalizado el plazo de prórroga no se hubiesen presentado los documentos, se podrá girar
liquidación provisional en base a los datos de que disponga la Administración, sin perjuicio de las
sanciones que procedan». -/
def ProcedeLiquidacionProvisional (cal : Calendario) (fallecimiento : Dia)
    (p : PlazoDePresentacionConProrroga) (presentado : Bool) (hoy : Dia) : Prop :=
  presentado = false ∧ vencimientoDelPlazo cal fallecimiento p < hoy

instance (cal : Calendario) (f : Dia) (p : PlazoDePresentacionConProrroga) (presentado : Bool) (hoy : Dia) :
    Decidable (ProcedeLiquidacionProvisional cal f p presentado hoy) := by
  unfold ProcedeLiquidacionProvisional; infer_instance

/-- [RISD 68.7] Mientras el plazo no ha vencido no procede la liquidación provisional, aunque no se haya
presentado el documento. -/
theorem sin_vencimiento_no_procede_la_liquidacion_provisional (cal : Calendario) (fallecimiento : Dia)
    (p : PlazoDePresentacionConProrroga) (hoy : Dia)
    (h : hoy ≤ vencimientoDelPlazo cal fallecimiento p) :
    ¬ ProcedeLiquidacionProvisional cal fallecimiento p false hoy := by
  rintro ⟨-, hvencido⟩
  exact absurd h (Nat.not_le.mpr hvencido)

/-- [RISD 68.6] Solo la prórroga concedida lleva intereses de demora: la solicitud fuera de plazo no
prorroga nada y no los devenga. -/
theorem solo_la_prorroga_concedida_devenga_intereses :
    devengaInteresesDeDemora .concedidaExpresamente = true ∧
      devengaInteresesDeDemora .concedidaPorSilencio = true ∧
        devengaInteresesDeDemora .fueraDePlazo = false := by decide

/-! ## Suspensión de los plazos de presentación (art. 69) -/

/-- [RISD 69.5] Actuación judicial o extrajudicial que se promueve en relación con los actos o contratos. -/
inductive Actuacion where
  /-- Litigio o juicio voluntario de testamentaría. -/
  | demandaDeTestamentaria
  /-- [RISD 69.8] Procedimiento penal que verse sobre la falsedad del testamento o del documento
  determinante de la transmisión. -/
  | procedimientoPenalSobreFalsedad
  /-- [RISD 69.5] Diligencia para la apertura de testamentos o su elevación a escritura pública. -/
  | aperturaDeTestamento
  /-- [RISD 69.5] Formación de inventarios para aceptar la herencia con beneficio de inventario o de
  deliberar. -/
  | formacionDeInventarios
  /-- [RISD 69.5] Nombramiento de tutor, curador o defensor judicial. -/
  | nombramientoDeTutorCuradorODefensorJudicial
  /-- [RISD 69.5] Prevención del abintestato o del juicio de testamentaría. -/
  | prevencionDelAbintestato
  /-- [RISD 69.5] Declaración de herederos cuando no se formule oposición. -/
  | declaracionDeHerederosSinOposicion
  /-- [RISD 69.5] Demanda de retracto legal o del beneficio de justicia gratuita. -/
  | demandaDeRetractoOBeneficioDeJusticiaGratuita
  /-- [RISD 69.5] Reclamación dirigida a hacer efectivas deudas contra la testamentaría o el abintestato,
  mientras no se prevenga el juicio universal. -/
  | reclamacionDeDeudasContraLaTestamentaria
  deriving DecidableEq, Repr

/-- [RISD 69.1] [RISD 69.5] [RISD 69.8] Solo son cuestiones litigiosas el litigio o juicio voluntario de
testamentaría y el procedimiento penal por falsedad del testamento o del documento determinante de la
transmisión; las actuaciones de jurisdicción voluntaria enumeradas en el art. 69.5 no lo son. -/
def esCuestionLitigiosa : Actuacion → Bool
  | .demandaDeTestamentaria => true
  | .procedimientoPenalSobreFalsedad => true
  | _ => false

/-- [RISD 69.1] [RISD 69.2] [RISD 69.3] [RISD 69.4] Momento en que se promueve la cuestión litigiosa. -/
inductive MomentoDeLaPromocion where
  /-- [RISD 69.1] Antes de presentar el documento o la declaración. -/
  | antesDePresentar
  /-- [RISD 69.2] Después de haberse presentado en plazo. -/
  | despuesDePresentarEnPlazo
  /-- [RISD 69.3] Después de expirar el plazo de presentación o el de la prórroga sin presentar. -/
  | despuesDeExpirarElPlazo
  /-- [RISD 69.4] Después de practicada la liquidación. -/
  | despuesDePracticadaLaLiquidacion
  deriving DecidableEq, Repr

/-- [RISD 69] Efecto de la cuestión litigiosa. -/
inductive EfectoDeLaCuestionLitigiosa where
  /-- [RISD 69.1] Se interrumpe el plazo de presentación y empieza a contarse de nuevo. -/
  | interrumpeElPlazo
  /-- [RISD 69.2] Se suspende la liquidación. -/
  | suspendeLaLiquidacion
  /-- [RISD 69.3] Se requiere la presentación y puede suspenderse la liquidación. -/
  | requiereLaPresentacionYSuspendeLaLiquidacion
  /-- [RISD 69.4] Se aplaza el pago. -/
  | aplazaElPago
  /-- [RISD 69.5] No hay cuestión litigiosa ni, por tanto, efecto alguno. -/
  | ninguno
  deriving DecidableEq, Repr

/-- [RISD 69] Efecto de la promoción de la actuación sobre el plazo y la liquidación. -/
def efectoDeLaActuacion (a : Actuacion) (momento : MomentoDeLaPromocion) :
    EfectoDeLaCuestionLitigiosa :=
  match esCuestionLitigiosa a with
  | false => .ninguno
  | true =>
    match momento with
    | .antesDePresentar => .interrumpeElPlazo
    | .despuesDePresentarEnPlazo => .suspendeLaLiquidacion
    | .despuesDeExpirarElPlazo => .requiereLaPresentacionYSuspendeLaLiquidacion
    | .despuesDePracticadaLaLiquidacion => .aplazaElPago

/-- [RISD 69.5] «No se considerarán cuestiones litigiosas [...] las diligencias judiciales que tengan por
objeto la apertura de testamentos [...], la formación de inventarios [...], el nombramiento de tutor,
curador o defensor judicial, la prevención del abintestato o del juicio de testamentaría, la declaración de
herederos cuando no se formule oposición [...]». -/
theorem las_actuaciones_de_jurisdiccion_voluntaria_no_interrumpen_el_plazo (a : Actuacion)
    (h : esCuestionLitigiosa a = false) (momento : MomentoDeLaPromocion) :
    efectoDeLaActuacion a momento = .ninguno := by
  unfold efectoDeLaActuacion
  rw [h]

/-- [RISD 69.1] El litigio promovido antes de presentar interrumpe el plazo: empieza a contarse de nuevo
desde el día siguiente a la resolución firme. -/
theorem el_litigio_previo_interrumpe_el_plazo :
    efectoDeLaActuacion .demandaDeTestamentaria .antesDePresentar = .interrumpeElPlazo := rfl

/-- [RISD 69.2] [RISD 69.1] El litigio promovido después de presentar en plazo ya no interrumpe el plazo
—está agotado— sino que suspende la liquidación. -/
theorem el_litigio_posterior_a_la_presentacion_suspende_la_liquidacion :
    efectoDeLaActuacion .demandaDeTestamentaria .despuesDePresentarEnPlazo = .suspendeLaLiquidacion :=
  rfl

/-- [RISD 69.6] Resolución que pone término al juicio voluntario de testamentaría. -/
inductive ResolucionQuePoneTerminoAlJuicio where
  /-- Auto aprobando las operaciones divisorias. -/
  | autoAprobandoLasOperacionesDivisorias
  /-- Sentencia que pone término al pleito en caso de oposición. -/
  | sentenciaEnCasoDeOposicion
  /-- Desistimiento de todos los interesados. -/
  | desistimientoDeTodosLosInteresados
  deriving DecidableEq, Repr

/-- [RISD 69.1] [RISD 69.7] Cuestión litigiosa: comienza en la fecha de presentación de la demanda y, una vez
firme la resolución que la termina, el plazo de presentación se cuenta de nuevo desde el día siguiente. -/
structure CuestionLitigiosa where
  /-- [RISD 69.7] «Se entenderá que la cuestión litigiosa comienza en la fecha de presentación de la
  demanda». -/
  fechaDePresentacionDeLaDemanda : Dia := 0
  /-- Día en que queda firme la resolución que pone término al procedimiento. -/
  diaEnQueQuedaFirmeLaResolucion : Dia := 0
  resolucion : ResolucionQuePoneTerminoAlJuicio := .autoAprobandoLasOperacionesDivisorias
  deriving DecidableEq, Repr

/-- [RISD 69.1] «Empezando a contarse de nuevo desde el día siguiente a aquel en que sea firme la resolución
definitiva que ponga término al procedimiento judicial». -/
def CuestionLitigiosa.reinicioDelPlazo (c : CuestionLitigiosa) : Dia :=
  c.diaEnQueQuedaFirmeLaResolucion + 1

/-- [RISD 69.1] El plazo interrumpido no se reanuda el mismo día de la firmeza, sino al siguiente. -/
theorem el_plazo_se_reanuda_el_dia_siguiente (c : CuestionLitigiosa) :
    c.diaEnQueQuedaFirmeLaResolucion < c.reinicioDelPlazo :=
  Nat.lt_succ_self _

/-- [RISD 69.6] Las tres resoluciones del art. 69.6 reanudan el plazo igual: la ley no distingue entre el auto
aprobando las operaciones divisorias, la sentencia en caso de oposición y el desistimiento. -/
theorem las_tres_resoluciones_del_juicio_reanudan_igual (r : ResolucionQuePoneTerminoAlJuicio) (firme : Dia) :
    (CuestionLitigiosa.mk 0 firme r).reinicioDelPlazo = firme + 1 := rfl

/-- [RISD 69.9] Meses de inactividad de las partes a partir de los cuales la Administración puede exigir la
presentación del documento y practicar la liquidación. -/
def mesesDeInactividadQuePermitenExigirLaPresentacion : Nat := 6

/-- [RISD 69.9] La Administración puede exigir la presentación cuando las partes han dejado de instar el
litigio durante seis meses. -/
def LaAdministracionPuedeExigirLaPresentacion (mesesDeInactividad : Nat) : Prop :=
  mesesDeInactividadQuePermitenExigirLaPresentacion ≤ mesesDeInactividad

instance (n : Nat) : Decidable (LaAdministracionPuedeExigirLaPresentacion n) := by
  unfold LaAdministracionPuedeExigirLaPresentacion; infer_instance

/-- [RISD 69.9] Con cinco meses de inactividad la Administración no puede exigir la presentación; con seis,
sí. -/
theorem la_inactividad_de_seis_meses_permite_exigir_la_presentacion :
    ¬ LaAdministracionPuedeExigirLaPresentacion 5 ∧ LaAdministracionPuedeExigirLaPresentacion 6 := by
  decide

/-! ## Prescripción (art. 48) -/

/-- [RISD 48.1] Años de prescripción según el Reglamento: cinco. -/
def aniosDePrescripcionEnElReglamento : Nat := 5

/-- [LGT 66] Años de prescripción según la Ley 58/2003, General Tributaria: cuatro. -/
def aniosDePrescripcionEnLaLeyGeneralTributaria : Nat := 4

/-- [RISD 48.1] [LGT 66] Plazo de prescripción aplicable, según la fricción 2 del docstring del módulo. -/
def aniosDePrescripcion (c : Criterios := {}) : Nat :=
  if c.aniosDePrescripcionLosDeLaLeyGeneralTributaria then aniosDePrescripcionEnLaLeyGeneralTributaria
  else aniosDePrescripcionEnElReglamento

/-- [RISD 48] Datos del cómputo de la prescripción. -/
structure ComputoDeLaPrescripcion where
  /-- [RISD 48.1] Día en que finaliza el plazo de presentación del documento, declaración o
  declaración-liquidación. -/
  finDelPlazoDePresentacion : Dia := 0
  /-- [RISD 48.1] Día en que se cometió la infracción, para la acción sancionadora. -/
  comisionDeLaInfraccion : Dia := 0
  /-- [RISD 48.2] La adquisición consta en documento privado. -/
  incorporadaADocumentoPrivado : Bool := false
  /-- [RISD 48.2] Día en que la fecha del documento privado surte efectos frente a terceros. -/
  eficaciaFrenteATerceros : Dia := 0
  /-- [RISD 48.3] Se presentaron los documentos y declaraciones del art. 64. -/
  presentadosLosDocumentos : Bool := false
  /-- [RISD 48.3] Día de la presentación. -/
  fechaDeLaPresentacion : Dia := 0
  deriving DecidableEq, Repr

/-- [RISD 48.1] [RISD 48.2] Inicio del cómputo del derecho a liquidar: el día en que finaliza el plazo de
presentación o, si la adquisición consta en documento privado, aquel en que su fecha surte efectos frente a
terceros. -/
def ComputoDeLaPrescripcion.inicioDelDerechoALiquidar (p : ComputoDeLaPrescripcion) : Dia :=
  if p.incorporadaADocumentoPrivado then p.eficaciaFrenteATerceros else p.finDelPlazoDePresentacion

/-- [RISD 48.1] La acción para imponer sanciones empieza a contarse desde que se cometió la infracción. -/
def ComputoDeLaPrescripcion.inicioDeLaAccionSancionadora (p : ComputoDeLaPrescripcion) : Dia :=
  p.comisionDeLaInfraccion

/-- [RISD 48.3] «La presentación por los sujetos pasivos de los documentos y declaraciones [...] interrumpirá
el plazo de prescripción del derecho de la Administración»: el cómputo vuelve a empezar en la fecha de la
presentación. -/
def ComputoDeLaPrescripcion.inicioEfectivo (p : ComputoDeLaPrescripcion) : Dia :=
  if p.presentadosLosDocumentos then p.fechaDeLaPresentacion else p.inicioDelDerechoALiquidar

/-- [RISD 48.1] El derecho a determinar la deuda tributaria está prescrito cuando ha transcurrido el plazo
desde el inicio efectivo del cómputo. -/
def Prescrito (cal : Calendario) (hoy : Dia) (p : ComputoDeLaPrescripcion) (c : Criterios := {}) : Prop :=
  cal.masMeses p.inicioEfectivo (12 * aniosDePrescripcion c) < hoy

instance (cal : Calendario) (hoy : Dia) (p : ComputoDeLaPrescripcion) (c : Criterios) :
    Decidable (Prescrito cal hoy p c) := by
  unfold Prescrito; infer_instance

/-- [RISD 48.1] Con el plazo de la Ley General Tributaria (cuatro años) la liquidación deja de poder
girarse cuatro años después del inicio del cómputo. -/
example : Prescrito Calendario.conFinesDeSemana 1441 { finDelPlazoDePresentacion := 0 } := by decide
example : ¬ Prescrito Calendario.conFinesDeSemana 1440 { finDelPlazoDePresentacion := 0 } := by decide
/-- [RISD 48.1] Con el plazo del Reglamento (cinco años) la misma liquidación no está prescrita. -/
example : ¬ Prescrito Calendario.conFinesDeSemana 1441 { finDelPlazoDePresentacion := 0 }
    { aniosDePrescripcionLosDeLaLeyGeneralTributaria := false } := by decide

/-- [RISD 48.2] Si la donación consta en documento privado cuya fecha surte efectos frente a terceros el día
300, el cómputo no empieza hasta ese día: lo que con documento público estaría prescrito al día 1.441 no lo
está, y solo prescribe al 1.741. -/
example : ¬ Prescrito Calendario.conFinesDeSemana 1441
    { finDelPlazoDePresentacion := 0, incorporadaADocumentoPrivado := true,
      eficaciaFrenteATerceros := 300 } := by decide
example : Prescrito Calendario.conFinesDeSemana 1741
    { finDelPlazoDePresentacion := 0, incorporadaADocumentoPrivado := true,
      eficaciaFrenteATerceros := 300 } := by decide

/-- [RISD 48.1] [LGT 66] El plazo del Reglamento es de cinco años y el de la Ley General Tributaria de
cuatro: la diferencia de un año es la que decide si la liquidación tardía está prescrita. -/
theorem el_plazo_de_la_ley_general_tributaria_es_de_cuatro_anios :
    aniosDePrescripcion = 4 ∧
      aniosDePrescripcion { aniosDePrescripcionLosDeLaLeyGeneralTributaria := false } = 5 := by
  decide

/-- [RISD 48.2] Si la adquisición consta en documento privado y su fecha surte efectos frente a terceros
después de finalizado el plazo de presentación, el cómputo empieza más tarde. -/
theorem el_documento_privado_retrasa_el_inicio (p : ComputoDeLaPrescripcion)
    (hPrivado : p.incorporadaADocumentoPrivado = true)
    (hFecha : p.finDelPlazoDePresentacion ≤ p.eficaciaFrenteATerceros) :
    p.finDelPlazoDePresentacion ≤ p.inicioDelDerechoALiquidar := by
  unfold ComputoDeLaPrescripcion.inicioDelDerechoALiquidar
  rw [ite_eq_left hPrivado]
  exact hFecha

/-- [RISD 48.3] Presentados los documentos, el cómputo del derecho a liquidar vuelve a empezar en la fecha
de la presentación y no en el fin del plazo de presentación. -/
theorem la_presentacion_reinicia_el_computo (p : ComputoDeLaPrescripcion)
    (h : p.presentadosLosDocumentos = true) :
    p.inicioEfectivo = p.fechaDeLaPresentacion := by
  unfold ComputoDeLaPrescripcion.inicioEfectivo
  rw [ite_eq_left h]

/-- [RISD 48.3] La presentación posterior al plazo de presentación retrasa el inicio del cómputo: sin ella
correría desde el fin del plazo. -/
theorem la_presentacion_tardia_retrasa_el_computo (p : ComputoDeLaPrescripcion)
    (hPresentado : p.presentadosLosDocumentos = true)
    (hNoPrivado : p.incorporadaADocumentoPrivado = false)
    (hTardia : p.finDelPlazoDePresentacion < p.fechaDeLaPresentacion) :
    p.inicioDelDerechoALiquidar < p.inicioEfectivo := by
  rw [la_presentacion_reinicia_el_computo p hPresentado]
  unfold ComputoDeLaPrescripcion.inicioDelDerechoALiquidar
  rw [ite_eq_right (by simp [hNoPrivado])]
  exact hTardia

/-- [RISD 48.1] Si con el plazo más ancho del Reglamento ya ha prescrito, también ha prescrito con el plazo
más corto de la Ley General Tributaria. -/
theorem si_prescribio_con_el_plazo_del_reglamento_prescribio_con_el_de_la_ley (cal : Calendario) (hoy : Dia)
    (p : ComputoDeLaPrescripcion)
    (h : Prescrito cal hoy p { aniosDePrescripcionLosDeLaLeyGeneralTributaria := false })
    (hcal : cal.masMeses p.inicioEfectivo (12 * aniosDePrescripcionEnLaLeyGeneralTributaria) ≤
      cal.masMeses p.inicioEfectivo (12 * aniosDePrescripcionEnElReglamento)) :
    Prescrito cal hoy p := by
  unfold Prescrito at *
  exact Nat.lt_of_le_of_lt hcal h

/-! ## Propuestas para el núcleo

Este módulo usa `LeyEspanola.Nucleo.Calendario` en lugar de reimplementar el cómputo de plazos, pero el
vocabulario común se queda corto en dos puntos que obligan a repetir hipótesis y código:

* `Calendario.masMeses` es un campo opaco: comparar dos plazos del mismo calendario (seis meses frente a
  doce en `la_prorroga_desplaza_el_vencimiento`, cuatro años frente a cinco en
  `el_plazo_de_la_ley_es_mas_estrecho`) exige pasar como hipótesis que `masMeses` no retrocede. Sería
  mejor un campo `monotono : ∀ d n m, n ≤ m → masMeses d n ≤ masMeses d m` o un lema del núcleo, y no una
  hipótesis por teorema.
* La fecha con día, mes y año y el avance de meses existe hoy por triplicado
  (`LeyEspanola/ISD/SucesionesYDonaciones`, `LeyEspanola/LGT/RevisionYReposicion` y otros títulos que la
  redefinen). Si `Nucleo/Calendario` ofreciera `Fecha` con `avanzarMeses` y su `DentroDeMeses`, ningún
  título tendría que volver a escribirlos ni justificar el desbordamiento de día.
-/

end LeyEspanola.ISD.ReglamentoISD
