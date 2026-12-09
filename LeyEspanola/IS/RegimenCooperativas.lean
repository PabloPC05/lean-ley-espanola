import LeyEspanola.IS.Tipos
import LeyEspanola.IS.TiposCuotaYDeducciones

/-!
# Régimen fiscal de las cooperativas (Ley 20/1990)

Formaliza la **Ley 20/1990, de 19 de diciembre, sobre Régimen Fiscal de las Cooperativas**
(`BOE-A-1990-30735`, texto consolidado a 10/04/2026), sobre el texto de
`fuentes/es/BOE-A-1990-30735.md`. Las citas se escriben `[LRC artículo.apartado]`.

Se formaliza:

* el ámbito de la Ley: la prevalencia de los regímenes tributarios forales del País Vasco y de Navarra
  y la supletoriedad de las normas tributarias generales ([LRC 1.2], [LRC 1.3]);
* la clasificación de las cooperativas fiscalmente protegidas en sus dos grupos ([LRC 2]), el concepto
  de cooperativa protegida ([LRC 6.1]) y la regla de que las normas del capítulo IV del título II se
  aplican a todas las cooperativas regularmente constituidas e inscritas, aunque pierdan la condición,
  tributando entonces al tipo general por la totalidad de sus resultados ([LRC 6.2]);
* las seis clases de cooperativas especialmente protegidas del artículo 7, con la letra f) —viviendas—
  solo desde los períodos iniciados el 1 de enero de 2025 ([LRC 7]), y los requisitos de cada clase:
  trabajo asociado ([LRC 8]), agroalimentarias ([LRC 9]), explotación comunitaria de la tierra
  ([LRC 10]), del mar ([LRC 11]), consumidores y usuarios ([LRC 12]) y viviendas ([LRC 12 bis]);
* las dieciséis causas de pérdida de la condición de cooperativa fiscalmente protegida, con sus
  límites cuantitativos —el 10 y el 40 por 100 de participación, el 50 por 100 de las operaciones con
  terceros, los seis meses y los dos años— ([LRC 13]), y la autorización por circunstancias
  excepcionales con su silencio positivo de un mes ([LRC 14]);
* las cooperativas de crédito: sus requisitos de protección, la sanción por infracción grave o muy
  grave y las cuatro circunstancias que sustituyen a las de los apartados 6, 9, 10 y 13 del art. 13
  ([LRC 39]), y su tipo del 26 por 100 ([LRC 40.1]);
* la valoración de las operaciones cooperativizadas a valor de mercado y la regla del precio efectivo
  en las cooperativas del apartado 3 del art. 15 ([LRC 15]);
* la separación de resultados cooperativos y extracooperativos ([LRC 16.1] a [LRC 16.3]), la
  imputación de los gastos generales ([LRC 16.4]) y la **minoración del 50 por 100 de la parte
  destinada obligatoriamente al Fondo de Reserva Obligatorio** ([LRC 16.5]);
* los ingresos cooperativos ([LRC 17]) y los extracooperativos, con la excepción de los tres supuestos
  de la sección de crédito ([LRC 21]), y las variaciones patrimoniales que no se computan ([LRC 22]);
* los gastos deducibles especiales —las entregas de los socios a valor de mercado y los intereses de
  las aportaciones con el margen de tres y cinco puntos sobre el tipo básico del Banco de España—
  ([LRC 18]), el Fondo de Educación y Promoción con su límite del 30 por 100 ([LRC 19]) y los gastos
  no deducibles ([LRC 20]);
* la **cuota íntegra** como suma algebraica de las cantidades resultantes de aplicar a las bases los
  tipos correspondientes ([LRC 23]), con el **20 por 100** a los resultados cooperativos y el tipo
  general a los extracooperativos ([LRC 33.2]) —el 25 por 100 del art. 29.1 de la Ley 27/2014, que se
  importa de `LeyEspanola.IS.TiposCuotaYDeducciones`—;
* la **compensación de cuotas negativas**: el límite del 70 por 100 de la cuota íntegra previa, el
  importe de un millón de euros al tipo medio que es compensable «en todo caso», la sustitución de la
  compensación de bases imponibles negativas del art. 26 de la Ley 27/2014 y los límites del 50 y del
  25 por 100 de la disposición adicional octava y los de los años 2015 y 2016 ([LRC 24.1], [LRC 24.2],
  [LRC DA8], [LRC DT8]);
* la **bonificación del 50 por 100 de la cuota íntegra** de las cooperativas especialmente protegidas
  ([LRC 34.2]), la del 90 por 100 de la disposición adicional tercera, la del 95 por 100 de los
  tributos locales ([LRC 33.4]) y la del segundo grado mixto, que solo alcanza a la cuota de las
  operaciones con las cooperativas especialmente protegidas ([LRC 35.3]);
* los **beneficios en el Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados**:
  la exención de los actos de constitución, ampliación de capital, fusión, escisión, préstamos y
  adquisiciones para el Fondo de Educación y Promoción, con la salvedad del gravamen de los documentos
  notariales ([LRC 33.1]), y la de las adquisiciones para los fines sociales y estatutarios de las
  especialmente protegidas ([LRC 34.1]);
* los beneficios en el **Impuesto sobre Actividades Económicas** —a toda cooperativa protegida— y en
  el **Impuesto sobre Bienes Inmuebles** —solo a los bienes rústicos de las agrarias y de las de
  explotación comunitaria de la tierra—, ambos del 95 por 100 ([LRC 33.4]);
* la libertad de amortización con su límite en el saldo de la cuenta de resultados cooperativos
  ([LRC 33.3]), la exención del Impuesto General sobre el Tráfico de las Empresas ([LRC 33.5]) y los
  beneficios de las uniones, federaciones y confederaciones ([LRC 36]);
* la aplicación de los beneficios sin previa declaración administrativa y la pérdida de los disfrutados
  en el ejercicio en que se produce la causa ([LRC 37]), y la comprobación por la Administración
  ([LRC 38]);
* el domicilio fiscal ([LRC 3]), las obligaciones censales con sus plazos de treinta días y la
  calificación leve de su incumplimiento ([LRC 4]) y la composición de la Junta Consultiva de Régimen
  Fiscal de las Cooperativas ([LRC 5.1]);
* las deducciones por doble imposición al tipo del rendimiento que las origina ([LRC 25]), la
  deducción por creación de empleo ([LRC 26]), la regularización del balance ([LRC 27]), las
  retenciones y los retornos no sujetos a ellas ([LRC 28.1], [LRC 29.1]), la regla del socio en el
  IRPF ([LRC 30.b]), la valoración de las participaciones ([LRC 31]) y la deducción del socio por los
  retornos, del 10 por 100 y del 5 por 100 si hubo bonificación ([LRC 32]);
* las sociedades agrarias de transformación ([LRC DA1]), la remisión a la Ley de Presupuestos
  ([LRC DA2]), la bonificación del 90 por 100 ([LRC DA3]), las Cámaras Agrarias ([LRC DA5]), los
  programas operativos ([LRC DA6]), el límite del 60 por 100 de los activos por impuesto diferido
  ([LRC DA7.b)]), la transformación en cooperativa exenta del impuesto ([LRC DT1]), el plazo y el
  silencio de la disposición transitoria tercera ([LRC DT3]) y la entrada en vigor ([LRC DF1]).

Se declaran cuatro bifurcaciones interpretativas en `Criterios` —el alcance de la relación de actos del
art. 33.1, el tope de la minoración del Fondo de Reserva, el alcance de la autorización del art. 13.9 y
el orden entre la bonificación del art. 34.2 y la compensación de cuotas negativas— y las definiciones
afectadas las reciben con el valor por defecto; los teoremas que dependen de una lectura se enuncian
para un `Criterios` cualquiera o comprueban las dos.

## Simplificaciones

- Los porcentajes se expresan en puntos básicos (`PuntosBasicos`) y los importes en céntimos
  (`Centimos`), con la aritmética de `LeyEspanola.IS.Tipos`. El límite del art. 10.4 se conserva en
  pesetas, que es como lo mantiene el texto consolidado.
  Caso: la base imponible de 6.500.000 pesetas por socio del art. 10.4 se compara en pesetas.
  Fuente: texto del art. 10.4 de la Ley 20/1990.
- El art. 16.4 se modela con dos imputaciones de los gastos generales y una comprobación de que suman
  el total; el reparto se da como dato y no se deriva de un criterio de imputación, que el precepto
  deja a la cooperativa.
  Caso: un reparto de 300 y 200 sobre 500 gastos generales es completo; de 300 y 200 sobre 600, no.
  Fuente: texto del art. 16.4: «la parte que, según criterios de imputación fundados, corresponda».
- Los requisitos de las clases del artículo 9 y del 11 que remiten al límite del IRPF para la
  estimación objetiva se modelan como un dato booleano, porque la cifra está en la Ley del IRPF y no en
  esta.
  Caso: una cooperativa del mar cuyos socios están todos dentro del límite del IRPF cumple el requisito
  del art. 11.2.
  Fuente: texto de los arts. 9.3 y 11.2 de la Ley 20/1990.
- El cómputo de los trabajadores asalariados «en proporción a su permanencia efectiva» del art. 8.3,
  párrafo 2.º, se sustituye por el número de socios y de trabajadores del ejercicio.
  Caso: una cooperativa con doce socios puede tener dos trabajadores indefinidos, sean cuales sean sus
  períodos de alta.
  Fuente: texto del art. 8.3, párrafos 1.º y 2.º, de la Ley 20/1990.

## No formalizado

- [LRC 1.1] no formalizado: enuncia el objeto de la Ley «en consideración a su función social,
  actividades y características», sin regla comprobable.
- [LRC 4.1] no formalizado en su segundo párrafo: la documentación que acompaña al parte de alta
  (copia de la escritura y certificado de inscripción) es una carga formal sin consecuencia tributaria
  en este módulo; el plazo de treinta días sí se formaliza.
- [LRC 5.2] no formalizado: encomienda la Secretaría de la Junta a un funcionario y regula el régimen de
  sus sesiones, sin consecuencia tributaria comprobable.
- [LRC 9.2.a)] no formalizado en su tercer párrafo: la distribución al por menor de productos
  petrolíferos a terceros no socios se remite al límite del art. 13.10, que sí se formaliza.
- [LRC 9.3] no formalizado en la parte que remite a los coeficientes de actualización de la Ley de
  Presupuestos y al límite del IRPF: son magnitudes de otras normas, que se modelan como datos.
- [LRC 12 bis.4] no formalizado en su contenido: las menciones de la disposición adicional primera de
  la Ley 27/1999 son texto de otra Ley y se modelan como un dato booleano.
- [LRC 19.2, 19.3, 19.5 y 19.6] no formalizado: son reglas contables de llevanza del Fondo de
  Educación y Promoción (cuentas separadas, materialización y cargos y abonos), sin consecuencia en la
  base imponible más allá del art. 19.7, que sí se formaliza.
- [LRC 22.1] no formalizado en la remisión: el concepto de variación patrimonial se remite a la Ley
  61/1978, derogada; se formalizan las variaciones que no se computan, que es lo que el precepto añade.
- [LRC 28.2, 28.3 y 29.2] no formalizado: la asimilación de los retornos a dividendos, la retención
  sobre cantidades abonadas en cuenta y el momento del nacimiento de la obligación de retener son
  reglas de gestión que no cambian la clasificación ni la cuota.
- [LRC 30.a) y 30.c)] no formalizado: la consideración de los retornos como rendimientos del capital
  mobiliario y el cómputo de las variaciones patrimoniales del socio se remiten a los arts. 28, 29 y 30
  de la propia Ley y a la Ley del IRPF.
- [LRC 33.4] no formalizado en sus párrafos 2.º y 3.º: la comunicación anual de los Ayuntamientos y la
  compensación con cargo a los Presupuestos Generales del Estado son obligaciones de la Hacienda
  pública, no beneficios de la cooperativa.
- [LRC DA1.Dos] no formalizado en sus párrafos 2.º y 3.º: las reglas de valor de mercado de las
  sociedades agrarias de transformación reproducen el art. 15 y se modelan como un dato.
- [LRC DA4] no formalizado: no contiene reglas tributarias propias, sino la nueva redacción de cuatro
  preceptos de la Ley 13/1989, de Cooperativas de Crédito.
- [LRC DA7.a) y DA7.c)] no formalizado: describen el tratamiento de los activos por impuesto diferido
  remitiéndose al texto refundido de la Ley del Impuesto sobre Sociedades de 2004; solo se formaliza el
  límite del 60 por 100 de la letra b).
- [LRC DT2] no formalizado: traslada la bonificación del art. 33.4 a la Licencia Fiscal de Actividades
  Comerciales e Industriales, sustituida por el Impuesto sobre Actividades Económicas.
- [LRC DT4] no formalizado: regula la compensación de las bases imponibles negativas anteriores a la
  entrada en vigor de la Ley, con el límite temporal de una norma derogada.
- [LRC DT5, DT6 y DT7] no formalizado: son disposiciones transitorias de plazo ya transcurrido o que se
  remiten a normas de 1989, 1990 y a los períodos 2011 a 2014.
- [LRC DF1] no formalizado en su segundo párrafo: la cláusula derogatoria no contiene una regla
  aplicable hoy; la entrada en vigor sí se formaliza.
- [LRC DF2] no formalizado: habilita al Gobierno para dictar normas de desarrollo, sin regla tributaria
  comprobable.

## Fricción

- Fricción: el art. 6.2 remite al «Capítulo cuarto del Título III» de la Ley, pero el Título III es el
  «De los socios y asociados de las cooperativas» y no tiene capítulo cuarto; las reglas especiales del
  Impuesto sobre Sociedades están en el capítulo IV del título II. Se formaliza la remisión al capítulo
  IV del título II, que es la única que tiene sentido con el contenido que describe el precepto.
  Caso: una cooperativa que pierde la condición por no auditar sus cuentas sigue separando resultados
  cooperativos y extracooperativos —capítulo IV del título II— y tributa al tipo general por todos
  ellos; si la remisión se leyera al título III, no habría regla de separación aplicable.
  Fuente: texto del art. 6.2 y rúbricas de los títulos II y III de la Ley 20/1990.
- Fricción: el art. 26 remite a la deducción por creación de empleo del art. 26 de la Ley 61/1978, de
  27 de diciembre, y la disposición final primera deroga precisamente «artículos ... 23, uno, referido
  a las cooperativas» de esa Ley; la remisión queda sin término. Se formaliza el hecho que hace nacer
  la deducción y no su cuantía.
  Caso: la admisión definitiva de un socio de trabajo hace nacer la deducción; la Ley de 1990 no dice
  en qué importe.
  Fuente: texto del art. 26 y de la disposición final primera de la Ley 20/1990.

- Fricción: el art. 40.1 considera resultados cooperativos de las cooperativas de crédito, además de
  los de la sección 2.ª del capítulo IV del título II, «los procedentes de las operaciones señaladas en
  el segundo párrafo de la letra b), apartado 2, del artículo 39»; pero el segundo párrafo de esa letra
  es hoy el límite conjunto del 50 por 100 de los recursos propios, que no describe ninguna operación.
  Se formaliza el tipo del 26 por 100 y no la remisión, que no tiene término en el texto consolidado.
  Caso: los rendimientos de una cooperativa de crédito por operaciones activas con sus socios son
  cooperativos por el art. 17.1, sin necesidad de la remisión del art. 40.1.
  Fuente: texto de los arts. 39.2.b), párrafos primero a tercero, y 40.1 de la Ley 20/1990.

## Duda

- Duda: el art. 10.4 mantiene el límite de 6.500.000 pesetas por socio sin actualizarlo a euros, de
  modo que su cuantía real depende de la conversión (1 euro = 166,386 pesetas) que el texto no hace.
  Se computa en pesetas, como el precepto.
  Caso: diez socios con 65.000.000 de pesetas de base imponible rústica están justo en el límite; son
  390.662 euros, muy por encima de los 95.000 euros del art. 9.3 para la cooperativa agraria.
  Fuente: texto del art. 10.4 de la Ley 20/1990 y del art. 9.3, que sí expresa su límite en euros.
- Duda: el art. 33.5 exime en el Impuesto General sobre el Tráfico de las Empresas, tributo que fue
  sustituido por el Impuesto sobre el Valor Añadido y, en Canarias, Ceuta y Melilla, por el Impuesto
  General Indirecto Canario y el Impuesto sobre la Producción, los Servicios y las Importaciones; el
  texto consolidado no menciona esa sucesión.
  Caso: una cooperativa que vende a sus socios en Canarias no puede invocar la exención del art. 33.5
  ante el Impuesto General Indirecto Canario tal como está redactada.
  Fuente: texto del art. 33.5 de la Ley 20/1990.

## Propuestas para el núcleo

- `Pesetas` y su conversión a céntimos de euro (1 euro = 166,386 pesetas) son vocabulario común a
  cuantas normas anteriores a 2002 se formalicen con importes: el art. 10.4 de esta Ley, los importes
  del texto refundido del Impuesto sobre Transmisiones Patrimoniales y el de la Ley de Haciendas
  Locales. Deberían vivir en `LeyEspanola/IS/Tipos.lean` o en `Nucleo/`, no en este módulo.
  Caso: el límite de 6.500.000 pesetas del art. 10.4 y los 6.010.121,04 euros de la disposición
  transitoria octava se comparan hoy con dos unidades distintas declaradas en dos módulos distintos.
  Fuente: texto de los arts. 10.4 y DT8.1 de la Ley 20/1990 y del art. 31 del texto refundido del
  Impuesto sobre Transmisiones Patrimoniales.
- El par `RepartoDeGastosGenerales` y `baseImponibleConjunta` que comprueba que el reparto de los
  gastos generales no altera la base total es aplicable a cualquier régimen que separe resultados por
  clases —las sociedades agrarias de transformación de la disposición adicional primera y las
  cooperativas de crédito del art. 40—; conviene unificarlo con las estructuras de
  `LeyEspanola.IS.BaseImponibleYGastos`.
  Caso: las dos clases de resultado de una cooperativa de crédito se reparten los gastos generales con
  la misma regla del art. 16.4, que el módulo del Impuesto sobre Sociedades no tiene.
  Fuente: texto de los arts. 16.4 y 40.1 de la Ley 20/1990.
-/

namespace LeyEspanola.IS.RegimenCooperativas

open LeyEspanola
open LeyEspanola.IS

/-- Importe en pesetas. La Ley conserva en pesetas el límite del art. 10.4, sin actualizarlo. -/
abbrev Pesetas := Nat

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 33.1: la exención del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
  Documentados se concede «por cualquiera de los conceptos que puedan ser de aplicación, salvo el
  gravamen previsto en el artículo 31.1 del texto refundido ... respecto de los actos, contratos y
  operaciones siguientes». `true` = la relación de actos limita la exención, que solo alcanza a la
  constitución, ampliación de capital, fusión, escisión, constitución y cancelación de préstamos y
  adquisiciones para el Fondo de Educación y Promoción (lectura adoptada); `false` = la relación solo
  precisa respecto de qué actos no se aplica el gravamen del art. 31.1, y la exención alcanza a
  cualquier acto.
  Caso: una cooperativa protegida adquiere un local para su sede por 200.000 euros: con `true` paga
  el Impuesto sobre Transmisiones Patrimoniales Onerosas —16.000 euros al 8 por ciento— y con
  `false` no paga nada.
  Fuente: texto del art. 33.1 de la Ley 20/1990 (BOE-A-1990-30735), que enlaza la salvedad y la
  relación de actos con la misma preposición «respecto de». -/
  laListaDelArticulo33_1LimitaLaExencion : Bool := true
  /-- Art. 16.5: la base imponible se minora «en el 50 por 100 de la parte de los mismos que se
  destine, obligatoriamente, al Fondo de Reserva Obligatorio». El texto no dice si la minoración
  puede dejar la base en negativo ni si se limita al propio resultado. `true` = la minoración no
  excede de la parte positiva del resultado del que sale la dotación (lectura adoptada); `false` =
  la mitad de la dotación se resta íntegra, aunque supere el resultado.
  Caso: un resultado cooperativo de 1.000 euros con una dotación de 4.000 euros al Fondo: con `true`
  la base es de 500 euros y con `false` de −1.000 euros, que se convierte en cuota negativa
  compensable.
  Fuente: texto del art. 16.5 de la Ley 20/1990, que habla de «la parte de los mismos que se
  destine». -/
  laMinoracionDelFondoDeReservaSeLimitaAlResultadoPositivo : Bool := true
  /-- Art. 13.9: tras la regla del 10 por 100 —40 por 100 para entidades que realizan actividades
  preparatorias, complementarias o subordinadas— y del límite conjunto del 50 por 100 de los recursos
  propios, el párrafo tercero permite al Ministerio autorizar «participaciones superiores». `true` =
  la autorización alcanza también al límite conjunto del 50 por 100 (lectura adoptada); `false` = la
  autorización solo levanta el límite por entidad y el conjunto sigue siendo infranqueable.
  Caso: una cooperativa con participaciones del 45 por 100 de sus recursos propios en entidades no
  cooperativas, autorizada por el Ministerio: con `true` conserva la condición de protegida y con
  `false` la pierde.
  Fuente: texto del art. 13.9, párrafos segundo y tercero, de la Ley 20/1990, donde la autorización se
  enuncia después del límite conjunto y sin distinguirlo. -/
  laAutorizacionDelMinisterioAlcanzaAlLimiteConjuntoDel50 : Bool := true
  /-- Art. 24.1 con el art. 34.2: el límite del 70 por 100 se calcula sobre «la cuota íntegra previa
  a su compensación», y el art. 34.2 bonifica el 50 por 100 «de la cuota íntegra a que se refiere el
  artículo 23». El texto no fija el orden entre la bonificación y la compensación de cuotas
  negativas. `false` = la bonificación se aplica primero y el 70 por 100 se calcula sobre la cuota ya
  bonificada (lectura adoptada); `true` = el límite se calcula sobre la cuota íntegra del art. 23 sin
  bonificar.
  Caso: cuota íntegra del art. 23 de 2.000.000 de euros, 900.000 de cuotas negativas pendientes, tipo
  medio del 25 por 100 —un millón al tipo medio son 250.000 euros— y cooperativa especialmente
  protegida: con `false` el límite son el 70 por 100 de 1.000.000 de euros, es decir 700.000, y la
  cuota a ingresar 300.000; con `true` el límite son 1.400.000 y se compensan las 900.000, de modo
  que la cuota a ingresar baja a 100.000.
  Fuente: texto de los arts. 23, 24.1 y 34.2 de la Ley 20/1990, que no ordenan las dos operaciones. -/
  elLimiteDel70SeCalculaSobreLaCuotaSinBonificar : Bool := false
  deriving Repr, DecidableEq

/-! ## Título I: ámbito, clasificación, domicilio, censo y Junta Consultiva (arts. 1 a 5) -/

/-- [LRC 1.2] Régimen tributario aplicable a una cooperativa según el territorio en que radica. -/
inductive RegimenTributario where
  /-- El de la Ley 20/1990. -/
  | deLaLey20_1990
  /-- El régimen tributario foral del Territorio Histórico. -/
  | foral
  deriving Repr, DecidableEq

/-- [LRC 1.2] Lo dispuesto en la Ley se entiende sin perjuicio de los regímenes tributarios forales
vigentes de los Territorios Históricos del País Vasco y de Navarra. -/
def regimenAplicable (esTerritorioForal : Bool) : RegimenTributario :=
  if esTerritorioForal then .foral else .deLaLey20_1990

/-- [LRC 1.3] En lo no previsto expresamente por la Ley se aplican las normas tributarias generales:
la Ley solo desplaza a las generales en lo que regula. -/
def seAplicanLasNormasTributariasGenerales (previstoPorLaLey : Bool) : Bool := !previstoPorLaLey

theorem elRegimenForalDesplazaAlDeLaLey : regimenAplicable true ≠ regimenAplicable false := by
  decide

theorem lasNormasGeneralesSonSupletorias :
    seAplicanLasNormasTributariasGenerales false = true ∧
      seAplicanLasNormasTributariasGenerales true = false := by
  decide

example : regimenAplicable true = .foral := by decide
example : regimenAplicable false = .deLaLey20_1990 := by decide

/-- [LRC 2] Los dos grupos en que se clasifican las cooperativas fiscalmente protegidas. -/
inductive Grupo where
  /-- Cooperativas protegidas. -/
  | protegida
  /-- Cooperativas especialmente protegidas. -/
  | especialmenteProtegida
  deriving Repr, DecidableEq

/-- [LRC 2] Clasificación fiscal de una sociedad cooperativa: no protegida o fiscalmente protegida,
y en este caso en uno de los dos grupos del artículo 2. -/
inductive ClasificacionFiscal where
  /-- No es cooperativa fiscalmente protegida. -/
  | noProtegida
  /-- Es cooperativa fiscalmente protegida, del grupo que se indique. -/
  | fiscalmenteProtegida (grupo : Grupo)
  deriving Repr, DecidableEq

/-- [LRC 6.1] ¿Es la cooperativa fiscalmente protegida? -/
def ClasificacionFiscal.esFiscalmenteProtegida : ClasificacionFiscal → Bool
  | .noProtegida => false
  | .fiscalmenteProtegida _ => true

/-- [LRC 2] ¿Está en el grupo de las especialmente protegidas? -/
def ClasificacionFiscal.esEspecialmenteProtegida : ClasificacionFiscal → Bool
  | .noProtegida => false
  | .fiscalmenteProtegida .protegida => false
  | .fiscalmenteProtegida .especialmenteProtegida => true

/-- [LRC 2] El grupo de una clasificación fiscalmente protegida. -/
def ClasificacionFiscal.grupo : ClasificacionFiscal → Option Grupo
  | .noProtegida => none
  | .fiscalmenteProtegida g => some g

/-- [LRC 2] Una cooperativa fiscalmente protegida pertenece a uno de los dos grupos y solo a uno. -/
theorem soloHayDosGrupos (f : ClasificacionFiscal) (h : f.esFiscalmenteProtegida = true) :
    f = .fiscalmenteProtegida .protegida ∨ f = .fiscalmenteProtegida .especialmenteProtegida := by
  cases f with
  | noProtegida => simp [ClasificacionFiscal.esFiscalmenteProtegida] at h
  | fiscalmenteProtegida g => cases g <;> simp

example : (ClasificacionFiscal.fiscalmenteProtegida .protegida).esFiscalmenteProtegida = true := by
  decide
example : (ClasificacionFiscal.fiscalmenteProtegida .protegida).esEspecialmenteProtegida = false := by
  decide
example : (ClasificacionFiscal.fiscalmenteProtegida .especialmenteProtegida).esEspecialmenteProtegida =
    true := by decide
example : ClasificacionFiscal.noProtegida.grupo = none := by decide

/-- [LRC 3] Lugar a efectos del domicilio fiscal: un municipio. -/
abbrev Municipio := Nat

