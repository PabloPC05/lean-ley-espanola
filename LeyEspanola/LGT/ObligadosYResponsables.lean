import LeyEspanola.LGT.Tipos

/-!
# Título II, Capítulo II. Obligados tributarios (arts. 35 a 48 LGT)

Formaliza el capítulo II del título II de la Ley 58/2003, de 17 de diciembre, General Tributaria,
sobre el texto consolidado de `fuentes/es/BOE-A-2003-23186.md` (última actualización 25/11/2026):
las secciones 1.ª (clases de obligados tributarios), 2.ª (sucesores), 3.ª (responsables
tributarios), 4.ª (capacidad de obrar y representación) y 5.ª (domicilio fiscal).

Se formaliza:
* las clases de obligados tributarios: el catálogo del apartado 2 con sus once letras y la nota
  común de que es la normativa la que impone la obligación ([LGT 35.1], [LGT 35.2]), los obligados
  por obligaciones formales ([LGT 35.3]), las herencias yacentes, comunidades de bienes y demás
  entidades sin personalidad jurídica ([LGT 35.4]), los responsables ([LGT 35.5]) y los sujetos de
  la asistencia mutua ([LGT 35.6]);
* la solidaridad por concurrencia de varios obligados en un mismo presupuesto, la solidaridad que
  las leyes pueden establecer en otros supuestos y la liquidación practicada a nombre del único
  titular conocido, con los datos indispensables para que proceda la división ([LGT 35.7]);
* el sujeto pasivo, el contribuyente que realiza el hecho imponible y el sustituto que actúa por
  imposición de la ley en lugar del contribuyente, con la conservación de la condición de sujeto
  pasivo de quien repercute, la equiparación aduanera y el derecho de resarcimiento del sustituto
  ([LGT 36.1], [LGT 36.2], [LGT 36.3]);
* los obligados a realizar pagos a cuenta: pagos fraccionados, retenedor e ingresos a cuenta, con
  el importe de la detracción ([LGT 37.1], [LGT 37.2], [LGT 37.3]);
* las obligaciones entre particulares: obligado a repercutir, obligado a soportar la repercusión
  —que no responde frente a la Administración pero debe satisfacer la cuota al sujeto pasivo—,
  obligado a soportar la retención y la habilitación legal del apartado 4 ([LGT 38.1], [LGT 38.2],
  [LGT 38.3], [LGT 38.4]);
* la sucesión de las personas físicas: transmisión a herederos y legatarios, la exclusión absoluta
  de las sanciones y la de la obligación del responsable no notificada antes del fallecimiento
  ([LGT 39.1]), la irrelevancia de que la deuda no estuviera liquidada y la notificación a todos
  los interesados ([LGT 39.2]) y la herencia yacente con su representante, la liquidación a nombre
  de la herencia y el pago con cargo a sus bienes ([LGT 39.3]);
* la sucesión de las personas jurídicas y entidades: el límite del valor de la cuota de liquidación
  y de las percepciones de los dos años anteriores en las sociedades con responsabilidad limitada,
  la transmisión íntegra en las de responsabilidad ilimitada ([LGT 40.1]), la irrelevancia de la
  falta de liquidación ([LGT 40.2]), la extinción o disolución sin liquidación y la cesión global
  del activo y pasivo ([LGT 40.3]), las fundaciones y entidades del art. 35.4 ([LGT 40.4]) y la
  exigibilidad de las sanciones a los sucesores hasta ese mismo límite ([LGT 40.5]);
* la responsabilidad tributaria: deudores principales, subsidiariedad como regla y alcance a la
  deuda exigida en período voluntario, con los recargos e intereses del período ejecutivo cuando el
  responsable deja transcurrir su propio plazo voluntario ([LGT 41.1], [LGT 41.2], [LGT 41.3]), la
  exclusión de las sanciones y el cálculo de la deuda derivada con las reducciones de los arts.
  188.1.b) y 188.3 ([LGT 41.4]), el acto de declaración con audiencia previa y la declaración de
  fallido para los subsidiarios ([LGT 41.5]) y el derecho de reembolso ([LGT 41.6]);
* los responsables solidarios: causantes o colaboradores activos en una infracción y extensión a la
  sanción ([LGT 42.1.a]), partícipes de las entidades del art. 35.4 en proporción a su participación
  ([LGT 42.1.b]), sucesores en explotaciones o actividades económicas con el certificado del
  art. 175.2 y sus exclusiones ([LGT 42.1.c]), los supuestos de ocultación, incumplimiento de la
  orden de embargo, levantamiento y depositario consentidor hasta el valor de los bienes
  ([LGT 42.2]), la habilitación legal ([LGT 42.3]) y el procedimiento del art. 175 ([LGT 42.4]);
* los responsables subsidiarios: administradores de hecho o de derecho por infracciones
  ([LGT 43.1.a]), administradores por cese de actividad ([LGT 43.1.b]), integrantes de la
  administración concursal y liquidadores ([LGT 43.1.c]), adquirentes de bienes afectos
  ([LGT 43.1.d]), representantes aduaneros ([LGT 43.1.e]), contratistas y subcontratistas con el
  certificado de estar al corriente y su plazo de doce meses ([LGT 43.1.f]), el levantamiento del
  velo en sus dos direcciones ([LGT 43.1.g], [LGT 43.1.h]), la reiteración de autoliquidaciones sin
  ingreso con la regla del 25 por ciento ([LGT 43.2]), la habilitación legal ([LGT 43.3]) y el
  procedimiento del art. 176 ([LGT 43.4]);
* la capacidad de obrar en el orden tributario y su excepción ([LGT 44]), la representación legal de
  quienes carecen de capacidad, de las personas jurídicas y de los entes del art. 35.4
  ([LGT 45.1], [LGT 45.2], [LGT 45.3]), la representación voluntaria con la acreditación exigible
  según el acto, la presunción en los actos de mero trámite, la presentación telemática, la
  concurrencia de titulares y la subsanación del poder en diez días ([LGT 46.1], [LGT 46.2],
  [LGT 46.3], [LGT 46.4], [LGT 46.5], [LGT 46.6], [LGT 46.7]);
* la representación de los no residentes ([LGT 47]);
* el domicilio fiscal: concepto ([LGT 48.1]), los criterios de las personas físicas con la
  actividad económica principal y el mayor valor del inmovilizado ([LGT 48.2.a]), los de las
  personas jurídicas ([LGT 48.2.b]), los de las entidades del art. 35.4 ([LGT 48.2.c]), los de los
  no residentes y sus establecimientos permanentes ([LGT 48.2.d]), el deber de comunicar el cambio
  y su eficacia ([LGT 48.3]) y la comprobación y rectificación ([LGT 48.4]).

Simplificaciones:
* Los importes van en céntimos de euro y los porcentajes en puntos básicos, con la aritmética
  entera y decidible de `LeyEspanola.LGT.Tipos` (`Centimos`, `PuntosBasicos`, `aplicarPB`,
  `minCentimos`), sin redondeo simétrico.
  Caso: una liquidación de 3,33 € repartida al 50 % da 1,66 € en el modelo y 1,67 € con redondeo al
  céntimo más próximo; la diferencia de un céntimo no altera ningún requisito del capítulo.
  Fuente: Ley 46/1998, art. 11 (redondeo al céntimo), que no condiciona ninguna de las reglas de
  los arts. 35 a 48.
* Los plazos en días y meses se cuentan como días y meses naturales transcurridos, sin calendario
  de días hábiles ni de fiestas.
  Caso: el certificado del art. 43.1.f expedido el 1 de enero cubre la factura pagada el 1 de
  diciembre y no la pagada el 1 de enero del año siguiente, por doce meses transcurridos.
  Fuente: art. 43.1.f LGT, que habla de «los 12 meses anteriores al pago de cada factura» y de
  «habiendo transcurrido el período de doce meses desde el anterior certificado», sin remitir a
  días hábiles.
* Las fechas se manejan solo donde el texto las usa; la antigüedad de las percepciones del art.
  40.1 se recibe ya acotada a los dos años anteriores a la disolución en el campo
  `percepcionesDosAniosQueMinoran`, para no modelar un calendario que el capítulo no regula.
  Caso: una percepción de 10.000 € cobrada tres años antes de la disolución no entra en el límite y
  una de 10.000 € cobrada el año anterior sí.
  Fuente: art. 40.1 LGT («en los dos años anteriores a la fecha de disolución»).

Interpretaciones:
* El art. 35.1 no define qué es «la normativa tributaria» ni qué obligación basta; se modela como
  la nota de que la norma impone la obligación, sin la cual no hay obligado tributario.
  Caso: una entidad que cumple un deber de información por una norma no tributaria no es obligado
  tributario; la misma entidad, si el deber lo impone la normativa tributaria, sí lo es.
  Fuente: art. 35.1 LGT («a las que la normativa tributaria impone el cumplimiento de obligaciones
  tributarias»).
* El art. 39.1 se remite a «la legislación civil en cuanto a la adquisición de la herencia»
  (aceptación, derecho a deliberar, beneficio de inventario); se modela como un parámetro
  `adquisicionConformeALaLegislacionCivil` que no altera la transmisión de las obligaciones.
  Caso: un heredero que acepta a beneficio de inventario no responde ultra vires, pero las
  obligaciones tributarias pendientes se le transmiten igualmente.
  Fuente: art. 39.1 LGT y art. 177.1 LGT (suspensión del procedimiento mientras transcurre el plazo
  para deliberar).
* El art. 41.5 exige «la previa declaración de fallido del deudor principal y de los responsables
  solidarios»; se interpreta que solo se exige respecto de los responsables solidarios que existan,
  que es lo que dice el art. 176 («y, en su caso, los responsables solidarios»).
  Caso: deuda de 1.000 € con deudor principal declarado fallido y sin ningún responsable solidario:
  la derivación al subsidiario procede; con un responsable solidario no declarado fallido, no.
  Fuente: art. 41.5 LGT y art. 176 LGT.
* El art. 44 exceptúa «el supuesto de los menores incapacitados»; la amplitud de la excepción queda
  en el criterio `excepcionCapacidadSoloMenores`.
  Caso: mayor de edad con la capacidad complementada solo para contratar que ejerce una actividad
  comercial permitida sin asistencia: con la lectura literal tiene capacidad de obrar tributaria
  para esa actividad.
  Fuente: art. 44 LGT.
* El art. 40.1 y el art. 40.5 no dicen literalmente si el límite del valor de la cuota de liquidación
  y de las percepciones es uno solo para deudas y sanciones; queda en el criterio `limiteArt40Unico`,
  con el tope único por sucesor como lectura adoptada.
  Caso: cuota de liquidación de 60.000 €, deuda de 100.000 € y sanción de 20.000 €: 60.000 € con el
  límite único y 80.000 € con el límite por conceptos.
  Fuente: art. 40.5 LGT («hasta el límite del valor determinado conforme a lo dispuesto en el apartado
  1»), que remite a un solo valor, el del art. 40.1 LGT («hasta el límite del valor de la cuota de
  liquidación que les corresponda y demás percepciones patrimoniales recibidas por los mismos en los
  dos años anteriores a la fecha de disolución»).
* El art. 42.1.c llama «solicitado» al certificado del art. 175.2, que este solo permite pedir
  «previa la conformidad del titular actual»; la consecuencia de pedirlo sin esa conformidad queda
  en el criterio `conformidadDelTitularNecesariaParaLimitar`.
  Caso: adquirente que obtiene una certificación sin la conformidad del titular en la que no constan
  sanciones de 30.000 €: con la lectura adoptada responde de ellas.
  Fuente: art. 42.1.c LGT y art. 175.2 LGT.

* El art. 40.1 limita la responsabilidad del socio «sin perjuicio de lo previsto en el artículo 42.2.a)»:
  el límite del valor de la cuota de liquidación no reduce la responsabilidad que corresponda al socio
  como causante o colaborador en la ocultación de bienes, que se rige por el artículo 42.2 hasta el
  valor de los bienes o derechos que se hubieran podido embargar o enajenar. Se modelan como dos
  responsabilidades independientes, sin sumarlas.
  Caso: socio con cuota de liquidación de 60.000 € que además ocultó bienes por 20.000 € y debe
  100.000 €: por el art. 40.1 responde hasta 60.000 € y por el art. 42.2.a hasta 20.000 €, sin que el
  límite del socio reduzca esta segunda cantidad.
  Fuente: art. 40.1 LGT («sin perjuicio de lo previsto en el artículo 42.2.a) de esta Ley») y art. 42.2
  LGT («hasta el importe del valor de los bienes o derechos que se hubieran podido embargar o
  enajenar»).

* El art. 43.2 exige, para la reiteración, que se hayan presentado sin ingreso «la mitad o más de las
  autoliquidaciones que corresponderían»; se añade que el año tenga al menos una autoliquidación
  computable, porque sin ninguna el enunciado se cumpliría por vacío —cero es la mitad de cero— y no
  habría reiteración que reprochar.
  Caso: un ejercicio sin ninguna autoliquidación que corresponda no genera reiteración; con doce
  autoliquidaciones y seis sin ingreso, sí.
  Fuente: art. 43.2 LGT («cuando en un mismo año natural, de forma sucesiva o discontinua, se hayan
  presentado sin ingreso la mitad o más de las que corresponderían»).

Fricción:
* El art. 46.6 remite al «apartado 6 del artículo 35», que desde el Real Decreto-ley 20/2011 regula
  la asistencia mutua: la concurrencia de titulares en una misma obligación es el apartado 7, como
  advierte la llamada del propio texto consolidado («(*) Actual apartado 7»). Se modela la remisión
  al apartado 7.
  Caso: dos cotitulares de un inmueble con una liquidación girada solo a uno: la presunción de
  representación del art. 46.6 opera por el apartado 7 y no por el 6, que no habla de titulares.
  Fuente: art. 46.6 LGT con su llamada, y disposición final primera.uno.7 del Real Decreto-ley
  20/2011, de 30 de diciembre (BOE-A-2011-20638).

No formalizado:
* [LGT 41.5] no formalizado en parte: se formaliza la exigencia de acto administrativo con audiencia
  previa, la determinación del alcance y la declaración de fallido; el detalle del procedimiento y
  del contenido del acto remite a los arts. 174 a 176, y las medidas cautelares y las facultades de
  investigación a los arts. 81, 142 y 162.
* [LGT 42.4] no formalizado en parte: se formaliza que la responsabilidad se declara y exige con el acto
  del procedimiento del art. 175 notificado al responsable; el resto del procedimiento de recaudación
  remite a ese artículo.
* [LGT 43.1.d] no formalizado en parte: se formaliza la responsabilidad del adquirente, su límite en
  el valor del bien y la exclusión del tercero protegido; la relación de bienes afectos por ley al
  pago de la deuda tributaria remite al art. 79.
* [LGT 43.1.e] no formalizado en parte: se formaliza la responsabilidad del representante aduanero
  que actúa en nombre y por cuenta de su comitente y la exclusión de la deuda aduanera; la
  delimitación de esa deuda remite a la normativa aduanera (art. 36.1, párrafo segundo).
* [LGT 43.4] no formalizado en parte: se formaliza que la exigencia al subsidiario requiere los fallidos
  declarados y el acto notificado del procedimiento del art. 176; el resto de ese procedimiento es
  ajeno a este capítulo.
* [LGT 46.4] no formalizado en parte: se formaliza que el presentador telemático actúa con la
  representación necesaria y que la Administración puede requerir su acreditación en cualquier
  momento; el régimen de la colaboración social remite al art. 92.
* [LGT 48.2.d] no formalizado en parte: se formaliza el orden de los criterios (normativa del
  tributo, domicilio del representante del art. 47 y reglas del establecimiento permanente); la
  normativa reguladora de cada tributo se recibe como dato.
-/

namespace LeyEspanola.LGT.ObligadosYResponsables

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 44: la excepción de la incapacitación se refiere solo a «los menores incapacitados», que
  es lo que dice el texto (`true`, lectura adoptada), o a cualquier incapacitado, sea o no menor
  (`false`).
  Caso: un mayor de edad con la capacidad judicialmente complementada solo para contratar que ejerce
  por cuenta propia una actividad comercial permitida sin asistencia. Con `true` tiene capacidad de
  obrar en el orden tributario para esa actividad; con `false` la excepción le alcanza y no la tiene.
  Fuente: art. 44 LGT (BOE-A-2003-23186): «Se exceptúa el supuesto de los menores incapacitados
  cuando la extensión de la incapacitación afecte al ejercicio y defensa de los derechos e intereses
  de que se trate». -/
  excepcionCapacidadSoloMenores : Bool := true
  /-- Arts. 40.1 y 40.5: el límite del valor de la cuota de liquidación y de las percepciones opera
  una sola vez sobre el conjunto de deudas y sanciones (`true`, tope único por sucesor, lectura
  adoptada) o se aplica por separado a las deudas y a las sanciones (`false`).
  Caso: socio con cuota de liquidación de 60.000 € y percepciones de 0 €, con una deuda pendiente de
  100.000 € y sanciones de 20.000 €. Con `true` responde de 60.000 € en total; con `false`, de
  60.000 € por la deuda y de 20.000 € por la sanción (80.000 €).
  Fuente: art. 40.5 LGT, que declara las sanciones exigibles a los sucesores «en los términos
  establecidos en los apartados anteriores y, en su caso, hasta el límite del valor determinado
  conforme a lo dispuesto en el apartado 1 de este artículo»: remite a un valor único, el que fija el
  art. 40.1 —«hasta el límite del valor de la cuota de liquidación que les corresponda y demás
  percepciones patrimoniales recibidas por los mismos en los dos años anteriores a la fecha de
  disolución»—, que ya es el techo de lo recibido por el sucesor, y no a dos límites yuxtapuestos, uno
  para las deudas y otro para las sanciones, que permitirían superar ese valor. -/
  limiteArt40Unico : Bool := true
  /-- Art. 42.1.c con el art. 175.2: el certificado que limita la responsabilidad solo puede pedirse
  «previa la conformidad del titular actual»; pedirlo sin esa conformidad equivale a no haberlo
  solicitado, de modo que la responsabilidad alcanza también a las sanciones (`true`, lectura
  adoptada), o el certificado limita la responsabilidad aunque falte la conformidad (`false`).
  Caso: adquirente de una explotación que obtiene una certificación sin la conformidad del titular en
  la que no constan 30.000 € de sanciones y después se le exigen. Con `true` responde de ellos; con
  `false`, no.
  Fuente: art. 42.1.c LGT («Cuando no se haya solicitado dicho certificado, la responsabilidad
  alcanzará también a las sanciones impuestas o que puedan imponerse») y art. 175.2 LGT («tendrá
  derecho, previa la conformidad del titular actual, a solicitar de la Administración certificación
  detallada de las deudas, sanciones y responsabilidades tributarias derivadas de su ejercicio»). -/
  conformidadDelTitularNecesariaParaLimitar : Bool := true

/-! ## Clases de obligados tributarios (art. 35) -/

/-- [LGT 35.1] Clases de sujeto a las que la normativa puede imponer obligaciones tributarias:
personas físicas, personas jurídicas y entidades. -/
inductive Sujeto where
  | personaFisica
  | personaJuridica
  | entidad
  deriving Repr, DecidableEq

/-- [LGT 35.2] [LGT 35.3] [LGT 35.4] [LGT 35.5] [LGT 35.6] Clases de obligado tributario: las once
letras del apartado 2 y las cuatro clases de los apartados 3 a 6. -/
inductive ClaseObligado where
  /-- [LGT 35.2.a] -/
  | contribuyente
  /-- [LGT 35.2.b] -/
  | sustituto
  /-- [LGT 35.2.c] -/
  | pagosFraccionados
  /-- [LGT 35.2.d] -/
  | retenedor
  /-- [LGT 35.2.e] -/
  | ingresoACuenta
  /-- [LGT 35.2.f] -/
  | repercutir
  /-- [LGT 35.2.g] -/
  | soportarRepercusion
  /-- [LGT 35.2.h] -/
  | soportarRetencion
  /-- [LGT 35.2.i] -/
  | soportarIngresoACuenta
  /-- [LGT 35.2.j] -/
  | sucesor
  /-- [LGT 35.2.k] -/
  | beneficiarioDeExencionDevolucionOBonificacion
  /-- [LGT 35.3] Obligado por obligaciones tributarias formales. -/
  | obligacionFormal
  /-- [LGT 35.4] Entidad sin personalidad jurídica. -/
  | entidadSinPersonalidad
  /-- [LGT 35.5] Responsable del art. 41. -/
  | responsable
  /-- [LGT 35.6] Sujeto de la normativa sobre asistencia mutua. -/
  | asistenciaMutua
  deriving Repr, DecidableEq

/-- [LGT 35.2] El catálogo del apartado 2, en el orden de sus letras a) a k). -/
def catalogo352 : List ClaseObligado :=
  [.contribuyente, .sustituto, .pagosFraccionados, .retenedor, .ingresoACuenta, .repercutir,
   .soportarRepercusion, .soportarRetencion, .soportarIngresoACuenta, .sucesor,
   .beneficiarioDeExencionDevolucionOBonificacion]

theorem catalogo352_longitud : catalogo352.length = 11 := by decide

/-- [LGT 35.1] Un obligado tributario: la clase que le corresponde y la nota de que la normativa le
impone el cumplimiento de obligaciones tributarias. -/
structure Obligado where
  /-- [LGT 35.1] Persona física, persona jurídica o entidad. -/
  sujeto : Sujeto := .personaFisica
  /-- Clase de obligado tributario. -/
  clase : ClaseObligado := .contribuyente
  /-- [LGT 35.1] La normativa tributaria le impone el cumplimiento de obligaciones tributarias. -/
  laNormativaLeImponeObligaciones : Bool := true
  /-- [LGT 35.4] Unidad económica o patrimonio separado susceptible de imposición. -/
  unidadEconomicaOPatrimonioSeparado : Bool := false
  /-- [LGT 35.4] La ley en que se establece así lo dispone. -/
  laLeyLoEstablece : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 35.1] Es obligado tributario la persona física o jurídica o la entidad a la que la normativa
tributaria impone el cumplimiento de obligaciones tributarias. -/
def Obligado.EsObligadoTributario (o : Obligado) : Prop := o.laNormativaLeImponeObligaciones = true

instance (o : Obligado) : Decidable o.EsObligadoTributario :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 35.1] Sin norma que imponga la obligación no hay obligado tributario, sea cual sea la clase
que se le atribuya. -/
theorem sin_norma_no_hay_obligado (o : Obligado) (h : o.laNormativaLeImponeObligaciones = false) :
    ¬ o.EsObligadoTributario := by
  simp [Obligado.EsObligadoTributario, h]

/-- [LGT 35.1] [LGT 35.2.d] Un retenedor al que la normativa impone la obligación es obligado
tributario. -/
example : Obligado.EsObligadoTributario { clase := .retenedor } := by decide
/-- [LGT 35.1] Una sociedad a la que ninguna norma tributaria impone obligaciones no es obligado
tributario. -/
example : ¬ Obligado.EsObligadoTributario
    { sujeto := .personaJuridica, laNormativaLeImponeObligaciones := false } := by decide

/-- [LGT 35.3] La clase de los obligados por obligaciones formales es obligado tributario, pero no
pertenece al catálogo del apartado 2. -/
theorem obligacion_formal_fuera_del_catalogo : .obligacionFormal ∉ catalogo352 := by decide

/-- [LGT 35.5] El responsable es obligado tributario (apartado 5) pero no figura en el catálogo del
apartado 2: por eso el art. 41.1 considera deudores principales solo a los de ese apartado. -/
theorem responsable_fuera_del_catalogo : .responsable ∉ catalogo352 := by decide

/-- [LGT 35.6] La clase de la asistencia mutua tampoco está en el catálogo del apartado 2. -/
theorem asistencia_mutua_fuera_del_catalogo : .asistenciaMutua ∉ catalogo352 := by decide

/-- [LGT 35.4] Herencias yacentes, comunidades de bienes y demás entidades carentes de personalidad
jurídica que constituyan una unidad económica o un patrimonio separado susceptible de imposición. -/
structure EntidadSinPersonalidad where
  esHerenciaYacente : Bool := false
  esComunidadDeBienes : Bool := false
  /-- Otra entidad carente de personalidad jurídica. -/
  otraEntidad : Bool := false
  /-- Constituye una unidad económica o un patrimonio separado susceptible de imposición. -/
  unidadEconomicaOPatrimonioSeparado : Bool := false
  /-- La ley en que se establece así lo dispone («en las leyes en que así se establezca»). -/
  laLeyLoEstablece : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 35.4] Tienen la consideración de obligados tributarios, en las leyes en que así se
establezca, las herencias yacentes, comunidades de bienes y demás entidades carentes de personalidad
jurídica que constituyan una unidad económica o un patrimonio separado susceptible de imposición. -/
def EntidadSinPersonalidad.EsObligadoTributario (e : EntidadSinPersonalidad) : Prop :=
  (e.esHerenciaYacente = true ∨ e.esComunidadDeBienes = true ∨ e.otraEntidad = true) ∧
    e.unidadEconomicaOPatrimonioSeparado = true ∧ e.laLeyLoEstablece = true

instance (e : EntidadSinPersonalidad) : Decidable e.EsObligadoTributario :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LGT 35.4] Una comunidad de bienes que es patrimonio separado susceptible de imposición y está
prevista en la ley es obligado tributario. -/
example : EntidadSinPersonalidad.EsObligadoTributario
    { esComunidadDeBienes := true, unidadEconomicaOPatrimonioSeparado := true,
      laLeyLoEstablece := true } := by decide
/-- [LGT 35.4] Una comunidad de bienes sin ley que la establezca no lo es. -/
example : ¬ EntidadSinPersonalidad.EsObligadoTributario
    { esComunidadDeBienes := true, unidadEconomicaOPatrimonioSeparado := true } := by decide
/-- [LGT 35.4] Una agrupación sin unidad económica ni patrimonio separado no lo es, aunque la ley la
mencione. -/
example : ¬ EntidadSinPersonalidad.EsObligadoTributario
    { esHerenciaYacente := true, laLeyLoEstablece := true } := by decide

/-- [LGT 35.7] Concurrencia de varios obligados tributarios en un mismo presupuesto de una
obligación. -/
structure Concurrencia where
  /-- Número de obligados que concurren. -/
  numeroDeObligados : Nat := 1
  /-- Concurren en el mismo presupuesto de la obligación. -/
  enElMismoPresupuesto : Bool := false
  /-- Por ley se dispone expresamente otra cosa. -/
  laLeyDisponeOtraCosa : Bool := false
  /-- La ley establece otro supuesto de solidaridad (párrafo segundo). -/
  laLeyEstableceSolidaridad : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 35.7] La concurrencia de varios obligados tributarios en un mismo presupuesto de una
obligación determina que queden solidariamente obligados frente a la Administración tributaria al
cumplimiento de todas las prestaciones, salvo que por ley se disponga expresamente otra cosa. -/
def Concurrencia.SolidaridadPorConcurrencia (c : Concurrencia) : Prop :=
  1 < c.numeroDeObligados ∧ c.enElMismoPresupuesto = true ∧ c.laLeyDisponeOtraCosa = false

/-- [LGT 35.7] Las leyes podrán establecer otros supuestos de solidaridad distintos del previsto en
el párrafo anterior. -/
def Concurrencia.SolidaridadEstablecidaPorLey (c : Concurrencia) : Prop :=
  c.laLeyEstableceSolidaridad = true

/-- [LGT 35.7] Queda solidariamente obligado quien incurre en la concurrencia del párrafo primero o
en cualquiera de los supuestos que la ley establezca. -/
def Concurrencia.SolidariamenteObligado (c : Concurrencia) : Prop :=
  c.SolidaridadPorConcurrencia ∨ c.SolidaridadEstablecidaPorLey

instance (c : Concurrencia) : Decidable c.SolidaridadPorConcurrencia :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

instance (c : Concurrencia) : Decidable c.SolidaridadEstablecidaPorLey :=
  inferInstanceAs (Decidable (_ = true))

instance (c : Concurrencia) : Decidable c.SolidariamenteObligado :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 35.7] Dos titulares de un mismo inmueble que concurren en el mismo presupuesto quedan
solidariamente obligados. -/
example : Concurrencia.SolidariamenteObligado
    { numeroDeObligados := 2, enElMismoPresupuesto := true } := by decide
/-- [LGT 35.7] La misma concurrencia con una ley que dispone otra cosa no genera solidaridad. -/
example : ¬ Concurrencia.SolidariamenteObligado
    { numeroDeObligados := 2, enElMismoPresupuesto := true, laLeyDisponeOtraCosa := true } := by
  decide

/-- [LGT 35.7] Un solo obligado no puede estar solidariamente obligado por concurrencia: la
solidaridad supone pluralidad de deudores. -/
theorem un_solo_obligado_no_concurre (c : Concurrencia) (h : c.numeroDeObligados ≤ 1) :
    ¬ c.SolidaridadPorConcurrencia := by
  intro hc
  exact Nat.not_lt_of_ge h hc.1

/-- [LGT 35.7] La ley puede establecer solidaridad sin concurrencia en un mismo presupuesto. -/
theorem la_ley_puede_establecer_otros_supuestos (c : Concurrencia)
    (h : c.laLeyEstableceSolidaridad = true) : c.SolidariamenteObligado :=
  Or.inr h

/-- [LGT 35.7] Si la ley dispone expresamente otra cosa, la concurrencia no genera solidaridad,
aunque el párrafo segundo permita a la ley crear otros supuestos. -/
theorem ley_expresa_excluye_la_solidaridad_por_concurrencia (c : Concurrencia)
    (h : c.laLeyDisponeOtraCosa = true) : ¬ c.SolidaridadPorConcurrencia := by
  intro hc
  exact Bool.noConfusion (hc.2.2.symm.trans h)

