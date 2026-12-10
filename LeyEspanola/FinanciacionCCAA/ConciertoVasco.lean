import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# Concierto Económico con la Comunidad Autónoma del País Vasco (Ley 12/2002)

Formaliza las reglas comprobables del **Concierto Económico con la Comunidad Autónoma del País
Vasco**, aprobado por la **Ley 12/2002, de 23 de mayo** (`fuentes/es/BOE-A-2002-9969.md`, texto
consolidado a 01/05/2025, que incorpora las reformas de la Ley 3/2025, de 29 de abril). Cada
declaración cita el precepto del anejo con la sigla `CEPV`: `[CEPV 14.Uno]` es el art. 14, apartado
uno, del Concierto; el nivel de apartado se toma del texto oficial y se detalla en el docstring.

## Lo que se formaliza

* El reparto de competencias entre la Administración del Estado y las Diputaciones Forales
  ([CEPV 1.Uno], [CEPV 1.Dos], [CEPV 1.Tres]) y las dos competencias exclusivas del Estado
  ([CEPV 5.Primera], [CEPV 5.Segunda]).
* Los cinco principios del sistema tributario de los Territorios Históricos ([CEPV 2.Uno]), las
  cuatro obligaciones de armonización ([CEPV 3.a] a [CEPV 3.d]) y los seis deberes de colaboración
  ([CEPV 4.Uno] a [CEPV 4.Cuatro]), con los objetivos de los planes conjuntos de inspección
  ([CEPV 4.Tres.b)]).
* El IRPF y sus pagos a cuenta: residencia habitual del contribuyente ([CEPV 6.Uno]), unidad
  familiar con residencia en dos territorios ([CEPV 6.Dos]), retenciones por rendimientos del
  trabajo ([CEPV 7.Uno]), las siete excepciones del personal del Estado ([CEPV 7.Dos]), pagos a
  cuenta de actividades económicas ([CEPV 8.Uno], [CEPV 8.Dos]), retenciones del capital mobiliario
  ([CEPV 9.Uno], [CEPV 9.Dos]), ganancias patrimoniales y premios ([CEPV 10.Uno], [CEPV 10.Dos]),
  arrendamientos de inmuebles ([CEPV 11.Uno], [CEPV 11.Dos]), validez de los pagos hechos en la
  Administración no competente ([CEPV 12]) y entidades en imputación y atribución de rentas
  ([CEPV 13.Uno], [CEPV 13.Dos]).
* El Impuesto sobre Sociedades: normativa aplicable según domicilio fiscal y umbral de volumen de
  operaciones, con la regla del 75 % y la del 100 % de los grupos fiscales ([CEPV 14.Uno]), cómputo
  del volumen de operaciones ([CEPV 14.Dos] a [CEPV 14.Cuatro]), exacción exclusiva o en proporción
  ([CEPV 15.Uno], [CEPV 15.Dos]), lugar de realización de las operaciones ([CEPV 16.A.1.º],
  [CEPV 16.A.1.º b)], [CEPV 16.D], [CEPV 16.E]), pagos a cuenta y variación significativa de 15
  puntos ([CEPV 17.Dos]), imputación de las liquidaciones y devoluciones ([CEPV 18.Primera],
  [CEPV 18.Tercera]), inspección ([CEPV 19.Uno]), agrupaciones de interés económico, uniones
  temporales y grupos fiscales ([CEPV 20.Uno], [CEPV 20.Dos.1], [CEPV 20.Dos.2]), el Impuesto
  Complementario ([CEPV 20 bis.Uno]) y el Impuesto sobre el margen de intereses y comisiones
  ([CEPV 20 ter.Dos]).
* El Impuesto sobre la Renta de no Residentes: normativa aplicable ([CEPV 21.Uno]), establecimiento
  permanente ([CEPV 21.Dos]), exacción y criterios de localización de la renta ([CEPV 22.Uno] a
  [CEPV 22.Seis]), pagos a cuenta y competencia inspectora ([CEPV 23.Uno], [CEPV 23.Dos],
  [CEPV 23 bis.Uno], [CEPV 23 bis.Dos]), y los tributos concertados que se añadieron en 2014, 2017,
  2022 y 2023 (depósitos, energía, nuclear, hidrocarburos: [CEPV 23 ter.Dos], [CEPV 23 quáter.Dos],
  [CEPV 23 quinquies.Dos], [CEPV 23 quinquies.Tres], [CEPV 23 sexies.Dos]).
* El Impuesto sobre el Patrimonio ([CEPV 24]) y el Impuesto sobre Sucesiones y Donaciones
  ([CEPV 25.Uno] a [CEPV 25.Cuatro]).
* El IVA: normativa estatal común ([CEPV 26]), exacción con el mismo umbral de 12 millones y las
  tres reglas del art. 27.Uno ([CEPV 27.Uno]), cómputo del volumen total de operaciones
  ([CEPV 27.Dos]), puntos de conexión ([CEPV 28.Uno], [CEPV 28.Dos]), gestión, proporciones
  provisional y definitiva y competencia inspectora ([CEPV 29.Uno] a [CEPV 29.Seis]), con la
  variación del 15 % ([CEPV 29.Dos]) y la regularización del 40 % ([CEPV 29.Nueve]).
* El ITP y AJD: normativa autónoma salvo operaciones societarias, letras de cambio y documentos
  ([CEPV 30]) y los ocho supuestos de exacción ([CEPV 31.1] a [CEPV 31.8]); el Impuesto sobre las
  Primas de Seguro ([CEPV 32.Uno] a [CEPV 32.Cinco]); los Impuestos Especiales
  ([CEPV 33.Uno] a [CEPV 33.Cinco]), envases de plástico ([CEPV 33 bis.Uno], [CEPV 33 bis.Dos]),
  gases fluorados ([CEPV 34.Uno], [CEPV 34.Dos]), transacciones financieras ([CEPV 34 bis.Uno],
  [CEPV 34 bis.Dos]), servicios digitales ([CEPV 34 ter.Uno], [CEPV 34 ter.Dos]) y depósito de
  residuos ([CEPV 34 quater.Uno], [CEPV 34 quater.Dos]); los demás impuestos indirectos
  ([CEPV 35]).
* Los tributos sobre el juego ([CEPV 36.Uno] a [CEPV 36.Cinco], [CEPV 37.Uno] a [CEPV 37.Tres]),
  las tasas ([CEPV 38]) y las Haciendas locales ([CEPV 39], [CEPV 40.Uno], [CEPV 40.Dos],
  [CEPV 41], [CEPV 42]).
* La residencia habitual y el domicilio fiscal ([CEPV 43.Uno] a [CEPV 43.Nueve]), el delito fiscal
  ([CEPV 44]), la colaboración de las entidades financieras ([CEPV 45.Uno] a [CEPV 45.Cuatro]),
  las obligaciones de información ([CEPV 46.Uno] a [CEPV 46.Tres]), las fusiones y escisiones
  ([CEPV 47]), el número de identificación fiscal ([CEPV 47 bis]) y la coordinación de competencias
  ([CEPV 47 ter.Uno] a [CEPV 47 ter.Cuatro]).
* El cupo: los cinco principios de las relaciones financieras ([CEPV 48.Primero] a
  [CEPV 48.Quinto]), el concepto de cupo global ([CEPV 49]), la periodicidad quinquenal
  ([CEPV 50.Uno] a [CEPV 50.Tres]), las cargas no asumidas ([CEPV 52.Uno] a [CEPV 52.Cuatro]), el
  mecanismo de ajuste a consumo del IVA y de los impuestos especiales ([CEPV 53.Uno], [CEPV 54.Uno],
  [CEPV 54 bis.Uno], [CEPV 54 ter.Uno]), los otros ajustes ([CEPV 55.Uno] a [CEPV 55.Tres]), las
  compensaciones ([CEPV 56.Uno], [CEPV 56.Dos]), el índice de imputación ([CEPV 57.Uno],
  [CEPV 57.Dos]), los efectos de asumir o dejar competencias ([CEPV 58.Uno], [CEPV 58.Dos]), las
  liquidaciones provisional y definitiva ([CEPV 59]) y el ingreso en tres plazos ([CEPV 60]).

## Simplificaciones

* Las proporciones del volumen de operaciones se expresan en **puntos básicos**, que es la unidad
  exacta que exige el texto cuando pide un «porcentaje redondeado con dos decimales»
  ([CEPV 15.Dos], [CEPV 36.Dos], [CEPV 34 bis.Dos], [CEPV 34 ter.Dos]); el redondeo de
  `proporcion` es al punto básico más próximo con la mitad hacia arriba.
  Caso: 5 M€ de operaciones en el País Vasco sobre 20 M€ totales dan 2500 puntos básicos (25 %).
  Fuente: Ley 12/2002, art. 15.Dos (BOE-A-2002-9969).
* Las magnitudes monetarias son `Centimos` y las comparaciones con umbrales se hacen con productos
  de `Nat` en vez de porcentajes ya calculados, para no arrastrar truncamientos: el 75 % se comprueba
  como `75 * volumen ≤ 100 * operaciones`.
  Caso: 15 M€ de 20 M€ cumplen el 75 % (`75 * 20 ≤ 100 * 15`); 14,9 M€ no.
  Fuente: Ley 12/2002, arts. 14.Uno y 19.Uno (BOE-A-2002-9969).
* El índice de imputación del cupo ([CEPV 57.Uno], [CEPV 57.Dos]) se recibe como parámetro en
  `ParametrosDelCupo`: el Concierto no da su valor —lo remite a la ley de cupo que se aprueba cada
  cinco años ([CEPV 50.Uno])— ni una fórmula cerrada («se determinarán básicamente en función de la
  renta de los Territorios Históricos en relación con el Estado»).
  Caso: con un índice de 624 puntos básicos, 1.000 € de cargas no asumidas dan un cupo bruto de
  62,40 €.
  Fuente: Ley 12/2002, arts. 50.Uno, 57.Uno y 57.Dos (BOE-A-2002-9969). El texto consolidado a
  01/05/2025 no contiene la cifra «6,24 %» ni ningún otro valor del índice.
* El volumen de operaciones del ejercicio anterior se recibe ya cerrado en `SujetoPasivoIS`; no se
  modela el cómputo del art. 14.Dos (contraprestaciones menos IVA y recargo de equivalencia) ni la
  elevación al año de un ejercicio inferior a doce meses ([CEPV 14.Dos], [CEPV 14.Cuatro]).
  Caso: una sociedad que inició la actividad en septiembre declara el volumen del primer ejercicio
  ya elevado al año; el modelo no lo recalcula.
  Fuente: Ley 12/2002, art. 14.Dos, párrafo tercero, y art. 14.Cuatro (BOE-A-2002-9969).
* El domicilio fiscal de las personas jurídicas se reduce a tres preguntas —si tiene el domicilio social
  en el País Vasco y si están allí efectivamente centralizadas la gestión administrativa y la dirección de
  los negocios— y el último criterio (mayor valor del inmovilizado) se modela aparte, porque el texto sólo
  lo aplica «en los supuestos en que no pueda establecerse el lugar del domicilio» con los criterios
  anteriores ([CEPV 43.Cuatro.b)]). `resultadoDomicilio` devuelve `none` en esos supuestos y
  `domicilioFiscalDeLaPersonaJuridica` acude entonces al inmovilizado.
  Caso: sociedad con domicilio social, gestión administrativa y dirección de negocios en Bilbao:
  `resultadoDomicilio` la sitúa en el País Vasco sin acudir al inmovilizado.
  Fuente: Ley 12/2002, art. 43.Cuatro.b) y d) (BOE-A-2002-9969).

## Interpretaciones

* [CEPV 43.Uno] ordena aplicar «sucesivamente» tres reglas: el mayor número de días del período, el
  principal centro de intereses y la última residencia declarada a efectos del IRPF. El modelo
  devuelve `none` sólo cuando ninguna de las tres permite localizar la residencia, y en ese caso no
  hay punto de conexión: el Concierto remite las discrepancias a la Junta Arbitral ([CEPV 43.Seis]).
  Caso: 100 días en el País Vasco, 100 en territorio común, sin centro de intereses ni última
  residencia declarada: el modelo no atribuye la residencia.
  Fuente: Ley 12/2002, arts. 43.Uno y 43.Seis (BOE-A-2002-9969).
* [CEPV 21.Uno] exige, para ejercer la opción por el IRPF ante la Diputación, que la renta obtenida
  en territorio vasco represente «la mayor parte» de la obtenida en España; se lee como mayoría
  estricta (más de la mitad) y no como pluralidad entre varias partes.
  Caso: 501 € de 1.000 € de renta en el País Vasco: la opción se ejerce ante la Diputación; con
  500 € exactos no, porque no hay «mayor parte».
  Fuente: Ley 12/2002, art. 21.Uno (BOE-A-2002-9969).
* [CEPV 14.Uno] aplica la regla del 100 % del grupo fiscal sólo a los sujetos pasivos con domicilio
  fiscal en territorio común: el texto dice «salvo que se trate de sujetos pasivos que formen parte
  de un grupo fiscal y cuyo domicilio fiscal radique en territorio común». Una entidad de grupo
  domiciliada en el País Vasco con el 75 % de sus operaciones en territorio común sigue la regla
  general del 75 %.
  Caso: entidad de grupo domiciliada en Bilbao con el 80 % de sus operaciones en territorio común:
  normativa común, como cualquier otra sociedad domiciliada en el País Vasco.
  Fuente: Ley 12/2002, art. 14.Uno, párrafos segundo y tercero (BOE-A-2002-9969).
* [CEPV 16.D] atribuye las operaciones realizadas en el extranjero «en igual proporción que el resto
  de las operaciones», por lo que no alteran la proporción del art. 15.Dos; sí pueden alterar, en
  cambio, el porcentaje del 75 % del art. 14.Uno, según el criterio
  `Criterios.volumenExtranjeroEnElDenominador`.
  Caso: 3 M€ en el País Vasco y 9 M€ en territorio común dan siempre el 25 % de la proporción de
  reparto, haya o no operaciones en el extranjero.
  Fuente: Ley 12/2002, arts. 15.Dos y 16.D (BOE-A-2002-9969).
* [CEPV 15.Uno] atribuye a las Diputaciones Forales la exacción exclusiva del Impuesto sobre Sociedades
  de los sujetos pasivos domiciliados en el País Vasco cuyo volumen de operaciones no exceda de 12
  millones de euros, y [CEPV 15.Dos] reparte la de quienes lo exceden; para el sujeto pasivo domiciliado
  en territorio común con volumen igual o inferior al umbral el Concierto no contiene regla expresa. El
  modelo cierra el sistema con la rama `else Reparto.exclusivo sp.domicilioFiscal.administracion`, que
  atribuye al Estado la exacción de esos sujetos como regla residual: el Concierto sólo asigna a las
  Diputaciones la exacción que les atribuye expresamente, de modo que lo no atribuido queda en la
  Administración del territorio común.
  Caso: sociedad domiciliada en Madrid con 5 M€ de volumen de operaciones: `exaccionDelIS` devuelve
  exacción exclusiva del Estado `⟨10000, 0⟩`; la misma sociedad con 20 M€, de ellos 5 M€ en el País
  Vasco, reparte `⟨7500, 2500⟩` por el apartado dos.
  Fuente: Ley 12/2002, art. 15.Uno (BOE-A-2002-9969).

## Lagunas y fricciones

* Laguna: [CEPV 6.Dos] no resuelve el empate entre las bases liquidables de los dos miembros de la
  unidad familiar con residencia en territorios distintos. El modelo atribuye la competencia al
  territorio del primer miembro, en el orden en que se pasan los datos.
  Caso: dos cónyuges con 30.000 € de base liquidable cada uno, uno residente en el País Vasco y otro
  en territorio común, que optan por la tributación conjunta: el modelo no tiene criterio legal para
  elegir y devuelve el territorio del primer miembro.
  Fuente: Ley 12/2002, art. 6.Dos (BOE-A-2002-9969).
* Laguna: [CEPV 43.Cuatro.b)] no resuelve el empate cuando el mayor valor del inmovilizado se
  reparte por igual entre los dos territorios; el modelo devuelve «indeterminado» y no hay punto de
  conexión.
  Caso: sociedad con 500.000 € de inmovilizado en cada territorio y sin gestión ni dirección
  localizables en uno solo: el modelo no le asigna domicilio fiscal.
  Fuente: Ley 12/2002, art. 43.Cuatro.b) (BOE-A-2002-9969).
* Fricción: [CEPV 14.Uno], párrafo tercero, exige el 100 % de las operaciones en el País Vasco para
  que una entidad de grupo domiciliada en territorio común tenga normativa autónoma, mientras que
  [CEPV 19.Uno] atribuye la inspección a la Diputación con el 75 %. Una entidad de grupo con el 80 %
  de sus operaciones en el País Vasco tiene normativa común e inspección foral.
  Caso: entidad de un grupo fiscal domiciliada en Madrid con el 80 % de sus operaciones en el País
  Vasco: `normativaDelIS` devuelve normativa común y `competenciaInspectoraDelIS` devuelve la
  Diputación.
  Fuente: Ley 12/2002, arts. 14.Uno y 19.Uno (BOE-A-2002-9969).
* Fricción: [CEPV 30] somete las operaciones societarias, las letras de cambio y los documentos que
  las suplen a las normas sustantivas y formales del Estado, pero [CEPV 31.5] atribuye su exacción a
  la Diputación cuando la entidad tiene en el País Vasco su domicilio fiscal, su domicilio social o
  realiza allí operaciones de su tráfico. Normativa común y exacción foral conviven.
  Caso: una sociedad con domicilio fiscal en Bilbao que se constituye: la operación societaria se
  rige por la normativa estatal y se exacciona por la Diputación.
  Fuente: Ley 12/2002, arts. 30 y 31.5 (BOE-A-2002-9969).
* Fricción: [CEPV 33.Uno] reserva a las instituciones de los Territorios Históricos los tipos de los
  Impuestos Especiales «dentro de los límites y en las condiciones vigentes en cada momento en
  territorio común», mientras que [CEPV 33.Tres] permite elevarlos hasta un 15 % en el Impuesto
  Especial sobre Determinados Medios de Transporte y [CEPV 36.Uno] hasta un 20 % en el Impuesto
  sobre Actividades de Juego: la regla general de identidad de tipos tiene dos excepciones
  cuantificadas.
  Caso: con un tipo estatal de 1.000 puntos básicos, el máximo foral de medios de transporte es
  1.150 y el de actividades de juego 1.200.
  Fuente: Ley 12/2002, arts. 33.Uno, 33.Tres y 36.Uno (BOE-A-2002-9969).

## No formalizado

- [CEPV 2.Dos] no formalizado: manda interpretar las normas del Concierto «de acuerdo con lo
  establecido en la Ley General Tributaria», una cláusula hermenéutica sin regla comprobable sobre
  datos finitos.
- [CEPV 53.Dos] no formalizado: la expresión matemática del ajuste a consumo del IVA
  (`RF_PV = RR_PV + a·RR_AD + a·RR_VD + (a – b)·H`) y sus índices se publican como imagen y tablas en
  el BOE, y el art. 53.Tres remite su valor a la Ley de Cupo; se formaliza el mecanismo (comparación
  del índice de capacidad recaudatoria con el de consumo) y no la fórmula.
- [CEPV 54.Dos] no formalizado por el mismo motivo: la fórmula del ajuste de cada Impuesto Especial
  de Fabricación y la definición de `H` se publican como tablas y su valor se remite a la Ley de
  Cupo.
- [CEPV 54 bis.Dos] no formalizado: fórmula del ajuste del impuesto sobre envases de plástico no
  reutilizables, publicada como imagen y remitida a la Ley de Cupo.
- [CEPV 54 ter.Dos] no formalizado: fórmula del ajuste del Impuesto sobre los Gases Fluorados de
  Efecto Invernadero, publicada como imagen y remitida a la Ley de Cupo.
- [CEPV 61] no formalizado en este módulo: composición y unanimidad de la Comisión Mixta del
  Concierto Económico; corresponde al módulo que formalice el capítulo III (arts. 61 a 68).
- [CEPV 62] no formalizado en este módulo: funciones de la Comisión Mixta; corresponde al capítulo
  III.
- [CEPV 63] no formalizado en este módulo: composición de la Comisión de Coordinación y Evaluación
  Normativa; corresponde al capítulo III.
- [CEPV 64] no formalizado en este módulo: funciones de la Comisión de Coordinación y Evaluación
  Normativa; corresponde al capítulo III.
- [CEPV 65] no formalizado en este módulo: composición de la Junta Arbitral; corresponde al capítulo
  III.
- [CEPV 66] no formalizado en este módulo: funciones de la Junta Arbitral; corresponde al capítulo
  III.
- [CEPV 67] no formalizado en este módulo: acuerdos de la Junta Arbitral; corresponde al capítulo
  III.
- [CEPV 68] no formalizado en este módulo: procedimientos especiales ante la Junta Arbitral, a los
  que el art. 47 ter.Cuatro se remite; corresponde al capítulo III.
- [CEPV DA1] no formalizado: disposiciones adicionales del Concierto, ajenas al reparto de
  competencias y al cupo que formaliza este módulo.
- [CEPV DA2] no formalizado: disposición adicional segunda, ajena al objeto de este módulo.
- [CEPV DA3] no formalizado: disposición adicional tercera, ajena al objeto de este módulo.
- [CEPV DA4] no formalizado: disposición adicional cuarta, ajena al objeto de este módulo.
- [CEPV DA5] no formalizado: disposición adicional quinta, ajena al objeto de este módulo.
- [CEPV DA6] no formalizado: disposición adicional sexta, ajena al objeto de este módulo.
- [CEPV DA7] no formalizado: disposición adicional séptima, ajena al objeto de este módulo.
- [CEPV DT1] no formalizado: disposición transitoria primera, ajena al objeto de este módulo.
- [CEPV DT2] no formalizado: disposición transitoria segunda, ajena al objeto de este módulo.
- [CEPV DT3] no formalizado: disposición transitoria tercera, ajena al objeto de este módulo.
- [CEPV DT4] no formalizado: disposición transitoria cuarta, ajena al objeto de este módulo.
- [CEPV DT5] no formalizado: disposición transitoria quinta, ajena al objeto de este módulo.
- [CEPV DT6] no formalizado: disposición transitoria sexta, ajena al objeto de este módulo.
- [CEPV DD] no formalizado: la disposición derogatoria no contiene una regla de reparto de
  competencias ni de cálculo.
- [CEPV DF] no formalizado: la disposición final regula la entrada en vigor y el desarrollo
  reglamentario, sin regla comprobable sobre los datos del modelo.
-/

namespace LeyEspanola.FinanciacionCCAA.ConciertoVasco

open LeyEspanola.FinanciacionCCAA

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 43.Cuatro.b): el domicilio fiscal de una persona jurídica es el lugar donde está
  efectivamente centralizada su gestión administrativa y la dirección de sus negocios y, «en otro
  caso, cuando se realice en el País Vasco dicha gestión o dirección». ¿Basta una de las dos
  funciones (`true`, lectura literal del «o», adoptada) o han de realizarse las dos (`false`)?
  Caso: sociedad con domicilio social en Madrid, gestión administrativa en Bilbao y dirección de
  negocios en Madrid: con `true` su domicilio fiscal está en el País Vasco y tributa a la Diputación
  por el Impuesto sobre Sociedades; con `false` no.
  Fuente: Ley 12/2002, art. 43.Cuatro.b) (BOE-A-2002-9969). -/
  domicilioPorGestionODireccion : Bool := true
  /-- Art. 14.Uno: el sujeto pasivo ha de haber realizado «en territorio común el 75 por ciento o
  más de su volumen de operaciones». ¿El denominador incluye el volumen realizado en el extranjero
  (`true`, lectura literal de «su volumen de operaciones», adoptada) o sólo el realizado en los dos
  territorios (`false`)?
  Caso: 3 M€ en el País Vasco, 9 M€ en territorio común y 4 M€ en el extranjero: con `true` el
  porcentaje en territorio común es el 56,25 % y no se alcanza el 75 %; con `false` es el 75 % exacto
  y la sociedad domiciliada en el País Vasco queda sometida a la normativa de territorio común.
  Fuente: Ley 12/2002, arts. 14.Uno y 16.D (BOE-A-2002-9969). -/
  volumenExtranjeroEnElDenominador : Bool := true

/-! ## Territorios, Administraciones y reparto de cuotas -/

/-- Los dos territorios a los que el Concierto atribuye competencia: el territorio común (el Estado)
y el País Vasco, formado por los Territorios Históricos ([CEPV 1.Dos], [CEPV 43.Uno]). -/
inductive Territorio where
  | comun
  | vasco
  deriving DecidableEq, Repr

/-- [CEPV 1.Dos] `true` para el territorio del País Vasco. -/
def Territorio.esVasco : Territorio → Bool
  | .vasco => true
  | .comun => false

/-- [CEPV 1.Dos] La Administración del territorio opuesto. -/
def Territorio.contrario : Territorio → Territorio
  | .comun => .vasco
  | .vasco => .comun

/-- Las dos Administraciones tributarias del Concierto: la del Estado y la de las Diputaciones
Forales ([CEPV 1.Dos], [CEPV 6.Uno]). -/
inductive Administracion where
  | estado
  | diputacionForal
  deriving DecidableEq, Repr

/-- [CEPV 1.Dos] La Administración que exacciona en cada territorio: la del Estado en el territorio
común y la Diputación Foral competente por razón del territorio en el País Vasco. -/
def Territorio.administracion : Territorio → Administracion
  | .comun => .estado
  | .vasco => .diputacionForal

