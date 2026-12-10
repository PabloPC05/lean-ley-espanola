import LeyEspanola.Nucleo.Calendario
import LeyEspanola.OtrosTributos.Tipos

/-!
# Directivas fiscales europeas y su transposición española

Se formalizan las reglas comprobables de cinco directivas fiscales de la Unión Europea en la medida
en que el ordenamiento español las recibe, sobre el texto consolidado de `fuentes/`:

* **Directiva 2011/96/UE, matriz-filial** (en las citas [DMA], por «directiva matriz»), tal como la
  reciben el art. 14.1.h) del texto refundido de la Ley del Impuesto sobre la Renta de no Residentes
  ([TRLIRNR 14.1.h], `fuentes/es/BOE-A-2004-4527.md`) y el art. 21 de la Ley 27/2014 del Impuesto
  sobre Sociedades ([LIS 21.1.a], `fuentes/es/BOE-A-2014-12328.md`).
* **Directiva 2003/49/CE, intereses y cánones** ([DIC]), tal como la reciben el art. 14.1.c) para los
  intereses y el art. 14.1.m) para los cánones del mismo texto refundido ([TRLIRNR 14.1.c],
  [TRLIRNR 14.1.m]).
* **DAC6, Directiva (UE) 2018/822**, tal como la reciben las disposiciones adicionales vigésima
  tercera y vigésima cuarta de la Ley 58/2003 ([LGT DA23], [LGT DA24],
  `fuentes/es/BOE-A-2003-23186.md`) y los arts. 45 a 48 del Reglamento General de las actuaciones y
  los procedimientos de gestión e inspección tributaria ([RGAT 46] a [RGAT 48],
  `fuentes/es/BOE-A-2007-15984.md`).
* **DAC7, Directiva (UE) 2021/514**, tal como la reciben [LGT DA25] y el art. 54 ter del mismo
  reglamento ([RGAT 54 ter]).
* **DAC8, Directiva (UE) 2023/2226**, cuya transposición española no está consolidada en `fuentes/`
  —el proyecto de real decreto de desarrollo se tramitaba en 2025—, de modo que se formaliza la regla
  de la propia Directiva y no se le atribuye ningún precepto español.

## Qué se formaliza

Matriz-filial ([DMA 3.1.a], [DMA 5], [DMA 1.2]):
* la participación mínima del **10 por ciento** de la Directiva ([DMA 3.1.a]) frente al **5 por
  ciento** de la transposición ([TRLIRNR 14.1.h], [LIS 21.1.a]);
* el **mantenimiento durante un año**, que se cumple si la participación se poseyó el año anterior al
  día en que el beneficio es exigible o si se mantiene después hasta completarlo ([DMA 3.1.a],
  [TRLIRNR 14.1.h], [LIS 21.1.a]);
* la **exención de la retención** sobre el dividendo y su cálculo a efectos de comparación
  ([DMA 5], [TRLIRNR 14.1.h], [TRLIRNR 25.1.f).1.º]);
* las **formas del anexo**, la sujeción y no exención y la residencia ([DMA 2], [DMA 3.1]);
* la **cláusula antiabuso** del art. 1.2 de la Directiva (criterio del beneficio principal) y la de
  la transposición (mayoría de derechos de voto fuera de la Unión, salvo motivos económicos válidos)
  ([DMA 1.2], [TRLIRNR 14.1.h]);
* la exclusión cuando la distribución deriva de la **liquidación** de la filial y cuando la matriz
  reside en un territorio del art. 14.2 ([TRLIRNR 14.1.h], [TRLIRNR 14.2]).

Intereses y cánones ([DIC 1.1], [DIC 3.b]):
* la **vinculación del 25 por ciento** entre sociedades asociadas por participación **directa**
  ([DIC 3.b], [TRLIRNR 14.1.m.4º]);
* el **beneficiario efectivo**: el perceptor ha de recibir en su propio beneficio y no como mera
  intermediaria o agente autorizado ([DIC 1.4], [TRLIRNR 14.1.m]);
* la **exención del canon** con sus seis requisitos —entre ellos la deducibilidad, exigida «en su
  caso», solo para el establecimiento permanente que satisface el pago— y la del **interés** de un
  residente de la Unión o del Espacio Económico Europeo ([TRLIRNR 14.1.c], [TRLIRNR 14.1.m]);
* la **cláusula antiabuso** de la mayoría de votos fuera de la Unión ([TRLIRNR 14.1.m]).

DAC6 ([DAC6 8 bis ter], [DAC6 anexo IV]):
* las **señas distintivas** por categorías A a E y cuáles exigen el **criterio del beneficio
  principal** ([DAC6 anexo IV], [RGAT 47.2]);
* el **criterio del beneficio principal** como ahorro fiscal principal o uno de los principales, con
  el diferimiento, la evitación del hecho imponible y los créditos futuros ([RGAT 47.2]);
* el **tipo cero o casi cero** como tipo nominal inferior al 1 por ciento y la **diferencia
  significativa** de valoración superior al 25 por ciento ([RGAT 47.4.b.2º], [RGAT 47.4.d.2º]);
* el **plazo de treinta días naturales** desde el nacimiento de la obligación y la **actualización
  trimestral** de los mecanismos comercializables ([DAC6 8 bis ter.1], [DAC6 8 bis ter.2],
  [RGAT 46.4], [RGAT 48.3]);
* la **dispensa por secreto profesional**, su pérdida por procurar la implantación o por autorización
  del cliente, y el deber de comunicar la exención ([DAC6 8 bis ter.5], [LGT DA23.2], [LGT DA24.1]);
* la exclusión de los mecanismos amparados por una **decisión de la Comisión Europea** ([LGT DA23.1]).

DAC7 ([DAC7 anexo V], [RGAT 54 ter]):
* los **umbrales de 30 operaciones o 2.000 €** y su lectura conjunta, con el arrendamiento de
  inmuebles como supuesto sin umbral ([DAC7 anexo V], [RGAT 54 ter.1]);
* las **entidades excluidas** y los **operadores cualificados externos** ([DAC7 anexo V],
  [RGAT 54 ter.2], [RGAT 54 ter.3]);
* los **criterios de conexión** que obligan a presentar en España: la residencia, la constitución
  conforme a la legislación española, la sede de dirección y el establecimiento permanente, y el
  registro de la letra b) ([RGAT 54 ter.3.a], [RGAT 54 ter.3.b]);
* la **declaración negativa** del operador excluido sin vendedores sujetos ([RGAT 54 ter.2]);
* el **plazo de enero** del año siguiente ([RGAT 54 ter.6]).

DAC8 ([DAC8 anexo VI]):
* los **criptoactivos sujetos**, el **dinero electrónico** y la exclusión de las **monedas digitales
  de banco central**;
* las **operaciones comunicables** (canje y transferencia) **sin umbral de importe**;
* el **proveedor de servicios de criptoactivos** autorizado conforme al Reglamento (UE) 2023/1114 y
  el primer período de referencia de 2026.

## Simplificaciones

* Los porcentajes van en puntos básicos (`PuntosBasicos`) y los importes en céntimos (`Centimos`),
  como en el resto de `OtrosTributos`; una participación se expresa por los tramos de su cadena de
  titularidad, de modo que la participación directa es una lista de un solo tramo.
  Caso: el 50 por ciento de una sociedad que posee el 15 por ciento da 7,5 por ciento (750 puntos
  básicos) y una participación directa del 5 por ciento da 500.
  Fuente: `LeyEspanola/OtrosTributos/Tipos.lean`; [TRLIRNR 14.1.h], [LIS 21.1.a].
* La participación entre sociedades asociadas se toma de la que existe entre pagador y perceptor: no
  se modela la variante del art. 14.1.m.4.º en que una tercera sociedad posee una participación
  directa del 25 por ciento en el capital de cada una de ellas.
  Caso: dos sociedades hermanas participadas al 30 por ciento por la misma matriz no son asociadas en
  el modelo, aunque el texto las considera asociadas por medio de la tercera.
  Fuente: [TRLIRNR 14.1.m.4º]; [DIC 3.b].
* Un año se cuenta de fecha a fecha con el `Calendario` recibido —doce meses—, no con un número fijo
  de días, porque el año natural no tiene un número fijo.
  Caso: con `Calendario.naturales` doce meses son 360 días y una participación adquirida el día 0 y
  exigible el día 359 no completa el año.
  Fuente: [DMA 3.1.a] («un período ininterrumpido de, al menos, un año»), `Nucleo/Calendario.lean`.
* El período de posesión del grupo se toma ya incorporado en la fecha de adquisición de la
  participación, porque la transposición manda computar el tiempo en que la poseyeron otras entidades
  del mismo grupo.
  Caso: una sociedad compró el 5 por ciento el día 0 y lo transmitió a otra sociedad del grupo el día
  200; si el dividendo es exigible el día 400, el modelo cuenta el año desde el día 0 y la exención
  procede.
  Fuente: [TRLIRNR 14.1.h] («se tendrá también en cuenta el período en que la participación haya sido
  poseída ininterrumpidamente por otras entidades»); [LIS 21.1.a], párrafo 3.
* La filial española y la matriz de otro Estado miembro se modelan como sociedades residentes en un
  Estado miembro (`Ambito.union`), porque el módulo comprueba la regla de exención y no la sujeción
  del dividendo español; España no se distingue de los demás Estados miembros.
  Caso: una filial residente en Francia con matriz en Alemania no es el supuesto del art. 14.1.h)
  —que grava el dividendo español— y el modelo, sin embargo, aplica la misma regla.
  Fuente: [TRLIRNR 14.1.h], que se refiere a «sociedades filiales residentes en territorio español».
* Las condiciones que la ley remite a un juicio de hecho —sujeción y no exención, motivos económicos
  válidos, beneficiario efectivo, actividad económica— se modelan como hechos que constan en la
  operación (campos booleanos), no como pruebas que haya que aportar.
  Caso: un canon de 1.000.000 € con todos los requisitos y `beneficiarioEfectivo := false` no está
  exento, aunque la sociedad no sea una sociedad pantalla en ningún otro sentido.
  Fuente: [TRLIRNR 14.1.m], requisito 6.º; [DIC 1.4].