/-- [LGT 35.7] Liquidación practicada cuando la Administración solo conoce la identidad de un
titular. -/
structure LiquidacionAUnTitular where
  /-- La Administración solo conoce la identidad de un titular. -/
  soloConoceAUnTitular : Bool := true
  /-- El titular solicita la división. -/
  solicitaDivision : Bool := false
  /-- Facilita los datos personales de los restantes obligados al pago. -/
  facilitaDatosPersonales : Bool := false
  /-- Facilita el domicilio de los restantes obligados al pago. -/
  facilitaDomicilio : Bool := false
  /-- Facilita la proporción en que cada uno participa en el dominio o derecho transmitido. -/
  facilitaProporcion : Bool := false
  /-- Porcentaje que corresponde al titular que pide la división. -/
  porcentajeDelSolicitante : PuntosBasicos := 10000
  /-- Importe de la liquidación. -/
  liquidacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 35.7] Para que proceda la división es indispensable que el solicitante facilite los datos
personales y el domicilio de los restantes obligados al pago, así como la proporción en que cada uno
participa en el dominio o derecho transmitido. -/
def LiquidacionAUnTitular.divisionProcede (l : LiquidacionAUnTitular) : Bool :=
  l.solicitaDivision && l.facilitaDatosPersonales && l.facilitaDomicilio && l.facilitaProporcion

/-- [LGT 35.7] Versión proposicional de `divisionProcede`. -/
def LiquidacionAUnTitular.DivisionProcede (l : LiquidacionAUnTitular) : Prop :=
  l.divisionProcede = true

instance (l : LiquidacionAUnTitular) : Decidable l.DivisionProcede :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 35.7] Importe que el titular conocido viene obligado a satisfacer: la liquidación íntegra si
no solicita la división o no la obtiene por faltarle los datos, y su parte si la división procede. -/
def LiquidacionAUnTitular.importeASatisfacer (l : LiquidacionAUnTitular) : Centimos :=
  if l.divisionProcede then aplicarPB l.liquidacion l.porcentajeDelSolicitante else l.liquidacion

/-- [LGT 35.7] Con todos los datos, la división procede y el titular solo satisface su parte: el 60 %
de una liquidación de 1.000 €. -/
example : (LiquidacionAUnTitular.mk true true true true true 6000 100000).importeASatisfacer =
    60000 := by decide
/-- [LGT 35.7] Sin la proporción en que participan los demás, la división no procede y el titular
satisface la liquidación íntegra, aunque haya pedido la división y aportado los datos y el
domicilio. -/
example : (LiquidacionAUnTitular.mk true true true true false 6000 100000).importeASatisfacer =
    100000 := by decide

/-- [LGT 35.7] Si falta cualquiera de los datos indispensables, el titular conocido responde de toda
la liquidación. -/
theorem sin_datos_no_hay_division (l : LiquidacionAUnTitular) (h : l.facilitaProporcion = false) :
    l.importeASatisfacer = l.liquidacion := by
  have hd : l.divisionProcede = false := by simp [LiquidacionAUnTitular.divisionProcede, h]
  simp [LiquidacionAUnTitular.importeASatisfacer, hd]

/-- [LGT 35.7] La división reparte la liquidación en proporción a la participación y no aumenta lo
exigido. -/
theorem la_division_reparte (l : LiquidacionAUnTitular) (h : l.divisionProcede = true) :
    l.importeASatisfacer = aplicarPB l.liquidacion l.porcentajeDelSolicitante := by
  simp only [LiquidacionAUnTitular.importeASatisfacer, h, ite_true]

/-- [LGT 35.7] Ninguna división hace pagar al titular más de la liquidación girada. -/
theorem la_division_no_aumenta_lo_exigido (l : LiquidacionAUnTitular)
    (h : l.porcentajeDelSolicitante ≤ 10000) : l.importeASatisfacer ≤ l.liquidacion := by
  unfold LiquidacionAUnTitular.importeASatisfacer
  by_cases hd : l.divisionProcede = true
  · rw [ite_eq_left hd]
    exact aplicarPB_le_self _ _ h
  · rw [ite_eq_right hd]
    exact Nat.le_refl _

/-! ## Sujetos pasivos (art. 36) -/

/-- [LGT 36.1] [LGT 36.2] [LGT 36.3] Elementos del sujeto pasivo de una obligación tributaria. -/
structure SujetoPasivo where
  /-- La ley le atribuye la condición de sujeto pasivo («según la ley»). -/
  laLeyLoDeclaraSujetoPasivo : Bool := true
  /-- [LGT 36.2] Realiza el hecho imponible. -/
  realizaElHechoImponible : Bool := false
  /-- [LGT 36.3] Por imposición de la ley y en lugar del contribuyente, está obligado a cumplir la
  obligación tributaria principal. -/
  enLugarDelContribuyentePorImposicionDeLaLey : Bool := false
  /-- [LGT 36.1] Debe repercutir la cuota tributaria a otros obligados. -/
  repercuteLaCuota : Bool := false
  /-- [LGT 36.1] La ley de cada tributo dispone que pierda la condición de sujeto pasivo. -/
  laLeyDelTributoDisponeQueLaPierde : Bool := false
  /-- [LGT 36.1] En el ámbito aduanero, es obligado al pago de la deuda aduanera. -/
  obligadoAlPagoDeLaDeudaAduanera : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 36.2] Es contribuyente el sujeto pasivo que realiza el hecho imponible. -/
def SujetoPasivo.EsContribuyente (s : SujetoPasivo) : Prop := s.realizaElHechoImponible = true

/-- [LGT 36.3] Es sustituto el sujeto pasivo que, por imposición de la ley y en lugar del
contribuyente, está obligado a cumplir la obligación tributaria principal. -/
def SujetoPasivo.EsSustituto (s : SujetoPasivo) : Prop :=
  s.enLugarDelContribuyentePorImposicionDeLaLey = true

/-- [LGT 36.1] Es sujeto pasivo el obligado tributario que, según la ley, debe cumplir la obligación
tributaria principal y las obligaciones formales inherentes, sea como contribuyente o como sustituto;
en el ámbito aduanero lo es además el obligado al pago de la deuda aduanera. -/
def SujetoPasivo.EsSujetoPasivo (s : SujetoPasivo) : Prop :=
  s.laLeyLoDeclaraSujetoPasivo = true ∧
    (s.EsContribuyente ∨ s.EsSustituto ∨ s.obligadoAlPagoDeLaDeudaAduanera = true)

instance (s : SujetoPasivo) : Decidable s.EsContribuyente :=
  inferInstanceAs (Decidable (_ = true))

instance (s : SujetoPasivo) : Decidable s.EsSustituto :=
  inferInstanceAs (Decidable (_ = true))

instance (s : SujetoPasivo) : Decidable s.EsSujetoPasivo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 36.2] El contribuyente del impuesto sobre la renta es sujeto pasivo. -/
example : SujetoPasivo.EsSujetoPasivo { realizaElHechoImponible := true } := by decide
/-- [LGT 36.3] El sustituto que actúa en lugar del contribuyente es sujeto pasivo. -/
example : SujetoPasivo.EsSujetoPasivo
    { enLugarDelContribuyentePorImposicionDeLaLey := true } := by decide
/-- [LGT 36.1] El obligado aduanero al pago de la deuda aduanera es sujeto pasivo. -/
example : SujetoPasivo.EsSujetoPasivo
    { obligadoAlPagoDeLaDeudaAduanera := true } := by decide
/-- [LGT 36.1] Quien no realiza el hecho imponible, no actúa en lugar del contribuyente y no es
obligado aduanero no es sujeto pasivo, aunque la ley lo declare sujeto pasivo. -/
example : ¬ SujetoPasivo.EsSujetoPasivo {} := by decide

/-- [LGT 36.1] Sin obligación principal que cumplir no hay sujeto pasivo: el art. 36.1 no atribuye la
condición por la naturaleza del sujeto, sino por la obligación que la ley le impone. -/
theorem sin_obligacion_principal_no_hay_sujeto_pasivo (s : SujetoPasivo)
    (h1 : s.realizaElHechoImponible = false)
    (h2 : s.enLugarDelContribuyentePorImposicionDeLaLey = false)
    (h3 : s.obligadoAlPagoDeLaDeudaAduanera = false) : ¬ s.EsSujetoPasivo := by
  intro hs
  obtain ⟨-, h | h | h⟩ := hs
  · simp [SujetoPasivo.EsContribuyente, h1] at h
  · simp [SujetoPasivo.EsSustituto, h2] at h
  · simp [h3] at h

/-- [LGT 36.1] El sujeto pasivo conserva su condición aunque deba repercutir la cuota a otros
obligados, salvo que la ley de cada tributo disponga que la pierde. -/
def SujetoPasivo.conservaLaCondicionAlRepercutir (s : SujetoPasivo) : Bool :=
  !s.repercuteLaCuota || !s.laLeyDelTributoDisponeQueLaPierde

/-- [LGT 36.1] Repercutir no priva de la condición de sujeto pasivo: solo lo hace una ley del tributo
que lo disponga. -/
theorem la_repercusion_no_priva_de_la_condicion (s : SujetoPasivo)
    (h : s.repercuteLaCuota = true) (hl : s.laLeyDelTributoDisponeQueLaPierde = false) :
    s.conservaLaCondicionAlRepercutir = true := by
  simp [SujetoPasivo.conservaLaCondicionAlRepercutir, h, hl]

/-- [LGT 36.1] La única excepción a la conservación de la condición es la ley del tributo. -/
theorem solo_la_ley_del_tributo_priva_de_la_condicion (s : SujetoPasivo)
    (h : s.conservaLaCondicionAlRepercutir = false) :
    s.repercuteLaCuota = true ∧ s.laLeyDelTributoDisponeQueLaPierde = true := by
  cases hr : s.repercuteLaCuota <;> cases hl : s.laLeyDelTributoDisponeQueLaPierde <;>
    simp_all [SujetoPasivo.conservaLaCondicionAlRepercutir]

/-- [LGT 36.3] El sustituto puede exigir del contribuyente el importe de las obligaciones tributarias
satisfechas, salvo que la ley señale otra cosa. -/
structure ResarcimientoDelSustituto where
  /-- Es sustituto del contribuyente. -/
  esSustituto : Bool := false
  /-- Importe de las obligaciones tributarias satisfechas. -/
  importesSatisfechos : Centimos := 0
  /-- La ley señala otra cosa. -/
  laLeySenalaOtraCosa : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 36.3] El derecho de resarcimiento del sustituto frente al contribuyente. -/
def ResarcimientoDelSustituto.PuedeExigir (r : ResarcimientoDelSustituto) : Prop :=
  r.esSustituto = true ∧ r.laLeySenalaOtraCosa = false

instance (r : ResarcimientoDelSustituto) : Decidable r.PuedeExigir :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 36.3] Importe que el sustituto puede exigir del contribuyente: lo satisfecho, salvo que la
ley señale otra cosa, en cuyo caso nada. -/
def ResarcimientoDelSustituto.importeAResarcir (r : ResarcimientoDelSustituto) : Centimos :=
  if r.laLeySenalaOtraCosa then 0 else r.importesSatisfechos

/-- [LGT 36.3] Un sustituto que satisface 1.500 € y al que la ley no priva del resarcimiento puede
exigirlos del contribuyente. -/
example : (ResarcimientoDelSustituto.mk true 150000 false).importeAResarcir = 150000 := by decide
/-- [LGT 36.3] Si la ley señala otra cosa, no puede exigir nada. -/
example : (ResarcimientoDelSustituto.mk true 150000 true).importeAResarcir = 0 := by decide
/-- [LGT 36.3] Quien no es sustituto no tiene el derecho del art. 36.3, aunque haya pagado. -/
example : ¬ (ResarcimientoDelSustituto.mk false 150000 false).PuedeExigir := by decide

/-- [LGT 36.3] Salvo que la ley señale otra cosa, el sustituto recupera íntegramente lo satisfecho. -/
theorem sin_ley_en_contra_el_sustituto_recupera_todo (r : ResarcimientoDelSustituto)
    (h : r.laLeySenalaOtraCosa = false) : r.importeAResarcir = r.importesSatisfechos := by
  simp [ResarcimientoDelSustituto.importeAResarcir, h]

/-- [LGT 36.3] El resarcimiento exige ser sustituto; haber pagado no basta. -/
theorem sin_ser_sustituto_no_hay_resarcimiento (r : ResarcimientoDelSustituto)
    (h : r.esSustituto = false) : ¬ r.PuedeExigir := by
  intro hr
  simp [ResarcimientoDelSustituto.PuedeExigir, h] at hr

/-! ## Obligados a realizar pagos a cuenta (art. 37) -/

/-- [LGT 37.1] Es obligado a realizar pagos fraccionados el contribuyente a quien la ley de cada
tributo impone la obligación de ingresar cantidades a cuenta de la obligación tributaria principal con
anterioridad a que ésta resulte exigible. -/
structure PagoFraccionado where
  /-- Es contribuyente. -/
  esContribuyente : Bool := false
  /-- La ley de cada tributo le impone ingresar cantidades a cuenta. -/
  laLeyLeImponeIngresarACuenta : Bool := false
  /-- Ingresa con anterioridad a que la obligación principal resulte exigible. -/
  ingresaAntesDeQueSeaExigible : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 37.1] Es obligado a realizar pagos fraccionados quien es contribuyente, la ley le impone el
ingreso a cuenta y lo hace antes de que la obligación principal sea exigible. -/
def PagoFraccionado.EsObligado (p : PagoFraccionado) : Prop :=
  p.esContribuyente = true ∧ p.laLeyLeImponeIngresarACuenta = true ∧
    p.ingresaAntesDeQueSeaExigible = true

instance (p : PagoFraccionado) : Decidable p.EsObligado :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LGT 37.1] El contribuyente que ingresa a cuenta antes del devengo es obligado a pagos
fraccionados. -/
example : PagoFraccionado.EsObligado
    { esContribuyente := true, laLeyLeImponeIngresarACuenta := true,
      ingresaAntesDeQueSeaExigible := true } := by decide
/-- [LGT 37.1] Quien ingresa cuando la obligación principal ya es exigible no es obligado a pagos
fraccionados: sería un pago de la deuda, no un pago a cuenta. -/
example : ¬ PagoFraccionado.EsObligado
    { esContribuyente := true, laLeyLeImponeIngresarACuenta := true } := by decide
/-- [LGT 37.1] El sustituto no puede ser obligado a pagos fraccionados: la norma reserva esa
obligación al contribuyente. -/
example : ¬ PagoFraccionado.EsObligado
    { laLeyLeImponeIngresarACuenta := true, ingresaAntesDeQueSeaExigible := true } := by decide

/-- [LGT 37.1] Los pagos fraccionados los hace el contribuyente: quien no lo es no queda obligado por
esta vía. -/
theorem los_pagos_fraccionados_son_del_contribuyente (p : PagoFraccionado)
    (h : p.esContribuyente = false) : ¬ p.EsObligado := by
  intro hp
  simp [PagoFraccionado.EsObligado, h] at hp

/-- [LGT 37.2] Es retenedor la persona o entidad a quien la ley de cada tributo impone la obligación de
detraer e ingresar en la Administración tributaria, con ocasión de los pagos que deba realizar a otros
obligados tributarios, una parte de su importe a cuenta del tributo que corresponda a éstos. -/
structure Retenedor where
  /-- La ley de cada tributo le impone detraer e ingresar. -/
  laLeyLeImponeDetraerEIngresar : Bool := false
  /-- Realiza pagos a otros obligados tributarios. -/
  realizaPagosAOtrosObligados : Bool := false
  /-- Porcentaje del importe del pago que debe detraer. -/
  porcentajeADetraer : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LGT 37.2] Es retenedor quien, por imposición de la ley de cada tributo, detrae e ingresa parte de
los pagos que realiza a otros obligados tributarios. -/
def Retenedor.EsRetenedor (r : Retenedor) : Prop :=
  r.laLeyLeImponeDetraerEIngresar = true ∧ r.realizaPagosAOtrosObligados = true

instance (r : Retenedor) : Decidable r.EsRetenedor :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 37.2] Importe que el retenedor detrae del pago: una parte del importe, a cuenta del tributo
que corresponda al perceptor. -/
def Retenedor.importeADetraer (r : Retenedor) (base : Centimos) : Centimos :=
  aplicarPB base r.porcentajeADetraer

/-- [LGT 37.2] Un retenedor del 15 % sobre un pago de 2.000 € detrae 300 €. -/
example : (Retenedor.mk true true 1500).importeADetraer 200000 = 30000 := by decide
/-- [LGT 37.2] Quien no hace pagos a otros obligados no es retenedor: no hay nada que detraer. -/
example : ¬ (Retenedor.mk true false 1500).EsRetenedor := by decide

/-- [LGT 37.2] La detracción es una parte del importe del pago y no puede agotarlo si el porcentaje no
llega al 100 %. -/
theorem la_detraccion_es_una_parte (r : Retenedor) (base : Centimos)
    (h : r.porcentajeADetraer ≤ 10000) : r.importeADetraer base ≤ base :=
  aplicarPB_le_self base r.porcentajeADetraer h

/-- [LGT 37.2] Sin pagos a otros obligados tributarios no hay retención: el hecho de la detracción es
el pago. -/
theorem sin_pagos_a_otros_no_hay_retencion (r : Retenedor)
    (h : r.realizaPagosAOtrosObligados = false) : ¬ r.EsRetenedor := by
  intro hr
  simp [Retenedor.EsRetenedor, h] at hr

/-- [LGT 37.3] Es obligado a practicar ingresos a cuenta la persona o entidad que satisface rentas en
especie o dinerarias y a quien la ley impone la obligación de realizar ingresos a cuenta de cualquier
tributo. -/
structure IngresoACuenta where
  /-- Satisface rentas en especie o dinerarias. -/
  satisfaceRentasEnEspecieODinerarias : Bool := false
  /-- La ley le impone realizar ingresos a cuenta. -/
  laLeyLeImponeRealizarIngresosACuenta : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 37.3] Es obligado a practicar ingresos a cuenta quien satisface rentas y la ley le impone el
ingreso a cuenta de cualquier tributo. -/
def IngresoACuenta.EsObligado (i : IngresoACuenta) : Prop :=
  i.satisfaceRentasEnEspecieODinerarias = true ∧ i.laLeyLeImponeRealizarIngresosACuenta = true

instance (i : IngresoACuenta) : Decidable i.EsObligado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 37.3] Quien paga rentas en especie y tiene impuesto el ingreso a cuenta es obligado a
practicarlo. -/
example : IngresoACuenta.EsObligado
    { satisfaceRentasEnEspecieODinerarias := true,
      laLeyLeImponeRealizarIngresosACuenta := true } := by decide
/-- [LGT 37.3] Sin rentas satisfechas no hay ingreso a cuenta que practicar. -/
example : ¬ IngresoACuenta.EsObligado
    { laLeyLeImponeRealizarIngresosACuenta := true } := by decide

/-- [LGT 37.3] El ingreso a cuenta se practica con ocasión de rentas satisfechas: sin rentas no hay
obligado. -/
theorem sin_rentas_no_hay_ingreso_a_cuenta (i : IngresoACuenta)
    (h : i.satisfaceRentasEnEspecieODinerarias = false) : ¬ i.EsObligado := by
  intro hi
  simp [IngresoACuenta.EsObligado, h] at hi

/-! ## Obligaciones entre particulares resultantes del tributo (art. 38) -/

/-- [LGT 38.1] Es obligado a repercutir la persona o entidad que, conforme a la ley, debe repercutir la
cuota tributaria a otras personas o entidades y que, salvo que la ley disponga otra cosa, coincide con
aquel que realiza las operaciones gravadas. -/
structure ObligadoARepercutir where
  /-- Conforme a la ley, debe repercutir la cuota tributaria a otras personas o entidades. -/
  laLeyLeImponeRepercutir : Bool := false
  /-- Realiza las operaciones gravadas. -/
  realizaLasOperacionesGravadas : Bool := false
  /-- La ley dispone otra cosa. -/
  laLeyDisponeOtraCosa : Bool := false
  /-- Cuota repercutida. -/
  cuotaRepercutida : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 38.1] Es obligado a repercutir quien la ley designa, que coincide con el que realiza las
operaciones gravadas salvo que la ley disponga otra cosa. -/
def ObligadoARepercutir.EsObligado (o : ObligadoARepercutir) : Prop :=
  o.laLeyLeImponeRepercutir = true ∧
    (o.laLeyDisponeOtraCosa = false → o.realizaLasOperacionesGravadas = true)

instance (o : ObligadoARepercutir) : Decidable o.EsObligado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 38.1] El que realiza las operaciones gravadas y debe repercutir es obligado a repercutir. -/
example : ObligadoARepercutir.EsObligado
    { laLeyLeImponeRepercutir := true, realizaLasOperacionesGravadas := true } := by decide
/-- [LGT 38.1] Quien no realiza las operaciones gravadas solo es obligado a repercutir si la ley
dispone otra cosa. -/
example : ¬ ObligadoARepercutir.EsObligado { laLeyLeImponeRepercutir := true } := by decide
example : ObligadoARepercutir.EsObligado
    { laLeyLeImponeRepercutir := true, laLeyDisponeOtraCosa := true } := by decide

/-- [LGT 38.1] Cuando la ley no dispone otra cosa, el obligado a repercutir es el que realiza las
operaciones gravadas: si no las realiza, hace falta una ley que se lo imponga. -/
theorem repercutir_sin_realizar_las_operaciones_exige_ley (o : ObligadoARepercutir)
    (h : o.realizaLasOperacionesGravadas = false) (ho : o.EsObligado) :
    o.laLeyDisponeOtraCosa = true := by
  cases hd : o.laLeyDisponeOtraCosa
  · exact absurd (ho.2 hd) (by simp [h])
  · rfl

/-- [LGT 38.2] Es obligado a soportar la repercusión la persona o entidad a quien, según la ley, se deba
repercutir la cuota tributaria, y que, salvo que la ley disponga otra cosa, coincide con el destinatario
de las operaciones gravadas. El repercutido no está obligado al pago frente a la Administración
tributaria pero debe satisfacer al sujeto pasivo el importe de la cuota repercutida. -/
structure ObligadoASoportarLaRepercusion where
  /-- Según la ley, se le debe repercutir la cuota tributaria. -/
  laLeyLeImponeSoportarla : Bool := false
  /-- Es el destinatario de las operaciones gravadas. -/
  esDestinatarioDeLasOperacionesGravadas : Bool := false
  /-- La ley dispone otra cosa. -/
  laLeyDisponeOtraCosa : Bool := false
  /-- Cuota que se le repercute. -/
  cuotaRepercutida : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 38.2] Es obligado a soportar la repercusión quien la ley designa, que coincide con el
destinatario de las operaciones gravadas salvo que la ley disponga otra cosa. -/
def ObligadoASoportarLaRepercusion.EsObligado (o : ObligadoASoportarLaRepercusion) : Prop :=
  o.laLeyLeImponeSoportarla = true ∧
    (o.laLeyDisponeOtraCosa = false → o.esDestinatarioDeLasOperacionesGravadas = true)

instance (o : ObligadoASoportarLaRepercusion) : Decidable o.EsObligado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 38.2] Importe que el repercutido debe satisfacer al sujeto pasivo: la cuota repercutida. -/
def ObligadoASoportarLaRepercusion.importeFrenteAlSujetoPasivo
    (o : ObligadoASoportarLaRepercusion) : Centimos := o.cuotaRepercutida

/-- [LGT 38.2] Importe que el repercutido debe a la Administración tributaria: ninguno, porque el
repercutido no está obligado al pago frente a ella. -/
def ObligadoASoportarLaRepercusion.importeFrenteALaAdministracion
    (_ : ObligadoASoportarLaRepercusion) : Centimos := 0

/-- [LGT 38.2] El destinatario de la operación gravada es obligado a soportar una cuota de 2.100 € y no
debe nada a la Administración por esa repercusión. -/
example : (ObligadoASoportarLaRepercusion.mk true true false 210000).importeFrenteAlSujetoPasivo =
      210000 ∧
      (ObligadoASoportarLaRepercusion.mk true true false 210000).importeFrenteALaAdministracion = 0 :=
  by decide
/-- [LGT 38.2] Quien no es destinatario de las operaciones gravadas solo soporta la repercusión si la
ley dispone otra cosa. -/
example : ¬ (ObligadoASoportarLaRepercusion.mk true false false 0).EsObligado := by decide

/-- [LGT 38.2] El repercutido paga la cuota al sujeto pasivo y no a la Administración: su deuda es la
de la obligación entre particulares, no la obligación tributaria principal. -/
theorem el_repercutido_no_debe_nada_a_la_administracion (o : ObligadoASoportarLaRepercusion)
    (h : o.cuotaRepercutida = 210000) :
    o.importeFrenteAlSujetoPasivo = 210000 ∧ o.importeFrenteALaAdministracion = 0 := by
  simp [ObligadoASoportarLaRepercusion.importeFrenteAlSujetoPasivo,
    ObligadoASoportarLaRepercusion.importeFrenteALaAdministracion, h]

/-- [LGT 38.3] Es obligado a soportar la retención la persona o entidad perceptora de las cantidades
sobre las que, según la ley, el retenedor deba practicar retenciones tributarias. -/
structure ObligadoASoportarLaRetencion where
  /-- Es perceptor de las cantidades. -/
  esPerceptor : Bool := false
  /-- El retenedor debe practicar la retención sobre esas cantidades. -/
  elRetenedorDebePracticarla : Bool := false
  /-- Cantidad percibida. -/
  cantidadPercibida : Centimos := 0
  /-- Retención practicada. -/
  retencionPracticada : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 38.3] Es obligado a soportar la retención el perceptor de las cantidades sobre las que el
retenedor debe practicarla. -/
def ObligadoASoportarLaRetencion.EsObligado (o : ObligadoASoportarLaRetencion) : Prop :=
  o.esPerceptor = true ∧ o.elRetenedorDebePracticarla = true

instance (o : ObligadoASoportarLaRetencion) : Decidable o.EsObligado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 38.3] Importe que el perceptor recibe una vez soportada la retención. -/
def ObligadoASoportarLaRetencion.importeNeto (o : ObligadoASoportarLaRetencion) : Centimos :=
  restarSinNegativo o.cantidadPercibida o.retencionPracticada

/-- [LGT 38.3] Un perceptor de 2.000 € con una retención de 300 € soporta la retención y cobra
1.700 €. -/
example : (ObligadoASoportarLaRetencion.mk true true 200000 30000).importeNeto = 170000 := by decide
/-- [LGT 38.3] Quien no percibe las cantidades no soporta retención alguna. -/
example : ¬ (ObligadoASoportarLaRetencion.mk false true 0 0).EsObligado := by decide

/-- [LGT 38.3] La retención la soporta el perceptor, cuyo neto es la cantidad menos la retención. -/
theorem el_perceptor_soporta_la_retencion (o : ObligadoASoportarLaRetencion)
    (h : o.cantidadPercibida = 200000) (hr : o.retencionPracticada = 30000) :
    o.importeNeto = 170000 := by
  simp [ObligadoASoportarLaRetencion.importeNeto, restarSinNegativo, h, hr]

/-- [LGT 38.4] La ley podrá imponer a las personas o entidades la obligación de soportar los ingresos a
cuenta de cualquier tributo practicados con ocasión de las rentas en especie o dinerarias que perciban
y, en su caso, la repercusión de su importe por el pagador de dichas rentas. -/
structure SoporteDeIngresosACuenta where
  /-- La ley le impone soportar los ingresos a cuenta. -/
  laLeyLeImponeSoportarlos : Bool := false
  /-- La ley impone al pagador la repercusión de su importe. -/
  laLeyImponeLaRepercusionPorElPagador : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 38.4] Deber de soportar los ingresos a cuenta, impuesto por ley. -/
def SoporteDeIngresosACuenta.DebeSoportarlos (s : SoporteDeIngresosACuenta) : Prop :=
  s.laLeyLeImponeSoportarlos = true

instance (s : SoporteDeIngresosACuenta) : Decidable s.DebeSoportarlos :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 38.4] Deber de soportar la repercusión del ingreso a cuenta por el pagador, impuesto por
ley. -/
def SoporteDeIngresosACuenta.DebeSoportarLaRepercusion (s : SoporteDeIngresosACuenta) : Prop :=
  s.laLeyImponeLaRepercusionPorElPagador = true

instance (s : SoporteDeIngresosACuenta) : Decidable s.DebeSoportarLaRepercusion :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 38.4] El perceptor de rentas en especie al que la ley impone soportar el ingreso a cuenta lo
soporta. -/
example : SoporteDeIngresosACuenta.DebeSoportarlos { laLeyLeImponeSoportarlos := true } := by decide
/-- [LGT 38.4] Sin ley que lo imponga, no hay deber de soportar el ingreso a cuenta. -/
example : ¬ SoporteDeIngresosACuenta.DebeSoportarlos {} := by decide
/-- [LGT 38.4] Soportar el ingreso a cuenta no supone soportar su repercusión por el pagador: son dos
deberes que la ley puede imponer por separado. -/
example : SoporteDeIngresosACuenta.DebeSoportarlos { laLeyLeImponeSoportarlos := true } ∧
    ¬ SoporteDeIngresosACuenta.DebeSoportarLaRepercusion
      { laLeyLeImponeSoportarlos := true } := by decide

