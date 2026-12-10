import LeyEspanola.ITPAJD.TransmisionesYActosJuridicos
import LeyEspanola.FinanciacionCCAA.Tipos

/-!
# Capa paramétrica autonómica del ITP y el AJD: TPO de inmuebles y documentos notariales

El motor estatal (`LeyEspanola.ITPAJD`) aplica los tipos del art. 11.1 de la LITPAJD —6, 4 y 1 por
100— y el 0,50 por 100 del art. 31.2 «siempre que la comunidad autónoma no haya aprobado el tipo de
gravamen». La LITPAJD solo fija, pues, el suelo supletorio: el tipo efectivo de la modalidad de
transmisiones patrimoniales onerosas (TPO) sobre inmuebles y el de la cuota gradual de actos jurídicos
documentados (AJD) sobre documentos notariales los pone cada comunidad autónoma con capacidad
normativa (Ley 22/2009, art. 48 y ss.). Este módulo formaliza esa capa: un registro de parámetros por
comunidad autónoma y las funciones que el motor estatal necesita para liquidar la cuota.

Formalizado:

* el vocabulario de la capa autonómica: los colectivos y las circunstancias a los que las normas
  reservan un tipo reducido (`Colectivo`), el tipo de gravamen como **tipo único o escala por tramos**
  (`FormaDelTipo`), el hecho gravado con sus datos de calificación (`HechoGravado`) y la referencia de
  cada comunidad a la norma que fija sus tipos;
* la aritmética de la escala por tramos (`cuotaEscala`), con el tramo abierto «en adelante» que absorbe
  el exceso de base, y la del tipo único (`aplicarPuntosBasicos` del módulo `ITPAJD.Tipos`);
* la estructura `ParametrosITPAJDAutonomico`: tipo general de TPO de inmuebles (único o escala), tipos
  reducidos de vivienda habitual por colectivo con su tope de valor, tipo general de AJD notarial y la
  lista de tipos reducidos de AJD, con el mismo esquema de colectivo, tope de valor y destino;
* la elección del tipo aplicable en las dos modalidades —el reducido que proceda y, si ninguno, el
  general—, el cálculo de la cuota de TPO y de la cuota de AJD, y la cuota del acto según la modalidad
  que se liquide, porque la cuota gradual de documentos notariales no se acumula a la de transmisiones
  patrimoniales onerosas;
* las parametrizaciones de la Comunidad de Madrid, Galicia, Cataluña, Andalucía y Comunitat Valenciana,
  con la norma autonómica de cada una citada en el docstring de su declaración: en particular la escala
  catalana, la vivienda con protección oficial catalana al 7 por 100 y valenciana al 6 y el 8 por 100,
  los tres tipos reducidos de AJD de Andalucía —1, 0,3 y 0,1 por 100— y los cinco del 0,5 por 100 de
  Galicia;
* el comparador entre comunidades autónomas: la tabla `comparativa` con las dos cuotas de cada una, la
  fila de menor cuota (`masBarataTPO`, `filaMasBarataTPO`) y la elección entre dos comunidades
  (`masBarataEntre`), con el teorema de que ninguna comunidad de la tabla paga menos que la elegida;
* la conexión con el motor estatal: el tipo autonómico entra como `Option PuntosBasicos` en
  `TransmisionesYActosJuridicos.TipoAplicable` y en `TipoDeLaCuotaVariable`, y sin norma autonómica
  rige el supletorio del Estado.

Simplificaciones:

* Los tipos y los topes se toman como **datos** de la capa autonómica (`PuntosBasicos` y `Centimos`) y
  no se derivan de la LITPAJD, que no los contiene.
  Caso: un inmueble de 200.000 € transmite onerosamente en Madrid: la cuota de TPO es 12.000 € con el
  parámetro madrileño del 6 por 100 y 8.000 € con un parámetro del 4 por 100.
  Fuente: LITPAJD arts. 11.1 y 31.2 (BOE-A-1993-25359) y Ley 22/2009, arts. 48 y 50 (BOE-A-2009-20375),
  que atribuyen a las comunidades autónomas la competencia normativa sobre los tipos.
* De cada norma autonómica se modelan los tipos de gravamen y los topes de valor del inmueble, no los
  demás requisitos del tipo reducido (renta de la unidad familiar, patrimonio, plazo de venta de la
  vivienda anterior o empadronamiento): el hecho gravado los recibe ya calificados en el campo
  `colectivo`, y el modelo solo comprueba el colectivo, el valor, la edad y el destino de vivienda
  habitual.
  Caso: un comprador de 30 años con renta de 60.000 € y otro con renta de 20.000 € se modelan igual si
  los dos llegan con `colectivo := some .joven` y la misma base.
  Fuente: las normas autonómicas citadas en cada instancia, que añaden esos requisitos a los tipos.
* El hecho gravado declara **un solo** colectivo, y la lista de tipos reducidos se recorre en orden: si el
  adquirente pertenece a varios, solo puede invocar el que declare, y para el resto de colectivos no
  cumple el requisito. La alternativa —probar todas las combinaciones— multiplicaría los hechos por el
  producto de los colectivos sin añadir nada al cálculo del tipo.
  Caso: un menor de 35 años que además es miembro de una familia numerosa declara `.joven` en Galicia: el
  tipo del 3 por 100 es el mismo que le daría `.familiaNumerosa`, pero en Madrid —donde solo hay tipo
  reducido para familias numerosas— con `.joven` tributa al 6 por 100 y con `.familiaNumerosa` al 4 por
  100.
  Fuente: las normas autonómicas citadas en cada instancia, que regulan cada tipo reducido para un
  colectivo distinto.
* El modelo no recoge las bonificaciones y deducciones autonómicas sobre la cuota (art. 58 LITPAJD),
  que operan después de la cuota íntegra y no sobre el tipo: la capa que aquí se formaliza solo fija
  el tipo de gravamen.
  Caso: la bonificación madrileña del 10 por 100 de la cuota por adquisición de vivienda habitual
  (art. 30 bis del texto refundido madrileño) no se aplica en `cuotaTPO`; se resta después, sobre el
  resultado.
  Fuente: LITPAJD art. 58 (BOE-A-1993-25359) y Decreto Legislativo 1/2010 de la Comunidad de Madrid,
  art. 30 bis (BOCM-m-2010-90068).
* Las comunidades autónomas cuya norma de tipos no se modela toman la parametrización supletoria del
  Estado (`supletorioEstatal`): 6 por 100 en TPO de inmuebles y 50 puntos básicos en AJD notarial, sin
  tipos reducidos. No es una afirmación sobre esas comunidades, sino el valor que la LITPAJD aplica
  cuando no hay tipo autonómico.
  Caso: `parametrosDe .aragon` liquida un inmueble de 200.000 € a 12.000 € de TPO, que es el resultado
  estatal, no el aragonés.
  Fuente: LITPAJD arts. 11.1 y 31.2 (BOE-A-1993-25359).

Interpretaciones:

* Las normas autonómicas usan dos mecanismos que no son el mismo y que el modelo separa: la escala
  progresiva, en la que el tipo de cada tramo grava solo la porción de base comprendida en él
  (`FormaDelTipo.escala`), y la tarifa por escalones de valor, en la que el tipo del escalón que
  alcanza la base se aplica a la base entera (`FormaDelTipo.tipoPorTramo`). La diferencia no es
  terminológica: con 1.000.000 € de base, una escala del 10 y el 12 por 100 con el corte en 600.000 €
  da 108.000 € (600.000 al 10 por 100 y 400.000 al 12 por 100) y un tipo por escalón del 12 por 100
  aplicado a la base entera da 120.000 €.
  Caso: inmueble de 200.000 € con tipos reducidos de jóvenes del 3 por 100 hasta 180.000 € y del 4 por
  100 por encima: como la norma condiciona el tipo al valor del inmueble y no a porciones de base, la
  cuota es el 4 por 100 de los 200.000 €, no el 3 por 100 de 180.000 € más el 4 por 100 de 20.000 €.
  Fuente: Ley 13/1997, de 29 de diciembre, de la Generalitat Valenciana, art. 13.Cuatro y 13.Cinco
  (BOE-A-1998-8202), que enuncian el tipo «cuando el valor del inmueble» no supere el umbral.
* Los topes de valor de los tipos reducidos de vivienda habitual se enuncian sobre «el valor del
  inmueble», magnitud que la LITPAJD sustituye por el valor de referencia cuando es mayor que el precio
  (art. 10.2); la bifurcación queda en
  `Criterios.elTopeDeValorDelTipoReducidoSeCompruebaSobreLaBase` (se adopta la base liquidable, es
  decir, el mayor de los dos valores).
  Caso: vivienda escriturada por 255.000 € con valor de referencia de 245.000 € y tope de 250.000 €:
  con la lectura adoptada el tipo reducido no aplica (la base son 255.000 €) y con la otra sí.
  Fuente: LITPAJD art. 10.2 (BOE-A-1993-25359) y el tope de valor que cada norma autonómica fija para
  su tipo reducido.
* El destino de vivienda habitual que casi todos los tipos reducidos exigen es un requisito **de cada
  tipo** (`TipoReducido.exigeViviendaHabitual`), no una puerta previa de la elección del tipo: el
  art. 13.Dos valenciano reduce el tipo por la calificación del inmueble —la vivienda de protección
  oficial— y no porque vaya a ser la vivienda habitual del adquirente, de modo que un hecho que no la
  declara accede igualmente al 6 por 100. Los tipos que sí la exigen —los de vivienda habitual de
  Galicia y Andalucía, los del 5 por 100 catalanes y los demás de la Comunitat Valenciana— la llevan en
  el campo con su valor por defecto.
  Caso: una vivienda de protección oficial de 150.000 € adquirida como segunda residencia en la
  Comunitat Valenciana tributa 9.000 € —el 6 por 100— y no los 13.500 € del 9 por 100 general.
  Fuente: Ley 13/1997 (BOE-A-1998-8202), art. 13.Dos, y Ley 5/2021 de Andalucía (BOE-A-2021-17915),
  art. 50, que condiciona sus tipos reducidos de AJD al destino de vivienda habitual del adquirente.

Duda:

* Ninguna de las cinco normas ordena los tipos reducidos cuando el adquirente pertenece a más de un
  colectivo (un menor de 35 años que además es miembro de familia numerosa). El modelo aplica el
  primero de la lista que cumple sus requisitos (`seleccionarReducido`) y deja constancia de que el
  orden de la lista es una decisión de quien parametriza, no de la norma.
  Caso: con dos tipos reducidos del 4 y del 5 por 100 ambos aplicables, la cuota depende del orden de
  `tiposReducidosViviendaHabitual`.
  Fuente: las normas autonómicas citadas en cada instancia, que regulan cada tipo reducido en un
  artículo distinto sin fijar preferencia.