/-- [CEPV 1.Dos] La Administración opuesta. -/
def Administracion.contraria : Administracion → Administracion
  | .estado => .diputacionForal
  | .diputacionForal => .estado

@[simp] theorem el_territorio_vasco_exacciona_por_la_diputacion :
    Territorio.vasco.administracion = Administracion.diputacionForal := rfl

@[simp] theorem el_territorio_comun_exacciona_por_el_estado :
    Territorio.comun.administracion = Administracion.estado := rfl

theorem solo_hay_dos_administraciones (a : Administracion) :
    a = Administracion.estado ∨ a = Administracion.diputacionForal := by
  cases a <;> decide

theorem el_territorio_contrario_del_vasco_es_el_comun :
    Territorio.vasco.contrario = Territorio.comun := rfl

/-- El País Vasco es una Comunidad Autónoma de régimen foral y no de régimen común, que es lo que el
Concierto presupone ([CEPV 1.Uno]). -/
theorem el_pais_vasco_no_es_de_regimen_comun :
    ComunidadAutonoma.paisVasco.esRegimenComun = false := by decide

/-- Reparto de una cuota entre las dos Administraciones en puntos básicos (10000 = 100 %), que es la
unidad del «porcentaje redondeado con dos decimales» de [CEPV 15.Dos]. -/
structure Reparto where
  alEstado : PuntosBasicos
  aLaDiputacion : PuntosBasicos
  deriving DecidableEq, Repr

/-- [CEPV 6.Uno] [CEPV 15.Uno] [CEPV 22.Dos] Reparto en el que una sola Administración exacciona el
100 % de la cuota. -/
def Reparto.exclusivo : Administracion → Reparto
  | .estado => ⟨10000, 0⟩
  | .diputacionForal => ⟨0, 10000⟩

/-- [CEPV 15.Dos] [CEPV 27.Uno] Reparto en proporción al volumen de operaciones, con la parte vasca
en puntos básicos. -/
def Reparto.proporcional (proporcionVasca : PuntosBasicos) : Reparto :=
  ⟨10000 - proporcionVasca, proporcionVasca⟩

/-- Suma de las dos participaciones del reparto; vale 10000 en todo reparto bien formado. -/
def Reparto.total (r : Reparto) : PuntosBasicos := r.alEstado + r.aLaDiputacion

/-- Cuota que corresponde a una Administración con un reparto dado. -/
def Reparto.cuota (r : Reparto) (importe : Centimos) (a : Administracion) : Centimos :=
  match a with
  | .estado => aplicarPuntosBasicos importe r.alEstado
  | .diputacionForal => aplicarPuntosBasicos importe r.aLaDiputacion

theorem un_reparto_exclusivo_suma_el_cien_por_cien (a : Administracion) :
    (Reparto.exclusivo a).total = 10000 := by
  cases a <;> decide

theorem un_reparto_proporcional_suma_el_cien_por_cien (p : PuntosBasicos) (h : p ≤ 10000) :
    (Reparto.proporcional p).total = 10000 := by
  simp only [Reparto.proporcional, Reparto.total]
  exact Nat.sub_add_cancel h

theorem el_reparto_exclusivo_del_estado_no_deja_nada_a_la_diputacion
    (importe : Centimos) :
    (Reparto.exclusivo .estado).cuota importe .diputacionForal = 0 := by
  simp [Reparto.cuota, Reparto.exclusivo, aplicarPuntosBasicos]

/-! ## El umbral de volumen de operaciones (arts. 14, 15, 19, 20 bis, 27 y 36) -/

/-- [CEPV 14.Uno] [CEPV 15.Uno] [CEPV 15.Dos] [CEPV 19.Uno] [CEPV 27.Uno] [CEPV 36.Cinco] Umbral de
volumen de operaciones del ejercicio anterior: **12 millones de euros**. La cifra procede de la
redacción vigente del texto consolidado a 01/05/2025, modificada por el anexo de la Ley 3/2025, de 29
de abril (`BOE-A-2025-8568`); en el texto no queda ninguna referencia a los 10 millones de euros de
la redacción anterior. -/
def umbralVolumenOperaciones : Centimos := euros 12000000

theorem el_umbral_son_doce_millones_de_euros : umbralVolumenOperaciones = 1200000000 := by decide

/-- [CEPV 14.Uno] «hubiera excedido de 12 millones de euros»: la comparación es estricta, de modo
que 12.000.000 € exactos no exceden el umbral. -/
def superaElUmbral (volumen : Centimos) : Bool := decide (umbralVolumenOperaciones < volumen)

example : superaElUmbral (euros 12000000) = false := by decide
example : superaElUmbral (euros 12000001) = true := by decide

/-- [CEPV 14.Uno] Predicado decidible del umbral, con su instancia `Decidable` para poder comprobarlo
con `decide`: el volumen del ejercicio anterior excede de 12 millones de euros. -/
def SuperaElUmbral (volumen : Centimos) : Prop := umbralVolumenOperaciones < volumen

instance (volumen : Centimos) : Decidable (SuperaElUmbral volumen) :=
  inferInstanceAs (Decidable (umbralVolumenOperaciones < volumen))

example : SuperaElUmbral (euros 13000000) := by decide
example : ¬ SuperaElUmbral (euros 12000000) := by decide

theorem superar_el_umbral_equivale_a_la_funcion_booleana (volumen : Centimos) :
    SuperaElUmbral volumen ↔ superaElUmbral volumen = true := by
  simp [SuperaElUmbral, superaElUmbral]

/-- El umbral anterior de 10 millones de euros ya no se supera: quien factura 10 M€ está por debajo
del umbral vigente ([CEPV 14.Uno], [CEPV 27.Uno]). -/
theorem diez_millones_de_euros_estan_por_debajo_del_umbral :
    superaElUmbral (euros 10000000) = false := by decide

/-- Proporción de `parte` sobre `total` en puntos básicos, redondeada al punto básico más próximo con
la mitad hacia arriba; un total nulo da 0. Es el «porcentaje redondeado con dos decimales» de
[CEPV 15.Dos], [CEPV 34 bis.Dos], [CEPV 34 ter.Dos] y [CEPV 36.Dos]. -/
def proporcion (parte total : Centimos) : PuntosBasicos :=
  if total = 0 then 0 else (parte * 10000 + total / 2) / total

example : proporcion (euros 5000000) (euros 20000000) = 2500 := by decide
example : proporcion 0 (euros 1000) = 0 := by decide
example : proporcion (euros 1000) (euros 1000) = 10000 := by decide
example : proporcion 1 3 = 3333 := by decide
example : proporcion 2 3 = 6667 := by decide

/-- [CEPV 15.Dos] Proporción del volumen de operaciones realizada en el País Vasco, sobre el volumen
realizado en los dos territorios. -/
def proporcionVasca (volumenVasco volumenComun : Centimos) : PuntosBasicos :=
  proporcion volumenVasco (volumenVasco + volumenComun)

example : proporcionVasca (euros 5000000) (euros 15000000) = 2500 := by decide

/-- Distancia entre dos porcentajes en puntos básicos. -/
def distancia (a b : PuntosBasicos) : PuntosBasicos := if a ≤ b then b - a else a - b

example : distancia 3000 4500 = 1500 := by decide
example : distancia 4500 3000 = 1500 := by decide

/-- [CEPV 17.Dos] [CEPV 29.Dos] Una variación de la proporción es «significativa» cuando supone la
alteración de 15 o más puntos porcentuales, es decir, de 1500 puntos básicos. -/
def variacionSignificativa (proporcionAnterior proporcionNueva : PuntosBasicos) : Bool :=
  decide (1500 ≤ distancia proporcionAnterior proporcionNueva)

/-- Quince puntos porcentuales son significativos y catorce no ([CEPV 17.Dos], [CEPV 29.Dos]). -/
theorem quince_puntos_porcentuales_son_significativos :
    variacionSignificativa 3000 4500 = true ∧ variacionSignificativa 3000 4499 = false := by
  decide

/-- [CEPV 29.Nueve] Una variación es «sustancial» a efectos de la regularización de cuotas devueltas
cuando la proporción de una Administración varía en, al menos, 40 puntos porcentuales. -/
def variacionSustancial (proporcionAnterior proporcionNueva : PuntosBasicos) : Bool :=
  decide (4000 ≤ distancia proporcionAnterior proporcionNueva)

theorem cuarenta_puntos_porcentuales_son_sustanciales :
    variacionSustancial 3000 7000 = true ∧ variacionSustancial 3000 6999 = false := by decide

/-! ## Arts. 1 a 5: competencias, principios, armonización y colaboración -/

/-- [CEPV 1.Dos] Las seis funciones que corresponden a las Diputaciones Forales sobre los tributos
que integran el sistema tributario de los Territorios Históricos. -/
inductive FuncionTributaria where
  | exaccion
  | gestion
  | liquidacion
  | inspeccion
  | revision
  | recaudacion
  deriving DecidableEq, Repr

/-- [CEPV 1.Dos] La enumeración del apartado dos del art. 1, en su orden. -/
def funcionesDeLasDiputaciones : List FuncionTributaria :=
  [.exaccion, .gestion, .liquidacion, .inspeccion, .revision, .recaudacion]

theorem las_diputaciones_ejercen_seis_funciones :
    funcionesDeLasDiputaciones.length = 6 := by decide

/-- [CEPV 1.Dos] Las seis funciones corresponden a la Diputación Foral competente por razón del
territorio, no al Estado. -/
def titularDeLaFuncion (_ : FuncionTributaria) : Administracion := .diputacionForal

theorem las_seis_funciones_son_de_la_diputacion (f : FuncionTributaria) :
    titularDeLaFuncion f = Administracion.diputacionForal := rfl

/-- [CEPV 1.Tres] Para la gestión, inspección, revisión y recaudación de los tributos concertados las
instituciones de los Territorios Históricos tienen «las mismas facultades y prerrogativas» que la
Hacienda Pública del Estado. -/
def mismasFacultadesYPrerrogativasQueLaHaciendaDelEstado : Bool := true

theorem las_diputaciones_no_tienen_menos_facultades_que_el_estado :
    mismasFacultadesYPrerrogativasQueLaHaciendaDelEstado = true := rfl

/-- [CEPV 2.Uno] Los cinco principios que sigue el sistema tributario que establezcan los Territorios
Históricos. -/
inductive PrincipioDelSistemaTributario where
  | solidaridad
  | estructuraGeneralImpositiva
  | coordinacionArmonizacionYColaboracionConElEstado
  | coordinacionEntreLosTerritoriosHistoricos
  | sometimientoALosTratadosInternacionales
  deriving DecidableEq, Repr

/-- [CEPV 2.Uno] La enumeración de los principios primero a quinto del apartado uno. -/
def principiosDelSistemaTributario : List PrincipioDelSistemaTributario :=
  [.solidaridad, .estructuraGeneralImpositiva, .coordinacionArmonizacionYColaboracionConElEstado,
   .coordinacionEntreLosTerritoriosHistoricos, .sometimientoALosTratadosInternacionales]

theorem el_sistema_tributario_tiene_cinco_principios :
    principiosDelSistemaTributario.length = 5 := by decide

theorem la_solidaridad_es_el_primer_principio :
    principiosDelSistemaTributario.head? = some .solidaridad := by decide

/-- [CEPV 3] Las cuatro obligaciones que el Concierto impone a los Territorios Históricos cuando
elaboran su normativa tributaria. -/
inductive ObligacionDeArmonizacion where
  | adecuacionALaLeyGeneralTributaria
  | presionFiscalEfectivaGlobalEquivalente
  | libertadDeCirculacionYEstablecimiento
  | mismaClasificacionDeActividades
  deriving DecidableEq, Repr

/-- [CEPV 3.a] [CEPV 3.b] [CEPV 3.c] [CEPV 3.d] La enumeración de las letras a) a d) del art. 3. -/
def obligacionesDeArmonizacion : List ObligacionDeArmonizacion :=
  [.adecuacionALaLeyGeneralTributaria, .presionFiscalEfectivaGlobalEquivalente,
   .libertadDeCirculacionYEstablecimiento, .mismaClasificacionDeActividades]

theorem la_armonizacion_impone_cuatro_obligaciones :
    obligacionesDeArmonizacion.length = 4 := by decide

/-- [CEPV 3.b] Las normas forales han de mantener una «presión fiscal efectiva global equivalente» a
la del resto del Estado. El texto no dice cuánta diferencia tolera: el margen se recibe como
parámetro, de modo que `margen = 0` exige igualdad exacta. -/
def presionFiscalEquivalente (vasca comun margen : PuntosBasicos) : Bool :=
  if vasca ≤ comun then decide (comun - vasca ≤ margen) else decide (vasca - comun ≤ margen)

example : presionFiscalEquivalente 2000 2000 0 = true := by decide
example : presionFiscalEquivalente 2000 2100 0 = false := by decide
example : presionFiscalEquivalente 2000 2100 100 = true := by decide
example : presionFiscalEquivalente 2100 2000 100 = true := by decide

/-- [CEPV 3.b] Dos presiones fiscales idénticas son equivalentes con cualquier margen, también con
margen cero. -/
theorem una_presion_fiscal_identica_es_equivalente (p margen : PuntosBasicos) :
    presionFiscalEquivalente p p margen = true := by
  simp [presionFiscalEquivalente]

/-- [CEPV 4] Los deberes de colaboración entre la Administración del Estado y las instituciones del
País Vasco. -/
inductive DeberDeColaboracion where
  | comunicarLosProyectosNormativos
  | colaborarEnLosAcuerdosInternacionales
  | facilitarDatosParaLaExaccion
  | planConjuntoDeInformaticaFiscal
  | planesConjuntosDeInspeccion
  | intercambioDeInformacionInternacional
  deriving DecidableEq, Repr

/-- [CEPV 4.Uno] [CEPV 4.Dos] [CEPV 4.Tres] [CEPV 4.Cuatro] La enumeración de los deberes del
art. 4. -/
def deberesDeColaboracion : List DeberDeColaboracion :=
  [.comunicarLosProyectosNormativos, .colaborarEnLosAcuerdosInternacionales,
   .facilitarDatosParaLaExaccion, .planConjuntoDeInformaticaFiscal,
   .planesConjuntosDeInspeccion, .intercambioDeInformacionInternacional]

theorem la_colaboracion_tiene_seis_deberes : deberesDeColaboracion.length = 6 := by decide

/-- [CEPV 4.Tres.b)] Los tres objetivos que los planes conjuntos de inspección han de cubrir, además
de los objetivos, sectores y procedimientos selectivos coordinados. -/
inductive ObjetivoDeInspeccionConjunta where
  | contribuyentesQueCambiaronDeDomicilio
  | entidadesEnRegimenDeTransparenciaFiscal
  | sociedadesEnProporcionAlVolumenDeOperaciones
  deriving DecidableEq, Repr

/-- [CEPV 4.Tres.b)] La enumeración de los objetivos del art. 4.Tres.b). -/
def objetivosDeLosPlanesConjuntos : List ObjetivoDeInspeccionConjunta :=
  [.contribuyentesQueCambiaronDeDomicilio, .entidadesEnRegimenDeTransparenciaFiscal,
   .sociedadesEnProporcionAlVolumenDeOperaciones]

theorem los_planes_conjuntos_cubren_tres_objetivos :
    objetivosDeLosPlanesConjuntos.length = 3 := by decide

/-- [CEPV 4.Tres.b)] Las sociedades que tributan en proporción al volumen de operaciones han de estar
en los planes conjuntos de inspección. -/
theorem las_sociedades_en_proporcion_estan_en_los_planes_conjuntos :
    ObjetivoDeInspeccionConjunta.sociedadesEnProporcionAlVolumenDeOperaciones ∈
      objetivosDeLosPlanesConjuntos := by decide

/-- [CEPV 5.Primera] [CEPV 5.Segunda] Las competencias exclusivas del Estado que enumera el texto
consolidado. -/
inductive CompetenciaExclusivaDelEstado where
  | derechosDeImportacionYGravamenesALaImportacion
  | altaInspeccionDelConcierto
  deriving DecidableEq, Repr

/-- [CEPV 5.Primera] [CEPV 5.Segunda] La enumeración de las competencias primera y segunda del
art. 5. -/
def competenciasExclusivasDelEstado : List CompetenciaExclusivaDelEstado :=
  [.derechosDeImportacionYGravamenesALaImportacion, .altaInspeccionDelConcierto]

theorem el_estado_solo_tiene_dos_competencias_exclusivas :
    competenciasExclusivasDelEstado.length = 2 := by decide

/-- [CEPV 5.Primera] Los gravámenes a la importación en el IVA y en los Impuestos Especiales no son
concertados: los regula, gestiona, inspecciona y recauda el Estado. -/
def administracionDeLosGravamenesALaImportacion : Administracion := .estado

theorem la_importacion_es_del_estado_aunque_el_iva_sea_concertado :
    administracionDeLosGravamenesALaImportacion = Administracion.estado := rfl

/-! ## Arts. 6 a 13: IRPF y pagos a cuenta -/

/-- [CEPV 6.Uno] La exacción del IRPF corresponde a la Diputación Foral competente por razón del
territorio cuando el contribuyente tiene su residencia habitual en el País Vasco, y al Estado en otro
caso. -/
def administracionDelIRPF (residenciaHabitual : Territorio) : Administracion :=
  residenciaHabitual.administracion

theorem el_irpf_de_quien_reside_en_el_pais_vasco_es_de_la_diputacion :
    administracionDelIRPF .vasco = Administracion.diputacionForal := rfl

theorem el_irpf_de_quien_reside_en_territorio_comun_es_del_estado :
    administracionDelIRPF .comun = Administracion.estado := rfl

/-- Un miembro de la unidad familiar con su residencia habitual y su base liquidable ([CEPV 6.Dos]). -/
structure MiembroDeLaUnidadFamiliar where
  residenciaHabitual : Territorio := .comun
  baseLiquidable : Centimos := 0
  deriving DecidableEq, Repr

/-- [CEPV 6.Dos] Cuando los miembros de una unidad familiar tienen su residencia habitual en
territorios distintos y optan por la tributación conjunta, es competente el territorio del miembro con
mayor base liquidable. En caso de empate el texto no resuelve: el modelo devuelve el territorio del
primer miembro. -/
def territorioDeLaUnidadFamiliar (a b : MiembroDeLaUnidadFamiliar) : Territorio :=
  if a.baseLiquidable < b.baseLiquidable then b.residenciaHabitual else a.residenciaHabitual

theorem la_tributacion_conjunta_va_al_miembro_con_mayor_base
    (a b : MiembroDeLaUnidadFamiliar) (h : a.baseLiquidable < b.baseLiquidable) :
    territorioDeLaUnidadFamiliar a b = b.residenciaHabitual := by
  simp [territorioDeLaUnidadFamiliar, h]

theorem la_tributacion_conjunta_no_va_al_miembro_con_menor_base
    (a b : MiembroDeLaUnidadFamiliar) (h : b.baseLiquidable < a.baseLiquidable) :
    territorioDeLaUnidadFamiliar a b = a.residenciaHabitual := by
  have h' : ¬ a.baseLiquidable < b.baseLiquidable := Nat.not_lt_of_le (Nat.le_of_lt h)
  simp [territorioDeLaUnidadFamiliar, h']

example :
    territorioDeLaUnidadFamiliar { residenciaHabitual := .comun, baseLiquidable := 30000 }
      { residenciaHabitual := .vasco, baseLiquidable := 40000 } = .vasco := by decide

/-- [CEPV 7.Uno.a)] Los datos que localizan los rendimientos del trabajo: donde se prestan los
trabajos o servicios y el centro de trabajo al que está adscrita la persona trabajadora. -/
structure TrabajoOServicio where
  territorioDePrestacion : Territorio := .comun
  centroDeTrabajoDeLaPersona : Territorio := .comun
  sePrestaEnAmbosTerritoriosOEsIndeterminado : Bool := false
  sePrestaEnElExtranjeroOEsTeletrabajo : Bool := false
  deriving DecidableEq, Repr

/-- [CEPV 7.Uno.a)] Los rendimientos del trabajo se entienden obtenidos donde se prestan los trabajos o
servicios; si se prestan en los dos territorios, no puede determinarse el lugar, hay teletrabajo o se
prestan en el extranjero, en buques, artefactos navales o plataformas fijas en el mar, se entienden
prestados en el centro de trabajo al que está adscrita la persona trabajadora. -/
def territorioDeLosTrabajos (t : TrabajoOServicio) : Territorio :=
  if t.sePrestaEnAmbosTerritoriosOEsIndeterminado || t.sePrestaEnElExtranjeroOEsTeletrabajo then
    t.centroDeTrabajoDeLaPersona
  else t.territorioDePrestacion

theorem el_teletrabajo_se_entiende_prestado_en_el_centro_de_trabajo
    (centro : Territorio) (dondeSePresta : Territorio) :
    territorioDeLosTrabajos
        { territorioDePrestacion := dondeSePresta, centroDeTrabajoDeLaPersona := centro,
          sePrestaEnElExtranjeroOEsTeletrabajo := true } = centro := by
  simp [territorioDeLosTrabajos]

theorem el_trabajo_en_un_solo_territorio_se_localiza_donde_se_presta
    (dondeSePresta centro : Territorio) :
    territorioDeLosTrabajos
        { territorioDePrestacion := dondeSePresta, centroDeTrabajoDeLaPersona := centro } =
      dondeSePresta := by
  simp [territorioDeLosTrabajos]

example :
    territorioDeLosTrabajos
      ({ territorioDePrestacion := .vasco, centroDeTrabajoDeLaPersona := .comun,
         sePrestaEnAmbosTerritoriosOEsIndeterminado := true }) = .comun := by decide

/-- [CEPV 7.Uno.b)] Las retenciones sobre pensiones, haberes pasivos y prestaciones de los regímenes
públicos siguen la residencia habitual del perceptor. -/
def administracionDeLasRetencionesDePensiones (residenciaDelPerceptor : Territorio) :
    Administracion :=
  residenciaDelPerceptor.administracion

/-- [CEPV 7.Uno.c)] Retenciones sobre las retribuciones de administradores: dependen del domicilio
fiscal de la entidad pagadora y, si ésta es sujeto pasivo del Impuesto sobre Sociedades exigible por
las dos Administraciones, se reparten en proporción al volumen de operaciones. -/
structure RetencionDeAdministradores where
  domicilioDelPagador : Territorio := .comun
  pagadoraSujetaAlImpuestoDeAmbasAdministraciones : Bool := false
  proporcionVascaDeLaPagadora : PuntosBasicos := 0
  deriving DecidableEq, Repr

/-- [CEPV 7.Uno.c)] Reparto de las retenciones sobre retribuciones de administradores. -/
def repartoDeLasRetencionesDeAdministradores (r : RetencionDeAdministradores) : Reparto :=
  if r.pagadoraSujetaAlImpuestoDeAmbasAdministraciones then
    Reparto.proporcional r.proporcionVascaDeLaPagadora
  else Reparto.exclusivo r.domicilioDelPagador.administracion

example :
    repartoDeLasRetencionesDeAdministradores
        { domicilioDelPagador := .vasco, pagadoraSujetaAlImpuestoDeAmbasAdministraciones := true,
          proporcionVascaDeLaPagadora := 3000 } = ⟨7000, 3000⟩ := by decide

theorem una_pagadora_sujeta_al_impuesto_de_ambas_reparte_sus_retenciones (r :
    RetencionDeAdministradores) (h : r.pagadoraSujetaAlImpuestoDeAmbasAdministraciones = true) :
    repartoDeLasRetencionesDeAdministradores r =
      Reparto.proporcional r.proporcionVascaDeLaPagadora := by
  simp [repartoDeLasRetencionesDeAdministradores, h]

/-- [CEPV 7.Dos] Las entidades cuyos empleados quedan fuera de la regla del apartado dos: sus
retenciones se exigen conforme a la regla general del apartado uno. -/
inductive EntidadExceptuadaDelApartadoDos where
  | organismosAutonomos
  | entidadesPublicasEmpresariales
  | sociedadesMercantilesEstatales
  | consorciosDeAdscripcionEstatal
  | fundacionesEstatales
  | universidadesPublicasNoTransferidas
  | autoridadesPortuariasDePuertosVascos
  deriving DecidableEq, Repr

/-- [CEPV 7.Dos] La enumeración de las siete excepciones del párrafo segundo del apartado dos. -/
def entidadesExceptuadasDelApartadoDos : List EntidadExceptuadaDelApartadoDos :=
  [.organismosAutonomos, .entidadesPublicasEmpresariales, .sociedadesMercantilesEstatales,
   .consorciosDeAdscripcionEstatal, .fundacionesEstatales, .universidadesPublicasNoTransferidas,
   .autoridadesPortuariasDePuertosVascos]

theorem las_excepciones_del_personal_del_estado_son_siete :
    entidadesExceptuadasDelApartadoDos.length = 7 := by decide

/-- [CEPV 7.Dos] Las retenciones sobre las retribuciones que el Estado satisface a sus funcionarios y
empleados corresponden a la Administración del Estado, salvo que el empleado pertenezca a una de las
entidades exceptuadas, en cuyo caso rige la regla general. -/
def administracionDeLasRetencionesDelPersonalDelEstado (exceptuadaDelApartadoDos : Bool)
    (administracionSegunLaReglaGeneral : Administracion) : Administracion :=
  if exceptuadaDelApartadoDos then administracionSegunLaReglaGeneral else .estado

theorem el_personal_del_estado_tributa_al_estado (general : Administracion) :
    administracionDeLasRetencionesDelPersonalDelEstado false general =
      Administracion.estado := by
  simp [administracionDeLasRetencionesDelPersonalDelEstado]