/-- [LGT 38.4] Los deberes de soportar el ingreso a cuenta y su repercusión solo existen si una ley los
impone. -/
theorem sin_ley_no_hay_deber_de_soportar (s : SoporteDeIngresosACuenta)
    (h : s.laLeyLeImponeSoportarlos = false) : ¬ s.DebeSoportarlos := by
  simp [SoporteDeIngresosACuenta.DebeSoportarlos, h]

/-! ## Sucesores de personas físicas (art. 39) -/

/-- [LGT 39.1] Clase de sucesor mortis causa a la que se transmiten las obligaciones tributarias
pendientes del causante. -/
inductive ClaseSucesorPf where
  /-- Heredero. -/
  | heredero
  /-- Legatario cuando la herencia se distribuye a través de legados. -/
  | legatarioEnDistribucionPorLegados
  /-- Legatario de parte alícuota. -/
  | legatarioDeParteAlícuota
  deriving Repr, DecidableEq

/-- [LGT 39.1] [LGT 39.2] Sucesión de una persona física a la muerte del obligado tributario. -/
structure SucesionPf where
  clase : ClaseSucesorPf := .heredero
  /-- Deuda tributaria pendiente del causante. -/
  deudaPendiente : Centimos := 0
  /-- Sanción pendiente del causante. -/
  sancionPendiente : Centimos := 0
  /-- Obligación del responsable pendiente del causante. -/
  obligacionDeResponsablePendiente : Centimos := 0
  /-- El acuerdo de derivación de responsabilidad se notificó antes del fallecimiento. -/
  acuerdoDeDerivacionNotificadoAntesDelFallecimiento : Bool := false
  /-- A la fecha de la muerte la deuda tributaria estaba liquidada. -/
  deudaLiquidadaAlFallecer : Bool := false
  /-- La herencia se ha adquirido conforme a la legislación civil (aceptación, derecho a deliberar,
  beneficio de inventario), a la que el precepto se remite: no altera la transmisión de las
  obligaciones. -/
  adquisicionConformeALaLegislacionCivil : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 39.1] Las obligaciones tributarias pendientes se transmiten a los herederos y, en las mismas
condiciones, a los legatarios cuando la herencia se distribuye a través de legados y en los supuestos
en que se instituyan legatarios de parte alícuota. -/
def ClaseSucesorPf.Transmite (_ : ClaseSucesorPf) : Prop := True

instance (c : ClaseSucesorPf) : Decidable c.Transmite := inferInstanceAs (Decidable True)

/-- [LGT 39.1] Deuda tributaria que se transmite al sucesor: la pendiente del causante. -/
def SucesionPf.deudaTransmitida (s : SucesionPf) : Centimos := s.deudaPendiente

/-- [LGT 39.1] En ningún caso se transmiten las sanciones. -/
def SucesionPf.sancionTransmitida (_ : SucesionPf) : Centimos := 0

/-- [LGT 39.1] Tampoco se transmite la obligación del responsable salvo que el acuerdo de derivación de
responsabilidad se hubiera notificado antes del fallecimiento. -/
def SucesionPf.obligacionDeResponsableTransmitida (s : SucesionPf) : Centimos :=
  if s.acuerdoDeDerivacionNotificadoAntesDelFallecimiento then
    s.obligacionDeResponsablePendiente
  else 0

/-- [LGT 39.1] Total que recibe el sucesor: la deuda pendiente y, si procede, la obligación del
responsable; nunca la sanción. -/
def SucesionPf.totalTransmitido (s : SucesionPf) : Centimos :=
  s.deudaTransmitida + s.obligacionDeResponsableTransmitida

/-- [LGT 39.1] Un heredero de un causante con 1.000 € de deuda, 500 € de sanción y ninguna obligación
del responsable. -/
def herenciaConDeudaYSancion : SucesionPf :=
  { clase := .heredero, deudaPendiente := 100000, sancionPendiente := 50000 }

/-- [LGT 39.1] Un legatario de parte alícuota de una herencia distribuida por legados, con 2.000 € de
deuda, 900 € de sanción y la deuda ya liquidada. -/
def herenciaDelLegatarioDeParteAlicuota : SucesionPf :=
  { clase := .legatarioDeParteAlícuota, deudaPendiente := 200000, sancionPendiente := 90000,
    deudaLiquidadaAlFallecer := true }

/-- [LGT 39.1] Un heredero con una obligación del responsable de 400 € cuyo acuerdo de derivación se
notificó antes del fallecimiento. -/
def herenciaConResponsableNotificado : SucesionPf :=
  { clase := .heredero, obligacionDeResponsablePendiente := 40000,
    acuerdoDeDerivacionNotificadoAntesDelFallecimiento := true }

/-- [LGT 39.1] Un heredero con una obligación del responsable de 400 € cuyo acuerdo de derivación no
consta notificado antes del fallecimiento. -/
def herenciaConResponsableNoNotificado : SucesionPf :=
  { clase := .heredero, obligacionDeResponsablePendiente := 40000 }

/-- [LGT 39.1] El heredero de un causante con 1.000 € de deuda y 500 € de sanción recibe 1.000 €. -/
example : herenciaConDeudaYSancion.totalTransmitido = 100000 := by decide
/-- [LGT 39.1] El legatario de parte alícuota recibe la deuda pendiente y no la sanción. -/
example : herenciaDelLegatarioDeParteAlicuota.totalTransmitido = 200000 := by decide
/-- [LGT 39.1] Si el acuerdo de derivación se notificó antes del fallecimiento, el sucesor recibe
también la obligación del responsable. -/
example : herenciaConResponsableNotificado.totalTransmitido = 40000 := by decide
/-- [LGT 39.1] Notificado después del fallecimiento, no la recibe. -/
example : herenciaConResponsableNoNotificado.totalTransmitido = 0 := by decide

/-- [LGT 39.1] La sanción no se transmite «en ningún caso»: por muchas sanciones que quedaran
pendientes, el sucesor no recibe ninguna. -/
theorem la_sancion_no_se_transmite_nunca (s : SucesionPf) :
    s.sancionTransmitida = 0 := rfl

/-- [LGT 39.1] La sanción no forma parte de lo que recibe el sucesor, aunque sí la deuda y, en su caso,
la obligación del responsable. -/
theorem la_sancion_queda_fuera_de_lo_transmitido (s : SucesionPf)
    (hd : s.deudaPendiente = 100000) (hs : s.sancionPendiente = 50000)
    (h : s.acuerdoDeDerivacionNotificadoAntesDelFallecimiento = false) :
    s.sancionPendiente = 50000 ∧ s.totalTransmitido = 100000 := by
  simp [SucesionPf.totalTransmitido, SucesionPf.deudaTransmitida,
    SucesionPf.obligacionDeResponsableTransmitida, hd, hs, h]

/-- [LGT 39.1] Si el acuerdo de derivación no se notificó antes del fallecimiento, el sucesor no recibe
la obligación del responsable. -/
theorem el_responsable_no_se_transmite_sin_notificacion_previa (s : SucesionPf)
    (h : s.acuerdoDeDerivacionNotificadoAntesDelFallecimiento = false) :
    s.obligacionDeResponsableTransmitida = 0 := by
  simp only [SucesionPf.obligacionDeResponsableTransmitida, h, Bool.false_eq_true, ite_false]

/-- [LGT 39.1] Notificado antes del fallecimiento, sí se transmite íntegramente. -/
theorem la_obligacion_del_responsable_se_transmite_si_se_notifico (s : SucesionPf)
    (h : s.acuerdoDeDerivacionNotificadoAntesDelFallecimiento = true) :
    s.obligacionDeResponsableTransmitida = s.obligacionDeResponsablePendiente := by
  simp only [SucesionPf.obligacionDeResponsableTransmitida, h, ite_true]

/-- [LGT 39.1] La remisión a la legislación civil sobre la adquisición de la herencia no altera la
transmisión de las obligaciones tributarias pendientes. -/
theorem la_adquisicion_civil_no_altera_la_transmision (s : SucesionPf) (b : Bool) :
    ({ s with adquisicionConformeALaLegislacionCivil := b }).deudaTransmitida = s.deudaTransmitida := rfl

/-- [LGT 39.2] La falta de liquidación de la deuda a la fecha de la muerte no impide la transmisión de
las obligaciones devengadas: la deuda transmitida no depende de que estuviera liquidada. -/
theorem la_falta_de_liquidacion_no_impide_la_transmision (s : SucesionPf) (l : Bool) :
    ({ s with deudaLiquidadaAlFallecer := l }).deudaTransmitida = s.deudaTransmitida := rfl

/-- [LGT 39.2] Actuaciones y notificación cuando la deuda no estaba liquidada al fallecer. -/
structure Tramitacion392 where
  /-- A la fecha de la muerte la deuda no estaba liquidada. -/
  deudaNoLiquidadaAlFallecer : Bool := true
  /-- Las actuaciones se entienden con cualquiera de los sucesores. -/
  actuacionesConCualquieraDeEllos : Bool := true
  /-- La liquidación resultante se notifica a todos los interesados que consten en el expediente. -/
  notificadaATodosLosInteresados : Bool := true
  deriving Repr, DecidableEq

/-- [LGT 39.2] Las actuaciones se entienden con cualquiera de los sucesores, pero la liquidación que
resulte debe notificarse a todos los interesados que consten en el expediente. -/
def Tramitacion392.Requisitos (t : Tramitacion392) : Prop :=
  t.actuacionesConCualquieraDeEllos = true ∧ t.notificadaATodosLosInteresados = true

instance (t : Tramitacion392) : Decidable t.Requisitos := inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 39.2] Con actuaciones frente a cualquiera de ellos y notificación a todos los interesados, se
cumplen los requisitos. -/
example : Tramitacion392.Requisitos {} := by decide
/-- [LGT 39.2] Notificar solo a uno de los dos interesados no basta. -/
example : ¬ Tramitacion392.Requisitos { notificadaATodosLosInteresados := false } := by decide

/-- [LGT 39.2] La liquidación que resulte de las actuaciones debe notificarse a todos los interesados:
basta que falte uno para incumplir el apartado. -/
theorem la_liquidacion_se_notifica_a_todos (t : Tramitacion392)
    (h : t.notificadaATodosLosInteresados = false) : ¬ t.Requisitos := by
  intro ht
  simp [Tramitacion392.Requisitos, h] at ht

/-- [LGT 39.3] Situación de la herencia yacente. -/
structure HerenciaYacente where
  /-- La herencia se encuentra yacente. -/
  estaYacente : Bool := true
  /-- Hay representante de la herencia yacente. -/
  tieneRepresentante : Bool := true
  /-- Al término del procedimiento se conocen los herederos. -/
  seConocenLosHerederos : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 39.3] Mientras la herencia se encuentre yacente, el cumplimiento de las obligaciones
tributarias del causante corresponde al representante de la herencia yacente. -/
def HerenciaYacente.CumplimientoCorrespondeAlRepresentante (h : HerenciaYacente) : Prop :=
  h.estaYacente = true ∧ h.tieneRepresentante = true

instance (h : HerenciaYacente) : Decidable h.CumplimientoCorrespondeAlRepresentante :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 39.3] Titular a cuyo nombre se practica la liquidación. -/
inductive TitularLiquidacion where
  /-- A nombre de la herencia yacente. -/
  | herenciaYacente
  /-- A nombre de los herederos conocidos. -/
  | herederos
  deriving Repr, DecidableEq

/-- [LGT 39.3] Si al término del procedimiento no se conocen los herederos, las liquidaciones se
realizan a nombre de la herencia yacente. -/
def HerenciaYacente.titularDeLaLiquidacion (h : HerenciaYacente) : TitularLiquidacion :=
  if h.seConocenLosHerederos then .herederos else .herenciaYacente

/-- [LGT 39.3] Las obligaciones del causante y las transmisibles por causa de muerte se pueden
satisfacer con cargo a los bienes de la herencia yacente. -/
def HerenciaYacente.SePuedeSatisfacerConCargoALosBienes (h : HerenciaYacente) : Prop :=
  h.estaYacente = true

instance (h : HerenciaYacente) : Decidable h.SePuedeSatisfacerConCargoALosBienes :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 39.3] Herencia yacente con representante: el cumplimiento le corresponde a él y el pago puede
hacerse con cargo a los bienes de la herencia. -/
example : HerenciaYacente.CumplimientoCorrespondeAlRepresentante {} ∧
    HerenciaYacente.SePuedeSatisfacerConCargoALosBienes {} := by decide
/-- [LGT 39.3] Una herencia que ya no está yacente no se rige por este apartado. -/
example : ¬ HerenciaYacente.CumplimientoCorrespondeAlRepresentante { estaYacente := false } := by
  decide
/-- [LGT 39.3] Sin herederos conocidos, la liquidación se practica a nombre de la herencia yacente. -/
example : HerenciaYacente.titularDeLaLiquidacion {} = .herenciaYacente := by decide
/-- [LGT 39.3] Con herederos conocidos, a nombre de los herederos. -/
example : HerenciaYacente.titularDeLaLiquidacion { seConocenLosHerederos := true } = .herederos := by
  decide

/-- [LGT 39.3] Sin representante, el cumplimiento no corresponde a nadie por este apartado: la norma
lo atribuye al representante de la herencia yacente. -/
theorem sin_representante_no_hay_a_quien_corresponda (h : HerenciaYacente)
    (hr : h.tieneRepresentante = false) :
    ¬ h.CumplimientoCorrespondeAlRepresentante := by
  intro hc
  simp [HerenciaYacente.CumplimientoCorrespondeAlRepresentante, hr] at hc

/-- [LGT 39.3] La liquidación se practica a nombre de la herencia yacente solo si no se conocen los
herederos; si se conocen, se practica a nombre de ellos. -/
theorem la_liquidacion_sigue_a_los_herederos_conocidos (h : HerenciaYacente)
    (hh : h.seConocenLosHerederos = true) : h.titularDeLaLiquidacion = .herederos := by
  simp only [HerenciaYacente.titularDeLaLiquidacion, hh, ite_true]

/-- [LGT 39.3] Una herencia que no está yacente no permite satisfacer las obligaciones con cargo a sus
bienes por este apartado. -/
theorem sin_yacencia_no_hay_pago_con_cargo_a_los_bienes (h : HerenciaYacente)
    (hno : h.estaYacente = false) : ¬ h.SePuedeSatisfacerConCargoALosBienes := by
  simp [HerenciaYacente.SePuedeSatisfacerConCargoALosBienes, hno]

/-! ## Sucesores de personas jurídicas y de entidades (art. 40) -/

/-- [LGT 40.1] Régimen de responsabilidad patrimonial de los socios, partícipes o cotitulares según la
ley aplicable a la sociedad o entidad disuelta y liquidada. -/
inductive RegimenDeResponsabilidad where
  /-- La ley limita la responsabilidad patrimonial de los socios, partícipes o cotitulares. -/
  | limitada
  /-- La ley no limita la responsabilidad patrimonial de los socios, partícipes o cotitulares. -/
  | ilimitada
  deriving Repr, DecidableEq

/-- [LGT 40.1] [LGT 40.2] [LGT 40.5] Sucesión de una sociedad o entidad con personalidad jurídica
disuelta y liquidada. -/
structure SucesionPj where
  regimen : RegimenDeResponsabilidad := .limitada
  /-- Deuda tributaria pendiente de la sociedad o entidad. -/
  deudaPendiente : Centimos := 0
  /-- Sanción pendiente de la sociedad o entidad. -/
  sancionPendiente : Centimos := 0
  /-- Valor de la cuota de liquidación que corresponde al socio, partícipe o cotitular. -/
  cuotaDeLiquidacion : Centimos := 0
  /-- Demás percepciones patrimoniales recibidas por el socio en los dos años anteriores a la
  disolución que minoren el patrimonio social. -/
  percepcionesDosAniosQueMinoran : Centimos := 0
  /-- A la extinción de la personalidad jurídica la deuda estaba liquidada. -/
  deudaLiquidadaAlExtinguirse : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 40.1] Límite de la responsabilidad del socio en las sociedades con responsabilidad limitada:
el valor de la cuota de liquidación que le corresponda y las demás percepciones patrimoniales recibidas
en los dos años anteriores a la disolución que minoren el patrimonio social. -/
def SucesionPj.limiteArt401 (s : SucesionPj) : Centimos :=
  s.cuotaDeLiquidacion + s.percepcionesDosAniosQueMinoran

/-- [LGT 40.1] Deuda exigible al socio: íntegra si la ley no limita su responsabilidad patrimonial;
hasta el límite del apartado 1 si la limita. -/
def SucesionPj.deudaExigible (s : SucesionPj) : Centimos :=
  if s.regimen = .limitada then minCentimos s.deudaPendiente s.limiteArt401 else s.deudaPendiente

/-- [LGT 40.5] Sanciones exigibles al sucesor en los términos de los apartados anteriores y, en su
caso, hasta el mismo límite del apartado 1. -/
def SucesionPj.sancionExigible (s : SucesionPj) : Centimos :=
  if s.regimen = .limitada then minCentimos s.sancionPendiente s.limiteArt401 else s.sancionPendiente

/-- [LGT 40.1] [LGT 40.5] Total exigible al socio según que el límite del apartado 1 se entienda único
para deudas y sanciones (`true`, tope único por sucesor, lectura adoptada) o aplicable por separado a
cada concepto (`false`). -/
def SucesionPj.totalExigible (s : SucesionPj) (c : Criterios := {}) : Centimos :=
  if c.limiteArt40Unico then
    minCentimos (s.deudaExigible + s.sancionExigible) s.limiteArt401
  else s.deudaExigible + s.sancionExigible

/-- [LGT 40.1] Un socio de una sociedad con responsabilidad limitada, con cuota de liquidación de
600 € y percepciones de 100 €, responde hasta 700 € de una deuda de 1.000 €. -/
example : (SucesionPj.mk .limitada 100000 0 60000 10000 false).deudaExigible = 70000 := by decide
/-- [LGT 40.1] Con responsabilidad ilimitada responde de los 1.000 € íntegros. -/
example : (SucesionPj.mk .ilimitada 100000 0 60000 10000 false).deudaExigible = 100000 := by decide
/-- [LGT 40.1] Si la deuda es menor que el límite, responde solo de la deuda. -/
example : (SucesionPj.mk .limitada 50000 0 60000 10000 false).deudaExigible = 50000 := by decide
/-- [LGT 40.5] Las sanciones de 200 € se exigen al socio de la sociedad limitada hasta su límite. -/
example : (SucesionPj.mk .limitada 0 20000 60000 0 false).sancionExigible = 20000 := by decide

/-- [LGT 40.1] El límite del socio de la sociedad con responsabilidad limitada es la suma de la cuota
de liquidación y de las percepciones de los dos años anteriores que minoran el patrimonio social. -/
theorem el_limite_del_art401_es_una_suma (s : SucesionPj) :
    s.limiteArt401 = s.cuotaDeLiquidacion + s.percepcionesDosAniosQueMinoran := rfl

/-- [LGT 40.1] El socio de una sociedad con responsabilidad limitada nunca responde por encima del
límite del apartado 1. -/
theorem el_socio_limitado_no_responde_mas_alla_del_limite (s : SucesionPj)
    (h : s.regimen = .limitada) : s.deudaExigible ≤ s.limiteArt401 := by
  unfold SucesionPj.deudaExigible
  rw [ite_eq_left h]
  exact minCentimos_le_derecha _ _

/-- [LGT 40.1] El socio de una sociedad con responsabilidad limitada no responde de más de la deuda
pendiente, aunque el límite sea mayor. -/
theorem el_socio_limitado_no_responde_mas_alla_de_la_deuda (s : SucesionPj)
    (h : s.regimen = .limitada) : s.deudaExigible ≤ s.deudaPendiente := by
  unfold SucesionPj.deudaExigible
  rw [ite_eq_left h]
  exact minCentimos_le_izquierda _ _

/-- [LGT 40.1] Cuando la ley no limita la responsabilidad patrimonial, las obligaciones se transmiten
íntegramente a los socios, partícipes o cotitulares. -/
theorem el_socio_ilimitado_responde_de_todo (s : SucesionPj) (h : s.regimen = .ilimitada) :
    s.deudaExigible = s.deudaPendiente := by
  have hc : ¬ s.regimen = .limitada := by
    rw [h]
    intro hl
    exact nomatch hl
  unfold SucesionPj.deudaExigible
  rw [ite_eq_right hc]

/-- [LGT 40.5] Las sanciones no pueden superar el límite del socio de la sociedad con responsabilidad
limitada. -/
theorem la_sancion_del_socio_limitado_no_supera_el_limite (s : SucesionPj)
    (h : s.regimen = .limitada) : s.sancionExigible ≤ s.limiteArt401 := by
  unfold SucesionPj.sancionExigible
  rw [ite_eq_left h]
  exact minCentimos_le_derecha _ _

/-- [LGT 39.1] [LGT 40.5] La misma sanción de 1.000 € no se transmite si el causante es una persona
física y sí se exige al socio si es una sociedad con responsabilidad ilimitada. -/
theorem la_sancion_cambia_de_destino :
    ({ clase := .heredero, sancionPendiente := 100000 } : SucesionPf).sancionTransmitida = 0 ∧
      (SucesionPj.mk .ilimitada 0 100000 0 0 false).sancionExigible = 100000 := by decide

/-- [LGT 40.1] [LGT 42.2.a] Responsabilidad del socio por la ocultación de bienes, que el artículo 40.1
deja a salvo del límite del valor de la cuota de liquidación: se rige por el apartado 2 del artículo 42 y
alcanza hasta el valor de los bienes o derechos que se hubieran podido embargar o enajenar. -/
def responsabilidadPorOcultacionDelSocio (valorDeLosBienesOcultados deudaPendiente : Centimos) : Centimos :=
  minCentimos deudaPendiente valorDeLosBienesOcultados

/-- [LGT 40.1] [LGT 42.2.a] El límite del socio no acota la responsabilidad por la ocultación: con bienes
ocultados y deuda superiores a la cuota de liquidación, la responsabilidad del artículo 42.2.a supera el
límite del artículo 40.1. -/
theorem la_ocultacion_no_la_limita_el_articulo_40 (valorDeLosBienesOcultados deudaPendiente
    limiteDelSocio : Centimos) (hd : limiteDelSocio < deudaPendiente)
    (hv : limiteDelSocio < valorDeLosBienesOcultados) :
    limiteDelSocio < responsabilidadPorOcultacionDelSocio valorDeLosBienesOcultados deudaPendiente := by
  unfold responsabilidadPorOcultacionDelSocio minCentimos
  split
  · exact hd
  · exact hv

/-- [LGT 40.2] La falta de liquidación al extinguirse la personalidad jurídica no impide la transmisión
de las obligaciones devengadas a los sucesores. -/
theorem la_falta_de_liquidacion_no_impide_la_transmision_pj (s : SucesionPj) (l : Bool) :
    ({ s with deudaLiquidadaAlExtinguirse := l }).deudaExigible = s.deudaExigible := rfl

/-- [LGT 40.1] [LGT 40.5] Con el límite único (criterio activado) el socio no responde por encima del
límite del apartado 1 sumando deudas y sanciones. -/
theorem el_limite_unico_acota_el_total (s : SucesionPj) (c : Criterios)
    (h : c.limiteArt40Unico = true) : s.totalExigible c ≤ s.limiteArt401 := by
  simp only [SucesionPj.totalExigible, h, ite_true]
  exact minCentimos_le_derecha _ _

/-- [LGT 40.1] [LGT 40.5] Con el límite aplicado por conceptos, el total es la suma de lo exigible por
deudas y por sanciones, cada uno acotado por el límite. -/
theorem el_limite_por_conceptos_suma (s : SucesionPj) (c : Criterios)
    (h : c.limiteArt40Unico = false) :
    s.totalExigible c = s.deudaExigible + s.sancionExigible := by
  simp only [SucesionPj.totalExigible, h, Bool.false_eq_true, ite_false]

/-- [LGT 40.1] [LGT 40.5] El criterio del límite único cambia lo que se exige al socio por los mismos
hechos: cuota de 600 €, deuda de 1.000 € y sanción de 200 € dan 600 € con límite único y 800 € con el
límite por conceptos. -/
theorem el_limite_del_art40_depende_del_criterio :
    (SucesionPj.mk .limitada 100000 20000 60000 0 false).totalExigible
        { limiteArt40Unico := true } = 60000 ∧
      (SucesionPj.mk .limitada 100000 20000 60000 0 false).totalExigible
        { limiteArt40Unico := false } = 80000 := by decide

/-- [LGT 40.1] [LGT 40.5] Con los criterios por defecto rige el tope único del artículo 40.5: la cuota
de 600 € acota el total exigible al socio por la deuda de 1.000 € y la sanción de 200 €. -/
example : (SucesionPj.mk .limitada 100000 20000 60000 0 false).totalExigible {} = 60000 := by decide

/-- [LGT 40.1] [LGT 40.5] Por defecto el límite del apartado 1 se aplica una sola vez por sucesor: el
total exigible al socio no supera el valor de su cuota de liquidación y demás percepciones. -/
theorem el_limite_por_defecto_es_unico (s : SucesionPj) :
    s.totalExigible {} ≤ s.limiteArt401 :=
  el_limite_unico_acota_el_total s {} rfl

/-- [LGT 40.3] Extinción o disolución sin liquidación de sociedades y entidades con personalidad
jurídica y cesión global de su activo y pasivo. -/
structure SucesionSinLiquidacion where
  /-- Disolución o extinción sin liquidación. -/
  sinLiquidacion : Bool := false
  /-- Cesión global del activo y pasivo. -/
  cesionGlobalDelActivoYPasivo : Bool := false
  /-- Hay personas o entidades que suceden o son beneficiarias de la operación. -/
  haySucesorOBeneficiario : Bool := false
  /-- Deuda tributaria pendiente. -/
  deudaPendiente : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 40.3] Las obligaciones tributarias pendientes se transmiten a las personas o entidades que
sucedan o sean beneficiarias de la extinción o disolución sin liquidación y de la cesión global del
activo y pasivo. -/
def SucesionSinLiquidacion.Transmite (s : SucesionSinLiquidacion) : Prop :=
  (s.sinLiquidacion = true ∨ s.cesionGlobalDelActivoYPasivo = true) ∧
    s.haySucesorOBeneficiario = true

instance (s : SucesionSinLiquidacion) : Decidable s.Transmite :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 40.3] Deuda exigible al sucesor o beneficiario de la operación. -/
def SucesionSinLiquidacion.deudaExigible (s : SucesionSinLiquidacion) : Centimos :=
  if s.sinLiquidacion then s.deudaPendiente
  else if s.cesionGlobalDelActivoYPasivo then s.deudaPendiente else 0

/-- [LGT 40.3] Una disolución sin liquidación con un beneficiario identificado transmite la deuda. -/
example : (SucesionSinLiquidacion.mk true false true 300000).deudaExigible = 300000 := by decide
/-- [LGT 40.3] La cesión global del activo y pasivo transmite también la deuda pendiente. -/
example : (SucesionSinLiquidacion.mk false true true 300000).deudaExigible = 300000 := by decide
/-- [LGT 40.3] Una disolución con liquidación se rige por el apartado 1 y no por el 3. -/
example : ¬ (SucesionSinLiquidacion.mk false false true 300000).Transmite := by decide
/-- [LGT 40.3] Sin sucesor ni beneficiario, no hay a quién transmitir. -/
example : ¬ (SucesionSinLiquidacion.mk true false false 300000).Transmite := by decide

/-- [LGT 40.3] Con disolución sin liquidación, el sucesor o beneficiario responde de toda la deuda
pendiente. -/
theorem la_disolucion_sin_liquidacion_transmite_todo (s : SucesionSinLiquidacion)
    (h : s.sinLiquidacion = true) : s.deudaExigible = s.deudaPendiente := by
  simp only [SucesionSinLiquidacion.deudaExigible, h, ite_true]

/-- [LGT 40.3] Si hubo liquidación y no hay cesión global, el apartado 3 no transmite nada. -/
theorem con_liquidacion_no_se_aplica_el_403 (s : SucesionSinLiquidacion)
    (h : s.sinLiquidacion = false) (hc : s.cesionGlobalDelActivoYPasivo = false) :
    s.deudaExigible = 0 := by
  simp only [SucesionSinLiquidacion.deudaExigible, h, hc, Bool.false_eq_true, ite_false]

/-- [LGT 40.4] Clase de entidad cuya disolución regula el apartado 4. -/
inductive ClaseEntidadDisuelta where
  | fundacion
  | entidadArt354
  | sociedad
  deriving Repr, DecidableEq

/-- [LGT 40.4] Disolución de fundaciones y de entidades a las que se refiere el apartado 4 del artículo
35. -/
structure Disolucion404 where
  clase : ClaseEntidadDisuelta := .fundacion
  /-- Hay destinatarios de los bienes y derechos de la fundación. -/
  hayDestinatariosDeLosBienes : Bool := false
  /-- Hay partícipes o cotitulares de la entidad. -/
  hayParticipesOCotitulares : Bool := false
  /-- Deuda tributaria pendiente. -/
  deudaPendiente : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 40.4] En caso de disolución de fundaciones, las obligaciones pendientes se transmiten a los
destinatarios de sus bienes y derechos; en el de entidades del art. 35.4, a sus partícipes o
cotitulares. -/
def Disolucion404.Transmite (d : Disolucion404) : Prop :=
  (d.clase = .fundacion ∧ d.hayDestinatariosDeLosBienes = true) ∨
    (d.clase = .entidadArt354 ∧ d.hayParticipesOCotitulares = true)

