import LeyEspanola.OtrosTributos.Tipos

/-!
# Art. 12 de la Ley 13/1996: Impuesto sobre las Primas de Seguros

Se formaliza el **art. 12 de la Ley 13/1996, de 30 de diciembre, de Medidas Fiscales, Administrativas y
del Orden Social** —en las citas, [IPS]— sobre el texto consolidado de
`fuentes/es/BOE-A-1996-29117.md` (identificador BOE-A-1996-29117, última actualización 2025-10-20).
El artículo crea el **Impuesto sobre las Primas de Seguros** con efectos desde el 1 de enero de 1997 y
lo regula entero, en quince apartados ordinales (Uno a Quince).

Las citas llevan el ordinal del apartado escrito en cifra —`[IPS 12.2]` es el apartado «Dos»— y, tras
un segundo punto, el número o la letra dentro del apartado: `[IPS 12.2.1]` es su número 1 y
`[IPS 12.5.1.e)]`, la letra e) del número 1 del apartado Cinco.

## Qué se formaliza

* la naturaleza indirecta del tributo ([IPS 12.1]) y su consecuencia: la aseguradora no lo soporta,
  lo repercute ([IPS 12.1], [IPS 12.10]);
* el hecho imponible ([IPS 12.2.1]) —operaciones de seguro y capitalización basadas en técnica
  actuarial, del art. 3 de la Ley 30/1995, realizadas en el ámbito espacial y concertadas por
  entidades aseguradoras que operen en España, incluso en libre prestación de servicios— y la no
  sujeción de las operaciones derivadas de conciertos con la Seguridad Social ([IPS 12.2.2]);
* las normas aplicables: este artículo, las de su desarrollo y los tratados y convenios
  internacionales ([IPS 12.3]);
* el ámbito espacial, con las islas adyacentes, el mar territorial hasta las doce millas y el espacio
  aéreo, la reserva de los regímenes forales de concierto y convenio ([IPS 12.4]) y su enlace con el
  hecho imponible;
* las exenciones de las letras a) a j) del número 1 del apartado Cinco y las definiciones del número
  2: transporte internacional y navegación o aviación privada de recreo ([IPS 12.5.1], [IPS 12.5.2]);
* el lugar de realización: la localización del riesgo o del compromiso ([IPS 12.6.1]) y la regla
  supletoria del contratante empresario o profesional que concierte las operaciones en el ejercicio de
  sus actividades ([IPS 12.6.2]);
* el devengo en el momento en que se satisface la prima y en el de cada pago fraccionado, con el
  momento de cada uno ([IPS 12.7]);
* la base imponible —el importe total de la prima o cuota, con exclusión de los recargos del
  Consorcio de Compensación de Seguros y de la Comisión Liquidadora de Entidades Aseguradoras y de los
  demás tributos que recaigan directamente sobre la prima— ([IPS 12.8]);
* los sujetos pasivos y las cuatro clases de entidades aseguradoras ([IPS 12.9.1]), la supresión del
  número 2 ([IPS 12.9.2]) y los responsables solidarios ([IPS 12.9.3]);
* la repercusión íntegra, sobre quien contrata el seguro, y su sujeción a la normativa del Impuesto
  sobre el Valor Añadido ([IPS 12.10]);
* el tipo del 8 por 100 y la regla del tipo vigente al devengo ([IPS 12.11]);
* la habilitación a la Ley de Presupuestos Generales del Estado, limitada al tipo o tipos de gravamen
  y a las exenciones, que operan sobre la cuota ([IPS 12.12]);
* la autoliquidación mensual y la declaración resumen anual ([IPS 12.13]);
* la entrada en vigor del impuesto y el régimen transitorio de las primas con vencimiento en 1996
  ([IPS 12.15.1], [IPS 12.15.2]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los tipos en puntos básicos (`PuntosBasicos`), de
  modo que el 8 por 100 es 800; la aplicación del tipo trunca al céntimo inferior porque la ley no fija
  regla de redondeo.
  Caso: una prima de 1.000 € al 8 por 100 da 80 € exactos; una prima de 1 € da 8 céntimos, sin resto.
  Fuente: [IPS 12.11.1]; `LeyEspanola/OtrosTributos/Tipos.lean` (`aplicarPuntosBasicos`).
* Las normas a las que el artículo remite y que no están en `fuentes/` se toman como datos y no se
  reescriben: el art. 3 y las letras d) y e) del art. 1.3 de la Ley 30/1995 ([IPS 12.2.1],
  [IPS 12.6.1]), la sección segunda del título III y el art. 77 de la Ley 50/1980 ([IPS 12.5.1.b)],
  [IPS 12.5.1.d)]), la normativa del Impuesto sobre el Valor Añadido para el transporte internacional,
  para los empresarios o profesionales y para la repercusión ([IPS 12.5.2], [IPS 12.6.2],
  [IPS 12.10]) y la normativa de Impuestos Especiales para la navegación y aviación privada de recreo
  ([IPS 12.5.2]); tampoco se reproduce el modo de medir las doce millas del art. 3 de la Ley 10/1977,
  que el apartado Cuatro cita ([IPS 12.4]).
  Caso: un seguro del ramo de vida se modela con `clase := .seguroSobreLaVida` sin comprobar que la
  póliza sea de las de la sección segunda del título III de la Ley 50/1980, y un seguro de casco de
  buque, con `destinadoAlTransporteInternacional := true` sin comprobar que el buque figure en el
  registro de buques y empresas navieras.
  Fuente: [IPS 12.2.1], [IPS 12.5.1.b)], [IPS 12.5.1.d)], [IPS 12.5.2], [IPS 12.6.1], [IPS 12.10].
* Las fechas del apartado Quince se modelan con datos lógicos —cobro a partir de 1997, vencimiento en
  1996— y no con un calendario, porque el precepto solo distingue «a partir de 1 de enero de 1997» y
  «en el año 1996».
  Caso: una prima con vencimiento el 31 de diciembre de 1996 y cobro el 2 de enero de 1997 se modela
  con `cobradaAPartirDe1997 := true` y `vencimientoEn1996 := true`, y queda exenta.
  Fuente: [IPS 12.15.1], párrafo primero; [IPS 12.15.2].
* El lugar, la forma, los plazos y los impresos de la declaración quedan como materias cuya fijación
  la ley encomienda al Ministerio de Economía y Hacienda: el módulo dice cuáles son y no les pone
  contenido ([IPS 12.13.1], párrafo segundo; [IPS 12.13.2]).
  Caso: el módulo afirma que el plazo de ingreso lo fija el Ministerio y no dice si vence el día 20 del
  mes siguiente; por eso no hay ningún `example` con una fecha de ingreso.
  Fuente: [IPS 12.13.1], párrafo segundo; [IPS 12.13.2].
* La base se calcula restando del importe total las partidas excluidas con la resta de `Nat`, que se
  detiene en cero.
  Caso: una prima de 100 € con un recargo del Consorcio de 150 € da base 0 y no una base negativa.
  Fuente: [IPS 12.8.b)].
* El módulo formaliza el texto **consolidado** y aplica el 8 por 100 a toda operación: no modela la
  serie histórica de tipos, porque el texto consolidado no la contiene —solo la nota de que el
  apartado 11.1 se modificó en 1997 y en 2020—, y por eso no hay `example` de operaciones anteriores
  a 2021.
  Caso: una prima cobrada en 1997 tributó al 4 por 100 según la Exposición de Motivos de la propia
  Ley 13/1996, y el módulo la liquidaría al 8 por 100 del texto vigente.
  Fuente: [IPS 12.11.1] y la nota de consolidación del propio texto («Se modifica el apartado 11.1 por
  el art. 73 de la Ley 11/2020, de 30 de diciembre»); Exposición de Motivos, párrafo que dice «el tipo
  impositivo se fija en el 4 por 100».

## Interpretaciones

* Interpretación: el tipo del 8 por 100 que figura en el apartado Once es el vigente y no el
  originario. La nota de consolidación del propio texto atribuye la redacción actual al art. 73 de la
  Ley 11/2020, de 30 de diciembre, y el apartado Doce reserva el cambio del tipo a la Ley de
  Presupuestos Generales del Estado; de ahí se toma esa ley como la de presupuestos del ejercicio 2021
  y el tipo como vigente desde el 1 de enero de 2021.
  Caso: una prima de 10.000 € tributa hoy 800 €; con el 4 por 100 de 1997 tributaba 400 €.
  Fuente: [IPS 12.11.1] con su nota de consolidación; [IPS 12.12]; Exposición de Motivos de la
  Ley 13/1996, «el tipo impositivo se fija en el 4 por 100».
* Las letras b) y c) del número 1 del apartado Cinco vacían de contenido la parte del hecho imponible
  que el apartado Dos dedica a la capitalización: la operación está sujeta ([IPS 12.2.1]) y, a la vez,
  exenta ([IPS 12.5.1.c)]), de modo que el impuesto recae en la práctica solo sobre los seguros.
  Caso: un plan de ahorro basado en técnica actuarial de 10.000 € está sujeto y exento: base 10.000 €
  y cuota 0.
  Fuente: [IPS 12.2.1], «operaciones de seguro y capitalización»; [IPS 12.5.1.c)], «las operaciones de
  capitalización basadas en técnica actuarial».
* Interpretación: el «adelanto de la fecha del vencimiento» del apartado Quince.2 es el que traslada el
  vencimiento desde 1997 al año 1996. El precepto hace depender la exención únicamente del año en que el
  vencimiento se produce, de modo que solo ese traslado puede alterarla; un cambio de fecha que discurra
  dentro de 1996 deja el vencimiento en 1996 y no entra en la cláusula, que presupone que el adelanto es
  lo que sitúa el vencimiento en el año exento. Por eso `AdelantoDelVencimiento` solo admite el traslado
  desde 1997, con su causa.
  Caso: una prima con vencimiento el 31 de diciembre de 1996 que el tomador traslada al 15 de noviembre
  de 1996 está exenta con las dos lecturas de `Criterios`: el vencimiento sigue produciéndose en 1996.
  Un modelo que tratase cualquier cambio de fecha como el adelanto del precepto la dejaría sujeta —80 €
  de cuota sobre una prima de 1.000 €— sin apoyo en el texto.
  Fuente: [IPS 12.15.2], «las primas o fracciones de primas cuya fecha de vencimiento se produzca en el
  año 1996».

## Lagunas

* Laguna: la letra h) del número 1 del apartado Cinco exceptúa de la exención los buques o aeronaves
  «que realicen navegación o aviación privada de recreo», pero no dice qué ocurre con el buque que se
  destina al transporte internacional y también, ocasionalmente, al recreo: no aclara si basta un uso
  esporádico para perder la exención.
  Caso: un velero que hace travesías de recreo en verano y transporte de carga el resto del año: el
  modelo lo deja sujeto si el dato `navegacionOAviacionPrivadaDeRecreo` es `true` y no deduce cuál es
  el uso relevante.
  Fuente: [IPS 12.5.1.h)]; [IPS 12.5.2], párrafo segundo.
* Laguna: el número 2 del apartado Seis describe cuándo se entienden realizadas en España las
  operaciones en defecto de norma específica, pero no dice qué ocurre cuando el contratante empresario
  no tiene en España ni sede, ni establecimiento permanente, ni domicilio: el precepto no fija la
  consecuencia, y el modelo lo deja fuera del ámbito sin más.
  Caso: una sociedad luxemburguesa sin establecimiento ni domicilio en España contrata un seguro sobre
  un riesgo no localizado en España: el modelo no lo localiza en España y la operación no está sujeta.
  Fuente: [IPS 12.6.2].
* Laguna: el número 3 del apartado Nueve hace responder al contratante que «no acredite la repercusión
  del impuesto» sin decir ante quién ni con qué medios se acredita, ni qué ocurre si la aseguradora
  repercute solo en parte.
  Caso: un empresario que conserva la factura con el impuesto repercutido: el modelo lo tiene por
  acreditado y no responde.
  Fuente: [IPS 12.9.3].

## No formalizado

- [IPS 12.9.2] no formalizado: el número 2 del apartado Nueve está suprimido y el texto consolidado
  solo deja constancia de la supresión, de modo que no queda regla que formalizar.
  Fuente: nota de consolidación del propio texto, «Se suprimen los apartados 9.2 y 14 por las
  disposiciones finales 2.1 y 2 de la Ley 20/2015, de 14 de julio».
- [IPS 12.14] no formalizado: el apartado Catorce entero —«Nombramientos de representante fiscal y
  comunicación a la Administración Tributaria»— está suprimido y el texto solo conserva la rúbrica.
  Fuente: nota de consolidación del propio texto, «Se suprimen los apartados 9.2 y 14 por las
  disposiciones finales 2.1 y 2 de la Ley 20/2015, de 14 de julio».
-/

namespace LeyEspanola.OtrosTributos.ImpuestoPrimasSeguros

