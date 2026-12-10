import LeyEspanola.HaciendasLocales.Tipos

/-!
# Haciendas locales — Título preliminar y título I del TRLRHL: recursos, ordenanzas, tasas,
contribuciones especiales y precios públicos (arts. 1 a 58)

Formaliza el título preliminar y el título I (arts. 1 a 55) del texto refundido de la Ley Reguladora
de las Haciendas Locales, aprobado por el Real Decreto Legislativo 2/2004, de 5 de marzo, y los
arts. 56 a 58 (título II), que remiten a él para las tasas y las contribuciones especiales de los
municipios, sobre el texto consolidado del BOE con última actualización de 07/10/2026
(`fuentes/es/BOE-A-2004-4214.md`).

Se formaliza:
* el ámbito de la ley: qué preceptos son bases del régimen jurídico financiero, con la excepción de
  los apartados 2 y 3 del art. 186 ([TRLRHL 1.1]), la aplicación en todo el territorio sin perjuicio
  de los regímenes financieros forales ([TRLRHL 1.2]) y de los tratados ([TRLRHL 1.3]);
* la enumeración de los recursos de las entidades locales y las prerrogativas de cobranza de los
  ingresos de derecho público ([TRLRHL 2.1.a)] a [TRLRHL 2.1.h)], [TRLRHL 2.2]);
* los ingresos de derecho privado: qué es patrimonio, la exclusión de todo lo que proceda del
  dominio público y la desafectación con derecho preferente del último concesionario
  ([TRLRHL 3.1] a [TRLRHL 3.4]), su régimen jurídico ([TRLRHL 4]) y la limitación de destino de los
  productos de enajenación o gravamen ([TRLRHL 5]);
* los principios de tributación local ([TRLRHL 6.a)] a [TRLRHL 6.c)]), la delegación de facultades y
  sus requisitos ([TRLRHL 7.1] a [TRLRHL 7.4]), los deberes de colaboración y quién actúa fuera del
  territorio ([TRLRHL 8.2] a [TRLRHL 8.4]), los beneficios fiscales admisibles, la bonificación del
  5 por ciento por colaboración en la recaudación y la compensación ([TRLRHL 9.1] a [TRLRHL 9.3]),
  los recargos e intereses de demora y su excepción en los aplazamientos ([TRLRHL 10]), el régimen
  sancionador ([TRLRHL 11]), la adaptación por ordenanza sin contravenir el contenido material
  ([TRLRHL 12.2]) y quién evacua las consultas ([TRLRHL 13]);
* la revisión de los actos en vía administrativa: la remisión a los procedimientos especiales y la
  irrevisabilidad de lo confirmado por sentencia firme ([TRLRHL 14.1], [TRLRHL 14.1.a)],
  [TRLRHL 14.1.b)]), el recurso de reposición como única vía contra los actos de aplicación
  ([TRLRHL 14.2]), con su objeto y su carácter previo a la reclamación económico-administrativa
  ([TRLRHL 14.2.a)]), el órgano que resuelve ([TRLRHL 14.2.b)]), el plazo de interposición de un mes
  desde la notificación o el fin de la exposición del padrón ([TRLRHL 14.2.c)]), la legitimación
  ([TRLRHL 14.2.d)]), la comparecencia sin abogado ni procurador ([TRLRHL 14.2.e)]), el escrito de
  interposición ([TRLRHL 14.2.f)]), la puesta de manifiesto del expediente ([TRLRHL 14.2.g)]), la
  presentación ([TRLRHL 14.2.h)]), la no suspensión y las garantías de la suspensión
  ([TRLRHL 14.2.i)]), la audiencia de otros interesados ([TRLRHL 14.2.j)]), la extensión de la
  revisión ([TRLRHL 14.2.k)]), el plazo de resolución de un mes y el silencio desestimatorio
  ([TRLRHL 14.2.l)]), la forma y el contenido de la resolución ([TRLRHL 14.2.m)]), la notificación en
  diez días ([TRLRHL 14.2.n)]) y la impugnación de la resolución ([TRLRHL 14.2.ñ)]);
* las ordenanzas fiscales: la imposición y ordenación y su aprobación ([TRLRHL 15.1] a
  [TRLRHL 15.3]), el contenido mínimo y la aprobación simultánea ([TRLRHL 16.1.a)] a
  [TRLRHL 16.1.c)], [TRLRHL 16.1], [TRLRHL 16.2]), la exposición pública mínima de treinta días
  ([TRLRHL 17.1]), los anuncios en el boletín y el diario según la población ([TRLRHL 17.2]), la
  aprobación definitiva automática si no hay reclamaciones ([TRLRHL 17.3]), la publicación íntegra
  como condición de la entrada en vigor ([TRLRHL 17.4]), la edición del texto y las copias
  ([TRLRHL 17.5]), los interesados ([TRLRHL 18.a)], [TRLRHL 18.b)]) y la impugnación directa ante la
  jurisdicción contencioso-administrativa con los efectos de la sentencia firme ([TRLRHL 19.1],
  [TRLRHL 19.2]);
* las tasas: la utilización privativa o el aprovechamiento especial del dominio público frente a los
  servicios y actividades no voluntarios o no prestados por el sector privado ([TRLRHL 20.1.A)],
  [TRLRHL 20.1.B)], [TRLRHL 20.1.B).a)], [TRLRHL 20.1.B).b)], [TRLRHL 20.2]), los supuestos
  enumerados «en particular» ([TRLRHL 20.3.a)] a [TRLRHL 20.3.v)], [TRLRHL 20.4.a)] a
  [TRLRHL 20.4.z)]), la tasa por matrimonio civil ([TRLRHL 20.5]) y las contraprestaciones no
  tributarias ([TRLRHL 20.6]), la prohibición de tasas por los servicios básicos del art. 21.1 y la
  exención de las Administraciones por los aprovechamientos inherentes a las comunicaciones
  ([TRLRHL 21.1.a)] a [TRLRHL 21.1.f)], [TRLRHL 21.2]), la compatibilidad con las contribuciones
  especiales ([TRLRHL 22]), los sujetos pasivos y los sustitutos ([TRLRHL 23.1.a)],
  [TRLRHL 23.1.b)], [TRLRHL 23.2.a)] a [TRLRHL 23.2.d)]), la cuantía: valor de mercado, licitación y
  el **1,5 por ciento** de los ingresos brutos de las empresas suministradoras ([TRLRHL 24.1.a)],
  [TRLRHL 24.1.b)], [TRLRHL 24.1.c)]), el tope del coste
  real o previsible ([TRLRHL 24.2]), las formas de cuota ([TRLRHL 24.3]), la capacidad económica
  ([TRLRHL 24.4]), el reintegro por destrucción del dominio público y su no condonación
  ([TRLRHL 24.5]) y la bonificación de hasta el 95 por ciento en la recogida de residuos
  ([TRLRHL 24.6]); el informe técnico-económico ([TRLRHL 25]), el devengo ([TRLRHL 26.1.a)],
  [TRLRHL 26.1.b)], [TRLRHL 26.2], [TRLRHL 26.3]) y la gestión ([TRLRHL 27.1], [TRLRHL 27.2]);
* las contribuciones especiales: el hecho imponible ([TRLRHL 28]), las obras y servicios locales
  ([TRLRHL 29.1.a)] a [TRLRHL 29.1.c)], [TRLRHL 29.2], [TRLRHL 29.3]), el sujeto pasivo y los
  beneficiarios especiales ([TRLRHL 30.1], [TRLRHL 30.2.a)] a [TRLRHL 30.2.d)]), la base imponible con
  el **90 por ciento** del coste soportado y el coste que la integra ([TRLRHL 31.1],
  [TRLRHL 31.2.a)] a [TRLRHL 31.2.e)],
  [TRLRHL 31.3], [TRLRHL 31.4], [TRLRHL 31.5], [TRLRHL 31.6]), los módulos de reparto y el tope del
  5 por ciento de las primas en el servicio de extinción de incendios, con el traslado del exceso
  ([TRLRHL 32.1.a)] a [TRLRHL 32.1.c)], [TRLRHL 32.2], [TRLRHL 32.3]), el devengo y los anticipos
  ([TRLRHL 33.1] a [TRLRHL 33.5]), los acuerdos de imposición y ordenación y el recurso contra las
  cuotas ([TRLRHL 34.1] a [TRLRHL 34.4]), la gestión ([TRLRHL 35.1], [TRLRHL 35.2]) y las
  asociaciones administrativas de contribuyentes ([TRLRHL 36.1], [TRLRHL 36.2], [TRLRHL 37]);
* los impuestos y recargos ([TRLRHL 38.1], [TRLRHL 38.2]), la norma que regula cada participación
  ([TRLRHL 39.1], [TRLRHL 39.2]) y las subvenciones afectadas ([TRLRHL 40.1], [TRLRHL 40.2]);
* los precios públicos: el concepto y la exclusión de los supuestos del art. 20.1.B)
  ([TRLRHL 41]), la prohibición de los servicios del art. 21 ([TRLRHL 42]), los obligados al pago
  ([TRLRHL 43]), el **suelo mínimo del coste** y su excepción por razones sociales, benéficas,
  culturales o de interés público ([TRLRHL 44.1], [TRLRHL 44.2]), la gestión ([TRLRHL 45]), el
  nacimiento de la obligación, la devolución y el apremio ([TRLRHL 46.1] a [TRLRHL 46.3]) y la
  fijación por el Pleno, con la atribución a organismos autónomos sólo si cubren el coste
  ([TRLRHL 47.1], [TRLRHL 47.2]);
* las operaciones de crédito en lo que tiene regla comprobable: modalidades ([TRLRHL 48]), el
  principio de prudencia financiera y la autorización de avales y medidas de apoyo
  ([TRLRHL 48 bis.1] a [TRLRHL 48 bis.5]), la finalidad y los avales ([TRLRHL 49.1] a
  [TRLRHL 49.8]), la exigencia de presupuesto aprobado ([TRLRHL 50]), el tope del
  30 por ciento del crédito a corto plazo ([TRLRHL 51]), la competencia del presidente con los
  topes del 10 y del 15 por ciento ([TRLRHL 52.2]), el ahorro neto negativo, el tope
  del 110 por ciento, la opción del escenario de consolidación y las operaciones que exigen
  autorización del Ministerio ([TRLRHL 53.1] a [TRLRHL 53.9]), las operaciones de los organismos
  autónomos ([TRLRHL 54]) y la central de información de riesgos ([TRLRHL 55.1] a [TRLRHL 55.4]);
* la remisión municipal: los recursos de los municipios ([TRLRHL 56]) y las tasas y contribuciones
  especiales de los ayuntamientos ([TRLRHL 57], [TRLRHL 58]).

Simplificaciones:
* Los plazos se miden en días, meses y años, y el mes se traduce a días con `diasPorMes` como
  parámetro (30 por defecto), porque ni el art. 14.2.c) ni el 14.2.l) fijan la equivalencia; los
  plazos de meses no distinguen días hábiles, que no desplazan meses de fecha a fecha.
  Caso: un mes son 30 días con el valor por defecto y 31 con `diasPorMes := 31`.
  Fuente: arts. 14.2.c) y 14.2.l) TRLRHL (BOE-A-2004-4214), que dicen «un mes» sin equivalencia.
* Las fechas son días contados desde el día siguiente al hecho que abre el plazo
  (`diasDesdeElHechoQueAbreElPlazo`), no calendarios con festivos: el modelo comprueba el cómputo de
  la regla, no el calendario laboral de cada entidad.
  Caso: interponer 30 días después de la notificación está en plazo y 31 días no.
  Fuente: art. 14.2.c) TRLRHL («desde el día siguiente al de la notificación expresa»).
* La enumeración «en particular» de supuestos de tasa de los arts. 20.3 y 20.4 es abierta («podrán
  establecer tasas por cualquier supuesto»); se citan completas y se modelan como lista abierta, sin
  una regla por letra, porque ninguna de esas letras cambia por sí sola el resultado de las reglas
  que se formalizan.
  Caso: una tasa por ocupación del vuelo de la vía pública cae en el art. 20.3.j) y se cuantifica por
  el art. 24.1.c) si la ocupa una empresa de suministros; el modelo la trata por la regla general del
  aprovechamiento especial, que es la que decide el importe.
  Fuente: art. 20.3 TRLRHL («podrán establecer tasas por cualquier supuesto de utilización privativa
  o aprovechamiento especial»).
* Los importes en céntimos y los porcentajes en puntos básicos (1,5 % = 150 pb, 5 % = 500 pb,
  90 % = 9000 pb, 95 % = 9500 pb, 30 % = 3000 pb, 110 % = 11000 pb) truncan al céntimo inferior al
  aplicar el porcentaje, como hace `aplicarPuntosBasicos`.
  Caso: el 1,5 por ciento de 1.000,01 euros de facturación son 15,00 euros y no 15,000015.
  Fuente: art. 24.1.c) TRLRHL, que fija el porcentaje sin regla de redondeo.
* La garantía de la suspensión del art. 14.2.i) se modela como un dato del recurso (se aportaron o
  no las garantías del escrito de interposición, art. 14.2.f), sin enumerar aval, depósito o fianza,
  que fija la remisión al Real Decreto 2244/1979 y al Real Decreto 391/1996.
  Caso: con garantías aportadas y suspensión pedida la ejecución se suspende; sin ellas no.
  Fuente: art. 14.2.i) y 14.2.f) TRLRHL.
* Las restas de importes truncan a cero (`restarTruncado`): si la subvención supera el coste, el
  coste soportado es cero; si los anticipos superan la cuota, no queda cuota a pagar.
  Caso: un coste de 1.000 euros subvencionado con 1.500 deja un coste soportado de 0 y una base
  máxima de 0, no una base negativa.
  Fuente: arts. 31.5 y 33.4 TRLRHL, que no prevén bases ni cuotas negativas.

Interpretaciones (con la bifurcación en `Criterios` cuando cambia el resultado):
* Los plazos que el texto señala sólo en «días» —la exposición pública de las ordenanzas y los cinco
  y diez días del recurso de reposición— se cuentan por días naturales en la lectura adoptada,
  porque cuando el legislador quiere días hábiles lo dice (art. 110.2.a), fuera de este rango, dice
  «treinta días hábiles»); la alternativa es contarlos por días hábiles.
  Caso: una exposición de 30 días naturales con 8 inhábiles deja 22 días hábiles y no llega al
  mínimo si se cuentan por hábiles.
  Fuente: art. 17.1 TRLRHL («durante treinta días, como mínimo», sin «hábiles») y art. 110.2.a)
  TRLRHL («treinta días hábiles»); la lectura alternativa es la del cómputo general del
  procedimiento administrativo, que este módulo no lee en `fuentes/`.
* El art. 32.1.a) enumera los módulos de reparto «con carácter general»; se lee como lista cerrada
  (lectura adoptada), porque el precepto no lleva la cláusula abierta que sí usa el art. 20.3
  («cualquier supuesto»); la alternativa es admitir cualquier módulo que atienda a la clase y
  naturaleza de las obras.
  Caso: repartir la contribución especial por número de habitantes del inmueble no cabe con la
  lista cerrada y sí con la abierta.
  Fuente: art. 32.1.a) TRLRHL.

No formalizado:
- [TRLRHL 1.1] no formalizado: el alcance competencial de las bases del art. 149.1.18.ª de la
  Constitución; se registra qué preceptos son bases y con qué título constitucional.
- [TRLRHL 3.2] no formalizado: la afectación al uso o servicio público que separa el patrimonio del
  dominio público; se usa como dato del tipo `Bien`.
- [TRLRHL 7.3] no formalizado: la supletoriedad de la Ley General Tributaria en los procedimientos y
  trámites de la gestión delegada.
- [TRLRHL 8.1] no formalizado: el deber genérico de colaboración entre Administraciones, que se
  modela por sus manifestaciones del art. 8.2.
- [TRLRHL 11] no formalizado: los tipos de infracciones y sanciones de la Ley General Tributaria, que
  no se reproducen; sólo se registra qué normas se aplican.
- [TRLRHL 12.1] no formalizado: la remisión a la Ley General Tributaria para la gestión, liquidación,
  inspección y recaudación.
- [TRLRHL 14.1.a)] no formalizado: el procedimiento de devolución de ingresos indebidos y de
  rectificación de errores materiales de los arts. 32 y 220 de la Ley 58/2003.
- [TRLRHL 20.6] no formalizado: el informe preceptivo de las Administraciones con facultad de
  intervención durante la aprobación de la ordenanza de las contraprestaciones no tributarias.
- [TRLRHL 23.1.a)] no formalizado: la apreciación del beneficio particular en el disfrute del dominio
  público; se registra la remisión a los supuestos del art. 20.3.
- [TRLRHL 24.4] no formalizado: la capacidad económica como criterio potestativo, sin cifra ni regla
  comprobable.
- [TRLRHL 29.2] no formalizado: la titularidad del capital de las sociedades mercantiles por medio de
  las que se ejecutan las obras, que se recibe como dato.
- [TRLRHL 36.1] no formalizado: el compromiso de los asociados de sufragar la parte que corresponda
  aportar a la entidad cuando su situación financiera no lo permitiera.
- [TRLRHL 39.1] no formalizado: la cuantía y los criterios de la participación en los tributos del
  Estado, que fija el título III de la ley, fuera de este rango.
- [TRLRHL 39.2] no formalizado: la cuantía y la forma de la participación en los tributos de las
  comunidades autónomas, que fijan las leyes de sus Parlamentos.
- [TRLRHL 48 bis.2] no formalizado: la enumeración de activos, pasivos y garantías como instrumentos
  financieros; es una definición sin regla de cuantía.
- [TRLRHL 48 bis.3] no formalizado: las condiciones concretas que fijan las resoluciones de la
  Secretaría General del Tesoro y de Coordinación Autónoma y Local.
- [TRLRHL 49.2] no formalizado: el elenco de instrumentos del crédito (emisión pública de deuda,
  préstamos, conversión y sustitución), que se registra como modalidades sin regla de cuantía.
- [TRLRHL 49.5] no formalizado: la suficiencia de las garantías de las operaciones de crédito, que se
  registran como posibles.
- [TRLRHL 52.1] no formalizado: la remisión al texto refundido de la Ley de Contratos y la adaptación
  presupuestaria previa a la concertación.
- [TRLRHL 53.3] no formalizado: la dispensa del plan de saneamiento en las operaciones de sustitución
  que disminuyan la carga financiera o el riesgo.
- [TRLRHL 53.6] no formalizado: la prohibición de que adquieran firmeza los compromisos de gasto
  vinculados a la operación mientras falte la autorización.
- [TRLRHL 53.7] no formalizado: los criterios de otorgamiento de la autorización (estabilidad
  presupuestaria, remanente de tesorería, plazo de amortización, rentabilidad), que son discrecionales.
- [TRLRHL 53.8] no formalizado: la comunicación al Ministerio de Hacienda de las operaciones
  autorizadas por las comunidades autónomas y de las que no requieren autorización.
- [TRLRHL 53.9] no formalizado: los límites anuales de acceso al crédito que puedan fijar las Leyes de
  Presupuestos Generales del Estado, que no tienen cifra en la ley.
- [TRLRHL 55.1] no formalizado: la central de información de riesgos como registro y el carácter
  público de sus datos; se registra el deber de informar.
- [TRLRHL 55.2] no formalizado: la colaboración del Banco de España a través de su Servicio Central de
  Información de Riesgos.
- [TRLRHL 55.3] no formalizado: la facultad del Ministerio de requerir al Banco de España otros datos
  concretos de endeudamiento.
-/

namespace LeyEspanola.HaciendasLocales.TasasYContribuciones

open LeyEspanola.HaciendasLocales

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Arts. 17.1, 14.2.j), 14.2.k) y 14.2.n): ¿los plazos que el texto señala sólo en «días» se
  cuentan por días hábiles? `false` = no, se cuentan por días naturales (lectura adoptada, porque el
  art. 110.2.a) dice «treinta días hábiles» cuando quiere hábiles); `true` = sí.
  Caso: una exposición de 30 días naturales con 8 inhábiles deja 22 hábiles: con `false` cumple el
  mínimo del art. 17.1 y con `true` no lo cumple.
  Fuente: art. 17.1 TRLRHL (BOE-A-2004-4214): «durante treinta días, como mínimo», sin «hábiles»;
  art. 110.2.a) TRLRHL: «el plazo será de treinta días hábiles». -/
  diasEnHabiles : Bool := false
  /-- Art. 32.1.a): ¿la enumeración de módulos de reparto (metros lineales de fachada, superficie,
  volumen edificable y valor catastral) es cerrada? `false` = sí, es cerrada (lectura adoptada,
  porque el precepto no lleva la cláusula abierta del art. 20.3); `true` = admite cualquier módulo
  que atienda a la clase y naturaleza de las obras.
  Caso: repartir la contribución especial por número de habitantes del inmueble no cabe con `false`
  y sí con `true`.
  Fuente: art. 32.1.a) TRLRHL: «se aplicarán conjunta o separadamente, como módulos de reparto, los
  metros lineales de fachada de los inmuebles, su superficie, su volumen edificable y el valor
  catastral a efectos del Impuesto sobre Bienes Inmuebles». -/
  modulosDeRepartoAbiertos : Bool := false

/-! ## Plazos y cómputo -/

/-- Unidad de un plazo del título. -/
inductive UnidadPlazo where
  /-- Días. -/
  | dias
  /-- Meses de fecha a fecha. -/
  | meses
  /-- Años. -/
  | anios
  deriving Repr, DecidableEq

/-- Un plazo del título: cantidad y unidad. -/
structure Plazo where
  /-- Número de unidades. -/
  cantidad : Nat
  /-- Unidad del plazo. -/
  unidad : UnidadPlazo
  deriving Repr, DecidableEq

/-- Plazo de `n` días. -/
def Plazo.dias (n : Nat) : Plazo := ⟨n, .dias⟩

/-- Plazo de `n` meses. -/
def Plazo.meses (n : Nat) : Plazo := ⟨n, .meses⟩

/-- Plazo de `n` años. -/
def Plazo.anios (n : Nat) : Plazo := ⟨n, .anios⟩

/-- Días equivalentes de un plazo, con la equivalencia mes/día recibida como parámetro.

Simplificación: ni el art. 14.2.c) ni el 14.2.l) fijan cuántos días tiene un mes a estos efectos; se
recibe `diasPorMes` (30 por defecto) en lugar de inventar una constante.
Caso: un mes son 30 días con el valor por defecto y 31 con `diasPorMes := 31`.
Fuente: arts. 14.2.c) y 14.2.l) TRLRHL, que dicen «un mes» sin dar la equivalencia. -/
def Plazo.diasEquivalentes (p : Plazo) (diasPorMes : Nat := 30) : Nat :=
  match p.unidad with
  | .dias => p.cantidad
  | .meses => p.cantidad * diasPorMes
  | .anios => p.cantidad * 12 * diasPorMes

/-- El trámite se ha realizado dentro del plazo: los días transcurridos no exceden los que dura. -/
def DentroDelPlazo (p : Plazo) (transcurridos : Nat) (diasPorMes : Nat := 30) : Prop :=
  transcurridos ≤ p.diasEquivalentes diasPorMes

instance (p : Plazo) (transcurridos diasPorMes : Nat) :
    Decidable (DentroDelPlazo p transcurridos diasPorMes) :=
  inferInstanceAs (Decidable (transcurridos ≤ p.diasEquivalentes diasPorMes))

/-- Si un trámite cabe en un plazo, también cabe cualquier número menor de días. -/
theorem DentroDelPlazo.monotono {p : Plazo} {a b diasPorMes : Nat} (hba : b ≤ a)
    (h : DentroDelPlazo p a diasPorMes) : DentroDelPlazo p b diasPorMes :=
  Nat.le_trans hba h

/-- Un plazo de días dura exactamente sus días. -/
theorem plazoDeDias (n diasPorMes : Nat) :
    (Plazo.dias n).diasEquivalentes diasPorMes = n := rfl

/-- Un plazo de meses dura sus meses por los días que se den al mes. -/
theorem plazoDeMeses (n diasPorMes : Nat) :
    (Plazo.meses n).diasEquivalentes diasPorMes = n * diasPorMes := rfl

example : DentroDelPlazo (Plazo.meses 1) 30 := by decide
example : ¬ DentroDelPlazo (Plazo.meses 1) 31 := by decide
example : (Plazo.anios 5).diasEquivalentes 30 = 1800 := by decide

/-- Días transcurridos desde el hecho que abre un plazo, contados por separado como naturales y
como hábiles, para los plazos que la ley señala sólo en «días» ([TRLRHL 17.1], [TRLRHL 14.2.j)]). -/
structure Computo where
  /-- Días naturales transcurridos. -/
  naturales : Nat := 0
  /-- Días hábiles transcurridos. -/
  habiles : Nat := 0
  deriving Repr, DecidableEq

/-- Días que cuentan para un plazo: los hábiles sólo si el plazo es de días y el criterio los elige;
los plazos de meses y años se cuentan siempre por días naturales. -/
def Computo.dias (c : Computo) (p : Plazo) (criterios : Criterios := {}) : Nat :=
  match p.unidad with
  | .dias => if criterios.diasEnHabiles then c.habiles else c.naturales
  | _ => c.naturales

/-- El trámite está en plazo según los días que cuentan. -/
def Computo.dentroDe (c : Computo) (p : Plazo) (diasPorMes : Nat := 30)
    (criterios : Criterios := {}) : Prop :=
  c.dias p criterios ≤ p.diasEquivalentes diasPorMes

instance (c : Computo) (p : Plazo) (diasPorMes : Nat) (criterios : Criterios) :
    Decidable (c.dentroDe p diasPorMes criterios) :=
  inferInstanceAs (Decidable (c.dias p criterios ≤ p.diasEquivalentes diasPorMes))

/-- El trámite alcanza el mínimo que la ley exige: los días que cuentan llegan a los que pide el
plazo (el caso de la exposición pública del art. 17.1, que es un mínimo y no un máximo). -/
def Computo.alcanzaElMinimo (c : Computo) (p : Plazo) (diasPorMes : Nat := 30)
    (criterios : Criterios := {}) : Prop :=
  p.diasEquivalentes diasPorMes ≤ c.dias p criterios

instance (c : Computo) (p : Plazo) (diasPorMes : Nat) (criterios : Criterios) :
    Decidable (c.alcanzaElMinimo p diasPorMes criterios) :=
  inferInstanceAs (Decidable (p.diasEquivalentes diasPorMes ≤ c.dias p criterios))

/-- [TRLRHL 17.1] Los mismos treinta días naturales de exposición alcanzan el mínimo si se cuentan por
días naturales y no lo alcanzan si se cuentan por hábiles y hay inhábiles en medio. -/
theorem el_computo_de_la_exposicion_cambia_el_resultado :
    (Computo.alcanzaElMinimo { naturales := 30, habiles := 22 } (Plazo.dias 30) 30
        { diasEnHabiles := false }) ∧
      ¬ (Computo.alcanzaElMinimo { naturales := 30, habiles := 22 } (Plazo.dias 30) 30
        { diasEnHabiles := true }) := by
  decide

/-- [TRLRHL 17.1] Un plazo de días se cumple en cuanto los días que cuentan no exceden. -/
theorem en_plazo_por_dias_naturales (dias t : Nat) (ht : t ≤ dias) :
    ({ naturales := t, habiles := 0 } : Computo).dentroDe (Plazo.dias dias) :=
  ht

/-! ## Arts. 1 a 2. Ámbito y enumeración de recursos -/

/-- [TRLRHL 1.1] Materias de la ley, con el título constitucional con que se dictan: el sistema
tributario local, en virtud del art. 133 de la Constitución; las participaciones en los tributos del
Estado, en virtud del art. 142; el resto del régimen jurídico financiero, como bases dictadas al
amparo del art. 149.1.18.ª. -/
inductive MateriaDeLaLey where
  /-- El sistema tributario local (art. 133 CE). -/
  | sistemaTributarioLocal
  /-- Las participaciones en los tributos del Estado a que se refiere el art. 142 CE. -/
  | participacionesEnTributosDelEstado
  /-- El resto de los preceptos, bases del régimen jurídico financiero (art. 149.1.18.ª CE). -/
  | restoDelRegimenJuridicoFinanciero
  deriving Repr, DecidableEq

/-- [TRLRHL 1.1] Materia de cada bloque y artículo de la Constitución con que se dicta. -/
def MateriaDeLaLey.articuloCE : MateriaDeLaLey → Nat
  | .sistemaTributarioLocal => 133
  | .participacionesEnTributosDelEstado => 142
  | .restoDelRegimenJuridicoFinanciero => 149

/-- [TRLRHL 1.1] Son bases del régimen jurídico financiero los preceptos de la ley, con excepción de
los apartados 2 y 3 del art. 186. -/
def esBaseDelRegimenJuridicoFinanciero (numero apartado : Nat) : Bool :=
  !(numero = 186 && (apartado = 2 || apartado = 3))

example : esBaseDelRegimenJuridicoFinanciero 14 2 = true := by decide
example : esBaseDelRegimenJuridicoFinanciero 186 1 = true := by decide
example : esBaseDelRegimenJuridicoFinanciero 186 2 = false := by decide
example : esBaseDelRegimenJuridicoFinanciero 186 3 = false := by decide

/-- [TRLRHL 1.1] La excepción del art. 186 alcanza exactamente a sus apartados 2 y 3. -/
theorem los_apartados_dos_y_tres_del_186_no_son_bases (apartado : Nat)
    (h : apartado = 2 ∨ apartado = 3) : esBaseDelRegimenJuridicoFinanciero 186 apartado = false := by
  rcases h with rfl | rfl <;> decide

/-- [TRLRHL 1.1] Cualquier otro precepto, del artículo que sea, sí es base. -/
theorem todo_lo_demas_es_base (numero apartado : Nat) (h : numero ≠ 186) :
    esBaseDelRegimenJuridicoFinanciero numero apartado = true := by
  unfold esBaseDelRegimenJuridicoFinanciero
  simp [h]

/-- [TRLRHL 1.2] Territorios a los que se aplica la ley. -/
inductive Territorio where
  /-- Territorio de régimen común. -/
  | regimenComun
  /-- Territorios históricos del País Vasco y Navarra, con régimen financiero foral. -/
  | regimenForal
  deriving Repr, DecidableEq

/-- [TRLRHL 1.2] La ley se aplica en todo el territorio nacional; los regímenes financieros forales
subsisten («sin perjuicio»), de modo que la ley no los desplaza. -/
def aplicacion (t : Territorio) : Bool :=
  match t with
  | .regimenComun => true
  | .regimenForal => true

/-- [TRLRHL 1.2] La ley no desplaza el régimen financiero foral. -/
def desplazaElRegimenForal : Bool := false

/-- [TRLRHL 1.3] La ley se aplica sin perjuicio de los tratados y convenios internacionales. -/
def desplazaLosTratados : Bool := false

theorem la_ley_se_aplica_tambien_en_los_territorios_forales :
    aplicacion .regimenForal = true := rfl

theorem el_regimen_foral_subsiste (t : Territorio) :
    aplicacion t = true ∧ desplazaElRegimenForal = false := by
  cases t <;> exact ⟨rfl, rfl⟩