instance (d : Disolucion404) : Decidable d.Transmite := inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 40.4] Deuda exigible a los destinatarios o partícipes según la clase de entidad disuelta. -/
def Disolucion404.deudaExigible (d : Disolucion404) : Centimos :=
  if d.clase = .fundacion then (if d.hayDestinatariosDeLosBienes then d.deudaPendiente else 0)
  else if d.clase = .entidadArt354 then
    (if d.hayParticipesOCotitulares then d.deudaPendiente else 0)
  else 0

/-- [LGT 40.4] Una fundación disuelta con destinatarios de sus bienes transmite su deuda. -/
example : (Disolucion404.mk .fundacion true false 150000).deudaExigible = 150000 := by decide
/-- [LGT 40.4] Una entidad del art. 35.4 disuelta transmite su deuda a sus partícipes. -/
example : (Disolucion404.mk .entidadArt354 false true 150000).deudaExigible = 150000 := by decide
/-- [LGT 40.4] Una sociedad disuelta no se rige por este apartado, sino por el 1 y el 2. -/
example : (Disolucion404.mk .sociedad true true 150000).deudaExigible = 0 := by decide
/-- [LGT 40.4] Una fundación sin destinatarios no tiene sucesores por este apartado. -/
example : ¬ (Disolucion404.mk .fundacion false false 150000).Transmite := by decide

/-- [LGT 40.4] La fundación transmite a los destinatarios de sus bienes y no a los partícipes de una
entidad del art. 35.4, y la entidad del 35.4 al revés. -/
theorem cada_entidad_transmite_a_sus_sucesores :
    (Disolucion404.mk .fundacion true false 150000).Transmite ∧
      (Disolucion404.mk .entidadArt354 false true 150000).Transmite ∧
        ¬ (Disolucion404.mk .fundacion false true 150000).Transmite := by decide

/-! ## Responsabilidad tributaria (art. 41) -/

/-- [LGT 41.1] [LGT 41.2] Clase de responsabilidad tributaria. -/
inductive ClaseResponsabilidad where
  /-- Responsable solidario. -/
  | solidaria
  /-- Responsable subsidiario. -/
  | subsidiaria
  deriving Repr, DecidableEq

/-- [LGT 41.1] [LGT 41.2] Configuración legal de la responsabilidad de una persona o entidad. -/
structure Configuracion where
  /-- La ley lo configura como responsable solidario. -/
  comoSolidario : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 41.2] Salvo precepto legal expreso en contrario, la responsabilidad será siempre subsidiaria. -/
def responsabilidadPorDefecto : ClaseResponsabilidad := .subsidiaria

/-- [LGT 41.1] [LGT 41.2] La responsabilidad es solidaria solo si la ley la configura así; en otro
caso es la subsidiaria del apartado 2. -/
def Configuracion.claseEfectiva (c : Configuracion) : ClaseResponsabilidad :=
  if c.comoSolidario then .solidaria else .subsidiaria

/-- [LGT 41.2] Sin precepto legal que configure la responsabilidad como solidaria, es subsidiaria. -/
theorem por_defecto_la_responsabilidad_es_subsidiaria (c : Configuracion)
    (h : c.comoSolidario = false) : c.claseEfectiva = .subsidiaria := by
  simp only [Configuracion.claseEfectiva, h, Bool.false_eq_true, ite_false]

/-- [LGT 41.1] Un precepto legal expreso la configura como solidaria. -/
theorem el_precepto_expreso_la_configura_como_solidaria (c : Configuracion)
    (h : c.comoSolidario = true) : c.claseEfectiva = .solidaria := by
  simp only [Configuracion.claseEfectiva, h, ite_true]

/-- [LGT 41.2] La clase por defecto es la subsidiaria. -/
example : responsabilidadPorDefecto = .subsidiaria := by decide
/-- [LGT 41.1] [LGT 41.2] Sin precepto expreso, el art. 42 no se aplica: la responsabilidad es
subsidiaria. -/
example : Configuracion.claseEfectiva {} = .subsidiaria := by decide
example : Configuracion.claseEfectiva { comoSolidario := true } = .solidaria := by decide

/-- [LGT 41.1] Se consideran deudores principales los obligados tributarios del apartado 2 del artículo
35, es decir, las once clases de su catálogo. -/
def esDeudorPrincipal (clase : ClaseObligado) : Bool := catalogo352.contains clase

/-- [LGT 41.1] [LGT 35.2.j] El sucesor es deudor principal. -/
theorem el_sucesor_es_deudor_principal : esDeudorPrincipal .sucesor = true := by decide
/-- [LGT 41.1] [LGT 35.2.d] El retenedor es deudor principal. -/
theorem el_retenedor_es_deudor_principal : esDeudorPrincipal .retenedor = true := by decide
/-- [LGT 41.1] [LGT 35.5] El responsable no es deudor principal: el apartado 2 del artículo 35 no lo
incluye, y el apartado 5 lo añade como obligado tributario por otra vía. -/
theorem el_responsable_no_es_deudor_principal : esDeudorPrincipal .responsable = false := by decide
/-- [LGT 41.1] [LGT 35.3] El obligado por obligaciones formales tampoco es deudor principal. -/
theorem el_obligado_formal_no_es_deudor_principal :
    esDeudorPrincipal .obligacionFormal = false := by decide

/-- [LGT 41.3] [LGT 41.4] Alcance de la responsabilidad tributaria. -/
structure Alcance where
  /-- Deuda tributaria exigida en período voluntario. -/
  deudaExigidaEnPeriodoVoluntario : Centimos := 0
  /-- Recargo e interés de demora del período ejecutivo que se exigen al responsable: los del deudor
  principal en los supuestos del artículo 42.2 y los del propio responsable cuando deja transcurrir su
  plazo voluntario de pago. -/
  recargoEInteresDelPeriodoEjecutivo : Centimos := 0
  /-- Sanción impuesta al deudor principal. -/
  sancion : Centimos := 0
  /-- Es uno de los supuestos del apartado 2 del artículo 42. -/
  esSupuestoArt422 : Bool := false
  /-- Esta u otra ley establece expresamente que la responsabilidad alcanza a las sanciones. -/
  excepcionLegalAlcanzaSanciones : Bool := false
  /-- Ha transcurrido el plazo voluntario de pago concedido al responsable sin realizar el ingreso. -/
  transcurridoElPlazoVoluntarioDelResponsable : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 41.3] La responsabilidad alcanza a la totalidad de la deuda tributaria exigida en período
voluntario; en los supuestos del artículo 42.2 alcanza además al recargo y al interés de demora del
período ejecutivo del deudor principal, y en todo caso los recargos e intereses del período ejecutivo
se exigen cuando ha transcurrido el plazo voluntario de pago concedido al responsable sin ingresar,
sea o no un supuesto del artículo 42.2. -/
def Alcance.deudaExigibleAlResponsable (a : Alcance) : Centimos :=
  if a.esSupuestoArt422 || a.transcurridoElPlazoVoluntarioDelResponsable then
    a.deudaExigidaEnPeriodoVoluntario + a.recargoEInteresDelPeriodoEjecutivo
  else a.deudaExigidaEnPeriodoVoluntario

/-- [LGT 41.4] La responsabilidad no alcanza a las sanciones, salvo las excepciones que en esta u otra
ley se establezcan. -/
def Alcance.sancionExigibleAlResponsable (a : Alcance) : Centimos :=
  if a.excepcionLegalAlcanzaSanciones then a.sancion else 0

/-- [LGT 41.3] El responsable de un supuesto que no es del artículo 42.2, a quien no ha transcurrido su
propio plazo voluntario, responde de la deuda exigida en período voluntario: el recargo y el interés de
demora del período ejecutivo del deudor principal no se le derivan. -/
example : (Alcance.mk 100000 21000 0 false false false).deudaExigibleAlResponsable = 100000 := by
  decide
/-- [LGT 41.3] [LGT 42.2] En los supuestos del artículo 42.2 responde también del recargo y del interés
de demora del período ejecutivo. -/
example : (Alcance.mk 100000 21000 0 true false false).deudaExigibleAlResponsable = 121000 := by
  decide
/-- [LGT 41.3] Fuera de los supuestos del artículo 42.2, el responsable que deja transcurrir su plazo
voluntario de pago sin ingresar responde también de los recargos e intereses de su período ejecutivo. -/
example : (Alcance.mk 100000 21000 0 false false true).deudaExigibleAlResponsable = 121000 := by decide
/-- [LGT 41.4] El responsable no responde de la sanción de 500 € sin excepción legal expresa. -/
example : (Alcance.mk 100000 0 50000 false false false).sancionExigibleAlResponsable = 0 := by decide
/-- [LGT 41.4] Con excepción legal expresa, sí responde de ella. -/
example : (Alcance.mk 100000 0 50000 false true false).sancionExigibleAlResponsable = 50000 := by decide

/-- [LGT 41.3] Sin el supuesto del artículo 42.2 y sin que haya transcurrido el plazo voluntario del
propio responsable, la responsabilidad se limita a la deuda exigida en período voluntario: el recargo y
el interés de demora del período ejecutivo del deudor principal no se derivan. -/
theorem sin_el_art422_ni_plazo_vencido_no_hay_recargos (a : Alcance)
    (h : a.esSupuestoArt422 = false) (h2 : a.transcurridoElPlazoVoluntarioDelResponsable = false) :
    a.deudaExigibleAlResponsable = a.deudaExigidaEnPeriodoVoluntario := by
  simp only [Alcance.deudaExigibleAlResponsable, h, h2, Bool.false_eq_true, Bool.false_or, ite_false]

/-- [LGT 41.3] [LGT 42.2] En los supuestos del artículo 42.2 el responsable responde también del
recargo y del interés de demora del período ejecutivo. -/
theorem el_art422_arrastra_los_recargos (a : Alcance) (h : a.esSupuestoArt422 = true) :
    a.deudaExigibleAlResponsable =
      a.deudaExigidaEnPeriodoVoluntario + a.recargoEInteresDelPeriodoEjecutivo := by
  simp only [Alcance.deudaExigibleAlResponsable, h, Bool.true_or, ite_true]

/-- [LGT 41.3] El responsable que deja transcurrir el plazo voluntario de pago que se le concede sin
realizar el ingreso responde también de los recargos e intereses que procedan, con independencia de que
su supuesto sea o no uno de los del artículo 42.2. -/
theorem el_plazo_vencido_del_responsable_arrastra_los_recargos (a : Alcance)
    (h : a.transcurridoElPlazoVoluntarioDelResponsable = true) :
    a.deudaExigibleAlResponsable =
      a.deudaExigidaEnPeriodoVoluntario + a.recargoEInteresDelPeriodoEjecutivo := by
  simp only [Alcance.deudaExigibleAlResponsable, h, Bool.or_true, ite_true]

/-- [LGT 41.4] La responsabilidad no alcanza a las sanciones salvo excepción legal expresa. -/
theorem la_responsabilidad_no_alcanza_a_las_sanciones (a : Alcance)
    (h : a.excepcionLegalAlcanzaSanciones = false) : a.sancionExigibleAlResponsable = 0 := by
  simp only [Alcance.sancionExigibleAlResponsable, h, Bool.false_eq_true, ite_false]

/-- [LGT 41.4] La excepción legal expresa extiende la responsabilidad a la sanción íntegra. -/
theorem la_excepcion_expresa_extiende_la_sancion (a : Alcance)
    (h : a.excepcionLegalAlcanzaSanciones = true) :
    a.sancionExigibleAlResponsable = a.sancion := by
  simp only [Alcance.sancionExigibleAlResponsable, h, ite_true]

/-- [LGT 41.4] Reducción por conformidad del artículo 188.1.b) de esta ley: un 30 por ciento. -/
def reduccionPorConformidad : PuntosBasicos := 3000

/-- [LGT 41.4] Reducción del artículo 188.3 de esta ley, aplicable a los responsables: un 40 por
ciento. -/
def reduccionDel1883 : PuntosBasicos := 4000

/-- [LGT 41.4] Deuda derivada por sanciones cuando la responsabilidad alcanza a las sanciones. -/
structure DerivacionDeSancion where
  /-- Sanción impuesta al deudor principal, en su importe antes de reducciones. -/
  sancionImpuesta : Centimos := 0
  /-- El deudor principal hubiera tenido derecho a la reducción del artículo 188.1.b). -/
  elDeudorPrincipalTuvoDerechoALaReduccion : Bool := false
  /-- El responsable da su conformidad a la propuesta de declaración de responsabilidad. -/
  elResponsableEsConforme : Bool := false
  /-- El responsable ingresa en plazo y no interpone recurso ni reclamación. -/
  elResponsableIngresaEnPlazoYNoRecurre : Bool := false
  /-- El responsable recurre el acuerdo de declaración de responsabilidad, fundado en la procedencia de
  la derivación o en las liquidaciones derivadas. -/
  recurreElAcuerdoDeDeclaracion : Bool := false
  /-- La responsabilidad es por el pago de deudas del artículo 42.2. -/
  esSupuestoArt422 : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 41.4] La deuda derivada se calcula sin aplicar al deudor principal la reducción del artículo
188.1.b): se parte de la sanción íntegra, haya tenido o no derecho a ella el deudor principal. -/
def DerivacionDeSancion.baseDerivada (d : DerivacionDeSancion) : Centimos := d.sancionImpuesta

/-- [LGT 41.4] Deuda derivada por la sanción: con conformidad del responsable se aplica la reducción del
artículo 188.1.b) y, si además ingresa en plazo y no recurre, la del artículo 188.3; en los supuestos
del artículo 42.2 no se aplica ninguna reducción. -/
def DerivacionDeSancion.deudaDerivada (d : DerivacionDeSancion) : Centimos :=
  if d.esSupuestoArt422 then d.sancionImpuesta
  else
    if d.elResponsableEsConforme then
      (if d.elResponsableIngresaEnPlazoYNoRecurre then
        restarSinNegativo (restarSinNegativo d.baseDerivada
          (aplicarPB d.baseDerivada reduccionPorConformidad))
          (aplicarPB (restarSinNegativo d.baseDerivada
            (aplicarPB d.baseDerivada reduccionPorConformidad)) reduccionDel1883)
       else restarSinNegativo d.baseDerivada (aplicarPB d.baseDerivada reduccionPorConformidad))
    else
      (if d.elResponsableIngresaEnPlazoYNoRecurre then
        restarSinNegativo d.baseDerivada (aplicarPB d.baseDerivada reduccionDel1883)
       else d.baseDerivada)

/-- [LGT 41.4] Importe de la reducción obtenida por el responsable que se le exigirá sin más trámite si
presenta recurso o reclamación frente al acuerdo de declaración de responsabilidad, fundado en la
procedencia de la derivación o en las liquidaciones derivadas. -/
def DerivacionDeSancion.reduccionExigiblePorRecurso (d : DerivacionDeSancion) : Centimos :=
  if d.recurreElAcuerdoDeDeclaracion then restarSinNegativo d.sancionImpuesta d.deudaDerivada else 0

/-- [LGT 41.4] Importe final exigible al responsable por la sanción: la deuda derivada más la reducción
que se le exige si recurre. -/
def DerivacionDeSancion.importeFinal (d : DerivacionDeSancion) : Centimos :=
  d.deudaDerivada + d.reduccionExigiblePorRecurso

/-- [LGT 41.4] Una sanción de 1.000 € se deriva en 1.000 € aunque el deudor principal tuviera derecho a
la reducción del 30 por ciento, que se calcula sobre la base derivada y no sobre la ya reducida. -/
example : (DerivacionDeSancion.mk 100000 true false false false false).baseDerivada = 100000 ∧
    aplicarPB 100000 reduccionPorConformidad = 30000 := by decide
/-- [LGT 41.4] Con la conformidad del responsable, la deuda derivada baja al 70 por ciento. -/
example : (DerivacionDeSancion.mk 100000 true true false false false).deudaDerivada = 70000 := by
  decide
/-- [LGT 41.4] Con conformidad e ingreso en plazo, se aplica además la reducción del 40 por ciento del
artículo 188.3: 1.000 € quedan en 420 €. -/
example : (DerivacionDeSancion.mk 100000 true true true false false).deudaDerivada = 42000 := by
  decide
/-- [LGT 41.4] Si el responsable recurre el acuerdo, se le exige la reducción obtenida sin más trámite y
vuelve a deber las 1.000 € íntegras. -/
example : (DerivacionDeSancion.mk 100000 true true true true false).importeFinal = 100000 := by decide
/-- [LGT 41.4] En los supuestos del artículo 42.2 no se aplican las reducciones de este apartado. -/
example : (DerivacionDeSancion.mk 100000 true true true false true).deudaDerivada = 100000 := by
  decide

/-- [LGT 41.4] En los supuestos del artículo 42.2 no se aplican las reducciones de este apartado: la
deuda derivada es la sanción íntegra. -/
theorem el_art422_no_admite_reducciones (d : DerivacionDeSancion) (h : d.esSupuestoArt422 = true) :
    d.deudaDerivada = d.sancionImpuesta := by
  simp only [DerivacionDeSancion.deudaDerivada, h, ite_true]

/-- [LGT 41.4] La reducción por conformidad y la del artículo 188.3 se acumulan: el responsable
conforme que ingresa en plazo debe menos que el que solo es conforme. -/
theorem las_reducciones_se_acumulan (d : DerivacionDeSancion)
    (h : d.elResponsableEsConforme = true) (hr : d.elResponsableIngresaEnPlazoYNoRecurre = true)
    (h4 : d.esSupuestoArt422 = false) (hs : d.sancionImpuesta = 100000) :
    d.deudaDerivada = 42000 := by
  simp [DerivacionDeSancion.deudaDerivada, DerivacionDeSancion.baseDerivada, aplicarPB,
    reduccionPorConformidad, reduccionDel1883, restarSinNegativo, h, hr, h4, hs]

/-- [LGT 41.4] Recurrir el acuerdo de declaración de responsabilidad obliga a exigir la reducción
obtenida: el responsable vuelve a deber la sanción íntegra. -/
theorem el_recurso_obliga_a_exigir_la_reduccion (d : DerivacionDeSancion)
    (hr : d.recurreElAcuerdoDeDeclaracion = true) (hs : d.deudaDerivada ≤ d.sancionImpuesta) :
    d.importeFinal = d.sancionImpuesta := by
  simp only [DerivacionDeSancion.importeFinal, DerivacionDeSancion.reduccionExigiblePorRecurso,
    restarSinNegativo, hr, ite_true]
  exact Nat.add_sub_of_le hs

/-- [LGT 41.5] Actuaciones administrativas anteriores a la declaración de responsabilidad. -/
structure ActuacionesPrevias where
  /-- Se han adoptado medidas cautelares del artículo 81. -/
  medidasCautelares : Bool := false
  /-- Se han realizado actuaciones de investigación con las facultades de los artículos 142 y 162. -/
  actuacionesDeInvestigacion : Bool := false
  /-- Se ha dictado el acto de declaración de responsabilidad. -/
  declaracionDictada : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 41.5] El pago solo se exige al responsable una vez dictado el acto de declaración de
responsabilidad: las medidas cautelares y las actuaciones de investigación pueden adoptarse antes, pero
no lo sustituyen. -/
def ActuacionesPrevias.ExigibleElPago (a : ActuacionesPrevias) : Prop := a.declaracionDictada = true

instance (a : ActuacionesPrevias) : Decidable a.ExigibleElPago :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 41.5] Las medidas cautelares y las investigaciones previas no permiten exigir el pago: hace
falta el acto de declaración. -/
example : ¬ (ActuacionesPrevias.mk true true false).ExigibleElPago := by decide
/-- [LGT 41.5] Dictada la declaración, el pago es exigible. -/
example : (ActuacionesPrevias.mk false false true).ExigibleElPago := by decide

/-- [LGT 41.5] Sin acto de declaración no se exige el pago al responsable, por muchas medidas
cautelares o investigaciones que se hayan realizado. -/
theorem las_actuaciones_previas_no_sustituyen_la_declaracion (a : ActuacionesPrevias)
    (h : a.declaracionDictada = false) : ¬ a.ExigibleElPago := by
  simp [ActuacionesPrevias.ExigibleElPago, h]

/-- [LGT 41.5] Requisitos de la derivación de la acción administrativa. -/
structure DeclaracionDeResponsabilidad where
  /-- Hay acto administrativo de declaración de responsabilidad. -/
  hayActoAdministrativo : Bool := false
  /-- Se ha dado audiencia al interesado. -/
  audienciaPrevia : Bool := false
  /-- El acto determina el alcance y la extensión de la responsabilidad. -/
  determinaAlcanceYExtension : Bool := false
  /-- La responsabilidad es subsidiaria. -/
  esSubsidiaria : Bool := false
  /-- Hay responsables solidarios distintos del deudor principal. -/
  hayResponsablesSolidarios : Bool := false
  /-- El deudor principal está declarado fallido. -/
  deudorPrincipalDeclaradoFallido : Bool := false
  /-- Todos los responsables solidarios están declarados fallidos. -/
  responsablesSolidariosDeclaradosFallidos : Bool := false
  /-- Una norma con rango de ley dispone otra cosa. -/
  normaConRangoDeLeyDisponeOtraCosa : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 41.5] La derivación de la acción administrativa exige un acto administrativo, previa audiencia
al interesado, que declare la responsabilidad y determine su alcance y extensión, salvo que una norma
con rango de ley disponga otra cosa; tratándose de responsables subsidiarios exige además la previa
declaración de fallido del deudor principal y de los responsables solidarios. -/
def DeclaracionDeResponsabilidad.ProcedeLaDerivacion (d : DeclaracionDeResponsabilidad) : Prop :=
  d.normaConRangoDeLeyDisponeOtraCosa = true ∨
    (d.hayActoAdministrativo = true ∧ d.audienciaPrevia = true ∧
      d.determinaAlcanceYExtension = true ∧
      (d.esSubsidiaria = false ∨
        (d.deudorPrincipalDeclaradoFallido = true ∧
          (d.hayResponsablesSolidarios = false ∨
            d.responsablesSolidariosDeclaradosFallidos = true))))

instance (d : DeclaracionDeResponsabilidad) : Decidable d.ProcedeLaDerivacion :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 41.5] Acto de declaración, audiencia, alcance y fallido del deudor principal: la derivación al
subsidiario procede. -/
example : DeclaracionDeResponsabilidad.ProcedeLaDerivacion
    { hayActoAdministrativo := true, audienciaPrevia := true, determinaAlcanceYExtension := true,
      esSubsidiaria := true, deudorPrincipalDeclaradoFallido := true } := by decide
/-- [LGT 41.5] Sin declaración de fallido del deudor principal, la derivación al subsidiario no
procede. -/
example : ¬ DeclaracionDeResponsabilidad.ProcedeLaDerivacion
    { hayActoAdministrativo := true, audienciaPrevia := true, determinaAlcanceYExtension := true,
      esSubsidiaria := true } := by decide
/-- [LGT 41.5] Al responsable solidario no se le exige el fallido: procede con el acto de declaración. -/
example : DeclaracionDeResponsabilidad.ProcedeLaDerivacion
    { hayActoAdministrativo := true, audienciaPrevia := true, determinaAlcanceYExtension := true } := by
  decide
/-- [LGT 41.5] Sin audiencia previa no hay derivación, aunque haya acto y fallidos. -/
example : ¬ DeclaracionDeResponsabilidad.ProcedeLaDerivacion
    { hayActoAdministrativo := true, determinaAlcanceYExtension := true,
      deudorPrincipalDeclaradoFallido := true } := by decide

/-- [LGT 41.5] Sin declaración de fallido del deudor principal no se deriva la acción al responsable
subsidiario, aunque se haya dictado el acto de declaración. -/
theorem sin_fallido_no_hay_derivacion_al_subsidiario (d : DeclaracionDeResponsabilidad)
    (h1 : d.esSubsidiaria = true) (h2 : d.deudorPrincipalDeclaradoFallido = false)
    (h3 : d.normaConRangoDeLeyDisponeOtraCosa = false) : ¬ d.ProcedeLaDerivacion := by
  intro hd
  rcases hd with hn | ⟨-, -, -, hs⟩
  · simp [h3] at hn
  · rcases hs with hs | ⟨hf, -⟩
    · simp [h1] at hs
    · simp [h2] at hf

/-- [LGT 41.5] Si hay responsables solidarios, la derivación exige que también ellos estén declarados
fallidos. -/
theorem el_subsidiario_exige_el_fallido_de_los_solidarios (d : DeclaracionDeResponsabilidad)
    (h1 : d.esSubsidiaria = true) (h2 : d.hayResponsablesSolidarios = true)
    (h3 : d.responsablesSolidariosDeclaradosFallidos = false)
    (h4 : d.normaConRangoDeLeyDisponeOtraCosa = false) : ¬ d.ProcedeLaDerivacion := by
  intro hd
  rcases hd with hn | ⟨-, -, -, hs⟩
  · simp [h4] at hn
  · rcases hs with hs | ⟨-, hs⟩
    · simp [h1] at hs
    · rcases hs with hs' | hs'
      · simp [h2] at hs'
      · simp [h3] at hs'

/-- [LGT 41.5] La derivación al responsable solidario no depende del fallido: basta el acto de
declaración con audiencia que fije el alcance. -/
theorem el_solidario_no_exige_fallido (d : DeclaracionDeResponsabilidad)
    (h1 : d.esSubsidiaria = false) (h2 : d.hayActoAdministrativo = true)
    (h3 : d.audienciaPrevia = true) (h4 : d.determinaAlcanceYExtension = true) :
    d.ProcedeLaDerivacion :=
  Or.inr ⟨h2, h3, h4, Or.inl h1⟩

/-- [LGT 41.5] Una norma con rango de ley puede dispensar del acto de declaración. -/
theorem la_ley_puede_dispensar_del_acto (d : DeclaracionDeResponsabilidad)
    (h : d.normaConRangoDeLeyDisponeOtraCosa = true) : d.ProcedeLaDerivacion := Or.inl h

/-- [LGT 41.6] Derecho de reembolso del responsable frente al deudor principal. -/
structure Reembolso where
  /-- Importe satisfecho por el responsable. -/
  importeSatisfecho : Centimos := 0
  /-- Límite que fija la legislación civil, a la que el precepto se remite. -/
  limiteSegunLaLegislacionCivil : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 41.6] Importe del reembolso: lo satisfecho, sin superar el límite de la legislación civil, que
el precepto remite y aquí se recibe como parámetro. -/
def Reembolso.importeReembolsable (r : Reembolso) : Centimos :=
  minCentimos r.importeSatisfecho r.limiteSegunLaLegislacionCivil

/-- [LGT 41.6] Un responsable que paga 1.000 € y al que la legislación civil no limita el reembolso
puede reclamarlos íntegros al deudor principal. -/
example : (Reembolso.mk 100000 100000).importeReembolsable = 100000 := by decide
/-- [LGT 41.6] Si la legislación civil limita el reembolso a 300 €, solo puede reclamar 300 €. -/
example : (Reembolso.mk 100000 30000).importeReembolsable = 30000 := by decide

/-- [LGT 41.6] El reembolso no puede superar lo satisfecho por el responsable. -/
theorem el_reembolso_no_supera_lo_satisfecho (r : Reembolso) :
    r.importeReembolsable ≤ r.importeSatisfecho := minCentimos_le_izquierda _ _

/-- [LGT 41.6] Cuando la legislación civil no limita el reembolso, el responsable recupera todo lo que
satisfizo. -/
theorem el_reembolso_es_integro (r : Reembolso)
    (h : r.importeSatisfecho ≤ r.limiteSegunLaLegislacionCivil) :
    r.importeReembolsable = r.importeSatisfecho := by
  unfold Reembolso.importeReembolsable
  rw [minCentimos, ite_eq_left h]

/-! ## Responsables solidarios (art. 42) -/

/-- [LGT 42.1] [LGT 42.2] Supuestos de responsabilidad solidaria. -/
inductive Supuesto42 where
  /-- [LGT 42.1.a] Causante o colaborador activo en la realización de una infracción tributaria. -/
  | causanteDeInfraccion
  /-- [LGT 42.1.b] Partícipe o cotitular de una entidad del apartado 4 del artículo 35. -/
  | participeDeEntidadArt354
  /-- [LGT 42.1.c] Sucesor en la titularidad o ejercicio de explotaciones o actividades económicas. -/
  | sucesorDeExplotacion
  /-- [LGT 42.2.a] Causante o colaborador en la ocultación o transmisión de bienes o derechos. -/
  | ocultacionDeBienes
  /-- [LGT 42.2.b] Incumplimiento, por culpa o negligencia, de las órdenes de embargo. -/
  | incumplimientoDeOrdenDeEmbargo
  /-- [LGT 42.2.c] Colaboración o consentimiento en el levantamiento de bienes embargados. -/
  | levantamientoDeBienEmbargado
  /-- [LGT 42.2.d] Depositario que colabora o consiente en el levantamiento de los bienes. -/
  | depositoQueConsienteElLevantamiento
  deriving Repr, DecidableEq

/-- [LGT 42.1] [LGT 42.2] Los supuestos de la letra a) a la c) del apartado 1 responden por la
totalidad de la deuda; los del apartado 2, solo hasta el valor de los bienes. -/
def Supuesto42.esDelApartado2 : Supuesto42 → Bool
  | .causanteDeInfraccion => false
  | .participeDeEntidadArt354 => false
  | .sucesorDeExplotacion => false
  | .ocultacionDeBienes => true
  | .incumplimientoDeOrdenDeEmbargo => true
  | .levantamientoDeBienEmbargado => true
  | .depositoQueConsienteElLevantamiento => true