* La declaración de DAC6 y la de DAC7 se modelan por sus plazos y por quién está obligado, no por los
  datos que han de contener: el art. 46.1 del reglamento enumera ocho letras de datos y el art. 54
  ter.4 y 5 los datos del operador y de cada vendedor, y el módulo no los reproduce.
  Caso: el módulo dice si una declaración de tres datos está en plazo, no si cada dato es el exigido.
  Fuente: [RGAT 46.1], [RGAT 54 ter.4], [RGAT 54 ter.5].
* Los umbrales de la DAC7 se toman del anexo V, que es donde están, porque el real decreto que los
  desarrolla en España (Real Decreto 117/2024, BOE-A-2024-1771) no está en `fuentes/`; [RGAT 54
  ter.1] remite expresamente al anexo V para el significado de sus términos.
  Caso: el modelo aplica 30 operaciones y 2.000 € y no un umbral distinto, porque el reglamento no
  fija otro.
  Fuente: [RGAT 54 ter.1], párrafo 2; [LGT DA25.1].
* Los criterios de conexión de la DAC7 se toman referidos a España y a la residencia en otro Estado
  miembro: no se modelan la constitución, la sede de dirección ni el establecimiento permanente en
  otro Estado miembro, que la letra b) del art. 54 ter.3 opone a los criterios de la letra a)
  considerados «en un Estado miembro».
  Caso: un operador constituido conforme a la legislación francesa, no residente en ningún Estado
  miembro y registrado en España presenta por la letra b), porque el módulo no ve en él un criterio de
  la letra a) fuera de España.
  Fuente: [RGAT 54 ter.3.a], [RGAT 54 ter.3.b].

## Interpretaciones

* La Directiva matriz-filial y la transposición exigen una «participación directa o indirecta» y no
  dicen cómo se combina una cadena de participaciones: la bifurcación queda en
  `Criterios.participacionIndirectaMultiplicada`.
  Caso: el 50 por ciento de una sociedad que posee el 15 por ciento computa 7,5 por ciento con la
  multiplicación y 15 por ciento con el mínimo de la cadena: con la primera lectura la exención
  española procede (750 ≥ 500) y la Directiva no la exige (750 < 1000); con la segunda proceden las
  dos.
  Fuente: [TRLIRNR 14.1.h], [LIS 21.1.a]; la Directiva 2011/96/UE no resuelve el cómputo.
* El anexo V de la DAC7 excluye al vendedor «respecto del cual la plataforma haya facilitado menos de
  30 actividades pertinentes y cuya contraprestación total no supere 2.000 EUR»: la conjunción exige
  que concurran los dos, de modo que 30 operaciones o 2.000,01 € ya se comunican. La lectura de que
  cada umbral excluye por sí solo —«más de 30 o más de 2.000»— queda en
  `Criterios.exclusionDac7Conjunta`.
  Caso: un vendedor con exactamente 30 operaciones y 2.000 € se comunica con la lectura conjunta y
  queda fuera con la disyuntiva.
  Fuente: anexo V de la Directiva 2011/16/UE en la redacción de la Directiva (UE) 2021/514;
  [RGAT 54 ter.1].
* El art. 47.4.d.2.º del reglamento llama diferencia significativa a la «superior a un 25 por
  ciento entre los valores fiscales en ambas jurisdicciones» sin decir sobre cuál de los dos se
  calcula; la bifurcación queda en `Criterios.diferenciaSignificativaSobreElMayor`.
  Caso: valores fiscales de 100 y 130: la diferencia de 30 es el 30 por ciento del menor —hay seña
  C.4— y el 23 por ciento del mayor, que no llega al 25 por ciento.
  Fuente: [RGAT 47.4.d.2º].
* La DAC8 excluye las monedas digitales de banco central y no fija umbral de importe; el dinero
  electrónico y los demás criptoactivos sujetos se comunican por cualquier importe.
  Caso: un canje de un criptoactivo por 1 céntimo es comunicable y el mismo canje de una moneda
  digital de banco central no lo es.
  Fuente: anexo VI de la Directiva 2011/16/UE en la redacción de la Directiva (UE) 2023/2226.

## Lo que no se formaliza

* El texto de las directivas no está en `fuentes/`: se formaliza lo que la transposición reproduce y
  se cita el precepto de la Directiva que el propio texto español invoca. Los artículos de la
  Directiva que la transposición no reproduce —los considerandos, el comité, los anexos de formas
  societarias— no se formalizan.
* El anexo IV tampoco está en `fuentes/` y su lista de señas no se agota: `Senia` recoge las que el
  módulo distingue, pero faltan C.2, C.3 y D.3 y E.1 y E.2 se funden en `preciosDeTransferencia`, de
  modo que un mecanismo cuya única seña sea una de las omitidas no se declara.
  Caso: un mecanismo cuya única seña sea la deducción de la misma amortización en dos jurisdicciones
  (C.2) no figura en `Senia` y el modelo no lo declara, aunque el anexo IV lo haga declarable.
  Fuente: [RGAT 47.1], que remite al anexo IV; [RGAT 47.2], que enumera las señas sometidas al
  criterio del beneficio principal.
* El «efectivo intercambio de información» que la transposición exige a los Estados del Espacio
  Económico Europeo ([TRLIRNR 14.1.c], [TRLIRNR 14.1.h]) se modela como el ámbito de residencia, sin
  comprobar el acuerdo: es un hecho que consta, no una regla que el módulo pueda decidir.
* La transposición española de la DAC8 no está consolidada en `fuentes/`; el módulo formaliza la
  regla de la Directiva y no le atribuye ningún artículo español.
-/

namespace LeyEspanola.OtrosTributos.DirectivasFiscalesUE

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que los textos no resuelven. -/
structure Criterios where
  /-- DAC7: ¿la exclusión del vendedor exige que concurran los dos umbrales? `true` = sí, porque el
  anexo V excluye al vendedor «respecto del cual la plataforma haya facilitado menos de 30
  actividades pertinentes y cuya contraprestación total no supere 2.000 EUR» (lectura adoptada);
  `false` = cada umbral excluye por sí solo.
  Caso: un vendedor con exactamente 30 operaciones y 2.000 € de contraprestación se comunica con
  `true` y no se comunica con `false`.
  Fuente: anexo V de la Directiva 2011/16/UE en la redacción de la Directiva (UE) 2021/514;
  [RGAT 54 ter.1]. -/
  exclusionDac7Conjunta : Bool := true
  /-- DAC6: ¿la diferencia significativa de valoración se mide sobre el mayor de los dos valores
  fiscales? `true` = sí (lectura adoptada, la que menos señas declara); `false` = se mide sobre el
  menor.
  Caso: valores fiscales de 100 y 130 en las dos jurisdicciones: la diferencia de 30 es el 30 por
  ciento del menor —hay seña C.4 con `false`— y el 23 por ciento del mayor, que no llega al 25 por
  ciento con `true`.
  Fuente: [RGAT 47.4.d.2º], que no dice sobre cuál de los dos valores se calcula el 25 por ciento. -/
  diferenciaSignificativaSobreElMayor : Bool := true
  /-- Matriz-filial: ¿la participación indirecta se computa multiplicando los tramos de la cadena?
  `true` = sí (lectura adoptada); `false` = se toma el tramo menor de la cadena.
  Caso: una matriz posee el 50 por ciento de una sociedad que posee el 15 por ciento de la filial: con
  `true` la participación computable es el 7,5 por ciento (750 puntos básicos) y con `false`, el 15
  por ciento (1500).
  Fuente: [TRLIRNR 14.1.h] y [LIS 21.1.a], que exigen una «participación directa o indirecta» mínima
  sin decir cómo se combina la cadena; la Directiva 2011/96/UE tampoco lo resuelve. -/
  participacionIndirectaMultiplicada : Bool := true

/-! ## Vocabulario común -/

/-- Ámbito de residencia de una sociedad o de un operador. -/
inductive Ambito where
  /-- Estado miembro de la Unión Europea. -/
  | union
  /-- Estado del Espacio Económico Europeo que no es Estado miembro. -/
  | espacioEconomico
  /-- Tercer Estado. -/
  | tercero
  deriving Repr, DecidableEq

/-- [DMA 2] La Directiva matriz-filial se aplica a las sociedades de los Estados miembros. -/
def Ambito.enLaUnion : Ambito → Bool
  | .union => true
  | .espacioEconomico => false
  | .tercero => false

/-- [TRLIRNR 14.1.c] [TRLIRNR 14.1.h] La transposición extiende la exención al Espacio Económico
Europeo. -/
def Ambito.enLaUnionOEnElEspacioEconomico : Ambito → Bool
  | .union => true
  | .espacioEconomico => true
  | .tercero => false

/-- Sociedad a efectos de las directivas: forma del anexo, sujeción y no exención, y residencia. -/
structure Sociedad where
  /-- Su forma figura en el anexo de la Directiva. -/
  formaEnAnexo : Bool
  /-- Está sujeta y no exenta a uno de los tributos que la Directiva menciona. -/
  sujetaYNoExenta : Bool
  /-- Estado de residencia fiscal. -/
  ambito : Ambito
  deriving Repr

/-- Un año contado de fecha a fecha con el calendario dado. -/
def unAnio (cal : Calendario) (d : Dia) : Dia := cal.masMeses d 12

/-! ## Matriz-filial (Directiva 2011/96/UE y su transposición) -/

/-- [DMA 3.1.a] Participación mínima de la Directiva: el 10 por ciento. -/
def umbralDirectivaMatrizFilial : PuntosBasicos := 1000

/-- [TRLIRNR 14.1.h] [LIS 21.1.a] Participación mínima de la transposición: el 5 por ciento. -/
def umbralTransposicionMatrizFilial : PuntosBasicos := 500

/-- [TRLIRNR 25.1.f).1.º] Tipo de los dividendos y demás rendimientos derivados de la participación en
los fondos propios de una entidad: el 19 por ciento. No es el tipo general del [TRLIRNR 25.1.a], que
es el 24 por ciento y solo baja al 19 por ciento para los contribuyentes residentes en otro Estado
miembro de la Unión Europea o del Espacio Económico Europeo. -/
def tipoDividendoNoResidentes : PuntosBasicos := 1900