/-- [TRLRHL 2.1.a)] a [TRLRHL 2.1.h)] Recursos que constituyen la hacienda de las entidades locales. -/
inductive Recurso where
  /-- [TRLRHL 2.1.a)] Los ingresos procedentes de su patrimonio y demás de derecho privado. -/
  | patrimonioYDerechoPrivado
  /-- [TRLRHL 2.1.b)] Los tributos propios (tasas, contribuciones especiales e impuestos) y los
  recargos exigibles sobre los impuestos de las comunidades autónomas o de otras entidades locales. -/
  | tributosPropiosYRecargos
  /-- [TRLRHL 2.1.c)] Las participaciones en los tributos del Estado y de las comunidades autónomas. -/
  | participacionesEnTributos
  /-- [TRLRHL 2.1.d)] Las subvenciones. -/
  | subvenciones
  /-- [TRLRHL 2.1.e)] Los percibidos en concepto de precios públicos. -/
  | preciosPublicos
  /-- [TRLRHL 2.1.f)] El producto de las operaciones de crédito. -/
  | operacionesDeCredito
  /-- [TRLRHL 2.1.g)] El producto de las multas y sanciones en el ámbito de sus competencias. -/
  | multasYSanciones
  /-- [TRLRHL 2.1.h)] Las demás prestaciones de derecho público. -/
  | otrasPrestacionesDeDerechoPublico
  deriving Repr, DecidableEq

/-- [TRLRHL 2.1.a)] Sólo los ingresos patrimoniales son de derecho privado; el resto de la
enumeración son ingresos de derecho público. -/
def Recurso.esDeDerechoPublico : Recurso → Bool
  | .patrimonioYDerechoPrivado => false
  | .tributosPropiosYRecargos => true
  | .participacionesEnTributos => true
  | .subvenciones => true
  | .preciosPublicos => true
  | .operacionesDeCredito => true
  | .multasYSanciones => true
  | .otrasPrestacionesDeDerechoPublico => true

/-- [TRLRHL 2.2] Para la cobranza de los tributos y de las cantidades que como ingresos de derecho
público debe percibir la hacienda local —prestaciones patrimoniales de carácter público no
tributarias, precios públicos, multas y sanciones—, ostenta las prerrogativas de la hacienda del
Estado. -/
def Recurso.admitePrerrogativasDeCobranza (r : Recurso) : Bool :=
  r.esDeDerechoPublico

theorem el_patrimonio_no_goza_de_prerrogativas :
    Recurso.patrimonioYDerechoPrivado.admitePrerrogativasDeCobranza = false := rfl

theorem los_precios_publicos_gozan_de_prerrogativas :
    Recurso.preciosPublicos.admitePrerrogativasDeCobranza = true := rfl

/-- [TRLRHL 2.2] Las prerrogativas de cobranza alcanzan a todo ingreso de derecho público y no a los
de derecho privado: la enumeración del art. 2.1 se divide en dos regímenes de cobro. -/
theorem solo_lo_de_derecho_publico_tiene_prerrogativas (r : Recurso) :
    r.admitePrerrogativasDeCobranza = r.esDeDerechoPublico := rfl

/-! ## Arts. 3 a 5. Ingresos de derecho privado -/

/-- [TRLRHL 3.2] Bienes de las entidades locales: los patrimoniales y los de dominio público, que
son los afectos al uso o servicio público. -/
inductive Bien where
  /-- Bien patrimonial: de su propiedad, no afecto al uso o servicio público ([TRLRHL 3.2]). -/
  | patrimonial
  /-- Bien de dominio público local ([TRLRHL 3.2]). -/
  | dominioPublico
  deriving Repr, DecidableEq

/-- [TRLRHL 3.1] Origen de un ingreso de derecho privado: rendimientos o productos de cualquier
naturaleza derivados del patrimonio, o adquisiciones a título de herencia, legado o donación. -/
inductive OrigenDelIngresoPrivado where
  /-- Rendimiento o producto de cualquier naturaleza derivado del patrimonio ([TRLRHL 3.1]). -/
  | rendimientoDelPatrimonio
  /-- Adquisición a título de herencia ([TRLRHL 3.1]). -/
  | herencia
  /-- Adquisición a título de legado ([TRLRHL 3.1]). -/
  | legado
  /-- Adquisición a título de donación ([TRLRHL 3.1]). -/
  | donacion
  deriving Repr, DecidableEq

/-- [TRLRHL 3.1] [TRLRHL 3.3] Es ingreso de derecho privado el rendimiento del patrimonio y toda
adquisición a título gratuito; en ningún caso lo es el que proceda, por cualquier concepto, de los
bienes de dominio público local. -/
def esIngresoDeDerechoPrivado : OrigenDelIngresoPrivado → Bien → Bool
  | .rendimientoDelPatrimonio, .patrimonial => true
  | .rendimientoDelPatrimonio, .dominioPublico => false
  | _, .dominioPublico => false
  | _, .patrimonial => true

example : esIngresoDeDerechoPrivado .rendimientoDelPatrimonio .patrimonial = true := by decide
example : esIngresoDeDerechoPrivado .donacion .patrimonial = true := by decide
example : esIngresoDeDerechoPrivado .donacion .dominioPublico = false := by decide

/-- [TRLRHL 3.3] Ningún ingreso procedente del dominio público local es de derecho privado, sea cual
sea su concepto. -/
theorem nada_del_dominio_publico_es_de_derecho_privado (o : OrigenDelIngresoPrivado) :
    esIngresoDeDerechoPrivado o .dominioPublico = false := by
  cases o <;> rfl

/-- [TRLRHL 3.1] Toda adquisición a título gratuito sobre bienes patrimoniales es ingreso de derecho
privado. -/
theorem la_adquisicion_gratuita_es_de_derecho_privado (o : OrigenDelIngresoPrivado)
    (h : o ≠ .rendimientoDelPatrimonio) : esIngresoDeDerechoPrivado o .patrimonial = true := by
  match o with
  | .rendimientoDelPatrimonio => exact absurd rfl h
  | .herencia => rfl
  | .legado => rfl
  | .donacion => rfl

/-- [TRLRHL 3.4] Desafectación de un bien de dominio público y venta posterior: su importe es ingreso
de derecho privado, y el último concesionario tiene derecho preferente de adquisición directa sin
subasta, salvo que la legislación de desarrollo de la comunidad autónoma prevea otra cosa. -/
def derechoPreferenteDelUltimoConcesionario (legislacionAutonomicaPreveOtraCosa : Bool) : Bool :=
  !legislacionAutonomicaPreveOtraCosa

theorem la_desafectacion_genera_ingreso_privado :
    esIngresoDeDerechoPrivado .rendimientoDelPatrimonio .patrimonial = true := rfl

theorem sin_legislacion_autonomica_contraria_hay_preferencia :
    derechoPreferenteDelUltimoConcesionario false = true := rfl

theorem la_legislacion_autonomica_puede_apartar_la_preferencia :
    derechoPreferenteDelUltimoConcesionario true = false := rfl

/-- [TRLRHL 4] Vía de efectividad de los derechos de la hacienda local. -/
inductive ViaDeCobro where
  /-- Las normas y procedimientos del derecho privado ([TRLRHL 4]). -/
  | derechoPrivado
  /-- Las prerrogativas de la hacienda del Estado ([TRLRHL 2.2]). -/
  | prerrogativasDeLaHaciendaDelEstado
  deriving Repr, DecidableEq

/-- [TRLRHL 4] La efectividad de los derechos de la hacienda local de este capítulo se lleva a cabo
con sujeción a las normas y procedimientos del derecho privado. -/
def viaDeCobro (b : Bien) : ViaDeCobro :=
  match b with
  | .patrimonial => .derechoPrivado
  | .dominioPublico => .prerrogativasDeLaHaciendaDelEstado

/-- [TRLRHL 4] La vía de cobro del art. 4 coincide con la división del art. 2.2: derecho privado
para lo patrimonial, prerrogativas para lo de derecho público. -/
theorem la_via_del_articulo_4_coincide_con_la_del_articulo_2 (b : Bien) :
    (viaDeCobro b = .derechoPrivado) ↔
      esIngresoDeDerechoPrivado .rendimientoDelPatrimonio b = true := by
  cases b <;> decide

/-- [TRLRHL 5] Origen de un ingreso procedente de bienes y derechos patrimoniales. -/
inductive OrigenPatrimonial where
  /-- Enajenación de un bien o derecho patrimonial ([TRLRHL 5]). -/
  | enajenacion
  /-- Gravamen de un bien o derecho patrimonial ([TRLRHL 5]). -/
  | gravamen
  /-- Parcela sobrante de vías públicas no edificable ([TRLRHL 5]). -/
  | parcelaSobranteDeViaPublica
  /-- Efectos no utilizables en servicios municipales o provinciales ([TRLRHL 5]). -/
  | efectosNoUtilizables
  deriving Repr, DecidableEq

/-- [TRLRHL 5] Los ingresos procedentes de la enajenación o gravamen de bienes y derechos
patrimoniales no pueden destinarse a financiar gastos corrientes, salvo que se trate de parcelas
sobrantes de vías públicas no edificables o de efectos no utilizables en servicios municipales o
provinciales. -/
def admiteFinanciarGastosCorrientes : OrigenPatrimonial → Bool
  | .enajenacion => false
  | .gravamen => false
  | .parcelaSobranteDeViaPublica => true
  | .efectosNoUtilizables => true

example : admiteFinanciarGastosCorrientes .enajenacion = false := by decide
example : admiteFinanciarGastosCorrientes .parcelaSobranteDeViaPublica = true := by decide

/-- [TRLRHL 5] El producto de la enajenación de un bien patrimonial no financia gastos corrientes. -/
theorem la_enajenacion_no_financia_gastos_corrientes :
    admiteFinanciarGastosCorrientes .enajenacion = false := rfl

/-- [TRLRHL 5] Las dos excepciones del precepto son las únicas que admiten gasto corriente. -/
theorem solo_las_dos_excepciones_admiten_gasto_corriente (o : OrigenPatrimonial)
    (h : admiteFinanciarGastosCorrientes o = true) :
    o = .parcelaSobranteDeViaPublica ∨ o = .efectosNoUtilizables := by
  cases o <;> simp_all [admiteFinanciarGastosCorrientes]

/-! ## Arts. 6 a 13. Principios, delegación, colaboración, beneficios y gestión -/

/-- [TRLRHL 6.a)] [TRLRHL 6.b)] [TRLRHL 6.c)] Caracteres de un tributo propio a efectos de los
principios de tributación local. -/
structure TributoLocal where
  /-- Grava bienes situados, actividades desarrolladas, rendimientos originados o gastos realizados
  fuera del territorio de la entidad ([TRLRHL 6.a)]). -/
  gravaFueraDelTerritorio : Bool := false
  /-- Grava negocios, actos o hechos celebrados o realizados fuera del territorio, o el ejercicio o
  la transmisión de bienes, derechos u obligaciones que no nacieron ni han de cumplirse en él
  ([TRLRHL 6.b)]). -/
  gravaNegociosCelebradosFuera : Bool := false
  /-- Implica obstáculo a la libre circulación de personas, mercancías, servicios o capitales
  ([TRLRHL 6.c)]). -/
  obstaculizaLaLibreCirculacion : Bool := false
  /-- Afecta de manera efectiva a la fijación de la residencia de las personas o a la ubicación de
  empresas y capitales dentro del territorio español ([TRLRHL 6.c)]). -/
  afectaALaFijacionDeLaResidencia : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 6] El tributo respeta los tres principios de tributación local. -/
def TributoLocal.respetaLosPrincipios (t : TributoLocal) : Bool :=
  !t.gravaFueraDelTerritorio && !t.gravaNegociosCelebradosFuera &&
    !t.obstaculizaLaLibreCirculacion && !t.afectaALaFijacionDeLaResidencia

example : TributoLocal.respetaLosPrincipios {} = true := by decide
example : TributoLocal.respetaLosPrincipios { gravaFueraDelTerritorio := true } = false := by decide

/-- [TRLRHL 6.a)] Un tributo que grava bienes situados fuera del territorio no respeta los
principios, por mucho que cumpla los demás. -/
theorem gravar_fuera_del_territorio_viola_los_principios (t : TributoLocal)
    (h : t.gravaFueraDelTerritorio = true) : t.respetaLosPrincipios = false := by
  simp [TributoLocal.respetaLosPrincipios, h]

/-- [TRLRHL 6.c)] Obstaculizar la libre circulación también rompe los principios. -/
theorem obstaculizar_la_circulacion_viola_los_principios (t : TributoLocal)
    (h : t.obstaculizaLaLibreCirculacion = true) : t.respetaLosPrincipios = false := by
  simp [TributoLocal.respetaLosPrincipios, h]

/-- [TRLRHL 7.1] Facultades tributarias que las entidades locales pueden delegar en la comunidad
autónoma o en otras entidades locales en cuyo territorio estén integradas. -/
inductive FacultadTributaria where
  /-- Facultad de gestión ([TRLRHL 7.1]). -/
  | gestion
  /-- Facultad de liquidación ([TRLRHL 7.1]). -/
  | liquidacion
  /-- Facultad de inspección ([TRLRHL 7.1]). -/
  | inspeccion
  /-- Facultad de recaudación ([TRLRHL 7.1]). -/
  | recaudacion
  deriving Repr, DecidableEq

/-- [TRLRHL 7.1] Las cuatro facultades son delegables, y también las de los restantes ingresos de
derecho público. -/
def FacultadTributaria.esDelegable : FacultadTributaria → Bool
  | .gestion => true
  | .liquidacion => true
  | .inspeccion => true
  | .recaudacion => true

/-- [TRLRHL 7.1] Entes que pueden recibir la delegación. -/
inductive EnteDelegatario where
  /-- La comunidad autónoma ([TRLRHL 7.1]). -/
  | comunidadAutonoma
  /-- Otra entidad local en cuyo territorio esté integrada la delegante ([TRLRHL 7.1]). -/
  | otraEntidadLocalEnLaQueEstaIntegrada
  /-- Un particular o una entidad sin carácter territorial. -/
  | particular
  deriving Repr, DecidableEq

/-- [TRLRHL 7.1] Sólo la comunidad autónoma y las entidades locales en que se está integrado pueden
recibir la delegación. -/
def EnteDelegatario.admiteDelegacion : EnteDelegatario → Bool
  | .comunidadAutonoma => true
  | .otraEntidadLocalEnLaQueEstaIntegrada => true
  | .particular => false

/-- [TRLRHL 7.2] El acuerdo del Pleno fija el alcance y el contenido de la delegación, y ésta se
publica una vez aceptada por el órgano de gobierno de la entidad delegada: sin aceptación y sin
publicación no hay delegación eficaz. -/
def delegacionEficaz (acordadaPorElPleno aceptada publicada : Bool) : Bool :=
  acordadaPorElPleno && aceptada && publicada

example : delegacionEficaz true true true = true := by decide
example : delegacionEficaz true true false = false := by decide

/-- [TRLRHL 7.2] Sin publicación en los boletines no hay delegación, aunque el Pleno la haya acordado
y la entidad la haya aceptado. -/
theorem sin_publicacion_no_hay_delegacion (acordada aceptada : Bool) :
    delegacionEficaz acordada aceptada false = false := by
  simp [delegacionEficaz]

/-- [TRLRHL 7.2] Sin acuerdo del Pleno tampoco. -/
theorem sin_acuerdo_del_pleno_no_hay_delegacion (aceptada publicada : Bool) :
    delegacionEficaz false aceptada publicada = false := by
  simp [delegacionEficaz]

/-- [TRLRHL 7.3] Los actos de gestión dictados en ejercicio de la delegación son impugnables con
arreglo al procedimiento que corresponda al ente gestor y, en último término, ante la jurisdicción
contencioso-administrativa. -/
inductive UltimaInstancia where
  /-- La jurisdicción contencioso-administrativa ([TRLRHL 7.3]). -/
  | jurisdiccionContenciosoAdministrativa
  deriving Repr, DecidableEq

/-- [TRLRHL 7.3] La última instancia de los actos de gestión delegados es la
contencioso-administrativa. -/
def ultimaInstanciaDeLosActosDelegados : UltimaInstancia :=
  .jurisdiccionContenciosoAdministrativa

theorem los_actos_delegados_acaban_en_el_contencioso :
    ultimaInstanciaDeLosActosDelegados = .jurisdiccionContenciosoAdministrativa := rfl

/-- [TRLRHL 7.4] Quien asumió por delegación facultades sobre todos o algunos tributos o recursos
puede ejercerlas en todo su ámbito territorial e incluso en el de otras entidades locales que no se
las hayan delegado. -/
def puedeActuarEnOtrasEntidadesQueNoDelegaron : Bool := true

theorem el_ente_delegado_puede_actuar_fuera_de_su_territorio :
    puedeActuarEnOtrasEntidadesQueNoDelegaron = true := rfl

/-- [TRLRHL 8.2.a)] a [TRLRHL 8.2.d)] Manifestaciones del deber de colaboración entre las
Administraciones tributarias del Estado, de las comunidades autónomas y de las entidades locales. -/
inductive DeberDeColaboracion where
  /-- Facilitarse toda la información que mutuamente se soliciten ([TRLRHL 8.2.a)]). -/
  | facilitarInformacion
  /-- Prestarse recíprocamente asistencia y los datos y antecedentes que se reclamen
  ([TRLRHL 8.2.b)]). -/
  | prestarAsistencia
  /-- Comunicarse inmediatamente los hechos con trascendencia tributaria
  ([TRLRHL 8.2.c)]). -/
  | comunicarHechosConTrascendencia
  /-- Elaborar y preparar planes de inspección conjunta o coordinada ([TRLRHL 8.2.d)]). -/
  | prepararPlanesConjuntos
  deriving Repr, DecidableEq

/-- [TRLRHL 8.2] Las letras a), b) y c) se imponen con «se facilitarán», «se prestarán» y «se
comunicarán»: son deberes exigibles. La letra d) dice «Podrán elaborar y preparar planes de
inspección conjunta o coordinada»: es una facultad, no un deber, y por eso no es exigible. -/
def esExigible : DeberDeColaboracion → Bool
  | .facilitarInformacion => true
  | .prestarAsistencia => true
  | .comunicarHechosConTrascendencia => true
  | .prepararPlanesConjuntos => false

example : esExigible .comunicarHechosConTrascendencia = true := by decide
example : esExigible .prepararPlanesConjuntos = false := by decide

/-- [TRLRHL 8.3] Las actuaciones de inspección o recaudación ejecutiva que hayan de efectuarse fuera
del territorio de la entidad local se practican por los órganos de la comunidad autónoma cuando
deban realizarse en su ámbito, y por los del Estado en otro caso. -/
inductive OrganoQueActua where
  /-- Los órganos de la comunidad autónoma ([TRLRHL 8.3]). -/
  | comunidadAutonoma
  /-- Los órganos del Estado ([TRLRHL 8.3]). -/
  | estado
  deriving Repr, DecidableEq

/-- [TRLRHL 8.3] Órgano que practica la actuación fuera del territorio. -/
def organoQuePractica (enElAmbitoDeLaComunidadAutonoma : Bool) : OrganoQueActua :=
  if enElAmbitoDeLaComunidadAutonoma then .comunidadAutonoma else .estado

example : organoQuePractica true = .comunidadAutonoma := by
  simp [organoQuePractica]

example : organoQuePractica false = .estado := by
  simp [organoQuePractica]

/-- [TRLRHL 8.3] Dentro del ámbito de la comunidad autónoma actúa la comunidad, no el Estado. -/
theorem dentro_de_la_comunidad_actua_la_comunidad :
    organoQuePractica true ≠ .estado := by
  simp [organoQuePractica]

/-- [TRLRHL 8.4] Quien colabora en la gestión, liquidación, inspección y recaudación puede desarrollar
esa actividad en todo su ámbito territorial e incluso en el de otras entidades locales con las que no
haya establecido fórmula de colaboración alguna. -/
def laColaboracionAlcanzaAOtrasEntidades : Bool := true

theorem la_colaboracion_se_extiende_a_otras_entidades :
    laColaboracionAlcanzaAOtrasEntidades = true := rfl

/-- [TRLRHL 9.1] Origen de un beneficio fiscal en los tributos locales. -/
inductive OrigenDelBeneficioFiscal where
  /-- Norma con rango de ley ([TRLRHL 9.1]). -/
  | normaConRangoDeLey
  /-- Tratado internacional ([TRLRHL 9.1]). -/
  | tratadoInternacional
  /-- Ordenanza fiscal, en un supuesto expresamente previsto por la ley ([TRLRHL 9.1]). -/
  | ordenanzaFiscal
  deriving Repr, DecidableEq

/-- [TRLRHL 9.1] Beneficio fiscal en un tributo local. -/
structure BeneficioFiscal where
  /-- De dónde procede el beneficio. -/
  origen : OrigenDelBeneficioFiscal := .normaConRangoDeLey
  /-- La ley prevé expresamente el supuesto en que la ordenanza puede establecerlo
  ([TRLRHL 9.1]). -/
  supuestoPrevistoPorLaLey : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 9.1] Sólo son reconocibles los beneficios de una norma con rango de ley o de un tratado,
y los de la ordenanza en un supuesto expresamente previsto por la ley. -/
def BeneficioFiscal.esReconocible (b : BeneficioFiscal) : Bool :=
  match b.origen with
  | .normaConRangoDeLey => true
  | .tratadoInternacional => true
  | .ordenanzaFiscal => b.supuestoPrevistoPorLaLey

example :
    ({ origen := .ordenanzaFiscal, supuestoPrevistoPorLaLey := true } :
      BeneficioFiscal).esReconocible = true := by
  decide
example :
    ({ origen := .ordenanzaFiscal, supuestoPrevistoPorLaLey := false } :
      BeneficioFiscal).esReconocible = false := by
  decide

/-- [TRLRHL 9.1] Una ordenanza fiscal no puede crear un beneficio si la ley no ha previsto el
supuesto. -/
theorem la_ordenanza_sin_habilitacion_no_crea_beneficios (b : BeneficioFiscal)
    (ho : b.origen = .ordenanzaFiscal) (h : b.supuestoPrevistoPorLaLey = false) :
    b.esReconocible = false := by
  unfold BeneficioFiscal.esReconocible
  rw [ho, h]

/-- [TRLRHL 9.1] La bonificación por domiciliación, anticipo o colaboración en la recaudación que la
ordenanza puede establecer: hasta el cinco por ciento de la cuota. -/
structure BonificacionPorColaboracion where
  /-- Porcentaje de la cuota, en puntos básicos (5 % = 500). -/
  puntosBasicos : PuntosBasicos := 0
  /-- La ordenanza lo establece en las condiciones que prevea. -/
  establecidaEnLaOrdenanza : Bool := true
  deriving Repr, DecidableEq

/-- [TRLRHL 9.1] La bonificación cabe hasta el cinco por ciento de la cuota. -/
def BonificacionPorColaboracion.cabeEnElLimite (b : BonificacionPorColaboracion) : Prop :=
  b.puntosBasicos ≤ 500

instance (b : BonificacionPorColaboracion) : Decidable b.cabeEnElLimite :=
  inferInstanceAs (Decidable (b.puntosBasicos ≤ 500))

example : ({ puntosBasicos := 500 } : BonificacionPorColaboracion).cabeEnElLimite := by decide
example : ¬ ({ puntosBasicos := 501 } : BonificacionPorColaboracion).cabeEnElLimite := by decide

/-- [TRLRHL 9.1] Una bonificación superior al cinco por ciento no cabe. -/
theorem no_cabe_mas_del_cinco_por_ciento (b : BonificacionPorColaboracion)
    (h : 500 < b.puntosBasicos) : ¬ b.cabeEnElLimite :=
  Nat.not_le_of_gt h

/-- [TRLRHL 9.2] Las leyes que establecen beneficios fiscales en tributos locales determinan las
fórmulas de compensación; la obligación no alcanza a los beneficios de ordenanza. -/
def exigeCompensacion (b : BeneficioFiscal) : Bool :=
  match b.origen with
  | .ordenanzaFiscal => false
  | .normaConRangoDeLey => true
  | .tratadoInternacional => true

theorem los_beneficios_de_ordenanza_no_se_compensan (b : BeneficioFiscal)
    (h : b.origen = .ordenanzaFiscal) : exigeCompensacion b = false := by
  unfold exigeCompensacion
  rw [h]

/-- [TRLRHL 9.3] Cuando el Estado otorga moratorias o aplazamientos en el pago de tributos locales
queda obligado a arbitrar las fórmulas de compensación o anticipo en favor de la entidad local. -/
def elEstadoCompensa (concedeMoratoriaOAplazamiento : Bool) : Bool :=
  concedeMoratoriaOAplazamiento

theorem la_moratoria_del_estado_obliga_a_compensar :
    elEstadoCompensa true = true := rfl

/-- [TRLRHL 10] Aplazamiento o fraccionamiento de una deuda local. -/
structure Aplazamiento where
  /-- La ordenanza fiscal prevé la no exigencia de interés de demora ([TRLRHL 10]). -/
  laOrdenanzaPreveLaExcepcion : Bool := false
  /-- Deuda de vencimiento periódico y notificación colectiva ([TRLRHL 10]). -/
  deudaDeVencimientoPeriodicoYNotificacionColectiva : Bool := false
  /-- El pago total se produce en el mismo ejercicio que el del devengo ([TRLRHL 10]). -/
  pagoTotalEnElMismoEjercicioDelDevengo : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 10] Los recargos e intereses de demora se exigen en los mismos casos, forma y cuantía que
en la exacción de los tributos del Estado; la ordenanza puede exceptuar el interés de demora en los
aplazamientos solicitados en período voluntario en las condiciones del precepto. -/
def Aplazamiento.seExigeInteresDeDemora (a : Aplazamiento) : Bool :=
  !(a.laOrdenanzaPreveLaExcepcion && a.deudaDeVencimientoPeriodicoYNotificacionColectiva &&
    a.pagoTotalEnElMismoEjercicioDelDevengo)

example : Aplazamiento.seExigeInteresDeDemora {} = true := by decide
example : Aplazamiento.seExigeInteresDeDemora
    { laOrdenanzaPreveLaExcepcion := true, deudaDeVencimientoPeriodicoYNotificacionColectiva := true,
      pagoTotalEnElMismoEjercicioDelDevengo := true } = false := by decide

/-- [TRLRHL 10] Sin previsión de la ordenanza, el interés de demora se exige siempre. -/
theorem sin_prevision_en_la_ordenanza_se_exige_interes (a : Aplazamiento)
    (h : a.laOrdenanzaPreveLaExcepcion = false) : a.seExigeInteresDeDemora = true := by
  unfold Aplazamiento.seExigeInteresDeDemora
  rw [h]
  rfl

/-- [TRLRHL 10] La excepción exige las tres condiciones a la vez: si falta el pago en el mismo
ejercicio del devengo, el interés se exige. -/
theorem la_excepcion_exige_el_pago_en_el_ejercicio (a : Aplazamiento)
    (h : a.pagoTotalEnElMismoEjercicioDelDevengo = false) : a.seExigeInteresDeDemora = true := by
  simp [Aplazamiento.seExigeInteresDeDemora, h]

/-- [TRLRHL 11] Normas aplicables al régimen de infracciones y sanciones en materia de tributos
locales. -/
inductive NormaSancionadora where
  /-- La Ley General Tributaria y sus disposiciones de desarrollo ([TRLRHL 11]). -/
  | leyGeneralTributaria
  /-- Las especificaciones que resulten de esta ley ([TRLRHL 11]). -/
  | especificacionesDeEstaLey
  /-- Las que establezcan las ordenanzas fiscales al amparo de la ley ([TRLRHL 11]). -/
  | ordenanzaFiscalAlAmparoDeLaLey
  deriving Repr, DecidableEq

/-- [TRLRHL 11] Las tres normas se aplican conjuntamente, pero la ordenanza sólo «al amparo de la
ley». -/
def normasSancionadoras : List NormaSancionadora :=
  [.leyGeneralTributaria, .especificacionesDeEstaLey, .ordenanzaFiscalAlAmparoDeLaLey]

theorem la_lgt_se_aplica_en_todo_caso :
    NormaSancionadora.leyGeneralTributaria ∈ normasSancionadoras := by
  decide

/-- [TRLRHL 12.2] La ordenanza puede adaptar la normativa estatal a la organización y funcionamiento
internos de la entidad, pero no contravenir su contenido material. -/
def adaptacionPermitida (contravieneElContenidoMaterial : Bool) : Bool :=
  !contravieneElContenidoMaterial

example : adaptacionPermitida false = true := by decide
example : adaptacionPermitida true = false := by decide

/-- [TRLRHL 12.2] Una adaptación que contraviene el contenido material de la normativa estatal no
cabe. -/
theorem la_ordenanza_no_puede_contravenir_el_contenido_material :
    adaptacionPermitida true = false := rfl

/-- [TRLRHL 13] Entidades que pueden evacuar las consultas del art. 88 de la Ley 58/2003. -/
inductive EntidadGestora where
  /-- La entidad local que gestiona ([TRLRHL 13]). -/
  | entidadLocal
  /-- La comunidad autónoma que gestiona por delegación ([TRLRHL 13]). -/
  | comunidadAutonoma
  /-- El Estado. -/
  | estado
  deriving Repr, DecidableEq

/-- [TRLRHL 13] La competencia para evacuar las consultas corresponde a la entidad que ejerza las
funciones de gestión, liquidación, inspección y recaudación. -/
def competenteParaEvacuarConsultas (quienGestiona : EntidadGestora) : EntidadGestora :=
  quienGestiona

theorem la_consulta_la_evacua_quien_gestiona (e : EntidadGestora) :
    competenteParaEvacuarConsultas e = e := rfl

/-- [TRLRHL 13] Si gestiona la entidad local, no evacua la consulta el Estado. -/
theorem no_la_evacua_el_estado_si_gestiona_la_entidad_local :
    competenteParaEvacuarConsultas .entidadLocal ≠ .estado := by
  unfold competenteParaEvacuarConsultas
  intro h
  cases h

/-! ## Art. 14. Revisión de actos en vía administrativa -/

/-- [TRLRHL 14.1] Procedimientos especiales de revisión de los actos dictados en materia de gestión
tributaria, a los que el apartado 1 se remite por la vía del art. 110 de la Ley 7/1985, de 2 de abril,
reguladora de las Bases del Régimen Local. -/
inductive ProcedimientoEspecialDeRevision where
  /-- Nulidad de pleno derecho. -/
  | nulidadDePlenoDerecho
  /-- Declaración de lesividad. -/
  | declaracionDeLesividad
  /-- Revocación. -/
  | revocacion
  /-- Rectificación de errores. -/
  | rectificacionDeErrores
  deriving Repr, DecidableEq

/-- [TRLRHL 14.1.a)] Vías de restablecimiento propias de los tributos locales: la devolución de
ingresos indebidos y la rectificación de errores materiales, que se ajustan a los arts. 32 y 220 de
la Ley 58/2003, de 17 de diciembre, General Tributaria. -/
inductive ViaDeDevolucion where
  /-- Devolución de ingresos indebidos (art. 32 de la Ley 58/2003). -/
  | devolucionDeIngresosIndebidos
  /-- Rectificación de errores materiales (art. 220 de la Ley 58/2003). -/
  | rectificacionDeErroresMateriales
  deriving Repr, DecidableEq

/-- [TRLRHL 14.1.b)] No son en ningún caso revisables los actos administrativos confirmados por
sentencia judicial firme. -/
def revisablePorProcedimientoEspecial (confirmadoPorSentenciaFirme : Bool) : Bool :=
  !confirmadoPorSentenciaFirme

