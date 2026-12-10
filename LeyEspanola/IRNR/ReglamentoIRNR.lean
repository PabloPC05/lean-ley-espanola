import LeyEspanola.Nucleo.Calendario
import LeyEspanola.IRNR.NoResidentes

/-!
# Reglamento del Impuesto sobre la Renta de no Residentes (RD 1776/2004)

Formalización de las reglas comprobables del **Real Decreto 1776/2004, de 30 de julio, por el que se
aprueba el Reglamento del Impuesto sobre la Renta de no Residentes** (en adelante RIRNR), sobre el
texto consolidado del BOE actualizado a 19/10/2019 (`fuentes/es/BOE-A-2004-14532.md`).

Se formaliza:
* la retención o el ingreso a cuenta del adquirente en la transmisión de bienes inmuebles situados en
  España: el 3 por ciento de la contraprestación acordada ([RIRNR 14.1]), las dos excepciones del
  apartado 2 —certificación de sujeción al IRPF o al Impuesto sobre Sociedades y aportación a la
  constitución o aumento de capital de una sociedad residente— ([RIRNR 14.2]), el plazo de un mes para
  declarar e ingresar ([RIRNR 14.3]), el plazo de tres meses del contribuyente con compensación de lo
  retenido ([RIRNR 14.4]) y la afección del inmueble con nota registral ([RIRNR 14.5]);
* la declaración del contribuyente que obtiene rentas sin establecimiento permanente ([RIRNR 7.1]),
  la aplicación de los límites del convenio con certificado de residencia ([RIRNR 7.1] párrafo
  segundo), la declaración facultativa de los responsables solidarios ([RIRNR 7.2]), los supuestos en
  que no hay que declarar ([RIRNR 7.3]) y la obligación de declarar las rentas exceptuadas de
  retención ([RIRNR 7.4]);
* la obligación de retener e ingresar a cuenta y su versión en especie ([RIRNR 9.1], [RIRNR 9.2]), sus
  excepciones —el pago o la exención acreditados ([RIRNR 10.1], [RIRNR 10.2]), las ganancias
  patrimoniales con sus tres recuperaciones ([RIRNR 10.3.a)]) y las rentas exceptuadas por el
  Reglamento del IRPF, salvo que se obtengan por un paraíso fiscal ([RIRNR 10.3.b)])—, la obligación
  de retener que reaparece en la reducción de capital con devolución de aportaciones y en la
  distribución de la prima de emisión ([RIRNR 10.2 bis]) y los sujetos obligados: los del apartado 1
  del art. 31 de la Ley ([RIRNR 11.1]), la gestora en la comercialización transfronteriza
  ([RIRNR 11.2]), quien satisface el premio ([RIRNR 11.3]) y el ingreso en el Tesoro que el sujeto
  obligado asume aunque no haya retenido ([RIRNR 11.4]);
* la base de la retención de los premios y de las instituciones de inversión colectiva ([RIRNR 13.2],
  [RIRNR 13.3]);
* los plazos del retenedor: el trimestral o mensual ([RIRNR 15.1]), la declaración anual con sus dos
  ventanas de presentación ([RIRNR 15.2]), la certificación ([RIRNR 15.3]) y la comunicación del
  porcentaje ([RIRNR 15.4]);
* la devolución del exceso retenido ([RIRNR 16.1]);
* el documento acreditativo del desplazamiento al extranjero: sus umbrales, sus dos años de efectos y
  el plazo de diez días hábiles para expedirlo ([RIRNR 17.2], [RIRNR 17.3], [RIRNR 17.4],
  [RIRNR 17.6]);
* la opción de tributar con las normas del IRPF: los dos requisitos alternativos del 75 por ciento de
  rentas del trabajo y de actividades económicas y del límite del 90 por ciento del mínimo personal y
  familiar ([RIRNR 21.1]), la renta computable ([RIRNR 21.2]), la unidad familiar ([RIRNR 21.3]), el
  período impositivo y la fecha de determinación de los miembros ([RIRNR 21.4]), el tipo medio de
  gravamen con las deducciones del art. 81 del IRPF y su aplicación a la base liquidable española
  ([RIRNR 22.2]), la devolución del exceso ([RIRNR 22.3]), el procedimiento —documentación en un mes,
  desistimiento, seis meses para resolver y silencio desestimatorio— ([RIRNR 23.1], [RIRNR 23.2],
  [RIRNR 23.4]) y la conservación de la condición de contribuyente ([RIRNR 24]).

No formalizado:
- [RIRNR 1] a [RIRNR 6] no formalizados: desarrollan el establecimiento permanente —elementos
  afectos, diversidad, gastos de dirección imputables, opción para determinados establecimientos
  permanentes, base imponible de las actividades y obligaciones formales— sobre los arts. 16 a 20 de
  la Ley, que ya formaliza `LeyEspanola.IRNR.NoResidentes`; lo que añaden son criterios de valoración
  contable y de registro sin umbral ni plazo propios.
- [RIRNR 7 bis] no formalizado: el borrador de declaración se remite al art. 28 bis de la Ley, cuyos
  efectos ya formaliza `LeyEspanola.IRNR.NoResidentes`; el Reglamento sólo añade que la forma, el
  lugar y el plazo los fija el Ministro, que es una habilitación sin regla comprobable.
- [RIRNR 8] no formalizado: los pagos fraccionados del establecimiento permanente se remiten a los
  arts. 38 y 45 del texto refundido del Impuesto sobre Sociedades y a las modalidades que fija la Ley,
  de modo que no queda aquí ningún umbral ni plazo propio.
- [RIRNR 10.2] no formalizado en su efecto: la responsabilidad del retenedor que dejó de retener por
  entender acreditada la exención y luego se declara improcedente pertenece al régimen sancionador
  tributario (Ley 58/2003 y Real Decreto 2063/2004); se formaliza el presupuesto —la acreditación— y
  no la consecuencia.
- [RIRNR 10.4] no formalizado: faculta al Ministro para fijar el procedimiento de retención o de
  exclusión sobre valores negociables, sin regla material.
- [RIRNR 11.2] no formalizado en parte: las operaciones sobre activos financieros, las transmisiones de
  valores de la Deuda del Estado, las de instituciones de inversión colectiva y las reducciones de
  capital del art. 10.2 bis remiten a los párrafos b), c), d) y g) del art. 76.2 del Reglamento del
  IRPF para decidir quién retiene. Se formaliza la regla propia del párrafo segundo —en la
  comercialización transfronteriza la obligación corresponde «en todo caso» a la sociedad gestora o,
  en su defecto, a la sociedad de inversión—, que el Reglamento sí fija.
- [RIRNR 12] no formalizado: el nacimiento de la obligación de retener se remite al devengo del art.
  27 de la Ley y a los arts. 92 y 96 del Reglamento del IRPF, sin fecha propia.
- [RIRNR 13.1], [RIRNR 13.4] y [RIRNR 13.5] no formalizados: remiten la base al art. 31.2 de la Ley, a
  las rentas en especie del Reglamento del IRPF y al ajuste secundario del art. 16.8 del texto
  refundido del Impuesto sobre Sociedades, sin regla autónoma.
- [RIRNR 15.2] párrafo tercero y [RIRNR 15.3] párrafo segundo no formalizados: extienden los deberes a
  las entidades que paguen por cuenta ajena o sean depositarias, que es el elenco de sujetos que ya se
  comprueba en `sujetoObligadoARetener`.
- [RIRNR 16.2] no formalizado: la devolución se remite a los términos del art. 105 del texto refundido
  del IRPF, sin plazo ni cuantía propios.
- [RIRNR 16.3] no formalizado: extiende la solicitud de devolución a los responsables solidarios y a
  los sujetos obligados a retener, que son los mismos sujetos que ya se comprueban en
  `puedeDeclararElResponsableSolidario` y en `sujetoObligadoARetener`.
- [RIRNR 16.4] no formalizado: el plazo de cuatro años y la falta de reciprocidad que faculta al
  Ministro para alterarlo pertenecen a la devolución por aplicación de un convenio de doble
  imposición, que es el art. 19 de este Reglamento y que este módulo deja en
  `deudaTributariaConConvenio`.
- [RIRNR 17.1] y [RIRNR 17.5] no formalizados: el modelo de comunicación y su forma, lugar y plazo los
  fija el Ministro, y el apartado 5 se limita a remitir al deber de declarar del art. 31.5 de la Ley.
- [RIRNR 18] no formalizado: los pagos fraccionados de las entidades en régimen de atribución de
  rentas se remiten al art. 45 del texto refundido del Impuesto sobre Sociedades.
- [RIRNR 19] no formalizado: se limita a remitir a `deudaTributariaConConvenio`, que es el art. 16 de
  este mismo Reglamento.
- [RIRNR 20] no formalizado aquí: reproduce el gravamen especial sobre bienes inmuebles de entidades
  no residentes, cuyos elementos —sujeción, exención, base, tipo del 3 por ciento, devengo a 31 de
  diciembre y declaración en enero— ya formaliza `LeyEspanola.IRNR.NoResidentes` a partir de los arts.
  40 a 45 de la Ley.
- [RIRNR 22.1] no formalizado: se limita a declarar que, acreditada la procedencia, el régimen se
  desarrolla conforme al propio art. 22, que es lo que ya se formaliza apartado a apartado.
- [RIRNR 23.3] no formalizado: la puesta de manifiesto del expediente antes de resolver no lleva plazo,
  cuantía ni consecuencia que este módulo pueda comprobar; el desistimiento y el silencio, que sí los
  llevan, están en los arts. 23.2 y 23.4.
- [RIRNR 23.5] no formalizado: el contenido de la resolución reproduce los cálculos del art. 22 y los
  intereses de demora se remiten al art. 26.6 de la Ley 58/2003, General Tributaria.
- [RIRNR 23.6] no formalizado: la forma y el procedimiento de pago de las devoluciones se remiten al
  art. 16 de este Reglamento.
- [RIRNR DA1] a [RIRNR DA3] y [RIRNR DF] no formalizados: la primera regula la comercialización
  transfronteriza de instituciones de inversión colectiva y sus cuentas globales; la segunda, la
  solicitud de devolución por reinversión en vivienda habitual, remitida a los arts. 41 y 41 bis del
  Reglamento del IRPF; la tercera, la acreditación de la residencia de fondos de pensiones e
  instituciones de inversión colectiva; y la disposición final única es una habilitación al Ministro.
- [RD 1776/2004 DA1], [RD 1776/2004 DA2], [RD 1776/2004 DD] y [RD 1776/2004 DF] no formalizados; las
  claves llevan el real decreto para no confundir sus disposiciones con las del Reglamento que
  aprueba: la adicional primera ordena entender las remisiones al Reglamento de 1999 hechas a los
  preceptos correspondientes del nuevo, que es una regla de sucesión sin umbral ni plazo propio; la
  adicional segunda remite la atribución de competencias a la Delegación Especial de Madrid al art.
  103, apartado once, 5, de la Ley 31/1990 y a las órdenes que lo aplican; la derogatoria única deroga
  el Reglamento de 1999 y las disposiciones que se le opongan; y la final única fija la entrada en
  vigor el día siguiente al de la publicación, sin fecha propia que este módulo pueda computar.

Simplificaciones:
* Los plazos se cuentan con `Calendario.naturales` del núcleo, donde un mes son 30 días: el Reglamento
  habla de «un mes», «tres meses» y «seis meses» sin fijar el calendario administrativo, y los
  vencimientos que formaliza este módulo son de días naturales.
  Caso: transmisión el día 10 e ingreso de la retención el día 40: está dentro del mes; el día 41, no.
  Fuente: RIRNR arts. 14.3, 14.4, 23.2 y 23.4 (BOE-A-2004-14532); la regla de cómputo de meses de
  fecha a fecha es la del `Calendario` del núcleo, tomada del art. 90.1 del Reglamento del Congreso.
* La contraprestación, la cuota y el mínimo personal y familiar son importes ya determinados: el
  Reglamento no da la escala ni el mínimo, que son del IRPF.
  Caso: un inmueble de 300.000 euros genera 9.000 euros de retención sin necesidad de conocer el
  mínimo personal del transmitente.
  Fuente: RIRNR art. 14.1 («el 3 por ciento ... de la contraprestación acordada») y art. 21.1.b)
  (remite al mínimo del IRPF); Ley 35/2006, arts. 56 a 61, para el mínimo.
* El art. 7 obliga a declarar pero no fija plazo: el general lo pone la orden que aprueba el modelo. Este
  módulo formaliza los plazos que el propio Reglamento enuncia —el mes del adquirente y los tres meses
  del contribuyente en el art. 14, y los del art. 23— y no inventa el que no está.
  Caso: un no residente que cobra un alquiler en marzo declara cuando abre el plazo la orden del modelo,
  no dentro de un plazo que este Reglamento no contiene.
  Fuente: RIRNR art. 7 (BOE-A-2004-14532), que no contiene plazo alguno, frente a sus arts. 14.3, 14.4 y
  23.2, que sí lo fijan.