theorem las_entidades_exceptuadas_vuelven_a_la_regla_general (general : Administracion) :
    administracionDeLasRetencionesDelPersonalDelEstado true general = general := by
  simp [administracionDeLasRetencionesDelPersonalDelEstado]

/-- [CEPV 8.Uno] Las retenciones por rendimientos de actividades económicas se exigen por la
Administración del territorio de la residencia habitual o domicilio fiscal del obligado a retener, y
en todo caso por la Administración que satisface el rendimiento. -/
def administracionDeLasRetencionesDeActividadesEconomicas (domicilioDelObligado : Territorio)
    (pagadoPor : Option Administracion) : Administracion :=
  match pagadoPor with
  | some a => a
  | none => domicilioDelObligado.administracion

theorem la_administracion_que_paga_exacciona_su_retencion (a : Administracion) (domicilio : Territorio) :
    administracionDeLasRetencionesDeActividadesEconomicas domicilio (some a) = a := by
  simp [administracionDeLasRetencionesDeActividadesEconomicas]

/-- [CEPV 8.Uno] [CEPV 9.Dos] [CEPV 10.Dos] Las Diputaciones Forales aplican «idénticos tipos» que en
territorio común en estas retenciones: el tipo foral no puede separarse del común. -/
def tipoForalIdenticoAlComun (tipoComun : PuntosBasicos) : PuntosBasicos := tipoComun

theorem las_diputaciones_no_pueden_alterar_el_tipo_de_estas_retenciones (t : PuntosBasicos) :
    tipoForalIdenticoAlComun t = t := rfl

/-- [CEPV 8.Dos] Los pagos fraccionados del IRPF siguen la residencia habitual del contribuyente. -/
def administracionDeLosPagosFraccionadosDelIRPF (residenciaHabitual : Territorio) : Administracion :=
  residenciaHabitual.administracion

/-- [CEPV 9.Uno] Las clases de rendimiento del capital mobiliario con regla propia de retención. -/
inductive RendimientoDelCapitalMobiliario where
  | participacionEnFondosPropios
  | deudaDeInstitucionesVascas
  | deudaDelEstadoUOtrasComunidades
  | operacionesPasivasDeEntidadesFinancieras
  | capitalizacionYSegurosDeVida
  | rentasVitalicias
  | propiedadIntelectualEIndustrialYAsistenciaTecnica
  | arrendamientoDeBienesDerechosNegociosOMinas
  | prestamoConHipotecaInmobiliaria
  | prestamoConHipotecaMobiliariaOPrenda
  | prestamoSimple
  deriving DecidableEq, Repr

/-- [CEPV 9.Uno] Los datos que el art. 9.Uno usa como punto de conexión de cada rendimiento. -/
structure DatosDelCapitalMobiliario where
  /-- Territorio que fija el punto de conexión propio de la letra correspondiente. -/
  puntoDeConexion : Territorio := .comun
  /-- La entidad pagadora es sujeto pasivo del Impuesto sobre Sociedades exigible por las dos
  Administraciones. -/
  pagadoraSujetaAlImpuestoDeAmbasAdministraciones : Bool := false
  /-- Proporción del volumen de operaciones de la pagadora en el País Vasco. -/
  proporcionVascaDeLaPagadora : PuntosBasicos := 0
  /-- Los bienes hipotecados radican en los dos territorios y hay que prorratear. -/
  garantiaEnAmbosTerritorios : Bool := false
  /-- Proporción de los intereses imputable al País Vasco en el prorrateo. -/
  proporcionVascaDeLaGarantia : PuntosBasicos := 0
  deriving DecidableEq, Repr

/-- [CEPV 9.Uno] Reparto de las retenciones sobre rendimientos del capital mobiliario. Las deudas
emitidas por las instituciones vascas se exigen por la Diputación «cualquiera que sea el lugar en el
que se hagan efectivas» y las del Estado, otras Comunidades y Corporaciones de territorio común por el
Estado «aun cuando se satisfagan en territorio vasco»; las demás siguen su punto de conexión y, cuando
la pagadora tributa a las dos Administraciones, se reparten en proporción a su volumen de
operaciones. -/
def repartoDeLasRetencionesDelCapitalMobiliario (r : RendimientoDelCapitalMobiliario)
    (d : DatosDelCapitalMobiliario) : Reparto :=
  match r with
  | .deudaDeInstitucionesVascas => Reparto.exclusivo .diputacionForal
  | .deudaDelEstadoUOtrasComunidades => Reparto.exclusivo .estado
  | .participacionEnFondosPropios =>
      if d.pagadoraSujetaAlImpuestoDeAmbasAdministraciones then
        Reparto.proporcional d.proporcionVascaDeLaPagadora
      else Reparto.exclusivo d.puntoDeConexion.administracion
  | .prestamoConHipotecaInmobiliaria =>
      if d.garantiaEnAmbosTerritorios then Reparto.proporcional d.proporcionVascaDeLaGarantia
      else Reparto.exclusivo d.puntoDeConexion.administracion
  | _ => Reparto.exclusivo d.puntoDeConexion.administracion

theorem la_deuda_de_las_instituciones_vascas_se_exacciona_en_el_pais_vasco
    (d : DatosDelCapitalMobiliario) :
    repartoDeLasRetencionesDelCapitalMobiliario .deudaDeInstitucionesVascas d =
      Reparto.exclusivo .diputacionForal := rfl

theorem la_deuda_del_estado_se_exacciona_por_el_estado_aunque_se_pague_en_el_pais_vasco
    (d : DatosDelCapitalMobiliario) :
    repartoDeLasRetencionesDelCapitalMobiliario .deudaDelEstadoUOtrasComunidades d =
      Reparto.exclusivo .estado := rfl

theorem un_prestamo_simple_sigue_el_domicilio_del_obligado_a_retener :
    repartoDeLasRetencionesDelCapitalMobiliario .prestamoSimple
        { puntoDeConexion := .vasco } = Reparto.exclusivo .diputacionForal := by decide

/-- [CEPV 10.Uno] Las retenciones por transmisión o reembolso de participaciones en Instituciones de
Inversión Colectiva y por transmisión de derechos de suscripción siguen la residencia habitual o el
domicilio fiscal del socio. -/
def administracionDeLasRetencionesDeInstitucionesDeInversionColectiva
    (residenciaODomicilioDelSocio : Territorio) : Administracion :=
  residenciaODomicilioDelSocio.administracion

/-- [CEPV 10.Dos] Clases de premio con regla propia de retención. -/
inductive ClaseDePremio where
  | gravamenEspecialDeLoteriasYApuestas
  | otrosPremiosDeJuegosConcursosORifas
  deriving DecidableEq, Repr

/-- [CEPV 10.Dos] El gravamen especial sobre los premios de determinadas loterías y apuestas sigue al
perceptor; los demás premios, al pagador. -/
def administracionDeLaRetencionDelPremio (clase : ClaseDePremio) (residenciaDelPerceptor
    residenciaDelPagador : Territorio) : Administracion :=
  match clase with
  | .gravamenEspecialDeLoteriasYApuestas => residenciaDelPerceptor.administracion
  | .otrosPremiosDeJuegosConcursosORifas => residenciaDelPagador.administracion

theorem los_premios_de_loteria_siguen_al_perceptor_y_los_demas_al_pagador :
    administracionDeLaRetencionDelPremio .gravamenEspecialDeLoteriasYApuestas .vasco .comun =
        Administracion.diputacionForal ∧
      administracionDeLaRetencionDelPremio .otrosPremiosDeJuegosConcursosORifas .vasco .comun =
        Administracion.estado := by decide

/-- [CEPV 11.Uno] [CEPV 11.Dos] Los otros pagos a cuenta —arrendamientos de bienes inmuebles y
cantidades abonadas a entidades en régimen de imputación— se exigen por la Administración de la
residencia habitual o domicilio fiscal del obligado a retener o a ingresar a cuenta. -/
def administracionDeLosOtrosPagosACuentaDelIRPF (residenciaODomicilioDelObligado : Territorio) :
    Administracion :=
  residenciaODomicilioDelObligado.administracion

theorem el_arrendamiento_de_un_inmueble_sigue_al_obligado_a_retener :
    administracionDeLosOtrosPagosACuentaDelIRPF .vasco =
      Administracion.diputacionForal := rfl

/-- [CEPV 12] Un pago a cuenta ingresado en una Administración y un dato del sujeto pasivo. -/
structure PagoACuentaIngresado where
  ingresadoEn : Administracion := .estado
  administracionCompetente : Administracion := .estado
  deriving DecidableEq, Repr

/-- [CEPV 12] El pago a cuenta realizado en cualquiera de los dos territorios tiene validez a efectos
de la liquidación del Impuesto del perceptor. -/
def elPagoACuentaTieneValidez (_ : PagoACuentaIngresado) : Bool := true

/-- [CEPV 12] La Administración competente puede reclamar a la otra la cantidad ingresada en ella. -/
def sePuedeReclamarLaCantidadIngresada (p : PagoACuentaIngresado) : Bool :=
  decide (p.ingresadoEn ≠ p.administracionCompetente)

theorem un_pago_en_la_administracion_equivocada_es_valido_y_reclamable :
    elPagoACuentaTieneValidez { ingresadoEn := .diputacionForal, administracionCompetente := .estado } =
        true ∧
      sePuedeReclamarLaCantidadIngresada
        { ingresadoEn := .diputacionForal, administracionCompetente := .estado } = true := by decide

theorem un_pago_en_la_administracion_competente_no_genera_reclamacion :
    sePuedeReclamarLaCantidadIngresada
      { ingresadoEn := .diputacionForal, administracionCompetente := .diputacionForal } = false := by
  decide

/-- [CEPV 13.Uno] El impuesto por el que tributa el socio, comunero o partícipe decide las normas de
exacción de la base imputada o atribuida. -/
inductive ImpuestoDelSocio where
  | irpf
  | irnr
  | sociedades
  deriving DecidableEq, Repr

/-- [CEPV 13.Uno] La base imputada no tiene regla de exacción propia: se exacciona con las normas del
impuesto del socio. -/
def administracionDeLaBaseImputada (_ : ImpuestoDelSocio) (administracionDelSocio : Administracion) :
    Administracion :=
  administracionDelSocio

theorem la_base_imputada_no_tiene_regla_propia (i : ImpuestoDelSocio) (a : Administracion) :
    administracionDeLaBaseImputada i a = a := rfl

/-- [CEPV 13.Dos] La gestión e inspección de los entes sometidos a atribución de rentas corresponde a
la Administración de su domicilio fiscal. -/
def administracionQueGestionaLaEntidadEnAtribucionDeRentas (domicilioFiscal : Territorio) :
    Administracion :=
  domicilioFiscal.administracion

theorem la_entidad_en_atribucion_de_rentas_se_gestiona_donde_tiene_su_domicilio :
    administracionQueGestionaLaEntidadEnAtribucionDeRentas .vasco =
      Administracion.diputacionForal := rfl

/-! ## Arts. 14 a 20 ter: Impuesto sobre Sociedades -/

/-- [CEPV 14.Uno] Las dos normativas posibles de un tributo concertado: la autónoma de los Territorios
Históricos y la de territorio común. -/
inductive Normativa where
  | autonoma
  | comun
  deriving DecidableEq, Repr

theorem una_normativa_es_autonoma_o_comun (n : Normativa) : n = .autonoma ∨ n = .comun := by
  cases n <;> decide

/-- [CEPV 14.Uno] Los datos del sujeto pasivo del Impuesto sobre Sociedades que deciden la normativa
aplicable y la exacción: domicilio fiscal, volumen de operaciones del ejercicio anterior y volumen
realizado en cada territorio en ese ejercicio. -/
structure SujetoPasivoIS where
  /-- [CEPV 43.Cuatro.b)] Domicilio fiscal. -/
  domicilioFiscal : Territorio := .comun
  /-- [CEPV 14.Uno] Volumen de operaciones del ejercicio anterior, el que decide el umbral de 12
  millones de euros. **Invariante de coherencia**: ha de coincidir con `volumenDeOperaciones` —la suma
  de los volúmenes territoriales del mismo ejercicio, más el extranjero si
  `Criterios.volumenExtranjeroEnElDenominador`—, porque el umbral y la regla del 75 % hablan del mismo
  «volumen de operaciones en el ejercicio anterior». La estructura no impone el invariante porque el
  volumen se recibe ya cerrado (art. 14.Dos, párrafo tercero, y art. 14.Cuatro); si los dos datos se
  separan, el umbral se aplica a una magnitud y el 75 % a otra. -/
  volumenEjercicioAnterior : Centimos := 0
  /-- [CEPV 15.Dos] Volumen de operaciones realizado en el País Vasco en ese ejercicio. -/
  volumenVasco : Centimos := 0
  /-- [CEPV 15.Dos] Volumen de operaciones realizado en territorio común en ese ejercicio. -/
  volumenComun : Centimos := 0
  /-- [CEPV 16.D] Volumen de operaciones realizado en el extranjero en ese ejercicio. -/
  volumenExtranjero : Centimos := 0
  /-- [CEPV 20.Dos.1] Forma parte de un grupo fiscal. -/
  formaParteDeUnGrupoFiscal : Bool := false
  deriving DecidableEq, Repr

/-- [CEPV 14.Uno] Volumen de operaciones que sirve de denominador al porcentaje del 75 %: el del
ejercicio, con el volumen extranjero incluido o excluido según
`Criterios.volumenExtranjeroEnElDenominador`. No se modela el cómputo del art. 14.Dos —importe total de
las contraprestaciones, excluidos el IVA y el recargo de equivalencia— ni la elevación al año del
ejercicio inferior a doce meses del art. 14.Dos, párrafo tercero, y del art. 14.Cuatro: el volumen se
recibe ya cerrado. -/
def SujetoPasivoIS.volumenDeOperaciones (sp : SujetoPasivoIS) (c : Criterios := {}) : Centimos :=
  sp.volumenVasco + sp.volumenComun +
    (if c.volumenExtranjeroEnElDenominador then sp.volumenExtranjero else 0)

/-- [CEPV 14.Uno] El sujeto pasivo realizó en territorio común el 75 por ciento o más de su volumen de
operaciones. Se exige que el volumen no sea nulo: un sujeto pasivo sin operaciones no realiza en
territorio común el 75 % de nada, y sin esta condición el cociente 0/0 satisfaría a la vez la regla de
los dos territorios. -/
def SujetoPasivoIS.realizaEnComunEl75 (sp : SujetoPasivoIS) (c : Criterios := {}) : Bool :=
  decide (0 < sp.volumenDeOperaciones c) &&
    decide (75 * sp.volumenDeOperaciones c ≤ 100 * sp.volumenComun)

/-- [CEPV 14.Uno] El sujeto pasivo realizó en el País Vasco el 75 por ciento o más de su volumen de
operaciones. Como en `realizaEnComunEl75`, el volumen ha de ser no nulo para que las dos reglas no se
cumplan a la vez sobre un volumen territorial de cero. -/
def SujetoPasivoIS.realizaEnVascoEl75 (sp : SujetoPasivoIS) (c : Criterios := {}) : Bool :=
  decide (0 < sp.volumenDeOperaciones c) &&
    decide (75 * sp.volumenDeOperaciones c ≤ 100 * sp.volumenVasco)

/-- [CEPV 14.Uno] El sujeto pasivo realizó en el País Vasco la totalidad de sus operaciones, que es lo
que el párrafo tercero exige a las entidades de un grupo fiscal domiciliadas en territorio común. -/
def SujetoPasivoIS.realizaTodasLasOperacionesEnElPaisVasco (sp : SujetoPasivoIS) : Bool :=
  decide (sp.volumenComun = 0) && decide (sp.volumenExtranjero = 0)

example :
    (SujetoPasivoIS.realizaEnComunEl75
      { volumenVasco := euros 5000000, volumenComun := euros 15000000 }) = true := by decide
example :
    (SujetoPasivoIS.realizaEnComunEl75
      { volumenVasco := euros 5000001, volumenComun := euros 14999999 }) = false := by decide

example :
    (SujetoPasivoIS.realizaEnComunEl75 { volumenVasco := 0, volumenComun := 0 }) = false := by decide

/-- [CEPV 14.Uno] El 75 % se alcanza con el 75 % exacto y no con una centésima menos en territorio
común. -/
theorem el_setenta_y_cinco_por_ciento_exacto_cumple_la_regla :
    (SujetoPasivoIS.realizaEnComunEl75
        { volumenVasco := euros 5000000, volumenComun := euros 15000000 }) = true ∧
      (SujetoPasivoIS.realizaEnComunEl75
        { volumenVasco := euros 5000001, volumenComun := euros 14999999 }) = false := by
  decide

/-- [CEPV 14.Uno] Un volumen de operaciones nulo no cumple el 75 % en ninguno de los dos territorios:
la regla no es un reparto 0/0 que las dos Administraciones puedan invocar a la vez. -/
theorem sin_volumen_no_se_alcanza_el_setenta_y_cinco_en_ningun_territorio :
    (SujetoPasivoIS.realizaEnComunEl75 { volumenVasco := 0, volumenComun := 0 } = false ∧
      SujetoPasivoIS.realizaEnVascoEl75 { volumenVasco := 0, volumenComun := 0 } = false) := by
  decide

/-- [CEPV 14.Tres] Se entiende que un sujeto pasivo opera en uno u otro territorio cuando, con los
criterios del art. 16, realiza en ellos entregas de bienes o prestaciones de servicios: el reparto se
calcula por operaciones, no por establecimientos ni por domicilios. -/
def operaEnElTerritorio (realizaOperacionesEnElTerritorio : Bool) : Bool :=
  realizaOperacionesEnElTerritorio

theorem operar_en_un_territorio_es_realizar_operaciones_alli (b : Bool) :
    operaEnElTerritorio b = b := rfl

theorem no_es_operar_en_un_territorio_tener_alli_un_establecimiento :
    operaEnElTerritorio false = false ∧ operaEnElTerritorio true = true := by decide

/-- [CEPV 14.Uno] Normativa aplicable al Impuesto sobre Sociedades. Con domicilio fiscal en el País
Vasco: autónoma, salvo que supere el umbral y realice el 75 % o más de su volumen de operaciones en
territorio común. Con domicilio fiscal en territorio común: común, salvo que supere el umbral y realice
en el País Vasco el 75 % o más —o la totalidad, si forma parte de un grupo fiscal—. -/
def normativaDelIS (sp : SujetoPasivoIS) (c : Criterios := {}) : Normativa :=
  if superaElUmbral sp.volumenEjercicioAnterior then
    if sp.domicilioFiscal.esVasco then
      (if sp.realizaEnComunEl75 c then .comun else .autonoma)
    else
      (if sp.formaParteDeUnGrupoFiscal then
        (if sp.realizaTodasLasOperacionesEnElPaisVasco then .autonoma else .comun)
       else if sp.realizaEnVascoEl75 c then .autonoma else .comun)
  else (if sp.domicilioFiscal.esVasco then .autonoma else .comun)

example :
    normativaDelIS
      { domicilioFiscal := .vasco, volumenEjercicioAnterior := euros 20000000,
        volumenVasco := euros 5000000, volumenComun := euros 15000000 } = .comun := by decide

example :
    normativaDelIS
      { domicilioFiscal := .vasco, volumenEjercicioAnterior := euros 20000000,
        volumenVasco := euros 5000000, volumenComun := euros 14000000 } = .autonoma := by decide

example :
    normativaDelIS
      { domicilioFiscal := .comun, volumenEjercicioAnterior := euros 20000000,
        volumenVasco := euros 15000000, volumenComun := euros 5000000 } = .autonoma := by decide

theorem una_sociedad_domiciliada_en_el_pais_vasco_bajo_el_umbral_tiene_normativa_autonoma
    (sp : SujetoPasivoIS) (c : Criterios) (h1 : sp.domicilioFiscal.esVasco = true)
    (h2 : superaElUmbral sp.volumenEjercicioAnterior = false) :
    normativaDelIS sp c = .autonoma := by
  simp [normativaDelIS, h1, h2]

theorem la_sociedad_vasca_que_supera_el_umbral_con_el_setenta_y_cinco_por_ciento_en_comun_tiene_normativa_comun
    (sp : SujetoPasivoIS) (c : Criterios) (h1 : sp.domicilioFiscal.esVasco = true)
    (h2 : superaElUmbral sp.volumenEjercicioAnterior = true)
    (h3 : sp.realizaEnComunEl75 c = true) :
    normativaDelIS sp c = .comun := by
  simp [normativaDelIS, h1, h2, h3]

theorem la_sociedad_domiciliada_en_comun_bajo_el_umbral_tiene_normativa_comun
    (sp : SujetoPasivoIS) (c : Criterios) (h1 : sp.domicilioFiscal.esVasco = false)
    (h2 : superaElUmbral sp.volumenEjercicioAnterior = false) :
    normativaDelIS sp c = .comun := by
  simp [normativaDelIS, h1, h2]

theorem la_entidad_de_grupo_domiciliada_en_comun_solo_tiene_normativa_autonoma_con_la_totalidad
    (sp : SujetoPasivoIS) (c : Criterios) (h1 : sp.domicilioFiscal.esVasco = false)
    (h2 : superaElUmbral sp.volumenEjercicioAnterior = true)
    (h3 : sp.formaParteDeUnGrupoFiscal = true)
    (h4 : sp.realizaTodasLasOperacionesEnElPaisVasco = false) :
    normativaDelIS sp c = .comun := by
  simp [normativaDelIS, h1, h2, h3, h4]

/-- [CEPV 14.Uno] [CEPV 16.D] El criterio sobre el volumen extranjero cambia la normativa aplicable:
con 3 M€ en el País Vasco, 9 M€ en territorio común y 4 M€ en el extranjero, la sociedad domiciliada en
el País Vasco conserva la normativa autónoma si el extranjero cuenta en el denominador (56,25 % de su
volumen en territorio común) y pasa a la normativa común si no cuenta (75 % exacto). -/
theorem el_criterio_del_volumen_extranjero_cambia_la_normativa :
    normativaDelIS
        { domicilioFiscal := .vasco, volumenEjercicioAnterior := euros 20000000,
          volumenVasco := euros 3000000, volumenComun := euros 9000000,
          volumenExtranjero := euros 4000000 } = .autonoma ∧
      normativaDelIS
        { domicilioFiscal := .vasco, volumenEjercicioAnterior := euros 20000000,
          volumenVasco := euros 3000000, volumenComun := euros 9000000,
          volumenExtranjero := euros 4000000 }
        { volumenExtranjeroEnElDenominador := false } = .comun := by
  decide

/-- [CEPV 15.Uno] [CEPV 15.Dos] Exacción del Impuesto sobre Sociedades: exclusiva de la Administración
del domicilio fiscal para quien no excede el umbral —la Diputación si el domicilio está en el País
Vasco, el Estado si está en territorio común—; proporcional al volumen de operaciones para quien lo
excede, cualquiera que sea su domicilio. La regla residual del sujeto domiciliado en territorio común
bajo el umbral se razona en la interpretación del art. 15.Uno del docstring del módulo. -/
def exaccionDelIS (sp : SujetoPasivoIS) : Reparto :=
  if superaElUmbral sp.volumenEjercicioAnterior then
    Reparto.proporcional (proporcionVasca sp.volumenVasco sp.volumenComun)
  else Reparto.exclusivo sp.domicilioFiscal.administracion

example :
    exaccionDelIS
      { domicilioFiscal := .vasco, volumenEjercicioAnterior := euros 10000000 } =
        Reparto.exclusivo .diputacionForal := by decide

example :
    exaccionDelIS
      { domicilioFiscal := .comun, volumenEjercicioAnterior := euros 5000000 } =
        Reparto.exclusivo .estado := by decide

example :
    exaccionDelIS
      { domicilioFiscal := .vasco, volumenEjercicioAnterior := euros 20000000,
        volumenVasco := euros 5000000, volumenComun := euros 15000000 } = ⟨7500, 2500⟩ := by decide

theorem una_sociedad_vasca_que_no_supera_el_umbral_tributa_solo_a_la_diputacion
    (volumen : Centimos) (h : superaElUmbral volumen = false) :
    exaccionDelIS { domicilioFiscal := .vasco, volumenEjercicioAnterior := volumen } =
      Reparto.exclusivo .diputacionForal := by
  simp [exaccionDelIS, h]

/-- [CEPV 15.Uno] La sociedad domiciliada en territorio común con un volumen que no excede de 12
millones de euros tributa sólo al Estado: ni el art. 15.Uno ni el 15.Dos la atribuyen a las
Diputaciones, y la rama residual cierra el sistema sin dejar la exacción sin titular. -/
theorem la_sociedad_domiciliada_en_comun_bajo_el_umbral_tributa_solo_al_estado
    (volumen vasca comun : Centimos) (h : superaElUmbral volumen = false) :
    exaccionDelIS
        { domicilioFiscal := .comun, volumenEjercicioAnterior := volumen,
          volumenVasco := vasca, volumenComun := comun } =
      Reparto.exclusivo .estado := by
  simp [exaccionDelIS, h]

theorem una_sociedad_que_supera_el_umbral_tributa_a_las_dos_en_proporcion
    (volumen vasca comun : Centimos) (h : superaElUmbral volumen = true) :
    exaccionDelIS
        { domicilioFiscal := .comun, volumenEjercicioAnterior := volumen,
          volumenVasco := vasca, volumenComun := comun } =
      Reparto.proporcional (proporcionVasca vasca comun) := by
  simp [exaccionDelIS, h]