example : revisablePorProcedimientoEspecial false = true := by decide
example : revisablePorProcedimientoEspecial true = false := by decide

/-- [TRLRHL 14.1.b)] Un acto confirmado por sentencia firme no se revisa por esta vía. -/
theorem la_sentencia_firme_cierra_la_revision :
    revisablePorProcedimientoEspecial true = false := rfl

/-- [TRLRHL 14.2] Vías de impugnación de los actos de las entidades locales en materia de tributos y
restantes ingresos de derecho público. -/
inductive ViaDeImpugnacion where
  /-- El recurso de reposición del art. 14.2, único recurso administrativo contra los actos de
  aplicación. -/
  | reposicion
  /-- La reclamación económico-administrativa, cuando la ley la prevé. -/
  | reclamacionEconomicoAdministrativa
  /-- El recurso contencioso-administrativo. -/
  | contenciosoAdministrativo
  /-- El recurso de alzada, que el art. 14.2 no admite contra estos actos. -/
  | alzada
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2] Acto dictado por una entidad local en vía de gestión de sus tributos propios o de
sus restantes ingresos de derecho público. -/
structure ActoDeAplicacion where
  /-- Es acto de aplicación y efectividad de los tributos o de los restantes ingresos de derecho
  público ([TRLRHL 14.2]). -/
  esActoDeAplicacion : Bool := true
  /-- Está confirmado por sentencia judicial firme ([TRLRHL 14.1.b)]). -/
  confirmadoPorSentenciaFirme : Bool := false
  /-- La ley prevé contra él reclamación económico-administrativa ([TRLRHL 14.2.a)]). -/
  laLeyPreveReclamacionEconomicoAdministrativa : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2] Vías que abre un acto de aplicación, en el orden en que se recorren: el recurso de
reposición y, si la ley prevé reclamación económico-administrativa, ésta después; el
contencioso-administrativo al final. Contra los actos que no son de aplicación no se abre este
recurso y rige el recurso ordinario. -/
def ViasDeImpugnacion (a : ActoDeAplicacion) : List ViaDeImpugnacion :=
  if a.confirmadoPorSentenciaFirme then []
  else if a.esActoDeAplicacion then
    [.reposicion] ++
      (if a.laLeyPreveReclamacionEconomicoAdministrativa then
        [.reclamacionEconomicoAdministrativa]
      else []) ++
      [.contenciosoAdministrativo]
  else [.alzada]

example : ViaDeImpugnacion.reposicion ∈ ViasDeImpugnacion {} := by decide
example : ViaDeImpugnacion.alzada ∉ ViasDeImpugnacion {} := by decide
example : ViaDeImpugnacion.reclamacionEconomicoAdministrativa ∉ ViasDeImpugnacion {} := by decide

/-- [TRLRHL 14.2] Contra los actos de aplicación y efectividad de los tributos y restantes ingresos
de derecho público sólo puede interponerse el recurso de reposición: el de alzada no cabe. -/
theorem contra_un_acto_de_aplicacion_no_cabe_la_alzada (a : ActoDeAplicacion)
    (ha : a.esActoDeAplicacion = true) (hc : a.confirmadoPorSentenciaFirme = false) :
    ViaDeImpugnacion.alzada ∉ ViasDeImpugnacion a := by
  simp [ViasDeImpugnacion, ha, hc]

/-- [TRLRHL 14.2.a)] Cuando la ley prevé reclamación económico-administrativa, el recurso de
reposición es previo: sin reposición interpuesta no se abre la reclamación. -/
def reclamacionEconomicoAdministrativaAdmisible (a : ActoDeAplicacion)
    (reposicionInterpuesta : Bool) : Bool :=
  a.laLeyPreveReclamacionEconomicoAdministrativa && reposicionInterpuesta

/-- [TRLRHL 14.2.a)] Sin recurso de reposición previo no hay reclamación económico-administrativa. -/
theorem sin_reposicion_previa_no_hay_reclamacion (a : ActoDeAplicacion) :
    reclamacionEconomicoAdministrativaAdmisible a false = false := by
  simp [reclamacionEconomicoAdministrativaAdmisible]

/-- [TRLRHL 14.2.a)] Con la reposición interpuesta, la reclamación se abre si la ley la prevé. -/
theorem con_reposicion_previa_se_abre_la_reclamacion (a : ActoDeAplicacion)
    (h : a.laLeyPreveReclamacionEconomicoAdministrativa = true) :
    reclamacionEconomicoAdministrativaAdmisible a true = true := by
  simp [reclamacionEconomicoAdministrativaAdmisible, h]

/-- [TRLRHL 14.2.b)] Resuelve el recurso el órgano de la entidad local que dictó el acto
impugnado. -/
def competenciaParaResolver (resuelveElOrganoQueDicto : Bool) : Bool :=
  resuelveElOrganoQueDicto

theorem resolver_el_mismo_organo_es_lo_competente :
    competenciaParaResolver true = true := rfl

/-- [TRLRHL 14.2.d)] Sujetos que pueden interponer el recurso de reposición. -/
inductive Legitimado where
  /-- Los sujetos pasivos y, en su caso, los responsables de los tributos ([TRLRHL 14.2.d).1.º]). -/
  | sujetoPasivoOResponsable
  /-- Los obligados a efectuar el ingreso de derecho público de que se trate
  ([TRLRHL 14.2.d).1.º]). -/
  | obligadoAlIngreso
  /-- Cualquier otra persona cuyos intereses legítimos y directos resulten afectados
  ([TRLRHL 14.2.d).2.º]). -/
  | titularDeInteresLegitimoYDirecto
  /-- Un tercero sin interés legítimo ni directo. -/
  | terceroSinInteres
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2.d)] Están legitimados los sujetos pasivos y responsables, los obligados al ingreso y
quien tenga un interés legítimo y directo. -/
def Legitimado.estaLegitimado : Legitimado → Bool
  | .sujetoPasivoOResponsable => true
  | .obligadoAlIngreso => true
  | .titularDeInteresLegitimoYDirecto => true
  | .terceroSinInteres => false

example : Legitimado.titularDeInteresLegitimoYDirecto.estaLegitimado = true := by decide
example : Legitimado.terceroSinInteres.estaLegitimado = false := by decide

/-- [TRLRHL 14.2.d)] Un tercero sin interés legítimo ni directo no puede interponer el recurso. -/
theorem el_tercero_sin_interes_no_esta_legitimado :
    Legitimado.terceroSinInteres.estaLegitimado = false := rfl

/-- [TRLRHL 14.2.d)] El titular de un interés legítimo y directo sí lo está. -/
theorem el_interes_legitimo_y_directo_legitima :
    Legitimado.titularDeInteresLegitimoYDirecto.estaLegitimado = true := rfl

/-- [TRLRHL 14.2.e)] La intervención de abogado y procurador no es preceptiva: el recurrente puede
comparecer por sí mismo. -/
def exigeAbogadoOProcurador : Bool := false

theorem se_puede_comparecer_por_si_mismo : exigeAbogadoOProcurador = false := rfl

/-- [TRLRHL 14.2.f)] Extremos que deben constar en el escrito de interposición. -/
inductive ExtremoDelEscrito where
  /-- Las circunstancias personales del recurrente y, en su caso, de su representante, con el número
  del documento nacional de identidad o el código identificador ([TRLRHL 14.2.f).1.º]). -/
  | circunstanciasPersonales
  /-- El órgano ante quien se formula el recurso ([TRLRHL 14.2.f).2.º]). -/
  | organoAnteQuienSeFormula
  /-- El acto que se recurre, su fecha y el número de expediente ([TRLRHL 14.2.f).3.º]). -/
  | identificacionDelActo
  /-- El domicilio señalado a efectos de notificaciones ([TRLRHL 14.2.f).4.º]). -/
  | domicilioALefectosDeNotificaciones
  /-- El lugar y la fecha de interposición ([TRLRHL 14.2.f).5.º]). -/
  | lugarYFechaDeInterposicion
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2.f)] El escrito está completo si consta de los cinco extremos. -/
def escritoCompleto (extremos : List ExtremoDelEscrito) : Bool :=
  [ExtremoDelEscrito.circunstanciasPersonales, .organoAnteQuienSeFormula, .identificacionDelActo,
      .domicilioALefectosDeNotificaciones, .lugarYFechaDeInterposicion].all (fun e => e ∈ extremos)

example : escritoCompleto [.circunstanciasPersonales, .organoAnteQuienSeFormula, .identificacionDelActo,
    .domicilioALefectosDeNotificaciones, .lugarYFechaDeInterposicion] = true := by decide
example : escritoCompleto [.circunstanciasPersonales, .organoAnteQuienSeFormula,
    .identificacionDelActo, .domicilioALefectosDeNotificaciones] = false := by decide

/-- [TRLRHL 14.2.f)] Sin el domicilio a efectos de notificaciones el escrito no está completo. -/
theorem sin_domicilio_el_escrito_no_esta_completo (extremos : List ExtremoDelEscrito)
    (h : ExtremoDelEscrito.domicilioALefectosDeNotificaciones ∉ extremos) :
    escritoCompleto extremos = false := by
  simp [escritoCompleto, h]

/-- [TRLRHL 14.2.g)] Puesta de manifiesto del expediente: procede si el interesado lo precisa para
formular sus alegaciones y comparece antes de que finalice el plazo de interposición. -/
def procedeLaPuestaDeManifiesto (precisaElExpediente compareceAntesDeQueFinaliceElPlazo : Bool) :
    Bool :=
  precisaElExpediente && compareceAntesDeQueFinaliceElPlazo

example : procedeLaPuestaDeManifiesto true true = true := by decide
example : procedeLaPuestaDeManifiesto true false = false := by decide

/-- [TRLRHL 14.2.g)] Quien comparece después de acabado el plazo de interposición ya no tiene derecho
a la puesta de manifiesto. -/
theorem fuera_del_plazo_no_hay_puesta_de_manifiesto :
    procedeLaPuestaDeManifiesto true false = false := rfl

/-- [TRLRHL 14.2.h)] Lugares donde se presenta el escrito de interposición. -/
inductive LugarDePresentacion where
  /-- La sede del órgano de la entidad local que dictó el acto ([TRLRHL 14.2.h)]). -/
  | sedeDelOrganoQueDictoElActo
  /-- En su defecto, las dependencias u oficinas del art. 38.4 de la Ley 30/1992 ([TRLRHL 14.2.h)]). -/
  | dependenciasDelArticulo384
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2.h)] El escrito se presenta en la sede del órgano que dictó el acto y, en su defecto,
en las dependencias del art. 38.4 de la Ley 30/1992. -/
def lugaresDePresentacion : List LugarDePresentacion :=
  [.sedeDelOrganoQueDictoElActo, .dependenciasDelArticulo384]

theorem la_sede_del_organo_es_lugar_de_presentacion :
    LugarDePresentacion.sedeDelOrganoQueDictoElActo ∈ lugaresDePresentacion := by
  decide

/-- [TRLRHL 14.2.i)] Garantías con que puede suspenderse la ejecución del acto impugnado, «en los
mismos términos que en el Estado» (Real Decreto 2244/1979 y Real Decreto 391/1996). -/
inductive Garantia where
  /-- Depósito de dinero. -/
  | depositoDeDinero
  /-- Aval de entidad de crédito. -/
  | avalDeEntidadDeCredito
  /-- Fianza personal y solidaria. -/
  | fianzaPersonalYSolidaria
  /-- Cualquier otra medida no prevista en la normativa de la suspensión. -/
  | otraMedida
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2.i)] Sólo las garantías tasadas permiten la suspensión. -/
def Garantia.esTasada : Garantia → Bool
  | .depositoDeDinero => true
  | .avalDeEntidadDeCredito => true
  | .fianzaPersonalYSolidaria => true
  | .otraMedida => false

example : Garantia.avalDeEntidadDeCredito.esTasada = true := by decide
example : Garantia.otraMedida.esTasada = false := by decide

/-- [TRLRHL 14.2.i)] Una medida no prevista en la normativa de la suspensión no permite suspender. -/
theorem una_medida_no_tasada_no_suspende :
    Garantia.otraMedida.esTasada = false := rfl

/-- [TRLRHL 14.2] Recurso de reposición interpuesto contra un acto de aplicación. -/
structure RecursoDeReposicion where
  /-- Días transcurridos desde el día siguiente a la notificación expresa o al fin de la exposición
  pública del padrón ([TRLRHL 14.2.c)]). -/
  diasDesdeElHechoQueAbreElPlazo : Nat := 0
  /-- Días transcurridos desde el día siguiente al de la presentación del escrito
  ([TRLRHL 14.2.l)]). -/
  diasDesdeLaPresentacion : Nat := 0
  /-- Días transcurridos desde el día siguiente a que se formularon las alegaciones de los otros
  interesados o transcurrió su plazo ([TRLRHL 14.2.j)], [TRLRHL 14.2.k)], [TRLRHL 14.2.l)]). -/
  diasDesdeLasAlegaciones : Nat := 0
  /-- Ha recaído resolución expresa ([TRLRHL 14.2.l)]). -/
  resueltoExpresamente : Bool := false
  /-- Días transcurridos desde la resolución hasta la notificación ([TRLRHL 14.2.n)]). -/
  diasHastaLaNotificacion : Nat := 0
  /-- Se solicita la suspensión del acto impugnado ([TRLRHL 14.2.i)]). -/
  solicitoLaSuspension : Bool := false
  /-- Se acompañan los justificantes de una garantía tasada ([TRLRHL 14.2.f)],
  [TRLRHL 14.2.i)]). -/
  aportoGarantiaTasada : Bool := false
  /-- El acto impugnado impone una sanción tributaria ([TRLRHL 14.2.i)]). -/
  actoSancionador : Bool := false
  /-- Se han personado otros interesados distintos del recurrente ([TRLRHL 14.2.j)]). -/
  otrosInteresadosPersonados : Bool := false
  /-- Se han expuesto a los personados cuestiones no planteadas en el recurso
  ([TRLRHL 14.2.k)]). -/
  cuestionesNoPlanteadasExpuestas : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2.c)] El recurso se interpone dentro del plazo de un mes contado desde el día
siguiente al de la notificación expresa del acto o al de finalización del período de exposición
pública de los padrones. -/
def plazoDeInterposicion : Plazo := Plazo.meses 1

/-- [TRLRHL 14.2.l)] El recurso se resuelve en el plazo de un mes desde el día siguiente al de su
presentación; en los supuestos de los párrafos j) y k), desde el día siguiente a las alegaciones o a
que transcurran sus plazos. -/
def plazoDeResolucion : Plazo := Plazo.meses 1

/-- [TRLRHL 14.2.j)] [TRLRHL 14.2.k)] Cinco días para que los otros interesados aleguen y para
formular alegaciones sobre las cuestiones no planteadas. -/
def plazoDeAlegaciones : Plazo := Plazo.dias 5

/-- [TRLRHL 14.2.n)] Diez días para notificar la resolución expresa. -/
def plazoDeNotificacion : Plazo := Plazo.dias 10

/-- [TRLRHL 14.2.c)] El recurso se ha interpuesto en plazo. -/
def RecursoDeReposicion.interpuestoEnPlazo (r : RecursoDeReposicion) : Prop :=
  DentroDelPlazo plazoDeInterposicion r.diasDesdeElHechoQueAbreElPlazo

instance (r : RecursoDeReposicion) : Decidable r.interpuestoEnPlazo :=
  inferInstanceAs (Decidable (DentroDelPlazo plazoDeInterposicion r.diasDesdeElHechoQueAbreElPlazo))

/-- [TRLRHL 14.2.l)] Días que cuenta el plazo de resolución: en los supuestos de los párrafos j) y k)
corre desde las alegaciones. -/
def RecursoDeReposicion.diasQueCuentaElPlazoDeResolucion (r : RecursoDeReposicion) : Nat :=
  if r.otrosInteresadosPersonados || r.cuestionesNoPlanteadasExpuestas then
    r.diasDesdeLasAlegaciones
  else r.diasDesdeLaPresentacion

/-- [TRLRHL 14.2.l)] El recurso se ha resuelto dentro del mes. -/
def RecursoDeReposicion.resueltoEnPlazo (r : RecursoDeReposicion) : Prop :=
  DentroDelPlazo plazoDeResolucion r.diasQueCuentaElPlazoDeResolucion

instance (r : RecursoDeReposicion) : Decidable r.resueltoEnPlazo :=
  inferInstanceAs (Decidable (DentroDelPlazo plazoDeResolucion r.diasQueCuentaElPlazoDeResolucion))

/-- [TRLRHL 14.2.l)] El recurso se entiende desestimado cuando no ha recaído resolución en plazo. -/
def RecursoDeReposicion.desestimadoPorSilencio (r : RecursoDeReposicion) : Prop :=
  r.resueltoExpresamente = false ∧ ¬ r.resueltoEnPlazo

instance (r : RecursoDeReposicion) : Decidable r.desestimadoPorSilencio :=
  inferInstanceAs
    (Decidable (r.resueltoExpresamente = false ∧ ¬ r.resueltoEnPlazo))

/-- [TRLRHL 14.2.l)] El expediente sigue sin resolución expresa: la denegación presunta no exime de
la obligación de resolver. -/
def RecursoDeReposicion.sigueSinResolucionExpresa (r : RecursoDeReposicion) : Prop :=
  r.resueltoExpresamente = false

instance (r : RecursoDeReposicion) : Decidable r.sigueSinResolucionExpresa :=
  inferInstanceAs (Decidable (r.resueltoExpresamente = false))

/-- [TRLRHL 14.2.i)] La interposición no suspende la ejecución del acto; las sanciones tributarias
quedan suspendidas automáticamente; fuera de ese caso, la suspensión exige solicitud y garantía
tasada. -/
def RecursoDeReposicion.seSuspendeLaEjecucion (r : RecursoDeReposicion) : Bool :=
  r.actoSancionador || (r.solicitoLaSuspension && r.aportoGarantiaTasada)

example : RecursoDeReposicion.seSuspendeLaEjecucion {} = false := by decide
example : RecursoDeReposicion.seSuspendeLaEjecucion { actoSancionador := true } = true := by decide
example : RecursoDeReposicion.seSuspendeLaEjecucion
    { solicitoLaSuspension := true, aportoGarantiaTasada := true } = true := by decide

/-- [TRLRHL 14.2.i)] La sola interposición no suspende: sin sanción, sin solicitud y sin garantía, el
acto se ejecuta. -/
theorem la_interposicion_no_suspende (r : RecursoDeReposicion)
    (h : r.actoSancionador = false) (hs : r.solicitoLaSuspension = false) :
    r.seSuspendeLaEjecucion = false := by
  simp [RecursoDeReposicion.seSuspendeLaEjecucion, h, hs]

/-- [TRLRHL 14.2.i)] Las sanciones tributarias quedan suspendidas automáticamente, sin garantía. -/
theorem la_sancion_se_suspende_de_automatico (r : RecursoDeReposicion)
    (h : r.actoSancionador = true) : r.seSuspendeLaEjecucion = true := by
  simp [RecursoDeReposicion.seSuspendeLaEjecucion, h]

/-- [TRLRHL 14.2.i)] Pedida la suspensión, sin garantía tasada no se suspende. -/
theorem sin_garantia_no_hay_suspension (r : RecursoDeReposicion)
    (h : r.actoSancionador = false) (hg : r.aportoGarantiaTasada = false)
    (hs : r.solicitoLaSuspension = true) : r.seSuspendeLaEjecucion = false := by
  simp [RecursoDeReposicion.seSuspendeLaEjecucion, h, hg, hs]

/-- [TRLRHL 14.2.c)] Interponer el recurso el mismo día de la notificación o a los treinta días está en
plazo; hacerlo a los treinta y uno no lo está. -/
example : ({ diasDesdeElHechoQueAbreElPlazo := 30 } : RecursoDeReposicion).interpuestoEnPlazo := by
  decide
example : ¬ ({ diasDesdeElHechoQueAbreElPlazo := 31 } : RecursoDeReposicion).interpuestoEnPlazo := by
  decide

/-- [TRLRHL 14.2.c)] El mes de plazo comprende el día trigésimo: treinta días están en plazo y treinta
y uno no. -/
theorem el_mes_comprende_el_ultimo_dia :
    ({ diasDesdeElHechoQueAbreElPlazo := 30 } : RecursoDeReposicion).interpuestoEnPlazo ∧
      ¬ ({ diasDesdeElHechoQueAbreElPlazo := 31 } : RecursoDeReposicion).interpuestoEnPlazo := by
  decide

/-- [TRLRHL 14.2.c)] Pasado el mes, el recurso ya no se admite. -/
theorem pasado_el_mes_no_se_admite (r : RecursoDeReposicion)
    (h : 30 < r.diasDesdeElHechoQueAbreElPlazo) : ¬ r.interpuestoEnPlazo :=
  Nat.not_le_of_gt h

/-- [TRLRHL 14.2.l)] Sin resolución expresa y agotado el mes, el silencio es desestimatorio. -/
theorem el_silencio_desestima (r : RecursoDeReposicion)
    (h : r.resueltoExpresamente = false) (hm : 30 < r.diasQueCuentaElPlazoDeResolucion) :
    r.desestimadoPorSilencio :=
  ⟨h, Nat.not_le_of_gt hm⟩

/-- [TRLRHL 14.2.l)] La denegación presunta no exime de la obligación de resolver: el silencio desestima
el recurso pero no dicta resolución, y el expediente sigue abierto. -/
theorem la_denegacion_presunta_no_exime_de_resolver (r : RecursoDeReposicion)
    (h : r.desestimadoPorSilencio) :
    r.sigueSinResolucionExpresa ∧ ¬ r.resueltoExpresamente = true :=
  ⟨h.1, by rw [h.1]; simp⟩

/-- [TRLRHL 14.2.l)] Con resolución expresa no hay silencio, aunque se dicte tarde. -/
theorem con_resolucion_expresa_no_hay_silencio (r : RecursoDeReposicion)
    (h : r.resueltoExpresamente = true) : ¬ r.desestimadoPorSilencio := by
  simp [RecursoDeReposicion.desestimadoPorSilencio, h]

/-- [TRLRHL 14.2.m)] Forma y contenido de la resolución del recurso: siempre escrita y motivada, con
una sucinta referencia a los hechos y a las alegaciones del recurrente y expresión clara de las razones
por las que se confirma o se revoca total o parcialmente el acto impugnado. -/
structure ResolucionDelRecurso where
  /-- Se produce de forma escrita ([TRLRHL 14.2.m)]). -/
  porEscrito : Bool := true
  /-- Es motivada ([TRLRHL 14.2.m)]). -/
  motivada : Bool := true
  /-- Contiene una sucinta referencia a los hechos y a las alegaciones ([TRLRHL 14.2.m)]). -/
  refiereHechosYAlegaciones : Bool := true
  /-- Expresa las razones por las que confirma o revoca total o parcialmente el acto
  ([TRLRHL 14.2.m)]). -/
  expresaLasRazones : Bool := true
  deriving Repr, DecidableEq

/-- [TRLRHL 14.2.m)] La resolución reúne los cuatro requisitos de forma y contenido. -/
def ResolucionDelRecurso.esValida (r : ResolucionDelRecurso) : Bool :=
  r.porEscrito && r.motivada && r.refiereHechosYAlegaciones && r.expresaLasRazones

example : ResolucionDelRecurso.esValida {} = true := by decide
example : ResolucionDelRecurso.esValida { motivada := false } = false := by decide

/-- [TRLRHL 14.2.m)] Una resolución sin motivación no vale, aunque esté escrita y refiera los hechos. -/
theorem la_resolucion_sin_motivacion_no_vale (r : ResolucionDelRecurso)
    (h : r.motivada = false) : r.esValida = false := by
  simp [ResolucionDelRecurso.esValida, h]

/-- [TRLRHL 14.2.m)] La resolución que confirma o revoca sin expresar las razones tampoco. -/
theorem sin_razones_no_hay_resolucion_valida (r : ResolucionDelRecurso)
    (h : r.expresaLasRazones = false) : r.esValida = false := by
  simp [ResolucionDelRecurso.esValida, h]

/-- [TRLRHL 14.2.n)] La resolución expresa se notifica en el plazo máximo de diez días desde que se
produce. -/
def RecursoDeReposicion.notificadaEnPlazo (r : RecursoDeReposicion) : Prop :=
  DentroDelPlazo plazoDeNotificacion r.diasHastaLaNotificacion

instance (r : RecursoDeReposicion) : Decidable r.notificadaEnPlazo :=
  inferInstanceAs (Decidable (DentroDelPlazo plazoDeNotificacion r.diasHastaLaNotificacion))

/-- [TRLRHL 14.2.n)] Notificar a los diez días está en plazo; a los once, no. -/
example : ({ diasHastaLaNotificacion := 10 } : RecursoDeReposicion).notificadaEnPlazo := by decide
example : ¬ ({ diasHastaLaNotificacion := 11 } : RecursoDeReposicion).notificadaEnPlazo := by decide

/-- [TRLRHL 14.2.ñ)] Contra la resolución del recurso de reposición no puede interponerse de nuevo
este recurso: sólo queda el contencioso-administrativo. -/
def cabeSegundoRecursoDeReposicion : Bool := false

/-- [TRLRHL 14.2.ñ)] Vía que queda tras la resolución del recurso de reposición. -/
def viasTrasLaResolucion : List ViaDeImpugnacion := [.contenciosoAdministrativo]

theorem no_cabe_repetir_el_recurso_de_reposicion : cabeSegundoRecursoDeReposicion = false := rfl

theorem tras_la_resolucion_solo_queda_el_contencioso :
    ViaDeImpugnacion.reposicion ∉ viasTrasLaResolucion := by
  decide

/-- [TRLRHL 14.2.j)] Si resultan otros interesados, se les comunica la interposición para que en el
plazo de cinco días aleguen lo que a su derecho convenga. -/
def plazoParaAlegarDeLosOtrosInteresados : Plazo := plazoDeAlegaciones

/-- [TRLRHL 14.2.k)] La revisión somete a conocimiento del órgano competente todas las cuestiones que
ofrezca el expediente, hayan sido o no planteadas en el recurso. -/
def laRevisionAlcanzaLasCuestionesNoPlanteadas : Bool := true

/-- [TRLRHL 14.2.k)] Para resolver cuestiones no planteadas hay que exponerlas a los personados y
darles cinco días: sin audiencia no se pueden resolver. -/
def admiteResolverCuestionesNoPlanteadas (exponeYConcedeAudiencia : Bool) : Bool :=
  exponeYConcedeAudiencia

example : admiteResolverCuestionesNoPlanteadas true = true := by decide
example : admiteResolverCuestionesNoPlanteadas false = false := by decide

/-- [TRLRHL 14.2.k)] Resolver una cuestión no planteada sin audiencia no cabe. -/
theorem sin_audiencia_no_se_resuelven_cuestiones_nuevas :
    admiteResolverCuestionesNoPlanteadas false = false := rfl

/-- [TRLRHL 14.2.a)] Cuando la ley prevé reclamación económico-administrativa —el caso de los
municipios de gran población del art. 137 de la Ley 7/1985, con órgano económico-administrativo
propio—, el recurso de reposición local sigue siendo previo y no se suprime. -/
def laReposicionEsPreviaALaReclamacion : Bool := true

theorem la_reposicion_local_no_desaparece :
    laReposicionEsPreviaALaReclamacion = true := rfl

/-! ## Arts. 15 a 19. Ordenanzas fiscales -/

/-- [TRLRHL 15.1] [TRLRHL 15.2] Tributos propios cuya ordenanza fiscal reguladora hay que aprobar. -/
inductive TributoPropio where
  /-- Tasa ([TRLRHL 15.1]). -/
  | tasa
  /-- Contribución especial ([TRLRHL 15.1]). -/
  | contribucionEspecial
  /-- Impuesto propio no comprendido en el art. 59.1 ([TRLRHL 15.1]). -/
  | impuestoNoPrevistoEnEl591
  /-- Impuesto previsto en el art. 59.1, cuyas facultades de fijación de elementos son potestativas
  ([TRLRHL 15.2]). -/
  | impuestoDel591
  deriving Repr, DecidableEq

/-- [TRLRHL 15.1] Salvo los impuestos del art. 59.1, las entidades locales deben acordar la
imposición y supresión de sus tributos propios y aprobar sus ordenanzas fiscales. -/
def TributoPropio.exigeAcuerdoDeImposicion : TributoPropio → Bool
  | .tasa => true
  | .contribucionEspecial => true
  | .impuestoNoPrevistoEnEl591 => true
  | .impuestoDel591 => false

/-- [TRLRHL 15.2] Respecto de los impuestos del art. 59.1, el ayuntamiento que decida usar las
facultades de fijación de los elementos de la cuota debe acordarlo y aprobar la ordenanza. -/
def TributoPropio.exigeAcuerdoDeEjercicioDeFacultades : TributoPropio → Bool
  | .impuestoDel591 => true
  | .tasa => false
  | .contribucionEspecial => false
  | .impuestoNoPrevistoEnEl591 => false

example : TributoPropio.tasa.exigeAcuerdoDeImposicion = true := by decide
example : TributoPropio.impuestoDel591.exigeAcuerdoDeImposicion = false := by decide
example : TributoPropio.impuestoDel591.exigeAcuerdoDeEjercicioDeFacultades = true := by decide

/-- [TRLRHL 15.2] El impuesto del art. 59.1 no exige acuerdo de imposición pero sí acuerdo de
ejercicio de las facultades y ordenanza. -/
theorem el_impuesto_del_591_no_exige_imposicion_pero_si_ordenanza :
    TributoPropio.impuestoDel591.exigeAcuerdoDeImposicion = false ∧
      TributoPropio.impuestoDel591.exigeAcuerdoDeEjercicioDeFacultades = true := by
  decide

/-- [TRLRHL 15.3] Sede de la potestad reglamentaria de gestión, liquidación, inspección y
recaudación: la ordenanza del tributo o una ordenanza específica. -/
inductive SedeDeLaOrdenanzaDeGestion where
  /-- La ordenanza fiscal reguladora del tributo ([TRLRHL 15.3]). -/
  | ordenanzaDelTributo
  /-- Una ordenanza fiscal específica de la gestión ([TRLRHL 15.3]). -/
  | ordenanzaEspecificaDeGestion
  deriving Repr, DecidableEq

/-- [TRLRHL 15.3] Las dos sedes son válidas. -/
def sedesDeLaOrdenanzaDeGestion : List SedeDeLaOrdenanzaDeGestion :=
  [.ordenanzaDelTributo, .ordenanzaEspecificaDeGestion]

theorem la_gestion_cabe_en_dos_ordenanzas :
    SedeDeLaOrdenanzaDeGestion.ordenanzaEspecificaDeGestion ∈ sedesDeLaOrdenanzaDeGestion := by
  decide