* La misma duda alcanza a la lista de AJD y a la vivienda con protección oficial: en Cataluña el 7 por
  100 del art. 641-1.2 y el 5 por 100 de la vivienda habitual del art. 641-5 pueden concurrir sobre la
  misma compra, y el modelo aplica el primero de la lista —la instancia catalana parametriza el 5 por
  100 delante—, porque ninguna de las dos reglas dice cuál prevalece cuando concurren.
  Caso: una vivienda de protección oficial de 200.000 € comprada por un menor de 35 años en Cataluña
  tributa 10.000 € con el orden de la instancia y 14.000 € si la entrada de la vivienda protegida se
  coloca delante.
  Fuente: Decreto Legislativo 1/2024 (BOE-A-2024-6951), arts. 641-1.2 y 641-5.

No formalizado:

- Los requisitos no cuantitativos de los tipos reducidos (renta y patrimonio de la unidad familiar,
  plazo de dos años para vender la vivienda anterior, empadronamiento, obras de rehabilitación) no
  formalizados: cada norma autonómica los fija por remisión y el hecho gravado llega ya calificado en
  `colectivo`. El destino de vivienda habitual sí se modela, como requisito de cada tipo
  (`exigeViviendaHabitual`) que se contrasta con el campo `viviendaHabitual` del hecho.
- Los tipos de TPO distintos del de inmuebles (muebles, derechos reales, préstamos, arrendamientos)
  no formalizados aquí: el motor estatal ya los calcula con el supletorio del art. 11.1 y este módulo
  solo añade la capa de inmuebles y de documentos notariales.
- Las bonificaciones y deducciones autonómicas sobre la cuota (art. 58 LITPAJD) no formalizadas: se
  aplican después de la cuota íntegra y no cambian el tipo, y cada comunidad las regula en artículos
  propios que este módulo no recoge.
- El tipo agravado de los grandes tenedores y de la adquisición de edificios enteros de viviendas que
  algunas comunidades han aprobado no formalizado: es un supuesto subjetivo (número de viviendas en
  propiedad) que no cabe en el hecho gravado, y se registra aquí como no modelado.
- Los tipos de la modalidad de AJD de las letras de cambio y de los documentos administrativos no
  formalizados: la capa autonómica que se modela alcanza solo a los documentos notariales. Tampoco se
  modelan los tipos de AJD que no dependen de un colectivo ni de la calificación del inmueble —el 0,1
  por 100 de las sociedades de garantía recíproca (art. 15.Seis gallego) y el 2 por 100 de la renuncia a
  la exención del IVA (art. 15.Siete), a los que se añade el 3,5 por 100 catalán de la misma renuncia—,
  porque la lista de tipos reducidos del registro se selecciona por el colectivo del hecho gravado.
- Las comunidades autónomas de régimen foral no formalizadas: el IVA, el ITP y el AJD no son tributos
  cedidos en el País Vasco y Navarra, que los regulan por concierto y convenio, de modo que las
  instancias de este módulo no les alcanzan.
-/

namespace LeyEspanola.Territorial.ITPAJDAutonomico

open LeyEspanola.ITPAJD

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que las normas no resuelven. -/
structure Criterios where
  /-- Tope de valor de un tipo reducido: `true` = se comprueba sobre la base liquidable, que es el
  mayor entre el valor de referencia y el precio escriturado (art. 10.2 LITPAJD; lectura adoptada);
  `false` = se comprueba solo sobre el precio declarado por las partes.
  Caso: vivienda escriturada por 255.000 € con valor de referencia de 245.000 € y tope de 250.000 €:
  con `true` el tipo reducido no aplica y con `false` sí.
  Fuente: LITPAJD art. 10.2 (BOE-A-1993-25359). -/
  elTopeDeValorDelTipoReducidoSeCompruebaSobreLaBase : Bool := true

/-! ## Vocabulario de la capa autonómica -/

/-- Los colectivos y las circunstancias a los que las normas autonómicas reservan un tipo reducido. No
es una lista cerrada de las leyes: cada comunidad usa los que su norma recoge. -/
inductive Colectivo where
  /-- Adquirente joven, con la edad máxima que fije la norma de cada comunidad. -/
  | joven
  /-- Adquirente que es miembro de una familia numerosa (Ley 40/2003). -/
  | familiaNumerosa
  /-- Adquirente que es miembro de una familia monoparental con hijos a cargo. -/
  | familiaMonoparental
  /-- Adquirente con discapacidad, con el grado mínimo que fije la norma de cada comunidad. -/
  | discapacidad
  /-- La vivienda tiene la calificación de protección oficial. -/
  | viviendaDeProteccionOficial
  /-- Adquirente que es víctima de violencia de género o doméstica. -/
  | victimaDeViolencia
  /-- Adquirente que es víctima de terrorismo. -/
  | victimaDeTerrorismo
  /-- El inmueble se adquiere en un municipio con problema de despoblación. Es una circunstancia del
  inmueble y no un colectivo del adquirente, y las normas que la recogen —el art. 50 de la Ley 5/2021 de
  Andalucía— la equiparan a los colectivos protegidos a efectos del tipo reducido. -/
  | municipioConDespoblacion
  /-- Cualquier adquirente de una vivienda que será su vivienda habitual, sin colectivo específico: es el
  tipo reducido general por destino de la vivienda, que algunas comunidades reservan al primer tramo de
  valor. -/
  | viviendaHabitual
  deriving Repr, DecidableEq

/-- Un tramo de una escala por tramos: base liquidable hasta la que llega el tramo (en céntimos) y tipo
del tramo. `hasta := none` significa «en adelante», sin límite superior, y absorbe el exceso de base:
es el último tramo de las escalas autonómicas. -/
structure Tramo where
  /-- Límite superior de base liquidable del tramo, en céntimos; `none` = «en adelante». -/
  hasta : Option Centimos
  /-- Tipo de gravamen del tramo, en puntos básicos. -/
  tipo : PuntosBasicos
  deriving Repr, DecidableEq

/-- Forma del tipo de gravamen de una modalidad en una comunidad autónoma: un tipo único, una escala
progresiva por tramos o un tipo que cambia de escalón según el valor de la base. -/
inductive FormaDelTipo where
  /-- Tipo único en puntos básicos. -/
  | fijo (pb : PuntosBasicos)
  /-- Escala progresiva: el tipo de cada tramo grava la porción de base comprendida en el tramo. -/
  | escala (tramos : List Tramo)
  /-- Tipo por escalón de valor: el tipo del tramo que alcanza la base se aplica a la base entera. -/
  | tipoPorTramo (tramos : List Tramo)
  deriving Repr, DecidableEq

/-- Datos del acto cuya calificación decide el tipo autonómico. Se usa para las dos modalidades: en TPO
la base es el valor del inmueble y en AJD la base de la cuota gradual es el valor del acto, que es la
misma magnitud. -/
structure HechoGravado where
  /-- Base liquidable del acto, en céntimos. -/
  base : Centimos
  /-- Precio declarado por las partes, si se conoce; sirve para la comprobación del tope de valor
  cuando el criterio no lo hace sobre la base liquidable. -/
  precioDeclarado : Option Centimos := none
  /-- El inmueble adquirido va a constituir la vivienda habitual del adquirente. -/
  viviendaHabitual : Bool := false
  /-- Colectivo al que pertenece el adquirente, si alguno. -/
  colectivo : Option Colectivo := none
  /-- Edad del adquirente en años, si se conoce. -/
  edad : Option Nat := none
  deriving Repr, DecidableEq

/-- Valor sobre el que se comprueba el tope de un tipo reducido según el criterio adoptado. -/
def HechoGravado.valorParaElTope (c : Criterios) (h : HechoGravado) : Centimos :=
  if c.elTopeDeValorDelTipoReducidoSeCompruebaSobreLaBase then h.base
  else h.precioDeclarado.getD h.base

/-! ## Escala por tramos -/

/-- Techo de base liquidable del tramo: su límite superior, recortado por la base, o la base entera si
el tramo es «en adelante». -/
def Tramo.techo (t : Tramo) (base : Centimos) : Centimos :=
  match t.hasta with
  | some h => minCentimos base h
  | none => base

/-- Porción de la base liquidable que cae dentro del tramo, descontado lo ya consumido por los tramos
anteriores. El recorte por la base en los dos extremos evita que una base pequeña grave porciones de
tramos que no alcanza. -/
def Tramo.porcion (t : Tramo) (desde base : Centimos) : Centimos :=
  t.techo base - minCentimos base desde

/-- Cuota de una escala por tramos a partir del límite inferior `desde`. El tramo «en adelante» absorbe
el exceso de base y cierra la escala: los tramos que le siguieran no gravan nada. -/
def cuotaEscalaDesde : Centimos → List Tramo → Centimos → Centimos
  | _, [], _ => 0
  | desde, t :: ts, base =>
      aplicarPuntosBasicos (t.porcion desde base) t.tipo +
        (match t.hasta with
         | some h => cuotaEscalaDesde h ts base
         | none => 0)

/-- Cuota de una escala por tramos desde el primer tramo. -/
def cuotaEscala (tramos : List Tramo) (base : Centimos) : Centimos :=
  cuotaEscalaDesde 0 tramos base

/-- Tipo del tramo que alcanza la base liquidable: el del primer tramo cuyo límite superior no se
supera y, si la base pasa de todos los límites cerrados, el del tramo «en adelante». -/
def tipoDelTramoQueAlcanza : List Tramo → Centimos → PuntosBasicos
  | [], _ => 0
  | t :: ts, base =>
      match t.hasta with
      | some h => if base ≤ h then t.tipo else tipoDelTramoQueAlcanza ts base
      | none => t.tipo

/-- Cuota de una escala leída como tipo único del tramo alcanzado (la interpretación alternativa a
`cuotaEscala`). -/
def cuotaEscalaAlTipoDelTramo (tramos : List Tramo) (base : Centimos) : Centimos :=
  aplicarPuntosBasicos base (tipoDelTramoQueAlcanza tramos base)