/-- Participación en el capital, en puntos básicos y por los tramos de su cadena de titularidad, con
la fecha de adquisición y la de comprobación del mantenimiento. -/
structure Participacion where
  /-- Porcentaje de cada tramo de la cadena, del tenedor último a la filial. Una participación
  directa es una lista de un solo tramo. -/
  tramos : List PuntosBasicos
  /-- Día en que se adquirió la participación; incluye el período del grupo. -/
  adquisicion : Dia
  /-- Día en que se comprueba el mantenimiento posterior. -/
  comprobacion : Dia
  deriving Repr

/-- Producto de los tramos: el 50 por ciento de una sociedad que posee el 15 por ciento da 7,5 por
ciento (750 puntos básicos). -/
def Participacion.multiplicada (p : Participacion) : PuntosBasicos :=
  p.tramos.foldl (fun acc t => acc * t / 10000) 10000

/-- Mínimo de los tramos: la lectura que no descuenta la cadena toma el tramo más pequeño. -/
def Participacion.minima (p : Participacion) : PuntosBasicos :=
  p.tramos.foldl min 10000

/-- Participación directa entre las dos sociedades: el tramo único de una cadena de un solo eslabón.
Si la titularidad pasa por otras sociedades no hay participación directa entre ellas y el valor es
cero. -/
def Participacion.directa (p : Participacion) : PuntosBasicos :=
  match p.tramos with
  | [t] => t
  | _ => 0

/-- Cómputo de la participación indirecta según el criterio. -/
def Participacion.computada (p : Participacion) (c : Criterios := {}) : PuntosBasicos :=
  if c.participacionIndirectaMultiplicada then p.multiplicada else p.minima

/-- [DMA 3.1.a] [TRLIRNR 14.1.h] [LIS 21.1.a] La participación se mantuvo de forma ininterrumpida
durante el año anterior al día en que el beneficio es exigible o se mantiene después hasta completar
ese año. -/
def Participacion.mantenida (cal : Calendario) (exigible : Dia) (p : Participacion) : Prop :=
  exigible ≥ unAnio cal p.adquisicion ∨ p.comprobacion ≥ unAnio cal p.adquisicion

instance (cal : Calendario) (exigible : Dia) (p : Participacion) :
    Decidable (p.mantenida cal exigible) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Dividendo distribuido por una filial a su matriz, con los hechos que las normas examinan. -/
structure Dividendo where
  /-- Sociedad matriz. -/
  matriz : Sociedad
  /-- Sociedad filial que distribuye. -/
  filial : Sociedad
  /-- Participación de la matriz en la filial. -/
  participacion : Participacion
  /-- Día en que el beneficio es exigible. -/
  exigible : Dia
  /-- La distribución es consecuencia de la liquidación de la filial. -/
  liquidacion : Bool
  /-- La obtención de la ventaja fiscal es el objetivo principal o uno de los principales. -/
  beneficioFiscalPrincipal : Bool
  /-- Mayoría de los derechos de voto de la matriz en manos de personas que no residen en la Unión. -/
  votosFueraDeLaUnion : Bool
  /-- La constitución y operativa responde a motivos económicos válidos y razones empresariales
  sustantivas. -/
  motivosEconomicos : Bool
  /-- La matriz o el establecimiento permanente están en un territorio del art. 14.2. -/
  paraisoFiscal : Bool
  deriving Repr

/-- [DMA 1.2] [DMA 3.1.a] [DMA 5] Exención que la Directiva obliga a conceder: las dos sociedades del
anexo, sujetas y no exentas, residentes en Estados miembros, participación de al menos el 10 por
ciento mantenida un año, distribución que no deriva de la liquidación y sin que la ventaja fiscal sea
el objetivo principal. -/
def Dividendo.ExigidoPorLaDirectiva (cal : Calendario) (d : Dividendo) (c : Criterios := {}) : Prop :=
  d.matriz.formaEnAnexo = true ∧
  d.filial.formaEnAnexo = true ∧
  d.matriz.sujetaYNoExenta = true ∧
  d.filial.sujetaYNoExenta = true ∧
  d.matriz.ambito.enLaUnion = true ∧
  d.filial.ambito.enLaUnion = true ∧
  d.participacion.computada c ≥ umbralDirectivaMatrizFilial ∧
  d.participacion.mantenida cal d.exigible ∧
  d.liquidacion = false ∧
  (d.beneficioFiscalPrincipal = false ∨ d.motivosEconomicos = true)

instance (cal : Calendario) (d : Dividendo) (c : Criterios) :
    Decidable (d.ExigidoPorLaDirectiva cal c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [TRLIRNR 14.1.h] [TRLIRNR 14.2] Exención del dividendo en la transposición: participación de al
menos el 5 por ciento, también para el Espacio Económico Europeo, excluidos los territorios del art.
14.2, y con la cláusula de la mayoría de votos fuera de la Unión salvo motivos económicos válidos. -/
def Dividendo.Exento (cal : Calendario) (d : Dividendo) (c : Criterios := {}) : Prop :=
  d.matriz.formaEnAnexo = true ∧
  d.filial.formaEnAnexo = true ∧
  d.matriz.sujetaYNoExenta = true ∧
  d.filial.sujetaYNoExenta = true ∧
  d.matriz.ambito.enLaUnionOEnElEspacioEconomico = true ∧
  d.filial.ambito.enLaUnionOEnElEspacioEconomico = true ∧
  d.participacion.computada c ≥ umbralTransposicionMatrizFilial ∧
  d.participacion.mantenida cal d.exigible ∧
  d.liquidacion = false ∧
  d.paraisoFiscal = false ∧
  (d.beneficioFiscalPrincipal = false ∨ d.motivosEconomicos = true) ∧
  (d.votosFueraDeLaUnion = false ∨ d.motivosEconomicos = true)

instance (cal : Calendario) (d : Dividendo) (c : Criterios) : Decidable (d.Exento cal c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [DMA 5] Retención sobre el dividendo: nula si procede la exención y del tipo del
[TRLIRNR 25.1.f).1.º] en otro caso. -/
def retencionSobreDividendo (cal : Calendario) (d : Dividendo) (importe : Centimos)
    (c : Criterios := {}) : Centimos :=
  if d.Exento cal c then 0 else aplicarPuntosBasicos importe tipoDividendoNoResidentes

/-- Sociedad española del anexo, sujeta y no exenta. -/
def sociedadEspanola : Sociedad :=
  { formaEnAnexo := true, sujetaYNoExenta := true, ambito := .union }

/-- Sociedad matriz de otro Estado miembro. -/
def sociedadMatrizEuropea : Sociedad :=
  { formaEnAnexo := true, sujetaYNoExenta := true, ambito := .union }

/-- Un dividendo que cumple los hechos que el modelo examina, con la participación que se le dé. -/
def dividendoCon (p : Participacion) : Dividendo where
  matriz := sociedadMatrizEuropea
  filial := sociedadEspanola
  participacion := p
  exigible := 400
  liquidacion := false
  beneficioFiscalPrincipal := false
  votosFueraDeLaUnion := false
  motivosEconomicos := false
  paraisoFiscal := false

/-- [TRLIRNR 14.1.h] Una participación del 5 por ciento mantenida durante el año anterior al día en
que el beneficio es exigible está exenta. -/
example : (dividendoCon ⟨[500], 0, 0⟩).Exento Calendario.naturales := by decide

/-- Por debajo del 5 por ciento no hay exención. -/
example : ¬ (dividendoCon ⟨[499], 0, 0⟩).Exento Calendario.naturales := by decide

/-- [DMA 3.1.a] El 10 por ciento está por encima del 5 por ciento de la transposición: lo que la
Directiva obliga a eximir también está exento en España. -/
theorem umbral_de_la_transposicion_no_supera_el_de_la_directiva :
    umbralTransposicionMatrizFilial ≤ umbralDirectivaMatrizFilial := by
  decide

theorem la_participacion_de_la_directiva_basta_en_espana (c : Criterios) (p : Participacion)
    (h : p.computada c ≥ umbralDirectivaMatrizFilial) :
    p.computada c ≥ umbralTransposicionMatrizFilial :=
  Nat.le_trans umbral_de_la_transposicion_no_supera_el_de_la_directiva h

/-- [DMA 3.1.a] La transposición es más generosa: con el 7 por ciento la exención española procede y
la Directiva no la exige. -/
theorem la_transposicion_exime_por_debajo_del_umbral_de_la_directiva :
    (dividendoCon ⟨[700], 0, 0⟩).Exento Calendario.naturales ∧
      ¬ (dividendoCon ⟨[700], 0, 0⟩).ExigidoPorLaDirectiva Calendario.naturales := by
  decide

/-- [DMA 3.1.a] Sin el año de mantenimiento no hay exención, aunque la participación sea total. -/
theorem sin_un_anio_de_mantenimiento_no_hay_exencion (c : Criterios) (cal : Calendario)
    (d : Dividendo) (h : ¬ d.participacion.mantenida cal d.exigible) : ¬ d.Exento cal c := by
  unfold Dividendo.Exento
  rintro ⟨-, -, -, -, -, -, -, hmant, -, -, -, -⟩
  exact h hmant

/-- [TRLIRNR 14.1.h] La distribución que deriva de la liquidación de la filial no está exenta. -/
theorem la_liquidacion_excluye_la_exencion (c : Criterios) (cal : Calendario) (d : Dividendo)
    (h : d.liquidacion = true) : ¬ d.Exento cal c := by
  unfold Dividendo.Exento
  rintro ⟨-, -, -, -, -, -, -, -, hliq, -, -, -⟩
  rw [h] at hliq
  exact Bool.noConfusion hliq

/-- [TRLIRNR 14.2] La matriz residente en un territorio del art. 14.2 no tiene la exención. -/
theorem el_paraiso_fiscal_excluye_la_exencion (c : Criterios) (cal : Calendario) (d : Dividendo)
    (h : d.paraisoFiscal = true) : ¬ d.Exento cal c := by
  unfold Dividendo.Exento
  rintro ⟨-, -, -, -, -, -, -, -, -, hpf, -, -⟩
  rw [h] at hpf
  exact Bool.noConfusion hpf

/-- [TRLIRNR 14.1.h] La cláusula antiabuso de la transposición exige motivos económicos válidos
cuando la mayoría de los votos está fuera de la Unión. -/
theorem la_mayoria_de_votos_fuera_de_la_union_excluye_la_exencion (c : Criterios)
    (cal : Calendario) (d : Dividendo) (hv : d.votosFueraDeLaUnion = true)
    (hm : d.motivosEconomicos = false) : ¬ d.Exento cal c := by
  unfold Dividendo.Exento
  rintro ⟨-, -, -, -, -, -, -, -, -, -, -, hvotos⟩
  rcases hvotos with hvotos | hmotivos
  · rw [hv] at hvotos
    exact Bool.noConfusion hvotos
  · rw [hm] at hmotivos
    exact Bool.noConfusion hmotivos

/-- [DMA 5] Un dividendo exento de 1.000.000 € no soporta retención. -/
theorem dividendo_exento_no_soporta_retencion (c : Criterios) (cal : Calendario)
    (d : Dividendo) (importe : Centimos) (h : d.Exento cal c) :
    retencionSobreDividendo cal d importe c = 0 := by
  simp [retencionSobreDividendo, h]

/-- [TRLIRNR 25.1.f).1.º] El mismo dividendo sin exención soporta el 19 por ciento: 190.000 € sobre
1.000.000 €. -/
example : retencionSobreDividendo Calendario.naturales
    (dividendoCon ⟨[500], 0, 0⟩) (euros 1000000) = 0 := by
  decide