/-- [LRC 3] Datos del domicilio fiscal de la cooperativa. -/
structure DomicilioFiscal where
  /-- Lugar del domicilio social. -/
  domicilioSocial : Municipio := 1
  /-- En el domicilio social está efectivamente centralizada la gestión administrativa y la dirección
  empresarial. -/
  gestionYDireccionCentralizadasEnElDomicilioSocial : Bool := true
  /-- Lugar en que radican la gestión administrativa y la dirección empresarial. -/
  lugarDeLaGestionYDireccion : Municipio := 1
  deriving Repr, DecidableEq

/-- [LRC 3] El domicilio fiscal es el del domicilio social si en él está centralizada la gestión
administrativa y la dirección empresarial; en otro caso, el lugar en que radiquen. -/
def DomicilioFiscal.domicilioFiscal (d : DomicilioFiscal) : Municipio :=
  if d.gestionYDireccionCentralizadasEnElDomicilioSocial then d.domicilioSocial
  else d.lugarDeLaGestionYDireccion

example : DomicilioFiscal.domicilioFiscal { domicilioSocial := 7 } = 7 := by decide
example :
    DomicilioFiscal.domicilioFiscal
      { domicilioSocial := 7, gestionYDireccionCentralizadasEnElDomicilioSocial := false,
        lugarDeLaGestionYDireccion := 9 } = 9 := by
  decide

/-- [LRC 4.1] Plazo, en días, para poner en conocimiento de la Delegación o Administración de Hacienda
la constitución y solicitar el alta en el índice de entidades jurídicas y el código de
identificación fiscal. -/
def plazoParaSolicitarElAltaEnElCenso : Nat := 30

/-- [LRC 4.2] Plazo, en días, para notificar la disolución. -/
def plazoParaNotificarLaDisolucion : Nat := 30

/-- [LRC 4.3] Clases de infracción tributaria. -/
inductive ClaseDeInfraccion where
  /-- Infracción leve. -/
  | leve
  /-- Infracción grave. -/
  | grave
  /-- Infracción muy grave. -/
  | muyGrave
  deriving Repr, DecidableEq

/-- [LRC 4.3] El incumplimiento de las obligaciones censales de los apartados 1 y 2 tiene la
consideración de infracción tributaria leve. -/
def claseDeLaInfraccionPorIncumplirElCenso : ClaseDeInfraccion := .leve

/-- [LRC 4.4] Los encargados del Registro de Cooperativas remiten trimestralmente a la Delegación de
Hacienda la relación de las cooperativas constituidas o disueltas en el trimestre anterior. -/
def elRegistroRemiteLaRelacionTrimestralmente : Bool := true

example : plazoParaSolicitarElAltaEnElCenso = 30 := by decide
example : plazoParaNotificarLaDisolucion = 30 := by decide
example : claseDeLaInfraccionPorIncumplirElCenso = .leve := by decide
example : elRegistroRemiteLaRelacionTrimestralmente = true := by decide

/-- [LRC 5.1] Puestos de la Junta Consultiva de Régimen Fiscal de las Cooperativas. -/
inductive PuestoEnLaJunta where
  /-- El Presidente. -/
  | presidente
  /-- Dos representantes de la Dirección General de Tributos. -/
  | direccionGeneralDeTributos
  /-- Un representante de la Dirección General de Gestión Tributaria. -/
  | direccionGeneralDeGestionTributaria
  /-- Un representante de la Dirección General de Inspección Financiera y Tributaria. -/
  | direccionGeneralDeInspeccionFinancieraYTributaria
  /-- Un representante de la Dirección General de Comercio Interior. -/
  | direccionGeneralDeComercioInterior
  /-- Un representante de la Asesoría Jurídica de la Secretaría de Estado de Hacienda. -/
  | asesoriaJuridicaDeLaSecretariaDeEstadoDeHacienda
  /-- Un representante del Ministerio de Agricultura, Pesca y Alimentación. -/
  | ministerioDeAgriculturaPescaYAlimentacion
  /-- Un representante del Ministerio de Trabajo y Seguridad Social. -/
  | ministerioDeTrabajoYSeguridadSocial
  /-- Cinco miembros del Consejo Superior del Cooperativismo. -/
  | consejoSuperiorDelCooperativismo
  deriving Repr, DecidableEq

/-- [LRC 5.1] Número de miembros que aporta cada puesto. -/
def PuestoEnLaJunta.numeroDeMiembros : PuestoEnLaJunta → Nat
  | .presidente => 1
  | .direccionGeneralDeTributos => 2
  | .direccionGeneralDeGestionTributaria => 1
  | .direccionGeneralDeInspeccionFinancieraYTributaria => 1
  | .direccionGeneralDeComercioInterior => 1
  | .asesoriaJuridicaDeLaSecretariaDeEstadoDeHacienda => 1
  | .ministerioDeAgriculturaPescaYAlimentacion => 1
  | .ministerioDeTrabajoYSeguridadSocial => 1
  | .consejoSuperiorDelCooperativismo => 5

/-- [LRC 5.1] Composición de la Junta Consultiva, en el orden del precepto. -/
def composicionDeLaJuntaConsultiva : List PuestoEnLaJunta :=
  [.presidente, .direccionGeneralDeTributos, .direccionGeneralDeGestionTributaria,
   .direccionGeneralDeInspeccionFinancieraYTributaria, .direccionGeneralDeComercioInterior,
   .asesoriaJuridicaDeLaSecretariaDeEstadoDeHacienda, .ministerioDeAgriculturaPescaYAlimentacion,
   .ministerioDeTrabajoYSeguridadSocial, .consejoSuperiorDelCooperativismo]

/-- [LRC 5.1] Número total de miembros de la Junta Consultiva. -/
def numeroDeMiembrosDeLaJuntaConsultiva : Nat :=
  (composicionDeLaJuntaConsultiva.map PuestoEnLaJunta.numeroDeMiembros).foldl (· + ·) 0

/-- [LRC 5.1] La Junta tiene catorce miembros: el Presidente, siete representantes de la
Administración del Estado, dos de los Ministerios de Agricultura y de Trabajo y cinco del Consejo
Superior del Cooperativismo. -/
theorem laJuntaConsultivaTieneCatorceMiembros : numeroDeMiembrosDeLaJuntaConsultiva = 14 := by
  decide

example : PuestoEnLaJunta.numeroDeMiembros .direccionGeneralDeTributos = 2 := by decide
example : composicionDeLaJuntaConsultiva.length = 9 := by decide

/-! ## Clasificación: cooperativas protegidas y especialmente protegidas (arts. 2, 6, 7 y 8 a 12 bis) -/

/-- [LRC 7] Clases de cooperativas de primer grado y cooperativas de segundo y ulterior grado. -/
inductive ClaseDeCooperativa where
  /-- [LRC 7.a)] Cooperativa de Trabajo Asociado. -/
  | trabajoAsociado
  /-- [LRC 7.b)] Cooperativa Agraria (agroalimentaria). -/
  | agraria
  /-- [LRC 7.c)] Cooperativa de Explotación Comunitaria de la Tierra. -/
  | explotacionComunitariaDeLaTierra
  /-- [LRC 7.d)] Cooperativa del Mar. -/
  | delMar
  /-- [LRC 7.e)] Cooperativa de Consumidores y Usuarios. -/
  | consumidoresYUsuarios
  /-- [LRC 7.f)] Cooperativa de Viviendas, añadida con efectos desde el 1 de enero de 2025. -/
  | viviendas
  /-- [LRC 35] Cooperativa de segundo o ulterior grado. -/
  | segundoGrado
  /-- Cualquier otra clase de cooperativa. -/
  | otra
  deriving Repr, DecidableEq

/-- [LRC 7] Grado de la cooperativa: las de primer grado pueden ser especialmente protegidas por su
clase; las de segundo y ulterior grado se rigen por el art. 35. -/
inductive Grado where
  /-- Cooperativa de primer grado. -/
  | primero
  /-- Cooperativa de segundo o ulterior grado. -/
  | segundoOUlterior
  deriving Repr, DecidableEq

/-- [LRC 7.f)] Año a partir del cual las cooperativas de viviendas figuran en la relación de clases
especialmente protegidas: la letra f) se añadió con efectos para los períodos impositivos que se
inicien a partir del 1 de enero de 2025 por el art. 4.1 de la Ley 1/2026, de 8 de abril. -/
def anioDesdeElQueLasViviendasSonEspecialmenteProtegidas : Nat := 2025

/-- [LRC 7] Clases de cooperativas de primer grado que pueden ser especialmente protegidas, con la
letra f) solo desde 2025. -/
def clasesDelArticulo7 (anioDelPeriodoImpositivo : Nat) : List ClaseDeCooperativa :=
  [.trabajoAsociado, .agraria, .explotacionComunitariaDeLaTierra, .delMar, .consumidoresYUsuarios] ++
    (if anioDesdeElQueLasViviendasSonEspecialmenteProtegidas ≤ anioDelPeriodoImpositivo then
      [.viviendas]
     else [])

/-- [LRC 7] ¿Es la clase una de las seis letras del artículo 7 en el período de que se trate? -/
def ClaseDeCooperativa.esDeLasLetrasDelArticulo7 (c : ClaseDeCooperativa)
    (anioDelPeriodoImpositivo : Nat) : Bool :=
  match c with
  | .trabajoAsociado | .agraria | .explotacionComunitariaDeLaTierra | .delMar
  | .consumidoresYUsuarios => true
  | .viviendas => anioDesdeElQueLasViviendasSonEspecialmenteProtegidas ≤ anioDelPeriodoImpositivo
  | .segundoGrado | .otra => false

example : clasesDelArticulo7 2026 =
    [.trabajoAsociado, .agraria, .explotacionComunitariaDeLaTierra, .delMar,
     .consumidoresYUsuarios, .viviendas] := by decide
example : clasesDelArticulo7 2024 =
    [.trabajoAsociado, .agraria, .explotacionComunitariaDeLaTierra, .delMar,
     .consumidoresYUsuarios] := by decide
example : ClaseDeCooperativa.viviendas.esDeLasLetrasDelArticulo7 2024 = false := by decide
example : ClaseDeCooperativa.viviendas.esDeLasLetrasDelArticulo7 2025 = true := by decide
example : ClaseDeCooperativa.segundoGrado.esDeLasLetrasDelArticulo7 2026 = false := by decide
example : ClaseDeCooperativa.otra.esDeLasLetrasDelArticulo7 2026 = false := by decide

/-- [LRC 8.3 y 10.2] Trabajadores asalariados con contrato por tiempo indefinido que la Ley permite
según el número de socios: el 20 por 100, con la excepción de uno cuando los socios son menos de
cinco y de dos cuando están entre seis y diez. -/
def trabajadoresIndefinidosPermitidos (socios : Nat) : Nat :=
  if socios < 5 then 1
  else if 6 ≤ socios ∧ socios ≤ 10 then 2
  else socios * 20 / 100

/-- [LRC 10.2] El límite de la cooperativa de explotación comunitaria de la tierra no tiene la
excepción de los dos trabajadores del art. 8.3: solo la de uno cuando los socios son menos de
cinco. -/
def trabajadoresIndefinidosPermitidosEnLaExplotacionComunitaria (socios : Nat) : Nat :=
  if socios < 5 then 1 else socios * 20 / 100

example : trabajadoresIndefinidosPermitidos 4 = 1 := by decide
example : trabajadoresIndefinidosPermitidos 5 = 1 := by decide
example : trabajadoresIndefinidosPermitidos 6 = 2 := by decide
example : trabajadoresIndefinidosPermitidos 10 = 2 := by decide
example : trabajadoresIndefinidosPermitidos 20 = 4 := by decide
example : trabajadoresIndefinidosPermitidosEnLaExplotacionComunitaria 6 = 1 := by decide
example : trabajadoresIndefinidosPermitidosEnLaExplotacionComunitaria 20 = 4 := by decide

/-- [LRC 8.3 y 10.2] La excepción de los dos trabajadores del art. 8.3 solo juega cuando hay entre
seis y diez socios y no alcanza a las cooperativas de explotación comunitaria de la tierra. -/
theorem laExcepcionDeDosTrabajadoresSoloAlcanzaAlTrabajoAsociado :
    trabajadoresIndefinidosPermitidos 8 = 2 ∧
      trabajadoresIndefinidosPermitidosEnLaExplotacionComunitaria 8 = 1 := by
  decide

/-- [LRC 8] Requisitos de las Cooperativas de Trabajo Asociado. -/
structure RequisitosDeTrabajoAsociado where
  /-- [LRC 8.1] Asocia a personas físicas que prestan su trabajo personal en la cooperativa para
  producir en común bienes y servicios para terceros. -/
  asociaPersonasFisicasQuePrestanTrabajo : Bool := true
  /-- [LRC 8.2] Importe medio de las retribuciones totales de los socios, en porcentaje de la media
  de las retribuciones normales del mismo sector de actividad. -/
  retribucionesSobreLaMediaDelSector : Porcentaje := 100
  /-- [LRC 8.3] Número de socios. -/
  socios : Nat := 10
  /-- [LRC 8.3] Trabajadores asalariados con contrato por tiempo indefinido. -/
  trabajadoresConContratoIndefinido : Nat := 0
  /-- [LRC 8.3, párrafo 3.º] Jornadas legales de los demás trabajadores por cuenta ajena, en
  porcentaje del total de jornadas legales de los socios. -/
  jornadasDeOtrosAsalariadosSobreLasDeLosSocios : Porcentaje := 0
  /-- [LRC 8.4] Adopta la forma de trabajo asociado conforme a sus estatutos. -/
  adoptaLaFormaDeTrabajoAsociado : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 8] ¿Cumple la cooperativa los requisitos del artículo 8?
Interpretación: la asimilación del apartado 4 determina la clase —cualquier cooperativa que adopte
la forma de trabajo asociado— pero no dispensa de los requisitos de los apartados 1 a 3, porque el
precepto le aplica «las disposiciones correspondientes a esta clase de cooperativas».
Caso: una cooperativa que adopta la forma de trabajo asociado con retribuciones del 250 por 100 de la
media del sector no es especialmente protegida: la asimilación no sustituye el límite del apartado 2.
Fuente: texto del art. 8.4 de la Ley 20/1990: «se asimilará ... resultándole de aplicación las
disposiciones correspondientes a esta clase de cooperativas». -/
def RequisitosDeTrabajoAsociado.seCumplen (r : RequisitosDeTrabajoAsociado) : Bool :=
  (r.asociaPersonasFisicasQuePrestanTrabajo || r.adoptaLaFormaDeTrabajoAsociado) &&
    r.retribucionesSobreLaMediaDelSector ≤ 200 &&
    r.trabajadoresConContratoIndefinido ≤ trabajadoresIndefinidosPermitidos r.socios &&
    r.jornadasDeOtrosAsalariadosSobreLasDeLosSocios ≤ 25

/-- [LRC 9] Requisitos de las Cooperativas Agroalimentarias. -/
structure RequisitosAgrarios where
  /-- [LRC 9.1] Asocia a titulares de explotaciones agrícolas, forestales, ganaderas o mixtas
  situadas dentro del ámbito geográfico estatutario. -/
  asociaTitularesDeExplotacionesDelAmbito : Bool := true
  /-- [LRC 9.2.a)] Porcentaje que la cesión a terceros no socios representa sobre el total de las
  operaciones de venta del ejercicio. -/
  cesionATercerosSobreLasVentas : Porcentaje := 0
  /-- [LRC 9.2.b)] Porcentaje que los productos de otras explotaciones representan sobre el importe
  obtenido por los productos propios. -/
  productosAjenosSobreLosProductosPropios : Porcentaje := 0
  /-- [LRC 9.3] Base imponible del Impuesto sobre Bienes Inmuebles de los bienes rústicos del socio
  con mayor base imponible. -/
  baseImponibleRusticaDelSocioConMayorBase : Centimos := 0
  /-- [LRC 9.3] Porcentaje de socios que superan los 95.000 euros de base imponible rústica. -/
  porcentajeDeSociosQueSuperanElLimite : Porcentaje := 0
  /-- [LRC 9.3, párrafo 5.º] Porcentaje que el exceso conjunto de esos socios representa sobre las
  magnitudes de los restantes. -/
  excesoConjuntoSobreElResto : Porcentaje := 0
  /-- [LRC 9.3, párrafo 3.º] En las de comercialización y transformación de productos ganaderos, el
  volumen de ventas o entregas de cada socio no supera el límite del Impuesto sobre la Renta de las
  Personas Físicas para el régimen de estimación objetiva. -/
  ventasDeLosSociosGanaderosDentroDelLimiteDelIRPF : Bool := true
  deriving Repr, DecidableEq

/-- [LRC 9.3] Límite de la base imponible del Impuesto sobre Bienes Inmuebles de los bienes rústicos
de cada socio, en céntimos de euro. -/
def limiteDeLaBaseImponibleRusticaDelSocio : Centimos := euros 95000

/-- [LRC 9.3] Porcentaje máximo de socios que pueden superar el límite de base imponible rústica sin
incumplir el requisito. -/
def porcentajeDeSociosQuePuedenSuperarElLimite : Porcentaje := 30

/-- [LRC 9] ¿Cumple la cooperativa los requisitos del artículo 9?
Simplificación: el requisito del apartado 3 se comprueba por la base imponible del socio con mayor
base y por el porcentaje de socios que superan los 95.000 euros, que es como el precepto permite
incumplirlo sin perder la condición.
Caso: una cooperativa con un socio de 120.000 euros de base imponible rústica y un 20 por ciento de
socios por encima del límite cumple el requisito del apartado 3; con el 40 por ciento de los socios
por encima del límite, no.
Fuente: texto del art. 9.3 de la Ley 20/1990: «No se incumplirá este requisito cuando un número de
socios que no sobrepase el 30 por ciento del total ... supere el valor indicado». -/
def RequisitosAgrarios.seCumplen (r : RequisitosAgrarios) : Bool :=
  r.asociaTitularesDeExplotacionesDelAmbito &&
    r.cesionATercerosSobreLasVentas ≤ 50 &&
    r.productosAjenosSobreLosProductosPropios ≤ 50 &&
    (r.baseImponibleRusticaDelSocioConMayorBase ≤ limiteDeLaBaseImponibleRusticaDelSocio ∨
      r.porcentajeDeSociosQueSuperanElLimite ≤ porcentajeDeSociosQuePuedenSuperarElLimite) &&
    r.excesoConjuntoSobreElResto ≤ 30 &&
    r.ventasDeLosSociosGanaderosDentroDelLimiteDelIRPF

/-- [LRC 10] Requisitos de las Cooperativas de Explotación Comunitaria de la Tierra. -/
structure RequisitosDeExplotacionComunitaria where
  /-- [LRC 10.1] Los socios son personas físicas titulares de derechos de uso y aprovechamiento de
  tierras u otros bienes inmuebles susceptibles de explotación agraria que los ceden a la
  cooperativa, presten o no su trabajo en ella. -/
  sociosTitularesDeDerechosDeUsoYAprovechamiento : Bool := true
  /-- [LRC 10.2] Número de socios trabajadores. -/
  sociosTrabajadores : Nat := 5
  /-- [LRC 10.2] Trabajadores asalariados con contrato por tiempo indefinido. -/
  trabajadoresConContratoIndefinido : Nat := 0
  /-- [LRC 10.2] Jornadas de los demás trabajadores por cuenta ajena, en porcentaje del total de
  jornadas de los socios trabajadores. -/
  jornadasDeOtrosAsalariadosSobreLasDeLosSociosTrabajadores : Porcentaje := 0
  /-- [LRC 10.3] Porcentaje que los productos de explotaciones ajenas representan sobre el precio de
  mercado de los productos de la actividad de la cooperativa. -/
  productosAjenosSobreElPrecioDeMercadoDeLosPropios : Porcentaje := 0
  /-- [LRC 10.4] Total de las bases imponibles del Impuesto sobre Bienes Inmuebles de los bienes
  rústicos de la cooperativa, en pesetas. -/
  baseImponibleRusticaTotal : Pesetas := 0
  /-- [LRC 10.4] Número de socios, trabajadores y cedentes de derechos de explotación. -/
  numeroDeSocios : Nat := 5
  /-- [LRC 10.5] Cesión del socio que más cede, en céntimos de euro. -/
  cesionDelSocioQueMasCede : Centimos := 0
  /-- [LRC 10.5] Valor total de los bienes integrados en la explotación, en céntimos de euro. -/
  valorTotalIntegrado : Centimos := 0
  /-- [LRC 10.5] El socio que más cede es un ente público o una sociedad en cuyo capital participan
  mayoritariamente los entes públicos. -/
  elSocioQueMasCedeEsUnEntePublico : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 10.5] Tercio del valor total de los bienes integrados: el límite de la cesión de un solo
socio. -/
def limiteDeLaCesionDeUnSocio (valorTotalIntegrado : Centimos) : Centimos := valorTotalIntegrado / 3

/-- [LRC 10.4] Límite por socio de la base imponible rústica, en pesetas. La Ley lo mantiene en
pesetas sin actualizar.
Interpretación: la cifra se computa en pesetas, sin convertir a euros, porque el texto consolidado
sigue expresándola en pesetas y no la ha actualizado.
Caso: una cooperativa de diez socios con 70.000.000 de pesetas de base imponible rústica tiene
7.000.000 por socio y supera el límite; con 60.000.000 tiene 6.000.000 y lo respeta.
Fuente: texto del art. 10.4 de la Ley 20/1990: «no exceda de 6.500.000 pesetas». -/
def limiteDeLaBaseImponibleRusticaPorSocio : Pesetas := 6500000

/-- [LRC 10] ¿Cumple la cooperativa los requisitos del artículo 10? -/
def RequisitosDeExplotacionComunitaria.seCumplen
    (r : RequisitosDeExplotacionComunitaria) : Bool :=
  r.sociosTitularesDeDerechosDeUsoYAprovechamiento &&
    r.trabajadoresConContratoIndefinido ≤
      trabajadoresIndefinidosPermitidosEnLaExplotacionComunitaria r.sociosTrabajadores &&
    r.jornadasDeOtrosAsalariadosSobreLasDeLosSociosTrabajadores ≤ 40 &&
    r.productosAjenosSobreElPrecioDeMercadoDeLosPropios ≤ 5 &&
    r.baseImponibleRusticaTotal ≤ limiteDeLaBaseImponibleRusticaPorSocio * r.numeroDeSocios &&
    (r.elSocioQueMasCedeEsUnEntePublico ||
      r.cesionDelSocioQueMasCede ≤ limiteDeLaCesionDeUnSocio r.valorTotalIntegrado)

/-- [LRC 11] Requisitos de las Cooperativas del Mar. -/
structure RequisitosDelMar where
  /-- [LRC 11.1] Asocia a personas físicas pescadores, armadores, titulares de viveros de algas o de
  cetáreas, mariscadores, concesionarios de explotaciones de pesca y, en general, titulares de
  explotaciones dedicadas a actividades pesqueras. -/
  asociaTitularesDeExplotacionesPesqueras : Bool := true
  /-- [LRC 11.2] Porcentaje que el total de las ventas o entregas de los socios que superan el límite
  del Impuesto sobre la Renta de las Personas Físicas representa sobre las de los restantes. -/
  ventasDeLosSociosQueSuperanElLimiteSobreElResto : Porcentaje := 0
  /-- [LRC 11.3.a)] Los productos con destino a las explotaciones propias o de los socios no se ceden
  a terceros no socios, salvo remanentes ordinarios o circunstancias no imputables. -/
  cesionATercerosSoloEnRemanentesOCircunstanciasNoImputables : Bool := true
  /-- [LRC 11.3.b)] Porcentaje que los productos de otras explotaciones representan sobre el precio de
  mercado de los productos propios. -/
  productosAjenosSobreElPrecioDeMercadoDeLosPropios : Porcentaje := 0
  /-- [LRC 11.3.b)] Los estatutos prevén el límite del 40 por 100 en lugar del 5 por 100. -/
  losEstatutosPrevenElLimiteDel40 : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 11.3.b)] Límite aplicable a los productos de otras explotaciones: el 5 por 100 del precio de
mercado de los propios, o el 40 por 100 si los estatutos lo prevén. -/
def limiteDeLosProductosAjenos (losEstatutosPrevenElLimiteDel40 : Bool) : Porcentaje :=
  if losEstatutosPrevenElLimiteDel40 then 40 else 5

/-- [LRC 11] ¿Cumple la cooperativa los requisitos del artículo 11? -/
def RequisitosDelMar.seCumplen (r : RequisitosDelMar) : Bool :=
  r.asociaTitularesDeExplotacionesPesqueras &&
    r.ventasDeLosSociosQueSuperanElLimiteSobreElResto ≤ 30 &&
    r.cesionATercerosSoloEnRemanentesOCircunstanciasNoImputables &&
    r.productosAjenosSobreElPrecioDeMercadoDeLosPropios ≤
      limiteDeLosProductosAjenos r.losEstatutosPrevenElLimiteDel40

/-- [LRC 12] Requisitos de las Cooperativas de Consumidores y Usuarios. -/
structure RequisitosDeConsumidoresYUsuarios where
  /-- [LRC 12.1] Asocia a personas físicas para procurarles, en las mejores condiciones de calidad,
  información y precio, bienes cuya entrega no esté gravada en el Impuesto sobre el Valor Añadido al
  tipo incrementado. -/
  procuraBienesNoGravadosAlTipoIncrementado : Bool := true
  /-- [LRC 12.2] Media de las retribuciones totales de los socios de trabajo, retornos incluidos, en
  porcentaje de la media del sector: el límite es el del art. 8.2. -/
  retribucionesDeLosSociosDeTrabajoSobreLaMediaDelSector : Porcentaje := 100
  /-- [LRC 12.3] Porcentaje que las ventas a personas no asociadas representan sobre el total. -/
  ventasANoAsociadosSobreElTotal : Porcentaje := 0
  /-- [LRC 12.3] Los estatutos prevén el límite del 50 por 100 en lugar del 10 por 100. -/
  losEstatutosPrevenElLimiteDel50 : Bool := false
  /-- [LRC 12.4] Número de socios de trabajo. -/
  sociosDeTrabajo : Nat := 0
  /-- [LRC 12.4] Número de socios de consumo. -/
  sociosDeConsumo : Nat := 0
  /-- [LRC 12.4] Respecto de los socios de trabajo se cumple el art. 8.3. -/
  seCumpleElArticulo8_3RespectoDeLosSociosDeTrabajo : Bool := true
  deriving Repr, DecidableEq

/-- [LRC 12.3] Límite aplicable a las ventas a personas no asociadas: el 10 por 100 del total, o el
50 por 100 si los estatutos lo prevén. -/
def limiteDeLasVentasANoAsociados (losEstatutosPrevenElLimiteDel50 : Bool) : Porcentaje :=
  if losEstatutosPrevenElLimiteDel50 then 50 else 10

/-- [LRC 12.4] Las cooperativas con un mínimo de 30 socios de trabajo y al menos 50 socios de consumo
por cada socio de trabajo no están sujetas a las limitaciones del apartado 3 ni a la del art.
13.10. -/
def RequisitosDeConsumidoresYUsuarios.noLeAlcanzanLasLimitaciones
    (r : RequisitosDeConsumidoresYUsuarios) : Bool :=
  30 ≤ r.sociosDeTrabajo && 50 * r.sociosDeTrabajo ≤ r.sociosDeConsumo &&
    r.seCumpleElArticulo8_3RespectoDeLosSociosDeTrabajo