/-- Cuota de una forma del tipo: tipo único, escala progresiva o tipo del escalón de valor. -/
def FormaDelTipo.cuota : FormaDelTipo → Centimos → Centimos
  | .fijo pb, base => aplicarPuntosBasicos base pb
  | .escala tramos, base => cuotaEscala tramos base
  | .tipoPorTramo tramos, base => cuotaEscalaAlTipoDelTramo tramos base

/-- El mínimo de un importe consigo mismo a la derecha del cero es cero: el límite inferior de la
escala no descuenta base. -/
theorem minCentimos_cero (a : Centimos) : minCentimos a 0 = 0 := by
  unfold minCentimos
  split
  · rename_i h
    exact Nat.le_zero.mp h
  · rfl

theorem escala_vacia (base : Centimos) : cuotaEscala [] base = 0 := rfl

theorem tipo_del_tramo_que_alcanza_vacio (base : Centimos) :
    tipoDelTramoQueAlcanza [] base = 0 := rfl

/-- Un tramo «en adelante» absorbe toda la base que le llega: la cuota del resto de la escala es cero. -/
theorem cuotaEscalaDesde_tras_el_tramo_abierto (desde base : Centimos) (pb : PuntosBasicos)
    (ts : List Tramo) :
    cuotaEscalaDesde desde ({ hasta := none, tipo := pb } :: ts) base =
      aplicarPuntosBasicos (base - minCentimos base desde) pb := by
  simp [cuotaEscalaDesde, Tramo.porcion, Tramo.techo]

/-- Una escala de un solo tramo «en adelante» equivale a un tipo único. -/
theorem escala_de_un_tramo_abierto (pb : PuntosBasicos) (base : Centimos) :
    cuotaEscala [{ hasta := none, tipo := pb }] base = aplicarPuntosBasicos base pb := by
  simp [cuotaEscala, cuotaEscalaDesde, Tramo.porcion, Tramo.techo, minCentimos_cero]

/-- Una escala de un solo tramo cerrado no grava la base que excede de su límite: es un tipo único
limitado al tramo. -/
theorem escala_de_un_tramo_cerrado (h : Centimos) (pb : PuntosBasicos) (base : Centimos) :
    cuotaEscala [{ hasta := some h, tipo := pb }] base =
      aplicarPuntosBasicos (minCentimos base h) pb := by
  simp [cuotaEscala, cuotaEscalaDesde, Tramo.porcion, Tramo.techo, minCentimos_cero]

/-- El tipo del tramo alcanzado no depende de la porción de base, sino de que la base no supere el
límite del tramo. -/
theorem tipo_del_tramo_que_alcanza_primer_tramo (h : Centimos) (pb : PuntosBasicos) (base : Centimos)
    (hb : base ≤ h) : tipoDelTramoQueAlcanza [{ hasta := some h, tipo := pb }] base = pb := by
  simp [tipoDelTramoQueAlcanza, hb]

/-! ## Comparación de tipos -/

/-- Subir el tipo de gravamen no rebaja la cuota, sea cual sea la base. -/
theorem aplicarPuntosBasicos_mono_tipo {p q : PuntosBasicos} (h : p ≤ q) (x : Centimos) :
    aplicarPuntosBasicos x p ≤ aplicarPuntosBasicos x q := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left x h)

/-! ## Registro de parámetros por comunidad autónoma -/

/-- Comunidad autónoma, tal como la enumera el módulo de financiación autonómica
(`LeyEspanola.FinanciacionCCAA.Tipos`), que es donde vive el reparto de competencias. -/
abbrev ComunidadAutonoma := LeyEspanola.FinanciacionCCAA.ComunidadAutonoma

/-- Un tipo reducido de la capa autonómica: el colectivo que lo disfruta, el tipo que se le aplica, el
tope de valor del inmueble, la edad máxima del adquirente y si exige el destino de vivienda habitual.
Sirve para los tipos reducidos de TPO de la vivienda habitual y para los de AJD, que pueden depender solo
de la calificación de la vivienda. -/
structure TipoReducido where
  /-- Colectivo al que se reserva el tipo. -/
  colectivo : Colectivo
  /-- Tipo de gravamen del colectivo. -/
  tipo : FormaDelTipo
  /-- Valor máximo del inmueble para acceder al tipo, en céntimos; `none` = sin tope. -/
  valorMaximoDelInmueble : Option Centimos := none
  /-- Edad máxima del adquirente, solo para el colectivo joven; `none` = sin límite de edad. -/
  edadMaximaDelAdquirente : Option Nat := none
  /-- El tipo exige que el inmueble vaya a constituir la vivienda habitual del adquirente; `false` = la
  norma lo reserva a la calificación del inmueble o a otra circunstancia que no pasa por ese destino. -/
  exigeViviendaHabitual : Bool := true
  deriving Repr, DecidableEq

/-- El tipo reducido se aplica a un hecho gravado cuando el hecho cumple el destino de vivienda habitual
que el tipo exija, el adquirente pertenece al colectivo, el valor no supera el tope de valor y, si el tipo
tiene límite de edad, la edad del adquirente no lo pasa. El destino es un requisito del propio tipo —y no
una puerta previa de la elección— porque hay tipos que no lo exigen: la vivienda de protección oficial
valenciana del art. 13.Dos y la catalana del art. 641-1.2 se reservan a la calificación del inmueble. -/
def TipoReducido.aplica (t : TipoReducido) (cr : Criterios) (h : HechoGravado) : Bool :=
  (if t.exigeViviendaHabitual then h.viviendaHabitual else true) &&
    decide (h.colectivo = some t.colectivo) &&
    (match t.valorMaximoDelInmueble with
     | some v => decide (h.valorParaElTope cr ≤ v)
     | none => true) &&
    (match t.edadMaximaDelAdquirente, h.edad with
     | some m, some e => decide (e ≤ m)
     | some _, none => false
     | none, _ => true)

/-- Predicado de aplicación de un tipo reducido, con su instancia de decisión. -/
def TipoReducido.Aplica (cr : Criterios) (t : TipoReducido) (h : HechoGravado) : Prop :=
  t.aplica cr h = true

instance (cr : Criterios) (t : TipoReducido) (h : HechoGravado) : Decidable (t.Aplica cr h) :=
  inferInstanceAs (Decidable (_ = true))

/-- Registro de la capa autonómica del ITP y el AJD de una comunidad: el tipo general de TPO de
inmuebles —único o por tramos—, los tipos reducidos de vivienda habitual, el tipo general de AJD
notarial y la lista de tipos reducidos de AJD. -/
structure ParametrosITPAJDAutonomico where
  /-- Comunidad autónoma a la que pertenecen los parámetros. -/
  comunidad : ComunidadAutonoma
  /-- Norma autonómica que fija los tipos, en referencia abreviada. -/
  norma : String
  /-- Tipo general de TPO de inmuebles: único, escala progresiva o tipo por escalón de valor. -/
  tipoGeneralTPO : FormaDelTipo
  /-- Tipos reducidos de la modalidad de TPO por adquisición de vivienda habitual, en orden de
  preferencia: se aplica el primero que cumple sus requisitos. -/
  tiposReducidosViviendaHabitual : List TipoReducido
  /-- Tipo general de AJD de documentos notariales, en puntos básicos. -/
  tipoGeneralAJD : PuntosBasicos
  /-- Tipos reducidos de la cuota gradual de AJD, en orden de preferencia: se aplica el primero que
  cumple sus requisitos, con el mismo esquema de colectivo, tope de valor y destino que los de TPO. -/
  tiposReducidosAJD : List TipoReducido := []
  /-- La comunidad ha aprobado norma propia de tipos; `false` = rige el supletorio del Estado. -/
  normaPropia : Bool := true
  deriving Repr, DecidableEq

/-- Primer tipo reducido de la lista que cumple sus requisitos para el hecho gravado. -/
def seleccionarReducido (cr : Criterios) : List TipoReducido → HechoGravado → Option TipoReducido
  | [], _ => none
  | t :: ts, h => if t.aplica cr h then some t else seleccionarReducido cr ts h

/-- El primer tipo reducido aplicable es uno de la lista. -/
theorem seleccionarReducido_mem (cr : Criterios) (h : HechoGravado) :
    ∀ {ts : List TipoReducido} {u : TipoReducido}, seleccionarReducido cr ts h = some u → u ∈ ts
  | [], u, hsome => by simp [seleccionarReducido] at hsome
  | t :: ts, u, hsome => by
      simp only [seleccionarReducido] at hsome
      split at hsome
      · next happ =>
          have hu : u = t := (by injection hsome : t = u).symm
          subst hu
          exact List.mem_cons_self
      · next hnapp =>
          exact List.mem_cons_of_mem t (seleccionarReducido_mem cr h hsome)

/-! ## Elección del tipo y cuota -/

/-- El tipo de una forma del tipo cuando es único; `none` si es una escala o un tipo por escalones. -/
def FormaDelTipo.comoTipoUnico : FormaDelTipo → Option PuntosBasicos
  | .fijo pb => some pb
  | .escala _ => none
  | .tipoPorTramo _ => none