/-- [LGT 41.4] [LGT 42.1.a] [LGT 42.1.b] [LGT 42.1.c] [LGT 42.2] ¿La responsabilidad solidaria
alcanza a las sanciones? La letra a) del apartado 1 lo dice expresamente; la letra b) no, y rige la
regla del artículo 41.4; la letra c) sí mientras no se haya solicitado el certificado del artículo
175.2; el apartado 2 incluye «las sanciones tributarias». -/
def Supuesto42.alcanzaSanciones (s : Supuesto42) (solicitoCertificado175_2 : Bool) : Bool :=
  match s with
  | .causanteDeInfraccion => true
  | .participeDeEntidadArt354 => false
  | .sucesorDeExplotacion => !solicitoCertificado175_2
  | .ocultacionDeBienes => true
  | .incumplimientoDeOrdenDeEmbargo => true
  | .levantamientoDeBienEmbargado => true
  | .depositoQueConsienteElLevantamiento => true

/-- [LGT 42.1] [LGT 42.2] Sanción exigible al responsable solidario de un supuesto concreto. -/
def Supuesto42.sancionExigible (s : Supuesto42) (solicitoCertificado175_2 : Bool)
    (sancion : Centimos) : Centimos :=
  if s.alcanzaSanciones solicitoCertificado175_2 then sancion else 0

/-- [LGT 42.1.a] El causante o colaborador activo en una infracción responde también de la sanción. -/
example : Supuesto42.sancionExigible .causanteDeInfraccion false 30000 = 30000 := by decide
/-- [LGT 42.1.b] El partícipe de la entidad del artículo 35.4 no responde de la sanción: rige el
artículo 41.4. -/
example : Supuesto42.sancionExigible .participeDeEntidadArt354 false 30000 = 0 := by decide
/-- [LGT 42.1.c] El sucesor de la explotación responde de la sanción si no pidió el certificado del
artículo 175.2. -/
example : Supuesto42.sancionExigible .sucesorDeExplotacion false 30000 = 30000 := by decide
/-- [LGT 42.1.c] Y no responde de ella si lo pidió. -/
example : Supuesto42.sancionExigible .sucesorDeExplotacion true 30000 = 0 := by decide
/-- [LGT 42.2] Los supuestos del apartado 2 alcanzan a las sanciones. -/
example : Supuesto42.sancionExigible .ocultacionDeBienes false 30000 = 30000 := by decide
/-- [LGT 42.1] [LGT 42.2] Los supuestos del apartado 2 son los cuatro de ocultación, embargo,
levantamiento y depósito. -/
example : [Supuesto42.ocultacionDeBienes, .incumplimientoDeOrdenDeEmbargo,
    .levantamientoDeBienEmbargado, .depositoQueConsienteElLevantamiento].all Supuesto42.esDelApartado2 :=
  by decide

/-- [LGT 42.1.a] La responsabilidad de la letra a) se extiende siempre a la sanción, haya o no
certificado. -/
theorem el_causante_responde_siempre_de_la_sancion (b : Bool) :
    Supuesto42.alcanzaSanciones .causanteDeInfraccion b = true := by
  cases b <;> rfl

/-- [LGT 41.4] [LGT 42.1.b] El partícipe no responde de la sanción: la letra b) no la menciona y el
artículo 41.4 exige excepción legal expresa. -/
theorem el_participante_no_responde_de_la_sancion (b : Bool) :
    Supuesto42.sancionExigible .participeDeEntidadArt354 b 30000 = 0 := by
  cases b <;> rfl

/-- [LGT 42.1.a] Causante o colaborador activo en la realización de una infracción tributaria. -/
structure CausanteDeInfraccion where
  /-- La persona o entidad de la que se deriva cometió una infracción tributaria. -/
  hayInfraccionTributaria : Bool := false
  /-- Es causante o colabora activamente en la realización de la infracción. -/
  causoOColaboroActivamente : Bool := false
  /-- Importe de la sanción impuesta o que pueda imponerse. -/
  sancion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 42.1.a] Son responsables solidarios los que sean causantes o colaboren activamente en la
realización de una infracción tributaria. -/
def CausanteDeInfraccion.EsResponsableSolidario (c : CausanteDeInfraccion) : Prop :=
  c.hayInfraccionTributaria = true ∧ c.causoOColaboroActivamente = true

instance (c : CausanteDeInfraccion) : Decidable c.EsResponsableSolidario :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 42.1.a] Versión booleana de `EsResponsableSolidario`, para usarla en un `if`. -/
def CausanteDeInfraccion.esResponsableSolidarioBool (c : CausanteDeInfraccion) : Bool :=
  c.hayInfraccionTributaria && c.causoOColaboroActivamente

/-- [LGT 42.1.a] Sanción exigible al causante o colaborador activo: la responsabilidad se extiende
también a la sanción. -/
def CausanteDeInfraccion.sancionExigible (c : CausanteDeInfraccion) : Centimos :=
  if c.esResponsableSolidarioBool then c.sancion else 0

/-- [LGT 42.1.a] Quien colabora activamente en una infracción responde de ella y de su sanción. -/
example : (CausanteDeInfraccion.mk true true 30000).sancionExigible = 30000 := by decide
/-- [LGT 42.1.a] Sin infracción no hay responsabilidad, aunque haya colaboración. -/
example : ¬ (CausanteDeInfraccion.mk false true 30000).EsResponsableSolidario := by decide
/-- [LGT 42.1.a] Una colaboración que no es activa no hace responsable solidario. -/
example : ¬ (CausanteDeInfraccion.mk true false 30000).EsResponsableSolidario := by decide

/-- [LGT 42.1.a] La colaboración ha de ser activa: el que no causa ni colabora activamente no responde
solidariamente, aunque exista la infracción. -/
theorem la_colaboracion_ha_de_ser_activa (c : CausanteDeInfraccion)
    (h : c.causoOColaboroActivamente = false) : ¬ c.EsResponsableSolidario := by
  intro hc
  simp [CausanteDeInfraccion.EsResponsableSolidario, h] at hc

/-- [LGT 42.1.a] Sin infracción no hay causante ni colaborador que responder: la responsabilidad nace
de la infracción de otro. -/
theorem sin_infraccion_no_hay_causante (c : CausanteDeInfraccion)
    (h : c.hayInfraccionTributaria = false) : ¬ c.EsResponsableSolidario := by
  intro hc
  simp [CausanteDeInfraccion.EsResponsableSolidario, h] at hc

/-- [LGT 42.1.b] Partícipe o cotitular de una entidad del apartado 4 del artículo 35, por las
obligaciones tributarias materiales de la entidad y en proporción a su participación. -/
structure ParticipeDeEntidadArt354 where
  /-- Es partícipe o cotitular de la entidad. -/
  esParticipoOCotitular : Bool := false
  /-- Obligaciones tributarias materiales de la entidad. -/
  obligacionMaterialDeLaEntidad : Centimos := 0
  /-- Porcentaje de participación en la entidad. -/
  porcentajeDeParticipacion : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LGT 42.1.b] Cuota de la obligación material que corresponde al partícipe, en proporción a su
participación. -/
def ParticipeDeEntidadArt354.cuotaSolidaria (p : ParticipeDeEntidadArt354) : Centimos :=
  if p.esParticipoOCotitular then
    aplicarPB p.obligacionMaterialDeLaEntidad p.porcentajeDeParticipacion
  else 0

/-- [LGT 42.1.b] Un partícipe del 60 % de una comunidad de bienes con 1.000 € de obligación responde de
600 €. -/
example : (ParticipeDeEntidadArt354.mk true 100000 6000).cuotaSolidaria = 60000 := by decide
/-- [LGT 42.1.b] Quien no es partícipe ni cotitular no responde por esta letra. -/
example : (ParticipeDeEntidadArt354.mk false 100000 6000).cuotaSolidaria = 0 := by decide
/-- [LGT 42.1.b] Las participaciones del 60 % y del 40 % agotan la obligación material de 1.000 €. -/
example : (ParticipeDeEntidadArt354.mk true 100000 6000).cuotaSolidaria +
    (ParticipeDeEntidadArt354.mk true 100000 4000).cuotaSolidaria = 100000 := by decide

/-- [LGT 42.1.b] La cuota del partícipe es proporcional a su participación y nunca supera la obligación
material de la entidad. -/
theorem la_cuota_del_participante_es_proporcional (p : ParticipeDeEntidadArt354)
    (h : p.esParticipoOCotitular = true) (hp : p.porcentajeDeParticipacion ≤ 10000) :
    p.cuotaSolidaria = aplicarPB p.obligacionMaterialDeLaEntidad p.porcentajeDeParticipacion ∧
      p.cuotaSolidaria ≤ p.obligacionMaterialDeLaEntidad := by
  have hc : p.cuotaSolidaria =
      aplicarPB p.obligacionMaterialDeLaEntidad p.porcentajeDeParticipacion := by
    simp only [ParticipeDeEntidadArt354.cuotaSolidaria, h, ite_true]
  exact ⟨hc, by rw [hc]; exact aplicarPB_le_self _ _ hp⟩

/-- [LGT 42.1.c] [LGT 175.2] Sucesión, por cualquier concepto, en la titularidad o ejercicio de
explotaciones o actividades económicas. -/
structure SucesorDeExplotacion where
  /-- Sucede en la titularidad o ejercicio de la explotación o actividad económica. -/
  sucedeEnLaTitularidadOActividad : Bool := false
  /-- Obligaciones tributarias contraídas por el anterior titular y derivadas de su ejercicio. -/
  obligacionesDelAnteriorTitular : Centimos := 0
  /-- Obligaciones derivadas de la falta de ingreso de retenciones e ingresos a cuenta practicadas o que
  se hubieran debido practicar. -/
  obligacionesPorRetenciones : Centimos := 0
  /-- Sanciones impuestas o que puedan imponerse al anterior titular. -/
  sanciones : Centimos := 0
  /-- Se solicitó el certificado del artículo 175.2. -/
  solicitoCertificado : Bool := false
  /-- Hubo conformidad del titular actual para solicitar el certificado. -/
  conformidadDelTitularActual : Bool := false
  /-- El certificado se expidió en el plazo de tres meses del artículo 175.2. -/
  certificadoEnPlazo : Bool := false
  /-- El certificado menciona deudas. -/
  certificadoMencionaDeudas : Bool := false
  /-- El certificado menciona sanciones. -/
  certificadoMencionaSanciones : Bool := false
  /-- Deudas contenidas en el certificado. -/
  deudasEnElCertificado : Centimos := 0
  /-- Sanciones contenidas en el certificado. -/
  sancionesEnElCertificado : Centimos := 0
  /-- Es adquirente de elementos aislados. -/
  adquiereElementosAislados : Bool := false
  /-- Los elementos aislados permiten la continuación de la explotación o actividad. -/
  losElementosAisladosPermitenLaContinuacion : Bool := false
  /-- La sucesión es por causa de muerte. -/
  esSucesionPorCausaDeMuerte : Bool := false
  /-- Es adquirente de una explotación o actividad de un deudor concursado. -/
  esExplotacionDeDeudorConcursado : Bool := false
  /-- La adquisición tiene lugar en un procedimiento concursal. -/
  adquisicionEnProcedimientoConcursal : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 42.1.c] [LGT 175.2] Se entiende solicitado el certificado cuando se pidió con la conformidad
del titular actual, que el artículo 175.2 exige
(`Criterios.conformidadDelTitularNecesariaParaLimitar`). -/
def SucesorDeExplotacion.certificadoSolicitado (s : SucesorDeExplotacion)
    (c : Criterios := {}) : Bool :=
  s.solicitoCertificado && (s.conformidadDelTitularActual || !c.conformidadDelTitularNecesariaParaLimitar)

/-- [LGT 42.1.c] El supuesto exige suceder en la titularidad o actividad y no ser adquirente de
elementos aislados que no permitan la continuación; tampoco se aplica a la sucesión por causa de muerte,
que se rige por el artículo 39, ni a la adquisición de explotaciones de un deudor concursado en un
procedimiento concursal. -/
def SucesorDeExplotacion.EsResponsableSolidario (s : SucesorDeExplotacion) : Prop :=
  s.sucedeEnLaTitularidadOActividad = true ∧
    (s.adquiereElementosAislados = false ∨
      s.losElementosAisladosPermitenLaContinuacion = true) ∧
    s.esSucesionPorCausaDeMuerte = false ∧
    (s.esExplotacionDeDeudorConcursado = false ∨ s.adquisicionEnProcedimientoConcursal = false)

instance (s : SucesorDeExplotacion) : Decidable s.EsResponsableSolidario :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

/-- [LGT 42.1.c] [LGT 175.2] Deuda exigible al sucesor: con certificado solicitado, solo lo que el
certificado contiene y se expidió en plazo; sin certificado, las obligaciones del anterior titular y las
retenciones e ingresos a cuenta no ingresados. -/
def SucesorDeExplotacion.deudaSolidaria (s : SucesorDeExplotacion) (c : Criterios := {}) : Centimos :=
  if s.certificadoSolicitado c then
    (if s.certificadoEnPlazo && s.certificadoMencionaDeudas then s.deudasEnElCertificado else 0)
  else s.obligacionesDelAnteriorTitular + s.obligacionesPorRetenciones

/-- [LGT 42.1.c] [LGT 175.2] Sanciones exigibles al sucesor: con certificado solicitado, solo las que
el certificado contiene; sin él, las impuestas o que puedan imponerse. -/
def SucesorDeExplotacion.sancionSolidaria (s : SucesorDeExplotacion) (c : Criterios := {}) : Centimos :=
  if s.certificadoSolicitado c then
    (if s.certificadoEnPlazo && s.certificadoMencionaSanciones then s.sancionesEnElCertificado else 0)
  else s.sanciones

/-- [LGT 42.1.c] Adquirente de una explotación con 1.000 € de deuda, 200 € de retenciones y 300 € de
sanciones que pide el certificado del artículo 175.2 sin la conformidad del titular, y obtiene en plazo
un certificado que menciona 500 € de deuda pero ninguna sanción. -/
def sucesorSinConformidadDelTitular : SucesorDeExplotacion where
  sucedeEnLaTitularidadOActividad := true
  obligacionesDelAnteriorTitular := 100000
  obligacionesPorRetenciones := 20000
  sanciones := 30000
  solicitoCertificado := true
  conformidadDelTitularActual := false
  certificadoEnPlazo := true
  certificadoMencionaDeudas := true
  deudasEnElCertificado := 50000

/-- [LGT 42.1.c] Adquirente de una explotación con 1.000 € de deuda, 200 € de retenciones y 300 € de
sanciones que no pide el certificado del artículo 175.2. -/
def sucesorSinCertificado : SucesorDeExplotacion where
  sucedeEnLaTitularidadOActividad := true
  obligacionesDelAnteriorTitular := 100000
  obligacionesPorRetenciones := 20000
  sanciones := 30000

/-- [LGT 42.1.c] El sucesor que no pide el certificado responde de las obligaciones del anterior titular
y de las retenciones no ingresadas. -/
example : sucesorSinCertificado.deudaSolidaria = 120000 := by decide
/-- [LGT 42.1.c] Y de las sanciones. -/
example : sucesorSinCertificado.sancionSolidaria = 30000 := by decide
/-- [LGT 42.1.c] [LGT 175.2] Con el certificado pedido sin la conformidad del titular, la lectura
adoptada entiende que no se solicitó y la responsabilidad alcanza a las sanciones. -/
example : sucesorSinConformidadDelTitular.sancionSolidaria
    { conformidadDelTitularNecesariaParaLimitar := true } = 30000 := by decide
/-- [LGT 42.1.c] [LGT 175.2] Con la otra lectura, el certificado limita la responsabilidad y no alcanza
a las sanciones; la deuda se limita a las que el certificado menciona. -/
example : sucesorSinConformidadDelTitular.deudaSolidaria
    { conformidadDelTitularNecesariaParaLimitar := false } = 50000 ∧
    sucesorSinConformidadDelTitular.sancionSolidaria
      { conformidadDelTitularNecesariaParaLimitar := false } = 0 := by decide

/-- [LGT 42.1.c] Sin certificado solicitado, la responsabilidad alcanza también a las sanciones. -/
theorem sin_certificado_la_responsabilidad_alcanza_las_sanciones (s : SucesorDeExplotacion)
    (c : Criterios) (h : s.certificadoSolicitado c = false) :
    s.sancionSolidaria c = s.sanciones := by
  simp only [SucesorDeExplotacion.sancionSolidaria, h, Bool.false_eq_true, ite_false]

/-- [LGT 42.1.c] [LGT 175.2] Si el certificado no se expidió en plazo, el solicitante queda exento de la
responsabilidad: no queda deuda que exigirle. -/
theorem el_certificado_fuera_de_plazo_exime (s : SucesorDeExplotacion) (c : Criterios)
    (h : s.certificadoSolicitado c = true) (hp : s.certificadoEnPlazo = false) :
    s.deudaSolidaria c = 0 := by
  simp only [SucesorDeExplotacion.deudaSolidaria, h, ite_true, hp, Bool.false_eq_true,
    Bool.false_and, ite_false]

/-- [LGT 42.1.c] [LGT 175.2] Si el certificado se expide sin mencionar deudas, el adquirente queda
exento. -/
theorem el_certificado_sin_deudas_exime (s : SucesorDeExplotacion) (c : Criterios)
    (h : s.certificadoSolicitado c = true) (hd : s.certificadoMencionaDeudas = false) :
    s.deudaSolidaria c = 0 := by
  simp only [SucesorDeExplotacion.deudaSolidaria, h, ite_true, hd, Bool.false_eq_true, Bool.and_false,
    ite_false]

/-- [LGT 42.1.c] [LGT 175.2] Con certificado solicitado, la deuda del sucesor se limita a la contenida
en el certificado. -/
theorem el_certificado_limita_la_deuda (s : SucesorDeExplotacion) (c : Criterios)
    (h : s.certificadoSolicitado c = true) (hp : s.certificadoEnPlazo = true)
    (hd : s.certificadoMencionaDeudas = true) :
    s.deudaSolidaria c = s.deudasEnElCertificado := by
  simp only [SucesorDeExplotacion.deudaSolidaria, h, ite_true, hp, hd, Bool.true_and, ite_true]

/-- [LGT 42.1.c] [LGT 39] La sucesión por causa de muerte se rige por el artículo 39 y no genera la
responsabilidad solidaria de esta letra. -/
theorem la_sucesion_por_causa_de_muerte_va_por_el_art39 (s : SucesorDeExplotacion)
    (h : s.esSucesionPorCausaDeMuerte = true) : ¬ s.EsResponsableSolidario := by
  intro hs
  simp [SucesorDeExplotacion.EsResponsableSolidario, h] at hs

/-- [LGT 42.1.c] El adquirente de elementos aislados no responde, salvo que las adquisiciones permitan la
continuación de la explotación o actividad. -/
theorem los_elementos_aislados_no_generan_responsabilidad (s : SucesorDeExplotacion)
    (h : s.adquiereElementosAislados = true)
    (hc : s.losElementosAisladosPermitenLaContinuacion = false) : ¬ s.EsResponsableSolidario := by
  intro hs
  rcases hs with ⟨-, hh, -⟩
  rcases hh with hh | hh
  · simp [h] at hh
  · simp [hc] at hh

/-- [LGT 42.1.c] La adquisición de una explotación o actividad económica perteneciente a un deudor
concursado, cuando tiene lugar en un procedimiento concursal, no genera la responsabilidad de esta
letra. -/
theorem la_explotacion_concursada_no_genera_responsabilidad (s : SucesorDeExplotacion)
    (h1 : s.esExplotacionDeDeudorConcursado = true)
    (h2 : s.adquisicionEnProcedimientoConcursal = true) : ¬ s.EsResponsableSolidario := by
  intro hs
  rcases hs with ⟨-, -, -, hh⟩
  rcases hh with hh | hh
  · simp [h1] at hh
  · simp [h2] at hh

/-- [LGT 42.1.c] Quien sucede en la titularidad o actividad, no es adquirente de elementos aislados, no
es sucesor por causa de muerte ni compra una explotación concursada en el concurso, es responsable
solidario. -/
theorem el_sucesor_en_la_actividad_es_responsable (s : SucesorDeExplotacion)
    (h1 : s.sucedeEnLaTitularidadOActividad = true) (h2 : s.adquiereElementosAislados = false)
    (h3 : s.esSucesionPorCausaDeMuerte = false)
    (h4 : s.esExplotacionDeDeudorConcursado = false) : s.EsResponsableSolidario :=
  ⟨h1, Or.inl h2, h3, Or.inl h4⟩

/-- [LGT 42.2] Responsabilidad solidaria del apartado 2, hasta el importe del valor de los bienes o
derechos que se hubieran podido embargar o enajenar. -/
structure SupuestoDelApartado2 where
  clase : Supuesto42 := .ocultacionDeBienes
  /-- Deuda tributaria pendiente. -/
  deudaPendiente : Centimos := 0
  /-- Sanciones tributarias. -/
  sanciones : Centimos := 0
  /-- Recargo e interés de demora del período ejecutivo, cuando procedan. -/
  recargoEInteresDelPeriodoEjecutivo : Centimos := 0
  /-- Valor de los bienes o derechos que se hubieran podido embargar o enajenar. -/
  valorDeLosBienes : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 42.2] Importe exigible al responsable del apartado 2: la deuda pendiente, las sanciones y el
recargo e interés de demora del período ejecutivo, hasta el valor de los bienes o derechos que se
hubieran podido embargar o enajenar. -/
def SupuestoDelApartado2.importeExigible (s : SupuestoDelApartado2) : Centimos :=
  minCentimos (s.deudaPendiente + s.sanciones + s.recargoEInteresDelPeriodoEjecutivo)
    s.valorDeLosBienes

/-- [LGT 42.2] Quien oculta bienes por 800 € de deuda, 100 € de sanciones y 50 € de recargos responde
hasta 950 €, pero con bienes por 600 € responde solo de 600 €. -/
example : (SupuestoDelApartado2.mk .ocultacionDeBienes 80000 10000 5000 95000).importeExigible =
    95000 := by decide
example : (SupuestoDelApartado2.mk .ocultacionDeBienes 80000 10000 5000 60000).importeExigible =
    60000 := by decide
/-- [LGT 42.2] Sin bienes que se hubieran podido embargar o enajenar no hay nada que exigir. -/
example : (SupuestoDelApartado2.mk .ocultacionDeBienes 80000 10000 5000 0).importeExigible = 0 := by
  decide

/-- [LGT 42.2] La responsabilidad del apartado 2 nunca supera el valor de los bienes o derechos que se
hubieran podido embargar o enajenar. -/
theorem el_art422_se_limita_al_valor_de_los_bienes (s : SupuestoDelApartado2) :
    s.importeExigible ≤ s.valorDeLosBienes := minCentimos_le_derecha _ _

/-- [LGT 42.2] Si los bienes alcanzan para todo, el responsable responde de la deuda, las sanciones y el
recargo e interés de demora del período ejecutivo. -/
theorem el_art422_incluye_sanciones_y_recargos (s : SupuestoDelApartado2)
    (h : s.deudaPendiente + s.sanciones + s.recargoEInteresDelPeriodoEjecutivo ≤ s.valorDeLosBienes) :
    s.importeExigible =
      s.deudaPendiente + s.sanciones + s.recargoEInteresDelPeriodoEjecutivo := by
  unfold SupuestoDelApartado2.importeExigible
  rw [minCentimos, ite_eq_left h]

/-- [LGT 42.2] Sin bienes o derechos que se hubieran podido embargar o enajenar, el responsable del
apartado 2 no responde de nada. -/
theorem sin_bienes_no_hay_responsabilidad (s : SupuestoDelApartado2)
    (h : s.valorDeLosBienes = 0) : s.importeExigible = 0 := by
  have hle := el_art422_se_limita_al_valor_de_los_bienes s
  rw [h] at hle
  exact Nat.le_zero.mp hle

/-- [LGT 42.3] Las leyes podrán establecer otros supuestos de responsabilidad solidaria distintos de los
previstos en los apartados anteriores. -/
structure OtrosSupuestos42 where
  /-- El supuesto está en los apartados 1 o 2 del artículo 42. -/
  estaEnLosApartadosAnteriores : Bool := false
  /-- Una ley establece el supuesto. -/
  unaLeyLoEstablece : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 42.3] Hay responsabilidad solidaria si el supuesto es de los apartados 1 o 2, o si una ley
establece otro distinto. -/
def OtrosSupuestos42.EsSupuestoDeResponsabilidadSolidaria (o : OtrosSupuestos42) : Prop :=
  o.estaEnLosApartadosAnteriores = true ∨ o.unaLeyLoEstablece = true

instance (o : OtrosSupuestos42) : Decidable o.EsSupuestoDeResponsabilidadSolidaria :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 42.3] Un supuesto que no está en el artículo 42 solo genera responsabilidad solidaria si una ley
lo establece. -/
example : ¬ OtrosSupuestos42.EsSupuestoDeResponsabilidadSolidaria {} := by decide
example : OtrosSupuestos42.EsSupuestoDeResponsabilidadSolidaria { unaLeyLoEstablece := true } := by decide

/-- [LGT 42.3] Fuera de los apartados 1 y 2, la responsabilidad solidaria exige una ley que la
establezca: no basta la voluntad de la Administración. -/
theorem otro_supuesto_exige_ley (o : OtrosSupuestos42)
    (h : o.estaEnLosApartadosAnteriores = false) (ho : o.EsSupuestoDeResponsabilidadSolidaria) :
    o.unaLeyLoEstablece = true := by
  rcases ho with h1 | h2
  · simp [h] at h1
  · exact h2

/-- [LGT 42.4] El procedimiento para declarar y exigir la responsabilidad solidaria es el del artículo
175. -/
structure Procedimiento424 where
  /-- Se ha dictado acto de declaración de responsabilidad. -/
  actoDeDeclaracion : Bool := false
  /-- El acto se ha notificado al responsable. -/
  notificadoAlResponsable : Bool := false
  /-- La responsabilidad se declaró y notificó antes del vencimiento del período voluntario de pago
  original de la deuda que se deriva. -/
  declaradaAntesDelVencimientoDelPeriodoVoluntario : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 42.4] La responsabilidad se exige con el acto de declaración notificado al responsable; si se
declaró y notificó antes del vencimiento del período voluntario, basta requerirle el pago una vez
transcurrido. -/
def Procedimiento424.Exigible (p : Procedimiento424) : Prop :=
  p.actoDeDeclaracion = true ∧ p.notificadoAlResponsable = true

instance (p : Procedimiento424) : Decidable p.Exigible := inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 42.4] Declarada y notificada la responsabilidad, el pago es exigible. -/
example : (Procedimiento424.mk true true false).Exigible := by decide
/-- [LGT 42.4] Sin notificación al responsable no se le puede exigir el pago. -/
example : ¬ (Procedimiento424.mk true false true).Exigible := by decide

/-- [LGT 42.4] La declaración de responsabilidad se notifica al responsable: sin notificación no hay
exigibilidad, aunque el acto se haya dictado. -/
theorem sin_notificacion_no_se_exige_al_solidario (p : Procedimiento424)
    (h : p.notificadoAlResponsable = false) : ¬ p.Exigible := by
  intro hp
  simp [Procedimiento424.Exigible, h] at hp

/-! ## Responsables subsidiarios (art. 43) -/

/-- [LGT 43.1] [LGT 43.1.a] [LGT 42.1.a] Administradores de hecho o de derecho de personas jurídicas
que han cometido infracciones tributarias, sin perjuicio de la responsabilidad solidaria que a esos
mismos hechos anuda la letra a) del apartado 1 del artículo 42. -/
structure AdministradorPorInfraccion where
  /-- Es administrador de hecho o de derecho. -/
  esAdministradorDeHechoODerecho : Bool := false
  /-- La persona jurídica ha cometido infracciones tributarias. -/
  laPersonaJuridicaCometioInfracciones : Bool := false
  /-- No realizó los actos necesarios que sean de su incumbencia para el cumplimiento de los deberes
  tributarios. -/
  noRealizoLosActosNecesarios : Bool := false
  /-- Consintió el incumplimiento por quienes de él dependan. -/
  consintioElIncumplimientoPorQuienesDeElDependan : Bool := false
  /-- Adoptó acuerdos que posibilitasen las infracciones. -/
  adoptoAcuerdosQuePosibilitaronLasInfracciones : Bool := false
  /-- Deuda tributaria de la persona jurídica. -/
  deudaTributaria : Centimos := 0
  /-- Sanción impuesta a la persona jurídica. -/
  sancion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 43.1.a] Es responsable subsidiario el administrador de hecho o de derecho de una persona
jurídica que cometió infracciones cuando no hizo lo necesario, consintió el incumplimiento de sus
dependientes o adoptó acuerdos que las posibilitaron. -/
def AdministradorPorInfraccion.esResponsable (a : AdministradorPorInfraccion) : Bool :=
  a.esAdministradorDeHechoODerecho && a.laPersonaJuridicaCometioInfracciones &&
    (a.noRealizoLosActosNecesarios || a.consintioElIncumplimientoPorQuienesDeElDependan ||
      a.adoptoAcuerdosQuePosibilitaronLasInfracciones)

/-- [LGT 43.1.a] Versión proposicional de `esResponsable`. -/
def AdministradorPorInfraccion.EsResponsableSubsidiario (a : AdministradorPorInfraccion) : Prop :=
  a.esResponsable = true

instance (a : AdministradorPorInfraccion) : Decidable a.EsResponsableSubsidiario :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 41.4] [LGT 43.1.a] La responsabilidad del administrador se extiende también a las sanciones. -/
def AdministradorPorInfraccion.deudaExigible (a : AdministradorPorInfraccion) : Centimos :=
  if a.esResponsable then a.deudaTributaria + a.sancion else 0