Interpretaciones:
* El art. 7.1 exige adjuntar el certificado de residencia «a tal efecto», es decir, para aplicar los
  límites del convenio; se modela que sin certificado la deuda se determina con las normas de la Ley y
  no con las del convenio.
  Caso: un residente en Alemania con una cuota de 24.000 euros y un límite de convenio de 15.000 euros
  declara 15.000 si adjunta el certificado y 24.000 si no lo adjunta.
  Fuente: RIRNR art. 7.1, párrafo segundo (BOE-A-2004-14532): «A tal efecto, deberán adjuntar a la
  declaración un certificado de residencia».
* El art. 10.3.a) excluye de la retención «las ganancias patrimoniales» y recupera tres supuestos; se
  modela la clase de renta como un dato cerrado, de modo que la retención se decide con la clase y no
  con el importe.
  Caso: la venta de un inmueble de 100.000 euros por un no residente sin establecimiento permanente
  retiene 3.000 euros, y una ganancia de la misma cuantía por la venta de un cuadro, 0.
  Fuente: RIRNR art. 10.3.a), párrafos primero y segundo (BOE-A-2004-14532).
* El art. 21.3 exige que la solicitud la formulen todos los miembros de la unidad familiar; se modela
  como dato y no se formaliza la representación legal.
  Caso: dos cónyuges residentes en Francia, uno de los cuales no firma la solicitud: no hay opción
  conjunta.
  Fuente: RIRNR art. 21.3.c) (BOE-A-2004-14532).

Fricción:
* El art. 10.3.b) exceptúa de la retención «las rentas recogidas en los párrafos b), salvo las
  obtenidas a través de países o territorios calificados reglamentariamente como paraísos fiscales,
  c), e), f) y h) del apartado 3 del artículo 73 del Reglamento del Impuesto sobre la Renta de las
  Personas Físicas, aprobado por el Real Decreto 1775/2004». Ese Reglamento está derogado por la
  disposición derogatoria única, letra 1.ª, del Real Decreto 439/2007, y su art. 73.3 fue suprimido
  por el art. 1.23 del Real Decreto 633/2015; el propio Real Decreto 439/2007, en su disposición
  adicional única, ordena entender las referencias al Reglamento de 1775/2004 hechas a «los preceptos
  correspondientes» del nuevo, hoy el art. 75.3, cuyas letras no coinciden una a una con las citadas.
  Este módulo no inventa la correspondencia: modela el conjunto como
  `rentaExceptuadaPorElReglamentoDelIRPF` y su versión obtenida por paraíso fiscal, de modo que lo
  comprobable —no se retiene salvo que la renta venga de un paraíso fiscal— se mantiene y la
  identificación de las letras queda como dato.
  Caso: los rendimientos de las Letras del Tesoro de la letra b) del art. 75.3 vigente no se retienen a
  un no residente; los mismos rendimientos canalizados por una entidad de un paraíso fiscal, sí.
  Fuente: RIRNR art. 10.3.b) (BOE-A-2004-14532); Real Decreto 439/2007 (BOE-A-2007-6820), disposición
  derogatoria única, letra 1.ª, y art. 75.3; Real Decreto 633/2015, art. 1.23.

Duda:
* El art. 14.4 cuenta los tres meses «a partir del término del plazo establecido para el ingreso de la
  retención», pero no dice qué ocurre si el adquirente ingresó antes de ese término: el módulo toma
  como referencia la fecha de vencimiento del plazo y no la del ingreso efectivo, porque el texto dice
  «el plazo establecido» y no «el plazo en que se ingresó».
  Caso: transmisión el día 10 e ingreso de la retención el día 15: los tres meses del contribuyente
  empiezan el día 40, término del plazo, y siguen venciendo el día 130 y no el 105, de modo que una
  declaración del día 20 —cuando el adquirente ya había ingresado— queda fuera de plazo.
  Fuente: RIRNR arts. 14.3 y 14.4 (BOE-A-2004-14532).
-/

namespace LeyEspanola.IRNR.ReglamentoIRNR

open LeyEspanola
open LeyEspanola.IRNR
open LeyEspanola.IRNR.NoResidentes

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 7.3: ¿la exención del art. 14 de la Ley o de un convenio exime de declarar cuando no se
  practicó retención? `false` = no, porque el párrafo segundo del art. 7.3 sólo exceptúa las rentas
  «sujetas a retención o ingreso a cuenta» y el apartado 1 obliga por todas las rentas sujetas
  (adoptada por defecto); `true` = sí, porque una renta exenta no deja deuda que declarar.
  Caso: un contribuyente obtiene en España una renta exenta por el art. 14 de la Ley a la que no se le
  practicó retención: con `false` debe presentar declaración, aunque sea a cero; con `true`, no.
  Fuente: RIRNR arts. 7.1 y 7.3, párrafo segundo (BOE-A-2004-14532): el primero obliga a declarar «las
  rentas sujetas al Impuesto» y el segundo exceptúa sólo «aquellas rentas sujetas a retención o
  ingreso a cuenta pero exentas». -/
  laExencionSinRetencionEximeDeDeclarar : Bool := false
  /-- Art. 21.1.b) último inciso: la renta obtenida fuera de España debe ser «asimismo inferior a
  dicho mínimo»; ¿ese «dicho mínimo» es el mínimo personal y familiar o el 90 por ciento que sirve
  para la renta española? `false` = el mínimo mismo, que es la lectura literal y la que adopta
  `cumpleLaLetraBDel461` (adoptada por defecto); `true` = el 90 por ciento del mínimo.
  Caso: mínimo personal y familiar de 5.550 euros y renta exterior de 5.400 euros: es inferior al
  mínimo pero superior al 90 por ciento (4.995 euros), de modo que con `false` el requisito se cumple
  y con `true` no.
  Fuente: RIRNR art. 21.1.b) (BOE-A-2004-14532): «la renta obtenida fuera de España haya sido asimismo
  inferior a dicho mínimo», y el único mínimo nombrado en la letra es «el mínimo personal y familiar
  que le hubiese correspondido». -/
  noventaPorCientoTambienParaLaRentaFueraDeEspana : Bool := false
  /-- Art. 21.1: el Reglamento dice «residentes en un Estado miembro de la Unión Europea», pero el
  art. 46.9 de la Ley extiende la opción al Espacio Económico Europeo con efectivo intercambio de
  información. `true` = el Reglamento no puede restringir lo que la Ley amplía y la opción alcanza al
  Espacio Económico Europeo (adoptada por defecto); `false` = lectura literal del Reglamento, sólo
  Unión Europea. El criterio gobierna por igual al contribuyente del art. 21.1 y al cónyuge y demás
  miembros de la unidad familiar del art. 21.3.a), porque el art. 46.9 se refiere al artículo entero y
  el art. 46.8 es la unidad familiar.
  Caso: un residente en Noruega —Estado del Espacio Económico Europeo con intercambio efectivo— con el
  80 por ciento de su renta como rendimientos del trabajo obtenidos en España: con `true` puede optar;
  con `false`, no.
  Caso: dos cónyuges noruegos con el mismo 80 por ciento de rentas del trabajo en España: con `true`
  pueden pedir el régimen de tributación conjunta del art. 21.3; con `false`, ni uno ni otro.
  Fuente: RIRNR art. 21.1 (BOE-A-2004-14532) frente al art. 46.9 de la Ley (BOE-A-2004-4527), que ya
  formaliza `LeyEspanola.IRNR.NoResidentes.puedeOptar`; el art. 9.3 de la Constitución resuelve el
  conflicto a favor de la Ley. -/
  laOpcionAlcanzaAlEspacioEconomicoEuropeo : Bool := true
  deriving Repr, DecidableEq

/-! ## Art. 14. Retención o ingreso a cuenta en la adquisición de bienes inmuebles -/

/-- Datos de una transmisión de un bien inmueble a efectos del art. 14. -/
structure TransmisionDeInmueble where
  /-- Contraprestación acordada, en céntimos ([RIRNR 14.1]). -/
  contraprestacionAcordada : Centimos := 0
  /-- El inmueble está situado en territorio español ([RIRNR 14.1]). -/
  situadoEnTerritorioEspanol : Bool := true
  /-- El transmitente es contribuyente por este Impuesto y actúa sin establecimiento permanente
  ([RIRNR 14.1]). -/
  transmitenteSinEstablecimientoPermanente : Bool := true
  /-- El transmitente acredita su sujeción al IRPF o al Impuesto sobre Sociedades con certificación
  del órgano competente de la Administración tributaria ([RIRNR 14.2.a)]). -/
  certificacionDeSujecionAlIRPFOAlIS : Bool := false
  /-- El inmueble se aporta a la constitución o al aumento de capital de una sociedad residente
  ([RIRNR 14.2.b)]). -/
  aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente : Bool := false
  /-- La contraprestación se satisface en especie ([RIRNR 14.1], [RIRNR 9.2]). -/
  contraprestacionEnEspecie : Bool := false
  deriving Repr, DecidableEq

/-- [RIRNR 14.2] Excepciones a la obligación de retener del adquirente: la certificación de sujeción
al IRPF o al Impuesto sobre Sociedades y la aportación del inmueble a la constitución o aumento de
capital de una sociedad residente. -/
def exentaDeRetencionLaTransmision (t : TransmisionDeInmueble) : Bool :=
  t.certificacionDeSujecionAlIRPFOAlIS ||
    t.aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente

/-- [RIRNR 14.1] [RIRNR 14.2] El adquirente está obligado a retener o a ingresar a cuenta cuando el
inmueble está situado en España, el transmitente actúa sin establecimiento permanente y no concurre
ninguna de las dos excepciones del apartado 2. -/
def obligadoARetenerElAdquirente (t : TransmisionDeInmueble) : Bool :=
  t.situadoEnTerritorioEspanol && t.transmitenteSinEstablecimientoPermanente &&
    !exentaDeRetencionLaTransmision t

/-- [RIRNR 14.1] Retención del 3 por ciento de la contraprestación acordada, en concepto de pago a
cuenta del Impuesto del transmitente. El tipo es el del art. 25.2 de la Ley, que formaliza
`LeyEspanola.IRNR.NoResidentes.tipoDeRetencionPorTransmisionDeInmueble`. -/
def retencionDelAdquirente (t : TransmisionDeInmueble) : Centimos :=
  if obligadoARetenerElAdquirente t then
    aplicarPuntosBasicos t.contraprestacionAcordada tipoDeRetencionPorTransmisionDeInmueble
  else 0

/-- [RIRNR 14.1] Cuando la contraprestación se satisface en especie, el adquirente efectúa el ingreso
a cuenta correspondiente en lugar de la retención; el importe es el mismo 3 por ciento. -/
def ingresoACuentaDelAdquirente (t : TransmisionDeInmueble) : Centimos :=
  if t.contraprestacionEnEspecie then retencionDelAdquirente t else 0

example : retencionDelAdquirente { contraprestacionAcordada := euros 300000 } = euros 9000 := by
  decide
example : retencionDelAdquirente { contraprestacionAcordada := euros 100000 } = euros 3000 := by
  decide
example :
    retencionDelAdquirente
      { contraprestacionAcordada := euros 300000, certificacionDeSujecionAlIRPFOAlIS := true } =
      0 := by
  decide
example :
    retencionDelAdquirente
      { contraprestacionAcordada := euros 300000,
        aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente := true } = 0 := by
  decide
example :
    retencionDelAdquirente
      { contraprestacionAcordada := euros 300000, situadoEnTerritorioEspanol := false } = 0 := by
  decide
example :
    retencionDelAdquirente
      { contraprestacionAcordada := euros 300000,
        transmitenteSinEstablecimientoPermanente := false } = 0 := by
  decide
example :
    ingresoACuentaDelAdquirente
      { contraprestacionAcordada := euros 300000, contraprestacionEnEspecie := true } =
      euros 9000 := by
  decide
example : ingresoACuentaDelAdquirente { contraprestacionAcordada := euros 300000 } = 0 := by decide

/-- El adquirente que acredita la sujeción del transmitente al IRPF o al Impuesto sobre Sociedades no
retiene, sea cual sea la contraprestación ([RIRNR 14.2.a)]). -/
theorem con_certificacion_de_sujecion_no_hay_retencion (t : TransmisionDeInmueble)
    (h : t.certificacionDeSujecionAlIRPFOAlIS = true) : retencionDelAdquirente t = 0 := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente exentaDeRetencionLaTransmision
  simp [h]

/-- La aportación del inmueble a la constitución o al aumento de capital de una sociedad residente
tampoco da lugar a retención ([RIRNR 14.2.b)]). -/
theorem con_aportacion_a_sociedad_residente_no_hay_retencion (t : TransmisionDeInmueble)
    (h : t.aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente = true) :
    retencionDelAdquirente t = 0 := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente exentaDeRetencionLaTransmision
  simp [h]

/-- Con las excepciones descartadas, el adquirente sitúa la retención exactamente en el 3 por ciento
de la contraprestación acordada ([RIRNR 14.1]). -/
theorem sin_excepciones_la_retencion_es_el_tres_por_ciento (t : TransmisionDeInmueble)
    (hSituado : t.situadoEnTerritorioEspanol = true)
    (hSinEP : t.transmitenteSinEstablecimientoPermanente = true)
    (hCert : t.certificacionDeSujecionAlIRPFOAlIS = false)
    (hAportacion : t.aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente = false) :
    retencionDelAdquirente t =
      aplicarPuntosBasicos t.contraprestacionAcordada tipoDeRetencionPorTransmisionDeInmueble := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente exentaDeRetencionLaTransmision
  simp [hSituado, hSinEP, hCert, hAportacion]