/-- Tipo de TPO de inmuebles aplicable: el del primer tipo reducido que cumple sus requisitos y, si
ninguno los cumple, el general de la comunidad. No hay una puerta previa por el destino de vivienda
habitual: el destino lo exige cada tipo reducido que lo lleve en `exigeViviendaHabitual`. -/
def ParametrosITPAJDAutonomico.tipoTPO (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (cr : Criterios := {}) : FormaDelTipo :=
  match seleccionarReducido cr p.tiposReducidosViviendaHabitual h with
  | some t => t.tipo
  | none => p.tipoGeneralTPO

/-- Tipo general o reducido de AJD de documentos notariales: el del primer tipo reducido que cumple sus
requisitos y, si ninguno los cumple, el general de la comunidad. Devuelve la forma del tipo —y no un tipo
único— para que un tipo reducido por escala o por escalones de valor se aplique como tal en lugar de caer
en silencio al tipo general. -/
def ParametrosITPAJDAutonomico.tipoAJD (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (cr : Criterios := {}) : FormaDelTipo :=
  match seleccionarReducido cr p.tiposReducidosAJD h with
  | some t => t.tipo
  | none => .fijo p.tipoGeneralAJD

/-- Cuota de la modalidad de transmisiones patrimoniales onerosas por la capa autonómica. -/
def ParametrosITPAJDAutonomico.cuotaTPO (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (cr : Criterios := {}) : Centimos :=
  (p.tipoTPO h cr).cuota h.base

/-- Cuota gradual de actos jurídicos documentados de un documento notarial con el tipo autonómico. -/
def ParametrosITPAJDAutonomico.cuotaAJD (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (cr : Criterios := {}) : Centimos :=
  (p.tipoAJD h cr).cuota h.base

/-- Cuota del acto según la modalidad que se liquide: si la transmisión está sujeta a transmisiones
patrimoniales onerosas, el documento notarial que la formaliza no soporta además la cuota gradual
(LITPAJD arts. 1.2 y 31.2), de modo que las dos cuotas no se acumulan sobre el mismo hecho. -/
def ParametrosITPAJDAutonomico.cuotaDelActo (p : ParametrosITPAJDAutonomico) (sujetaATPO : Bool)
    (h : HechoGravado) (cr : Criterios := {}) : Centimos :=
  if sujetaATPO then p.cuotaTPO h cr else p.cuotaAJD h cr

/-- La comunidad reserva un tipo reducido de vivienda habitual al colectivo indicado. -/
def ParametrosITPAJDAutonomico.TieneReducidoPara (p : ParametrosITPAJDAutonomico)
    (col : Colectivo) : Prop :=
  p.tiposReducidosViviendaHabitual.any (fun t => decide (t.colectivo = col)) = true

instance (p : ParametrosITPAJDAutonomico) (col : Colectivo) : Decidable (p.TieneReducidoPara col) :=
  inferInstanceAs (Decidable (_ = true))

/-- Un tipo reducido no se aplica a un hecho que no declara el colectivo que lo disfruta. -/
theorem tipo_reducido_no_aplica_sin_colectivo (t : TipoReducido) (cr : Criterios) (h : HechoGravado)
    (hcol : h.colectivo = none) : ¬ t.Aplica cr h := by
  simp [TipoReducido.Aplica, TipoReducido.aplica, hcol]

/-- Un tipo reducido que exige el destino de vivienda habitual no se aplica a un hecho que no lo declara. -/
theorem tipo_reducido_no_aplica_sin_vivienda_habitual (t : TipoReducido) (cr : Criterios)
    (h : HechoGravado) (hex : t.exigeViviendaHabitual = true) (hv : h.viviendaHabitual = false) :
    ¬ t.Aplica cr h := by
  simp [TipoReducido.Aplica, TipoReducido.aplica, hex, hv]

/-- Si ninguno de los tipos de la lista se aplica al hecho, la selección no devuelve ninguno: es el paso
que convierte el requisito de cada tipo en la elección del tipo general. -/
theorem seleccionarReducido_eq_none (cr : Criterios) (h : HechoGravado) :
    ∀ {ts : List TipoReducido}, (∀ t ∈ ts, ¬ t.Aplica cr h) → seleccionarReducido cr ts h = none
  | [], _ => rfl
  | t :: ts, hninguno => by
      have ht : ¬ t.Aplica cr h := hninguno t List.mem_cons_self
      have hts : ∀ u ∈ ts, ¬ u.Aplica cr h := fun u hu => hninguno u (List.mem_cons_of_mem t hu)
      simp only [seleccionarReducido]
      split
      · next happ => exact absurd happ ht
      · next _ => exact seleccionarReducido_eq_none cr h hts

example : (⟨.viviendaHabitual, .fijo 100, some (euros 150000), none, true⟩ : TipoReducido).Aplica {}
    ⟨euros 100000, none, true, some .viviendaHabitual, none⟩ := by decide
example : ¬ (⟨.viviendaHabitual, .fijo 100, some (euros 150000), none, true⟩ : TipoReducido).Aplica {}
    ⟨euros 200000, none, true, some .viviendaHabitual, none⟩ := by decide
example : ¬ (⟨.joven, .fijo 300, none, some 35, true⟩ : TipoReducido).Aplica {}
    ⟨euros 100000, none, true, some .joven, some 40⟩ := by decide
-- Un tipo que no exige el destino de vivienda habitual se aplica aunque el hecho no lo declare...
example : (⟨.viviendaDeProteccionOficial, .fijo 700, none, none, false⟩ : TipoReducido).Aplica {}
    ⟨euros 150000, none, false, some .viviendaDeProteccionOficial, none⟩ := by decide
-- ... y uno que lo exige no se aplica a ese mismo hecho.
example : ¬ (⟨.viviendaDeProteccionOficial, .fijo 700, none, none, true⟩ : TipoReducido).Aplica {}
    ⟨euros 150000, none, false, some .viviendaDeProteccionOficial, none⟩ := by decide

/-- Si todos los tipos reducidos de la lista exigen el destino de vivienda habitual, un hecho que no la
declara tributa al tipo general de la comunidad: el destino no es una puerta previa del cálculo, sino un
requisito de cada tipo. -/
theorem sin_vivienda_habitual_rige_el_tipo_general (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (hv : h.viviendaHabitual = false)
    (htodos : ∀ t ∈ p.tiposReducidosViviendaHabitual, t.exigeViviendaHabitual = true)
    (cr : Criterios := {}) : p.tipoTPO h cr = p.tipoGeneralTPO := by
  simp only [ParametrosITPAJDAutonomico.tipoTPO,
    seleccionarReducido_eq_none cr h
      (fun t ht => tipo_reducido_no_aplica_sin_vivienda_habitual t cr h (htodos t ht) hv)]

/-- Si el tipo reducido seleccionado es uno de la lista, el tipo aplicable es el del tipo reducido. -/
theorem tipo_TPO_del_reducido (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (t : TipoReducido) (cr : Criterios)
    (hsel : seleccionarReducido cr p.tiposReducidosViviendaHabitual h = some t) :
    p.tipoTPO h cr = t.tipo := by
  simp [ParametrosITPAJDAutonomico.tipoTPO, hsel]

/-- El tipo de TPO que la comunidad aplica al hecho es el general de su norma o el de uno de los tipos
reducidos que la propia norma recoge: la capa autonómica no inventa tipos. -/
theorem el_tipo_TPO_sale_del_registro (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (cr : Criterios := {}) :
    p.tipoTPO h cr = p.tipoGeneralTPO ∨ ∃ t ∈ p.tiposReducidosViviendaHabitual, p.tipoTPO h cr = t.tipo := by
  unfold ParametrosITPAJDAutonomico.tipoTPO
  split
  · next t ht => exact Or.inr ⟨t, seleccionarReducido_mem cr h ht, rfl⟩
  · exact Or.inl rfl

/-- Sin tipos reducidos de AJD la cuota gradual soporta el tipo general de la comunidad. -/
theorem sin_reducido_de_AJD_rige_el_general (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (hsin : p.tiposReducidosAJD = []) (cr : Criterios := {}) :
    p.tipoAJD h cr = .fijo p.tipoGeneralAJD := by
  simp [ParametrosITPAJDAutonomico.tipoAJD, hsin, seleccionarReducido]

/-- El tipo de AJD que la comunidad aplica al hecho es el general de su norma o el de uno de los tipos
reducidos que la propia norma recoge, también cuando el tipo reducido no es único: la elección no cae en
silencio al tipo general. -/
theorem el_tipo_AJD_sale_del_registro (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (cr : Criterios := {}) :
    p.tipoAJD h cr = .fijo p.tipoGeneralAJD ∨
      ∃ t ∈ p.tiposReducidosAJD, p.tipoAJD h cr = t.tipo := by
  unfold ParametrosITPAJDAutonomico.tipoAJD
  split
  · next t ht => exact Or.inr ⟨t, seleccionarReducido_mem cr h ht, rfl⟩
  · exact Or.inl rfl

/-- Con un tipo general de AJD único, la cuota gradual es el producto de la base por ese tipo. -/
theorem cuota_AJD_de_tipo_general (p : ParametrosITPAJDAutonomico) (h : HechoGravado) (pb : PuntosBasicos)
    (hp : p.tipoGeneralAJD = pb) (hsin : p.tiposReducidosAJD = []) (cr : Criterios := {}) :
    p.cuotaAJD h cr = aplicarPuntosBasicos h.base pb := by
  simp [ParametrosITPAJDAutonomico.cuotaAJD, sin_reducido_de_AJD_rige_el_general p h hsin cr, hp,
    FormaDelTipo.cuota]

/-- Un acto sujeto a transmisiones patrimoniales onerosas no soporta además la cuota gradual de actos
jurídicos documentados: la cuota del acto es solo la de la primera modalidad. -/
theorem el_acto_sujeto_a_TPO_no_acumula_la_cuota_gradual (p : ParametrosITPAJDAutonomico)
    (h : HechoGravado) (cr : Criterios := {}) :
    p.cuotaDelActo true h cr = p.cuotaTPO h cr := rfl

/-- Y si el acto no está sujeto a transmisiones patrimoniales onerosas, la cuota es la de la cuota
gradual del documento notarial. -/
theorem el_acto_no_sujeto_a_TPO_liquida_la_cuota_gradual (p : ParametrosITPAJDAutonomico)
    (h : HechoGravado) (cr : Criterios := {}) :
    p.cuotaDelActo false h cr = p.cuotaAJD h cr := rfl

/-! ## Parametrizaciones autonómicas -/

/-- Parametrización supletoria del Estado: 6 por 100 en TPO de inmuebles y 50 puntos básicos en AJD
notarial, sin tipos reducidos. Es la que la LITPAJD aplica «siempre que la comunidad autónoma no haya
aprobado el tipo de gravamen» (arts. 11.1 y 31.2), y es el valor que toma `parametrosDe` para las
comunidades cuya norma de tipos no se modela en este módulo. -/
def supletorioEstatal (c : ComunidadAutonoma) : ParametrosITPAJDAutonomico where
  comunidad := c
  norma := "LITPAJD arts. 11.1 y 31.2 (tipo supletorio del Estado)"
  tipoGeneralTPO := .fijo 600
  tiposReducidosViviendaHabitual := []
  tipoGeneralAJD := 50
  normaPropia := false

/-- Comunidad de Madrid: 6 por 100 general en TPO de inmuebles y 4 por 100 para la vivienda habitual de
las familias numerosas; 0,75 por 100 en la cuota gradual de AJD notarial.

Norma: Decreto Legislativo 1/2010, de 21 de octubre, del Consejo de Gobierno, por el que se aprueba el
Texto Refundido de las Disposiciones Legales de la Comunidad de Madrid en materia de tributos cedidos por
el Estado (BOCM-m-2010-90068), art. 28 (tipo general de inmuebles), art. 29 (tipo reducido de las
familias numerosas, sin tope de valor del inmueble) y art. 36 (tipo general de AJD de los documentos
notariales).

Interpretación: Madrid no reserva tipo reducido a los jóvenes, a las personas con discapacidad ni a las
familias monoparentales; la ventaja para la vivienda habitual de cualquier adquirente es una bonificación
del 10 por 100 de la cuota (arts. 30 bis y 38 bis), que no es un tipo y por eso no se modela en esta capa.
Tampoco se modela el tipo de AJD por valor del art. 32.1 —0,2 por 100 para la vivienda de protección
oficial de hasta 90 m² y 0,4, 0,5 o 0,75 por 100 según el valor—, porque su supuesto no es un colectivo
protegido sino la condición de persona física del adquirente.
Caso: un menor de 35 años que compra su vivienda habitual por 200.000 € en Madrid tributa al 6 por 100
—12.000 €— y no al 4 por 100 con el que tributa una familia numerosa por la misma vivienda.
Fuente: Decreto Legislativo 1/2010 (BOCM-m-2010-90068), arts. 28, 29, 30 bis, 32.1 y 38 bis. -/
def madrid : ParametrosITPAJDAutonomico where
  comunidad := .madrid
  norma := "Decreto Legislativo 1/2010 (BOCM-m-2010-90068), arts. 28, 29 y 36"
  tipoGeneralTPO := .fijo 600
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .familiaNumerosa, tipo := .fijo 400 }]
  tipoGeneralAJD := 75

/-- Galicia: 8 por 100 general en TPO de inmuebles, 7 por 100 para la vivienda habitual dentro de los
límites de precio y patrimonio y 3 por 100 para los colectivos protegidos; 1,5 por 100 en AJD notarial,
con 1 por 100 para la vivienda habitual y cinco tipos reducidos del 0,5 por 100 para los colectivos
protegidos.

Norma: Decreto Legislativo 1/2011, de 28 de julio, por el que se aprueba el texto refundido de las
disposiciones legales de la Comunidad Autónoma de Galicia en materia de tributos cedidos por el Estado
(BOE-A-2011-18161), art. 14.Uno.1 (tipo general del 8 por 100, en la redacción de la Ley 10/2023),
art. 14.Dos (7 por 100 de la vivienda habitual), art. 14.Tres (3 por 100 de las personas con discapacidad
del 65 por 100 o más), art. 14.Cuatro (3 por 100 de las familias numerosas), art. 14.Cinco (3 por 100 de
los menores de 36 años), art. 14.Ocho (3 por 100 de las víctimas de violencia de género) y art. 14.Diez
(3 por 100 de las familias monoparentales); y, en la modalidad de actos jurídicos documentados, art. 15.Uno
(1,5 por 100 general), art. 15.Dos (1 por 100 de la vivienda habitual), art. 15.Tres (0,5 por 100 de las
personas con discapacidad del 65 por 100 o más), art. 15.Cuatro (0,5 por 100 de las familias numerosas),
art. 15.Cinco (0,5 por 100 de los menores de 36 años), art. 15.Ocho (0,5 por 100 de las víctimas de
violencia de género) y art. 15.Nueve (0,5 por 100 de las familias monoparentales, añadido por la
Ley 5/2025, de 23 de diciembre).

Interpretación: los topes de Galicia son de precio **y** patrimonio de la unidad familiar —240.000 € más
30.000 € por miembro que exceda del primero en el tipo del 7 por 100, en el de los menores de 36 años, en el
de las familias monoparentales y en el de las víctimas de violencia, y 400.000 € más 50.000 € en las
familias numerosas—, y el de las personas con discapacidad del 65 por 100 o más no tiene tope; el modelo
comprueba solo el valor del inmueble y deja el patrimonio fuera, porque el hecho gravado no lo lleva.
Caso: una familia numerosa con patrimonio de 500.000 € y una vivienda de 240.000 € no cumple el límite
legal de 400.000 € y tributa al 8 por 100, pero el modelo —que solo ve el valor— le aplica el 3 por 100.
Caso: un menor de 36 años que compra su primera vivienda por 200.000 € soporta 1.000 € de cuota gradual
—el 0,5 por 100 del art. 15.Cinco— y no los 2.000 € del 1 por 100 del art. 15.Dos.
Fuente: Decreto Legislativo 1/2011 (BOE-A-2011-18161), arts. 14 y 15, y Ley 5/2025 (BOE-A-2026-3385),
que añadió el art. 15.Nueve. -/
def galicia : ParametrosITPAJDAutonomico where
  comunidad := .galicia
  norma := "Decreto Legislativo 1/2011 (BOE-A-2011-18161), art. 14 y art. 15"
  tipoGeneralTPO := .fijo 800
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := .fijo 300, valorMaximoDelInmueble := some (euros 240000),
       edadMaximaDelAdquirente := some 35 },
     { colectivo := .familiaNumerosa, tipo := .fijo 300,
       valorMaximoDelInmueble := some (euros 400000) },
     { colectivo := .familiaMonoparental, tipo := .fijo 300,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .discapacidad, tipo := .fijo 300 },
     { colectivo := .victimaDeViolencia, tipo := .fijo 300,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .viviendaHabitual, tipo := .fijo 700,
       valorMaximoDelInmueble := some (euros 240000) }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .discapacidad, tipo := .fijo 50 },
     { colectivo := .familiaNumerosa, tipo := .fijo 50,
       valorMaximoDelInmueble := some (euros 400000) },
     { colectivo := .joven, tipo := .fijo 50, valorMaximoDelInmueble := some (euros 240000),
       edadMaximaDelAdquirente := some 35 },
     { colectivo := .familiaMonoparental, tipo := .fijo 50,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .victimaDeViolencia, tipo := .fijo 50,
       valorMaximoDelInmueble := some (euros 240000) },
     { colectivo := .viviendaHabitual, tipo := .fijo 100,
       valorMaximoDelInmueble := some (euros 240000) }]

/-- Cataluña: escala progresiva del 10, 11, 12 y 13 por 100 en TPO de inmuebles, 5 por 100 para la
vivienda habitual de los colectivos protegidos y 7 por 100 para la vivienda con protección oficial;
1,5 por 100 en AJD notarial, con 0,1 por 100 para la primera transmisión de vivienda protegida.

Norma: Decreto Legislativo 1/2024, de 12 de marzo, por el que se aprueba el Código tributario de Cataluña
(BOE-A-2024-6951), art. 641-1 (tarifa de la modalidad de transmisiones patrimoniales onerosas y tipo del
7 por 100 de la vivienda con protección oficial, apartado 2), arts. 641-2, 641-3, 641-4, 641-5 y 641-5 bis
(tipo del 5 por 100 para familias numerosas, monoparentales, personas con discapacidad, jóvenes de hasta
35 años y víctimas de la violencia machista) y art. 642-1 (1,5 por 100 de AJD y 0,1 por 100 de la primera
transmisión de vivienda protegida).

Interpretación: la tarifa catalana es una escala **progresiva** —el tipo de cada tramo grava solo la
porción de base comprendida en él—, con cortes en 600.000, 900.000 y 1.500.000 € y un último tramo «en
adelante» del 13 por 100, que es lo que el modelo expresa con `FormaDelTipo.escala` y su tramo abierto.
Caso: un inmueble de 1.000.000 € tributa 105.000 € (600.000 al 10 por 100, 300.000 al 11 por 100 y
100.000 al 12 por 100) y no los 120.000 € que daría aplicar el 12 por 100 a la base entera.
Interpretación: el 7 por 100 de la vivienda con protección oficial no es un tipo reducido por colectivo,
sino por la calificación del inmueble: se aplica a cualquier adquirente y sin exigir que la vivienda sea
su vivienda habitual, de modo que la entrada se construye con `exigeViviendaHabitual := false`. Va la
última de la lista para que el comprador protegido que cumpla los requisitos del 5 por 100 conserve ese
tipo.
Caso: una vivienda de protección oficial de 200.000 € adquirida como segunda residencia tributa 14.000 €
al 7 por 100 y no los 20.000 € del 10 por 100 del primer tramo de la escala general.
Fuente: Decreto Legislativo 1/2024 (BOE-A-2024-6951), art. 641-1, y Decreto-ley 5/2025, de 25 de marzo,
que sustituyó la tarifa anterior del 10 y el 11 por 100 por la escala de cuatro tramos; la Agència
Tributària de Catalunya publica la vivienda con protección oficial con el código THP al 7 por 100. -/
def cataluna : ParametrosITPAJDAutonomico where
  comunidad := .cataluna
  norma := "Decreto Legislativo 1/2024 (BOE-A-2024-6951), arts. 641-1 a 641-5 bis y 642-1"
  tipoGeneralTPO :=
    .escala [{ hasta := some (euros 600000), tipo := 1000 },
             { hasta := some (euros 900000), tipo := 1100 },
             { hasta := some (euros 1500000), tipo := 1200 },
             { hasta := none, tipo := 1300 }]
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .familiaNumerosa, tipo := .fijo 500 },
     { colectivo := .familiaMonoparental, tipo := .fijo 500 },
     { colectivo := .discapacidad, tipo := .fijo 500 },
     { colectivo := .joven, tipo := .fijo 500, edadMaximaDelAdquirente := some 35 },
     { colectivo := .victimaDeViolencia, tipo := .fijo 500 },
     { colectivo := .viviendaDeProteccionOficial, tipo := .fijo 700,
       exigeViviendaHabitual := false }]
  tipoGeneralAJD := 150
  tiposReducidosAJD :=
    [{ colectivo := .viviendaDeProteccionOficial, tipo := .fijo 10, exigeViviendaHabitual := false }]

/-- Andalucía: 7 por 100 general en TPO de inmuebles, 6 por 100 para la vivienda habitual y 3,5 por 100
para los colectivos protegidos; 1,2 por 100 en AJD notarial, con 1, el 0,3 y el 0,1 por 100 para la
vivienda habitual según el colectivo y el valor.

Norma: Ley 5/2021, de 20 de octubre, de Tributos Cedidos de Andalucía (BOE-A-2021-17915), art. 41 (tipo
general), art. 43 (tipos reducidos de la vivienda habitual) y arts. 49 y 50 (tipo general y tipos
reducidos de AJD).

Interpretación: el tope de valor es distinto según el colectivo —150.000 € para el 6 por 100 de la
vivienda habitual, para los menores de 35 años y para las víctimas de violencia, y 250.000 € para las
personas con discapacidad y las familias numerosas—, y Andalucía no condiciona el tipo reducido a la renta
de la unidad familiar, a diferencia de Cataluña y la Comunitat Valenciana.
Caso: una familia numerosa que compra su vivienda habitual por 260.000 € en Andalucía tributa al 7 por
100 —18.200 €—, porque supera los 250.000 € del tope, y no al 3,5 por 100.
Interpretación: el art. 50 escalona la cuota gradual en tres tipos reducidos que comparten el requisito de
destinar el inmueble a vivienda habitual del adquirente: el 1 por 100 de cualquier adquirente hasta
150.000 €, el 0,3 por 100 de los menores de 35 años, las víctimas de violencia doméstica, las víctimas del
terrorismo y las adquisiciones en municipios con problema de despoblación hasta 150.000 €, y el 0,1 por
100 de las personas con discapacidad y los miembros de familia numerosa hasta 250.000 €. El modelo los
parametriza del más específico al más general —0,1, 0,3 y 1 por 100— para que la entrada del 1 por 100 no
absorba a los colectivos que la norma quiere favorecer; el municipio con despoblación entra como colectivo
del hecho (`Colectivo.municipioConDespoblacion`) aunque sea una circunstancia del inmueble.
Caso: una familia numerosa que compra su vivienda habitual por 200.000 € soporta 200 € de cuota gradual
—el 0,1 por 100 del art. 50— y no los 2.000 € del 1 por 100; un menor de 35 años que la compra por
200.000 € no alcanza el 0,3 por 100 —su tope son 150.000 €— y tributa el 1,2 por 100 general.
Fuente: Ley 5/2021 (BOE-A-2021-17915), arts. 41, 43, 49 y 50. -/
def andalucia : ParametrosITPAJDAutonomico where
  comunidad := .andalucia
  norma := "Ley 5/2021 (BOE-A-2021-17915), arts. 41, 43, 49 y 50"
  tipoGeneralTPO := .fijo 700
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := .fijo 350, valorMaximoDelInmueble := some (euros 150000),
       edadMaximaDelAdquirente := some 35 },
     { colectivo := .discapacidad, tipo := .fijo 350,
       valorMaximoDelInmueble := some (euros 250000) },
     { colectivo := .familiaNumerosa, tipo := .fijo 350,
       valorMaximoDelInmueble := some (euros 250000) },
     { colectivo := .victimaDeViolencia, tipo := .fijo 350,
       valorMaximoDelInmueble := some (euros 150000) },
     { colectivo := .viviendaHabitual, tipo := .fijo 600,
       valorMaximoDelInmueble := some (euros 150000) }]
  tipoGeneralAJD := 120
  tiposReducidosAJD :=
    [{ colectivo := .discapacidad, tipo := .fijo 10,
       valorMaximoDelInmueble := some (euros 250000) },
     { colectivo := .familiaNumerosa, tipo := .fijo 10,
       valorMaximoDelInmueble := some (euros 250000) },
     { colectivo := .joven, tipo := .fijo 30, valorMaximoDelInmueble := some (euros 150000),
       edadMaximaDelAdquirente := some 35 },
     { colectivo := .victimaDeViolencia, tipo := .fijo 30,
       valorMaximoDelInmueble := some (euros 150000) },
     { colectivo := .victimaDeTerrorismo, tipo := .fijo 30,
       valorMaximoDelInmueble := some (euros 150000) },
     { colectivo := .municipioConDespoblacion, tipo := .fijo 30,
       valorMaximoDelInmueble := some (euros 150000) },
     { colectivo := .viviendaHabitual, tipo := .fijo 100,
       valorMaximoDelInmueble := some (euros 150000) }]