example : retencionSobreDividendo Calendario.naturales
    (dividendoCon ⟨[100], 0, 0⟩) (euros 1000000) = euros 190000 := by
  decide

/-- [TRLIRNR 14.1.h] La lectura de la cadena decide si el 50 por ciento de una sociedad que posee el
15 por ciento alcanza el 10 por ciento de la Directiva: el producto da 750 y el mínimo, 1500. -/
theorem la_cadena_depende_del_criterio :
    (⟨[5000, 1500], 0, 0⟩ : Participacion).computada = 750 ∧
      (⟨[5000, 1500], 0, 0⟩ : Participacion).computada
        { participacionIndirectaMultiplicada := false } = 1500 := by
  decide

/-! ## Intereses y cánones (Directiva 2003/49/CE y su transposición) -/

/-- [DIC 3.b] Participación mínima entre sociedades asociadas: el 25 por ciento. -/
def umbralInteresesYCanones : PuntosBasicos := 2500

/-- Pago de intereses o de cánones entre sociedades asociadas. -/
structure PagoAsociado where
  /-- Sociedad que satisface el rendimiento. -/
  pagador : Sociedad
  /-- Sociedad que lo percibe. -/
  perceptor : Sociedad
  /-- Es canon o regalía; si es `false`, el pago es interés. -/
  esCanon : Bool
  /-- Participación entre pagador y perceptor. -/
  participacion : Participacion
  /-- Día en que se satisface el pago. -/
  pago : Dia
  /-- Se obtiene sin mediación de establecimiento permanente. -/
  sinEstablecimientoPermanente : Bool
  /-- El perceptor recibe en su propio beneficio y no como mera intermediaria o agente autorizado. -/
  beneficiarioEfectivo : Bool
  /-- Las cantidades son deducibles para el establecimiento permanente que las satisface. -/
  deducible : Bool
  /-- La sociedad que satisface el rendimiento es un establecimiento permanente situado en España. -/
  pagadorEsEstablecimientoPermanente : Bool
  /-- Ambas sociedades no se consideran residentes de un tercer Estado por un convenio. -/
  noResidentesDeTercero : Bool
  /-- Mayoría de los derechos de voto del perceptor en manos de personas que no residen en la
  Unión. -/
  votosFueraDeLaUnion : Bool
  /-- La constitución y operativa del perceptor responde a motivos económicos válidos. -/
  motivosEconomicos : Bool
  deriving Repr

/-- [TRLIRNR 14.1.c] Interés exento: se obtiene sin establecimiento permanente por un residente en
otro Estado miembro de la Unión o del Espacio Económico Europeo. No se exige vinculación. -/
def PagoAsociado.ExentoInteres (p : PagoAsociado) : Prop :=
  p.esCanon = false ∧
  p.sinEstablecimientoPermanente = true ∧
  p.perceptor.ambito.enLaUnionOEnElEspacioEconomico = true

instance (p : PagoAsociado) : Decidable p.ExentoInteres :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [DIC 1.1] [DIC 1.4] [DIC 3.b] [TRLIRNR 14.1.m] Canon exento: las dos sociedades asociadas del
anexo, sujetas y no exentas, residentes en la Unión y no en un tercero por convenio, participación
**directa** del 25 por ciento mantenida un año, cantidad deducible —en su caso, cuando satisface el
pago un establecimiento permanente—, perceptor beneficiario efectivo y sin que la mayoría de sus
votos esté fuera de la Unión salvo motivos económicos válidos. -/
def PagoAsociado.ExentoCanon (cal : Calendario) (p : PagoAsociado) : Prop :=
  p.esCanon = true ∧
  p.sinEstablecimientoPermanente = true ∧
  p.pagador.formaEnAnexo = true ∧
  p.perceptor.formaEnAnexo = true ∧
  p.pagador.sujetaYNoExenta = true ∧
  p.perceptor.sujetaYNoExenta = true ∧
  p.pagador.ambito.enLaUnion = true ∧
  p.perceptor.ambito.enLaUnion = true ∧
  p.noResidentesDeTercero = true ∧
  p.participacion.directa ≥ umbralInteresesYCanones ∧
  p.participacion.mantenida cal p.pago ∧
  (p.pagadorEsEstablecimientoPermanente = false ∨ p.deducible = true) ∧
  p.beneficiarioEfectivo = true ∧
  (p.votosFueraDeLaUnion = false ∨ p.motivosEconomicos = true)

instance (cal : Calendario) (p : PagoAsociado) : Decidable (p.ExentoCanon cal) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [TRLIRNR 14.1.c] [TRLIRNR 14.1.m] Un pago está exento si es interés exento o canon exento. -/
def PagoAsociado.Exento (cal : Calendario) (p : PagoAsociado) : Prop :=
  p.ExentoInteres ∨ p.ExentoCanon cal

instance (cal : Calendario) (p : PagoAsociado) : Decidable (p.Exento cal) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- Un canon que cumple los hechos del modelo, con la participación que se le dé. -/
def canonCon (p : Participacion) : PagoAsociado where
  pagador := sociedadEspanola
  perceptor := sociedadMatrizEuropea
  esCanon := true
  participacion := p
  pago := 400
  sinEstablecimientoPermanente := true
  beneficiarioEfectivo := true
  deducible := true
  pagadorEsEstablecimientoPermanente := false
  noResidentesDeTercero := true
  votosFueraDeLaUnion := false
  motivosEconomicos := false

/-- El mismo pago del 1 por ciento leído como interés: solo cambia la naturaleza del rendimiento. -/
def interesCon (p : Participacion) : PagoAsociado :=
  { canonCon p with esCanon := false }

/-- [DIC 3.b] Con el 25 por ciento de participación el canon está exento. -/
example : (canonCon ⟨[2500], 0, 0⟩).Exento Calendario.naturales := by decide

/-- Con el 24,99 por ciento no lo está. -/
example : ¬ (canonCon ⟨[2499], 0, 0⟩).Exento Calendario.naturales := by decide

/-- [DIC 1.4] Un canon con todos los requisitos menos el beneficiario efectivo no está exento. -/
example : ¬ ({ canonCon ⟨[2500], 0, 0⟩ with beneficiarioEfectivo := false }).Exento
    Calendario.naturales := by decide

/-- [TRLIRNR 14.1.m.5.º] La deducibilidad se exige «en su caso», es decir, para el establecimiento
permanente que satisface el rendimiento: un canon pagado por una sociedad residente en España sigue
exento aunque el dato figure en falso, porque no se predica de ella. -/
example : ({ canonCon ⟨[2500], 0, 0⟩ with deducible := false }).Exento
    Calendario.naturales := by decide

/-- [TRLIRNR 14.1.m.5.º] Cuando el canon lo satisface un establecimiento permanente, la deducibilidad
sí es requisito: sin ella no hay exención. -/
example :
    ¬ ({ canonCon ⟨[2500], 0, 0⟩ with
        pagadorEsEstablecimientoPermanente := true, deducible := false }).Exento
        Calendario.naturales := by decide

/-- [TRLIRNR 14.1.m.4º] La participación del 25 por ciento entre sociedades asociadas ha de ser
directa: una cadena de dos tramos del 50 por ciento da 2.500 puntos básicos en el producto —bastan
para el dividendo— y ninguna participación directa para el canon. -/
theorem el_canon_exige_la_participacion_directa :
    (⟨[5000, 5000], 0, 0⟩ : Participacion).computada = 2500 ∧
      (⟨[5000, 5000], 0, 0⟩ : Participacion).directa = 0 ∧
      ¬ (canonCon ⟨[5000, 5000], 0, 0⟩).Exento Calendario.naturales := by
  decide

/-- [DIC 3.b] Por debajo del 25 por ciento no hay exención del canon: la hipótesis del umbral es la
que sostiene el teorema. -/
theorem canon_por_debajo_del_umbral_no_exento (cal : Calendario)
    (p : PagoAsociado) (h : p.participacion.directa < umbralInteresesYCanones) :
    ¬ p.ExentoCanon cal := by
  unfold PagoAsociado.ExentoCanon
  rintro ⟨-, -, -, -, -, -, -, -, -, hpart, -, -, -, -⟩
  exact absurd hpart (Nat.not_le.mpr h)

/-- [DIC 1.4] El canon percibido como mera intermediaria no está exento. -/
theorem canon_sin_beneficiario_efectivo_no_exento (cal : Calendario)
    (p : PagoAsociado) (h : p.beneficiarioEfectivo = false) : ¬ p.ExentoCanon cal := by
  unfold PagoAsociado.ExentoCanon
  rintro ⟨-, -, -, -, -, -, -, -, -, -, -, -, hbe, -⟩
  rw [h] at hbe
  exact Bool.noConfusion hbe