open LeyEspanola.OtrosTributos

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [IPS 12.8.b)] ¿Solo quedan fuera de la base los recargos establecidos en favor del Consorcio de
  Compensación de Seguros y de la Comisión Liquidadora de Entidades Aseguradoras, o cualquier recargo?
  `true` = solo esos dos, porque el precepto nombra esas dos instituciones y añade aparte «los demás
  tributos» (lectura adoptada); `false` = todo recargo queda fuera de la base.
  Caso: una prima de 1.000 € con 50 € de recargo del Consorcio y 20 € de recargo por pago fraccionado
  tiene una base de 950 € con `true` —76 € al 8 por 100— y de 930 € con `false` —74,40 €—.
  Fuente: [IPS 12.8.b)], que define la prima como «el importe total de las cantidades satisfechas como
  contraprestación por las operaciones sujetas a este impuesto, cualquiera que sea la causa u origen
  que las motiva» y a continuación exceptúa «los recargos establecidos en favor del Consorcio de
  Compensación de Seguros y de la Comisión Liquidadora de Entidades Aseguradoras y de los demás
  tributos que recaigan directamente sobre la prima»: el recargo por pago fraccionado no es un recargo
  en favor de ninguna de esas dos instituciones ni un tributo, sino retribución de la prima, de modo
  que la excepción no lo nombra y la cláusula «cualquiera que sea la causa u origen» lo integra. -/
  recargosFueraDeLaBaseSoloLosDelConsorcioYDeLaLiquidadora : Bool := true
  /-- [IPS 12.15.2] ¿Qué adelanto de la fecha del vencimiento es «sin causa»? `true` = solo el que
  obedece a un motivo exclusivamente fiscal, porque una causa ajena al impuesto sí es causa y el
  impuesto no lo es (lectura adoptada); `false` = todo adelanto de la fecha del vencimiento, porque la
  cláusula se lee como regla antifraude objetiva que no distingue motivos.
  Caso: una prima de 1.000 € con vencimiento el 31 de marzo de 1997 que el tomador traslada al 15 de
  diciembre de 1996 porque el acreedor que financia la prima exige su pago en 1996 sigue exenta con
  `true` —cuota 0, porque la causa es ajena al impuesto— y queda sujeta con `false` —80 € al 8 por
  100—, donde cualquier adelanto levanta la exención.
  Caso: una prima de 1.000 € con vencimiento el 31 de marzo de 1997 que el tomador traslada al 15 de
  diciembre de 1996 con el único objeto de imputar el gasto al ejercicio 1996 queda sujeta en las dos
  lecturas —80 €—, porque el motivo exclusivamente fiscal es justamente el que la cláusula excluye.
  Fuente: [IPS 12.15.2], «salvo que se haya producido un adelanto de la fecha del vencimiento sin
  causa»: el adelanto que la cláusula mira es el que traslada el vencimiento desde 1997 hasta 1996,
  único que cambia el año del que depende la exención; un traslado dentro de 1996 deja el vencimiento
  en 1996 y no puede afectarla. -/
  elAdelantoConCausaMantieneLaExencion : Bool := true

/-! ## Naturaleza del tributo (apartado Uno) -/

/-- [IPS 12.1] Clases de tributo a efectos de la naturaleza del impuesto. -/
inductive ClaseDeTributo where
  /-- Tributo directo. -/
  | directo
  /-- Tributo indirecto. -/
  | indirecto
  deriving Repr, DecidableEq

/-- [IPS 12.1] El Impuesto sobre las Primas de Seguros es un tributo de naturaleza indirecta que grava
las operaciones de seguro y capitalización. -/
def claseDelImpuesto : ClaseDeTributo := .indirecto

/-- [IPS 12.1] El impuesto no es un tributo directo. -/
theorem el_impuesto_no_es_un_tributo_directo : claseDelImpuesto ≠ ClaseDeTributo.directo := by decide

/-- [IPS 12.1] Lo que la aseguradora retiene de una prima repercutida: la prima más la cuota, menos la
cuota que ingresa. -/
def loQueQuedaALaAseguradora (prima cuota : Centimos) : Centimos := prima + cuota - cuota

/-- [IPS 12.1] [IPS 12.10] Como el tributo es indirecto y se repercute íntegramente, la aseguradora no
soporta el impuesto: le queda la prima. -/
theorem la_aseguradora_no_soporta_el_impuesto (prima cuota : Centimos) :
    loQueQuedaALaAseguradora prima cuota = prima := by
  unfold loQueQuedaALaAseguradora
  exact Nat.add_sub_cancel prima cuota

example : claseDelImpuesto = .indirecto := by decide
example : loQueQuedaALaAseguradora (euros 1000) (euros 80) = euros 1000 := by decide

/-! ## Hecho imponible y no sujeción (apartado Dos) -/

/-- [IPS 12.2.1] Clases de operación gravada. -/
inductive ClaseDeOperacion where
  /-- Operación de seguro. -/
  | seguro
  /-- Operación de capitalización. -/
  | capitalizacion
  deriving Repr, DecidableEq

/-- Una operación de seguro o capitalización con los datos que el apartado Dos necesita. -/
structure Actividad where
  /-- [IPS 12.2.1] Clase de operación. -/
  clase : ClaseDeOperacion := .seguro
  /-- [IPS 12.2.1] Está basada en técnica actuarial. -/
  basadaEnTecnicaActuarial : Bool := true
  /-- [IPS 12.2.1] Es una de las operaciones a las que se refiere el art. 3 de la Ley 30/1995. -/
  delArticulo3DeLaLey30_1995 : Bool := true
  /-- [IPS 12.2.1] Está concertada por una entidad aseguradora que opera en España. -/
  concertadaPorEntidadQueOperaEnEspana : Bool := true
  /-- [IPS 12.2.1] Se concierta en régimen de libre prestación de servicios. -/
  enRegimenDeLibrePrestacionDeServicios : Bool := false
  /-- [IPS 12.2.1] Se entiende realizada en el ámbito espacial de aplicación (apartado Seis). -/
  realizadaEnElAmbitoEspacial : Bool := true
  /-- [IPS 12.2.2] Deriva de un concierto con un organismo de la Administración de la Seguridad Social
  o con una entidad de derecho público que gestione algún régimen especial. -/
  derivadaDeConciertoConLaSeguridadSocial : Bool := false
  deriving Repr

/-- [IPS 12.2.1] Está sujeta la operación de seguro o capitalización basada en técnica actuarial, del
art. 3 de la Ley 30/1995, realizada en el ámbito espacial y concertada por una entidad aseguradora que
opere en España, incluso en régimen de libre prestación de servicios; y no lo está la derivada de un
concierto con la Seguridad Social ([IPS 12.2.2]). -/
def Sujeta (a : Actividad) : Prop :=
  a.basadaEnTecnicaActuarial = true ∧ a.delArticulo3DeLaLey30_1995 = true ∧
    a.concertadaPorEntidadQueOperaEnEspana = true ∧ a.realizadaEnElAmbitoEspacial = true ∧
    a.derivadaDeConciertoConLaSeguridadSocial = false

instance (a : Actividad) : Decidable (Sujeta a) := by
  unfold Sujeta
  infer_instance

/-- [IPS 12.2.1] Un seguro basado en técnica actuarial concertado por una entidad que opera en España
está sujeto. -/
theorem el_seguro_concertado_en_espana_esta_sujeto : Sujeta {} := by decide

/-- [IPS 12.2.1] La operación de capitalización también está sujeta: el precepto dice «de seguro y
capitalización». -/
theorem la_capitalizacion_tambien_esta_sujeta : Sujeta { clase := .capitalizacion } := by decide

/-- [IPS 12.2.1] La operación que no se basa en técnica actuarial no está sujeta, porque el precepto
exige la técnica actuarial. -/
theorem la_operacion_sin_tecnica_actuarial_no_esta_sujeta :
    ¬ Sujeta { basadaEnTecnicaActuarial := false } := by decide

/-- [IPS 12.2.1] La operación que no es de las del art. 3 de la Ley 30/1995 no está sujeta: el precepto
remite a ese artículo. -/
theorem la_operacion_fuera_del_articulo_3_no_esta_sujeta :
    ¬ Sujeta { delArticulo3DeLaLey30_1995 := false } := by decide

/-- [IPS 12.2.1] La entidad que no opera en España no genera sujeción. -/
theorem la_entidad_que_no_opera_en_espana_no_genera_sujecion :
    ¬ Sujeta { concertadaPorEntidadQueOperaEnEspana := false } := by decide

/-- [IPS 12.2.1] El régimen de libre prestación de servicios no excluye la sujeción: el precepto lo
menciona con un «incluso». -/
theorem la_libre_prestacion_de_servicios_no_excluye_la_sujecion :
    Sujeta { enRegimenDeLibrePrestacionDeServicios := true } := by decide

/-- [IPS 12.2.1] La operación que no se entiende realizada en el ámbito espacial no está sujeta: el
precepto remite al apartado Seis. -/
theorem la_operacion_fuera_del_ambito_no_esta_sujeta :
    ¬ Sujeta { realizadaEnElAmbitoEspacial := false } := by decide

/-- [IPS 12.2.2] Las operaciones derivadas de los conciertos con la Seguridad Social no quedan sujetas,
y su no sujeción no depende de que haya o no técnica actuarial: la excluye el número 2. -/
theorem el_concierto_con_la_seguridad_social_no_esta_sujeto :
    ¬ Sujeta { derivadaDeConciertoConLaSeguridadSocial := true } ∧
      Sujeta { derivadaDeConciertoConLaSeguridadSocial := false } := by decide

example : ¬ Sujeta { clase := .capitalizacion, delArticulo3DeLaLey30_1995 := false } := by decide
example : Sujeta { clase := .capitalizacion, enRegimenDeLibrePrestacionDeServicios := true } := by decide

/-! ## Normativa aplicable (apartado Tres) -/

/-- [IPS 12.3] Normas por las que se rige el impuesto. -/
inductive NormaAplicable where
  /-- Este artículo. -/
  | esteArticulo
  /-- Las normas que se dicten en su desarrollo. -/
  | normasQueSeDictenEnSuDesarrollo
  /-- Los tratados y convenios internacionales que formen parte del ordenamiento interno español. -/
  | tratadosYConveniosInternacionales
  deriving Repr, DecidableEq

/-- [IPS 12.3] El impuesto se rige por este artículo y por las normas que se dicten en su desarrollo, y
en su aplicación se tienen en cuenta los tratados y convenios internacionales. -/
def normasAplicables : List NormaAplicable :=
  [.esteArticulo, .normasQueSeDictenEnSuDesarrollo, .tratadosYConveniosInternacionales]

/-- [IPS 12.3] El propio artículo es una de las normas aplicables. -/
theorem el_articulo_se_aplica_a_si_mismo : NormaAplicable.esteArticulo ∈ normasAplicables := by decide

/-- [IPS 12.3] Las normas de desarrollo se aplican. -/
theorem las_normas_de_desarrollo_se_aplican :
    NormaAplicable.normasQueSeDictenEnSuDesarrollo ∈ normasAplicables := by decide

/-- [IPS 12.3] Los tratados y convenios internacionales se tienen en cuenta en la aplicación. -/
theorem los_tratados_se_tienen_en_cuenta :
    NormaAplicable.tratadosYConveniosInternacionales ∈ normasAplicables := by decide

/-- [IPS 12.3] El artículo enumera tres fuentes y no más. -/
theorem el_impuesto_tiene_tres_fuentes : normasAplicables.length = 3 := by decide

/-! ## Ámbito espacial (apartado Cuatro) -/

/-- [IPS 12.4] Zonas a las que el precepto se refiere al fijar el ámbito espacial. -/
inductive Zona where
  /-- El territorio español, incluyendo las islas adyacentes. -/
  | territorioEIslasAdyacentes
  /-- El mar territorial. -/
  | marTerritorial
  /-- El espacio aéreo correspondiente a dicho ámbito. -/
  | espacioAereo
  /-- El mar más allá del mar territorial. -/
  | marMasAllaDelMarTerritorial
  /-- El espacio aéreo de otro Estado. -/
  | espacioAereoDeOtroEstado
  deriving Repr, DecidableEq

/-- [IPS 12.4] El mar territorial llega hasta las doce millas náuticas, límite que el precepto toma del
art. 3 de la Ley 10/1977, de 4 de enero, sobre mar territorial. -/
def millasNauticasDelMarTerritorial : Nat := 12

/-- [IPS 12.4] Está en el mar territorial el punto situado a doce millas náuticas o menos. -/
def enElMarTerritorial (millas : Nat) : Prop := millas ≤ millasNauticasDelMarTerritorial

instance (millas : Nat) : Decidable (enElMarTerritorial millas) := by
  unfold enElMarTerritorial
  infer_instance

/-- [IPS 12.4] Un punto del espacio con los datos que deciden si cae en el ámbito. -/
structure Punto where
  /-- [IPS 12.4] Zona en que se sitúa. -/
  zona : Zona := .territorioEIslasAdyacentes
  /-- [IPS 12.4] Distancia en millas náuticas a la que se sitúa el punto, si está en el mar. -/
  millasNauticas : Nat := 0
  deriving Repr