/-- La retención del art. 14 no puede superar la contraprestación acordada: el 3 por ciento es una
parte de ella ([RIRNR 14.1]). -/
theorem la_retencion_no_excede_la_contraprestacion (t : TransmisionDeInmueble) :
    retencionDelAdquirente t ≤ t.contraprestacionAcordada := by
  unfold retencionDelAdquirente
  split
  · exact aplicarPuntosBasicos_le_importe t.contraprestacionAcordada
      tipoDeRetencionPorTransmisionDeInmueble (by decide)
  · exact Nat.zero_le _

/-- Sin obligación de retener no hay ingreso a cuenta, aunque la contraprestación se pague en especie:
el ingreso a cuenta es la forma que toma la retención, no una obligación distinta ([RIRNR 14.1]). -/
theorem sin_retencion_no_hay_ingreso_a_cuenta (t : TransmisionDeInmueble)
    (h : obligadoARetenerElAdquirente t = false) : ingresoACuentaDelAdquirente t = 0 := by
  unfold ingresoACuentaDelAdquirente retencionDelAdquirente
  simp [h]

/-- El art. 14.2 de este Reglamento y el art. 25.2 de la Ley coinciden: sin certificación de sujeción,
la retención que formaliza este módulo es la del `retencionPorTransmisionDeInmueble` de la Ley
([RIRNR 14.2], [TRLIRNR 25.2]). -/
theorem coincide_con_la_retencion_de_la_ley (t : TransmisionDeInmueble)
    (hSituado : t.situadoEnTerritorioEspanol = true)
    (hCert : t.certificacionDeSujecionAlIRPFOAlIS = false) :
    retencionDelAdquirente t =
      retencionPorTransmisionDeInmueble t.contraprestacionAcordada
        t.aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente
        t.transmitenteSinEstablecimientoPermanente := by
  unfold retencionDelAdquirente obligadoARetenerElAdquirente exentaDeRetencionLaTransmision
    retencionPorTransmisionDeInmueble
  rw [hSituado, hCert]
  cases t.transmitenteSinEstablecimientoPermanente <;>
    cases t.aportacionAConstitucionOAumentoDeCapitalDeSociedadResidente <;> rfl

/-! ### Plazo del adquirente y del contribuyente -/

/-- Vencimiento del plazo de un mes que el adquirente tiene para declarar e ingresar la retención,
contado desde la fecha de la transmisión ([RIRNR 14.3]). -/
def vencimientoDelIngresoDeLaRetencion (fechaDeLaTransmision : Dia) : Dia :=
  Calendario.naturales.masMeses fechaDeLaTransmision 1

/-- Vencimiento del plazo de tres meses que el contribuyente tiene para declarar e ingresar el
impuesto definitivo, contado desde el término del plazo de ingreso de la retención ([RIRNR 14.4]). -/
def vencimientoDeLaDeclaracionDelContribuyente (fechaDeLaTransmision : Dia) : Dia :=
  Calendario.naturales.masMeses (vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision) 3

/-- Con el calendario de días naturales del núcleo, el mes del adquirente son treinta días contados desde
la transmisión ([RIRNR 14.3]). -/
theorem vencimientoDelIngresoDeLaRetencion_forma (fechaDeLaTransmision : Dia) :
    vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision = fechaDeLaTransmision + 30 := rfl

/-- Los tres meses del contribuyente se cuentan desde el término del plazo del adquirente, de modo que su
vencimiento son noventa días más ([RIRNR 14.4]). -/
theorem vencimientoDeLaDeclaracionDelContribuyente_forma (fechaDeLaTransmision : Dia) :
    vencimientoDeLaDeclaracionDelContribuyente fechaDeLaTransmision =
      (fechaDeLaTransmision + 30) + 90 := rfl

/-- El adquirente declara e ingresa dentro del mes siguiente a la fecha de la transmisión
([RIRNR 14.3]). -/
def dentroDelPlazoDeIngresoDeLaRetencion (fechaDeLaTransmision fechaDelIngreso : Dia) : Prop :=
  Calendario.naturales.DentroDeMeses fechaDeLaTransmision fechaDelIngreso 1

instance (fechaDeLaTransmision fechaDelIngreso : Dia) :
    Decidable (dentroDelPlazoDeIngresoDeLaRetencion fechaDeLaTransmision fechaDelIngreso) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- El contribuyente declara e ingresa el impuesto definitivo dentro del plazo de tres meses contado
desde el término del plazo de la retención ([RIRNR 14.4]): los tres meses empiezan en el vencimiento
del mes del adquirente, de modo que declarar dentro de ese mes no es declarar en plazo. -/
def dentroDelPlazoDeDeclaracionDelContribuyente (fechaDeLaTransmision fechaDeLaDeclaracion : Dia) :
    Prop :=
  vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision ≤ fechaDeLaDeclaracion ∧
    fechaDeLaDeclaracion ≤ vencimientoDeLaDeclaracionDelContribuyente fechaDeLaTransmision

instance (fechaDeLaTransmision fechaDeLaDeclaracion : Dia) :
    Decidable
      (dentroDelPlazoDeDeclaracionDelContribuyente fechaDeLaTransmision fechaDeLaDeclaracion) :=
  inferInstanceAs (Decidable (_ ∧ _))

-- Transmisión el día 10: el mes del adquirente vence el 40 y el plazo del contribuyente, el 130.
example : vencimientoDelIngresoDeLaRetencion 10 = 40 := by decide
example : vencimientoDeLaDeclaracionDelContribuyente 10 = 130 := by decide
example : dentroDelPlazoDeIngresoDeLaRetencion 10 40 := by decide
example : ¬ dentroDelPlazoDeIngresoDeLaRetencion 10 41 := by decide
example : dentroDelPlazoDeDeclaracionDelContribuyente 10 130 := by decide
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 10 131 := by decide
-- El plazo del contribuyente arranca en el término del plazo del adquirente: el día 40 está dentro y
-- el 39 no, aunque el 39 sea posterior a la transmisión del día 10.
example : dentroDelPlazoDeDeclaracionDelContribuyente 10 40 := by decide
example : ¬ dentroDelPlazoDeDeclaracionDelContribuyente 10 39 := by decide

/-- El plazo del contribuyente empieza donde acaba el del adquirente y añade tres meses: nunca vence
antes que el del adquirente ([RIRNR 14.3], [RIRNR 14.4]). -/
theorem el_plazo_del_contribuyente_es_posterior_al_del_adquirente (fechaDeLaTransmision : Dia) :
    vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision <
      vencimientoDeLaDeclaracionDelContribuyente fechaDeLaTransmision := by
  rw [vencimientoDelIngresoDeLaRetencion_forma, vencimientoDeLaDeclaracionDelContribuyente_forma]
  exact Nat.lt_add_of_pos_right (by decide)

/-- El plazo del contribuyente no depende de cuándo ingresó el adquirente: son siempre los tres meses
siguientes al término del plazo, y no al ingreso efectivo ([RIRNR 14.4]). -/
theorem el_plazo_del_contribuyente_no_depende_del_dia_de_ingreso (fechaDeLaTransmision : Dia) :
    vencimientoDeLaDeclaracionDelContribuyente fechaDeLaTransmision = fechaDeLaTransmision + 120 := by
  rw [vencimientoDeLaDeclaracionDelContribuyente_forma, Nat.add_assoc]

/-- Quien declara antes del término del plazo de ingreso de la retención no declara en plazo: los tres
meses se cuentan «a partir del término del plazo establecido para el ingreso de la retención» y no
desde la transmisión ([RIRNR 14.4]). -/
theorem declarar_antes_del_termino_del_plazo_del_adquirente_no_es_declarar_en_plazo
    (fechaDeLaTransmision fechaDeLaDeclaracion : Dia)
    (h : fechaDeLaDeclaracion < vencimientoDelIngresoDeLaRetencion fechaDeLaTransmision) :
    ¬ dentroDelPlazoDeDeclaracionDelContribuyente fechaDeLaTransmision fechaDeLaDeclaracion := by
  unfold dentroDelPlazoDeDeclaracionDelContribuyente
  intro hPlazo
  exact absurd (Nat.lt_of_le_of_lt hPlazo.1 h) (Nat.lt_irrefl _)

/-- Si la retención o el ingreso a cuenta no se ingresan, el inmueble queda afecto al pago del importe
menor entre la retención y el impuesto correspondiente ([RIRNR 14.5]). -/
def importeDeLaAfeccion (retencionNoIngresada impuestoCorrespondiente : Centimos) : Centimos :=
  importeAfectoAlPago retencionNoIngresada impuestoCorrespondiente

example : importeDeLaAfeccion (euros 9000) (euros 12000) = euros 9000 := by decide
example : importeDeLaAfeccion (euros 9000) (euros 5000) = euros 5000 := by decide

/-- La nota registral del art. 14.5 nunca responde de más que la retención del 3 por ciento que el
adquirente debía ingresar ([RIRNR 14.5]). -/
theorem la_afeccion_no_excede_la_retencion (retencion impuesto : Centimos) :
    importeDeLaAfeccion retencion impuesto ≤ retencion := by
  unfold importeDeLaAfeccion importeAfectoAlPago
  exact minCentimos_le_izq retencion impuesto

/-- La nota registral tampoco responde de más que el impuesto que corresponde al transmitente: la
afección se queda en la cifra menor de las dos ([RIRNR 14.5]). -/
theorem la_afeccion_no_excede_el_impuesto (retencion impuesto : Centimos) :
    importeDeLaAfeccion retencion impuesto ≤ impuesto := by
  unfold importeDeLaAfeccion importeAfectoAlPago
  exact minCentimos_le_der retencion impuesto

/-! ## Art. 7. Declaración por las rentas obtenidas sin establecimiento permanente -/

/-- Datos de las rentas de un contribuyente sin establecimiento permanente a efectos de la obligación
de declarar del art. 7. -/
structure DatosDeDeclaracion where
  /-- La renta está sujeta al Impuesto ([RIRNR 7.1]). -/
  rentaSujeta : Bool := true
  /-- Se practicó retención o se efectuó ingreso a cuenta sobre la renta ([RIRNR 7.3]). -/
  sePracticoRetencionOIngresoACuenta : Bool := false
  /-- La renta es una ganancia patrimonial por reembolso de participaciones en fondos de inversión
  regulados por la Ley 35/2003 ([RIRNR 7.3]). -/
  esGananciaPorReembolsoDeFondosDeInversionColectiva : Bool := false
  /-- En ese reembolso la retención practicada resultó inferior a la cuota de los arts. 24 y 25 de la
  Ley ([RIRNR 7.3]). -/
  laRetencionFueInferiorALaCuota : Bool := false
  /-- La renta está exenta por el art. 14 de la Ley o por un convenio ([RIRNR 7.3]). -/
  exentaPorElArt14DeLaLeyOPorConvenio : Bool := false
  /-- La renta está exceptuada de la obligación de retener por el apartado 3 del art. 10 de este
  Reglamento ([RIRNR 7.4]). -/
  exceptuadaDeRetencionPorElApartado3DelArt10 : Bool := false
  deriving Repr, DecidableEq

/-- [RIRNR 7.1] [RIRNR 7.3] [RIRNR 7.4] ¿Está el contribuyente obligado a presentar declaración? La
regla general es que sí por toda renta sujeta; no hay obligación por las rentas con retención o
ingreso a cuenta, salvo el reembolso de fondos de inversión en que la retención no cubrió la cuota, y
tampoco por las rentas exentas con retención; en cambio, sí la hay por las rentas exceptuadas de
retención del apartado 3 del art. 10. -/
def obligadoAPresentarDeclaracion (c : Criterios) (d : DatosDeDeclaracion) : Bool :=
  d.rentaSujeta &&
    (d.exceptuadaDeRetencionPorElApartado3DelArt10 ||
      if d.sePracticoRetencionOIngresoACuenta then
        !d.exentaPorElArt14DeLaLeyOPorConvenio &&
          d.esGananciaPorReembolsoDeFondosDeInversionColectiva && d.laRetencionFueInferiorALaCuota
      else if d.exentaPorElArt14DeLaLeyOPorConvenio then !c.laExencionSinRetencionEximeDeDeclarar
      else true)

/-- Predicado de la obligación de declarar del art. 7. -/
def ObligadoAPresentarDeclaracion (c : Criterios) (d : DatosDeDeclaracion) : Prop :=
  obligadoAPresentarDeclaracion c d = true

instance (c : Criterios) (d : DatosDeDeclaracion) : Decidable (ObligadoAPresentarDeclaracion c d) := by
  unfold ObligadoAPresentarDeclaracion
  infer_instance

-- Una renta sujeta sin retención obliga a declarar; con retención, no.
example : ObligadoAPresentarDeclaracion {} {} := by decide
example : ¬ ObligadoAPresentarDeclaracion {} { sePracticoRetencionOIngresoACuenta := true } := by
  decide
-- El reembolso de fondos de inversión se declara cuando la retención no cubrió la cuota.
example :
    ObligadoAPresentarDeclaracion {}
      { sePracticoRetencionOIngresoACuenta := true,
        esGananciaPorReembolsoDeFondosDeInversionColectiva := true,
        laRetencionFueInferiorALaCuota := true } := by
  decide