/-- [LRC 12] ¿Cumple la cooperativa los requisitos del artículo 12? -/
def RequisitosDeConsumidoresYUsuarios.seCumplen
    (r : RequisitosDeConsumidoresYUsuarios) : Bool :=
  r.procuraBienesNoGravadosAlTipoIncrementado &&
    r.retribucionesDeLosSociosDeTrabajoSobreLaMediaDelSector ≤ 200 &&
    (r.noLeAlcanzanLasLimitaciones ||
      r.ventasANoAsociadosSobreElTotal ≤
        limiteDeLasVentasANoAsociados r.losEstatutosPrevenElLimiteDel50)

/-- [LRC 12 bis] Requisitos de las Cooperativas de Viviendas. -/
structure RequisitosDeViviendas where
  /-- [LRC 12 bis.1] Asocia a personas físicas con la finalidad de proveerles, a precio de coste,
  vivienda para residencia habitual en régimen de uso derivado de la relación societaria. -/
  proveeViviendaHabitualAPrecioDeCoste : Bool := true
  /-- [LRC 12 bis.2] Puede transmitir a sus socios la propiedad o algún derecho real sobre las fincas
  o partes de ellas. -/
  puedeTransmitirLaPropiedad : Bool := true
  /-- [LRC 12 bis.3] Aportaciones al capital y otras retornables, en porcentaje de los gastos de
  promoción de la vivienda. -/
  aportacionesSobreLosGastosDePromocion : Porcentaje := 0
  /-- [LRC 12 bis.4] Recoge en sus estatutos las menciones de las letras a) a d) de la disposición
  adicional primera de la Ley 27/1999, de 16 de julio. -/
  recogeLasMencionesDeLaDisposicionAdicionalPrimeraDeLaLey27_1999 : Bool := true
  /-- [LRC 12 bis, párrafo 3.º] Votos de las personas jurídicas sin ánimo de lucro, en porcentaje del
  total de votos sociales. -/
  votosDeLasPersonasJuridicasSinAnimoDeLucro : Porcentaje := 0
  deriving Repr, DecidableEq

/-- [LRC 12 bis] ¿Cumple la cooperativa los requisitos del artículo 12 bis? -/
def RequisitosDeViviendas.seCumplen (r : RequisitosDeViviendas) : Bool :=
  r.proveeViviendaHabitualAPrecioDeCoste && !r.puedeTransmitirLaPropiedad &&
    r.aportacionesSobreLosGastosDePromocion ≤ 20 &&
    r.recogeLasMencionesDeLaDisposicionAdicionalPrimeraDeLaLey27_1999 &&
    r.votosDeLasPersonasJuridicasSinAnimoDeLucro ≤ 5

example : RequisitosDeViviendas.seCumplen {} = false := by decide
example : RequisitosDeViviendas.seCumplen { puedeTransmitirLaPropiedad := false } = true := by
  decide
example : RequisitosDeViviendas.seCumplen
    { puedeTransmitirLaPropiedad := false, aportacionesSobreLosGastosDePromocion := 25 } =
    false := by decide
example : RequisitosDeTrabajoAsociado.seCumplen {} = true := by decide
example : RequisitosDeTrabajoAsociado.seCumplen
    { retribucionesSobreLaMediaDelSector := 250 } = false := by decide
example : RequisitosDeTrabajoAsociado.seCumplen
    { trabajadoresConContratoIndefinido := 1, socios := 4 } = true := by decide
example : RequisitosDeTrabajoAsociado.seCumplen
    { trabajadoresConContratoIndefinido := 1, socios := 5 } = true := by decide
example : RequisitosDeTrabajoAsociado.seCumplen
    { trabajadoresConContratoIndefinido := 3, socios := 12 } = false := by decide
example : RequisitosAgrarios.seCumplen { cesionATercerosSobreLasVentas := 50 } = true := by decide
example : RequisitosAgrarios.seCumplen { cesionATercerosSobreLasVentas := 51 } = false := by decide
example : RequisitosAgrarios.seCumplen
    { baseImponibleRusticaDelSocioConMayorBase := euros 120000,
      porcentajeDeSociosQueSuperanElLimite := 40 } = false := by decide
example : RequisitosAgrarios.seCumplen
    { baseImponibleRusticaDelSocioConMayorBase := euros 120000,
      porcentajeDeSociosQueSuperanElLimite := 30 } = true := by decide
example : RequisitosDelMar.seCumplen
    { productosAjenosSobreElPrecioDeMercadoDeLosPropios := 6 } = false := by decide
example : RequisitosDelMar.seCumplen
    { productosAjenosSobreElPrecioDeMercadoDeLosPropios := 6,
      losEstatutosPrevenElLimiteDel40 := true } = true := by decide
example : RequisitosDeConsumidoresYUsuarios.seCumplen
    { ventasANoAsociadosSobreElTotal := 11 } = false := by decide
example : RequisitosDeConsumidoresYUsuarios.seCumplen
    { ventasANoAsociadosSobreElTotal := 11, losEstatutosPrevenElLimiteDel50 := true } = true := by
  decide
example : RequisitosDeConsumidoresYUsuarios.seCumplen
    { ventasANoAsociadosSobreElTotal := 90, sociosDeTrabajo := 30, sociosDeConsumo := 1500 } =
    true := by decide
example : RequisitosDeExplotacionComunitaria.seCumplen {} = true := by decide
example : RequisitosDeExplotacionComunitaria.seCumplen
    { productosAjenosSobreElPrecioDeMercadoDeLosPropios := 6 } = false := by decide
example : RequisitosDeExplotacionComunitaria.seCumplen
    { baseImponibleRusticaTotal := 6500000, numeroDeSocios := 1 } = true := by decide
example : RequisitosDeExplotacionComunitaria.seCumplen
    { baseImponibleRusticaTotal := 34000000, numeroDeSocios := 5 } = false := by decide

/-- [LRC 8 a 12 bis] Requisitos cuya acreditación corresponde a cada clase de cooperativa. -/
inductive Requisitos where
  /-- [LRC 8] Requisitos de las Cooperativas de Trabajo Asociado. -/
  | deTrabajoAsociado (r : RequisitosDeTrabajoAsociado)
  /-- [LRC 9] Requisitos de las Cooperativas Agroalimentarias. -/
  | agrarios (r : RequisitosAgrarios)
  /-- [LRC 10] Requisitos de las Cooperativas de Explotación Comunitaria de la Tierra. -/
  | deExplotacionComunitaria (r : RequisitosDeExplotacionComunitaria)
  /-- [LRC 11] Requisitos de las Cooperativas del Mar. -/
  | delMar (r : RequisitosDelMar)
  /-- [LRC 12] Requisitos de las Cooperativas de Consumidores y Usuarios. -/
  | deConsumidoresYUsuarios (r : RequisitosDeConsumidoresYUsuarios)
  /-- [LRC 12 bis] Requisitos de las Cooperativas de Viviendas. -/
  | deViviendas (r : RequisitosDeViviendas)
  /-- No se acredita ningún requisito. -/
  | noAcreditados
  deriving Repr, DecidableEq

/-- [LRC 8 a 12 bis] Clase de cooperativa cuyos requisitos acredita esta declaración. -/
def Requisitos.claseQueAcreditan : Requisitos → Option ClaseDeCooperativa
  | .deTrabajoAsociado _ => some .trabajoAsociado
  | .agrarios _ => some .agraria
  | .deExplotacionComunitaria _ => some .explotacionComunitariaDeLaTierra
  | .delMar _ => some .delMar
  | .deConsumidoresYUsuarios _ => some .consumidoresYUsuarios
  | .deViviendas _ => some .viviendas
  | .noAcreditados => none

/-- [LRC 8 a 12 bis] ¿Se cumplen los requisitos acreditados? -/
def Requisitos.seCumplen : Requisitos → Bool
  | .deTrabajoAsociado r => r.seCumplen
  | .agrarios r => r.seCumplen
  | .deExplotacionComunitaria r => r.seCumplen
  | .delMar r => r.seCumplen
  | .deConsumidoresYUsuarios r => r.seCumplen
  | .deViviendas r => r.seCumplen
  | .noAcreditados => false

example : Requisitos.noAcreditados.claseQueAcreditan = none := by decide
example : (Requisitos.deTrabajoAsociado {}).claseQueAcreditan = some .trabajoAsociado := by decide
example : Requisitos.noAcreditados.seCumplen = false := by decide

/-! ## Causas de pérdida de la condición de cooperativa fiscalmente protegida (art. 13) -/

/-- [LRC 13] Causas de pérdida de la condición de cooperativa fiscalmente protegida, en el orden de
los dieciséis apartados del artículo. -/
inductive CausaDePerdida where
  /-- [LRC 13.1] No efectuar las dotaciones al Fondo de Reserva Obligatorio y al de Educación y
  Promoción en los supuestos, condiciones y por la cuantía exigidos. -/
  | noDotarElFondoDeReservaYElDeEducacionYPromocion
  /-- [LRC 13.2] Repartir entre los socios los Fondos de Reserva irrepartibles y el activo sobrante
  de la liquidación. -/
  | repartirLosFondosDeReservaYElActivoSobrante
  /-- [LRC 13.3] Aplicar cantidades del Fondo de Educación y Promoción a finalidades distintas de
  las previstas por la Ley. -/
  | aplicarElFondoDeEducacionYPromocionAOtrasFinalidades
  /-- [LRC 13.4] Incumplir las normas reguladoras del destino del resultado de la regularización del
  balance o de la actualización de las aportaciones al capital social. -/
  | incumplirElDestinoDelResultadoDeLaRegularizacionODeLaActualizacion
  /-- [LRC 13.5] Retribuir las aportaciones al capital social con intereses superiores a los máximos
  autorizados, o superar tales límites en el abono de intereses por demora en el reembolso o por los
  retornos devengados e incorporados a un Fondo Especial. -/
  | retribuirLasAportacionesPorEncimaDeLosMaximos
  /-- [LRC 13.6] Acreditar los retornos sociales en proporción distinta a las entregas, actividades
  o servicios realizados con la cooperativa, o distribuirlos a terceros no socios. -/
  | acreditarLosRetornosEnProporcionDistinta
  /-- [LRC 13.7] No imputar las pérdidas del ejercicio o imputarlas vulnerando las normas de la Ley,
  los Estatutos o los acuerdos de la Asamblea general. -/
  | noImputarLasPerdidasConformeALasNormas
  /-- [LRC 13.8] Exceder las aportaciones al capital social de los socios o asociados los límites
  legales autorizados. -/
  | excederLosLimitesDeLasAportaciones
  /-- [LRC 13.9] Participar en el capital social de entidades no cooperativas por encima del 10 por
  100 —40 por 100 si realizan actividades preparatorias, complementarias o subordinadas— o superar
  el conjunto de las participaciones el 50 por 100 de los recursos propios. -/
  | participarEnEntidadesNoCooperativasPorEncimaDelLimite
  /-- [LRC 13.10] Realizar operaciones cooperativizadas con terceros no socios fuera de los casos
  permitidos, incumplir las normas de contabilización separada o del destino al Fondo de Reserva
  Obligatorio, o superar el volumen de operaciones con terceros el 50 por 100 del total. -/
  | realizarOperacionesConTercerosNoSociosFueraDeLosCasosPermitidos
  /-- [LRC 13.11] Emplear trabajadores asalariados en número superior al autorizado en las normas
  legales. -/
  | emplearMasTrabajadoresAsalariadosQueLosAutorizados
  /-- [LRC 13.12] Tener un número de socios inferior al previsto en las normas legales sin
  restablecerlo en el plazo de seis meses. -/
  | tenerMenosSociosQueLosPrevistosSinRestablecerlos
  /-- [LRC 13.13] Reducir el capital social por debajo de la cifra mínima estatutaria sin
  restablecerlo en el plazo de seis meses. -/
  | reducirElCapitalPorDebajoDeLaCifraMinimaEstatutaria
  /-- [LRC 13.14] Paralizar la actividad cooperativizada o dejar inactivos los órganos sociales
  durante dos años sin causa justificada. -/
  | paralizarLaActividadDuranteDosAnios
  /-- [LRC 13.15] Concluir la empresa que constituye el objeto o la imposibilidad manifiesta de
  desarrollar la actividad cooperativizada. -/
  | concluirLaEmpresaOImposibilidadManifiesta
  /-- [LRC 13.16] No realizar la auditoría externa en los casos señalados en las normas legales. -/
  | noRealizarLaAuditoriaExternaCuandoProcede
  deriving Repr, DecidableEq

/-- [LRC 13] Número de apartado que tipifica la causa. -/
def CausaDePerdida.apartado : CausaDePerdida → Nat
  | .noDotarElFondoDeReservaYElDeEducacionYPromocion => 1
  | .repartirLosFondosDeReservaYElActivoSobrante => 2
  | .aplicarElFondoDeEducacionYPromocionAOtrasFinalidades => 3
  | .incumplirElDestinoDelResultadoDeLaRegularizacionODeLaActualizacion => 4
  | .retribuirLasAportacionesPorEncimaDeLosMaximos => 5
  | .acreditarLosRetornosEnProporcionDistinta => 6
  | .noImputarLasPerdidasConformeALasNormas => 7
  | .excederLosLimitesDeLasAportaciones => 8
  | .participarEnEntidadesNoCooperativasPorEncimaDelLimite => 9
  | .realizarOperacionesConTercerosNoSociosFueraDeLosCasosPermitidos => 10
  | .emplearMasTrabajadoresAsalariadosQueLosAutorizados => 11
  | .tenerMenosSociosQueLosPrevistosSinRestablecerlos => 12
  | .reducirElCapitalPorDebajoDeLaCifraMinimaEstatutaria => 13
  | .paralizarLaActividadDuranteDosAnios => 14
  | .concluirLaEmpresaOImposibilidadManifiesta => 15
  | .noRealizarLaAuditoriaExternaCuandoProcede => 16

/-- [LRC 13] Las dieciséis causas del artículo, en el orden de sus apartados. -/
def lasDieciseisCausas : List CausaDePerdida :=
  [.noDotarElFondoDeReservaYElDeEducacionYPromocion, .repartirLosFondosDeReservaYElActivoSobrante,
   .aplicarElFondoDeEducacionYPromocionAOtrasFinalidades,
   .incumplirElDestinoDelResultadoDeLaRegularizacionODeLaActualizacion,
   .retribuirLasAportacionesPorEncimaDeLosMaximos, .acreditarLosRetornosEnProporcionDistinta,
   .noImputarLasPerdidasConformeALasNormas, .excederLosLimitesDeLasAportaciones,
   .participarEnEntidadesNoCooperativasPorEncimaDelLimite,
   .realizarOperacionesConTercerosNoSociosFueraDeLosCasosPermitidos,
   .emplearMasTrabajadoresAsalariadosQueLosAutorizados,
   .tenerMenosSociosQueLosPrevistosSinRestablecerlos,
   .reducirElCapitalPorDebajoDeLaCifraMinimaEstatutaria, .paralizarLaActividadDuranteDosAnios,
   .concluirLaEmpresaOImposibilidadManifiesta, .noRealizarLaAuditoriaExternaCuandoProcede]

/-- [LRC 13] Son dieciséis causas distintas, una por apartado, del 1 al 16. -/
theorem lasDieciseisCausasSonDistintasYNumeradas :
    lasDieciseisCausas.map CausaDePerdida.apartado = (List.range 16).map (· + 1) := by
  decide

/-- [LRC 13.9] Participación de la cooperativa en el capital social de entidades no cooperativas. -/
structure ParticipacionesEnEntidadesNoCooperativas where
  /-- [LRC 13.9] Porcentaje máximo que la participación en una misma entidad representa sobre su
  capital social. -/
  porcentajeMaximoEnUnaEntidad : PuntosBasicos := 0
  /-- [LRC 13.9] La entidad participada realiza actividades preparatorias, complementarias o
  subordinadas a las de la propia cooperativa. -/
  laEntidadRealizaActividadesPreparatorias : Bool := false
  /-- [LRC 13.9, párrafo 2.º] Porcentaje que el conjunto de las participaciones representa sobre los
  recursos propios de la cooperativa. -/
  porcentajeConjuntoSobreLosRecursosPropios : PuntosBasicos := 0
  /-- [LRC 13.9, párrafo 3.º] El Ministerio de Economía y Hacienda autorizó la participación. -/
  autorizadaPorElMinisterio : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 13.9] Límite de la participación en una entidad no cooperativa: el 10 por 100, o el 40 por
100 cuando la entidad realiza actividades preparatorias, complementarias o subordinadas. -/
def limiteDeParticipacionEnUnaEntidad
    (p : ParticipacionesEnEntidadesNoCooperativas) : PuntosBasicos :=
  if p.laEntidadRealizaActividadesPreparatorias then 4000 else 1000

/-- [LRC 13.9] Límite conjunto de las participaciones sobre los recursos propios: el 50 por 100. -/
def limiteConjuntoDeLasParticipaciones : PuntosBasicos := 5000

/-- [LRC 13.9] ¿Incurre la cooperativa en la causa del apartado 9? Los límites se superan en sentido
estricto: «superior al 10 por 100», «podrá alcanzar el 40 por 100», «no podrá superar el 50 por
100». La autorización del Ministerio levanta siempre el límite por entidad y, según el criterio,
también el conjunto. -/
def ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
    (p : ParticipacionesEnEntidadesNoCooperativas) (c : Criterios := {}) : Bool :=
  (p.porcentajeMaximoEnUnaEntidad > limiteDeParticipacionEnUnaEntidad p &&
      !p.autorizadaPorElMinisterio) ||
    (p.porcentajeConjuntoSobreLosRecursosPropios > limiteConjuntoDeLasParticipaciones &&
      !(p.autorizadaPorElMinisterio && c.laAutorizacionDelMinisterioAlcanzaAlLimiteConjuntoDel50))

example : limiteDeParticipacionEnUnaEntidad {} = 1000 := by decide
example : limiteDeParticipacionEnUnaEntidad { laEntidadRealizaActividadesPreparatorias := true } =
    4000 := by decide
example : ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
    { porcentajeMaximoEnUnaEntidad := 1000 } = false := by decide
example : ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
    { porcentajeMaximoEnUnaEntidad := 1001 } = true := by decide
example : ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
    { porcentajeMaximoEnUnaEntidad := 3000 } = true := by decide
example : ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
    { porcentajeMaximoEnUnaEntidad := 3000, laEntidadRealizaActividadesPreparatorias := true } =
    false := by decide
example : ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
    { porcentajeConjuntoSobreLosRecursosPropios := 5001 } = true := by decide
example : ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
    { porcentajeMaximoEnUnaEntidad := 4000, laEntidadRealizaActividadesPreparatorias := true,
      porcentajeConjuntoSobreLosRecursosPropios := 6000,
      autorizadaPorElMinisterio := true } = false := by decide

/-- [LRC 13.10] Operaciones cooperativizadas con terceros no socios. -/
structure OperacionesConTercerosNoSocios where
  /-- [LRC 13.10] Volumen de operaciones con terceros no socios. -/
  volumenConTercerosNoSocios : Centimos := 0
  /-- [LRC 13.10] Total de las operaciones de la cooperativa, sin contar los ingresos asimilados a las
  operaciones con socios. -/
  volumenTotalDeLaCooperativa : Centimos := 0
  /-- [LRC 13.10, párrafo 3.º] Ingresos de las secciones de crédito procedentes de cooperativas de
  crédito, inversiones en fondos públicos y valores emitidos por empresas públicas, que se asimilan a
  las operaciones con socios. -/
  ingresosAsimiladosALasOperacionesConSocios : Centimos := 0
  /-- [LRC 13.10] Las operaciones se realizaron dentro de los casos permitidos en las leyes. -/
  dentroDeLosCasosPermitidosPorLasLeyes : Bool := true
  /-- [LRC 13.10] Se llevó contabilidad separada de las operaciones y se destinó su resultado al Fondo
  de Reserva Obligatorio. -/
  contabilidadSeparadaYDestinoAlFondoDeReserva : Bool := true
  /-- [LRC 12.4 y 14] El límite del 50 por 100 no es aplicable a esta cooperativa: la excepción de la
  cooperativa de consumidores del art. 12.4 o la autorización por circunstancias excepcionales del
  art. 14. -/
  elLimiteDel50NoLeEsAplicable : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 13.10] Porcentaje que el volumen de operaciones con terceros no socios representa sobre el
total de las operaciones de la cooperativa, computando como operaciones con socios los ingresos
asimilados.
Simplificación: `volumenTotalDeLaCooperativa` es el total sin los ingresos asimilados, que se suman
porque el párrafo tercero los computa como operaciones con socios.
Caso: una cooperativa con 60 de operaciones con terceros y 100 de total está en el 60 por ciento;
con 20 de ingresos asimilados de su sección de crédito, en el 50 y no supera el límite.
Fuente: texto del art. 13.10, párrafos segundo y tercero, de la Ley 20/1990. -/
def OperacionesConTercerosNoSocios.porcentajeConTercerosNoSocios
    (o : OperacionesConTercerosNoSocios) : Porcentaje :=
  let total := o.volumenTotalDeLaCooperativa + o.ingresosAsimiladosALasOperacionesConSocios
  if total = 0 then 0 else o.volumenConTercerosNoSocios * 100 / total

/-- [LRC 13.10] ¿Incurre la cooperativa en la causa del apartado 10? -/
def OperacionesConTercerosNoSocios.incurreEnLaCausa (o : OperacionesConTercerosNoSocios) : Bool :=
  !o.dentroDeLosCasosPermitidosPorLasLeyes || !o.contabilidadSeparadaYDestinoAlFondoDeReserva ||
    (!o.elLimiteDel50NoLeEsAplicable && o.porcentajeConTercerosNoSocios > 50)

example : OperacionesConTercerosNoSocios.porcentajeConTercerosNoSocios
    { volumenConTercerosNoSocios := euros 60, volumenTotalDeLaCooperativa := euros 100 } = 60 := by
  decide
example : OperacionesConTercerosNoSocios.porcentajeConTercerosNoSocios
    { volumenConTercerosNoSocios := euros 60, volumenTotalDeLaCooperativa := euros 100,
      ingresosAsimiladosALasOperacionesConSocios := euros 20 } = 50 := by decide
example : OperacionesConTercerosNoSocios.incurreEnLaCausa
    { volumenConTercerosNoSocios := euros 60, volumenTotalDeLaCooperativa := euros 100 } = true := by
  decide
example : OperacionesConTercerosNoSocios.incurreEnLaCausa
    { volumenConTercerosNoSocios := euros 50, volumenTotalDeLaCooperativa := euros 100 } = false := by
  decide
example : OperacionesConTercerosNoSocios.incurreEnLaCausa
    { volumenConTercerosNoSocios := euros 60, volumenTotalDeLaCooperativa := euros 100,
      elLimiteDel50NoLeEsAplicable := true } = false := by decide
example : OperacionesConTercerosNoSocios.incurreEnLaCausa
    { dentroDeLosCasosPermitidosPorLasLeyes := false } = true := by decide
example : OperacionesConTercerosNoSocios.incurreEnLaCausa
    { contabilidadSeparadaYDestinoAlFondoDeReserva := false } = true := by decide

/-- [LRC 13.10] Sin operaciones con terceros no socios no hay porcentaje que superar: el límite del
párrafo segundo no puede incumplirse. -/
theorem sinOperacionesConTercerosNoSeSuperaElLimite (o : OperacionesConTercerosNoSocios)
    (h : o.volumenConTercerosNoSocios = 0) : o.porcentajeConTercerosNoSocios = 0 := by
  simp [OperacionesConTercerosNoSocios.porcentajeConTercerosNoSocios, h]

/-- [LRC 13.10] La causa del apartado 10, por el exceso de volumen, exige superar el 50 por 100 y que
el límite sea aplicable: por debajo del 50 por 100 y con las demás exigencias cumplidas, no hay
causa. -/
theorem laCausaDel1310ExigeSuperarEl50 (o : OperacionesConTercerosNoSocios)
    (hdentro : o.dentroDeLosCasosPermitidosPorLasLeyes = true)
    (hcontabilidad : o.contabilidadSeparadaYDestinoAlFondoDeReserva = true)
    (hlimite : o.elLimiteDel50NoLeEsAplicable = false)
    (hporcentaje : o.porcentajeConTercerosNoSocios ≤ 50) : o.incurreEnLaCausa = false := by
  simp [OperacionesConTercerosNoSocios.incurreEnLaCausa, hdentro, hcontabilidad, hlimite,
    Nat.not_lt.mpr hporcentaje]

/-- [LRC 13.12] Número de socios de la cooperativa. -/
structure SociosDeLaCooperativa where
  /-- [LRC 13.12] Número de socios. -/
  numeroDeSocios : Nat := 5
  /-- [LRC 13.12] Número de socios previsto en las normas legales. -/
  numeroPrevistoEnLasNormasLegales : Nat := 1
  /-- [LRC 13.12] Meses transcurridos sin restablecer el número de socios. -/
  mesesSinRestablecerse : Nat := 0
  deriving Repr, DecidableEq

/-- [LRC 13.12 y 13.13] Plazo, en meses, para restablecer el número de socios o la cifra mínima de
capital social. -/
def plazoParaRestablecerElNumeroDeSociosOCapital : Nat := 6

/-- [LRC 13.12] ¿Incurre la cooperativa en la causa del apartado 12? -/
def SociosDeLaCooperativa.incurreEnLaCausa (s : SociosDeLaCooperativa) : Bool :=
  s.numeroDeSocios < s.numeroPrevistoEnLasNormasLegales &&
    plazoParaRestablecerElNumeroDeSociosOCapital ≤ s.mesesSinRestablecerse

/-- [LRC 13.13] Capital social de la cooperativa. -/
structure CapitalSocial where
  /-- [LRC 13.13] Importe del capital social. -/
  importe : Centimos := 0
  /-- [LRC 13.13] Cifra mínima establecida estatutariamente. -/
  cifraMinimaEstatutaria : Centimos := 0
  /-- [LRC 13.13] Meses transcurridos sin restablecer la cifra mínima. -/
  mesesSinRestablecerse : Nat := 0
  deriving Repr, DecidableEq

/-- [LRC 13.13] ¿Incurre la cooperativa en la causa del apartado 13? -/
def CapitalSocial.incurreEnLaCausa (k : CapitalSocial) : Bool :=
  k.importe < k.cifraMinimaEstatutaria &&
    plazoParaRestablecerElNumeroDeSociosOCapital ≤ k.mesesSinRestablecerse

/-- [LRC 13.14] Paralización de la actividad cooperativizada o inactividad de los órganos sociales. -/
structure ParalizacionDeLaActividad where
  /-- [LRC 13.14] Meses de paralización o de inactividad. -/
  meses : Nat := 0
  /-- [LRC 13.14] Concurre causa justificada. -/
  causaJustificada : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 13.14] Duración, en meses, que ha de alcanzar la paralización o la inactividad: dos años. -/
def mesesDeParalizacionQueHacenPerderLaCondicion : Nat := 24