/-- Comunitat Valenciana: TPO de inmuebles al 9 por 100 hasta un millón de euros de valor y al 11 por 100
por encima, con tipos reducidos del 6 y el 8 por 100 para los jóvenes y del 3 y el 4 por 100 para los demás
colectivos protegidos; 1,4 por 100 en AJD notarial y 0,1 por 100 para la primera copia de adquisición de
vivienda habitual.

Norma: Ley 13/1997, de 29 de diciembre, de la Generalitat Valenciana, por la que se regula el tramo
autonómico del IRPF y los restantes tributos cedidos (BOE-A-1998-8202), art. 13 (modalidad de
transmisiones patrimoniales onerosas) y art. 14 (actos jurídicos documentados), en la redacción de la
Ley 5/2025, de 30 de mayo, de medidas fiscales, con efectos para los devengos posteriores a su entrada en
vigor.

Interpretación: los tipos valencianos **no** son una escala progresiva, sino un tipo por escalón de valor:
se aplica íntegro el tipo del escalón que alcanza el valor del inmueble, y por eso el modelo usa
`FormaDelTipo.tipoPorTramo` y no `FormaDelTipo.escala`.
Caso: una vivienda de 200.000 € comprada por un menor de 35 años tributa al 8 por 100 —16.000 €— y no al
6 por 100 de los 180.000 € más el 8 por 100 de los 20.000 € restantes, que serían 12.400 €.
Interpretación: el tipo del 6 y el 8 por 100 de la vivienda de protección oficial (art. 13.Dos) se reserva
a la calificación del inmueble y no al destino de vivienda habitual, de modo que se modela con
`exigeViviendaHabitual := false` y se aplica también a la vivienda que no será la habitual del adquirente.
Caso: una vivienda de protección oficial de 150.000 € adquirida como segunda residencia tributa 9.000 €
—el 6 por 100— y no los 13.500 € del 9 por 100 general.
Fuente: Ley 13/1997 (BOE-A-1998-8202), arts. 13.Dos a 13.Cinco y 14.Uno, en la redacción de la Ley 5/2025,
de 30 de mayo (BOE-A-2025-11959). -/
def comunitatValenciana : ParametrosITPAJDAutonomico where
  comunidad := .comunitatValenciana
  norma := "Ley 13/1997 (BOE-A-1998-8202), arts. 13 y 14, en la redacción de la Ley 5/2025"
  tipoGeneralTPO :=
    .tipoPorTramo [{ hasta := some (euros 1000000), tipo := 900 },
                   { hasta := none, tipo := 1100 }]
  tiposReducidosViviendaHabitual :=
    [{ colectivo := .joven, tipo := .tipoPorTramo [{ hasta := some (euros 180000), tipo := 600 },
                                                   { hasta := none, tipo := 800 }],
       edadMaximaDelAdquirente := some 34 },
     { colectivo := .familiaNumerosa,
       tipo := .tipoPorTramo [{ hasta := some (euros 180000), tipo := 300 },
                              { hasta := none, tipo := 400 }] },
     { colectivo := .familiaMonoparental,
       tipo := .tipoPorTramo [{ hasta := some (euros 180000), tipo := 300 },
                              { hasta := none, tipo := 400 }] },
     { colectivo := .discapacidad,
       tipo := .tipoPorTramo [{ hasta := some (euros 180000), tipo := 300 },
                              { hasta := none, tipo := 400 }] },
     { colectivo := .victimaDeViolencia,
       tipo := .tipoPorTramo [{ hasta := some (euros 180000), tipo := 300 },
                              { hasta := none, tipo := 400 }] },
     { colectivo := .viviendaDeProteccionOficial,
       tipo := .tipoPorTramo [{ hasta := some (euros 180000), tipo := 600 },
                              { hasta := none, tipo := 800 }],
       exigeViviendaHabitual := false }]
  tipoGeneralAJD := 140
  tiposReducidosAJD := [{ colectivo := .viviendaHabitual, tipo := .fijo 10 }]