example :
    ¬ ObligadoAPresentarDeclaracion {}
      { sePracticoRetencionOIngresoACuenta := true,
        esGananciaPorReembolsoDeFondosDeInversionColectiva := true } := by
  decide
-- Las rentas exceptuadas de retención del art. 10.3 sí se declaran (art. 7.4).
example :
    ObligadoAPresentarDeclaracion {} { exceptuadaDeRetencionPorElApartado3DelArt10 := true } := by
  decide
-- Una renta no sujeta no se declara.
example : ¬ ObligadoAPresentarDeclaracion {} { rentaSujeta := false } := by decide
-- La exención sin retención: con la lectura que la hace eximir, no se declara; con la literal, sí.
example : ¬ ObligadoAPresentarDeclaracion { laExencionSinRetencionEximeDeDeclarar := true }
    { exentaPorElArt14DeLaLeyOPorConvenio := true } := by decide
example : ObligadoAPresentarDeclaracion {}
    { exentaPorElArt14DeLaLeyOPorConvenio := true } := by decide
-- Una renta exenta con retención no se declara.
example :
    ¬ ObligadoAPresentarDeclaracion {}
      { sePracticoRetencionOIngresoACuenta := true,
        exentaPorElArt14DeLaLeyOPorConvenio := true } := by
  decide

/-- Una renta exenta sobre la que se practicó retención no se declara: lo impide el párrafo segundo
del art. 7.3, que exceptúa las rentas «sujetas a retención o ingreso a cuenta pero exentas»
([RIRNR 7.3]). La regla del apartado 4 —declarar las rentas exceptuadas de retención— es otra y
precede a ésta, de modo que el caso exige que no concurra. -/
theorem la_renta_exenta_con_retencion_no_se_declara (c : Criterios) (d : DatosDeDeclaracion)
    (hNoExceptuada : d.exceptuadaDeRetencionPorElApartado3DelArt10 = false)
    (hRetencion : d.sePracticoRetencionOIngresoACuenta = true)
    (hExenta : d.exentaPorElArt14DeLaLeyOPorConvenio = true) :
    obligadoAPresentarDeclaracion c d = false := by
  unfold obligadoAPresentarDeclaracion
  rw [hRetencion, hExenta, hNoExceptuada]
  cases d.rentaSujeta <;> simp

/-- Sin renta sujeta no hay declaración que presentar, aunque la renta esté exceptuada de retención:
la obligación del art. 7.1 se anuda a rentas sujetas ([RIRNR 7.1]). -/
theorem sin_renta_sujeta_no_hay_obligacion (c : Criterios) (d : DatosDeDeclaracion)
    (h : d.rentaSujeta = false) : obligadoAPresentarDeclaracion c d = false := by
  unfold obligadoAPresentarDeclaracion
  simp [h]

/-- Las rentas exceptuadas de retención por el art. 10.3 se declaran siempre que estén sujetas, y la
exención no las salva: el art. 7.4 las somete a los apartados anteriores, que sólo exceptúan las rentas
con retención ([RIRNR 7.4]). -/
theorem las_rentas_exceptuadas_de_retencion_se_declaran (c : Criterios) (d : DatosDeDeclaracion)
    (h : d.exceptuadaDeRetencionPorElApartado3DelArt10 = true) :
    obligadoAPresentarDeclaracion c d = d.rentaSujeta := by
  unfold obligadoAPresentarDeclaracion
  simp [h]

/-- Aplicación de un convenio para evitar la doble imposición en la declaración del art. 7.1. -/
structure AplicacionDelConvenio where
  /-- El contribuyente se acoge al convenio ([RIRNR 7.1]). -/
  seAcojeAlConvenio : Bool := false
  /-- Adjunta el certificado de residencia expedido por la autoridad fiscal o el formulario previsto
  en las órdenes de desarrollo del convenio ([RIRNR 7.1]). -/
  certificadoDeResidenciaAportado : Bool := false
  deriving Repr, DecidableEq

/-- [RIRNR 7.1] Deuda tributaria de la declaración: si se invoca el convenio y se adjunta el
certificado de residencia, se aplican directamente sus límites de imposición o sus exenciones; en otro
caso rige la cuota de la Ley. -/
def deudaTributariaConConvenio (cuotaSegunLaLey limiteDelConvenio : Centimos)
    (a : AplicacionDelConvenio) : Centimos :=
  if a.seAcojeAlConvenio && a.certificadoDeResidenciaAportado then
    minCentimos cuotaSegunLaLey limiteDelConvenio
  else cuotaSegunLaLey

example : deudaTributariaConConvenio (euros 24000) (euros 15000)
    { seAcojeAlConvenio := true, certificadoDeResidenciaAportado := true } = euros 15000 := by
  decide
example : deudaTributariaConConvenio (euros 24000) (euros 15000) { seAcojeAlConvenio := true } =
    euros 24000 := by
  decide
example : deudaTributariaConConvenio (euros 12000) (euros 15000)
    { seAcojeAlConvenio := true, certificadoDeResidenciaAportado := true } = euros 12000 := by
  decide

/-- El límite del convenio nunca aumenta la cuota que resulta de la Ley: el art. 7.1 lo aplica como
límite de imposición, no como recargo ([RIRNR 7.1]). -/
theorem el_convenio_nunca_aumenta_la_cuota (cuotaSegunLaLey limiteDelConvenio : Centimos)
    (a : AplicacionDelConvenio) :
    deudaTributariaConConvenio cuotaSegunLaLey limiteDelConvenio a ≤ cuotaSegunLaLey := by
  unfold deudaTributariaConConvenio
  split
  · exact minCentimos_le_izq _ _
  · exact Nat.le_refl _

/-- Sin certificado de residencia no se aplica el límite del convenio: el art. 7.1 lo condiciona a
adjuntarlo a la declaración ([RIRNR 7.1]). -/
theorem sin_certificado_rige_la_cuota_de_la_ley (cuotaSegunLaLey limiteDelConvenio : Centimos)
    (a : AplicacionDelConvenio) (h : a.certificadoDeResidenciaAportado = false) :
    deudaTributariaConConvenio cuotaSegunLaLey limiteDelConvenio a = cuotaSegunLaLey := by
  unfold deudaTributariaConConvenio
  simp [h]

/-- [RIRNR 7.2] Los responsables solidarios del art. 9 de la Ley pueden también efectuar la
declaración e ingreso: es una facultad añadida, que no sustituye al contribuyente. -/
def puedeDeclararElResponsableSolidario : Bool := true

example : puedeDeclararElResponsableSolidario = true := by decide

theorem el_responsable_solidario_puede_declarar : puedeDeclararElResponsableSolidario = true := rfl

/-! ## Arts. 9 a 13. Obligación de retener e ingresar a cuenta -/

/-- Clases de renta que deciden la obligación de retener del art. 9 y sus excepciones del art. 10. -/
inductive ClaseDeRenta where
  /-- Renta sujeta no comprendida en ninguna excepción. -/
  | rentaSujetaNoExceptuada
  /-- Ganancia patrimonial de la regla general del art. 10.3.a), primer párrafo. -/
  | gananciaPatrimonial
  /-- Premio por participación en juegos, concursos, rifas o combinaciones aleatorias
  ([RIRNR 10.3.a).1.º]). -/
  | premioDeJuegosConcursosRifasOCombinacionesAleatorias
  /-- Transmisión de bienes inmuebles situados en territorio español del art. 14
  ([RIRNR 10.3.a).2.º]). -/
  | transmisionDeBienInmueble
  /-- Transmisión o reembolso de acciones o participaciones de instituciones de inversión colectiva
  ([RIRNR 10.3.a).3.º]). -/
  | transmisionOReembolsoDeInstitucionesDeInversionColectiva
  /-- Participaciones o acciones en los fondos y sociedades del art. 49 del Reglamento de la Ley
  35/2003, exceptuadas por el propio párrafo 3.º ([RIRNR 10.3.a).3.º]). -/
  | participacionEnFondosDelArticulo49DelReglamentoDeInstitucionesDeInversionColectiva
  /-- Renta de los párrafos b), c), e), f) y h) del apartado 3 del art. 73 del Reglamento del IRPF, no
  obtenida a través de un paraíso fiscal ([RIRNR 10.3.b)]). -/
  | rentaExceptuadaPorElReglamentoDelIRPF
  /-- La misma renta obtenida a través de un paraíso fiscal ([RIRNR 10.3.b)]). -/
  | rentaExceptuadaPorElReglamentoDelIRPFObtidaViaParaisoFiscal
  /-- Reducción de capital social con devolución de aportaciones en los supuestos del segundo párrafo
  del art. 75.3.h) del Reglamento del IRPF ([RIRNR 10.2 bis]). -/
  | reduccionDeCapitalConDevolucionDeAportaciones
  /-- Distribución de la prima de emisión de acciones en los supuestos del segundo párrafo del art.
  75.3.h) del Reglamento del IRPF ([RIRNR 10.2 bis]). -/
  | distribucionDeLaPrimaDeEmisionDeAcciones
  deriving Repr, DecidableEq

/-- [RIRNR 10.2 bis] [RIRNR 10.3] ¿Procede la retención según la clase de renta? Las ganancias
patrimoniales no se retienen salvo los premios, la transmisión de inmuebles y los reembolsos de
instituciones de inversión colectiva —sin los fondos del art. 49 de su Reglamento—, las rentas
exceptuadas por el Reglamento del IRPF se retienen cuando llegan por un paraíso fiscal y la reducción de
capital con devolución de aportaciones y la prima de emisión recuperan la retención que el apartado 2 bis
les devuelve. -/
def procedeRetencionPorLaClaseDeRenta : ClaseDeRenta → Bool
  | .rentaSujetaNoExceptuada => true
  | .gananciaPatrimonial => false
  | .premioDeJuegosConcursosRifasOCombinacionesAleatorias => true
  | .transmisionDeBienInmueble => true
  | .transmisionOReembolsoDeInstitucionesDeInversionColectiva => true
  | .participacionEnFondosDelArticulo49DelReglamentoDeInstitucionesDeInversionColectiva => false
  | .rentaExceptuadaPorElReglamentoDelIRPF => false
  | .rentaExceptuadaPorElReglamentoDelIRPFObtidaViaParaisoFiscal => true
  | .reduccionDeCapitalConDevolucionDeAportaciones => true
  | .distribucionDeLaPrimaDeEmisionDeAcciones => true

example : procedeRetencionPorLaClaseDeRenta .gananciaPatrimonial = false := by decide
example : procedeRetencionPorLaClaseDeRenta .transmisionDeBienInmueble = true := by decide
example :
    procedeRetencionPorLaClaseDeRenta
      .participacionEnFondosDelArticulo49DelReglamentoDeInstitucionesDeInversionColectiva = false := by
  decide
example : procedeRetencionPorLaClaseDeRenta .reduccionDeCapitalConDevolucionDeAportaciones = true := by
  decide
example : procedeRetencionPorLaClaseDeRenta .distribucionDeLaPrimaDeEmisionDeAcciones = true := by
  decide

/-- La reducción de capital con devolución de aportaciones y la prima de emisión son las dos rentas que
el apartado 2 bis devuelve a la retención: sin él quedarían en la excepción de las ganancias
patrimoniales ([RIRNR 10.2 bis], [RIRNR 10.3.a)]). -/
theorem la_reduccion_de_capital_y_la_prima_de_emision_si_se_retienen :
    procedeRetencionPorLaClaseDeRenta .reduccionDeCapitalConDevolucionDeAportaciones = true ∧
      procedeRetencionPorLaClaseDeRenta .distribucionDeLaPrimaDeEmisionDeAcciones = true :=
  ⟨rfl, rfl⟩

/-- Datos de un pago a efectos de la obligación de retener o de ingresar a cuenta. -/
structure DatosDeRetencion where
  /-- El perceptor actúa sin establecimiento permanente ([RIRNR 9.1]). -/
  sinEstablecimientoPermanente : Bool := true
  /-- La renta está sujeta al Impuesto ([RIRNR 9.1]). -/
  rentaSujeta : Bool := true
  /-- Se ha acreditado el pago del Impuesto o la procedencia de la exención, en los términos del art.
  31.4 de la Ley ([RIRNR 10.1], [RIRNR 10.2]). -/
  pagoOExencionAcreditados : Bool := false
  /-- Clase de renta, que decide la excepción de las ganancias patrimoniales ([RIRNR 10.3]). -/
  clase : ClaseDeRenta := .rentaSujetaNoExceptuada
  /-- La renta se satisface en especie ([RIRNR 9.2]). -/
  enEspecie : Bool := false
  deriving Repr, DecidableEq

/-- [RIRNR 9.1] [RIRNR 10.1] [RIRNR 10.3] Hay obligación de retener sobre las rentas sujetas percibidas
por contribuyentes sin establecimiento permanente, salvo que se acredite el pago del Impuesto o la
procedencia de la exención y salvo las clases de renta exceptuadas. -/
def obligadoARetenerEIngresarACuenta (d : DatosDeRetencion) : Bool :=
  d.rentaSujeta && d.sinEstablecimientoPermanente && !d.pagoOExencionAcreditados &&
    procedeRetencionPorLaClaseDeRenta d.clase