/-- [IPS 12.4] Está en el ámbito espacial de aplicación el punto del territorio español y de las islas
adyacentes, el del mar territorial hasta las doce millas y el del espacio aéreo correspondiente. -/
def enElAmbitoEspacial (p : Punto) : Prop :=
  match p.zona with
  | .territorioEIslasAdyacentes => True
  | .marTerritorial => enElMarTerritorial p.millasNauticas
  | .espacioAereo => True
  | .marMasAllaDelMarTerritorial => False
  | .espacioAereoDeOtroEstado => False

instance (p : Punto) : Decidable (enElAmbitoEspacial p) := by
  unfold enElAmbitoEspacial
  split <;> infer_instance

/-- [IPS 12.4] Doce millas náuticas quedan dentro del mar territorial. -/
theorem doce_millas_estan_en_el_mar_territorial : enElMarTerritorial 12 := by decide

/-- [IPS 12.4] Trece millas quedan fuera del mar territorial. -/
theorem trece_millas_quedan_fuera_del_mar_territorial : ¬ enElMarTerritorial 13 := by decide

/-- [IPS 12.4] El punto del mar territorial a doce millas está en el ámbito; a trece, no. -/
theorem el_limite_del_mar_territorial_decide_el_ambito :
    enElAmbitoEspacial { zona := .marTerritorial, millasNauticas := 12 } ∧
      ¬ enElAmbitoEspacial { zona := .marTerritorial, millasNauticas := 13 } := by decide

/-- [IPS 12.4] El alta mar no forma parte del ámbito espacial. -/
theorem el_alta_mar_no_esta_en_el_ambito :
    ¬ enElAmbitoEspacial { zona := .marMasAllaDelMarTerritorial } := by decide

/-- [IPS 12.4] La aplicación del impuesto estatal, con la reserva del párrafo segundo en favor de los
regímenes forales de concierto y convenio. -/
def correspondeAlEstado (p : Punto) (sujetoARegimenForal : Bool) : Prop :=
  enElAmbitoEspacial p ∧ sujetoARegimenForal = false

instance (p : Punto) (foral : Bool) : Decidable (correspondeAlEstado p foral) := by
  unfold correspondeAlEstado
  infer_instance

/-- [IPS 12.4] El régimen foral desplaza la aplicación del impuesto estatal aunque el punto esté en el
ámbito. -/
theorem el_regimen_foral_desplaza_la_aplicacion :
    ¬ correspondeAlEstado { zona := .territorioEIslasAdyacentes } true := by decide

example : correspondeAlEstado { zona := .espacioAereo } false := by decide
example : enElAmbitoEspacial { zona := .territorioEIslasAdyacentes } := by decide
example : ¬ enElAmbitoEspacial { zona := .espacioAereoDeOtroEstado } := by decide
example : enElMarTerritorial 0 := by decide

/-! ## Exenciones (apartado Cinco) -/

/-- [IPS 12.5.1] Clases de operación que el número 1 del apartado Cinco enumera, con la última para las
que no están en ninguna letra. -/
inductive ClaseExenta where
  /-- [IPS 12.5.1.a)] Seguros sociales obligatorios. -/
  | seguroSocialObligatorio
  /-- [IPS 12.5.1.a)] Seguros colectivos que instrumenten sistemas alternativos a los planes y fondos
  de pensiones. -/
  | seguroColectivoQueInstrumentaUnSistemaAlternativo
  /-- [IPS 12.5.1.b)] Seguros sobre la vida de la sección segunda del título III de la Ley 50/1980. -/
  | seguroSobreLaVida
  /-- [IPS 12.5.1.c)] Operaciones de capitalización basadas en técnica actuarial. -/
  | capitalizacionBasadaEnTecnicaActuarial
  /-- [IPS 12.5.1.d)] Operaciones de reaseguro del art. 77 de la Ley 50/1980. -/
  | reaseguro
  /-- [IPS 12.5.1.e)] Operaciones de seguro de caución. -/
  | seguroDeCaucion
  /-- [IPS 12.5.1.f)] Operaciones de seguro de crédito a la exportación. -/
  | seguroDeCreditoALaExportacion
  /-- [IPS 12.5.1.f)] Seguros agrarios combinados. -/
  | seguroAgrarioCombinado
  /-- [IPS 12.5.1.g)] Seguros relacionados con el transporte internacional de mercancías o viajeros. -/
  | seguroDeTransporteInternacional
  /-- [IPS 12.5.1.h)] Seguros relacionados con buques o aeronaves destinados al transporte
  internacional. -/
  | seguroDeBuquesOAeronaves
  /-- [IPS 12.5.1.i)] Seguros de asistencia sanitaria y enfermedad. -/
  | seguroDeAsistenciaSanitariaYEnfermedad
  /-- [IPS 12.5.1.j)] Planes de previsión asegurados. -/
  | planDePrevisionAsegurado
  /-- Operación no comprendida en ninguna letra del número 1. -/
  | otraOperacion
  deriving Repr, DecidableEq

/-- Una operación de seguro con los datos que deciden su exención. -/
structure OperacionAsegurada where
  /-- [IPS 12.5.1] Clase de operación. -/
  clase : ClaseExenta := .otraOperacion
  /-- [IPS 12.5.1.g)] [IPS 12.5.2] El seguro se refiere a transporte internacional de mercancías o
  viajeros. -/
  transporteInternacional : Bool := false
  /-- [IPS 12.5.1.h)] El buque o la aeronave se destina al transporte internacional. -/
  destinadoAlTransporteInternacional : Bool := false
  /-- [IPS 12.5.1.h)] [IPS 12.5.2] El buque o la aeronave realiza navegación o aviación privada de
  recreo. -/
  navegacionOAviacionPrivadaDeRecreo : Bool := false
  /-- [IPS 12.5.1.h)] El seguro es del casco del buque o de la aeronave, y no de la carga o de la
  responsabilidad. El dato no altera la exención, porque la letra h) alcanza a todas las operaciones
  «relacionadas con» el buque o la aeronave (ver `la_exencion_del_buque_alcanza_al_seguro_del_casco`),
  y sirve para comprobarlo. -/
  esSeguroDelCasco : Bool := false
  /-- [IPS 12.5.1.f)] El seguro agrario combinado cubre crédito a la exportación. El dato no altera la
  exención, porque ese requisito de la letra f) solo acompaña al seguro de crédito a la exportación (ver
  `la_exencion_del_agrario_combinado_no_depende_del_credito`), y sirve para comprobarlo. -/
  cubreCreditoALaExportacion : Bool := false
  deriving Repr

/-- [IPS 12.5.1] Está exenta la operación de la letra que le corresponde, con las condiciones que cada
letra añade: el transporte ha de ser internacional (letra g) y el buque o aeronave ha de destinarse al
transporte internacional sin realizar navegación o aviación privada de recreo (letra h). Las letras f)
y h) no se leen con reservas, porque el texto no las admite: la conjunción «y» de la letra f) coordina
dos clases de seguro —el de crédito a la exportación y el agrario combinado—, de modo que el segundo no
ha de cubrir crédito a la exportación, y el participio «relacionadas» de la letra h) no restringe el
objeto asegurado, de modo que la exención alcanza al seguro del casco. -/
def exentaBool (o : OperacionAsegurada) : Bool :=
  match o.clase with
  | .otraOperacion => false
  | .seguroDeTransporteInternacional => o.transporteInternacional
  | .seguroDeBuquesOAeronaves =>
    o.destinadoAlTransporteInternacional && !o.navegacionOAviacionPrivadaDeRecreo
  | _ => true

/-- [IPS 12.5.1] La operación está exenta. -/
def Exenta (o : OperacionAsegurada) : Prop := exentaBool o = true

instance (o : OperacionAsegurada) : Decidable (Exenta o) := by
  unfold Exenta
  infer_instance

/-- [IPS 12.5.1.a)] Los seguros sociales obligatorios están exentos. -/
theorem el_seguro_social_obligatorio_esta_exento : Exenta { clase := .seguroSocialObligatorio } := by
  decide

/-- [IPS 12.5.1.a)] Los seguros colectivos que instrumentan sistemas alternativos a los planes y fondos
de pensiones están exentos. -/
theorem el_seguro_colectivo_alternativo_esta_exento :
    Exenta { clase := .seguroColectivoQueInstrumentaUnSistemaAlternativo } := by decide

/-- [IPS 12.5.1.b)] Los seguros sobre la vida están exentos. -/
theorem el_seguro_sobre_la_vida_esta_exento : Exenta { clase := .seguroSobreLaVida } := by decide

/-- [IPS 12.5.1.c)] Las operaciones de capitalización basadas en técnica actuarial están exentas. -/
theorem la_capitalizacion_esta_exenta :
    Exenta { clase := .capitalizacionBasadaEnTecnicaActuarial } := by decide

/-- [IPS 12.5.1.d)] El reaseguro está exento. -/
theorem el_reaseguro_esta_exento : Exenta { clase := .reaseguro } := by decide

/-- [IPS 12.5.1.e)] El seguro de caución está exento. -/
theorem el_seguro_de_caucion_esta_exento : Exenta { clase := .seguroDeCaucion } := by decide

/-- [IPS 12.5.1.f)] El seguro de crédito a la exportación está exento. -/
theorem el_seguro_de_credito_a_la_exportacion_esta_exento :
    Exenta { clase := .seguroDeCreditoALaExportacion } := by decide

/-- [IPS 12.5.1.f)] El seguro agrario combinado está exento sin necesidad de cubrir crédito a la
exportación: la letra f) coordina dos clases de seguro y el complemento «de crédito a la exportación»
solo acompaña a la primera. -/
theorem el_seguro_agrario_combinado_esta_exento :
    Exenta { clase := .seguroAgrarioCombinado } := by decide

/-- [IPS 12.5.1.f)] La exención del seguro agrario combinado no depende de que el seguro cubra o no
crédito a la exportación, porque ese requisito de la letra f) solo alcanza al seguro de crédito. -/
theorem la_exencion_del_agrario_combinado_no_depende_del_credito :
    Exenta { clase := .seguroAgrarioCombinado, cubreCreditoALaExportacion := true } ∧
      Exenta { clase := .seguroAgrarioCombinado, cubreCreditoALaExportacion := false } := by decide

/-- [IPS 12.5.1.g)] El seguro de transporte internacional está exento. -/
theorem el_seguro_de_transporte_internacional_esta_exento :
    Exenta { clase := .seguroDeTransporteInternacional, transporteInternacional := true } := by decide

/-- [IPS 12.5.1.g)] [IPS 12.5.2] El seguro de transporte que no es internacional no está exento. -/
theorem el_seguro_de_transporte_no_internacional_no_esta_exento :
    ¬ Exenta { clase := .seguroDeTransporteInternacional } := by decide

/-- [IPS 12.5.1.h)] El seguro de un buque destinado al transporte internacional está exento. -/
theorem el_seguro_del_buque_de_transporte_internacional_esta_exento :
    Exenta { clase := .seguroDeBuquesOAeronaves, destinadoAlTransporteInternacional := true } := by
  decide

/-- [IPS 12.5.1.h)] La excepción de la navegación o aviación privada de recreo deja la operación sin
exención. -/
theorem el_seguro_del_buque_de_recreo_no_esta_exento :
    ¬ Exenta ({
        clase := .seguroDeBuquesOAeronaves,
        destinadoAlTransporteInternacional := true,
        navegacionOAviacionPrivadaDeRecreo := true }) := by decide

/-- [IPS 12.5.1.h)] El buque que no se destina al transporte internacional no genera exención. -/
theorem el_seguro_del_buque_no_destinado_al_transporte_internacional_no_esta_exento :
    ¬ Exenta { clase := .seguroDeBuquesOAeronaves } := by decide

/-- [IPS 12.5.1.h)] El seguro del casco de un buque destinado al transporte internacional está exento,
porque la letra h) exime las operaciones «relacionadas con» el buque y no distingue el objeto
asegurado; la exención se pierde, en cambio, si el buque realiza navegación privada de recreo, y esa
excepción alcanza también al casco. -/
theorem la_exencion_del_buque_alcanza_al_seguro_del_casco :
    Exenta ({
        clase := .seguroDeBuquesOAeronaves,
        destinadoAlTransporteInternacional := true,
        esSeguroDelCasco := true }) ∧
      ¬ Exenta ({
          clase := .seguroDeBuquesOAeronaves,
          destinadoAlTransporteInternacional := true,
          esSeguroDelCasco := true,
          navegacionOAviacionPrivadaDeRecreo := true }) := by
  decide

/-- [IPS 12.5.1.i)] El seguro de asistencia sanitaria y enfermedad está exento. -/
theorem el_seguro_de_asistencia_sanitaria_esta_exento :
    Exenta { clase := .seguroDeAsistenciaSanitariaYEnfermedad } := by decide

/-- [IPS 12.5.1.j)] El plan de previsión asegurado está exento. -/
theorem el_plan_de_prevision_asegurado_esta_exento :
    Exenta { clase := .planDePrevisionAsegurado } := by decide

/-- [IPS 12.5.1] La exención es tasada: la operación que no está en ninguna de las letras del número 1
no queda exenta. -/
theorem la_exencion_es_tasada : ¬ Exenta { clase := .otraOperacion } := by decide