/-- [LRC 13.14] ¿Incurre la cooperativa en la causa del apartado 14? -/
def ParalizacionDeLaActividad.incurreEnLaCausa (p : ParalizacionDeLaActividad) : Bool :=
  mesesDeParalizacionQueHacenPerderLaCondicion ≤ p.meses && !p.causaJustificada

example : SociosDeLaCooperativa.incurreEnLaCausa
    { numeroDeSocios := 2, numeroPrevistoEnLasNormasLegales := 5, mesesSinRestablecerse := 5 } =
    false := by decide
example : SociosDeLaCooperativa.incurreEnLaCausa
    { numeroDeSocios := 2, numeroPrevistoEnLasNormasLegales := 5, mesesSinRestablecerse := 6 } =
    true := by decide
example : CapitalSocial.incurreEnLaCausa
    { importe := euros 1000, cifraMinimaEstatutaria := euros 3000, mesesSinRestablecerse := 6 } =
    true := by decide
example : ParalizacionDeLaActividad.incurreEnLaCausa { meses := 24 } = true := by decide
example : ParalizacionDeLaActividad.incurreEnLaCausa
    { meses := 24, causaJustificada := true } = false := by decide
example : ParalizacionDeLaActividad.incurreEnLaCausa { meses := 23 } = false := by decide

/-- [LRC 13.12] Cooperativa con un socio donde las normas legales exigen cinco, sin restablecerlo
durante seis meses. -/
def sociosPorDebajoDelMinimoDuranteSeisMeses : SociosDeLaCooperativa :=
  { numeroDeSocios := 1, numeroPrevistoEnLasNormasLegales := 5, mesesSinRestablecerse := 6 }

/-- [LRC 13.9] Participaciones del 60 por 100 de los recursos propios en entidades no cooperativas,
autorizadas por el Ministerio de Economía y Hacienda. -/
def participacionesDel60PorCientoAutorizadas : ParticipacionesEnEntidadesNoCooperativas :=
  { porcentajeConjuntoSobreLosRecursosPropios := 6000, autorizadaPorElMinisterio := true }

/-- [LRC 13.9] Participación del 30 por 100 en una entidad no cooperativa que no realiza actividades
preparatorias, complementarias ni subordinadas. -/
def participacionDel30PorCiento : ParticipacionesEnEntidadesNoCooperativas :=
  { porcentajeMaximoEnUnaEntidad := 3000 }

/-- [LRC 13.9] Participación del 30 por 100 en una entidad que realiza actividades preparatorias,
complementarias o subordinadas a las de la cooperativa. -/
def participacionDel30PorCientoEnUnaEntidadPreparatoria : ParticipacionesEnEntidadesNoCooperativas :=
  { porcentajeMaximoEnUnaEntidad := 3000, laEntidadRealizaActividadesPreparatorias := true }

/-- [LRC 13] Circunstancias de la cooperativa que pueden hacerle perder la condición de fiscalmente
protegida. Los campos se expresan en positivo —lo que la cooperativa hace bien—, de modo que el
incumplimiento es el valor `false` o la superación de un límite. -/
structure CircunstanciasDePerdida where
  /-- [LRC 13.1] Se efectuaron las dotaciones al Fondo de Reserva Obligatorio y al de Educación y
  Promoción en los supuestos, condiciones y cuantía exigidos. -/
  dotacionesAlFondoDeReservaYAlDeEducacionYPromocion : Bool := true
  /-- [LRC 13.2] Se respetó el carácter irrepartible de los Fondos de Reserva y el destino del activo
  sobrante de la liquidación. -/
  seRespetaronLosFondosIrrepartiblesYElActivoSobrante : Bool := true
  /-- [LRC 13.3] Las cantidades del Fondo de Educación y Promoción se aplicaron a las finalidades
  previstas por la Ley. -/
  elFondoDeEducacionYPromocionSeAplicoASusFinalidades : Bool := true
  /-- [LRC 13.4] Se cumplieron las normas sobre el destino del resultado de la regularización del
  balance y de la actualización de las aportaciones. -/
  seCumplioElDestinoDelResultadoDeLaRegularizacion : Bool := true
  /-- [LRC 13.5] Los intereses de las aportaciones y los de demora y de los retornos del Fondo
  Especial no superan los máximos autorizados. -/
  losInteresesNoSuperanLosMaximosAutorizados : Bool := true
  /-- [LRC 13.6] Los retornos se acreditaron en proporción a las entregas, actividades o servicios y
  no se distribuyeron a terceros no socios. -/
  losRetornosSeAcreditaronEnProporcionYNoATerceros : Bool := true
  /-- [LRC 13.7] Las pérdidas del ejercicio se imputaron conforme a la Ley, los Estatutos y los
  acuerdos de la Asamblea general. -/
  lasPerdidasSeImputaronConformeALasNormas : Bool := true
  /-- [LRC 13.8] Las aportaciones al capital social no exceden de los límites legales autorizados. -/
  lasAportacionesNoExcedenLosLimitesLegales : Bool := true
  /-- [LRC 13.9] Participaciones en entidades no cooperativas. -/
  participaciones : ParticipacionesEnEntidadesNoCooperativas := {}
  /-- [LRC 13.10] Operaciones cooperativizadas con terceros no socios. -/
  operacionesConTerceros : OperacionesConTercerosNoSocios := {}
  /-- [LRC 13.11] El número de trabajadores asalariados no excede del autorizado en las normas
  legales. -/
  trabajadoresAsalariadosDentroDelAutorizado : Bool := true
  /-- [LRC 13.12] Número de socios. -/
  socios : SociosDeLaCooperativa := {}
  /-- [LRC 13.13] Capital social. -/
  capital : CapitalSocial := {}
  /-- [LRC 13.14] Paralización de la actividad o inactividad de los órganos sociales. -/
  paralizacion : ParalizacionDeLaActividad := {}
  /-- [LRC 13.15] La empresa que constituye el objeto puede desarrollarse: no ha concluido ni hay
  imposibilidad manifiesta. -/
  puedeDesarrollarLaActividadCooperativizada : Bool := true
  /-- [LRC 13.16] Se realizó la auditoría externa en los casos señalados en las normas legales. -/
  seRealizoLaAuditoriaExternaCuandoProcede : Bool := true
  deriving Repr, DecidableEq

/-- [LRC 13] Las dieciséis comprobaciones del artículo: si la cooperativa cumple cada exigencia y la
causa que corresponde a su incumplimiento. -/
def CircunstanciasDePerdida.comprobaciones (x : CircunstanciasDePerdida)
    (c : Criterios := {}) : List (Bool × CausaDePerdida) :=
  [(x.dotacionesAlFondoDeReservaYAlDeEducacionYPromocion,
    .noDotarElFondoDeReservaYElDeEducacionYPromocion),
   (x.seRespetaronLosFondosIrrepartiblesYElActivoSobrante,
    .repartirLosFondosDeReservaYElActivoSobrante),
   (x.elFondoDeEducacionYPromocionSeAplicoASusFinalidades,
    .aplicarElFondoDeEducacionYPromocionAOtrasFinalidades),
   (x.seCumplioElDestinoDelResultadoDeLaRegularizacion,
    .incumplirElDestinoDelResultadoDeLaRegularizacionODeLaActualizacion),
   (x.losInteresesNoSuperanLosMaximosAutorizados,
    .retribuirLasAportacionesPorEncimaDeLosMaximos),
   (x.losRetornosSeAcreditaronEnProporcionYNoATerceros,
    .acreditarLosRetornosEnProporcionDistinta),
   (x.lasPerdidasSeImputaronConformeALasNormas, .noImputarLasPerdidasConformeALasNormas),
   (x.lasAportacionesNoExcedenLosLimitesLegales, .excederLosLimitesDeLasAportaciones),
   (!x.participaciones.incurreEnLaCausa c,
    .participarEnEntidadesNoCooperativasPorEncimaDelLimite),
   (!x.operacionesConTerceros.incurreEnLaCausa,
    .realizarOperacionesConTercerosNoSociosFueraDeLosCasosPermitidos),
   (x.trabajadoresAsalariadosDentroDelAutorizado,
    .emplearMasTrabajadoresAsalariadosQueLosAutorizados),
   (!x.socios.incurreEnLaCausa, .tenerMenosSociosQueLosPrevistosSinRestablecerlos),
   (!x.capital.incurreEnLaCausa, .reducirElCapitalPorDebajoDeLaCifraMinimaEstatutaria),
   (!x.paralizacion.incurreEnLaCausa, .paralizarLaActividadDuranteDosAnios),
   (x.puedeDesarrollarLaActividadCooperativizada, .concluirLaEmpresaOImposibilidadManifiesta),
   (x.seRealizoLaAuditoriaExternaCuandoProcede, .noRealizarLaAuditoriaExternaCuandoProcede)]

/-- [LRC 13] El artículo tipifica dieciséis causas y las comprobaciones son dieciséis. -/
theorem lasComprobacionesSonDieciseis (x : CircunstanciasDePerdida) (c : Criterios) :
    (x.comprobaciones c).length = 16 := rfl

/-- [LRC 13] Causas que concurren, en el orden de los apartados del artículo. -/
def CircunstanciasDePerdida.causasQueConcurren (x : CircunstanciasDePerdida)
    (c : Criterios := {}) : List CausaDePerdida :=
  (x.comprobaciones c).filterMap (fun p => if p.1 then none else some p.2)

/-- [LRC 13] ¿Concurre alguna de las causas de pérdida? -/
def CircunstanciasDePerdida.incurreEnAlgunaCausa (x : CircunstanciasDePerdida)
    (c : Criterios := {}) : Bool :=
  !(x.causasQueConcurren c).isEmpty

/-- [LRC 13] Una cooperativa que cumple todas las exigencias del artículo no incurre en ninguna de
sus dieciséis causas. -/
theorem laCooperativaEnReglaNoPierdeLaCondicion :
    ({} : CircunstanciasDePerdida).causasQueConcurren = [] := by
  decide

/-- [LRC 13] Las causas que concurren nunca pasan de las dieciséis del artículo: cada apartado aporta
como mucho una. -/
theorem lasCausasQueConcurrenCabenEnLosDieciseisApartados (x : CircunstanciasDePerdida)
    (c : Criterios) : (x.causasQueConcurren c).length ≤ 16 := by
  have h := List.length_filterMap_le
    (fun p : Bool × CausaDePerdida => if p.1 then none else some p.2) (x.comprobaciones c)
  have h16 : (x.comprobaciones c).length = 16 := rfl
  rw [h16] at h
  unfold CircunstanciasDePerdida.causasQueConcurren
  exact h

example : ({} : CircunstanciasDePerdida).incurreEnAlgunaCausa = false := by decide
example : (CircunstanciasDePerdida.causasQueConcurren
    ({ seRealizoLaAuditoriaExternaCuandoProcede := false } : CircunstanciasDePerdida)) =
    [.noRealizarLaAuditoriaExternaCuandoProcede] := by decide
example : (CircunstanciasDePerdida.causasQueConcurren
    { puedeDesarrollarLaActividadCooperativizada := false,
      socios := sociosPorDebajoDelMinimoDuranteSeisMeses }).length = 2 := by decide
example : (CircunstanciasDePerdida.causasQueConcurren
    { participaciones := participacionesDel60PorCientoAutorizadas }) = [] := by decide
example : (CircunstanciasDePerdida.causasQueConcurren
    { participaciones := participacionesDel60PorCientoAutorizadas }
    { laAutorizacionDelMinisterioAlcanzaAlLimiteConjuntoDel50 := false }) =
    [.participarEnEntidadesNoCooperativasPorEncimaDelLimite] := by decide

/-! ## Cooperativas de crédito (arts. 39 y 40) -/

/-- [LRC 39.1] Requisitos de la cooperativa de crédito para ser considerada protegida. -/
structure RequisitosDeLaCooperativaDeCredito where
  /-- [LRC 39.1] Se ajusta a los principios y disposiciones de la Ley 13/1989, de 26 de mayo, de
  Cooperativas de Crédito, del Estado o de la Comunidad Autónoma competente. -/
  seAjustaALaLey13_1989 : Bool := true
  /-- [LRC 39.1] Tiene su domicilio en territorio nacional. -/
  tieneSuDomicilioEnTerritorioNacional : Bool := true
  /-- [LRC 39.1] Está inscrita en los Registros del Banco de España, Mercantil y de cooperativas. -/
  estaInscritaEnLosRegistros : Bool := true
  deriving Repr, DecidableEq

/-- [LRC 39.2] Sanciones que excluyen la consideración de cooperativa de crédito protegida. -/
structure SancionesDeLaCooperativaDeCredito where
  /-- [LRC 39.2] Ha sido sancionada por infracción grave o muy grave de la Ley 26/1988, de 29 de
  julio, sobre Disciplina e Intervención de las Entidades de Crédito. -/
  sancionadaPorInfraccionGraveOMuyGrave : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 39.2] Circunstancias que sustituyen a las de los apartados 6, 9, 10 y 13 del art. 13 en las
cooperativas de crédito. -/
structure CircunstanciasSustituidasDeLaCooperativaDeCredito where
  /-- [LRC 39.2.a)] Los retornos se acreditaron en proporción a las operaciones realizadas con la
  cooperativa y no se distribuyeron a terceros no socios; si hay socios de trabajo, los que se les
  acreditan son proporcionales a los anticipos laborales percibidos. -/
  retornosEnProporcionALasOperaciones : Bool := true
  /-- [LRC 39.2.b)] Porcentaje máximo de participación en el capital social de una entidad no
  cooperativa. -/
  porcentajeMaximoEnUnaEntidad : PuntosBasicos := 0
  /-- [LRC 39.2.b)] La entidad participada realiza actividades preparatorias, complementarias o
  subordinadas. -/
  laEntidadRealizaActividadesPreparatorias : Bool := false
  /-- [LRC 39.2.b)] Porcentaje que el conjunto de las participaciones representa sobre los recursos
  propios. -/
  porcentajeConjuntoSobreLosRecursosPropios : PuntosBasicos := 0
  /-- [LRC 39.2.b)] El Ministro de Economía autorizó la participación superior. -/
  autorizadaPorElMinistro : Bool := false
  /-- [LRC 39.2.c)] Porcentaje que las operaciones activas con terceros no socios representan sobre
  los recursos totales de la cooperativa. -/
  operacionesActivasConTercerosSobreLosRecursosTotales : Porcentaje := 0
  /-- [LRC 39.2.d)] El capital social no se ha reducido por debajo del mínimo obligatorio sin
  restablecerse en el plazo reglamentario. -/
  capitalPorEncimaDelMinimoObligatorio : Bool := true
  /-- [LRC 39.2.d)] No se realizan operaciones o servicios fuera del ámbito estatutario sin ampliar el
  capital y reformar el Estatuto. -/
  noOperaFueraDeSuAmbitoEstatutario : Bool := true
  deriving Repr, DecidableEq

/-- [LRC 39.2.b)] Límite de la participación en una entidad no cooperativa: el 25 por 100, sin límite
por entidad cuando realiza actividades preparatorias, complementarias o subordinadas. -/
def limiteDeParticipacionEnUnaEntidadDeCredito
    (d : CircunstanciasSustituidasDeLaCooperativaDeCredito) : Option PuntosBasicos :=
  if d.laEntidadRealizaActividadesPreparatorias then none else some 2500

/-- [LRC 39.2] Causas que concurren por las circunstancias sustitutivas de la cooperativa de
crédito. -/
def CircunstanciasSustituidasDeLaCooperativaDeCredito.causasQueConcurren
    (d : CircunstanciasSustituidasDeLaCooperativaDeCredito) : List CausaDePerdida :=
  (if d.retornosEnProporcionALasOperaciones then []
    else [.acreditarLosRetornosEnProporcionDistinta]) ++
  (if ((match limiteDeParticipacionEnUnaEntidadDeCredito d with
        | some limite => d.porcentajeMaximoEnUnaEntidad > limite
        | none => false) ||
      d.porcentajeConjuntoSobreLosRecursosPropios > limiteConjuntoDeLasParticipaciones) &&
      !d.autorizadaPorElMinistro then
      [.participarEnEntidadesNoCooperativasPorEncimaDelLimite]
    else []) ++
  (if d.operacionesActivasConTercerosSobreLosRecursosTotales > 50 then
      [.realizarOperacionesConTercerosNoSociosFueraDeLosCasosPermitidos]
    else []) ++
  (if d.capitalPorEncimaDelMinimoObligatorio && d.noOperaFueraDeSuAmbitoEstatutario then []
    else [.reducirElCapitalPorDebajoDeLaCifraMinimaEstatutaria])

example : limiteDeParticipacionEnUnaEntidadDeCredito {} = some 2500 := by decide
example : limiteDeParticipacionEnUnaEntidadDeCredito
    { laEntidadRealizaActividadesPreparatorias := true } = none := by decide
example : (CircunstanciasSustituidasDeLaCooperativaDeCredito.causasQueConcurren
    { porcentajeMaximoEnUnaEntidad := 2400 }).length = 0 := by decide
example : (CircunstanciasSustituidasDeLaCooperativaDeCredito.causasQueConcurren
    { porcentajeMaximoEnUnaEntidad := 2600 }) =
    [.participarEnEntidadesNoCooperativasPorEncimaDelLimite] := by decide
example : (CircunstanciasSustituidasDeLaCooperativaDeCredito.causasQueConcurren
    { porcentajeMaximoEnUnaEntidad := 6000, laEntidadRealizaActividadesPreparatorias := true }).length =
    0 := by decide
example : (CircunstanciasSustituidasDeLaCooperativaDeCredito.causasQueConcurren
    { operacionesActivasConTercerosSobreLosRecursosTotales := 60 }) =
    [.realizarOperacionesConTercerosNoSociosFueraDeLosCasosPermitidos] := by decide

/-- [LRC 39.2] Sanción por infracción grave o muy grave de la Ley 26/1988, de 29 de julio. -/
def sancionDeCreditoPorInfraccionGrave : SancionesDeLaCooperativaDeCredito :=
  { sancionadaPorInfraccionGraveOMuyGrave := true }

/-- [LRC 39.2.b)] Participación del 24 por 100 en una entidad no cooperativa, por debajo del límite del
25 por 100 de las cooperativas de crédito. -/
def participacionDel24PorCiento : CircunstanciasSustituidasDeLaCooperativaDeCredito :=
  { porcentajeMaximoEnUnaEntidad := 2400 }

/-- [LRC 39.2.b)] El límite de participación de la cooperativa de crédito es un cuarto del capital de
la entidad —el 25 por 100, frente al 10 por 100 general— y no tiene tope por entidad cuando esta
realiza actividades preparatorias, complementarias o subordinadas. -/
theorem elLimiteDeParticipacionDeLaCooperativaDeCreditoEsDel25 :
    limiteDeParticipacionEnUnaEntidadDeCredito {} = some 2500 ∧
      limiteDeParticipacionEnUnaEntidad {} = 1000 := by
  decide

/-- [LRC 40.2] Apartados del art. 33 cuyos beneficios no alcanzan a las cooperativas de crédito: los
del apartado 2 —los tipos de gravamen, que el art. 40.1 fija en el 26 por 100— y los del apartado 3
—la libertad de amortización del art. 33.3, que no se les reconoce—. -/
def laCooperativaDeCreditoDisfrutaDelBeneficioDelArticulo33 (apartado : Nat) : Bool :=
  !(apartado = 2 || apartado = 3)

/-- [LRC 40.2] La cooperativa de crédito disfruta de los beneficios del art. 33 que le sean aplicables
por su naturaleza y actividades —el del impuesto sobre transmisiones patrimoniales y el de los tributos
locales— y no de los de los apartados 2 y 3, porque su tipo es el del art. 40.1 y no tiene la libertad
de amortización. -/
theorem laCooperativaDeCreditoNoAplicaNiElTipoNiLaLibertadDeAmortizacionDelArticulo33 :
    laCooperativaDeCreditoDisfrutaDelBeneficioDelArticulo33 1 = true ∧
      laCooperativaDeCreditoDisfrutaDelBeneficioDelArticulo33 4 = true ∧
      laCooperativaDeCreditoDisfrutaDelBeneficioDelArticulo33 2 = false ∧
      laCooperativaDeCreditoDisfrutaDelBeneficioDelArticulo33 3 = false := by
  decide

/-- [LRC 12.4] La cooperativa de consumidores y usuarios con 30 socios de trabajo y 50 socios de
consumo por cada uno de ellos no incurre en la causa del art. 13.10 aunque sus operaciones con terceros
superen el 50 por 100 del total. -/
theorem laExcepcionDelArticulo12_4DesactivaElLimiteDel13_10 :
    (CircunstanciasDePerdida.causasQueConcurren
      { operacionesConTerceros :=
        { volumenConTercerosNoSocios := 900, volumenTotalDeLaCooperativa := 1000 } }).length = 1 ∧
      (CircunstanciasDePerdida.causasQueConcurren
        { operacionesConTerceros :=
          { volumenConTercerosNoSocios := 900, volumenTotalDeLaCooperativa := 1000,
            elLimiteDel50NoLeEsAplicable := true } }).length = 0 := by
  decide

/-- [LRC 14] Autorización de los Delegados de Hacienda para no aplicar los límites de los artículos
anteriores por circunstancias excepcionales. -/
structure AutorizacionExcepcional where
  /-- [LRC 14] Se solicitó la autorización. -/
  solicitada : Bool := false
  /-- [LRC 14] Se notificó resolución expresa autorizándola. -/
  concedidaExpresamente : Bool := false
  /-- [LRC 14] Meses transcurridos desde la presentación de la solicitud sin resolución expresa. -/
  mesesDesdeLaSolicitud : Nat := 0
  /-- [LRC 14] Concurren circunstancias excepcionales no imputables a la propia cooperativa. -/
  circunstanciasExcepcionalesNoImputables : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 14] Transcurrido un mes desde la presentación de la solicitud sin resolución expresa, se
entiende otorgada la autorización. -/
def AutorizacionExcepcional.seEntiendeOtorgada (a : AutorizacionExcepcional) : Bool :=
  a.solicitada && !a.concedidaExpresamente && 1 ≤ a.mesesDesdeLaSolicitud &&
    a.circunstanciasExcepcionalesNoImputables

/-- [LRC 14] ¿Está autorizada la cooperativa a no aplicar los límites? -/
def AutorizacionExcepcional.estaOtorgada (a : AutorizacionExcepcional) : Bool :=
  a.concedidaExpresamente || a.seEntiendeOtorgada

example : ({} : AutorizacionExcepcional).estaOtorgada = false := by decide
example : (AutorizacionExcepcional.estaOtorgada
    { solicitada := true, mesesDesdeLaSolicitud := 1,
      circunstanciasExcepcionalesNoImputables := true }) = true := by decide
example : (AutorizacionExcepcional.estaOtorgada
    { solicitada := true, concedidaExpresamente := false, mesesDesdeLaSolicitud := 0,
      circunstanciasExcepcionalesNoImputables := true }) = false := by decide
example : (AutorizacionExcepcional.estaOtorgada
    { solicitada := true, concedidaExpresamente := true }) = true := by decide

/-- [LRC 6, 7 y 39] Sociedad cooperativa con los datos que determinan su clasificación fiscal. -/
structure SociedadCooperativa where
  /-- [LRC 7] Clase de la cooperativa. -/
  clase : ClaseDeCooperativa := .otra
  /-- [LRC 7 y 35] Grado. -/
  grado : Grado := .primero
  /-- Período impositivo a que se refiere la clasificación, para la letra f) del art. 7. -/
  anioDelPeriodoImpositivo : Nat := 2026
  /-- [LRC 6.1] Se ajusta a los principios y disposiciones de la Ley General de Cooperativas o de la
  ley autonómica. -/
  ajustadaALasNormasCooperativas : Bool := true
  /-- [LRC 6.2] Está regularmente constituida e inscrita en el Registro de Cooperativas. -/
  regularmenteConstituidaEInscrita : Bool := true
  /-- [LRC 13] Circunstancias de pérdida de la condición. -/
  circunstancias : CircunstanciasDePerdida := {}
  /-- [LRC 8 a 12 bis] Requisitos de la clase que acredita. -/
  requisitos : Requisitos := .noAcreditados
  /-- [LRC 39 y 40] Es cooperativa de crédito. -/
  esCooperativaDeCredito : Bool := false
  /-- [LRC 39.1] Requisitos de la cooperativa de crédito. -/
  requisitosDeCredito : RequisitosDeLaCooperativaDeCredito := {}
  /-- [LRC 39.2] Sanciones de la cooperativa de crédito. -/
  sancionesDeCredito : SancionesDeLaCooperativaDeCredito := {}
  /-- [LRC 39.2] Circunstancias sustitutivas de la cooperativa de crédito. -/
  circunstanciasDeCredito : CircunstanciasSustituidasDeLaCooperativaDeCredito := {}
  /-- [LRC 35] Clasificación fiscal de las cooperativas asociadas, para las de segundo grado. -/
  clasesDeLasCooperativasAsociadas : List ClasificacionFiscal := []
  /-- [LRC 14] Autorización por circunstancias excepcionales. -/
  autorizacionExcepcional : AutorizacionExcepcional := {}
  deriving Repr, DecidableEq

/-- [LRC 12.4] ¿Le alcanza a la cooperativa el límite del 50 por 100 del art. 13.10? No a la
cooperativa de consumidores y usuarios con un mínimo de 30 socios de trabajo y al menos 50 socios de
consumo por cada socio de trabajo que cumpla respecto de estos el art. 8.3. -/
def SociedadCooperativa.leAlcanzaElLimiteDelArticulo13_10 (s : SociedadCooperativa) : Bool :=
  match s.requisitos with
  | .deConsumidoresYUsuarios r => !r.noLeAlcanzanLasLimitaciones
  | _ => true

/-- [LRC 12.4] Operaciones con terceros no socios con la excepción del art. 12.4 ya aplicada al límite
del art. 13.10. -/
def SociedadCooperativa.operacionesConTercerosParaLasCausas
    (s : SociedadCooperativa) : OperacionesConTercerosNoSocios :=
  let o := s.circunstancias.operacionesConTerceros
  { o with
    elLimiteDel50NoLeEsAplicable :=
      o.elLimiteDel50NoLeEsAplicable || !s.leAlcanzaElLimiteDelArticulo13_10 }

/-- [LRC 12.4] Circunstancias de pérdida con la excepción del art. 12.4 aplicada al límite de las
operaciones con terceros no socios. -/
def SociedadCooperativa.circunstanciasParaLasCausas
    (s : SociedadCooperativa) : CircunstanciasDePerdida :=
  { s.circunstancias with operacionesConTerceros := s.operacionesConTercerosParaLasCausas }

/-- [LRC 13 y 39.2] Causas de pérdida que concurren: las del art. 13, con la excepción del art. 12.4, y,
en la cooperativa de crédito, las sustitutivas del art. 39.2 en lugar de las de los apartados 6, 9, 10
y 13. -/
def SociedadCooperativa.causasDePerdida (s : SociedadCooperativa)
    (c : Criterios := {}) : List CausaDePerdida :=
  if s.esCooperativaDeCredito then
    (s.circunstanciasParaLasCausas.causasQueConcurren c).filter
        (fun k => k.apartado != 6 && k.apartado != 9 && k.apartado != 10 && k.apartado != 13) ++
      s.circunstanciasDeCredito.causasQueConcurren
  else s.circunstanciasParaLasCausas.causasQueConcurren c