/-- [RIRNR 9.2] Cuando la renta se satisface en especie, la obligación toma la forma de ingreso a
cuenta. -/
def obligadoAIngresoACuenta (d : DatosDeRetencion) : Bool :=
  obligadoARetenerEIngresarACuenta d && d.enEspecie

example : obligadoARetenerEIngresarACuenta {} = true := by decide
example : obligadoARetenerEIngresarACuenta { sinEstablecimientoPermanente := false } = false := by
  decide
example : obligadoARetenerEIngresarACuenta { rentaSujeta := false } = false := by decide
example : obligadoARetenerEIngresarACuenta { pagoOExencionAcreditados := true } = false := by decide
example : obligadoARetenerEIngresarACuenta { clase := .gananciaPatrimonial } = false := by decide
example :
    obligadoARetenerEIngresarACuenta { clase := .rentaExceptuadaPorElReglamentoDelIRPF } = false := by
  decide
example :
    obligadoARetenerEIngresarACuenta
      { clase := .rentaExceptuadaPorElReglamentoDelIRPFObtidaViaParaisoFiscal } = true := by decide
example : obligadoAIngresoACuenta { enEspecie := true } = true := by decide
example : obligadoAIngresoACuenta {} = false := by decide

/-- El ingreso a cuenta es una forma de la obligación de retener: quien debe ingresar a cuenta debe
retener, y sin renta sujeta no hay ninguna de las dos ([RIRNR 9.1], [RIRNR 9.2]). -/
theorem el_ingreso_a_cuenta_presupone_la_obligacion_de_retener (d : DatosDeRetencion)
    (h : obligadoAIngresoACuenta d = true) : obligadoARetenerEIngresarACuenta d = true := by
  unfold obligadoAIngresoACuenta at h
  simp only [Bool.and_eq_true] at h
  exact h.1

/-- La acreditación del pago del Impuesto o de la exención excluye la retención, sea cual sea la clase
de renta ([RIRNR 10.1], [RIRNR 10.2]). -/
theorem con_pago_o_exencion_acreditados_no_se_retiene (d : DatosDeRetencion)
    (h : d.pagoOExencionAcreditados = true) : obligadoARetenerEIngresarACuenta d = false := by
  unfold obligadoARetenerEIngresarACuenta
  simp [h]

/-- Con establecimiento permanente no hay retención que practicar sobre el pago: el art. 9.1 la limita a
los contribuyentes sin establecimiento permanente ([RIRNR 9.1]). -/
theorem con_establecimiento_permanente_no_hay_retencion (d : DatosDeRetencion)
    (h : d.sinEstablecimientoPermanente = false) : obligadoARetenerEIngresarACuenta d = false := by
  unfold obligadoARetenerEIngresarACuenta
  simp [h]

/-- La ganancia patrimonial de la regla general no soporta retención ([RIRNR 10.3.a)]). -/
theorem la_ganancia_patrimonial_no_se_retiene :
    procedeRetencionPorLaClaseDeRenta .gananciaPatrimonial = false := rfl

/-- Las tres recuperaciones del párrafo 3.º del art. 10.3.a) sí soportan retención, y la participación
en los fondos del art. 49 del Reglamento de instituciones de inversión colectiva, no
([RIRNR 10.3.a).1.º], [RIRNR 10.3.a).2.º], [RIRNR 10.3.a).3.º]). -/
theorem las_tres_recuperaciones_del_articulo_10_3_a_si_se_retienen :
    procedeRetencionPorLaClaseDeRenta .premioDeJuegosConcursosRifasOCombinacionesAleatorias = true ∧
      procedeRetencionPorLaClaseDeRenta .transmisionDeBienInmueble = true ∧
        procedeRetencionPorLaClaseDeRenta
            .transmisionOReembolsoDeInstitucionesDeInversionColectiva = true ∧
          procedeRetencionPorLaClaseDeRenta
              .participacionEnFondosDelArticulo49DelReglamentoDeInstitucionesDeInversionColectiva =
            false :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- La renta exceptuada por el Reglamento del IRPF se retiene si se obtuvo a través de un paraíso
fiscal: la excepción de la letra b) no alcanza a esas rentas ([RIRNR 10.3.b)]). -/
theorem el_paraiso_fiscal_reintroduce_la_retencion :
    procedeRetencionPorLaClaseDeRenta .rentaExceptuadaPorElReglamentoDelIRPF = false ∧
      procedeRetencionPorLaClaseDeRenta
          .rentaExceptuadaPorElReglamentoDelIRPFObtidaViaParaisoFiscal = true :=
  ⟨rfl, rfl⟩

/-- La transmisión de un inmueble es la clase de renta del art. 14, y el art. 10.3.a).2.º le devuelve
expresamente la retención que la regla general de las ganancias patrimoniales le quitaba
([RIRNR 10.3.a).2.º], [RIRNR 14.1]). -/
theorem el_inmueble_recupera_la_retencion_que_la_regla_general_excluye :
    procedeRetencionPorLaClaseDeRenta .gananciaPatrimonial = false ∧
      procedeRetencionPorLaClaseDeRenta .transmisionDeBienInmueble = true :=
  ⟨rfl, rfl⟩

/-- [RIRNR 13.2] Base de la retención de los premios del art. 10.3.a).1.º: el importe del premio. -/
def baseDeLaRetencionDeUnPremio (importeDelPremio : Centimos) : Centimos :=
  importeDelPremio

/-- [RIRNR 13.3] Base de la retención en las transmisiones o reembolsos de instituciones de inversión
colectiva: la diferencia entre el valor de transmisión o reembolso y el de adquisición. -/
def baseDeLaRetencionEnInstitucionesDeInversionColectiva (valorDeTransmision valorDeAdquisicion :
    Centimos) : Centimos :=
  restarTruncado valorDeTransmision valorDeAdquisicion

example : baseDeLaRetencionDeUnPremio (euros 5000) = euros 5000 := by decide
example : baseDeLaRetencionEnInstitucionesDeInversionColectiva (euros 12000) (euros 10000) =
    euros 2000 := by
  decide
example : baseDeLaRetencionEnInstitucionesDeInversionColectiva (euros 10000) (euros 12000) = 0 := by
  decide

/-- La base de la retención de las instituciones de inversión colectiva nunca excede del valor de
transmisión y no grava las pérdidas ([RIRNR 13.3]). -/
theorem la_base_de_las_iic_no_excede_del_valor_de_transmision (transmision adquisicion : Centimos) :
    baseDeLaRetencionEnInstitucionesDeInversionColectiva transmision adquisicion ≤ transmision :=
  Nat.sub_le _ _

/-- Sujetos obligados a retener o a ingresar a cuenta: los del apartado 1 del art. 31 de la Ley, que el
art. 11.1 reproduce ([RIRNR 11.1]), más el sujeto propio que el párrafo segundo del apartado 2 añade para
la comercialización transfronteriza ([RIRNR 11.2]). -/
inductive SujetoObligadoARetener where
  /-- Entidad residente en territorio español, incluidas las entidades en régimen de atribución
  ([TRLIRNR 31.1.a]). -/
  | entidadResidente
  /-- Persona física residente que actúa en el ejercicio de una actividad económica
  ([TRLIRNR 31.1.b]). -/
  | personaFisicaResidenteConActividadEconomica
  /-- Contribuyente con establecimiento permanente ([TRLIRNR 31.1.c]). -/
  | contribuyenteConEstablecimientoPermanente
  /-- Contribuyente sin establecimiento permanente, sólo por los rendimientos del art. 30
  ([TRLIRNR 31.1.c]). -/
  | contribuyenteSinEstablecimientoPermanentePorLosRendimientosDelArticulo30
  /-- Entidad aseguradora domiciliada en otro Estado del Espacio Económico Europeo que opera en España
  en libre prestación de servicios ([TRLIRNR 31.1.e]). -/
  | entidadAseguradoraDelEspacioEconomicoEuropeo
  /-- Misión diplomática u oficina consular de un Estado extranjero en España ([TRLIRNR 31.1]). -/
  | misionDiplomaticaUOficinaConsular
  /-- Sociedad gestora de la institución de inversión colectiva o, en su defecto, la sociedad de
  inversión, en las transmisiones o reembolsos efectuados en el ámbito de la comercialización
  transfronteriza, donde la obligación corresponde «en todo caso» a la gestora ([RIRNR 11.2]). -/
  | sociedadGestoraDeLaComercializacionTransfronteriza
  deriving Repr, DecidableEq

/-- [RIRNR 11.1] [RIRNR 11.2] ¿Es el sujeto un obligado a retener? Sólo quedan fuera las misiones
diplomáticas y las oficinas consulares, que el art. 31.1 de la Ley excluye «en ningún caso»; la gestora
de la comercialización transfronteriza lo está siempre, aunque el sujeto que pague sea otro. -/
def sujetoObligadoARetener : SujetoObligadoARetener → Bool
  | .entidadResidente => true
  | .personaFisicaResidenteConActividadEconomica => true
  | .contribuyenteConEstablecimientoPermanente => true
  | .contribuyenteSinEstablecimientoPermanentePorLosRendimientosDelArticulo30 => true
  | .entidadAseguradoraDelEspacioEconomicoEuropeo => true
  | .misionDiplomaticaUOficinaConsular => false
  | .sociedadGestoraDeLaComercializacionTransfronteriza => true

example : sujetoObligadoARetener .entidadResidente = true := by decide
example : sujetoObligadoARetener .misionDiplomaticaUOficinaConsular = false := by decide
example : sujetoObligadoARetener .sociedadGestoraDeLaComercializacionTransfronteriza = true := by decide

/-- Las misiones diplomáticas y las oficinas consulares nunca están obligadas a retener, sea cual sea la
renta que satisfagan ([RIRNR 11.1], [TRLIRNR 31.1]). -/
theorem las_misiones_diplomaticas_nunca_retienen :
    sujetoObligadoARetener .misionDiplomaticaUOficinaConsular = false := rfl

/-- La entidad aseguradora del Espacio Económico Europeo que opera en libre prestación de servicios sí
está obligada por las operaciones realizadas en España ([RIRNR 11.1], [TRLIRNR 31.1.e]). -/
theorem la_aseguradora_del_eee_en_libre_prestacion_si_retiene :
    sujetoObligadoARetener .entidadAseguradoraDelEspacioEconomicoEuropeo = true := rfl

/-- En la comercialización transfronteriza la obligación no se desplaza al pagador: la asume la gestora
o, en su defecto, la sociedad de inversión ([RIRNR 11.2]). -/
theorem la_gestora_de_la_comercializacion_transfronteriza_siempre_retiene :
    sujetoObligadoARetener .sociedadGestoraDeLaComercializacionTransfronteriza = true := rfl

/-! ### Arts. 11.3 y 11.4. Quién retiene en los premios y qué asume el obligado -/

/-- [RIRNR 11.3] En los premios está obligada a retener o a ingresar a cuenta la persona o entidad que
los satisface, y no quien los percibe: se modela como la posición del sujeto en el pago. -/
def obligadoARetenerEnPremios (satisfaceElPremio : Bool) : Bool :=
  satisfaceElPremio

example : obligadoARetenerEnPremios true = true := by decide
example : obligadoARetenerEnPremios false = false := by decide

/-- Quien no satisface el premio no está obligado a retener sobre él ([RIRNR 11.3]). -/
theorem quien_no_satisface_el_premio_no_retiene (satisfaceElPremio : Bool)
    (h : satisfaceElPremio = false) : obligadoARetenerEnPremios satisfaceElPremio = false := by
  unfold obligadoARetenerEnPremios
  exact h

/-- [RIRNR 11.4] El sujeto obligado a retener asume además la obligación de efectuar el ingreso en el
Tesoro, y el incumplimiento de la primera no le excusa de la segunda. -/
def asumeElIngresoEnElTesoro : Bool := true

/-- El incumplimiento de la obligación de retener no libera del ingreso: el art. 11.4 acumula las dos
obligaciones en el mismo sujeto ([RIRNR 11.4]). -/
theorem el_incumplimiento_de_retener_no_excusa_del_ingreso : asumeElIngresoEnElTesoro = true := rfl

/-- [RIRNR 11.4] Cuando la entidad pagadora del rendimiento es la Administración del Estado, la
retención y el ingreso se efectúan de forma directa, sin el cauce ordinario del retenedor. -/
def laRetencionSeEfectuaDeFormaDirecta (entidadPagadoraEsLaAdministracionDelEstado : Bool) : Bool :=
  entidadPagadoraEsLaAdministracionDelEstado

example : laRetencionSeEfectuaDeFormaDirecta true = true := by decide
example : laRetencionSeEfectuaDeFormaDirecta false = false := by decide

/-- La Administración del Estado no retiene por el cauce del retenedor privado: su ingreso es directo
([RIRNR 11.4]). -/
theorem la_administracion_del_estado_ingresa_de_forma_directa :
    laRetencionSeEfectuaDeFormaDirecta true = true := rfl

/-! ## Art. 15. Obligaciones del retenedor y del obligado a ingresar a cuenta -/

/-- [RIRNR 15.1] Los cuatro meses en que se presenta la declaración del trimestre natural anterior:
abril, julio, octubre y enero. -/
def mesesDelPlazoTrimestral : List Nat := [4, 7, 10, 1]