/-- [IPS 12.5.2] Datos de un trayecto a efectos de la definición de transporte internacional. -/
structure Trayecto where
  /-- [IPS 12.5.2] La normativa reguladora del Impuesto sobre el Valor Añadido lo tiene por transporte
  internacional. -/
  consideradoInternacionalPorLaNormativaDelIva : Bool := false
  /-- [IPS 12.5.2] Se realiza entre el territorio peninsular español e islas Baleares y las islas
  Canarias, Ceuta o Melilla. -/
  entrePeninsulaYBalearesYCanariasCeutaOMelilla : Bool := false
  deriving Repr

/-- [IPS 12.5.2] Es transporte internacional el que la normativa del Impuesto sobre el Valor Añadido
define como tal, salvo el que se realice entre el territorio peninsular español e islas Baleares y las
islas Canarias, Ceuta o Melilla, que el párrafo primero excluye expresamente. -/
def esTransporteInternacional (t : Trayecto) : Prop :=
  t.consideradoInternacionalPorLaNormativaDelIva = true ∧
    t.entrePeninsulaYBalearesYCanariasCeutaOMelilla = false

instance (t : Trayecto) : Decidable (esTransporteInternacional t) := by
  unfold esTransporteInternacional
  infer_instance

/-- [IPS 12.5.2] El trayecto con el extranjero es transporte internacional. -/
theorem el_trayecto_con_el_extranjero_es_internacional :
    esTransporteInternacional { consideradoInternacionalPorLaNormativaDelIva := true } := by decide

/-- [IPS 12.5.2] El trayecto entre la Península y Canarias, Ceuta o Melilla no es transporte
internacional aunque la normativa del Impuesto sobre el Valor Añadido lo tenga por tal: el párrafo
primero lo excluye. -/
theorem el_trayecto_a_canarias_ceuta_o_melilla_no_es_internacional :
    ¬ esTransporteInternacional ({
        consideradoInternacionalPorLaNormativaDelIva := true,
        entrePeninsulaYBalearesYCanariasCeutaOMelilla := true }) := by decide

/-- [IPS 12.5.2] La exclusión del trayecto a Canarias, Ceuta o Melilla alcanza al seguro: el que no
cubre transporte internacional no está exento. -/
theorem la_exclusion_del_trayecto_a_canarias_alcanza_al_seguro :
    ¬ Exenta { clase := .seguroDeTransporteInternacional, transporteInternacional := false } := by
  decide

example : Exenta { clase := .seguroSobreLaVida } := by decide
example : ¬ Exenta { clase := .otraOperacion } := by decide
example : Exenta ({
    clase := .seguroDeBuquesOAeronaves,
    destinadoAlTransporteInternacional := true,
    esSeguroDelCasco := true }) := by decide
example : ¬ Exenta { clase := .seguroDeBuquesOAeronaves } := by decide

/-! ## Lugar de realización (apartado Seis) -/

/-- Estados a efectos de la localización del riesgo o del compromiso. -/
inductive Estado where
  /-- España. -/
  | espana
  /-- Cualquier otro Estado. -/
  | otroEstado
  deriving Repr, DecidableEq

/-- Datos que deciden si la operación se entiende realizada en territorio español. -/
structure Localizacion where
  /-- [IPS 12.6.1] Estado de localización del riesgo o del compromiso según las reglas de las letras d)
  y e) del art. 1.3 de la Ley 30/1995. -/
  estadoDeLocalizacionDelRiesgoOCompromiso : Estado := .espana
  /-- [IPS 12.6.1] Existe una norma específica de localización de las de las letras d) y e) del art. 1.3
  de la Ley 30/1995. -/
  hayNormaEspecificaDeLocalizacion : Bool := true
  /-- [IPS 12.6.2] El contratante es un empresario o profesional según la normativa del Impuesto sobre
  el Valor Añadido. -/
  contratanteEsEmpresarioOProfesional : Bool := false
  /-- [IPS 12.6.2] Concierta las operaciones en el ejercicio de sus actividades empresariales o
  profesionales. -/
  conciertaEnElEjercicioDeSusActividades : Bool := true
  /-- [IPS 12.6.2] Radica en España la sede de su actividad económica. -/
  sedeDeLaActividadEconomicaEnEspana : Bool := false
  /-- [IPS 12.6.2] Tiene en España un establecimiento permanente. -/
  establecimientoPermanenteEnEspana : Bool := false
  /-- [IPS 12.6.2] Tiene en España su domicilio. -/
  domicilioEnEspana : Bool := false
  deriving Repr

/-- [IPS 12.6.2] La regla supletoria: el contratante es un empresario o profesional que concierta las
operaciones en el ejercicio de sus actividades empresariales o profesionales y radica en España la sede
de su actividad económica, o tiene en España un establecimiento permanente o, en defecto de uno y otro,
su domicilio. Son, pues, dos condiciones subjetivas —ser empresario o profesional y concertar en el
ejercicio de su actividad— y una condición territorial resuelta en cascada. -/
def localizacionSupletoria (l : Localizacion) : Bool :=
  l.contratanteEsEmpresarioOProfesional && l.conciertaEnElEjercicioDeSusActividades &&
    (l.sedeDeLaActividadEconomicaEnEspana || l.establecimientoPermanenteEnEspana ||
      (!l.sedeDeLaActividadEconomicaEnEspana && !l.establecimientoPermanenteEnEspana &&
        l.domicilioEnEspana))

/-- [IPS 12.6.1] [IPS 12.6.2] Se entiende realizada en territorio español la operación en la que España
sea el Estado de localización del riesgo o del compromiso y, en defecto de norma específica, aquella en
la que el contratante sea un empresario o profesional que concierte las operaciones en el ejercicio de
sus actividades y tenga en España la sede de su actividad económica, un establecimiento permanente o su
domicilio. -/
def realizadaEnEspana (l : Localizacion) : Prop :=
  if l.hayNormaEspecificaDeLocalizacion = true then
    l.estadoDeLocalizacionDelRiesgoOCompromiso = .espana
  else localizacionSupletoria l = true

instance (l : Localizacion) : Decidable (realizadaEnEspana l) := by
  unfold realizadaEnEspana
  infer_instance

/-- [IPS 12.6.2] Una operación sin norma específica de localización cuyo contratante es un empresario o
profesional que concierta las operaciones en el ejercicio de sus actividades: la base de la regla
supletoria, a la que se añade el título de establecimiento que corresponda. -/
def empresaSinNormaEspecifica : Localizacion where
  hayNormaEspecificaDeLocalizacion := false
  contratanteEsEmpresarioOProfesional := true
  conciertaEnElEjercicioDeSusActividades := true

/-- [IPS 12.6.1] Con el riesgo localizado en España, la operación se entiende realizada en España. -/
theorem el_riesgo_localizado_en_espana_esta_en_el_ambito :
    realizadaEnEspana { estadoDeLocalizacionDelRiesgoOCompromiso := .espana } := by decide

/-- [IPS 12.6.1] Con el riesgo o el compromiso localizado en otro Estado, la operación no se entiende
realizada en España. -/
theorem el_riesgo_localizado_en_otro_estado_no_esta_en_el_ambito :
    ¬ realizadaEnEspana { estadoDeLocalizacionDelRiesgoOCompromiso := .otroEstado } := by decide

/-- [IPS 12.6.2] La regla supletoria solo juega en defecto de norma específica: si el riesgo está
localizado fuera, la sede del contratante en España no lo trae al ámbito. -/
theorem la_regla_supletoria_no_rescata_el_riesgo_localizado_fuera :
    ¬ realizadaEnEspana ({
        estadoDeLocalizacionDelRiesgoOCompromiso := .otroEstado,
        contratanteEsEmpresarioOProfesional := true,
        sedeDeLaActividadEconomicaEnEspana := true }) := by decide

/-- [IPS 12.6.2] El empresario con la sede de su actividad económica en España queda localizado en
España. -/
theorem el_empresario_con_sede_en_espana_queda_localizado :
    realizadaEnEspana
      { empresaSinNormaEspecifica with sedeDeLaActividadEconomicaEnEspana := true } := by decide

/-- [IPS 12.6.2] El establecimiento permanente en España también localiza la operación. -/
theorem el_establecimiento_permanente_localiza :
    realizadaEnEspana
      { empresaSinNormaEspecifica with establecimientoPermanenteEnEspana := true } := by decide

/-- [IPS 12.6.2] El domicilio localiza la operación cuando no hay sede ni establecimiento permanente en
España, y la sede basta por sí sola: el precepto dice «o, en su defecto, el lugar de su domicilio». -/
theorem el_domicilio_solo_juega_en_defecto_de_sede_y_establecimiento :
    realizadaEnEspana { empresaSinNormaEspecifica with domicilioEnEspana := true } ∧
      realizadaEnEspana
        { empresaSinNormaEspecifica with sedeDeLaActividadEconomicaEnEspana := true } ∧
      ¬ realizadaEnEspana empresaSinNormaEspecifica := by
  decide

/-- [IPS 12.6.2] La regla supletoria exige contratante empresario o profesional: el particular no queda
localizado por ella. -/
theorem el_particular_no_queda_localizado_por_la_regla_supletoria :
    ¬ realizadaEnEspana ({
        hayNormaEspecificaDeLocalizacion := false,
        contratanteEsEmpresarioOProfesional := false,
        sedeDeLaActividadEconomicaEnEspana := true }) := by decide

/-- [IPS 12.6.2] La regla supletoria exige además que el empresario o profesional concierte las
operaciones en el ejercicio de sus actividades: el que las concierta fuera de ellas no queda localizado
aunque tenga en España la sede de su actividad económica. -/
theorem el_empresario_que_no_concierta_en_su_actividad_no_queda_localizado :
    ¬ realizadaEnEspana ({
        hayNormaEspecificaDeLocalizacion := false,
        contratanteEsEmpresarioOProfesional := true,
        conciertaEnElEjercicioDeSusActividades := false,
        sedeDeLaActividadEconomicaEnEspana := true }) := by decide

/-- [IPS 12.2.1] [IPS 12.6] La operación con el ámbito espacial que resulta de la localización del
riesgo o del compromiso. -/
def conLaLocalizacion (a : Actividad) (l : Localizacion) : Actividad :=
  { a with realizadaEnElAmbitoEspacial := decide (realizadaEnEspana l) }

/-- [IPS 12.2.1] [IPS 12.6] El riesgo localizado en España hace que la operación esté sujeta. -/
theorem con_el_riesgo_en_espana_la_operacion_esta_sujeta :
    Sujeta (conLaLocalizacion {} {}) := by decide

/-- [IPS 12.2.1] [IPS 12.6] El riesgo localizado en otro Estado deja la operación fuera del hecho
imponible, porque el apartado Dos remite al Seis. -/
theorem con_el_riesgo_fuera_la_operacion_no_esta_sujeta :
    ¬ Sujeta (conLaLocalizacion {} { estadoDeLocalizacionDelRiesgoOCompromiso := .otroEstado }) := by
  decide

/-- [IPS 12.2.1] [IPS 12.4] La operación con el ámbito espacial del apartado Cuatro: el territorio español
con las islas adyacentes, el mar territorial hasta las doce millas náuticas y el espacio aéreo
correspondiente, sin perjuicio de los regímenes tributarios forales de concierto y convenio económico. -/
def conElAmbitoEspacial (a : Actividad) (p : Punto) (sujetoARegimenForal : Bool := false) : Actividad :=
  { a with realizadaEnElAmbitoEspacial := decide (correspondeAlEstado p sujetoARegimenForal) }

/-- [IPS 12.4] El límite de las doce millas del mar territorial decide la sujeción: la operación sobre un
punto del mar territorial a doce millas está en el ámbito y sujeta; a trece millas queda fuera del hecho
imponible. -/
theorem el_limite_de_las_doce_millas_decide_la_sujecion :
    Sujeta (conElAmbitoEspacial {} { zona := .marTerritorial, millasNauticas := 12 }) ∧
      ¬ Sujeta (conElAmbitoEspacial {} { zona := .marTerritorial, millasNauticas := 13 }) := by decide

/-- [IPS 12.4] La reserva del párrafo segundo opera sobre el hecho imponible: la operación cuyo riesgo se
localiza en un Territorio Histórico del País Vasco o en la Comunidad Foral de Navarra no queda sujeta a
este impuesto estatal, sin perjuicio del régimen foral que le sea aplicable. -/
theorem el_regimen_foral_deja_la_operacion_fuera_del_impuesto_estatal :
    Sujeta (conElAmbitoEspacial {} { zona := .territorioEIslasAdyacentes } false) ∧
      ¬ Sujeta (conElAmbitoEspacial {} { zona := .territorioEIslasAdyacentes } true) := by decide

example : realizadaEnEspana
    { empresaSinNormaEspecifica with establecimientoPermanenteEnEspana := true } := by decide
example : ¬ realizadaEnEspana { empresaSinNormaEspecifica with domicilioEnEspana := false } := by
  decide

/-! ## Devengo (apartado Siete) -/

/-- [IPS 12.7] Momentos en los que el precepto sitúa el devengo. -/
inductive MomentoDelDevengo where
  /-- Se satisface la prima. -/
  | alSatisfacerseLaPrima
  /-- Se realiza un pago fraccionado de la prima. -/
  | alRealizarseElPagoFraccionado
  deriving Repr, DecidableEq

