import LeyEspanola.IRPF.Tipos

/-!
# Rentas en especie: concepto, exclusiones, exenciones y valoración (arts. 42 y 43 LIRPF) y
disposición transitoria vigésima cuarta

Formaliza el capítulo III del título IV de la Ley 35/2006, de 28 de noviembre, del Impuesto sobre la
Renta de las Personas Físicas, sobre el texto consolidado de `fuentes/es/BOE-A-2006-20764.md`
(BOE-A-2006-20764, última actualización del BOE de 25 de noviembre de 2026) y, en lo que la ley
remite al reglamento, sobre el texto consolidado de `fuentes/es/BOE-A-2007-6820.md`
(BOE-A-2007-6820, Real Decreto 439/2007). Los importes van en céntimos de euro
(`LeyEspanola.IRPF.Centimos`) y las divisiones truncan, como en `LeyEspanola.IRPF.Tipos`.

Se formaliza:

* [LIRPF 42.1] el concepto de renta en especie —utilización, consumo u obtención, para fines
  particulares, de bienes, derechos o servicios de forma gratuita o por precio inferior al normal de
  mercado, «aun cuando no supongan un gasto real para quien las conceda»— y la exclusión de la
  mediación en el pago: si el pagador entrega importes en metálico para que el contribuyente adquiera
  los bienes, derechos o servicios, la renta es dineraria;
* [LIRPF 42.2] los supuestos que no tienen la consideración de rendimientos del trabajo en especie,
  con sus dos letras: [LIRPF 42.2.a] cantidades destinadas a la actualización, capacitación o
  reciclaje del personal empleado cuando vengan exigidas por el desarrollo de sus actividades o las
  características de los puestos de trabajo, y [LIRPF 42.2.b] primas o cuotas de seguro de accidente
  laboral o de responsabilidad civil del trabajador;
* [LIRPF 42.3.a] la exención de las entregas a precios rebajados en cantinas, comedores de empresa y
  economatos de carácter social, con las fórmulas indirectas limitadas a 11 euros diarios
  ([RIRPF 45.2.1.º]), los días hábiles y la exclusión de los días con dieta por manutención
  exceptuada ([RIRPF 45.1]);
* [LIRPF 42.3.b] la utilización de bienes destinados a los servicios sociales y culturales del
  personal empleado y, en particular, la guardería —primer ciclo de educación infantil— con locales
  homologados o tercero autorizado;
* [LIRPF 42.3.c] las primas o cuotas de seguro de enfermedad, con los requisitos del número 1.º
  (cobertura del propio trabajador, que puede alcanzar al cónyuge y descendientes) y los límites del
  número 2.º (500 euros anuales por persona y 1.500 euros para cada persona con discapacidad), y el
  exceso como retribución en especie;
* [LIRPF 42.3.d] la prestación gratuita o a precio inferior al de mercado del servicio de educación
  preescolar, infantil, primaria, secundaria obligatoria, bachillerato y formación profesional por
  centros autorizados a los hijos de los empleados;
* [LIRPF 42.3.e] las cantidades satisfechas a las entidades del servicio público de transporte
  colectivo de viajeros para el desplazamiento entre residencia y centro de trabajo, con el límite de
  1.500 euros anuales por trabajador y las fórmulas indirectas de pago ([RIRPF 46 bis.1.2.º]:
  136,36 euros mensuales; [RIRPF 46 bis.2]: fórmulas incumplidoras);
* [LIRPF 42.3.f] la entrega de acciones o participaciones de la propia empresa o del grupo, con el
  límite de 12.000 euros anuales por trabajador si la oferta se hace en las mismas condiciones para
  todos los trabajadores, y el límite de 50.000 euros anuales para las empresas emergentes de la Ley
  28/2022 —con política retributiva general, contribución a la participación y exigencia de los
  requisitos de empresa emergente en el momento de la concesión de la opción—, junto con los
  requisitos reglamentarios de participación no superior al 5 por ciento ([RIRPF 43.2.2.º]) y de
  mantenimiento de los títulos durante tres años con autoliquidación complementaria si se incumple
  ([RIRPF 43.2.3.º]);
* [LIRPF 43.1] la valoración por el valor normal de mercado con las especialidades del número 1.º:
  vivienda propiedad del pagador al 10 por ciento del valor catastral, al 5 por ciento si los valores
  catastrales se revisaron en el período impositivo o en los diez anteriores, y al 5 por ciento sobre
  el 50 por ciento del mayor de los valores comprobado y de adquisición cuando no hay valor catastral
  notificado ([LIRPF 43.1.1.º.a]), con el tope del 10 por ciento de las restantes contraprestaciones
  del trabajo; vehículos —entrega por el coste de adquisición con tributos incluidos y uso por el 20
  por ciento anual de ese coste o del valor de mercado del vehículo nuevo— con las reducciones por
  eficiencia energética del 15, 20 y 30 por ciento y sus límites de emisiones y de valor
  ([LIRPF 43.1.1.º.b], [RIRPF 48 bis]) y la regla del uso y posterior entrega
  ([LIRPF 43.1.1.º.b]); préstamos a tipo inferior al legal del dinero por la diferencia de intereses
  ([LIRPF 43.1.1.º.c]); manutención, hospedaje, viajes, seguros, estudios y vivienda no propiedad del
  pagador por el coste para el pagador con tributos, con el suelo de la letra a) para la vivienda
  ([LIRPF 43.1.1.º.d]); planes de pensiones, compromisos por pensiones de la DA 1.ª del texto
  refundido de la Ley de Regulación de los Planes y Fondos de Pensiones y seguros de dependencia por
  su importe ([LIRPF 43.1.1.º.e]); el precio ofertado al público del art. 60 del TRLGDCU con los
  descuentos ordinarios o comunes como mínimo de valoración para las empresas que tienen esa
  actividad como habitual y la reducción de hasta el 30 por ciento en la cesión de uso de vehículos
  eficientes ([LIRPF 43.1.1.º.f]); las acciones de empresa emergente por el valor
  suscrito por un tercero independiente en la última ampliación del año anterior o, en su defecto,
  por el de mercado en el momento de la entrega ([LIRPF 43.1.1.º.g]); y la remisión de las ganancias
  patrimoniales en especie a los arts. 34 y 37 ([LIRPF 43.1.2.º]);
* [LIRPF 43.2] la adición del ingreso a cuenta al valor de la renta en especie, salvo que su importe
  se hubiera repercutido al perceptor;
* [LIRPF DT24] el régimen transitorio de la valoración de la vivienda no propiedad del pagador: solo
  durante el período impositivo 2013 y solo si la entidad empleadora ya venía satisfaciendo esos
  rendimientos con anterioridad a 4 de octubre de 2012, con opción por la redacción vigente a 31 de
  diciembre de 2012.

No formalizado:

- [RIRPF 47] no formalizado: los derechos especiales de contenido económico que se reserven los
  fundadores o promotores de una sociedad como remuneración de servicios personales, cuando consistan
  en un porcentaje sobre los beneficios, se valoran «como mínimo» en el 35 por ciento del valor
  equivalente de capital social que permita la misma participación en los beneficios. El valor de ese
  capital social es un dato que no fijan la ley ni el reglamento, de modo que el módulo no puede
  comprobar la valoración mínima.

Simplificaciones:

* El módulo no fija la redacción del art. 43.1.1.º a) vigente a 31 de diciembre de 2012, que no está
  en el texto consolidado de 2026: la valoración transitoria de la DT 24.ª se recibe como importe
  (`valoracionRedaccion2012`), de modo que el modelo comprueba la elegibilidad del régimen y no su
  aritmética.
  Caso: una entidad que venía satisfaciendo la vivienda desde 2010 y opta por la redacción anterior
  recibe la valoración de 2012 tal cual; una que empezó en 2013 no puede optar y se queda con la
  valoración de la letra d).
  Fuente: LIRPF DT 24.ª (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764),
  que remite a la redacción «en vigor a 31 de diciembre de 2012», y Ley 16/2012, art. 4.3, que la
  introduce (BOE-A-2012-15650).
* El texto consolidado del art. 42.2 solo numera las letras a) y b); los supuestos de las letras c) a
  h) que citan las notas de consolidación (por ejemplo la letra h) añadida por el Real Decreto-ley
  6/2010) ya no figuran en el precepto, de modo que el módulo tiene exactamente dos exclusiones.
  Caso: la entrega de un vehículo para uso particular no encaja en ninguna de las dos letras
  vigentes y es renta en especie; si se mantuvieran las exclusiones históricas de la letra h) el
  resultado podría ser el contrario.
  Fuente: LIRPF art. 42.2 (texto consolidado de 25/11/2026), que solo enumera a) y b) pese a las
  notas de consolidación del RDL 6/2010 y de la Ley 26/2014.
* Los importes que la ley remite a «los términos y condiciones que se determinen reglamentariamente»
  —los 11 euros diarios de las fórmulas indirectas de comida y los tramos del 15, 20 y 30 por ciento
  de los vehículos eficientes— se toman de los artículos 45 y 48 bis del Reglamento, verificados en
  `fuentes/es/BOE-A-2007-6820.md`; lo que la LIRPF deja abierto («hasta un 30 por ciento») se modela
  como el tramo reglamentario que corresponde a cada vehículo.
  Caso: un vales-comida de 13 euros diarios deja 2 euros gravados por día y un eléctrico de batería
  de 50.000 euros obtiene el 30 por ciento de reducción.
  Fuente: RIRPF arts. 45.2.1.º y 48 bis (texto consolidado,
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820).
* La condición de empresa emergente de la Ley 28/2022 y el grado de discapacidad se reciben como
  datos, porque su acreditación depende de otras normas (la propia Ley 28/2022 y el reconocimiento
  administrativo del grado).
  Caso: una sociedad con certificación de empresa emergente entrega 40.000 euros en acciones: se
  aplica el límite de 50.000; sin la certificación, el mismo hecho queda exento solo hasta 12.000.
  Fuente: LIRPF art. 42.3.f), párrafo segundo, y Ley 28/2022, de 21 de diciembre, de fomento del
  ecosistema de las empresas emergentes (BOE-A-2022-21739).
* [LIRPF 42.3.a] La letra a) exime las entregas «de productos a precios rebajados» en cantinas o
  comedores de empresa y economatos de carácter social; `Comida` recibe la fórmula y el importe
  diario, pero no el precio normal de mercado, de modo que presupone que la entrega es a precio
  rebajado y no comprueba la rebaja.
  Caso: un economato de carácter social que vende al precio de mercado, sin rebaja alguna, no realiza
  una entrega «a precios rebajados» y no hay renta en especie que eximir; el modelo, si recibe esos
  12 euros diarios como importe de la comida con fórmula directa, los declararía exentos por entero.
  Fuente: LIRPF art. 42.3.a) (texto consolidado de 25/11/2026, BOE-A-2006-20764), que condiciona la
  exención a los «productos a precios rebajados».

Interpretaciones:

* El art. 42.3.c).2.º fija 500 euros por persona «o» 1.500 euros para cada persona con discapacidad.
  Se adopta la lectura sustitutiva (1.500 euros y no 500 más 1.500) y la acumulativa queda en
  `Criterios.limiteSeguroEnfermedadDiscapacidad`.
  Caso: un trabajador con discapacidad del 33 por ciento con 1.800 euros de primas: con la lectura
  adoptada están exentos 1.500 euros y 300 quedan gravados; con la acumulativa, los 1.800.
  Fuente: LIRPF art. 42.3.c).2.º y RIRPF art. 46.2, que enuncian el límite del segundo supuesto con
  la conjunción «o» y no acumulan ambos.
* El tope del 10 por ciento de las restantes contraprestaciones del art. 43.1.1.º a) se aplica a la
  valoración de la vivienda y el ingreso a cuenta del art. 43.2 se añade después. La otra lectura
  —aplicar el tope al valor ya incrementado— queda en
  `Criterios.topeRestantesContraprestacionesIncluyeIngresoACuenta`.
  Caso: vivienda valorada en 15.000 euros con un tope de 10.000 y un ingreso a cuenta de 2.000 no
  repercutido: con la lectura adoptada la renta computable es 12.000 euros; con la otra, 10.000.
  Fuente: LIRPF art. 43.1.1.º a), párrafo cuarto, y art. 43.2, que dice que el ingreso a cuenta «se
  adicionará» a «dicho valor», es decir, al ya determinado por el apartado 1.
* El art. 43.1.1.º b) ordena valorar la entrega posterior al uso «teniendo en cuenta la valoración
  resultante del uso anterior». Se adopta la lectura que descuenta lo ya imputado por el uso y la
  otra queda en `Criterios.entregaTrasUsoDescuentaElValorDelUso`.
  Caso: vehículo de 30.000 euros cedido en uso dos años —12.000 euros ya imputados— y entregado
  después: con la lectura adoptada la entrega se valora en 18.000 euros; con la otra, en 30.000.
  Fuente: LIRPF art. 43.1.1.º b), párrafo cuarto (texto consolidado).

Fricción:

* El art. 43.1.1.º d) valora las primas de seguro «sin perjuicio de lo previsto en los párrafos e) y f)
  del apartado 2 del artículo anterior», pero el art. 42.2 vigente solo tiene las letras a) y b): la
  remisión apunta a dos párrafos que ya no existen. Se formaliza la remisión al apartado 2 tal como
  está y no se crean exclusiones que el texto no contiene.
  Caso: las primas de un seguro de enfermedad satisfechas por la empresa se valoran por su coste para el
  pagador conforme a la letra d) —sin perjuicio de la exención del art. 42.3.c)—, porque las letras e) y
  f) que la letra d) invoca no figuran en el apartado 2.
  Fuente: LIRPF arts. 42.2 y 43.1.1.º d) (texto consolidado de 25/11/2026), cuyas notas de consolidación
  acreditan además que el apartado 2 se modificó en 2014 (Ley 26/2014, art. 1.25, Ref.
  BOE-A-2014-12327).

Dudas:

* La DT 24.ª dice que los rendimientos se «podrán seguir valorando» conforme a la redacción anterior,
  sin decir si la opción se ejerce por la entidad o por el contribuyente; el módulo la recibe como
  dato (`optaPorLaRedaccionDe2012`) sin atribuirla.
  Caso: con la misma vivienda y la misma antigüedad, optar por la redacción de 2012 da la valoración
  de entonces y no optar da la de la letra d) vigente.
  Fuente: LIRPF DT 24.ª (texto consolidado), que no identifica al titular de la opción.
-/

namespace LeyEspanola.IRPF.RentasEnEspecie

open LeyEspanola.IRPF

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 42.3.c).2.º: ¿el límite de 1.500 euros por persona con discapacidad se acumula al de 500
  euros (2.000 euros) o lo sustituye? `false` = lo sustituye (lectura adoptada); `true` = se acumula.
  Caso: trabajador con discapacidad del 33 por ciento y 1.800 euros de primas anuales: con `false`
  están exentos 1.500 euros y quedan gravados 300; con `true` están exentos los 1.800.
  Fuente: LIRPF art. 42.3.c).2.º y RIRPF art. 46.2, que enuncian el límite con la conjunción «o» y no
  acumulan ambos (texto consolidado, https://www.boe.es/buscar/act.php?id=BOE-A-2006-20764 y
  https://www.boe.es/buscar/act.php?id=BOE-A-2007-6820). -/
  limiteSeguroEnfermedadDiscapacidad : Bool := false
  /-- Art. 43.1.1.º a) y 43.2: ¿el tope del 10 por ciento de las restantes contraprestaciones se
  aplica al valor ya incrementado con el ingreso a cuenta? `false` = no: el tope limita la valoración
  y el ingreso a cuenta se añade después (lectura adoptada); `true` = sí.
  Caso: vivienda valorada en 15.000 euros, tope de 10.000 y un ingreso a cuenta de 2.000 no
  repercutido: con `false` la renta computable es 12.000 euros; con `true`, 10.000.
  Fuente: LIRPF art. 43.1.1.º a), párrafo cuarto, y art. 43.2 (texto consolidado). -/
  topeRestantesContraprestacionesIncluyeIngresoACuenta : Bool := false
  /-- Art. 43.1.1.º b), párrafo cuarto: en el uso y posterior entrega, ¿la valoración de la entrega
  descuenta lo ya imputado por el uso? `true` = sí (lectura adoptada); `false` = se valora por el
  coste de adquisición íntegro.
  Caso: vehículo de 30.000 euros cedido en uso dos años —12.000 euros ya imputados— y entregado
  después: con `true` la entrega se valora en 18.000 euros; con `false`, en 30.000.
  Fuente: LIRPF art. 43.1.1.º b), párrafo cuarto (texto consolidado). -/
  entregaTrasUsoDescuentaElValorDelUso : Bool := true