/-- [RIRNR 15.1] La declaración trimestral se presenta en los veinte primeros días naturales de abril,
julio, octubre y enero. -/
def dentroDelPlazoTrimestral (mes dia : Nat) : Bool :=
  mesesDelPlazoTrimestral.contains mes && 1 ≤ dia && dia ≤ 20

/-- [RIRNR 15.1] Para los retenedores del art. 71.3.1.º del Reglamento del IVA la declaración es
mensual: los veinte primeros días naturales de cada mes. -/
def dentroDelPlazoMensual (dia : Nat) : Bool :=
  1 ≤ dia && dia ≤ 20

/-- [RIRNR 15.2] La declaración anual se presenta en los veinte primeros días naturales de enero. -/
def dentroDelPlazoAnual (dia : Nat) : Bool :=
  1 ≤ dia && dia ≤ 20

/-- [RIRNR 15.2] Si la declaración anual se presenta en soporte directamente legible por ordenador o
generada con los módulos de impresión de la Administración, el plazo va del 1 al 31 de enero. -/
def dentroDelPlazoAnualEnSoporteLegiblePorOrdenador (dia : Nat) : Bool :=
  1 ≤ dia && dia ≤ 31

example : dentroDelPlazoTrimestral 4 20 = true := by decide
example : dentroDelPlazoTrimestral 4 21 = false := by decide
example : dentroDelPlazoTrimestral 3 10 = false := by decide
example : dentroDelPlazoTrimestral 1 1 = true := by decide
example : dentroDelPlazoTrimestral 4 0 = false := by decide
example : dentroDelPlazoMensual 20 = true := by decide
example : dentroDelPlazoMensual 21 = false := by decide
example : dentroDelPlazoAnual 20 = true := by decide
example : dentroDelPlazoAnualEnSoporteLegiblePorOrdenador 31 = true := by decide
example : dentroDelPlazoAnualEnSoporteLegiblePorOrdenador 32 = false := by decide

/-- El plazo trimestral sólo cae en enero, abril, julio y octubre: en los demás meses no hay ventana de
presentación trimestral ([RIRNR 15.1]). -/
theorem el_plazo_trimestral_solo_cae_en_cuatro_meses (mes dia : Nat)
    (h : dentroDelPlazoTrimestral mes dia = true) :
    mes = 1 ∨ mes = 4 ∨ mes = 7 ∨ mes = 10 := by
  unfold dentroDelPlazoTrimestral mesesDelPlazoTrimestral at h
  simp only [List.contains_cons, List.contains_nil, Bool.or_eq_true, Bool.and_eq_true,
    beq_iff_eq] at h
  grind

/-- El plazo anual del soporte legible por ordenador contiene al de los veinte primeros días: quien
presenta en plazo siempre lo hace dentro de enero ([RIRNR 15.2]). -/
theorem el_plazo_anual_ampliado_contiene_al_ordinario (dia : Nat)
    (h : dentroDelPlazoAnual dia = true) :
    dentroDelPlazoAnualEnSoporteLegiblePorOrdenador dia = true := by
  unfold dentroDelPlazoAnual dentroDelPlazoAnualEnSoporteLegiblePorOrdenador at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, by omega⟩

/-- [RIRNR 15.1] La declaración negativa se presenta cuando se han satisfecho rentas de las del art. 31.4
de la Ley, es decir, rentas sin retención. -/
def obligadoADeclaracionNegativa (satisfaceRentasDelApartado4DelArt31 : Bool) : Bool :=
  satisfaceRentasDelApartado4DelArt31

example : obligadoADeclaracionNegativa true = true := by decide
example : obligadoADeclaracionNegativa false = false := by decide

/-- [RIRNR 15.3] El retenedor expide al contribuyente certificación de las retenciones practicadas y, en
los términos del art. 15.4, le comunica el porcentaje aplicado al satisfacer la renta. -/
def expideCertificacionYComunicaElPorcentaje : Bool := true

theorem el_retenedor_certifica_y_comunica_el_porcentaje :
    expideCertificacionYComunicaElPorcentaje = true := rfl

/-! ## Art. 16. Devolución del exceso -/

/-- [RIRNR 16.1] [RIRNR 14.4] [RIRNR 22.3] Importe que la Administración devuelve cuando lo satisfecho
supera lo debido: el exceso de lo pagado sobre la cuota. -/
def excesoDeLoPagadoSobreLoDebido (pagado debido : Centimos) : Centimos :=
  restarTruncado pagado debido

example : excesoDeLoPagadoSobreLoDebido (euros 9000) (euros 6000) = euros 3000 := by decide
example : excesoDeLoPagadoSobreLoDebido (euros 6000) (euros 9000) = 0 := by decide

/-- La devolución nunca supera lo efectivamente satisfecho ([RIRNR 16.1]). -/
theorem la_devolucion_no_excede_lo_pagado (pagado debido : Centimos) :
    excesoDeLoPagadoSobreLoDebido pagado debido ≤ pagado :=
  Nat.sub_le _ _

/-- Si lo pagado no supera la cuota no hay exceso que devolver: el art. 16.1 sólo devuelve la retención
«superior a la cuota» ([RIRNR 16.1]). -/
theorem sin_exceso_no_hay_devolucion (pagado debido : Centimos) (h : pagado ≤ debido) :
    excesoDeLoPagadoSobreLoDebido pagado debido = 0 := by
  unfold excesoDeLoPagadoSobreLoDebido restarTruncado
  exact Nat.sub_eq_zero_of_le h

/-- Con exceso, lo debido más lo devuelto reconstruye lo pagado ([RIRNR 16.1]). -/
theorem lo_devuelto_completa_lo_pagado (pagado debido : Centimos) (h : debido ≤ pagado) :
    debido + excesoDeLoPagadoSobreLoDebido pagado debido = pagado := by
  unfold excesoDeLoPagadoSobreLoDebido restarTruncado
  exact Nat.add_sub_of_le h

/-! ## Art. 17. Documento acreditativo del desplazamiento al extranjero -/

/-- [RIRNR 17.2] Umbral de permanencia que hace previsible la adquisición de la condición de no
residente: más de 183 días en el año natural del desplazamiento o, en su defecto, en el siguiente. -/
def umbralDePermanenciaEnElPaisDeDestino : Nat := 183

/-- [RIRNR 17.2] Es previsible que la permanencia en el país de destino supere el umbral cuando los días
superan los 183. -/
def previsiblePermanenciaSuperiorAlUmbral (diasDePermanencia : Nat) : Bool :=
  umbralDePermanenciaEnElPaisDeDestino < diasDePermanencia

example : previsiblePermanenciaSuperiorAlUmbral 184 = true := by decide
example : previsiblePermanenciaSuperiorAlUmbral 183 = false := by decide

/-- [RIRNR 17.4] Años naturales a los que extienden sus efectos el documento acreditativo: el del
desplazamiento y el siguiente o, si no cabe computar el del desplazamiento, los dos inmediatos
siguientes. -/
def aniosDeEfectosDelDocumentoAcreditativo (anioDelDesplazamiento : Nat)
    (sePuedeComputarElAnioDelDesplazamiento : Bool) : List Nat :=
  if sePuedeComputarElAnioDelDesplazamiento then [anioDelDesplazamiento, anioDelDesplazamiento + 1]
  else [anioDelDesplazamiento + 1, anioDelDesplazamiento + 2]

/-- [RIRNR 17.4] ¿Alcanza el documento acreditativo a este año natural? -/
def elDocumentoAcreditativoAlcanzaElAnio (anioDelDesplazamiento anio : Nat)
    (sePuedeComputarElAnioDelDesplazamiento : Bool) : Bool :=
  (aniosDeEfectosDelDocumentoAcreditativo anioDelDesplazamiento
      sePuedeComputarElAnioDelDesplazamiento).contains anio

example : elDocumentoAcreditativoAlcanzaElAnio 2025 2026 true = true := by decide
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2027 true = false := by decide
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2025 false = false := by decide
example : elDocumentoAcreditativoAlcanzaElAnio 2025 2027 false = true := by decide

/-- Los efectos del documento acreditativo se extienden, como máximo, a dos años naturales
([RIRNR 17.4]). -/
theorem los_efectos_duran_dos_anios (anioDelDesplazamiento : Nat)
    (sePuedeComputarElAnioDelDesplazamiento : Bool) :
    (aniosDeEfectosDelDocumentoAcreditativo anioDelDesplazamiento
        sePuedeComputarElAnioDelDesplazamiento).length = 2 := by
  unfold aniosDeEfectosDelDocumentoAcreditativo
  cases sePuedeComputarElAnioDelDesplazamiento <;> rfl

/-- Si no se puede computar el año del desplazamiento, el documento no alcanza a ese año: los efectos
empiezan al año siguiente ([RIRNR 17.4]). -/
theorem sin_el_anio_del_desplazamiento_los_efectos_empiezan_despues (anioDelDesplazamiento : Nat) :
    elDocumentoAcreditativoAlcanzaElAnio anioDelDesplazamiento anioDelDesplazamiento false = false := by
  unfold elDocumentoAcreditativoAlcanzaElAnio aniosDeEfectosDelDocumentoAcreditativo
  simp

/-- Computable el año del desplazamiento, el documento acreditativo alcanza a ese mismo año: los efectos
empiezan en él y no en el siguiente ([RIRNR 17.4]). -/
theorem los_efectos_alcanzan_el_anio_del_desplazamiento (anioDelDesplazamiento : Nat) :
    elDocumentoAcreditativoAlcanzaElAnio anioDelDesplazamiento anioDelDesplazamiento true = true := by
  unfold elDocumentoAcreditativoAlcanzaElAnio aniosDeEfectosDelDocumentoAcreditativo
  simp

/-- Los diez días hábiles que la Administración tiene para expedir el documento acreditativo desde que
se presenta la comunicación ([RIRNR 17.3]). -/
def dentroDelPlazoDeExpedicionDelDocumento (cal : Calendario) (fechaDePresentacion
    fechaDelDocumento : Dia) : Prop :=
  cal.DentroDeHabiles fechaDePresentacion fechaDelDocumento 10

instance (cal : Calendario) (fechaDePresentacion fechaDelDocumento : Dia) :
    Decidable (dentroDelPlazoDeExpedicionDelDocumento cal fechaDePresentacion fechaDelDocumento) :=
  inferInstanceAs (Decidable (_ ∧ _))

-- Presentada el lunes 0 y con fines de semana inhábiles, la expedición cabe hasta el día 14
-- (diez días hábiles) y ya no cabe el 15.
example : dentroDelPlazoDeExpedicionDelDocumento Calendario.conFinesDeSemana 0 11 := by decide
example : dentroDelPlazoDeExpedicionDelDocumento Calendario.conFinesDeSemana 0 14 := by decide
example : ¬ dentroDelPlazoDeExpedicionDelDocumento Calendario.conFinesDeSemana 0 15 := by decide
-- El día de la presentación no cuenta: el plazo empieza al día siguiente.
example : ¬ dentroDelPlazoDeExpedicionDelDocumento Calendario.conFinesDeSemana 0 0 := by decide

/-- La comunicación no exime al trabajador de acreditar su nueva residencia fiscal: el documento sólo
sirve para que el pagador practique las retenciones de este Impuesto a partir de la fecha que indique
([RIRNR 17.6]). -/
def laComunicacionEximeDeAcreditarLaNuevaResidencia : Bool := false

example : laComunicacionEximeDeAcreditarLaNuevaResidencia = false := by decide

/-! ## Arts. 21 a 24. Opción de tributar con las normas del IRPF -/

/-- [RIRNR 21.1] [TRLIRNR 46.7] Requisito de residencia: persona física que acredita su domicilio en otro
Estado miembro de la Unión Europea —o del Espacio Económico Europeo si se adopta esa lectura— y no reside
en un paraíso fiscal. La exclusión del paraíso fiscal no está en el art. 21.1 del Reglamento, que sólo dice
«residentes en un Estado miembro de la Unión Europea»: la pone el art. 46.7 de la Ley, que la hace extensiva
a todo el régimen. -/
def cumpleElRequisitoDeResidencia (c : Criterios) (d : DatosOpcion46) : Bool :=
  d.esPersonaFisica && d.domicilioAcreditado && !d.estado.paraisoFiscal &&
    (if c.laOpcionAlcanzaAlEspacioEconomicoEuropeo then ResidenteUEOEEEConIntercambio d.estado
     else d.estado.zona == Zona.unionEuropea)

/-- [RIRNR 21.1.b)] Requisito del mínimo personal y familiar: renta obtenida en España inferior al 90 por
ciento del mínimo que le habría correspondido de haber sido residente, renta obtenida fuera de España
inferior a «dicho mínimo» —o al 90 por ciento, según el criterio— y tributación efectiva por este
Impuesto de las rentas españolas. Las comparaciones se hacen con productos cruzados para que el
truncamiento no altere el resultado. -/
def cumpleElRequisitoDelMinimo (c : Criterios) (d : DatosOpcion46) : Bool :=
  d.rentaEnEspana * 100 < d.minimoPersonalYFamiliar * 90 &&
    (if c.noventaPorCientoTambienParaLaRentaFueraDeEspana then
       d.rentaFueraDeEspana * 100 < d.minimoPersonalYFamiliar * 90
     else d.rentaFueraDeEspana < d.minimoPersonalYFamiliar) &&
      d.tributaronEfectivamentePorEsteImpuesto