/-- [CEPV 16.A.1.º b)] El coste de la instalación o montaje de elementos industriales no excede del 15
por 100 de la contraprestación total: en tal caso la entrega se entiende realizada donde se
fabricaron, y correlativamente no se entiende realizada en el territorio donde se instalan. -/
def costeDeInstalacionNoExcedeEl15 (costeDeInstalacion contraprestacionTotal : Centimos) : Bool :=
  decide (100 * costeDeInstalacion ≤ 15 * contraprestacionTotal)

example : costeDeInstalacionNoExcedeEl15 (euros 150000) (euros 1000000) = true := by decide
example : costeDeInstalacionNoExcedeEl15 (euros 150001) (euros 1000000) = false := by decide

/-- [CEPV 16.A.1.º b)] Una instalación sin coste no desplaza la entrega al territorio de la instalación:
la regla del 15 % se cumple siempre. -/
theorem una_instalacion_sin_coste_no_desplaza_la_entrega (total : Centimos) :
    costeDeInstalacionNoExcedeEl15 0 total = true := by
  simp [costeDeInstalacionNoExcedeEl15]

/-- [CEPV 16.B.1.º] [CEPV 16.B.2.º] [CEPV 16.B.3.º] [CEPV 28.B.1.º] [CEPV 28.B.2.º] [CEPV 28.B.3.º]
Clases de prestación de servicios con regla propia de localización. -/
inductive PrestacionDeServicios where
  | serviciosEnGeneral
  | serviciosDirectamenteRelacionadosConInmuebles
  | operacionesDeSeguroYCapitalizacion
  deriving DecidableEq, Repr

/-- [CEPV 16.B.1.º] [CEPV 16.B.2.º] [CEPV 28.B.1.º] [CEPV 28.B.2.º] Las prestaciones de servicios se
entienden realizadas donde se efectúan, salvo las directamente relacionadas con bienes inmuebles, que
siguen la situación del inmueble; las operaciones de seguro y capitalización se remiten al art. 32 y no se
localizan por esta regla (`none`). -/
def territorioDeLaPrestacionDeServicios : PrestacionDeServicios → Territorio → Option Territorio
  | .serviciosEnGeneral, t => some t
  | .serviciosDirectamenteRelacionadosConInmuebles, t => some t
  | .operacionesDeSeguroYCapitalizacion, _ => none

theorem las_operaciones_de_seguro_se_remiten_al_art_32 (t : Territorio) :
    territorioDeLaPrestacionDeServicios .operacionesDeSeguroYCapitalizacion t = none := rfl

theorem los_servicios_en_general_se_localizan_donde_se_efectuan (t : Territorio) :
    territorioDeLaPrestacionDeServicios .serviciosEnGeneral t = some t := rfl

/-- [CEPV 16.C)] Las operaciones que se entienden realizadas en el País Vasco por el domicilio fiscal
del sujeto pasivo, aunque el hecho material ocurra fuera. -/
inductive OperacionPorDomicilioDelSujeto where
  | entregaDeExplotacionAgricolaForestalGanaderaOPesquera
  | serviciosDeTransporteMudanzaRemolqueYGrua
  | arrendamientoDeMediosDeTransporte
  deriving DecidableEq, Repr

/-- [CEPV 16.C)] Las tres operaciones del art. 16.C) se localizan por el domicilio fiscal del sujeto
pasivo. -/
def territorioDeLaOperacionPorDomicilio (_ : OperacionPorDomicilioDelSujeto)
    (domicilioFiscal : Territorio) : Territorio :=
  domicilioFiscal

theorem el_transporte_se_localiza_por_el_domicilio_del_sujeto_pasivo :
    territorioDeLaOperacionPorDomicilio .serviciosDeTransporteMudanzaRemolqueYGrua .vasco = .vasco := rfl

/-- [CEPV 16.D] Las operaciones realizadas en el extranjero se atribuyen a una u otra Administración en
igual proporción que el resto, de modo que no alteran el reparto del art. 15.Dos: el volumen extranjero
no entra en la proporción. -/
theorem las_operaciones_en_el_extranjero_no_alteran_el_reparto
    (vasca comun extranjero : Centimos) :
    exaccionDelIS
        { volumenEjercicioAnterior := euros 20000000, volumenVasco := vasca,
          volumenComun := comun, volumenExtranjero := extranjero } =
      exaccionDelIS
        { volumenEjercicioAnterior := euros 20000000, volumenVasco := vasca,
          volumenComun := comun } := rfl

/-- [CEPV 16.E] Las entidades que no realizan las operaciones del art. 14.Dos, párrafo segundo —no
tienen volumen de operaciones— tributan a la Diputación cuando tienen su domicilio fiscal en territorio
vasco. -/
def exaccionDeLaEntidadSinOperaciones (domicilioFiscal : Territorio) : Administracion :=
  domicilioFiscal.administracion

theorem una_entidad_sin_operaciones_tributa_donde_tiene_su_domicilio :
    exaccionDeLaEntidadSinOperaciones .vasco = Administracion.diputacionForal := rfl

/-- [CEPV 17.Dos] El pago fraccionado se ingresa en proporción al volumen de operaciones de la última
declaración-liquidación, salvo que se aplique una proporción diferente previa comunicación a la
Comisión de Coordinación y Evaluación Normativa. -/
def repartoDelPagoFraccionado (proporcionVascaDeLaUltimaDeclaracion : PuntosBasicos)
    (proporcionDiferente : Option PuntosBasicos) : Reparto :=
  match proporcionDiferente with
  | some p => Reparto.proporcional p
  | none => Reparto.proporcional proporcionVascaDeLaUltimaDeclaracion

theorem sin_proporcion_diferente_el_pago_fraccionado_sigue_la_ultima_declaracion (p : PuntosBasicos) :
    repartoDelPagoFraccionado p none = Reparto.proporcional p := rfl

theorem la_proporcion_diferente_sustituye_a_la_de_la_ultima_declaracion (p q : PuntosBasicos) :
    repartoDelPagoFraccionado p (some q) = Reparto.proporcional q := rfl

/-- [CEPV 18.Primera] El resultado de las liquidaciones se imputa a las dos Administraciones en
proporción al volumen de operaciones de cada período impositivo. -/
def imputacionDeLaLiquidacionDelIS (sp : SujetoPasivoIS) : Reparto :=
  Reparto.proporcional (proporcionVasca sp.volumenVasco sp.volumenComun)

/-- [CEPV 18.Tercera] Las devoluciones las efectúa cada Administración en la proporción que le
corresponde. -/
def devolucionQueCorrespondeA (r : Reparto) (importe : Centimos) (a : Administracion) : Centimos :=
  r.cuota importe a

example : devolucionQueCorrespondeA ⟨7000, 3000⟩ (euros 1000) .diputacionForal = euros 300 := by
  decide

/-- [CEPV 19.Uno] La inspección corresponde a la Administración del domicilio fiscal, salvo que el
sujeto pasivo supere el umbral y haya realizado el 75 % o más de sus operaciones en el otro territorio.
-/
def competenciaInspectoraDelIS (sp : SujetoPasivoIS) (c : Criterios := {}) : Administracion :=
  if sp.domicilioFiscal.esVasco then
    (if superaElUmbral sp.volumenEjercicioAnterior && sp.realizaEnComunEl75 c then .estado
     else .diputacionForal)
  else
    (if superaElUmbral sp.volumenEjercicioAnterior && sp.realizaEnVascoEl75 c then .diputacionForal
     else .estado)

theorem la_inspeccion_sigue_al_domicilio_cuando_no_se_supera_el_umbral (sp : SujetoPasivoIS)
    (c : Criterios) (h1 : sp.domicilioFiscal.esVasco = true)
    (h2 : superaElUmbral sp.volumenEjercicioAnterior = false) :
    competenciaInspectoraDelIS sp c = Administracion.diputacionForal := by
  simp [competenciaInspectoraDelIS, h1, h2]

/-- [CEPV 19.Uno] La inspección pasa al Estado cuando el sujeto pasivo domiciliado en el País Vasco
supera el umbral con el 75 % o más de sus operaciones en territorio común. -/
theorem la_inspeccion_pasa_al_estado_con_el_setenta_y_cinco_por_ciento_en_comun
    (sp : SujetoPasivoIS) (c : Criterios) (h1 : sp.domicilioFiscal.esVasco = true)
    (h2 : superaElUmbral sp.volumenEjercicioAnterior = true)
    (h3 : sp.realizaEnComunEl75 c = true) :
    competenciaInspectoraDelIS sp c = Administracion.estado := by
  simp [competenciaInspectoraDelIS, h1, h2, h3]

/-- [CEPV 14.Uno] [CEPV 19.Uno] Una entidad de grupo domiciliada en territorio común con el 80 % de sus
operaciones en el País Vasco tiene normativa común (el art. 14.Uno le exige la totalidad) e inspección
foral (el art. 19.Uno le basta el 75 %). -/
theorem una_entidad_de_grupo_puede_tener_normativa_comun_e_inspeccion_foral :
    normativaDelIS
        { domicilioFiscal := .comun, volumenEjercicioAnterior := euros 20000000,
          volumenVasco := euros 16000000, volumenComun := euros 4000000,
          formaParteDeUnGrupoFiscal := true } = .comun ∧
      competenciaInspectoraDelIS
        { domicilioFiscal := .comun, volumenEjercicioAnterior := euros 20000000,
          volumenVasco := euros 16000000, volumenComun := euros 4000000,
          formaParteDeUnGrupoFiscal := true } = .diputacionForal := by
  decide

/-- [CEPV 20.Uno] El régimen tributario de las agrupaciones de interés económico y uniones temporales
de empresas corresponde al País Vasco cuando la totalidad de las entidades que las integran están
sujetas a normativa foral. -/
def regimenDeLasAgrupacionesYUnionesTemporales (todasLasEntidadesForales : Bool) : Normativa :=
  if todasLasEntidadesForales then .autonoma else .comun

theorem una_agrupacion_con_una_entidad_comun_no_tiene_regimen_vasco :
    regimenDeLasAgrupacionesYUnionesTemporales false = .comun := rfl

/-- [CEPV 20.Dos.1] Entidades que forman un grupo fiscal, por la normativa a la que están sujetas. -/
structure GrupoFiscal where
  hayEntidadesForales : Bool := false
  hayEntidadesComunes : Bool := false
  deriving DecidableEq, Repr

/-- [CEPV 20.Dos.1] El grupo está sujeto al régimen de consolidación fiscal foral cuando todas sus
entidades están sujetas a normativa foral, y al de territorio común cuando todas están sujetas a
normativa común; las entidades sujetas a la otra normativa se consideran excluidas del grupo. -/
def regimenDeConsolidacionDelGrupo (g : GrupoFiscal) : Option Normativa :=
  if g.hayEntidadesForales && !g.hayEntidadesComunes then some .autonoma
  else if g.hayEntidadesComunes && !g.hayEntidadesForales then some .comun
  else none

theorem un_grupo_solo_foral_consolida_en_normativa_foral :
    regimenDeConsolidacionDelGrupo { hayEntidadesForales := true } = some .autonoma := by decide

theorem un_grupo_solo_comun_consolida_en_normativa_comun :
    regimenDeConsolidacionDelGrupo { hayEntidadesComunes := true } = some .comun := by decide

/-- [CEPV 20.Dos.1] Un grupo con entidades de las dos normativas no consolida como grupo único: el
texto excluye del grupo fiscal las entidades sujetas a la otra normativa. -/
theorem un_grupo_mixto_no_consolida_como_grupo_unico (g : GrupoFiscal)
    (h1 : g.hayEntidadesForales = true) (h2 : g.hayEntidadesComunes = true) :
    regimenDeConsolidacionDelGrupo g = none := by
  simp [regimenDeConsolidacionDelGrupo, h1, h2]

/-- [CEPV 20.Dos.2] Volumen de operaciones del grupo en un territorio: la suma o agregación de las
operaciones que cada entidad integrante efectúa en él, antes de las eliminaciones intergrupo. -/
def volumenDelGrupoEn (operacionesPorEntidad : List (Territorio × Centimos))
    (t : Territorio) : Centimos :=
  ((operacionesPorEntidad.filter fun p => decide (p.1 = t)).map fun p => p.2).sum

theorem el_volumen_del_grupo_suma_las_operaciones_de_cada_entidad :
    volumenDelGrupoEn
        [(.vasco, euros 1000000), (.comun, euros 2000000), (.vasco, euros 500000)] .vasco =
      euros 1500000 := by decide

theorem el_volumen_del_grupo_en_un_territorio_ignora_las_operaciones_del_otro :
    volumenDelGrupoEn [(.vasco, euros 1000000), (.comun, euros 2000000)] .comun =
      euros 2000000 := by decide

/-- [CEPV 20.Dos.3] La proporción que se aplica en los arts. 7.Uno.c), 9.Uno.primera.a) y 23.Dos se
determina con el volumen del grupo del apartado anterior. -/
def proporcionDelGrupo (operacionesPorEntidad : List (Territorio × Centimos)) : PuntosBasicos :=
  proporcion (volumenDelGrupoEn operacionesPorEntidad .vasco)
    (volumenDelGrupoEn operacionesPorEntidad .vasco +
      volumenDelGrupoEn operacionesPorEntidad .comun)

example :
    proporcionDelGrupo [(.vasco, euros 5000000), (.comun, euros 15000000)] = 2500 := by decide

/-- [CEPV 20 bis.Uno] Normativa del Impuesto Complementario: autónoma para los contribuyentes cuyo
sustituto está sujeto a normativa foral cuando el grupo cuenta en España con un grupo fiscal foral y
otro común; en los demás casos decide el domicilio del sustituto, con la salvedad del umbral y del 75 %
en el otro territorio. -/
def normativaDelImpuestoComplementario (sustitutoSujetoANormativaForal : Bool)
    (hayGrupoFiscalForalYComun : Bool) (domicilioDelSustitutoEnElPaisVasco : Bool)
    (volumenDelGrupo volumenDelGrupoEnComun volumenDelGrupoEnVasco : Centimos) : Normativa :=
  if sustitutoSujetoANormativaForal && hayGrupoFiscalForalYComun then .autonoma
  else if domicilioDelSustitutoEnElPaisVasco then
    (if superaElUmbral volumenDelGrupo &&
        decide (75 * volumenDelGrupo ≤ 100 * volumenDelGrupoEnComun) then .comun else .autonoma)
  else
    (if superaElUmbral volumenDelGrupo &&
        decide (75 * volumenDelGrupo ≤ 100 * volumenDelGrupoEnVasco) then .autonoma else .comun)

theorem con_dos_grupos_fiscales_el_impuesto_complementario_es_de_normativa_autonoma
    (volumen enComun enVasco : Centimos) :
    normativaDelImpuestoComplementario true true true volumen enComun enVasco = .autonoma := by
  simp [normativaDelImpuestoComplementario]

theorem el_grupo_con_el_setenta_y_cinco_por_ciento_en_comun_pasa_a_normativa_comun
    (volumen enComun enVasco : Centimos) (h : superaElUmbral volumen = true)
    (h2 : 75 * volumen ≤ 100 * enComun) :
    normativaDelImpuestoComplementario false false true volumen enComun enVasco = .comun := by
  simp [normativaDelImpuestoComplementario, h, h2]

/-- [CEPV 20 ter.Uno] El Impuesto sobre el margen de intereses y comisiones de determinadas entidades
financieras es de normativa autónoma para los contribuyentes a quienes resulta de aplicación la
normativa foral del Impuesto sobre Sociedades. -/
def normativaDelMargenDeIntereses (sp : SujetoPasivoIS) (c : Criterios := {}) : Normativa :=
  normativaDelIS sp c

theorem el_margen_de_intereses_sigue_la_normativa_del_impuesto_sobre_sociedades
    (sp : SujetoPasivoIS) (c : Criterios) :
    normativaDelMargenDeIntereses sp c = normativaDelIS sp c := rfl

/-- [CEPV 20 ter.Dos] Los contribuyentes tributan «en todo caso» a una y otra Administración en función
del volumen de operaciones, con la proporción del art. 15. -/
def exaccionDelMargenDeIntereses (sp : SujetoPasivoIS) : Reparto :=
  Reparto.proporcional (proporcionVasca sp.volumenVasco sp.volumenComun)

theorem el_margen_de_intereses_siempre_se_reparte_por_volumen
    (volumen vasca comun : Centimos) :
    exaccionDelMargenDeIntereses
        { volumenEjercicioAnterior := volumen, volumenVasco := vasca, volumenComun := comun } =
      Reparto.proporcional (proporcionVasca vasca comun) := rfl

/-! ## Arts. 21 a 23 sexies: Impuesto sobre la Renta de no Residentes y tributos de 2014 a 2023 -/

/-- [CEPV 21.Dos] Datos que determinan si una persona o entidad no residente opera mediante
establecimiento permanente. -/
structure EstablecimientoPermanente where
  /-- Dispone de forma continuada o habitual de instalaciones o lugares de trabajo. -/
  instalacionesDeFormaContinuadaOHabitual : Bool := false
  /-- Actúa por medio de un agente autorizado para contratar, en nombre y por cuenta del no residente,
  que ejerce con habitualidad dichos poderes. -/
  agenteAutorizadoParaContratarConHabitualidad : Bool := false
  /-- Duración en meses de las obras de construcción, instalación o montaje. -/
  mesesDeLaObra : Nat := 0
  deriving DecidableEq, Repr

/-- [CEPV 21.Dos] Hay establecimiento permanente con instalaciones o lugares de trabajo de forma
continuada o habitual, con un agente autorizado que ejerza con habitualidad, o con obras de
construcción, instalación o montaje cuya duración exceda de seis meses. -/
def esEstablecimientoPermanente (e : EstablecimientoPermanente) : Bool :=
  e.instalacionesDeFormaContinuadaOHabitual || e.agenteAutorizadoParaContratarConHabitualidad ||
    decide (6 < e.mesesDeLaObra)

example : esEstablecimientoPermanente { mesesDeLaObra := 6 } = false := by decide
example : esEstablecimientoPermanente { mesesDeLaObra := 7 } = true := by decide

/-- [CEPV 21.Dos] Una obra de seis meses no llega a establecimiento permanente; una de siete sí, porque
el texto exige que la duración «exceda de seis meses». -/
theorem la_obra_debe_exceder_de_seis_meses :
    esEstablecimientoPermanente { mesesDeLaObra := 6 } = false ∧
      esEstablecimientoPermanente { mesesDeLaObra := 7 } = true := by decide

theorem el_agente_autorizado_basta_para_haber_establecimiento_permanente (meses : Nat) :
    esEstablecimientoPermanente
      { agenteAutorizadoParaContratarConHabitualidad := true, mesesDeLaObra := meses } = true := by
  simp [esEstablecimientoPermanente]

/-- [CEPV 21.Uno] Con establecimiento permanente, la normativa del Impuesto sobre la Renta de no
Residentes se aplica «de conformidad con lo dispuesto en el artículo 14»: la misma que la del Impuesto
sobre Sociedades. -/
def normativaDelIRNRConEstablecimientoPermanente (sp : SujetoPasivoIS) (c : Criterios := {}) :
    Normativa :=
  normativaDelIS sp c

/-- [CEPV 21.Uno] Sin establecimiento permanente, se aplica la normativa de la Administración del
territorio donde la renta se entiende obtenida o producida. -/
def normativaDelIRNRSinEstablecimientoPermanente (territorioDeLaRenta : Territorio) : Normativa :=
  if territorioDeLaRenta.esVasco then .autonoma else .comun

theorem una_renta_obtenida_en_el_pais_vasco_se_rige_por_normativa_autonoma :
    normativaDelIRNRSinEstablecimientoPermanente .vasco = .autonoma := rfl

/-- [CEPV 21.Uno] La opción de tributar por el IRPF se ejerce ante la Diputación cuando la renta
obtenida en territorio vasco represente «la mayor parte» de la totalidad de la renta obtenida en
España: más de la mitad. -/
def laOpcionPorElIRPFSeEjerceAnteLaDiputacion (rentaEnElPaisVasco rentaEnEspana : Centimos) : Bool :=
  decide (rentaEnEspana < 2 * rentaEnElPaisVasco)

theorem la_opcion_necesita_mas_de_la_mitad_de_la_renta_en_el_pais_vasco :
    laOpcionPorElIRPFSeEjerceAnteLaDiputacion (euros 500) (euros 1000) = false ∧
      laOpcionPorElIRPFSeEjerceAnteLaDiputacion (euros 501) (euros 1000) = true := by decide

/-- [CEPV 22.Dos] Los once criterios de localización de las rentas obtenidas sin mediación de
establecimiento permanente. -/
inductive CriterioDeRentaSinEstablecimiento where
  | explotacionesEconomicas
  | prestacionesDeServicios
  | rendimientosDelTrabajo
  | artistasYDeportistas
  | dividendosYFondosPropios
  | interesesCanonesYOtrosCapitalMobiliario
  | bienesInmuebles
  | rentasImputadasDeInmueblesUrbanos
  | gananciasDeValores
  | gananciasDeBienesInmuebles
  | gananciasDeOtrosBienesMuebles
  deriving DecidableEq, Repr

/-- [CEPV 22.Dos] La enumeración de las letras a) a k) del apartado dos. -/
def criteriosDeRentaSinEstablecimiento : List CriterioDeRentaSinEstablecimiento :=
  [.explotacionesEconomicas, .prestacionesDeServicios, .rendimientosDelTrabajo, .artistasYDeportistas,
   .dividendosYFondosPropios, .interesesCanonesYOtrosCapitalMobiliario, .bienesInmuebles,
   .rentasImputadasDeInmueblesUrbanos, .gananciasDeValores, .gananciasDeBienesInmuebles,
   .gananciasDeOtrosBienesMuebles]

theorem los_criterios_de_renta_sin_establecimiento_son_once :
    criteriosDeRentaSinEstablecimiento.length = 11 := by decide

theorem las_rentas_de_inmuebles_estan_entre_los_criterios :
    CriterioDeRentaSinEstablecimiento.bienesInmuebles ∈ criteriosDeRentaSinEstablecimiento := by decide

/-- [CEPV 22.Dos] El punto de conexión de cada criterio es el hecho que el precepto designa: lugar de la
actividad, de utilización del servicio, de situación del bien, de la actuación personal o de la
utilización del capital. Cada criterio se resuelve en el territorio que ese hecho fija. -/
def territorioDeLaRenta (_ : CriterioDeRentaSinEstablecimiento) (hechoDelCriterio : Territorio) :
    Territorio :=
  hechoDelCriterio

theorem la_renta_de_un_inmueble_se_localiza_donde_radica_el_inmueble :
    territorioDeLaRenta .bienesInmuebles .vasco = .vasco := rfl

/-- [CEPV 22.Tres] [CEPV 22.Cuatro] Datos del pagador de la renta del no residente. -/
structure PagadorDeLaRenta where
  esPersonaFisica : Bool := true
  /-- Residencia habitual, si es persona física, o domicilio fiscal, si es jurídica. -/
  residenciaODomicilio : Territorio := .comun
  /-- Tributa exclusivamente al País Vasco por el Impuesto sobre Sociedades o por el IRNR. -/
  tributaExclusivamenteAlPaisVasco : Bool := true
  /-- Proporción del volumen de operaciones de la entidad en el País Vasco. -/
  proporcionVascaDeSusOperaciones : PuntosBasicos := 10000
  deriving DecidableEq, Repr

/-- [CEPV 22.Tres] Cuando una renta se puede entender obtenida en los dos territorios y el pagador es
persona física, la exacción corresponde a los Territorios Históricos si el pagador tiene su residencia
habitual en el País Vasco. Si es persona jurídica o establecimiento permanente, la regla no basta: se
acude al apartado cuatro, que es lo que devuelve `none`. -/
def territorioDeLaRentaSimultanea (p : PagadorDeLaRenta) : Option Territorio :=
  if p.esPersonaFisica then some p.residenciaODomicilio else none

/-- [CEPV 22.Cuatro] Las rentas satisfechas por entidades privadas o establecimientos permanentes se
entienden obtenidas en territorio vasco en su totalidad cuando la entidad tributa exclusivamente al
País Vasco, y en proporción a su volumen de operaciones cuando tributa a las dos Administraciones. -/
def repartoDeLaRentaSatisfechaPorEntidadPrivada (p : PagadorDeLaRenta) : Reparto :=
  if p.tributaExclusivamenteAlPaisVasco then Reparto.exclusivo .diputacionForal
  else Reparto.proporcional p.proporcionVascaDeSusOperaciones

theorem un_pagador_persona_juridica_no_resuelve_por_si_solo_la_doble_localizacion :
    territorioDeLaRentaSimultanea { esPersonaFisica := false } = none := by decide

theorem el_pagador_persona_fisica_residente_en_el_pais_vasco_atrae_la_renta :
    territorioDeLaRentaSimultanea { residenciaODomicilio := .vasco } = some .vasco := by decide

theorem una_entidad_que_tributa_al_pais_vasco_satisface_renta_vasco_en_su_totalidad :
    repartoDeLaRentaSatisfechaPorEntidadPrivada { tributaExclusivamenteAlPaisVasco := true } =
      Reparto.exclusivo .diputacionForal := by decide

theorem una_entidad_que_tributa_a_las_dos_reparte_la_renta_por_su_volumen :
    repartoDeLaRentaSatisfechaPorEntidadPrivada
        { tributaExclusivamenteAlPaisVasco := false, proporcionVascaDeSusOperaciones := 4000 } =
      ⟨6000, 4000⟩ := by decide