/-- [TRLRHL 16.1.a)] [TRLRHL 16.1.b)] [TRLRHL 16.1.c)] Elementos que contienen, al menos, las
ordenanzas fiscales de los tributos propios. -/
inductive ElementoDeLaOrdenanza where
  /-- La determinación del hecho imponible ([TRLRHL 16.1.a)]). -/
  | hechoImponible
  /-- El sujeto pasivo ([TRLRHL 16.1.a)]). -/
  | sujetoPasivo
  /-- Los responsables ([TRLRHL 16.1.a)]). -/
  | responsables
  /-- Las exenciones ([TRLRHL 16.1.a)]). -/
  | exenciones
  /-- Las reducciones y bonificaciones ([TRLRHL 16.1.a)]). -/
  | reduccionesYBonificaciones
  /-- La base imponible y liquidable ([TRLRHL 16.1.a)]). -/
  | baseImponibleYLiquidable
  /-- El tipo de gravamen o la cuota tributaria ([TRLRHL 16.1.a)]). -/
  | tipoDeGravamenOCuotaTributaria
  /-- El período impositivo ([TRLRHL 16.1.a)]). -/
  | periodoImpositivo
  /-- El devengo ([TRLRHL 16.1.a)]). -/
  | devengo
  /-- Los regímenes de declaración y de ingreso ([TRLRHL 16.1.b)]). -/
  | regimenesDeDeclaracionYDeIngreso
  /-- Las fechas de aprobación y del comienzo de su aplicación ([TRLRHL 16.1.c)]). -/
  | fechasDeAprobacionYDeAplicacion
  deriving Repr, DecidableEq

/-- [TRLRHL 16.1.a)] a [TRLRHL 16.1.c)] Elementos mínimos de la ordenanza fiscal. -/
def elementosMinimos : List ElementoDeLaOrdenanza :=
  [.hechoImponible, .sujetoPasivo, .responsables, .exenciones, .reduccionesYBonificaciones,
    .baseImponibleYLiquidable, .tipoDeGravamenOCuotaTributaria, .periodoImpositivo, .devengo,
    .regimenesDeDeclaracionYDeIngreso, .fechasDeAprobacionYDeAplicacion]

/-- [TRLRHL 16.1.a)] a [TRLRHL 16.1.c)] La ordenanza contiene al menos todos los elementos mínimos. -/
def contenidoCompleto (elementos : List ElementoDeLaOrdenanza) : Bool :=
  elementosMinimos.all (fun e => e ∈ elementos)

example : contenidoCompleto elementosMinimos = true := by decide
example : contenidoCompleto [.hechoImponible, .sujetoPasivo] = false := by decide

/-- [TRLRHL 16.1.a)] a [TRLRHL 16.1.c)] Todo elemento mínimo figura en una ordenanza de contenido
completo. -/
theorem miembroDelContenidoMinimo (elementos : List ElementoDeLaOrdenanza)
    (h : contenidoCompleto elementos = true) {e : ElementoDeLaOrdenanza}
    (he : e ∈ elementosMinimos) : e ∈ elementos := by
  unfold contenidoCompleto at h
  have htodo := List.all_eq_true.mp h
  exact of_decide_eq_true (htodo e he)

/-- [TRLRHL 16.1.a)] Una ordenanza sin el tipo de gravamen o la cuota no cumple el contenido
mínimo. -/
theorem sin_tipo_de_gravamen_no_esta_completa (elementos : List ElementoDeLaOrdenanza)
    (h : ElementoDeLaOrdenanza.tipoDeGravamenOCuotaTributaria ∉ elementos) :
    contenidoCompleto elementos = false := by
  cases hc : contenidoCompleto elementos with
  | false => rfl
  | true =>
      exact absurd (miembroDelContenidoMinimo elementos hc (by simp [elementosMinimos])) h

/-- [TRLRHL 16.1.a)] Una ordenanza sin el hecho imponible tampoco. -/
theorem sin_hecho_imponible_no_esta_completa (elementos : List ElementoDeLaOrdenanza)
    (h : ElementoDeLaOrdenanza.hechoImponible ∉ elementos) : contenidoCompleto elementos = false := by
  cases hc : contenidoCompleto elementos with
  | false => rfl
  | true =>
      exact absurd (miembroDelContenidoMinimo elementos hc (by simp [elementosMinimos])) h

/-- [TRLRHL 16.1] El acuerdo de aprobación de la ordenanza debe adoptarse simultáneamente al de
imposición del tributo; el de modificación debe contener la nueva redacción y las fechas de
aprobación y de comienzo de aplicación. -/
structure AcuerdoDeLaOrdenanza where
  /-- Se adopta en el mismo acuerdo que la imposición del tributo ([TRLRHL 16.1]). -/
  simultaneoALaImposicion : Bool := true
  /-- El acuerdo es de modificación de la ordenanza y no de aprobación ([TRLRHL 16.1]). -/
  esModificacion : Bool := false
  /-- La modificación contiene la nueva redacción de las normas afectadas ([TRLRHL 16.1]). -/
  contieneLaNuevaRedaccion : Bool := true
  /-- Contiene las fechas de aprobación y de comienzo de aplicación ([TRLRHL 16.1.c)]). -/
  contieneLasFechas : Bool := true
  deriving Repr, DecidableEq

/-- [TRLRHL 16.1] El acuerdo es válido si es simultáneo a la imposición y contiene las fechas; la
exigencia de la nueva redacción sólo juega cuando el acuerdo es de modificación (`esModificacion`):
el de aprobación inicial no tiene que reproducir la redacción anterior. -/
def AcuerdoDeLaOrdenanza.esValido (a : AcuerdoDeLaOrdenanza) : Bool :=
  a.simultaneoALaImposicion && (!a.esModificacion || a.contieneLaNuevaRedaccion) &&
    a.contieneLasFechas

example : AcuerdoDeLaOrdenanza.esValido {} = true := by decide
example : AcuerdoDeLaOrdenanza.esValido { simultaneoALaImposicion := false } = false := by decide
example : AcuerdoDeLaOrdenanza.esValido { esModificacion := true } = true := by decide
example : AcuerdoDeLaOrdenanza.esValido { esModificacion := true, contieneLaNuevaRedaccion := false } =
    false := by decide
-- Un acuerdo de aprobación no necesita reproducir la redacción: no modifica ninguna norma.
example : AcuerdoDeLaOrdenanza.esValido { contieneLaNuevaRedaccion := false } = true := by decide

/-- [TRLRHL 16.1] Un acuerdo de aprobación separado del de imposición no es válido. -/
theorem la_ordenanza_no_se_aprueba_aparte_de_la_imposicion (a : AcuerdoDeLaOrdenanza)
    (h : a.simultaneoALaImposicion = false) : a.esValido = false := by
  simp [AcuerdoDeLaOrdenanza.esValido, h]

/-- [TRLRHL 16.1] Una modificación sin la nueva redacción no es válida. -/
theorem la_modificacion_exige_la_nueva_redaccion (a : AcuerdoDeLaOrdenanza)
    (hm : a.esModificacion = true) (h : a.contieneLaNuevaRedaccion = false) : a.esValido = false := by
  simp [AcuerdoDeLaOrdenanza.esValido, hm, h]

/-- [TRLRHL 16.2] Las ordenanzas de los impuestos del art. 59.1 contienen los elementos necesarios
para determinar las cuotas y las fechas de aprobación y de comienzo de aplicación, y sus acuerdos de
aprobación se adoptan simultáneamente a los de fijación de esos elementos. -/
def AcuerdoDelImpuestoDel591.esValido (contieneLosElementos contieneLasFechas
    simultaneoALaFijacion : Bool) : Bool :=
  contieneLosElementos && contieneLasFechas && simultaneoALaFijacion

theorem el_impuesto_del_591_exige_simultaneidad (contieneLosElementos contieneLasFechas : Bool) :
    AcuerdoDelImpuestoDel591.esValido contieneLosElementos contieneLasFechas false = false := by
  simp [AcuerdoDelImpuestoDel591.esValido]

/-- [TRLRHL 17.1] Plazo mínimo de exposición pública del acuerdo provisional en el tablón de anuncios:
treinta días. -/
def plazoDeExposicionPublica : Plazo := Plazo.dias 30

/-- [TRLRHL 17.1] La exposición pública ha durado el mínimo legal. -/
def exposicionSuficiente (c : Computo) (criterios : Criterios := {}) : Prop :=
  c.alcanzaElMinimo plazoDeExposicionPublica 30 criterios

instance (c : Computo) (criterios : Criterios) : Decidable (exposicionSuficiente c criterios) :=
  inferInstanceAs (Decidable (c.alcanzaElMinimo plazoDeExposicionPublica 30 criterios))

/-- [TRLRHL 17.1] Treinta días de exposición bastan; veintinueve no llegan al mínimo. -/
example : exposicionSuficiente { naturales := 30, habiles := 30 } := by decide
example : ¬ exposicionSuficiente { naturales := 29, habiles := 29 } := by decide

/-- [TRLRHL 17.1] Una exposición más corta que el mínimo legal no sirve, por muchos que sean los
días hábiles. -/
theorem menos_de_treinta_dias_no_basta (c : Computo) (h : c.naturales < 30) :
    ¬ exposicionSuficiente c { diasEnHabiles := false } :=
  Nat.not_le_of_gt h

/-- [TRLRHL 17.1] Tramitación de una ordenanza fiscal: exposición, reclamaciones, acuerdo definitivo
y publicación. `TramitacionDeLaOrdenanza.enVigor` recoge el requisito de publicación del art. 17.4 y
`TramitacionDeLaOrdenanza.tramitacionCompleta` añade la exposición mínima y el anuncio en el boletín. -/
structure TramitacionDeLaOrdenanza where
  /-- Días de exposición en el tablón de anuncios ([TRLRHL 17.1]). -/
  exposicion : Computo := {}
  /-- Anuncio de la exposición en el boletín oficial de la provincia ([TRLRHL 17.2]). -/
  anunciadaEnElBoletin : Bool := false
  /-- Reclamaciones presentadas durante la exposición ([TRLRHL 17.1]). -/
  reclamacionesPresentadas : Nat := 0
  /-- Acuerdo del Pleno resolviendo las reclamaciones y aprobando la redacción definitiva
  ([TRLRHL 17.3]). -/
  acuerdoPlenarioDefinitivo : Bool := false
  /-- Publicación del acuerdo definitivo en el boletín oficial de la provincia ([TRLRHL 17.4]). -/
  publicadaEnElBoletin : Bool := false
  /-- Publicación del texto íntegro de la ordenanza ([TRLRHL 17.4]). -/
  textoIntegroPublicado : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 17.3] Sin reclamaciones, el acuerdo provisional se entiende definitivamente adoptado, sin
necesidad de acuerdo plenario; con reclamaciones hace falta el acuerdo que las resuelva. -/
def TramitacionDeLaOrdenanza.adoptadaDefinitivamente (t : TramitacionDeLaOrdenanza) : Bool :=
  if t.reclamacionesPresentadas = 0 then true else t.acuerdoPlenarioDefinitivo

example : TramitacionDeLaOrdenanza.adoptadaDefinitivamente {} = true := by decide
example :
    TramitacionDeLaOrdenanza.adoptadaDefinitivamente { reclamacionesPresentadas := 1 } = false := by
  decide
example : TramitacionDeLaOrdenanza.adoptadaDefinitivamente
    { reclamacionesPresentadas := 1, acuerdoPlenarioDefinitivo := true } = true := by decide

/-- [TRLRHL 17.3] Sin reclamaciones no hace falta acuerdo plenario: el provisional se eleva
automáticamente a definitivo. -/
theorem sin_reclamaciones_la_aprobacion_es_automatica (t : TramitacionDeLaOrdenanza)
    (h : t.reclamacionesPresentadas = 0) : t.adoptadaDefinitivamente = true := by
  unfold TramitacionDeLaOrdenanza.adoptadaDefinitivamente
  rw [ite_eq_left h]

/-- [TRLRHL 17.3] Con reclamaciones, sin acuerdo plenario no hay ordenanza definitiva. -/
theorem con_reclamaciones_hace_falta_acuerdo_plenario (t : TramitacionDeLaOrdenanza)
    (h : 0 < t.reclamacionesPresentadas) (ha : t.acuerdoPlenarioDefinitivo = false) :
    t.adoptadaDefinitivamente = false := by
  have hne : ¬ t.reclamacionesPresentadas = 0 := Nat.pos_iff_ne_zero.mp h
  unfold TramitacionDeLaOrdenanza.adoptadaDefinitivamente
  rw [ite_eq_right hne]
  exact ha

/-- [TRLRHL 17.4] La ordenanza no entra en vigor hasta que se publican el acuerdo definitivo y el
texto íntegro en el boletín oficial de la provincia. -/
def TramitacionDeLaOrdenanza.enVigor (t : TramitacionDeLaOrdenanza) : Bool :=
  t.adoptadaDefinitivamente && t.publicadaEnElBoletin && t.textoIntegroPublicado

/-- [TRLRHL 17.1] [TRLRHL 17.2] [TRLRHL 17.3] [TRLRHL 17.4] La ordenanza queda aprobada y en vigor
cuando, además de la publicación, se cumplieron la exposición mínima del tablón y el anuncio en el
boletín oficial. -/
def TramitacionDeLaOrdenanza.tramitacionCompleta (t : TramitacionDeLaOrdenanza)
    (criterios : Criterios := {}) : Bool :=
  decide (exposicionSuficiente t.exposicion criterios) && t.anunciadaEnElBoletin && t.enVigor

example : TramitacionDeLaOrdenanza.enVigor
    { publicadaEnElBoletin := true, textoIntegroPublicado := true } = true := by decide
example : TramitacionDeLaOrdenanza.enVigor { textoIntegroPublicado := true } = false := by decide

/-- [TRLRHL 17.4] Sin publicación del acuerdo no hay entrada en vigor, aunque la ordenanza esté
definitivamente adoptada. -/
theorem sin_publicacion_no_entra_en_vigor (t : TramitacionDeLaOrdenanza)
    (h : t.publicadaEnElBoletin = false) : t.enVigor = false := by
  simp [TramitacionDeLaOrdenanza.enVigor, h]

/-- [TRLRHL 17.4] El acuerdo provisional elevado automáticamente a definitivo también necesita
publicación: la automatización del art. 17.3 no dispensa del requisito del art. 17.4. -/
theorem la_aprobacion_automatica_tambien_se_publica (t : TramitacionDeLaOrdenanza)
    (h : t.textoIntegroPublicado = false) : t.enVigor = false := by
  simp [TramitacionDeLaOrdenanza.enVigor, h]

example :
    TramitacionDeLaOrdenanza.tramitacionCompleta
      { exposicion := { naturales := 30, habiles := 30 }, anunciadaEnElBoletin := true,
        publicadaEnElBoletin := true, textoIntegroPublicado := true } = true := by
  decide
example :
    TramitacionDeLaOrdenanza.tramitacionCompleta
      { exposicion := { naturales := 30, habiles := 30 }, anunciadaEnElBoletin := false,
        publicadaEnElBoletin := true, textoIntegroPublicado := true } = false := by
  decide

/-- [TRLRHL 17.1] Sin la exposición mínima de treinta días no hay ordenanza: la tramitación queda
incompleta aunque se haya publicado el texto. -/
theorem sin_exposicion_no_hay_ordenanza (t : TramitacionDeLaOrdenanza)
    (h : t.exposicion.naturales < 30) :
    t.tramitacionCompleta { diasEnHabiles := false } = false := by
  have hexp : ¬ exposicionSuficiente t.exposicion { diasEnHabiles := false } :=
    menos_de_treinta_dias_no_basta t.exposicion h
  simp [TramitacionDeLaOrdenanza.tramitacionCompleta, hexp]

/-- [TRLRHL 17.2] Sin el anuncio de la exposición en el boletín oficial tampoco. -/
theorem sin_anuncio_en_el_boletin_no_hay_ordenanza (t : TramitacionDeLaOrdenanza)
    (h : t.anunciadaEnElBoletin = false) :
    t.tramitacionCompleta { diasEnHabiles := false } = false := by
  simp [TramitacionDeLaOrdenanza.tramitacionCompleta, h]

/-- [TRLRHL 17.1] [TRLRHL 17.4] Cumplida la tramitación completa, la ordenanza está en vigor: la
exposición y el anuncio no sustituyen a la publicación, se suman a ella. -/
theorem la_tramitacion_completa_implica_entrada_en_vigor (t : TramitacionDeLaOrdenanza)
    (criterios : Criterios) (h : t.tramitacionCompleta criterios = true) : t.enVigor = true := by
  cases hv : t.enVigor with
  | false => simp [TramitacionDeLaOrdenanza.tramitacionCompleta, hv] at h
  | true => rfl

/-- [TRLRHL 17.2] Los anuncios de exposición se publican siempre en el boletín oficial de la
provincia o, en su caso, en el de la comunidad autónoma uniprovincial; las diputaciones, los órganos
de gobierno de las entidades supra municipales y los ayuntamientos de más de 10.000 habitantes, además,
en un diario de los de mayor difusión. -/
def exigeAnuncioEnDiario (poblacion : Nat) (esDiputacionOEntidadSupramunicipal : Bool) : Bool :=
  esDiputacionOEntidadSupramunicipal || 10000 < poblacion

example : exigeAnuncioEnDiario 10000 false = false := by decide
example : exigeAnuncioEnDiario 10001 false = true := by decide
example : exigeAnuncioEnDiario 5000 true = true := by decide

/-- [TRLRHL 17.2] Con exactamente 10.000 habitantes no hay obligación de anuncio en diario: el
precepto dice «superior a 10.000». -/
theorem diez_mil_habitantes_no_obligan_a_diario :
    exigeAnuncioEnDiario 10000 false = false := rfl

/-- [TRLRHL 17.2] Un habitante más sí obliga. -/
theorem diez_mil_y_uno_obligan_a_diario : exigeAnuncioEnDiario 10001 false = true := rfl

/-- [TRLRHL 17.5] Las diputaciones provinciales, consejos, cabildos insulares y las demás entidades
locales de más de 20.000 habitantes editan el texto íntegro de las ordenanzas dentro del primer
cuatrimestre del ejercicio. -/
def exigeEdicionDelTexto (poblacion : Nat) (esDiputacionConsejoOCabildo : Bool) : Bool :=
  esDiputacionConsejoOCabildo || 20000 < poblacion

example : exigeEdicionDelTexto 20000 false = false := by decide
example : exigeEdicionDelTexto 20001 false = true := by decide

/-- [TRLRHL 17.5] La expedición de copias de las ordenanzas publicadas, en cambio, no depende del
tamaño: la entidad ha de expedirlas a quienes las demanden. -/
def expideCopiasAQuienLasDemande : Bool := true

theorem las_copias_no_dependen_de_la_poblacion : expideCopiasAQuienLasDemande = true := rfl

/-- [TRLRHL 18.a)] [TRLRHL 18.b)] Quiénes tienen la consideración de interesados a efectos de
reclamar contra los acuerdos provisionales. -/
inductive Interesado where
  /-- Los que tuvieran un interés directo o resulten afectados por los acuerdos ([TRLRHL 18.a)]). -/
  | conInteresDirectoOAfectado
  /-- Los colegios oficiales, cámaras oficiales, asociaciones y demás entidades legalmente
  constituidas para velar por intereses profesionales, económicos o vecinales, cuando actúen en
  defensa de los que les son propios ([TRLRHL 18.b)]). -/
  | colegioCamaraOAsociacion
  /-- Quien no tiene interés directo ni actúa en defensa de intereses colectivos. -/
  | sinInteres
  deriving Repr, DecidableEq

/-- [TRLRHL 18] Pueden reclamar el interesado directo y la entidad representativa en defensa de sus
intereses. -/
def Interesado.puedeReclamar : Interesado → Bool
  | .conInteresDirectoOAfectado => true
  | .colegioCamaraOAsociacion => true
  | .sinInteres => false

example : Interesado.colegioCamaraOAsociacion.puedeReclamar = true := by decide
example : Interesado.sinInteres.puedeReclamar = false := by decide

/-- [TRLRHL 18] Un colegio oficial que actúa en defensa de los intereses profesionales de sus
colegiados es interesado; quien no acredita interés, no. -/
theorem el_colegio_oficial_es_interesado :
    Interesado.colegioCamaraOAsociacion.puedeReclamar = true := rfl

/-- [TRLRHL 19.1] Contra las ordenanzas fiscales no cabe otro recurso que el
contencioso-administrativo, que puede interponerse a partir de su publicación en el boletín
oficial. -/
def viaDeImpugnacionDeLaOrdenanza : List ViaDeImpugnacion := [.contenciosoAdministrativo]

/-- [TRLRHL 19.1] La ordenanza se puede impugnar desde su publicación. -/
def sePuedeImpugnarDesdeLaPublicacion (publicada : Bool) : Bool :=
  publicada

example : ViaDeImpugnacion.reposicion ∉ viaDeImpugnacionDeLaOrdenanza := by decide
example : sePuedeImpugnarDesdeLaPublicacion true = true := by decide

/-- [TRLRHL 19.1] Contra la ordenanza no cabe el recurso de reposición del art. 14.2: éste se dirige
contra los actos de aplicación, no contra la ordenanza. -/
theorem la_ordenanza_no_se_impugna_por_reposicion :
    ViaDeImpugnacion.reposicion ∉ viaDeImpugnacionDeLaOrdenanza := by
  decide

/-- [TRLRHL 19.1] Antes de la publicación no se puede impugnar la ordenanza. -/
theorem sin_publicacion_no_hay_impugnacion : sePuedeImpugnarDesdeLaPublicacion false = false := rfl

/-- [TRLRHL 19.2] Sentencia judicial firme que anula o modifica los acuerdos locales o el texto de la
ordenanza. -/
structure SentenciaSobreLaOrdenanza where
  /-- Ha sido notificada a la entidad local ([TRLRHL 19.2]). -/
  notificadaALaEntidad : Bool := false
  /-- La sentencia prohíbe expresamente mantener los actos firmes o consentidos
  ([TRLRHL 19.2]). -/
  prohibeMantenerLosActosFirmes : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 19.2] Notificada la sentencia, la entidad debe adecuar a sus términos todas las
actuaciones posteriores. -/
def SentenciaSobreLaOrdenanza.obligaAAdecuar (s : SentenciaSobreLaOrdenanza) : Prop :=
  s.notificadaALaEntidad = true

/-- [TRLRHL 19.2] Salvo que la sentencia lo prohíba expresamente, se mantienen los actos firmes o
consentidos dictados al amparo de la ordenanza anulada o modificada. -/
def SentenciaSobreLaOrdenanza.seMantienenLosActosFirmes (s : SentenciaSobreLaOrdenanza) : Bool :=
  !s.prohibeMantenerLosActosFirmes

example : SentenciaSobreLaOrdenanza.seMantienenLosActosFirmes {} = true := by decide
example : SentenciaSobreLaOrdenanza.seMantienenLosActosFirmes
    { prohibeMantenerLosActosFirmes := true } = false := by decide

/-- [TRLRHL 19.2] La anulación de la ordenanza no arrastra los actos firmes dictados a su amparo. -/
theorem la_anulacion_no_arrastra_los_actos_firmes :
    SentenciaSobreLaOrdenanza.seMantienenLosActosFirmes {} = true := rfl

/-- [TRLRHL 19.2] Sólo una prohibición expresa de la sentencia los deja sin efecto. -/
theorem la_prohibicion_expresa_retira_los_actos_firmes (s : SentenciaSobreLaOrdenanza)
    (h : s.prohibeMantenerLosActosFirmes = true) : s.seMantienenLosActosFirmes = false := by
  simp [SentenciaSobreLaOrdenanza.seMantienenLosActosFirmes, h]

/-! ## Arts. 20 a 27. Tasas -/

/-- [TRLRHL 20.1.B).a)] [TRLRHL 20.1.B).b)] Servicio público o actividad administrativa de competencia
local, con las circunstancias que lo convierten en hecho imponible de una tasa. -/
structure ServicioLocal where
  /-- La solicitud o recepción viene impuesta por disposiciones legales o reglamentarias
  ([TRLRHL 20.1.B).a)]). -/
  impuestaPorLeyOReglamento : Bool := false
  /-- Los bienes, servicios o actividades son imprescindibles para la vida privada o social del
  solicitante, que por eso no se considera voluntaria ([TRLRHL 20.1.B).a)]). -/
  imprescindibleParaLaVidaPrivadaOSocial : Bool := false
  /-- El servicio o la actividad se presta o realiza por el sector privado ([TRLRHL 20.1.B).b)]). -/
  loPrestaElSectorPrivado : Bool := false
  /-- El servicio se refiere, afecta o beneficia de modo particular al sujeto pasivo
  ([TRLRHL 20.1]). -/
  afectaDeModoParticular : Bool := true
  deriving Repr, DecidableEq

/-- [TRLRHL 20.1.B).a)] La solicitud o recepción no es voluntaria cuando la impone una disposición
legal o reglamentaria o cuando lo requerido es imprescindible para la vida privada o social. -/
def ServicioLocal.noEsVoluntaria (s : ServicioLocal) : Bool :=
  s.impuestaPorLeyOReglamento || s.imprescindibleParaLaVidaPrivadaOSocial

/-- [TRLRHL 20.1.B).b)] El servicio no lo presta el sector privado. -/
def ServicioLocal.noLoPrestaElSectorPrivado (s : ServicioLocal) : Bool :=
  !s.loPrestaElSectorPrivado

/-- [TRLRHL 20.1.B)] Hay tasa cuando el servicio afecta de modo particular al sujeto pasivo y, además,
no es voluntario o no lo presta el sector privado. -/
def ServicioLocal.procedeTasa (s : ServicioLocal) : Bool :=
  s.afectaDeModoParticular && (s.noEsVoluntaria || s.noLoPrestaElSectorPrivado)

/-- [TRLRHL 41] Sólo cabe precio público cuando no concurre ninguna de las circunstancias del
art. 20.1.B). -/
def ServicioLocal.procedePrecioPublico (s : ServicioLocal) : Bool :=
  s.afectaDeModoParticular && !(s.noEsVoluntaria || s.noLoPrestaElSectorPrivado)

example : ServicioLocal.procedeTasa {} = true := by decide
example : ServicioLocal.procedeTasa { impuestaPorLeyOReglamento := true } = true := by decide
example : ServicioLocal.procedeTasa { loPrestaElSectorPrivado := true } = false := by decide
example : ServicioLocal.procedePrecioPublico { loPrestaElSectorPrivado := true } = true := by decide

/-- [TRLRHL 20.1.B)] [TRLRHL 41] Tasa y precio público se excluyen: el mismo servicio no puede
generar las dos figuras, porque el precio público exige que no concurra ninguna circunstancia del
art. 20.1.B). -/
theorem tasa_y_precio_publico_se_excluyen (s : ServicioLocal) :
    s.procedeTasa = true → s.procedePrecioPublico = false := by
  cases s with
  | mk a b c d =>
      cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- [TRLRHL 20.1.B)] [TRLRHL 41] Si el servicio afecta de modo particular al sujeto pasivo, una de las
dos figuras procede siempre: o tasa o precio público. -/
theorem afectando_al_sujeto_pasivo_siempre_hay_figura (s : ServicioLocal)
    (h : s.afectaDeModoParticular = true) : s.procedeTasa || s.procedePrecioPublico = true := by
  cases s with
  | mk a b c d =>
      cases a <;> cases b <;> cases c <;> cases d <;> simp_all [ServicioLocal.procedeTasa,
        ServicioLocal.procedePrecioPublico, ServicioLocal.noEsVoluntaria,
        ServicioLocal.noLoPrestaElSectorPrivado]

/-- [TRLRHL 20.1.A)] Utilización privativa o aprovechamiento especial del dominio público local con
las circunstancias del régimen especial del art. 24.1.c). -/
structure AprovechamientoEspecial where
  /-- Está constituido en el suelo, el subsuelo o el vuelo de las vías públicas municipales
  ([TRLRHL 24.1.c)]). -/
  enSueloSubsueloOVueloDeViasPublicas : Bool := false
  /-- Lo disfruta una empresa explotadora de servicios de suministros que resulten de interés
  general o afecten a la generalidad o a una parte importante del vecindario ([TRLRHL 24.1.c)]). -/
  empresaExplotadoraDeServiciosDeSuministro : Bool := false
  /-- El suministro es de telefonía móvil, excluido del régimen especial ([TRLRHL 24.1.c)]). -/
  esTelefoniaMovil : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 24.1.c)] El régimen especial del 1,5 por ciento se aplica a los aprovechamientos del
suelo, subsuelo o vuelo de las vías públicas a favor de empresas explotadoras de servicios de
suministros, y no a la telefonía móvil. -/
def AprovechamientoEspecial.regimenEspecial (a : AprovechamientoEspecial) : Bool :=
  a.enSueloSubsueloOVueloDeViasPublicas && a.empresaExplotadoraDeServiciosDeSuministro &&
    !a.esTelefoniaMovil

example : AprovechamientoEspecial.regimenEspecial
    { enSueloSubsueloOVueloDeViasPublicas := true,
      empresaExplotadoraDeServiciosDeSuministro := true } = true := by decide
example : AprovechamientoEspecial.regimenEspecial
    { enSueloSubsueloOVueloDeViasPublicas := true,
      empresaExplotadoraDeServiciosDeSuministro := true, esTelefoniaMovil := true } = false := by
  decide

/-- [TRLRHL 24.1.c)] La telefonía móvil queda fuera del régimen especial de cuantificación. -/
theorem la_telefonia_movil_queda_fuera_del_1_5 (a : AprovechamientoEspecial)
    (h : a.esTelefoniaMovil = true) : a.regimenEspecial = false := by
  simp [AprovechamientoEspecial.regimenEspecial, h]

/-- [TRLRHL 20.3.a)] a [TRLRHL 20.3.v)] Supuestos de utilización privativa o aprovechamiento especial del
dominio público local: sacas de arena y materiales, pozos y cisternas, balnearios y disfrutes de
aguas, vertido de canalones, ocupación del subsuelo, zanjas y calas, ocupación con materiales y
andamios, entradas de vehículos y reservas de vía pública, rejas y lucernarios, ocupación del vuelo,
tendidos y tuberías, mesas y sillas, quioscos, puestos y espectáculos, portadas y escaparates, rodaje
y arrastre de vehículos, tránsito de ganados, muros de contención, depósitos de combustible, anuncios,
atarjeas y pasos, estacionamiento en la vía pública y, en las zonas de bajas emisiones, la circulación
de los vehículos que superen los límites establecidos. -/
def supuestosDeDominioPublico : List String :=
  ["sacas de arena y materiales de construcción", "pozos de nieve, cisternas y aljibes",
    "balnearios y otros disfrutes de aguas", "vertido y desagüe de canalones",
    "ocupación del subsuelo", "apertura de zanjas, calicatas y calas",
    "ocupación con mercancías, escombros, vallas y andamios",
    "entradas de vehículos y reservas de aparcamiento", "rejas, lucernarios y respiraderos",
    "ocupación del vuelo con elementos cerrados y terrazas", "tendidos, tuberías y galerías",
    "mesas, sillas, tribunas y tablados", "quioscos en la vía pública",
    "puestos, barracas, casetas, espectáculos y rodaje cinematográfico",
    "portadas, escaparates y vitrinas",
    "rodaje y arrastre de vehículos", "tránsito de ganados", "muros de contención y cercas",
    "depósitos y aparatos distribuidores de combustible", "instalación de anuncios",
    "atarjeas y pasos sobre cunetas", "estacionamiento de vehículos de tracción mecánica",
    "circulación en zonas de bajas emisiones"]

theorem el_estacionamiento_es_supuesto_de_tasa :
    "estacionamiento de vehículos de tracción mecánica" ∈ supuestosDeDominioPublico := by
  decide