/-- [LRC 6.1 y 39] ¿Cumple la cooperativa los requisitos de su clase de entidad? -/
def SociedadCooperativa.cumpleLosRequisitosDeSuClaseDeEntidad (s : SociedadCooperativa) : Bool :=
  if s.esCooperativaDeCredito then
    s.requisitosDeCredito.seAjustaALaLey13_1989 &&
      s.requisitosDeCredito.tieneSuDomicilioEnTerritorioNacional &&
      s.requisitosDeCredito.estaInscritaEnLosRegistros &&
      !s.sancionesDeCredito.sancionadaPorInfraccionGraveOMuyGrave
  else s.ajustadaALasNormasCooperativas

/-- [LRC 6.1] ¿Es la cooperativa fiscalmente protegida? Se ajusta a las normas cooperativas —o, si es
de crédito, a la Ley 13/1989 y a sus requisitos de domicilio, inscripción y ausencia de sanción— y no
incurre en ninguna de las causas del art. 13. -/
def SociedadCooperativa.esFiscalmenteProtegida (s : SociedadCooperativa)
    (c : Criterios := {}) : Bool :=
  s.cumpleLosRequisitosDeSuClaseDeEntidad && (s.causasDePerdida c).isEmpty

/-- [LRC 8 a 12 bis] ¿Acredita la cooperativa los requisitos de su clase? La clase de los requisitos
acreditados ha de coincidir con la clase de la cooperativa. -/
def SociedadCooperativa.acreditaLosRequisitosDeSuClase (s : SociedadCooperativa) : Bool :=
  match s.requisitos.claseQueAcreditan with
  | some clase => clase == s.clase && s.requisitos.seCumplen
  | none => false

/-- [LRC 35.2] ¿Asocia la cooperativa de segundo grado exclusivamente a cooperativas especialmente
protegidas? -/
def SociedadCooperativa.asociaExclusivamenteAEspecialmenteProtegidas
    (s : SociedadCooperativa) : Bool :=
  !s.clasesDeLasCooperativasAsociadas.isEmpty &&
    s.clasesDeLasCooperativasAsociadas.all (fun f => f.esEspecialmenteProtegida)

/-- [LRC 7 y 35] ¿Es la cooperativa especialmente protegida? Las de primer grado, si son de una de las
clases del art. 7 y acreditan sus requisitos; las de segundo y ulterior grado, si asocian
exclusivamente a cooperativas especialmente protegidas. -/
def SociedadCooperativa.esEspecialmenteProtegida (s : SociedadCooperativa)
    (c : Criterios := {}) : Bool :=
  s.esFiscalmenteProtegida c &&
    (if s.grado == .primero then
       s.clase.esDeLasLetrasDelArticulo7 s.anioDelPeriodoImpositivo &&
         s.acreditaLosRequisitosDeSuClase
     else s.asociaExclusivamenteAEspecialmenteProtegidas)

/-- [LRC 2, 6, 7 y 35] Clasificación fiscal de la cooperativa. -/
def SociedadCooperativa.clasificacion (s : SociedadCooperativa)
    (c : Criterios := {}) : ClasificacionFiscal :=
  if s.esEspecialmenteProtegida c then .fiscalmenteProtegida .especialmenteProtegida
  else if s.esFiscalmenteProtegida c then .fiscalmenteProtegida .protegida
  else .noProtegida

/-- [LRC 6.2] Las reglas del capítulo IV del título II —la determinación de la base imponible, la
separación de resultados y la cuota— se aplican a todas las cooperativas regularmente constituidas e
inscritas, aunque incurran en una causa de pérdida de la condición. -/
def SociedadCooperativa.seAplicanLasReglasDelCapituloIV (s : SociedadCooperativa) : Bool :=
  s.regularmenteConstituidaEInscrita

/-- [LRC 35.3] ¿Es una cooperativa de segundo grado mixta, que asocia a protegidas y a especialmente
protegidas? -/
def SociedadCooperativa.esDeSegundoGradoMixta (s : SociedadCooperativa)
    (c : Criterios := {}) : Bool :=
  s.grado == .segundoOUlterior && s.esFiscalmenteProtegida c &&
    s.clasesDeLasCooperativasAsociadas.any (fun f => f.esEspecialmenteProtegida) &&
    s.clasesDeLasCooperativasAsociadas.any (fun f => f == .fiscalmenteProtegida .protegida)

/-- [LRC 6.1 y 13] Una cooperativa que incurre en una causa del art. 13 no es fiscalmente protegida,
sea cual sea su clase y aunque acredite todos los requisitos. -/
theorem laCooperativaConUnaCausaDelArticulo13NoEsProtegida (s : SociedadCooperativa)
    (c : Criterios) (hcausa : (s.causasDePerdida c).isEmpty = false) :
    s.esFiscalmenteProtegida c = false := by
  simp [SociedadCooperativa.esFiscalmenteProtegida, hcausa]

/-- [LRC 6.2] La pérdida de la condición de cooperativa protegida no excluye las reglas de
determinación de la base imponible del capítulo IV: la cooperativa sigue separando resultados
cooperativos y extracooperativos, y solo cambia el tipo. -/
theorem laPerdidaDeLaCondicionNoExcluyeLasReglasDeLaBaseImponible (s : SociedadCooperativa)
    (hinscrita : s.regularmenteConstituidaEInscrita = true) :
    s.seAplicanLasReglasDelCapituloIV = true := by
  simp [SociedadCooperativa.seAplicanLasReglasDelCapituloIV, hinscrita]

/-- [LRC 7 y 8] La cooperativa que acredita los requisitos de una clase distinta de la suya no es
especialmente protegida: los requisitos del art. 8 no sirven para la clase del art. 9. -/
theorem losRequisitosDeOtraClaseNoValen (s : SociedadCooperativa)
    (hclase : s.clase = .agraria) (hreq : s.requisitos = .deTrabajoAsociado {}) :
    s.acreditaLosRequisitosDeSuClase = false := by
  simp [SociedadCooperativa.acreditaLosRequisitosDeSuClase, hclase, hreq,
    Requisitos.claseQueAcreditan]

/-- [LRC 39.2] Las cuatro causas sustituidas de la cooperativa de crédito: la misma cooperativa, según
sea o no de crédito, pierde la condición por la causa del art. 13.6 —retornos en proporción distinta—
o solo si incumple la regla del art. 39.2.a). -/
theorem laCooperativaDeCreditoSustituyeLasCausasDelArticulo13 :
    (SociedadCooperativa.clasificacion
        { circunstancias := { losRetornosSeAcreditaronEnProporcionYNoATerceros := false } }) =
        .noProtegida ∧
      (SociedadCooperativa.clasificacion
        { esCooperativaDeCredito := true,
          circunstancias := { losRetornosSeAcreditaronEnProporcionYNoATerceros := false } }) =
        .fiscalmenteProtegida .protegida ∧
      (SociedadCooperativa.clasificacion
        { esCooperativaDeCredito := true,
          circunstanciasDeCredito := { retornosEnProporcionALasOperaciones := false } }) =
        .noProtegida := by
  decide

/-- [LRC 13.10] Circunstancias de una cooperativa cuyas operaciones con terceros no socios son el 90 por
100 del total. -/
def operacionesDel90PorCientoConTerceros : CircunstanciasDePerdida :=
  { operacionesConTerceros :=
    { volumenConTercerosNoSocios := 900, volumenTotalDeLaCooperativa := 1000 } }

/-- [LRC 12.4 con el art. 13.10] La cooperativa de consumidores y usuarios con 30 socios de trabajo y
1.500 de consumo —50 por cada socio de trabajo— conserva la condición de especialmente protegida aunque
el 90 por 100 de sus operaciones sean con terceros no socios; con 3 socios de trabajo y 150 de consumo,
la misma cifra de operaciones la hace perder. -/
theorem laComposicionDelArticulo12_4SalvaElLimiteDeLasOperacionesConTerceros :
    (SociedadCooperativa.clasificacion
        { clase := .consumidoresYUsuarios,
          requisitos := .deConsumidoresYUsuarios
            { ventasANoAsociadosSobreElTotal := 90, sociosDeTrabajo := 30, sociosDeConsumo := 1500 },
          circunstancias := operacionesDel90PorCientoConTerceros }) =
        .fiscalmenteProtegida .especialmenteProtegida ∧
      (SociedadCooperativa.clasificacion
        { clase := .consumidoresYUsuarios,
          requisitos := .deConsumidoresYUsuarios
            { ventasANoAsociadosSobreElTotal := 30, sociosDeTrabajo := 3, sociosDeConsumo := 150 },
          circunstancias := operacionesDel90PorCientoConTerceros }) = .noProtegida := by
  decide

/-- [LRC 7.f)] Las cooperativas de viviendas solo son especialmente protegidas en los períodos
impositivos que se inicien a partir del 1 de enero de 2025: en 2024 la letra f) no estaba en el
artículo y la cooperativa de viviendas es, como mucho, protegida. -/
theorem lasViviendasSoloSonEspecialmenteProtegidasDesde2025 :
    (SociedadCooperativa.clasificacion
        { clase := .viviendas, anioDelPeriodoImpositivo := 2024,
          requisitos := .deViviendas { puedeTransmitirLaPropiedad := false } }) =
        .fiscalmenteProtegida .protegida ∧
      (SociedadCooperativa.clasificacion
        { clase := .viviendas, anioDelPeriodoImpositivo := 2025,
          requisitos := .deViviendas { puedeTransmitirLaPropiedad := false } }) =
        .fiscalmenteProtegida .especialmenteProtegida := by
  decide

/-- [LRC 35.2] La cooperativa de segundo grado que asocia exclusivamente a cooperativas especialmente
protegidas es también especialmente protegida; si asocia a una protegida, deja de serlo. -/
theorem elSegundoGradoEsEspecialmenteProtegidoSoloSiSusSociosLoSon :
    (SociedadCooperativa.clasificacion
        { clase := .segundoGrado, grado := .segundoOUlterior,
          clasesDeLasCooperativasAsociadas :=
            [.fiscalmenteProtegida .especialmenteProtegida,
             .fiscalmenteProtegida .especialmenteProtegida] }) =
        .fiscalmenteProtegida .especialmenteProtegida ∧
      (SociedadCooperativa.clasificacion
        { clase := .segundoGrado, grado := .segundoOUlterior,
          clasesDeLasCooperativasAsociadas :=
            [.fiscalmenteProtegida .especialmenteProtegida, .fiscalmenteProtegida .protegida] }) =
        .fiscalmenteProtegida .protegida := by
  decide

example : (SociedadCooperativa.clasificacion
    { clase := .trabajoAsociado, requisitos := .deTrabajoAsociado {} }) =
    .fiscalmenteProtegida .especialmenteProtegida := by decide
example : (SociedadCooperativa.clasificacion { clase := .otra }) =
    .fiscalmenteProtegida .protegida := by decide
example : (SociedadCooperativa.clasificacion
    ({ clase := .trabajoAsociado, requisitos := .deTrabajoAsociado {},
       circunstancias := { seRealizoLaAuditoriaExternaCuandoProcede := false } } :
      SociedadCooperativa)) = .noProtegida := by
  decide
example : (SociedadCooperativa.clasificacion
    { clase := .agraria, requisitos := .deTrabajoAsociado {} }) =
    .fiscalmenteProtegida .protegida := by decide
example : (SociedadCooperativa.clasificacion
    { clase := .trabajoAsociado, requisitos := .deTrabajoAsociado {},
      circunstancias := { participaciones := participacionDel30PorCiento } }) =
    .noProtegida := by decide
example : (SociedadCooperativa.clasificacion
    { clase := .trabajoAsociado, requisitos := .deTrabajoAsociado {},
      circunstancias := { participaciones := participacionDel30PorCientoEnUnaEntidadPreparatoria } }) =
    .fiscalmenteProtegida .especialmenteProtegida := by decide
example : (SociedadCooperativa.clasificacion
    { esCooperativaDeCredito := true,
      sancionesDeCredito := sancionDeCreditoPorInfraccionGrave }) = .noProtegida := by
  decide
example : (SociedadCooperativa.clasificacion
    { esCooperativaDeCredito := true, circunstanciasDeCredito := participacionDel24PorCiento }) =
    .fiscalmenteProtegida .protegida := by decide

/-- [LRC 39.2.b) frente al 13.9] La misma participación del 24 por 100 en una entidad no cooperativa
no es causa en la cooperativa de crédito —su límite es el 25 por 100— y sí lo es en la cooperativa
ordinaria, cuyo límite es el 10 por 100. -/
theorem laParticipacionDel24PorCientoNoEsCausaEnLaCooperativaDeCredito :
    (CircunstanciasSustituidasDeLaCooperativaDeCredito.causasQueConcurren
        { porcentajeMaximoEnUnaEntidad := 2400 }).isEmpty = true ∧
      ParticipacionesEnEntidadesNoCooperativas.incurreEnLaCausa
        { porcentajeMaximoEnUnaEntidad := 2400 } = true := by
  decide

/-! ## Valoración de las operaciones cooperativizadas y base imponible (arts. 15 a 22) -/

/-- [LRC 15] Operación realizada por la cooperativa con sus socios en el desarrollo de sus fines
sociales. -/
structure OperacionCooperativizada where
  /-- [LRC 15.1 y 15.2] Precio normal de los bienes, servicios y prestaciones que sería concertado
  entre partes independientes. -/
  precioEntrePartesIndependientes : Centimos := 0
  /-- [LRC 15.2, párrafo 2.º] Se producen operaciones significativas entre partes independientes
  dentro de la zona en que actúa la cooperativa. -/
  hayOperacionesSignificativasEntrePartesIndependientes : Bool := true
  /-- [LRC 15.2, párrafo 2.º] Precio de venta obtenido por la cooperativa. -/
  precioDeVentaObtenido : Centimos := 0
  /-- [LRC 15.2, párrafo 2.º] Margen bruto habitual de las actividades de comercialización o
  transformación realizadas. -/
  margenBrutoHabitual : Centimos := 0
  /-- [LRC 15.3] Precio por el que efectivamente se realizó la operación. -/
  precioEfectivo : Centimos := 0
  /-- [LRC 15.3] Coste de los servicios o suministros, incluida la parte correspondiente de los gastos
  generales de la entidad. -/
  costeIncluidosLosGastosGenerales : Centimos := 0
  /-- [LRC 15.3] La cooperativa es de consumidores y usuarios, de vivienda o agraria, o realiza
  servicios y suministros a sus socios conforme a sus estatutos. -/
  esDeLasDelApartado3 : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 15.2] Valor de mercado de la operación: el precio entre partes independientes y, cuando no
hay operaciones significativas en la zona, el precio de venta rebajado en el margen bruto habitual. -/
def OperacionCooperativizada.valorDeMercado (o : OperacionCooperativizada) : Centimos :=
  if o.hayOperacionesSignificativasEntrePartesIndependientes then o.precioEntrePartesIndependientes
  else o.precioDeVentaObtenido - o.margenBrutoHabitual

/-- [LRC 15.3] Precio por el que se computa la operación: en las cooperativas del apartado 3, el
precio efectivo siempre que no resulte inferior al coste —y, en tal caso, el coste—; en las demás, el
valor de mercado. -/
def OperacionCooperativizada.precioDeComputo (o : OperacionCooperativizada) : Centimos :=
  if o.esDeLasDelApartado3 then maxCentimos o.precioEfectivo o.costeIncluidosLosGastosGenerales
  else o.valorDeMercado

/-- [LRC 15.3] En las cooperativas del apartado 3 el precio por el que se computa la operación nunca
baja del coste: la cooperativa no puede trasladar a sus socios, reduciendo la base imponible, un
precio inferior a lo que le cuesta el servicio o suministro. -/
theorem enLasCooperativasDelApartado3ElPrecioNoBajaDelCoste (o : OperacionCooperativizada)
    (h : o.esDeLasDelApartado3 = true) :
    o.costeIncluidosLosGastosGenerales ≤ o.precioDeComputo := by
  unfold OperacionCooperativizada.precioDeComputo
  simp only [h, ite_true]
  exact le_maxCentimos_der _ _

example : OperacionCooperativizada.valorDeMercado
    { precioEntrePartesIndependientes := euros 120 } = euros 120 := by decide
example : OperacionCooperativizada.valorDeMercado
    { precioDeVentaObtenido := euros 100, margenBrutoHabitual := euros 20,
      hayOperacionesSignificativasEntrePartesIndependientes := false } = euros 80 := by decide
example : OperacionCooperativizada.precioDeComputo
    { esDeLasDelApartado3 := true, precioEfectivo := euros 90,
      costeIncluidosLosGastosGenerales := euros 100 } = euros 100 := by decide
example : OperacionCooperativizada.precioDeComputo
    { esDeLasDelApartado3 := true, precioEfectivo := euros 130,
      costeIncluidosLosGastosGenerales := euros 100 } = euros 130 := by decide

/-- [LRC 16.1] Los dos grupos de resultados que se determinan separadamente. -/
inductive TipoDeResultado where
  /-- [LRC 16.2 y 17] Resultado cooperativo. -/
  | cooperativo
  /-- [LRC 16.3, 21 y 22] Resultado extracooperativo. -/
  | extracooperativo
  deriving Repr, DecidableEq

/-- [LRC 16.4 y 16.5] Resultado de una de las dos clases, con la parte de los gastos generales que se
le imputa y la que se destina obligatoriamente al Fondo de Reserva Obligatorio. -/
structure ResultadoDeUnaClase where
  /-- Ingresos de la clase. -/
  ingresos : Centimos := 0
  /-- Gastos específicos necesarios para su obtención. -/
  gastosEspecificos : Centimos := 0
  /-- [LRC 16.4] Parte que, según criterios de imputación fundados, corresponde a la clase de los
  gastos generales de la cooperativa. -/
  gastosGeneralesImputados : Centimos := 0
  /-- [LRC 16.5] Parte del resultado que se destina obligatoriamente al Fondo de Reserva
  Obligatorio. -/
  destinadoAlFondoDeReservaObligatorio : Centimos := 0
  deriving Repr, DecidableEq

/-- [LRC 16.4] El resultado de la clase, antes de la minoración del art. 16.5. -/
def ResultadoDeUnaClase.importe (r : ResultadoDeUnaClase) : Saldo :=
  (r.ingresos : Int) - (r.gastosEspecificos : Int) - (r.gastosGeneralesImputados : Int)

/-- [LRC 16.5] Minoración de la base imponible: el 50 por 100 de la parte del resultado que se destina
obligatoriamente al Fondo de Reserva Obligatorio. -/
def ResultadoDeUnaClase.minoracionPorElFondoDeReserva (r : ResultadoDeUnaClase)
    (c : Criterios := {}) : Centimos :=
  if c.laMinoracionDelFondoDeReservaSeLimitaAlResultadoPositivo then
    minCentimos (aplicarPorcentaje r.destinadoAlFondoDeReservaObligatorio 50)
      (partePositiva r.importe)
  else aplicarPorcentaje r.destinadoAlFondoDeReservaObligatorio 50

/-- [LRC 16.5] Base imponible de la clase de resultado: su importe minorado en el 50 por 100 de la
dotación al Fondo de Reserva Obligatorio. -/
def ResultadoDeUnaClase.baseImponible (r : ResultadoDeUnaClase)
    (c : Criterios := {}) : Saldo :=
  r.importe - (r.minoracionPorElFondoDeReserva c : Int)

/-- [LRC 16.5] La minoración del Fondo de Reserva Obligatorio solo rebaja la base imponible: nunca la
aumenta. -/
theorem laMinoracionDelFondoDeReservaSoloRebajaLaBase (r : ResultadoDeUnaClase)
    (c : Criterios) : r.baseImponible c ≤ r.importe := by
  unfold ResultadoDeUnaClase.baseImponible
  exact Int.sub_le_self _ (Int.natCast_nonneg _)

/-- [LRC 16.5] Sin dotación al Fondo de Reserva Obligatorio no hay minoración de la base imponible. -/
theorem sinDotacionAlFondoDeReservaNoHayMinoracion (r : ResultadoDeUnaClase) (c : Criterios)
    (h : r.destinadoAlFondoDeReservaObligatorio = 0) : r.minoracionPorElFondoDeReserva c = 0 := by
  unfold ResultadoDeUnaClase.minoracionPorElFondoDeReserva
  simp [h, aplicarPorcentaje, minCentimos]

example : ResultadoDeUnaClase.minoracionPorElFondoDeReserva
    { ingresos := euros 1000, destinadoAlFondoDeReservaObligatorio := euros 200 } =
    euros 100 := by decide
example : ResultadoDeUnaClase.baseImponible
    { ingresos := euros 1000, destinadoAlFondoDeReservaObligatorio := euros 200 } =
    euros 900 := by decide
example : ResultadoDeUnaClase.baseImponible
    { ingresos := euros 1000, gastosEspecificos := euros 200,
      destinadoAlFondoDeReservaObligatorio := euros 100 } = euros 750 := by decide
example : ResultadoDeUnaClase.baseImponible
    { ingresos := euros 1000, destinadoAlFondoDeReservaObligatorio := euros 4000 } = 0 := by decide
example : ResultadoDeUnaClase.baseImponible
    { ingresos := euros 10000, destinadoAlFondoDeReservaObligatorio := euros 4000 } = euros 8000 := by
  decide
example : ResultadoDeUnaClase.baseImponible
    ({ ingresos := euros 1000, destinadoAlFondoDeReservaObligatorio := euros 4000 } :
      ResultadoDeUnaClase)
    { laMinoracionDelFondoDeReservaSeLimitaAlResultadoPositivo := false } = -100000 := by decide

/-- [LRC 16.4] Imputación de los gastos generales de la cooperativa a los dos tipos de resultado. -/
structure RepartoDeGastosGenerales where
  /-- [LRC 16.4] Parte imputada a los resultados cooperativos. -/
  aLosCooperativos : Centimos := 0
  /-- [LRC 16.4] Parte imputada a los extracooperativos. -/
  aLosExtracooperativos : Centimos := 0
  /-- Gastos generales del ejercicio. -/
  gastosGeneralesDelEjercicio : Centimos := 0
  deriving Repr, DecidableEq

/-- [LRC 16.4] El reparto es completo cuando las dos imputaciones suman los gastos generales. -/
def RepartoDeGastosGenerales.esCompleto (g : RepartoDeGastosGenerales) : Bool :=
  g.aLosCooperativos + g.aLosExtracooperativos = g.gastosGeneralesDelEjercicio

/-- [LRC 16.4] Base imponible conjunta de los dos tipos de resultado, una vez descontados los gastos
generales del ejercicio. -/
def baseImponibleConjunta (g : RepartoDeGastosGenerales)
    (ingresosCooperativos gastosEspecificosCooperativos ingresosExtracooperativos
      gastosEspecificosExtracooperativos : Centimos) : Saldo :=
  ((ingresosCooperativos : Int) - (gastosEspecificosCooperativos : Int)) +
      ((ingresosExtracooperativos : Int) - (gastosEspecificosExtracooperativos : Int)) -
    (g.gastosGeneralesDelEjercicio : Int)

/-- [LRC 16.4] Base imponible conjunta de los dos tipos de resultado, descontando a cada uno la parte
de los gastos generales que se le imputa. -/
def baseImponibleConLaImputacion (g : RepartoDeGastosGenerales)
    (ingresosCooperativos gastosEspecificosCooperativos ingresosExtracooperativos
      gastosEspecificosExtracooperativos : Centimos) : Saldo :=
  ((ingresosCooperativos : Int) - (gastosEspecificosCooperativos : Int)) +
      ((ingresosExtracooperativos : Int) - (gastosEspecificosExtracooperativos : Int)) -
    ((g.aLosCooperativos : Int) + (g.aLosExtracooperativos : Int))

/-- [LRC 16.4] Con un reparto completo de los gastos generales, las dos formas de calcular la base
imponible conjunta coinciden: lo que el criterio de imputación quita a un resultado se lo suma al otro
y la base total no cambia. -/
theorem elRepartoDeLosGastosGeneralesNoCambiaLaBaseConjunta (g : RepartoDeGastosGenerales)
    (hc : g.esCompleto = true)
    (ingresosCooperativos gastosEspecificosCooperativos ingresosExtracooperativos
      gastosEspecificosExtracooperativos : Centimos) :
    baseImponibleConLaImputacion g ingresosCooperativos gastosEspecificosCooperativos
        ingresosExtracooperativos gastosEspecificosExtracooperativos =
      baseImponibleConjunta g ingresosCooperativos gastosEspecificosCooperativos
        ingresosExtracooperativos gastosEspecificosExtracooperativos := by
  have hsum : g.aLosCooperativos + g.aLosExtracooperativos = g.gastosGeneralesDelEjercicio := by
    simpa [RepartoDeGastosGenerales.esCompleto] using hc
  have hg : (g.aLosCooperativos : Int) + (g.aLosExtracooperativos : Int) =
      (g.gastosGeneralesDelEjercicio : Int) := by rw [← Int.natCast_add, hsum]
  simp only [baseImponibleConLaImputacion, baseImponibleConjunta, hg]

example : RepartoDeGastosGenerales.esCompleto
    { aLosCooperativos := euros 300, aLosExtracooperativos := euros 200,
      gastosGeneralesDelEjercicio := euros 500 } = true := by decide
example : RepartoDeGastosGenerales.esCompleto
    { aLosCooperativos := euros 300, aLosExtracooperativos := euros 200,
      gastosGeneralesDelEjercicio := euros 600 } = false := by decide

/-- [LRC 21.3] Supuestos de la sección de crédito de una cooperativa. -/
inductive SupuestoDeLaSeccionDeCredito where
  /-- [LRC 21.3] Operaciones activas realizadas con los socios. -/
  | operacionActivaConSocios
  /-- [LRC 21.3] Rendimientos obtenidos a través de cooperativas de crédito. -/
  | obtenidoATravesDeCooperativasDeCredito
  /-- [LRC 21.3] Inversiones en fondos públicos y en valores emitidos por empresas públicas. -/
  | inversionEnFondosPublicosOValoresDeEmpresasPublicas
  /-- [LRC 21.3] Cualquier otro rendimiento de la sección de crédito. -/
  | restante
  deriving Repr, DecidableEq