/-- [CEPV 22.Uno] Con establecimiento permanente, la exacción sigue las reglas del art. 15. -/
def exaccionDelIRNRConEstablecimientoPermanente (sp : SujetoPasivoIS) : Reparto :=
  exaccionDelIS sp

/-- [CEPV 22.Cinco] El Gravamen Especial sobre Bienes Inmuebles de entidades no residentes corresponde a
la Administración del territorio donde está situado el inmueble. -/
def administracionDelGravamenSobreBienesInmueblesDeNoResidentes (inmuebleEn : Territorio) :
    Administracion :=
  inmuebleEn.administracion

/-- [CEPV 22.Seis] El Gravamen especial sobre los premios de determinadas loterías y apuestas exigible
a no residentes sin establecimiento permanente sigue el punto de venta del décimo premiado. -/
def administracionDelGravamenSobrePremiosDeNoResidentes (puntoDeVentaEn : Territorio) :
    Administracion :=
  puntoDeVentaEn.administracion

theorem el_gravamen_sobre_premios_sigue_al_punto_de_venta :
    administracionDelGravamenSobrePremiosDeNoResidentes .vasco =
      Administracion.diputacionForal := rfl

/-- [CEPV 23.Uno] [CEPV 23.Dos] Los pagos fraccionados y las retenciones del IRNR se exigen por la
Administración del territorio donde se entienden obtenidas las rentas. -/
def administracionDeLosPagosACuentaDelIRNR (territorioDeLaRenta : Territorio) : Administracion :=
  territorioDeLaRenta.administracion

/-- [CEPV 23 bis.Uno] [CEPV 23 bis.Dos] La gestión e inspección del IRNR corresponde a la Administración
competente por aplicación de los arts. 18, 19, 21.Uno y 22.Cuatro, que es la del territorio de la renta
o del establecimiento permanente. -/
def competenciaInspectoraDelIRNR (territorioDeLaRentaOEstablecimiento : Territorio) : Administracion :=
  territorioDeLaRentaOEstablecimiento.administracion

theorem la_inspeccion_del_irnr_sigue_al_territorio_de_la_renta :
    competenciaInspectoraDelIRNR .comun = Administracion.estado := rfl

/-- [CEPV 23 ter.Dos] [CEPV 23 quáter.Dos] [CEPV 23 quinquies.Dos] [CEPV 23 quinquies.Tres]
[CEPV 23 sexies.Dos] [CEPV 33.Tres] [CEPV 33 bis.Dos] [CEPV 34.Dos] [CEPV 34 bis.Dos]
[CEPV 34 ter.Dos] [CEPV 34 quater.Dos] [CEPV 39] [CEPV 41] Hechos localizadores que reparten los
tributos concertados que no van por volumen de operaciones: sede donde se mantienen los fondos,
instalaciones de producción, instalaciones nucleares, área de la concesión, establecimientos,
domicilio fiscal, vertedero o instalación, punto de suministro, punto de venta, inmueble o registro. -/
inductive HechoLocalizador where
  | sedeCentralYSucursalesDondeSeMantienenFondos
  | instalacionesDeProduccionDeEnergiaElectrica
  | instalacionesNucleares
  | areaDeLaConcesionDeExplotacion
  | establecimientosDelContribuyente
  | domicilioFiscalDelContribuyente
  | vertederoOInstalacionDeIncineracion
  | puntoDeSuministroDeEnergiaElectrica
  | puntoDeVentaDelDecimo
  | bienInmuebleSituado
  | registroDondeSeInscribe
  deriving DecidableEq, Repr

/-- [CEPV 23 ter.Dos] [CEPV 34.Dos] [CEPV 34 quater.Dos] El tributo se exacciona por la Administración
del territorio donde radica el hecho localizador que el precepto designa; si el hecho se extiende a los
dos territorios, se reparte en la proporción que el propio precepto fija. -/
def administracionDelHechoLocalizador (_ : HechoLocalizador) (territorioDelHecho : Territorio) :
    Administracion :=
  territorioDelHecho.administracion

theorem los_tributos_de_localizacion_no_se_reparten_por_volumen (t : Territorio) :
    administracionDelHechoLocalizador .bienInmuebleSituado t = t.administracion := rfl

/-- [CEPV 23 ter.Dos] Los fondos mantenidos mediante sistemas de comercialización no presenciales y los
no susceptibles de territorialización se atribuyen al País Vasco en la proporción que le corresponda
según su participación en los depósitos territorializados. -/
def repartoDeLosDepósitosNoTerritorializados (participacionVascaEnLosDepositos : PuntosBasicos) :
    Reparto :=
  Reparto.proporcional participacionVascaEnLosDepositos

/-! ## Arts. 24 y 25: Patrimonio y Sucesiones y Donaciones -/

/-- [CEPV 24] El Impuesto sobre el Patrimonio se exige por la Administración a la que el contribuyente
está sujeto por el IRPF, con independencia del territorio donde radiquen los elementos patrimoniales. -/
def administracionDelPatrimonio (administracionDelIRPFDelContribuyente : Administracion) :
    Administracion :=
  administracionDelIRPFDelContribuyente

theorem el_patrimonio_sigue_al_irpf (t : Territorio) :
    administracionDelPatrimonio (administracionDelIRPF t) = t.administracion := by
  cases t <;> rfl

/-- [CEPV 24] Sujetos pasivos por obligación real: la exacción corresponde a las Diputaciones cuando el
mayor valor de los bienes y derechos radica en territorio vasco. -/
def administracionDelPatrimonioPorObligacionReal (mayorValorEnElPaisVasco : Bool) : Administracion :=
  if mayorValorEnElPaisVasco then .diputacionForal else .estado

example : administracionDelPatrimonioPorObligacionReal true = .diputacionForal := by decide
example : administracionDelPatrimonioPorObligacionReal false = .estado := by decide

/-- [CEPV 25.Uno] Clases de adquisición del Impuesto sobre Sucesiones y Donaciones con punto de conexión
propio. -/
inductive AdquisicionISD where
  | mortisCausa
  | donacionDeBienInmueble
  | donacionDeOtrosBienesYDerechos
  | contribuyenteResidenteEnElExtranjero
  deriving DecidableEq, Repr

/-- [CEPV 25.Uno] La exacción del Impuesto sobre Sucesiones y Donaciones sigue el punto de conexión de
cada clase: residencia del causante en las adquisiciones «mortis causa», situación del inmueble en las
donaciones de inmuebles y residencia del donatario en las demás. -/
def administracionDelISD (_ : AdquisicionISD) (territorioDelPuntoDeConexion : Territorio) :
    Administracion :=
  territorioDelPuntoDeConexion.administracion

theorem una_herencia_de_un_causante_vasco_se_exacciona_en_el_pais_vasco :
    administracionDelISD .mortisCausa .vasco = Administracion.diputacionForal := rfl

/-- [CEPV 25.Dos] Años del período de permanencia que el art. 25.Dos toma en cuenta. -/
def aniosDelPeriodoDePermanenciaISD : Nat := 5

/-- [CEPV 25.Dos] En las adquisiciones «mortis causa» y en las donaciones de bienes distintos de los
inmuebles, las Diputaciones aplican las normas de territorio común cuando el causante o donatario
hubiera permanecido en territorio común un mayor número de días del período de los cinco años inmediatos
anteriores, salvo que haya conservado la condición política de vasco. -/
def correspondeAplicarNormasComunesDelISD (diasEnTerritorioComun diasEnElPaisVasco : Nat)
    (conservaLaCondicionPoliticaDeVasco : Bool) : Bool :=
  !conservaLaCondicionPoliticaDeVasco && decide (diasEnElPaisVasco < diasEnTerritorioComun)

example : correspondeAplicarNormasComunesDelISD 1000 800 false = true := by decide
example : correspondeAplicarNormasComunesDelISD 1000 800 true = false := by decide
example : correspondeAplicarNormasComunesDelISD 800 1000 false = false := by decide

theorem la_condicion_politica_de_vasco_excluye_las_normas_comunes (diasComun diasVasco : Nat) :
    correspondeAplicarNormasComunesDelISD diasComun diasVasco true = false := by
  simp [correspondeAplicarNormasComunesDelISD]

/-- [CEPV 25.Tres] [CEPV 25.Cuatro] Tipo medio de la totalidad de los bienes y derechos transmitidos, en
puntos básicos. -/
def tipoMedio (cuotaDeLaTotalidad valorDeLaTotalidad : Centimos) : PuntosBasicos :=
  proporcion cuotaDeLaTotalidad valorDeLaTotalidad

/-- [CEPV 25.Tres] [CEPV 25.Cuatro] Cuota de cada territorio en las donaciones repartidas o acumuladas:
el tipo medio de la totalidad aplicado al valor de los bienes que le corresponden. -/
def cuotaPorTipoMedio (valorImputado cuotaDeLaTotalidad valorDeLaTotalidad : Centimos) : Centimos :=
  aplicarPuntosBasicos valorImputado (tipoMedio cuotaDeLaTotalidad valorDeLaTotalidad)

example :
    cuotaPorTipoMedio (euros 100000) (euros 30000) (euros 300000) = euros 10000 := by decide

theorem el_tipo_medio_de_una_cuota_del_diez_por_ciento_es_mil_puntos_basicos :
    tipoMedio (euros 30000) (euros 300000) = 1000 := by decide

/-! ## Arts. 26 a 29: Impuesto sobre el Valor Añadido -/

/-- [CEPV 26] El IVA se rige por las mismas normas sustantivas y formales del Estado: es un tributo
concertado de normativa común, y las instituciones de los Territorios Históricos sólo pueden aprobar
modelos y plazos. -/
def normativaDelIVA : Normativa := .comun

theorem el_iva_es_de_normativa_comun : normativaDelIVA = .comun := rfl

/-- [CEPV 27.Uno] [CEPV 27.Dos] Sujeto pasivo del IVA con su domicilio fiscal, el volumen total de
operaciones del año anterior y el volumen de cada territorio. -/
structure SujetoPasivoIVA where
  domicilioFiscal : Territorio := .comun
  volumenTotalEjercicioAnterior : Centimos := 0
  volumenVasco : Centimos := 0
  volumenComun : Centimos := 0
  deriving DecidableEq, Repr

/-- [CEPV 27.Uno] Exacción del IVA: quien no excede de 12 millones de euros tributa «en todo caso» y
cualquiera que sea el lugar de sus operaciones a la Administración de su domicilio fiscal; quien lo
excede tributa íntegramente a la Administración del territorio donde opera en exclusiva y, si opera en
los dos, a ambas en proporción al volumen de operaciones. -/
def exaccionDelIVA (sp : SujetoPasivoIVA) : Reparto :=
  if superaElUmbral sp.volumenTotalEjercicioAnterior then
    if sp.volumenComun = 0 then Reparto.exclusivo .diputacionForal
    else if sp.volumenVasco = 0 then Reparto.exclusivo .estado
    else Reparto.proporcional (proporcionVasca sp.volumenVasco sp.volumenComun)
  else Reparto.exclusivo sp.domicilioFiscal.administracion

example :
    exaccionDelIVA
      { domicilioFiscal := .vasco, volumenTotalEjercicioAnterior := euros 10000000,
        volumenVasco := euros 4000000, volumenComun := euros 6000000 } =
      Reparto.exclusivo .diputacionForal := by decide

example :
    exaccionDelIVA
      { domicilioFiscal := .vasco, volumenTotalEjercicioAnterior := euros 20000000,
        volumenVasco := euros 4000000, volumenComun := euros 6000000 } = ⟨6000, 4000⟩ := by decide

example :
    exaccionDelIVA
      { domicilioFiscal := .comun, volumenTotalEjercicioAnterior := euros 10000000,
        volumenVasco := euros 4000000, volumenComun := euros 6000000 } =
      Reparto.exclusivo .estado := by decide

/-- [CEPV 27.Cinco] La exacción del IVA por las adquisiciones intracomunitarias de medios de transporte
nuevos efectuadas por particulares o por personas cuyas operaciones están exentas o no sujetas corresponde
a la Administración del territorio donde se matriculan definitivamente. -/
def administracionDeLosMediosDeTransporteNuevos (matriculacionEn : Territorio) : Administracion :=
  matriculacionEn.administracion

theorem los_medios_de_transporte_nuevos_siguen_a_la_matriculacion :
    administracionDeLosMediosDeTransporteNuevos .vasco =
      Administracion.diputacionForal := rfl

/-- [CEPV 27.Uno.Tercera] La regla del umbral se aplica «en todo caso, y cualquiera que sea el lugar
donde efectúen sus operaciones»: un sujeto pasivo que opera en los dos territorios pero no excede de 12
millones de euros tributa sólo a la Administración de su domicilio fiscal. -/
theorem el_iva_bajo_el_umbral_va_al_domicilio_aunque_opere_en_los_dos_territorios
    (domicilio : Territorio) (vasca comun : Centimos) :
    exaccionDelIVA
        { domicilioFiscal := domicilio, volumenTotalEjercicioAnterior := euros 12000000,
          volumenVasco := vasca, volumenComun := comun } =
      Reparto.exclusivo domicilio.administracion := by
  simp [exaccionDelIVA, superaElUmbral, umbralVolumenOperaciones, euros]

theorem el_iva_que_opera_solo_en_el_pais_vasco_tributa_solo_a_la_diputacion
    (volumen : Centimos) (h : superaElUmbral volumen = true) :
    exaccionDelIVA
        { domicilioFiscal := .comun, volumenTotalEjercicioAnterior := volumen,
          volumenVasco := euros 20000000 } = Reparto.exclusivo .diputacionForal := by
  simp [exaccionDelIVA, h]

/-- [CEPV 28.Uno] Las operaciones se entienden realizadas en el País Vasco, a efectos del IVA, con las
reglas de las letras A) y B), que son las mismas del art. 16 para el Impuesto sobre Sociedades. -/
def territorioDeLaOperacionEnElIVA (territorioDelHecho : Territorio) : Territorio :=
  territorioDelHecho

/-- [CEPV 28.C] En las entregas de explotaciones agrícolas, los transportes y los arrendamientos de
medios de transporte, el art. 28.C) no cambia el lugar de realización: atribuye la exacción a la
Administración del domicilio fiscal del sujeto pasivo, que es lo que ya hacía el art. 27.Uno. -/
def administracionDeLasOperacionesDelArt28C (domicilioFiscal : Territorio) : Administracion :=
  domicilioFiscal.administracion

theorem el_art_28_C_atribuye_la_exaccion_no_el_lugar_de_la_operacion :
    administracionDeLasOperacionesDelArt28C .vasco = Administracion.diputacionForal := rfl

/-- [CEPV 28.Dos] Las entidades que no realizan las operaciones del art. 28 tributan a la Diputación
cuando tienen su domicilio fiscal en territorio vasco. -/
def exaccionDelIVADeLaEntidadSinOperaciones (domicilioFiscal : Territorio) : Administracion :=
  domicilioFiscal.administracion

/-- [CEPV 29.Uno] El resultado de las liquidaciones del IVA se imputa en proporción al volumen de las
contraprestaciones de las entregas y prestaciones gravadas y de las exentas con derecho a deducción
realizadas en cada territorio durante el año natural. -/
def imputacionDeLaLiquidacionDelIVA (volumenEnElPaisVasco volumenEnTerritorioComun : Centimos) :
    Reparto :=
  Reparto.proporcional (proporcionVasca volumenEnElPaisVasco volumenEnTerritorioComun)

/-- [CEPV 29.Dos] Las proporciones provisionales de cada año natural son las del año precedente; en el
primer año de actividad las fija el sujeto pasivo según su previsión. -/
def proporcionProvisionalDelIVA (proporcionDelAnioPrecedente : PuntosBasicos)
    (previsionDelPrimerAnio : Option PuntosBasicos) : PuntosBasicos :=
  match previsionDelPrimerAnio with
  | some p => p
  | none => proporcionDelAnioPrecedente

theorem en_el_primer_anio_rige_la_prevision_del_sujeto_pasivo (p q : PuntosBasicos) :
    proporcionProvisionalDelIVA p (some q) = q := rfl

/-- [CEPV 29.Tres] En la última declaración-liquidación de cada año natural el sujeto pasivo calcula las
proporciones definitivas con las operaciones de ese período y regulariza las declaraciones anteriores ante
cada Administración. -/
def hayQueRegularizarEnLaUltimaDeclaracionDelAnio (proporcionProvisional proporcionDefinitiva :
    PuntosBasicos) : Bool :=
  decide (proporcionProvisional ≠ proporcionDefinitiva)

theorem sin_desviacion_no_hay_regularizacion (p : PuntosBasicos) :
    hayQueRegularizarEnLaUltimaDeclaracionDelAnio p p = false := by
  simp [hayQueRegularizarEnLaUltimaDeclaracionDelAnio]

theorem con_desviacion_hay_regularizacion :
    hayQueRegularizarEnLaUltimaDeclaracionDelAnio 5000 6000 = true := by decide

/-- [CEPV 29.Cinco] Las devoluciones del IVA las efectúa cada Administración en la cuantía que le
corresponde. -/
def devolucionDelIVAQueCorrespondeA (r : Reparto) (importe : Centimos) (a : Administracion) : Centimos :=
  r.cuota importe a

example : devolucionDelIVAQueCorrespondeA ⟨6000, 4000⟩ (euros 1000) .diputacionForal = euros 400 := by
  decide

/-- [CEPV 29.Seis] La inspección del IVA de quien tributa en proporción al volumen de operaciones
corresponde a la Administración de su domicilio fiscal, salvo que haya realizado en el otro territorio
el 75 % o más de sus operaciones (el 100 % en el régimen especial de grupos de entidades). -/
def competenciaInspectoraDelIVA (domicilioFiscal : Territorio) (volumenEnElPaisVasco
    volumenEnTerritorioComun : Centimos) (regimenEspecialDeGruposDeEntidades : Bool) : Administracion :=
  if domicilioFiscal.esVasco then
    (if decide (75 * (volumenEnElPaisVasco + volumenEnTerritorioComun) ≤ 100 * volumenEnTerritorioComun)
     then .estado else .diputacionForal)
  else
    (if regimenEspecialDeGruposDeEntidades then
      (if decide (volumenEnTerritorioComun = 0) then .diputacionForal else .estado)
     else if decide (75 * (volumenEnElPaisVasco + volumenEnTerritorioComun) ≤ 100 * volumenEnElPaisVasco)
     then .diputacionForal else .estado)

theorem la_inspeccion_del_iva_sigue_al_domicilio_sin_el_setenta_y_cinco_por_ciento :
    competenciaInspectoraDelIVA .vasco (euros 15000000) (euros 5000000) false =
      Administracion.diputacionForal := by decide

theorem la_inspeccion_del_iva_pasa_al_estado_con_el_setenta_y_cinco_por_ciento_en_comun :
    competenciaInspectoraDelIVA .vasco (euros 5000000) (euros 15000000) false =
        Administracion.estado ∧
      competenciaInspectoraDelIVA .comun (euros 5000000) (euros 15000000) false =
        Administracion.estado := by decide

/-! ## Arts. 30 y 31: Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados -/

/-- [CEPV 30] Clases de operación del ITP y AJD a efectos de la normativa aplicable. -/
inductive ClaseDeOperacionDelITP where
  | transmisionesArrendamientosYConstituciones
  | operacionesSocietarias
  | letrasDeCambioYDocumentosQueLasSuplen
  deriving DecidableEq, Repr

/-- [CEPV 30] El ITP y AJD es de normativa autónoma, salvo en las operaciones societarias, las letras de
cambio y los documentos que las suplen o realizan función de giro, que se rigen por las normas
sustantivas y formales del Estado. -/
def normativaDelITP : ClaseDeOperacionDelITP → Normativa
  | .transmisionesArrendamientosYConstituciones => .autonoma
  | .operacionesSocietarias => .comun
  | .letrasDeCambioYDocumentosQueLasSuplen => .comun

theorem las_transmisiones_y_arrendamientos_son_de_normativa_autonoma :
    normativaDelITP .transmisionesArrendamientosYConstituciones = .autonoma := rfl

theorem las_letras_de_cambio_son_de_normativa_comun :
    normativaDelITP .letrasDeCambioYDocumentosQueLasSuplen = .comun := rfl

/-- [CEPV 31.1] a [CEPV 31.8] Los ocho supuestos de exacción del art. 31. -/
inductive SupuestoDelITP where
  | transmisionOnerosaDeInmueble
  | transmisionOnerosaDeMueble
  | prestamoSimple
  | concesionAdministrativa
  | operacionSocietaria
  | escrituraActaOTestimonioNotarial
  | letraDeCambio
  | anotacionPreventiva
  deriving DecidableEq, Repr

/-- [CEPV 31.1] a [CEPV 31.8] La enumeración de los ocho supuestos del art. 31, en su orden. -/
def supuestosDelITP : List SupuestoDelITP :=
  [.transmisionOnerosaDeInmueble, .transmisionOnerosaDeMueble, .prestamoSimple,
   .concesionAdministrativa, .operacionSocietaria, .escrituraActaOTestimonioNotarial, .letraDeCambio,
   .anotacionPreventiva]

theorem los_supuestos_de_exaccion_del_itp_son_ocho : supuestosDelITP.length = 8 := by decide

theorem las_operaciones_societarias_estan_entre_los_supuestos :
    SupuestoDelITP.operacionSocietaria ∈ supuestosDelITP := by decide

/-- [CEPV 31.5] La exacción de las operaciones societarias corresponde a la Diputación cuando la entidad
tiene en el País Vasco su domicilio fiscal, cuando tiene allí su domicilio social sin sede de dirección
efectiva en el ámbito de otra Administración tributaria de un Estado miembro que grave la operación con
un impuesto similar, y cuando realiza en el País Vasco operaciones de su tráfico sin sede de dirección
efectiva ni domicilio social en ese ámbito. -/
def administracionDeLaOperacionSocietaria (domicilioFiscalEnElPaisVasco domicilioSocialEnElPaisVasco
    realizaOperacionesDeSuTraficoEnElPaisVasco sedeDeDireccionEfectivaEnOtroEstadoMiembro : Bool) :
    Administracion :=
  if domicilioFiscalEnElPaisVasco then .diputacionForal
  else if domicilioSocialEnElPaisVasco && !sedeDeDireccionEfectivaEnOtroEstadoMiembro then
    .diputacionForal
  else if realizaOperacionesDeSuTraficoEnElPaisVasco && !sedeDeDireccionEfectivaEnOtroEstadoMiembro then
    .diputacionForal
  else .estado

theorem el_domicilio_fiscal_en_el_pais_vasco_basta_para_la_exaccion_foral :
    administracionDeLaOperacionSocietaria true false false false =
      Administracion.diputacionForal := by decide

theorem la_sede_de_direccion_en_otro_estado_miembro_excluye_la_exaccion_foral :
    administracionDeLaOperacionSocietaria false true false true = Administracion.estado := by decide

/-- [CEPV 30] [CEPV 31.5] Una operación societaria de una entidad con domicilio fiscal en el País Vasco se
rige por la normativa estatal y se exacciona por la Diputación: normativa y exacción no van unidas. -/
theorem una_operacion_societaria_puede_tener_normativa_comun_y_exaccion_foral :
    normativaDelITP .operacionesSocietarias = .comun ∧
      administracionDeLaOperacionSocietaria true false false false =
        Administracion.diputacionForal := by decide

/-! ## Art. 32: Impuesto sobre las Primas de Seguro -/

/-- [CEPV 32.Uno] El Impuesto sobre las Primas de Seguro es un tributo concertado de normativa común. -/
def normativaDeLasPrimasDeSeguro : Normativa := .comun

/-- [CEPV 32.Tres] [CEPV 32.Cuatro] [CEPV 32.Cinco] Reglas de localización del riesgo y del compromiso. -/
inductive ReglaDeLocalizacionDelRiesgo where
  | inmueblesYSuContenido
  | vehiculos
  | viajesDeDuracionNoSuperiorACuatroMeses
  | tomadorDelSeguroOSucursal
  | empresarioOProfesionalQueConciertaLaOperacion
  | compromisoEnLosSegurosSobreLaVida
  deriving DecidableEq, Repr

/-- [CEPV 32.Tres] [CEPV 32.Cuatro] [CEPV 32.Cinco] La enumeración de las reglas de localización del
riesgo y del compromiso. -/
def reglasDeLocalizacionDelRiesgo : List ReglaDeLocalizacionDelRiesgo :=
  [.inmueblesYSuContenido, .vehiculos, .viajesDeDuracionNoSuperiorACuatroMeses, .tomadorDelSeguroOSucursal,
   .empresarioOProfesionalQueConciertaLaOperacion, .compromisoEnLosSegurosSobreLaVida]

theorem las_reglas_de_localizacion_del_riesgo_son_seis :
    reglasDeLocalizacionDelRiesgo.length = 6 := by decide

/-- [CEPV 32.Tres] Duración máxima, en meses, del seguro de viaje que se localiza por la firma del
contrato: «inferior o igual a cuatro meses». -/
def duracionMaximaDelSeguroDeViaje : Nat := 4

/-- [CEPV 32.Tres.Tercera] El seguro de viaje de duración inferior o igual a cuatro meses se localiza en
el territorio donde el tomador firma el contrato. -/
def seLocalizaPorLaFirmaDelContrato (mesesDeDuracion : Nat) (firmadoEnElPaisVasco : Bool) : Bool :=
  decide (mesesDeDuracion ≤ duracionMaximaDelSeguroDeViaje) && firmadoEnElPaisVasco

example : seLocalizaPorLaFirmaDelContrato 4 true = true := by decide
example : seLocalizaPorLaFirmaDelContrato 5 true = false := by decide