/-- [TRLRHL 20.4.a)] a [TRLRHL 20.4.z)] Supuestos de prestación de servicios o realización de actividades
administrativas de competencia local: documentos, uso del escudo, licencias de autotaxis, guardería
rural, voz pública, vigilancia especial, servicios motivados por espectáculos y transportes, licencias
urbanísticas y de apertura, inspección de vehículos y aparatos, prevención y extinción de incendios,
inspección sanitaria y laboratorios, sanidad preventiva y desinsectación, asistencias hospitalarias,
residencias y guarderías, casas de baños y piscinas, cementerios y servicios fúnebres, tuberías y
cables en postes locales, alcantarillado y depuración, recogida de residuos, distribución de agua, gas
y electricidad, matadero, lonjas y mercados, enseñanzas especiales, visitas a museos y bibliotecas,
columnas y carteles de anuncios, enarenado de vías públicas y actividades singulares de regulación del
tráfico urbano. -/
def supuestosDeServicio : List String :=
  ["documentos expedidos a instancia de parte", "uso del escudo en placas y distintivos",
    "licencias de autotaxis y vehículos de alquiler", "guardería rural", "voz pública",
    "vigilancia especial a petición", "servicios motivados por espectáculos y grandes transportes",
    "licencias urbanísticas y declaración responsable", "licencias de apertura",
    "inspección de vehículos, calderas y ascensores", "prevención y extinción de incendios",
    "inspección sanitaria y laboratorios", "sanidad preventiva y desinsectación",
    "asistencias hospitalarias y ambulancias", "residencias de ancianos y guarderías infantiles",
    "casas de baños, duchas y piscinas", "cementerios y servicios fúnebres",
    "tuberías y cables en postes y galerías locales", "alcantarillado y depuración de aguas residuales",
    "recogida y tratamiento de residuos sólidos urbanos", "distribución de agua, gas y electricidad",
    "matadero, lonjas y mercados", "enseñanzas especiales", "visitas a museos y bibliotecas",
    "columnas y carteles de anuncios", "enarenado de vías públicas a petición",
    "actividades singulares de regulación del tráfico urbano"]

theorem la_recogida_de_residuos_es_supuesto_de_tasa :
    "recogida y tratamiento de residuos sólidos urbanos" ∈ supuestosDeServicio := by
  decide

/-- [TRLRHL 20.2] La actividad administrativa o el servicio afecta al sujeto pasivo cuando ha sido
motivado, directa o indirectamente, por sus actuaciones u omisiones, que obligan a la entidad a
actuar de oficio por razones de seguridad, salubridad, abastecimiento de la población, orden
urbanístico o cualesquiera otras. -/
def afectaPorActuacionesUOmisiones (motivadaPorElSujetoPasivo : Bool) : Bool :=
  motivadaPorElSujetoPasivo

theorem la_actuacion_del_sujeto_pasivo_implica_afectacion :
    afectaPorActuacionesUOmisiones true = true := rfl

/-- [TRLRHL 20.5] Los Ayuntamientos pueden establecer una tasa por la celebración de matrimonios en
forma civil. -/
def tasaPorMatrimonioCivil (elAyuntamientoLaEstablece : Bool) : Bool :=
  elAyuntamientoLaEstablece

theorem la_tasa_por_matrimonio_civil_es_potestativa :
    tasaPorMatrimonioCivil false = false := rfl

/-- [TRLRHL 20.6] Forma de gestión de los servicios públicos del art. 20.4. -/
inductive FormaDeGestion where
  /-- Gestión directa mediante personificación privada ([TRLRHL 20.6]). -/
  | directaConPersonificacionPrivada
  /-- Gestión indirecta ([TRLRHL 20.6]). -/
  | indirecta
  /-- Explotación de obras o servicios en régimen de concesión, sociedad de economía mixta, entidad
  pública empresarial o sociedad de capital íntegramente público ([TRLRHL 20.6]). -/
  | regimenDeDerechoPrivado
  /-- Gestión directa por la propia entidad local. -/
  | directaPorLaEntidad
  deriving Repr, DecidableEq

/-- [TRLRHL 20.6] Naturaleza de la contraprestación económica cobrada por el servicio. -/
inductive NaturalezaDeLaContraprestacion where
  /-- Prestación patrimonial de carácter público no tributaria (art. 31.3 de la Constitución). -/
  | prestacionPatrimonialNoTributaria
  /-- Tasa. -/
  | tasa
  deriving Repr, DecidableEq

/-- [TRLRHL 20.6] Las contraprestaciones cobradas coactivamente por servicios prestados mediante
personificación privada o gestión indirecta son prestaciones patrimoniales de carácter público no
tributarias; las cobradas por la propia entidad son tasas. -/
def naturalezaDeLaContraprestacion : FormaDeGestion → NaturalezaDeLaContraprestacion
  | .directaConPersonificacionPrivada => .prestacionPatrimonialNoTributaria
  | .indirecta => .prestacionPatrimonialNoTributaria
  | .regimenDeDerechoPrivado => .prestacionPatrimonialNoTributaria
  | .directaPorLaEntidad => .tasa

example : naturalezaDeLaContraprestacion .indirecta = .prestacionPatrimonialNoTributaria := rfl
example : naturalezaDeLaContraprestacion .directaPorLaEntidad = .tasa := rfl

/-- [TRLRHL 20.6] En gestión indirecta la contraprestación no es tasa, aunque se cobre
coactivamente. -/
theorem la_gestion_indirecta_no_genera_tasa :
    naturalezaDeLaContraprestacion .indirecta ≠ .tasa := by
  decide

/-- [TRLRHL 21.1.a)] a [TRLRHL 21.1.f)] Servicios por los que las entidades locales no pueden exigir
tasas. -/
inductive ServicioNoGravable where
  /-- Abastecimiento de aguas en fuentes públicas ([TRLRHL 21.1.a)]). -/
  | abastecimientoDeAguasEnFuentesPublicas
  /-- Alumbrado de vías públicas ([TRLRHL 21.1.b)]). -/
  | alumbradoDeViasPublicas
  /-- Vigilancia pública en general ([TRLRHL 21.1.c)]). -/
  | vigilanciaPublicaEnGeneral
  /-- Protección civil ([TRLRHL 21.1.d)]). -/
  | proteccionCivil
  /-- Limpieza de la vía pública ([TRLRHL 21.1.e)]). -/
  | limpiezaDeLaViaPublica
  /-- Enseñanza en los niveles de educación obligatoria ([TRLRHL 21.1.f)]). -/
  | ensenanzaObligatoria
  /-- Cualquier otro servicio de competencia local. -/
  | otroServicio
  deriving Repr, DecidableEq

/-- [TRLRHL 21.1] Los seis servicios enumerados no admiten tasa; el resto sí. -/
def ServicioNoGravable.admiteTasa : ServicioNoGravable → Bool
  | .abastecimientoDeAguasEnFuentesPublicas => false
  | .alumbradoDeViasPublicas => false
  | .vigilanciaPublicaEnGeneral => false
  | .proteccionCivil => false
  | .limpiezaDeLaViaPublica => false
  | .ensenanzaObligatoria => false
  | .otroServicio => true

example : ServicioNoGravable.alumbradoDeViasPublicas.admiteTasa = false := by decide
example : ServicioNoGravable.otroServicio.admiteTasa = true := by decide
example : ServicioNoGravable.proteccionCivil.admiteTasa = false := by decide

/-- [TRLRHL 21.1.a)] a [TRLRHL 21.1.f)] Ninguno de los seis servicios básicos admite tasa. -/
theorem ningun_servicio_basico_admite_tasa :
    [ServicioNoGravable.abastecimientoDeAguasEnFuentesPublicas, .alumbradoDeViasPublicas,
        .vigilanciaPublicaEnGeneral, .proteccionCivil, .limpiezaDeLaViaPublica,
        .ensenanzaObligatoria].all (fun s => s.admiteTasa) = false := by
  decide

/-- [TRLRHL 21.1.f)] La enseñanza obligatoria no puede gravarse con tasa. -/
theorem la_ensenanza_obligatoria_no_admite_tasa :
    ServicioNoGravable.ensenanzaObligatoria.admiteTasa = false := rfl

/-- [TRLRHL 42] Servicios y actividades por los que tampoco pueden exigirse precios públicos: los
enumerados en el art. 21. -/
def serviciosSinPrecioPublico : List ServicioNoGravable :=
  [.abastecimientoDeAguasEnFuentesPublicas, .alumbradoDeViasPublicas, .vigilanciaPublicaEnGeneral,
    .proteccionCivil, .limpiezaDeLaViaPublica, .ensenanzaObligatoria]

/-- [TRLRHL 21.1] Un servicio de la lista no admite tasa; el art. 42 extiende después la prohibición al
precio público. -/
theorem servicio_basico_sin_ninguna_figura (s : ServicioNoGravable)
    (h : s ∈ serviciosSinPrecioPublico) : s.admiteTasa = false := by
  match s with
  | .abastecimientoDeAguasEnFuentesPublicas => rfl
  | .alumbradoDeViasPublicas => rfl
  | .vigilanciaPublicaEnGeneral => rfl
  | .proteccionCivil => rfl
  | .limpiezaDeLaViaPublica => rfl
  | .ensenanzaObligatoria => rfl
  | .otroServicio => simp [serviciosSinPrecioPublico] at h

/-- [TRLRHL 21.2] Sujetos que no están obligados al pago de las tasas por utilización privativa o
aprovechamiento especial del dominio público por los aprovechamientos inherentes a los servicios
públicos de comunicaciones que exploten directamente y por los que interesen a la seguridad ciudadana
o a la defensa nacional. -/
inductive Sujeto where
  /-- El Estado ([TRLRHL 21.2]). -/
  | estado
  /-- Las comunidades autónomas ([TRLRHL 21.2]). -/
  | comunidadAutonoma
  /-- Las entidades locales ([TRLRHL 21.2]). -/
  | entidadLocal
  /-- Un particular o una empresa. -/
  | particular
  deriving Repr, DecidableEq

/-- [TRLRHL 21.2] Exención subjetiva de las Administraciones por los aprovechamientos inherentes a los
servicios públicos de comunicaciones que exploten directamente y por todos los que inmediatamente
interesen a la seguridad ciudadana o a la defensa nacional. Los dos títulos son distintos y no se
suman sin más: el primero exige que el aprovechamiento sea inherente a un servicio de comunicaciones
y que lo explote directamente la Administración (no un tercero concesionario); el segundo alcanza a
«todos» los aprovechamientos que interesen inmediatamente a esos fines, sea cual sea su naturaleza y
quién los explote. -/
def estaExento (s : Sujeto) (aprovechamientoInherenteAServiciosDeComunicaciones laExplotaDirectamente
    interesaInmediatamenteSeguridadCiudadanaODefensaNacional : Bool) : Bool :=
  match s with
  | .particular => false
  | .estado | .comunidadAutonoma | .entidadLocal =>
      (aprovechamientoInherenteAServiciosDeComunicaciones && laExplotaDirectamente) ||
        interesaInmediatamenteSeguridadCiudadanaODefensaNacional

example : estaExento .estado true true false = true := by decide
example : estaExento .particular true true false = false := by decide
example : estaExento .estado false false false = false := by decide
-- Inherente a un servicio de comunicaciones, pero explotado por un tercero: no hay exención.
example : estaExento .estado true false false = false := by decide
-- El segundo título no exige que el aprovechamiento sea inherente ni que se explote directamente.
example : estaExento .entidadLocal false false true = true := by decide

/-- [TRLRHL 21.2] La exención del art. 21.2 es subjetiva: no alcanza a los particulares. -/
theorem la_exencion_del_21_2_no_alcanza_a_los_particulares
    (a b c : Bool) : estaExento .particular a b c = false := by
  simp [estaExento]

/-- [TRLRHL 21.2] Un aprovechamiento inherente a un servicio de comunicaciones que no explota la
Administración no queda exento por el primer título, aunque el sujeto sea el Estado. -/
theorem quien_no_explota_directamente_no_esta_exento :
    estaExento .estado true false false = false := rfl

/-- [TRLRHL 22] Las tasas por la prestación de servicios no excluyen la exacción de contribuciones
especiales por el establecimiento o ampliación de aquéllos: las dos figuras son compatibles. -/
def compatibleConContribucionesEspeciales : Bool := true

theorem la_tasa_es_compatible_con_la_contribucion_especial :
    compatibleConContribucionesEspeciales = true := rfl

/-- [TRLRHL 23.1.a)] [TRLRHL 23.1.b)] Son sujetos pasivos de las tasas, en concepto de contribuyentes,
quienes disfrutan, utilizan o aprovechan especialmente el dominio público local en beneficio particular
conforme al art. 20.3 y quienes solicitan o resultan beneficiados o afectados por los servicios o
actividades locales conforme al art. 20.4. -/
def esContribuyenteDeLaTasa (disfrutaElDominioPublicoEnBeneficioParticular
    solicitaOResultaBeneficiado : Bool) : Bool :=
  disfrutaElDominioPublicoEnBeneficioParticular || solicitaOResultaBeneficiado

example : esContribuyenteDeLaTasa true false = true := by decide
example : esContribuyenteDeLaTasa false true = true := by decide
example : esContribuyenteDeLaTasa false false = false := by decide

/-- [TRLRHL 23.1.a)] [TRLRHL 23.1.b)] Sin disfrute del dominio público ni solicitud o beneficio del
servicio no hay contribuyente. -/
theorem sin_disfrute_ni_beneficio_no_hay_contribuyente :
    esContribuyenteDeLaTasa false false = false := rfl

/-- [TRLRHL 23.2.a)] a [TRLRHL 23.2.d)] Sustitutos del contribuyente según la modalidad de la tasa. -/
inductive ModalidadDeTasa where
  /-- Tasas por servicios o actividades que beneficien o afecten a ocupantes de viviendas o locales
  ([TRLRHL 23.2.a)]). -/
  | sobreViviendasYLocales
  /-- Tasas por el otorgamiento de licencias urbanísticas ([TRLRHL 23.2.b)]). -/
  | porLicenciasUrbanisticas
  /-- Tasas por prevención y extinción de incendios, ruinas, derribos y salvamentos
  ([TRLRHL 23.2.c)]). -/
  | porProteccionDePersonasYBienes
  /-- Tasas por entradas de vehículos a través de las aceras ([TRLRHL 23.2.d)]). -/
  | porEntradasDeVehiculos
  /-- Cualquier otra tasa. -/
  | otra
  deriving Repr, DecidableEq

/-- [TRLRHL 23.2] Sujeto que tiene la condición de sustituto del contribuyente. -/
inductive Sustituto where
  /-- Los propietarios de los inmuebles, que pueden repercutir las cuotas ([TRLRHL 23.2.a)]). -/
  | propietarioDelInmueble
  /-- Los constructores y contratistas de obras ([TRLRHL 23.2.b)]). -/
  | constructorOContratista
  /-- Las entidades o sociedades aseguradoras del riesgo ([TRLRHL 23.2.c)]). -/
  | aseguradoraDelRiesgo
  /-- Los propietarios de las fincas y locales a que dan acceso las entradas de vehículos
  ([TRLRHL 23.2.d)]). -/
  | propietarioDeLaFincaOLocal
  /-- No hay sustituto. -/
  | ninguno
  deriving Repr, DecidableEq

/-- [TRLRHL 23.2.a)] a [TRLRHL 23.2.d)] Sustituto del contribuyente en cada modalidad de tasa. -/
def sustitutoDelContribuyente : ModalidadDeTasa → Sustituto
  | .sobreViviendasYLocales => .propietarioDelInmueble
  | .porLicenciasUrbanisticas => .constructorOContratista
  | .porProteccionDePersonasYBienes => .aseguradoraDelRiesgo
  | .porEntradasDeVehiculos => .propietarioDeLaFincaOLocal
  | .otra => .ninguno

example : sustitutoDelContribuyente .porLicenciasUrbanisticas = .constructorOContratista := rfl
example : sustitutoDelContribuyente .otra = .ninguno := rfl

/-- [TRLRHL 23.2.c)] En las tasas de prevención y extinción de incendios el sustituto es la
aseguradora del riesgo, no el propietario. -/
theorem el_sustituto_de_incendios_es_la_aseguradora :
    sustitutoDelContribuyente .porProteccionDePersonasYBienes ≠ .propietarioDelInmueble := by
  decide

/-- [TRLRHL 24.1.a)] [TRLRHL 24.1.b)] [TRLRHL 24.1.c)] [TRLRHL 24.2] Reglas de cuantificación de la
tasa. -/
inductive ReglaDeCuantificacion where
  /-- Valor que tendría en el mercado la utilidad derivada del aprovechamiento
  ([TRLRHL 24.1.a)]). -/
  | valorDeMercado
  /-- Valor económico de la proposición en la licitación pública ([TRLRHL 24.1.b)]). -/
  | licitacionPublica
  /-- El 1,5 por ciento de los ingresos brutos de facturación de las empresas de suministros
  ([TRLRHL 24.1.c)]). -/
  | suministrosBasicos
  /-- El coste real o previsible del servicio o actividad ([TRLRHL 24.2]). -/
  | servicioPublico
  deriving Repr, DecidableEq

/-- [TRLRHL 24.2] El tope del coste sólo rige para las tasas por la prestación de un servicio o por
la realización de una actividad, no para las del dominio público. -/
def ReglaDeCuantificacion.aplicaElTopeDeCoste : ReglaDeCuantificacion → Bool
  | .valorDeMercado => false
  | .licitacionPublica => false
  | .suministrosBasicos => false
  | .servicioPublico => true

example : ReglaDeCuantificacion.servicioPublico.aplicaElTopeDeCoste = true := by decide
example : ReglaDeCuantificacion.suministrosBasicos.aplicaElTopeDeCoste = false := by decide

/-- [TRLRHL 24.1.c)] Porcentaje legal de la tasa de las empresas de suministros: 1,5 por ciento. -/
def porcentajeDeLaTasaDeSuministros : PuntosBasicos := 150

/-- [TRLRHL 24.1.c)] Importe de la tasa: el 1,5 por ciento de los ingresos brutos procedentes de la
facturación obtenidos anualmente en cada término municipal. -/
def tasaDeSuministros (ingresosBrutos : Centimos) : Centimos :=
  aplicarPuntosBasicos ingresosBrutos porcentajeDeLaTasaDeSuministros

example : tasaDeSuministros (euros 100000) = euros 1500 := by decide
example : tasaDeSuministros (euros 10000) = euros 150 := by decide
example : tasaDeSuministros 0 = 0 := by decide

/-- [TRLRHL 24.1.c)] El 1,5 por ciento crece con los ingresos brutos. -/
theorem la_tasa_de_suministros_es_monotona {i j : Centimos} (h : i ≤ j) :
    tasaDeSuministros i ≤ tasaDeSuministros j := by
  unfold tasaDeSuministros porcentajeDeLaTasaDeSuministros aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 150 h)

/-- [TRLRHL 24.1.c)] El importe legal de la tasa del régimen especial es exactamente el 1,5 por ciento
de los ingresos brutos. -/
def esImporteLegalDeLaTasaDeSuministros (ingresosBrutos importe : Centimos) : Prop :=
  importe = tasaDeSuministros ingresosBrutos

/-- [TRLRHL 24.1.c)] El régimen especial no admite rebajas: un importe por debajo del 1,5 por ciento no
es el importe legal, que se fija «en todo caso y sin excepción alguna». -/
theorem no_cabe_un_importe_menor_al_1_5 (i importe : Centimos)
    (h : importe < tasaDeSuministros i) : ¬ esImporteLegalDeLaTasaDeSuministros i importe := by
  intro hlegal
  exact (Nat.ne_of_lt h) hlegal

/-- [TRLRHL 24.1.c)] El importe del régimen especial no cede ante el coste del aprovechamiento: no se
recorta al coste como las tasas por servicios del art. 24.2. -/
theorem el_1_5_por_ciento_no_se_recorta_al_coste (i coste : Centimos)
    (h : coste < tasaDeSuministros i) :
    tasaDeSuministros i ≠ minCentimos (tasaDeSuministros i) coste := by
  intro heq
  have hle : minCentimos (tasaDeSuministros i) coste ≤ coste := minCentimos_le_der _ _
  rw [← heq] at hle
  exact Nat.not_le_of_gt h hle

/-- [TRLRHL 24.1.c)] Partidas que no se incluyen entre los ingresos brutos procedentes de la
facturación: los impuestos indirectos que gravan los servicios prestados, las cantidades cobradas por
cuenta de terceros que no constituyan ingreso propio, las percibidas por suministros destinados a
instalaciones inscritas en el registro de producción de energía eléctrica como materia prima y, para
las empresas que emplean redes ajenas, las cantidades satisfechas a otras empresas por acceso o
interconexión. -/
inductive PartidaExcluidaDeLosIngresosBrutos where
  /-- Los impuestos indirectos que gravan los servicios prestados ([TRLRHL 24.1.c)]). -/
  | impuestosIndirectos
  /-- Las cantidades cobradas por cuenta de terceros que no son ingreso propio
  ([TRLRHL 24.1.c)]). -/
  | cantidadesPorCuentaDeTerceros
  /-- Las cantidades de suministros destinados a instalaciones de producción de energía eléctrica como
  materia prima ([TRLRHL 24.1.c)]). -/
  | suministrosComoMateriaPrima
  /-- Las cantidades satisfechas a otras empresas por acceso o interconexión a sus redes
  ([TRLRHL 24.1.c)]). -/
  | accesoARedesAjenas
  deriving Repr, DecidableEq

/-- [TRLRHL 24.1.c)] Partida excluida de los ingresos brutos, con su importe. -/
structure PartidaExcluida where
  /-- Naturaleza de la partida excluida ([TRLRHL 24.1.c)]). -/
  naturaleza : PartidaExcluidaDeLosIngresosBrutos := .impuestosIndirectos
  /-- Importe excluido, en céntimos. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 24.1.c)] Ingresos brutos computables: la facturación del término municipal menos las
partidas excluidas. -/
def ingresosBrutosComputables (facturacion : Centimos) (excluidas : List PartidaExcluida) : Centimos :=
  restarTruncado facturacion (sumaCentimos (excluidas.map PartidaExcluida.importe))

example : ingresosBrutosComputables (euros 1000)
    [{ naturaleza := .impuestosIndirectos, importe := euros 210 }] = euros 790 := by
  decide
example : ingresosBrutosComputables (euros 1000) [] = euros 1000 := by decide

/-- [TRLRHL 24.1.c)] Las partidas excluidas rebajan los ingresos brutos y, con ellos, la tasa: cuanto
mayor es lo excluido, no mayor es el importe que se gira por la misma facturación. -/
theorem las_exclusiones_rebajan_la_tasa (facturacion excluidaMenor excluidaMayor : Centimos)
    (h : excluidaMenor ≤ excluidaMayor) :
    tasaDeSuministros (ingresosBrutosComputables facturacion
        [{ naturaleza := .accesoARedesAjenas, importe := excluidaMayor }]) ≤
      tasaDeSuministros (ingresosBrutosComputables facturacion
        [{ naturaleza := .accesoARedesAjenas, importe := excluidaMenor }]) := by
  apply la_tasa_de_suministros_es_monotona
  simp only [ingresosBrutosComputables, List.map_cons, List.map_nil, sumaCentimos,
    List.foldl_cons, List.foldl_nil, restarTruncado]
  simpa using Nat.sub_le_sub_left h facturacion

example :
    tasaDeSuministros (ingresosBrutosComputables (euros 1000)
        [{ naturaleza := .impuestosIndirectos, importe := euros 210 }]) <
      tasaDeSuministros (euros 1000) := by
  decide

/-- [TRLRHL 24.1.c)] Las empresas titulares de las redes computan entre sus ingresos brutos las
cantidades percibidas por acceso o interconexión: la exclusión de quien usa redes ajenas tiene su
contrapartida en el titular. -/
def computaElAccesoEnSusIngresos (esTitularDeLasRedes : Bool) : Bool :=
  esTitularDeLasRedes

theorem el_titular_de_las_redes_computa_el_acceso :
    computaElAccesoEnSusIngresos true = true ∧ computaElAccesoEnSusIngresos false = false := by
  decide

/-- [TRLRHL 24.1.c)] El importe del régimen especial no puede repercutirse a las personas usuarias de
los servicios de suministro. -/
def admiteRepercusionALasPersonasUsuarias : Bool := false

/-- [TRLRHL 24.1.c)] La tasa del régimen especial es compatible con las demás tasas por servicios o
actividades de competencia local, pero excluye las otras tasas por el mismo aprovechamiento del suelo,
subsuelo o vuelo. -/
def excluyeOtrasTasasPorElMismoAprovechamiento : Bool := true

theorem la_tasa_de_suministros_no_se_repercute :
    admiteRepercusionALasPersonasUsuarias = false := rfl

theorem el_regimen_especial_excluye_las_otras_tasas_del_mismo_aprovechamiento :
    excluyeOtrasTasasPorElMismoAprovechamiento = true := rfl

/-- [TRLRHL 24.2] Las tasas por la prestación de un servicio no pueden exceder, en su conjunto, del
coste real o previsible del servicio o actividad.

Simplificación: el precepto admite como tope, en su defecto, el valor de la prestación recibida; el
modelo compara con el coste real o previsible.
Caso: un servicio con 100 euros de coste y 40 de valor de la prestación recibida admite tasas de hasta
100 euros por el coste, no de hasta 40 por el valor.
Fuente: art. 24.2 TRLRHL, que pone el coste «o, en su defecto, del valor de la prestación recibida». -/
def RespetanElTopeDeCoste (importes : List Centimos) (coste : Centimos) : Prop :=
  sumaCentimos importes ≤ coste

instance (importes : List Centimos) (coste : Centimos) :
    Decidable (RespetanElTopeDeCoste importes coste) :=
  inferInstanceAs (Decidable (sumaCentimos importes ≤ coste))

/-- El acumulado de una lista de importes nunca es menor que su punto de partida. -/
theorem acumulador_le_sumaCentimos (importes : List Centimos) (a : Centimos) :
    a ≤ importes.foldl (· + ·) a := by
  induction importes generalizing a with
  | nil => exact Nat.le_refl a
  | cons y ys ih =>
      simp only [List.foldl_cons]
      exact Nat.le_trans (Nat.le_add_right a y) (ih (a + y))

/-- Cada importe de una lista es menor o igual que su suma, cualquiera que sea el acumulador de
partida. -/
theorem miembro_le_foldl (importes : List Centimos) (a x : Centimos) (h : x ∈ importes) :
    x ≤ importes.foldl (· + ·) a := by
  induction importes generalizing a with
  | nil => cases h
  | cons y ys ih =>
      simp only [List.foldl_cons]
      rcases List.mem_cons.mp h with hxy | hmem
      · rw [hxy]
        exact Nat.le_trans (Nat.le_add_left y a) (acumulador_le_sumaCentimos ys (a + y))
      · exact ih (a + y) hmem

/-- Cada importe de una lista es menor o igual que su suma. -/
theorem miembro_le_sumaCentimos (importes : List Centimos) (x : Centimos)
    (h : x ∈ importes) : x ≤ sumaCentimos importes :=
  miembro_le_foldl importes 0 x h

example : RespetanElTopeDeCoste [euros 60, euros 40] (euros 100) := by decide
example : ¬ RespetanElTopeDeCoste [euros 60, euros 41] (euros 100) := by decide
example : RespetanElTopeDeCoste [] (euros 0) := by decide

/-- [TRLRHL 24.2] Si el conjunto de las tasas respeta el coste, ninguna de ellas lo supera. -/
theorem cada_tasa_respeta_el_coste (importes : List Centimos) (coste : Centimos)
    (h : RespetanElTopeDeCoste importes coste) {x : Centimos} (hm : x ∈ importes) : x ≤ coste :=
  Nat.le_trans (miembro_le_sumaCentimos importes x hm) h

/-- [TRLRHL 24.2] Basta que una sola tasa supere el coste para romper el tope del conjunto. -/
theorem una_tasa_por_encima_rompe_el_tope (importes : List Centimos) (coste x : Centimos)
    (hx : coste < x) (hm : x ∈ importes) : ¬ RespetanElTopeDeCoste importes coste := by
  intro h
  exact Nat.not_le_of_gt hx (cada_tasa_respeta_el_coste importes coste h hm)

/-- [TRLRHL 24.3] Formas que puede adoptar la cuota tributaria según la ordenanza. -/
inductive FormaDeCuota where
  /-- La cantidad resultante de aplicar una tarifa ([TRLRHL 24.3.a)]). -/
  | tarifa
  /-- Una cantidad fija señalada al efecto ([TRLRHL 24.3.b)]). -/
  | cantidadFija
  /-- La aplicación conjunta de ambos procedimientos ([TRLRHL 24.3.c)]). -/
  | tarifaYCantidadFija
  deriving Repr, DecidableEq

/-- [TRLRHL 24.3] Las tres formas son admisibles. -/
def formasDeCuota : List FormaDeCuota := [.tarifa, .cantidadFija, .tarifaYCantidadFija]

theorem la_cuota_puede_combinar_tarifa_y_cantidad_fija :
    FormaDeCuota.tarifaYCantidadFija ∈ formasDeCuota := by
  decide

/-- [TRLRHL 24.4] Para determinar la cuantía de las tasas pueden tenerse en cuenta criterios
genéricos de capacidad económica de los sujetos obligados. -/
def admiteCapacidadEconomica : Bool := true

theorem la_capacidad_economica_es_criterio_potestativo : admiteCapacidadEconomica = true := rfl

/-- [TRLRHL 24.5] Destrucción o deterioro del dominio público local con ocasión del aprovechamiento:
el beneficiario está obligado, además de a la tasa, al reintegro del coste total de la reconstrucción
o reparación y al depósito previo de su importe; las indemnizaciones y reintegros no son
condonables. -/
structure DanioEnElDominioPublico where
  /-- El aprovechamiento destruye o deteriora el dominio público ([TRLRHL 24.5]). -/
  hayDestruccionODeterioro : Bool := false
  /-- Los daños son irreparables ([TRLRHL 24.5]). -/
  daniosIrreparables : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 24.5] Se exige reintegro del coste de reconstrucción o reparación cuando hay destrucción
o deterioro; si los daños son irreparables, la entidad se indemniza en cuantía igual al valor de los
bienes destruidos o al importe del deterioro. -/
def DanioEnElDominioPublico.exigeReintegro (d : DanioEnElDominioPublico) : Bool :=
  d.hayDestruccionODeterioro

/-- [TRLRHL 24.5] Si los daños son irreparables, la entidad se indemniza en cuantía igual al valor de los
bienes destruidos o al importe del deterioro. -/
def DanioEnElDominioPublico.exigeIndemnizacion (d : DanioEnElDominioPublico) : Bool :=
  d.daniosIrreparables

example : ({ daniosIrreparables := true } : DanioEnElDominioPublico).exigeIndemnizacion = true := by
  decide

/-- [TRLRHL 24.5] El daño irreparable se indemniza; el reparable se repara o se reintegra su coste. -/
theorem el_danio_irreparable_se_indemniza (d : DanioEnElDominioPublico)
    (h : d.daniosIrreparables = true) : d.exigeIndemnizacion = true := by
  simpa [DanioEnElDominioPublico.exigeIndemnizacion] using h

/-- [TRLRHL 24.5] Las entidades locales no pueden condonar total ni parcialmente las indemnizaciones
y reintegros. -/
def admiteCondonacion : Bool := false

example : DanioEnElDominioPublico.exigeReintegro {} = false := by decide
example : DanioEnElDominioPublico.exigeReintegro { hayDestruccionODeterioro := true } = true := by
  decide

/-- [TRLRHL 24.5] El reintegro y la indemnización no son condonables, ni total ni parcialmente. -/
theorem el_reintegro_no_es_condonable : admiteCondonacion = false := rfl