/-- [IPS 12.7] Un devengo del impuesto: el momento en que se produce y el importe satisfecho en él. -/
structure Devengo where
  /-- [IPS 12.7] Momento en que se devenga el impuesto. -/
  momento : MomentoDelDevengo := .alSatisfacerseLaPrima
  /-- [IPS 12.7] Importe de la prima o del pago fraccionado satisfecho en ese momento. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [IPS 12.7] El impuesto se devenga en el momento en que se satisface la prima y, en caso de
fraccionamiento, en el momento en que se realiza cada uno de los pagos fraccionados: un devengo por
pago, cada uno con el momento que el precepto le asigna. -/
def devengos (pagos : List Centimos) : List Devengo :=
  if pagos.length = 1 then
    pagos.map fun p => { momento := .alSatisfacerseLaPrima, importe := p }
  else pagos.map fun p => { momento := .alRealizarseElPagoFraccionado, importe := p }

/-- [IPS 12.7] La mera concertación del seguro, sin pago, no devenga el impuesto. -/
theorem la_mera_concertacion_no_devenga : devengos [] = [] := by decide

/-- [IPS 12.7] Una prima pagada de una vez devenga una sola vez, y lo hace en el momento en que se
satisface. -/
theorem la_prima_pagada_de_una_vez_devenga_una_sola_vez :
    devengos [euros 1000] = [{ momento := .alSatisfacerseLaPrima, importe := euros 1000 }] := by
  decide

/-- [IPS 12.7] Una prima fraccionada en tres pagos devenga tres veces, y cada devengo se produce en el
momento del pago fraccionado. -/
theorem el_fraccionamiento_devenga_en_cada_pago :
    (devengos [euros 500, euros 300, euros 200]).map (fun d => d.momento) =
      [.alRealizarseElPagoFraccionado, .alRealizarseElPagoFraccionado,
        .alRealizarseElPagoFraccionado] := by
  decide

/-- [IPS 12.7] El número de devengos es exactamente el de pagos satisfechos. -/
theorem los_devengos_son_los_pagos (pagos : List Centimos) :
    (devengos pagos).length = pagos.length := by
  unfold devengos
  split <;> simp

/-! ## Base imponible (apartado Ocho) -/

/-- Datos de una prima a efectos de la base imponible. -/
structure Prima where
  /-- [IPS 12.8.a)] Importe total de la prima o cuota satisfecha por el tomador o por un tercero. -/
  importeTotalSatisfecho : Centimos := 0
  /-- [IPS 12.8.a)] La prima la satisface un tercero distinto del tomador. -/
  satisfechaPorUnTercero : Bool := false
  /-- [IPS 12.8.b)] Recargos establecidos en favor del Consorcio de Compensación de Seguros. -/
  recargosDelConsorcioDeCompensacionDeSeguros : Centimos := 0
  /-- [IPS 12.8.b)] Recargos establecidos en favor de la Comisión Liquidadora de Entidades
  Aseguradoras. -/
  recargosDeLaComisionLiquidadoraDeEntidadesAseguradoras : Centimos := 0
  /-- [IPS 12.8.b)] Demás tributos que recaigan directamente sobre la prima. -/
  otrosTributosQueRecaiganDirectamenteSobreLaPrima : Centimos := 0
  /-- [IPS 12.8.b)] Otros recargos distintos de los dos que el precepto nombra. -/
  otrosRecargos : Centimos := 0
  /-- [IPS 12.8.b)] El cobro se realiza fuera de España. -/
  cobradaFueraDeEspana : Bool := false
  /-- [IPS 12.8.b)] El cobro se realiza en especie. -/
  cobradaEnEspecie : Bool := false
  deriving Repr

/-- [IPS 12.8.b)] Partidas que se restan del importe total: los recargos del Consorcio, los de la
Comisión Liquidadora y los demás tributos que recaigan directamente sobre la prima; y, con la lectura
adoptada en `Criterios`, no los demás recargos. -/
def deduccionesDeLaBase (p : Prima) (c : Criterios := {}) : Centimos :=
  p.recargosDelConsorcioDeCompensacionDeSeguros +
    p.recargosDeLaComisionLiquidadoraDeEntidadesAseguradoras +
    p.otrosTributosQueRecaiganDirectamenteSobreLaPrima +
    (if c.recargosFueraDeLaBaseSoloLosDelConsorcioYDeLaLiquidadora = true then 0 else p.otrosRecargos)

/-- [IPS 12.8] La base es el importe total de la prima o cuota, cualquiera que sea su causa u origen y
el lugar y forma de cobro, con exclusión de los recargos del Consorcio de Compensación de Seguros, de
los de la Comisión Liquidadora de Entidades Aseguradoras y de los demás tributos que recaigan
directamente sobre la prima. -/
def baseImponible (p : Prima) (c : Criterios := {}) : Centimos :=
  p.importeTotalSatisfecho - deduccionesDeLaBase p c

/-- [IPS 12.8.a)] Sin recargos ni tributos que excluir, la base es el importe total satisfecho. -/
theorem sin_exclusiones_la_base_es_el_importe_total :
    baseImponible { importeTotalSatisfecho := euros 1000 } = euros 1000 := by decide

/-- [IPS 12.8.a)] La base es la misma cuando la prima la satisface un tercero distinto del tomador. -/
theorem la_base_no_depende_de_quien_paga_la_prima :
    baseImponible { importeTotalSatisfecho := euros 1000, satisfechaPorUnTercero := true } =
      euros 1000 := by decide

/-- [IPS 12.8.b)] Los recargos del Consorcio de Compensación de Seguros no integran la base. -/
theorem el_recargo_del_consorcio_no_integra_la_base :
    baseImponible
        { importeTotalSatisfecho := euros 1000, recargosDelConsorcioDeCompensacionDeSeguros := euros 50 } =
      euros 950 := by decide

/-- [IPS 12.8.b)] Los recargos de la Comisión Liquidadora de Entidades Aseguradoras tampoco integran la
base. -/
theorem el_recargo_de_la_liquidadora_no_integra_la_base :
    baseImponible
        { importeTotalSatisfecho := euros 1000,
          recargosDeLaComisionLiquidadoraDeEntidadesAseguradoras := euros 20 } =
      euros 980 := by decide

/-- [IPS 12.8.b)] Los demás tributos que recaigan directamente sobre la prima se excluyen. -/
theorem los_demas_tributos_se_excluyen :
    baseImponible
        { importeTotalSatisfecho := euros 1000,
          otrosTributosQueRecaiganDirectamenteSobreLaPrima := euros 30 } =
      euros 970 := by decide

/-- [IPS 12.8.b)] El recargo que no es de los dos nombrados sí integra la base con la lectura adoptada:
el precepto solo excluye los establecidos en favor del Consorcio y de la Liquidadora. -/
theorem el_otro_recargo_integra_la_base :
    baseImponible { importeTotalSatisfecho := euros 1000, otrosRecargos := euros 20 } = euros 1000 := by
  decide

/-- [IPS 12.8.b)] Con la lectura contraria, cualquier recargo queda fuera de la base. -/
theorem el_otro_recargo_queda_fuera_con_la_lectura_amplia :
    baseImponible { importeTotalSatisfecho := euros 1000, otrosRecargos := euros 20 }
        { recargosFueraDeLaBaseSoloLosDelConsorcioYDeLaLiquidadora := false } = euros 980 := by
  decide

/-- [IPS 12.8.b)] El lugar y la forma de cobro no alteran la base: el precepto la fija «cualquiera que
sea la causa u origen que las motiva y el lugar y forma de cobro». -/
theorem el_lugar_y_la_forma_de_cobro_no_alteran_la_base :
    baseImponible
        { importeTotalSatisfecho := euros 1000, cobradaFueraDeEspana := true, cobradaEnEspecie := true } =
      euros 1000 := by decide

/-- [IPS 12.8.b)] La base no puede superar el importe total satisfecho, porque las deducciones se
restan. -/
theorem la_base_no_supera_el_importe_total (p : Prima) (c : Criterios) :
    baseImponible p c ≤ p.importeTotalSatisfecho := by
  unfold baseImponible
  exact Nat.sub_le _ _

example : baseImponible {} = 0 := by decide
example : baseImponible ({
    importeTotalSatisfecho := euros 1000,
    recargosDelConsorcioDeCompensacionDeSeguros := euros 50,
    otrosRecargos := euros 20 }) =
    euros 950 := by decide

/-! ## Tipo impositivo y cuota (apartado Once) -/

/-- [IPS 12.11.1] El impuesto se exige al tipo del 8 por 100, que son 800 puntos básicos. -/
def tipoGeneral : PuntosBasicos := 800

/-- [IPS 12.11.1] El tipo general es el 8 por 100. -/
theorem el_tipo_general_es_el_ocho_por_ciento : tipoGeneral = 800 := rfl

/-- [IPS 12.11] Cuota íntegra: el tipo aplicado a la base, truncando al céntimo inferior. -/
def cuota (base : Centimos) (tipo : PuntosBasicos := tipoGeneral) : Centimos :=
  aplicarPuntosBasicos base tipo

/-- [IPS 12.11.1] Una base de 1.000.000 € tributa 80.000 € al 8 por 100. -/
theorem el_millon_de_euros_tributa_ochenta_mil : cuota (euros 1000000) = euros 80000 := by decide

/-- [IPS 12.11.1] Una base de 10.000 € tributa 800 € al 8 por 100. -/
theorem los_diez_mil_euros_tributan_ochocientos : cuota (euros 10000) = euros 800 := by decide

/-- [IPS 12.11.1] Sin base no hay cuota. -/
theorem sin_base_no_hay_cuota : cuota 0 = 0 := by decide

/-- [IPS 12.11.1] El 8 por 100 de 1 € son 8 céntimos, sin resto. -/
theorem el_ocho_por_ciento_de_un_euro_son_ocho_centimos : cuota (euros 1) = 8 := by decide

/-- [IPS 12.11.2] Datos de una operación a efectos de la liquidación: el tipo del devengo y el tipo
vigente cuando se liquida. -/
structure Liquidacion where
  /-- [IPS 12.11.2] Base imponible. -/
  base : Centimos := 0
  /-- [IPS 12.11.2] Tipo vigente en el momento del devengo. -/
  tipoEnElDevengo : PuntosBasicos := tipoGeneral
  /-- [IPS 12.11.2] Tipo vigente en el momento de la liquidación, que puede haber cambiado. -/
  tipoAlaLiquidarse : PuntosBasicos := tipoGeneral
  deriving Repr

/-- [IPS 12.11.2] La cuota se liquida con el tipo vigente en el momento del devengo. -/
def cuotaLiquidada (l : Liquidacion) : Centimos := aplicarPuntosBasicos l.base l.tipoEnElDevengo

/-- [IPS 12.11.2] Un cambio posterior del tipo no alcanza a la operación ya devengada: la liquidación
aplica el tipo del devengo. -/
theorem la_subida_posterior_del_tipo_no_alcanza_a_la_operacion :
    cuotaLiquidada { base := euros 10000, tipoEnElDevengo := 400, tipoAlaLiquidarse := 800 } =
      euros 400 := by decide

/-- [IPS 12.11.2] Si el tipo ya era el vigente al devengarse, la liquidación lo aplica. -/
theorem la_liquidacion_aplica_el_tipo_del_devengo :
    cuotaLiquidada { base := euros 10000, tipoEnElDevengo := 800, tipoAlaLiquidarse := 800 } =
      euros 800 := by decide

/-- [IPS 12.11.2] El tipo de la liquidación no interviene en la cuota. -/
theorem el_tipo_de_la_liquidacion_no_interviene (l : Liquidacion) (t : PuntosBasicos) :
    cuotaLiquidada { l with tipoAlaLiquidarse := t } = cuotaLiquidada l := rfl

example : cuota (euros 500) = euros 40 := by decide
example : cuota (euros 500) 1000 = euros 50 := by decide
example : cuota 0 10000 = 0 := by decide

/-! ## Cuota de la operación: sujeción, exención y tipo -/

/-- [IPS 12.5] [IPS 12.11] Cuota íntegra de la operación: cero si está exenta; en otro caso, el tipo
general aplicado a la base. -/
def cuotaDeLaOperacion (base : Centimos) (o : OperacionAsegurada) : Centimos :=
  if exentaBool o = true then 0 else aplicarPuntosBasicos base tipoGeneral

/-- [IPS 12.5.1.b)] Un seguro sobre la vida no tributa: la exención deja la cuota en cero. -/
theorem el_seguro_sobre_la_vida_no_tributa :
    cuotaDeLaOperacion (euros 10000) { clase := .seguroSobreLaVida } = 0 := by decide

/-- [IPS 12.5.1] La operación no exenta tributa al 8 por 100. -/
theorem la_operacion_no_exenta_tributa_al_ocho_por_ciento :
    cuotaDeLaOperacion (euros 10000) { clase := .otraOperacion } = euros 800 := by decide