/-- [LRC 17 y 21] Origen de un ingreso de la cooperativa. -/
inductive OrigenDelIngreso where
  /-- [LRC 17.1] Actividad cooperativizada realizada con los propios socios. -/
  | actividadCooperativizadaConSocios
  /-- [LRC 17.2] Cuotas periódicas satisfechas por los socios. -/
  | cuotasPeriodicas
  /-- [LRC 17.3] Subvenciones corrientes. -/
  | subvencionesCorrientes
  /-- [LRC 17.4] Imputaciones al ejercicio de las subvenciones de capital. -/
  | imputacionDeSubvencionesDeCapital
  /-- [LRC 17.5] Intereses y retornos procedentes de la participación en otras cooperativas. -/
  | interesesYRetornosDeOtrasCooperativas
  /-- [LRC 17.6] Ingresos financieros de la gestión de la tesorería ordinaria. -/
  | ingresosFinancierosDeLaTesoreriaOrdinaria
  /-- [LRC 21.1] Actividad cooperativizada realizada con personas no socias. -/
  | actividadCooperativizadaConTercerosNoSocios
  /-- [LRC 21.2] Inversiones o participaciones financieras en sociedades no cooperativas. -/
  | inversionesEnSociedadesNoCooperativas
  /-- [LRC 21.3] Actividades económicas o fuentes ajenas a los fines específicos de la cooperativa. -/
  | actividadesAjenasALosFinesEspecificos
  /-- [LRC 21.3] Rendimiento de la sección de crédito. -/
  | seccionDeCredito (supuesto : SupuestoDeLaSeccionDeCredito)
  /-- [LRC 16.3 y 22] Incremento o disminución patrimonial. -/
  | incrementoODisminucionPatrimonial
  deriving Repr, DecidableEq

/-- [LRC 16.2, 16.3, 17 y 21] ¿Es cooperativo el ingreso? Los seis orígenes del art. 17 lo son, los
del art. 21 no y, de la sección de crédito, solo los tres supuestos que el art. 21.3 exceptúa. -/
def OrigenDelIngreso.esCooperativo : OrigenDelIngreso → Bool
  | .actividadCooperativizadaConSocios | .cuotasPeriodicas | .subvencionesCorrientes
  | .imputacionDeSubvencionesDeCapital | .interesesYRetornosDeOtrasCooperativas
  | .ingresosFinancierosDeLaTesoreriaOrdinaria => true
  | .seccionDeCredito .operacionActivaConSocios
  | .seccionDeCredito .obtenidoATravesDeCooperativasDeCredito
  | .seccionDeCredito .inversionEnFondosPublicosOValoresDeEmpresasPublicas => true
  | .seccionDeCredito .restante => false
  | .actividadCooperativizadaConTercerosNoSocios | .inversionesEnSociedadesNoCooperativas
  | .actividadesAjenasALosFinesEspecificos | .incrementoODisminucionPatrimonial => false

/-- [LRC 16.1] Ingresos cooperativos de una lista de partidas. -/
def ingresosCooperativos (xs : List (OrigenDelIngreso × Centimos)) : Centimos :=
  sumaCentimos ((xs.filter (fun p => p.1.esCooperativo)).map (fun p => p.2))

/-- [LRC 16.1] Ingresos extracooperativos de una lista de partidas. -/
def ingresosExtracooperativos (xs : List (OrigenDelIngreso × Centimos)) : Centimos :=
  sumaCentimos ((xs.filter (fun p => !p.1.esCooperativo)).map (fun p => p.2))

/-- [LRC 17.1 y 21.1] La misma actividad es cooperativa con los socios y extracooperativa con los
terceros no socios. -/
theorem laActividadCooperativizadaCambiaDeClaseSegunConQuienSeRealiza :
    (OrigenDelIngreso.actividadCooperativizadaConSocios).esCooperativo = true ∧
      (OrigenDelIngreso.actividadCooperativizadaConTercerosNoSocios).esCooperativo = false := by
  decide

/-- [LRC 21.3] La excepción del art. 21.3 alcanza exactamente a tres supuestos de la sección de
crédito —operaciones activas con socios, obtenidos a través de cooperativas de crédito e inversiones
en fondos públicos y valores de empresas públicas— y no al resto, que es extracooperativo. -/
theorem laExcepcionDelArticulo21_3AlcanzaATresSupuestosDeLaSeccionDeCredito :
    (OrigenDelIngreso.seccionDeCredito .operacionActivaConSocios).esCooperativo = true ∧
      (OrigenDelIngreso.seccionDeCredito .obtenidoATravesDeCooperativasDeCredito).esCooperativo =
        true ∧
      (OrigenDelIngreso.seccionDeCredito
        .inversionEnFondosPublicosOValoresDeEmpresasPublicas).esCooperativo = true ∧
      (OrigenDelIngreso.seccionDeCredito .restante).esCooperativo = false := by
  decide

/-- [LRC 16.3 y 22] Los incrementos y disminuciones patrimoniales son siempre resultados
extracooperativos. -/
theorem losIncrementosPatrimonialesSonExtracooperativos :
    (OrigenDelIngreso.incrementoODisminucionPatrimonial).esCooperativo = false := by
  decide

example : ingresosCooperativos
    [(.actividadCooperativizadaConSocios, euros 100),
     (.actividadCooperativizadaConTercerosNoSocios, euros 40)] = euros 100 := by decide
example : ingresosExtracooperativos
    [(.actividadCooperativizadaConSocios, euros 100),
     (.actividadCooperativizadaConTercerosNoSocios, euros 40)] = euros 40 := by decide
example : ingresosCooperativos
    [(.actividadCooperativizadaConSocios, euros 100)] + ingresosExtracooperativos
      [(.actividadCooperativizadaConSocios, euros 100)] = euros 100 := by decide

/-- [LRC 18.3] Intereses devengados por las aportaciones obligatorias o voluntarias al capital
social. -/
structure InteresesDeLasAportaciones where
  /-- Intereses devengados en el ejercicio. -/
  intereses : Centimos := 0
  /-- Tipo de interés aplicado, en puntos básicos. -/
  tipoAplicado : PuntosBasicos := 0
  /-- [LRC 18.3] Tipo básico del Banco de España vigente en la fecha de cierre del ejercicio. -/
  tipoBasicoDelBancoDeEspana : PuntosBasicos := 0
  /-- [LRC 18.3] Los intereses se devengan a un asociado y no a un socio. -/
  esAsociado : Bool := false
  deriving Repr, DecidableEq

/-- [LRC 18.3] Margen sobre el tipo básico del Banco de España: tres puntos para los socios y cinco
para los asociados. -/
def margenSobreElTipoBasico (esAsociado : Bool) : PuntosBasicos := if esAsociado then 500 else 300

/-- [LRC 18.3] Tipo máximo deducible: el básico del Banco de España más el margen. -/
def InteresesDeLasAportaciones.tipoMaximoDeducible (i : InteresesDeLasAportaciones) : PuntosBasicos :=
  i.tipoBasicoDelBancoDeEspana + margenSobreElTipoBasico i.esAsociado

/-- [LRC 18.3] Los intereses son deducibles solo si el tipo no excede del máximo; si lo excede, no lo
es ninguno de ellos. -/
def InteresesDeLasAportaciones.importeDeducible (i : InteresesDeLasAportaciones) : Centimos :=
  if i.tipoAplicado ≤ i.tipoMaximoDeducible then i.intereses else 0

/-- [LRC 18.3] El margen de los asociados es de cinco puntos y el de los socios de tres: el mismo tipo
básico permite deducir más a la aportación del asociado. -/
theorem elMargenDeLosAsociadosEsDeCincoPuntos :
    margenSobreElTipoBasico true = 500 ∧ margenSobreElTipoBasico false = 300 := by
  decide

example : InteresesDeLasAportaciones.tipoMaximoDeducible
    { tipoBasicoDelBancoDeEspana := 300 } = 600 := by decide
example : InteresesDeLasAportaciones.tipoMaximoDeducible
    { tipoBasicoDelBancoDeEspana := 300, esAsociado := true } = 800 := by decide
example : InteresesDeLasAportaciones.importeDeducible
    { intereses := euros 1000, tipoAplicado := 600, tipoBasicoDelBancoDeEspana := 300 } =
    euros 1000 := by decide
example : InteresesDeLasAportaciones.importeDeducible
    { intereses := euros 1000, tipoAplicado := 601, tipoBasicoDelBancoDeEspana := 300 } = 0 := by
  decide
example : InteresesDeLasAportaciones.importeDeducible
    { intereses := euros 1000, tipoAplicado := 700, tipoBasicoDelBancoDeEspana := 300,
      esAsociado := true } = euros 1000 := by decide

/-- [LRC 19.1] Dotación al Fondo de Educación y Promoción del ejercicio. -/
structure DotacionAlFondoDeEducacionYPromocion where
  /-- Dotación efectuada. -/
  dotacion : Centimos := 0
  /-- Excedentes netos del ejercicio. -/
  excedentesNetos : Centimos := 0
  deriving Repr, DecidableEq

/-- [LRC 19.1] La cuantía deducible de la dotación no puede exceder del 30 por 100 de los excedentes
netos del ejercicio. -/
def limiteDeLaDotacionAlFondoDeEducacionYPromocion : Porcentaje := 30

/-- [LRC 19.1] Importe deducible de la dotación al Fondo de Educación y Promoción. -/
def DotacionAlFondoDeEducacionYPromocion.importeDeducible
    (d : DotacionAlFondoDeEducacionYPromocion) : Centimos :=
  minCentimos d.dotacion
    (aplicarPorcentaje d.excedentesNetos limiteDeLaDotacionAlFondoDeEducacionYPromocion)

/-- [LRC 19.1] La dotación deducible al Fondo de Educación y Promoción nunca excede del 30 por 100 de
los excedentes netos del ejercicio. -/
theorem laDotacionDeducibleNoExcedeDel30PorCiento (d : DotacionAlFondoDeEducacionYPromocion) :
    d.importeDeducible ≤ aplicarPorcentaje d.excedentesNetos 30 :=
  minCentimos_le_der _ _

/-- [LRC 19.4] La aplicación del Fondo a finalidades distintas de las aprobadas es ingreso del
ejercicio en que se produce, por el importe indebidamente aplicado. -/
def ingresoPorLaAplicacionIndebidaDelFondo (cantidadAplicada : Centimos)
    (seAplicoAFinalidadesDistintas : Bool) : Centimos :=
  if seAplicoAFinalidadesDistintas then cantidadAplicada else 0

/-- [LRC 19.7] Las partidas trasladadas a la cuenta de resultados del Fondo no se tienen en cuenta
para determinar la base imponible. -/
def seComputaEnLaBaseImponible (procedeDeLaCuentaDeResultadosDelFondo : Bool) : Bool :=
  !procedeDeLaCuentaDeResultadosDelFondo

example : DotacionAlFondoDeEducacionYPromocion.importeDeducible
    { dotacion := euros 1000, excedentesNetos := euros 10000 } = euros 1000 := by decide
example : DotacionAlFondoDeEducacionYPromocion.importeDeducible
    { dotacion := euros 5000, excedentesNetos := euros 10000 } = euros 3000 := by decide
example : ingresoPorLaAplicacionIndebidaDelFondo (euros 400) true = euros 400 := by decide
example : ingresoPorLaAplicacionIndebidaDelFondo (euros 400) false = 0 := by decide
example : seComputaEnLaBaseImponible false = true := by decide

/-- [LRC 20] Gastos no deducibles en la determinación de la base imponible. -/
structure GastosNoDeducibles where
  /-- [LRC 20] Cantidades distribuidas a los socios a cuenta de sus excedentes. -/
  cantidadesACuentaDeExcedentes : Centimos := 0
  /-- [LRC 20] Valor asignado en cuentas a las entregas, servicios, prestaciones o rentas de los
  socios. -/
  valorAsignadoEnCuentas : Centimos := 0
  /-- [LRC 20 con el art. 15] Valor de mercado de esas entregas, servicios, prestaciones o rentas. -/
  valorDeMercado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LRC 20] Importe no deducible: las cantidades a cuenta de los excedentes y el exceso de valor
asignado en cuentas sobre el valor de mercado. -/
def GastosNoDeducibles.importeNoDeducible (g : GastosNoDeducibles) : Centimos :=
  g.cantidadesACuentaDeExcedentes + (g.valorAsignadoEnCuentas - g.valorDeMercado)

/-- [LRC 20] Asignar en cuentas a las entregas de los socios un valor superior al de mercado no
aumenta el gasto deducible: todo el exceso es no deducible. -/
theorem elExcesoDeValorSobreElDeMercadoNoEsDeducible :
    (GastosNoDeducibles.importeNoDeducible
        { valorAsignadoEnCuentas := euros 150, valorDeMercado := euros 100 }) =
      euros 50 ∧
    (GastosNoDeducibles.importeNoDeducible
        { valorAsignadoEnCuentas := euros 100, valorDeMercado := euros 100 }) = 0 := by
  decide

/-- [LRC 22] Variaciones en el valor del patrimonio de la cooperativa. -/
inductive VariacionPatrimonial where
  /-- [LRC 22.2.a)] Aportaciones obligatorias o voluntarias de los socios y asociados al capital
  social. -/
  | aportacionesAlCapital
  /-- [LRC 22.2.a)] Cuotas de ingreso. -/
  | cuotasDeIngreso
  /-- [LRC 22.2.a)] Deducciones en las aportaciones obligatorias por baja de los socios destinadas al
  Fondo de Reserva Obligatorio. -/
  | deduccionesPorBajaDestinadasAlFondoDeReserva
  /-- [LRC 22.2.b)] Compensación por los socios de las pérdidas sociales que les han sido
  imputadas. -/
  | compensacionDePerdidasSociales
  /-- [LRC 22.2.c)] Resultados de la regularización de los elementos del activo cuando lo disponga la
  Ley especial que la autorice. -/
  | regularizacionDeElementosDelActivo
  /-- [LRC 22.3] Reducciones del capital social por baja de los socios. -/
  | reduccionDeCapitalPorBajaDeSocios
  /-- Incremento patrimonial por cualquier otra alteración en la composición del patrimonio. -/
  | incrementoPorOtraAlteracion
  /-- Disminución patrimonial por cualquier otra alteración en la composición del patrimonio. -/
  | disminucionPorOtraAlteracion
  deriving Repr, DecidableEq

/-- [LRC 22.2] ¿Se considera incremento patrimonial? -/
def VariacionPatrimonial.esIncrementoPatrimonial : VariacionPatrimonial → Bool
  | .incrementoPorOtraAlteracion => true
  | _ => false

/-- [LRC 22.2 y 22.3] ¿Se considera disminución patrimonial? -/
def VariacionPatrimonial.esDisminucionPatrimonial : VariacionPatrimonial → Bool
  | .disminucionPorOtraAlteracion => true
  | _ => false

/-- [LRC 22.2 y 22.3] Las aportaciones al capital, las cuotas de ingreso, la compensación de las
pérdidas imputadas y la regularización autorizada no son incremento patrimonial, y la reducción del
capital por baja de los socios no es disminución: no alteran la base imponible. -/
theorem lasAportacionesYLasCuotasNoSonVariacionPatrimonialGravable :
    (VariacionPatrimonial.aportacionesAlCapital).esIncrementoPatrimonial = false ∧
      (VariacionPatrimonial.cuotasDeIngreso).esIncrementoPatrimonial = false ∧
      (VariacionPatrimonial.deduccionesPorBajaDestinadasAlFondoDeReserva).esIncrementoPatrimonial =
        false ∧
      (VariacionPatrimonial.compensacionDePerdidasSociales).esIncrementoPatrimonial = false ∧
      (VariacionPatrimonial.regularizacionDeElementosDelActivo).esIncrementoPatrimonial = false ∧
      (VariacionPatrimonial.reduccionDeCapitalPorBajaDeSocios).esDisminucionPatrimonial = false := by
  decide

/-- [LRC 7.a) y 8] Cooperativa de trabajo asociado que acredita los requisitos del art. 8: es
especialmente protegida. -/
def cooperativaDeTrabajoAsociado : SociedadCooperativa :=
  { clase := .trabajoAsociado, requisitos := .deTrabajoAsociado {} }

/-- [LRC 7.b) y 9] Cooperativa agroalimentaria que acredita los requisitos del art. 9: es especialmente
protegida. -/
def cooperativaAgraria : SociedadCooperativa :=
  { clase := .agraria, requisitos := .agrarios {} }

/-- [LRC 35.3] Cooperativa de segundo grado mixta: asocia a cooperativas protegidas y a cooperativas
especialmente protegidas. Por eso no es ella misma especialmente protegida ([LRC 35.2]) y su única
bonificación es la del art. 35.3, sobre la cuota de las operaciones con las asociadas especialmente
protegidas. -/
def cooperativaDeSegundoGradoMixta : SociedadCooperativa :=
  { clase := .segundoGrado, grado := .segundoOUlterior,
    clasesDeLasCooperativasAsociadas :=
      [.fiscalmenteProtegida .protegida, .fiscalmenteProtegida .especialmenteProtegida] }

/-- [LRC 13.16] Cooperativa que no realiza la auditoría externa cuando procede: pierde la condición de
fiscalmente protegida y tributa al tipo general por la totalidad de sus resultados. -/
def cooperativaNoProtegida : SociedadCooperativa :=
  { circunstancias := { seRealizoLaAuditoriaExternaCuandoProcede := false } }

/-- [LRC 13.16] La misma cooperativa de trabajo asociado, sin la auditoría externa que procede: pierde
la condición de fiscalmente protegida. -/
def cooperativaDeTrabajoAsociadoSinAuditoria : SociedadCooperativa :=
  { clase := .trabajoAsociado, requisitos := .deTrabajoAsociado {},
    circunstancias := { seRealizoLaAuditoriaExternaCuandoProcede := false } }

/-! ## Cuota íntegra, compensación de cuotas negativas y bonificaciones (arts. 23 a 26 y 35.3) -/

/-- [LRC 33.2.a)] Tipo del 20 por 100 aplicable a la base imponible de los resultados cooperativos de
las cooperativas protegidas. -/
def tipoDeLosResultadosCooperativos : PuntosBasicos := 2000

/-- [LRC 40.1] Tipo del 26 por 100 aplicable a la base imponible de los resultados cooperativos de las
cooperativas de crédito. -/
def tipoDeLosResultadosCooperativosDeLaCooperativaDeCredito : PuntosBasicos := 2600

/-- [LRC 33.2.b)] El «tipo general» al que remite la Ley es el del art. 29.1 de la Ley 27/2014, de 27
de noviembre, del Impuesto sobre Sociedades ([LIS 29.1]). -/
def tipoGeneralDelImpuesto : PuntosBasicos :=
  LeyEspanola.IS.TiposCuotaYDeducciones.tipoGeneral

/-- [LRC 33.2.b)] El tipo general del Impuesto sobre Sociedades al que remite la Ley del régimen fiscal
de las cooperativas es el 25 por 100 del art. 29.1 de la Ley 27/2014. -/
theorem elTipoGeneralEsElDelArticulo29_1DeLaLeyDelImpuestoSobreSociedades :
    tipoGeneralDelImpuesto = 2500 := by decide

/-- [LRC 6.2, 33.2 y 40.1] Tipo de gravamen de cada clase de resultado según la clasificación fiscal:
el 20 por 100 —26 en la cooperativa de crédito— al resultado cooperativo, el general al
extracooperativo y el general a la totalidad del resultado de la cooperativa que pierde la
condición. -/
def SociedadCooperativa.tipoDeLosResultados (s : SociedadCooperativa) (t : TipoDeResultado)
    (c : Criterios := {}) : PuntosBasicos :=
  match s.clasificacion c, t with
  | .noProtegida, _ => tipoGeneralDelImpuesto
  | _, .cooperativo =>
      if s.esCooperativaDeCredito then tipoDeLosResultadosCooperativosDeLaCooperativaDeCredito
      else tipoDeLosResultadosCooperativos
  | _, .extracooperativo => tipoGeneralDelImpuesto

example : ({} : SociedadCooperativa).tipoDeLosResultados .cooperativo = 2000 := by decide
example : (SociedadCooperativa.tipoDeLosResultados cooperativaNoProtegida .cooperativo) = 2500 := by
  decide
example : (SociedadCooperativa.tipoDeLosResultados cooperativaDeTrabajoAsociado .cooperativo) =
    2000 := by decide
example : (SociedadCooperativa.tipoDeLosResultados
    cooperativaDeTrabajoAsociado .extracooperativo) = 2500 := by decide
example : (SociedadCooperativa.tipoDeLosResultados
    { esCooperativaDeCredito := true } .cooperativo) = 2600 := by decide

/-- [LRC DA3] Requisitos de la bonificación del 90 por 100 de la cuota íntegra de las cooperativas de
trabajo asociado con al menos un 50 por 100 de socios minusválidos. -/
structure RequisitosDeLaBonificacionDeLaDisposicionAdicionalTercera where
  /-- [LRC DA3.1] Es cooperativa de trabajo asociado fiscalmente protegida. -/
  esCooperativaDeTrabajoAsociadoFiscalmenteProtegida : Bool := false
  /-- [LRC DA3.1] Porcentaje de socios minusválidos que integra. -/
  porcentajeDeSociosMinusvalidos : Porcentaje := 0
  /-- [LRC DA3.1] Esos socios se hallaban en situación de desempleo en el momento de constituirse la
  cooperativa. -/
  esosSociosEstabanEnDesempleoAlConstituirse : Bool := false
  /-- [LRC DA3.1] Años de actividad social. -/
  aniosDeActividadSocial : Nat := 1
  /-- [LRC DA3.1] Se mantiene el referido porcentaje de socios minusválidos. -/
  seMantieneElPorcentajeDeSociosMinusvalidos : Bool := true
  deriving Repr, DecidableEq

/-- [LRC DA3.1] ¿Concurren los requisitos de la bonificación del 90 por 100? -/
def RequisitosDeLaBonificacionDeLaDisposicionAdicionalTercera.seCumplen
    (d : RequisitosDeLaBonificacionDeLaDisposicionAdicionalTercera) : Bool :=
  d.esCooperativaDeTrabajoAsociadoFiscalmenteProtegida && 50 ≤ d.porcentajeDeSociosMinusvalidos &&
    d.esosSociosEstabanEnDesempleoAlConstituirse && d.aniosDeActividadSocial ≤ 5 &&
    d.seMantieneElPorcentajeDeSociosMinusvalidos

/-- [LRC DA3.1] Bonificación del 90 por 100 de la cuota íntegra durante los cinco primeros años de
actividad social. -/
def bonificacionDeLaDisposicionAdicionalTercera
    (d : RequisitosDeLaBonificacionDeLaDisposicionAdicionalTercera) : Porcentaje :=
  if d.seCumplen then 90 else 0

/-- [LRC 34.2] Bonificación del 50 por 100 de la cuota íntegra de las cooperativas especialmente
protegidas. -/
def bonificacionDeLaCuotaIntegra (f : ClasificacionFiscal) : Porcentaje :=
  if f.esEspecialmenteProtegida then 50 else 0

/-- [LRC 35.3] En las cooperativas de segundo grado mixtas —las que asocian a cooperativas protegidas
y a especialmente protegidas— la bonificación del apartado 2 del art. 34 se aplica exclusivamente
sobre la cuota íntegra correspondiente a los resultados procedentes de las operaciones realizadas con
las cooperativas especialmente protegidas.
Caso: con una cuota íntegra de 40.000 euros de la que 10.000 proceden de operaciones con cooperativas
especialmente protegidas, la bonificación es de 5.000 euros y no de 20.000.
Fuente: texto del art. 35.3 de la Ley 20/1990: «se aplicará, exclusivamente, sobre la cuota íntegra
correspondiente a los resultados procedentes de las operaciones realizadas con las cooperativas
especialmente protegidas». -/
def bonificacionDelSegundoGradoMixto
    (cuotaDeLasOperacionesConEspecialmenteProtegidas : Centimos) : Centimos :=
  aplicarPorcentaje cuotaDeLasOperacionesConEspecialmenteProtegidas 50

/-- [LRC 23] Cuota íntegra de la cooperativa: la suma algebraica de las cantidades resultantes de
aplicar a las bases imponibles, positivas o negativas, los tipos de gravamen correspondientes.
Solo es cuota íntegra cuando resulta positiva; si es negativa, es cuota negativa compensable. -/
structure LiquidacionDeLaCooperativa where
  /-- La cooperativa que liquida. -/
  cooperativa : SociedadCooperativa := {}
  /-- [LRC 16.1] Base imponible de los resultados cooperativos. -/
  baseCooperativa : Saldo := 0
  /-- [LRC 16.1] Base imponible de los resultados extracooperativos. -/
  baseExtracooperativa : Saldo := 0
  /-- [LRC 24.1] Cuotas íntegras negativas de períodos anteriores pendientes de compensación. -/
  cuotasNegativasPendientes : Centimos := 0
  /-- [LRC 24.1] Tipo medio de gravamen de la entidad. -/
  tipoMedioDeGravamen : PuntosBasicos := 0
  /-- [LRC DA8] Importe neto de la cifra de negocios de los doce meses anteriores al inicio del
  período impositivo. -/
  cifraDeNegocios : Centimos := 0
  /-- [LRC DT8.1] Volumen de operaciones de los doce meses anteriores al inicio del período. -/
  volumenDeOperaciones : Centimos := 0
  /-- [LRC DA3] Requisitos de la bonificación del 90 por 100. -/
  requisitosDeLaBonificacionDeLaDisposicionAdicionalTercera :
    RequisitosDeLaBonificacionDeLaDisposicionAdicionalTercera := {}
  /-- [LRC 35.3] Cuota íntegra correspondiente a los resultados procedentes de las operaciones
  realizadas con las cooperativas especialmente protegidas, en las cooperativas de segundo grado
  mixtas. Es la única base de la bonificación del art. 35.3; su reparto entre las operaciones con
  cada clase de cooperativa asociada se da como dato y no se deriva del texto. -/
  cuotaDeLasOperacionesConEspecialmenteProtegidas : Centimos := 0
  deriving Repr, DecidableEq