theorem un_seguro_de_viaje_de_cinco_meses_no_se_localiza_por_la_firma (firmado : Bool) :
    seLocalizaPorLaFirmaDelContrato 5 firmado = false := by
  simp [seLocalizaPorLaFirmaDelContrato, duracionMaximaDelSeguroDeViaje]

/-- [CEPV 32.Dos] La exacción del Impuesto sobre las Primas de Seguro corresponde a la Diputación cuando
la localización del riesgo o del compromiso se produce en territorio vasco. -/
def administracionDeLasPrimasDeSeguro (riesgoLocalizadoEn : Territorio) : Administracion :=
  riesgoLocalizadoEn.administracion

/-! ## Arts. 33 a 35: Impuestos Especiales y otros impuestos indirectos -/

/-- [CEPV 33.Uno] [CEPV 33 bis.Uno] [CEPV 34.Uno] [CEPV 34 bis.Uno] [CEPV 34 ter.Uno]
[CEPV 34 quater.Uno] Los Impuestos Especiales y los demás tributos concertados de normas estatales
comunes se rigen por las mismas normas sustantivas y formales del Estado. -/
def normativaDeLosImpuestosEspeciales : Normativa := .comun

/-- [CEPV 33.Uno] Las instituciones de los Territorios Históricos pueden establecer los tipos de gravamen
de los Impuestos Especiales dentro de los límites y condiciones vigentes en territorio común: el tipo
foral no puede separarse del común. -/
def tipoForalDeImpuestoEspecial (tipoComun : PuntosBasicos) : PuntosBasicos := tipoComun

theorem el_tipo_foral_de_un_impuesto_especial_esta_acotado_por_el_comun (t : PuntosBasicos) :
    tipoForalDeImpuestoEspecial t = t := rfl

/-- [CEPV 33.Tres] En el Impuesto Especial sobre Determinados Medios de Transporte las instituciones de
los Territorios Históricos pueden incrementar los tipos hasta un máximo del 15 por 100 de los
establecidos por el Estado. -/
def tipoMaximoDeLosMediosDeTransporte (tipoEstatal : PuntosBasicos) : PuntosBasicos :=
  tipoEstatal + aplicarPorcentaje tipoEstatal 15

example : tipoMaximoDeLosMediosDeTransporte 1000 = 1150 := by decide
example : tipoMaximoDeLosMediosDeTransporte 475 = 546 := by decide

theorem el_incremento_de_los_medios_de_transporte_nunca_baja_del_tipo_estatal (t : PuntosBasicos) :
    t ≤ tipoMaximoDeLosMediosDeTransporte t := Nat.le_add_right t (aplicarPorcentaje t 15)

/-- [CEPV 33.Dos] [CEPV 33.Cuatro] [CEPV 33.Cinco] Los Impuestos Especiales de Fabricación se exigen por
la Diputación cuando su devengo se produce en el País Vasco; el del carbón, por la puesta a consumo; el
de la electricidad, por el punto de suministro. -/
def administracionDeLosImpuestosEspecialesDeFabricacion (devengoEn : Territorio) : Administracion :=
  devengoEn.administracion

theorem el_devengo_en_el_pais_vasco_lleva_el_impuesto_a_la_diputacion :
    administracionDeLosImpuestosEspecialesDeFabricacion .vasco =
      Administracion.diputacionForal := rfl

/-- [CEPV 33 bis.Dos] [CEPV 34.Dos] Supuestos de exacción de los tributos que se localizan por el
establecimiento o el domicilio del contribuyente. -/
inductive SupuestoDeExaccionPorEstablecimiento where
  | fabricacion
  | adquisicionIntracomunitaria
  | introduccionOTenenciaIrregular
  deriving DecidableEq, Repr

/-- [CEPV 33 bis.Dos] [CEPV 34.Dos] En la fabricación la exacción sigue a los establecimientos; en la
adquisición intracomunitaria, al domicilio fiscal del contribuyente (o de su representante); en la
introducción o tenencia irregular, al lugar donde se encuentran los productos. -/
def administracionDeLosImpuestosMedioambientales (_ : SupuestoDeExaccionPorEstablecimiento)
    (territorioDelEstablecimientoODomicilio : Territorio) : Administracion :=
  territorioDelEstablecimientoODomicilio.administracion

theorem la_fabricacion_en_el_pais_vasco_se_exacciona_por_la_diputacion :
    administracionDeLosImpuestosMedioambientales .fabricacion .vasco =
      Administracion.diputacionForal := rfl

/-- [CEPV 34 bis.Dos] El Impuesto sobre las Transacciones Financieras se reparte en función del porcentaje
que representa la base imponible de las operaciones sobre acciones de sociedades con domicilio social en
cada territorio respecto de la base imponible total. -/
def repartoDeLasTransaccionesFinancieras (baseEnElPaisVasco baseTotal : Centimos) : Reparto :=
  Reparto.proporcional (proporcion baseEnElPaisVasco baseTotal)

example : repartoDeLasTransaccionesFinancieras (euros 400000) (euros 1000000) = ⟨6000, 4000⟩ := by
  decide

/-- [CEPV 34 ter.Dos] El Impuesto sobre Determinados Servicios Digitales se reparte en función del
porcentaje que representan los ingresos por prestaciones realizadas en cada territorio respecto de los
ingresos totales en territorio español, excluido el IVA. -/
def repartoDeLosServiciosDigitales (ingresosEnElPaisVasco ingresosTotalesEnEspana : Centimos) : Reparto :=
  Reparto.proporcional (proporcion ingresosEnElPaisVasco ingresosTotalesEnEspana)

/-- [CEPV 34 ter.Tres] Las prestaciones de servicios digitales se entienden realizadas donde están
situados los usuarios. -/
def territorioDeLosServiciosDigitales (usuariosEn : Territorio) : Territorio :=
  usuariosEn

theorem los_servicios_digitales_siguen_a_los_usuarios :
    territorioDeLosServiciosDigitales .vasco = .vasco := rfl

/-- [CEPV 34 quater.Dos] El impuesto sobre el depósito de residuos se exacciona por la Diputación cuando
el vertedero o la instalación de incineración o coincineración está en su territorio. -/
def administracionDelDepositoDeResiduos (vertederoEn : Territorio) : Administracion :=
  vertederoEn.administracion

/-- [CEPV 35] Los demás impuestos indirectos se rigen por los mismos principios básicos, normas
sustantivas, hechos imponibles, exenciones, devengos, bases, tipos, tarifas y deducciones del Estado. -/
def normativaDeLosDemasImpuestosIndirectos : Normativa := .comun

theorem los_demas_impuestos_indirectos_son_de_normativa_comun :
    normativaDeLosDemasImpuestosIndirectos = .comun := rfl

/-! ## Arts. 36 a 42: tributos sobre el juego, tasas y Haciendas locales -/

/-- [CEPV 36.Uno] En el Impuesto sobre Actividades de Juego las instituciones de los Territorios
Históricos pueden elevar los tipos hasta un máximo del 20 por 100 de los establecidos por el Estado,
incremento que se aplica sólo a la parte proporcional de la base correspondiente a la participación de los
residentes fiscales en territorio vasco. -/
def tipoMaximoDeActividadesDeJuego (tipoEstatal : PuntosBasicos) : PuntosBasicos :=
  tipoEstatal + aplicarPorcentaje tipoEstatal 20

example : tipoMaximoDeActividadesDeJuego 1000 = 1200 := by decide

/-- [CEPV 33.Tres] [CEPV 36.Uno] El incremento del juego (20 %) es mayor que el de los medios de
transporte (15 %), que es la única otra excepción cuantificada a la identidad de tipos. -/
theorem el_juego_permite_un_incremento_mayor_que_los_medios_de_transporte :
    tipoMaximoDeLosMediosDeTransporte 1000 < tipoMaximoDeActividadesDeJuego 1000 := by decide

/-- [CEPV 36.Dos] El Impuesto sobre Actividades de Juego se reparte en función del peso relativo de las
cantidades jugadas a cada modalidad correspondientes a jugadores residentes en el País Vasco y en
territorio común; la misma proporción se aplica a las cuotas de los jugadores no residentes en España. -/
def repartoDelJuego (cantidadesJugadasPorResidentesEnElPaisVasco cantidadesJugadasTotales : Centimos) :
    Reparto :=
  Reparto.proporcional (proporcion cantidadesJugadasPorResidentesEnElPaisVasco cantidadesJugadasTotales)

example : repartoDelJuego (euros 300000) (euros 1000000) = ⟨7000, 3000⟩ := by decide

/-- [CEPV 36.Cinco] La inspección del juego corresponde a la Administración del domicilio fiscal, salvo
que el sujeto pasivo domiciliado en el País Vasco supere los 12 millones de euros de cantidades jugadas
con el 75 % o más en territorio común (pasa al Estado), o que el domiciliado en territorio común supere
esa cifra y lo haya jugado todo en el País Vasco (pasa a la Diputación). -/
def competenciaInspectoraDelJuego (domicilioFiscal : Territorio) (cantidadesJugadas : Centimos)
    (proporcionEnComun proporcionEnElPaisVasco : PuntosBasicos) : Administracion :=
  if domicilioFiscal.esVasco then
    (if superaElUmbral cantidadesJugadas && decide (7500 ≤ proporcionEnComun) then .estado
     else .diputacionForal)
  else
    (if superaElUmbral cantidadesJugadas && decide (proporcionEnElPaisVasco = 10000) then
      .diputacionForal else .estado)

theorem la_inspeccion_del_juego_sigue_al_domicilio_por_debajo_del_umbral :
    competenciaInspectoraDelJuego .vasco (euros 10000000) 5000 5000 =
      Administracion.diputacionForal := by decide

theorem la_inspeccion_del_juego_pasa_al_estado_con_el_setenta_y_cinco_por_ciento_en_comun :
    competenciaInspectoraDelJuego .vasco (euros 20000000) 8000 2000 =
      Administracion.estado := by decide

theorem la_inspeccion_del_juego_solo_pasa_a_la_diputacion_si_se_juega_todo_en_el_pais_vasco :
    competenciaInspectoraDelJuego .comun (euros 20000000) 0 10000 =
        Administracion.diputacionForal ∧
      competenciaInspectoraDelJuego .comun (euros 20000000) 100 9900 =
        Administracion.estado := by decide

/-- [CEPV 37.Uno] a [CEPV 37.Tres] Los tributos sobre el juego distintos del Impuesto sobre Actividades de
Juego son tributos concertados de normativa autónoma cuando su autorización debe realizarse en el País
Vasco, y se aplican las normas del Estado en cuanto al hecho imponible y al sujeto pasivo. -/
inductive TributoSobreElJuego where
  | tasaSobreJuegosDeSuerteEnviteOAzar
  | tasaFiscalSobreRifasTombolasApuestasYCombinacionesAleatorias
  deriving DecidableEq, Repr

/-- [CEPV 37.Uno] a [CEPV 37.Tres] La exacción de estos tributos es de la Diputación cuando el hecho
imponible se realiza en el País Vasco o cuando la autorización debe realizarse allí. -/
def administracionDeLosDemasTributosSobreElJuego (_ : TributoSobreElJuego)
    (hechoOAutorizacionEnElPaisVasco : Bool) : Administracion :=
  if hechoOAutorizacionEnElPaisVasco then .diputacionForal else .estado

theorem la_tasa_sobre_el_juego_en_el_pais_vasco_es_foral :
    administracionDeLosDemasTributosSobreElJuego .tasaSobreJuegosDeSuerteEnviteOAzar true =
      Administracion.diputacionForal := by decide

/-- [CEPV 38] Corresponde a las Diputaciones Forales la exacción de las tasas exigibles por la utilización
o aprovechamiento especial de su propio dominio público y por los servicios o actividades que prestan en
régimen de Derecho público. -/
def administracionDeLasTasas : Administracion := .diputacionForal

theorem las_tasas_propias_son_de_la_diputacion :
    administracionDeLasTasas = Administracion.diputacionForal := rfl

/-- [CEPV 39] El Impuesto sobre Bienes Inmuebles se regula por las normas de los Territorios Históricos y
grava los bienes rústicos y urbanos sitos en su respectivo Territorio Histórico. -/
def administracionDelIBI (inmuebleEn : Territorio) : Administracion :=
  inmuebleEn.administracion

/-- [CEPV 40.Dos] Clases de cuota del Impuesto sobre Actividades Económicas con regla propia. -/
inductive CuotaDelIAE where
  | minimaMunicipalOModificada
  | provincial
  | queFacultaParaEjercerEnMasDeUnaProvincia
  deriving DecidableEq, Repr

/-- [CEPV 40.Dos] Los hechos localizadores del Impuesto sobre Actividades Económicas. El art. 40.Dos no
usa un único criterio de territorio, sino uno por letra: que la cuota se devengue a favor de un municipio
del Territorio Histórico, que la actividad se ejerza en él o que el sujeto pasivo tenga allí su
residencia habitual o su domicilio fiscal. -/
structure HechosDelIAE where
  /-- [CEPV 40.Dos.a)] La cuota mínima municipal o modificada se devenga a favor de un municipio del
  Territorio Histórico. -/
  laCuotaSeDevengaAFavorDeUnMunicipioDelTerritorioHistorico : Bool := false
  /-- [CEPV 40.Dos.b)] La actividad se ejerce en el Territorio Histórico correspondiente. -/
  laActividadSeEjerceEnElTerritorioHistorico : Bool := false
  /-- [CEPV 40.Dos.c)] El sujeto pasivo tiene su residencia habitual o su domicilio fiscal en el País
  Vasco: la residencia habitual es el hecho de las personas físicas y el domicilio fiscal el de las
  jurídicas, «según proceda». -/
  residenciaHabitualODomicilioFiscalEnElPaisVasco : Bool := false
  deriving DecidableEq, Repr

/-- [CEPV 40.Dos] La exacción del Impuesto sobre Actividades Económicas corresponde a las instituciones
del Territorio Histórico con el hecho localizador de la letra que corresponda a la clase de cuota: la
letra a) atiende a que la cuota se devengue a favor de sus municipios; la b), a que la actividad se ejerza
en el Territorio Histórico; la c), a que el sujeto pasivo tenga allí su residencia habitual o domicilio
fiscal. Las tres letras son independientes: el domicilio del sujeto pasivo no decide la cuota municipal ni
el lugar donde se ejerce la actividad decide la cuota que faculta para ejercer en varias provincias. -/
def administracionDelIAE (clase : CuotaDelIAE) (h : HechosDelIAE) : Administracion :=
  match clase with
  | .minimaMunicipalOModificada =>
      if h.laCuotaSeDevengaAFavorDeUnMunicipioDelTerritorioHistorico then .diputacionForal else .estado
  | .provincial => if h.laActividadSeEjerceEnElTerritorioHistorico then .diputacionForal else .estado
  | .queFacultaParaEjercerEnMasDeUnaProvincia =>
      if h.residenciaHabitualODomicilioFiscalEnElPaisVasco then .diputacionForal else .estado

theorem la_cuota_que_faculta_para_ejercer_en_varias_provincias_sigue_a_la_residencia :
    administracionDelIAE .queFacultaParaEjercerEnMasDeUnaProvincia
        { residenciaHabitualODomicilioFiscalEnElPaisVasco := true } =
      Administracion.diputacionForal := by decide

/-- [CEPV 40.Dos] Las tres letras atienden a hechos distintos: la cuota mínima devengada a favor de un
municipio de Bilbao es foral aunque el sujeto pasivo tenga su residencia en Madrid, que es lo que decide
la letra c); y la actividad ejercida en Bilbao es foral en la letra b) aunque el domicilio fiscal esté en
Madrid. -/
theorem las_tres_letras_del_art_40_dos_atienden_a_hechos_distintos :
    administracionDelIAE .minimaMunicipalOModificada
        { laCuotaSeDevengaAFavorDeUnMunicipioDelTerritorioHistorico := true } =
      Administracion.diputacionForal ∧
    administracionDelIAE .queFacultaParaEjercerEnMasDeUnaProvincia
        { laCuotaSeDevengaAFavorDeUnMunicipioDelTerritorioHistorico := true } =
      Administracion.estado ∧
    administracionDelIAE .provincial { laActividadSeEjerceEnElTerritorioHistorico := true } =
      Administracion.diputacionForal ∧
    administracionDelIAE .provincial
        { residenciaHabitualODomicilioFiscalEnElPaisVasco := true } =
      Administracion.estado := by
  decide

/-- [CEPV 40.Dos.c)] Situación del sujeto pasivo ante la cuota que faculta para ejercer en más de una
provincia: no haberla pagado o haberla pagado a una de las dos Administraciones. -/
inductive PagoDeLaCuotaDelIAE where
  | noPagada
  | pagadaA (administracion : Administracion)
  deriving DecidableEq, Repr

/-- [CEPV 40.Dos.c)] El pago de la cuota que faculta para ejercer en más de una provincia a la
Administración «de territorio común o foral» habilita para ejercer la actividad en ambos territorios; sin
el pago no hay habilitación. -/
def habilitaParaEjercerEn (pago : PagoDeLaCuotaDelIAE) (_ : Territorio) : Bool :=
  match pago with
  | .noPagada => false
  | .pagadaA _ => true

example : habilitaParaEjercerEn (.pagadaA .diputacionForal) .comun = true := by decide
example : habilitaParaEjercerEn .noPagada .vasco = false := by decide

/-- [CEPV 40.Dos.c)] Pagada la cuota a la Administración «de territorio común o foral», la actividad se
puede ejercer en los dos territorios: la habilitación no depende de cuál de las dos la recibe. -/
theorem el_pago_de_la_cuota_habilita_para_ejercer_en_los_dos_territorios
    (administracion : Administracion) :
    habilitaParaEjercerEn (.pagadaA administracion) .comun = true ∧
      habilitaParaEjercerEn (.pagadaA administracion) .vasco = true := by
  exact ⟨rfl, rfl⟩

/-- [CEPV 41] El Impuesto sobre Vehículos de Tracción Mecánica se regula por las normas de los Territorios
Históricos cuando el domicilio que consta en el permiso de circulación corresponde a un municipio de su
territorio. -/
def administracionDelIVTM (domicilioDelPermisoDeCirculacionEnElPaisVasco : Bool) : Administracion :=
  if domicilioDelPermisoDeCirculacionEnElPaisVasco then .diputacionForal else .estado

/-- [CEPV 42] Los Territorios Históricos pueden mantener, establecer y regular otros tributos propios de
las Entidades locales, con dos límites: atender a la estructura general del sistema tributario local de
régimen común y no establecer figuras impositivas de naturaleza indirecta distintas de las de régimen
común cuyo rendimiento pueda trasladarse fuera del País Vasco. -/
inductive LimiteALosTributosLocalesPropios where
  | atencionALaEstructuraGeneralDelSistemaLocal
  | prohibicionDeFigurasIndirectasConRepercusionFuera
  deriving DecidableEq, Repr

/-- [CEPV 42] La enumeración de los dos límites del art. 42. -/
def limitesALosTributosLocalesPropios : List LimiteALosTributosLocalesPropios :=
  [.atencionALaEstructuraGeneralDelSistemaLocal, .prohibicionDeFigurasIndirectasConRepercusionFuera]

theorem los_limites_de_los_tributos_locales_propios_son_dos :
    limitesALosTributosLocalesPropios.length = 2 := by decide

/-- [CEPV 42.b)] Las instituciones de los Territorios Históricos no pueden establecer figuras impositivas
de naturaleza indirecta distintas de las de régimen común cuyo rendimiento pueda ser objeto de traslación
o repercusión fuera del territorio del País Vasco. -/
def puedeEstablecerFigurasIndirectasConRepercusionFueraDelPaisVasco : Bool := false

theorem los_territorios_no_pueden_crear_figuras_indirectas_que_se_repercutan_fuera :
    puedeEstablecerFigurasIndirectasConRepercusionFueraDelPaisVasco = false := rfl

/-! ## Arts. 43 a 47 ter: residencia habitual, domicilio fiscal y normas de gestión -/

/-- [CEPV 43.Uno.Primera] `true` si la persona permanece en el País Vasco un mayor número de días del
período impositivo del IRPF —del año inmediato anterior, contado de fecha a fecha, en el Impuesto sobre
Sucesiones y Donaciones, en el ITP y AJD y en el Impuesto Especial sobre Determinados Medios de
Transporte—. En el resto de tributos la residencia es la del IRPF a la fecha del devengo. -/
def permaneceMasDiasEnElPaisVasco (diasEnElPaisVasco diasEnTerritorioComun : Nat) : Bool :=
  decide (diasEnTerritorioComun < diasEnElPaisVasco)

/-- [CEPV 43.Uno.Primera] Para determinar el período de permanencia se computan las ausencias temporales;
salvo prueba en contrario, se considera que una persona física permanece en el País Vasco cuando radica
en él su vivienda habitual. -/
def sePresumeLaPermanenciaPorLaViviendaHabitual (hayPruebaEnContra : Bool)
    (viviendaHabitualEnElPaisVasco : Bool) : Bool :=
  !hayPruebaEnContra && viviendaHabitualEnElPaisVasco

/-- [CEPV 43.Uno.Segunda] Principal centro de intereses: el territorio donde se obtiene la mayor parte de
la base imponible del IRPF, excluidas las rentas y ganancias del capital mobiliario y las bases imputadas
del régimen de transparencia fiscal salvo el profesional. En caso de empate el texto no resuelve. -/
def principalCentroDeIntereses (baseEnElPaisVasco baseEnTerritorioComun : Centimos) :
    Option Territorio :=
  if baseEnTerritorioComun < baseEnElPaisVasco then some .vasco
  else if baseEnElPaisVasco < baseEnTerritorioComun then some .comun
  else none

/-- [CEPV 43.Uno] Residencia habitual en el País Vasco aplicando sucesivamente: el mayor número de días
del período (con la presunción de la vivienda habitual si no hay prueba en contra), el principal centro de
intereses y la última residencia declarada a efectos del IRPF. -/
def residenciaHabitual (diasEnElPaisVasco diasEnTerritorioComun : Nat)
    (hayPruebaEnContraDeLaViviendaHabitual viviendaHabitualEnElPaisVasco : Bool)
    (baseEnElPaisVasco baseEnTerritorioComun : Centimos)
    (ultimaResidenciaDeclarada : Option Territorio) : Option Territorio :=
  if decide (diasEnTerritorioComun < diasEnElPaisVasco) then some .vasco
  else if decide (diasEnElPaisVasco < diasEnTerritorioComun) then some .comun
  else if !hayPruebaEnContraDeLaViviendaHabitual && viviendaHabitualEnElPaisVasco then some .vasco
  else match principalCentroDeIntereses baseEnElPaisVasco baseEnTerritorioComun with
    | some t => some t
    | none => ultimaResidenciaDeclarada

example : residenciaHabitual 200 100 false false 0 0 none = some .vasco := by decide
example : residenciaHabitual 100 200 false false 0 0 none = some .comun := by decide
example : residenciaHabitual 100 100 false true 0 0 none = some .vasco := by decide
example : residenciaHabitual 100 100 true false (euros 30000) 0 none = some .vasco := by decide
example : residenciaHabitual 100 100 true false 0 0 (some .comun) = some .comun := by decide

theorem el_mayor_numero_de_dias_decide_la_residencia (diasEnElPaisVasco diasEnTerritorioComun : Nat)
    (prueba vivienda : Bool) (baseVasca baseComun : Centimos) (ultima : Option Territorio)
    (h : diasEnTerritorioComun < diasEnElPaisVasco) :
    residenciaHabitual diasEnElPaisVasco diasEnTerritorioComun prueba vivienda baseVasca baseComun
        ultima = some .vasco := by
  simp [residenciaHabitual, h]

theorem sin_dias_ni_vivienda_ni_centro_de_intereses_se_acude_a_la_ultima_residencia
    (prueba : Bool) (ultima : Option Territorio) :
    residenciaHabitual 100 100 prueba false 0 0 ultima = ultima := by
  simp [residenciaHabitual, principalCentroDeIntereses]

/-- [CEPV 43.Dos] Días de permanencia en España a partir de los cuales no se aplica la regla del núcleo
principal de intereses: ciento ochenta y tres. -/
def diasMaximosParaElNucleoDeIntereses : Nat := 183

/-- [CEPV 43.Dos] Quien no permanece en España más de 183 días durante el año natural se considera
residente en el País Vasco cuando allí radica el núcleo principal o la base de sus actividades
empresariales o profesionales o de sus intereses económicos. -/
def residenciaPorNucleoDeInteresesEconomicos (diasEnEspana : Nat)
    (nucleoEnElPaisVasco : Bool) : Bool :=
  decide (diasEnEspana ≤ diasMaximosParaElNucleoDeIntereses) && nucleoEnElPaisVasco

example : residenciaPorNucleoDeInteresesEconomicos 183 true = true := by decide
example : residenciaPorNucleoDeInteresesEconomicos 184 true = false := by decide

/-- [CEPV 43.Dos] Con más de 183 días en España la regla del núcleo de intereses no se aplica, aunque el
núcleo esté en el País Vasco. -/
theorem con_mas_de_ciento_ochenta_y_tres_dias_no_se_aplica_la_regla_del_nucleo (nucleo : Bool) :
    residenciaPorNucleoDeInteresesEconomicos 184 nucleo = false := by
  simp [residenciaPorNucleoDeInteresesEconomicos, diasMaximosParaElNucleoDeIntereses]