/-- [IPS 12.2.1] [IPS 12.5.1.c)] La exención de la capitalización vacía esa parte del hecho imponible:
la operación está sujeta y, a la vez, exenta, de modo que la cuota es cero aunque la base no lo sea. -/
theorem la_exencion_de_la_capitalizacion_vacia_su_hecho_imponible :
    Sujeta { clase := .capitalizacion } ∧
      Exenta { clase := .capitalizacionBasadaEnTecnicaActuarial } ∧
      baseImponible { importeTotalSatisfecho := euros 10000 } = euros 10000 ∧
      cuotaDeLaOperacion (euros 10000) { clase := .capitalizacionBasadaEnTecnicaActuarial } = 0 := by
  decide

/-- [IPS 12.2.2] [IPS 12.5] La no sujeción no es una exención: la operación derivada del concierto
queda fuera del hecho imponible, mientras que la exenta del seguro de caución está sujeta y solo deja de
tributar por la exención. -/
theorem la_no_sujecion_del_concierto_no_necesita_exencion :
    ¬ Sujeta { derivadaDeConciertoConLaSeguridadSocial := true } ∧
      (Sujeta {} ∧ Exenta { clase := .seguroDeCaucion }) := by
  decide

/-- [IPS 12.5.1] Una operación exenta tiene base pero no cuota: la exención no borra la base imponible. -/
theorem la_exencion_no_borra_la_base :
    baseImponible { importeTotalSatisfecho := euros 1000 } = euros 1000 ∧
      cuotaDeLaOperacion (euros 1000) { clase := .seguroDeCaucion } = 0 := by decide

example : cuotaDeLaOperacion (euros 1000) { clase := .planDePrevisionAsegurado } = 0 := by decide
example : cuotaDeLaOperacion (euros 1000) { clase := .seguroDeAsistenciaSanitariaYEnfermedad } = 0 :=
  by decide

/-! ## Cuota de la prima fraccionada (apartados Siete y Once) -/

/-- [IPS 12.7] [IPS 12.11] Cuota de una prima fraccionada: la suma de las cuotas de cada devengo, porque
el impuesto se devenga en cada uno de los pagos. -/
def cuotaDeLosPagos (pagos : List Centimos) : Centimos :=
  ((devengos pagos).map fun d => cuota d.importe).sum

/-- [IPS 12.7] [IPS 12.11] Si los pagos son exactos, fraccionar la prima no altera la cuota total: dos
pagos de 500 € tributan los mismos 80 € que la prima de 1.000 €. -/
theorem el_fraccionamiento_exacto_no_altera_la_cuota :
    cuotaDeLosPagos [euros 500, euros 500] = cuota (euros 1000) := by decide

/-- [IPS 12.7] [IPS 12.11] Cada pago fraccionado se grava por separado, de modo que la cuota total es la
suma de las cuotas de los pagos y no la de una prima única. -/
theorem la_cuota_fraccionada_es_la_suma_de_las_cuotas :
    cuotaDeLosPagos [euros 300, euros 700] = euros 24 + euros 56 := by decide

/-- [IPS 12.7] Sin pagos no hay cuota que sumar. -/
theorem sin_pagos_no_hay_cuota_fraccionada : cuotaDeLosPagos [] = 0 := by decide

/-! ## Sujetos pasivos (apartado Nueve) -/

/-- [IPS 12.9.1] Clases de entidad aseguradora que el número 1 del apartado Nueve considera sujetos
pasivos, con la última para la que no lo es. -/
inductive ClaseDeAseguradora where
  /-- [IPS 12.9.1.a)] Entidad incluida en el art. 7 de la Ley 30/1995. -/
  | incluidaEnElArticulo7DeLaLey30_1995
  /-- [IPS 12.9.1.b)] Sucursal de entidad aseguradora de otro Estado del espacio económico europeo que
  actúe en España en régimen de derecho de establecimiento. -/
  | sucursalDeEntidadDelEspacioEconomicoEuropeo
  /-- [IPS 12.9.1.c)] Entidad aseguradora de otro Estado del espacio económico europeo que actúe en
  España en régimen de libre prestación de servicios. -/
  | entidadDelEspacioEconomicoEuropeoEnLibrePrestacion
  /-- [IPS 12.9.1.d)] Sucursal en España de entidad aseguradora domiciliada en un tercer país no
  miembro del espacio económico europeo. -/
  | sucursalEnEspanaDeEntidadDeTercerPais
  /-- Entidad que no es ninguna de las cuatro anteriores. -/
  | noEsEntidadAseguradora
  deriving Repr, DecidableEq

/-- [IPS 12.9.1] Las cuatro clases de entidad aseguradora que el precepto enumera en las letras a) a
d). -/
def clasesDeEntidadAseguradora : List ClaseDeAseguradora :=
  [.incluidaEnElArticulo7DeLaLey30_1995, .sucursalDeEntidadDelEspacioEconomicoEuropeo,
   .entidadDelEspacioEconomicoEuropeoEnLibrePrestacion, .sucursalEnEspanaDeEntidadDeTercerPais]

/-- [IPS 12.9.1] Son cuatro las clases de entidad aseguradora. -/
theorem las_clases_de_entidad_aseguradora_son_cuatro :
    clasesDeEntidadAseguradora.length = 4 := by decide

/-- Una aseguradora con los datos que deciden si es sujeto pasivo. -/
structure Aseguradora where
  /-- [IPS 12.9.1] Clase de entidad. -/
  clase : ClaseDeAseguradora := .noEsEntidadAseguradora
  /-- [IPS 12.9.1] Realiza operaciones gravadas por el impuesto. -/
  realizaOperacionesGravadas : Bool := false
  deriving Repr

/-- [IPS 12.9.1] Es sujeto pasivo la entidad aseguradora —de cualquiera de las cuatro clases— cuando
realiza las operaciones gravadas. -/
def EsSujetoPasivo (a : Aseguradora) : Prop :=
  a.clase ≠ .noEsEntidadAseguradora ∧ a.realizaOperacionesGravadas = true

instance (a : Aseguradora) : Decidable (EsSujetoPasivo a) := by
  unfold EsSujetoPasivo
  infer_instance

/-- [IPS 12.9.1.a)] La entidad del art. 7 de la Ley 30/1995 es sujeto pasivo. -/
theorem la_entidad_del_articulo_7_es_sujeto_pasivo :
    EsSujetoPasivo
      { clase := .incluidaEnElArticulo7DeLaLey30_1995, realizaOperacionesGravadas := true } :=
  by decide

/-- [IPS 12.9.1.b)] La sucursal de una entidad del espacio económico europeo es sujeto pasivo. -/
theorem la_sucursal_europea_es_sujeto_pasivo :
    EsSujetoPasivo
      { clase := .sucursalDeEntidadDelEspacioEconomicoEuropeo, realizaOperacionesGravadas := true } :=
  by decide

/-- [IPS 12.9.1.c)] La entidad europea en libre prestación de servicios es sujeto pasivo. -/
theorem la_entidad_en_libre_prestacion_es_sujeto_pasivo :
    EsSujetoPasivo
      { clase := .entidadDelEspacioEconomicoEuropeoEnLibrePrestacion, realizaOperacionesGravadas := true } :=
  by decide

/-- [IPS 12.9.1.d)] La sucursal en España de una entidad de un tercer país es sujeto pasivo. -/
theorem la_sucursal_de_tercer_pais_es_sujeto_pasivo :
    EsSujetoPasivo
      { clase := .sucursalEnEspanaDeEntidadDeTercerPais, realizaOperacionesGravadas := true } :=
  by decide

/-- [IPS 12.9.1] Quien no es entidad aseguradora no es sujeto pasivo, aunque realice operaciones
gravadas: el precepto reserva la condición de sujeto pasivo a «las entidades aseguradoras». -/
theorem quien_no_es_entidad_aseguradora_no_es_sujeto_pasivo :
    ¬ EsSujetoPasivo { realizaOperacionesGravadas := true } := by decide

/-- [IPS 12.9.1] La entidad aseguradora que no realiza operaciones gravadas tampoco es sujeto pasivo. -/
theorem la_entidad_sin_operaciones_gravadas_no_es_sujeto_pasivo :
    ¬ EsSujetoPasivo { clase := .incluidaEnElArticulo7DeLaLey30_1995 } := by decide

/-- [IPS 12.9.3] Datos de un contratante a efectos de la responsabilidad solidaria. -/
structure Contratante where
  /-- [IPS 12.9.3] Es empresario o profesional. -/
  esEmpresarioOProfesional : Bool := false
  /-- [IPS 12.9.3] Tiene en España la sede de su actividad económica. -/
  tieneEnEspanaLaSedeDeSuActividadEconomica : Bool := false
  /-- [IPS 12.9.3] Tiene en España un establecimiento permanente. -/
  tieneEnEspanaUnEstablecimientoPermanente : Bool := false
  /-- [IPS 12.9.3] Tiene en España su domicilio fiscal. -/
  tieneEnEspanaSuDomicilioFiscal : Bool := false
  /-- [IPS 12.9.3] Realiza las operaciones sujetas desde ese establecimiento. -/
  realizaLasOperacionesDesdeEseEstablecimiento : Bool := true
  /-- [IPS 12.9.3] La aseguradora está domiciliada en otro Estado miembro del espacio económico
  europeo. -/
  laAseguradoraEstaDomiciliadaEnOtroEstadoMiembro : Bool := false
  /-- [IPS 12.9.3] La aseguradora opera en España en régimen de libre prestación de servicios. -/
  laAseguradoraOperaEnLibrePrestacionDeServicios : Bool := false
  /-- [IPS 12.9.3] Acredita la repercusión del impuesto. -/
  acreditaLaRepercusionDelImpuesto : Bool := true
  deriving Repr

/-- [IPS 12.9.3] Está establecido en España el empresario con la sede de su actividad económica, un
establecimiento permanente o su domicilio fiscal en España, aunque no realice las operaciones sujetas
desde ese establecimiento. -/
def establecidoEnEspana (c : Contratante) : Prop :=
  c.tieneEnEspanaLaSedeDeSuActividadEconomica = true ∨
    c.tieneEnEspanaUnEstablecimientoPermanente = true ∨ c.tieneEnEspanaSuDomicilioFiscal = true

instance (c : Contratante) : Decidable (establecidoEnEspana c) := by
  unfold establecidoEnEspana
  infer_instance

/-- [IPS 12.9.3] Es responsable solidario el empresario o profesional contratante establecido en España
en las operaciones sujetas realizadas por una entidad domiciliada en otro Estado miembro del espacio
económico europeo que opere en libre prestación de servicios, cuando no acredita la repercusión. -/
def EsResponsableSolidario (c : Contratante) : Prop :=
  c.esEmpresarioOProfesional = true ∧ establecidoEnEspana c ∧
    c.laAseguradoraEstaDomiciliadaEnOtroEstadoMiembro = true ∧
    c.laAseguradoraOperaEnLibrePrestacionDeServicios = true ∧
    c.acreditaLaRepercusionDelImpuesto = false

instance (c : Contratante) : Decidable (EsResponsableSolidario c) := by
  unfold EsResponsableSolidario
  infer_instance

/-- [IPS 12.9.3] Quien acredita la repercusión no responde, porque el precepto condiciona la
responsabilidad a que «no acrediten la repercusión del impuesto». -/
theorem quien_acredita_la_repercusion_no_responde (c : Contratante)
    (h : c.acreditaLaRepercusionDelImpuesto = true) : ¬ EsResponsableSolidario c := by
  unfold EsResponsableSolidario
  rw [h]
  simp

/-- [IPS 12.9.3] El empresario establecido en España que no acredita la repercusión responde. -/
theorem el_empresario_sin_acreditacion_responde :
    EsResponsableSolidario ({
        esEmpresarioOProfesional := true,
        tieneEnEspanaLaSedeDeSuActividadEconomica := true,
        laAseguradoraEstaDomiciliadaEnOtroEstadoMiembro := true,
        laAseguradoraOperaEnLibrePrestacionDeServicios := true,
        acreditaLaRepercusionDelImpuesto := false }) :=
  by decide

/-- [IPS 12.9.3] La responsabilidad exige que la aseguradora esté domiciliada en otro Estado miembro del
espacio económico europeo y opere en libre prestación: no alcanza a la aseguradora española. -/
theorem la_aseguradora_espanola_no_genera_responsabilidad :
    ¬ EsResponsableSolidario ({
        esEmpresarioOProfesional := true,
        tieneEnEspanaLaSedeDeSuActividadEconomica := true,
        acreditaLaRepercusionDelImpuesto := false }) :=
  by decide

/-- [IPS 12.9.3] El particular no es responsable solidario: el precepto habla de «empresarios o
profesionales contratantes». -/
theorem el_particular_no_es_responsable_solidario :
    ¬ EsResponsableSolidario ({
        tieneEnEspanaLaSedeDeSuActividadEconomica := true,
        laAseguradoraEstaDomiciliadaEnOtroEstadoMiembro := true,
        laAseguradoraOperaEnLibrePrestacionDeServicios := true,
        acreditaLaRepercusionDelImpuesto := false }) :=
  by decide