/-! ## Utilidades de importes -/

/-- Importe en céntimos a partir de euros enteros y céntimos: `centimos 136 36` = 136,36 €. Se define
aquí porque el módulo solo importa `LeyEspanola.IRPF.Tipos`. -/
def centimos (enteros cts : Centimos) : Centimos := enteros * 100 + cts

/-- Máximo de dos importes en céntimos de euro. -/
def maxCentimos (a b : Centimos) : Centimos := max a b

theorem maxCentimos_le_izquierda (a b : Centimos) : a ≤ maxCentimos a b :=
  Nat.le_max_left a b

theorem maxCentimos_le_derecha (a b : Centimos) : b ≤ maxCentimos a b :=
  Nat.le_max_right a b

theorem minCentimos_le_izquierda (a b : Centimos) : minCentimos a b ≤ a :=
  Nat.min_le_left a b

theorem minCentimos_le_derecha (a b : Centimos) : minCentimos a b ≤ b :=
  Nat.min_le_right a b

/-- Importe que queda sujeto a gravamen una vez descontada la parte exenta. -/
def parteSujeta (importe exencion : Centimos) : Centimos := importe - exencion

theorem parteSujeta_le_importe (importe exencion : Centimos) : parteSujeta importe exencion ≤ importe :=
  Nat.sub_le importe exencion

theorem exencion_mas_parteSujeta (importe exencion : Centimos) (h : exencion ≤ importe) :
    exencion + parteSujeta importe exencion = importe :=
  Nat.add_sub_of_le h

/-! ## Concepto de renta en especie (art. 42.1) -/

/-- Para qué se concede el bien, derecho o servicio (art. 42.1: «para fines particulares»). -/
inductive Fines where
  /-- Fines particulares del perceptor: la concesión entra en el concepto. -/
  | particulares
  /-- Fines de la actividad: no hay utilización para fines particulares. -/
  | deLaActividad
  deriving Repr, DecidableEq

/-- Clases de renta a efectos de la mediación en el pago del art. 42.1, párrafo segundo. -/
inductive NaturalezaRenta where
  /-- No hay renta: la concesión no es para fines particulares o se satisface a precio de mercado. -/
  | noEsRenta
  /-- Renta dineraria: el pagador entrega importes en metálico para que el contribuyente adquiera. -/
  | dineraria
  /-- Renta en especie: utilización, consumo u obtención de bienes, derechos o servicios. -/
  | enEspecie
  deriving Repr, DecidableEq

/-- ¿La naturaleza es renta en especie? -/
def NaturalezaRenta.esEspecie : NaturalezaRenta → Bool
  | .enEspecie => true
  | _ => false

/-- Datos de una concesión de bienes, derechos o servicios por el pagador de las rentas. -/
structure Concesion where
  /-- Art. 42.1: fines a los que se destina la concesión. -/
  fines : Fines := .particulares
  /-- Precio satisfecho por el perceptor, en céntimos. -/
  precioSatisfecho : Centimos := 0
  /-- Valor normal de mercado del bien, derecho o servicio, en céntimos. -/
  valorNormalMercado : Centimos := 0
  /-- Art. 42.1, párrafo segundo: el pagador entrega importes en metálico para que el contribuyente
  adquiera los bienes, derechos o servicios. -/
  importeMetalicoAlContribuyente : Bool := false
  /-- Art. 42.1: si la concesión supone un gasto real para quien la concede. La ley lo declara
  irrelevante. -/
  gastoRealParaConcedente : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 42.1] Calificación con los datos que la ley considera: fines particulares, precio
satisfecho frente al valor normal de mercado y entrega de metálico para la adquisición. La gratuidad
(«de forma gratuita o por precio inferior al normal de mercado») y la ausencia de gasto real para el
pagador se resuelven con esos datos. -/
def calificacionDe (fines : Fines) (precioSatisfecho valorNormalMercado : Centimos)
    (importeMetalico : Bool) : NaturalezaRenta :=
  if fines = .deLaActividad then .noEsRenta
  else if importeMetalico then .dineraria
  else if precioSatisfecho = 0 ∨ precioSatisfecho < valorNormalMercado then .enEspecie
  else .noEsRenta

/-- [LIRPF 42.1] Calificación de una concesión: renta en especie, renta dineraria por mediación en el
pago o concesión que no constituye renta. -/
def calificacion (c : Concesion) : NaturalezaRenta :=
  calificacionDe c.fines c.precioSatisfecho c.valorNormalMercado c.importeMetalicoAlContribuyente

/-- [LIRPF 42.1] Predicado de renta en especie, decidible sobre los datos de la concesión. -/
def EsRentaEnEspecie (c : Concesion) : Prop := (calificacion c).esEspecie = true

instance (c : Concesion) : Decidable (EsRentaEnEspecie c) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIRPF 42.1] Una entrega gratuita para fines particulares es renta en especie. -/
example : EsRentaEnEspecie
    { fines := .particulares, precioSatisfecho := 0, valorNormalMercado := euros 1500 } := by decide

/-- [LIRPF 42.1] Una entrega por precio inferior al de mercado también. -/
example : EsRentaEnEspecie
    { precioSatisfecho := euros 900, valorNormalMercado := euros 1500 } := by decide

/-- [LIRPF 42.1] El pago en metálico al contribuyente convierte la renta en dineraria: no es renta en
especie aunque con el dinero se adquieran bienes del pagador. -/
example : ¬ EsRentaEnEspecie
    { precioSatisfecho := 0, valorNormalMercado := euros 1500, importeMetalicoAlContribuyente := true } :=
  by decide

/-- [LIRPF 42.1] La concesión por el precio normal de mercado no es renta en especie. -/
example : ¬ EsRentaEnEspecie
    { precioSatisfecho := euros 1500, valorNormalMercado := euros 1500 } := by decide

/-- [LIRPF 42.1] La concesión destinada a la actividad no es renta en especie. -/
example : ¬ EsRentaEnEspecie
    { fines := .deLaActividad, precioSatisfecho := 0, valorNormalMercado := euros 1500 } := by decide

/-- [LIRPF 42.1] El pago en metálico para que el contribuyente adquiera el bien hace dineraria la
renta aunque el bien se entregue después. -/
theorem metalico_es_dineraria (c : Concesion) (hf : c.fines = .particulares)
    (hm : c.importeMetalicoAlContribuyente = true) : calificacion c = .dineraria := by
  unfold calificacion calificacionDe
  rw [hm]
  split
  · rename_i h
    rw [hf] at h
    exact absurd h (by decide)
  · rfl

/-- [LIRPF 42.1] La renta en especie no depende de que la concesión suponga un gasto real para quien
la concede: la calificación es la misma con y sin gasto. -/
theorem calificacion_independiente_del_gastoReal (c : Concesion) (g : Bool) :
    calificacion { c with gastoRealParaConcedente := g } = calificacion c :=
  rfl

/-- [LIRPF 42.1] Una concesión para fines particulares a precio de mercado no es renta en especie,
salvo que el precio sea cero, en cuyo caso es gratuita y sí lo es. -/
theorem precio_de_mercado_no_es_especie (importe : Centimos) (h : importe ≠ 0) :
    calificacionDe .particulares importe importe false = .noEsRenta := by
  unfold calificacionDe
  simp [h]

/-- [LIRPF 42.1] A precio cero la entrega es gratuita aunque el valor de mercado sea cero: la
gratuidad basta por sí sola. -/
example : calificacionDe .particulares 0 0 false = .enEspecie := by decide

/-- [LIRPF 42.1] La entrega gratuita para fines particulares y sin metálico es siempre renta en
especie, también cuando el pagador no soporta gasto alguno. -/
theorem gratuita_es_especie (valorNormalMercado : Centimos) :
    calificacionDe .particulares 0 valorNormalMercado false = .enEspecie := by
  unfold calificacionDe
  simp

/-! ## Supuestos que no son rendimientos del trabajo en especie (art. 42.2) -/

/-- Tipos de concesión relevantes para los apartados 2 y 3 del art. 42. -/
inductive TipoConcesion where
  /-- Art. 42.2.a) Cursos de actualización, capacitación o reciclaje del personal empleado. -/
  | actualizacionCapacitacion
  /-- Art. 42.2.b) Prima de seguro de accidente laboral. -/
  | seguroDeAccidenteLaboral
  /-- Art. 42.2.b) Prima de seguro de responsabilidad civil del trabajador. -/
  | seguroDeResponsabilidadCivil
  /-- Art. 42.3.a) Cantina o comedor de empresa. -/
  | cantinaOComedorDeEmpresa
  /-- Art. 42.3.a) Economato de carácter social. -/
  | economatoDeCaracterSocial
  /-- Art. 42.3.a) Fórmula indirecta de prestación del servicio de comida (vales, tarjetas). -/
  | valesComida
  /-- Art. 42.3.b) Bienes destinados a los servicios sociales y culturales del personal. -/
  | serviciosSocialesYCulturales
  /-- Art. 42.3.b) Guardería: primer ciclo de educación infantil. -/
  | guarderia
  /-- Art. 42.3.c) Primas o cuotas de seguro de enfermedad. -/
  | seguroDeEnfermedad
  /-- Art. 42.3.d) Enseñanza de los hijos de los empleados. -/
  | ensenanza
  /-- Art. 42.3.e) Transporte colectivo de viajeros entre residencia y centro de trabajo. -/
  | transporteColectivo
  /-- Art. 42.3.f) Entrega de acciones o participaciones. -/
  | accionesOParticipaciones
  /-- Cualquier otra entrega en especie. -/
  | otra
  deriving Repr, DecidableEq

/-- Datos de una concesión a efectos del art. 42.2. -/
structure ConcesionDelTrabajo where
  /-- Tipo de la concesión. -/
  tipo : TipoConcesion := .otra
  /-- Art. 42.2.a) La actualización, capacitación o reciclaje viene exigida por el desarrollo de las
  actividades o por las características del puesto de trabajo. -/
  exigidoPorElDesarrolloDeLaActividad : Bool := false
  deriving Repr, DecidableEq

/-- [LIRPF 42.2] Una concesión no es rendimiento del trabajo en especie cuando es formación exigida
por el puesto de trabajo ([LIRPF 42.2.a]) o prima de seguro de accidente laboral o de responsabilidad
civil del trabajador ([LIRPF 42.2.b]). -/
def excluidaPorElApartado2De (tipo : TipoConcesion) (exigido : Bool) : Bool :=
  match tipo with
  | .actualizacionCapacitacion => exigido
  | .seguroDeAccidenteLaboral => true
  | .seguroDeResponsabilidadCivil => true
  | _ => false

/-- [LIRPF 42.2] Predicado de exclusión, sobre los datos de la concesión. -/
def NoEsRendimientoDelTrabajoEnEspecie (c : ConcesionDelTrabajo) : Prop :=
  excluidaPorElApartado2De c.tipo c.exigidoPorElDesarrolloDeLaActividad = true

instance (c : ConcesionDelTrabajo) : Decidable (NoEsRendimientoDelTrabajoEnEspecie c) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIRPF 42.2.a] Un curso de reciclaje exigido por el puesto de trabajo no es renta en especie. -/
example : NoEsRendimientoDelTrabajoEnEspecie
    { tipo := .actualizacionCapacitacion, exigidoPorElDesarrolloDeLaActividad := true } := by decide

/-- [LIRPF 42.2.a] El mismo curso no exigido por el puesto de trabajo sí lo es. -/
example : ¬ NoEsRendimientoDelTrabajoEnEspecie
    { tipo := .actualizacionCapacitacion, exigidoPorElDesarrolloDeLaActividad := false } := by decide

/-- [LIRPF 42.2.b] El seguro de accidente laboral no es renta en especie. -/
example : NoEsRendimientoDelTrabajoEnEspecie { tipo := .seguroDeAccidenteLaboral } := by decide

/-- [LIRPF 42.2.b] El seguro de responsabilidad civil del trabajador tampoco. -/
example : NoEsRendimientoDelTrabajoEnEspecie { tipo := .seguroDeResponsabilidadCivil } := by decide

/-- [LIRPF 42.3.c] El seguro de enfermedad, en cambio, sí es rendimiento del trabajo en especie. -/
example : ¬ NoEsRendimientoDelTrabajoEnEspecie { tipo := .seguroDeEnfermedad } := by decide

/-- [LIRPF 42.2] Un coche entregado para uso particular no encaja en ninguna de las dos letras
vigentes del apartado 2: sigue siendo renta en especie. -/
example : ¬ NoEsRendimientoDelTrabajoEnEspecie
    { tipo := .otra, exigidoPorElDesarrolloDeLaActividad := true } := by decide

/-- [LIRPF 42.2.a] Solo la formación exigida por el puesto de trabajo queda excluida: la misma
formación no exigida es renta en especie. -/
theorem formacion_no_exigida_es_renta (c : ConcesionDelTrabajo)
    (ht : c.tipo = .actualizacionCapacitacion) (h : c.exigidoPorElDesarrolloDeLaActividad = false) :
    ¬ NoEsRendimientoDelTrabajoEnEspecie c := by
  unfold NoEsRendimientoDelTrabajoEnEspecie excluidaPorElApartado2De
  rw [ht, h]
  simp

/-- [LIRPF 42.2.b] Las primas de los seguros de accidente laboral y de responsabilidad civil están
excluidas con independencia de cualquier otro dato de la concesión. -/
theorem seguros_del_422b_siempre_excluidos (exigido : Bool) :
    excluidaPorElApartado2De .seguroDeAccidenteLaboral exigido = true ∧
      excluidaPorElApartado2De .seguroDeResponsabilidadCivil exigido = true :=
  ⟨rfl, rfl⟩

/-! ## Rendimientos del trabajo en especie exentos (art. 42.3) -/

/-- Establecimiento en que se entregan los productos a precios rebajados (art. 42.3.a). -/
inductive EstablecimientoComida where
  /-- Cantina o comedor de empresa. -/
  | cantinaOComedorDeEmpresa
  /-- Economato de carácter social. -/
  | economatoDeCaracterSocial
  /-- Economato que no tiene carácter social: la letra a) no lo ampara. -/
  | economatoSinCaracterSocial
  deriving Repr, DecidableEq

/-- Art. 42.3.a) Fórmulas de prestación del servicio de comida. -/
inductive FormulaComida where
  /-- Fórmula directa: el servicio se presta en el comedor de la empresa. -/
  | directa
  /-- Fórmula indirecta: vales-comida, tarjetas o cualquier otro medio electrónico de pago. -/
  | indirecta
  deriving Repr, DecidableEq

/-- Art. 42.3.a) Lugar en que se presta el servicio con fórmula indirecta: el propio local del
establecimiento de hostelería, la recogida por el empleado, su entrega en el centro de trabajo o en
el lugar donde desarrolla su trabajo los días de teletrabajo. La ley los declara equivalentes. -/
inductive LugarPrestacion where
  /-- En el propio local del establecimiento de hostelería. -/
  | localDelEstablecimiento
  /-- Previa recogida por el empleado. -/
  | recogidaPorElEmpleado
  /-- Entrega en el centro de trabajo. -/
  | centroDeTrabajo
  /-- Entrega en el lugar elegido para desarrollar el trabajo en los días de teletrabajo. -/
  | lugarDeTrabajoADistancia
  deriving Repr, DecidableEq

/-- [LIRPF 42.3.a] Datos de una comida de empresa a efectos del art. 42.3.a). La letra a) exime las
entregas «de productos a precios rebajados»; la estructura recibe la fórmula y el importe diario y
presupone esa rebaja, sin comparar el precio con el normal de mercado. -/
structure Comida where
  /-- Establecimiento en que se entrega. -/
  establecimiento : EstablecimientoComida := .cantinaOComedorDeEmpresa
  /-- Fórmula de prestación del servicio. -/
  formula : FormulaComida := .directa
  /-- Cuantía diaria de la prestación, en céntimos. -/
  importeDiario : Centimos := 0
  /-- [RIRPF 45.1.1.º] La prestación tiene lugar durante días hábiles para el empleado. -/
  diaHabil : Bool := true
  /-- [RIRPF 45.1.2.º] El día no devenga dietas por manutención exceptuadas de gravamen. -/
  diaConDietaManutencionExceptuada : Bool := false
  /-- Lugar de la prestación con fórmula indirecta. -/
  lugar : LugarPrestacion := .localDelEstablecimiento
  deriving Repr, DecidableEq