/-- [TRLIRNR 14.1.c] [TRLIRNR 14.1.m] El interés de un residente de la Unión está exento sin
vinculación del 25 por ciento, mientras que el canon del mismo perceptor y por debajo de ese umbral
no lo está: la asimetría es la de la transposición. -/
theorem el_interes_no_exige_la_vinculacion_que_el_canon_exige (cal : Calendario)
    (p : PagoAsociado) (hinteres : p.esCanon = false)
    (h : p.participacion.directa < umbralInteresesYCanones)
    (hpe : p.sinEstablecimientoPermanente = true)
    (hambito : p.perceptor.ambito.enLaUnionOEnElEspacioEconomico = true) :
    p.ExentoInteres ∧ ¬ p.ExentoCanon cal := by
  refine ⟨⟨hinteres, hpe, hambito⟩, ?_⟩
  unfold PagoAsociado.ExentoCanon
  rintro ⟨-, -, -, -, -, -, -, -, -, hpart, -, -, -, -⟩
  exact absurd hpart (Nat.not_le.mpr h)

/-- Un interés del 1 por ciento de participación está exento en España; un canon con la misma
participación no lo está. -/
example :
    (interesCon ⟨[100], 0, 0⟩).Exento Calendario.naturales ∧
      ¬ (canonCon ⟨[100], 0, 0⟩).Exento Calendario.naturales := by
  decide

/-! ## DAC6 (Directiva (UE) 2018/822 y su transposición) -/

/-- Categorías del anexo IV de la Directiva 2011/16/UE. -/
inductive CategoriaSenia where
  /-- Categoría A: señas distintivas generales. -/
  | a
  /-- Categoría B: señas específicas de determinados mecanismos. -/
  | b
  /-- Categoría C: señas específicas de operaciones transfronterizas. -/
  | c
  /-- Categoría D: señas de intercambio automático de información y titularidad real. -/
  | d
  /-- Categoría E: señas de precios de transferencia. -/
  | e
  deriving Repr, DecidableEq

/-- Señas distintivas del anexo IV, por la letra y el número que las identifica. -/
inductive Senia where
  /-- A.1: cláusula de confidencialidad sobre el mecanismo. -/
  | confidencialidad
  /-- A.2: honorarios vinculados al ahorro fiscal del mecanismo. -/
  | honorariosPorAhorroFiscal
  /-- A.3: mecanismo normalizado o comercializable. -/
  | mecanismoNormalizado
  /-- B.1: adquisición de una entidad con pérdidas. -/
  | perdidasFiscales
  /-- B.2: conversión de rentas en capital o en rentas de otra clase. -/
  | conversionDeRentas
  /-- B.3: rentas circulares. -/
  | rentasCirculares
  /-- C.1.a: el perceptor no es residente a efectos fiscales en ninguna jurisdicción y el pago no se
  incluye en su base. -/
  | destinatarioSinResidenciaFiscal
  /-- C.1.b.i: el perceptor no aplica impuesto sobre sociedades o lo aplica a tipo cero o casi
  cero. -/
  | tipoCeroOCasiCero
  /-- C.1.c: el pago está exento en la jurisdicción del perceptor. -/
  | exencionEnElDestinatario
  /-- C.1.d: el pago se beneficia de un régimen fiscal preferente. -/
  | regimenFiscalPreferente
  /-- C.4: transferencia de activos con diferencia significativa de valoración. -/
  | diferenciaDeValoracion
  /-- D.1: el mecanismo puede menoscabar la obligación de comunicar cuentas financieras. -/
  | elusionDelEstandarComun
  /-- D.2: cadena de titularidad formal o real no transparente. -/
  | titularidadOpaca
  /-- E.1 y E.2: mecanismo de precios de transferencia no ajustado al principio de plena
  competencia. -/
  | preciosDeTransferencia
  /-- E.3: reubicación de funciones, riesgos o activos con disminución del resultado. -/
  | reubicacionDeFunciones
  deriving Repr, DecidableEq

/-- Categoría del anexo IV a la que pertenece cada seña. -/
def Senia.categoria : Senia → CategoriaSenia
  | .confidencialidad | .honorariosPorAhorroFiscal | .mecanismoNormalizado => .a
  | .perdidasFiscales | .conversionDeRentas | .rentasCirculares => .b
  | .destinatarioSinResidenciaFiscal | .tipoCeroOCasiCero | .exencionEnElDestinatario
  | .regimenFiscalPreferente | .diferenciaDeValoracion => .c
  | .elusionDelEstandarComun | .titularidadOpaca => .d
  | .preciosDeTransferencia | .reubicacionDeFunciones => .e

/-- [RGAT 47.2] El criterio del beneficio principal se exige en las señas generales de la categoría A,
en las específicas de la categoría B y en las de la categoría C, apartado 1, letra b), inciso i), y
letras c) y d); las categorías D y E no lo exigen. -/
def Senia.exigeBeneficioPrincipal : Senia → Bool
  | .confidencialidad | .honorariosPorAhorroFiscal | .mecanismoNormalizado => true
  | .perdidasFiscales | .conversionDeRentas | .rentasCirculares => true
  | .tipoCeroOCasiCero | .exencionEnElDestinatario | .regimenFiscalPreferente => true
  | .destinatarioSinResidenciaFiscal | .diferenciaDeValoracion => false
  | .elusionDelEstandarComun | .titularidadOpaca => false
  | .preciosDeTransferencia | .reubicacionDeFunciones => false

/-- [DAC6 3.18] [RGAT 45.2.b.2º] [LGT DA23.1] Un mecanismo transfronterizo con sus señas. -/
structure Mecanismo where
  /-- Intervienen o participan personas de más de un Estado. -/
  transfronterizo : Bool
  /-- Señas distintivas concurrentes. -/
  senias : List Senia
  /-- El principal efecto o uno de los principales que cabe esperar es el ahorro fiscal. -/
  beneficioFiscalPrincipal : Bool
  /-- El mecanismo se basa en un régimen comunicado y autorizado por decisión de la Comisión
  Europea. -/
  regimenAutorizadoPorLaComision : Bool
  deriving Repr

/-- Un mecanismo transfronterizo con las señas y el beneficio fiscal que se le den. -/
def mecanismoCon (senias : List Senia) (beneficioFiscalPrincipal : Bool) : Mecanismo where
  transfronterizo := true
  senias := senias
  beneficioFiscalPrincipal := beneficioFiscalPrincipal
  regimenAutorizadoPorLaComision := false

/-- [RGAT 47.2] La seña concurre cuando figura en el mecanismo y, si el anexo IV la somete al
criterio del beneficio principal, este se satisface. -/
def Mecanismo.Concurre (m : Mecanismo) (s : Senia) : Prop :=
  s ∈ m.senias ∧ (s.exigeBeneficioPrincipal = false ∨ m.beneficioFiscalPrincipal = true)

instance (m : Mecanismo) (s : Senia) : Decidable (m.Concurre s) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT DA23.1] Mecanismo declarable: transfronterizo, con al menos una seña concurrente y no
amparado por una decisión de la Comisión Europea. -/
def Mecanismo.Declarable (m : Mecanismo) : Prop :=
  m.transfronterizo = true ∧
  m.regimenAutorizadoPorLaComision = false ∧
  ∃ s ∈ m.senias, m.Concurre s

instance (m : Mecanismo) : Decidable m.Declarable :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 47.2] El criterio del beneficio principal se satisface cuando el ahorro fiscal es el efecto
principal o uno de los principales; el ahorro incluye el diferimiento, la evitación del hecho
imponible y los créditos fiscales futuros.

Interpretación: el modelo recibe ya evaluado el juicio sobre todos los factores y circunstancias
—`beneficioFiscalPrincipal`—, porque el reglamento no lo cuantifica.
Caso: un mecanismo que difiere el devengo sin minorar la cuota tiene ahorro fiscal y cumple el
criterio; uno que solo simplifica la gestión, no.
Fuente: [RGAT 47.2], párrafos 1 y 2. -/
def Mecanismo.CumpleBeneficioPrincipal (m : Mecanismo) : Prop :=
  m.beneficioFiscalPrincipal = true

instance (m : Mecanismo) : Decidable m.CumpleBeneficioPrincipal :=
  inferInstanceAs (Decidable (_ = _))

/-- [RGAT 47.4.b.2º] Se aplica un tipo cero o casi cero cuando el tipo nominal es inferior al 1 por
ciento. -/
def umbralTipoCasiCero : PuntosBasicos := 100

/-- [RGAT 47.4.b.2º] Tipo cero o casi cero en la jurisdicción del perceptor. -/
def aplicaTipoCeroOCasiCero (tipoNominal : PuntosBasicos) : Prop :=
  tipoNominal < umbralTipoCasiCero

instance (tipoNominal : PuntosBasicos) : Decidable (aplicaTipoCeroOCasiCero tipoNominal) :=
  inferInstanceAs (Decidable (_ < _))

/-- [RGAT 47.4.d.2º] Diferencia significativa de valoración entre jurisdicciones: la que supera el 25
por ciento, medida sobre el mayor de los dos valores fiscales o sobre el menor según el criterio. -/
def diferenciaSignificativa (a b : Centimos) (c : Criterios := {}) : Prop :=
  if c.diferenciaSignificativaSobreElMayor then
    100 * (max a b - min a b) > 25 * max a b
  else
    100 * (max a b - min a b) > 25 * min a b

instance (a b : Centimos) (c : Criterios) : Decidable (diferenciaSignificativa a b c) := by
  unfold diferenciaSignificativa
  split <;> infer_instance

/-- Un mecanismo con una seña de la categoría A no es declarable si no se cumple el criterio del
beneficio principal ([RGAT 47.2]). -/
example : ¬ (mecanismoCon [.confidencialidad] false).Declarable := by decide

/-- Con el criterio cumplido, la misma seña es declarable. -/
example : (mecanismoCon [.confidencialidad] true).Declarable := by decide