/-- Las cinco comunidades autónomas cuya norma de tipos de TPO y AJD se modela en este módulo. -/
def comunidadesConParametros : List ComunidadAutonoma :=
  [.madrid, .galicia, .cataluna, .andalucia, .comunitatValenciana]

/-- Parámetros de la capa autonómica de una comunidad: los de su norma cuando está modelada y la
parametrización supletoria del Estado cuando no. -/
def parametrosDe : ComunidadAutonoma → ParametrosITPAJDAutonomico
  | .madrid => madrid
  | .galicia => galicia
  | .cataluna => cataluna
  | .andalucia => andalucia
  | .comunitatValenciana => comunitatValenciana
  | c => supletorioEstatal c

/-! ## Comprobaciones de las cinco parametrizaciones -/

/-! ### Madrid -/

example : (parametrosDe .madrid).cuotaTPO { base := euros 200000 } = euros 12000 := by decide
example : (parametrosDe .madrid).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } = euros 8000 := by decide
example : (parametrosDe .madrid).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 12000 := by decide
example : (parametrosDe .madrid).cuotaAJD { base := euros 200000 } = euros 1500 := by decide
example : ¬ (parametrosDe .madrid).TieneReducidoPara .joven := by decide
example : (parametrosDe .madrid).TieneReducidoPara .familiaNumerosa := by decide

/-! ### Galicia -/

example : (parametrosDe .galicia).cuotaTPO { base := euros 200000 } = euros 16000 := by decide
example : (parametrosDe .galicia).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 14000 := by decide
example : (parametrosDe .galicia).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 6000 := by decide
-- El límite de edad del tipo de los jóvenes deja fuera al adquirente de 40 años, que tributa al tipo
-- general: el 7 por 100 de la vivienda habitual exige que el hecho declare ese colectivo.
example : (parametrosDe .galicia).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 40 } =
      euros 16000 := by decide
-- Y el tope de 240.000 € deja fuera al joven que compra por 300.000 €.
example : (parametrosDe .galicia).cuotaTPO
    { base := euros 300000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 24000 := by decide
-- La familia numerosa conserva el 3 por 100 hasta los 400.000 € de valor...
example : (parametrosDe .galicia).cuotaTPO
    { base := euros 300000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 9000 := by decide
-- ... mientras que la monoparental lo pierde al pasar de 240.000 €.
example : (parametrosDe .galicia).cuotaTPO
    { base := euros 300000, viviendaHabitual := true, colectivo := some .familiaMonoparental } =
      euros 24000 := by decide
example : (parametrosDe .galicia).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } = euros 2000 := by decide
-- El 0,5 por 100 del art. 15.Cinco deja la cuota gradual de un menor de 36 años en la mitad del 1 por 100.
example : (parametrosDe .galicia).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 35 } =
      euros 1000 := by decide
-- Y el tope de 240.000 € del art. 15.Cinco devuelve el hecho al tipo general del 1,5 por 100.
example : (parametrosDe .galicia).cuotaAJD
    { base := euros 300000, viviendaHabitual := true, colectivo := some .joven, edad := some 35 } =
      euros 4500 := by decide
example : (parametrosDe .galicia).cuotaAJD { base := euros 300000 } = euros 4500 := by decide