/-- [RIRPF 45.2.1.º] Cuantía máxima diaria de las fórmulas indirectas de comida: 11 euros. El exceso
existe como retribución en especie. -/
def limiteDiarioFormulaIndirecta : Centimos := euros 11

/-- [LIRPF 42.3.a] [RIRPF 45] Exención de la comida de empresa: la entrega en cantina, comedor de
empresa o economato de carácter social está exenta, sin límite si la fórmula es directa y hasta 11
euros diarios si es indirecta; no hay exención en los días no hábiles ni en los que se devengan dietas
por manutención exceptuadas, ni en un economato sin carácter social. -/
def exencionComidaDe (establecimiento : EstablecimientoComida) (formula : FormulaComida)
    (importeDiario : Centimos) (diaHabil : Bool) (diaConDieta : Bool) : Centimos :=
  if establecimiento = .economatoSinCaracterSocial then 0
  else if !diaHabil || diaConDieta then 0
  else
    match formula with
    | .directa => importeDiario
    | .indirecta => minCentimos importeDiario limiteDiarioFormulaIndirecta

/-- [LIRPF 42.3.a] Exención de la comida de empresa sobre los datos de la concesión. El lugar de la
prestación no interviene: la ley lo declara equivalente. -/
def exencionComida (c : Comida) : Centimos :=
  exencionComidaDe c.establecimiento c.formula c.importeDiario c.diaHabil
    c.diaConDietaManutencionExceptuada

/-- [RIRPF 45.2.1.º] Una fórmula indirecta de 13 euros diarios deja exentos 11 y grava 2. -/
example : exencionComida { formula := .indirecta, importeDiario := euros 13 } = euros 11 := by decide

/-- [RIRPF 45.2.1.º] 11 euros diarios justos caben íntegros en la exención. -/
example : exencionComida { formula := .indirecta, importeDiario := euros 11 } = euros 11 := by decide

/-- [RIRPF 45.2.1.º] Un céntimo por encima de los 11 euros diarios ya queda gravado. -/
example : parteSujeta (centimos 11 1)
    (exencionComida { formula := .indirecta, importeDiario := centimos 11 1 }) = 1 := by decide

/-- [LIRPF 42.3.a] La fórmula directa no tiene el límite diario: 25 euros diarios en el comedor de
empresa están exentos. -/
example : exencionComida { formula := .directa, importeDiario := euros 25 } = euros 25 := by decide

/-- [RIRPF 45.1.1.º] En un día no hábil no hay exención. -/
example : exencionComida
    { formula := .directa, importeDiario := euros 12, diaHabil := false } = 0 := by decide

/-- [RIRPF 45.1.2.º] En un día con dieta por manutención exceptuada tampoco. -/
example : exencionComida
    { formula := .directa, importeDiario := euros 12, diaConDietaManutencionExceptuada := true } = 0 :=
  by decide

/-- [LIRPF 42.3.a] El economato sin carácter social no está amparado por la letra a). -/
example : exencionComida
    { establecimiento := .economatoSinCaracterSocial, importeDiario := euros 12 } = 0 := by decide

/-- [LIRPF 42.3.a] El lugar de la prestación es irrelevante para la exención, también en los días de
teletrabajo. -/
theorem lugar_de_la_comida_irrelevante (c : Comida) (l : LugarPrestacion) :
    exencionComida { c with lugar := l } = exencionComida c :=
  rfl

/-- [LIRPF 42.3.a] La fórmula indirecta exenta nunca supera los 11 euros diarios del reglamento. -/
theorem exencion_indirecta_acotada (c : Comida) (h : c.formula = .indirecta) :
    exencionComida c ≤ limiteDiarioFormulaIndirecta := by
  unfold exencionComida exencionComidaDe
  rw [h]
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · exact minCentimos_le_derecha _ _

/-- [LIRPF 42.3.a] Sin exención no hay importe exento, cualquiera que sea la cuantía diaria. -/
theorem exencion_comida_dia_no_habil (g : Centimos) :
    exencionComidaDe .cantinaOComedorDeEmpresa .directa g false false = 0 := by
  unfold exencionComidaDe
  simp

/-! ### Servicios sociales, culturales y guardería (art. 42.3.b) -/

/-- Datos de la guardería de empresa a efectos del art. 42.3.b). -/
structure Guarderia where
  /-- Art. 42.3.b) Los espacios y locales están debidamente homologados por la Administración pública
  competente. -/
  localHomologado : Bool := false
  /-- Art. 42.3.b) El servicio se contrata, total o parcialmente, con terceros. -/
  contratadaConTerceros : Bool := false
  /-- Art. 42.3.b) El tercero está debidamente autorizado. -/
  terceroAutorizado : Bool := false
  /-- Art. 42.3.b) El servicio se destina a los hijos de los trabajadores. -/
  hijosDeLosTrabajadores : Bool := true
  /-- Importe anual del servicio, en céntimos. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 42.3.b] Exención del servicio de primer ciclo de educación infantil a los hijos de los
trabajadores: si lo presta la propia empresa, el local ha de estar homologado; si se contrata con
terceros, el tercero ha de estar autorizado. -/
def exencionGuarderiaDe (localHomologado conTerceros terceroAutorizado hijosDeLosTrabajadores : Bool)
    (importe : Centimos) : Centimos :=
  if !hijosDeLosTrabajadores then 0
  else if conTerceros then (if terceroAutorizado then importe else 0)
  else (if localHomologado then importe else 0)

/-- [LIRPF 42.3.b] Exención de la guardería sobre los datos de la concesión. -/
def exencionGuarderia (g : Guarderia) : Centimos :=
  exencionGuarderiaDe g.localHomologado g.contratadaConTerceros g.terceroAutorizado
    g.hijosDeLosTrabajadores g.importe

/-- [LIRPF 42.3.b] Guardería en local propio homologado: 6.000 euros exentos. -/
example : exencionGuarderia { localHomologado := true, importe := euros 6000 } = euros 6000 := by decide

/-- [LIRPF 42.3.b] Guardería en local no homologado: nada exento. -/
example : exencionGuarderia { localHomologado := false, importe := euros 6000 } = 0 := by decide

/-- [LIRPF 42.3.b] Guardería contratada con un tercero autorizado: exenta. -/
example : exencionGuarderia
    { contratadaConTerceros := true, terceroAutorizado := true, importe := euros 6000 } = euros 6000 :=
  by decide

/-- [LIRPF 42.3.b] Contratada con un tercero no autorizado: no exenta aunque el local esté homologado.
-/
example : exencionGuarderia
    { localHomologado := true, contratadaConTerceros := true, terceroAutorizado := false,
      importe := euros 6000 } = 0 := by decide

/-- [LIRPF 42.3.b] Una guardería destinada a niños que no son hijos de los trabajadores no está exenta. -/
example : exencionGuarderia
    { localHomologado := true, hijosDeLosTrabajadores := false, importe := euros 6000 } = 0 :=
  by decide

/-- [LIRPF 42.3.b] La exención de la guardería es total o nula: nunca deja una parte a medias. -/
theorem exencion_guarderia_total_o_nula (g : Guarderia) :
    exencionGuarderia g = g.importe ∨ exencionGuarderia g = 0 := by
  unfold exencionGuarderia exencionGuarderiaDe
  split
  · right; rfl
  · split
    · split
      · left; rfl
      · right; rfl
    · split
      · left; rfl
      · right; rfl

/-- [LIRPF 42.3.b] La utilización de bienes destinados a los servicios sociales y culturales del
personal empleado: la exención alcanza todo el importe cuando el bien está destinado a ese fin. -/
def exencionServiciosSocialesDe (destinadoAlPersonal : Bool) (importe : Centimos) : Centimos :=
  if destinadoAlPersonal then importe else 0

/-- [LIRPF 42.3.b] Los bienes destinados a los servicios sociales y culturales están exentos. -/
example : exencionServiciosSocialesDe true (euros 2000) = euros 2000 := by decide

/-- [LIRPF 42.3.b] Un bien no destinado al personal no goza de la exención. -/
example : exencionServiciosSocialesDe false (euros 2000) = 0 := by decide

/-! ### Seguro de enfermedad (art. 42.3.c) -/

/-- Personas cuya cobertura de enfermedad puede quedar exenta (art. 42.3.c).1.º). -/
inductive PersonaCubierta where
  /-- El propio trabajador. -/
  | trabajador
  /-- El cónyuge del trabajador. -/
  | conyuge
  /-- Los descendientes del trabajador. -/
  | descendiente
  deriving Repr, DecidableEq

/-- Datos de un seguro de enfermedad a efectos del art. 42.3.c). -/
structure SeguroDeEnfermedad where
  /-- Persona cubierta por el seguro. -/
  persona : PersonaCubierta := .trabajador
  /-- Grado de discapacidad de la persona cubierta, que eleva el límite a 1.500 euros. -/
  gradoDiscapacidad : GradoDiscapacidad := .ninguna
  /-- Primas o cuotas satisfechas por la empresa por esa persona, en céntimos anuales. -/
  primasAnuales : Centimos := 0
  /-- Art. 42.3.c).1.º: la cobertura de enfermedad alcanza al propio trabajador. -/
  coberturaAlcanzaAlTrabajador : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 42.3.c).2.º] Límite anual de la exención por persona cubierta: 500 euros y 1.500 euros para
cada persona con discapacidad, con la bifurcación de `Criterios` sobre su acumulación. -/
def limiteSeguroEnfermedadDe (grado : GradoDiscapacidad) (c : Criterios := {}) : Centimos :=
  if grado.esDiscapacitado then
    (if c.limiteSeguroEnfermedadDiscapacidad then euros 500 + euros 1500 else euros 1500)
  else euros 500

/-- [LIRPF 42.3.c)] Exención de las primas de seguro de enfermedad: requiere que la cobertura alcance
al propio trabajador y se limita a 500 euros por persona, o 1.500 si tiene discapacidad. El exceso es
retribución en especie. -/
def exencionSeguroEnfermedadDe (coberturaAlcanzaAlTrabajador : Bool) (grado : GradoDiscapacidad)
    (primasAnuales : Centimos) (c : Criterios := {}) : Centimos :=
  if coberturaAlcanzaAlTrabajador then
    minCentimos primasAnuales (limiteSeguroEnfermedadDe grado c)
  else 0

/-- [LIRPF 42.3.c)] Exención del seguro de enfermedad sobre los datos de la concesión. -/
def exencionSeguroEnfermedad (s : SeguroDeEnfermedad) (c : Criterios := {}) : Centimos :=
  exencionSeguroEnfermedadDe s.coberturaAlcanzaAlTrabajador s.gradoDiscapacidad s.primasAnuales c

/-- [LIRPF 42.3.c).2.º] Unas primas de 600 euros por el trabajador dejan exentos 500 y gravan 100. -/
example : parteSujeta (euros 600)
    (exencionSeguroEnfermedad { primasAnuales := euros 600 }) = euros 100 := by decide

/-- [LIRPF 42.3.c).2.º] 500 euros justos están íntegramente exentos. -/
example : exencionSeguroEnfermedad { primasAnuales := euros 500 } = euros 500 := by decide

/-- [LIRPF 42.3.c).2.º] Con discapacidad el límite es de 1.500 euros: 1.200 quedan exentos. -/
example : exencionSeguroEnfermedad
    { gradoDiscapacidad := .grado33, primasAnuales := euros 1200 } = euros 1200 := by decide

/-- [LIRPF 42.3.c).2.º] Con discapacidad, 1.800 euros dejan 300 gravados con la lectura adoptada. -/
example : parteSujeta (euros 1800)
    (exencionSeguroEnfermedad { gradoDiscapacidad := .grado33, primasAnuales := euros 1800 }) =
    euros 300 := by decide

/-- [LIRPF 42.3.c).2.º] Con la lectura acumulativa los mismos 1.800 euros quedan exentos hasta 2.000.
-/
example : exencionSeguroEnfermedad
    { gradoDiscapacidad := .grado33, primasAnuales := euros 1800 }
    { limiteSeguroEnfermedadDiscapacidad := true } = euros 1800 := by decide

/-- [LIRPF 42.3.c).1.º] Si la cobertura no alcanza al trabajador, no hay exención alguna. -/
example : exencionSeguroEnfermedad
    { persona := .conyuge, primasAnuales := euros 400, coberturaAlcanzaAlTrabajador := false } = 0 :=
  by decide

/-- [LIRPF 42.3.c)] La exención del seguro de enfermedad nunca supera las primas satisfechas. -/
theorem exencion_seguro_no_supera_primas (coberturaAlcanzaAlTrabajador : Bool)
    (grado : GradoDiscapacidad) (primasAnuales : Centimos) (c : Criterios) :
    exencionSeguroEnfermedadDe coberturaAlcanzaAlTrabajador grado primasAnuales c ≤ primasAnuales := by
  unfold exencionSeguroEnfermedadDe
  split
  · exact minCentimos_le_izquierda _ _
  · exact Nat.zero_le _

/-- [LIRPF 42.3.c).2.º] El límite de la persona con discapacidad es siempre superior al de la persona
sin discapacidad, con cualquiera de las dos lecturas. -/
theorem limite_discapacidad_supera_al_general (c : Criterios) :
    limiteSeguroEnfermedadDe .ninguna c < limiteSeguroEnfermedadDe .grado65OMas c := by
  unfold limiteSeguroEnfermedadDe
  cases c.limiteSeguroEnfermedadDiscapacidad <;> decide

/-! ### Enseñanza de los hijos de los empleados (art. 42.3.d) -/

/-- Etapas educativas cuya prestación gratuita o a precio inferior al de mercado está exenta
(art. 42.3.d). -/
inductive EtapaEducativa where
  /-- Educación preescolar. -/
  | preescolar
  /-- Educación infantil. -/
  | infantil
  /-- Educación primaria. -/
  | primaria
  /-- Educación secundaria obligatoria. -/
  | secundariaObligatoria
  /-- Bachillerato. -/
  | bachillerato
  /-- Formación profesional. -/
  | formacionProfesional
  /-- Cualquier otra etapa: fuera de la letra d). -/
  | otra
  deriving Repr, DecidableEq

/-- Datos de la prestación del servicio de educación a efectos del art. 42.3.d). -/
structure Ensenanza where
  /-- Etapa educativa. -/
  etapa : EtapaEducativa := .primaria
  /-- Art. 42.3.d) El servicio lo presta un centro educativo autorizado. -/
  centroAutorizado : Bool := true
  /-- Art. 42.3.d) El beneficiario es hijo del empleado. -/
  beneficiarioHijoDeEmpleado : Bool := true
  /-- Art. 42.3.d) La prestación es gratuita o por precio inferior al normal de mercado. -/
  gratuitaOPorPrecioInferiorAlDeMercado : Bool := true
  /-- Importe anual del servicio, en céntimos. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 42.3.d] Exención de la enseñanza: centro autorizado, hijo del empleado, precio gratuito o
inferior al de mercado y una de las etapas enumeradas. -/
def exencionEnsenanzaDe (etapa : EtapaEducativa) (centroAutorizado hijoDeEmpleado precioInferior :
    Bool) (importe : Centimos) : Centimos :=
  if centroAutorizado && hijoDeEmpleado && precioInferior && !(etapa = .otra) then importe else 0

/-- [LIRPF 42.3.d] Exención de la enseñanza sobre los datos de la concesión. -/
def exencionEnsenanza (e : Ensenanza) : Centimos :=
  exencionEnsenanzaDe e.etapa e.centroAutorizado e.beneficiarioHijoDeEmpleado
    e.gratuitaOPorPrecioInferiorAlDeMercado e.importe

/-- [LIRPF 42.3.d] Bachillerato gratuito en centro autorizado para el hijo de un empleado: exento. -/
example : exencionEnsenanza { etapa := .bachillerato, importe := euros 7000 } = euros 7000 := by decide

/-- [LIRPF 42.3.d] La misma enseñanza en un centro no autorizado no está exenta. -/
example : exencionEnsenanza
    { etapa := .bachillerato, centroAutorizado := false, importe := euros 7000 } = 0 := by decide

/-- [LIRPF 42.3.d] Una etapa distinta de las enumeradas (por ejemplo, un máster) no está exenta. -/
example : exencionEnsenanza { etapa := .otra, importe := euros 7000 } = 0 := by decide