/-- [RGAT 47.2] Las señas de las categorías D y E no exigen el criterio del beneficio principal. -/
example : (mecanismoCon [.titularidadOpaca] false).Declarable := by decide
example : (mecanismoCon [.preciosDeTransferencia] false).Declarable := by decide

/-- [DAC6 3.18] Un mecanismo que no es transfronterizo no se declara. -/
example : ¬ ({ mecanismoCon [.titularidadOpaca] false with transfronterizo := false }).Declarable := by
  decide

/-- [LGT DA23.1] Un mecanismo amparado por una decisión de la Comisión Europea no es declarable. -/
example : ¬ ({ mecanismoCon [.titularidadOpaca] false with
    regimenAutorizadoPorLaComision := true }).Declarable := by decide

/-- [RGAT 47.2] El criterio del beneficio principal forma parte de la seña: sin él, una seña general
no concurre. -/
theorem sin_beneficio_principal_no_concurre_una_senia_general (m : Mecanismo)
    (h : m.beneficioFiscalPrincipal = false) (s : Senia)
    (hmb : s.exigeBeneficioPrincipal = true) : ¬ m.Concurre s := by
  rintro ⟨-, hc⟩
  rcases hc with hf | ht
  · rw [hmb] at hf
    exact Bool.noConfusion hf
  · rw [h] at ht
    exact Bool.noConfusion ht

/-- [RGAT 47.2] Las tres señas de la categoría A exigen el criterio del beneficio principal. -/
theorem las_senias_generales_exigen_el_beneficio_principal :
    [Senia.confidencialidad, .honorariosPorAhorroFiscal, .mecanismoNormalizado].all
      (fun s => s.exigeBeneficioPrincipal) = true := by
  decide

/-- [RGAT 47.4.b.2º] El 0,5 por ciento es un tipo casi cero y el 1 por ciento no lo es. -/
theorem tipo_casi_cero_tiene_umbral_en_el_uno_por_ciento :
    aplicaTipoCeroOCasiCero 50 ∧ ¬ aplicaTipoCeroOCasiCero 100 ∧
      ¬ aplicaTipoCeroOCasiCero 2500 := by
  decide

/-- [RGAT 47.4.d.2º] Valores fiscales de 100 y 130: la diferencia de 30 supera el 25 por ciento del
menor y no el del mayor, así que la seña depende del criterio. -/
theorem la_diferencia_significativa_depende_del_criterio :
    ¬ diferenciaSignificativa 100 130 ∧
      diferenciaSignificativa 100 130 { diferenciaSignificativaSobreElMayor := false } := by
  decide

/-- [RGAT 47.4.d.2º] Con valores fiscales de 100 y 135 la diferencia de 35 supera el 25 por ciento de
los dos: la seña concurre con cualquier lectura. -/
theorem la_diferencia_significativa_no_depende_del_criterio_cuando_es_grande :
    diferenciaSignificativa 100 135 ∧
      diferenciaSignificativa 100 135 { diferenciaSignificativaSobreElMayor := false } := by
  decide

/-- [RGAT 47.2] La seña que el anexo IV somete al criterio del beneficio principal solo concurre si el
criterio se cumple: es la hipótesis que usa el nombre. -/
theorem el_criterio_del_beneficio_principal_es_parte_de_la_senia (m : Mecanismo) (s : Senia)
    (hmb : s.exigeBeneficioPrincipal = true) (hc : m.Concurre s) :
    m.CumpleBeneficioPrincipal := by
  unfold Mecanismo.Concurre at hc
  rcases hc with ⟨-, hf | ht⟩
  · rw [hmb] at hf
    exact Bool.noConfusion hf
  · exact ht

/-- [DAC6 8 bis ter.1] [RGAT 46.4] Declaración de un mecanismo: día de nacimiento de la obligación y
día de presentación. -/
structure DeclaracionDac6 where
  /-- Mecanismo declarado. -/
  mecanismo : Mecanismo
  /-- Día en que nace la obligación de informar. -/
  nacimiento : Dia
  /-- Día de presentación. -/
  presentacion : Dia
  deriving Repr

/-- [DAC6 8 bis ter.1] [RGAT 46.4] Plazo de la declaración: treinta días naturales. -/
def plazoDac6 : Nat := 30

/-- [RGAT 46.4] La declaración está en plazo si se presenta dentro de los treinta días naturales
siguientes al nacimiento de la obligación. -/
def DeclaracionDac6.EnPlazo (d : DeclaracionDac6) : Prop :=
  DentroDeDias d.nacimiento d.presentacion plazoDac6

instance (d : DeclaracionDac6) : Decidable d.EnPlazo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 46.4] Treinta días después del nacimiento la declaración está en plazo; treinta y uno, no. -/
example : (⟨mecanismoCon [.titularidadOpaca] false, 100, 130⟩ : DeclaracionDac6).EnPlazo := by
  decide

example : ¬ (⟨mecanismoCon [.titularidadOpaca] false, 100, 131⟩ : DeclaracionDac6).EnPlazo := by
  decide

/-- [RGAT 46.4] El plazo corre desde el nacimiento de la obligación: una declaración presentada antes
de que la obligación nazca no está en plazo, aunque le sobren días. -/
theorem no_hay_declaracion_antes_del_nacimiento (d : DeclaracionDac6)
    (h : d.presentacion < d.nacimiento) : ¬ d.EnPlazo := by
  unfold DeclaracionDac6.EnPlazo DentroDeDias
  rintro ⟨hinicio, -⟩
  exact Nat.not_le_of_lt h hinicio

/-- [DAC6 8 bis ter.2] [RGAT 48.3] Actualización de los mecanismos comercializables: se presenta en el
mes natural siguiente al cierre del trimestre en que se pusieron a disposición. El cuarto trimestre
vence en el mes 13, que es enero del año siguiente. -/
def actualizacionEnPlazo (trimestre mes : Nat) : Prop :=
  1 ≤ trimestre ∧ trimestre ≤ 4 ∧ mes = 3 * trimestre + 1

instance (trimestre mes : Nat) : Decidable (actualizacionEnPlazo trimestre mes) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 48.3] El primer trimestre se actualiza en abril y el cuarto, en enero del año siguiente. -/
theorem la_actualizacion_trimestral_vence_en_el_mes_siguiente :
    actualizacionEnPlazo 1 4 ∧ actualizacionEnPlazo 4 13 ∧ ¬ actualizacionEnPlazo 2 6 := by
  decide

/-- [LGT DA23.2] [DAC6 8 bis ter.5] Intermediario que asesora sobre un mecanismo. -/
structure Intermediario where
  /-- Su asesoramiento tuvo por único objeto evaluar la adecuación del mecanismo a la normativa
  aplicable. -/
  soloEvaluaLaAdecuacion : Bool
  /-- Procuró o facilitó la implantación del mecanismo. -/
  procuraLaImplantacion : Bool
  /-- El obligado tributario interesado le autorizó a comunicar la información. -/
  autorizacionDelCliente : Bool
  /-- Clientes a los que ha de comunicar la exención. -/
  clientes : Nat
  deriving Repr

/-- [LGT DA23.2] [DAC6 8 bis ter.5] Está dispensado por deber de secreto profesional el intermediario
que asesoró con el único objeto de evaluar la adecuación del mecanismo y sin procurar ni facilitar su
implantación; la autorización comunicada de forma fehaciente por el obligado tributario interesado le
libera del secreto. -/
def Intermediario.Eximido (i : Intermediario) : Prop :=
  i.soloEvaluaLaAdecuacion = true ∧
  i.procuraLaImplantacion = false ∧
  i.autorizacionDelCliente = false

instance (i : Intermediario) : Decidable i.Eximido :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT DA24.1] El intermediario eximido debe comunicar fehacientemente la exención a quienes sean sus
clientes, que quedan como obligados a informar.

Interpretación: el deber tiene por destinatario a los clientes, de modo que exige que exista alguno.
Caso: un intermediario eximido con tres clientes ha de comunicarles la exención; con ninguno, no hay
a quién comunicarla.
Fuente: [LGT DA24.1] («deberán comunicar fehacientemente dicha exención a quienes sean sus
clientes»). -/
def Intermediario.DebeComunicarLaExencion (i : Intermediario) : Prop :=
  i.Eximido ∧ 0 < i.clientes

instance (i : Intermediario) : Decidable i.DebeComunicarLaExencion :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [LGT DA23.2] El intermediario que solo evalúa la adecuación está eximido; el que procura la
implantación, no. -/
example : (⟨true, false, false, 3⟩ : Intermediario).Eximido := by decide
example : ¬ (⟨true, true, false, 3⟩ : Intermediario).Eximido := by decide

/-- [LGT DA23.2] La autorización del cliente levanta el secreto profesional. -/
example : ¬ (⟨true, false, true, 3⟩ : Intermediario).Eximido := by decide

/-- [LGT DA24.1] El eximido con clientes ha de comunicarles la exención; sin clientes, no. -/
example : (⟨true, false, false, 3⟩ : Intermediario).DebeComunicarLaExencion := by decide
example : ¬ (⟨true, false, false, 0⟩ : Intermediario).DebeComunicarLaExencion := by decide

/-- [LGT DA23.2] Quien procura la implantación no está dispensado por secreto profesional. -/
theorem el_intermediario_que_implanta_no_esta_eximido (i : Intermediario)
    (h : i.procuraLaImplantacion = true) : ¬ i.Eximido := by
  intro hi
  have h2 : i.procuraLaImplantacion = false := hi.2.1
  rw [h] at h2
  exact Bool.noConfusion h2

/-- [LGT DA23.2] La autorización comunicada por el obligado tributario interesado le libera del
secreto: deja de estar eximido. -/
theorem la_autorizacion_levanta_el_secreto (i : Intermediario)
    (h : i.autorizacionDelCliente = true) : ¬ i.Eximido := by
  intro hi
  have h2 : i.autorizacionDelCliente = false := hi.2.2
  rw [h] at h2
  exact Bool.noConfusion h2

/-- [LGT DA24.1] El deber de comunicar la exención alcanza al intermediario eximido que tiene clientes
a los que comunicarla. -/
theorem el_eximido_con_clientes_debe_comunicar_la_exencion (i : Intermediario) (h : i.Eximido)
    (hc : 0 < i.clientes) : i.DebeComunicarLaExencion :=
  ⟨h, hc⟩