/-- [LRC 34.2 y DA3] Bonificación sobre toda la cuota íntegra. Las dos bonificaciones no se suman —la
suma pasaría del 100 por 100 de la cuota—, sino que se aplica la mayor. No incluye la bonificación del
art. 35.3, que no es un porcentaje de toda la cuota íntegra sino de la parte de ella procedente de las
operaciones con cooperativas especialmente protegidas, y se suma aparte en `importeDeLaBonificacion`.
Interpretación: la disposición adicional tercera y el art. 34.2 bonifican la misma magnitud, la cuota
íntegra, y el texto no dice que sean acumulables; se aplica la más favorable de las dos.
Caso: una cooperativa de trabajo asociado especialmente protegida con el 50 por 100 de socios
minusválidos en su primer año aplica el 90 por 100 de la disposición adicional tercera y no el 50 por
100 del art. 34.2, ni el 140 por 100 que resultaría de sumarlas.
Fuente: texto del art. 34.2 y de la disposición adicional tercera de la Ley 20/1990. -/
def LiquidacionDeLaCooperativa.porcentajeDeBonificacion (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Porcentaje :=
  max (bonificacionDeLaCuotaIntegra (l.cooperativa.clasificacion c))
    (bonificacionDeLaDisposicionAdicionalTercera
      l.requisitosDeLaBonificacionDeLaDisposicionAdicionalTercera)

/-- [LRC 23] Suma algebraica de las cuotas de las dos clases de resultado. -/
def LiquidacionDeLaCooperativa.cuotaIntegraAlgebraica (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Saldo :=
  aplicarPuntosBasicosSaldo l.baseCooperativa (l.cooperativa.tipoDeLosResultados .cooperativo c) +
    aplicarPuntosBasicosSaldo l.baseExtracooperativa
      (l.cooperativa.tipoDeLosResultados .extracooperativo c)

/-- [LRC 23] Cuota íntegra: la suma algebraica cuando resulta positiva. -/
def LiquidacionDeLaCooperativa.cuotaIntegra (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Centimos :=
  partePositiva (l.cuotaIntegraAlgebraica c)

/-- [LRC 24.1] Cuota negativa: el importe de la suma algebraica cuando resulta negativa. -/
def LiquidacionDeLaCooperativa.cuotaNegativa (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Centimos :=
  parteNegativa (l.cuotaIntegraAlgebraica c)

/-- [LRC 34.2, DA3 y 35.3] Importe de las bonificaciones de la cuota íntegra: el porcentaje que
corresponda a la cooperativa aplicado a toda la cuota y, además, la bonificación del art. 35.3 sobre la
parte de la cuota procedente de las operaciones con cooperativas especialmente protegidas.
Interpretación: la bonificación del art. 35.3 se suma a la del art. 34.2 y no se elige la mayor, porque
el art. 35.3 la concede a la cooperativa de segundo grado mixta sobre una base propia —la cuota íntegra
de esas operaciones— distinta de la cuota íntegra sobre la que opera el art. 34.2; como la cooperativa
de segundo grado mixta no es además especialmente protegida ([LRC 35.2]), el porcentaje del art. 34.2
sobre toda la cuota es cero y la del art. 35.3 es la única bonificación que aplica.
Caso: cooperativa de segundo grado mixta con una cuota íntegra de 160.000 euros, de los que 100.000
proceden de operaciones con cooperativas especialmente protegidas: la bonificación es de 50.000 euros
y la cuota tras las bonificaciones de 110.000, no de 80.000 —el 50 por 100 de toda la cuota— ni de
160.000 —sin bonificación—.
Fuente: texto de los arts. 34.2 y 35.3 de la Ley 20/1990. -/
def LiquidacionDeLaCooperativa.importeDeLaBonificacion (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Centimos :=
  aplicarPorcentaje (l.cuotaIntegra c) (l.porcentajeDeBonificacion c) +
    bonificacionDelSegundoGradoMixto l.cuotaDeLasOperacionesConEspecialmenteProtegidas

/-- [LRC 34.2, DA3 y 35.3] Cuota íntegra minorada en la bonificación del 50 por 100 de las cooperativas
especialmente protegidas —o la del 90 por 100 de la disposición adicional tercera— y en la bonificación
del art. 35.3 de las cooperativas de segundo grado mixtas. -/
def LiquidacionDeLaCooperativa.cuotaTrasLasBonificaciones (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Centimos :=
  l.cuotaIntegra c - l.importeDeLaBonificacion c

/-- [LRC 35.3] La cooperativa de segundo grado mixta no bonifica toda su cuota: sin bonificación sobre
la cuota íntegra —no es especialmente protegida—, la que aplica se mide exclusivamente sobre la parte
de ella procedente de las operaciones con las cooperativas especialmente protegidas. -/
theorem laSegundoGradoMixtaSoloBonificaLaParteDeLasOperacionesConEspecialmenteProtegidas
    (l : LiquidacionDeLaCooperativa) (c : Criterios)
    (h : l.porcentajeDeBonificacion c = 0) :
    l.cuotaTrasLasBonificaciones c =
      l.cuotaIntegra c - aplicarPorcentaje l.cuotaDeLasOperacionesConEspecialmenteProtegidas 50 := by
  simp [LiquidacionDeLaCooperativa.cuotaTrasLasBonificaciones,
    LiquidacionDeLaCooperativa.importeDeLaBonificacion, bonificacionDelSegundoGradoMixto,
    aplicarPorcentaje, h]

/-- [LRC 13.9 con 34.2] La clasificación que fija el criterio del art. 13.9 llega hasta la bonificación:
la misma cooperativa agraria con las participaciones del 60 por 100 autorizadas bonifica el 50 por 100
—paga 10.000 euros por una cuota íntegra de 20.000— si la autorización levanta el límite conjunto, y
pierde la condición y la bonificación —y tributa al tipo general, 25.000 euros— si no lo levanta. -/
theorem elCriterioDelArticulo13_9CambiaLaBonificacion :
    (LiquidacionDeLaCooperativa.cuotaTrasLasBonificaciones
        { cooperativa :=
            { cooperativaAgraria with
              circunstancias := { participaciones := participacionesDel60PorCientoAutorizadas } },
          baseCooperativa := euros 100000 }) = euros 10000 ∧
      (LiquidacionDeLaCooperativa.cuotaTrasLasBonificaciones
        { cooperativa :=
            { cooperativaAgraria with
              circunstancias := { participaciones := participacionesDel60PorCientoAutorizadas } },
          baseCooperativa := euros 100000 }
        { laAutorizacionDelMinisterioAlcanzaAlLimiteConjuntoDel50 := false }) =
        euros 25000 := by
  decide

/-- [LRC 24.1, DA8 y DT8] Porcentaje del límite de la compensación: el 70 por 100 general; el 50 y el
25 por 100 de la disposición adicional octava según la cifra de negocios; el 60 por 100 de 2016 para
las cooperativas no comprendidas en ella; y ningún límite en 2015. -/
def LiquidacionDeLaCooperativa.porcentajeDelLimiteDeLaCompensacion
    (l : LiquidacionDeLaCooperativa) : Porcentaje :=
  if l.cooperativa.anioDelPeriodoImpositivo = 2015 then
    (if l.volumenDeOperaciones ≤ eurosC 6010121 4 then 100
     else if l.cifraDeNegocios < euros 20000000 then 100
     else if l.cifraDeNegocios < euros 60000000 then 50
     else 25)
  else if l.cooperativa.anioDelPeriodoImpositivo = 2016 then
    (if l.cifraDeNegocios < euros 20000000 then 60
     else if l.cifraDeNegocios < euros 60000000 then 50
     else 25)
  else if l.cifraDeNegocios < euros 20000000 then 70
  else if l.cifraDeNegocios < euros 60000000 then 50
  else 25

/-- [LRC 24.1] Límite de la compensación de cuotas negativas: el mayor entre el porcentaje de la cuota
íntegra previa y el importe de un millón de euros al tipo medio de gravamen de la entidad, que es
compensable «en todo caso». -/
def importeMaximoCompensable (cuotaIntegraPrevia : Centimos) (porcentaje : Porcentaje)
    (tipoMedioDeGravamen : PuntosBasicos) : Centimos :=
  maxCentimos (aplicarPorcentaje cuotaIntegraPrevia porcentaje)
    (aplicarPuntosBasicos (euros 1000000) tipoMedioDeGravamen)

/-- [LRC 24.1] El límite de la compensación no baja de ninguno de sus dos componentes: ni del
porcentaje de la cuota íntegra previa ni del millón de euros al tipo medio. -/
theorem elLimiteDeLaCompensacionNoBajaDeSusDosComponentes (cuotaIntegraPrevia : Centimos)
    (porcentaje : Porcentaje) (tipoMedioDeGravamen : PuntosBasicos) :
    aplicarPorcentaje cuotaIntegraPrevia porcentaje ≤
        importeMaximoCompensable cuotaIntegraPrevia porcentaje tipoMedioDeGravamen ∧
      aplicarPuntosBasicos (euros 1000000) tipoMedioDeGravamen ≤
        importeMaximoCompensable cuotaIntegraPrevia porcentaje tipoMedioDeGravamen := by
  constructor
  · exact le_maxCentimos_izq _ _
  · exact le_maxCentimos_der _ _

/-- [LRC 24.1] Límite de la compensación de la cooperativa, sobre la cuota íntegra del art. 23 o sobre
la ya bonificada según el criterio. -/
def LiquidacionDeLaCooperativa.limiteDeLaCompensacion (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Centimos :=
  let base :=
    if c.elLimiteDel70SeCalculaSobreLaCuotaSinBonificar then l.cuotaIntegra c
    else l.cuotaTrasLasBonificaciones c
  importeMaximoCompensable base l.porcentajeDelLimiteDeLaCompensacion l.tipoMedioDeGravamen

/-- [LRC 24.1] Compensación que se aplica en el período: la menor entre las cuotas negativas
pendientes y el límite. -/
def LiquidacionDeLaCooperativa.compensacionAplicable (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Centimos :=
  minCentimos l.cuotasNegativasPendientes (l.limiteDeLaCompensacion c)

/-- [LRC 24.1] Cuota íntegra del período una vez compensadas las cuotas negativas. -/
def LiquidacionDeLaCooperativa.cuotaTrasLaCompensacion (l : LiquidacionDeLaCooperativa)
    (c : Criterios := {}) : Centimos :=
  l.cuotaTrasLasBonificaciones c - l.compensacionAplicable c

/-- [LRC 24.1] La compensación aplicada nunca excede de las cuotas negativas pendientes. -/
theorem laCompensacionNoExcedeLasCuotasNegativasPendientes (l : LiquidacionDeLaCooperativa)
    (c : Criterios) : l.compensacionAplicable c ≤ l.cuotasNegativasPendientes :=
  minCentimos_le_izq _ _

/-- [LRC 24.1] La compensación aplicada nunca excede del límite del artículo. -/
theorem laCompensacionNoExcedeElLimite (l : LiquidacionDeLaCooperativa) (c : Criterios) :
    l.compensacionAplicable c ≤ l.limiteDeLaCompensacion c :=
  minCentimos_le_der _ _

/-- [LRC 24.2] La compensación de bases imponibles negativas del art. 26 de la Ley 27/2014 no se aplica
a las cooperativas: la sustituye la compensación de cuotas negativas del art. 24. -/
def seCompensanLasBasesImponiblesNegativasDelArticulo26DeLaLeyDelImpuesto : Bool := false

/-- [LRC 24.2] Las cooperativas no compensan bases imponibles negativas: compensan cuotas. -/
theorem lasCooperativasNoCompensanBasesImponiblesNegativas :
    seCompensanLasBasesImponiblesNegativasDelArticulo26DeLaLeyDelImpuesto = false := rfl

example : importeMaximoCompensable (euros 100000) 70 0 = euros 70000 := by decide
example : importeMaximoCompensable (euros 10000) 70 2500 = euros 250000 := by decide
example : (LiquidacionDeLaCooperativa.cuotaIntegra
    { cooperativa := cooperativaDeTrabajoAsociado, baseCooperativa := 10000000,
      baseExtracooperativa := 5000000 }) = euros 32500 := by decide
example : (LiquidacionDeLaCooperativa.cuotaIntegra
    { cooperativa := cooperativaNoProtegida, baseCooperativa := 10000000,
      baseExtracooperativa := 5000000 }) = euros 37500 := by decide
example : (LiquidacionDeLaCooperativa.cuotaNegativa
    { cooperativa := cooperativaNoProtegida, baseCooperativa := -10000000 }) = euros 25000 := by
  decide
example : (LiquidacionDeLaCooperativa.cuotaIntegra
    { cooperativa := { esCooperativaDeCredito := true }, baseCooperativa := 10000000 }) =
    euros 26000 := by decide
example : (LiquidacionDeLaCooperativa.cuotaIntegra
    { cooperativa := cooperativaNoProtegida, baseCooperativa := -10000000 }) = 0 := by decide
example : (LiquidacionDeLaCooperativa.cuotaTrasLasBonificaciones
    { cooperativa := cooperativaAgraria, baseCooperativa := 10000000 }) = euros 10000 := by decide
example : (LiquidacionDeLaCooperativa.importeDeLaBonificacion
    { cooperativa := cooperativaAgraria, baseCooperativa := 10000000 }) = euros 10000 := by decide
example : (LiquidacionDeLaCooperativa.cuotaIntegra
    { cooperativa := cooperativaDeSegundoGradoMixta, baseCooperativa := euros 800000 }) =
    euros 160000 := by decide
example : (LiquidacionDeLaCooperativa.importeDeLaBonificacion
    { cooperativa := cooperativaDeSegundoGradoMixta, baseCooperativa := euros 800000,
      cuotaDeLasOperacionesConEspecialmenteProtegidas := euros 100000 }) = euros 50000 := by decide
example : (LiquidacionDeLaCooperativa.cuotaTrasLasBonificaciones
    { cooperativa := cooperativaDeSegundoGradoMixta, baseCooperativa := euros 800000,
      cuotaDeLasOperacionesConEspecialmenteProtegidas := euros 100000 }) = euros 110000 := by decide
example : (LiquidacionDeLaCooperativa.cuotaTrasLasBonificaciones
    { cooperativa := cooperativaDeSegundoGradoMixta, baseCooperativa := euros 800000 }) =
    euros 160000 := by decide
example : bonificacionDeLaCuotaIntegra (.fiscalmenteProtegida .especialmenteProtegida) = 50 := by decide
example : bonificacionDeLaCuotaIntegra (.fiscalmenteProtegida .protegida) = 0 := by decide
example : bonificacionDeLaDisposicionAdicionalTercera
    { esCooperativaDeTrabajoAsociadoFiscalmenteProtegida := true, porcentajeDeSociosMinusvalidos := 50,
      esosSociosEstabanEnDesempleoAlConstituirse := true, aniosDeActividadSocial := 5 } = 90 := by
  decide
example : bonificacionDeLaDisposicionAdicionalTercera
    { esCooperativaDeTrabajoAsociadoFiscalmenteProtegida := true, porcentajeDeSociosMinusvalidos := 50,
      esosSociosEstabanEnDesempleoAlConstituirse := true, aniosDeActividadSocial := 6 } = 0 := by
  decide
example : (LiquidacionDeLaCooperativa.porcentajeDelLimiteDeLaCompensacion
    { cifraDeNegocios := euros 10000000 }) = 70 := by decide
example : (LiquidacionDeLaCooperativa.porcentajeDelLimiteDeLaCompensacion
    { cifraDeNegocios := euros 30000000 }) = 50 := by decide
example : (LiquidacionDeLaCooperativa.porcentajeDelLimiteDeLaCompensacion
    { cifraDeNegocios := euros 70000000 }) = 25 := by decide
example : (LiquidacionDeLaCooperativa.porcentajeDelLimiteDeLaCompensacion
    { cooperativa := { anioDelPeriodoImpositivo := 2016 }, cifraDeNegocios := euros 10000000 }) =
    60 := by decide
example : (LiquidacionDeLaCooperativa.porcentajeDelLimiteDeLaCompensacion
    { cooperativa := { anioDelPeriodoImpositivo := 2015 },
      cifraDeNegocios := euros 70000000 }) = 100 := by decide
example : (LiquidacionDeLaCooperativa.compensacionAplicable
    { cooperativa := cooperativaAgraria, baseCooperativa := 10000000,
      cuotasNegativasPendientes := euros 80000, tipoMedioDeGravamen := 2000 }) = euros 80000 := by
  decide
example : (LiquidacionDeLaCooperativa.compensacionAplicable
    { cooperativa := cooperativaAgraria, baseCooperativa := 1000000000,
      cuotasNegativasPendientes := euros 900000, tipoMedioDeGravamen := 2500 }) = euros 700000 := by
  decide
example : (LiquidacionDeLaCooperativa.compensacionAplicable
    { cooperativa := cooperativaAgraria, baseCooperativa := 1000000000,
      cuotasNegativasPendientes := euros 900000, tipoMedioDeGravamen := 2500 }
    { elLimiteDel70SeCalculaSobreLaCuotaSinBonificar := true }) = euros 900000 := by decide

/-- [LRC 6.2 y 33.2.a)] Perder la condición de cooperativa protegida encarece el resultado cooperativo
positivo: pasa del 20 al 25 por 100. -/
theorem perderLaCondicionEncareceElResultadoCooperativo :
    (LiquidacionDeLaCooperativa.cuotaIntegra
        { cooperativa := cooperativaDeTrabajoAsociado, baseCooperativa := 10000000 }) <
      (LiquidacionDeLaCooperativa.cuotaIntegra
        { cooperativa := cooperativaDeTrabajoAsociadoSinAuditoria,
          baseCooperativa := 10000000 }) := by
  decide

/-- [LRC 24.1 y 34.2] El orden entre la bonificación del art. 34.2 y la compensación de cuotas
negativas cambia la cuota a ingresar: con la bonificación aplicada primero, el límite del 70 por 100
se calcula sobre la cuota ya bonificada. -/
theorem elOrdenDeLaBonificacionYLaCompensacionCambiaLaCuotaAIngresar :
    (LiquidacionDeLaCooperativa.cuotaTrasLaCompensacion
        { cooperativa := cooperativaAgraria, baseCooperativa := 1000000000,
          cuotasNegativasPendientes := euros 900000, tipoMedioDeGravamen := 2500 }) = euros 300000 ∧
      (LiquidacionDeLaCooperativa.cuotaTrasLaCompensacion
        { cooperativa := cooperativaAgraria, baseCooperativa := 1000000000,
          cuotasNegativasPendientes := euros 900000, tipoMedioDeGravamen := 2500 }
        { elLimiteDel70SeCalculaSobreLaCuotaSinBonificar := true }) = euros 100000 := by
  decide

/-- [LRC 25] Deducciones por doble imposición: se practican aplicando el tipo que corresponda en
función del carácter cooperativo o extracooperativo de los rendimientos que originan la deducción. -/
def SociedadCooperativa.tipoParaLaDobleImposicion (s : SociedadCooperativa) (t : TipoDeResultado)
    (c : Criterios := {}) : PuntosBasicos :=
  s.tipoDeLosResultados t c

/-- [LRC 25] La deducción por doble imposición de los retornos cooperativos se calcula al 20 por 100 y
no al tipo general: el art. 25 remite al tipo del rendimiento que la origina. -/
theorem laDobleImposicionDeLosRetornosCooperativosSeCalculaAl20 :
    (SociedadCooperativa.tipoParaLaDobleImposicion cooperativaDeTrabajoAsociado .cooperativo) =
        2000 ∧
      (SociedadCooperativa.tipoParaLaDobleImposicion
        cooperativaDeTrabajoAsociado .extracooperativo) = 2500 := by
  decide

/-- [LRC 26] La deducción por creación de empleo alcanza a la admisión definitiva de nuevos socios en
las cooperativas de trabajo asociado o de socios de trabajo en cualquier cooperativa.
Duda: el precepto remite al art. 26 de la Ley 61/1978, de 27 de diciembre, que está derogada; el
texto consolidado no indica cuál es hoy la deducción aplicable, de modo que solo se formaliza el
hecho que la hace nacer.
Caso: la admisión definitiva de un socio de trabajo, superado el período de prueba, en una cooperativa
de trabajo asociado hace nacer la deducción; la contratación de un trabajador por cuenta ajena, no.
Fuente: texto del art. 26 de la Ley 20/1990 y disposición final primera, que deroga el art. 23, uno,
de la Ley 61/1978 «referido a las cooperativas». -/
def laDeduccionPorCreacionDeEmpleoAlcanzaALaAdmisionDeNuevosSocios : Bool := true

/-- [LRC 26] La deducción nace con la admisión definitiva del socio, una vez superado el período de
prueba. -/
def naceLaDeduccionPorCreacionDeEmpleo (admitidoDefinitivamente : Bool) : Bool :=
  admitidoDefinitivamente

/-- [LRC 27] El balance de las cooperativas puede regularizarse en los mismos términos y con los mismos
beneficios que el de las entidades sujetas al Impuesto sobre Sociedades. -/
def puedeRegularizarseElBalance (comoEnElImpuestoSobreSociedades : Bool) : Bool :=
  comoEnElImpuestoSobreSociedades

/-- [LRC 27] No puede disponerse del saldo de la cuenta de la regularización mientras no haya sido
comprobada o no haya transcurrido un año desde la presentación del balance regularizado. -/
def puedeDisponerseDelSaldoDeLaRegularizacion (comprobada : Bool) (anioTranscurrido : Bool) : Bool :=
  comprobada || anioTranscurrido

/-- [LRC 28.1] En los socios de trabajo se distinguen los rendimientos del trabajo personal —los
anticipos laborales— de los del capital mobiliario. -/
def seDistinguenLosRendimientosDelTrabajoYDelCapital : Bool := true

/-- [LRC 29.1] Retornos cooperativos que no se consideran rendimientos del capital mobiliario y no
están sujetos a retención. -/
inductive RetornoNoSujetoARetencion where
  /-- [LRC 29.1.a)] Se incorpora al capital social, incrementando las aportaciones del socio. -/
  | seIncorporaAlCapitalSocial
  /-- [LRC 29.1.b)] Se aplica a compensar las pérdidas sociales de ejercicios anteriores. -/
  | seAplicaACompensarPerdidasDeEjerciciosAnteriores
  /-- [LRC 29.1.c)] Se incorpora a un Fondo Especial hasta que transcurra el plazo de devolución, se
  produzca la baja del socio o se destine a satisfacer pérdidas o a aportaciones al capital. -/
  | seIncorporaAUnFondoEspecial
  deriving Repr, DecidableEq

/-- [LRC 29.1] Los tres supuestos de retorno no sujeto a retención. -/
theorem losRetornosNoSujetosARetencionSonTres :
    [RetornoNoSujetoARetencion.seIncorporaAlCapitalSocial,
     .seAplicaACompensarPerdidasDeEjerciciosAnteriores, .seIncorporaAUnFondoEspecial].length = 3 := by
  decide

/-- [LRC 30.b)] Las pérdidas sociales atribuidas a los socios no se deducen en la base imponible del
Impuesto sobre la Renta de las Personas Físicas. -/
def seDeducenLasPerdidasSocialesEnElIRPF : Bool := false

/-- [LRC 31] Valoración de las participaciones de los socios a efectos del Impuesto sobre el
Patrimonio: las aportaciones desembolsadas del último balance aprobado, con deducción de las pérdidas
sociales no reintegradas. -/
def valoracionDeLasParticipaciones (aportacionesDesembolsadas perdidasNoReintegradas : Centimos) :
    Centimos :=
  aportacionesDesembolsadas - perdidasNoReintegradas

/-- [LRC 32] Deducción de los socios por los retornos cooperativos: el 10 por 100 de los percibidos y
el 5 por 100 cuando se hayan beneficiado de la bonificación del art. 34.2. -/
def deduccionPorLosRetornosCooperativos (retornos : Centimos)
    (seBeneficiaronDeLaBonificacionDel50 : Bool) : Centimos :=
  aplicarPorcentaje retornos (if seBeneficiaronDeLaBonificacionDel50 then 5 else 10)

/-- [LRC 32] La bonificación del 50 por 100 de la cooperativa rebaja a la mitad la deducción del socio:
del 10 al 5 por 100 de los retornos percibidos.
Duda: el art. 32 se deroga en lo que se refiere al Impuesto sobre la Renta de las Personas Físicas por
la disposición derogatoria 1.2.2 de la Ley 35/2006, de 28 de noviembre, de modo que la deducción
subsiste solo para el Impuesto sobre Sociedades.
Caso: un socio que percibe 1.000 euros de retornos deduce 100 euros si la cooperativa no bonificó y 50
si bonificó; si es persona física, no deduce nada desde 2007.
Fuente: texto del art. 32 de la Ley 20/1990 y la nota de derogación que acompaña al precepto en el
texto consolidado. -/
theorem laBonificacionDeLaCooperativaRebajaLaDeduccionDelSocio :
    deduccionPorLosRetornosCooperativos (euros 1000) true = euros 50 ∧
      deduccionPorLosRetornosCooperativos (euros 1000) false = euros 100 := by
  decide

/-! ## Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados (arts. 33.1 y 34.1) -/

/-- [LRC 33.1] Conceptos del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados. -/
inductive ConceptoDeITPAJD where
  /-- Transmisiones patrimoniales onerosas. -/
  | transmisionesPatrimonialesOnerosas
  /-- Operaciones societarias. -/
  | operacionesSocietarias
  /-- [LRC 33.1] Documentos notariales: el gravamen que la exención no alcanza. -/
  | documentosNotariales
  /-- Otros actos jurídicos documentados. -/
  | otrosActosJuridicosDocumentados
  deriving Repr, DecidableEq

/-- [LRC 33.1] ¿Es el concepto el del gravamen que la exención no alcanza?
Interpretación: la Ley remite al «gravamen previsto en el artículo 31.1 del texto refundido ... de
1980», que gravaba los documentos notariales; en el texto refundido vigente, aprobado por el Real
Decreto Legislativo 1/1993, ese gravamen es el del art. 31.2 —la cuota gradual de las primeras copias
de escrituras y actas notariales inscribibles—, porque el art. 31.1 pasó a regular el papel timbrado.
Caso: una cooperativa protegida que eleva a escritura pública una ampliación de capital no paga el
impuesto por operaciones societarias, pero sí la cuota gradual de actos jurídicos documentados.
Fuente: texto del art. 33.1 de la Ley 20/1990 y del art. 31 del texto refundido aprobado por el Real
Decreto Legislativo 1/1993 (BOE-A-1993-25359), donde el apartado 1 regula el papel timbrado y el
apartado 2 la cuota gradual de los documentos notariales. -/
def ConceptoDeITPAJD.esElGravamenQueLaExencionNoAlcanza : ConceptoDeITPAJD → Bool
  | .documentosNotariales => true
  | _ => false

/-- [LRC 33.1 y 34.1] Actos, contratos y operaciones a que se refieren las exenciones. -/
inductive ActoOGravamen where
  /-- [LRC 33.1.a)] Acto de constitución. -/
  | constitucion
  /-- [LRC 33.1.a)] Ampliación de capital. -/
  | ampliacionDeCapital
  /-- [LRC 33.1.a)] Fusión. -/
  | fusion
  /-- [LRC 33.1.a)] Escisión. -/
  | escision
  /-- [LRC 33.1.b)] Constitución de préstamos, incluso los representados por obligaciones. -/
  | constitucionDePrestamo
  /-- [LRC 33.1.b)] Cancelación de préstamos. -/
  | cancelacionDePrestamo
  /-- [LRC 33.1.c)] Adquisiciones de bienes y derechos que se integren en el Fondo de Educación y
  Promoción. -/
  | adquisicionParaElFondoDeEducacionYPromocion
  /-- [LRC 34.1] Adquisición de bienes y derechos destinados directamente al cumplimiento de los fines
  sociales y estatutarios. -/
  | adquisicionParaFinesSocialesYEstatutarios
  /-- Cualquier otro acto, contrato u operación. -/
  | otro
  deriving Repr, DecidableEq

/-- [LRC 33.1] ¿Está el acto en la relación de las letras a) a c)? -/
def ActoOGravamen.delApartado1DelArticulo33 : ActoOGravamen → Bool
  | .constitucion | .ampliacionDeCapital | .fusion | .escision | .constitucionDePrestamo
  | .cancelacionDePrestamo | .adquisicionParaElFondoDeEducacionYPromocion => true
  | _ => false

/-- [LRC 34.1] ¿Es una adquisición destinada directamente a los fines sociales y estatutarios? -/
def ActoOGravamen.esAdquisicionParaLosFinesSocialesYEstatutarios : ActoOGravamen → Bool
  | .adquisicionParaFinesSocialesYEstatutarios => true
  | _ => false