/-- [LIRPF 42.3.d] La enseñanza a un alumno que no es hijo del empleado no está exenta. -/
example : exencionEnsenanza
    { etapa := .primaria, beneficiarioHijoDeEmpleado := false, importe := euros 7000 } = 0 := by decide

/-- [LIRPF 42.3.d] La exención de la enseñanza es total o nula. -/
theorem exencion_ensenanza_total_o_nula (e : Ensenanza) :
    exencionEnsenanza e = e.importe ∨ exencionEnsenanza e = 0 := by
  unfold exencionEnsenanza exencionEnsenanzaDe
  split
  · left; rfl
  · right; rfl

/-! ### Transporte colectivo (art. 42.3.e) -/

/-- Datos del transporte colectivo a efectos del art. 42.3.e). -/
structure Transporte where
  /-- Importe anual satisfecho, en céntimos. -/
  importeAnual : Centimos := 0
  /-- Art. 42.3.e) Las cantidades se satisfacen a una entidad encargada de prestar el servicio público
  de transporte colectivo de viajeros. -/
  entidadDelServicioPublico : Bool := true
  /-- Art. 42.3.e) La finalidad es favorecer el desplazamiento entre el lugar de residencia y el centro
  de trabajo. -/
  finalidadDesplazamiento : Bool := true
  /-- Art. 42.3.e) El pago se articula mediante fórmulas indirectas. -/
  formulaIndirecta : Bool := false
  /-- [RIRPF 46 bis.1] La fórmula indirecta cumple los requisitos reglamentarios (uso exclusivo en
  títulos de transporte, numeración, nominatividad, intransmisibilidad, no reembolso y registro). -/
  formulaCumpleRequisitos : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 42.3.e] Límite anual por trabajador: 1.500 euros. -/
def limiteAnualTransporte : Centimos := euros 1500

/-- [RIRPF 46 bis.1.2.º] Cuantía máxima mensual abonable con las fórmulas indirectas: 136,36 euros. -/
def limiteMensualTransporte : Centimos := centimos 136 36

/-- [LIRPF 42.3.e] [RIRPF 46 bis] Exención del transporte colectivo: requiere entidad del servicio
público y finalidad de desplazamiento al trabajo, se limita a 1.500 euros anuales y, con fórmula
indirecta incumplidora, no deja exenta cantidad alguna. -/
def exencionTransporteDe (entidadDelServicioPublico finalidadDesplazamiento formulaIndirecta
    formulaCumpleRequisitos : Bool) (importeAnual : Centimos) : Centimos :=
  if !entidadDelServicioPublico || !finalidadDesplazamiento then 0
  else if formulaIndirecta && !formulaCumpleRequisitos then 0
  else minCentimos importeAnual limiteAnualTransporte

/-- [LIRPF 42.3.e] Exención del transporte colectivo sobre los datos de la concesión. -/
def exencionTransporte (t : Transporte) : Centimos :=
  exencionTransporteDe t.entidadDelServicioPublico t.finalidadDesplazamiento t.formulaIndirecta
    t.formulaCumpleRequisitos t.importeAnual

/-- [LIRPF 42.3.e] Un abono de transporte de 2.000 euros deja exentos 1.500 y grava 500. -/
example : parteSujeta (euros 2000) (exencionTransporte { importeAnual := euros 2000 }) = euros 500 :=
  by decide

/-- [LIRPF 42.3.e] 1.500 euros justos caben íntegros. -/
example : exencionTransporte { importeAnual := euros 1500 } = euros 1500 := by decide

/-- [LIRPF 42.3.e] El pago a una entidad que no presta el servicio público no está exento. -/
example : exencionTransporte
    { importeAnual := euros 900, entidadDelServicioPublico := false } = 0 := by decide

/-- [LIRPF 42.3.e] El pago que no persigue el desplazamiento al trabajo no está exento. -/
example : exencionTransporte
    { importeAnual := euros 900, finalidadDesplazamiento := false } = 0 := by decide

/-- [RIRPF 46 bis.2] Una fórmula indirecta que no cumple los requisitos reglamentarios deja gravada la
totalidad de la cuantía puesta a disposición. -/
example : exencionTransporte
    { importeAnual := euros 900, formulaIndirecta := true, formulaCumpleRequisitos := false } = 0 :=
  by decide

/-- [RIRPF 46 bis.1.2.º] Doce mensualidades de 136,36 euros son 1.636,32 euros anuales. -/
example : 12 * limiteMensualTransporte = centimos 1636 32 := by decide

/-- [LIRPF 42.3.e] El límite anual de 1.500 euros es el que liga: es inferior al anualizado de las
doce mensualidades reglamentarias de 136,36 euros. -/
theorem limite_anual_transporte_liga : limiteAnualTransporte < 12 * limiteMensualTransporte := by
  decide

/-- [LIRPF 42.3.e] La exención del transporte nunca supera el límite anual por trabajador. -/
theorem exencion_transporte_acotada (entidadDelServicioPublico finalidadDesplazamiento formulaIndirecta
    formulaCumpleRequisitos : Bool) (importeAnual : Centimos) :
    exencionTransporteDe entidadDelServicioPublico finalidadDesplazamiento formulaIndirecta
      formulaCumpleRequisitos importeAnual ≤ limiteAnualTransporte := by
  unfold exencionTransporteDe
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · exact minCentimos_le_derecha _ _

/-! ### Entrega de acciones o participaciones (art. 42.3.f) -/

/-- Datos de la entrega de acciones o participaciones a efectos del art. 42.3.f). -/
structure AccionesATrabajadores where
  /-- Art. 42.3.f), párrafo segundo: la entrega se hace a trabajadores de una empresa emergente de la
  Ley 28/2022. -/
  empresaEmergente : Bool := false
  /-- Art. 42.3.f) La entrega se hace a trabajadores en activo. -/
  trabajadorEnActivo : Bool := true
  /-- Art. 42.3.f), párrafo primero: la oferta se realiza en las mismas condiciones para todos los
  trabajadores de la empresa, grupo o subgrupos. -/
  ofertaEnLasMismasCondiciones : Bool := true
  /-- Art. 42.3.f), párrafo segundo: la oferta se efectúa dentro de la política retributiva general de
  la empresa emergente. -/
  dentroDeLaPoliticaRetributivaGeneral : Bool := false
  /-- Art. 42.3.f), párrafo segundo: la oferta contribuye a la participación de los trabajadores en la
  empresa emergente. -/
  contribuyeALaParticipacion : Bool := false
  /-- Art. 42.3.f), párrafo tercero: la entrega deriva del ejercicio de opciones de compra previamente
  concedidas. -/
  derivaDeOpcionesConcedidas : Bool := false
  /-- Art. 42.3.f), párrafo tercero: los requisitos de empresa emergente se cumplían en el momento de
  la concesión de la opción. -/
  requisitosDeEmergenteEnLaConcesion : Bool := true
  /-- [RIRPF 43.2.2.º] El trabajador, junto con su cónyuge o familiares hasta el segundo grado, no
  tiene una participación superior al 5 por ciento. -/
  participacionNoSuperiorAl5PorCiento : Bool := true
  /-- [RIRPF 43.2.3.º] Los títulos se mantienen al menos durante tres años. -/
  mantieneLosTitulosTresAnios : Bool := true
  /-- Importe anual de la entrega para el trabajador, en céntimos. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 42.3.f) Límite de la exención por trabajador: 12.000 euros anuales y 50.000 en las empresas
emergentes de la Ley 28/2022. -/
def limiteAccionesDe (empresaEmergente : Bool) : Centimos :=
  if empresaEmergente then euros 50000 else euros 12000

/-- [LIRPF 42.3.f)] Exención de la entrega de acciones: exige trabajador en activo y participación no
superior al 5 por ciento; en la empresa ordinaria, oferta en las mismas condiciones para todos y
límite de 12.000 euros; en la empresa emergente, política retributiva general, contribución a la
participación —y, si deriva de opciones, requisitos de emergente en la concesión— con límite de 50.000
euros. -/
def exencionAccionesDe (empresaEmergente trabajadorEnActivo ofertaEnLasMismasCondiciones
    dentroDeLaPoliticaRetributivaGeneral contribuyeALaParticipacion derivaDeOpcionesConcedidas
    requisitosDeEmergenteEnLaConcesion participacionNoSuperiorAl5PorCiento : Bool)
    (importe : Centimos) : Centimos :=
  if !trabajadorEnActivo || !participacionNoSuperiorAl5PorCiento then 0
  else if empresaEmergente then
    (if dentroDeLaPoliticaRetributivaGeneral && contribuyeALaParticipacion &&
        (!derivaDeOpcionesConcedidas || requisitosDeEmergenteEnLaConcesion)
     then minCentimos importe (limiteAccionesDe true) else 0)
  else
    (if ofertaEnLasMismasCondiciones then minCentimos importe (limiteAccionesDe false) else 0)

/-- [LIRPF 42.3.f)] Exención de la entrega de acciones sobre los datos de la concesión. -/
def exencionAcciones (a : AccionesATrabajadores) : Centimos :=
  exencionAccionesDe a.empresaEmergente a.trabajadorEnActivo a.ofertaEnLasMismasCondiciones
    a.dentroDeLaPoliticaRetributivaGeneral a.contribuyeALaParticipacion a.derivaDeOpcionesConcedidas
    a.requisitosDeEmergenteEnLaConcesion a.participacionNoSuperiorAl5PorCiento a.importe

/-- [LIRPF 42.3.f)] Entrega ordinaria de 15.000 euros en las mismas condiciones para todos: 12.000
exentos y 3.000 gravados. -/
example : parteSujeta (euros 15000) (exencionAcciones { importe := euros 15000 }) = euros 3000 :=
  by decide

/-- [LIRPF 42.3.f)] 12.000 euros justos están exentos en la empresa ordinaria. -/
example : exencionAcciones { importe := euros 12000 } = euros 12000 := by decide

/-- [LIRPF 42.3.f)] Sin oferta en las mismas condiciones no hay exención en la empresa ordinaria. -/
example : exencionAcciones
    { ofertaEnLasMismasCondiciones := false, importe := euros 10000 } = 0 := by decide

/-- [LIRPF 42.3.f), párrafo segundo] En una empresa emergente 40.000 euros están íntegramente exentos
si la oferta está en la política retributiva general y contribuye a la participación. -/
example : exencionAcciones
    { empresaEmergente := true, dentroDeLaPoliticaRetributivaGeneral := true,
      contribuyeALaParticipacion := true, importe := euros 40000 } = euros 40000 := by decide

/-- [LIRPF 42.3.f), párrafo segundo] Entrega de una empresa emergente dentro de la política
retributiva general y con contribución a la participación: el único dato que varía es el importe. -/
def accionesDeEmergente (importe : Centimos) : AccionesATrabajadores :=
  { empresaEmergente := true, dentroDeLaPoliticaRetributivaGeneral := true,
    contribuyeALaParticipacion := true, importe := importe }

/-- [LIRPF 42.3.f), párrafo segundo] En la empresa emergente el límite es de 50.000 euros: 60.000 dejan
exentos 50.000 y 10.000 gravados. -/
example : exencionAcciones (accionesDeEmergente (euros 60000)) = euros 50000 := by decide

example : parteSujeta (euros 60000) (exencionAcciones (accionesDeEmergente (euros 60000))) =
    euros 10000 := by decide

/-- [LIRPF 42.3.f), párrafo segundo] La empresa emergente no necesita la oferta en las mismas
condiciones, pero sí la política retributiva general y la contribución a la participación. -/
example : exencionAcciones
    { empresaEmergente := true, ofertaEnLasMismasCondiciones := false,
      dentroDeLaPoliticaRetributivaGeneral := true, contribuyeALaParticipacion := true,
      importe := euros 20000 } = euros 20000 := by decide

/-- [LIRPF 42.3.f), párrafo segundo] Sin política retributiva general no hay exención de 50.000. -/
example : exencionAcciones
    { empresaEmergente := true, dentroDeLaPoliticaRetributivaGeneral := false,
      contribuyeALaParticipacion := true, importe := euros 20000 } = 0 := by decide

/-- [LIRPF 42.3.f), párrafo tercero] Si la entrega deriva de opciones concedidas cuando la empresa aún
no era emergente, la exención de 50.000 euros no procede. -/
example : exencionAcciones
    { empresaEmergente := true, dentroDeLaPoliticaRetributivaGeneral := true,
      contribuyeALaParticipacion := true, derivaDeOpcionesConcedidas := true,
      requisitosDeEmergenteEnLaConcesion := false, importe := euros 20000 } = 0 := by decide

/-- [RIRPF 43.2.2.º] Una participación superior al 5 por ciento excluye la exención, también en la
empresa emergente. -/
example : exencionAcciones
    { empresaEmergente := true, dentroDeLaPoliticaRetributivaGeneral := true,
      contribuyeALaParticipacion := true, participacionNoSuperiorAl5PorCiento := false,
      importe := euros 20000 } = 0 := by decide

/-- [LIRPF 42.3.f)] La entrega a quien no es trabajador en activo no está exenta. -/
example : exencionAcciones { trabajadorEnActivo := false, importe := euros 5000 } = 0 := by decide

/-- [RIRPF 43.2.3.º] El incumplimiento del plazo de tres años de mantenimiento obliga a presentar
autoliquidación complementaria con intereses de demora. -/
def incumpleElMantenimiento (a : AccionesATrabajadores) : Bool :=
  !a.mantieneLosTitulosTresAnios

/-- [RIRPF 43.2.3.º] Quien mantiene los títulos los tres años no debe complementaria. -/
example : incumpleElMantenimiento {} = false := by decide

/-- [RIRPF 43.2.3.º] Quien no los mantiene, sí. -/
example : incumpleElMantenimiento { mantieneLosTitulosTresAnios := false } = true := by decide

/-- [LIRPF 42.3.f)] El límite de la exención de acciones es mayor en la empresa emergente que en la
ordinaria. -/
theorem limite_emergente_supera_al_ordinario : limiteAccionesDe false < limiteAccionesDe true := by
  decide

/-- [LIRPF 42.3.f)] La exención de la entrega de acciones nunca supera el límite del artículo, sea
cual sea la condición de empresa emergente del pagador. -/
theorem exencion_acciones_acotada (empresaEmergente trabajadorEnActivo
    ofertaEnLasMismasCondiciones dentroDeLaPoliticaRetributivaGeneral contribuyeALaParticipacion
    derivaDeOpcionesConcedidas requisitosDeEmergenteEnLaConcesion
    participacionNoSuperiorAl5PorCiento : Bool) (importe : Centimos) :
    exencionAccionesDe empresaEmergente trabajadorEnActivo ofertaEnLasMismasCondiciones
      dentroDeLaPoliticaRetributivaGeneral contribuyeALaParticipacion derivaDeOpcionesConcedidas
      requisitosDeEmergenteEnLaConcesion participacionNoSuperiorAl5PorCiento importe ≤
      limiteAccionesDe empresaEmergente := by
  unfold exencionAccionesDe
  split
  · exact Nat.zero_le _
  · split
    · rename_i he
      rw [he]
      split
      · exact minCentimos_le_derecha _ _
      · exact Nat.zero_le _
    · rename_i he
      have he' : empresaEmergente = false := by cases empresaEmergente <;> simp_all
      rw [he']
      split
      · exact minCentimos_le_derecha _ _
      · exact Nat.zero_le _

/-- [LIRPF 42.3.f)] El mantenimiento de los títulos no condiciona la exención en el momento de la
entrega: quien no los mantiene conserva la exención ya aplicada y debe complementaria. -/
theorem mantenimiento_no_altera_la_exencion (a : AccionesATrabajadores) (m : Bool) :
    exencionAcciones { a with mantieneLosTitulosTresAnios := m } = exencionAcciones a :=
  rfl

/-! ## Reglas de valoración (art. 43.1) -/

/-- [LIRPF 43.1] Regla general: las rentas en especie se valoran por su valor normal en el mercado, con
las especialidades de los números 1.º y 2.º. -/
def valorNormalDeMercado (importe : Centimos) : Centimos := importe

/-! ### Vivienda (art. 43.1.1.º a y d) -/