/-- [LGT DA24.1] Sin clientes no hay deber de comunicar la exención. -/
theorem sin_clientes_no_hay_deber_de_comunicar (i : Intermediario) (h : i.clientes = 0) :
    ¬ i.DebeComunicarLaExencion := by
  rintro ⟨-, hc⟩
  rw [h] at hc
  exact Nat.lt_irrefl 0 hc

/-! ## DAC7 (Directiva (UE) 2021/514 y su transposición) -/

/-- [DAC7 anexo V] Umbral de actividades pertinentes: 30 operaciones. -/
def umbralOperacionesDac7 : Nat := 30

/-- [DAC7 anexo V] Umbral de contraprestación: 2.000 €. -/
def umbralContraprestacionDac7 : Centimos := euros 2000

/-- Vendedor que opera en la plataforma durante el período de referencia. -/
structure Vendedor where
  /-- Actividades pertinentes facilitadas por la plataforma. -/
  operaciones : Nat
  /-- Contraprestación total bruta abonada o acreditada. -/
  contraprestacion : Centimos
  /-- Es una entidad pública o una sociedad cotizada, excluida de la comunicación. -/
  entidadExcluida : Bool
  /-- La actividad pertinente es el arrendamiento o cesión temporal de uso de bienes inmuebles. -/
  inmuebles : Bool
  deriving Repr

/-- [DAC7 anexo V] [RGAT 54 ter.1] Vendedor sujeto a comunicación de información: no es entidad
excluida y, fuera del arrendamiento de inmuebles —que se comunica sin umbral—, alcanza los umbrales
de actividades pertinentes o de contraprestación. -/
def Vendedor.SujetoAComunicacion (v : Vendedor) (c : Criterios := {}) : Prop :=
  v.entidadExcluida = false ∧
    (v.inmuebles = true ∨
      (if c.exclusionDac7Conjunta then
        v.operaciones ≥ umbralOperacionesDac7 ∨ v.contraprestacion > umbralContraprestacionDac7
       else
        v.operaciones > umbralOperacionesDac7 ∨ v.contraprestacion > umbralContraprestacionDac7))

instance (v : Vendedor) (c : Criterios) : Decidable (v.SujetoAComunicacion c) := by
  unfold Vendedor.SujetoAComunicacion
  split <;> infer_instance

/-- [DAC7 anexo V] Un vendedor por debajo de los dos umbrales no se comunica. -/
example : ¬ (⟨29, euros 1999, false, false⟩ : Vendedor).SujetoAComunicacion := by decide

/-- [DAC7 anexo V] Superar solo la contraprestación basta para comunicar. -/
example : (⟨1, euros 2001, false, false⟩ : Vendedor).SujetoAComunicacion := by decide

/-- [DAC7 anexo V] El arrendamiento de inmuebles se comunica sin umbral. -/
example : (⟨0, 0, false, true⟩ : Vendedor).SujetoAComunicacion := by decide

/-- [DAC7 anexo V] Una sociedad cotizada queda excluida aunque supere los umbrales. -/
example : ¬ (⟨100, euros 100000, true, false⟩ : Vendedor).SujetoAComunicacion := by decide

/-- [DAC7 anexo V] Con la lectura conjunta, 30 operaciones y 2.000 € se comunican; con la disyuntiva,
quedan fuera. Solo difieren cuando hay exactamente 30 operaciones y la contraprestación no supera
los 2.000 €. -/
theorem el_umbral_de_dac7_depende_de_la_lectura_conjunta :
    (⟨30, euros 2000, false, false⟩ : Vendedor).SujetoAComunicacion ∧
      ¬ (⟨30, euros 2000, false, false⟩ : Vendedor).SujetoAComunicacion
        { exclusionDac7Conjunta := false } := by
  decide

/-- [DAC7 anexo V] Treinta operaciones sin importe alguno ya se comunican. -/
theorem treinta_operaciones_sin_contraprestacion_bastan :
    (⟨30, 0, false, false⟩ : Vendedor).SujetoAComunicacion := by
  decide

/-- [RGAT 54 ter.3] Operador de plataforma. -/
structure Operador where
  /-- Es un operador de plataforma excluido. -/
  excluido : Bool := false
  /-- Es un operador de plataforma cualificado externo a la Unión. -/
  cualificadoExterno : Bool := false
  /-- Todas sus actividades pertinentes son cualificadas y objeto de intercambio. -/
  todasSusActividadesCualificadas : Bool := false
  /-- Es residente fiscal en España. -/
  residenteEnEspana : Bool := false
  /-- Es residente fiscal en otro Estado miembro. -/
  residenteEnOtroEstadoMiembro : Bool := false
  /-- Se ha registrado en España. -/
  registradoEnEspana : Bool := false
  /-- Se constituyó con arreglo a la legislación española. -/
  constituidoEnEspana : Bool := false
  /-- Tiene su sede de dirección, incluida la efectiva, en España. -/
  sedeDeDireccionEnEspana : Bool := false
  /-- Tiene un establecimiento permanente en España. -/
  establecimientoPermanenteEnEspana : Bool := false
  /-- Facilita la realización de una actividad pertinente por vendedores residentes en un Estado
  miembro o que conlleva el arrendamiento o cesión temporal de uso de inmuebles situados en un Estado
  miembro. -/
  facilitaActividadEnUnEstadoMiembro : Bool := false
  deriving Repr

/-- [RGAT 54 ter.2] [RGAT 54 ter.3] Operador de plataforma obligado a comunicar información: no es
excluido ni un operador cualificado externo a la Unión cuyas actividades se intercambian. -/
def Operador.Obligado (o : Operador) : Prop :=
  o.excluido = false ∧ ¬ (o.cualificadoExterno = true ∧ o.todasSusActividadesCualificadas = true)

instance (o : Operador) : Decidable o.Obligado :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 54 ter.3.a] Criterio de conexión de la letra a): ser residente fiscal en España o, no
siéndolo en España ni en ningún otro Estado miembro, haberse constituido con arreglo a la legislación
española, tener la sede de dirección —incluida la efectiva— en España o tener un establecimiento
permanente en España sin ser un operador cualificado externo a la Unión. -/
def Operador.CriterioDeConexionEnEspana (o : Operador) : Prop :=
  o.residenteEnEspana = true ∨
    (o.residenteEnEspana = false ∧ o.residenteEnOtroEstadoMiembro = false ∧
      (o.constituidoEnEspana = true ∨ o.sedeDeDireccionEnEspana = true ∨
        (o.establecimientoPermanenteEnEspana = true ∧ o.cualificadoExterno = false)))

instance (o : Operador) : Decidable o.CriterioDeConexionEnEspana :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [RGAT 54 ter.3.b] Criterio de conexión de la letra b): no cumplir ningún criterio de la letra a),
facilitar actividades pertinentes en un Estado miembro, no ser un operador cualificado externo a la
Unión y haberse registrado en España. -/
def Operador.CriterioDeRegistroEnEspana (o : Operador) : Prop :=
  o.residenteEnEspana = false ∧
  o.residenteEnOtroEstadoMiembro = false ∧
  o.constituidoEnEspana = false ∧
  o.sedeDeDireccionEnEspana = false ∧
  o.establecimientoPermanenteEnEspana = false ∧
  o.facilitaActividadEnUnEstadoMiembro = true ∧
  o.cualificadoExterno = false ∧
  o.registradoEnEspana = true

instance (o : Operador) : Decidable o.CriterioDeRegistroEnEspana :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 54 ter.3.a] [RGAT 54 ter.3.b] Presenta en España el operador obligado que cumple un criterio
de conexión de la letra a) o el de la letra b). -/
def Operador.PresentaEnEspana (o : Operador) : Prop :=
  o.Obligado ∧ (o.CriterioDeConexionEnEspana ∨ o.CriterioDeRegistroEnEspana)

instance (o : Operador) : Decidable o.PresentaEnEspana :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 54 ter.2] El operador excluido que acredita que su modelo no tiene vendedores sujetos
presenta una declaración negativa anual. -/
def Operador.DeclaracionNegativa (o : Operador) (vendedores : List Vendedor)
    (c : Criterios := {}) : Prop :=
  o.excluido = true ∧ ¬ ∃ v ∈ vendedores, v.SujetoAComunicacion c

instance (o : Operador) (vendedores : List Vendedor) (c : Criterios) :
    Decidable (o.DeclaracionNegativa vendedores c) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 54 ter.2] [RGAT 54 ter.3] Un operador residente en España presenta; uno excluido, no. -/
example : ({ residenteEnEspana := true } : Operador).PresentaEnEspana := by decide

example : ¬ ({ excluido := true, residenteEnEspana := true } : Operador).PresentaEnEspana := by
  decide

/-- [RGAT 54 ter.3.a] Un operador no residente en ningún Estado miembro constituido conforme a la
legislación española presenta, sin necesidad de registrarse. -/
example : ({ constituidoEnEspana := true } : Operador).PresentaEnEspana := by decide

/-- [RGAT 54 ter.3.a] Otro tanto del que tiene en España su sede de dirección. -/
example : ({ sedeDeDireccionEnEspana := true } : Operador).PresentaEnEspana := by decide

/-- [RGAT 54 ter.3.a] El establecimiento permanente en España es criterio de conexión salvo para el
operador cualificado externo a la Unión. -/
example : ({ establecimientoPermanenteEnEspana := true } : Operador).PresentaEnEspana := by decide

example :
    ¬ ({ establecimientoPermanenteEnEspana := true, cualificadoExterno := true } :
      Operador).PresentaEnEspana := by decide

/-- [RGAT 54 ter.3.b] Un operador no residente en ningún Estado miembro que facilita actividades
pertinentes en un Estado miembro y se registra en España presenta. -/
example :
    ({ facilitaActividadEnUnEstadoMiembro := true, registradoEnEspana := true } :
      Operador).PresentaEnEspana := by decide

/-- [RGAT 54 ter.3.a] [RGAT 54 ter.3.b] Un operador residente en otro Estado miembro no presenta en
España ni por la letra a) ni por la letra b). -/
example : ¬ ({ residenteEnOtroEstadoMiembro := true } : Operador).PresentaEnEspana := by decide