theorem la_destruccion_del_dominio_publico_obliga_al_reintegro :
    ({ hayDestruccionODeterioro := true } : DanioEnElDominioPublico).exigeReintegro = true := rfl

/-- [TRLRHL 24.6] Bonificación potestativa de la tasa de recogida de residuos sólidos urbanos para
empresas de distribución alimentaria y de restauración con sistemas verificados de reducción del
desperdicio alimentario. -/
structure BonificacionDeResiduos where
  /-- Porcentaje de la cuota íntegra, en puntos básicos (95 % = 9500). -/
  puntosBasicos : PuntosBasicos := 0
  /-- Es una empresa de distribución alimentaria o de restauración ([TRLRHL 24.6]). -/
  esEmpresaDeDistribucionAlimentariaORestauracion : Bool := false
  /-- El sistema de gestión ha sido verificado previamente por la entidad local
  ([TRLRHL 24.6]). -/
  sistemaVerificadoPorLaEntidad : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 24.6] La bonificación cabe hasta el 95 por ciento de la cuota íntegra. -/
def BonificacionDeResiduos.cabeEnElLimite (b : BonificacionDeResiduos) : Prop :=
  b.puntosBasicos ≤ 9500

instance (b : BonificacionDeResiduos) : Decidable b.cabeEnElLimite :=
  inferInstanceAs (Decidable (b.puntosBasicos ≤ 9500))

/-- [TRLRHL 24.6] La bonificación procede si el sujeto es empresa del sector y el sistema está
verificado, dentro del límite del 95 por ciento. -/
def BonificacionDeResiduos.procede (b : BonificacionDeResiduos) : Bool :=
  b.esEmpresaDeDistribucionAlimentariaORestauracion && b.sistemaVerificadoPorLaEntidad &&
    decide b.cabeEnElLimite

example :
    ({ puntosBasicos := 9500, esEmpresaDeDistribucionAlimentariaORestauracion := true,
        sistemaVerificadoPorLaEntidad := true } : BonificacionDeResiduos).procede = true := by
  decide
example :
    ({ puntosBasicos := 9600, esEmpresaDeDistribucionAlimentariaORestauracion := true,
        sistemaVerificadoPorLaEntidad := true } : BonificacionDeResiduos).procede = false := by
  decide
example :
    ({ puntosBasicos := 5000, esEmpresaDeDistribucionAlimentariaORestauracion := true,
        sistemaVerificadoPorLaEntidad := false } : BonificacionDeResiduos).procede = false := by
  decide

/-- [TRLRHL 24.6] Una bonificación superior al 95 por ciento no cabe. -/
theorem la_bonificacion_de_residuos_no_pasa_del_95 (b : BonificacionDeResiduos)
    (h : 9500 < b.puntosBasicos) : ¬ b.cabeEnElLimite :=
  Nat.not_le_of_gt h

/-- [TRLRHL 24.6] Sin verificación previa de la entidad no hay bonificación. -/
theorem sin_verificacion_no_hay_bonificacion (b : BonificacionDeResiduos)
    (h : b.sistemaVerificadoPorLaEntidad = false) : b.procede = false := by
  simp [BonificacionDeResiduos.procede, h]

/-- [TRLRHL 25] Informe técnico-económico previo a los acuerdos de establecimiento de tasas por el
dominio público o para financiar nuevos servicios. -/
inductive ContenidoDelInforme where
  /-- El valor de mercado de la utilidad del aprovechamiento ([TRLRHL 25]). -/
  | valorDeMercado
  /-- La previsible cobertura del coste del servicio ([TRLRHL 25]). -/
  | coberturaDelCoste
  deriving Repr, DecidableEq

/-- [TRLRHL 25] El acuerdo de establecimiento exige informe técnico-económico; su contenido es el
valor de mercado en las tasas por el dominio público y la cobertura del coste en las que financian
nuevos servicios. -/
def contenidoDelInforme (esTasaPorElDominioPublico : Bool) : ContenidoDelInforme :=
  if esTasaPorElDominioPublico then .valorDeMercado else .coberturaDelCoste

example : contenidoDelInforme true = .valorDeMercado := by
  simp [contenidoDelInforme]

example : contenidoDelInforme false = .coberturaDelCoste := by
  simp [contenidoDelInforme]

/-- [TRLRHL 25] La tasa por el dominio público se aprueba a la vista del valor de mercado; la que
financia nuevos servicios, a la vista de la cobertura del coste: los dos contenidos no son
intercambiables. -/
theorem el_informe_de_mercado_no_es_el_de_coste :
    contenidoDelInforme true ≠ contenidoDelInforme false := by
  simp [contenidoDelInforme]

/-- [TRLRHL 26.1.a)] [TRLRHL 26.1.b)] [TRLRHL 26.2] Momento del devengo de las tasas. -/
inductive MomentoDelDevengo where
  /-- Cuando se inicia el uso privativo, el aprovechamiento especial, la prestación del servicio o la
  realización de la actividad ([TRLRHL 26.1.a)]). -/
  | inicioDelUsoOLaPrestacion
  /-- Cuando se presenta la solicitud que inicia la actuación o el expediente ([TRLRHL 26.1.b)]). -/
  | presentacionDeLaSolicitud
  /-- El 1 de enero de cada año, en las tasas de devengo periódico ([TRLRHL 26.2]). -/
  | primeroDeEnero
  deriving Repr, DecidableEq

/-- [TRLRHL 26.1.a)] [TRLRHL 26.1.b)] La ordenanza elige el momento del devengo; en ambos casos puede
exigirse el depósito previo del importe total o parcial. -/
def admiteDepositoPrevio : Bool := true

/-- [TRLRHL 26.2] En las tasas de devengo periódico el período impositivo comprende el año natural,
salvo inicio o cese, en que se ajusta a esa circunstancia con el consiguiente prorrateo. -/
def hayProrrateo (hayInicioOCese : Bool) : Bool :=
  hayInicioOCese

theorem el_inicio_o_cese_obliga_a_prorratear :
    hayProrrateo true = true := rfl

/-- [TRLRHL 26.3] Si por causas no imputables al sujeto pasivo no se presta el servicio, la actividad
o el derecho de utilización, procede la devolución del importe. -/
def procedeDevolucion (causasNoImputablesAlSujetoPasivo : Bool) : Bool :=
  causasNoImputablesAlSujetoPasivo

example : procedeDevolucion true = true := by decide
example : procedeDevolucion false = false := by decide

/-- [TRLRHL 26.3] Sin causa no imputable al sujeto pasivo no hay devolución. -/
theorem sin_causa_no_imputable_no_hay_devolucion :
    procedeDevolucion false = false := rfl

/-- [TRLRHL 27.1] Las entidades locales pueden exigir las tasas en régimen de autoliquidación. -/
def admiteAutoliquidacion : Bool := true

theorem la_tasa_admite_autoliquidacion : admiteAutoliquidacion = true := rfl

/-- [TRLRHL 27.2] Convenios de colaboración con entidades, instituciones y organizaciones
representativas de los sujetos pasivos para simplificar el cumplimiento de las obligaciones formales
y materiales o los procedimientos de liquidación o recaudación. -/
def admiteConveniosDeColaboracion : Bool := true

theorem los_convenios_de_colaboracion_estan_previstos : admiteConveniosDeColaboracion = true := rfl

/-! ## Arts. 28 a 37. Contribuciones especiales -/

/-- [TRLRHL 29.1.a)] [TRLRHL 29.1.b)] [TRLRHL 29.1.c)] Obra o servicio público local a efectos de la
contribución especial. -/
structure ObraOServicioLocal where
  /-- La realiza la entidad local en el ámbito de sus competencias para cumplir los fines que le están
  atribuidos ([TRLRHL 29.1.a)]). -/
  realizadaPorLaEntidadEnSusCompetencias : Bool := false
  /-- Se ejecuta a título de dueño de sus bienes patrimoniales ([TRLRHL 29.1.a)]). -/
  aTituloDeDuenoDeBienesPatrimoniales : Bool := false
  /-- Ha sido atribuida o delegada por otra entidad pública o su titularidad se ha asumido por ley
  ([TRLRHL 29.1.b)]). -/
  atribuidaODelegadaPorOtraEntidadPublica : Bool := false
  /-- La realizan otras entidades públicas o los concesionarios con aportaciones económicas de la
  entidad local ([TRLRHL 29.1.c)]). -/
  conAportacionesDeLaEntidadLocal : Bool := false
  /-- La ejecuta un organismo autónomo o una sociedad de capital íntegramente local, un concesionario
  con aportaciones o una asociación de contribuyentes ([TRLRHL 29.2]). -/
  ejecutadaPorMedioPropioOConcesionario : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 29.1.a)] a [TRLRHL 29.1.c)] La obra o servicio es local si la entidad la realiza en sus
competencias, si le viene atribuida o delegada, o si se hace con sus aportaciones económicas; queda
fuera la que se ejecuta a título de dueño de bienes patrimoniales. -/
def ObraOServicioLocal.esLocal (o : ObraOServicioLocal) : Bool :=
  !o.aTituloDeDuenoDeBienesPatrimoniales &&
    (o.realizadaPorLaEntidadEnSusCompetencias || o.atribuidaODelegadaPorOtraEntidadPublica ||
      o.conAportacionesDeLaEntidadLocal)

/-- [TRLRHL 29.2] Las obras del art. 29.1.a) no pierden la consideración de locales por ejecutarlas un
organismo autónomo, una sociedad de capital íntegramente local, un concesionario con aportaciones o
una asociación de contribuyentes. -/
def ObraOServicioLocal.conservaElCaracterLocal (o : ObraOServicioLocal) : Bool :=
  o.esLocal

example : ObraOServicioLocal.esLocal { realizadaPorLaEntidadEnSusCompetencias := true } = true := by
  decide
example : ObraOServicioLocal.esLocal
    { realizadaPorLaEntidadEnSusCompetencias := true,
      aTituloDeDuenoDeBienesPatrimoniales := true } = false := by decide
example : ObraOServicioLocal.esLocal { conAportacionesDeLaEntidadLocal := true } = true := by decide

/-- [TRLRHL 29.1.a)] La obra ejecutada a título de dueño de bienes patrimoniales no es obra local y
no puede costearse con contribuciones especiales. -/
theorem la_obra_patrimonial_no_es_local (o : ObraOServicioLocal)
    (h : o.aTituloDeDuenoDeBienesPatrimoniales = true) : o.esLocal = false := by
  simp [ObraOServicioLocal.esLocal, h]

/-- [TRLRHL 29.2] El medio propio o concesionario no altera el carácter local de la obra. -/
theorem el_medio_propio_conserva_el_caracter_local (o : ObraOServicioLocal)
    (h : o.esLocal = true) : o.conservaElCaracterLocal = true := by
  simpa [ObraOServicioLocal.conservaElCaracterLocal] using h

/-- [TRLRHL 29.3] Las cantidades recaudadas por contribuciones especiales sólo pueden destinarse a
sufragar los gastos de la obra o del servicio por cuya razón se exigieron: es un destino afectado. -/
def admiteDestinoDistintoDeLaObra (seAplicaALaObraQueLaMotivo : Bool) : Bool :=
  !seAplicaALaObraQueLaMotivo

theorem las_contribuciones_van_a_su_obra : admiteDestinoDistintoDeLaObra true = false := rfl

/-- [TRLRHL 28] Hecho imponible de las contribuciones especiales: la obtención por el sujeto pasivo de
un beneficio o de un aumento de valor de sus bienes como consecuencia de la realización de obras
públicas o del establecimiento o ampliación de servicios públicos de carácter local. -/
def hayHechoImponible (beneficioOAumentoDeValor : Bool) (obraOServicioLocal : Bool) : Bool :=
  beneficioOAumentoDeValor && obraOServicioLocal

example : hayHechoImponible true true = true := by decide
example : hayHechoImponible true false = false := by decide
example : hayHechoImponible false true = false := by decide

/-- [TRLRHL 28] Sin beneficio o aumento de valor no hay contribución especial: los dos elementos del
hecho imponible son necesarios. -/
theorem sin_beneficio_no_hay_contribucion (b l : Bool) (h : hayHechoImponible b l = true) :
    b = true := by
  cases b <;> cases l <;> simp_all [hayHechoImponible]

/-- [TRLRHL 28] Sin obra o servicio local tampoco, aunque haya beneficio. -/
theorem sin_obra_local_no_hay_contribucion (b l : Bool) (h : hayHechoImponible b l = true) :
    l = true := by
  cases b <;> cases l <;> simp_all [hayHechoImponible]

/-- [TRLRHL 30.1] Son sujetos pasivos de las contribuciones especiales las personas físicas y jurídicas
y las entidades del art. 35.4 de la Ley 58/2003 especialmente beneficiadas por la realización de las
obras o por el establecimiento o ampliación de los servicios locales. -/
def esSujetoPasivoDeLaContribucion (esPersonaOEntidadDel354 especialmenteBeneficiada : Bool) : Bool :=
  esPersonaOEntidadDel354 && especialmenteBeneficiada

example : esSujetoPasivoDeLaContribucion true true = true := by decide
example : esSujetoPasivoDeLaContribucion true false = false := by decide
example : esSujetoPasivoDeLaContribucion false true = false := by decide

/-- [TRLRHL 30.1] El beneficio especial es lo que hace sujeto pasivo: sin él no hay obligación de
contribuir, aunque se sea propietario o titular. -/
theorem sin_beneficio_especial_no_hay_sujeto_pasivo :
    esSujetoPasivoDeLaContribucion true false = false := rfl

/-- [TRLRHL 30.2.a)] a [TRLRHL 30.2.d)] Personas especialmente beneficiadas por la obra o el servicio. -/
inductive BeneficiarioEspecial where
  /-- Los propietarios de los bienes inmuebles afectados ([TRLRHL 30.2.a)]). -/
  | propietarioDeInmueble
  /-- Los titulares de las explotaciones empresariales ([TRLRHL 30.2.b)]). -/
  | titularDeExplotacionEmpresarial
  /-- Las compañías de seguros que desarrollen su actividad en el ramo en el término municipal
  ([TRLRHL 30.2.c)]). -/
  | companiaDeSeguros
  /-- Las empresas suministradoras que deban utilizar las galerías subterráneas ([TRLRHL 30.2.d)]). -/
  | empresaSuministradoraDeGalerias
  deriving Repr, DecidableEq

/-- [TRLRHL 30.2.a)] a [TRLRHL 30.2.d)] Tipo de contribución especial, según la obra o el servicio. -/
inductive TipoDeContribucion where
  /-- Obras o servicios que afecten a bienes inmuebles ([TRLRHL 30.2.a)]). -/
  | porBienesInmuebles
  /-- Obras o servicios a consecuencia de explotaciones empresariales ([TRLRHL 30.2.b)]). -/
  | porExplotacionesEmpresariales
  /-- Establecimiento o ampliación del servicio de extinción de incendios ([TRLRHL 30.2.c)]). -/
  | porExtincionDeIncendios
  /-- Construcción de galerías subterráneas ([TRLRHL 30.2.d)]). -/
  | porGaleriasSubterraneas
  deriving Repr, DecidableEq

/-- [TRLRHL 30.2] Personas especialmente beneficiadas en cada tipo de contribución. -/
def beneficiariosEspeciales : TipoDeContribucion → List BeneficiarioEspecial
  | .porBienesInmuebles => [.propietarioDeInmueble]
  | .porExplotacionesEmpresariales => [.titularDeExplotacionEmpresarial]
  | .porExtincionDeIncendios => [.propietarioDeInmueble, .companiaDeSeguros]
  | .porGaleriasSubterraneas => [.empresaSuministradoraDeGalerias]

theorem en_incendios_tambien_responden_las_aseguradoras :
    BeneficiarioEspecial.companiaDeSeguros ∈ beneficiariosEspeciales .porExtincionDeIncendios := by
  decide

/-- [TRLRHL 30.2.c)] En la contribución por extinción de incendios son beneficiarios especiales, además
de los propietarios, las compañías de seguros que operen en el término municipal. -/
theorem el_propietario_y_la_aseguradora_son_beneficiarios_en_incendios :
    BeneficiarioEspecial.propietarioDeInmueble ∈ beneficiariosEspeciales .porExtincionDeIncendios ∧
      BeneficiarioEspecial.companiaDeSeguros ∈
        beneficiariosEspeciales .porExtincionDeIncendios := by
  decide

/-- [TRLRHL 31.1] Porcentaje máximo de la base imponible sobre el coste soportado: 90 por ciento. -/
def porcentajeMaximoDeLaBase : PuntosBasicos := 9000

/-- [TRLRHL 31.1] Base imponible máxima: el 90 por ciento del coste que la entidad local soporte por la
obra o el servicio. -/
def baseMaxima (costeSoportado : Centimos) : Centimos :=
  aplicarPuntosBasicos costeSoportado porcentajeMaximoDeLaBase

/-- [TRLRHL 31.2.a)] a [TRLRHL 31.2.e)] Conceptos que integran el coste de la obra o servicio. -/
inductive ConceptoDelCoste where
  /-- El coste real de los trabajos periciales, de redacción de proyectos y de dirección de obras,
  planes y programas técnicos ([TRLRHL 31.2.a)]). -/
  | trabajosPericialesYProyectos
  /-- El importe de las obras a realizar o de los trabajos de establecimiento o ampliación
  ([TRLRHL 31.2.b)]). -/
  | importeDeLasObras
  /-- El valor de los terrenos que hayan de ocupar permanentemente, salvo los de uso público o cedidos
  gratuita y obligatoriamente ([TRLRHL 31.2.c)]). -/
  | valorDeLosTerrenos
  /-- Las indemnizaciones por derribo de construcciones, destrucción de plantaciones y a los
  arrendatarios ([TRLRHL 31.2.d)]). -/
  | indemnizacionesPorDerribos
  /-- El interés del capital invertido cuando la entidad haya de apelar al crédito
  ([TRLRHL 31.2.e)]). -/
  | interesDelCapitalInvertido
  deriving Repr, DecidableEq

/-- [TRLRHL 31.2] Los cinco conceptos integran el coste. -/
def conceptosDelCoste : List ConceptoDelCoste :=
  [.trabajosPericialesYProyectos, .importeDeLasObras, .valorDeLosTerrenos,
    .indemnizacionesPorDerribos, .interesDelCapitalInvertido]

/-- [TRLRHL 31.5] Coste soportado por la entidad: el coste total menos las subvenciones o auxilios
obtenidos del Estado o de cualquier otra persona o entidad pública o privada. -/
def costeSoportado (costeTotal subvenciones : Centimos) : Centimos :=
  restarTruncado costeTotal subvenciones

example : baseMaxima (euros 100000) = euros 90000 := by decide
example : baseMaxima (costeSoportado (euros 100000) (euros 20000)) = euros 72000 := by decide
example : costeSoportado (euros 100000) (euros 150000) = 0 := by decide

/-- Un porcentaje que no supera el 100 por ciento no supera el importe de partida. -/
theorem aplicarPuntosBasicos_le (x pb : PuntosBasicos) (h : pb ≤ 10000) :
    aplicarPuntosBasicos x pb ≤ x := by
  unfold aplicarPuntosBasicos
  apply Nat.div_le_of_le_mul
  calc x * pb ≤ x * 10000 := Nat.mul_le_mul_left x h
    _ = 10000 * x := Nat.mul_comm x 10000

/-- [TRLRHL 31.1] La base imponible máxima nunca llega al coste soportado: el 90 por ciento deja a
cargo de la entidad al menos el 10 por ciento. -/
theorem la_base_maxima_no_llega_al_coste (c : Centimos) : baseMaxima c ≤ c :=
  aplicarPuntosBasicos_le c 9000 (by decide)

/-- [TRLRHL 31.1] Una base igual al 90 por ciento cabe; una del 91 por ciento no. -/
example : baseMaxima (euros 1000) = euros 900 := by decide
example : ¬ (aplicarPuntosBasicos (euros 1000) 9100 ≤ baseMaxima (euros 1000)) := by decide

/-- [TRLRHL 31.1] [TRLRHL 31.5] Descontar la subvención antes de aplicar el 90 por ciento rebaja la
base: con 100.000 euros de coste y 20.000 de subvención la base máxima es 72.000, no 90.000. -/
theorem la_subvencion_rebaja_la_base :
    baseMaxima (costeSoportado (euros 100000) (euros 20000)) <
      baseMaxima (euros 100000) := by
  decide

/-- [TRLRHL 31.5] El coste soportado nunca excede el coste total. -/
theorem el_coste_soportado_no_excede_el_total (total subvenciones : Centimos) :
    costeSoportado total subvenciones ≤ total :=
  Nat.sub_le total subvenciones

/-- [TRLRHL 31.3] El coste total presupuestado es mera previsión: si el coste real es mayor o menor, se
toma el real a efectos del cálculo de las cuotas. -/
def costeQueSeToma (costePrevisto costeReal : Centimos) (hayDesviacion : Bool) : Centimos :=
  if hayDesviacion then costeReal else costePrevisto

example : costeQueSeToma (euros 1000) (euros 1200) true = euros 1200 := by
  simp [costeQueSeToma]

example : costeQueSeToma (euros 1000) (euros 1200) false = euros 1000 := by
  simp [costeQueSeToma]

/-- [TRLRHL 31.3] Con desviación se toma el coste real: el importe que sirve de base cambia respecto
del previsto, aunque la previsión estuviera presupuestada. -/
theorem con_desviacion_se_toma_el_coste_real (previsto real : Centimos) (h : real ≠ previsto) :
    costeQueSeToma previsto real true ≠ costeQueSeToma previsto real false := by
  simp [costeQueSeToma, h]

/-- [TRLRHL 31.4] Cuando la obra se realiza con aportaciones de la entidad local, la base se determina
en función del importe de esas aportaciones, respetando el límite del 90 por ciento. -/
def baseEnAportaciones (aportaciones : Centimos) : Centimos :=
  baseMaxima aportaciones

theorem la_base_por_aportaciones_respeta_el_90 (aportaciones : Centimos) :
    baseEnAportaciones aportaciones ≤ aportaciones :=
  la_base_maxima_no_llega_al_coste aportaciones

/-- [TRLRHL 31.6] Si la subvención la otorga un sujeto pasivo, se destina primeramente a compensar su
cuota y el exceso reduce a prorrata las cuotas de los demás. -/
def compensacionDeLaSubvencion (cuota subvencion : Centimos) : Centimos :=
  minCentimos cuota subvencion

/-- [TRLRHL 31.6] Exceso de la subvención sobre la cuota del sujeto pasivo que la otorgó.

Simplificación: el exceso reduce a prorrata las cuotas de los demás sujetos pasivos; el modelo calcula
el exceso pero no reparte la minoración entre los demás.
Caso: una subvención de 1.500 euros frente a una cuota de 1.000 deja 500 de exceso, que no se reparte
aquí.
Fuente: art. 31.6 TRLRHL («el exceso reducirá, a prorrata, las cuotas de los demás sujetos
pasivos»). -/
def excesoDeLaSubvencion (cuota subvencion : Centimos) : Centimos :=
  restarTruncado subvencion cuota

example : compensacionDeLaSubvencion (euros 1000) (euros 400) = euros 400 := by decide
example : compensacionDeLaSubvencion (euros 1000) (euros 1500) = euros 1000 := by decide
example : excesoDeLaSubvencion (euros 1000) (euros 1500) = euros 500 := by decide

/-- [TRLRHL 31.6] La subvención no compensa más que la cuota del sujeto pasivo que la otorgó: el resto
se reparte entre los demás. -/
theorem la_subvencion_no_compensa_mas_que_la_cuota (cuota subvencion : Centimos) :
    compensacionDeLaSubvencion cuota subvencion ≤ cuota :=
  minCentimos_le_izq cuota subvencion

/-- [TRLRHL 31.6] Si la subvención no llega a la cuota, no hay exceso que repartir. -/
theorem sin_exceso_no_se_reparte (cuota subvencion : Centimos) (h : subvencion ≤ cuota) :
    excesoDeLaSubvencion cuota subvencion = 0 :=
  Nat.sub_eq_zero_of_le h

/-- [TRLRHL 32.1.a)] [TRLRHL 32.1.b)] [TRLRHL 32.1.c)] Módulos de reparto de la base imponible. -/
inductive ModuloDeReparto where
  /-- Los metros lineales de fachada de los inmuebles ([TRLRHL 32.1.a)]). -/
  | metrosLinealesDeFachada
  /-- La superficie de los inmuebles ([TRLRHL 32.1.a)]). -/
  | superficie
  /-- El volumen edificable ([TRLRHL 32.1.a)]). -/
  | volumenEdificable
  /-- El valor catastral a efectos del Impuesto sobre Bienes Inmuebles ([TRLRHL 32.1.a)]). -/
  | valorCatastral
  /-- El importe de las primas recaudadas, en el servicio de extinción de incendios
  ([TRLRHL 32.1.b)]). -/
  | primasRecaudadas
  /-- El espacio reservado o la sección de las galerías, en su construcción ([TRLRHL 32.1.c)]). -/
  | espacioDeLaGaleria
  /-- Cualquier otro módulo no enumerado en el precepto (número de habitantes, de viviendas, etc.). -/
  | otroModulo
  deriving Repr, DecidableEq

/-- [TRLRHL 32.1.a)] ¿Admite el ordenamiento el módulo de reparto? Los enumerados sí; el «otro» sólo
si se lee la enumeración como abierta (`Criterios.modulosDeRepartoAbiertos`). -/
def moduloAdmisible (m : ModuloDeReparto) (criterios : Criterios := {}) : Bool :=
  match m with
  | .otroModulo => criterios.modulosDeRepartoAbiertos
  | _ => true

example : moduloAdmisible .valorCatastral = true := by decide
example : moduloAdmisible .otroModulo = false := by decide
example : moduloAdmisible .otroModulo { modulosDeRepartoAbiertos := true } = true := by decide

/-- [TRLRHL 32.1.a)] El módulo del valor catastral es admisible con las dos lecturas; el no enumerado,
sólo con la abierta. -/
theorem el_modulo_no_enumerado_depende_de_la_lectura :
    moduloAdmisible .otroModulo { modulosDeRepartoAbiertos := false } = false ∧
      moduloAdmisible .otroModulo { modulosDeRepartoAbiertos := true } = true := by
  decide

/-- [TRLRHL 32.1.b)] Tope del 5 por ciento del importe de las primas recaudadas por ese sujeto pasivo en
el año inmediatamente anterior, para su cuota en el servicio de extinción de incendios. -/
def topeDeLaCuotaSobrePrimas (primas : Centimos) : Centimos :=
  aplicarPuntosBasicos primas 500

/-- [TRLRHL 32.1.b)] Exceso de la cuota sobre el 5 por ciento de las primas, que se traslada a los
ejercicios sucesivos hasta su total amortización. -/
def excesoATrasladar (cuota primas : Centimos) : Centimos :=
  restarTruncado cuota (topeDeLaCuotaSobrePrimas primas)

example : topeDeLaCuotaSobrePrimas (euros 10000) = euros 500 := by decide
example : excesoATrasladar (euros 800) (euros 10000) = euros 300 := by decide
example : excesoATrasladar (euros 400) (euros 10000) = 0 := by decide

/-- [TRLRHL 32.1.b)] La cuota del ejercicio se queda en el 5 por ciento de las primas y el exceso se
traslada: entre lo cobrado y lo trasladado se reconstruye la cuota. -/
theorem el_exceso_se_traslada_no_se_elimina (cuota primas : Centimos)
    (h : topeDeLaCuotaSobrePrimas primas ≤ cuota) :
    topeDeLaCuotaSobrePrimas primas + excesoATrasladar cuota primas = cuota := by
  unfold excesoATrasladar restarTruncado
  exact Nat.add_sub_of_le h

/-- [TRLRHL 32.2] Cuando las leyes o tratados internacionales conceden beneficios fiscales, las cuotas
de los beneficiarios no se distribuyen entre los demás contribuyentes. -/
def seReparteEntreLosDemas (hayBeneficioFiscal : Bool) : Bool :=
  !hayBeneficioFiscal

example : seReparteEntreLosDemas true = false := by decide
example : seReparteEntreLosDemas false = true := by decide

/-- [TRLRHL 32.2] La cuota del beneficiario por ley o tratado no se reparte. -/
theorem la_cuota_del_beneficiario_no_se_reparte :
    seReparteEntreLosDemas true = false := rfl

/-- [TRLRHL 32.3] Plazo máximo de fraccionamiento o aplazamiento de la cuota a solicitud del sujeto
pasivo: cinco años. -/
def plazoMaximoDeFraccionamiento : Plazo := Plazo.anios 5

/-- [TRLRHL 32.3] Un fraccionamiento de `n` años cabe si no pasa de cinco. -/
def admiteFraccionamiento (anios : Nat) : Prop :=
  anios ≤ 5

instance (anios : Nat) : Decidable (admiteFraccionamiento anios) :=
  inferInstanceAs (Decidable (anios ≤ 5))

example : admiteFraccionamiento 5 := by decide
example : ¬ admiteFraccionamiento 6 := by decide

/-- [TRLRHL 32.3] Un aplazamiento de seis años no cabe: el máximo legal es de cinco. -/
theorem seis_anios_no_caben : ¬ admiteFraccionamiento 6 := by decide

/-- [TRLRHL 33.1] Estado de ejecución de la obra o del servicio, con el tramo imputable al sujeto
pasivo cuando la obra es fraccionable. -/
structure EjecucionDeLaObra where
  /-- La obra se ha ejecutado por completo o el servicio ha comenzado a prestarse ([TRLRHL 33.1]). -/
  obraEjecutadaOServicioIniciado : Bool := false
  /-- Las obras son fraccionables ([TRLRHL 33.1]). -/
  obrasFraccionables : Bool := false
  /-- Se ha ejecutado el tramo o fracción correspondiente a este sujeto pasivo ([TRLRHL 33.1]). -/
  tramoDelSujetoPasivoEjecutado : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 33.1] Hay devengo cuando la obra se ha ejecutado o el servicio ha comenzado a prestarse;
en las obras fraccionables, para cada sujeto pasivo desde que se ejecutó su tramo. -/
def EjecucionDeLaObra.hayDevengo (e : EjecucionDeLaObra) : Bool :=
  if e.obrasFraccionables then e.tramoDelSujetoPasivoEjecutado else e.obraEjecutadaOServicioIniciado

example : EjecucionDeLaObra.hayDevengo
    { obraEjecutadaOServicioIniciado := true } = true := by
  simp [EjecucionDeLaObra.hayDevengo]
example : EjecucionDeLaObra.hayDevengo
    { obrasFraccionables := true, tramoDelSujetoPasivoEjecutado := true } = true := by
  simp [EjecucionDeLaObra.hayDevengo]

/-- [TRLRHL 33.1] Antes de ejecutarse la obra o iniciarse el servicio no hay devengo. -/
theorem sin_obra_ejecutada_no_hay_devengo (e : EjecucionDeLaObra)
    (h : e.obraEjecutadaOServicioIniciado = false) (hf : e.obrasFraccionables = false) :
    e.hayDevengo = false := by
  simp [EjecucionDeLaObra.hayDevengo, h, hf]

/-- [TRLRHL 33.1] En las obras fraccionables el devengo no espera a la obra entera: basta la ejecución
del tramo del sujeto pasivo. -/
theorem el_tramo_basta_en_las_obras_fraccionables (e : EjecucionDeLaObra)
    (hf : e.obrasFraccionables = true) (ht : e.tramoDelSujetoPasivoEjecutado = true) :
    e.hayDevengo = true := by
  simp [EjecucionDeLaObra.hayDevengo, hf, ht]