/-- Datos de la utilización de una vivienda a efectos del art. 43.1.1.º a) y d). -/
structure Vivienda where
  /-- [LIRPF 43.1.1.º a] El valor catastral, cuando existe y ha sido notificado al titular. -/
  valorCatastral : Option Centimos := none
  /-- [LIRPF 43.1.1.º a), párrafo segundo] Los valores catastrales se han revisado o modificado, o
  determinado mediante un procedimiento de valoración colectiva de carácter general, y han entrado en
  vigor en el período impositivo o en el plazo de los diez períodos impositivos anteriores. -/
  catastralRevisadoEnPeriodoOEnLosDiezAnteriores : Bool := false
  /-- [LIRPF 43.1.1.º a), párrafo tercero] El mayor entre el valor comprobado por la Administración a
  efectos de otros tributos y el precio, contraprestación o valor de la adquisición. -/
  mayorDeComprobadoYPrecio : Centimos := 0
  /-- [LIRPF 43.1.1.º a), párrafo cuarto] Las restantes contraprestaciones del trabajo. -/
  restantesContraprestaciones : Centimos := 0
  /-- [LIRPF 43.1.1.º d)] El coste para el pagador, incluidos los tributos que graven la operación. -/
  costeParaElPagador : Centimos := 0
  /-- [LIRPF 43.1.1.º d)] La vivienda es propiedad de quien la cede. -/
  propiedadDelPagador : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF 43.1.1.º a)] Porcentaje aplicable al valor catastral: el 5 por ciento si los valores se
revisaron o modificaron en el período impositivo o en los diez anteriores y el 10 por ciento en otro
caso. -/
def porcentajeCatastral (revisado : Bool) : Nat :=
  if revisado then 5 else 10

/-- [LIRPF 43.1.1.º a)] Valoración de la utilización de vivienda antes del tope: el 10 por ciento del
valor catastral, el 5 por ciento si se revisó, y —cuando no hay valor catastral o no se notificó— el 5
por ciento sobre el 50 por ciento del mayor de los valores comprobado y de adquisición. -/
def valoracionViviendaSinTopeDe (valorCatastral : Option Centimos) (revisado : Bool)
    (mayorDeComprobadoYPrecio : Centimos) : Centimos :=
  match valorCatastral with
  | some catastral => aplicarPorcentaje catastral (porcentajeCatastral revisado)
  | none => aplicarPorcentaje (aplicarPorcentaje mayorDeComprobadoYPrecio 50) 5

/-- [LIRPF 43.1.1.º a), párrafo cuarto] Tope de la valoración: el 10 por ciento de las restantes
contraprestaciones del trabajo. -/
def topeRestantesContraprestacionesDe (restantesContraprestaciones : Centimos) : Centimos :=
  aplicarPorcentaje restantesContraprestaciones 10

/-- [LIRPF 43.1.1.º a)] Valoración de la utilización de vivienda propiedad del pagador, con el tope del
10 por ciento de las restantes contraprestaciones. -/
def valoracionViviendaPropiedadDe (valorCatastral : Option Centimos) (revisado : Bool)
    (mayorDeComprobadoYPrecio restantesContraprestaciones : Centimos) : Centimos :=
  minCentimos (valoracionViviendaSinTopeDe valorCatastral revisado mayorDeComprobadoYPrecio)
    (topeRestantesContraprestacionesDe restantesContraprestaciones)

/-- [LIRPF 43.1.1.º a)] Valoración de la vivienda propiedad del pagador sobre los datos de la
utilización. -/
def valoracionViviendaPropiedad (v : Vivienda) : Centimos :=
  valoracionViviendaPropiedadDe v.valorCatastral v.catastralRevisadoEnPeriodoOEnLosDiezAnteriores
    v.mayorDeComprobadoYPrecio v.restantesContraprestaciones

/-- [LIRPF 43.1.1.º d)] La utilización de una vivienda que no es propiedad del pagador se valora por el
coste para el pagador con los tributos, sin que la valoración pueda ser inferior a la que habría
correspondido aplicando la letra a). -/
def valoracionViviendaNoPropiedadDe (costeParaElPagador : Centimos)
    (valorCatastral : Option Centimos) (revisado : Bool)
    (mayorDeComprobadoYPrecio restantesContraprestaciones : Centimos) : Centimos :=
  maxCentimos costeParaElPagador
    (valoracionViviendaPropiedadDe valorCatastral revisado mayorDeComprobadoYPrecio
      restantesContraprestaciones)

/-- [LIRPF 43.1.1.º d)] Valoración de la vivienda no propiedad del pagador sobre los datos de la
utilización. -/
def valoracionViviendaNoPropiedad (v : Vivienda) : Centimos :=
  valoracionViviendaNoPropiedadDe v.costeParaElPagador v.valorCatastral
    v.catastralRevisadoEnPeriodoOEnLosDiezAnteriores v.mayorDeComprobadoYPrecio
    v.restantesContraprestaciones

/-- [LIRPF 43.1.1.º a y d)] Valoración de la utilización de una vivienda: la letra a) si es propiedad del
pagador y, si no lo es, el coste para el pagador con el suelo de la letra a). -/
def valoracionVivienda (v : Vivienda) : Centimos :=
  if v.propiedadDelPagador then valoracionViviendaPropiedad v else valoracionViviendaNoPropiedad v

/-- [LIRPF 43.1.1.º a)] La vivienda propiedad del pagador se valora con la letra a). -/
theorem valoracion_vivienda_propia (v : Vivienda) (h : v.propiedadDelPagador = true) :
    valoracionVivienda v = valoracionViviendaPropiedad v := by
  unfold valoracionVivienda
  rw [h]
  simp

/-- [LIRPF 43.1.1.º d)] La vivienda ajena se valora por el coste para el pagador con el suelo de la letra
a). -/
theorem valoracion_vivienda_ajena (v : Vivienda) (h : v.propiedadDelPagador = false) :
    valoracionVivienda v = valoracionViviendaNoPropiedad v := by
  unfold valoracionVivienda
  rw [h]
  simp

/-- [LIRPF 43.1.1.º a)] Vivienda de 200.000 euros de valor catastral sin revisión: el 10 por ciento son
20.000 euros. -/
example : valoracionViviendaSinTopeDe (some (euros 200000)) false 0 = euros 20000 := by decide

/-- [LIRPF 43.1.1.º a)] La misma vivienda con valores catastrales revisados: el 5 por ciento son 10.000
euros. -/
example : valoracionViviendaSinTopeDe (some (euros 200000)) true 0 = euros 10000 := by decide

/-- [LIRPF 43.1.1.º a)] Sin valor catastral: el 5 por ciento sobre el 50 por ciento del mayor valor, que
con 200.000 euros son 5.000. -/
example : valoracionViviendaSinTopeDe none false (euros 200000) = euros 5000 := by decide

/-- [LIRPF 43.1.1.º a)] El tope del 10 por ciento de las restantes contraprestaciones recorta la
valoración: 20.000 euros de valoración con 100.000 de contraprestaciones dejan 10.000. -/
example : valoracionViviendaPropiedadDe (some (euros 200000)) false 0 (euros 100000) = euros 10000 :=
  by decide

/-- [LIRPF 43.1.1.º a)] Con contraprestaciones altas el tope no liga: 300.000 euros de contraprestaciones
dejan el tope en 30.000 y la valoración en 20.000. -/
example : valoracionViviendaPropiedadDe (some (euros 200000)) false 0 (euros 300000) = euros 20000 :=
  by decide

/-- [LIRPF 43.1.1.º d)] Vivienda no propiedad del pagador con un coste de 30.000 euros: se valora por el
coste, que supera la letra a). -/
example : valoracionViviendaNoPropiedadDe (euros 30000) (some (euros 200000)) false 0
    (euros 300000) = euros 30000 := by decide

/-- [LIRPF 43.1.1.º d)] Si el coste para el pagador es de 2.000 euros, la valoración no baja de los
20.000 de la letra a). -/
example : valoracionViviendaNoPropiedadDe (euros 2000) (some (euros 200000)) false 0
    (euros 300000) = euros 20000 := by decide

/-- [LIRPF 43.1.1.º a)] La valoración de la vivienda propiedad del pagador nunca supera el tope del 10
por ciento de las restantes contraprestaciones. -/
theorem valoracion_vivienda_respeta_el_tope (valorCatastral : Option Centimos) (revisado : Bool)
    (mayorDeComprobadoYPrecio restantesContraprestaciones : Centimos) :
    valoracionViviendaPropiedadDe valorCatastral revisado mayorDeComprobadoYPrecio
      restantesContraprestaciones ≤ topeRestantesContraprestacionesDe restantesContraprestaciones :=
  minCentimos_le_derecha _ _

/-- [LIRPF 43.1.1.º a)] La valoración de la vivienda nunca supera su valoración sin tope. -/
theorem valoracion_vivienda_no_supera_su_valoracion (valorCatastral : Option Centimos)
    (revisado : Bool) (mayorDeComprobadoYPrecio restantesContraprestaciones : Centimos) :
    valoracionViviendaPropiedadDe valorCatastral revisado mayorDeComprobadoYPrecio
      restantesContraprestaciones ≤
      valoracionViviendaSinTopeDe valorCatastral revisado mayorDeComprobadoYPrecio :=
  minCentimos_le_izquierda _ _

/-- [LIRPF 43.1.1.º d)] La vivienda que no es propiedad del pagador nunca se valora por debajo de lo que
daría la letra a). -/
theorem vivienda_no_propiedad_no_baja_de_la_letra_a (costeParaElPagador : Centimos)
    (valorCatastral : Option Centimos) (revisado : Bool) (mayorDeComprobadoYPrecio
    restantesContraprestaciones : Centimos) :
    valoracionViviendaPropiedadDe valorCatastral revisado mayorDeComprobadoYPrecio
      restantesContraprestaciones ≤
      valoracionViviendaNoPropiedadDe costeParaElPagador valorCatastral revisado
        mayorDeComprobadoYPrecio restantesContraprestaciones :=
  maxCentimos_le_derecha _ _

/-- [LIRPF 43.1.1.º a)] La revisión catastral rebaja la valoración al 5 por ciento. -/
theorem revision_catastral_cinco_por_ciento (catastral mayorDeComprobadoYPrecio : Centimos) :
    valoracionViviendaSinTopeDe (some catastral) true mayorDeComprobadoYPrecio =
      aplicarPorcentaje catastral 5 :=
  rfl

/-- [LIRPF 43.1.1.º a)] Sin revisión catastral el porcentaje es del 10 por ciento. -/
theorem sin_revision_catastral_diez_por_ciento (catastral mayorDeComprobadoYPrecio : Centimos) :
    valoracionViviendaSinTopeDe (some catastral) false mayorDeComprobadoYPrecio =
      aplicarPorcentaje catastral 10 :=
  rfl

/-! ### Vehículos automóviles (art. 43.1.1.º b) -/

/-- Propulsión del vehículo a efectos de las reducciones del art. 43.1.1.º b) y del art. 48 bis del
Reglamento. -/
inductive Propulsion where
  /-- Combustión interna que cumple los límites Euro 6 del anexo I del Reglamento (CE) n.º 715/2007. -/
  | combustionEuro6
  /-- Híbrido o propulsado por motores que puedan utilizar autogás (GLP) o gas natural; el argumento
  dice si el vehículo cumple los límites Euro 6 del anexo I del Reglamento (CE) n.º 715/2007, que el
  art. 48 bis, párrafo 2.º, exige también para la reducción del 20 por ciento. -/
  | hibridoOCombustibleAlternativo (limitesEuro6 : Bool)
  /-- Vehículo eléctrico de batería (BEV). -/
  | electricoDeBateria
  /-- Vehículo eléctrico de autonomía extendida (E-REV). -/
  | electricoDeAutonomiaExtendida
  /-- Vehículo eléctrico híbrido enchufable (PHEV). -/
  | electricoHibridoEnchufable
  /-- Cualquier otra propulsión, incluida la de combustión interna que no cumple los límites Euro 6. -/
  | otra
  deriving Repr, DecidableEq

/-- Datos de la utilización o entrega de un vehículo automóvil a efectos del art. 43.1.1.º b). -/
structure Vehiculo where
  /-- El vehículo es propiedad del pagador. -/
  propiedadDelPagador : Bool := true
  /-- [LIRPF 43.1.1.º b)] El coste de adquisición para el pagador, incluidos los tributos que graven la
  operación. -/
  costeDeAdquisicion : Centimos := 0
  /-- [LIRPF 43.1.1.º b)] El valor de mercado que correspondería al vehículo si fuese nuevo, para el
  caso de que no sea propiedad del pagador. -/
  valorDeMercadoComoNuevo : Centimos := 0
  /-- [RIRPF 48 bis] El valor de mercado que correspondería al vehículo si fuera nuevo, antes de
  impuestos, a efectos de los límites de las reducciones. -/
  valorDeMercadoComoNuevoAntesDeImpuestos : Centimos := 0
  /-- Propulsión del vehículo. -/
  propulsion : Propulsion := .otra
  /-- [RIRPF 48 bis] Emisiones oficiales de CO2 en gramos por kilómetro. -/
  emisionesCO2 : Nat := 0
  /-- [RIRPF 48 bis.3.º] Autonomía mínima del vehículo eléctrico híbrido enchufable, en kilómetros. -/
  autonomiaElectricaKm : Nat := 0
  deriving Repr, DecidableEq

set_option linter.unusedVariables false in
/-- [RIRPF 48 bis, párrafo 1.º] [RIRPF 48 bis, párrafo 2.º] [RIRPF 48 bis.3.º] Reducción de la
valoración por eficiencia energética: 15 por ciento para los vehículos de combustión Euro 6 con
emisiones no superiores a 120 g/km y valor no superior a 25.000 euros; 20 por ciento para los híbridos
y los propulsados por GLP o gas natural que cumplan también los límites Euro 6, no superen los 120 g/km
y tengan un valor no superior a 35.000 euros; y 30 por ciento para los eléctricos de batería, de
autonomía extendida y los híbridos enchufables con autonomía mínima de 15 km y valor no superior a
40.000 euros. El párrafo 2.º exige esa reducción «adicionalmente», de modo que eleva únicamente el
límite de valor —de 25.000 a 35.000 euros— y mantiene los demás requisitos del párrafo 1.º. `Criterios`
se recibe para que el llamador no tenga que distinguir el supuesto, pero ninguna de sus bifurcaciones
alcanza a esta regla. -/
def reduccionVehiculoEficienteDe (propulsion : Propulsion) (emisionesCO2 autonomiaElectricaKm : Nat)
    (valorAntesDeImpuestos : Centimos) (c : Criterios := {}) : Nat :=
  match propulsion with
  | .electricoDeBateria => 30
  | .electricoDeAutonomiaExtendida => 30
  | .electricoHibridoEnchufable =>
    if decide (15 ≤ autonomiaElectricaKm) && decide (valorAntesDeImpuestos ≤ euros 40000) then 30
    else 0
  | .hibridoOCombustibleAlternativo limitesEuro6 =>
    if limitesEuro6 && decide (emisionesCO2 ≤ 120) && decide (valorAntesDeImpuestos ≤ euros 35000)
    then 20 else 0
  | .combustionEuro6 =>
    if decide (emisionesCO2 ≤ 120) && decide (valorAntesDeImpuestos ≤ euros 25000) then 15 else 0
  | .otra => 0

/-- [RIRPF 48 bis] Reducción por eficiencia energética del vehículo, sobre los datos de la utilización.
-/
def reduccionVehiculoEficiente (v : Vehiculo) (c : Criterios := {}) : Nat :=
  reduccionVehiculoEficienteDe v.propulsion v.emisionesCO2 v.autonomiaElectricaKm
    v.valorDeMercadoComoNuevoAntesDeImpuestos c

/-- [LIRPF 43.1.1.º b)] Base del 20 por ciento anual: el coste de adquisición si el vehículo es del
pagador y el valor de mercado del vehículo nuevo si no lo es. -/
def baseUsoVehiculoDe (propiedadDelPagador : Bool) (costeDeAdquisicion
    valorDeMercadoComoNuevo : Centimos) : Centimos :=
  if propiedadDelPagador then costeDeAdquisicion else valorDeMercadoComoNuevo

/-- [LIRPF 43.1.1.º b)] Valoración del uso del vehículo: el 20 por ciento anual de la base, reducido hasta
en el porcentaje de eficiencia energética. -/
def valoracionUsoVehiculoDe (propiedadDelPagador : Bool) (costeDeAdquisicion
    valorDeMercadoComoNuevo : Centimos) (reduccion : Nat) : Centimos :=
  let bruto := aplicarPorcentaje (baseUsoVehiculoDe propiedadDelPagador costeDeAdquisicion
    valorDeMercadoComoNuevo) 20
  bruto - aplicarPorcentaje bruto reduccion