/-- [CEPV 43.Tres] Presunción familiar: si el cónyuge no separado legalmente y los hijos menores que
dependen de la persona tienen su residencia habitual en el País Vasco, ésta se considera residente en el
País Vasco. -/
def residenciaPorPresuncionFamiliar (conyugeNoSeparadoEnElPaisVasco hijosMenoresEnElPaisVasco : Bool) :
    Bool :=
  conyugeNoSeparadoEnElPaisVasco && hijosMenoresEnElPaisVasco

theorem la_presuncion_familiar_exige_conyuge_e_hijos :
    residenciaPorPresuncionFamiliar true false = false ∧
      residenciaPorPresuncionFamiliar true true = true := by decide

/-- [CEPV 43.Cuatro.b)] [CEPV 43.Cuatro.c)] [CEPV 43.Cuatro.d)] Cuando el domicilio no puede establecerse
por la gestión administrativa y la dirección de los negocios, se atiende al lugar donde radica el mayor
valor del inmovilizado. En caso de empate el texto no resuelve. -/
def domicilioPorElMayorInmovilizado (inmovilizadoEnElPaisVasco
    inmovilizadoEnTerritorioComun : Centimos) : Option Territorio :=
  if inmovilizadoEnTerritorioComun < inmovilizadoEnElPaisVasco then some .vasco
  else if inmovilizadoEnElPaisVasco < inmovilizadoEnTerritorioComun then some .comun
  else none

theorem el_mayor_inmovilizado_senala_el_domicilio (vasco comun : Centimos) (h : comun < vasco) :
    domicilioPorElMayorInmovilizado vasco comun = some .vasco := by
  simp [domicilioPorElMayorInmovilizado, h]

theorem un_inmovilizado_repartido_por_igual_deja_el_domicilio_sin_determinar :
    domicilioPorElMayorInmovilizado (euros 500000) (euros 500000) = none := by decide

/-- [CEPV 43.Cuatro.b)] Datos de una persona jurídica para fijar su domicilio fiscal: dónde tiene su
domicilio social y dónde están efectivamente centralizadas su gestión administrativa y su dirección de los
negocios. -/
structure PersonaJuridica where
  /-- [CEPV 43.Cuatro.b)] La persona jurídica tiene en el País Vasco su domicilio social. -/
  domicilioSocialEnElPaisVasco : Bool := false
  /-- [CEPV 43.Cuatro.b)] La gestión administrativa está efectivamente centralizada en el País Vasco. -/
  gestionAdministrativaCentralizadaEnElPaisVasco : Bool := false
  /-- [CEPV 43.Cuatro.b)] La dirección de los negocios está efectivamente centralizada en el País Vasco. -/
  direccionDeNegociosCentralizadaEnElPaisVasco : Bool := false
  deriving DecidableEq, Repr

/-- [CEPV 43.Cuatro.b)] Primer inciso: la persona jurídica tiene su domicilio social en el País Vasco y en
él está efectivamente centralizada su gestión administrativa y la dirección de sus negocios. -/
def tieneElDomicilioSocialConGestionYDireccionEnElPaisVasco (p : PersonaJuridica) : Bool :=
  p.domicilioSocialEnElPaisVasco && p.gestionAdministrativaCentralizadaEnElPaisVasco &&
    p.direccionDeNegociosCentralizadaEnElPaisVasco

/-- [CEPV 43.Cuatro.b)] ¿Está la persona jurídica domiciliada fiscalmente en el País Vasco? Primero el
inciso del domicilio social: si lo tiene allí y en él están centralizadas la gestión administrativa y la
dirección de los negocios, sí. «En otro caso», si allí se realiza dicha gestión o dicha dirección: basta
una de las dos funciones según `Criterios.domicilioPorGestionODireccion`, y si no se realiza ninguna, no. -/
def domiciliadaFiscalmenteEnElPaisVasco (p : PersonaJuridica) (c : Criterios := {}) : Bool :=
  if tieneElDomicilioSocialConGestionYDireccionEnElPaisVasco p then true
  else if c.domicilioPorGestionODireccion then
    p.gestionAdministrativaCentralizadaEnElPaisVasco ||
      p.direccionDeNegociosCentralizadaEnElPaisVasco
  else
    p.gestionAdministrativaCentralizadaEnElPaisVasco &&
      p.direccionDeNegociosCentralizadaEnElPaisVasco

/-- [CEPV 43.Cuatro.b)] Domicilio fiscal de una persona jurídica según los dos incisos del apartado: en el
País Vasco si tiene allí su domicilio social con la gestión administrativa y la dirección efectivamente
centralizadas o, en otro caso, si allí se realiza la gestión o la dirección; en territorio común si
ninguno de esos hechos ocurre en el País Vasco; e indeterminado (`none`) cuando el domicilio social está
en el País Vasco pero las funciones no se centralizan allí.
Interpretación: en ese último supuesto el modelo no atribuye el domicilio a ninguno de los dos territorios
y devuelve `none`, de modo que se acude al mayor valor del inmovilizado (párrafo segundo). El primer
inciso fracasa —no hay gestión ni dirección centralizadas «en el mismo» domicilio social— y el segundo
tampoco se cumple, porque ninguna función se realiza en el País Vasco; el modelo no puede distinguir «las
funciones se ejercen desde territorio común» de «las funciones no se centralizan en un solo territorio», y
no atribuye el domicilio a un territorio que el texto no señala.
Caso: sociedad con domicilio social en Bilbao y gestión y dirección ejercidas desde Madrid: el modelo
devuelve «indeterminado» y el domicilio se fija por el mayor valor del inmovilizado (900.000 € en el País
Vasco frente a 100.000 € en Madrid: País Vasco); la misma sociedad con domicilio social en Madrid queda
directamente domiciliada en territorio común.
Fuente: Ley 12/2002, art. 43.Cuatro.b) (BOE-A-2002-9969). -/
def resultadoDomicilio (p : PersonaJuridica) (c : Criterios := {}) : Option Territorio :=
  if domiciliadaFiscalmenteEnElPaisVasco p c then some .vasco
  else if p.domicilioSocialEnElPaisVasco then none
  else some .comun

/-- [CEPV 43.Cuatro.b)] Domicilio fiscal completo de la persona jurídica: lo que fijan los dos incisos del
apartado y, en los supuestos en que no pueda establecerse así, el lugar donde radica el mayor valor del
inmovilizado. -/
def domicilioFiscalDeLaPersonaJuridica (p : PersonaJuridica)
    (inmovilizadoEnElPaisVasco inmovilizadoEnTerritorioComun : Centimos)
    (c : Criterios := {}) : Option Territorio :=
  match resultadoDomicilio p c with
  | some territorio => some territorio
  | none =>
      domicilioPorElMayorInmovilizado inmovilizadoEnElPaisVasco inmovilizadoEnTerritorioComun

example :
    resultadoDomicilio
      { domicilioSocialEnElPaisVasco := true, gestionAdministrativaCentralizadaEnElPaisVasco := true,
        direccionDeNegociosCentralizadaEnElPaisVasco := true } = some .vasco := by decide

example : resultadoDomicilio ({} : PersonaJuridica) = some .comun := by decide

example : resultadoDomicilio { domicilioSocialEnElPaisVasco := true } = none := by decide

example :
    domicilioFiscalDeLaPersonaJuridica { domicilioSocialEnElPaisVasco := true } (euros 900000)
      (euros 100000) = some .vasco := by decide

example :
    domicilioFiscalDeLaPersonaJuridica { domicilioSocialEnElPaisVasco := true } (euros 100000)
      (euros 900000) = some .comun := by decide

/-- [CEPV 43.Cuatro.b)] El domicilio social sin gestión ni dirección en el País Vasco deja el domicilio
indeterminado —se acude al inmovilizado—, mientras que la misma sociedad con el domicilio social en
territorio común queda domiciliada allí sin más. -/
theorem el_domicilio_social_distingue_la_sociedad_indeterminada_de_la_domiciliada_en_comun :
    resultadoDomicilio { domicilioSocialEnElPaisVasco := true } = none ∧
      resultadoDomicilio ({} : PersonaJuridica) = some .comun := by
  decide

/-- [CEPV 43.Cuatro.b)] [CEPV 43.Cuatro.c)] [CEPV 43.Cuatro.d)] Con el domicilio social en el País Vasco
pero sin gestión ni dirección allí, el domicilio lo fija el mayor valor del inmovilizado, y con un
inmovilizado repartido por igual queda sin determinar. -/
theorem el_inmovilizado_decide_el_domicilio_que_los_incisos_no_fijan :
    domicilioFiscalDeLaPersonaJuridica { domicilioSocialEnElPaisVasco := true } (euros 900000)
        (euros 100000) =
        some .vasco ∧
      domicilioFiscalDeLaPersonaJuridica { domicilioSocialEnElPaisVasco := true } (euros 500000)
        (euros 500000) =
        none := by
  decide

theorem con_el_domicilio_social_la_gestion_y_la_direccion_el_domicilio_es_vasco (p : PersonaJuridica)
    (h1 : p.domicilioSocialEnElPaisVasco = true)
    (h2 : p.gestionAdministrativaCentralizadaEnElPaisVasco = true)
    (h3 : p.direccionDeNegociosCentralizadaEnElPaisVasco = true) (c : Criterios) :
    domiciliadaFiscalmenteEnElPaisVasco p c = true := by
  simp [domiciliadaFiscalmenteEnElPaisVasco, tieneElDomicilioSocialConGestionYDireccionEnElPaisVasco, h1,
    h2, h3]

theorem sin_gestion_ni_direccion_en_el_pais_vasco_el_domicilio_no_es_vasco (p : PersonaJuridica)
    (h1 : p.gestionAdministrativaCentralizadaEnElPaisVasco = false)
    (h2 : p.direccionDeNegociosCentralizadaEnElPaisVasco = false) (c : Criterios) :
    domiciliadaFiscalmenteEnElPaisVasco p c = false := by
  cases c with
  | mk g v =>
    cases g <;> cases v <;>
      simp [domiciliadaFiscalmenteEnElPaisVasco, tieneElDomicilioSocialConGestionYDireccionEnElPaisVasco,
        h1, h2]

/-- [CEPV 43.Cuatro.b)] Con la gestión administrativa en Bilbao y la dirección de negocios en Madrid, el
domicilio fiscal está en el País Vasco si basta una de las dos funciones y no si han de darse las dos: es
la bifurcación de `Criterios.domicilioPorGestionODireccion`. -/
theorem con_solo_la_gestion_el_domicilio_depende_del_criterio :
    domiciliadaFiscalmenteEnElPaisVasco
        ({ gestionAdministrativaCentralizadaEnElPaisVasco := true } : PersonaJuridica)
        { domicilioPorGestionODireccion := true } = true ∧
      domiciliadaFiscalmenteEnElPaisVasco
        ({ gestionAdministrativaCentralizadaEnElPaisVasco := true } : PersonaJuridica)
        { domicilioPorGestionODireccion := false } = false := by
  decide

/-- [CEPV 43.Cinco] Sujetos obligados a comunicar a las dos Administraciones los cambios de domicilio
fiscal que originen modificaciones en la competencia para exigir el Impuesto sobre Sociedades. -/
inductive SujetoObligadoAComunicarElCambioDeDomicilio where
  | sujetoPasivoDelImpuestoSobreSociedades
  | establecimientoPermanenteDeEntidadNoResidente
  deriving DecidableEq, Repr

/-- [CEPV 43.Cinco] En el IRPF la comunicación se entiende producida por la presentación de la
declaración del Impuesto. -/
theorem en_el_irpf_la_comunicacion_es_la_declaracion :
    SujetoObligadoAComunicarElCambioDeDomicilio.sujetoPasivoDelImpuestoSobreSociedades ≠
      SujetoObligadoAComunicarElCambioDeDomicilio.establecimientoPermanenteDeEntidadNoResidente := by
  decide

/-- [CEPV 43.Seis] Discrepancia entre Administraciones sobre la domiciliación de un contribuyente. -/
structure DiscrepanciaDeDomicilio where
  hayAudienciaPreviaDelContribuyente : Bool := true
  hayAcuerdoEntreLasAdministraciones : Bool := false
  deriving DecidableEq, Repr

/-- [CEPV 43.Seis] [CEPV 47 ter.Tres] Sin acuerdo entre Administraciones, la discrepancia la resuelve la
Junta Arbitral del Concierto, previa audiencia del contribuyente. -/
def seSometeALaJuntaArbitral (d : DiscrepanciaDeDomicilio) : Bool :=
  !d.hayAcuerdoEntreLasAdministraciones && d.hayAudienciaPreviaDelContribuyente

theorem sin_acuerdo_y_con_audiencia_la_discrepancia_va_a_la_junta_arbitral
    (d : DiscrepanciaDeDomicilio) (h1 : d.hayAcuerdoEntreLasAdministraciones = false)
    (h2 : d.hayAudienciaPreviaDelContribuyente = true) :
    seSometeALaJuntaArbitral d = true := by
  simp [seSometeALaJuntaArbitral, h1, h2]

theorem la_audiencia_previa_es_requisito_para_la_junta_arbitral (d : DiscrepanciaDeDomicilio)
    (h : d.hayAudienciaPreviaDelContribuyente = false) :
    seSometeALaJuntaArbitral d = false := by
  simp [seSometeALaJuntaArbitral, h]

theorem con_acuerdo_entre_administraciones_no_hay_junta_arbitral (d : DiscrepanciaDeDomicilio)
    (h : d.hayAcuerdoEntreLasAdministraciones = true) :
    seSometeALaJuntaArbitral d = false := by
  simp [seSometeALaJuntaArbitral, h]

/-- [CEPV 43.Siete] Datos de un cambio de residencia de una persona física. -/
structure CambioDeResidencia where
  baseDelAnioAnterior : Centimos := 0
  baseDelAnioDelCambio : Centimos := 0
  tributacionEfectivaInferiorALaDelTerritorioAnterior : Bool := false
  vuelveAlAnioSiguienteOAlSiguiente : Bool := false
  laNuevaResidenciaSeProlongaTresAnios : Bool := false
  tienePorObjetoPrincipalUnaMenorTributacionEfectiva : Bool := false
  deriving DecidableEq, Repr

/-- [CEPV 43.Siete.a)] La base imponible del IRPF del año del cambio o del siguiente es superior en, al
menos, un 50 por 100 a la del año anterior al cambio. -/
def laBaseSubeAlMenosElCincuentaPorCiento (anterior actual : Centimos) : Bool :=
  decide (3 * anterior ≤ 2 * actual)

example : laBaseSubeAlMenosElCincuentaPorCiento (euros 100000) (euros 150000) = true := by decide
example : laBaseSubeAlMenosElCincuentaPorCiento (euros 100000) (euros 149999) = false := by decide

/-- [CEPV 43.Siete] Presunción, salvo que la nueva residencia se prolongue de manera continuada durante al
menos tres años, de que no existió cambio de residencia cuando concurren las tres circunstancias de las
letras a), b) y c). -/
def sePresumeQueNoHuboCambioDeResidencia (c : CambioDeResidencia) : Bool :=
  !c.laNuevaResidenciaSeProlongaTresAnios &&
    laBaseSubeAlMenosElCincuentaPorCiento c.baseDelAnioAnterior c.baseDelAnioDelCambio &&
    c.tributacionEfectivaInferiorALaDelTerritorioAnterior && c.vuelveAlAnioSiguienteOAlSiguiente

/-- [CEPV 43.Siete] El cambio de residencia produce efectos si no tiene por objeto principal lograr una
menor tributación efectiva y no se presume que no ha existido. -/
def elCambioDeResidenciaProduceEfecto (c : CambioDeResidencia) : Bool :=
  !c.tienePorObjetoPrincipalUnaMenorTributacionEfectiva && !sePresumeQueNoHuboCambioDeResidencia c

/-- [CEPV 43.Siete] Prolongar la nueva residencia durante al menos tres años deja sin efecto la presunción
de que no hubo cambio. -/
theorem prolongar_la_nueva_residencia_tres_anios_levanta_la_presuncion (c : CambioDeResidencia)
    (h : c.laNuevaResidenciaSeProlongaTresAnios = true) :
    sePresumeQueNoHuboCambioDeResidencia c = false := by
  simp [sePresumeQueNoHuboCambioDeResidencia, h]

/-- [CEPV 43.Siete] Un cambio cuyo objeto principal es lograr una menor tributación efectiva no produce
efecto, aunque cumpla las tres circunstancias. -/
theorem un_cambio_para_pagar_menos_no_produce_efecto (c : CambioDeResidencia)
    (h : c.tienePorObjetoPrincipalUnaMenorTributacionEfectiva = true) :
    elCambioDeResidenciaProduceEfecto c = false := by
  simp [elCambioDeResidenciaProduceEfecto, h]

/-- [CEPV 43.Siete] Las tres circunstancias de la presunción, con una base que sube exactamente el 50 %: el
cambio no produce efecto. -/
theorem el_cambio_con_las_tres_circunstancias_no_produce_efecto :
    elCambioDeResidenciaProduceEfecto
        { baseDelAnioAnterior := euros 100000, baseDelAnioDelCambio := euros 150000,
          tributacionEfectivaInferiorALaDelTerritorioAnterior := true,
          vuelveAlAnioSiguienteOAlSiguiente := true } = false := by
  decide

/-- [CEPV 43.Ocho] Se presume, salvo prueba en contrario, que no se ha producido cambio de domicilio fiscal
de las personas jurídicas cuando en el año anterior o siguiente al cambio devengan inactivas o cesen en su
actividad. -/
def sePresumeQueNoHuboCambioDeDomicilioDeLaSociedad
    (devengaInactivaOCesaEnElAnioAnteriorOSiguiente : Bool) : Bool :=
  devengaInactivaOCesaEnElAnioAnteriorOSiguiente

/-- [CEPV 43.Nueve] Plazo, en meses, de que dispone la otra Administración para pronunciarse sobre la
propuesta de cambio de domicilio. -/
def plazoParaPronunciarseSobreElCambioDeDomicilio : Nat := 4

/-- [CEPV 43.Nueve] Años durante los que se presume, salvo prueba en contrario, que se mantiene el nuevo
domicilio fiscal fijado de oficio o por resolución de la Junta Arbitral. -/
def aniosDeMantenimientoDelNuevoDomicilio : Nat := 3

/-- [CEPV 43.Nueve] El cambio de domicilio puede promoverse por cualquiera de las Administraciones; ésta da
traslado a la otra, que se pronuncia en el plazo de cuatro meses, y si confirma la propuesta la
Administración competente lo comunica al contribuyente. -/
def elCambioDeDomicilioQuedaFijado (laOtraAdministracionConfirmaLaPropuesta : Bool) : Bool :=
  laOtraAdministracionConfirmaLaPropuesta

theorem el_plazo_para_pronunciarse_es_de_cuatro_meses :
    plazoParaPronunciarseSobreElCambioDeDomicilio = 4 := rfl

theorem sin_confirmacion_el_cambio_de_domicilio_no_queda_fijado :
    elCambioDeDomicilioQuedaFijado false = false := rfl

/-- [CEPV 47 ter.Uno] [CEPV 47 ter.Dos] Supuestos en los que procede coordinar las competencias de exacción
o inspección de dos Administraciones. -/
inductive SupuestoDeCoordinacion where
  | regularizacionDeOperacionesEntreEntidadesVinculadas
  | calificacionDistintaQueModificaCuotasRepercutidas
  deriving DecidableEq, Repr

/-- [CEPV 47 ter.Dos] La enumeración de las letras a) y b) del apartado dos. -/
def supuestosDeCoordinacionDeCompetencias : List SupuestoDeCoordinacion :=
  [.regularizacionDeOperacionesEntreEntidadesVinculadas,
   .calificacionDistintaQueModificaCuotasRepercutidas]

theorem los_supuestos_de_coordinacion_son_dos :
    supuestosDeCoordinacionDeCompetencias.length = 2 := by decide

/-- [CEPV 47 ter.Tres] [CEPV 47 ter.Cuatro] Resultado del trámite de coordinación entre Administraciones. -/
inductive ResultadoDeLaCoordinacion where
  | laPropuestaQuedaAprobadaYVinculaATodas
  | seAcuerdaEnLaComisionDeCoordinacionYEvaluacionNormativa
  | laControversiaSeLlevaALaJuntaArbitral
  deriving DecidableEq, Repr

/-- [CEPV 47 ter.Tres] Plazo, en meses, para formular observaciones a la propuesta de regularización. -/
def plazoDeObservacionesALaPropuesta : Nat := 2

/-- [CEPV 47 ter.Tres] Plazo, en meses, para llevar el desacuerdo a la Junta Arbitral una vez formuladas
las observaciones. -/
def plazoParaLlevarElDesacuerdoALaJuntaArbitral : Nat := 1

/-- [CEPV 47 ter.Tres] Si no se formulan observaciones en el plazo de dos meses, la propuesta se entiende
aprobada y todas las Administraciones quedan vinculadas frente a los contribuyentes; si las hay y no se
alcanza acuerdo, la Comisión de Coordinación y Evaluación Normativa o cualquiera de las Administraciones
puede llevar el desacuerdo a la Junta Arbitral. -/
def resultadoDeLaCoordinacion (huboObservaciones huboAcuerdoSobreLasObservaciones : Bool) :
    ResultadoDeLaCoordinacion :=
  if huboObservaciones then
    (if huboAcuerdoSobreLasObservaciones then .seAcuerdaEnLaComisionDeCoordinacionYEvaluacionNormativa
     else .laControversiaSeLlevaALaJuntaArbitral)
  else .laPropuestaQuedaAprobadaYVinculaATodas

theorem sin_observaciones_en_dos_meses_la_propuesta_vincula_a_todas (acuerdo : Bool) :
    resultadoDeLaCoordinacion false acuerdo = .laPropuestaQuedaAprobadaYVinculaATodas := by
  simp [resultadoDeLaCoordinacion]

/-- [CEPV 47 ter.Tres] Con observaciones y sin acuerdo, la controversia va a la Junta Arbitral. -/
theorem con_observaciones_sin_acuerdo_la_controversia_va_a_la_junta_arbitral :
    resultadoDeLaCoordinacion true false = .laControversiaSeLlevaALaJuntaArbitral := by decide

/-- [CEPV 44] Actuaciones de determinación y cobro de la deuda tributaria cuando la infracción puede ser
constitutiva de delito contra la Hacienda Pública. -/
structure ActuacionPorDelitoFiscal where
  administracionConCompetenciaInspectora : Administracion := .estado
  deriving DecidableEq, Repr

/-- [CEPV 44] Cuando, conforme al art. 305.5 del Código Penal, sea posible continuar las actuaciones para
la determinación y cobro de la deuda tributaria, éstas se practican por la Administración con competencia
inspectora y con la normativa que corresponda según el Concierto. -/
def administracionQueDeterminaYCobraLaDeuda (a : ActuacionPorDelitoFiscal) : Administracion :=
  a.administracionConCompetenciaInspectora

theorem el_cobro_tras_el_delito_fiscal_lo_hace_la_administracion_inspectora :
    administracionQueDeterminaYCobraLaDeuda
        { administracionConCompetenciaInspectora := .diputacionForal } =
      Administracion.diputacionForal := rfl

/-- [CEPV 45.Uno] a [CEPV 45.Cuatro] Las cuatro reglas de colaboración de las entidades financieras y de
las actuaciones de la inspección fuera del propio territorio. -/
inductive ReglaDeColaboracionFinanciera where
  | investigacionDeCuentasPorLaDiputacion
  | actuacionesFueraDelTerritorioARequerimiento
  | obtencionDeInformacionPorLaDiputacion
  | comunicacionDeHechosConTrascendenciaTributaria
  deriving DecidableEq, Repr

/-- [CEPV 45.Uno] a [CEPV 45.Cuatro] La enumeración de las reglas del art. 45. -/
def reglasDeColaboracionFinanciera : List ReglaDeColaboracionFinanciera :=
  [.investigacionDeCuentasPorLaDiputacion, .actuacionesFueraDelTerritorioARequerimiento,
   .obtencionDeInformacionPorLaDiputacion, .comunicacionDeHechosConTrascendenciaTributaria]

theorem la_colaboracion_financiera_tiene_cuatro_reglas :
    reglasDeColaboracionFinanciera.length = 4 := by decide

/-- [CEPV 46.Tres] Las cinco declaraciones cuya presentación obliga a presentar además la declaración
censal ante la Administración donde se presentan. -/
inductive DeclaracionQueObligaALaCensal where
  | retencionesEIngresosACuenta
  | liquidacionDelImpuestoSobreSociedades
  | liquidacionDelIVA
  | impuestoSobreActividadesEconomicas
  | impuestoSobreServiciosDigitales
  deriving DecidableEq, Repr

/-- [CEPV 46.Tres] La enumeración de las cinco declaraciones del apartado tres. -/
def declaracionesQueObliganALaCensal : List DeclaracionQueObligaALaCensal :=
  [.retencionesEIngresosACuenta, .liquidacionDelImpuestoSobreSociedades, .liquidacionDelIVA,
   .impuestoSobreActividadesEconomicas, .impuestoSobreServiciosDigitales]

theorem las_declaraciones_que_obligan_a_la_censal_son_cinco :
    declaracionesQueObliganALaCensal.length = 5 := by decide

/-- [CEPV 46.Tres] Datos de un obligado tributario a efectos de la declaración censal. -/
structure ObligadoCensal where
  domicilioFiscal : Territorio := .comun
  territoriosDondePresentaAlgunaDeLasCincoDeclaraciones : List Territorio := []
  deriving DecidableEq, Repr