/-- [TRLRHL 33.2] Aprobado el acuerdo concreto de imposición y ordenación, la entidad puede exigir por
anticipado el pago en función del coste previsto para el año siguiente; no puede exigirse el anticipo
de una nueva anualidad sin que se hayan ejecutado las obras del anticipo anterior. -/
structure AnticipoDeContribuciones where
  /-- Está aprobado el acuerdo concreto de imposición y ordenación ([TRLRHL 33.2]). -/
  acuerdoDeOrdenacionAprobado : Bool := false
  /-- Se ejecutaron las obras a las que respondía el anticipo anterior ([TRLRHL 33.2]). -/
  obrasDelAnticipoAnteriorEjecutadas : Bool := true
  deriving Repr, DecidableEq

/-- [TRLRHL 33.2] El anticipo de una anualidad se puede exigir. -/
def AnticipoDeContribuciones.exigible (a : AnticipoDeContribuciones) : Bool :=
  a.acuerdoDeOrdenacionAprobado && a.obrasDelAnticipoAnteriorEjecutadas

example : AnticipoDeContribuciones.exigible {} = false := by decide
example : AnticipoDeContribuciones.exigible { acuerdoDeOrdenacionAprobado := true } = true := by
  decide

/-- [TRLRHL 33.2] Sin acuerdo de ordenación aprobado no se puede anticipar el pago. -/
theorem sin_ordenacion_no_hay_anticipo (a : AnticipoDeContribuciones)
    (h : a.acuerdoDeOrdenacionAprobado = false) : a.exigible = false := by
  simp [AnticipoDeContribuciones.exigible, h]

/-- [TRLRHL 33.2] No se exige el anticipo de una nueva anualidad si las obras de la anterior no se han
ejecutado. -/
theorem sin_ejecutar_lo_anterior_no_hay_nuevo_anticipo (a : AnticipoDeContribuciones)
    (h : a.obrasDelAnticipoAnteriorEjecutadas = false) : a.exigible = false := by
  simp [AnticipoDeContribuciones.exigible, h]

/-- [TRLRHL 33.3] El sujeto pasivo que transmite los derechos sobre los bienes o explotaciones entre la
aprobación del acuerdo y el devengo debe comunicarlo en el plazo de un mes. -/
def plazoDeComunicacionDeLaTransmision : Plazo := Plazo.meses 1

/-- [TRLRHL 33.3] Comunicar a los 30 días está en plazo; a los 31, no. -/
example : DentroDelPlazo plazoDeComunicacionDeLaTransmision 30 := by decide
example : ¬ DentroDelPlazo plazoDeComunicacionDeLaTransmision 31 := by decide

/-- [TRLRHL 33.3] Quien no comunica la transmisión responde del cobro: la Administración puede dirigir
la acción contra quien figuraba como sujeto pasivo en el expediente. -/
def respondeQuienFigurabaEnElExpediente (comunicoLaTransmision : Bool) : Bool :=
  !comunicoLaTransmision

example : respondeQuienFigurabaEnElExpediente false = true := by decide
example : respondeQuienFigurabaEnElExpediente true = false := by decide

/-- [TRLRHL 33.3] Sin comunicación de la transmisión, la acción de cobro se dirige contra el sujeto
pasivo que figuraba en el expediente. -/
theorem sin_comunicar_responde_el_que_figuraba :
    respondeQuienFigurabaEnElExpediente false = true := rfl

/-- [TRLRHL 33.4] Finalizada la obra o iniciado el servicio, se señalan los sujetos pasivos, la base y
las cuotas individualizadas definitivas, compensando como entrega a cuenta los pagos anticipados. -/
def cuotaAPagar (cuotaDefinitiva anticipos : Centimos) : Centimos :=
  restarTruncado cuotaDefinitiva anticipos

example : cuotaAPagar (euros 1000) (euros 300) = euros 700 := by decide

/-- [TRLRHL 33.5] Si los anticipos exceden de la cuota individual definitiva, el ayuntamiento practica
de oficio la devolución. -/
def devolucionDeOficio (cuotaDefinitiva anticipos : Centimos) : Centimos :=
  restarTruncado anticipos cuotaDefinitiva

example : devolucionDeOficio (euros 1000) (euros 1300) = euros 300 := by decide
example : devolucionDeOficio (euros 1000) (euros 300) = 0 := by decide

/-- [TRLRHL 33.4] El anticipo se descuenta de la cuota individual definitiva: entre lo anticipado y lo
que queda por pagar se reconstruye la cuota. -/
theorem el_anticipo_se_descuenta (cuota anticipos : Centimos) (h : anticipos ≤ cuota) :
    cuotaAPagar cuota anticipos + anticipos = cuota :=
  Nat.sub_add_cancel h

/-- [TRLRHL 33.5] Si el anticipo supera la cuota definitiva, el exceso se devuelve de oficio: el
anticipo nunca se pierde. -/
theorem lo_que_sobra_se_devuelve (cuota anticipos : Centimos) (h : cuota ≤ anticipos) :
    cuota + devolucionDeOficio cuota anticipos = anticipos :=
  Nat.add_sub_of_le h

/-- [TRLRHL 34.1] [TRLRHL 34.3] Acuerdo concreto de imposición y de ordenación de la contribución
especial. -/
structure AcuerdoDeContribuciones where
  /-- Se ha adoptado el acuerdo de imposición ([TRLRHL 34.1]). -/
  hayAcuerdoDeImposicion : Bool := false
  /-- Se ha adoptado el acuerdo de ordenación ([TRLRHL 34.2]). -/
  hayAcuerdoDeOrdenacion : Bool := false
  /-- El acuerdo de ordenación determina el coste previsto ([TRLRHL 34.3]). -/
  contieneElCostePrevisto : Bool := false
  /-- Determina la cantidad a repartir entre los beneficiarios ([TRLRHL 34.3]). -/
  contieneLaCantidadARepartir : Bool := false
  /-- Determina los criterios de reparto ([TRLRHL 34.3]). -/
  contieneLosCriteriosDeReparto : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 34.3] El acuerdo de ordenación es de inexcusable adopción y ha de contener el coste
previsto, la cantidad a repartir y los criterios de reparto. -/
def AcuerdoDeContribuciones.ordenacionCompleta (a : AcuerdoDeContribuciones) : Bool :=
  a.hayAcuerdoDeOrdenacion && a.contieneElCostePrevisto && a.contieneLaCantidadARepartir &&
    a.contieneLosCriteriosDeReparto

/-- [TRLRHL 34.2] El acuerdo de realización de la obra o de establecimiento del servicio no puede
ejecutarse hasta que se haya aprobado la ordenación concreta de las contribuciones. -/
def AcuerdoDeContribuciones.puedeEjecutarseLaObra (a : AcuerdoDeContribuciones) : Bool :=
  a.hayAcuerdoDeOrdenacion

example : AcuerdoDeContribuciones.ordenacionCompleta
    { hayAcuerdoDeOrdenacion := true, contieneElCostePrevisto := true,
      contieneLaCantidadARepartir := true, contieneLosCriteriosDeReparto := true } = true := by
  decide
example : AcuerdoDeContribuciones.puedeEjecutarseLaObra
    { hayAcuerdoDeImposicion := true } = false := by decide

/-- [TRLRHL 34.2] Sin ordenación aprobada la obra no se ejecuta, aunque esté aprobada la imposición. -/
theorem sin_ordenacion_no_se_ejecuta_la_obra (a : AcuerdoDeContribuciones)
    (h : a.hayAcuerdoDeOrdenacion = false) : a.puedeEjecutarseLaObra = false := by
  simp [AcuerdoDeContribuciones.puedeEjecutarseLaObra, h]

/-- [TRLRHL 34.3] Una ordenación sin los criterios de reparto no está completa. -/
theorem sin_criterios_no_hay_ordenacion_completa (a : AcuerdoDeContribuciones)
    (h : a.contieneLosCriteriosDeReparto = false) : a.ordenacionCompleta = false := by
  simp [AcuerdoDeContribuciones.ordenacionCompleta, h]

/-- [TRLRHL 34.4] Materias sobre las que puede versar el recurso de reposición contra las cuotas. -/
inductive ObjetoDelRecursoDeLaCuota where
  /-- La procedencia de las contribuciones especiales ([TRLRHL 34.4]). -/
  | procedenciaDeLaContribucion
  /-- El porcentaje del coste que deben satisfacer las personas especialmente beneficiadas
  ([TRLRHL 34.4]). -/
  | porcentajeDelCoste
  /-- Las cuotas asignadas ([TRLRHL 34.4]). -/
  | cuotaAsignada
  deriving Repr, DecidableEq

/-- [TRLRHL 34.4] Determinadas las cuotas, se notifican individualmente o por edictos y los interesados
pueden formular recurso de reposición por las tres materias del precepto. -/
def materiasDelRecursoDeLaCuota : List ObjetoDelRecursoDeLaCuota :=
  [.procedenciaDeLaContribucion, .porcentajeDelCoste, .cuotaAsignada]

theorem el_porcentaje_del_coste_es_recurrible :
    ObjetoDelRecursoDeLaCuota.porcentajeDelCoste ∈ materiasDelRecursoDeLaCuota := by
  decide

/-- [TRLRHL 35.1] Cuando las obras se realizan con la colaboración económica de otra entidad, la
gestión y recaudación corresponde a la que toma a su cargo la ejecución, sin perjuicio de la
competencia de cada una para los acuerdos de imposición y ordenación. -/
def gestionaLaEntidadQueEjecuta : Bool := true

/-- [TRLRHL 35.2] Si una de las entidades no aprueba el acuerdo concreto de ordenación, queda sin
efecto la unidad de actuación y cada una decide por separado. -/
def quedaSinEfectoLaUnidadDeActuacion (algunaEntidadNoApruebaLaOrdenacion : Bool) : Bool :=
  algunaEntidadNoApruebaLaOrdenacion

example : gestionaLaEntidadQueEjecuta = true := by decide
example : quedaSinEfectoLaUnidadDeActuacion true = true := by decide

/-- [TRLRHL 35.2] Sin la ordenación de una de las entidades no hay actuación conjunta. -/
theorem sin_ordenacion_de_una_entidad_no_hay_unidad :
    quedaSinEfectoLaUnidadDeActuacion true = true := rfl

/-- [TRLRHL 37] Constitución de una asociación administrativa de contribuyentes: acuerdo por mayoría
absoluta de los afectados que representen, al menos, los dos tercios de las cuotas que deban
satisfacerse. -/
structure ConstitucionDeAsociacion where
  /-- Afectados que votan a favor. -/
  votosAFavor : Nat := 0
  /-- Total de afectados. -/
  totalAfectados : Nat := 0
  /-- Cuotas que representan los que votan a favor, en céntimos. -/
  cuotasAFavor : Centimos := 0
  /-- Total de cuotas que deben satisfacerse, en céntimos. -/
  cuotasTotales : Centimos := 0
  deriving Repr, DecidableEq

/-- [TRLRHL 37] Mayoría absoluta de los afectados: más de la mitad de los votos. -/
def ConstitucionDeAsociacion.mayoriaAbsoluta (c : ConstitucionDeAsociacion) : Prop :=
  2 * c.votosAFavor > c.totalAfectados

/-- [TRLRHL 37] Al menos dos tercios de las cuotas que deben satisfacerse. -/
def ConstitucionDeAsociacion.dosTerciosDeLasCuotas (c : ConstitucionDeAsociacion) : Prop :=
  3 * c.cuotasAFavor ≥ 2 * c.cuotasTotales

/-- [TRLRHL 37] La asociación se constituye con las dos condiciones a la vez. -/
def ConstitucionDeAsociacion.constituida (c : ConstitucionDeAsociacion) : Prop :=
  c.mayoriaAbsoluta ∧ c.dosTerciosDeLasCuotas

instance (c : ConstitucionDeAsociacion) : Decidable c.mayoriaAbsoluta :=
  inferInstanceAs (Decidable (2 * c.votosAFavor > c.totalAfectados))

instance (c : ConstitucionDeAsociacion) : Decidable c.dosTerciosDeLasCuotas :=
  inferInstanceAs (Decidable (3 * c.cuotasAFavor ≥ 2 * c.cuotasTotales))

instance (c : ConstitucionDeAsociacion) : Decidable c.constituida :=
  inferInstanceAs (Decidable (c.mayoriaAbsoluta ∧ c.dosTerciosDeLasCuotas))

example : ({ votosAFavor := 6, totalAfectados := 10, cuotasAFavor := 70, cuotasTotales := 100 } :
    ConstitucionDeAsociacion).constituida := by decide
example : ¬ ({ votosAFavor := 5, totalAfectados := 10, cuotasAFavor := 70, cuotasTotales := 100 } :
    ConstitucionDeAsociacion).constituida := by decide
example : ¬ ({ votosAFavor := 6, totalAfectados := 10, cuotasAFavor := 60, cuotasTotales := 100 } :
    ConstitucionDeAsociacion).constituida := by decide
example : ¬ ({ votosAFavor := 5, totalAfectados := 10, cuotasAFavor := 60, cuotasTotales := 100 } :
    ConstitucionDeAsociacion).constituida := by decide

/-- [TRLRHL 37] La mitad exacta de los afectados no basta: hace falta mayoría absoluta. -/
theorem la_mitad_no_es_mayoria_absoluta (c : ConstitucionDeAsociacion)
    (h : c.votosAFavor * 2 = c.totalAfectados) : ¬ c.mayoriaAbsoluta := by
  unfold ConstitucionDeAsociacion.mayoriaAbsoluta
  rw [← h, Nat.mul_comm c.votosAFavor 2]
  exact Nat.lt_irrefl _

/-- [TRLRHL 37] Sin los dos tercios de las cuotas no hay asociación, aunque haya mayoría de afectados. -/
theorem sin_dos_tercios_no_hay_asociacion (c : ConstitucionDeAsociacion)
    (h : ¬ c.dosTerciosDeLasCuotas) : ¬ c.constituida := by
  intro hc
  exact h hc.2

/-- [TRLRHL 37] Con mayoría absoluta y dos tercios de las cuotas la asociación queda constituida. -/
theorem con_mayoria_y_dos_tercios_hay_asociacion (c : ConstitucionDeAsociacion)
    (h1 : c.mayoriaAbsoluta) (h2 : c.dosTerciosDeLasCuotas) : c.constituida :=
  ⟨h1, h2⟩

/-- [TRLRHL 36.1] Los propietarios o titulares afectados pueden constituirse en asociación
administrativa de contribuyentes y promover la obra, comprometiéndose a sufragar la parte que
corresponda aportar a la entidad cuando su situación financiera no lo permitiera, además de la que les
corresponda por la naturaleza de la obra. -/
def puedePromoverLaObra (asociacionConstituida : Bool) : Bool :=
  asociacionConstituida

/-- [TRLRHL 36.2] También pueden constituirse durante el período de exposición al público del acuerdo
de ordenación. -/
def puedeConstituirseEnLaExposicion (hayExposicionPublicaDelAcuerdo : Bool) : Bool :=
  hayExposicionPublicaDelAcuerdo

example : puedePromoverLaObra true = true := by decide
example : puedeConstituirseEnLaExposicion true = true := by decide

/-- [TRLRHL 36.1] Promover la obra exige asociación constituida. -/
theorem sin_asociacion_no_se_promueve_la_obra :
    puedePromoverLaObra false = false := rfl

/-! ## Arts. 38 a 47. Impuestos, participaciones, subvenciones y precios públicos -/

/-- [TRLRHL 38.1] Las entidades locales exigen los impuestos previstos en la ley sin necesidad de
acuerdo de imposición, salvo en los casos en que la ley lo requiera. -/
def seExigeSinAcuerdoDeImposicion (esImpuestoPrevistoEnLaLey laLeyRequiereAcuerdo : Bool) : Bool :=
  esImpuestoPrevistoEnLaLey && !laLeyRequiereAcuerdo

example : seExigeSinAcuerdoDeImposicion true false = true := by decide
example : seExigeSinAcuerdoDeImposicion true true = false := by decide
example : seExigeSinAcuerdoDeImposicion false false = false := by decide

/-- [TRLRHL 38.1] El impuesto previsto en la ley se exige sin acuerdo de imposición salvo que la
propia ley lo exija. -/
theorem el_impuesto_legal_se_exige_sin_acuerdo (h : laLeyRequiereAcuerdo = false) :
    seExigeSinAcuerdoDeImposicion true laLeyRequiereAcuerdo = true := by
  simp [seExigeSinAcuerdoDeImposicion, h]

/-- [TRLRHL 38.2] Fuera de los supuestos expresamente previstos en la ley, el recargo sobre los
impuestos propios de la comunidad autónoma o de otras entidades locales sólo cabe si lo prevén
expresamente las leyes de la comunidad autónoma: la previsión autonómica no es una alternativa a
recaer sobre esos impuestos, sino un requisito necesario siempre.
Interpretación: el primer argumento marca que el recargo es el del art. 38.2 y no uno de los que la
propia ley ya regula sobre los impuestos locales; por eso `false` no da un permiso general.
Caso: el recargo sobre el IBI por inmuebles desocupados no se decide aquí (art. 72.4 bis), y el
recargo sobre un impuesto autonómico sin ley autonómica que lo prevea se rechaza.
Fuente: art. 38.2 TRLRHL (BOE-A-2004-4214), «en los casos expresamente previstos en las leyes de la
comunidad autónoma». -/
def admiteRecargo (sobreImpuestoAutonomicoODeOtraEntidadLocal laLeyAutonomicaLoPreve : Bool) : Bool :=
  sobreImpuestoAutonomicoODeOtraEntidadLocal && laLeyAutonomicaLoPreve

example : admiteRecargo true true = true := by decide
example : admiteRecargo true false = false := by decide
example : admiteRecargo false false = false := by decide

/-- [TRLRHL 38.2] Sin previsión de la ley autonómica no cabe recargo, sea cual sea el impuesto
recargado. -/
theorem sin_ley_autonomica_no_hay_recargo (sobreImpuestoAutonomicoODeOtraEntidadLocal : Bool) :
    admiteRecargo sobreImpuestoAutonomicoODeOtraEntidadLocal false = false := by
  simp [admiteRecargo]

/-- [TRLRHL 38.2] La previsión de la ley autonómica es condición necesaria del recargo, no una
alternativa a recaer sobre impuesto autonómico o de otra entidad local. -/
theorem el_recargo_exige_la_ley_autonomica (s b : Bool) (h : admiteRecargo s b = true) : b = true := by
  cases s <;> cases b <;> simp [admiteRecargo] at h ⊢

/-- [TRLRHL 39.1] [TRLRHL 39.2] Participaciones en tributos de las que se nutre la hacienda local. -/
inductive Participacion where
  /-- Participación en los tributos del Estado ([TRLRHL 39.1]). -/
  | tributosDelEstado
  /-- Participación en los tributos propios de la comunidad autónoma ([TRLRHL 39.2]). -/
  | tributosDeLaComunidadAutonoma
  deriving Repr, DecidableEq

/-- [TRLRHL 39.1] [TRLRHL 39.2] Norma que fija la cuantía y los criterios de cada participación. -/
inductive NormaDeLaParticipacion where
  /-- Esta ley, para los tributos del Estado ([TRLRHL 39.1]). -/
  | estaLey
  /-- Las leyes del Parlamento de la comunidad autónoma ([TRLRHL 39.2]). -/
  | leyDelParlamentoAutonomico
  deriving Repr, DecidableEq

/-- [TRLRHL 39.1] [TRLRHL 39.2] La participación en los tributos del Estado se rige por esta ley; la
de los tributos autonómicos, por las leyes del Parlamento de la comunidad. -/
def normaQueRegula : Participacion → NormaDeLaParticipacion
  | .tributosDelEstado => .estaLey
  | .tributosDeLaComunidadAutonoma => .leyDelParlamentoAutonomico

example : normaQueRegula .tributosDelEstado = .estaLey := rfl
example : normaQueRegula .tributosDeLaComunidadAutonoma = .leyDelParlamentoAutonomico := rfl

/-- [TRLRHL 39.1] [TRLRHL 39.2] La participación autonómica no se rige por esta ley: la fija el
Parlamento autonómico. -/
theorem la_participacion_autonomica_no_la_fija_esta_ley :
    normaQueRegula .tributosDeLaComunidadAutonoma ≠ .estaLey := by
  decide

/-- [TRLRHL 40.1] [TRLRHL 40.2] Subvención obtenida por una entidad local con destino a sus obras y
servicios. -/
structure Subvencion where
  /-- Se ha aplicado a una atención distinta de aquella para la que se otorgó ([TRLRHL 40.1]). -/
  aplicadaAAtencionDistinta : Bool := false
  /-- Es un sobrante no reintegrable cuya utilización no estaba prevista en la concesión
  ([TRLRHL 40.1]). -/
  sobranteNoReintegrableNoPrevisto : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 40.2] Procede exigir el reintegro o compensarlo con otras subvenciones o transferencias
cuando la subvención se aplicó a fines distintos y no es sobrante no reintegrable. -/
def Subvencion.exigeReintegro (s : Subvencion) : Bool :=
  s.aplicadaAAtencionDistinta && !s.sobranteNoReintegrableNoPrevisto

/-- [TRLRHL 40.1] El sobrante no reintegrable cuya utilización no estaba prevista puede aplicarse
libremente. -/
def Subvencion.admiteLibreAplicacion (s : Subvencion) : Bool :=
  s.sobranteNoReintegrableNoPrevisto

example : Subvencion.exigeReintegro { aplicadaAAtencionDistinta := true } = true := by decide
example : Subvencion.exigeReintegro
    { aplicadaAAtencionDistinta := true, sobranteNoReintegrableNoPrevisto := true } = false := by decide

/-- [TRLRHL 40.1] Las subvenciones no pueden aplicarse a atenciones distintas de las que motivaron su
otorgamiento, salvo el sobrante no reintegrable no previsto. -/
theorem la_subvencion_afectada_no_cambia_de_destino (s : Subvencion)
    (h : s.aplicadaAAtencionDistinta = true) (hs : s.sobranteNoReintegrableNoPrevisto = false) :
    s.exigeReintegro = true := by
  simp [Subvencion.exigeReintegro, h, hs]

/-- [TRLRHL 40.2] La entidad otorgante puede verificar el destino dado a la subvención. -/
def admiteVerificacionDelDestino : Bool := true

theorem la_entidad_otorgante_puede_verificar : admiteVerificacionDelDestino = true := rfl

/-- [TRLRHL 44.1] El importe del precio público alcanza como mínimo el coste del servicio prestado o
de la actividad realizada. -/
def alcanzaElCoste (importe coste : Centimos) : Prop :=
  coste ≤ importe

instance (importe coste : Centimos) : Decidable (alcanzaElCoste importe coste) :=
  inferInstanceAs (Decidable (coste ≤ importe))

/-- [TRLRHL 44.1] [TRLRHL 44.2] Precio público de un servicio: importe fijado frente al coste, con la
excepción de las razones sociales, benéficas, culturales o de interés público. -/
structure PrecioPublico where
  /-- Importe fijado, en céntimos. -/
  importe : Centimos := 0
  /-- Coste del servicio o de la actividad, en céntimos. -/
  coste : Centimos := 0
  /-- Existen razones sociales, benéficas, culturales o de interés público que aconsejan bajar del
  coste ([TRLRHL 44.2]). -/
  razonesSocialesBeneficasCulturalesODeInteresPublico : Bool := false
  /-- Se han consignado en los presupuestos las dotaciones para cubrir la diferencia
  ([TRLRHL 44.2]). -/
  dotacionPresupuestaria : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 44.1] El precio público cubre el coste. -/
def PrecioPublico.cubreElCoste (p : PrecioPublico) : Bool :=
  decide (alcanzaElCoste p.importe p.coste)

/-- [TRLRHL 44.2] Caben precios por debajo del coste por razones sociales, benéficas, culturales o de
interés público, siempre que se consignen las dotaciones para cubrir la diferencia. -/
def PrecioPublico.excepcionDelApartado2 (p : PrecioPublico) : Bool :=
  p.razonesSocialesBeneficasCulturalesODeInteresPublico && p.dotacionPresupuestaria

/-- [TRLRHL 44.1] [TRLRHL 44.2] El precio público es válido si cubre el coste o si concurre la
excepción con su dotación presupuestaria. -/
def PrecioPublico.esValido (p : PrecioPublico) : Bool :=
  p.cubreElCoste || p.excepcionDelApartado2

example : ({ importe := euros 100, coste := euros 100 } : PrecioPublico).esValido = true := by decide
example : ({ importe := euros 90, coste := euros 100 } : PrecioPublico).esValido = false := by
  decide
example :
    ({ importe := euros 90, coste := euros 100,
        razonesSocialesBeneficasCulturalesODeInteresPublico := true,
        dotacionPresupuestaria := true } : PrecioPublico).esValido = true := by
  decide

/-- [TRLRHL 44.1] Un precio público por debajo del coste no es válido sin la excepción del
art. 44.2. -/
theorem el_precio_publico_no_puede_ser_deficitario (p : PrecioPublico)
    (h : p.importe < p.coste) (he : p.excepcionDelApartado2 = false) : p.esValido = false := by
  have hc : p.cubreElCoste = false := by
    unfold PrecioPublico.cubreElCoste alcanzaElCoste
    exact decide_eq_false (Nat.not_le_of_gt h)
  simp [PrecioPublico.esValido, hc, he]

/-- [TRLRHL 44.2] La rebaja por razones sociales exige consignar la dotación: sin ella el precio no es
válido aunque haya razones. -/
theorem sin_dotacion_no_hay_rebaja (p : PrecioPublico)
    (h : p.dotacionPresupuestaria = false) : p.esValido = p.cubreElCoste := by
  simp [PrecioPublico.esValido, PrecioPublico.excepcionDelApartado2, h]

/-- [TRLRHL 44.1] [TRLRHL 24.2] El coste es el suelo del precio público y el techo de la tasa: un
importe por encima del coste puede ser precio público y no tasa; uno por debajo, tasa y no precio
público sin la excepción del art. 44.2. -/
theorem el_suelo_del_precio_es_el_techo_de_la_tasa (coste importe : Centimos)
    (h : coste < importe) :
    alcanzaElCoste importe coste ∧ ¬ RespetanElTopeDeCoste [importe] coste := by
  constructor
  · exact Nat.le_of_lt h
  · intro ht
    have hle : importe ≤ coste := by
      simpa [RespetanElTopeDeCoste, sumaCentimos] using ht
    exact Nat.not_le_of_gt h hle

/-- [TRLRHL 44.1] [TRLRHL 24.2] En el otro sentido: un importe por debajo del coste cabe en una tasa y
no cubre el coste de un precio público. -/
theorem por_debajo_del_coste_cabe_tasa_pero_no_precio (coste importe : Centimos)
    (h : importe < coste) :
    RespetanElTopeDeCoste [importe] coste ∧ ¬ alcanzaElCoste importe coste := by
  constructor
  · simp [RespetanElTopeDeCoste, sumaCentimos]
    exact Nat.le_of_lt h
  · exact Nat.not_le_of_gt h

/-- [TRLRHL 42] Servicio de la entidad local a efectos de la exigencia de precio público. -/
structure ServicioConPrecioPublico where
  /-- Está enumerado en el art. 21 de la ley ([TRLRHL 42]). -/
  esServicioDelArticulo21 : Bool := false
  /-- Concurre alguna circunstancia del art. 20.1.B) ([TRLRHL 41]). -/
  concurreCircunstanciaDel201B : Bool := false
  deriving Repr, DecidableEq

/-- [TRLRHL 41] [TRLRHL 42] Cabe precio público si el servicio no está en la lista del art. 21 y no
concurre ninguna circunstancia del art. 20.1.B). -/
def ServicioConPrecioPublico.procede (s : ServicioConPrecioPublico) : Bool :=
  !s.esServicioDelArticulo21 && !s.concurreCircunstanciaDel201B

example : ServicioConPrecioPublico.procede {} = true := by decide
example : ServicioConPrecioPublico.procede { esServicioDelArticulo21 := true } = false := by
  decide
example : ServicioConPrecioPublico.procede { concurreCircunstanciaDel201B := true } = false := by
  decide

/-- [TRLRHL 42] Los servicios del art. 21 quedan fuera del precio público aunque no concurra ninguna
circunstancia del art. 20.1.B): la prohibición es absoluta. -/
theorem los_servicios_del_21_no_tienen_precio_publico (s : ServicioConPrecioPublico)
    (h : s.esServicioDelArticulo21 = true) : s.procede = false := by
  simp [ServicioConPrecioPublico.procede, h]

/-- [TRLRHL 43] Están obligados al pago de los precios públicos quienes se beneficien de los servicios
o actividades por los que deban satisfacerse. -/
def obligadoAlPago (seBeneficiaDelServicio : Bool) : Bool :=
  seBeneficiaDelServicio

example : obligadoAlPago true = true := by decide
example : obligadoAlPago false = false := by decide

/-- [TRLRHL 43] Quien no se beneficia del servicio no está obligado al pago del precio público. -/
theorem sin_beneficio_no_hay_obligacion : obligadoAlPago false = false := rfl

/-- [TRLRHL 46.1] La obligación de pagar el precio público nace desde que se inicia la prestación del
servicio o la realización de la actividad; la entidad puede exigir el depósito previo total o
parcial. -/
def naceLaObligacion (seIniciaLaPrestacion : Bool) : Bool :=
  seIniciaLaPrestacion

/-- [TRLRHL 46.1] Depósito previo del importe total o parcial. -/
def admiteDepositoPrevioDelPrecio : Bool := true

theorem la_obligacion_nace_con_la_prestacion :
    naceLaObligacion true = true := rfl

/-- [TRLRHL 46.2] Si por causas no imputables al obligado el servicio no se presta, procede la
devolución del importe. -/
def procedeDevolucionDelPrecio (causasNoImputablesAlObligado : Bool) : Bool :=
  causasNoImputablesAlObligado

example : procedeDevolucionDelPrecio true = true := by decide
example : procedeDevolucionDelPrecio false = false := by decide

/-- [TRLRHL 46.3] Las deudas por precios públicos pueden exigirse por el procedimiento administrativo
de apremio. -/
def exigiblePorApremio : Bool := true

theorem los_precios_publicos_se_exigen_por_apremio : exigiblePorApremio = true := rfl

/-- [TRLRHL 45] Las entidades locales pueden exigir los precios públicos en régimen de
autoliquidación. -/
def precioPublicoEnAutoliquidacion : Bool := true

theorem el_precio_publico_admite_autoliquidacion : precioPublicoEnAutoliquidacion = true := rfl

/-- [TRLRHL 47.2] Los organismos autónomos pueden fijar los precios públicos de los servicios a su
cargo, salvo cuando los precios no cubran su coste. -/
def puedeAtribuirseAOrganismoAutonomo (losPreciosCubrenElCoste : Bool) : Bool :=
  losPreciosCubrenElCoste

example : puedeAtribuirseAOrganismoAutonomo true = true := by decide
example : puedeAtribuirseAOrganismoAutonomo false = false := by decide

/-- [TRLRHL 47.2] Un precio que no cubre el coste no puede fijarlo el organismo autónomo. -/
theorem el_organismo_autonomo_no_fija_precios_deficitarios :
    puedeAtribuirseAOrganismoAutonomo false = false := rfl