/-- [LIRPF 43.1.1.º b)] Valoración del uso del vehículo sobre los datos de la utilización. -/
def valoracionUsoVehiculo (v : Vehiculo) (c : Criterios := {}) : Centimos :=
  valoracionUsoVehiculoDe v.propiedadDelPagador v.costeDeAdquisicion v.valorDeMercadoComoNuevo
    (reduccionVehiculoEficiente v c)

/-- [LIRPF 43.1.1.º b)] En el supuesto de entrega, el coste de adquisición para el pagador con los
tributos que graven la operación. -/
def valoracionEntregaVehiculoDe (costeDeAdquisicion : Centimos) : Centimos := costeDeAdquisicion

/-- [LIRPF 43.1.1.º b)] En el supuesto de uso y posterior entrega, la valoración de la entrega tiene en
cuenta la valoración resultante del uso anterior, con la bifurcación de `Criterios` sobre el descuento
de lo ya imputado. -/
def valoracionEntregaTrasUsoDe (costeDeAdquisicion valoracionDelUsoAnterior : Centimos)
    (descuentaElUso : Bool := true) : Centimos :=
  if descuentaElUso then costeDeAdquisicion - valoracionDelUsoAnterior else costeDeAdquisicion

/-- [LIRPF 43.1.1.º b)] Uso de un vehículo del pagador de 30.000 euros sin reducción: 6.000 euros. -/
example : valoracionUsoVehiculoDe true (euros 30000) 0 0 = euros 6000 := by decide

/-- [LIRPF 43.1.1.º b)] El mismo uso con reducción del 30 por ciento: 4.200 euros. -/
example : valoracionUsoVehiculoDe true (euros 30000) 0 30 = euros 4200 := by decide

/-- [RIRPF 48 bis] Un eléctrico de batería tiene la reducción máxima del 30 por ciento. -/
example : reduccionVehiculoEficienteDe .electricoDeBateria 0 400 (euros 60000) = 30 := by decide

/-- [RIRPF 48 bis.3.º] Un híbrido enchufable de 10 km de autonomía no alcanza el 30 por ciento. -/
example : reduccionVehiculoEficienteDe .electricoHibridoEnchufable 0 10 (euros 30000) = 0 := by decide

/-- [RIRPF 48 bis.3.º] Con 15 km justos y 40.000 euros justos sí lo alcanza. -/
example : reduccionVehiculoEficienteDe .electricoHibridoEnchufable 0 15 (euros 40000) = 30 := by decide

/-- [RIRPF 48 bis.3.º] Con 40.000,01 euros el híbrido enchufable pierde la reducción. -/
example : reduccionVehiculoEficienteDe .electricoHibridoEnchufable 0 15 (centimos 40000 1) = 0 :=
  by decide

/-- [RIRPF 48 bis, párrafo 1.º] Un vehículo de combustión con 120 g/km y 25.000 euros obtiene el 15 por
ciento. -/
example : reduccionVehiculoEficienteDe .combustionEuro6 120 0 (euros 25000) = 15 := by decide

/-- [RIRPF 48 bis, párrafo 1.º] Con 121 g/km ya no lo obtiene. -/
example : reduccionVehiculoEficienteDe .combustionEuro6 121 0 (euros 25000) = 0 := by decide

/-- [RIRPF 48 bis, párrafo 1.º] Con 25.000,01 euros tampoco. -/
example : reduccionVehiculoEficienteDe .combustionEuro6 120 0 (centimos 25000 1) = 0 := by decide

/-- [RIRPF 48 bis, párrafo 2.º] Un híbrido que cumple los límites Euro 6, con 100 g/km y 24.000 euros,
obtiene el 20 por ciento. -/
example : reduccionVehiculoEficienteDe (.hibridoOCombustibleAlternativo true) 100 0 (euros 24000) = 20 :=
  by decide

/-- [RIRPF 48 bis, párrafo 2.º] Un híbrido Euro 6 con 110 g/km y 30.000 euros también: el párrafo 2.º
eleva el límite de valor a 35.000 euros. -/
example : reduccionVehiculoEficienteDe (.hibridoOCombustibleAlternativo true) 110 0 (euros 30000) = 20 :=
  by decide

/-- [RIRPF 48 bis, párrafo 2.º] Con 35.000 euros justos todavía la obtiene. -/
example :
    reduccionVehiculoEficienteDe (.hibridoOCombustibleAlternativo true) 110 0 (euros 35000) = 20 :=
  by decide

/-- [RIRPF 48 bis, párrafo 2.º] Un híbrido con 130 g/km y 24.000 euros no la obtiene: la reducción exige
también las emisiones del párrafo 1.º. -/
example : reduccionVehiculoEficienteDe (.hibridoOCombustibleAlternativo true) 130 0 (euros 24000) = 0 :=
  by decide

/-- [RIRPF 48 bis, párrafo 2.º] Un híbrido Euro 6 con 110 g/km y 36.000 euros tampoco: supera el límite de
valor del párrafo 2.º. -/
example : reduccionVehiculoEficienteDe (.hibridoOCombustibleAlternativo true) 110 0 (euros 36000) = 0 :=
  by decide

/-- [RIRPF 48 bis, párrafo 2.º] Con 35.000,01 euros se pierde la reducción. -/
example :
    reduccionVehiculoEficienteDe (.hibridoOCombustibleAlternativo true) 110 0 (centimos 35000 1) = 0 :=
  by decide

/-- [RIRPF 48 bis, párrafo 2.º] Un híbrido que no cumple los límites Euro 6 no la obtiene aunque respete
las emisiones y el valor. -/
example : reduccionVehiculoEficienteDe (.hibridoOCombustibleAlternativo false) 110 0 (euros 30000) = 0 :=
  by decide

/-- [LIRPF 43.1.1.º b)] Si el vehículo no es propiedad del pagador, el 20 por ciento se aplica sobre el
valor de mercado del vehículo nuevo: 40.000 euros dan 8.000. -/
example : valoracionUsoVehiculoDe false (euros 10000) (euros 40000) 0 = euros 8000 := by decide

/-- [LIRPF 43.1.1.º b)] La entrega se valora por el coste de adquisición. -/
example : valoracionEntregaVehiculoDe (euros 30000) = euros 30000 := by decide

/-- [LIRPF 43.1.1.º b)] Uso y posterior entrega: 30.000 euros de coste menos 12.000 ya imputados por dos
años de uso dejan 18.000. -/
example : valoracionEntregaTrasUsoDe (euros 30000) (euros 12000) = euros 18000 := by decide

/-- [LIRPF 43.1.1.º b)] Con la lectura que no descuenta el uso, la entrega se valora en los 30.000. -/
example : valoracionEntregaTrasUsoDe (euros 30000) (euros 12000) false = euros 30000 := by decide

/-- [RIRPF 48 bis] La reducción por eficiencia nunca supera el 30 por ciento que autoriza la ley. -/
theorem reduccion_vehiculo_acotada (propulsion : Propulsion) (emisionesCO2 autonomiaElectricaKm : Nat)
    (valorAntesDeImpuestos : Centimos) (c : Criterios) :
    reduccionVehiculoEficienteDe propulsion emisionesCO2 autonomiaElectricaKm
      valorAntesDeImpuestos c ≤ 30 := by
  cases propulsion <;> simp only [reduccionVehiculoEficienteDe]
  case electricoDeBateria => decide
  case electricoDeAutonomiaExtendida => decide
  case electricoHibridoEnchufable =>
    split
    · decide
    · decide
  case hibridoOCombustibleAlternativo limitesEuro6 =>
    split
    · decide
    · decide
  case combustionEuro6 =>
    split
    · decide
    · decide
  case otra => decide

/-- [LIRPF 43.1.1.º b)] La valoración del uso nunca supera el 20 por ciento anual de la base. -/
theorem uso_vehiculo_no_supera_el_veinte (propiedadDelPagador : Bool) (costeDeAdquisicion
    valorDeMercadoComoNuevo : Centimos) (reduccion : Nat) :
    valoracionUsoVehiculoDe propiedadDelPagador costeDeAdquisicion valorDeMercadoComoNuevo reduccion ≤
      aplicarPorcentaje (baseUsoVehiculoDe propiedadDelPagador costeDeAdquisicion
        valorDeMercadoComoNuevo) 20 :=
  Nat.sub_le _ _

/-- [LIRPF 43.1.1.º b)] Cuanto mayor es la reducción por eficiencia energética, menor es la valoración del
uso: el vehículo eficiente nunca se valora por encima del no eficiente. -/
theorem uso_vehiculo_baja_con_la_reduccion (propiedadDelPagador : Bool) (costeDeAdquisicion
    valorDeMercadoComoNuevo : Centimos) {reduccionAplicada reduccionMayor : Nat}
    (h : reduccionAplicada ≤ reduccionMayor) :
    valoracionUsoVehiculoDe propiedadDelPagador costeDeAdquisicion valorDeMercadoComoNuevo
        reduccionMayor ≤
      valoracionUsoVehiculoDe propiedadDelPagador costeDeAdquisicion valorDeMercadoComoNuevo
        reduccionAplicada := by
  unfold valoracionUsoVehiculoDe
  exact Nat.sub_le_sub_left
    (Nat.div_le_div_right (Nat.mul_le_mul_left _ h)) _

/-! ### Préstamos con interés inferior al legal (art. 43.1.1.º c) -/

/-- Datos de un préstamo concedido por el pagador (art. 43.1.1.º c). -/
structure Prestamo where
  /-- Capital prestado, en céntimos. -/
  capital : Centimos := 0
  /-- Tipo de interés pagado, en puntos básicos. -/
  tipoPagado : PuntosBasicos := 0
  /-- Tipo de interés legal del dinero vigente en el período, en puntos básicos. -/
  tipoLegalDelDinero : PuntosBasicos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 43.1.1.º c)] Los préstamos con tipos inferiores al legal del dinero se valoran por la
diferencia entre el interés pagado y el interés legal del dinero vigente en el período. -/
def valoracionPrestamoDe (capital : Centimos) (tipoPagado tipoLegalDelDinero : PuntosBasicos) :
    Centimos :=
  if tipoLegalDelDinero ≤ tipoPagado then 0
  else aplicarPB capital (tipoLegalDelDinero - tipoPagado)

/-- [LIRPF 43.1.1.º c)] Valoración del préstamo sobre los datos de la operación. -/
def valoracionPrestamo (p : Prestamo) : Centimos :=
  valoracionPrestamoDe p.capital p.tipoPagado p.tipoLegalDelDinero

/-- [LIRPF 43.1.1.º c)] Préstamo de 10.000 euros sin interés con el interés legal al 3,25 por ciento:
325 euros de renta. -/
example : valoracionPrestamoDe (euros 10000) 0 325 = euros 325 := by decide

/-- [LIRPF 43.1.1.º c)] El mismo préstamo al 2 por ciento: 125 euros. -/
example : valoracionPrestamoDe (euros 10000) 200 325 = euros 125 := by decide

/-- [LIRPF 43.1.1.º c)] Al interés legal no hay renta alguna. -/
example : valoracionPrestamoDe (euros 10000) 325 325 = 0 := by decide

/-- [LIRPF 43.1.1.º c)] Por encima del interés legal tampoco. -/
example : valoracionPrestamoDe (euros 10000) 400 325 = 0 := by decide

/-- [LIRPF 43.1.1.º c)] Un préstamo al interés legal del dinero no genera renta en especie alguna. -/
theorem prestamo_al_tipo_legal_no_genera_renta (capital : Centimos) (tipo : PuntosBasicos) :
    valoracionPrestamoDe capital tipo tipo = 0 := by
  unfold valoracionPrestamoDe
  simp

/-- [LIRPF 43.1.1.º c)] La renta del préstamo crece cuando baja el tipo pagado: con el mismo capital y
un interés legal superior al 2 por ciento, el tipo pagado del 2 por ciento deja menos renta que el 0. -/
theorem prestamo_renta_crece_al_bajar_el_tipo (capital : Centimos) (tipoLegal : PuntosBasicos)
    (h : 200 < tipoLegal) :
    valoracionPrestamoDe capital 200 tipoLegal ≤ valoracionPrestamoDe capital 0 tipoLegal := by
  unfold valoracionPrestamoDe aplicarPB
  split
  · split
    · exact Nat.le_refl 0
    · exact Nat.zero_le _
  · split
    · rename_i h2
      exact absurd h (Nat.not_lt.mpr (Nat.le_trans h2 (by decide : 0 ≤ 200)))
    · simpa using Nat.div_le_div_right (Nat.mul_le_mul_left capital (Nat.sub_le tipoLegal 200))

/-! ### Coste para el pagador y su importe (art. 43.1.1.º d y e) -/

/-- Rentas del art. 43.1.1.º d) que se valoran por el coste para el pagador con los tributos incluidos.
-/
inductive GastoCosteParaElPagador where
  /-- Prestaciones en concepto de manutención, hospedaje, viajes y similares. -/
  | manutencionHospedajeYViajes
  /-- Primas o cuotas satisfechas en virtud de contrato de seguro u otro similar. -/
  | primasDeSeguro
  /-- Cantidades destinadas a gastos de estudios y manutención del contribuyente o de parientes hasta
  el cuarto grado. -/
  | estudiosYManutencionDeParientes
  /-- Utilización de una vivienda que no es propiedad del pagador. -/
  | viviendaNoPropiedadDelPagador
  deriving Repr, DecidableEq

/-- [LIRPF 43.1.1.º d)] Valoración por el coste para el pagador, incluidos los tributos que graven la
operación, de la manutención, hospedaje, viajes y similares, los seguros, los gastos de estudios y
manutención de parientes y la vivienda no propiedad del pagador. -/
def valoracionCosteParaElPagadorDe (_ : GastoCosteParaElPagador) (costeConTributos : Centimos) :
    Centimos := costeConTributos

/-- [LIRPF 43.1.1.º d)] Un viaje que cuesta al pagador 1.200 euros se valora en 1.200 euros. -/
example : valoracionCosteParaElPagadorDe .manutencionHospedajeYViajes (euros 1200) = euros 1200 :=
  by decide

/-- [LIRPF 43.1.1.º e)] Aportaciones y contribuciones que se valoran por su importe. -/
inductive AportacionEmpresarial where
  /-- Contribuciones satisfechas por los promotores de planes de pensiones. -/
  | planesDePensiones
  /-- Contribuciones de las empresas promotoras de la Directiva 2003/41/CE y cantidades para compromisos
  por pensiones de la disposición adicional primera del texto refundido de la Ley de Regulación de los
  Planes y Fondos de Pensiones. -/
  | compromisosPorPensiones
  /-- Cantidades satisfechas por empresarios a los seguros de dependencia. -/
  | segurosDeDependencia
  deriving Repr, DecidableEq

/-- [LIRPF 43.1.1.º e)] Las contribuciones a planes de pensiones, las cantidades para compromisos por
pensiones y las satisfechas a seguros de dependencia se valoran por su importe. -/
def valoracionPorSuImporteDe (_ : AportacionEmpresarial) (importe : Centimos) : Centimos := importe

/-- [LIRPF 43.1.1.º e)] Una contribución de 3.000 euros a un plan de pensiones se valora en 3.000. -/
example : valoracionPorSuImporteDe .planesDePensiones (euros 3000) = euros 3000 := by decide

/-- [LIRPF 43.1.1.º d)] Las cuatro rentas de la letra d) se valoran por el mismo coste para el pagador:
no hay diferencias entre ellas. -/
theorem coste_para_el_pagador_uniforme (costeConTributos : Centimos) :
    valoracionCosteParaElPagadorDe .manutencionHospedajeYViajes costeConTributos =
      valoracionCosteParaElPagadorDe .estudiosYManutencionDeParientes costeConTributos ∧
    valoracionCosteParaElPagadorDe .primasDeSeguro costeConTributos =
      valoracionCosteParaElPagadorDe .viviendaNoPropiedadDelPagador costeConTributos :=
  ⟨rfl, rfl⟩