/-- [IPS 12.9.3] Basta uno de los tres títulos —sede, establecimiento permanente o domicilio fiscal—
para estar establecido en España. -/
theorem basta_uno_de_los_titulos_de_establecimiento :
    establecidoEnEspana { tieneEnEspanaSuDomicilioFiscal := true } ∧
      establecidoEnEspana { tieneEnEspanaUnEstablecimientoPermanente := true } := by decide

/-- [IPS 12.9.3] Que las operaciones se realicen o no desde el establecimiento es irrelevante: el
precepto lo dice expresamente, de modo que el contratante responde también cuando opera desde otro
lugar. -/
theorem el_establecimiento_relevante_no_es_el_de_la_operacion :
    EsResponsableSolidario ({
        esEmpresarioOProfesional := true,
        tieneEnEspanaLaSedeDeSuActividadEconomica := true,
        realizaLasOperacionesDesdeEseEstablecimiento := false,
        laAseguradoraEstaDomiciliadaEnOtroEstadoMiembro := true,
        laAseguradoraOperaEnLibrePrestacionDeServicios := true,
        acreditaLaRepercusionDelImpuesto := false }) :=
  by decide

example : ¬ establecidoEnEspana {} := by decide
example : ¬ EsResponsableSolidario {} := by decide
example : EsSujetoPasivo ({
    clase := .entidadDelEspacioEconomicoEuropeoEnLibrePrestacion,
    realizaOperacionesGravadas := true }) := by decide

/-! ## Repercusión (apartado Diez) -/

/-- [IPS 12.10] Normas a las que se atiene la repercusión. -/
inductive NormaDeLaRepercusion where
  /-- La normativa reguladora del Impuesto sobre el Valor Añadido. -/
  | delImpuestoSobreElValorAniadido
  deriving Repr, DecidableEq

/-- [IPS 12.10] La repercusión se atiene a la normativa del Impuesto sobre el Valor Añadido. -/
def normaDeLaRepercusion : NormaDeLaRepercusion := .delImpuestoSobreElValorAniadido

/-- [IPS 12.10] Persona sobre la que la aseguradora repercute el impuesto. -/
inductive DestinatarioDeLaRepercusion where
  /-- Quien contrata el seguro objeto de gravamen. -/
  | elContratanteDelSeguro
  /-- Un tercero distinto de quien contrata el seguro. -/
  | unTerceroDistintoDelContratante
  deriving Repr, DecidableEq

/-- [IPS 12.10] Datos de una repercusión. -/
structure Repercusion where
  /-- [IPS 12.10] Cuota del impuesto. -/
  cuotaDelImpuesto : Centimos := 0
  /-- [IPS 12.10] Importe efectivamente repercutido. -/
  importeRepercutido : Centimos := 0
  /-- [IPS 12.10] Persona sobre la que se repercute. -/
  destinatario : DestinatarioDeLaRepercusion := .elContratanteDelSeguro
  deriving Repr

/-- [IPS 12.10] La repercusión es íntegra cuando el importe repercutido coincide con la cuota y recae
sobre quien contrata el seguro: el precepto manda repercutir «sobre las personas que contraten los
seguros objeto de gravamen», de modo que la aseguradora no puede absorber parte del impuesto ni
recargarlo, ni desplazarlo a un tercero. -/
def repercutidaIntegramente (r : Repercusion) : Prop :=
  r.importeRepercutido = r.cuotaDelImpuesto ∧ r.destinatario = .elContratanteDelSeguro

instance (r : Repercusion) : Decidable (repercutidaIntegramente r) := by
  unfold repercutidaIntegramente
  infer_instance

/-- [IPS 12.10] Repercutir de menos y repercutir de más incumplen la exigencia de repercusión íntegra;
repercutir exactamente la cuota la cumple. -/
theorem la_repercusion_ha_de_ser_exacta :
    ¬ repercutidaIntegramente { cuotaDelImpuesto := 8000, importeRepercutido := 7000 } ∧
      ¬ repercutidaIntegramente { cuotaDelImpuesto := 8000, importeRepercutido := 9000 } ∧
      repercutidaIntegramente { cuotaDelImpuesto := 8000, importeRepercutido := 8000 } := by decide

/-- [IPS 12.10] [IPS 12.11] Lo que la aseguradora repercute sobre una prima de 1.000 € es la cuota del
8 por 100: 80 €. -/
theorem la_cuota_repercutida_es_la_del_tipo :
    repercutidaIntegramente
      { cuotaDelImpuesto := cuota (euros 1000), importeRepercutido := euros 80 } := by decide

/-- [IPS 12.10] Repercutir la cuota exacta sobre un tercero distinto de quien contrata el seguro no cumple
la exigencia: el precepto manda repercutir «sobre las personas que contraten los seguros objeto de
gravamen». -/
theorem la_repercusion_sobre_un_tercero_no_cumple :
    ¬ repercutidaIntegramente
      { cuotaDelImpuesto := 8000, importeRepercutido := 8000,
        destinatario := .unTerceroDistintoDelContratante } := by decide

/-- [IPS 12.10] La aseguradora no puede renunciar a repercutir: con cuota positiva, repercutir cero
incumple. -/
theorem la_aseguradora_no_puede_renunciar_a_repercutir (cuota : Centimos) (h : 0 < cuota) :
    ¬ repercutidaIntegramente { cuotaDelImpuesto := cuota, importeRepercutido := 0 } := by
  unfold repercutidaIntegramente
  rintro ⟨himporte, _⟩
  simp only at himporte
  rw [← himporte] at h
  exact absurd h (Nat.lt_irrefl 0)

example : repercutidaIntegramente { cuotaDelImpuesto := 0, importeRepercutido := 0 } := by decide
example : normaDeLaRepercusion = .delImpuestoSobreElValorAniadido := by decide

/-! ## Habilitación a la Ley de Presupuestos Generales del Estado (apartado Doce) -/

/-- [IPS 12.12] Materias del impuesto que la Ley de Presupuestos Generales del Estado puede o no
modificar. -/
inductive Materia where
  /-- El tipo o los tipos de gravamen. -/
  | tipoOGravamenes
  /-- Las exenciones. -/
  | exenciones
  /-- El hecho imponible. -/
  | hechoImponible
  /-- La base imponible. -/
  | baseImponible
  /-- Los sujetos pasivos. -/
  | sujetosPasivos
  /-- El devengo. -/
  | devengo
  /-- La repercusión. -/
  | repercusion
  deriving Repr, DecidableEq

/-- [IPS 12.12] La Ley de Presupuestos Generales del Estado solo puede modificar el tipo o los tipos de
gravamen y las exenciones: la habilitación es tasada. -/
def laLeyDePresupuestosPuedeModificar (m : Materia) : Prop :=
  m = .tipoOGravamenes ∨ m = .exenciones

instance (m : Materia) : Decidable (laLeyDePresupuestosPuedeModificar m) := by
  unfold laLeyDePresupuestosPuedeModificar
  infer_instance

/-- [IPS 12.12] La Ley de Presupuestos puede modificar el tipo y las exenciones. -/
theorem la_ley_de_presupuestos_puede_modificar_el_tipo_y_las_exenciones :
    laLeyDePresupuestosPuedeModificar .tipoOGravamenes ∧
      laLeyDePresupuestosPuedeModificar .exenciones := by decide

/-- [IPS 12.12] La habilitación no alcanza al hecho imponible, a la base, a los sujetos pasivos, al
devengo ni a la repercusión. -/
theorem la_ley_de_presupuestos_no_puede_tocar_el_resto :
    ¬ laLeyDePresupuestosPuedeModificar .hechoImponible ∧
      ¬ laLeyDePresupuestosPuedeModificar .baseImponible ∧
      ¬ laLeyDePresupuestosPuedeModificar .sujetosPasivos ∧
      ¬ laLeyDePresupuestosPuedeModificar .devengo ∧
      ¬ laLeyDePresupuestosPuedeModificar .repercusion := by decide

/-- [IPS 12.12] Lo que la Ley de Presupuestos puede fijar: el tipo o los tipos de gravamen y las
exenciones. -/
structure LeyDePresupuestos where
  /-- [IPS 12.12] Tipo que fija; si no fija ninguno, rige el tipo legal. -/
  tipoQueFija : Option PuntosBasicos := none
  /-- [IPS 12.12] Clase de operación cuya exención suprime; si no suprime ninguna, `none`. -/
  suprimeLaExencionDe : Option ClaseExenta := none
  deriving Repr

/-- [IPS 12.12] [IPS 12.11.1] Tipo aplicable tras la Ley de Presupuestos: el que la ley fije o, en su
defecto, el 8 por 100. -/
def tipoTrasLaLeyDePresupuestos (l : LeyDePresupuestos) : PuntosBasicos :=
  l.tipoQueFija.getD tipoGeneral

/-- [IPS 12.12] Exención tras la Ley de Presupuestos: sigue exenta la operación que ya lo estaba y cuya
clase la ley no ha suprimido. -/
def exentaTrasLaLeyDePresupuestos (l : LeyDePresupuestos) (o : OperacionAsegurada) : Bool :=
  exentaBool o && decide (l.suprimeLaExencionDe ≠ some o.clase)

/-- [IPS 12.12] [IPS 12.11.1] Cuota de la operación tras la Ley de Presupuestos: cero si está exenta tras
la ley; en otro caso, el tipo que la ley fije —o, en su defecto, el legal— aplicado a la base. Las dos
materias que el apartado Doce habilita —el tipo y las exenciones— operan sobre la cuota. -/
def cuotaTrasLaLeyDePresupuestos (base : Centimos) (l : LeyDePresupuestos)
    (o : OperacionAsegurada) : Centimos :=
  if exentaTrasLaLeyDePresupuestos l o = true then 0
  else aplicarPuntosBasicos base (tipoTrasLaLeyDePresupuestos l)

/-- [IPS 12.12] La Ley de Presupuestos puede elevar el tipo: con 1.000 puntos básicos, la cuota de
10.000 € es 1.000 €. -/
theorem la_ley_de_presupuestos_puede_elevar_el_tipo :
    tipoTrasLaLeyDePresupuestos { tipoQueFija := some 1000 } = 1000 ∧
      aplicarPuntosBasicos (euros 10000)
          (tipoTrasLaLeyDePresupuestos { tipoQueFija := some 1000 }) = euros 1000 := by
  decide

/-- [IPS 12.12] Sin previsión de la Ley de Presupuestos sigue rigiendo el 8 por 100. -/
theorem sin_prevision_de_la_ley_de_presupuestos_rige_el_ocho :
    tipoTrasLaLeyDePresupuestos {} = 800 := by decide

/-- [IPS 12.12] La segunda mitad de la habilitación opera sobre la cuota: si la ley suprime la exención
del seguro de caución, una prima de 1.000 € pasa de 0 € a 80 € al 8 por 100. -/
theorem la_ley_de_presupuestos_puede_suprimir_una_exencion :
    cuotaTrasLaLeyDePresupuestos (euros 1000) {} { clase := .seguroDeCaucion } = 0 ∧
      cuotaTrasLaLeyDePresupuestos (euros 1000) { suprimeLaExencionDe := some .seguroDeCaucion }
          { clase := .seguroDeCaucion } = euros 80 := by decide

/-- [IPS 12.12] La supresión de una exención no alcanza a las demás: el seguro sobre la vida sigue exento
cuando la ley suprime la del seguro de caución. -/
theorem la_supresion_de_una_exencion_no_alcanza_a_las_demas :
    exentaTrasLaLeyDePresupuestos { suprimeLaExencionDe := some .seguroDeCaucion }
        { clase := .seguroSobreLaVida } ∧
      ¬ exentaTrasLaLeyDePresupuestos { suprimeLaExencionDe := some .seguroDeCaucion }
        { clase := .seguroDeCaucion } := by decide

/-- [IPS 12.12] El tipo que fija la Ley de Presupuestos rige la cuota de la operación no exenta: con 1.000
puntos básicos, 10.000 € de base tributan 1.000 € en lugar de 800 €. -/
theorem el_tipo_de_la_ley_de_presupuestos_rige_la_cuota :
    cuotaTrasLaLeyDePresupuestos (euros 10000) { tipoQueFija := some 1000 }
        { clase := .otraOperacion } = euros 1000 ∧
      cuotaDeLaOperacion (euros 10000) { clase := .otraOperacion } = euros 800 := by decide

example : laLeyDePresupuestosPuedeModificar .exenciones := by decide
example : ¬ laLeyDePresupuestosPuedeModificar .baseImponible := by decide

/-! ## Autoliquidación, ingreso y resumen anual (apartado Trece) -/

/-- [IPS 12.13.1] Materias que la ley deja a la determinación del Ministerio de Economía y Hacienda:
lugar, forma, plazos e impresos. -/
inductive MateriaReglamentaria where
  /-- El lugar del ingreso. -/
  | lugar
  /-- La forma del ingreso. -/
  | forma
  /-- Los plazos. -/
  | plazos
  /-- Los impresos. -/
  | impresos
  deriving Repr, DecidableEq

/-- [IPS 12.13.1] El lugar, forma, plazos e impresos los establece el Ministerio de Economía y
Hacienda. -/
def materiasQueFijaElMinisterio : List MateriaReglamentaria := [.lugar, .forma, .plazos, .impresos]