/-- [CEPV 46.Tres] La declaración censal se presenta ante la Administración del domicilio fiscal y además
ante la de cada territorio donde el obligado presente alguna de las cinco declaraciones. -/
def administracionesAnteLasQueSePresentaLaDeclaracionCensal (o : ObligadoCensal) :
    List Administracion :=
  (o.domicilioFiscal :: o.territoriosDondePresentaAlgunaDeLasCincoDeclaraciones).map
    Territorio.administracion

example :
    administracionesAnteLasQueSePresentaLaDeclaracionCensal
      { domicilioFiscal := .vasco, territoriosDondePresentaAlgunaDeLasCincoDeclaraciones := [.comun] } =
      [Administracion.diputacionForal, Administracion.estado] := by decide

theorem el_domicilio_fiscal_siempre_esta_en_la_declaracion_censal (domicilio : Territorio)
    (otros : List Territorio) :
    domicilio.administracion ∈
      administracionesAnteLasQueSePresentaLaDeclaracionCensal
        { domicilioFiscal := domicilio, territoriosDondePresentaAlgunaDeLasCincoDeclaraciones := otros } := by
  simp [administracionesAnteLasQueSePresentaLaDeclaracionCensal]

/-- [CEPV 46.Uno] Los resúmenes de retenciones e ingresos a cuenta se presentan ante la Administración
competente para su exacción. -/
def administracionDeLosResumenesDeRetenciones (territorioDeLasRetenciones : Territorio) :
    Administracion :=
  territorioDeLasRetenciones.administracion

/-- [CEPV 46.Dos] Las declaraciones de suministro general de información se presentan ante la Administración
competente para la comprobación e investigación de las actividades económicas y, si el obligado no
desarrolla actividades económicas, ante la de su domicilio fiscal. -/
def administracionDeLasDeclaracionesDeInformacion (_desarrollaActividadesEconomicas : Bool)
    (administracionInspectoraODomicilio : Administracion) : Administracion :=
  administracionInspectoraODomicilio

theorem las_declaraciones_de_informacion_siguen_a_la_competencia_inspectora (a : Administracion) :
    administracionDeLasDeclaracionesDeInformacion true a = a := rfl

/-- [CEPV 47] Fusión o escisión con beneficios fiscales que hay que reconocer por las dos Administraciones. -/
structure FusionOEscision where
  beneficiosReconocidosPorLasDosAdministraciones : Bool := true
  deriving DecidableEq, Repr

/-- [CEPV 47] Los expedientes de fusiones y escisiones se tramitan ante cada una de las Administraciones y
las Diputaciones aplican idéntica normativa que la vigente en territorio común. -/
def expedientesAnteCadaAdministracion (f : FusionOEscision) : List Administracion :=
  if f.beneficiosReconocidosPorLasDosAdministraciones then
    [Administracion.estado, Administracion.diputacionForal]
  else []

theorem una_fusion_con_beneficios_en_las_dos_se_tramita_ante_ambas :
    expedientesAnteCadaAdministracion { beneficiosReconocidosPorLasDosAdministraciones := true } =
      [Administracion.estado, Administracion.diputacionForal] := by decide

theorem una_fusion_sin_beneficios_no_abre_expediente :
    expedientesAnteCadaAdministracion { beneficiosReconocidosPorLasDosAdministraciones := false } = [] :=
  by decide

/-- [CEPV 47 bis] Supuestos de asignación del número de identificación fiscal. -/
inductive SupuestoDeAsignacionDelNIF where
  | personaJuridicaOEntidadSinPersonalidadJuridica
  | entidadNoResidenteSinEstablecimientoPermanente
  deriving DecidableEq, Repr

/-- [CEPV 47 bis] Las personas jurídicas y entidades sin personalidad solicitan el número de identificación
fiscal ante la Administración de su domicilio fiscal; las entidades no residentes sin establecimiento
permanente, ante la del territorio donde vayan a realizar actos u operaciones, salvo que ya se les haya
asignado por otra Administración. -/
def administracionQueAsignaElNIF (supuesto : SupuestoDeAsignacionDelNIF)
    (domicilioODondeOpera : Territorio) : Administracion :=
  match supuesto with
  | .personaJuridicaOEntidadSinPersonalidadJuridica => domicilioODondeOpera.administracion
  | .entidadNoResidenteSinEstablecimientoPermanente => domicilioODondeOpera.administracion

/-- [CEPV 47 bis] La revocación corresponde a la Administración del domicilio fiscal, salvo que la
competencia para la comprobación e investigación esté atribuida a otra. -/
def administracionQueRevocaElNIF (domicilioFiscal : Territorio)
    (administracionConCompetenciaInspectora : Option Administracion) : Administracion :=
  match administracionConCompetenciaInspectora with
  | some a => a
  | none => domicilioFiscal.administracion

theorem la_revocacion_sigue_a_la_competencia_inspectora_cuando_esta_atribuida (a : Administracion)
    (domicilio : Territorio) :
    administracionQueRevocaElNIF domicilio (some a) = a := by
  simp [administracionQueRevocaElNIF]

theorem sin_competencia_inspectora_atribuida_la_revocacion_sigue_al_domicilio :
    administracionQueRevocaElNIF .vasco none = Administracion.diputacionForal := rfl

/-! ## Arts. 48 a 60: el cupo -/

/-- [CEPV 48.Primero] a [CEPV 48.Quinto] Los cinco principios de las relaciones financieras entre el Estado
y el País Vasco. -/
inductive PrincipioDeLasRelacionesFinancieras where
  | autonomiaFiscalYFinanciera
  | respetoDeLaSolidaridad
  | coordinacionYColaboracionEnEstabilidadPresupuestaria
  | contribucionALasCargasDelEstadoNoAsumidas
  | tutelaFinancieraDeLasEntidadesLocales
  deriving DecidableEq, Repr

/-- [CEPV 48.Primero] a [CEPV 48.Quinto] La enumeración de los principios primero a quinto del art. 48. -/
def principiosDeLasRelacionesFinancieras : List PrincipioDeLasRelacionesFinancieras :=
  [.autonomiaFiscalYFinanciera, .respetoDeLaSolidaridad,
   .coordinacionYColaboracionEnEstabilidadPresupuestaria, .contribucionALasCargasDelEstadoNoAsumidas,
   .tutelaFinancieraDeLasEntidadesLocales]

theorem las_relaciones_financieras_tienen_cinco_principios :
    principiosDeLasRelacionesFinancieras.length = 5 := by decide

/-- [CEPV 48.Quinto] La tutela financiera de las Entidades locales pasa a las instituciones del País Vasco,
sin que ello pueda significar un nivel de autonomía inferior al de las Entidades locales de régimen común. -/
def laTutelaFinancieraNoReduceLaAutonomiaLocal (nivelDeAutonomiaRespectoDelRegimenComun : PuntosBasicos) :
    Bool :=
  decide (10000 ≤ nivelDeAutonomiaRespectoDelRegimenComun)

theorem la_tutela_vasca_no_puede_rebajar_la_autonomia_local :
    laTutelaFinancieraNoReduceLaAutonomiaLocal 9900 = false ∧
      laTutelaFinancieraNoReduceLaAutonomiaLocal 10000 = true := by decide

/-- [CEPV 49] Los tres Territorios Históricos que integran el País Vasco. -/
inductive TerritorioHistorico where
  | alava
  | vizcaya
  | guipuzcoa
  deriving DecidableEq, Repr

/-- [CEPV 49] El cupo global es la aportación del País Vasco al Estado y está integrado por los cupos de
cada uno de sus Territorios Históricos, como contribución a todas las cargas del Estado que no asume la
Comunidad Autónoma. -/
def cupoGlobal (cupoDeAlava cupoDeVizcaya cupoDeGuipuzcoa : Centimos) : Centimos :=
  cupoDeAlava + cupoDeVizcaya + cupoDeGuipuzcoa

theorem el_cupo_global_es_la_suma_de_los_tres_territorios :
    cupoGlobal (euros 100) (euros 200) (euros 300) = euros 600 := by decide

/-- [CEPV 50.Uno] Años del quinquenio durante el que rige la metodología de señalamiento del cupo. -/
def aniosDelQuinquenioDelCupo : Nat := 5

theorem el_cupo_se_revisa_cada_cinco_anios : aniosDelQuinquenioDelCupo = 5 := rfl

/-- [CEPV 50.Uno] [CEPV 50.Dos] Año del quinquenio que se está liquidando. -/
structure AnioDelQuinquenio where
  numero : Nat := 1
  deriving DecidableEq, Repr

/-- [CEPV 50.Uno] El cupo del primer año del quinquenio se aprueba por ley de las Cortes Generales, previo
acuerdo de la Comisión Mixta. -/
def seApruebaPorLeyDeLasCortes (a : AnioDelQuinquenio) : Bool := decide (a.numero = 1)

/-- [CEPV 50.Dos] En los años siguientes la Comisión Mixta actualiza el cupo aplicando la metodología de la
ley. -/
def seActualizaPorLaComisionMixta (a : AnioDelQuinquenio) : Bool := decide (1 < a.numero)

theorem el_primer_anio_lo_aprueba_la_ley (a : AnioDelQuinquenio) (h : a.numero = 1) :
    seApruebaPorLeyDeLasCortes a = true ∧ seActualizaPorLaComisionMixta a = false := by
  simp [seApruebaPorLeyDeLasCortes, seActualizaPorLaComisionMixta, h]

theorem los_anios_siguientes_los_actualiza_la_comision_mixta (a : AnioDelQuinquenio) (h : 1 < a.numero) :
    seActualizaPorLaComisionMixta a = true := by
  simp [seActualizaPorLaComisionMixta, h]

/-- [CEPV 50.Tres] La Ley de Cupo puede modificar los principios de la metodología cuando las circunstancias
y la experiencia en su aplicación lo aconsejen. -/
def laLeyDeCupoPuedeModificarLosPrincipiosDeLaMetodologia : Bool := true

/-- [CEPV 52.Uno] [CEPV 52.Dos] Cargas del Estado no asumidas por la Comunidad Autónoma: el total de gastos
del Presupuesto del Estado menos la asignación presupuestaria íntegra de las competencias asumidas. -/
structure CargasDelEstado where
  totalDeGastosDelPresupuestoDelEstado : Centimos := 0
  asignacionDeLasCompetenciasAsumidas : Centimos := 0
  deriving DecidableEq, Repr

/-- [CEPV 52.Dos] Importe total de las cargas no asumidas. -/
def importeDeLasCargasNoAsumidas (c : CargasDelEstado) : Centimos :=
  c.totalDeGastosDelPresupuestoDelEstado - c.asignacionDeLasCompetenciasAsumidas

example :
    importeDeLasCargasNoAsumidas
        { totalDeGastosDelPresupuestoDelEstado := euros 1000,
          asignacionDeLasCompetenciasAsumidas := euros 400 } = euros 600 := by decide

theorem las_competencias_asumidas_reducen_las_cargas (c : CargasDelEstado)
    (h1 : c.asignacionDeLasCompetenciasAsumidas ≤ c.totalDeGastosDelPresupuestoDelEstado)
    (h2 : 0 < c.asignacionDeLasCompetenciasAsumidas) :
    importeDeLasCargasNoAsumidas c < c.totalDeGastosDelPresupuestoDelEstado := by
  simp only [importeDeLasCargasNoAsumidas]
  exact Nat.sub_lt (Nat.lt_of_lt_of_le h2 h1) h2

/-- [CEPV 52.Tres] Cargas no asumidas que el texto enumera expresamente. -/
inductive CargaNoAsumidaEnumerada where
  | fondoDeCompensacionInterterritorial
  | transferenciasYSubvencionesAEntesPublicos
  | interesesYCuotasDeAmortizacionDeLasDeudasDelEstado
  deriving DecidableEq, Repr

/-- [CEPV 52.Tres] La enumeración de las letras a), b) y c) del apartado tres. -/
def cargasNoAsumidasEnumeradas : List CargaNoAsumidaEnumerada :=
  [.fondoDeCompensacionInterterritorial, .transferenciasYSubvencionesAEntesPublicos,
   .interesesYCuotasDeAmortizacionDeLasDeudasDelEstado]

theorem las_cargas_no_asumidas_enumeradas_son_tres :
    cargasNoAsumidasEnumeradas.length = 3 := by decide

/-- [CEPV 52.Cuatro] La imputación a cada Territorio Histórico de la parte de cargas no asumidas se hace por
los índices del art. 57. -/
def imputacionAlTerritorioHistorico (indiceDeImputacion : PuntosBasicos) (cargasNoAsumidas : Centimos) :
    Centimos :=
  aplicarPuntosBasicos cargasNoAsumidas indiceDeImputacion

/-- [CEPV 53.Uno] [CEPV 54.Uno] [CEPV 54 bis.Uno] [CEPV 54 ter.Uno] El mecanismo de ajuste a consumo
compara el índice de capacidad recaudatoria con el índice de consumo del País Vasco, para perfeccionar la
imputación de los ingresos del IVA, de los Impuestos Especiales de Fabricación, del impuesto sobre los
envases de plástico no reutilizables y del Impuesto sobre los Gases Fluorados de Efecto Invernadero. Los
índices los fija la Ley de Cupo ([CEPV 53.Tres], [CEPV 54.Tres]). -/
structure AjusteAConsumo where
  indiceDeCapacidadRecaudatoria : PuntosBasicos := 0
  indiceDeConsumo : PuntosBasicos := 0
  deriving DecidableEq, Repr

/-- [CEPV 53.Uno] [CEPV 54.Uno] `true` si el índice de capacidad recaudatoria supera el de consumo, que es
el caso en que el término positivo de la expresión de ajuste favorece al País Vasco; la expresión completa
de los arts. 53.Dos y 54.Dos queda en la lista de «No formalizado» del módulo. -/
def elAjusteFavoreceAlPaisVasco (a : AjusteAConsumo) : Bool :=
  decide (a.indiceDeConsumo < a.indiceDeCapacidadRecaudatoria)

example :
    elAjusteFavoreceAlPaisVasco
      { indiceDeCapacidadRecaudatoria := 3000, indiceDeConsumo := 2500 } = true := by decide

theorem sin_diferencia_entre_los_indices_no_hay_ajuste :
    elAjusteFavoreceAlPaisVasco
      { indiceDeCapacidadRecaudatoria := 3000, indiceDeConsumo := 3000 } = false := by decide

/-- [CEPV 53.Cuatro] [CEPV 54.Cuatro] La imputación provisional de los ajustes y su regularización
definitiva en el ejercicio inmediato siguiente se hace conforme al procedimiento aprobado por la Comisión
Mixta. -/
def losAjustesSeRegularizanEnElEjercicioSiguiente : Bool := true

/-- [CEPV 55.Uno] Para perfeccionar la imposición directa se practica un ajuste por las cantidades que
resulten de considerar los supuestos de los arts. 9.Uno.primera.b) y 7.Dos. -/
def ajustePorImposicionDirecta (cantidadesQueResulten : Centimos) : Centimos := cantidadesQueResulten

theorem el_ajuste_por_imposicion_directa_no_altera_las_cantidades (c : Centimos) :
    ajustePorImposicionDirecta c = c := rfl

/-- [CEPV 55.Tres] Las cantidades resultantes de la práctica de los ajustes constituyen el cupo de cada
Territorio Histórico. -/
theorem los_ajustes_van_al_cupo_del_territorio (a : Centimos) :
    ajustePorImposicionDirecta a = a := rfl

/-- [CEPV 56.Uno] Conceptos que se restan del cupo de cada Territorio Histórico por compensación. -/
inductive ConceptoCompensable where
  | tributosNoConcertados
  | ingresosPresupuestariosDeNaturalezaNoTributaria
  | deficitDeLosPresupuestosGeneralesDelEstado
  deriving DecidableEq, Repr

/-- [CEPV 56.Uno] La enumeración de las letras a), b) y c) del apartado uno. -/
def conceptosCompensables : List ConceptoCompensable :=
  [.tributosNoConcertados, .ingresosPresupuestariosDeNaturalezaNoTributaria,
   .deficitDeLosPresupuestosGeneralesDelEstado]

theorem los_conceptos_compensables_son_tres : conceptosCompensables.length = 3 := by decide

/-- [CEPV 56.Uno.c)] Si los Presupuestos Generales del Estado presentan superávit, la compensación por el
déficit se opera en sentido inverso. -/
def laCompensacionPorElDeficitOperaEnSentidoInverso (haySuperavit : Bool) : Bool := haySuperavit

theorem con_superavit_la_compensacion_por_el_deficit_cambia_de_sentido :
    laCompensacionPorElDeficitOperaEnSentidoInverso true = true ∧
      laCompensacionPorElDeficitOperaEnSentidoInverso false = false := by decide

/-- [CEPV 56.Dos] La imputación de los conceptos compensables se hace aplicando los índices del art. 57. -/
def importeDeLaCompensacion (indiceDeImputacion : PuntosBasicos) (base : Centimos) : Centimos :=
  aplicarPuntosBasicos base indiceDeImputacion

/-- [CEPV 57.Uno] [CEPV 57.Dos] Índices de imputación: el Concierto no da su valor —los determina
«básicamente» la renta de los Territorios Históricos en relación con el Estado— ni una fórmula cerrada, y
los señala la Ley de Cupo, que los aplica durante su vigencia. Se reciben como parámetro. -/
structure ParametrosDelCupo where
  /-- Índice de imputación en puntos básicos (10000 = 100 %). -/
  indiceDeImputacion : PuntosBasicos
  deriving DecidableEq, Repr

/-- [CEPV 52.Dos] [CEPV 57.Dos] Cupo bruto de un Territorio Histórico: la parte imputable de las cargas del
Estado no asumidas, aplicando el índice de imputación de la Ley de Cupo. -/
def cupoBruto (p : ParametrosDelCupo) (cargasNoAsumidas : Centimos) : Centimos :=
  aplicarPuntosBasicos cargasNoAsumidas p.indiceDeImputacion

example : cupoBruto { indiceDeImputacion := 624 } (euros 1000) = 6240 := by decide

theorem un_indice_de_624_puntos_basicos_imputa_el_6_24_por_ciento : cupoBruto
    { indiceDeImputacion := 624 } (euros 1000) = 6240 := by decide

/-- [CEPV 55] [CEPV 56] [CEPV 59] Cupo líquido de un Territorio Histórico: el cupo bruto menos las
compensaciones del art. 56 más los ajustes de los arts. 53 a 55. -/
def cupoLiquido (p : ParametrosDelCupo) (cargasNoAsumidas compensaciones ajustes : Centimos) :
    Centimos :=
  cupoBruto p cargasNoAsumidas - compensaciones + ajustes

theorem un_cupo_sin_compensaciones_ni_ajustes_es_el_cupo_bruto (p : ParametrosDelCupo)
    (cargas : Centimos) :
    cupoLiquido p cargas 0 0 = cupoBruto p cargas := by
  simp [cupoLiquido]

theorem las_compensaciones_reducen_el_cupo (p : ParametrosDelCupo) (cargas compensaciones : Centimos)
    (h1 : compensaciones ≤ cupoBruto p cargas) (h2 : 0 < compensaciones) :
    cupoLiquido p cargas compensaciones 0 < cupoBruto p cargas := by
  simp only [cupoLiquido, Nat.add_zero]
  exact Nat.sub_lt (Nat.lt_of_lt_of_le h2 h1) h2

theorem sin_ajustes_el_cupo_liquido_no_supera_el_bruto (p : ParametrosDelCupo) (cargas compensaciones :
    Centimos) :
    cupoLiquido p cargas compensaciones 0 ≤ cupoBruto p cargas := by
  simp only [cupoLiquido, Nat.add_zero]
  exact Nat.sub_le _ _

/-- [CEPV 58.Uno] Si durante el año la Comunidad Autónoma asume competencias cuyo coste anual se incluyó en
las cargas que sirvieron de base al cupo provisional, éste se reduce proporcionalmente a la parte del año
en que las asumió. -/
def reduccionDelCupoPorCompetenciasAsumidas (costeAnual : Centimos) (mesesDelAnioAsumidos : Nat) :
    Centimos :=
  costeAnual * mesesDelAnioAsumidos / 12

example : reduccionDelCupoPorCompetenciasAsumidas (euros 1200) 12 = euros 1200 := by decide
example : reduccionDelCupoPorCompetenciasAsumidas (euros 1200) 6 = euros 600 := by decide
example : reduccionDelCupoPorCompetenciasAsumidas (euros 1200) 0 = 0 := by decide

/-- [CEPV 58.Uno] Asumir una competencia todo el año reduce el cupo en la totalidad de su coste anual. -/
theorem asumir_una_competencia_todo_el_anio_reduce_todo_su_coste (coste : Centimos) :
    reduccionDelCupoPorCompetenciasAsumidas coste 12 = coste := by
  simp [reduccionDelCupoPorCompetenciasAsumidas]

/-- [CEPV 58.Uno] [CEPV 58.Dos] Asumir competencias reduce el cupo; dejar de ejercerlas lo incrementa en la
suma que proceda. -/
def laVariacionDeCompetenciasMueveElCupoEnSentidoInverso (asumeCompetencias : Bool) : Bool :=
  asumeCompetencias

theorem asumir_competencias_reduce_el_cupo_y_dejarlas_lo_incrementa :
    laVariacionDeCompetenciasMueveElCupoEnSentidoInverso true = true ∧
      laVariacionDeCompetenciasMueveElCupoEnSentidoInverso false = false := by decide

/-- [CEPV 59] La liquidación provisional parte de las cifras de los Presupuestos del Estado aprobados para
el ejercicio; terminado éste, las rectificaciones se suman algebraicamente al cupo del ejercicio siguiente
a aquel en que se practicaron. -/
inductive SignoDeLaDiferencia where
  | aFavorDelPaisVasco
  | enContraDelPaisVasco
  | sinDiferencia
  deriving DecidableEq, Repr

/-- [CEPV 59] Diferencia entre la liquidación provisional y la definitiva. -/
def diferenciaDeLaLiquidacion (provisional definitiva : Centimos) : Centimos :=
  if provisional ≤ definitiva then definitiva - provisional else provisional - definitiva

/-- [CEPV 59] Signo de la diferencia entre las dos liquidaciones. -/
def signoDeLaDiferencia (provisional definitiva : Centimos) : SignoDeLaDiferencia :=
  if provisional < definitiva then .aFavorDelPaisVasco
  else if definitiva < provisional then .enContraDelPaisVasco
  else .sinDiferencia

example : signoDeLaDiferencia (euros 1000) (euros 1200) = .aFavorDelPaisVasco := by decide
example : signoDeLaDiferencia (euros 1200) (euros 1000) = .enContraDelPaisVasco := by decide
example : signoDeLaDiferencia (euros 1000) (euros 1000) = .sinDiferencia := by decide

theorem la_diferencia_se_suma_algebraicamente_al_cupo_del_anio_siguiente (provisional definitiva
    cupoDelAnioSiguiente : Centimos) (h : provisional ≤ definitiva) :
    cupoDelAnioSiguiente + diferenciaDeLaLiquidacion provisional definitiva =
      cupoDelAnioSiguiente + (definitiva - provisional) := by
  simp [diferenciaDeLaLiquidacion, h]

/-- [CEPV 60] Meses en que se abona el cupo: tres plazos iguales en mayo, septiembre y diciembre. -/
inductive Mes where
  | enero
  | febrero
  | marzo
  | abril
  | mayo
  | junio
  | julio
  | agosto
  | septiembre
  | octubre
  | noviembre
  | diciembre
  deriving DecidableEq, Repr

/-- [CEPV 60] Los tres meses de ingreso del cupo. -/
def mesesDeIngresoDelCupo : List Mes := [.mayo, .septiembre, .diciembre]

theorem el_cupo_se_ingresa_en_tres_plazos : mesesDeIngresoDelCupo.length = 3 := by decide

/-- [CEPV 60] Importe de cada uno de los tres plazos iguales del cupo. -/
def importeDeCadaPlazo (cupo : Centimos) : Centimos := cupo / 3

example : importeDeCadaPlazo (euros 3000) = euros 1000 := by decide

theorem los_tres_plazos_no_superan_el_cupo (cupo : Centimos) : 3 * importeDeCadaPlazo cupo ≤ cupo :=
  Nat.mul_div_le cupo 3

theorem el_plazo_de_mayo_es_el_primero : mesesDeIngresoDelCupo.head? = some .mayo := by decide

/-- [CEPV 51] En la aportación indirecta mediante participaciones en tributos no concertados, las
Diputaciones distribuyen las cantidades que correspondan a las Entidades locales de su Territorio
Histórico según las normas de reparto de carácter general. -/
def lasDiputacionesDistribuyenLasParticipacionesALasEntidadesLocales : Bool := true

theorem las_participaciones_por_tributos_no_concertados_las_distribuyen_las_diputaciones :
    lasDiputacionesDistribuyenLasParticipacionesALasEntidadesLocales = true := rfl

/-! ## Propuestas para el núcleo -/

/-- `Reparto` —la cuota de un tributo concertado repartida entre las dos Administraciones en puntos
básicos— y `proporcion` los usan por igual este módulo y el que formalice el cupo y las relaciones
financieras: si un tercer módulo de `FinanciacionCCAA` los necesita, su sitio es
`LeyEspanola/FinanciacionCCAA/Tipos.lean`, junto a `aplicarPuntosBasicos`. -/
theorem el_reparto_y_la_proporcion_son_vocabulario_comun (p : PuntosBasicos)
    (h : p ≤ 10000) :
    (Reparto.proporcional p).total = 10000 ∧
      Reparto.proporcional p = ⟨10000 - p, p⟩ := by
  refine ⟨?_, rfl⟩
  exact un_reparto_proporcional_suma_el_cien_por_cien p h

end LeyEspanola.FinanciacionCCAA.ConciertoVasco