/-- [LIRPF 43.1.1.º e)] Las tres aportaciones del apartado e) se valoran por su importe. -/
theorem aportaciones_por_su_importe (importe : Centimos) :
    valoracionPorSuImporteDe .planesDePensiones importe = importe ∧
      valoracionPorSuImporteDe .compromisosPorPensiones importe = importe ∧
      valoracionPorSuImporteDe .segurosDeDependencia importe = importe :=
  ⟨rfl, rfl, rfl⟩

/-! ### Precio ofertado al público (art. 43.1.1.º f) -/

/-- Datos del precio ofertado al público a efectos del art. 43.1.1.º f). -/
structure PrecioOfertadoAlPublico where
  /-- Precio de catálogo o de venta al público del bien, derecho o servicio. -/
  precioDeCatalogo : Centimos := 0
  /-- Descuentos ofertados a otros colectivos de similares características a los trabajadores. -/
  descuentoAColectivosSimilares : Centimos := 0
  /-- Descuentos promocionales de carácter general en vigor al satisfacer la retribución. -/
  descuentoPromocionalEnVigor : Centimos := 0
  /-- Cualesquiera otros descuentos, que solo se admiten hasta el 15 por ciento y 1.000 euros anuales.
  -/
  otroDescuento : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 43.1.1.º f)] [RIRPF 48] Descuentos ordinarios o comunes: los ofertados a otros colectivos de
similares características, los promocionales generales en vigor y los demás, estos últimos solo hasta el
15 por ciento del precio y 1.000 euros anuales. -/
def descuentoAdmisibleDe (precioDeCatalogo descuentoAColectivosSimilares descuentoPromocionalEnVigor
    otroDescuento : Centimos) : Centimos :=
  minCentimos precioDeCatalogo
    (descuentoAColectivosSimilares + descuentoPromocionalEnVigor +
      minCentimos otroDescuento (minCentimos (aplicarPorcentaje precioDeCatalogo 15) (euros 1000)))

/-- [LIRPF 43.1.1.º f)] Precio ofertado al público: el del art. 60 del TRLGDCU deduciendo los descuentos
ordinarios o comunes. -/
def precioOfertadoAlPublicoDe (precioDeCatalogo descuentoAColectivosSimilares
    descuentoPromocionalEnVigor otroDescuento : Centimos) : Centimos :=
  precioDeCatalogo - descuentoAdmisibleDe precioDeCatalogo descuentoAColectivosSimilares
    descuentoPromocionalEnVigor otroDescuento

/-- [LIRPF 43.1.1.º f)] Precio ofertado al público sobre los datos del establecimiento. -/
def precioOfertadoAlPublico (p : PrecioOfertadoAlPublico) : Centimos :=
  precioOfertadoAlPublicoDe p.precioDeCatalogo p.descuentoAColectivosSimilares
    p.descuentoPromocionalEnVigor p.otroDescuento

/-- [LIRPF 43.1.1.º f)] Cuando el pagador tiene como actividad habitual la realización de la actividad, la
valoración no puede ser inferior al precio ofertado al público. -/
def valoracionMinimaDelPrestadorHabitualDe (precioOfertado valoracionPorLasReglasGenerales : Centimos) :
    Centimos :=
  maxCentimos valoracionPorLasReglasGenerales precioOfertado

/-- [LIRPF 43.1.1.º f)] Un curso de 1.000 euros con un 10 por ciento de descuento a colectivos similares
se valora, como mínimo, en 900 euros. -/
example : precioOfertadoAlPublicoDe (euros 1000) (euros 100) 0 0 = euros 900 := by decide

/-- [LIRPF 43.1.1.º f)] Un descuento promocional general en vigor se deduce íntegro: 1.000 euros menos
200 se quedan en 800. -/
example : precioOfertadoAlPublicoDe (euros 1000) 0 (euros 200) 0 = euros 800 := by decide

/-- [RIRPF 48] Un descuento de otro tipo de 100 euros sobre un precio de 1.000 se admite íntegro, porque
no llega ni al 15 por ciento ni a 1.000 euros. -/
example : precioOfertadoAlPublicoDe (euros 1000) 0 0 (euros 100) = euros 900 := by decide

/-- [RIRPF 48] Un descuento de otro tipo de 500 euros sobre 1.000 ya excede el 15 por ciento y se corta en
150 euros. -/
example : precioOfertadoAlPublicoDe (euros 1000) 0 0 (euros 500) = centimos 850 00 := by decide

/-- [RIRPF 48] Otro descuento de 12.000 euros sobre 10.000 se limita a 1.000 euros anuales, que es menos
que el 15 por ciento del precio. -/
example : precioOfertadoAlPublicoDe (euros 10000) 0 0 (euros 12000) = euros 9000 := by decide

/-- [RIRPF 48] Sobre un precio de 100.000 euros el otro descuento se corta en los 1.000 euros anuales. -/
example : precioOfertadoAlPublicoDe (euros 100000) 0 0 (euros 50000) = euros 99000 := by decide

/-- [LIRPF 43.1.1.º f), párrafo tercero] Cuando la renta consiste en la cesión del uso de vehículos
considerados eficientes energéticamente, la valoración resultante se puede reducir hasta en el 30 por
ciento, en los términos y condiciones del art. 48 bis del Reglamento. -/
def valoracionCesionDeUsoVehiculoEficienteDe (valoracion : Centimos) (reduccion : Nat) : Centimos :=
  valoracion - aplicarPorcentaje valoracion reduccion

/-- [LIRPF 43.1.1.º f), párrafo tercero] Una cesión de uso valorada en 5.000 euros con un vehículo
eléctrico de batería —reducción del 30 por ciento— se queda en 3.500. -/
example : valoracionCesionDeUsoVehiculoEficienteDe (euros 5000)
    (reduccionVehiculoEficienteDe .electricoDeBateria 0 0 (euros 60000)) = euros 3500 := by decide

/-- [LIRPF 43.1.1.º f), párrafo tercero] Una cesión de uso con un vehículo no eficiente no admite
reducción: los 5.000 euros se valoran en 5.000. -/
example : valoracionCesionDeUsoVehiculoEficienteDe (euros 5000)
    (reduccionVehiculoEficienteDe .otra 200 0 (euros 60000)) = euros 5000 := by decide

/-- [LIRPF 43.1.1.º f), párrafo tercero] La reducción de la cesión de uso nunca incrementa la valoración
resultante. -/
theorem cesion_uso_eficiente_no_aumenta_la_valoracion (valoracion reduccion : Centimos) :
    valoracionCesionDeUsoVehiculoEficienteDe valoracion reduccion ≤ valoracion :=
  Nat.sub_le _ _

/-- [LIRPF 43.1.1.º f)] La valoración del prestador habitual nunca baja del precio ofertado al público.
-/
theorem valoracion_no_baja_del_precio_ofertado (precioOfertado valoracionPorLasReglasGenerales :
    Centimos) :
    precioOfertado ≤ valoracionMinimaDelPrestadorHabitualDe precioOfertado
      valoracionPorLasReglasGenerales :=
  maxCentimos_le_derecha _ _

/-- [RIRPF 48] El precio ofertado al público nunca es negativo: los descuentos admisibles no superan el
precio de catálogo. -/
theorem precio_ofertado_no_negativo (p : PrecioOfertadoAlPublico) : 0 ≤ precioOfertadoAlPublico p :=
  Nat.zero_le _

/-- [RIRPF 48] Los descuentos admisibles nunca superan el precio de catálogo. -/
theorem descuento_admisible_acotado (precio descuentoAColectivosSimilares descuentoPromocionalEnVigor
    otroDescuento : Centimos) :
    descuentoAdmisibleDe precio descuentoAColectivosSimilares descuentoPromocionalEnVigor otroDescuento
      ≤ precio :=
  minCentimos_le_izquierda _ _

/-- [RIRPF 48] El descuento «de otro tipo» admisible nunca supera los 1.000 euros anuales. -/
theorem otro_descuento_admisible_acotado (precio otroDescuento : Centimos) :
    minCentimos otroDescuento (minCentimos (aplicarPorcentaje precio 15) (euros 1000)) ≤ euros 1000 :=
  Nat.le_trans (minCentimos_le_derecha _ _) (minCentimos_le_derecha _ _)

/-! ### Acciones de empresa emergente (art. 43.1.1.º g) -/

/-- Datos de la valoración de las acciones de una empresa emergente (art. 43.1.1.º g). -/
structure AccionesDeEmpresaEmergente where
  /-- [LIRPF 43.1.1.º g)] Valor de las acciones o participaciones suscritas por un tercero independiente
  en la última ampliación de capital realizada en el año anterior a la entrega. -/
  valorSuscritoPorTerceroIndependiente : Option Centimos := none
  /-- [LIRPF 43.1.1.º g)] Valor de mercado de las acciones en el momento de la entrega al trabajador,
  para cuando no hubo ampliación. -/
  valorDeMercadoEnLaEntrega : Centimos := 0
  deriving Repr, DecidableEq

/-- [LIRPF 43.1.1.º g)] Las acciones de la empresa emergente se valoran por el valor suscrito por el
tercero independiente en la última ampliación del año anterior y, de no haberse producido, por el valor
de mercado en el momento de la entrega. -/
def valoracionAccionesEmergenteDe (valorSuscritoPorTerceroIndependiente : Option Centimos)
    (valorDeMercadoEnLaEntrega : Centimos) : Centimos :=
  match valorSuscritoPorTerceroIndependiente with
  | some valor => valor
  | none => valorDeMercadoEnLaEntrega

/-- [LIRPF 43.1.1.º g)] Valoración sobre los datos de la entrega. -/
def valoracionAccionesEmergente (a : AccionesDeEmpresaEmergente) : Centimos :=
  valoracionAccionesEmergenteDe a.valorSuscritoPorTerceroIndependiente a.valorDeMercadoEnLaEntrega

/-- [LIRPF 43.1.1.º g)] Con ampliación previa manda el valor del tercero independiente: 90 euros por
acción aunque el mercado esté en 150. -/
example : valoracionAccionesEmergenteDe (some (euros 90)) (euros 150) = euros 90 := by decide

/-- [LIRPF 43.1.1.º g)] Sin ampliación manda el valor de mercado en la entrega. -/
example : valoracionAccionesEmergenteDe none (euros 150) = euros 150 := by decide

/-- [LIRPF 43.1.1.º g)] La ampliación del año anterior desplaza al valor de mercado en la entrega. -/
theorem ampliacion_prevalece_sobre_el_mercado (valorSuscrito valorDeMercadoEnLaEntrega : Centimos) :
    valoracionAccionesEmergenteDe (some valorSuscrito) valorDeMercadoEnLaEntrega = valorSuscrito :=
  rfl

/-! ### Ganancias patrimoniales en especie (art. 43.1.2.º) -/

/-- [LIRPF 43.1.2.º] Las ganancias patrimoniales en especie se valoran conforme a los arts. 34 y 37 de
esta ley; el módulo recibe el resultado de esas reglas, que se formalizan en
`LeyEspanola.IRPF.GananciasPatrimoniales`. -/
def valoracionGananciaPatrimonialEnEspecie (valorArts34y37 : Centimos) : Centimos := valorArts34y37

/-- [LIRPF 43.1.2.º] Una ganancia patrimonial en especie valorada en 5.000 euros por los arts. 34 y 37 se
computa por esos 5.000. -/
example : valoracionGananciaPatrimonialEnEspecie (euros 5000) = euros 5000 := by decide

/-! ### Aplicación de las reglas de valoración -/

/-- Bienes, derechos o servicios cuya valoración regulan las especialidades del art. 43.1.1.º. -/
inductive BienEnEspecie where
  /-- Vivienda propiedad del pagador, letra a). -/
  | viviendaPropiedad (v : Vivienda)
  /-- Vivienda que no es propiedad del pagador, letras a) y d). -/
  | viviendaNoPropiedad (v : Vivienda)
  /-- Uso de un vehículo automóvil, letra b). -/
  | vehiculoEnUso (v : Vehiculo)
  /-- Entrega de un vehículo automóvil, letra b). -/
  | vehiculoEntregado (v : Vehiculo)
  /-- Uso y posterior entrega de un vehículo automóvil, letra b), párrafo cuarto. -/
  | vehiculoEntregadoTrasUso (v : Vehiculo) (valoracionDelUsoAnterior : Centimos)
  /-- Préstamo con interés inferior al legal del dinero, letra c). -/
  | prestamo (p : Prestamo)
  /-- Manutención, hospedaje, viajes y similares, letra d). -/
  | manutencionHospedajeYViajes (costeConTributos : Centimos)
  /-- Primas o cuotas de seguro u otro similar, letra d). -/
  | primasDeSeguro (costeConTributos : Centimos)
  /-- Gastos de estudios y manutención de parientes hasta el cuarto grado, letra d). -/
  | estudiosYManutencion (costeConTributos : Centimos)
  /-- Contribuciones a planes de pensiones, compromisos por pensiones y seguros de dependencia, letra e).
  -/
  | aportacion (clase : AportacionEmpresarial) (importe : Centimos)
  /-- Retribución satisfecha por empresa cuya actividad habitual es la que genera la renta, letra f). -/
  | prestadorHabitual (p : PrecioOfertadoAlPublico) (valoracionPorLasReglasGenerales : Centimos)
  /-- Acciones o participaciones de empresa emergente, letra g). -/
  | accionesDeEmergente (a : AccionesDeEmpresaEmergente)
  /-- Ganancia patrimonial en especie, número 2.º, con el valor de los arts. 34 y 37. -/
  | gananciaPatrimonial (valorArts34y37 : Centimos)
  /-- Cualquier otra renta en especie: valor normal de mercado. -/
  | valorNormalDeMercado (importe : Centimos)

/-- [LIRPF 43.1] Valoración de una renta en especie conforme al apartado 1: regla general del valor
normal de mercado y especialidades del número 1.º, con la remisión del número 2.º a los arts. 34 y 37.
-/
def valoracionEnEspecie (b : BienEnEspecie) (c : Criterios := {}) : Centimos :=
  match b with
  | .viviendaPropiedad v => valoracionViviendaPropiedad v
  | .viviendaNoPropiedad v => valoracionViviendaNoPropiedad v
  | .vehiculoEnUso v => valoracionUsoVehiculo v c
  | .vehiculoEntregado v => valoracionEntregaVehiculoDe v.costeDeAdquisicion
  | .vehiculoEntregadoTrasUso v usoAnterior =>
    valoracionEntregaTrasUsoDe v.costeDeAdquisicion usoAnterior c.entregaTrasUsoDescuentaElValorDelUso
  | .prestamo p => valoracionPrestamo p
  | .manutencionHospedajeYViajes coste => valoracionCosteParaElPagadorDe .manutencionHospedajeYViajes coste
  | .primasDeSeguro coste => valoracionCosteParaElPagadorDe .primasDeSeguro coste
  | .estudiosYManutencion coste => valoracionCosteParaElPagadorDe .estudiosYManutencionDeParientes coste
  | .aportacion clase importe => valoracionPorSuImporteDe clase importe
  | .prestadorHabitual p valoracion =>
    valoracionMinimaDelPrestadorHabitualDe (precioOfertadoAlPublico p) valoracion
  | .accionesDeEmergente a => valoracionAccionesEmergente a
  | .gananciaPatrimonial valor => valoracionGananciaPatrimonialEnEspecie valor
  | .valorNormalDeMercado importe => valorNormalDeMercado importe

/-- [LIRPF 43.1] Vivienda de 200.000 euros de valor catastral sin revisar y 300.000 de restantes
contraprestaciones, para las comprobaciones. -/
def viviendaDePrueba : Vivienda :=
  { valorCatastral := some (euros 200000), restantesContraprestaciones := euros 300000 }

/-- [LIRPF 43.1] La vivienda propiedad del pagador se valora con la letra a) del número 1.º. -/
example : valoracionEnEspecie (.viviendaPropiedad (viviendaDePrueba)) = euros 20000 := by decide

/-- [LIRPF 43.1] Una renta sin regla especial se valora por su valor normal de mercado. -/
example : valoracionEnEspecie (.valorNormalDeMercado (euros 750)) = euros 750 := by decide

/-- [LIRPF 43.1] La valoración de una renta en especie sin regla especial es su valor normal de mercado.
-/
theorem valoracion_por_mercado (importe : Centimos) (c : Criterios) :
    valoracionEnEspecie (.valorNormalDeMercado importe) c = importe :=
  rfl

/-- [LIRPF 43.1.1.º d)] La valoración de la manutención, el hospedaje o los viajes es el coste para el
pagador, no su valor normal de mercado. -/
theorem manutencion_por_coste (coste : Centimos) (c : Criterios) :
    valoracionEnEspecie (.manutencionHospedajeYViajes coste) c = coste :=
  rfl