/-- [LGT 43.1.a] El administrador que consintió el incumplimiento responde de la deuda y de la sanción. -/
example : (AdministradorPorInfraccion.mk true true false true false 100000 30000).deudaExigible =
    130000 := by decide
/-- [LGT 43.1.a] Sin infracción de la persona jurídica no hay responsabilidad del administrador. -/
example : ¬ (AdministradorPorInfraccion.mk true false true true true 100000 30000).EsResponsableSubsidiario :=
  by decide
/-- [LGT 43.1.a] Quien no es administrador de hecho ni de derecho no responde por esta letra. -/
example : (AdministradorPorInfraccion.mk false true true true true 100000 30000).deudaExigible = 0 :=
  by decide

/-- [LGT 41.4] [LGT 43.1.a] Composición de las dos reglas: el administrador derivado por la letra a)
responde de la sanción de 10.000 € impuesta a la persona jurídica y, como da su conformidad a la
propuesta de declaración de responsabilidad e ingresa en plazo sin recurrir, se le aplican las
reducciones del 30 por ciento del artículo 188.1.b) y del 40 por ciento del artículo 188.3, de modo que
la sanción derivada queda en 4.200 €. -/
example :
    (AdministradorPorInfraccion.mk true true true false false 0 1000000).EsResponsableSubsidiario ∧
      (DerivacionDeSancion.mk 1000000 true true true false false).deudaDerivada = 420000 := by
  decide

/-- [LGT 43.1.a] Cualquiera de las tres conductas del administrador basta para hacerle responsable
subsidiario, siempre que la persona jurídica haya cometido la infracción. -/
theorem cualquier_conducta_del_administrador_basta (a : AdministradorPorInfraccion)
    (h1 : a.esAdministradorDeHechoODerecho = true)
    (h2 : a.laPersonaJuridicaCometioInfracciones = true)
    (h3 : a.noRealizoLosActosNecesarios = true) : a.esResponsable = true := by
  simp [AdministradorPorInfraccion.esResponsable, h1, h2, h3]

/-- [LGT 41.4] [LGT 43.1.a] La responsabilidad del administrador por infracción alcanza a la sanción. -/
theorem el_administrador_responde_de_la_sancion (a : AdministradorPorInfraccion)
    (h : a.esResponsable = true) : a.deudaExigible = a.deudaTributaria + a.sancion := by
  simp only [AdministradorPorInfraccion.deudaExigible, h, ite_true]

/-- [LGT 43.1.b] Administradores de hecho o de derecho de personas jurídicas que han cesado en sus
actividades. -/
structure AdministradorPorCese where
  /-- Es administrador de hecho o de derecho. -/
  esAdministradorDeHechoODerecho : Bool := false
  /-- La persona jurídica ha cesado en sus actividades. -/
  laPersonaJuridicaCesoEnSusActividades : Bool := false
  /-- Obligaciones tributarias devengadas y pendientes en el momento del cese. -/
  obligacionesDevengadasPendientesAlCese : Centimos := 0
  /-- No hizo lo necesario para el pago de las obligaciones. -/
  noHizoLoNecesarioParaElPago : Bool := false
  /-- Adoptó acuerdos o tomó medidas causantes del impago. -/
  adoptoAcuerdosOTomoMedidasCausantesDelImpago : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 43.1.b] Es responsable subsidiario el administrador de una persona jurídica que cesó en sus
actividades por las obligaciones devengadas pendientes al cese, si no hizo lo necesario para su pago o
adoptó acuerdos o medidas causantes del impago. -/
def AdministradorPorCese.esResponsable (a : AdministradorPorCese) : Bool :=
  a.esAdministradorDeHechoODerecho && a.laPersonaJuridicaCesoEnSusActividades &&
    (a.noHizoLoNecesarioParaElPago || a.adoptoAcuerdosOTomoMedidasCausantesDelImpago)

/-- [LGT 43.1.b] Versión proposicional de `esResponsable`. -/
def AdministradorPorCese.EsResponsableSubsidiario (a : AdministradorPorCese) : Prop :=
  a.esResponsable = true

instance (a : AdministradorPorCese) : Decidable a.EsResponsableSubsidiario :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 43.1.b] Deuda exigible al administrador por el cese: las obligaciones devengadas pendientes al
cese. La letra b) no menciona las sanciones, de modo que no se extiende a ellas ([LGT 41.4]). -/
def AdministradorPorCese.deudaExigible (a : AdministradorPorCese) : Centimos :=
  if a.esResponsable then a.obligacionesDevengadasPendientesAlCese else 0

/-- [LGT 43.1.b] El administrador que no hizo lo necesario para el pago responde de lo pendiente al
cese. -/
example : (AdministradorPorCese.mk true true 80000 true false).deudaExigible = 80000 := by decide
/-- [LGT 43.1.b] Si la persona jurídica no cesó en sus actividades, la letra b) no se aplica. -/
example : ¬ (AdministradorPorCese.mk true false 80000 true true).EsResponsableSubsidiario := by decide

/-- [LGT 41.4] [LGT 43.1.a] [LGT 43.1.b] El administrador por infracción responde también de la
sanción; el del cese no, porque la letra b) no la menciona y rige el artículo 41.4. -/
theorem el_cese_no_alcanza_a_las_sanciones :
    (AdministradorPorInfraccion.mk true true true false false 100000 30000).deudaExigible = 130000 ∧
      (AdministradorPorCese.mk true true 100000 true false).deudaExigible = 100000 := by decide

/-- [LGT 43.1.c] Integrantes de la administración concursal y liquidadores de sociedades y entidades. -/
structure AdministracionConcursal where
  /-- Es integrante de la administración concursal o liquidador. -/
  esIntegranteDeLaAdministracionConcursalOLiquidador : Bool := false
  /-- Realizó las gestiones necesarias para el íntegro cumplimiento de las obligaciones anteriores. -/
  realizoLasGestionesNecesarias : Bool := false
  /-- Obligaciones tributarias devengadas con anterioridad e imputables a los obligados. -/
  obligacionesAnteriores : Centimos := 0
  /-- Obligaciones tributarias y sanciones posteriores a dichas situaciones. -/
  obligacionesYSancionesPosteriores : Centimos := 0
  /-- Tiene atribuidas funciones de administración. -/
  tieneAtribuidasFuncionesDeAdministracion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 43.1.c] Obligaciones anteriores exigibles: las devengadas con anterioridad si no se realizaron
las gestiones necesarias para su íntegro cumplimiento. -/
def AdministracionConcursal.obligacionesAnterioresExigibles
    (a : AdministracionConcursal) : Centimos :=
  if a.esIntegranteDeLaAdministracionConcursalOLiquidador && !a.realizoLasGestionesNecesarias then
    a.obligacionesAnteriores
  else 0

/-- [LGT 43.1.c] Obligaciones y sanciones posteriores exigibles: se responde de ellas como administrador
cuando se tienen atribuidas funciones de administración. -/
def AdministracionConcursal.obligacionesPosterioresExigibles
    (a : AdministracionConcursal) : Centimos :=
  if a.esIntegranteDeLaAdministracionConcursalOLiquidador && a.tieneAtribuidasFuncionesDeAdministracion
  then a.obligacionesYSancionesPosteriores
  else 0

/-- [LGT 43.1.c] Deuda exigible al integrante de la administración concursal o al liquidador. -/
def AdministracionConcursal.deudaExigible (a : AdministracionConcursal) : Centimos :=
  a.obligacionesAnterioresExigibles + a.obligacionesPosterioresExigibles

/-- [LGT 43.1.c] El liquidador que no realizó las gestiones necesarias responde de las obligaciones
anteriores y, con funciones de administración, de las posteriores y de sus sanciones. -/
example : (AdministracionConcursal.mk true false 40000 60000 true).deudaExigible = 100000 := by decide
/-- [LGT 43.1.c] Si realizó las gestiones necesarias y no tiene funciones de administración, no responde
de nada. -/
example : (AdministracionConcursal.mk true true 40000 60000 false).deudaExigible = 0 := by decide
/-- [LGT 43.1.c] Con funciones de administración pero sin gestiones anteriores, responde de las
posteriores. -/
example : (AdministracionConcursal.mk true false 0 60000 true).deudaExigible = 60000 := by decide

/-- [LGT 43.1.c] Las obligaciones anteriores no dependen de que se tengan funciones de administración: el
texto solo condiciona así las posteriores. -/
theorem las_anteriores_no_dependen_de_las_funciones (a : AdministracionConcursal) (b : Bool) :
    ({ a with tieneAtribuidasFuncionesDeAdministracion := b }).obligacionesAnterioresExigibles =
      a.obligacionesAnterioresExigibles := rfl

/-- [LGT 43.1.c] Las obligaciones y sanciones posteriores solo se exigen cuando se tienen atribuidas
funciones de administración. -/
theorem las_posteriores_exigen_funciones_de_administracion (a : AdministracionConcursal)
    (h : a.tieneAtribuidasFuncionesDeAdministracion = false) :
    a.obligacionesPosterioresExigibles = 0 := by
  simp [AdministracionConcursal.obligacionesPosterioresExigibles, h]

/-- [LGT 43.1.d] [LGT 79.1] [LGT 79.2] Adquirentes de bienes afectos por ley al pago de la deuda
tributaria. -/
structure AdquirenteDeBienAfecto where
  /-- El bien está afecto por ley al pago de la deuda tributaria. -/
  elBienEstaAfectoPorLey : Bool := false
  /-- Valor del bien o derecho adquirido. -/
  valorDelBien : Centimos := 0
  /-- Deuda tributaria pendiente. -/
  deudaPendiente : Centimos := 0
  /-- Es un tercero protegido por la fe pública registral. -/
  terceroProtegidoPorLaFePublicaRegistral : Bool := false
  /-- Justifica la adquisición con buena fe y justo título en establecimiento mercantil o industrial,
  tratándose de bienes muebles no inscribibles. -/
  adquiereDeBuenaFeYJustoTitulo : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 43.1.d] [LGT 79.1] Responsabilidad del adquirente, que responde con los bienes adquiridos hasta
su valor; no se aplica al tercero protegido por la fe pública registral ni al adquirente de buena fe y
justo título de bienes muebles no inscribibles ([LGT 79.2]). -/
def AdquirenteDeBienAfecto.deudaExigible (a : AdquirenteDeBienAfecto) : Centimos :=
  if a.elBienEstaAfectoPorLey && !a.terceroProtegidoPorLaFePublicaRegistral &&
      !a.adquiereDeBuenaFeYJustoTitulo then
    minCentimos a.deudaPendiente a.valorDelBien
  else 0

/-- [LGT 43.1.d] El adquirente de un bien afecto de 300 € con una deuda de 1.000 € responde de 300 €. -/
example : (AdquirenteDeBienAfecto.mk true 30000 100000 false false).deudaExigible = 30000 := by decide
/-- [LGT 43.1.d] [LGT 79.2] El tercero protegido por la fe pública registral no responde. -/
example : (AdquirenteDeBienAfecto.mk true 30000 100000 true false).deudaExigible = 0 := by decide
/-- [LGT 43.1.d] Un bien no afecto por ley no genera esta responsabilidad. -/
example : (AdquirenteDeBienAfecto.mk false 30000 100000 false false).deudaExigible = 0 := by decide

/-- [LGT 43.1.d] [LGT 79.1] El adquirente responde con los bienes adquiridos y nunca por más de su
valor. -/
theorem el_adquirente_responde_hasta_el_valor_del_bien (a : AdquirenteDeBienAfecto) :
    a.deudaExigible ≤ a.valorDelBien := by
  unfold AdquirenteDeBienAfecto.deudaExigible
  by_cases h : a.elBienEstaAfectoPorLey && !a.terceroProtegidoPorLaFePublicaRegistral &&
      !a.adquiereDeBuenaFeYJustoTitulo
  · rw [ite_eq_left h]
    exact minCentimos_le_derecha _ _
  · rw [ite_eq_right h]
    exact Nat.zero_le _

/-- [LGT 43.1.e] Representantes aduaneros que actúan en nombre y por cuenta de sus comitentes. -/
structure RepresentanteAduanero where
  /-- Actúa en nombre y por cuenta de sus comitentes. -/
  actuaEnNombreYPorCuentaDeSusComitentes : Bool := false
  /-- Deuda tributaria total derivada de la actuación. -/
  deudaTributaria : Centimos := 0
  /-- Parte de esa deuda que es deuda aduanera. -/
  deudaAduanera : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 43.1.e] La responsabilidad del representante aduanero no alcanza a la deuda aduanera. -/
def RepresentanteAduanero.deudaExigible (r : RepresentanteAduanero) : Centimos :=
  if r.actuaEnNombreYPorCuentaDeSusComitentes then
    restarSinNegativo r.deudaTributaria r.deudaAduanera
  else 0

/-- [LGT 43.1.e] De una deuda de 1.000 € de la que 700 € son aduaneros, el representante responde de
300 €. -/
example : (RepresentanteAduanero.mk true 100000 70000).deudaExigible = 30000 := by decide
/-- [LGT 43.1.e] Si toda la deuda es aduanera, no responde de nada. -/
example : (RepresentanteAduanero.mk true 100000 100000).deudaExigible = 0 := by decide
/-- [LGT 43.1.e] Si actúa en nombre propio, no es representante de sus comitentes. -/
example : (RepresentanteAduanero.mk false 100000 0).deudaExigible = 0 := by decide

/-- [LGT 43.1.e] La responsabilidad del representante aduanero nunca alcanza a la deuda aduanera. -/
theorem el_representante_no_responde_de_la_deuda_aduanera (r : RepresentanteAduanero) :
    r.deudaExigible ≤ restarSinNegativo r.deudaTributaria r.deudaAduanera := by
  unfold RepresentanteAduanero.deudaExigible
  by_cases h : r.actuaEnNombreYPorCuentaDeSusComitentes
  · rw [ite_eq_left h]
    exact Nat.le_refl _
  · rw [ite_eq_right h]
    exact Nat.zero_le _

/-- [LGT 43.1.f] Plazo de validez del certificado de estar al corriente de obligaciones tributarias:
doce meses. -/
def mesesDeValidezDelCertificado : Nat := 12

/-- [LGT 43.1.f] Plazo para emitir o denegar el certificado de estar al corriente: tres días desde la
solicitud. -/
def plazoDeEmisionDelCertificado : Nat := 3

/-- [LGT 43.1.f] Factura correspondiente a la contratación o subcontratación. -/
structure Factura where
  /-- Importe del pago. -/
  importe : Centimos := 0
  /-- Se aportó al pagador el certificado de estar al corriente para esta factura. -/
  certificadoAportado : Bool := false
  /-- Meses transcurridos desde la emisión del certificado aportado hasta el pago. -/
  mesesDesdeElCertificado : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 43.1.f] La factura queda cubierta si se aportó un certificado emitido durante los doce meses
anteriores a su pago. -/
def Factura.cubiertaPorElCertificado (f : Factura) : Bool :=
  f.certificadoAportado && f.mesesDesdeElCertificado < mesesDeValidezDelCertificado

/-- [LGT 43.1.f] Importe del pago por el que responde el pagador: el de las facturas sin certificado o
con certificado de más de doce meses. -/
def Factura.importeSinCobertura (f : Factura) : Centimos :=
  if f.cubiertaPorElCertificado then 0 else f.importe

/-- [LGT 43.1.f] Contratación o subcontratación de la ejecución de obras o de la prestación de servicios
correspondientes a la actividad económica principal. -/
structure ContratoDeObra where
  /-- Contrata o subcontrata la ejecución de obras o la prestación de servicios. -/
  contrataOSubcontrata : Bool := false
  /-- La obra o servicio corresponde a su actividad económica principal. -/
  correspondeASuActividadEconomicaPrincipal : Bool := false
  /-- Obligaciones tributarias repercutibles o retenibles en la parte que corresponde a la obra o
  servicio. -/
  obligacionesQueCorrespondenALaContratacion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 43.1.f] La letra f) exige contratar o subcontratar obras o servicios de la actividad económica
principal del pagador. -/
def ContratoDeObra.esDelArt431f (c : ContratoDeObra) : Bool :=
  c.contrataOSubcontrata && c.correspondeASuActividadEconomicaPrincipal

/-- [LGT 43.1.f] Deuda exigible al pagador: los pagos realizados sin certificado o con certificado de
más de doce meses, sin superar las obligaciones repercutibles o retenibles de la obra o servicio. -/
def ContratoDeObra.deudaExigible (c : ContratoDeObra) (facturas : List Factura) : Centimos :=
  if c.esDelArt431f then
    minCentimos ((facturas.map Factura.importeSinCobertura).sum)
      c.obligacionesQueCorrespondenALaContratacion
  else 0

/-- [LGT 43.1.f] Emisión del certificado de estar al corriente: la Administración lo emite o lo deniega
en el plazo de tres días. -/
def emisionDelCertificadoEnPlazo (dias : Nat) : Prop :=
  dias ≤ plazoDeEmisionDelCertificado

instance (dias : Nat) : Decidable (emisionDelCertificadoEnPlazo dias) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 43.1.f] Un certificado aportado hace once meses cubre la factura. -/
example : (Factura.mk 100000 true 11).cubiertaPorElCertificado = true := by decide
/-- [LGT 43.1.f] Uno aportado hace doce meses ya no la cubre: el período de doce meses ha transcurrido. -/
example : (Factura.mk 100000 true 12).cubiertaPorElCertificado = false := by decide
/-- [LGT 43.1.f] Sin certificado, el pago queda sin cobertura. -/
example : (Factura.mk 100000 false 1).importeSinCobertura = 100000 := by decide
/-- [LGT 43.1.f] El certificado emitido al tercer día está en plazo y el del cuarto no. -/
example : emisionDelCertificadoEnPlazo 3 ∧ ¬ emisionDelCertificadoEnPlazo 4 := by decide

/-- [LGT 43.1.f] Contratación de obra de la actividad principal con dos facturas de 1.000 € y 500 €, la
primera con certificado de hace once meses y la segunda sin certificado. -/
def contratoConDosFacturas : ContratoDeObra where
  contrataOSubcontrata := true
  correspondeASuActividadEconomicaPrincipal := true
  obligacionesQueCorrespondenALaContratacion := 200000

/-- [LGT 43.1.f] Las facturas del contrato anterior. -/
def facturasDelContrato : List Factura :=
  [{ importe := 100000, certificadoAportado := true, mesesDesdeElCertificado := 11 },
   { importe := 50000, certificadoAportado := false, mesesDesdeElCertificado := 0 }]

/-- [LGT 43.1.f] El pagador responde del pago sin certificado (500 €) y no del cubierto (1.000 €). -/
example : contratoConDosFacturas.deudaExigible facturasDelContrato = 50000 := by decide
/-- [LGT 43.1.f] Si todas las facturas quedan cubiertas, no hay responsabilidad. -/
example : contratoConDosFacturas.deudaExigible [Factura.mk 100000 true 1] = 0 := by decide
/-- [LGT 43.1.f] La responsabilidad no supera las obligaciones repercutibles de la obra contratada. -/
example : contratoConDosFacturas.deudaExigible [Factura.mk 300000 false 0] = 200000 := by decide
/-- [LGT 43.1.f] Si la obra no corresponde a la actividad económica principal, no se aplica la letra
f). -/
example : ({ contratoConDosFacturas with correspondeASuActividadEconomicaPrincipal := false }).deudaExigible
    facturasDelContrato = 0 := by decide

/-- [LGT 43.1.f] La responsabilidad se limita a los pagos sin certificado o con certificado caducado:
una factura con certificado de menos de doce meses no genera responsabilidad. -/
theorem el_certificado_cubre_la_factura (f : Factura) (h : f.certificadoAportado = true)
    (hm : f.mesesDesdeElCertificado < 12) : f.importeSinCobertura = 0 := by
  have hc : f.cubiertaPorElCertificado = true := by
    simp [Factura.cubiertaPorElCertificado, mesesDeValidezDelCertificado, h, hm]
  simp only [Factura.importeSinCobertura, hc, ite_true]

/-- [LGT 43.1.f] Transcurridos los doce meses desde el certificado sin renovarlo, el pago queda sin
cobertura. -/
theorem el_certificado_caducado_deja_el_pago_sin_cobertura (f : Factura)
    (hm : 12 ≤ f.mesesDesdeElCertificado) : f.importeSinCobertura = f.importe := by
  have hc : f.cubiertaPorElCertificado = false := by
    simp [Factura.cubiertaPorElCertificado, mesesDeValidezDelCertificado, Nat.not_lt.mpr hm]
  simp only [Factura.importeSinCobertura, hc, Bool.false_eq_true, ite_false]

/-- [LGT 43.1.f] La responsabilidad del pagador nunca supera las obligaciones repercutibles o retenibles
que corresponden a la obra o servicio contratado. -/
theorem el_pagador_no_responde_mas_alla_de_la_obra (c : ContratoDeObra) (fs : List Factura) :
    c.deudaExigible fs ≤ c.obligacionesQueCorrespondenALaContratacion := by
  unfold ContratoDeObra.deudaExigible
  by_cases h : c.esDelArt431f
  · rw [ite_eq_left h]
    exact minCentimos_le_derecha _ _
  · rw [ite_eq_right h]
    exact Nat.zero_le _

/-- [LGT 43.1.g] [LGT 43.1.h] Dirección del levantamiento del velo: se controla una persona jurídica o
se es controlado por el obligado tributario. -/
inductive DireccionDelVelo where
  /-- [LGT 43.1.g] Control efectivo sobre personas jurídicas. -/
  | controlaLaPersonaJuridica
  /-- [LGT 43.1.h] Persona o entidad controlada por los obligados tributarios. -/
  | esControladaPorElObligadoTributario
  deriving Repr, DecidableEq

/-- [LGT 43.1.g] [LGT 43.1.h] Supuesto de levantamiento del velo. -/
structure LevantamientoDelVelo where
  direccion : DireccionDelVelo := .controlaLaPersonaJuridica
  /-- Control efectivo, total o parcial, directo o indirecto. -/
  controlEfectivoTotalOParcial : Bool := false
  /-- Voluntad rectora común. -/
  voluntadRectoraComun : Bool := false
  /-- La persona jurídica o entidad fue creada o utilizada de forma abusiva o fraudulenta para eludir la
  responsabilidad patrimonial universal frente a la Hacienda Pública. -/
  creadaOUtilizadaDeFormaAbusivaOFraudulenta : Bool := false
  /-- Unicidad de personas o esferas económicas. -/
  unicidadDePersonasOEsferasEconomicas : Bool := false
  /-- Confusión o desviación patrimonial. -/
  confusionODesviacionPatrimonial : Bool := false
  /-- Obligaciones tributarias de la persona jurídica o del obligado. -/
  deudaTributaria : Centimos := 0
  /-- Sanciones de la persona jurídica o del obligado. -/
  sancion : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 43.1.g] [LGT 43.1.h] Es responsable subsidiario quien tiene el control efectivo o una voluntad
rectora común, cuando consta el uso abusivo o fraudulento y concurre unicidad de personas o esferas
económicas o confusión o desviación patrimonial. -/
def LevantamientoDelVelo.esResponsable (v : LevantamientoDelVelo) : Bool :=
  (v.controlEfectivoTotalOParcial || v.voluntadRectoraComun) &&
    v.creadaOUtilizadaDeFormaAbusivaOFraudulenta &&
      (v.unicidadDePersonasOEsferasEconomicas || v.confusionODesviacionPatrimonial)

/-- [LGT 43.1.g] [LGT 43.1.h] Deuda exigible por el levantamiento del velo: las obligaciones y las
sanciones, en las dos direcciones de la letra g) y de la letra h). -/
def LevantamientoDelVelo.deudaExigible (v : LevantamientoDelVelo) : Centimos :=
  if v.esResponsable then v.deudaTributaria + v.sancion else 0

/-- [LGT 43.1.g] El control efectivo con uso fraudulento y confusión patrimonial hace responder de la
deuda y de la sanción. -/
example : (LevantamientoDelVelo.mk .controlaLaPersonaJuridica true false true false true 100000 30000).deudaExigible =
    130000 := by decide
/-- [LGT 43.1.h] La misma responsabilidad en la dirección inversa. -/
example : (LevantamientoDelVelo.mk .esControladaPorElObligadoTributario false true true true false 100000 30000).deudaExigible =
    130000 := by decide
/-- [LGT 43.1.g] Sin acreditar el uso abusivo o fraudulento no hay levantamiento del velo. -/
example : (LevantamientoDelVelo.mk .controlaLaPersonaJuridica true true false true true 100000 30000).deudaExigible =
    0 := by decide
/-- [LGT 43.1.h] Sin unicidad ni confusión patrimonial tampoco. -/
example : (LevantamientoDelVelo.mk .esControladaPorElObligadoTributario true true true false false 100000 30000).deudaExigible =
    0 := by decide

/-- [LGT 43.1.g] [LGT 43.1.h] Las dos letras alcanzan a las sanciones: con el supuesto acreditado, el
responsable responde también de ellas. -/
theorem el_velo_alcanza_a_las_sanciones (v : LevantamientoDelVelo) (h : v.esResponsable = true) :
    v.deudaExigible = v.deudaTributaria + v.sancion := by
  simp only [LevantamientoDelVelo.deudaExigible, h, ite_true]

/-- [LGT 43.1.g] [LGT 43.1.h] El levantamiento del velo exige el uso abusivo o fraudulento acreditado: sin
él, ni el control ni la voluntad rectora común bastan. -/
theorem sin_uso_abusivo_no_hay_velo (v : LevantamientoDelVelo)
    (h : v.creadaOUtilizadaDeFormaAbusivaOFraudulenta = false) : v.esResponsable = false := by
  simp [LevantamientoDelVelo.esResponsable, h]

/-- [LGT 43.2] Autoliquidación de un año natural a efectos de la reiteración del apartado 2. -/
structure Autoliquidacion432 where
  /-- Se presentó la autoliquidación. -/
  presentada : Bool := false
  /-- Hubo solicitud de aplazamiento o fraccionamiento. -/
  conSolicitudDeAplazamientoOFraccionamiento : Bool := false
  /-- Se dictó resolución de concesión. -/
  conResolucionDeConcesion : Bool := false
  /-- La concesión fue con garantía debidamente formalizada. -/
  concedidaConGarantiaDebidamenteFormalizada : Bool := false
  /-- Se incumplió después el aplazamiento o fraccionamiento concedido. -/
  incumplidaDespues : Bool := false
  /-- Cuota a ingresar autoliquidada. -/
  cuotaAIngresar : Centimos := 0
  /-- Ingreso, total o parcial, realizado con la autoliquidación. -/
  ingresoRealizado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LGT 43.2] No se computan las autoliquidaciones con solicitud de aplazamiento o fraccionamiento y
resolución de concesión, salvo incumplimiento posterior, y en ningún caso las concedidas con garantía
debidamente formalizada. -/
def Autoliquidacion432.computa (a : Autoliquidacion432) : Bool :=
  !(a.conSolicitudDeAplazamientoOFraccionamiento && a.conResolucionDeConcesion &&
    (a.concedidaConGarantiaDebidamenteFormalizada || !a.incumplidaDespues))

/-- [LGT 43.2] Autoliquidaciones que se computan en el año natural. -/
def computables432 (als : List Autoliquidacion432) : List Autoliquidacion432 :=
  als.filter Autoliquidacion432.computa

/-- [LGT 43.2] Autoliquidaciones que corresponderían en el año natural, computables. -/
def autoliquidacionesQueCorresponden432 (als : List Autoliquidacion432) : Nat :=
  (computables432 als).length

/-- [LGT 43.2] Ingresos del año natural en las autoliquidaciones computables. -/
def ingresosDelAnio432 (als : List Autoliquidacion432) : Centimos :=
  ((computables432 als).map (fun a => a.ingresoRealizado)).sum

/-- [LGT 43.2] Sumatorio de las cuotas a ingresar autoliquidadas computables. -/
def sumatorioCuotas432 (als : List Autoliquidacion432) : Centimos :=
  ((computables432 als).map (fun a => a.cuotaAIngresar)).sum

/-- [LGT 43.2] Se considera que la presentación se ha realizado sin ingreso cuando, aun existiendo
ingresos parciales, el importe total de los ingresos del año natural no supera el 25 por ciento del
sumatorio de las cuotas a ingresar autoliquidadas. -/
def sinIngresoPorReglaDel25 (als : List Autoliquidacion432) : Prop :=
  100 * ingresosDelAnio432 als ≤ 25 * sumatorioCuotas432 als

instance (als : List Autoliquidacion432) : Decidable (sinIngresoPorReglaDel25 als) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- [LGT 43.2] Autoliquidaciones computables que se entienden presentadas sin ingreso: las que no
ingresaron nada y, por la regla del 25 por ciento, las de ingreso parcial que no superan ese umbral. -/
def presentadasSinIngreso432 (als : List Autoliquidacion432) : Nat :=
  (computables432 als).countP
    (fun a => a.presentada && (a.ingresoRealizado = 0 || sinIngresoPorReglaDel25 als))

/-- [LGT 43.2] Hay reiteración cuando en un mismo año natural se han presentado sin ingreso, de forma
sucesiva o discontinua, la mitad o más de las autoliquidaciones que corresponderían. -/
def hayReiteracion432 (als : List Autoliquidacion432) : Prop :=
  0 < autoliquidacionesQueCorresponden432 als ∧
    2 * presentadasSinIngreso432 als ≥ autoliquidacionesQueCorresponden432 als