/-- [LRC 33.1] ¿Es un acto de constitución o de ampliación de capital? -/
def ActoOGravamen.esConstitucionOAmpliacionDeCapital : ActoOGravamen → Bool
  | .constitucion | .ampliacionDeCapital => true
  | _ => false

/-- [LRC 33.1] ¿Está exenta del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados la cooperativa fiscalmente protegida? La exención alcanza a los actos de las letras a) a
c) por cualquiera de los conceptos, salvo el gravamen de los documentos notariales. -/
def estaExentaDelITPAJD (f : ClasificacionFiscal) (a : ActoOGravamen) (k : ConceptoDeITPAJD)
    (c : Criterios := {}) : Bool :=
  (f.esFiscalmenteProtegida &&
      (if c.laListaDelArticulo33_1LimitaLaExencion then a.delApartado1DelArticulo33 else true) &&
      !k.esElGravamenQueLaExencionNoAlcanza) ||
    (f.esEspecialmenteProtegida && a.esAdquisicionParaLosFinesSocialesYEstatutarios)

/-- [LRC 33.1] La cooperativa protegida no está exenta del gravamen de los documentos notariales: la
propia letra del precepto lo exceptúa. -/
theorem laCooperativaProtegidaNoEstaExentaDeLosDocumentosNotariales (f : ClasificacionFiscal)
    (a : ActoOGravamen) (c : Criterios) (hf : f.esFiscalmenteProtegida = true)
    (hespecial : f.esEspecialmenteProtegida = false) :
    estaExentaDelITPAJD f a .documentosNotariales c = false := by
  simp [estaExentaDelITPAJD, hf, hespecial, ConceptoDeITPAJD.esElGravamenQueLaExencionNoAlcanza]

/-- [LRC 33.1] La exención alcanza a los actos de la relación del artículo por los conceptos que no
sean el gravamen de los documentos notariales. -/
theorem laExencionDelArticulo33_1AlcanzaALosActosDeSuRelacion (a : ActoOGravamen)
    (ha : a.delApartado1DelArticulo33 = true) (c : Criterios) :
    estaExentaDelITPAJD (.fiscalmenteProtegida .protegida) a .operacionesSocietarias c = true := by
  simp [estaExentaDelITPAJD, ha, ClasificacionFiscal.esFiscalmenteProtegida,
    ClasificacionFiscal.esEspecialmenteProtegida,
    ConceptoDeITPAJD.esElGravamenQueLaExencionNoAlcanza]

/-- [LRC 34.1] La cooperativa especialmente protegida está exenta, además, por las adquisiciones
destinadas directamente al cumplimiento de sus fines sociales y estatutarios, cualquiera que sea el
concepto. -/
theorem laEspecialmenteProtegidaEstaExentaAlAdquirirParaSusFinesSociales :
    estaExentaDelITPAJD (.fiscalmenteProtegida .especialmenteProtegida)
        .adquisicionParaFinesSocialesYEstatutarios .documentosNotariales =
      true := by
  simp [estaExentaDelITPAJD, ClasificacionFiscal.esEspecialmenteProtegida,
    ActoOGravamen.esAdquisicionParaLosFinesSocialesYEstatutarios]

/-- [LRC 33.1] El criterio sobre el alcance de la relación de actos cambia el resultado: la compra de
un local para la sede no está exenta con la lectura adoptada y sí con la otra. -/
theorem laCompraDeUnLocalEstaExentaSegunElCriterio :
    estaExentaDelITPAJD (.fiscalmenteProtegida .protegida) .otro .transmisionesPatrimonialesOnerosas
        { laListaDelArticulo33_1LimitaLaExencion := true } = false ∧
      estaExentaDelITPAJD (.fiscalmenteProtegida .protegida) .otro
        .transmisionesPatrimonialesOnerosas
        { laListaDelArticulo33_1LimitaLaExencion := false } = true := by
  decide

example : estaExentaDelITPAJD (.fiscalmenteProtegida .protegida) .constitucion
    .operacionesSocietarias = true := by decide
example : estaExentaDelITPAJD (.fiscalmenteProtegida .protegida) .constitucion
    .documentosNotariales = false := by decide
example : estaExentaDelITPAJD .noProtegida .constitucion .operacionesSocietarias = false := by decide
example : estaExentaDelITPAJD (.fiscalmenteProtegida .especialmenteProtegida)
    .adquisicionParaFinesSocialesYEstatutarios .documentosNotariales = true := by decide

/-! ## Tributos locales: Actividades Económicas y Bienes Inmuebles (art. 33.4) -/

/-- [LRC 33.4] Tributos locales bonificados. -/
inductive TributoLocal where
  /-- [LRC 33.4.a)] Impuesto sobre Actividades Económicas. -/
  | actividadesEconomicas
  /-- [LRC 33.4.b)] Impuesto sobre Bienes Inmuebles de los bienes de naturaleza rústica. -/
  | bienesInmueblesDeNaturalezaRustica
  /-- Impuesto sobre Bienes Inmuebles de los bienes de naturaleza urbana, que no se bonifica. -/
  | bienesInmueblesDeNaturalezaUrbana
  deriving Repr, DecidableEq

/-- [LRC 33.4.b)] ¿Es la clase agraria o de explotación comunitaria de la tierra? -/
def ClaseDeCooperativa.esAgrariaODeExplotacionComunitaria : ClaseDeCooperativa → Bool
  | .agraria | .explotacionComunitariaDeLaTierra => true
  | _ => false

/-- [LRC 33.4] Bonificación del 95 por 100 de la cuota y, en su caso, de los recargos: la del
Impuesto sobre Actividades Económicas alcanza a toda cooperativa fiscalmente protegida y la del
Impuesto sobre Bienes Inmuebles solo a los bienes rústicos de las cooperativas agrarias y de
explotación comunitaria de la tierra. -/
def bonificacionDeLosTributosLocales (clase : ClaseDeCooperativa) (f : ClasificacionFiscal) :
    TributoLocal → Porcentaje
  | .actividadesEconomicas => if f.esFiscalmenteProtegida then 95 else 0
  | .bienesInmueblesDeNaturalezaRustica =>
      if f.esFiscalmenteProtegida && clase.esAgrariaODeExplotacionComunitaria then 95 else 0
  | .bienesInmueblesDeNaturalezaUrbana => 0

/-- [LRC 33.4] La cooperativa que no es fiscalmente protegida no disfruta de ninguna de las
bonificaciones de los tributos locales. -/
theorem laCooperativaNoProtegidaNoTieneBonificacionLocal (clase : ClaseDeCooperativa)
    (t : TributoLocal) : bonificacionDeLosTributosLocales clase .noProtegida t = 0 := by
  cases t <;> simp [bonificacionDeLosTributosLocales, ClasificacionFiscal.esFiscalmenteProtegida]

/-- [LRC 33.4] La bonificación del Impuesto sobre Bienes Inmuebles alcanza solo a los bienes rústicos
de las cooperativas agrarias y de explotación comunitaria de la tierra: una cooperativa de trabajo
asociado no la tiene, aunque sea especialmente protegida. -/
theorem elIBIRusticoSoloSeBonificaEnLasAgrariasYEnLasDeExplotacionComunitaria :
    bonificacionDeLosTributosLocales .agraria (.fiscalmenteProtegida .protegida)
        .bienesInmueblesDeNaturalezaRustica = 95 ∧
      bonificacionDeLosTributosLocales .explotacionComunitariaDeLaTierra
          (.fiscalmenteProtegida .protegida) .bienesInmueblesDeNaturalezaRustica = 95 ∧
      bonificacionDeLosTributosLocales .trabajoAsociado (.fiscalmenteProtegida .protegida)
          .bienesInmueblesDeNaturalezaRustica = 0 ∧
      bonificacionDeLosTributosLocales .trabajoAsociado (.fiscalmenteProtegida .protegida)
          .actividadesEconomicas = 95 := by
  decide

/-! ## Libertad de amortización e Impuesto sobre el Tráfico (arts. 33.3 y 33.5) -/

/-- [LRC 33.3] Datos de la libertad de amortización de los elementos de activo fijo nuevo
amortizable. -/
structure LibertadDeAmortizacion where
  /-- [LRC 33.3] Los elementos se adquirieron dentro de los tres años siguientes a la inscripción en el
  Registro de Cooperativas. -/
  adquiridosDentroDeLosTresAniosDesdeLaInscripcion : Bool := true
  /-- [LRC 33.3] Amortización normal practicada en el ejercicio. -/
  amortizacionNormalDelEjercicio : Centimos := 0
  /-- [LRC 33.3] Amortización mínima del ejercicio. -/
  amortizacionMinimaDelEjercicio : Centimos := 0
  /-- [LRC 33.3] Saldo de la cuenta de resultados cooperativos. -/
  saldoDeLaCuentaDeResultadosCooperativos : Centimos := 0
  /-- [LRC 33.3] Aplicaciones obligatorias al Fondo de Reserva Obligatorio. -/
  aplicacionesObligatoriasAlFondoDeReserva : Centimos := 0
  /-- [LRC 33.3] Participaciones del personal asalariado. -/
  participacionesDelPersonalAsalariado : Centimos := 0
  deriving Repr, DecidableEq

/-- [LRC 33.3] Importe máximo deducible por libertad de amortización: el saldo de la cuenta de
resultados cooperativos minorado en las aplicaciones obligatorias al Fondo de Reserva Obligatorio y en
las participaciones del personal asalariado. -/
def LibertadDeAmortizacion.importeMaximoDeducible (l : LibertadDeAmortizacion) : Centimos :=
  if l.adquiridosDentroDeLosTresAniosDesdeLaInscripcion &&
      l.amortizacionMinimaDelEjercicio ≤ l.amortizacionNormalDelEjercicio then
    l.saldoDeLaCuentaDeResultadosCooperativos - l.aplicacionesObligatoriasAlFondoDeReserva -
      l.participacionesDelPersonalAsalariado
  else 0

/-- [LRC 33.3] La libertad de amortización no puede exceder del saldo de la cuenta de resultados
cooperativos: las aplicaciones obligatorias al Fondo y las participaciones del personal asalariado la
reducen. -/
theorem laLibertadDeAmortizacionNoExcedeElSaldoCooperativo (l : LibertadDeAmortizacion) :
    l.importeMaximoDeducible ≤ l.saldoDeLaCuentaDeResultadosCooperativos := by
  unfold LibertadDeAmortizacion.importeMaximoDeducible
  split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)
  · exact Nat.zero_le _

example : LibertadDeAmortizacion.importeMaximoDeducible
    { saldoDeLaCuentaDeResultadosCooperativos := euros 10000,
      aplicacionesObligatoriasAlFondoDeReserva := euros 2000,
      participacionesDelPersonalAsalariado := euros 1000 } = euros 7000 := by decide
example : LibertadDeAmortizacion.importeMaximoDeducible
    { saldoDeLaCuentaDeResultadosCooperativos := euros 10000,
      amortizacionMinimaDelEjercicio := euros 500,
      amortizacionNormalDelEjercicio := euros 400 } = 0 := by decide
example : LibertadDeAmortizacion.importeMaximoDeducible
    { saldoDeLaCuentaDeResultadosCooperativos := euros 10000,
      adquiridosDentroDeLosTresAniosDesdeLaInscripcion := false } = 0 := by decide

/-- [LRC 33.5] Exención en el Impuesto General sobre el Tráfico de las Empresas de las operaciones
sujetas que las cooperativas realicen entre sí o con sus socios en Canarias, Ceuta y Melilla, salvo
las ventas, entregas o transmisiones de bienes inmuebles.
Simplificación: el beneficio se modela tal como lo enuncia el precepto, sin entrar en la sucesión del
tributo por el Impuesto General Indirecto Canario y el Impuesto sobre la Producción, los Servicios y
las Importaciones, que el texto consolidado no menciona.
Caso: una cooperativa vende a sus socios en Canarias un producto de su actividad y no paga el tributo;
si les transmite un inmueble, la venta queda fuera de la exención.
Fuente: texto del art. 33.5 de la Ley 20/1990. -/
def estaExentaDelImpuestoGeneralSobreElTraficoDeLasEmpresas
    (esOperacionEntreCooperativasOConSusSocios : Bool) (esVentaDeInmueble : Bool) : Bool :=
  esOperacionEntreCooperativasOConSusSocios && !esVentaDeInmueble

/-- [LRC 33.5] La exención del Impuesto General sobre el Tráfico de las Empresas no alcanza a las
ventas, entregas o transmisiones de bienes inmuebles. -/
theorem laExencionDelIGENoAlcanzaALosInmuebles :
    estaExentaDelImpuestoGeneralSobreElTraficoDeLasEmpresas true true = false ∧
      estaExentaDelImpuestoGeneralSobreElTraficoDeLasEmpresas true false = true ∧
      estaExentaDelImpuestoGeneralSobreElTraficoDeLasEmpresas false false = false := by
  decide

/-! ## Cooperativas de segundo grado, uniones y aplicación de los beneficios (arts. 35 a 38) -/

/-- [LRC 35.3] La bonificación del segundo grado mixto, ya integrada en la liquidación
(`LiquidacionDeLaCooperativa.importeDeLaBonificacion`), no alcanza a toda la cuota: solo a la parte que
corresponde a las operaciones con las cooperativas especialmente protegidas. -/
theorem laBonificacionDelSegundoGradoMixtoNoAlcanzaATodaLaCuota :
    bonificacionDelSegundoGradoMixto (euros 10000) = euros 5000 ∧
      bonificacionDelSegundoGradoMixto (euros 10000) <
        aplicarPorcentaje (euros 40000) 50 := by
  decide

/-- [LRC 35.2 y 35.3] La cooperativa de segundo grado mixta no es especialmente protegida: la
bonificación del art. 34.2 sobre toda su cuota íntegra es cero y la única que aplica es la del art.
35.3, medida sobre la parte de la cuota de las operaciones con sus asociadas especialmente protegidas. -/
theorem laSegundoGradoMixtaNoBonificaSuCuotaIntegra :
    (LiquidacionDeLaCooperativa.porcentajeDeBonificacion
      { cooperativa := cooperativaDeSegundoGradoMixta }) = 0 := by
  decide

/-- [LRC 36] Uniones, federaciones y confederaciones de cooperativas. -/
structure UnionFederacionOConfederacion where
  /-- [LRC 36] Está constituida de acuerdo con lo dispuesto en las Leyes cooperativas. -/
  constituidaConformeALasLeyesCooperativas : Bool := true
  deriving Repr, DecidableEq

/-- [LRC 36.a)] La unión, federación o confederación goza de la exención del Impuesto sobre
Transmisiones Patrimoniales y Actos Jurídicos Documentados para los mismos actos, contratos y
operaciones que las cooperativas especialmente protegidas. -/
def UnionFederacionOConfederacion.tieneLaExencionDelITPAJDDelArticulo36
    (u : UnionFederacionOConfederacion) (a : ActoOGravamen) (k : ConceptoDeITPAJD)
    (c : Criterios := {}) : Bool :=
  u.constituidaConformeALasLeyesCooperativas &&
    estaExentaDelITPAJD (.fiscalmenteProtegida .especialmenteProtegida) a k c

/-- [LRC 36.b)] La unión, federación o confederación está exenta del Impuesto sobre Sociedades. -/
def UnionFederacionOConfederacion.estaExentaDelImpuestoSobreSociedades
    (u : UnionFederacionOConfederacion) : Bool :=
  u.constituidaConformeALasLeyesCooperativas

/-- [LRC 36.c)] La unión, federación o confederación disfruta de la bonificación del 95 por 100 de la
cuota y, en su caso, de los recargos del Impuesto sobre Actividades Económicas. -/
def UnionFederacionOConfederacion.bonificacionDelImpuestoDeActividadesEconomicas
    (u : UnionFederacionOConfederacion) : Porcentaje :=
  if u.constituidaConformeALasLeyesCooperativas then 95 else 0

/-- [LRC 36.a)] La unión, federación o confederación está exenta del Impuesto sobre Transmisiones
Patrimoniales y Actos Jurídicos Documentados exactamente donde lo está una cooperativa especialmente
protegida: el art. 36 remite a sus mismos actos, contratos y operaciones. -/
theorem laUnionEstaExentaDondeLoEstaUnaEspecialmenteProtegida (a : ActoOGravamen)
    (k : ConceptoDeITPAJD) (c : Criterios) :
    UnionFederacionOConfederacion.tieneLaExencionDelITPAJDDelArticulo36 {} a k c =
      estaExentaDelITPAJD (.fiscalmenteProtegida .especialmenteProtegida) a k c := by
  simp [UnionFederacionOConfederacion.tieneLaExencionDelITPAJDDelArticulo36]

/-- [LRC 37] Las exenciones y bonificaciones de la Ley se aplican sin necesidad de previa declaración
administrativa sobre la procedencia de su disfrute. -/
def losBeneficiosSeAplicanSinPreviaDeclaracionAdministrativa : Bool := true

/-- [LRC 37] La concurrencia de una causa de pérdida determina la privación de los beneficios
disfrutados en el ejercicio económico en que se produce. -/
def SociedadCooperativa.sePierdenLosBeneficiosEnElEjercicioDeLaCausa (s : SociedadCooperativa)
    (c : Criterios := {}) : Bool :=
  !(s.causasDePerdida c).isEmpty

/-- [LRC 37 con los arts. 6.2 y 13] La causa de pérdida surtido efecto en el mismo ejercicio: la
cooperativa deja de ser fiscalmente protegida, pierde los beneficios disfrutados en ese ejercicio y,
sin embargo, sigue aplicando las reglas de determinación de la base imponible del capítulo IV —la
separación de resultados— y tributa al tipo general por la totalidad de sus resultados. -/
theorem losBeneficiosSePierdenEnElMismoEjercicioDeLaCausa (s : SociedadCooperativa) (c : Criterios)
    (hinscrita : s.regularmenteConstituidaEInscrita = true)
    (hcausa : (s.causasDePerdida c).isEmpty = false) :
    s.esFiscalmenteProtegida c = false ∧
      s.sePierdenLosBeneficiosEnElEjercicioDeLaCausa c = true ∧
      s.seAplicanLasReglasDelCapituloIV = true := by
  refine ⟨?_, ?_, ?_⟩
  · simp [SociedadCooperativa.esFiscalmenteProtegida, hcausa]
  · simp [SociedadCooperativa.sePierdenLosBeneficiosEnElEjercicioDeLaCausa, hcausa]
  · simp [SociedadCooperativa.seAplicanLasReglasDelCapituloIV, hinscrita]

/-- [LRC 38] La Administración tributaria comprueba que concurren las circunstancias y requisitos para
disfrutar de los beneficios y practica la regularización que resulte procedente. -/
def laAdministracionCompruebaLosRequisitosDeLosBeneficios : Bool := true

/-- [LRC 38] El resultado de las actuaciones se comunica a las Corporaciones Locales y Comunidades
Autónomas interesadas. -/
def elResultadoSeComunicaALasCorporacionesLocalesYALasComunidadesAutonomas : Bool := true

/-! ## Disposiciones adicionales, transitorias y finales -/

/-- [LRC DA1] Sociedad agraria de transformación. -/
structure SociedadAgrariaDeTransformacion where
  /-- [LRC DA1.Uno] Está inscrita en el Registro General de Sociedades Agrarias de Transformación. -/
  inscritaEnElRegistroGeneral : Bool := true
  deriving Repr, DecidableEq

/-- [LRC DA1.Uno] Las sociedades agrarias de transformación quedan sujetas al régimen tributario
general y, en consecuencia, al Impuesto sobre Sociedades. -/
def SociedadAgrariaDeTransformacion.tributaPorElRegimenGeneral
    (s : SociedadAgrariaDeTransformacion) : Bool :=
  s.inscritaEnElRegistroGeneral

/-- [LRC DA1.Dos] Las operaciones de la sociedad agraria de transformación con sus socios se computan
por su valor de mercado. -/
def SociedadAgrariaDeTransformacion.computaLasOperacionesAValorDeMercado
    (s : SociedadAgrariaDeTransformacion) : Bool :=
  s.inscritaEnElRegistroGeneral

/-- [LRC DA1.Tres.a)] Exención total en el Impuesto sobre Transmisiones Patrimoniales y Actos
Jurídicos Documentados para los actos de constitución y ampliación de capital. -/
def SociedadAgrariaDeTransformacion.estaExentaDelITPAJD (s : SociedadAgrariaDeTransformacion)
    (a : ActoOGravamen) : Bool :=
  s.inscritaEnElRegistroGeneral && a.esConstitucionOAmpliacionDeCapital

/-- [LRC DA1.Tres.b)] Bonificación del 95 por 100 de la cuota y recargos del Impuesto sobre
Actividades Económicas correspondientes a las actividades que realice. -/
def SociedadAgrariaDeTransformacion.bonificacionDelImpuestoDeActividadesEconomicas
    (s : SociedadAgrariaDeTransformacion) : Porcentaje :=
  if s.inscritaEnElRegistroGeneral then 95 else 0

/-- [LRC DA1.Tres.a)] La exención del Impuesto sobre Transmisiones Patrimoniales de la sociedad
agraria de transformación es más estrecha que la de la cooperativa protegida: alcanza solo a la
constitución y a la ampliación de capital. -/
theorem laSociedadAgrariaDeTransformacionSoloEstaExentaEnLaConstitucionYLaAmpliacion :
    SociedadAgrariaDeTransformacion.estaExentaDelITPAJD {} .constitucion = true ∧
      SociedadAgrariaDeTransformacion.estaExentaDelITPAJD {} .ampliacionDeCapital = true ∧
      SociedadAgrariaDeTransformacion.estaExentaDelITPAJD {}
          .adquisicionParaElFondoDeEducacionYPromocion = false := by
  decide

/-- [LRC DA2] Magnitudes del régimen que la Ley de Presupuestos Generales del Estado puede modificar. -/
inductive MagnitudModificablePorLaLeyDePresupuestos where
  /-- Los tipos tributarios. -/
  | tiposTributarios
  /-- Los límites cuantitativos. -/
  | limitesCuantitativos
  /-- Los porcentajes. -/
  | porcentajes
  /-- Las causas de pérdida de la condición de cooperativa fiscalmente protegida. -/
  | causasDePerdidaDeLaCondicion
  deriving Repr, DecidableEq

/-- [LRC DA2] Magnitudes del régimen que la Ley de Presupuestos puede modificar. -/
def magnitudesQueLaLeyDePresupuestosPuedeModificar : List MagnitudModificablePorLaLeyDePresupuestos :=
  [.tiposTributarios, .limitesCuantitativos, .porcentajes, .causasDePerdidaDeLaCondicion]

/-- [LRC DA2] Son cuatro magnitudes distintas: tipos, límites, porcentajes y causas de pérdida. La Ley
de Presupuestos puede alterar el régimen entero, de modo que los tipos y los límites de esta Ley no
son una reserva de ley formal. -/
theorem laLeyDePresupuestosPuedeModificarTodoElRegimen :
    magnitudesQueLaLeyDePresupuestosPuedeModificar.eraseDups.length = 4 := by decide

/-- [LRC DA5] No se consideran incrementos patrimoniales los obtenidos por la atribución de bienes y
derechos de las Cámaras Agrarias a partir del 1 de enero de 1994. -/
def laAtribucionDeBienesDeLasCamarasAgrariasEsIncrementoPatrimonial : Bool := false

/-- [LRC DA6] Las actuaciones realizadas en cumplimiento de los programas operativos y planes de
acción de las organizaciones de productores de frutas y hortalizas y de materias grasas no se
consideran, en ningún caso, prestaciones de servicios. -/
def sonPrestacionesDeServiciosLosProgramasOperativosDeLasOrganizacionesDeProductores : Bool := false

/-- [LRC DA7.b)] Límite de la integración en la cuota íntegra de las dotaciones por activos por
impuesto diferido: el 60 por 100 de la cuota íntegra positiva del grupo o de la propia entidad. -/
def limiteDeLasDotacionesPorActivosPorImpuestoDiferido : Porcentaje := 60

/-- [LRC DT1] Operación de transformación en cooperativa. -/
structure TransformacionEnCooperativa where
  /-- [LRC DT1] Los trabajadores son titulares de, al menos, el 50 por 100 del capital social. -/
  trabajadoresTitularesDeAlMenosEl50PorCientoDelCapital : Bool := true
  /-- [LRC DT1] Ningún socio ostenta más del 25 por 100 de dicho capital. -/
  ningunSocioOstentaMasDel25PorCiento : Bool := true
  /-- [LRC DT1] Se realiza dentro de los dos años siguientes a la entrada en vigor de la Ley. -/
  dentroDeLosDosAniosDesdeLaEntradaEnVigor : Bool := true
  deriving Repr, DecidableEq

/-- [LRC DT1] ¿Está exenta del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos
Documentados la operación de transformación en cooperativa? -/
def TransformacionEnCooperativa.estaExentaDelITPAJD
    (t : TransformacionEnCooperativa) : Bool :=
  t.trabajadoresTitularesDeAlMenosEl50PorCientoDelCapital && t.ningunSocioOstentaMasDel25PorCiento &&
    t.dentroDeLosDosAniosDesdeLaEntradaEnVigor

/-- [LRC DT1] La exención de la transformación exige las tres condiciones: el 50 por 100 del capital en
manos de los trabajadores, ningún socio con más del 25 por 100 y la operación dentro de los dos años.
Caso: una transformación con un socio que ostenta el 30 por 100 del capital no está exenta, aunque los
trabajadores sean titulares del 70 por 100 restante. -/
theorem laTransformacionSoloEstaExentaConLasTresCondiciones :
    TransformacionEnCooperativa.estaExentaDelITPAJD {} = true ∧
      TransformacionEnCooperativa.estaExentaDelITPAJD
          { ningunSocioOstentaMasDel25PorCiento := false } = false ∧
      TransformacionEnCooperativa.estaExentaDelITPAJD
          { dentroDeLosDosAniosDesdeLaEntradaEnVigor := false } = false := by
  decide

/-- [LRC DT3] Plazo, en meses, para que las cooperativas que superan el porcentaje del art. 13.9 lo
pongan en conocimiento del Ministerio de Economía y Hacienda. -/
def plazoParaComunicarLasParticipacionesExistentes : Nat := 3

/-- [LRC DT3] Meses de silencio, desde la presentación de la comunicación, que hacen entender
concedida la autorización. -/
def mesesDeSilencioQueOtorganLaAutorizacionDelArticulo13_9 : Nat := 2

/-- [LRC DF1] La Ley entró en vigor el día de su publicación y surtió efectos para los ejercicios que
se inicien a partir de esa fecha. -/
def surteEfectosDesdeElEjercicioQueSeInicieTrasLaPublicacion : Bool := true

example : plazoParaComunicarLasParticipacionesExistentes = 3 := by decide
example : mesesDeSilencioQueOtorganLaAutorizacionDelArticulo13_9 = 2 := by decide
example : limiteDeLasDotacionesPorActivosPorImpuestoDiferido = 60 := by decide
example : laAtribucionDeBienesDeLasCamarasAgrariasEsIncrementoPatrimonial = false := by decide
example : sonPrestacionesDeServiciosLosProgramasOperativosDeLasOrganizacionesDeProductores = false := by
  decide

end LeyEspanola.IS.RegimenCooperativas