/-! ### Cataluña -/

example : (parametrosDe .cataluna).cuotaTPO { base := euros 200000 } = euros 20000 := by decide
example : (parametrosDe .cataluna).cuotaTPO { base := euros 1000000 } = euros 105000 := by decide
example : (parametrosDe .cataluna).cuotaTPO { base := euros 2000000 } = euros 230000 := by decide
example : (parametrosDe .cataluna).cuotaTPO
    { base := euros 300000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 15000 := by decide
-- La vivienda con protección oficial catalana tributa al 7 por 100 del art. 641-1.2 y no exige que sea la
-- vivienda habitual del adquirente.
example : (parametrosDe .cataluna).cuotaTPO
    { base := euros 200000, colectivo := some .viviendaDeProteccionOficial } = euros 14000 := by decide
-- Si el comprador de la vivienda protegida es además un colectivo del 5 por 100, la instancia aplica el 5
-- por 100 porque va antes en la lista (ver «Duda»).
example : (parametrosDe .cataluna).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 10000 := by decide
example : (parametrosDe .cataluna).cuotaAJD { base := euros 200000 } = euros 3000 := by decide
example : (parametrosDe .cataluna).cuotaAJD
    { base := euros 200000, colectivo := some .viviendaDeProteccionOficial } = euros 200 := by decide

/-! ### Andalucía -/

example : (parametrosDe .andalucia).cuotaTPO { base := euros 200000 } = euros 14000 := by decide
example : (parametrosDe .andalucia).cuotaTPO
    { base := euros 100000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 6000 := by decide
example : (parametrosDe .andalucia).cuotaTPO
    { base := euros 100000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 3500 := by decide
example : (parametrosDe .andalucia).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .discapacidad } = euros 7000 := by decide
example : (parametrosDe .andalucia).cuotaTPO
    { base := euros 260000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 18200 := by decide
example : (parametrosDe .andalucia).cuotaAJD
    { base := euros 100000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 1000 := by decide
-- El 0,1 por 100 del art. 50 para las familias numerosas y las personas con discapacidad, hasta 250.000 €.
example : (parametrosDe .andalucia).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 200 := by decide
-- Por encima de 250.000 € la familia numerosa pierde el 0,1 por 100 y tributa el 1,2 por 100 general.
example : (parametrosDe .andalucia).cuotaAJD
    { base := euros 260000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 3120 := by decide
-- El 0,3 por 100 para los menores de 35 años, las víctimas de violencia o de terrorismo y los municipios
-- con problema de despoblación, hasta 150.000 €.
example : (parametrosDe .andalucia).cuotaAJD
    { base := euros 100000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 300 := by decide
example : (parametrosDe .andalucia).cuotaAJD
    { base := euros 120000, viviendaHabitual := true, colectivo := some .municipioConDespoblacion } =
      euros 360 := by decide
-- Por encima de 150.000 € el menor de 35 años pierde el 0,3 por 100 y tributa el 1,2 por 100 general.
example : (parametrosDe .andalucia).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 2400 := by decide
example : (parametrosDe .andalucia).cuotaAJD { base := euros 100000 } = euros 1200 := by decide

/-! ### Comunitat Valenciana -/

example : (parametrosDe .comunitatValenciana).cuotaTPO { base := euros 200000 } = euros 18000 := by decide
example : (parametrosDe .comunitatValenciana).cuotaTPO { base := euros 2000000 } = euros 220000 := by decide
example : (parametrosDe .comunitatValenciana).cuotaTPO
    { base := euros 100000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 6000 := by decide
example : (parametrosDe .comunitatValenciana).cuotaTPO
    { base := euros 200000, viviendaHabitual := true, colectivo := some .joven, edad := some 30 } =
      euros 16000 := by decide
example : (parametrosDe .comunitatValenciana).cuotaTPO
    { base := euros 100000, viviendaHabitual := true, colectivo := some .familiaNumerosa } =
      euros 3000 := by decide
-- La vivienda de protección oficial valenciana no exige el destino de vivienda habitual: 150.000 € al 6
-- por 100, frente a los 13.500 € del 9 por 100 general.
example : (parametrosDe .comunitatValenciana).cuotaTPO
    { base := euros 150000, colectivo := some .viviendaDeProteccionOficial } = euros 9000 := by decide
example : (parametrosDe .comunitatValenciana).cuotaAJD
    { base := euros 200000, viviendaHabitual := true, colectivo := some .viviendaHabitual } =
      euros 200 := by decide
example : (parametrosDe .comunitatValenciana).cuotaAJD { base := euros 200000 } = euros 2800 := by decide

/-! ## Comparador entre comunidades autónomas -/

/-- Fila del comparador: los dos tipos y las dos cuotas que el mismo hecho genera en una comunidad
autónoma. -/
structure FilaComparativa where
  /-- Comunidad autónoma de la fila. -/
  comunidad : ComunidadAutonoma
  /-- Tipo de TPO de inmuebles que le corresponde al hecho en esa comunidad. -/
  tipoTPO : FormaDelTipo
  /-- Cuota de TPO de inmuebles en esa comunidad. -/
  cuotaTPO : Centimos
  /-- Tipo de AJD de documentos notariales en esa comunidad. -/
  tipoAJD : FormaDelTipo
  /-- Cuota de AJD de documentos notariales en esa comunidad. -/
  cuotaAJD : Centimos
  deriving Repr, DecidableEq

/-- Fila del comparador de una comunidad para un hecho gravado. -/
def filaDe (c : ComunidadAutonoma) (h : HechoGravado) (cr : Criterios := {}) : FilaComparativa :=
  let p : ParametrosITPAJDAutonomico := parametrosDe c
  { comunidad := c
    tipoTPO := p.tipoTPO h cr
    cuotaTPO := p.cuotaTPO h cr
    tipoAJD := p.tipoAJD h cr
    cuotaAJD := p.cuotaAJD h cr }

/-- Comparador de las cinco comunidades modeladas para un mismo hecho gravado, en el orden de
`comunidadesConParametros`. -/
def comparativa (h : HechoGravado) (cr : Criterios := {}) : List FilaComparativa :=
  comunidadesConParametros.map (fun c => filaDe c h cr)

/-- La fila de menor cuota de las dos (la primera si empatan). -/
def FilaComparativa.masBarata (f g : FilaComparativa) : FilaComparativa :=
  if f.cuotaTPO ≤ g.cuotaTPO then f else g

/-- La fila de menor cuota de TPO de la lista. -/
def filaMasBarataTPO : List FilaComparativa → Option FilaComparativa
  | [] => none
  | f :: fs =>
      match filaMasBarataTPO fs with
      | none => some f
      | some g => some (f.masBarata g)

/-- La comunidad autónoma con la cuota de TPO más baja para un hecho gravado. -/
def masBarataTPO (h : HechoGravado) (cr : Criterios := {}) : Option FilaComparativa :=
  filaMasBarataTPO (comparativa h cr)

/-- La comunidad autónoma más barata en TPO de las dos comparadas. -/
def masBarataEntre (a b : ComunidadAutonoma) (h : HechoGravado) (cr : Criterios := {}) :
    ComunidadAutonoma :=
  if (parametrosDe a).cuotaTPO h cr ≤ (parametrosDe b).cuotaTPO h cr then a else b

theorem FilaComparativa.masBarata_cuota_le_izq (f g : FilaComparativa) :
    (f.masBarata g).cuotaTPO ≤ f.cuotaTPO := by
  unfold FilaComparativa.masBarata
  split
  · exact Nat.le_refl _
  · next hnot => exact Nat.le_of_lt (Nat.lt_of_not_le hnot)

theorem FilaComparativa.masBarata_cuota_le_der (f g : FilaComparativa) :
    (f.masBarata g).cuotaTPO ≤ g.cuotaTPO := by
  unfold FilaComparativa.masBarata
  split
  · next hle => exact hle
  · exact Nat.le_refl _

/-- La lista vacía es la única sin fila más barata. -/
theorem filaMasBarataTPO_eq_none : ∀ {fs : List FilaComparativa}, filaMasBarataTPO fs = none → fs = []
  | [], _ => rfl
  | _ :: _, h => by
      simp only [filaMasBarataTPO] at h
      split at h <;> simp at h

/-- La fila más barata de la lista es una de las filas de la lista. -/
theorem filaMasBarataTPO_mem : ∀ {fs : List FilaComparativa} {g : FilaComparativa},
    filaMasBarataTPO fs = some g → g ∈ fs
  | [], _, h => by simp [filaMasBarataTPO] at h
  | hd :: tl, g, h => by
      simp only [filaMasBarataTPO] at h
      split at h
      · next hnone =>
          have hg : g = hd := (Option.some.inj h).symm
          subst hg
          exact List.mem_cons_self
      · next g' hsome =>
          have hg : g = hd.masBarata g' := (Option.some.inj h).symm
          subst hg
          unfold FilaComparativa.masBarata
          split
          · exact List.mem_cons_self
          · exact List.mem_cons_of_mem hd (filaMasBarataTPO_mem hsome)

/-- Ninguna fila de la lista tiene una cuota de TPO menor que la de la fila más barata. -/
theorem filaMasBarataTPO_cuota_le : ∀ {fs : List FilaComparativa} {g : FilaComparativa},
    filaMasBarataTPO fs = some g → ∀ u ∈ fs, g.cuotaTPO ≤ u.cuotaTPO
  | [], _, h => by simp [filaMasBarataTPO] at h
  | a :: as, g, h => by
      simp only [filaMasBarataTPO] at h
      split at h
      · next hnone =>
          have has : as = [] := filaMasBarataTPO_eq_none hnone
          subst has
          have hg : g = a := (Option.some.inj h).symm
          subst hg
          intro u hu
          rcases List.mem_cons.mp hu with hua | hmem
          · subst hua
            exact Nat.le_refl _
          · exact absurd hmem (by simp)
      · next g' hsome =>
          have hg : g = a.masBarata g' := (Option.some.inj h).symm
          subst hg
          intro u hu
          rcases List.mem_cons.mp hu with hua | hmem
          · rw [← hua]
            exact FilaComparativa.masBarata_cuota_le_izq _ g'
          · exact Nat.le_trans (FilaComparativa.masBarata_cuota_le_der _ g')
              (filaMasBarataTPO_cuota_le hsome u hmem)

/-- Ninguna fila de la comparativa tiene una cuota de TPO menor que la de la comunidad más barata. -/
theorem la_mas_barata_no_es_mas_cara_que_ninguna (h : HechoGravado) (cr : Criterios := {})
    (g : FilaComparativa) (hg : masBarataTPO h cr = some g) (f : FilaComparativa)
    (hf : f ∈ comparativa h cr) : g.cuotaTPO ≤ f.cuotaTPO :=
  filaMasBarataTPO_cuota_le hg f hf

/-- La comunidad más barata es una de las que están en la comparativa. -/
theorem la_mas_barata_esta_en_la_comparativa (h : HechoGravado) (cr : Criterios := {})
    (g : FilaComparativa) (hg : masBarataTPO h cr = some g) : g ∈ comparativa h cr :=
  filaMasBarataTPO_mem hg

/-- La comparativa tiene una fila por comunidad modelada. -/
theorem longitud_de_la_comparativa (h : HechoGravado) (cr : Criterios := {}) :
    (comparativa h cr).length = 5 := by
  simp [comparativa, comunidadesConParametros]

/-- La comparativa recoge las cinco comunidades, en el mismo orden. -/
theorem la_comparativa_recoge_las_cinco_comunidades (h : HechoGravado) (cr : Criterios := {}) :
    (comparativa h cr).map (·.comunidad) = comunidadesConParametros := by
  simp [comparativa, comunidadesConParametros, filaDe]

/-- El comparador entre dos comunidades elige una de las dos. -/
theorem la_mas_barata_entre_es_una_de_las_dos (a b : ComunidadAutonoma) (h : HechoGravado)
    (cr : Criterios := {}) : masBarataEntre a b h cr = a ∨ masBarataEntre a b h cr = b := by
  unfold masBarataEntre
  split <;> simp

/-- La comunidad que elige el comparador entre dos no paga más que la más cara de las dos: si elige la
primera es porque no paga más que la segunda, y si elige la segunda porque la primera paga más. -/
theorem la_que_elige_el_comparador_no_es_mas_cara (a b : ComunidadAutonoma) (h : HechoGravado)
    (cr : Criterios := {}) :
    (parametrosDe (masBarataEntre a b h cr)).cuotaTPO h cr ≤
      maxCentimos ((parametrosDe a).cuotaTPO h cr) ((parametrosDe b).cuotaTPO h cr) := by
  unfold masBarataEntre
  split
  · next _ => exact LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.le_maxCentimos_izq _ _
  · next _ => exact LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.le_maxCentimos_der _ _

/-! ## Comprobaciones del comparador -/

example : (comparativa { base := euros 200000 }).map (·.cuotaTPO) =
    [euros 12000, euros 16000, euros 20000, euros 14000, euros 18000] := by decide
example : (comparativa { base := euros 200000 }).map (·.cuotaAJD) =
    [euros 1500, euros 3000, euros 3000, euros 2400, euros 2800] := by decide
example : (masBarataTPO { base := euros 200000 }).map (·.comunidad) = some .madrid := by decide
example : (masBarataTPO ⟨euros 200000, none, true, some .joven, some 30⟩).map (·.comunidad) =
    some .galicia := by decide
example : (masBarataTPO ⟨euros 200000, none, true, some .familiaNumerosa, none⟩).map (·.comunidad) =
    some .galicia := by decide
example : masBarataEntre .madrid .cataluna { base := euros 200000 } = .madrid := by decide
example : masBarataEntre .cataluna .galicia { base := euros 200000 } = .galicia := by decide
example : (comparativa { base := euros 200000 }).length = 5 := by decide

/-! ## Conexión con el motor estatal -/

/-- El tipo autonómico en la forma en que el motor estatal lo recibe: `some` cuando la comunidad fija un
tipo único y `none` cuando grava por escala progresiva o por escalones de valor, porque entonces el tipo
del art. 11.1 no basta y hace falta la función de la comunidad. -/
def ParametrosITPAJDAutonomico.tipoParaElMotorEstatal (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (cr : Criterios := {}) : Option PuntosBasicos :=
  (p.tipoTPO h cr).comoTipoUnico

/-- Con un tipo autonómico único, el motor estatal recibe ese tipo y lo aplica en lugar del supletorio del
art. 11.1. -/
theorem el_motor_estatal_con_el_tipo_unico (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (pb : PuntosBasicos) (cr : Criterios := {}) (htipo : p.tipoTPO h cr = .fijo pb) :
    LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.TipoAplicable .inmueble
        (p.tipoParaElMotorEstatal h cr) = pb := by
  simp [ParametrosITPAJDAutonomico.tipoParaElMotorEstatal, FormaDelTipo.comoTipoUnico, htipo,
    LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.TipoAplicable]

/-- Y la cuota que da la capa autonómica es la del motor estatal con ese tipo único. -/
theorem la_cuota_del_tipo_unico_coincide_con_el_motor_estatal (p : ParametrosITPAJDAutonomico)
    (h : HechoGravado) (pb : PuntosBasicos) (cr : Criterios := {})
    (htipo : p.tipoTPO h cr = .fijo pb) :
    p.cuotaTPO h cr = aplicarPuntosBasicos h.base pb := by
  simp [ParametrosITPAJDAutonomico.cuotaTPO, FormaDelTipo.cuota, htipo]

/-- Una escala autonómica no cabe en el tipo único del art. 11.1: la comunidad necesita su propia función
de cálculo. -/
theorem la_escala_no_cabe_en_el_tipo_del_estado (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (tramos : List Tramo) (cr : Criterios := {}) (htipo : p.tipoTPO h cr = .escala tramos) :
    p.tipoParaElMotorEstatal h cr = none := by
  simp [ParametrosITPAJDAutonomico.tipoParaElMotorEstatal, FormaDelTipo.comoTipoUnico, htipo]

/-- Un hecho que no declara ningún colectivo no entra en ninguno de los tipos reducidos del registro: la
comunidad liquida sus tipos generales en las dos modalidades. -/
theorem sin_colectivo_rigen_los_tipos_generales (p : ParametrosITPAJDAutonomico) (h : HechoGravado)
    (hcol : h.colectivo = none) (cr : Criterios := {}) :
    p.tipoTPO h cr = p.tipoGeneralTPO ∧ p.tipoAJD h cr = .fijo p.tipoGeneralAJD := by
  constructor
  · simp only [ParametrosITPAJDAutonomico.tipoTPO,
      seleccionarReducido_eq_none cr h
        (fun t _ => tipo_reducido_no_aplica_sin_colectivo t cr h hcol)]
  · simp only [ParametrosITPAJDAutonomico.tipoAJD,
      seleccionarReducido_eq_none cr h
        (fun t _ => tipo_reducido_no_aplica_sin_colectivo t cr h hcol)]

/-- Cataluña grava el TPO de inmuebles por escala: su tipo no se puede expresar como el tipo único del
art. 11.1 y hay que liquidar con la escala de la comunidad. -/
theorem cataluna_necesita_la_funcion_autonomica (b : Centimos) :
    (parametrosDe .cataluna).tipoParaElMotorEstatal { base := b } = none := by
  unfold ParametrosITPAJDAutonomico.tipoParaElMotorEstatal
  rw [(sin_colectivo_rigen_los_tipos_generales (parametrosDe .cataluna) { base := b } rfl).1]
  simp [parametrosDe, cataluna, FormaDelTipo.comoTipoUnico]

/-- Comunitat Valenciana también: su tipo por escalones de valor del 9 y el 11 por 100 no es un tipo
único. -/
theorem valencia_necesita_la_funcion_autonomica (b : Centimos) :
    (parametrosDe .comunitatValenciana).tipoParaElMotorEstatal { base := b } = none := by
  unfold ParametrosITPAJDAutonomico.tipoParaElMotorEstatal
  rw [(sin_colectivo_rigen_los_tipos_generales (parametrosDe .comunitatValenciana) { base := b } rfl).1]
  simp [parametrosDe, comunitatValenciana, FormaDelTipo.comoTipoUnico]

/-- Madrid sí cabe en el tipo único: su tipo general de inmuebles es el 6 por 100. -/
theorem madrid_cabe_en_el_tipo_unico :
    (parametrosDe .madrid).tipoParaElMotorEstatal { base := euros 200000 } =
      some 600 := by
  unfold ParametrosITPAJDAutonomico.tipoParaElMotorEstatal
  rw [(sin_colectivo_rigen_los_tipos_generales (parametrosDe .madrid) { base := euros 200000 } rfl).1]
  simp [parametrosDe, madrid, FormaDelTipo.comoTipoUnico]

/-- Sin norma propia de tipos rige el supletorio del Estado: el 6 por 100 del art. 11.1. -/
theorem sin_norma_propia_rige_el_supletorio (c : ComunidadAutonoma) (h : HechoGravado)
    (cr : Criterios := {}) : (supletorioEstatal c).tipoTPO h cr = .fijo 600 := by
  simp [ParametrosITPAJDAutonomico.tipoTPO, supletorioEstatal, seleccionarReducido]

/-- La cuota gradual de un documento notarial sujeta a la modalidad, calculada por el motor estatal con el
tipo autonómico, coincide con la cuota de la capa autonómica. -/
theorem la_cuota_gradual_coincide_con_el_motor_estatal (p : ParametrosITPAJDAutonomico)
    (h : HechoGravado)
    (d : LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.DocumentoParaLaCuotaVariable)
    (hsujeta : LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.SujetaACuotaVariable d = true)
    (hsin : p.tiposReducidosAJD = []) (cr : Criterios := {}) :
    LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.CuotaVariableAJD d h.base
        (some p.tipoGeneralAJD) = p.cuotaAJD h cr := by
  rw [cuota_AJD_de_tipo_general p h p.tipoGeneralAJD rfl hsin cr]
  simp [LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.CuotaVariableAJD,
    LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.TipoDeLaCuotaVariable, hsujeta]

/-- Sin tipo autonómico, la cuota gradual de un documento notarial sujeto a la modalidad es el 0,50 por
100 de la base que fija el art. 31.2. -/
theorem la_cuota_gradual_sin_tipo_autonomico_es_el_cincuenta (h : HechoGravado)
    (d : LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.DocumentoParaLaCuotaVariable)
    (hsujeta : LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.SujetaACuotaVariable d = true) :
    LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.CuotaVariableAJD d h.base none =
      aplicarPuntosBasicos h.base 50 := by
  simp [LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.CuotaVariableAJD,
    LeyEspanola.ITPAJD.TransmisionesYActosJuridicos.TipoDeLaCuotaVariable, hsujeta]

end LeyEspanola.Territorial.ITPAJDAutonomico