/-! ## Adición del ingreso a cuenta (art. 43.2) -/

/-- [LIRPF 43.2] Renta en especie computable: al valor obtenido con las normas de valoración de la ley se
adiciona el ingreso a cuenta, salvo que su importe se hubiera repercutido al perceptor de la renta. -/
def rentaEnEspecieComputableDe (valoracion ingresoACuenta : Centimos) (repercutido : Bool) :
    Centimos :=
  if repercutido then valoracion else valoracion + ingresoACuenta

/-- [LIRPF 43.2] Renta computable de un bien en especie, con la valoración del art. 43.1 y la adición del
ingreso a cuenta. -/
def rentaEnEspecieComputable (b : BienEnEspecie) (ingresoACuenta : Centimos) (repercutido : Bool)
    (c : Criterios := {}) : Centimos :=
  rentaEnEspecieComputableDe (valoracionEnEspecie b c) ingresoACuenta repercutido

/-- [LIRPF 43.2] Un ingreso a cuenta de 3.000 euros no repercutido se adiciona a los 20.000 de valoración
de la vivienda: 23.000. -/
example : rentaEnEspecieComputableDe (euros 20000) (euros 3000) false = euros 23000 := by decide

/-- [LIRPF 43.2] Si el ingreso a cuenta se repercutió al perceptor, la renta computable no se incrementa.
-/
example : rentaEnEspecieComputableDe (euros 20000) (euros 3000) true = euros 20000 := by decide

/-- [LIRPF 43.2] Sin ingreso a cuenta el valor no se altera. -/
example : rentaEnEspecieComputableDe (euros 20000) 0 false = euros 20000 := by decide

/-- [LIRPF 43.2] Un ingreso a cuenta repercutido no se adiciona al valor de la renta. -/
theorem ingreso_repercutido_no_se_adiciona (valoracion ingresoACuenta : Centimos) :
    rentaEnEspecieComputableDe valoracion ingresoACuenta true = valoracion :=
  rfl

/-- [LIRPF 43.2] Un ingreso a cuenta no repercutido se adiciona íntegro al valor de la renta. -/
theorem ingreso_no_repercutido_se_adiciona (valoracion ingresoACuenta : Centimos) :
    rentaEnEspecieComputableDe valoracion ingresoACuenta false = valoracion + ingresoACuenta :=
  rfl

/-- [LIRPF 43.2] La renta computable nunca es inferior al valor de la renta en especie. -/
theorem renta_computable_no_inferior (valoracion ingresoACuenta : Centimos) (repercutido : Bool) :
    valoracion ≤ rentaEnEspecieComputableDe valoracion ingresoACuenta repercutido := by
  unfold rentaEnEspecieComputableDe
  split
  · exact Nat.le_refl valoracion
  · exact Nat.le_add_right valoracion ingresoACuenta

/-- [LIRPF 43.2] Sin ingreso a cuenta la renta computable coincide con la valoración, se haya repercutido
o no. -/
theorem renta_computable_sin_ingreso (valoracion : Centimos) (repercutido : Bool) :
    rentaEnEspecieComputableDe valoracion 0 repercutido = valoracion := by
  cases repercutido <;> rfl

/-- [LIRPF 43.2] Adicionar el ingreso a cuenta es monótono: un ingreso mayor no reduce la renta
computable. -/
theorem renta_computable_monotona (valoracion ingresoACuenta1 ingresoACuenta2 : Centimos)
    (h : ingresoACuenta1 ≤ ingresoACuenta2) (repercutido : Bool) :
    rentaEnEspecieComputableDe valoracion ingresoACuenta1 repercutido ≤
      rentaEnEspecieComputableDe valoracion ingresoACuenta2 repercutido := by
  unfold rentaEnEspecieComputableDe
  split
  · exact Nat.le_refl valoracion
  · exact Nat.add_le_add_left h valoracion

/-- [LIRPF 43.1.1.º a) y 43.2] Renta computable de la vivienda: con
`Criterios.topeRestantesContraprestacionesIncluyeIngresoACuenta` el tope del 10 por ciento se aplica al
valor ya incrementado con el ingreso a cuenta; sin él, el tope se aplica a la valoración y el ingreso se
adiciona después. -/
def rentaComputableViviendaDe (valoracionSinTope tope ingresoACuenta : Centimos)
    (repercutido : Bool) (c : Criterios := {}) : Centimos :=
  if c.topeRestantesContraprestacionesIncluyeIngresoACuenta then
    minCentimos (rentaEnEspecieComputableDe valoracionSinTope ingresoACuenta repercutido) tope
  else
    rentaEnEspecieComputableDe (minCentimos valoracionSinTope tope) ingresoACuenta repercutido

/-- [LIRPF 43.1.1.º a) y 43.2] Renta computable de la vivienda propiedad del pagador, con el tope y el
ingreso a cuenta. -/
def rentaComputableVivienda (v : Vivienda) (ingresoACuenta : Centimos) (repercutido : Bool)
    (c : Criterios := {}) : Centimos :=
  rentaComputableViviendaDe
    (valoracionViviendaSinTopeDe v.valorCatastral v.catastralRevisadoEnPeriodoOEnLosDiezAnteriores
      v.mayorDeComprobadoYPrecio)
    (topeRestantesContraprestacionesDe v.restantesContraprestaciones) ingresoACuenta repercutido c

set_option linter.unusedVariables false in
/-- [LIRPF 43.1.1.º d) y 43.2] Renta computable de la vivienda que no es propiedad del pagador: coste para
el pagador con el suelo de la letra a) y adición del ingreso a cuenta. `Criterios` se recibe para que el
llamador no tenga que distinguir el supuesto, pero su bifurcación sobre el tope no altera el resultado:
la letra d) no somete esta valoración al tope del 10 por ciento. -/
def rentaComputableViviendaNoPropiedad (v : Vivienda) (ingresoACuenta : Centimos)
    (repercutido : Bool) (c : Criterios := {}) : Centimos :=
  rentaEnEspecieComputableDe (valoracionViviendaNoPropiedad v) ingresoACuenta repercutido

/-- [LIRPF 43.1.1.º a) y 43.2] Vivienda valorada en 15.000 euros con un tope de 10.000 y un ingreso a
cuenta de 2.000 no repercutido: con el tope aplicado a la valoración la renta es 12.000. -/
example : rentaComputableViviendaDe (euros 15000) (euros 10000) (euros 2000) false = euros 12000 :=
  by decide

/-- [LIRPF 43.1.1.º a) y 43.2] Con el tope aplicado al valor ya incrementado, la misma vivienda deja
10.000 euros de renta computable. -/
example : rentaComputableViviendaDe (euros 15000) (euros 10000) (euros 2000) false
    { topeRestantesContraprestacionesIncluyeIngresoACuenta := true } = euros 10000 := by decide

/-- [LIRPF 43.1.1.º a) y 43.2] Si el ingreso a cuenta se repercutió, la renta computable de la vivienda es
la valoración con el tope. -/
example : rentaComputableViviendaDe (euros 15000) (euros 10000) (euros 2000) true = euros 10000 :=
  by decide

/-- [LIRPF 43.2] Con el tope aplicado al valor incrementado, la renta computable de la vivienda nunca
supera el 10 por ciento de las restantes contraprestaciones. -/
theorem renta_computable_vivienda_respeta_el_tope (valoracionSinTope tope ingresoACuenta : Centimos)
    (repercutido : Bool) (c : Criterios)
    (h : c.topeRestantesContraprestacionesIncluyeIngresoACuenta = true) :
    rentaComputableViviendaDe valoracionSinTope tope ingresoACuenta repercutido c ≤ tope := by
  unfold rentaComputableViviendaDe
  rw [h]
  exact minCentimos_le_derecha _ _

/-- [LIRPF 43.1.1.º a) y 43.2] Cuando el tope no liga y el ingreso a cuenta no se repercutió, la renta
computable es la valoración más el ingreso. -/
theorem renta_computable_vivienda_sin_tope (valoracionSinTope tope ingresoACuenta : Centimos)
    (h : valoracionSinTope ≤ tope) :
    rentaComputableViviendaDe valoracionSinTope tope ingresoACuenta false =
      valoracionSinTope + ingresoACuenta := by
  unfold rentaComputableViviendaDe rentaEnEspecieComputableDe minCentimos
  simp [h]

/-! ## Disposición transitoria vigésima cuarta -/

/-- Datos del régimen transitorio de la vivienda de la DT 24.ª -/
structure ViviendaTransitoria where
  /-- Período impositivo al que se imputa el rendimiento. -/
  periodoImpositivo : Nat := 2013
  /-- [LIRPF DT24] La entidad empleadora ya venía satisfaciendo los rendimientos en relación con esa
  vivienda con anterioridad a 4 de octubre de 2012. -/
  satisfechosConAnterioridadA4DeOctubreDe2012 : Bool := false
  /-- [LIRPF DT24] La vivienda es propiedad del pagador: fuera del supuesto de la disposición. -/
  viviendaPropiedadDelPagador : Bool := false
  /-- [LIRPF DT24] Se opta por la valoración conforme a la redacción del art. 43.1.1.º a) en vigor a 31 de
  diciembre de 2012. -/
  optaPorLaRedaccionDe2012 : Bool := true
  deriving Repr, DecidableEq

/-- [LIRPF DT24] Requisitos del régimen transitorio: período impositivo 2013, rendimientos que la entidad
ya satisfacía con anterioridad a 4 de octubre de 2012 y vivienda que no es propiedad del pagador. -/
def aplicaDT24De (periodoImpositivo : Nat) (satisfechosConAnterioridadA4DeOctubreDe2012 : Bool)
    (viviendaPropiedadDelPagador : Bool) : Bool :=
  !viviendaPropiedadDelPagador && satisfechosConAnterioridadA4DeOctubreDe2012 &&
    decide (periodoImpositivo = 2013)

/-- [LIRPF DT24] El régimen transitorio procede sobre los datos de la vivienda. -/
def aplicaDT24 (v : ViviendaTransitoria) : Bool :=
  aplicaDT24De v.periodoImpositivo v.satisfechosConAnterioridadA4DeOctubreDe2012
    v.viviendaPropiedadDelPagador

/-- [LIRPF DT24] Predicado de procedencia del régimen transitorio, decidible sobre los datos. -/
def AplicaDT24 (v : ViviendaTransitoria) : Prop := aplicaDT24 v = true

instance (v : ViviendaTransitoria) : Decidable (AplicaDT24 v) :=
  inferInstanceAs (Decidable (_ = true))

/-- [LIRPF DT24] Valoración de 2013 con opción por la redacción anterior a la Ley 16/2012. -/
example : AplicaDT24
    { periodoImpositivo := 2013, satisfechosConAnterioridadA4DeOctubreDe2012 := true } := by decide

/-- [LIRPF DT24] En 2014 el régimen transitorio ya no procede. -/
example : ¬ AplicaDT24
    { periodoImpositivo := 2014, satisfechosConAnterioridadA4DeOctubreDe2012 := true } := by decide

/-- [LIRPF DT24] Si la entidad empezó a satisfacer los rendimientos después del 4 de octubre de 2012, no
procede. -/
example : ¬ AplicaDT24 { periodoImpositivo := 2013 } := by decide

/-- [LIRPF DT24] Para la vivienda propiedad del pagador tampoco: la disposición solo alcanza a la que no lo
es. -/
example : ¬ AplicaDT24
    { periodoImpositivo := 2013, satisfechosConAnterioridadA4DeOctubreDe2012 := true,
      viviendaPropiedadDelPagador := true } := by decide

/-- [LIRPF DT24] El régimen transitorio se agota con el período impositivo 2013. -/
theorem dt24_solo_2013 (periodoImpositivo : Nat) (satisfechos : Bool) (propia : Bool)
    (h : periodoImpositivo ≠ 2013) : aplicaDT24De periodoImpositivo satisfechos propia = false := by
  unfold aplicaDT24De
  have h13 : decide (periodoImpositivo = 2013) = false := by
    simp [h]
  rw [h13]
  cases propia <;> cases satisfechos <;> rfl

/-- [LIRPF DT24] Sin la antigüedad exigida —rendimientos satisfechos con anterioridad a 4 de octubre de
2012— el régimen transitorio no se aplica, en ningún período impositivo. -/
theorem dt24_exige_antiguedad (periodoImpositivo : Nat) (propia : Bool) :
    aplicaDT24De periodoImpositivo false propia = false := by
  unfold aplicaDT24De
  cases propia <;> rfl

/-- [LIRPF DT24] El régimen transitorio no alcanza a la vivienda propiedad del pagador. -/
theorem dt24_no_para_vivienda_propia (periodoImpositivo : Nat) (satisfechos : Bool) :
    aplicaDT24De periodoImpositivo satisfechos true = false := by
  unfold aplicaDT24De
  simp

/-- [LIRPF DT24] Valoración de la vivienda no propiedad del pagador con el régimen transitorio: si procede
y se opta por la redacción de 2012, se aplica esa valoración y se le adiciona el ingreso a cuenta
conforme al art. 43.2. -/
def rentaViviendaNoPropiedadConDT24 (v : Vivienda) (t : ViviendaTransitoria)
    (valoracionRedaccion2012 ingresoACuenta : Centimos) (repercutido : Bool) : Centimos :=
  let valoracion :=
    if aplicaDT24 t && t.optaPorLaRedaccionDe2012 then valoracionRedaccion2012
    else valoracionViviendaNoPropiedad v
  rentaEnEspecieComputableDe valoracion ingresoACuenta repercutido

/-- [LIRPF DT24] Con el régimen transitorio y opción por la redacción de 2012, la valoración es la de
entonces —8.000 euros— y no la de la letra d) vigente. -/
example : rentaViviendaNoPropiedadConDT24 viviendaDePrueba
    { periodoImpositivo := 2013, satisfechosConAnterioridadA4DeOctubreDe2012 := true }
    (euros 8000) 0 false = euros 8000 := by decide

/-- [LIRPF DT24] Sin los requisitos se aplica la valoración vigente de la letra d). -/
example : rentaViviendaNoPropiedadConDT24 viviendaDePrueba
    { periodoImpositivo := 2014, satisfechosConAnterioridadA4DeOctubreDe2012 := true }
    (euros 8000) 0 false = valoracionViviendaNoPropiedad viviendaDePrueba := by decide

/-- [LIRPF DT24] El régimen transitorio es una opción: sin optar por la redacción de 2012 se aplica la
valoración vigente aunque los requisitos concurran. -/
theorem dt24_es_una_opcion (v : Vivienda) (t : ViviendaTransitoria) (valoracionRedaccion2012 ingresoACuenta :
    Centimos) (repercutido : Bool) (h : t.optaPorLaRedaccionDe2012 = false) :
    rentaViviendaNoPropiedadConDT24 v t valoracionRedaccion2012 ingresoACuenta repercutido =
      rentaEnEspecieComputableDe (valoracionViviendaNoPropiedad v) ingresoACuenta repercutido := by
  unfold rentaViviendaNoPropiedadConDT24
  rw [h]
  simp

/-- [LIRPF DT24] Con los requisitos cumplidos y la opción ejercida, la valoración de 2012 sustituye a la
vigente. -/
theorem dt24_aplica_la_redaccion_de_2012 (v : Vivienda) (valoracionRedaccion2012 ingresoACuenta : Centimos)
    (repercutido : Bool) :
    rentaViviendaNoPropiedadConDT24 v
      { periodoImpositivo := 2013, satisfechosConAnterioridadA4DeOctubreDe2012 := true }
      valoracionRedaccion2012 ingresoACuenta repercutido =
      rentaEnEspecieComputableDe valoracionRedaccion2012 ingresoACuenta repercutido := by
  unfold rentaViviendaNoPropiedadConDT24 aplicaDT24 aplicaDT24De
  simp

/-! ## Propuestas para el núcleo -/

/- Nada de este módulo se propone para `LeyEspanola/Nucleo/`: las reglas de los arts. 42, 43 y de la
disposición transitoria vigésima cuarta son propias del IRPF y no se comparten con otros títulos. Los
tipos comunes que ya existen (`Centimos`, `PuntosBasicos`, `aplicarPB`, `aplicarPorcentaje`,
`minCentimos`, `GradoDiscapacidad`) se importan de `LeyEspanola.IRPF.Tipos`. -/