instance (als : List Autoliquidacion432) : Decidable (hayReiteracion432 als) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 43.2] Objeto de la responsabilidad del apartado 2. -/
structure Responsabilidad432 where
  /-- Existe continuidad en el ejercicio de la actividad. -/
  hayContinuidadEnElEjercicioDeLaActividad : Bool := false
  /-- Puede acreditarse que la presentación no obedece a una intención real de cumplir. -/
  puedeAcreditarseLaFaltaDeIntencionReal : Bool := false
  /-- Se presume la falta de intención real porque se satisficieron créditos de terceros de titularidad
  de terceros de vencimiento posterior y no preferentes a los créditos tributarios. -/
  presuncionDeFaltaDeIntencionReal : Bool := false
  /-- Autoliquidaciones del año natural. -/
  autoliquidaciones : List Autoliquidacion432 := []
  deriving Repr, DecidableEq

/-- [LGT 43.2] La falta de intención real de cumplir se acredita o se presume. -/
def Responsabilidad432.seAcreditaLaFaltaDeIntencionReal (r : Responsabilidad432) : Bool :=
  r.puedeAcreditarseLaFaltaDeIntencionReal || r.presuncionDeFaltaDeIntencionReal

/-- [LGT 43.2] Son responsables subsidiarios los administradores de hecho o de derecho de las personas
jurídicas obligadas a efectuar la declaración e ingreso cuando, existiendo continuidad en el ejercicio
de la actividad, la presentación de autoliquidaciones sin ingreso sea reiterativa y pueda acreditarse
que no obedece a una intención real de cumplir la obligación. -/
def Responsabilidad432.EsResponsableSubsidiario (r : Responsabilidad432) : Prop :=
  r.hayContinuidadEnElEjercicioDeLaActividad = true ∧
    r.seAcreditaLaFaltaDeIntencionReal = true ∧ hayReiteracion432 r.autoliquidaciones

instance (r : Responsabilidad432) : Decidable r.EsResponsableSubsidiario :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 43.2] Autoliquidación mensual de 1.000 € presentada sin ningún ingreso. -/
def autoliquidacionSinIngreso432 : Autoliquidacion432 :=
  { presentada := true, cuotaAIngresar := 100000 }

/-- [LGT 43.2] Autoliquidación mensual de 1.000 € con un ingreso parcial de 250 €, el 25 por ciento. -/
def autoliquidacionConIngresoParcial432 : Autoliquidacion432 :=
  { presentada := true, cuotaAIngresar := 100000, ingresoRealizado := 25000 }

/-- [LGT 43.2] Autoliquidación mensual de 1.000 € con un ingreso parcial de 600 €. -/
def autoliquidacionConIngresoAlto432 : Autoliquidacion432 :=
  { presentada := true, cuotaAIngresar := 100000, ingresoRealizado := 60000 }

/-- [LGT 43.2] Autoliquidación mensual de 1.000 € ingresada íntegramente. -/
def autoliquidacionIngresada432 : Autoliquidacion432 :=
  { presentada := true, cuotaAIngresar := 100000, ingresoRealizado := 100000 }

/-- [LGT 43.2] Autoliquidación con aplazamiento concedido, sin garantía, que se cumplió. -/
def autoliquidacionAplazadaCumplida432 : Autoliquidacion432 :=
  { presentada := true, conSolicitudDeAplazamientoOFraccionamiento := true,
    conResolucionDeConcesion := true, cuotaAIngresar := 100000 }

/-- [LGT 43.2] Autoliquidación con aplazamiento concedido, sin garantía, que se incumplió después. -/
def autoliquidacionAplazadaIncumplida432 : Autoliquidacion432 :=
  { presentada := true, conSolicitudDeAplazamientoOFraccionamiento := true,
    conResolucionDeConcesion := true, incumplidaDespues := true, cuotaAIngresar := 100000 }

/-- [LGT 43.2] Autoliquidación con aplazamiento concedido con garantía formalizada e incumplido. -/
def autoliquidacionAplazadaConGarantia432 : Autoliquidacion432 :=
  { presentada := true, conSolicitudDeAplazamientoOFraccionamiento := true,
    conResolucionDeConcesion := true, concedidaConGarantiaDebidamenteFormalizada := true,
    incumplidaDespues := true, cuotaAIngresar := 100000 }

/-- [LGT 43.2] Seis autoliquidaciones sin ingreso y seis con un ingreso parcial del 25 por ciento. -/
def doceConSeisSinIngreso432 : List Autoliquidacion432 :=
  List.replicate 6 autoliquidacionSinIngreso432 ++
    List.replicate 6 autoliquidacionConIngresoParcial432

/-- [LGT 43.2] Cinco autoliquidaciones sin ingreso y siete con un ingreso parcial del 25 por ciento. -/
def doceConCincoSinIngreso432 : List Autoliquidacion432 :=
  List.replicate 5 autoliquidacionSinIngreso432 ++
    List.replicate 7 autoliquidacionConIngresoParcial432

/-- [LGT 43.2] Cinco autoliquidaciones sin ingreso y siete con un ingreso parcial del 60 por ciento. -/
def doceConCincoSinIngresoYParcialesAltos432 : List Autoliquidacion432 :=
  List.replicate 5 autoliquidacionSinIngreso432 ++
    List.replicate 7 autoliquidacionConIngresoAlto432

/-- [LGT 43.2] Cinco autoliquidaciones sin ingreso y siete ingresadas íntegramente. -/
def doceConCincoSinIngresoYSieteIngresadas432 : List Autoliquidacion432 :=
  List.replicate 5 autoliquidacionSinIngreso432 ++
    List.replicate 7 autoliquidacionIngresada432

/-- [LGT 43.2] Seis de doce es la mitad: hay reiteración. -/
example : hayReiteracion432 doceConSeisSinIngreso432 := by decide
/-- [LGT 43.2] Cinco sin ingreso y siete con un ingreso parcial del 25 por ciento: la regla del 25 por
ciento hace que todas cuenten como presentadas sin ingreso y hay reiteración, aunque solo cinco no
ingresaran nada. -/
example : hayReiteracion432 doceConCincoSinIngreso432 := by decide
/-- [LGT 43.2] Cinco sin ingreso y siete con un ingreso parcial del 60 por ciento: los ingresos superan
el 25 por ciento y solo cuentan las cinco sin ingreso, de modo que no hay reiteración. -/
example : ¬ hayReiteracion432 doceConCincoSinIngresoYParcialesAltos432 := by decide
/-- [LGT 43.2] Cinco sin ingreso y siete ingresadas íntegramente: no hay reiteración. -/
example : ¬ hayReiteracion432 doceConCincoSinIngresoYSieteIngresadas432 := by decide
/-- [LGT 43.2] Un año sin ninguna autoliquidación computable no genera reiteración. -/
example : ¬ hayReiteracion432 [] := by decide

/-- [LGT 43.2] La autoliquidación con aplazamiento concedido y cumplido no se computa. -/
example : Autoliquidacion432.computa autoliquidacionAplazadaCumplida432 = false := by decide
/-- [LGT 43.2] La concedida con garantía formalizada tampoco se computa, aunque se incumpla. -/
example : Autoliquidacion432.computa autoliquidacionAplazadaConGarantia432 = false := by decide
/-- [LGT 43.2] La concedida sin garantía e incumplida después sí se computa. -/
example : Autoliquidacion432.computa autoliquidacionAplazadaIncumplida432 = true := by decide

/-- [LGT 43.2] La mitad o más de las autoliquidaciones computables es reiteración, siempre que haya
alguna. -/
theorem la_mitad_es_reiteracion (als : List Autoliquidacion432)
    (h0 : 0 < autoliquidacionesQueCorresponden432 als)
    (hm : 2 * presentadasSinIngreso432 als ≥ autoliquidacionesQueCorresponden432 als) :
    hayReiteracion432 als :=
  ⟨h0, hm⟩

/-- [LGT 43.2] Por debajo de la mitad de las autoliquidaciones presentadas sin ingreso no hay
reiteración. -/
theorem menos_de_la_mitad_no_es_reiteracion (als : List Autoliquidacion432)
    (h : 2 * presentadasSinIngreso432 als < autoliquidacionesQueCorresponden432 als) :
    ¬ hayReiteracion432 als := by
  intro hr
  exact absurd hr.2 (Nat.not_le.mpr h)

/-- [LGT 43.2] La reiteración exige al menos una autoliquidación computable: sin autoliquidaciones que
correspondan no hay nada que reiterar. -/
theorem sin_autoliquidaciones_no_hay_reiteracion (als : List Autoliquidacion432)
    (h : autoliquidacionesQueCorresponden432 als = 0) : ¬ hayReiteracion432 als := by
  simp [hayReiteracion432, h]

/-- [LGT 43.2] Un año en el que todas las autoliquidaciones están aplazadas y concedidas no tiene
ninguna autoliquidación que corresponda. -/
theorem las_aplazadas_concedidas_no_cuentan :
    autoliquidacionesQueCorresponden432 (List.replicate 12 autoliquidacionAplazadaCumplida432) = 0 := by
  decide

/-- [LGT 43.2] La autoliquidación concedida con garantía debidamente formalizada no se computa en
ningún caso. -/
theorem la_garantia_formalizada_excluye_siempre :
    Autoliquidacion432.computa autoliquidacionAplazadaConGarantia432 = false := by decide

/-- [LGT 43.2] La presunción de falta de intención real, por haber satisfecho créditos de terceros de
vencimiento posterior y no preferentes, dispensa de acreditarla. -/
theorem la_presuncion_acredita_la_falta_de_intencion (r : Responsabilidad432)
    (h : r.presuncionDeFaltaDeIntencionReal = true) :
    r.seAcreditaLaFaltaDeIntencionReal = true := by
  simp [Responsabilidad432.seAcreditaLaFaltaDeIntencionReal, h]

/-- [LGT 43.2] Sin continuidad en el ejercicio de la actividad no hay responsabilidad del apartado 2. -/
theorem sin_continuidad_no_hay_responsabilidad432 (r : Responsabilidad432)
    (h : r.hayContinuidadEnElEjercicioDeLaActividad = false) : ¬ r.EsResponsableSubsidiario := by
  intro hr
  simp [Responsabilidad432.EsResponsableSubsidiario, h] at hr

/-- [LGT 43.2] Aunque haya reiteración, si no puede acreditarse ni presumirse la falta de intención real
de cumplir no hay responsabilidad. -/
theorem con_intencion_real_de_cumplir_no_hay_responsabilidad432 (r : Responsabilidad432)
    (h : r.seAcreditaLaFaltaDeIntencionReal = false) : ¬ r.EsResponsableSubsidiario := by
  intro hr
  simp [Responsabilidad432.EsResponsableSubsidiario, h] at hr
/-- [LGT 43.3] Las leyes podrán establecer otros supuestos de responsabilidad subsidiaria distintos de
los previstos en los apartados anteriores. -/
structure OtrosSupuestos43 where
  /-- El supuesto está en el apartado 1 o en el 2 del artículo 43. -/
  estaEnLosApartadosAnteriores : Bool := false
  /-- Una ley establece el supuesto. -/
  unaLeyLoEstablece : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 43.3] Hay responsabilidad subsidiaria si el supuesto es de los apartados 1 o 2, o si una ley
establece otro distinto. -/
def OtrosSupuestos43.EsSupuestoDeResponsabilidadSubsidiaria (o : OtrosSupuestos43) : Prop :=
  o.estaEnLosApartadosAnteriores = true ∨ o.unaLeyLoEstablece = true

instance (o : OtrosSupuestos43) : Decidable o.EsSupuestoDeResponsabilidadSubsidiaria :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 43.3] Un supuesto ajeno al artículo 43 solo genera responsabilidad subsidiaria si una ley lo
establece. -/
theorem otro_supuesto_subsidiario_exige_ley (o : OtrosSupuestos43)
    (h : o.estaEnLosApartadosAnteriores = false)
    (ho : o.EsSupuestoDeResponsabilidadSubsidiaria) : o.unaLeyLoEstablece = true := by
  rcases ho with h1 | h2
  · simp [h] at h1
  · exact h2

/-- [LGT 43.4] El procedimiento para declarar y exigir la responsabilidad subsidiaria se rige por el
artículo 176: una vez declarados fallidos el deudor principal y, en su caso, los responsables solidarios,
se dicta acto de declaración que se notifica al responsable subsidiario. -/
structure Procedimiento434 where
  /-- Han sido declarados fallidos el deudor principal y, en su caso, los responsables solidarios. -/
  fallidosDeclarados : Bool := false
  /-- Se ha dictado acto de declaración de responsabilidad. -/
  actoDeDeclaracion : Bool := false
  /-- El acto se ha notificado al responsable subsidiario. -/
  notificadoAlResponsable : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 43.4] La responsabilidad subsidiaria se exige con los fallidos declarados y el acto de
declaración notificado. -/
def Procedimiento434.Exigible (p : Procedimiento434) : Prop :=
  p.fallidosDeclarados = true ∧ p.actoDeDeclaracion = true ∧ p.notificadoAlResponsable = true

instance (p : Procedimiento434) : Decidable p.Exigible :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LGT 43.4] Con los fallidos declarados y el acto notificado, el pago es exigible al subsidiario. -/
example : (Procedimiento434.mk true true true).Exigible := by decide
/-- [LGT 43.4] Sin declaración de fallido no se exige al responsable subsidiario. -/
example : ¬ (Procedimiento434.mk false true true).Exigible := by decide

/-- [LGT 43.4] Sin la previa declaración de fallido no se puede exigir la responsabilidad subsidiaria. -/
theorem sin_fallido_no_se_exige_al_subsidiario (p : Procedimiento434)
    (h : p.fallidosDeclarados = false) : ¬ p.Exigible := by
  intro hp
  simp [Procedimiento434.Exigible, h] at hp

/-! ## Capacidad de obrar en el orden tributario (art. 44) -/

/-- [LGT 44] Elementos de la capacidad de obrar en el orden tributario. -/
structure Capacidad where
  /-- Tiene la capacidad de obrar que le corresponde conforme a derecho. -/
  capacidadConformeADerecho : Bool := false
  /-- Es menor de edad. -/
  esMenorDeEdad : Bool := false
  /-- Está incapacitado. -/
  estaIncapacitado : Bool := false
  /-- La actividad cuyo ejercicio se le permite por el ordenamiento jurídico puede ejercerla sin
  asistencia de quien ejerce la patria potestad, tutela, curatela o defensa judicial. -/
  actividadPermitidaSinAsistencia : Bool := false
  /-- La extensión de la incapacitación afecta al ejercicio y defensa de los derechos e intereses de que
  se trate. -/
  laIncapacitacionAfectaAlEjercicioYDefensa : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 44] La excepción del artículo 44: la extensión de la incapacitación afecta al ejercicio y
defensa de los derechos e intereses de que se trate. La norma la refiere a «los menores incapacitados»,
amplitud que decide `Criterios.excepcionCapacidadSoloMenores`. -/
def Capacidad.excepcion (c : Capacidad) (cr : Criterios := {}) : Bool :=
  if cr.excepcionCapacidadSoloMenores then
    c.esMenorDeEdad && c.laIncapacitacionAfectaAlEjercicioYDefensa
  else c.laIncapacitacionAfectaAlEjercicioYDefensa

/-- [LGT 44] Tienen capacidad de obrar en el orden tributario, además de las personas que la tengan
conforme a derecho, los menores de edad y los incapacitados en las relaciones tributarias derivadas de
las actividades cuyo ejercicio les esté permitido sin asistencia, salvo el supuesto exceptuado. -/
def Capacidad.tieneCapacidadDeObrar (c : Capacidad) (cr : Criterios := {}) : Prop :=
  c.capacidadConformeADerecho = true ∨
    ((c.esMenorDeEdad = true ∨ c.estaIncapacitado = true) ∧
      c.actividadPermitidaSinAsistencia = true ∧ c.excepcion cr = false)

instance (c : Capacidad) (cr : Criterios) : Decidable (c.tieneCapacidadDeObrar cr) :=
  inferInstanceAs (Decidable (_ ∨ _))

instance (c : Capacidad) (cr : Criterios) : Decidable (c.excepcion cr = false) :=
  inferInstanceAs (Decidable (_ = false))

/-- [LGT 44] Un menor de edad que ejerce por sí mismo la actividad permitida tiene capacidad de obrar
tributaria. -/
example : Capacidad.tieneCapacidadDeObrar
    { esMenorDeEdad := true, actividadPermitidaSinAsistencia := true } := by decide
/-- [LGT 44] Un incapacitado cuya incapacitación afecta al ejercicio y defensa de esos derechos no la
tiene. -/
example : Capacidad.tieneCapacidadDeObrar
    { estaIncapacitado := true, actividadPermitidaSinAsistencia := true,
      laIncapacitacionAfectaAlEjercicioYDefensa := false } := by decide
/-- [LGT 44] Quien tiene capacidad conforme a derecho la tiene en el orden tributario. -/
example : Capacidad.tieneCapacidadDeObrar { capacidadConformeADerecho := true } := by decide
/-- [LGT 44] Un menor de edad sin actividad permitida sin asistencia no la tiene por este precepto. -/
example : ¬ Capacidad.tieneCapacidadDeObrar { esMenorDeEdad := true } := by decide
/-- [LGT 44] La excepción de la incapacitación priva de la capacidad al menor. -/
example : ¬ Capacidad.tieneCapacidadDeObrar
    { esMenorDeEdad := true, estaIncapacitado := true, actividadPermitidaSinAsistencia := true,
      laIncapacitacionAfectaAlEjercicioYDefensa := true } := by decide

/-- [LGT 44] Un mayor de edad incapacitado cuya incapacitación afecta al ejercicio de la actividad: con la
lectura literal, la excepción no le alcanza y conserva la capacidad de obrar tributaria para esa
actividad; con la lectura amplia, la pierde. -/
def mayorIncapacitadoQueAfectaAlEjercicio : Capacidad where
  estaIncapacitado := true
  actividadPermitidaSinAsistencia := true
  laIncapacitacionAfectaAlEjercicioYDefensa := true

example : Capacidad.tieneCapacidadDeObrar mayorIncapacitadoQueAfectaAlEjercicio
    { excepcionCapacidadSoloMenores := true } := by decide
example : ¬ Capacidad.tieneCapacidadDeObrar mayorIncapacitadoQueAfectaAlEjercicio
    { excepcionCapacidadSoloMenores := false } := by decide

/-- [LGT 44] La capacidad conforme a derecho no la quita ninguna de las excepciones del artículo 44. -/
theorem la_capacidad_conforme_a_derecho_basta (c : Capacidad) (cr : Criterios)
    (h : c.capacidadConformeADerecho = true) : c.tieneCapacidadDeObrar cr := Or.inl h

/-- [LGT 44] La excepción de la incapacitación priva de la capacidad de obrar tributaria a quien no la
tiene conforme a derecho. -/
theorem la_excepcion_priva_de_la_capacidad (c : Capacidad) (cr : Criterios)
    (h1 : c.capacidadConformeADerecho = false) (h2 : c.excepcion cr = true) :
    ¬ c.tieneCapacidadDeObrar cr := by
  intro hc
  rcases hc with hc | ⟨-, -, hc⟩
  · simp [h1] at hc
  · simp [h2] at hc

/-- [LGT 44] La excepción solo se activa cuando la incapacitación afecta al ejercicio y defensa de los
derechos de que se trate. -/
theorem sin_afectacion_no_hay_excepcion (c : Capacidad) (cr : Criterios)
    (h : c.laIncapacitacionAfectaAlEjercicioYDefensa = false) : c.excepcion cr = false := by
  cases cr with
  | mk soloMenores =>
      cases soloMenores <;> simp [Capacidad.excepcion, h]

/-! ## Representación legal (art. 45) -/

/-- [LGT 45] Clase de sujeto a efectos de su representación. -/
inductive ClaseSujeto where
  /-- Persona física con capacidad de obrar. -/
  | personaFisicaConCapacidad
  /-- Persona física que carece de capacidad de obrar. -/
  | personaFisicaSinCapacidad
  /-- Persona jurídica. -/
  | personaJuridica
  /-- Ente del apartado 4 del artículo 35. -/
  | enteArt354
  deriving Repr, DecidableEq

/-- [LGT 45.1] [LGT 45.2] [LGT 45.3] Quién actúa por el sujeto. -/
inductive RepresentanteLegal where
  /-- El propio sujeto, por tener capacidad de obrar. -/
  | elPropioSujeto
  /-- [LGT 45.1] Representante legal del que carece de capacidad de obrar. -/
  | representanteLegalDelQueCareceDeCapacidad
  /-- [LGT 45.2] Titular del órgano que tiene atribuida la representación de la persona jurídica. -/
  | titularDelOrgano
  /-- [LGT 45.3] Representante del ente acreditado de forma fehaciente. -/
  | representanteAcreditadoDelEnte
  /-- [LGT 45.3] Quien aparentemente ejerce la gestión o dirección del ente. -/
  | gestorAparenteDelEnte
  /-- [LGT 45.3] Cualquiera de los miembros o partícipes del ente. -/
  | cualquierMiembroOParticipanteDelEnte
  /-- No hay representante. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [LGT 45.1] [LGT 45.2] [LGT 45.3] Datos de la representación legal de un sujeto. -/
structure RepresentacionLegal where
  clase : ClaseSujeto := .personaFisicaConCapacidad
  /-- En el momento de la actuación tributaria hay titular del órgano que tiene la representación. -/
  hayTitularDelOrgano : Bool := false
  /-- Hay representante del ente acreditado de forma fehaciente. -/
  hayRepresentanteAcreditadoDeFormaFehaciente : Bool := false
  /-- Hay quien aparentemente ejerce la gestión o dirección del ente. -/
  hayQuienAparentementeEjerceLaGestionODireccion : Bool := false
  /-- El ente tiene miembros o partícipes. -/
  hayMiembrosOParticipes : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 45.1] [LGT 45.2] [LGT 45.3] Quién actúa por el sujeto: su representante legal si carece de
capacidad, el titular del órgano si es persona jurídica y, si es un ente del artículo 35.4, el
representante acreditado, el gestor aparente o cualquiera de sus miembros, por este orden. -/
def RepresentacionLegal.quienActua (r : RepresentacionLegal) : RepresentanteLegal :=
  match r.clase with
  | .personaFisicaConCapacidad => .elPropioSujeto
  | .personaFisicaSinCapacidad => .representanteLegalDelQueCareceDeCapacidad
  | .personaJuridica => if r.hayTitularDelOrgano then .titularDelOrgano else .ninguno
  | .enteArt354 =>
      if r.hayRepresentanteAcreditadoDeFormaFehaciente then .representanteAcreditadoDelEnte
      else if r.hayQuienAparentementeEjerceLaGestionODireccion then .gestorAparenteDelEnte
      else if r.hayMiembrosOParticipes then .cualquierMiembroOParticipanteDelEnte
      else .ninguno

/-- [LGT 45.1] Por las personas que carecen de capacidad de obrar actúan sus representantes legales. -/
example : RepresentacionLegal.quienActua { clase := .personaFisicaSinCapacidad } =
    .representanteLegalDelQueCareceDeCapacidad := by decide
/-- [LGT 45.2] Por la persona jurídica actúa el titular del órgano que tiene su representación. -/
example : RepresentacionLegal.quienActua { clase := .personaJuridica, hayTitularDelOrgano := true } =
    .titularDelOrgano := by decide
/-- [LGT 45.2] Sin titular del órgano no hay quien actúe por la persona jurídica. -/
example : RepresentacionLegal.quienActua { clase := .personaJuridica } = .ninguno := by decide
/-- [LGT 45.3] Si no hay representante designado, actúa quien aparentemente ejerce la gestión. -/
example : RepresentacionLegal.quienActua
    { clase := .enteArt354, hayQuienAparentementeEjerceLaGestionODireccion := true } =
    .gestorAparenteDelEnte := by decide
/-- [LGT 45.3] Y en su defecto, cualquiera de sus miembros o partícipes. -/
example : RepresentacionLegal.quienActua { clase := .enteArt354, hayMiembrosOParticipes := true } =
    .cualquierMiembroOParticipanteDelEnte := by decide
/-- [LGT 45.3] Sin representante, sin gestor aparente y sin miembros, no hay representación legal. -/
example : RepresentacionLegal.quienActua { clase := .enteArt354 } = .ninguno := by decide

/-- [LGT 45.1] Quien carece de capacidad de obrar solo puede actuar por medio de su representante
legal. -/
theorem el_incapaz_actua_por_su_representante_legal (r : RepresentacionLegal)
    (h : r.clase = .personaFisicaSinCapacidad) :
    r.quienActua = .representanteLegalDelQueCareceDeCapacidad := by
  simp [RepresentacionLegal.quienActua, h]

/-- [LGT 45.2] La persona jurídica actúa por el titular del órgano que, en el momento de la actuación
tributaria, tiene su representación. -/
theorem la_persona_juridica_actua_por_el_titular_del_organo (r : RepresentacionLegal)
    (hc : r.clase = .personaJuridica) (h : r.hayTitularDelOrgano = true) :
    r.quienActua = .titularDelOrgano := by
  simp [RepresentacionLegal.quienActua, hc, h]

/-- [LGT 45.3] El representante del ente del artículo 35.4 ha de estar acreditado de forma fehaciente: sin
acreditación se acude al gestor aparente. -/
theorem el_ente_sin_acreditacion_actua_por_el_gestor_aparente (r : RepresentacionLegal)
    (hc : r.clase = .enteArt354) (ha : r.hayRepresentanteAcreditadoDeFormaFehaciente = false)
    (hg : r.hayQuienAparentementeEjerceLaGestionODireccion = true) :
    r.quienActua = .gestorAparenteDelEnte := by
  simp [RepresentacionLegal.quienActua, hc, ha, hg]

/-! ## Representación voluntaria (art. 46) -/

/-- [LGT 46.2] [LGT 46.3] [LGT 46.5] Clase de acto a efectos de la acreditación de la representación
voluntaria. -/
inductive ClaseActo where
  /-- [LGT 46.3] Acto de mero trámite. -/
  | meroTramite
  /-- [LGT 46.2] Acto que exige la firma del obligado tributario: interponer recursos o reclamaciones,
  desistir de ellos, renunciar a derechos, asumir o reconocer obligaciones, solicitar devoluciones de
  ingresos indebidos o reembolsos y los restantes supuestos de los títulos III a VII. -/
  | actoConFirmaDelObligado
  /-- [LGT 46.5] Actuaciones distintas de las anteriores. -/
  | otroActo
  deriving Repr, DecidableEq

/-- [LGT 46.1] [LGT 46.2] [LGT 46.3] Representación voluntaria de un obligado tributario. -/
structure RepresentacionVoluntaria where
  /-- El obligado tiene capacidad de obrar. -/
  obligadoConCapacidadDeObrar : Bool := false
  /-- Designa un representante, que puede ser un asesor fiscal. -/
  designaRepresentante : Bool := false
  /-- Hay manifestación expresa en contrario a que las actuaciones se entiendan con el representante. -/
  manifestacionExpresaEnContrario : Bool := false
  acto : ClaseActo := .otroActo
  /-- La representación se acredita por cualquier medio válido en Derecho que deje constancia fidedigna o
  mediante declaración en comparecencia personal. -/
  acreditaLaRepresentacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 46.1] Los obligados tributarios con capacidad de obrar podrán actuar por medio de representante,
con el que se entenderán las sucesivas actuaciones administrativas, salvo que se haga manifestación
expresa en contrario. -/
def RepresentacionVoluntaria.ActuaElRepresentante (r : RepresentacionVoluntaria) : Prop :=
  r.obligadoConCapacidadDeObrar = true ∧ r.designaRepresentante = true ∧
    r.manifestacionExpresaEnContrario = false

instance (r : RepresentacionVoluntaria) : Decidable r.ActuaElRepresentante :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 46.2] La representación deberá acreditarse en los actos que exigen la firma del obligado. -/
def RepresentacionVoluntaria.DebeAcreditarse (r : RepresentacionVoluntaria) : Prop :=
  r.acto = .actoConFirmaDelObligado

instance (r : RepresentacionVoluntaria) : Decidable r.DebeAcreditarse :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 46.3] Para los actos de mero trámite se presumirá concedida la representación. -/
def RepresentacionVoluntaria.RepresentacionPresunta (r : RepresentacionVoluntaria) : Prop :=
  r.acto = .meroTramite

instance (r : RepresentacionVoluntaria) : Decidable r.RepresentacionPresunta :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 46.2] [LGT 46.3] La acreditación es suficiente cuando el acto no la exige o cuando se ha
acreditado. -/
def RepresentacionVoluntaria.AcreditacionSuficiente (r : RepresentacionVoluntaria) : Prop :=
  ¬ r.DebeAcreditarse ∨ r.acreditaLaRepresentacion = true

instance (r : RepresentacionVoluntaria) : Decidable r.AcreditacionSuficiente :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 46.3] En un acto de mero trámite la representación se presume y no hace falta acreditarla. -/
example : RepresentacionVoluntaria.AcreditacionSuficiente { acto := .meroTramite } := by decide
/-- [LGT 46.2] Para interponer una reclamación sin acreditación, la representación no es suficiente. -/
example : ¬ RepresentacionVoluntaria.AcreditacionSuficiente { acto := .actoConFirmaDelObligado } := by
  decide
/-- [LGT 46.2] Acreditada, sí lo es. -/
example : RepresentacionVoluntaria.AcreditacionSuficiente
    { acto := .actoConFirmaDelObligado, acreditaLaRepresentacion := true } := by decide

/-- [LGT 46.3] Para los actos de mero trámite se presume concedida la representación: no hay que
acreditarla. -/
theorem en_los_actos_de_mero_tramite_no_hay_que_acreditar (r : RepresentacionVoluntaria)
    (h : r.acto = .meroTramite) : r.AcreditacionSuficiente :=
  Or.inl (by simp [RepresentacionVoluntaria.DebeAcreditarse, h])