/-- Con los criterios por defecto, el requisito del mínimo del Reglamento es exactamente el de la letra
b) del art. 46.1 de la Ley: el Reglamento no añade ni quita nada ([RIRNR 21.1.b)], [TRLIRNR 46.1.b]). -/
theorem con_los_criterios_por_defecto_el_minimo_coincide_con_la_ley (d : DatosOpcion46) :
    cumpleElRequisitoDelMinimo {} d = cumpleLaLetraBDel461 d := rfl

/-- [RIRNR 21.1] [RIRNR 21.2] El contribuyente puede solicitar el régimen opcional si lo acredita, es
residente en otro Estado miembro de la Unión Europea y cumple el requisito del 75 por ciento de rentas
del trabajo y de actividades económicas o el del mínimo personal y familiar. -/
def puedeSolicitarElRegimenOpcional (c : Criterios) (d : DatosOpcion46) (acreditado : Bool) : Bool :=
  acreditado && cumpleElRequisitoDeResidencia c d &&
    (cumpleLaLetraADel461 d || cumpleElRequisitoDelMinimo c d)

/-- Predicado de la solicitud del régimen opcional. -/
def PuedeSolicitarElRegimenOpcional (c : Criterios) (d : DatosOpcion46) (acreditado : Bool) : Prop :=
  puedeSolicitarElRegimenOpcional c d acreditado = true

instance (c : Criterios) (d : DatosOpcion46) (acreditado : Bool) :
    Decidable (PuedeSolicitarElRegimenOpcional c d acreditado) := by
  unfold PuedeSolicitarElRegimenOpcional
  infer_instance

/-- Un residente en Francia con 100.000 euros de renta, de los que 80.000 son rendimientos del trabajo
obtenidos en España que tributaron por este Impuesto, cumple el 75 por ciento del art. 21.1.a). -/
def residenteEnFranciaConOchentaPorCiento : DatosOpcion46 where
  estado := { zona := .unionEuropea }
  domicilioAcreditado := true
  rentaTotalMundial := euros 100000
  rentaDelTrabajoYActividadesEnEspana := euros 80000
  tributaronEfectivamentePorEsteImpuesto := true

example : PuedeSolicitarElRegimenOpcional {} residenteEnFranciaConOchentaPorCiento true := by decide
example : ¬ PuedeSolicitarElRegimenOpcional {} residenteEnFranciaConOchentaPorCiento false := by decide
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteEnFranciaConOchentaPorCiento with
        rentaDelTrabajoYActividadesEnEspana := euros 74000 } true := by
  decide
example :
    PuedeSolicitarElRegimenOpcional {}
      { residenteEnFranciaConOchentaPorCiento with
        rentaDelTrabajoYActividadesEnEspana := euros 75000 } true := by
  decide
-- El 75 por ciento exige que esas rentas hayan tributado efectivamente por este Impuesto.
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteEnFranciaConOchentaPorCiento with tributaronEfectivamentePorEsteImpuesto := false }
      true := by
  decide
-- Un residente en un tercer Estado no puede optar en ninguna de las dos lecturas.
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteEnFranciaConOchentaPorCiento with estado := { zona := .tercerEstado } } true := by
  decide
example :
    ¬ PuedeSolicitarElRegimenOpcional { laOpcionAlcanzaAlEspacioEconomicoEuropeo := false }
      { residenteEnFranciaConOchentaPorCiento with estado := { zona := .tercerEstado } } true := by
  decide
-- Un residente en un paraíso fiscal tampoco.
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteEnFranciaConOchentaPorCiento with
        estado := { zona := .unionEuropea, paraisoFiscal := true } } true := by
  decide

/-- Un residente en Noruega, Estado del Espacio Económico Europeo con intercambio efectivo de
información, con el mismo 80 por ciento de rentas del trabajo. -/
def residenteEnNoruega : DatosOpcion46 :=
  { residenteEnFranciaConOchentaPorCiento with
    estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true } }

example : PuedeSolicitarElRegimenOpcional {} residenteEnNoruega true := by decide
example :
    ¬ PuedeSolicitarElRegimenOpcional { laOpcionAlcanzaAlEspacioEconomicoEuropeo := false }
      residenteEnNoruega true := by
  decide
example :
    ¬ PuedeSolicitarElRegimenOpcional {}
      { residenteEnNoruega with estado := { zona := .espacioEconomicoEuropeo } } true := by
  decide

/-- Con los criterios por defecto, lo que permite el art. 21 del Reglamento lo permite ya el art. 46 de
la Ley: el Reglamento no crea una opción que la Ley no reconozca
([RIRNR 21.1], [TRLIRNR 46.1]). -/
theorem lo_que_permite_el_reglamento_lo_permite_la_ley (d : DatosOpcion46) (acreditado : Bool)
    (h : puedeSolicitarElRegimenOpcional {} d acreditado = true) : puedeOptar d = true := by
  unfold puedeSolicitarElRegimenOpcional cumpleElRequisitoDeResidencia cumpleElRequisitoDelMinimo
    puedeOptar cumpleLaLetraBDel461 at *
  simp only [Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  grind

/-- Sea cual sea la lectura sobre el Espacio Económico Europeo, el residente en un tercer Estado no
acredita el requisito de residencia del art. 21.1 ([RIRNR 21.1]). -/
theorem el_residente_en_un_tercer_estado_no_cumple_el_requisito (c : Criterios)
    (intercambio : Bool) :
    cumpleElRequisitoDeResidencia c
      { residenteEnFranciaConOchentaPorCiento with
        estado := { zona := .tercerEstado, intercambioEfectivo := intercambio } } = false := by
  unfold cumpleElRequisitoDeResidencia ResidenteUEOEEEConIntercambio
  cases c.laOpcionAlcanzaAlEspacioEconomicoEuropeo <;> simp

/-- La no residencia en un paraíso fiscal es condición de la opción, no un requisito que la acreditación
pueda sustituir ([TRLIRNR 46.7], [RIRNR 21.1]). -/
theorem el_residente_en_un_paraiso_fiscal_no_cumple_el_requisito (c : Criterios) :
    cumpleElRequisitoDeResidencia c
      { residenteEnFranciaConOchentaPorCiento with
        estado := { zona := .unionEuropea, paraisoFiscal := true } } = false := by
  unfold cumpleElRequisitoDeResidencia
  simp

/-- [RIRNR 21.3.a)] [TRLIRNR 46.9] El cónyuge y, en su caso, los restantes miembros de la unidad familiar
acreditan su residencia en otro Estado miembro de la Unión Europea. El art. 46.9 de la Ley extiende la
opción al Espacio Económico Europeo con efectivo intercambio de información, y se aplica aquí el mismo
criterio que al contribuyente: si la opción alcanza al Espacio Económico Europeo, alcanza también a los
demás miembros, porque el 46.9 se refiere al artículo entero y el 46.8 es la unidad familiar. -/
def cumpleElRequisitoDeResidenciaDeLosDemasMiembros (c : Criterios) (e : Estado) : Bool :=
  if c.laOpcionAlcanzaAlEspacioEconomicoEuropeo then ResidenteUEOEEEConIntercambio e
  else e.zona == Zona.unionEuropea

/-- Datos de la solicitud de la unidad familiar del art. 21.3. -/
structure DatosDeUnidadFamiliar where
  /-- Datos de las rentas de todos los miembros, ya agregados ([RIRNR 21.3.b)]). -/
  rentasDeLaFamilia : DatosOpcion46 := {}
  /-- Estado de residencia del cónyuge y, en su caso, de los restantes miembros de la unidad familiar: su
  residencia en otro Estado miembro de la Unión Europea —o del Espacio Económico Europeo, según el
  criterio— se decide con `cumpleElRequisitoDeResidenciaDeLosDemasMiembros` ([RIRNR 21.3.a)]). -/
  estadoDelConyugeYDemasMiembros : Estado := {}
  /-- La solicitud la formulan todos los miembros de la unidad familiar o sus representantes legales
  ([RIRNR 21.3.c)]). -/
  solicitudFormuladaPorTodosLosMiembros : Bool := false
  /-- Se acredita el cumplimiento de los requisitos ([RIRNR 21.1]). -/
  acreditado : Bool := false
  deriving Repr, DecidableEq

/-- [RIRNR 21.3] La unidad familiar puede pedir que el régimen se le aplique con las normas de
tributación conjunta del IRPF si todos sus miembros residen en otro Estado miembro de la Unión Europea —o
del Espacio Económico Europeo con intercambio efectivo, si el criterio alcanza a los demás miembros—, los
requisitos del art. 21.1 se cumplen con la totalidad de las rentas de todos ellos y la solicitud la
formulan todos. -/
def puedeSolicitarEnUnidadFamiliar (c : Criterios) (d : DatosDeUnidadFamiliar) : Bool :=
  cumpleElRequisitoDeResidenciaDeLosDemasMiembros c d.estadoDelConyugeYDemasMiembros &&
    d.solicitudFormuladaPorTodosLosMiembros &&
      puedeSolicitarElRegimenOpcional c d.rentasDeLaFamilia d.acreditado

example :
    puedeSolicitarEnUnidadFamiliar {}
      { rentasDeLaFamilia := residenteEnFranciaConOchentaPorCiento,
        estadoDelConyugeYDemasMiembros := { zona := .unionEuropea },
        solicitudFormuladaPorTodosLosMiembros := true, acreditado := true } = true := by decide
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { rentasDeLaFamilia := residenteEnFranciaConOchentaPorCiento,
        estadoDelConyugeYDemasMiembros := { zona := .unionEuropea },
        acreditado := true } := by decide
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { rentasDeLaFamilia := residenteEnFranciaConOchentaPorCiento,
        solicitudFormuladaPorTodosLosMiembros := true, acreditado := true } := by decide
-- Si las rentas de toda la familia no llegan al 75 por ciento, no hay régimen conjunto.
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { rentasDeLaFamilia :=
          { residenteEnFranciaConOchentaPorCiento with rentaTotalMundial := euros 200000 },
        estadoDelConyugeYDemasMiembros := { zona := .unionEuropea },
        solicitudFormuladaPorTodosLosMiembros := true, acreditado := true } := by decide
-- Un cónyuge residente en un tercer Estado cierra el régimen conjunto con cualquier criterio.
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { rentasDeLaFamilia := residenteEnFranciaConOchentaPorCiento,
        estadoDelConyugeYDemasMiembros := { zona := .tercerEstado },
        solicitudFormuladaPorTodosLosMiembros := true, acreditado := true } := by decide
-- Noruega: si la opción alcanza al Espacio Económico Europeo, el cónyuge noruego no la cierra.
example :
    puedeSolicitarEnUnidadFamiliar {}
      { rentasDeLaFamilia := residenteEnNoruega,
        estadoDelConyugeYDemasMiembros :=
          { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true },
        solicitudFormuladaPorTodosLosMiembros := true, acreditado := true } := by decide
example :
    ¬ puedeSolicitarEnUnidadFamiliar { laOpcionAlcanzaAlEspacioEconomicoEuropeo := false }
      { rentasDeLaFamilia := residenteEnNoruega,
        estadoDelConyugeYDemasMiembros :=
          { zona := .espacioEconomicoEuropeo, intercambioEfectivo := true },
        solicitudFormuladaPorTodosLosMiembros := true, acreditado := true } := by decide
-- Sin intercambio efectivo de información, el miembro del Espacio Económico Europeo no vale.
example :
    ¬ puedeSolicitarEnUnidadFamiliar {}
      { rentasDeLaFamilia := residenteEnNoruega,
        estadoDelConyugeYDemasMiembros := { zona := .espacioEconomicoEuropeo },
        solicitudFormuladaPorTodosLosMiembros := true, acreditado := true } := by decide

/-- En la unidad familiar la opción exige que la pidan todos los miembros: la falta de uno de ellos cierra
el régimen conjunto ([RIRNR 21.3.c)]). -/
theorem sin_la_solicitud_de_todos_no_hay_opcion_conjunta (c : Criterios) (d : DatosDeUnidadFamiliar)
    (h : d.solicitudFormuladaPorTodosLosMiembros = false) :
    puedeSolicitarEnUnidadFamiliar c d = false := by
  unfold puedeSolicitarEnUnidadFamiliar
  simp [h]

/-- La unidad familiar tampoco puede acogerse si el cónyuge no reside en otro Estado miembro de la Unión
Europea ([RIRNR 21.3.a)]). -/
theorem sin_residencia_del_conyuge_no_hay_opcion_conjunta (c : Criterios) (d : DatosDeUnidadFamiliar)
    (h : cumpleElRequisitoDeResidenciaDeLosDemasMiembros c d.estadoDelConyugeYDemasMiembros = false) :
    puedeSolicitarEnUnidadFamiliar c d = false := by
  unfold puedeSolicitarEnUnidadFamiliar
  simp [h]