/-- [TRLRHL 44.1] [TRLRHL 47.2] Si el importe queda por debajo del coste, el precio no cubre el coste y
no puede atribuirse su fijación al organismo autónomo, aunque la entidad pueda aprobarlo por las
razones del art. 44.2. -/
theorem el_precio_deficitario_no_se_delega_al_organismo (p : PrecioPublico)
    (h : p.importe < p.coste) : puedeAtribuirseAOrganismoAutonomo p.cubreElCoste = false := by
  have hc : p.cubreElCoste = false := by
    unfold PrecioPublico.cubreElCoste alcanzaElCoste
    exact decide_eq_false (Nat.not_le_of_gt h)
  rw [hc]
  rfl

/-- [TRLRHL 47.1] El establecimiento o modificación de los precios públicos corresponde al Pleno de la
corporación, sin perjuicio de sus facultades de delegación en la Comisión de Gobierno. -/
def correspondeAlPleno : Bool := true

/-- [TRLRHL 47.1] La delegación en la Comisión de Gobierno es posible, pero el titular de la
competencia es el Pleno. -/
def admiteDelegacionEnLaComisionDeGobierno : Bool := true

theorem el_pleno_es_el_competente_para_los_precios :
    correspondeAlPleno = true := rfl

/-! ## Arts. 48 a 55. Operaciones de crédito -/

/-- [TRLRHL 48] Modalidades de operación de crédito y de cobertura de riesgo que pueden concertar las
entidades locales, sus organismos autónomos y los entes y sociedades mercantiles dependientes. -/
inductive ModalidadDeCredito where
  /-- Operación de crédito a corto plazo ([TRLRHL 48]). -/
  | cortoPlazo
  /-- Operación de crédito a largo plazo ([TRLRHL 48]). -/
  | largoPlazo
  /-- Operación financiera de cobertura y gestión del riesgo del tipo de interés o de cambio
  ([TRLRHL 48]). -/
  | coberturaDeRiesgo
  deriving Repr, DecidableEq

/-- [TRLRHL 48] Las tres modalidades se pueden concertar. -/
def ModalidadDeCredito.admiteConcertacion : ModalidadDeCredito → Bool
  | .cortoPlazo => true
  | .largoPlazo => true
  | .coberturaDeRiesgo => true

theorem la_cobertura_de_riesgo_es_concertable :
    ModalidadDeCredito.coberturaDeRiesgo.admiteConcertacion = true := rfl

/-- [TRLRHL 48 bis.1] Todas las operaciones financieras de las corporaciones locales están sujetas al
principio de prudencia financiera: el conjunto de condiciones que deben cumplir para minimizar su
riesgo y coste. -/
def sujetaAlPrincipioDePrudenciaFinanciera : Bool := true

theorem la_prudencia_financiera_es_obligatoria : sujetaAlPrincipioDePrudenciaFinanciera = true := rfl

/-- [TRLRHL 48 bis.2] Instrumentos financieros a los que alcanza el principio. -/
inductive InstrumentoFinanciero where
  /-- Activos financieros ([TRLRHL 48 bis.2.a)]). -/
  | activoFinanciero
  /-- Pasivos financieros ([TRLRHL 48 bis.2.b)]). -/
  | pasivoFinanciero
  /-- Avales, reavales u otra clase de garantías públicas o medidas de apoyo extrapresupuestario
  ([TRLRHL 48 bis.2.c)]). -/
  | avalOGarantiaPublica
  deriving Repr, DecidableEq

/-- [TRLRHL 48 bis.3] Resolución que fija las condiciones de cada instrumento: la de la Secretaría
General del Tesoro y Política Financiera para los pasivos y la de la Secretaría General de Coordinación
Autónoma y Local para los activos y las garantías. -/
inductive ResolucionQueFijaLasCondiciones where
  /-- Secretaría General del Tesoro y Política Financiera ([TRLRHL 48 bis.3]). -/
  | secretariaGeneralDelTesoro
  /-- Secretaría General de Coordinación Autónoma y Local ([TRLRHL 48 bis.3]). -/
  | secretariaGeneralDeCoordinacionAutonomicaYLocal
  deriving Repr, DecidableEq

/-- [TRLRHL 48 bis.3] Resolución aplicable a cada instrumento. -/
def resolucionAplicable : InstrumentoFinanciero → ResolucionQueFijaLasCondiciones
  | .pasivoFinanciero => .secretariaGeneralDelTesoro
  | .activoFinanciero => .secretariaGeneralDeCoordinacionAutonomicaYLocal
  | .avalOGarantiaPublica => .secretariaGeneralDeCoordinacionAutonomicaYLocal

example : resolucionAplicable .pasivoFinanciero = .secretariaGeneralDelTesoro := rfl
example : resolucionAplicable .avalOGarantiaPublica =
    .secretariaGeneralDeCoordinacionAutonomicaYLocal := rfl

/-- [TRLRHL 48 bis.3] Los pasivos no se rigen por la resolución de coordinación autonómica: cada
instrumento tiene su resolución. -/
theorem el_pasivo_no_se_rige_por_la_resolucion_de_coordinacion :
    resolucionAplicable .pasivoFinanciero ≠ .secretariaGeneralDeCoordinacionAutonomicaYLocal := by
  decide

/-- [TRLRHL 48 bis.4] Las corporaciones locales velan por la aplicación del principio de prudencia
financiera en el conjunto de su sector público. -/
def velaPorLaPrudenciaEnTodoSuSectorPublico : Bool := true

theorem la_prudencia_alcanza_a_todo_el_sector_publico :
    velaPorLaPrudenciaEnTodoSuSectorPublico = true := rfl

/-- [TRLRHL 48 bis.5] La formalización de avales, reavales u otras garantías públicas que no se ajusten
al principio de prudencia financiera precisa autorización del órgano con la tutela financiera. -/
def precisaAutorizacion (esAvalOMedidaDeApoyo seAjustaAlPrincipio : Bool) : Bool :=
  esAvalOMedidaDeApoyo && !seAjustaAlPrincipio

example : precisaAutorizacion true false = true := by decide
example : precisaAutorizacion true true = false := by decide
example : precisaAutorizacion false false = false := by decide

/-- [TRLRHL 48 bis.5] Un aval que respeta el principio de prudencia no necesita autorización. -/
theorem el_aval_conforme_no_precisa_autorizacion :
    precisaAutorizacion true true = false := rfl

/-- [TRLRHL 48 bis.5] Uno que no lo respeta sí. -/
theorem el_aval_disconforme_precisa_autorizacion :
    precisaAutorizacion true false = true := rfl

/-- [TRLRHL 49.1] Pueden acudir al crédito, para financiar inversiones o sustituir operaciones
preexistentes, los entes que presten servicios o produzcan bienes que no se financien mayoritariamente
con ingresos de mercado. -/
def puedeAcudirAlCredito (finesDeInversionOSustitucion seFinanciaMayoritariamenteConIngresosDeMercado :
    Bool) : Bool :=
  finesDeInversionOSustitucion && !seFinanciaMayoritariamenteConIngresosDeMercado

example : puedeAcudirAlCredito true false = true := by decide
example : puedeAcudirAlCredito true true = false := by decide
example : puedeAcudirAlCredito false false = false := by decide

/-- [TRLRHL 49.1] Un ente que se financia mayoritariamente con ingresos de mercado no puede acudir al
crédito por esta vía, aunque el fin sea una inversión. -/
theorem el_ente_de_mercado_no_acude_al_credito :
    puedeAcudirAlCredito true true = false := rfl

/-- [TRLRHL 49.3] La deuda pública de las entidades locales y los títulos-valores de carácter
equivalente gozan de los mismos beneficios y condiciones que la deuda pública emitida del Estado. -/
def mismaCondicionQueLaDeudaDelEstado : Bool := true

theorem la_deuda_local_se_iguala_a_la_del_estado : mismaCondicionQueLaDeudaDelEstado = true := rfl

/-- [TRLRHL 49.4] Instrumentos de crédito que el art. 49.4 contrapone para los casos excepcionales de
los arts. 177.5 y 193.2. -/
inductive InstrumentoDeCredito where
  /-- Préstamo o crédito concertado con una entidad financiera ([TRLRHL 49.4]). -/
  | prestamoConEntidadFinanciera
  /-- Emisión pública de deuda ([TRLRHL 49.2.a)]). -/
  | emisionDeDeudaPublica
  deriving Repr, DecidableEq

/-- [TRLRHL 49.4] En los casos excepcionales de los arts. 177.5 y 193.2 el crédito sólo puede
instrumentarse mediante préstamos o créditos concertados con entidades financieras; la emisión de
deuda pública queda excluida. -/
def admisibleEnLosCasosExcepcionales : InstrumentoDeCredito → Bool
  | .prestamoConEntidadFinanciera => true
  | .emisionDeDeudaPublica => false

example : admisibleEnLosCasosExcepcionales .prestamoConEntidadFinanciera = true := by decide
example : admisibleEnLosCasosExcepcionales .emisionDeDeudaPublica = false := by decide

/-- [TRLRHL 49.4] El instrumento admitido es el préstamo con entidad financiera. -/
theorem en_los_casos_excepcionales_solo_hay_prestamo :
    admisibleEnLosCasosExcepcionales .prestamoConEntidadFinanciera = true := rfl

/-- [TRLRHL 49.4] En esos casos excepcionales no cabe acudir a la emisión de deuda pública, aunque
sea una modalidad del art. 49.2. -/
theorem en_los_casos_excepcionales_no_hay_deuda_publica :
    admisibleEnLosCasosExcepcionales .emisionDeDeudaPublica = false := rfl

/-- [TRLRHL 49.6] La corporación puede conceder su aval, de forma individualizada para cada operación,
a las operaciones de crédito que concierten personas o entidades con las que contrate obras o servicios
o que exploten concesiones que hayan de revertir a la entidad. -/
def admiteAvalAContratistasYConcesionarios : Bool := true

theorem el_aval_a_contratistas_esta_previsto : admiteAvalAContratistasYConcesionarios = true := rfl

/-- [TRLRHL 49.7] Una corporación puede avalar a sociedades mercantiles participadas por personas o
entidades privadas en las que tenga una cuota de participación no inferior al 30 por ciento. -/
def puedeAvalarSociedadParticipada (participacion : PuntosBasicos) : Bool :=
  3000 ≤ participacion

/-- [TRLRHL 49.7] El aval no puede garantizar un porcentaje del crédito superior al de la participación
en la sociedad: el porcentaje máximo garantizado es la participación. -/
def porcentajeMaximoGarantizado (participacion : PuntosBasicos) : PuntosBasicos :=
  participacion

example : puedeAvalarSociedadParticipada 3000 = true := by decide
example : puedeAvalarSociedadParticipada 2999 = false := by decide

/-- [TRLRHL 49.7] Con el 30 por ciento justo se puede avalar; con menos, no. -/
theorem el_treinta_por_ciento_basta_para_avalar :
    puedeAvalarSociedadParticipada 3000 = true ∧ puedeAvalarSociedadParticipada 2999 = false := by
  decide

/-- [TRLRHL 49.7] El aval no puede cubrir más que la participación: con el 30 por ciento no se avala el
100 por ciento del crédito. -/
theorem el_aval_del_treinta_por_ciento_no_cubre_el_cien :
    porcentajeMaximoGarantizado 3000 ≠ 10000 := by
  decide

/-- [TRLRHL 49.8] El importe del préstamo garantizado no puede ser superior al que hubiera supuesto la
financiación directa mediante crédito de la obra o del servicio por la propia entidad: el aval respeta
el límite si el importe garantizado no supera esa financiación directa. La operación está además
sometida a fiscalización previa. -/
def respetaElLimiteDelAval (importeGarantizado financiacionDirecta : Centimos) : Bool :=
  importeGarantizado ≤ financiacionDirecta

example : respetaElLimiteDelAval (euros 800) (euros 1000) = true := by decide
example : respetaElLimiteDelAval (euros 1000) (euros 1000) = true := by decide
example : respetaElLimiteDelAval (euros 1000001) (euros 1000000) = false := by decide

/-- [TRLRHL 49.8] El aval no puede superar lo que costaría la financiación directa: la diferencia es
precisamente lo que el precepto prohíbe. -/
theorem el_aval_no_supera_la_financiacion_directa (garantizado directa : Centimos)
    (h : directa < garantizado) : respetaElLimiteDelAval garantizado directa = false := by
  unfold respetaElLimiteDelAval
  exact decide_eq_false (Nat.not_le.mpr h)

/-- [TRLRHL 49.8] Un aval de 1.000.001 euros frente a una financiación directa de 1.000.000 euros no
respeta el límite: sobra un euro. -/
theorem un_euro_de_mas_ya_no_respeta_el_limite :
    respetaElLimiteDelAval (euros 1000001) (euros 1000000) = false := by
  decide

/-- [TRLRHL 50] La concertación de cualquiera de las modalidades de crédito, excepto la del art. 149,
requiere que la entidad disponga del presupuesto aprobado para el ejercicio en curso. -/
def requierePresupuestoAprobado (presupuestoProrrogado : Bool) : Bool :=
  !presupuestoProrrogado

example : requierePresupuestoAprobado false = true := by decide
example : requierePresupuestoAprobado true = false := by decide

/-- [TRLRHL 50] Con el presupuesto aprobado se puede concertar; en prórroga, sólo las dos modalidades
excepcionales del precepto. -/
def admiteConcertacionConPresupuesto (presupuestoAprobado esModalidadExcepcionalDeProrroga : Bool) :
    Bool :=
  presupuestoAprobado || esModalidadExcepcionalDeProrroga

/-- [TRLRHL 50] Las modalidades excepcionales en prórroga: operaciones de tesorería dentro de los
límites y crédito a largo plazo para inversiones vinculadas a modificaciones de crédito. -/
inductive SupuestoDeProrroga where
  /-- Operación de tesorería dentro de los límites, reembolsada y justificada ([TRLRHL 50.a)]). -/
  | operacionDeTesoreria
  /-- Crédito a largo plazo para inversiones vinculadas a modificaciones de crédito tramitadas conforme
  al art. 177 ([TRLRHL 50.b)]). -/
  | creditoParaInversionesVinculadas
  deriving Repr, DecidableEq

/-- [TRLRHL 50] Los dos supuestos de prórroga son excepcionales y tasados. -/
def SupuestoDeProrroga.esExcepcionalDelPrecepto : SupuestoDeProrroga → Bool
  | .operacionDeTesoreria => true
  | .creditoParaInversionesVinculadas => true

theorem la_operacion_de_tesoreria_cabe_en_prorroga :
    SupuestoDeProrroga.operacionDeTesoreria.esExcepcionalDelPrecepto = true := rfl

/-- [TRLRHL 51] Plazo máximo del crédito a corto plazo para atender necesidades transitorias de
tesorería: un año. -/
def plazoMaximoDelCreditoACortoPlazo : Plazo := Plazo.anios 1

/-- [TRLRHL 51.a)] [TRLRHL 51.b)] [TRLRHL 51.c)] Modalidades que tienen la consideración de operaciones
de crédito a corto plazo. -/
inductive ModalidadACortoPlazo where
  /-- Los anticipos percibidos de entidades financieras a cuenta de los productos recaudatorios de los
  impuestos devengados y liquidados por padrón o matrícula ([TRLRHL 51.a)]). -/
  | anticipoAPlazonDeLaRecaudacion
  /-- Los préstamos y créditos para cubrir desfases transitorios de tesorería ([TRLRHL 51.b)]). -/
  | prestamoParaDesfaseDeTesoreria
  /-- Las emisiones de deuda por plazo no superior a un año ([TRLRHL 51.c)]). -/
  | emisionDeDeudaHastaUnAnio
  deriving Repr, DecidableEq

/-- [TRLRHL 51] Las tres modalidades son operaciones de crédito a corto plazo y quedan sujetas al tope
del 30 por ciento. -/
def ModalidadACortoPlazo.esCortoPlazo : ModalidadACortoPlazo → Bool
  | .anticipoAPlazonDeLaRecaudacion => true
  | .prestamoParaDesfaseDeTesoreria => true
  | .emisionDeDeudaHastaUnAnio => true

theorem la_emision_a_un_anio_es_credito_a_corto_plazo :
    ModalidadACortoPlazo.emisionDeDeudaHastaUnAnio.esCortoPlazo = true := rfl

/-- [TRLRHL 51] Tope del crédito a corto plazo: el 30 por ciento de los ingresos liquidados por
operaciones corrientes en el ejercicio anterior. -/
def limiteDelCreditoACortoPlazo (ingresosLiquidadosPorOperacionesCorrientes : Centimos) : Centimos :=
  aplicarPuntosBasicos ingresosLiquidadosPorOperacionesCorrientes 3000

example : limiteDelCreditoACortoPlazo (euros 1000000) = euros 300000 := by decide
example : limiteDelCreditoACortoPlazo (euros 1000000) = euros 300000 := rfl

/-- [TRLRHL 51] El crédito a corto plazo no puede superar el 30 por ciento de los ingresos corrientes
liquidados del ejercicio anterior. -/
def respetaElLimiteDelCreditoACortoPlazo (importe ingresosCorrientes : Centimos) : Prop :=
  importe ≤ limiteDelCreditoACortoPlazo ingresosCorrientes

instance (importe ingresosCorrientes : Centimos) :
    Decidable (respetaElLimiteDelCreditoACortoPlazo importe ingresosCorrientes) :=
  inferInstanceAs (Decidable (importe ≤ limiteDelCreditoACortoPlazo ingresosCorrientes))

example : respetaElLimiteDelCreditoACortoPlazo (euros 300000) (euros 1000000) := by decide
example : ¬ respetaElLimiteDelCreditoACortoPlazo (euros 300001) (euros 1000000) := by decide

/-- [TRLRHL 51] Un céntimo por encima del 30 por ciento ya rompe el límite del crédito a corto plazo. -/
theorem un_centimo_de_mas_rompe_el_limite :
    ¬ respetaElLimiteDelCreditoACortoPlazo (euros 300001) (euros 1000000) := by
  decide

/-- [TRLRHL 51] El límite no depende del plazo: la operación a un año no puede pasar del 30 por ciento. -/
theorem el_limite_del_corto_plazo_no_depende_del_plazo (importe ingresos : Centimos)
    (h : limiteDelCreditoACortoPlazo ingresos < importe) :
    ¬ respetaElLimiteDelCreditoACortoPlazo importe ingresos :=
  Nat.not_le_of_gt h

/-- [TRLRHL 52.2] Tope del crédito a largo plazo que puede concertar el presidente dentro de cada
ejercicio: el 10 por ciento de los recursos de carácter ordinario previstos en el presupuesto. -/
def limiteDelPresidenteEnLargoPlazo (recursosOrdinariosPrevistos : Centimos) : Centimos :=
  aplicarPuntosBasicos recursosOrdinariosPrevistos 1000

/-- [TRLRHL 52.2] Tope del crédito a corto plazo que puede concertar el presidente: el 15 por ciento de
los recursos corrientes liquidados en el ejercicio anterior. -/
def limiteDelPresidenteEnCortoPlazo (recursosCorrientesLiquidados : Centimos) : Centimos :=
  aplicarPuntosBasicos recursosCorrientesLiquidados 1500

example : limiteDelPresidenteEnLargoPlazo (euros 1000000) = euros 100000 := by decide
example : limiteDelPresidenteEnCortoPlazo (euros 1000000) = euros 150000 := by decide

/-- [TRLRHL 52.2] Hasta los topes, concierta el presidente; una vez superados, aprueba el Pleno. -/
def competeAlPresidente (importeAcumulado limite : Centimos) : Bool :=
  importeAcumulado ≤ limite

/-- [TRLRHL 52.2] Superados los topes, la aprobación corresponde al Pleno. -/
def competeAlPleno (importeAcumulado limite : Centimos) : Bool :=
  !competeAlPresidente importeAcumulado limite

example : competeAlPresidente (euros 100000) (euros 100000) = true := by decide
example : competeAlPleno (euros 100001) (euros 100000) = true := by decide

/-- [TRLRHL 52.2] Por encima del tope no decide el presidente: decide el Pleno. -/
theorem por_encima_del_tope_decide_el_pleno (importe limite : Centimos)
    (h : limite < importe) : competeAlPresidente importe limite = false := by
  simp [competeAlPresidente]
  exact h

/-- [TRLRHL 53.1] Es negativo el ahorro neto —diferencia entre los derechos liquidados por los
capítulos 1 a 5 y las obligaciones reconocidas por los capítulos 1, 2 y 4, minorada en una anualidad
teórica de amortización de la operación y de cada préstamo pendiente de reembolso—.

Simplificación: el ahorro neto se recibe ya calculado; el modelo no reconstruye la liquidación del
presupuesto.
Caso: un ahorro neto de −1 céntimo obliga a autorización y a plan de saneamiento; uno de 0 no.
Fuente: art. 53.1 TRLRHL, que define el ahorro neto a partir de los capítulos 1 a 5 de ingresos y 1,
2 y 4 de gastos. -/
def ahorroNetoNegativo (ahorroNeto : Saldo) : Bool :=
  ahorroNeto < 0

example : ahorroNetoNegativo (-1) = true := by decide
example : ahorroNetoNegativo 0 = false := by decide
example : ahorroNetoNegativo 500 = false := by decide

/-- [TRLRHL 53.1] Con ahorro neto negativo no se puede concertar crédito a largo plazo ni conceder
avales sin autorización del órgano de tutela financiera. -/
def precisaAutorizacionPorAhorroNeto (ahorroNeto : Saldo) : Bool :=
  ahorroNetoNegativo ahorroNeto

/-- [TRLRHL 53.1] Plazo máximo del plan de saneamiento financiero que acompaña a la solicitud: tres
años. -/
def plazoDelPlanDeSaneamiento : Plazo := Plazo.anios 3

/-- [TRLRHL 53.1] Con ahorro neto negativo, el Pleno aprueba un plan de saneamiento y se presenta con
la solicitud de autorización. -/
def exigePlanDeSaneamiento (ahorroNeto : Saldo) : Bool :=
  ahorroNetoNegativo ahorroNeto

theorem con_ahorro_negativo_hay_autorizacion_y_plan :
    precisaAutorizacionPorAhorroNeto (-1) = true ∧ exigePlanDeSaneamiento (-1) = true := by
  decide

/-- [TRLRHL 53.1] Con ahorro neto positivo o cero no hay ni autorización ni plan por esta causa. -/
theorem con_ahorro_no_negativo_no_hay_plan (s : Saldo) (h : ahorroNetoNegativo s = false) :
    exigePlanDeSaneamiento s = false := by
  simpa [exigePlanDeSaneamiento] using h

/-- [TRLRHL 53.2] Tope del capital vivo: el 110 por ciento de los ingresos corrientes liquidados o
devengados en el ejercicio inmediatamente anterior. -/
def limiteDelCapitalVivo (ingresosCorrientes : Centimos) : Centimos :=
  aplicarPuntosBasicos ingresosCorrientes 11000

example : limiteDelCapitalVivo (euros 1000000) = euros 1100000 := by decide

/-- [TRLRHL 53.2] Superar el 110 por ciento del capital vivo exige autorización, incluido el riesgo
deducido de los avales. -/
def excedeElLimiteDelCapitalVivo (capitalVivo ingresosCorrientes : Centimos) : Prop :=
  limiteDelCapitalVivo ingresosCorrientes < capitalVivo

instance (capitalVivo ingresosCorrientes : Centimos) :
    Decidable (excedeElLimiteDelCapitalVivo capitalVivo ingresosCorrientes) :=
  inferInstanceAs (Decidable (limiteDelCapitalVivo ingresosCorrientes < capitalVivo))

example : excedeElLimiteDelCapitalVivo (euros 1100001) (euros 1000000) := by decide
example : ¬ excedeElLimiteDelCapitalVivo (euros 1100000) (euros 1000000) := by decide

/-- [TRLRHL 53.2] Justo en el 110 por ciento no hay exceso; un céntimo más, sí. -/
theorem el_110_por_ciento_es_el_tope_del_capital_vivo :
    ¬ excedeElLimiteDelCapitalVivo (limiteDelCapitalVivo (euros 1000000)) (euros 1000000) ∧
      excedeElLimiteDelCapitalVivo (limiteDelCapitalVivo (euros 1000000) + 1) (euros 1000000) := by
  decide

/-- [TRLRHL 53.4] Las entidades locales de más de 200.000 habitantes pueden sustituir las autorizaciones
por la presentación de un escenario de consolidación presupuestaria. -/
def puedeSustituirPorEscenarioDeConsolidacion (poblacion : Nat) : Bool :=
  200000 < poblacion

example : puedeSustituirPorEscenarioDeConsolidacion 200000 = false := by decide
example : puedeSustituirPorEscenarioDeConsolidacion 200001 = true := by decide

/-- [TRLRHL 53.4] Con 200.000 habitantes exactos no hay opción de escenario: el precepto dice «más de
200.000». -/
theorem doscientos_mil_habitantes_no_bastan :
    puedeSustituirPorEscenarioDeConsolidacion 200000 = false := rfl

/-- [TRLRHL 53.5] Es financiación exterior la formalizada en el exterior o con entidades no residentes,
salvo las operaciones denominadas en euros realizadas dentro del espacio territorial de los países de
la Unión Europea y con entidades financieras residentes en alguno de ellos. -/
def esFinanciacionExterior (enElExteriorOConEntidadNoResidente denominadaEnEurosYDentroDeLaUnionEuropea :
    Bool) : Bool :=
  enElExteriorOConEntidadNoResidente && !denominadaEnEurosYDentroDeLaUnionEuropea

/-- [TRLRHL 53.5] Las operaciones de crédito a corto y largo plazo que se formalicen en el exterior o con
entidades no residentes, y las que se instrumenten mediante emisiones de deuda, precisan autorización
del Ministerio de Hacienda. -/
def precisaAutorizacionDelMinisterio (esFinanciacionExterior esEmisionDeDeuda : Bool) : Bool :=
  esFinanciacionExterior || esEmisionDeDeuda

example : esFinanciacionExterior true false = true := by decide
example : esFinanciacionExterior true true = false := by decide
example : precisaAutorizacionDelMinisterio false true = true := by decide

/-- [TRLRHL 53.5] Una operación en euros dentro de la Unión Europea con entidad residente no es
financiación exterior; una emisión de deuda sí precisa autorización en todo caso. -/
theorem la_operacion_en_euros_dentro_de_la_union_no_es_exterior :
    esFinanciacionExterior true true = false ∧ precisaAutorizacionDelMinisterio false true = true := by
  decide

/-- [TRLRHL 53.9] Las Leyes de Presupuestos Generales del Estado pueden fijar anualmente límites de
acceso al crédito de las entidades locales. -/
def admiteLimitesAnualesDeAccesoAlCredito : Bool := true

theorem los_presupuestos_pueden_limitar_el_acceso_al_credito :
    admiteLimitesAnualesDeAccesoAlCredito = true := rfl

/-- [TRLRHL 54] Los organismos autónomos y los entes y sociedades mercantiles dependientes precisan la
previa autorización del Pleno de la corporación e informe de la Intervención para concertar operaciones
de crédito a largo plazo. -/
def precisaAutorizacionDelPleno (esOrganismoAutonomoOSociedadDependiente : Bool) : Bool :=
  esOrganismoAutonomoOSociedadDependiente

/-- [TRLRHL 54] El informe de la Intervención es en todo caso exigible. -/
def exigeInformeDeLaIntervencion : Bool := true

example : precisaAutorizacionDelPleno true = true := by decide
example : precisaAutorizacionDelPleno false = false := by decide

/-- [TRLRHL 54] La operación del organismo autónomo exige autorización del Pleno e informe de la
Intervención; la de la propia entidad no pasa por el Pleno por este precepto. -/
theorem el_organismo_autonomo_pasa_por_el_pleno :
    precisaAutorizacionDelPleno true = true ∧ exigeInformeDeLaIntervencion = true := ⟨rfl, rfl⟩

/-- [TRLRHL 55.1] Sujetos que remiten datos a la central de información de riesgos del Ministerio de
Hacienda. -/
inductive SujetoObligadoAInformar where
  /-- Los bancos, cajas de ahorros y demás entidades financieras ([TRLRHL 55.1]). -/
  | entidadesFinancieras
  /-- Las distintas Administraciones públicas ([TRLRHL 55.1]). -/
  | administracionesPublicas
  /-- Las corporaciones locales, sobre el resto de su endeudamiento y cargas financieras
  ([TRLRHL 55.4]). -/
  | corporacionesLocales
  deriving Repr, DecidableEq

/-- [TRLRHL 55.1] [TRLRHL 55.4] Los tres sujetos están obligados a informar. -/
def SujetoObligadoAInformar.debeInformar : SujetoObligadoAInformar → Bool
  | .entidadesFinancieras => true
  | .administracionesPublicas => true
  | .corporacionesLocales => true

theorem la_corporacion_local_informa_de_su_endeudamiento :
    SujetoObligadoAInformar.corporacionesLocales.debeInformar = true := rfl

/-! ## Arts. 56 a 58. Recursos de los municipios y remisión -/

/-- [TRLRHL 56] La hacienda de los municipios está constituida por los recursos enumerados en el
art. 2, en los términos y con las especialidades del título II. -/
def recursosDeLosMunicipios : List Recurso :=
  [.patrimonioYDerechoPrivado, .tributosPropiosYRecargos, .participacionesEnTributos, .subvenciones,
    .preciosPublicos, .operacionesDeCredito, .multasYSanciones, .otrasPrestacionesDeDerechoPublico]

theorem los_municipios_tienen_la_misma_enumeracion_de_recursos (r : Recurso) :
    r ∈ recursosDeLosMunicipios := by
  cases r <;> simp [recursosDeLosMunicipios]

/-- [TRLRHL 57] Norma a la que remite el régimen de las tasas municipales: la sección 3.ª del capítulo
III del título I. -/
def seccionDeLasTasasMunicipales : Nat := 3

/-- [TRLRHL 58] Norma a la que remite el régimen de las contribuciones especiales municipales: la
sección 4.ª del capítulo III del título I. -/
def seccionDeLasContribucionesEspecialesMunicipales : Nat := 4

/-- [TRLRHL 57] [TRLRHL 58] Los ayuntamientos pueden establecer y exigir tasas y contribuciones
especiales «según las normas contenidas» en las secciones 3.ª y 4.ª: la habilitación no les permite
apartarse de ellas. -/
def puedeElAyuntamientoApartarseDelRegimenGeneral : Bool := false

theorem los_ayuntamientos_no_se_apartan_del_regimen_general :
    puedeElAyuntamientoApartarseDelRegimenGeneral = false := rfl

/-- [TRLRHL 57] El régimen municipal de tasas es el de la sección 3.ª, no otro: la remisión cierra la
posibilidad de regular la tasa municipal fuera de ese régimen. -/
theorem la_tasa_municipal_sigue_la_seccion_tercera :
    seccionDeLasTasasMunicipales = 3 ∧ puedeElAyuntamientoApartarseDelRegimenGeneral = false :=
  ⟨rfl, rfl⟩

/-- [TRLRHL 58] El régimen municipal de contribuciones especiales es el de la sección 4.ª. -/
theorem la_contribucion_municipal_sigue_la_seccion_cuarta :
    seccionDeLasContribucionesEspecialesMunicipales = 4 := rfl

end LeyEspanola.HaciendasLocales.TasasYContribuciones