/-- [IPS 12.13.1] El plazo de ingreso no lo fija la ley: lo fija el Ministerio. -/
theorem el_plazo_de_ingreso_no_lo_fija_la_ley :
    MateriaReglamentaria.plazos ∈ materiasQueFijaElMinisterio := by decide

/-- [IPS 12.13.1] Periodicidad de la declaración: la ley la quiere mensual. -/
inductive Periodicidad where
  /-- Declaración mensual. -/
  | mensual
  /-- Declaración anual. -/
  | anual
  deriving Repr, DecidableEq

/-- [IPS 12.13.1] Los sujetos pasivos presentan mensualmente la declaración del impuesto. -/
def periodicidadDeLaDeclaracion : Periodicidad := .mensual

/-- [IPS 12.13.1] La declaración del impuesto es mensual y no anual. -/
theorem la_declaracion_es_mensual : periodicidadDeLaDeclaracion ≠ .anual := by decide

/-- [IPS 12.13.1] Datos de la declaración mensual, que es una autoliquidación cuando el sujeto pasivo
determina e ingresa la deuda. -/
structure DeclaracionMensual where
  /-- [IPS 12.13.1] El sujeto pasivo determina la deuda tributaria. -/
  elSujetoPasivoDeterminaLaDeuda : Bool := true
  /-- [IPS 12.13.1] El sujeto pasivo ingresa la deuda en el mismo momento de la declaración. -/
  elSujetoPasivoIngresaLaDeuda : Bool := true
  deriving Repr

/-- [IPS 12.13.1] La declaración mensual es una autoliquidación: el sujeto pasivo determina la deuda e
ingresa en el mismo momento de la declaración. -/
def esAutoliquidacion (d : DeclaracionMensual) : Prop :=
  d.elSujetoPasivoDeterminaLaDeuda = true ∧ d.elSujetoPasivoIngresaLaDeuda = true

instance (d : DeclaracionMensual) : Decidable (esAutoliquidacion d) := by
  unfold esAutoliquidacion
  infer_instance

/-- [IPS 12.13.1] La declaración mensual es una autoliquidación, y lo es por sus dos notas: determinar
la deuda e ingresarla. -/
theorem la_declaracion_mensual_es_autoliquidacion :
    esAutoliquidacion {} ∧ ¬ esAutoliquidacion { elSujetoPasivoIngresaLaDeuda := false } := by decide

/-- [IPS 12.13.2] Datos de la declaración resumen anual. -/
structure ResumenAnual where
  /-- [IPS 12.13.2] El sujeto pasivo está obligado a presentarlo. -/
  obligadoAPresentarlo : Bool := true
  /-- [IPS 12.13.2] Determina la deuda tributaria del ejercicio. -/
  determinaLaDeuda : Bool := false
  deriving Repr

/-- [IPS 12.13.2] El resumen anual es una obligación distinta de la declaración mensual y no determina
la deuda: se presenta con los requisitos y condiciones que fije el Ministerio. -/
theorem el_resumen_anual_no_determina_la_deuda :
    ({} : ResumenAnual).obligadoAPresentarlo = true ∧ ({} : ResumenAnual).determinaLaDeuda = false := by
  decide

example : esAutoliquidacion {} := by decide
example : ¬ esAutoliquidacion { elSujetoPasivoDeterminaLaDeuda := false } := by decide
example : MateriaReglamentaria.impresos ∈ materiasQueFijaElMinisterio := by decide

/-! ## Entrada en vigor (apartado Quince) -/

/-- [IPS 12.15.2] Adelanto de la fecha del vencimiento de la prima, con su causa. El precepto excluye de
la exención el adelanto «sin causa», de modo que lo que hay que representar es la causa del traslado y
no la mera existencia del adelanto. -/
inductive AdelantoDelVencimiento where
  /-- El vencimiento no se adelantó. -/
  | noHuboAdelanto
  /-- El vencimiento, que caía en 1997, se trasladó al año 1996 por una causa ajena al impuesto. -/
  | conCausaAjenaAlImpuesto
  /-- El vencimiento, que caía en 1997, se trasladó al año 1996 por un motivo exclusivamente fiscal. -/
  | porMotivoExclusivamenteFiscal
  deriving Repr, DecidableEq

/-- Datos de una prima a efectos del régimen de entrada en vigor del impuesto. -/
structure PrimaALaEntradaEnVigor where
  /-- [IPS 12.15.1] Se cobra a partir del 1 de enero de 1997. -/
  cobradaAPartirDe1997 : Bool := true
  /-- [IPS 12.15.1] Es una fracción procedente de una prima devengada con anterioridad. -/
  fraccionDePrimaDevengadaAntes : Bool := false
  /-- [IPS 12.15.1] Los riesgos correspondientes habían concluido antes del 1 de enero de 1997. -/
  riesgosConcluidosAntesDe1997 : Bool := false
  /-- [IPS 12.15.2] La fecha de vencimiento se produce en el año 1996. -/
  vencimientoEn1996 : Bool := false
  /-- [IPS 12.15.2] Adelanto de la fecha del vencimiento y su causa. -/
  adelanto : AdelantoDelVencimiento := .noHuboAdelanto
  deriving Repr

/-- [IPS 12.15.2] El adelanto obedece a una causa ajena al impuesto. -/
def adelantoConCausaAjenaAlImpuesto (p : PrimaALaEntradaEnVigor) : Bool :=
  match p.adelanto with
  | .conCausaAjenaAlImpuesto => true
  | _ => false

/-- [IPS 12.15.2] Hay adelanto de la fecha del vencimiento «sin causa» cuando el adelanto obedece a un
motivo exclusivamente fiscal —el impuesto no es causa— y, con la lectura adoptada en `Criterios`, no
cuando obedece a una causa ajena al impuesto. -/
def adelantoSinCausa (p : PrimaALaEntradaEnVigor) (c : Criterios := {}) : Bool :=
  match p.adelanto with
  | .noHuboAdelanto => false
  | .conCausaAjenaAlImpuesto => !c.elAdelantoConCausaMantieneLaExencion
  | .porMotivoExclusivamenteFiscal => true

/-- [IPS 12.15.2] Está exenta la prima cuya fecha de vencimiento se produce en 1996, aunque su pago
efectivo sea a partir del 1 de enero de 1997, salvo que se haya adelantado la fecha del vencimiento sin
causa. -/
def exentaPorVencimientoEn1996 (p : PrimaALaEntradaEnVigor) (c : Criterios := {}) : Prop :=
  p.vencimientoEn1996 = true ∧ adelantoSinCausa p c = false

instance (p : PrimaALaEntradaEnVigor) (c : Criterios) :
    Decidable (exentaPorVencimientoEn1996 p c) := by
  unfold exentaPorVencimientoEn1996
  infer_instance

/-- [IPS 12.15.1] [IPS 12.15.2] Se exige el impuesto por las primas cobradas a partir del 1 de enero de
1997, incluidas las fracciones de primas devengadas antes, siempre que los riesgos no hubieran
concluido antes de esa fecha; y no se exige por las primas con vencimiento en 1996, salvo adelanto del
vencimiento sin causa. -/
def SeExigeDesde1997 (p : PrimaALaEntradaEnVigor) (c : Criterios := {}) : Prop :=
  p.cobradaAPartirDe1997 = true ∧ p.riesgosConcluidosAntesDe1997 = false ∧
    ¬ exentaPorVencimientoEn1996 p c

instance (p : PrimaALaEntradaEnVigor) (c : Criterios) : Decidable (SeExigeDesde1997 p c) := by
  unfold SeExigeDesde1997
  infer_instance

/-- [IPS 12.15.1] El impuesto se exige por una prima cobrada a partir de 1997 cuyos riesgos siguen
vivos. -/
theorem la_prima_cobrada_desde_1997_tributa : SeExigeDesde1997 {} := by decide

/-- [IPS 12.15.1] La regla alcanza a las fracciones de primas devengadas antes de 1997: lo que decide no
es la fecha del devengo anterior, sino que los riesgos no hubieran concluido. -/
theorem la_fraccion_de_prima_devengada_antes_tributa :
    SeExigeDesde1997 { fraccionDePrimaDevengadaAntes := true } := by decide

/-- [IPS 12.15.1] Si los riesgos habían concluido antes del 1 de enero de 1997, el impuesto no se exige
aunque la prima se cobre después. -/
theorem con_los_riesgos_concluidos_no_se_exige :
    ¬ SeExigeDesde1997 { riesgosConcluidosAntesDe1997 := true } := by decide

/-- [IPS 12.15.1] La prima cobrada antes de 1997 no se somete al impuesto. -/
theorem la_prima_cobrada_antes_de_1997_no_tributa :
    ¬ SeExigeDesde1997 { cobradaAPartirDe1997 := false } := by decide

/-- [IPS 12.15.2] La prima con vencimiento en 1996 pagada a partir de 1997 está exenta. -/
theorem la_prima_con_vencimiento_en_1996_esta_exenta :
    exentaPorVencimientoEn1996 { vencimientoEn1996 := true } ∧
      ¬ SeExigeDesde1997 { vencimientoEn1996 := true } := by decide

/-- [IPS 12.15.2] El adelanto por un motivo exclusivamente fiscal levanta la exención y la prima tributa:
es el adelanto «sin causa» del precepto, y lo es con las dos lecturas de `Criterios`. -/
theorem el_adelanto_por_motivo_fiscal_levanta_la_exencion :
    ¬ exentaPorVencimientoEn1996
        { vencimientoEn1996 := true, adelanto := .porMotivoExclusivamenteFiscal } ∧
      ¬ exentaPorVencimientoEn1996
        { vencimientoEn1996 := true, adelanto := .porMotivoExclusivamenteFiscal }
        { elAdelantoConCausaMantieneLaExencion := false } ∧
      SeExigeDesde1997
        { vencimientoEn1996 := true, adelanto := .porMotivoExclusivamenteFiscal } := by decide

/-- [IPS 12.15.2] El adelanto por una causa ajena al impuesto mantiene la exención con la lectura
adoptada: el precepto solo excluye el adelanto «sin causa» y aquí la causa existe. -/
theorem el_adelanto_con_causa_ajena_al_impuesto_mantiene_la_exencion :
    adelantoConCausaAjenaAlImpuesto
        { vencimientoEn1996 := true, adelanto := .conCausaAjenaAlImpuesto } = true ∧
      exentaPorVencimientoEn1996
        { vencimientoEn1996 := true, adelanto := .conCausaAjenaAlImpuesto } ∧
      ¬ SeExigeDesde1997
        { vencimientoEn1996 := true, adelanto := .conCausaAjenaAlImpuesto } := by decide

/-- [IPS 12.15.2] Con la lectura contraria —todo adelanto de la fecha del vencimiento levanta la
exención, con causa o sin ella—, la prima adelantada por causa ajena al impuesto tributa. -/
theorem el_adelanto_con_causa_ajena_depende_de_la_lectura :
    ¬ exentaPorVencimientoEn1996
        { vencimientoEn1996 := true, adelanto := .conCausaAjenaAlImpuesto }
        { elAdelantoConCausaMantieneLaExencion := false } := by decide

/-- [IPS 12.15.2] El adelanto que no saca la fecha del vencimiento del año 1996 no altera la exención: el
precepto hace depender la exención del año del vencimiento y el adelanto que excluye es el que lo
traslada desde 1997, de modo que el traslado dentro de 1996 deja la prima exenta con las dos lecturas. -/
theorem el_adelanto_dentro_de_1996_no_altera_la_exencion :
    exentaPorVencimientoEn1996 { vencimientoEn1996 := true } ∧
      exentaPorVencimientoEn1996 { vencimientoEn1996 := true }
        { elAdelantoConCausaMantieneLaExencion := false } := by decide

example : SeExigeDesde1997 {} := by decide
example : ¬ SeExigeDesde1997 { vencimientoEn1996 := true } := by decide
example : SeExigeDesde1997 ({
    cobradaAPartirDe1997 := true,
    vencimientoEn1996 := true,
    adelanto := .porMotivoExclusivamenteFiscal }) := by decide
example : ¬ SeExigeDesde1997 ({
    cobradaAPartirDe1997 := true,
    vencimientoEn1996 := true,
    adelanto := .conCausaAjenaAlImpuesto }) := by decide

/-! ## Propuestas para el núcleo

`aplicarPuntosBasicos` y el par `Centimos`/`PuntosBasicos` sirven igual a este módulo y a los demás
tributos, pero lo que aquí se echa en falta es una **regla de redondeo compartida**: este módulo
trunca al céntimo inferior, como `ImpuestoJuego`, y lo deja dicho en la lista de simplificaciones
porque la ley no la fija. Su sitio sería `LeyEspanola/OtrosTributos/Tipos.lean`, junto a
`aplicarPuntosBasicos`, con una variante `aplicarPuntosBasicosConRedondeo` y el criterio de qué
redondeo se aplica en cada tributo. Se deja aquí porque este módulo no puede editar `Tipos.lean`.
-/

end LeyEspanola.OtrosTributos.ImpuestoPrimasSeguros