/-- [LGT 46.2] Interponer recursos o reclamaciones, desistir, renunciar a derechos, asumir obligaciones o
solicitar devoluciones exige acreditar la representación. -/
theorem interponer_recursos_exige_acreditar (r : RepresentacionVoluntaria)
    (h : r.acto = .actoConFirmaDelObligado) (ha : r.acreditaLaRepresentacion = false) :
    ¬ r.AcreditacionSuficiente := by
  intro hs
  rcases hs with hs | hs
  · exact hs (by simp [RepresentacionVoluntaria.DebeAcreditarse, h])
  · simp [ha] at hs

/-- [LGT 46.1] La manifestación expresa en contrario impide que las actuaciones se entiendan con el
representante. -/
theorem la_manifestacion_expresa_excluye_al_representante (r : RepresentacionVoluntaria)
    (h : r.manifestacionExpresaEnContrario = true) : ¬ r.ActuaElRepresentante := by
  intro hr
  simp [RepresentacionVoluntaria.ActuaElRepresentante, h] at hr

/-- [LGT 46.1] El representante ha de ser un obligado con capacidad de obrar: el que carece de ella actúa
por representación legal ([LGT 45.1]). -/
theorem sin_capacidad_no_hay_representacion_voluntaria (r : RepresentacionVoluntaria)
    (h : r.obligadoConCapacidadDeObrar = false) : ¬ r.ActuaElRepresentante := by
  intro hr
  simp [RepresentacionVoluntaria.ActuaElRepresentante, h] at hr

/-- [LGT 46.5] Para las actuaciones distintas de las de los apartados 2, 3 y 4, la representación podrá
acreditarse en la forma que reglamentariamente se establezca, que el precepto remite y aquí se recibe
como parámetro. -/
structure AcreditacionReglamentaria where
  /-- La forma de acreditación está prevista reglamentariamente. -/
  laFormaEstaPrevistaReglamentariamente : Bool := false
  /-- Se acredita en esa forma. -/
  seAcreditaEnEsaForma : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 46.5] La representación de las demás actuaciones queda acreditada si se acredita en la forma
reglamentaria. -/
def AcreditacionReglamentaria.Acreditada (a : AcreditacionReglamentaria) : Prop :=
  a.laFormaEstaPrevistaReglamentariamente = true ∧ a.seAcreditaEnEsaForma = true

instance (a : AcreditacionReglamentaria) : Decidable a.Acreditada :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 46.5] Acreditada en la forma reglamentaria, la representación lo está para las demás
actuaciones. -/
example : AcreditacionReglamentaria.Acreditada
    { laFormaEstaPrevistaReglamentariamente := true, seAcreditaEnEsaForma := true } := by decide
/-- [LGT 46.5] Sin forma reglamentaria prevista no hay acreditación bastante por esta vía. -/
example : ¬ AcreditacionReglamentaria.Acreditada { seAcreditaEnEsaForma := true } := by decide

/-- [LGT 46.5] La acreditación de las demás actuaciones exige que el reglamento haya previsto la forma:
el precepto no la fija por sí mismo. -/
theorem la_forma_la_fija_el_reglamento (a : AcreditacionReglamentaria)
    (h : a.laFormaEstaPrevistaReglamentariamente = false) : ¬ a.Acreditada := by
  intro ha
  simp [AcreditacionReglamentaria.Acreditada, h] at ha

/-- [LGT 46.4] Presentación telemática de documentos ante la Administración tributaria. -/
structure PresentacionTelematica where
  /-- Se presenta en el marco de la colaboración social en la gestión tributaria o en un supuesto
  previsto reglamentariamente. -/
  enColaboracionSocialOSupuestoReglamentario : Bool := false
  /-- El presentador acredita al presentar la representación necesaria. -/
  acreditaLaRepresentacionAlPresentar : Bool := false
  /-- La Administración requiere la acreditación de la representación. -/
  laAdministracionRequiereLaAcreditacion : Bool := false
  /-- El presentador acredita la representación tras el requerimiento. -/
  acreditaTrasElRequerimiento : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 46.4] La Administración puede requerir en cualquier momento la acreditación de la representación
del presentador telemático, que deberá efectuarse conforme al apartado 2. -/
def PresentacionTelematica.AcreditacionSuficiente (p : PresentacionTelematica) : Prop :=
  p.acreditaLaRepresentacionAlPresentar = true ∨
    (p.laAdministracionRequiereLaAcreditacion = true ∧ p.acreditaTrasElRequerimiento = true)

instance (p : PresentacionTelematica) : Decidable p.AcreditacionSuficiente :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 46.4] Quien presenta con la representación necesaria está en regla. -/
example : PresentacionTelematica.AcreditacionSuficiente
    { acreditaLaRepresentacionAlPresentar := true } := by decide
/-- [LGT 46.4] Requerida la acreditación y no aportada, la presentación no está en regla. -/
example : ¬ PresentacionTelematica.AcreditacionSuficiente
    { laAdministracionRequiereLaAcreditacion := true } := by decide

/-- [LGT 46.4] Requerida la acreditación, la presentación solo está en regla si el presentador acreditó
la representación al presentar o después del requerimiento: el requerimiento puede llegar en cualquier
momento y no basta con haber presentado el documento. -/
theorem el_requerimiento_exige_acreditar (p : PresentacionTelematica)
    (h : p.laAdministracionRequiereLaAcreditacion = true) :
    p.AcreditacionSuficiente ↔
      (p.acreditaLaRepresentacionAlPresentar = true ∨ p.acreditaTrasElRequerimiento = true) := by
  simp [PresentacionTelematica.AcreditacionSuficiente, h]

/-- [LGT 46.6] Concurrencia de varios titulares en una misma obligación tributaria. -/
structure VariosTitulares where
  /-- Número de titulares de la obligación. -/
  numeroDeTitulares : Nat := 1
  /-- Hay manifestación expresa en contrario. -/
  manifestacionExpresaEnContrario : Bool := false
  /-- Titulares a los que se notifica la liquidación. -/
  titularesNotificados : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 46.6] [LGT 35.7] Cuando concurran varios titulares en una misma obligación tributaria, se
presumirá otorgada la representación a cualquiera de ellos, salvo manifestación expresa en contrario. -/
def VariosTitulares.RepresentacionPresuntaACualquiera (v : VariosTitulares) : Prop :=
  1 < v.numeroDeTitulares ∧ v.manifestacionExpresaEnContrario = false

instance (v : VariosTitulares) : Decidable v.RepresentacionPresuntaACualquiera :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 46.6] La liquidación que resulte debe notificarse a todos los titulares de la obligación. -/
def VariosTitulares.NotificadaATodos (v : VariosTitulares) : Prop :=
  v.titularesNotificados = v.numeroDeTitulares

instance (v : VariosTitulares) : Decidable v.NotificadaATodos :=
  inferInstanceAs (Decidable (_ = _))

/-- [LGT 46.6] Dos cotitulares sin manifestación en contrario: la representación se presume a cualquiera
de ellos. -/
example : VariosTitulares.RepresentacionPresuntaACualquiera { numeroDeTitulares := 2 } := by decide
/-- [LGT 46.6] Con manifestación expresa en contrario, no se presume. -/
example : ¬ VariosTitulares.RepresentacionPresuntaACualquiera
    { numeroDeTitulares := 2, manifestacionExpresaEnContrario := true } := by decide
/-- [LGT 46.6] Notificar a uno de los dos cotitulares no cumple el apartado 6. -/
example : ¬ VariosTitulares.NotificadaATodos { numeroDeTitulares := 2, titularesNotificados := 1 } := by
  decide

/-- [LGT 46.6] La presunción de representación exige pluralidad de titulares: con uno solo no hay nada
que presumir. -/
theorem la_presuncion_exige_varios_titulares (v : VariosTitulares)
    (h : v.numeroDeTitulares ≤ 1) : ¬ v.RepresentacionPresuntaACualquiera := by
  intro hv
  exact Nat.not_lt_of_ge h hv.1

/-- [LGT 46.6] La liquidación se notifica a todos los titulares: notificar a uno solo no la cumple. -/
theorem la_liquidacion_se_notifica_a_todos_los_titulares (v : VariosTitulares)
    (h : v.titularesNotificados < v.numeroDeTitulares) : ¬ v.NotificadaATodos := by
  intro hv
  exact absurd hv (Nat.ne_of_lt h)

/-- [LGT 46.7] Plazo para subsanar la falta o insuficiencia de poder: diez días. -/
def plazoParaSubsanarElPoder : Nat := 10

/-- [LGT 46.7] Falta o insuficiencia de poder en la actuación del representante. -/
structure SubsanacionDelPoder where
  /-- Hay falta o insuficiencia de poder. -/
  faltaOInsuficienciaDePoder : Bool := false
  /-- Se acompaña el poder o se subsana el defecto. -/
  seSubsana : Bool := false
  /-- Días empleados en subsanar. -/
  diasEmpleados : Nat := 0
  deriving Repr, DecidableEq

/-- [LGT 46.7] La falta o insuficiencia de poder no impide tener por realizado el acto si se acompaña
aquél o se subsana el defecto dentro de los diez días que debe conceder el órgano competente. -/
def SubsanacionDelPoder.ActoValido (s : SubsanacionDelPoder) : Prop :=
  s.faltaOInsuficienciaDePoder = false ∨
    (s.seSubsana = true ∧ s.diasEmpleados ≤ plazoParaSubsanarElPoder)

instance (s : SubsanacionDelPoder) : Decidable s.ActoValido :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [LGT 46.7] Subsanado al décimo día, el acto se tiene por realizado. -/
example : SubsanacionDelPoder.ActoValido
    { faltaOInsuficienciaDePoder := true, seSubsana := true, diasEmpleados := 10 } := by decide
/-- [LGT 46.7] Subsanado al undécimo día, no. -/
example : ¬ SubsanacionDelPoder.ActoValido
    { faltaOInsuficienciaDePoder := true, seSubsana := true, diasEmpleados := 11 } := by decide
/-- [LGT 46.7] Sin defecto de poder, el acto es válido sin subsanación. -/
example : SubsanacionDelPoder.ActoValido {} := by decide

/-- [LGT 46.7] El defecto de poder no invalida el acto si se subsana dentro de los diez días. -/
theorem el_defecto_de_poder_se_subsana_en_diez_dias (s : SubsanacionDelPoder)
    (h2 : s.seSubsana = true) (h3 : s.diasEmpleados ≤ plazoParaSubsanarElPoder) :
    s.ActoValido :=
  Or.inr ⟨h2, h3⟩

/-- [LGT 46.7] Pasado el plazo de diez días sin subsanar, el acto no se tiene por realizado. -/
theorem pasado_el_plazo_no_hay_acto (s : SubsanacionDelPoder)
    (h1 : s.faltaOInsuficienciaDePoder = true) (h2 : 10 < s.diasEmpleados) : ¬ s.ActoValido := by
  intro hs
  rcases hs with hs | ⟨-, hs⟩
  · simp [h1] at hs
  · exact absurd hs (Nat.not_le.mpr h2)

/-! ## Representación de personas o entidades no residentes (art. 47) -/

/-- [LGT 47] Obligado tributario no residente en España. -/
structure NoResidente where
  /-- Reside en España. -/
  resideEnEspana : Bool := false
  /-- La normativa tributaria establece expresamente la obligación de designar representante. -/
  laNormativaEstableceLaDesignacion : Bool := false
  /-- La designación se comunica a la Administración tributaria. -/
  comunicaLaDesignacion : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 47] Los obligados tributarios que no residan en España deberán designar un representante cuando
lo establezca expresamente la normativa tributaria. -/
def NoResidente.DebeDesignarRepresentante (n : NoResidente) : Prop :=
  n.resideEnEspana = false ∧ n.laNormativaEstableceLaDesignacion = true

instance (n : NoResidente) : Decidable n.DebeDesignarRepresentante :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 47] La designación se comunica a la Administración tributaria. -/
def NoResidente.DesignacionComunicada (n : NoResidente) : Prop := n.comunicaLaDesignacion = true

instance (n : NoResidente) : Decidable n.DesignacionComunicada :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 47] Un no residente al que la normativa le exige representante debe designarlo. -/
example : NoResidente.DebeDesignarRepresentante { laNormativaEstableceLaDesignacion := true } := by
  decide
/-- [LGT 47] Un residente no tiene ese deber por el artículo 47. -/
example : ¬ NoResidente.DebeDesignarRepresentante
    { resideEnEspana := true, laNormativaEstableceLaDesignacion := true } := by decide
/-- [LGT 47] Un no residente sin norma que lo exija tampoco. -/
example : ¬ NoResidente.DebeDesignarRepresentante {} := by decide

/-- [LGT 47] El deber de designar representante no alcanza a quien reside en España. -/
theorem el_residente_no_designa_representante (n : NoResidente)
    (h : n.resideEnEspana = true) : ¬ n.DebeDesignarRepresentante := by
  intro hn
  simp [NoResidente.DebeDesignarRepresentante, h] at hn

/-- [LGT 47] El deber exige que la normativa lo establezca expresamente: no se presume. -/
theorem la_designacion_ha_de_estar_prevista (n : NoResidente)
    (h : n.laNormativaEstableceLaDesignacion = false) : ¬ n.DebeDesignarRepresentante := by
  intro hn
  simp [NoResidente.DebeDesignarRepresentante, h] at hn

/-- [LGT 47] La designación debe comunicarse a la Administración tributaria; sin comunicación no consta. -/
theorem la_designacion_se_comunica (n : NoResidente)
    (h : n.comunicaLaDesignacion = false) : ¬ n.DesignacionComunicada := by
  simp [NoResidente.DesignacionComunicada, h]

/-! ## Domicilio fiscal (art. 48) -/

/-- [LGT 48.2] Clase de sujeto a efectos del domicilio fiscal. -/
inductive ClaseSujetoDomicilio where
  /-- [LGT 48.2.a] Persona física. -/
  | personaFisica
  /-- [LGT 48.2.b] Persona jurídica. -/
  | personaJuridica
  /-- [LGT 48.2.c] Entidad del apartado 4 del artículo 35. -/
  | entidadArt354
  /-- [LGT 48.2.d] Persona o entidad no residente en España. -/
  | noResidente
  deriving Repr, DecidableEq

/-- [LGT 48.2] Criterio que fija el domicilio fiscal. -/
inductive CriterioDomicilio where
  /-- [LGT 48.2.a] Lugar donde se tiene la residencia habitual. -/
  | residenciaHabitual
  /-- [LGT 48.2.a] [LGT 48.2.b] Lugar donde está efectivamente centralizada la gestión administrativa y
  la dirección. -/
  | gestionCentralizadaYDireccion
  /-- [LGT 48.2.b] Domicilio social. -/
  | domicilioSocial
  /-- [LGT 48.2.a] [LGT 48.2.b] Lugar donde radica el mayor valor del inmovilizado. -/
  | mayorValorDelInmovilizado
  /-- [LGT 48.2.d] Normativa reguladora de cada tributo. -/
  | normativaDelTributo
  /-- [LGT 48.2.d] [LGT 47] Domicilio del representante. -/
  | domicilioDelRepresentante
  deriving Repr, DecidableEq

/-- [LGT 48.1] [LGT 48.2] Datos del domicilio fiscal de un obligado tributario. -/
structure DomicilioFiscal where
  clase : ClaseSujetoDomicilio := .personaFisica
  /-- [LGT 48.2.a] La Administración opta por el lugar de gestión centralizada, que el precepto permite
  («podrá considerar») a las personas físicas que desarrollen principalmente actividades económicas. -/
  laAdministracionOptaPorLaGestionCentralizada : Bool := false
  /-- Puede establecerse el lugar donde está centralizada la gestión y la dirección. -/
  puedeEstablecerseLaGestion : Bool := false
  /-- [LGT 48.2.b] En el domicilio social está efectivamente centralizada la gestión administrativa y la
  dirección de los negocios. -/
  gestionCentralizadaEnElDomicilioSocial : Bool := false
  /-- [LGT 48.2.d] La normativa reguladora del tributo determina el domicilio. -/
  laNormativaDelTributoLoRegula : Bool := false
  /-- [LGT 48.2.d] La persona o entidad no residente opera mediante establecimiento permanente. -/
  operaMedianteEstablecimientoPermanente : Bool := false
  /-- El establecimiento permanente pertenece a una persona física. -/
  elEstablecimientoEsDeUnaPersonaFisica : Bool := false
  /-- [LGT 48.2.d] [LGT 47] Hay representante designado. -/
  hayRepresentante : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 48.2.a] Regla de las personas físicas: la residencia habitual y, si la Administración lo
considera y el lugar puede establecerse, la gestión centralizada; en su defecto, el mayor valor del
inmovilizado. -/
def reglaDeLaPersonaFisica (d : DomicilioFiscal) : CriterioDomicilio :=
  if d.laAdministracionOptaPorLaGestionCentralizada then
    (if d.puedeEstablecerseLaGestion then .gestionCentralizadaYDireccion
     else .mayorValorDelInmovilizado)
  else .residenciaHabitual

/-- [LGT 48.2.b] Regla de las personas jurídicas: el domicilio social si en él está centralizada la
gestión y la dirección; en otro caso, el lugar donde se lleven a cabo; y si no puede determinarse, el
mayor valor del inmovilizado. -/
def reglaDeLaPersonaJuridica (d : DomicilioFiscal) : CriterioDomicilio :=
  if d.gestionCentralizadaEnElDomicilioSocial then .domicilioSocial
  else if d.puedeEstablecerseLaGestion then .gestionCentralizadaYDireccion
  else .mayorValorDelInmovilizado

/-- [LGT 48.1] [LGT 48.2] Domicilio fiscal: lugar de localización del obligado tributario en sus
relaciones con la Administración tributaria, según la clase de sujeto. -/
def DomicilioFiscal.criterio (d : DomicilioFiscal) : CriterioDomicilio :=
  match d.clase with
  | .personaFisica => reglaDeLaPersonaFisica d
  | .personaJuridica => reglaDeLaPersonaJuridica d
  | .entidadArt354 => reglaDeLaPersonaJuridica d
  | .noResidente =>
      if d.laNormativaDelTributoLoRegula then .normativaDelTributo
      else if d.operaMedianteEstablecimientoPermanente then
        (if d.elEstablecimientoEsDeUnaPersonaFisica then reglaDeLaPersonaFisica d
         else reglaDeLaPersonaJuridica d)
      else if d.hayRepresentante then .domicilioDelRepresentante
      else .mayorValorDelInmovilizado

/-- [LGT 48.2.a] Una persona física sin actividad económica principal tiene su domicilio en el lugar de su
residencia habitual. -/
example : DomicilioFiscal.criterio { clase := .personaFisica } = .residenciaHabitual := by decide
/-- [LGT 48.2.a] Si la Administración opta por la gestión centralizada y el lugar puede establecerse, el
domicilio es ese lugar. -/
example : DomicilioFiscal.criterio
    { clase := .personaFisica, laAdministracionOptaPorLaGestionCentralizada := true,
      puedeEstablecerseLaGestion := true } = .gestionCentralizadaYDireccion := by decide
/-- [LGT 48.2.a] Si no puede establecerse, prevalece el mayor valor del inmovilizado. -/
example : DomicilioFiscal.criterio
    { clase := .personaFisica, laAdministracionOptaPorLaGestionCentralizada := true } =
    .mayorValorDelInmovilizado := by decide
/-- [LGT 48.2.b] La persona jurídica con la gestión centralizada en su domicilio social tiene allí su
domicilio fiscal. -/
example : DomicilioFiscal.criterio
    { clase := .personaJuridica, gestionCentralizadaEnElDomicilioSocial := true } =
    .domicilioSocial := by decide
/-- [LGT 48.2.b] Si no está centralizada en el domicilio social, se atiende al lugar donde se lleve a
cabo la gestión. -/
example : DomicilioFiscal.criterio { clase := .personaJuridica, puedeEstablecerseLaGestion := true } =
  .gestionCentralizadaYDireccion := by decide
/-- [LGT 48.2.b] Y si no puede determinarse, al mayor valor del inmovilizado. -/
example : DomicilioFiscal.criterio { clase := .personaJuridica } = .mayorValorDelInmovilizado := by
  decide
/-- [LGT 48.2.d] El no residente se rige por la normativa del tributo cuando esta lo regula. -/
example : DomicilioFiscal.criterio { clase := .noResidente, laNormativaDelTributoLoRegula := true } =
  .normativaDelTributo := by decide
/-- [LGT 48.2.d] En su defecto, por el domicilio de su representante. -/
example : DomicilioFiscal.criterio { clase := .noResidente, hayRepresentante := true } =
  .domicilioDelRepresentante := by decide

/-- [LGT 48.2.c] Las entidades del apartado 4 del artículo 35 se rigen por la regla de las personas
jurídicas. -/
theorem la_entidad_del_354_se_rige_por_los_parrafos_de_las_personas_juridicas
    (d : DomicilioFiscal) :
    ({ d with clase := .entidadArt354 }).criterio = ({ d with clase := .personaJuridica }).criterio :=
  rfl

/-- [LGT 48.2.a] Sin la opción de la Administración por la gestión centralizada, la persona física tiene su
domicilio en la residencia habitual. -/
theorem la_persona_fisica_tiene_su_residencia_habitual (d : DomicilioFiscal)
    (hc : d.clase = .personaFisica) (h : d.laAdministracionOptaPorLaGestionCentralizada = false) :
    d.criterio = .residenciaHabitual := by
  simp [DomicilioFiscal.criterio, reglaDeLaPersonaFisica, hc, h]

/-- [LGT 48.2.b] La persona jurídica sin la gestión centralizada en el domicilio social y sin poder
determinar el lugar de la gestión tiene su domicilio donde radica el mayor valor del inmovilizado. -/
theorem sin_gestion_determinable_prevalece_el_inmovilizado (d : DomicilioFiscal)
    (hc : d.clase = .personaJuridica) (h1 : d.gestionCentralizadaEnElDomicilioSocial = false)
    (h2 : d.puedeEstablecerseLaGestion = false) :
    d.criterio = .mayorValorDelInmovilizado := by
  simp [DomicilioFiscal.criterio, reglaDeLaPersonaJuridica, hc, h1, h2]

/-- [LGT 48.2.d] [LGT 47] En defecto de normativa del tributo y de establecimiento permanente, el no
residente tiene su domicilio en el de su representante. -/
theorem el_no_residente_va_al_domicilio_de_su_representante (d : DomicilioFiscal)
    (hc : d.clase = .noResidente) (h1 : d.laNormativaDelTributoLoRegula = false)
    (h2 : d.operaMedianteEstablecimientoPermanente = false) (h3 : d.hayRepresentante = true) :
    d.criterio = .domicilioDelRepresentante := by
  simp [DomicilioFiscal.criterio, hc, h1, h2, h3]

/-- [LGT 48.2.d] El establecimiento permanente de una persona jurídica no residente se rige por las reglas
de las personas jurídicas. -/
theorem el_establecimiento_permanente_de_persona_juridica (d : DomicilioFiscal)
    (hc : d.clase = .noResidente) (h1 : d.laNormativaDelTributoLoRegula = false)
    (h2 : d.operaMedianteEstablecimientoPermanente = true)
    (h3 : d.elEstablecimientoEsDeUnaPersonaFisica = false) :
    d.criterio = reglaDeLaPersonaJuridica d := by
  simp [DomicilioFiscal.criterio, hc, h1, h2, h3]

/-- [LGT 48.3] Cambio de domicilio fiscal. -/
structure CambioDeDomicilio where
  /-- Se comunica el cambio a la Administración tributaria. -/
  comunicadoALaAdministracion : Bool := false
  /-- El procedimiento se inició de oficio antes de la comunicación del cambio. -/
  procedimientoIniciadoDeOficioAntesDeLaComunicacion : Bool := false
  /-- El desarrollo reglamentario permite continuar la tramitación por el órgano del domicilio
  inicial. -/
  elDesarrolloReglamentarioLoPermite : Bool := false
  /-- Las notificaciones se realizan conforme al artículo 110. -/
  notificacionesConformeAlArt110 : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 48.3] El cambio de domicilio fiscal no produce efectos frente a la Administración tributaria
hasta que se cumple el deber de comunicación. -/
def CambioDeDomicilio.ProduceEfectos (c : CambioDeDomicilio) : Prop :=
  c.comunicadoALaAdministracion = true

instance (c : CambioDeDomicilio) : Decidable c.ProduceEfectos :=
  inferInstanceAs (Decidable (_ = true))

/-- [LGT 48.3] Los procedimientos iniciados de oficio antes de la comunicación pueden continuar
tramitándose por el órgano del domicilio inicial, siempre que las notificaciones se realicen conforme al
artículo 110 y el desarrollo reglamentario lo permita. -/
def CambioDeDomicilio.PuedeContinuarPorElOrganoDelDomicilioInicial (c : CambioDeDomicilio) : Prop :=
  c.procedimientoIniciadoDeOficioAntesDeLaComunicacion = true ∧
    c.elDesarrolloReglamentarioLoPermite = true ∧ c.notificacionesConformeAlArt110 = true

instance (c : CambioDeDomicilio) : Decidable c.PuedeContinuarPorElOrganoDelDomicilioInicial :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- [LGT 48.3] Sin comunicación, el cambio no produce efectos frente a la Administración. -/
example : ¬ (CambioDeDomicilio.mk false true true true).ProduceEfectos := by decide
/-- [LGT 48.3] Comunicado, sí los produce, y el procedimiento puede continuar por el órgano del domicilio
inicial. -/
example : (CambioDeDomicilio.mk true true true true).ProduceEfectos ∧
    (CambioDeDomicilio.mk true true true true).PuedeContinuarPorElOrganoDelDomicilioInicial := by decide
/-- [LGT 48.3] Sin notificaciones conformes al artículo 110 no puede continuar por el domicilio
inicial. -/
example : ¬ (CambioDeDomicilio.mk true true true false).PuedeContinuarPorElOrganoDelDomicilioInicial :=
  by decide

/-- [LGT 48.3] El cambio de domicilio no produce efectos frente a la Administración mientras no se
comunique. -/
theorem sin_comunicacion_no_hay_efectos (c : CambioDeDomicilio)
    (h : c.comunicadoALaAdministracion = false) : ¬ c.ProduceEfectos := by
  simp [CambioDeDomicilio.ProduceEfectos, h]

/-- [LGT 48.3] La comunicación no impide que el procedimiento iniciado de oficio antes siga tramitándose
por el órgano del domicilio inicial: son dos reglas independientes. -/
theorem comunicar_no_impide_continuar_en_el_organo_inicial (c : CambioDeDomicilio)
    (h1 : c.comunicadoALaAdministracion = true)
    (h2 : c.procedimientoIniciadoDeOficioAntesDeLaComunicacion = true)
    (h3 : c.elDesarrolloReglamentarioLoPermite = true) (h4 : c.notificacionesConformeAlArt110 = true) :
    c.ProduceEfectos ∧ c.PuedeContinuarPorElOrganoDelDomicilioInicial :=
  ⟨h1, h2, h3, h4⟩

/-- [LGT 48.3] La continuación por el órgano del domicilio inicial exige que las notificaciones se realicen
conforme al artículo 110. -/
theorem la_continuacion_exige_notificar_conforme_al_art110 (c : CambioDeDomicilio)
    (h : c.notificacionesConformeAlArt110 = false) :
    ¬ c.PuedeContinuarPorElOrganoDelDomicilioInicial := by
  intro hc
  simp [CambioDeDomicilio.PuedeContinuarPorElOrganoDelDomicilioInicial, h] at hc

/-- [LGT 48.4] Comprobación y rectificación del domicilio fiscal declarado. -/
structure ComprobacionDelDomicilio where
  /-- La Administración actúa respecto de tributos cuya gestión le compete. -/
  laAdministracionGestionaElTributo : Bool := false
  /-- El procedimiento se sigue con arreglo al procedimiento que se fije reglamentariamente. -/
  sigueElProcedimientoReglamentario : Bool := false
  deriving Repr, DecidableEq

/-- [LGT 48.4] Cada Administración podrá comprobar y rectificar el domicilio fiscal declarado en relación
con los tributos cuya gestión le competa, con arreglo al procedimiento que se fije
reglamentariamente. -/
def ComprobacionDelDomicilio.PuedeComprobarYRectificar (c : ComprobacionDelDomicilio) : Prop :=
  c.laAdministracionGestionaElTributo = true ∧ c.sigueElProcedimientoReglamentario = true

instance (c : ComprobacionDelDomicilio) : Decidable c.PuedeComprobarYRectificar :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT 48.4] La Administración que gestiona el tributo puede comprobar y rectificar el domicilio por el
procedimiento reglamentario. -/
example : ComprobacionDelDomicilio.PuedeComprobarYRectificar
    { laAdministracionGestionaElTributo := true, sigueElProcedimientoReglamentario := true } := by
  decide
/-- [LGT 48.4] Otra Administración no puede comprobarlo respecto de un tributo que no gestiona. -/
example : ¬ ComprobacionDelDomicilio.PuedeComprobarYRectificar
    { sigueElProcedimientoReglamentario := true } := by decide

/-- [LGT 48.4] La comprobación y rectificación del domicilio se limita a los tributos cuya gestión
compete a la Administración que la realiza. -/
theorem la_comprobacion_se_limita_a_los_tributos_que_gestiona (c : ComprobacionDelDomicilio)
    (h : c.laAdministracionGestionaElTributo = false) : ¬ c.PuedeComprobarYRectificar := by
  intro hc
  simp [ComprobacionDelDomicilio.PuedeComprobarYRectificar, h] at hc
end LeyEspanola.LGT.ObligadosYResponsables