/-- [RGAT 54 ter.2] El operador excluido con un solo vendedor sujeto no presenta declaración
negativa. -/
example : ¬ ({ excluido := true } : Operador).DeclaracionNegativa
    [⟨30, 0, false, false⟩] := by decide

/-- [RGAT 54 ter.2] El operador excluido sin vendedores sujetos presenta la declaración negativa. -/
example : ({ excluido := true } : Operador).DeclaracionNegativa
    [⟨2, 0, false, false⟩] := by decide

/-- [RGAT 54 ter.6] Declaración de DAC7: año del período de referencia, año y mes de presentación. -/
structure DeclaracionDac7 where
  /-- Año natural del período de referencia. -/
  anioDelPeriodo : Nat
  /-- Año natural de presentación. -/
  anioDePresentacion : Nat
  /-- Mes natural de presentación. -/
  mesDePresentacion : Nat
  deriving Repr

/-- [RGAT 54 ter.6] La declaración se presenta durante el mes de enero del año natural siguiente. -/
def DeclaracionDac7.EnPlazo (d : DeclaracionDac7) : Prop :=
  d.anioDePresentacion = d.anioDelPeriodo + 1 ∧ d.mesDePresentacion = 1

instance (d : DeclaracionDac7) : Decidable d.EnPlazo :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [RGAT 54 ter.6] La declaración de 2024 se presenta en enero de 2025; en febrero ya es tarde. -/
theorem la_declaracion_de_dac7_se_presenta_en_enero :
    (⟨2024, 2025, 1⟩ : DeclaracionDac7).EnPlazo ∧
      ¬ (⟨2024, 2025, 2⟩ : DeclaracionDac7).EnPlazo ∧
      ¬ (⟨2024, 2024, 1⟩ : DeclaracionDac7).EnPlazo := by
  decide

/-! ## DAC8 (Directiva (UE) 2023/2226) -/

/-- Criptoactivos a efectos de la obligación de información. -/
inductive Criptoactivo where
  /-- Criptoactivo sujeto a comunicación de información. -/
  | sujeto
  /-- Dinero electrónico y fichas de dinero electrónico. -/
  | dineroElectronico
  /-- Moneda digital de banco central. -/
  | monedaDeBancoCentral
  deriving Repr, DecidableEq

/-- [DAC8 anexo VI] Se comunica el criptoactivo sujeto y el dinero electrónico; la moneda digital de
banco central queda fuera. -/
def Criptoactivo.comunicable : Criptoactivo → Bool
  | .sujeto => true
  | .dineroElectronico => true
  | .monedaDeBancoCentral => false

/-- [DAC8 anexo VI] El criptoactivo es comunicable. -/
def Criptoactivo.Comunicable (a : Criptoactivo) : Prop :=
  a.comunicable = true

instance (a : Criptoactivo) : Decidable a.Comunicable :=
  inferInstanceAs (Decidable (a.comunicable = true))

/-- [DAC8 anexo VI] Operación sujeta a comunicación de información: canje o transferencia. -/
inductive OperacionCripto where
  /-- Canje de un criptoactivo por moneda fiduciaria o por otro criptoactivo. -/
  | canje (activo : Criptoactivo) (importe : Centimos)
  /-- Transferencia de un criptoactivo. -/
  | transferencia (activo : Criptoactivo) (importe : Centimos)
  deriving Repr

/-- [DAC8 anexo VI] La operación está sujeta cuando el criptoactivo es comunicable, sin atender al
importe. -/
def OperacionCripto.sujeta : OperacionCripto → Bool
  | .canje a _ => a.comunicable
  | .transferencia a _ => a.comunicable

/-- [DAC8 anexo VI] La operación está sujeta a comunicación de información. -/
def OperacionCripto.Sujeta (o : OperacionCripto) : Prop :=
  o.sujeta = true

instance (o : OperacionCripto) : Decidable o.Sujeta :=
  inferInstanceAs (Decidable (o.sujeta = true))

/-- [DAC8 anexo VI] Proveedor de servicios de criptoactivos. -/
structure ProveedorCripto where
  /-- Está autorizado conforme al Reglamento (UE) 2023/1114, relativo a los mercados de
  criptoactivos. -/
  autorizadoMiCA : Bool
  /-- Es residente fiscal en España. -/
  residenteEnEspana : Bool
  /-- Se ha registrado en España como criterio de conexión. -/
  registradoEnEspana : Bool
  deriving Repr

/-- [DAC8] Debe comunicar el proveedor autorizado con criterio de conexión español, respecto de toda
operación sujeta. -/
def ProveedorCripto.DebeDeclarar (p : ProveedorCripto) (o : OperacionCripto) : Prop :=
  p.autorizadoMiCA = true ∧
    (p.residenteEnEspana = true ∨ p.registradoEnEspana = true) ∧
    o.Sujeta

instance (p : ProveedorCripto) (o : OperacionCripto) : Decidable (p.DebeDeclarar o) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [DAC8] Primer período de referencia comunicable: 2026, con declaración en 2027. -/
def primerAnioDac8 : Nat := 2026

/-- [DAC8] El importe no interviene en la sujeción: un canje de un céntimo se comunica igual que uno
de un millón de euros. -/
theorem dac8_no_tiene_umbral_de_importe (a : Criptoactivo) (v w : Centimos) :
    OperacionCripto.Sujeta (.canje a v) ↔ OperacionCripto.Sujeta (.canje a w) := by
  cases a <;> rfl

/-- [DAC8 anexo VI] El dinero electrónico se comunica y la moneda digital de banco central no. -/
theorem el_dinero_electronico_se_comunica_y_la_moneda_de_banco_central_no :
    OperacionCripto.Sujeta (.canje .dineroElectronico 1) ∧
      ¬ OperacionCripto.Sujeta (.transferencia .monedaDeBancoCentral (euros 1000000)) := by
  decide

/-- [DAC8] Un canje de un céntimo se comunica y una venta de un céntimo no alcanza el umbral de la
DAC7: el umbral es de la DAC7, no del soporte de la operación. -/
theorem el_umbral_es_de_dac7_y_no_de_dac8 :
    OperacionCripto.Sujeta (.canje .sujeto 1) ∧
      ¬ (⟨1, 1, false, false⟩ : Vendedor).SujetoAComunicacion := by
  decide

/-- [DAC8] Un proveedor no autorizado conforme al Reglamento (UE) 2023/1114 no comunica. -/
example : ¬ (⟨false, true, true⟩ : ProveedorCripto).DebeDeclarar (.canje .sujeto 1) := by decide

/-- [DAC8] Un proveedor autorizado y residente en España comunica el canje de un céntimo. -/
example : (⟨true, true, false⟩ : ProveedorCripto).DebeDeclarar (.canje .sujeto 1) := by decide

/-- [DAC8] La moneda digital de banco central no se comunica aunque el proveedor esté obligado. -/
example : ¬ (⟨true, true, false⟩ : ProveedorCripto).DebeDeclarar
    (.transferencia .monedaDeBancoCentral (euros 1000)) := by decide

/-- [DAC8] Declaración de criptoactivos: año del período de referencia. -/
structure DeclaracionCripto where
  /-- Año natural del período de referencia. -/
  anioDelPeriodo : Nat
  deriving Repr

/-- [DAC8] Es comunicable el período de referencia que empieza en 2026. -/
def DeclaracionCripto.Comunicable (d : DeclaracionCripto) : Prop :=
  d.anioDelPeriodo ≥ primerAnioDac8

instance (d : DeclaracionCripto) : Decidable d.Comunicable :=
  inferInstanceAs (Decidable (_ ≥ _))

/-- [DAC8] El período de 2025 no se comunica y el de 2026 sí. -/
theorem el_primer_periodo_de_dac8_es_2026 :
    ¬ (⟨2025⟩ : DeclaracionCripto).Comunicable ∧ (⟨2026⟩ : DeclaracionCripto).Comunicable := by
  decide

/-! ## Contraste entre las directivas -/

/-- [DMA 3.1.a] [DIC 3.b] Los umbrales de participación no son los mismos: el 10 por ciento del
dividendo y el 25 por ciento del canon. -/
theorem los_umbrales_de_participacion_son_distintos :
    umbralDirectivaMatrizFilial < umbralInteresesYCanones := by
  decide

/-- [DMA 5] [DIC 1.1] [TRLIRNR 14.1.c] [TRLIRNR 14.1.h] [TRLIRNR 14.1.m] Un dividendo del 10 por
ciento está exento y un canon del mismo porcentaje no lo está: la vinculación exigida cambia con el
tipo de renta. -/
theorem el_mismo_porcentaje_no_basta_para_las_dos_rentas :
    (dividendoCon ⟨[1000], 0, 0⟩).Exento Calendario.naturales ∧
      ¬ (canonCon ⟨[1000], 0, 0⟩).Exento Calendario.naturales := by
  decide

/-- [RGAT 47.2] [DAC7 anexo V] La DAC6 no tiene umbral de importe y la DAC7 sí: el mecanismo se
declara por su seña y el vendedor solo por superar los umbrales. -/
theorem declarar_un_mecanismo_y_comunicar_un_vendedor_no_dependen_de_lo_mismo :
    (mecanismoCon [.titularidadOpaca] false).Declarable ∧
      ¬ (⟨10, euros 1500, false, false⟩ : Vendedor).SujetoAComunicacion := by
  decide

/-! ## Propuestas para el núcleo

`Ambito`, `Sociedad`, `Participacion` y `Criterios` viven en este módulo porque solo él los usa. Si
`IRNR` o `IS` formalizan la misma exención, `Ambito` y `Sociedad` son candidatos a `Nucleo/` para que
ambos los importen en vez de duplicarlos; no se han movido porque esta tarea no toca ficheros de
otros títulos.
-/

/-- [DMA 2] La sociedad española del módulo está en la Unión. -/
theorem sociedad_espanola_en_la_union : sociedadEspanola.ambito.enLaUnion = true := by
  decide

end LeyEspanola.OtrosTributos.DirectivasFiscalesUE