/-- El criterio del Espacio Económico Europeo vale lo mismo para el contribuyente que para los demás
miembros: con `laOpcionAlcanzaAlEspacioEconomicoEuropeo` en verdadero, el cónyuge de un Estado del Espacio
Económico Europeo con intercambio efectivo cumple el art. 21.3.a) igual que el contribuyente cumple el
art. 21.1 ([RIRNR 21.3.a)], [TRLIRNR 46.9]). -/
theorem el_criterio_del_eee_es_el_mismo_para_toda_la_unidad_familiar (intercambio : Bool) :
    cumpleElRequisitoDeResidenciaDeLosDemasMiembros { laOpcionAlcanzaAlEspacioEconomicoEuropeo := true }
        { zona := .espacioEconomicoEuropeo, intercambioEfectivo := intercambio } =
      cumpleElRequisitoDeResidencia
        { laOpcionAlcanzaAlEspacioEconomicoEuropeo := true }
        { estado := { zona := .espacioEconomicoEuropeo, intercambioEfectivo := intercambio },
          domicilioAcreditado := true } := by
  unfold cumpleElRequisitoDeResidenciaDeLosDemasMiembros cumpleElRequisitoDeResidencia
    ResidenteUEOEEEConIntercambio
  cases intercambio <;> rfl

/-- [RIRNR 21.4] Último día del período impositivo de la opción: el 31 de diciembre o, si el contribuyente
fallece antes, el día del fallecimiento. -/
def diaFinalDelPeriodoImpositivo (anio : Nat) (diaDelFallecimiento : Option Fecha) : Fecha :=
  match diaDelFallecimiento with
  | some f => f
  | none => ⟨anio, 12, 31⟩

example : diaFinalDelPeriodoImpositivo 2025 none = ⟨2025, 12, 31⟩ := by decide
example : diaFinalDelPeriodoImpositivo 2025 (some ⟨2025, 6, 30⟩) = ⟨2025, 6, 30⟩ := by decide

/-- [RIRNR 21.4] Los miembros de la unidad familiar se determinan según la situación a 31 de diciembre de
cada año. -/
def seDeterminanLosMiembrosALaFecha (f : Fecha) : Bool :=
  f.mes == 12 && f.dia == 31

example : seDeterminanLosMiembrosALaFecha ⟨2025, 12, 31⟩ = true := by decide
example : seDeterminanLosMiembrosALaFecha ⟨2025, 12, 30⟩ = false := by decide

/-- La fecha de determinación de los miembros de la unidad familiar no depende del año: siempre es el 31
de diciembre ([RIRNR 21.4]). -/
theorem la_determinacion_es_siempre_a_31_de_diciembre (anio : Nat) :
    seDeterminanLosMiembrosALaFecha ⟨anio, 12, 31⟩ = true := by
  unfold seDeterminanLosMiembrosALaFecha
  simp

/-- Sin fallecimiento, el período impositivo de la opción coincide con el año natural ([RIRNR 21.4]). -/
theorem sin_fallecimiento_el_periodo_es_el_anio_natural (anio : Nat) :
    diaFinalDelPeriodoImpositivo anio none = ⟨anio, 12, 31⟩ := rfl

/-- El fallecimiento antes del 31 de diciembre acorta el período impositivo a ese día ([RIRNR 21.4]). -/
theorem el_fallecimiento_acorta_el_periodo (anio : Nat) (f : Fecha) :
    diaFinalDelPeriodoImpositivo anio (some f) = f := rfl

/-- [RIRNR 22.2.c)] Tipo medio de gravamen: la cuota líquida total minorada en las deducciones del art. 81
del texto refundido del IRPF, dividida por la base liquidable y expresada en puntos básicos, que son los
dos decimales que exige el precepto. Se apoya en el tipo medio del art. 46.3 de la Ley. -/
def tipoMedioDeGravamenDelRegimenOpcional (cuotaLiquidaTotal deduccionesDelArticulo81DelIRPF
    baseLiquidable : Centimos) : PuntosBasicos :=
  tipoMedioDeGravamen (restarTruncado cuotaLiquidaTotal deduccionesDelArticulo81DelIRPF) baseLiquidable

/-- [RIRNR 22.2.d)] Cuota del régimen opcional: el tipo medio se aplica a la parte de base liquidable
correspondiente a las rentas obtenidas durante el período en territorio español. -/
def cuotaDelRegimenOpcional (cuotaLiquidaTotal deduccionesDelArticulo81DelIRPF baseLiquidable
    baseLiquidableEnEspana : Centimos) : Centimos :=
  aplicarPuntosBasicos baseLiquidableEnEspana
    (tipoMedioDeGravamenDelRegimenOpcional cuotaLiquidaTotal deduccionesDelArticulo81DelIRPF
      baseLiquidable)

-- Una base liquidable de 100.000 euros con una cuota líquida de 30.000 da un tipo del 30 por ciento;
-- sobre 60.000 euros de rentas españolas, la cuota es de 18.000 euros.
example :
    tipoMedioDeGravamenDelRegimenOpcional (euros 30000) 0 (euros 100000) = 3000 := by decide
example :
    cuotaDelRegimenOpcional (euros 30000) 0 (euros 100000) (euros 60000) = euros 18000 := by decide
example :
    tipoMedioDeGravamenDelRegimenOpcional (euros 30000) (euros 6000) (euros 100000) = 2400 := by
  decide
example : tipoMedioDeGravamenDelRegimenOpcional (euros 30000) 0 0 = 0 := by decide
-- Un tipo medio del 30 por ciento sobre una base liquidable española de 0 euros da cuota cero.
example : cuotaDelRegimenOpcional (euros 30000) 0 (euros 100000) 0 = 0 := by decide

/-- El tipo medio no baja cuando crece la cuota líquida, con la base liquidable fija ([RIRNR 22.2.c)]). -/
theorem el_tipo_medio_nunca_baja_al_crecer_el_numerador (a b den : Centimos) (h : a ≤ b) :
    tipoMedioDeGravamen a den ≤ tipoMedioDeGravamen b den := by
  unfold tipoMedioDeGravamen
  split
  · decide
  · next _ =>
    apply Nat.div_le_div_right
    exact Nat.mul_le_mul_right 10000 h

/-- Aumentar las deducciones del art. 81 del IRPF nunca sube el tipo medio: el tipo es decreciente en lo
deducible ([RIRNR 22.2.c)]). -/
theorem mas_deducciones_nunca_suben_el_tipo (cuotaLiquidaTotal baseLiquidable a b : Centimos)
    (h : a ≤ b) :
    tipoMedioDeGravamenDelRegimenOpcional cuotaLiquidaTotal b baseLiquidable ≤
      tipoMedioDeGravamenDelRegimenOpcional cuotaLiquidaTotal a baseLiquidable := by
  unfold tipoMedioDeGravamenDelRegimenOpcional
  apply el_tipo_medio_nunca_baja_al_crecer_el_numerador
  exact Nat.sub_le_sub_left h cuotaLiquidaTotal

/-- Un tipo medio no puede superar el 100 por ciento si la cuota líquida no supera la base liquidable
([RIRNR 22.2.c)]). -/
theorem el_tipo_medio_no_rebasa_el_cien_por_ciento (n d : Centimos) (h : n ≤ d) :
    tipoMedioDeGravamen n d ≤ 10000 := by
  unfold tipoMedioDeGravamen
  split
  · decide
  · next _ =>
    apply Nat.div_le_of_le_mul
    exact Nat.mul_le_mul_right 10000 h

/-- [RIRNR 22.3] Si la cuota del régimen opcional es inferior a lo satisfecho por este Impuesto,
incluidos los pagos a cuenta, la Administración devuelve el exceso. -/
def devolucionDelRegimenOpcional (cuotaDelRegimen totalSatisfechoPorElImpuesto : Centimos) : Centimos :=
  excesoDeLoPagadoSobreLoDebido totalSatisfechoPorElImpuesto cuotaDelRegimen

example : devolucionDelRegimenOpcional (euros 5000) (euros 9000) = euros 4000 := by decide
example : devolucionDelRegimenOpcional (euros 9000) (euros 5000) = 0 := by decide

/-- No hay devolución si la cuota del régimen opcional alcanza lo ya satisfecho ([RIRNR 22.3]). -/
theorem sin_exceso_no_hay_devolucion_del_regimen_opcional (cuota total : Centimos)
    (h : total ≤ cuota) : devolucionDelRegimenOpcional cuota total = 0 :=
  sin_exceso_no_hay_devolucion total cuota h

/-- La devolución del régimen opcional nunca supera lo satisfecho por el Impuesto ([RIRNR 22.3]). -/
theorem la_devolucion_del_regimen_opcional_no_excede_lo_satisfecho (cuota total : Centimos) :
    devolucionDelRegimenOpcional cuota total ≤ total :=
  la_devolucion_no_excede_lo_pagado total cuota

/-- [RIRNR 23.2] Si el contribuyente requerido no aporta la documentación en el plazo de un mes, se le
tiene por desistido de la solicitud. -/
def desistidoDeLaSolicitud (documentacionAportadaEnElPlazoDeUnMes : Bool) : Bool :=
  !documentacionAportadaEnElPlazoDeUnMes

example : desistidoDeLaSolicitud false = true := by decide
example : desistidoDeLaSolicitud true = false := by decide

/-- Vencimiento del mes que tiene el contribuyente para aportar la documentación requerida
([RIRNR 23.2]). -/
def vencimientoDelPlazoDeDocumentacion (fechaDelRequerimiento : Dia) : Dia :=
  Calendario.naturales.masMeses fechaDelRequerimiento 1

/-- Aportación de la documentación dentro del mes del requerimiento ([RIRNR 23.2]). -/
def dentroDelPlazoDeDocumentacion (fechaDelRequerimiento fechaDeLaAportacion : Dia) : Prop :=
  Calendario.naturales.DentroDeMeses fechaDelRequerimiento fechaDeLaAportacion 1

instance (fechaDelRequerimiento fechaDeLaAportacion : Dia) :
    Decidable (dentroDelPlazoDeDocumentacion fechaDelRequerimiento fechaDeLaAportacion) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : vencimientoDelPlazoDeDocumentacion 5 = 35 := by decide
example : dentroDelPlazoDeDocumentacion 5 35 := by decide
example : ¬ dentroDelPlazoDeDocumentacion 5 36 := by decide

/-- Vencimiento de los seis meses que la Administración tiene para resolver la solicitud, contados desde
que se formula ([RIRNR 23.4]). -/
def vencimientoDelPlazoParaResolver (fechaDeLaSolicitud : Dia) : Dia :=
  Calendario.naturales.masMeses fechaDeLaSolicitud 6

/-- [RIRNR 23.4] Transcurrido el plazo de seis meses sin resolución expresa, la solicitud se entiende
desestimada. -/
def solicitudDesestimadaPorSilencio (resueltaDentroDeLosSeisMeses : Bool) : Bool :=
  !resueltaDentroDeLosSeisMeses

example : solicitudDesestimadaPorSilencio false = true := by decide
example : solicitudDesestimadaPorSilencio true = false := by decide
example : vencimientoDelPlazoParaResolver 0 = 180 := by decide

/-- Resuelta en plazo, no hay silencio que interpretar ([RIRNR 23.4]). -/
theorem resuelta_en_plazo_no_hay_silencio (b : Bool) (h : b = true) :
    solicitudDesestimadaPorSilencio b = false := by
  unfold solicitudDesestimadaPorSilencio
  simp [h]

/-- El desistimiento y la desestimación por silencio miran a hechos distintos: el primero, a no aportar la
documentación requerida en el mes del art. 23.2; la segunda, a no resolver en los seis meses del art.
23.4 ([RIRNR 23.2], [RIRNR 23.4]). -/
theorem desistimiento_y_silencio_miran_a_hechos_distintos (aportada resueltaEnPlazo : Bool) :
    desistidoDeLaSolicitud aportada = !aportada ∧
      solicitudDesestimadaPorSilencio resueltaEnPlazo = !resueltaEnPlazo :=
  ⟨rfl, rfl⟩

/-- [RIRNR 24] El régimen opcional no altera la condición de contribuyente por este Impuesto: quien se
acoge sigue sujeto a todas las obligaciones de la normativa del Impuesto sobre la Renta de no
Residentes. -/
def laOpcionConservaLaCondicionDeContribuyente : Bool :=
  !laOpcionHacePerderLaCondicionDeContribuyente

example : laOpcionConservaLaCondicionDeContribuyente = true := by decide

/-- Quien se acoge al régimen opcional del art. 21 no deja de ser contribuyente por este Impuesto
([RIRNR 24], [TRLIRNR 46.6]). -/
theorem el_regimen_opcional_no_hace_perder_la_condicion :
    laOpcionConservaLaCondicionDeContribuyente = true := rfl

/-! ## Propuestas para el núcleo -/

/-!
Los plazos de este módulo se cuentan con `Calendario.naturales`, que supone meses de 30 días. El
Reglamento y la Ley del Impuesto hablan de «un mes», «tres meses» y «seis meses» sin más precisión, y la
regla de cómputo —meses de fecha a fecha— ya está en `Nucleo/Calendario.lean`. Lo único que falta para
los plazos de días hábiles del art. 17.3 es el calendario administrativo concreto —sábados, domingos y
festivos—, que este módulo recibe como parámetro `Calendario` y no fija, porque los festivos de la
Administración tributaria cambian cada año. Por eso no hay nada que proponer al núcleo: se reutilizan
`Calendario`, `DentroDeMeses` y `DentroDeHabiles` tal como están.
-/

end LeyEspanola.IRNR.ReglamentoIRNR
