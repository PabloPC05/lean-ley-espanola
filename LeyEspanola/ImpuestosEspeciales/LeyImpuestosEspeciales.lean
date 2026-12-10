import LeyEspanola.ImpuestosEspeciales.Tipos

/-!
# Ley 38/1992, de 28 de diciembre, de Impuestos Especiales (LIE)

Formaliza la **Ley 38/1992, de 28 de diciembre, de Impuestos Especiales** en el texto consolidado
a 30/09/2026 (`fuentes/es/BOE-A-1992-28741.md`, BOE-A-1992-28741). Cada declaración cita el
apartado del que sale como `[LIE 70.1]`.

Se formaliza:
* la naturaleza y las clases de impuesto ([LIE 1.1], [LIE 1.2], [LIE 2]) y el ámbito territorial
  interno con sus dos excepciones y las tres figuras que sí se exigen en Canarias ([LIE 3.1]);
* el hecho imponible ([LIE 5.1]), la no sujeción por pérdidas y destrucción ([LIE 6.1],
  [LIE 6.2], [LIE 6.3]), el devengo ([LIE 7.1]) con los destinos que conservan el régimen
  suspensivo ([LIE 7.1.a]), la vuelta de los productos al establecimiento de salida ([LIE 7.2]),
  el devengo del gas natural ([LIE 7.3]) y la ultimación de ese régimen ([LIE 11]);
* los obligados tributarios ([LIE 8.2], [LIE 8.3]) y la solidaridad ([LIE 8.8]);
* las exenciones comunes ([LIE 9.1]), con la exclusión de la navegación privada de recreo
  ([LIE 4.4]) y el límite de cuarenta y ocho horas, y las devoluciones ([LIE 10.1], [LIE 10.2],
  [LIE 10.3]);
* la repercusión obligatoria y sus excepciones ([LIE 14.1], [LIE 14.2], [LIE 14.3]);
* qué cantidades se presumen tenidas con fines comerciales ([LIE 15.9]);
* el régimen sancionador del [LIE 19]: calificación ([LIE 19.2], [LIE 19.5], [LIE 19.6],
  [LIE 19.7], [LIE 19.8]), porcentajes y mínimos ([LIE 19.3]) e incremento por reincidencia;
* los tipos de los impuestos sobre el alcohol y las bebidas alcohólicas: cerveza ([LIE 26.1],
  [LIE 26.2]), vino ([LIE 27.2], [LIE 30]), productos intermedios ([LIE 34]) y alcohol
  ([LIE 39]), con los tipos de Canarias ([LIE 23.5], [LIE 23.6]) y los regímenes de destilación
  artesanal ([LIE 40.2.a]) y cosechero ([LIE 41]);
* hidrocarburos: tarifa 1.ª con tipo general y tipo especial ([LIE 50.1]), incluidos los epígrafes
  1.13 a 1.15 de biocarburantes y biocombustibles ([LIE 50 bis.1]), remisiones de la tarifa 2.ª
  ([LIE 50.1]), exención del carburante en depósito portátil ([LIE 51.5], [LIE 51.6]) y
  devoluciones parciales del gasóleo de uso profesional ([LIE 52 bis.2], [LIE 52 bis.6]), con la
  nota de vigencia temporal de su tipo, y del gasóleo agrícola ([LIE 52 ter]);
* labores del tabaco ([LIE 60.1]) y líquidos para cigarrillos electrónicos ([LIE 64 septies],
  [LIE 64 octies.1.a]);
* el Impuesto Especial sobre Determinados Medios de Transporte: hecho imponible y no sujeción
  ([LIE 65.1]), exenciones ([LIE 66.1]) y reducciones de la base ([LIE 66.4], [LIE 66.5]),
  epígrafes por emisiones de CO₂ ([LIE 70.1]), tipos por territorio ([LIE 70.2]) y coeficientes
  de importación desde Ceuta y Melilla ([LIE 70.4]), y cuota ([LIE 70 bis.1]);
* el Impuesto Especial sobre el Carbón: exención de la primera venta ([LIE 79.1], [LIE 79.2]),
  exenciones por uso ([LIE 79.3]), presunción de puesta a consumo ([LIE 77.3]) y tipos
  ([LIE 84.1]);
* el Impuesto Especial sobre la Electricidad: no sujeción ([LIE 93]), exenciones ([LIE 94]),
  base imponible ([LIE 97]), base liquidable ([LIE 98.1], [LIE 98.2], [LIE 98.3]), tipo
  ([LIE 99.1]), cuotas mínimas ([LIE 99.2], [LIE 99.3], [LIE 99.4]), inscripción registral
  ([LIE 102.2]) y sanciones propias ([LIE 103]).

Simplificaciones:
* Los importes se llevan en céntimos de euro (`Centimos`, `Nat`) y los porcentajes en puntos
  básicos (`PuntosBasicos`, 100 % = 10000), truncando al céntimo inferior en las operaciones
  porcentuales (`aplicarPuntosBasicos`). El tipo del Impuesto sobre la Electricidad del
  [LIE 99.1] tiene ocho decimales de punto porcentual y no cabe en puntos básicos: se lleva en
  diezmillonésimas de punto porcentual (5,11269632 % = 511269632 / 10¹⁰), que es la única
  representación exacta del tipo legal.
  Caso: una base de 1.000 € con el tipo del [LIE 99.1] da 51,12 €; con el tipo redondeado a 511
  puntos básicos (5,11 %) daría 51,10 € y se perdería la parte legal del tipo.
  Fuente: LIE art. 99.1, que fija el tipo con ocho decimales.
* Las magnitudes físicas son enteros en la unidad que usa cada epígrafe: miles de litros,
  toneladas y gigajulios en hidrocarburos; hectolitros y centésimas de hectolitro en alcohol y
  vino; mililitros y gramos en los productos del [LIE 64 septies]; gramos de CO₂ por kilómetro
  en el IEDMT.
  Caso: 500 toneladas de fuelóleo son 500 unidades del epígrafe 1.5 y dan 8.500 € al tipo de 17 €
  por tonelada; los mismos 8.500 € se obtienen con 500 unidades, no con 500.000 litros.
  Fuente: LIE art. 50.1, que fija el combustible en euros por 1.000 litros, por tonelada o por
  gigajulio según el epígrafe.
* El grado alcohólico volumétrico adquirido va en centésimas de grado (1,2 % vol. = 120, según
  la definición del [LIE 20.8]) y el grado Plato en centésimas de grado Plato (11,00 = 1100,
  [LIE 20.9]).
  Caso: una cerveza de 2,8 % vol. y 11 grados Plato va al epígrafe 1.b (2,75 €/hl) y no al 3
  (9,96 €/hl), porque el grado alcohólico se comprueba antes que el Plato.
  Fuente: LIE art. 26.1, epígrafes 1.b y 3, y definiciones del art. 20.8 y 20.9.
* Las cifras que el texto remite al reglamento entran como parámetros y no como constantes: los
  porcentajes de pérdidas y de diferencias en menos ([LIE 6.1], [LIE 15.6]) y el grado de
  discapacidad del [LIE 66.1.d], que la Ley no cuantifica (solo exige certificación en el
  [LIE 66.2]).
  Caso: una pérdida del 4 % con un porcentaje reglamentario del 3 % queda sujeta, y con un
  reglamento que fijara el 5 %, no.
  Fuente: LIE art. 6.1 («no excedan de los porcentajes fijados» por el reglamento) y art. 66.2,
  que solo exige «certificación de la minusvalía o de la invalidez».

Interpretaciones: las tres bifurcaciones que el texto no resuelve están en `Criterios`.

No formalizado:
- [LIE 4] no formalizado: es el glosario del título (ámbito, autoconsumo, aviación privada de
  recreo, depósito fiscal, destinatario registrado…); se cita el apartado concreto en la regla
  que lo usa ([LIE 4.4] en la exención de avituallamiento, [LIE 4.13] en la definición de
  embarcación de recreo) y no se reproduce el glosario entero, que no contiene reglas propias.
- [LIE 8.4] [LIE 8.5] [LIE 8.6] [LIE 8.7] [LIE 8.9] no formalizado: obligaciones de pago y
  garantías de depositarios y expedidores cuya cuantía y forma remite el propio texto al
  reglamento; no fijan una cantidad comprobable.
- [LIE 12] no formalizado: la determinación de bases en estimación directa y la indirecta
  remiten a los supuestos del art. 50 de la Ley General Tributaria, que no está en este texto.
- [LIE 13.2] no formalizado: remite al art. 17.A).2, cuyo supuesto de irregularidad no se
  formaliza aquí; el [LIE 13.1] sí se formaliza.
- [LIE 15] no formalizado salvo el apartado 9: el resto regula la fabricación y la tenencia en
  régimen suspensivo, la intervención permanente y los documentos de circulación; se formaliza
  la presunción de fines comerciales ([LIE 15.9]) y el porcentaje de diferencias en menos
  ([LIE 15.6]) se cita como parámetro porque lo fija el reglamento.
- [LIE 16] [LIE 17] [LIE 18] no formalizado: regulan la circulación intracomunitaria (documento
  administrativo electrónico, código administrativo de referencia) y las normas de gestión; son
  reglas de procedimiento y de documentación, sin umbral ni cuantía que comprobar.
- [LIE 19.1] formalizado parcialmente: las reducciones del art. 188 de la Ley General Tributaria
  se citan pero no se cuantifican, porque la LGT no forma parte de este texto.
- [LIE 22] [LIE 43] [LIE 52] [LIE 62] [LIE 64 nonies] [LIE 80] no formalizado: devoluciones por
  exportación y por envío fuera del ámbito; su cuantía es «la misma que la de las cuotas
  soportadas» ([LIE 10.2], que sí se formaliza) y el resto son requisitos de acreditación.
- [LIE 32] [LIE 47] [LIE 57] [LIE 64 ter] [LIE 78] no formalizado en su literalidad: son
  supuestos de no sujeción por el destino o por la operación de que se trata, sin umbral ni
  cuantía; se formaliza la no sujeción del [LIE 93] porque fija una potencia concreta.
- [LIE 50 bis.2] no formalizado: la habilitación a las Leyes de Presupuestos para fijar los tipos de
  los epígrafes 1.13 a 1.15 según la evolución de los costes de producción no modifica hoy la cifra
  del [LIE 50.1]; los tipos formalizados son los vigentes.
- [LIE 44] [LIE 53] [LIE 63] [LIE 86] [LIE 102.1] [LIE 102.3] [LIE 102.4] no formalizado: normas
  particulares de gestión, registros, modelos, plazos de declaración y representantes; del
  [LIE 102.2] se formaliza la obligación de inscripción por las exenciones 5, 6 y 7 del [LIE 94].
- [LIE 54] [LIE 55] [LIE 64 decies] no formalizado: prohibiciones de uso, infracciones propias de
  hidrocarburos y circulación intracomunitaria de los líquidos; sancionan conductas cuya
  comprobación es fáctica y no aritmética.
- [LIE 71] [LIE 72] no formalizado: liquidación, pago y remisión a la Ley General Tributaria.
- [LIE 103.5] no formalizado: remite a la Ley General Tributaria para las demás infracciones del
  impuesto; los dos tipos propios del [LIE 103] (15 % y 10 %) sí se formalizan.
- [LIE 104] no formalizado: es una habilitación a la Ley de Presupuestos Generales del Estado para
  modificar exenciones, reducción y tipos, sin contenido propio comprobable.
- [LIE DA1] y siguientes no formalizadas: la habilitación a la Ley de Presupuestos para actualizar
  tipos ([LIE 60.3], [LIE 88], [LIE 104]) y las notas de vigencia de la tarifa 1.ª de
  hidrocarburos para el último trimestre de 2026 (Real Decreto-ley 25/2026) dejan los tipos como
  parámetros con su valor legal vigente, igual que el tipo de la devolución del [LIE 52 bis.6]
  (`tipoDeDevolucionVigente`).
-/

open LeyEspanola.ImpuestosEspeciales

namespace LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LIE 70.1] ¿La motocicleta eléctrica de 74 kW o más y con relación potencia/masa de
  0,66 kW/kg o más tributa por el epígrafe 9.º.c (14,75 %) o por el epígrafe 1.º.b (0 %)?
  `false` = epígrafe 9.º (lectura adoptada: el epígrafe 9.º.c clasifica las motocicletas
  «cualesquiera que sean sus emisiones oficiales de CO2», de modo que la clase motocicleta se
  agota en los epígrafes 6.º a 9.º); `true` = epígrafe 1.º.b (lectura literal: la excepción del
  epígrafe 1.º.b solo excluye los vehículos tipo «quad», mientras que la del epígrafe 1.º.a
  excluye además los epígrafes 6.º a 9.º).
  Caso: moto eléctrica de 80 kW, 0,70 kW/kg y 60 g/km, con base imponible de 10.000 €. Con
  `false` la cuota es 1.475 €; con `true`, 0 €.
  Fuente: LIE art. 70.1, epígrafes 1.º.b y 9.º.c (BOE-A-1992-28741, consolidado a 30/09/2026). -/
  motoElectricaPotenteVaAlEpigrafePrimero : Bool := false
  /-- [LIE 26.2] ¿La tolerancia de 0,2 grados reduce el grado Plato que decide el epígrafe?
  `true` = sí (lectura adoptada: la tolerancia se admite «en la determinación del grado Plato»,
  que es precisamente el dato que fija el epígrafe); `false` = no (la tolerancia solo convalida
  la medición y el grado declarado se mantiene).
  Caso: cerveza de 3,0 % vol. y 11,1 grados Plato. Con `true` el grado determinante es 10,9 y
  tributa por el epígrafe 2 (7,48 €/hl); con `false`, 11,1 no es inferior a 11 y tributa por el
  epígrafe 3 (9,96 €/hl).
  Fuente: LIE art. 26.2 y epígrafes 2 y 3 del art. 26.1. -/
  toleranciaGradoPlatoReduceElGrado : Bool := true
  /-- [LIE 99.2] [LIE 99.4] ¿La cuota mínima por MWh se aplica también cuando la base liquidable
  es cero por la reducción del 100 % del [LIE 98.2] y [LIE 98.3]? `true` = sí (lectura
  adoptada: el [LIE 99.4] excluye del mínimo solo las letras a) a d) del [LIE 98.1] y el
  [LIE 100] calcula la cuota íntegra sobre la base liquidable, de modo que la energía de
  embarcaciones atracadas y de ferrocarril queda sujeta al mínimo); `false` = no (una reducción
  del 100 % deja la cuota en cero y el mínimo la vaciaría de contenido).
  Caso: 2 MWh suministrados a un buque atracado, con base imponible de 300 €. Con `true` la cuota
  es 100 céntimos (2 MWh × 0,5 €/MWh, que el [LIE 99.2.a)] impone también a las embarcaciones
  atracadas en puerto); con `false`, 0.
  Fuente: LIE arts. 98.2, 98.3, 99.2 y 99.4. -/
  minimoElectricoPeseALaReduccionDel100 : Bool := true
  deriving Repr, DecidableEq

/-! ## Naturaleza y clases de impuesto (arts. 1 y 2) -/

/-- [LIE 2] Las diez figuras que la Ley grava, con los siete impuestos especiales de fabricación
del [LIE 2] desglosados y las tres figuras del [LIE 1.2] que no son de fabricación. -/
inductive ClaseImpuesto where
  /-- [LIE 2.1.a] Impuesto sobre la Cerveza. -/
  | cerveza
  /-- [LIE 2.1.b] Impuesto sobre el Vino y Bebidas Fermentadas. -/
  | vino
  /-- [LIE 2.1.c] Impuesto sobre Productos Intermedios. -/
  | productosIntermedios
  /-- [LIE 2.1.d] Impuesto sobre el Alcohol y Bebidas Derivadas. -/
  | alcohol
  /-- [LIE 2.2] Impuesto sobre Hidrocarburos. -/
  | hidrocarburos
  /-- [LIE 2.3] Impuesto sobre las Labores del Tabaco. -/
  | tabaco
  /-- [LIE 2.4] Impuesto sobre los Líquidos para Cigarrillos Electrónicos y otros Productos
  relacionados con el Tabaco. -/
  | liquidos
  /-- [LIE 1.2] Impuesto Especial sobre Determinados Medios de Transporte. -/
  | mediosTransporte
  /-- [LIE 1.2] Impuesto Especial sobre el Carbón. -/
  | carbon
  /-- [LIE 1.2] Impuesto Especial sobre la Electricidad. -/
  | electricidad
  deriving Repr, DecidableEq

/-- Todas las clases del [LIE 2] y del [LIE 1.2], para contar y recorrer. -/
def todasLasClases : List ClaseImpuesto :=
  [.cerveza, .vino, .productosIntermedios, .alcohol, .hidrocarburos, .tabaco, .liquidos,
   .mediosTransporte, .carbon, .electricidad]

/-- [LIE 2] Son impuestos especiales de fabricación los siete primeros: los cuatro sobre el
alcohol y las bebidas alcohólicas, hidrocarburos, labores del tabaco y líquidos para cigarrillos
electrónicos. -/
def esFabricacion : ClaseImpuesto → Bool
  | .cerveza | .vino | .productosIntermedios | .alcohol | .hidrocarburos | .tabaco | .liquidos =>
    true
  | .mediosTransporte | .carbon | .electricidad => false

example : esFabricacion .liquidos = true := by decide
example : esFabricacion .electricidad = false := by decide
example : (todasLasClases.filter esFabricacion).length = 7 := by decide

/-- [LIE 1.2] Los cuatro impuestos especiales son los de fabricación, el de la electricidad, el de
determinados medios de transporte y el del carbón: no hay una quinta figura. -/
theorem las_tres_figuras_no_de_fabricacion :
    todasLasClases.filter (fun c => !esFabricacion c) = [.mediosTransporte, .carbon,
      .electricidad] := by decide

/-- [LIE 1.1] Objeto sobre el que recae cada impuesto especial. -/
inductive ObjetoGravamen where
  /-- [LIE 1.1] La fabricación. -/
  | fabricacion
  /-- [LIE 1.1] La fabricación irregular. -/
  | fabricacionIrregular
  /-- [LIE 1.1] La importación. -/
  | importacion
  /-- [LIE 1.1] La entrada irregular. -/
  | entradaIrregular
  /-- [LIE 1.1] La introducción en el ámbito territorial interno. -/
  | introduccion
  /-- [LIE 1.1] La matriculación de determinados medios de transporte. -/
  | matriculacion
  /-- [LIE 1.1] El suministro de energía eléctrica. -/
  | suministroElectrico
  /-- [LIE 1.1] La puesta a consumo de carbón. -/
  | puestaAConsumoCarbon
  deriving Repr, DecidableEq

/-- [LIE 1.1] Qué clase de impuesto grava cada objeto: solo los de fabricación gravan fabricar,
importar e introducir; la matriculación, el suministro eléctrico y la puesta a consumo de carbón
tienen cada uno su figura y ninguna otra. -/
def gravaA (o : ObjetoGravamen) (c : ClaseImpuesto) : Bool :=
  match o with
  | .fabricacion | .fabricacionIrregular | .importacion | .entradaIrregular | .introduccion =>
    esFabricacion c
  | .matriculacion => c == .mediosTransporte
  | .suministroElectrico => c == .electricidad
  | .puestaAConsumoCarbon => c == .carbon

example : gravaA .matriculacion .mediosTransporte = true := by decide
example : gravaA .matriculacion .carbon = false := by decide
example : gravaA .puestaAConsumoCarbon .electricidad = false := by decide
example : gravaA .importacion .vino = true := by decide

/-- [LIE 1.1] La matriculación no es hecho imponible de ningún impuesto de fabricación. -/
theorem matriculacion_no_es_fabricacion (c : ClaseImpuesto) (h : esFabricacion c = true) :
    gravaA .matriculacion c = false := by
  unfold gravaA esFabricacion at *
  cases c <;> simp_all

/-! ## Ámbito territorial (art. 3) -/

/-- [LIE 3.1] Los impuestos especiales de fabricación se exigen en todo el territorio español
salvo en Canarias, Ceuta y Melilla; la excepción a la excepción son la cerveza, los productos
intermedios y el alcohol, exigibles en Canarias. -/
def exigibleEnCanarias : ClaseImpuesto → Bool
  | .cerveza | .productosIntermedios | .alcohol => true
  | .vino | .hidrocarburos | .tabaco | .liquidos | .carbon => false
  | .electricidad | .mediosTransporte => true

/-- [LIE 3.1] [LIE 76.1] Ni los impuestos de fabricación ni el del carbón se exigen en Ceuta y
Melilla; el del carbón tampoco en Canarias ([LIE 76.1]). El de la electricidad se aplica en todo
el territorio español ([LIE 91.1]) y el de medios de transporte también ([LIE 65.4]), con tipos
propios en Ceuta y Melilla ([LIE 70.2.c]). -/
def exigibleEnCeutaMelilla : ClaseImpuesto → Bool
  | .cerveza | .vino | .productosIntermedios | .alcohol | .hidrocarburos | .tabaco | .liquidos
  | .carbon => false
  | .electricidad | .mediosTransporte => true

example : exigibleEnCanarias .cerveza = true := by decide
example : exigibleEnCanarias .vino = false := by decide
example : exigibleEnCanarias .carbon = false := by decide
example : exigibleEnCeutaMelilla .hidrocarburos = false := by decide
example : exigibleEnCeutaMelilla .electricidad = true := by decide

/-- [LIE 3.1] De los siete impuestos de fabricación solo tres se exigen en Canarias. -/
theorem canarias_exige_tres_de_fabricacion :
    (todasLasClases.filter (fun c => esFabricacion c && exigibleEnCanarias c)).length = 3 := by
  decide

/-- [LIE 3.1] Si un impuesto de fabricación se exige en Canarias, es uno de los tres de la
excepción del [LIE 3.1]; el vino y los hidrocarburos no están entre ellos. -/
theorem fabricacion_en_canarias_es_cerveza_intermedios_o_alcohol (c : ClaseImpuesto)
    (hFab : esFabricacion c = true) (hCan : exigibleEnCanarias c = true) :
    c = .cerveza ∨ c = .productosIntermedios ∨ c = .alcohol := by
  unfold esFabricacion exigibleEnCanarias at *
  cases c <;> simp_all

/-! ## Hecho imponible y no sujeción (arts. 5 y 6) -/

/-- [LIE 5.1] Los tres supuestos por los que se sujeta a los impuestos de fabricación. -/
inductive SupuestoHechoImponible where
  /-- [LIE 5.1] La fabricación. -/
  | fabricacion
  /-- [LIE 5.1] La importación. -/
  | importacion
  /-- [LIE 5.1] La entrada irregular. -/
  | entradaIrregular
  deriving Repr, DecidableEq

/-- [LIE 5.1] Cualquiera de los tres supuestos sujeta, sin distinción entre ellos; la fabricación
irregular entra por la fabricación ([LIE 1.1]). -/
def sujeta (s : SupuestoHechoImponible) (c : ClaseImpuesto) : Bool :=
  match s with
  | .fabricacion | .importacion | .entradaIrregular => esFabricacion c

example : sujeta .fabricacion .cerveza = true := by decide
example : sujeta .importacion .carbon = false := by decide

/-- Datos de una pérdida de producto en régimen suspensivo. -/
structure DatosPerdida where
  /-- Los productos están en régimen suspensivo. -/
  enRegimenSuspensivo : Bool := true
  /-- La pérdida se produce en una circulación intracomunitaria ([LIE 6.1], párrafo segundo). -/
  enCirculacionIntracomunitaria : Bool := false
  /-- La pérdida, en centésimas de punto porcentual (0,50 % = 50). -/
  porcentaje : Nat := 0
  /-- El porcentaje que fija el reglamento, en centésimas de punto porcentual. -/
  porcentajeReglamentario : Nat := 0
  /-- La Administración ha probado fraude o irregularidad ([LIE 6.1], párrafo segundo). -/
  fraudeOIrregularidadProbado : Bool := false
  /-- La pérdida se debe a caso fortuito o fuerza mayor y se ha probado ([LIE 6.2]). -/
  fuerzaMayorProbada : Bool := false
  /-- La destrucción o pérdida ha sido autorizada por la autoridad competente ([LIE 6.3]). -/
  autorizacionAdministrativa : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 6.1] [LIE 6.2] [LIE 6.3] Los tres supuestos de no sujeción: las pérdidas parciales
debidas a la naturaleza del producto dentro del porcentaje reglamentario —que dejan de ampararse
si en la circulación intracomunitaria se prueba fraude o irregularidad—, la destrucción o pérdida
irremediable por caso fortuito o fuerza mayor, y la destrucción o pérdida autorizada por la
autoridad competente. -/
def noSujeta : SupuestoHechoImponible → DatosPerdida → Bool
  | .fabricacion, d =>
    d.enRegimenSuspensivo && d.porcentaje ≤ d.porcentajeReglamentario &&
      !(d.enCirculacionIntracomunitaria && d.fraudeOIrregularidadProbado)
  | .importacion, d =>
    d.enRegimenSuspensivo && (d.fuerzaMayorProbada || d.autorizacionAdministrativa)
  | .entradaIrregular, _ => false

example : noSujeta .fabricacion { porcentaje := 40, porcentajeReglamentario := 50 } = true := by
  decide
example : noSujeta .fabricacion { porcentaje := 60, porcentajeReglamentario := 50 } = false := by
  decide
example : noSujeta .fabricacion
    { porcentaje := 40, porcentajeReglamentario := 50, enCirculacionIntracomunitaria := true,
      fraudeOIrregularidadProbado := true } = false := by decide
example : noSujeta .importacion { fuerzaMayorProbada := true } = true := by decide
example : noSujeta .importacion { } = false := by decide

/-- [LIE 6.1] Una pérdida que excede el porcentaje reglamentario queda sujeta: la no sujeción no
alcanza a la pérdida entera, sino solo a la que cabe en el porcentaje. -/
theorem perdida_que_excede_el_porcentaje_esta_sujeta (d : DatosPerdida)
    (h : d.porcentajeReglamentario < d.porcentaje) :
    noSujeta .fabricacion d = false := by
  simp [noSujeta, decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)]

/-- [LIE 6.2] La fuerza mayor probada ampara la pérdida aunque exceda el porcentaje reglamentario
cuando se ha probado ante la Administración. -/
theorem fuerza_mayor_ampara_la_perdida (d : DatosPerdida) (h : d.fuerzaMayorProbada = true)
    (hSusp : d.enRegimenSuspensivo = true) : noSujeta .importacion d = true := by
  simp [noSujeta, h, hSusp]

/-! ## Devengo y ultimación del régimen suspensivo (arts. 7 y 11) -/

/-- [LIE 7.1.a] Los destinos de una salida de fábrica o depósito fiscal. -/
inductive DestinoSalida where
  /-- [LIE 7.1.a.1.º] Otra fábrica o depósito fiscal. -/
  | otraFabricaODeposito
  /-- [LIE 7.1.a.1.º] Una entrega directa. -/
  | entregaDirecta
  /-- [LIE 7.1.a.1.º] Un destinatario registrado. -/
  | destinatarioRegistrado
  /-- [LIE 7.1.a.1.º] La exportación. -/
  | exportacion
  /-- [LIE 7.1.a.2.º] La fabricación de productos no sujetos con destino a la exportación. -/
  | fabricacionNoSujetaParaExportacion
  /-- [LIE 7.1.a.4.º] La aduana de salida. -/
  | aduanaDeSalida
  /-- [LIE 7.1.a] El consumo: la salida fuera del régimen suspensivo. -/
  | consumo
  deriving Repr, DecidableEq

/-- [LIE 7.1.a] La salida se hace en régimen suspensivo cuando va a otro establecimiento, a un
destinatario registrado, a una entrega directa, a la exportación, a la fabricación de productos no
sujetos para exportar o a la aduana de salida; la salida a consumo es la que devenga. -/
def salidaEnRegimenSuspensivo : DestinoSalida → Bool
  | .consumo => false
  | .otraFabricaODeposito | .entregaDirecta | .destinatarioRegistrado | .exportacion
  | .fabricacionNoSujetaParaExportacion | .aduanaDeSalida => true

/-- [LIE 7.1.a] En los supuestos de fabricación el impuesto se devenga a la salida de fábrica o
depósito fiscal fuera del régimen suspensivo, o en el autoconsumo. -/
def devengaLaSalida (d : DestinoSalida) : Bool := !salidaEnRegimenSuspensivo d

example : devengaLaSalida .consumo = true := by decide
example : devengaLaSalida .otraFabricaODeposito = false := by decide
example : devengaLaSalida .exportacion = false := by decide

/-- [LIE 11] El régimen suspensivo se ultima por el devengo o por la exportación: una salida a
consumo lo ultima, una salida a otra fábrica no. -/
def ultimaElRegimenSuspensivo : DestinoSalida → Bool
  | .consumo | .exportacion => true
  | .otraFabricaODeposito | .entregaDirecta | .destinatarioRegistrado
  | .fabricacionNoSujetaParaExportacion | .aduanaDeSalida => false

example : ultimaElRegimenSuspensivo .exportacion = true := by decide
example : ultimaElRegimenSuspensivo .destinatarioRegistrado = false := by decide

/-- [LIE 7.1.a] [LIE 11] La salida a consumo devenga y ultima el régimen suspensivo; ninguna otra
salida hace las dos cosas. -/
theorem consumo_devenga_y_ultima (d : DestinoSalida) (h : devengaLaSalida d = true) :
    ultimaElRegimenSuspensivo d = true := by
  unfold devengaLaSalida salidaEnRegimenSuspensivo at h
  unfold ultimaElRegimenSuspensivo
  cases d <;> simp_all

/-- [LIE 7.1] Los demás supuestos de devengo que el [LIE 7.1] enumera junto a la salida. -/
inductive OtroSupuestoDevengo where
  /-- [LIE 7.1.b] El despacho de aduana en la importación. -/
  | despachoAduana
  /-- [LIE 7.1.c] La recepción por el destinatario registrado. -/
  | recepcionDestinatarioRegistrado
  /-- [LIE 7.1.d] La recepción en la entrega directa. -/
  | recepcionEntregaDirecta
  /-- [LIE 7.1.e] Las pérdidas distintas de las que originan la no sujeción. -/
  | perdidasDistintas
  /-- [LIE 7.1.f] La entrega en las ventas a distancia. -/
  | ventaADistancia
  /-- [LIE 7.1.g] La recepción por el destinatario certificado. -/
  | recepcionDestinatarioCertificado
  /-- [LIE 7.1.h] Las irregularidades en la circulación en régimen suspensivo. -/
  | irregularidadSuspensiva
  /-- [LIE 7.1.i] Las irregularidades en la circulación intracomunitaria. -/
  | irregularidadIntracomunitaria
  /-- [LIE 7.1.j] La no justificación del destino de un producto beneficiado por una exención. -/
  | usoIndebidoDeBeneficio
  /-- [LIE 7.1.n] La fabricación irregular. -/
  | fabricacionIrregular
  /-- [LIE 7.1.l] La entrada irregular en el territorio de la Unión. -/
  | entradaIrregular
  deriving Repr, DecidableEq

/-- [LIE 7.1] El momento en que se entiende producido el devengo en cada supuesto. -/
inductive MomentoDelDevengo where
  /-- [LIE 7.1.b] El despacho de aduana. -/
  | despachoDeAduana
  /-- [LIE 7.1.c)] [LIE 7.1.d)] [LIE 7.1.g)] La recepción por el destinatario. -/
  | recepcion
  /-- [LIE 7.1.e] La producción de la pérdida o, si se desconoce, su comprobación. -/
  | perdida
  /-- [LIE 7.1.f)] [LIE 7.1.j)] La entrega de los productos. -/
  | entrega
  /-- [LIE 7.1.h)] El inicio de la circulación, salvo prueba de la fecha de la irregularidad. -/
  | inicioDeLaCirculacion
  /-- [LIE 7.1.i] La comisión de la irregularidad o, si se desconoce, su descubrimiento. -/
  | comision
  /-- [LIE 7.1.n] La constancia de la obtención de los productos. -/
  | constanciaDeLaObtencion
  /-- [LIE 7.1.l] El nacimiento de la deuda aduanera. -/
  | nacimientoDeLaDeudaAduanera
  deriving Repr, DecidableEq

/-- [LIE 7.1] Momento del devengo de cada supuesto del [LIE 7.1]: el despacho de aduana en la
importación, la recepción en las expediciones, la pérdida o su comprobación, la entrega en las
ventas a distancia, el inicio de la circulación en las irregularidades suspensivas, la comisión en
las intracomunitarias, la constancia de la obtención en la fabricación irregular y el nacimiento de
la deuda aduanera en la entrada irregular. -/
def momentoDelDevengo : OtroSupuestoDevengo → MomentoDelDevengo
  | .despachoAduana => .despachoDeAduana
  | .recepcionDestinatarioRegistrado | .recepcionEntregaDirecta
  | .recepcionDestinatarioCertificado => .recepcion
  | .perdidasDistintas => .perdida
  | .ventaADistancia | .usoIndebidoDeBeneficio => .entrega
  | .irregularidadSuspensiva => .inicioDeLaCirculacion
  | .irregularidadIntracomunitaria => .comision
  | .fabricacionIrregular => .constanciaDeLaObtencion
  | .entradaIrregular => .nacimientoDeLaDeudaAduanera

example : momentoDelDevengo .recepcionDestinatarioRegistrado = .recepcion := by decide
example : momentoDelDevengo .fabricacionIrregular = .constanciaDeLaObtencion := by decide
example : momentoDelDevengo .despachoAduana = .despachoDeAduana := by decide

/-- [LIE 7.1.h)] La irregularidad en la circulación suspensiva devenga en la fecha de inicio de la
circulación, no en la de su descubrimiento. -/
theorem la_irregularidad_suspensiva_devenga_al_inicio :
    momentoDelDevengo .irregularidadSuspensiva = .inicioDeLaCirculacion := by decide

/-- [LIE 7.2] Si los productos salidos fuera del régimen suspensivo no se entregan por causas ajenas
al depositario expedidor y vuelven al establecimiento de salida, se considera que no se produjo el
devengo con ocasión de la salida. -/
def seProdujoElDevengoEnLaSalida (volvieronAlEstablecimiento : Bool) : Bool :=
  !volvieronAlEstablecimiento

example : seProdujoElDevengoEnLaSalida true = false := by decide
example : seProdujoElDevengoEnLaSalida false = true := by decide

/-- [LIE 7.2] La vuelta de los productos al establecimiento de salida por causas ajenas al
depositario expedidor borra el devengo de la salida. -/
theorem la_vuelta_al_establecimiento_borra_el_devengo
    (h : seProdujoElDevengoEnLaSalida true = false) : ¬ seProdujoElDevengoEnLaSalida true := by
  rw [h]
  exact Bool.false_ne_true

/-- [LIE 7.3] Plazo máximo de agrupación de los suministros de gas natural por tubería fija a
efectos del devengo: sesenta días consecutivos. -/
def diasMaximosDeAgrupacionDeGasNatural : Nat := 60

/-- [LIE 7.3] En el suministro de gas natural por tubería fija el impuesto devenga cuando resulta
exigible la parte del precio de cada período de facturación. -/
def devengaAlExigirseElPrecio (suministroPorTuberiaFija : Bool) : Bool := suministroPorTuberiaFija

example : diasMaximosDeAgrupacionDeGasNatural = 60 := by decide
example : devengaAlExigirseElPrecio true = true := by decide

/-- [LIE 7.1.e] Devenga la pérdida que no cae en la no sujeción del [LIE 6.1]: es una pérdida
«distinta de las que originan la no sujeción al impuesto». -/
def devengoPorPerdida (d : DatosPerdida) : Bool := !noSujeta .fabricacion d

example : devengoPorPerdida { porcentaje := 40, porcentajeReglamentario := 50 } = false := by
  decide
example : devengoPorPerdida { porcentaje := 60, porcentajeReglamentario := 50 } = true := by
  decide

/-- [LIE 6.1] [LIE 7.1.e] La pérdida amparada por la no sujeción no devenga. -/
theorem perdida_amparada_no_devenga (d : DatosPerdida) (h : noSujeta .fabricacion d = true) :
    devengoPorPerdida d = false := by
  unfold devengoPorPerdida
  rw [h]
  rfl

/-! ## Obligados tributarios (art. 8) -/

/-- [LIE 8.2] [LIE 8.3] Quién es sujeto pasivo y con qué carácter. -/
inductive SujetoPasivo where
  /-- [LIE 8.2.a] El depositario autorizado, cuando el devengo se produce a la salida o por
  autoconsumo. -/
  | depositarioAutorizado
  /-- [LIE 8.2.b] El declarante o la persona del art. 77.3 del Reglamento (UE) 952/2013. -/
  | declaranteAduanero
  /-- [LIE 8.2.c] El destinatario registrado. -/
  | destinatarioRegistrado
  /-- [LIE 8.2.d] El destinatario certificado. -/
  | destinatarioCertificado
  /-- [LIE 8.2.e] El depositario autorizado o el destinatario registrado en la entrega directa. -/
  | entregaDirecta
  /-- [LIE 8.2.f] Quien realiza o participa en la entrada irregular. -/
  | entradaIrregular
  /-- [LIE 8.2.g] Quien realiza o participa en la fabricación irregular. -/
  | fabricacionIrregular
  /-- [LIE 8.2.h] Quien posee, almacena, utiliza, comercializa o transporta sin acreditar el
  pago. -/
  | poseedorQueNoAcredita
  /-- [LIE 8.3] El representante fiscal, sustituto del contribuyente. -/
  | representanteFiscal
  /-- [LIE 8.3] Quien suministra gas natural a título oneroso en el supuesto del [LIE 7.3],
  sustituto del contribuyente. -/
  | suministradorDeGasNatural
  deriving Repr, DecidableEq

/-- [LIE 8.2] Es contribuyente quien realiza el hecho imponible: todos los del [LIE 8.2] y ninguno
del [LIE 8.3]. -/
def esContribuyente : SujetoPasivo → Bool
  | .representanteFiscal | .suministradorDeGasNatural => false
  | .depositarioAutorizado | .declaranteAduanero | .destinatarioRegistrado
  | .destinatarioCertificado | .entregaDirecta | .entradaIrregular | .fabricacionIrregular
  | .poseedorQueNoAcredita => true

/-- [LIE 8.3] Es sustituto del contribuyente el representante fiscal y el suministrador de gas
natural del [LIE 7.3]. -/
def esSustituto : SujetoPasivo → Bool := fun s => !esContribuyente s

example : esContribuyente .destinatarioRegistrado = true := by decide
example : esContribuyente .representanteFiscal = false := by decide
example : esSustituto .suministradorDeGasNatural = true := by decide

/-- [LIE 8.2] [LIE 8.3] Todo sujeto pasivo es contribuyente o sustituto: no hay una tercera
categoría. -/
theorem contribuyente_o_sustituto (s : SujetoPasivo) :
    esContribuyente s = true ∨ esSustituto s = true := by
  unfold esSustituto
  cases s <;> simp [esContribuyente]

/-- [LIE 8.8] Cuando hay varios deudores de una misma deuda de impuestos especiales, están
obligados al pago con carácter solidario. -/
def deudoresSolidarios (numeroDeDeudores : Nat) : Bool := numeroDeDeudores > 1

example : deudoresSolidarios 2 = true := by decide
example : deudoresSolidarios 1 = false := by decide

/-- [LIE 8.8] Con un solo deudor no hay solidaridad que aplicar. -/
theorem un_solo_deudor_no_es_solidario (h : deudoresSolidarios 1 = false) : ¬ deudoresSolidarios 1
    := by
  rw [h]
  exact Bool.false_ne_true


/-! ## Exenciones comunes (art. 9) -/

/-- [LIE 9.1] Los siete destinos que la Ley declara exentos en todos los impuestos de fabricación. -/
inductive ExencionComun where
  /-- [LIE 9.1.a] Las relaciones diplomáticas o consulares. -/
  | relacionesDiplomaticas
  /-- [LIE 9.1.b] Las organizaciones internacionales reconocidas en España. -/
  | organizacionesInternacionales
  /-- [LIE 9.1.c] Las fuerzas armadas de un Estado de la OTAN distinto de España. -/
  | fuerzasArmadasOtAn
  /-- [LIE 9.1.d] El consumo en el marco de un acuerdo con terceros países. -/
  | consumoConAcuerdo
  /-- [LIE 9.1.e] El avituallamiento de buques de navegación marítima internacional o de
  salvamento. -/
  | avituallamientoDeBuques
  /-- [LIE 9.1.f] El avituallamiento de aeronaves de navegación aérea internacional. -/
  | avituallamientoDeAeronaves
  /-- [LIE 9.1.g] Las fuerzas armadas de otro Estado miembro afectadas a una actividad de la
  Unión. -/
  | fuerzasArmadasPesd
  deriving Repr, DecidableEq

/-- [LIE 9.1.e] [LIE 9.1.f] [LIE 4.4] [LIE 4.13] Datos del avituallamiento: si es de buques o de
aeronaves, la navegación que realizan, su duración sin escala y si es de recreo. -/
structure DatosAvituallamiento where
  /-- El buque realiza navegación marítima internacional ([LIE 9.1.e.1.º]). -/
  navegacionMaritimaInternacional : Bool := false
  /-- El buque está afecto al salvamento o a la asistencia marítima ([LIE 9.1.e.2.º]). -/
  salvamentoOAsistenciaMaritima : Bool := false
  /-- Duración de la navegación sin escala, en horas. -/
  duracionSinEscalaHoras : Nat := 0
  /-- El buque realiza navegación privada de recreo ([LIE 4.13]). -/
  navegacionPrivadaDeRecreo : Bool := false
  /-- La aeronave realiza navegación aérea internacional. -/
  navegacionAereaInternacional : Bool := false
  /-- La aeronave realiza aviación privada de recreo ([LIE 4.4]). -/
  aviacionPrivadaDeRecreo : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 9.1.e] [LIE 9.1.f] Qué avituallamiento está exento. Los buques de navegación privada de
recreo están excluidos «en todo caso» y el supuesto de salvamento solo alcanza a la navegación sin
escala de cuarenta y ocho horas o menos. -/
inductive AviTuallamiento where
  /-- Avituallamiento de buques. -/
  | buques
  /-- Avituallamiento de aeronaves. -/
  | aeronaves
  deriving Repr, DecidableEq

/-- [LIE 9.1.e] [LIE 9.1.f] La exención del avituallamiento: los buques excluidos los de
navegación privada de recreo, si realizan navegación marítima internacional o, siendo de
salvamento, si su navegación sin escala no excede de cuarenta y ocho horas; las aeronaves si
realizan navegación aérea internacional y no son de aviación privada de recreo. -/
def exentaElAvituallamiento : AviTuallamiento → DatosAvituallamiento → Bool
  | .buques, d =>
    !d.navegacionPrivadaDeRecreo &&
      (d.navegacionMaritimaInternacional ||
        (d.salvamentoOAsistenciaMaritima && d.duracionSinEscalaHoras ≤ 48))
  | .aeronaves, d => d.navegacionAereaInternacional && !d.aviacionPrivadaDeRecreo

example : exentaElAvituallamiento .buques { navegacionMaritimaInternacional := true } = true := by
  decide
example : exentaElAvituallamiento .buques
    { navegacionMaritimaInternacional := true, navegacionPrivadaDeRecreo := true } = false := by
  decide
example : exentaElAvituallamiento .buques
    { salvamentoOAsistenciaMaritima := true, duracionSinEscalaHoras := 48 } = true := by decide
example : exentaElAvituallamiento .buques
    { salvamentoOAsistenciaMaritima := true, duracionSinEscalaHoras := 49 } = false := by decide
example : exentaElAvituallamiento .aeronaves { navegacionAereaInternacional := true } = true := by
  decide
example : exentaElAvituallamiento .aeronaves
    { navegacionAereaInternacional := true, aviacionPrivadaDeRecreo := true } = false := by decide

/-- [LIE 9.1.e] El buque de navegación privada de recreo no está exento «en todo caso», aunque
navegue internacionalmente. -/
theorem buque_de_recreo_nunca_exento (d : DatosAvituallamiento)
    (h : d.navegacionPrivadaDeRecreo = true) : exentaElAvituallamiento .buques d = false := by
  simp [exentaElAvituallamiento, h]

/-- [LIE 9.1.e.2.º] El avituallamiento por salvamento decae en cuanto la navegación sin escala pasa
de cuarenta y ocho horas. -/
theorem salvamento_fuera_de_plazo_no_exento (d : DatosAvituallamiento)
    (hSalv : d.salvamentoOAsistenciaMaritima = true) (hInt : d.navegacionMaritimaInternacional = false)
    (hRecreo : d.navegacionPrivadaDeRecreo = false) (hDur : 48 < d.duracionSinEscalaHoras) :
    exentaElAvituallamiento .buques d = false := by
  simp [exentaElAvituallamiento, hSalv, hInt, hRecreo, Nat.not_le.mpr hDur]

/-! ## Devoluciones (art. 10) -/

/-- [LIE 10.1] Los cinco supuestos en que la Ley reconoce la devolución de los impuestos de
fabricación. -/
inductive SupuestoDevolucion where
  /-- [LIE 10.1.a] Los exportadores de productos objeto de los impuestos. -/
  | exportadores
  /-- [LIE 10.1.b] Los exportadores de productos que no son objeto pero contienen otros que sí. -/
  | exportadoresDeOtrosProductos
  /-- [LIE 10.1.c] Quienes introducen en fábrica o depósito fiscal para enviar a otro Estado
  miembro. -/
  | introduccionParaEnviarAOtroEstado
  /-- [LIE 10.1.d] Los expedidores certificados que entregan a destinatarios certificados. -/
  | expedidoresCertificados
  /-- [LIE 10.1.e] Las ventas a distancia a personas de otro Estado miembro. -/
  | ventasADistancia
  deriving Repr, DecidableEq

/-- [LIE 10.1] Los cinco supuestos dan derecho a devolución. -/
def tieneDerechoADevolucion : SupuestoDevolucion → Bool := fun _ => true

example : tieneDerechoADevolucion .exportadores = true := by decide
example : tieneDerechoADevolucion .ventasADistancia = true := by decide

/-- [LIE 10.1.b)] «En ningún caso originarán derecho a devolución los productos empleados como
combustibles o carburantes»: ni siquiera en el supuesto del [LIE 10.1.b], que es el de los
productos incorporados a otro producto exportado. -/
def devuelveElCombustibleEmpleado : Bool := false

example : devuelveElCombustibleEmpleado = false := by decide

/-- [LIE 10.2] El importe de la devolución es el de las cuotas soportadas; si no se pueden
determinar exactamente, el de las cuotas calculadas con el tipo vigente tres meses antes de la
operación. -/
def mesesDeAntelacionDelTipo : Nat := 3

/-- [LIE 10.2] Cuota a devolver: la soportada si es determinable y, si no, la calculada con el
tipo vigente tres meses antes de la operación. -/
def importeDeLaDevolucion (cuotaSoportada cuotaConTipoAnterior : Centimos) (determinable : Bool) :
    Centimos :=
  if determinable then cuotaSoportada else cuotaConTipoAnterior

example : importeDeLaDevolucion (euros 500) (euros 400) true = euros 500 := by decide
example : importeDeLaDevolucion (euros 500) (euros 400) false = euros 400 := by decide

/-- [LIE 10.2] Si la cuota es determinable, la devolución no se separa de lo soportado. -/
theorem la_devolucion_es_lo_soportado (cuotaSoportada cuotaConTipoAnterior : Centimos) :
    importeDeLaDevolucion cuotaSoportada cuotaConTipoAnterior true = cuotaSoportada := by
  unfold importeDeLaDevolucion
  exact ite_eq_left rfl

/-- [LIE 10.3] Plazo tras el cual la liquidación provisional de la devolución se convierte en
definitiva sin comprobación: cinco años desde la operación. -/
def aniosParaConvertirseEnDefinitiva : Nat := 5

example : aniosParaConvertirseEnDefinitiva = 5 := by decide

/-! ## Repercusión (art. 14) -/

/-- [LIE 14.1] [LIE 14.2] [LIE 14.3] Datos de la liquidación a efectos de repercusión. -/
structure DatosRepercusion where
  /-- La liquidación deriva de un acta de inspección ([LIE 14.3]). -/
  actaDeInspeccion : Bool := false
  /-- La liquidación se ha practicado en estimación indirecta de bases ([LIE 14.3]). -/
  estimacionIndirecta : Bool := false
  /-- La fabricación, transformación o almacenamiento se realiza por cuenta ajena
  ([LIE 14.2]). -/
  porCuentaAjena : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 14.1] [LIE 14.3] La repercusión es obligatoria sobre el adquirente, salvo en las
liquidaciones que son consecuencia de un acta de inspección o de una estimación indirecta de
bases. -/
def procedeLaRepercusion (d : DatosRepercusion) : Bool :=
  !(d.actaDeInspeccion || d.estimacionIndirecta)

/-- [LIE 14.2] Sobre quién se repercute cuando la operación se hace por cuenta ajena: sobre aquel
para el que se realiza, no sobre el adquirente del producto. -/
inductive DestinatarioDeLaRepercusion where
  /-- [LIE 14.1] El adquirente del producto. -/
  | adquirente
  /-- [LIE 14.2] Aquel para el que se realiza la operación. -/
  | comitente
  deriving Repr, DecidableEq

/-- [LIE 14.1] [LIE 14.2] Destinatario de la repercusión según quien encarga la operación. -/
def destinatarioDeLaRepercusion (d : DatosRepercusion) : DestinatarioDeLaRepercusion :=
  if d.porCuentaAjena then .comitente else .adquirente

example : procedeLaRepercusion { } = true := by decide
example : procedeLaRepercusion { actaDeInspeccion := true } = false := by decide
example : procedeLaRepercusion { estimacionIndirecta := true } = false := by decide
example : destinatarioDeLaRepercusion { } = .adquirente := by decide
example : destinatarioDeLaRepercusion { porCuentaAjena := true } = .comitente := by decide

/-- [LIE 14.3] Una liquidación que deriva de un acta de inspección no se repercute. -/
theorem el_acta_de_inspeccion_no_se_repercute (d : DatosRepercusion)
    (h : d.actaDeInspeccion = true) : procedeLaRepercusion d = false := by
  simp [procedeLaRepercusion, h]

/-- [LIE 14.2] La operación por cuenta ajena se repercute sobre el comitente, no sobre el
adquirente. -/
theorem la_operacion_por_cuenta_ajena_se_repercute_al_comitente (d : DatosRepercusion)
    (h : d.porCuentaAjena = true) : destinatarioDeLaRepercusion d = .comitente := by
  unfold destinatarioDeLaRepercusion
  exact ite_eq_left h

/-! ## Fines comerciales (art. 15) -/

/-- [LIE 15.9] Los productos para los que la Ley fija una cantidad por debajo de la cual se
entiende, salvo prueba en contrario, que no se tienen con fines comerciales. -/
inductive ProductoConLimite where
  /-- [LIE 15.9, 1.º] Cigarrillos. -/
  | cigarrillos
  /-- [LIE 15.9, 2.º] Cigarritos. -/
  | cigarritos
  /-- [LIE 15.9, 3.º] Cigarros. -/
  | cigarros
  /-- [LIE 15.9, 4.º] Las restantes labores del tabaco. -/
  | restantesLabores
  /-- [LIE 15.9] Bebidas derivadas. -/
  | bebidasDerivadas
  /-- [LIE 15.9] Productos intermedios. -/
  | productosIntermedios
  /-- [LIE 15.9] Vinos y bebidas fermentadas. -/
  | vinosYBebidasFermentadas
  /-- [LIE 15.9] Cervezas. -/
  | cervezas
  /-- [LIE 15.9] Líquidos para cigarrillos electrónicos. -/
  | liquidosParaCigarrillos
  /-- [LIE 15.9] Bolsas de nicotina. -/
  | bolsasDeNicotina
  /-- [LIE 15.9] Otros productos de nicotina. -/
  | otrosProductosDeNicotina
  deriving Repr, DecidableEq

/-- [LIE 15.9] Cantidad hasta la cual los productos se presumen no comerciales. La unidad es la del
producto: unidades para cigarrillos, cigarritos, cigarros y bolsas; kilogramos para las restantes
labores y los otros productos de nicotina; litros para las bebidas; mililitros para los líquidos. -/
def limiteNoComercial : ProductoConLimite → Nat
  | .cigarrillos => 800
  | .cigarritos => 400
  | .cigarros => 200
  | .restantesLabores => 1
  | .bebidasDerivadas => 10
  | .productosIntermedios => 20
  | .vinosYBebidasFermentadas => 90
  | .cervezas => 110
  | .liquidosParaCigarrillos => 40
  | .bolsasDeNicotina => 400
  | .otrosProductosDeNicotina => 500

/-- [LIE 15.9] Se presumen tenidos con fines comerciales, salvo prueba en contrario, los productos
cuya cantidad excede del límite. -/
def sePresumeComercial (p : ProductoConLimite) (cantidad : Nat) : Bool :=
  cantidad > limiteNoComercial p

example : sePresumeComercial .cigarrillos 800 = false := by decide
example : sePresumeComercial .cigarrillos 801 = true := by decide
example : sePresumeComercial .cervezas 110 = false := by decide
example : sePresumeComercial .cervezas 111 = true := by decide
example : sePresumeComercial .restantesLabores 2 = true := by decide
example : sePresumeComercial .liquidosParaCigarrillos 41 = true := by decide

/-- [LIE 15.9] La presunción se dispara justo por encima del límite, no al alcanzarlo. -/
theorem la_presuncion_empieza_por_encima_del_limite (p : ProductoConLimite) :
    sePresumeComercial p (limiteNoComercial p) = false := by
  unfold sePresumeComercial
  simp

/-- [LIE 15.9] La cerveza admite más cantidad que el vino antes de presumirse comercial: 110
litros frente a 90. -/
theorem la_cerveza_admite_mas_que_el_vino :
    limiteNoComercial .cervezas = 110 ∧ limiteNoComercial .vinosYBebidasFermentadas = 90 := by
  decide

/-! ## Infracciones y sanciones (art. 19) -/

/-- [LIE 19.2] [LIE 19.5] [LIE 19.6] [LIE 19.7] [LIE 19.8] Las infracciones que la Ley tipifica
en el Impuesto sobre los Impuestos Especiales de Fabricación. -/
inductive InfraccionFabricacion where
  /-- [LIE 19.2.a] Fabricar o importar sin cumplir las condiciones y requisitos. -/
  | fabricacionSinRequisitos
  /-- [LIE 19.2.b] Circular con fines comerciales sin código administrativo de referencia. -/
  | circulacionSinCodigo
  /-- [LIE 19.2.c] Tener con fines comerciales sin acreditar el pago, el régimen suspensivo o la
  exención. -/
  | tenenciaSinAcreditar
  /-- [LIE 19.2.d] Diferencias en menos que exceden del porcentaje autorizado. -/
  | diferenciasEnMenos
  /-- [LIE 19.2.e] Incumplir los requisitos de una exención o de un tipo reducido. -/
  | incumplimientoDeBeneficioGrave
  /-- [LIE 19.5] Documento de circulación con omisiones o inadecuaciones en datos esenciales. -/
  | documentoConOmisiones
  /-- [LIE 19.6] Tener bebidas alcohólicas o labores del tabaco sin marcas fiscales. -/
  | marcasFiscales
  /-- [LIE 19.7] Tener marcas fiscales falsas, regeneradas o recuperadas. -/
  | marcasFiscalesFalsas
  /-- [LIE 19.8] Incumplir los requisitos de una exención o de un tipo reducido, si no es
  grave. -/
  | incumplimientoDeBeneficioLeve
  deriving Repr, DecidableEq

/-- Clase de la infracción: grave o leve. -/
inductive Calificacion where
  /-- Infracción tributaria grave. -/
  | grave
  /-- Infracción tributaria leve. -/
  | leve
  deriving Repr, DecidableEq

/-- [LIE 19.2] [LIE 19.5] [LIE 19.6] [LIE 19.7] [LIE 19.8] Calificación de cada infracción: las
cinco letras del [LIE 19.2] son graves; las del [LIE 19.5], [LIE 19.6], [LIE 19.7] y [LIE 19.8],
leves. -/
def calificacionDe : InfraccionFabricacion → Calificacion
  | .fabricacionSinRequisitos | .circulacionSinCodigo | .tenenciaSinAcreditar | .diferenciasEnMenos
  | .incumplimientoDeBeneficioGrave => .grave
  | .documentoConOmisiones | .marcasFiscales | .marcasFiscalesFalsas
  | .incumplimientoDeBeneficioLeve => .leve

example : calificacionDe .tenenciaSinAcreditar = .grave := by decide
example : calificacionDe .documentoConOmisiones = .leve := by decide
example : calificacionDe .incumplimientoDeBeneficioLeve = .leve := by decide

/-- [LIE 19.3] Porcentaje de la multa proporcional sobre las cuotas o sobre el beneficio fiscal:
100 % para las letras a), b) y c) del [LIE 19.2], 50 % para las letras d) y e), 10 % para el
[LIE 19.5] y el [LIE 19.8]. Las infracciones del [LIE 19.6] y [LIE 19.7] no se sancionan con un
porcentaje, sino con cuantías fijas por unidad, que se calculan en `sancionPorMarcasFiscales`. -/
def porcentajeDeLaMulta : InfraccionFabricacion → PuntosBasicos
  | .fabricacionSinRequisitos | .circulacionSinCodigo | .tenenciaSinAcreditar => 10000
  | .diferenciasEnMenos | .incumplimientoDeBeneficioGrave => 5000
  | .documentoConOmisiones | .incumplimientoDeBeneficioLeve => 1000
  | .marcasFiscales | .marcasFiscalesFalsas => 0

/-- [LIE 19.3] Mínimo en euros de la multa proporcional: 1.200 € para las letras a), b) y c) del
[LIE 19.2]; 300 € para la letra d); 600 € para el [LIE 19.5]. Las letras e) del [LIE 19.2] y el
[LIE 19.8] no llevan mínimo. -/
def minimoDeLaMulta : InfraccionFabricacion → Centimos
  | .fabricacionSinRequisitos | .circulacionSinCodigo | .tenenciaSinAcreditar => euros 1200
  | .diferenciasEnMenos => euros 300
  | .documentoConOmisiones => euros 600
  | .incumplimientoDeBeneficioGrave | .incumplimientoDeBeneficioLeve | .marcasFiscales
  | .marcasFiscalesFalsas => 0

/-- [LIE 19.3] El incremento del 25 % por comisión repetida alcanza a las sanciones de las letras
a), b), c) y e) del [LIE 19.2]; no a la de la letra d). -/
def admiteElIncrementoPorReincidencia : InfraccionFabricacion → Bool
  | .fabricacionSinRequisitos | .circulacionSinCodigo | .tenenciaSinAcreditar
  | .incumplimientoDeBeneficioGrave => true
  | .diferenciasEnMenos | .documentoConOmisiones | .marcasFiscales | .marcasFiscalesFalsas
  | .incumplimientoDeBeneficioLeve => false

/-- [LIE 19.3] El incremento por comisión repetida es del 25 %. -/
def porcentajeDeIncrementoPorReincidencia : PuntosBasicos := 2500

/-- [LIE 19.3] Multa proporcional: el porcentaje legal sobre las cuotas (o sobre el beneficio
fiscal) con su mínimo en euros, incrementada en el 25 % si concurre comisión repetida y la
infracción admite el incremento. -/
def multaProporcional (i : InfraccionFabricacion) (base : Centimos) (reincidencia : Bool) :
    Centimos :=
  let s := maxCentimos (aplicarPuntosBasicos base (porcentajeDeLaMulta i)) (minimoDeLaMulta i)
  if reincidencia && admiteElIncrementoPorReincidencia i then
    s + aplicarPuntosBasicos s porcentajeDeIncrementoPorReincidencia
  else s

example : multaProporcional .tenenciaSinAcreditar (euros 500) false = euros 1200 := by decide
example : multaProporcional .tenenciaSinAcreditar (euros 5000) false = euros 5000 := by decide
example : multaProporcional .tenenciaSinAcreditar (euros 5000) true = euros 6250 := by decide
example : multaProporcional .diferenciasEnMenos (euros 100) false = euros 300 := by decide
example : multaProporcional .diferenciasEnMenos (euros 1000) false = euros 500 := by decide
example : multaProporcional .diferenciasEnMenos (euros 1000) true = euros 500 := by decide
example : multaProporcional .documentoConOmisiones (euros 100) false = euros 600 := by decide
example : multaProporcional .documentoConOmisiones (euros 90000) false = euros 9000 := by decide

/-- El máximo de dos importes no baja del segundo. -/
theorem le_maxCentimos_der (a b : Centimos) : b ≤ maxCentimos a b := by
  unfold maxCentimos
  split
  · exact Nat.le_refl b
  · next h => exact Nat.le_of_lt (Nat.lt_of_not_ge h)

/-- [LIE 19.3] La multa nunca queda por debajo del mínimo legal, haya o no reincidencia. -/
theorem la_multa_respeta_el_minimo (i : InfraccionFabricacion) (base : Centimos) :
    minimoDeLaMulta i ≤ multaProporcional i base false := by
  unfold multaProporcional
  exact le_maxCentimos_der _ _

/-- [LIE 19.3] Con reincidencia la multa de las letras a), b), c) y e) se incrementa en el 25 %:
5.000 € pasan a 6.250 €. -/
theorem la_reincidencia_incrementa_la_multa :
    multaProporcional .tenenciaSinAcreditar (euros 5000) true = euros 6250 := by decide

/-- [LIE 19.3] La infracción de la letra d) del [LIE 19.2] no se incrementa por reincidencia: la
multa es la misma con y sin comisión repetida. -/
theorem la_diferencia_en_menos_no_se_incrementa (base : Centimos) :
    multaProporcional .diferenciasEnMenos base true =
      multaProporcional .diferenciasEnMenos base false := rfl

/-- [LIE 19.6] Los soportes sobre los que se cuenta la multa por tenencia sin marcas fiscales. -/
inductive SoporteDeMarcasFiscales where
  /-- [LIE 19.6.a] Cigarrillos, por unidades. -/
  | cigarrillos
  /-- [LIE 19.6.b] Picadura para liar, por kilogramos. -/
  | picaduraParaLiar
  /-- [LIE 19.6.c] Bebidas, por litros. -/
  | bebidas
  deriving Repr, DecidableEq

/-- [LIE 19.6] Cuantía por unidad del soporte, en céntimos: 150 € por cada 1.000 cigarrillos (15
céntimos por cigarrillo), 90 € por kilogramo de picadura y 10 € por litro de bebida. -/
def cuantiaPorUnidadSinMarca : SoporteDeMarcasFiscales → Centimos
  | .cigarrillos => 15
  | .picaduraParaLiar => 9000
  | .bebidas => 1000

/-- [LIE 19.6] Mínimo de la multa por cada infracción de tenencia sin marcas fiscales: 600 €. -/
def minimoSinMarcas : Centimos := euros 600

/-- [LIE 19.6] Multa por tenencia sin marcas fiscales: cuantía por unidad con un mínimo de 600 €
por cada infracción, incrementada en el 25 % si hay comisión repetida. -/
def multaPorMarcasFiscales (s : SoporteDeMarcasFiscales) (cantidad : Nat) (reincidencia : Bool) :
    Centimos :=
  let m := maxCentimos (cuantiaPorUnidadSinMarca s * cantidad) minimoSinMarcas
  if reincidencia then m + aplicarPuntosBasicos m porcentajeDeIncrementoPorReincidencia else m

example : multaPorMarcasFiscales .cigarrillos 4000 false = euros 600 := by decide
example : multaPorMarcasFiscales .cigarrillos 5000 false = euros 750 := by decide
example : multaPorMarcasFiscales .cigarrillos 5000 true = euros 937 + 50 := by decide
example : multaPorMarcasFiscales .cigarrillos 20 false = euros 600 := by decide
example : multaPorMarcasFiscales .picaduraParaLiar 1 false = euros 600 := by decide
example : multaPorMarcasFiscales .picaduraParaLiar 10 false = euros 900 := by decide
example : multaPorMarcasFiscales .bebidas 100 false = euros 1000 := by decide

/-- [LIE 19.6.a)] Con 1.000 cigarrillos la cuantía legal (150 €) no llega al mínimo de 600 € por
infracción, de modo que se impone el mínimo. -/
theorem el_minimo_absorbe_las_cantidades_pequenias :
    multaPorMarcasFiscales .cigarrillos 1000 false = minimoSinMarcas := by decide

/-- [LIE 19.7] Multa por tenencia de marcas fiscales falsas, regeneradas o recuperadas: 10 € por
cada marca, sin mínimo y sin incremento. -/
def multaPorMarcasFalsas (marcas : Nat) : Centimos := euros 10 * marcas

example : multaPorMarcasFalsas 3 = euros 30 := by decide
example : multaPorMarcasFalsas 0 = 0 := by decide

/-- [LIE 19.4.a)] [LIE 19.4.b)] Sanciones que pueden acompañar a la multa. -/
inductive SancionAccesoria where
  /-- [LIE 19.4.a)] Cierre temporal del establecimiento. -/
  | cierreTemporal
  /-- [LIE 19.4.a)] Cierre definitivo del establecimiento. -/
  | cierreDefinitivo
  /-- [LIE 19.4.b)] Precintado de los aparatos de venta automática. -/
  | precintado
  /-- [LIE 19.4.b)] Incautación definitiva de los aparatos de venta automática. -/
  | incautacionDefinitiva
  deriving Repr, DecidableEq

/-- [LIE 19.4.a)] [LIE 19.4.b)] Duración del cierre temporal y del precintado: seis meses. -/
def mesesDeLaSancionAccesoria : Nat := 6

/-- [LIE 19.4.a)] [LIE 19.4.b)] Plazo de dos años dentro del cual la sanción firme anterior abre
la vía a la medida definitiva. -/
def aniosParaLaMedidaDefinitiva : Nat := 2

/-- [LIE 19.4.a)] [LIE 19.4.b)] El cierre temporal y el precintado proceden con cualquier
infracción grave; el cierre definitivo y la incautación definitiva exigen, además, una sanción
firme en los dos años anteriores que hubiera dado lugar a la medida temporal correspondiente. -/
def procedeLaSancionAccesoria : SancionAccesoria → Bool → Bool → Bool
  | .cierreTemporal, _, _ => true
  | .precintado, _, _ => true
  | .cierreDefinitivo, sancionFirme, cierreTemporalPrevio => sancionFirme && cierreTemporalPrevio
  | .incautacionDefinitiva, sancionFirme, precintadoPrevio => sancionFirme && precintadoPrevio

example : procedeLaSancionAccesoria .cierreTemporal false false = true := by decide
example : procedeLaSancionAccesoria .cierreDefinitivo false false = false := by decide
example : procedeLaSancionAccesoria .cierreDefinitivo true true = true := by decide
example : procedeLaSancionAccesoria .incautacionDefinitiva true false = false := by decide

/-- [LIE 19.4.a)] Sin sanción firme anterior no hay cierre definitivo, por grave que sea la
infracción. -/
theorem sin_antecedente_firme_no_hay_cierre_definitivo (previa : Bool) :
    procedeLaSancionAccesoria .cierreDefinitivo false previa = false := by
  simp [procedeLaSancionAccesoria]

/-- [LIE 19.4.a)] El cierre definitivo exige que la sanción anterior hubiera dado lugar a un
cierre temporal, no basta con la reincidencia. -/
theorem el_cierre_definitivo_exige_cierre_temporal_previo :
    procedeLaSancionAccesoria .cierreDefinitivo true false = false := by decide


/-! ## Conceptos del alcohol y franquicias (arts. 20, 21 y 23) -/

/-- [LIE 20.4] Es bebida analcohólica la de grado alcohólico volumétrico adquirido no superior a
1,2 % vol. El grado se recibe en centésimas (1,2 % vol. = 120). -/
def esBebidaAnalcoholica (gradoAlcoholicoCent : Nat) : Bool := gradoAlcoholicoCent ≤ 120

example : esBebidaAnalcoholica 120 = true := by decide
example : esBebidaAnalcoholica 121 = false := by decide

/-- [LIE 20.6] Es destilador artesanal quien produce por destilación directa intermitente y no
excede de 10 hectolitros de alcohol puro al año. -/
def esDestiladorArtesanal (produccionAnualHlAlcoholPuro : Nat) : Bool :=
  produccionAnualHlAlcoholPuro ≤ 10

example : esDestiladorArtesanal 10 = true := by decide
example : esDestiladorArtesanal 11 = false := by decide

/-- [LIE 21.2.a)] Equipaje de un viajero procedente de un tercer país. -/
structure EquipajeDelViajero where
  /-- Edad del viajero en años. -/
  edad : Nat := 0
  /-- Litros de alcohol o bebidas derivadas. -/
  litrosDeAlcohol : Nat := 0
  /-- Litros de productos intermedios, vinos espumosos o bebidas fermentadas espumosas. -/
  litrosDeIntermediosOEspumosos : Nat := 0
  /-- Litros de vino tranquilo y bebidas fermentadas tranquilas. -/
  litrosDeVinoTranquilo : Nat := 0
  /-- Litros de cerveza. -/
  litrosDeCerveza : Nat := 0
  deriving Repr, DecidableEq

/-- [LIE 21.2.a)] La importación de bebidas alcohólicas en el equipaje personal está exenta si el
viajero es mayor de diecisiete años y no supera los límites: un litro de alcohol o bebidas
derivadas, dos litros de productos intermedios o espumosos, cuatro litros de vino tranquilo y
dieciséis litros de cerveza. -/
def exentaLaImportacionDelViajero (e : EquipajeDelViajero) : Bool :=
  e.edad > 17 && e.litrosDeAlcohol ≤ 1 && e.litrosDeIntermediosOEspumosos ≤ 2 &&
    e.litrosDeVinoTranquilo ≤ 4 && e.litrosDeCerveza ≤ 16

example : exentaLaImportacionDelViajero { edad := 18, litrosDeAlcohol := 1 } = true := by decide
example : exentaLaImportacionDelViajero { edad := 17, litrosDeAlcohol := 1 } = false := by decide
example : exentaLaImportacionDelViajero { edad := 30, litrosDeAlcohol := 2 } = false := by decide
example : exentaLaImportacionDelViajero
    { edad := 30, litrosDeVinoTranquilo := 4, litrosDeCerveza := 16 } = true := by decide
example : exentaLaImportacionDelViajero
    { edad := 30, litrosDeVinoTranquilo := 4, litrosDeCerveza := 17 } = false := by decide

/-- [LIE 21.2.a)] La franquicia exige ser mayor de diecisiete años: a los diecisiete no hay
exención, porque la Ley dice «mayores de». -/
theorem el_viajero_de_diecisiete_no_esta_exento :
    exentaLaImportacionDelViajero { edad := 17 } = false := by decide

/-- [LIE 21.2.a)] Límite de vino tranquilo del equipaje personal, en litros. -/
def limiteDeVinoDelViajero : Nat := 4

/-- [LIE 21.2.a)] Cuatro litros de vino tranquilo agotan el margen que la Ley da al viajero para
esa categoría. -/
theorem cuatro_litros_de_vino_es_el_limite : limiteDeVinoDelViajero = 4 := by decide

/-- [LIE 23.5] Los productos intermedios de hasta 15 % vol. en Canarias: 30,14 € por hectolitro. -/
def tipoProductosIntermediosHasta15Canarias : Centimos := 3014

/-- [LIE 23.5.b)] Los demás productos intermedios en Canarias: 50,21 € por hectolitro. -/
def tipoProductosIntermediosDemasCanarias : Centimos := 5021

/-- [LIE 23.6] El alcohol en Canarias: 750,36 € por hectolitro de alcohol puro. -/
def tipoAlcoholCanarias : Centimos := 75036

/-- [LIE 23.4] La cerveza se exige en Canarias a los mismos tipos del [LIE 26]: no hay tipo
canario propio. -/
def cervezaTieneTipoCanarioPropio : Bool := false

example : tipoAlcoholCanarias = eurosC 750 36 := by decide
example : cervezaTieneTipoCanarioPropio = false := by decide

/-! ## Impuesto sobre la Cerveza (arts. 24 a 26) -/

/-- [LIE 26.1] Los seis epígrafes de la cerveza. -/
inductive EpigrafeCerveza where
  /-- [LIE 26.1, epígrafe 1.a)] Grado alcohólico no superior a 1,2 % vol. -/
  | unoA
  /-- [LIE 26.1, epígrafe 1.b)] Grado alcohólico superior a 1,2 y no superior a 2,8 % vol. -/
  | unoB
  /-- [LIE 26.1, epígrafe 2] Grado alcohólico superior a 2,8 % vol. y grado Plato inferior a 11. -/
  | dos
  /-- [LIE 26.1, epígrafe 3] Grado Plato no inferior a 11 y no superior a 15. -/
  | tres
  /-- [LIE 26.1, epígrafe 4] Grado Plato superior a 15 y no superior a 19. -/
  | cuatro
  /-- [LIE 26.1, epígrafe 5] Grado Plato superior a 19. -/
  | cinco
  deriving Repr, DecidableEq

/-- [LIE 26.1] Epígrafe de la cerveza: manda primero el grado alcohólico (hasta 1,2 % y hasta
2,8 %) y, por encima de 2,8 %, el grado Plato por tramos de 11, 15 y 19. -/
def epigrafeCerveza (gradoAlcoholicoCent gradoPlatoCent : Nat) : EpigrafeCerveza :=
  if gradoAlcoholicoCent ≤ 120 then .unoA
  else if gradoAlcoholicoCent ≤ 280 then .unoB
  else if gradoPlatoCent < 1100 then .dos
  else if gradoPlatoCent ≤ 1500 then .tres
  else if gradoPlatoCent ≤ 1900 then .cuatro
  else .cinco

/-- [LIE 26.2] Tolerancia admitida en la determinación del grado Plato: 0,2 grados, llevados a
centésimas de grado Plato. -/
def toleranciaGradoPlato : Nat := 20

/-- [LIE 26.2] Grado Plato determinante del epígrafe, con la tolerancia aplicada según el criterio
`toleranciaGradoPlatoReduceElGrado`. -/
def gradoPlatoDeterminante (gradoPlatoCent : Nat) (c : Criterios := {}) : Nat :=
  if c.toleranciaGradoPlatoReduceElGrado then gradoPlatoCent - toleranciaGradoPlato
  else gradoPlatoCent

/-- [LIE 26.1] [LIE 26.2] Epígrafe de la cerveza con el grado Plato ya determinado. -/
def epigrafeCervezaDeterminado (gradoAlcoholicoCent gradoPlatoCent : Nat) (c : Criterios := {}) :
    EpigrafeCerveza :=
  epigrafeCerveza gradoAlcoholicoCent (gradoPlatoDeterminante gradoPlatoCent c)

/-- [LIE 26.1] Tipo de cada epígrafe de la cerveza, en céntimos por hectolitro. El epígrafe 5 no
tiene tipo fijo: se exige 0,91 € por hectolitro y por grado Plato. -/
def tipoCerveza : EpigrafeCerveza → Centimos
  | .unoA => 0
  | .unoB => 275
  | .dos => 748
  | .tres => 996
  | .cuatro => 1356
  | .cinco => 0

/-- [LIE 26.1, epígrafe 5] El tipo por grado Plato del epígrafe 5: 0,91 € por hectolitro y grado
Plato, en céntimos. -/
def tipoPorGradoPlatoCerveza : Centimos := 91

/-- [LIE 26.1] Cuota de la cerveza por hectolitro: el tipo del epígrafe y, en el epígrafe 5,
0,91 € por cada grado Plato. -/
def cuotaCervezaPorHectolitro (gradoAlcoholicoCent gradoPlatoCent : Nat) (c : Criterios := {}) :
    Centimos :=
  match epigrafeCervezaDeterminado gradoAlcoholicoCent gradoPlatoCent c with
  | .cinco => tipoPorGradoPlatoCerveza * gradoPlatoDeterminante gradoPlatoCent c / 100
  | e => tipoCerveza e

example : epigrafeCervezaDeterminado 120 1200 = .unoA := by decide
example : epigrafeCervezaDeterminado 121 1200 = .unoB := by decide
example : epigrafeCervezaDeterminado 281 1080 = .dos := by decide
example : epigrafeCervezaDeterminado 300 1700 = .cuatro := by decide
example : epigrafeCervezaDeterminado 300 2100 = .cinco := by decide
example : epigrafeCervezaDeterminado 300 1110 = .dos := by decide
example : epigrafeCervezaDeterminado 300 1110
    { toleranciaGradoPlatoReduceElGrado := false } = .tres := by decide
example : cuotaCervezaPorHectolitro 100 1200 = 0 := by decide
example : cuotaCervezaPorHectolitro 200 1200 = 275 := by decide
example : cuotaCervezaPorHectolitro 281 900 = 748 := by decide
example : cuotaCervezaPorHectolitro 300 1300 = 996 := by decide
example : cuotaCervezaPorHectolitro 300 1700 = 1356 := by decide
example : cuotaCervezaPorHectolitro 300 2100 = 1892 := by decide

/-- [LIE 26.1, epígrafe 1.a)] La cerveza de 1,2 % vol. o menos no tributa: 0 € por hectolitro. -/
theorem la_cerveza_sin_alcohol_no_tributa (gradoAlcoholicoCent gradoPlatoCent : Nat)
    (h : gradoAlcoholicoCent ≤ 120) :
    cuotaCervezaPorHectolitro gradoAlcoholicoCent gradoPlatoCent = 0 := by
  have hep : epigrafeCervezaDeterminado gradoAlcoholicoCent gradoPlatoCent = .unoA := by
    unfold epigrafeCervezaDeterminado epigrafeCerveza
    exact ite_eq_left h
  unfold cuotaCervezaPorHectolitro
  rw [hep]
  rfl

/-- [LIE 26.1, epígrafe 1.b)] El tramo de más de 1,2 y hasta 2,8 % vol. tributa a 2,75 € por
hectolitro. -/
theorem la_cerveza_de_bajo_grado_tributa_a_2_75 (gradoAlcoholicoCent gradoPlatoCent : Nat)
    (hInf : 120 < gradoAlcoholicoCent) (hSup : gradoAlcoholicoCent ≤ 280) :
    cuotaCervezaPorHectolitro gradoAlcoholicoCent gradoPlatoCent = 275 := by
  have h1 : ¬ gradoAlcoholicoCent ≤ 120 := Nat.not_le.mpr hInf
  have hep : epigrafeCervezaDeterminado gradoAlcoholicoCent gradoPlatoCent = .unoB := by
    unfold epigrafeCervezaDeterminado epigrafeCerveza
    rw [ite_eq_right h1, ite_eq_left hSup]
  unfold cuotaCervezaPorHectolitro
  rw [hep]
  rfl

/-- [LIE 26.1] En el epígrafe 5 la cuota ya supera a la del epígrafe 4 en cuanto el grado Plato
llega a 20, porque 20 × 0,91 € = 18,20 € frente a 13,56 €. -/
theorem el_epigrafe_cinco_supera_al_cuatro :
    tipoCerveza .cuatro < tipoPorGradoPlatoCerveza * 2000 / 100 := by decide

/-- [LIE 26.2] Con la lectura que reduce el grado por la tolerancia, una cerveza de 11,1 grados
Plato tributa por el epígrafe 2 (7,48 €) en lugar del 3 (9,96 €). -/
theorem la_tolerancia_baja_el_epigrafe :
    cuotaCervezaPorHectolitro 300 1110 < cuotaCervezaPorHectolitro 300 1110 { toleranciaGradoPlatoReduceElGrado := false } :=
  by decide

/-! ## Impuesto sobre el Vino y Bebidas Fermentadas (arts. 27 a 30) -/

/-- [LIE 27.2] Es vino tranquilo el producto de los códigos NC 2204 y 2205 distinto de los
espumosos: con grado alcohólico superior a 1,2 % y no superior a 15 % vol., o superior a 15 % y no
superior a 18 % si se obtuvo sin aumento artificial de la graduación, siempre que el alcohol del
producto acabado proceda en su totalidad de fermentación. -/
def esVinoTranquilo (gradoAlcoholicoCent : Nat) (alcoholSoloDeFermentacion sinAumentoArtificial :
    Bool) : Bool :=
  alcoholSoloDeFermentacion &&
    ((120 < gradoAlcoholicoCent && gradoAlcoholicoCent ≤ 1500) ||
      (1500 < gradoAlcoholicoCent && gradoAlcoholicoCent ≤ 1800 && sinAumentoArtificial))

example : esVinoTranquilo 1300 true false = true := by decide
example : esVinoTranquilo 120 true false = false := by decide
example : esVinoTranquilo 1300 false false = false := by decide
example : esVinoTranquilo 1700 true true = true := by decide
example : esVinoTranquilo 1700 true false = false := by decide
example : esVinoTranquilo 1800 true true = true := by decide
example : esVinoTranquilo 1801 true true = false := by decide

/-- [LIE 27.2] Por encima de 18 % vol. el producto no es vino tranquilo, haga lo que haga con la
graduación. -/
theorem por_encima_de_18_grados_no_es_vino (gradoAlcoholicoCent : Nat) (hFermentacion : Bool)
    (hAumento : Bool) (h : 1800 < gradoAlcoholicoCent) :
    esVinoTranquilo gradoAlcoholicoCent hFermentacion hAumento = false := by
  have h15 : ¬ gradoAlcoholicoCent ≤ 1500 := Nat.not_le.mpr (by omega)
  have h18 : ¬ gradoAlcoholicoCent ≤ 1800 := Nat.not_le.mpr (by omega)
  simp [esVinoTranquilo, decide_eq_false_iff_not.mpr h15, decide_eq_false_iff_not.mpr h18]

/-- [LIE 27.1] Los cuatro epígrafes del impuesto sobre el vino y las bebidas fermentadas. -/
inductive EpigrafeVino where
  /-- [LIE 30, epígrafe 1] Vinos tranquilos. -/
  | vinoTranquilo
  /-- [LIE 30, epígrafe 2] Vinos espumosos. -/
  | vinoEspumoso
  /-- [LIE 30, epígrafe 3] Bebidas fermentadas tranquilas. -/
  | bebidaFermentadaTranquila
  /-- [LIE 30, epígrafe 4] Bebidas fermentadas espumosas. -/
  | bebidaFermentadaEspumosa
  deriving Repr, DecidableEq

/-- [LIE 30] Los cuatro epígrafes tributan a 0 € por hectolitro: el texto consolidado conserva la
expresión «0 pesetas por hectolitro», que en euros es cero. -/
def tipoVino : EpigrafeVino → Centimos := fun _ => 0

example : tipoVino .vinoTranquilo = 0 := by decide
example : tipoVino .bebidaFermentadaEspumosa = 0 := by decide

/-- [LIE 30] El vino y las bebidas fermentadas no tributan por ninguna de sus cuatro categorías. -/
theorem el_vino_no_tributa (e : EpigrafeVino) : tipoVino e = 0 := by
  cases e <;> rfl

/-- [LIE 30] La cuota del vino es cero cualquiera que sea el volumen. -/
theorem la_cuota_del_vino_es_cero (e : EpigrafeVino) (hectolitros : Nat) :
    tipoVino e * hectolitros = 0 := by
  rw [el_vino_no_tributa e]
  exact Nat.zero_mul hectolitros

/-! ## Impuesto sobre Productos Intermedios (arts. 31 a 34) -/

/-- [LIE 34] Tipo de los productos intermedios, en céntimos por hectolitro: 38,48 € si el grado
alcohólico no supera 15 % vol. y 64,13 € en los demás; en Canarias, 30,14 € y 50,21 €
([LIE 23.5]). -/
def tipoProductosIntermedios (supera15 : Bool) (canarias : Bool) : Centimos :=
  match supera15, canarias with
  | false, false => 3848
  | true, false => 6413
  | false, true => tipoProductosIntermediosHasta15Canarias
  | true, true => tipoProductosIntermediosDemasCanarias

example : tipoProductosIntermedios false false = eurosC 38 48 := by decide
example : tipoProductosIntermedios true false = eurosC 64 13 := by decide
example : tipoProductosIntermedios false true = eurosC 30 14 := by decide
example : tipoProductosIntermedios true true = eurosC 50 21 := by decide

/-- [LIE 34] Cuota de los productos intermedios, con el volumen en centésimas de hectolitro. -/
def cuotaProductosIntermedios (centesimasDeHectolitro : Nat) (supera15 canarias : Bool) :
    Centimos :=
  tipoProductosIntermedios supera15 canarias * centesimasDeHectolitro / 100

example : cuotaProductosIntermedios 100 false false = eurosC 38 48 := by decide
example : cuotaProductosIntermedios 250 false false = eurosC 96 20 := by decide
example : cuotaProductosIntermedios 100 false true = eurosC 30 14 := by decide

/-- [LIE 34] Pasar de 15 % vol. encarece el hectolitro de producto intermedio: 38,48 € frente a
64,13 € ([LIE 34.1] y [LIE 34.2]). -/
theorem los_intermedios_de_mas_grado_pagan_mas (canarias : Bool) :
    tipoProductosIntermedios false canarias < tipoProductosIntermedios true canarias := by
  cases canarias <;> decide

/-- [LIE 23.5] El producto intermedio canario paga menos que el de la península en ambos tramos. -/
theorem los_intermedios_canarios_pagan_menos (supera15 : Bool) :
    tipoProductosIntermedios supera15 true < tipoProductosIntermedios supera15 false := by
  cases supera15 <;> decide

/-! ## Impuesto sobre el Alcohol y Bebidas Derivadas (arts. 36 a 43) -/

/-- [LIE 39] El alcohol se exige a 958,94 € por hectolitro de alcohol puro; en Canarias, a 750,36 €
([LIE 23.6]). En céntimos por hectolitro de alcohol puro. -/
def tipoAlcohol (canarias : Bool) : Centimos := if canarias then tipoAlcoholCanarias else 95894

example : tipoAlcohol false = eurosC 958 94 := by decide
example : tipoAlcohol true = eurosC 750 36 := by decide

/-- [LIE 39] [LIE 20.8] Hectolitros de alcohol puro de un volumen de bebida: el grado en
centésimas sobre el volumen en centésimas de hectolitro. El resultado va en centésimas de
hectolitro de alcohol puro. -/
def centesimasDeAlcoholPuro (gradoAlcoholicoCent centesimasDeHectolitro : Nat) : Nat :=
  gradoAlcoholicoCent * centesimasDeHectolitro / 10000

example : centesimasDeAlcoholPuro 4000 100 = 40 := by decide
example : centesimasDeAlcoholPuro 4000 250 = 100 := by decide
example : centesimasDeAlcoholPuro 1500 100 = 15 := by decide

/-- [LIE 39] Cuota del alcohol a partir de las centésimas de hectolitro de alcohol puro. -/
def cuotaAlcohol (centesimasDeHectolitroDeAlcoholPuro : Nat) (canarias : Bool) : Centimos :=
  tipoAlcohol canarias * centesimasDeHectolitroDeAlcoholPuro / 100

example : cuotaAlcohol 100 false = eurosC 958 94 := by decide
example : cuotaAlcohol 250 false = eurosC 2397 35 := by decide
example : cuotaAlcohol 100 true = eurosC 750 36 := by decide

/-- [LIE 39] [LIE 20.8] Cuota de un hectolitro de bebida de 40 % vol. en la península: 0,4
hectolitros de alcohol puro a 958,94 € dan 383,57 €. -/
theorem un_hectolitro_de_bebida_de_40_grados :
    cuotaAlcohol (centesimasDeAlcoholPuro 4000 100) false = eurosC 383 57 := by decide

/-- [LIE 39] [LIE 23.6] El alcohol canario paga menos: la diferencia es de 208,58 € por hectolitro
de alcohol puro. -/
theorem el_alcohol_canario_paga_menos :
    tipoAlcohol false - tipoAlcohol true = eurosC 208 58 := by decide

/-- [LIE 40.2.a.4.º] Base imponible de la tarifa primera de la destilación artesanal, en centésimas
de hectolitro de alcohol puro: litros de capacidad de la caldera × 0,016 × grado alcohólico de la
primera materia en tanto por uno × días para los que se pide la autorización. -/
def baseTarifaPrimeraDestilacion (litrosDeCaldera gradoCent dias : Nat) : Nat :=
  litrosDeCaldera * 16 * gradoCent * dias / 100000

example : baseTarifaPrimeraDestilacion 500 5000 3 = 1200 := by decide
example : baseTarifaPrimeraDestilacion 1000 5000 1 = 800 := by decide

/-- [LIE 40.2.a.5.º] Tipo de la tarifa primera del régimen de destilación artesanal: 839,15 € por
hectolitro de alcohol puro; en Canarias, 653,34 €. -/
def tipoDestilacionArtesanal (canarias : Bool) : Centimos :=
  if canarias then 65334 else 83915

example : tipoDestilacionArtesanal false = eurosC 839 15 := by decide
example : tipoDestilacionArtesanal true = eurosC 653 34 := by decide

/-- [LIE 40.2.a)] Cuota de la tarifa primera del régimen de destilación artesanal. -/
def cuotaDestilacionArtesanal (litrosDeCaldera gradoCent dias : Nat) (canarias : Bool) : Centimos :=
  tipoDestilacionArtesanal canarias * baseTarifaPrimeraDestilacion litrosDeCaldera gradoCent dias /
    100

example : cuotaDestilacionArtesanal 500 5000 3 false = euros 10069 + 80 := by decide

/-- [LIE 40.2.a.4.º] La base de la tarifa primera crece con los días de autorización: un día más no
reduce la base imponible. -/
theorem la_base_crece_con_los_dias (litrosDeCaldera gradoCent dias : Nat) :
    baseTarifaPrimeraDestilacion litrosDeCaldera gradoCent dias ≤
      baseTarifaPrimeraDestilacion litrosDeCaldera gradoCent (dias + 1) := by
  unfold baseTarifaPrimeraDestilacion
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.le_succ dias))

/-- [LIE 41] Tipo del régimen de cosechero: 226,36 € por hectolitro de alcohol puro; en Canarias,
175,40 €. -/
def tipoCosechero (canarias : Bool) : Centimos := if canarias then 17540 else 22636

/-- [LIE 41] La aplicación del tipo del cosechero se limita a 16 litros de alcohol puro por
cosechero y año. -/
def limiteCosecheroLitros : Nat := 16

example : tipoCosechero false = eurosC 226 36 := by decide
example : limiteCosecheroLitros = 16 := by decide

/-- [LIE 41] Cuota del régimen de cosechero, con el volumen en litros de alcohol puro y el límite
de 16 litros por cosechero y año. -/
def cuotaCosechero (litrosDeAlcoholPuro : Nat) (canarias : Bool) : Centimos :=
  tipoCosechero canarias * minCentimos litrosDeAlcoholPuro limiteCosecheroLitros / 100

example : cuotaCosechero 16 false = euros 36 + 21 := by decide
example : cuotaCosechero 20 false = euros 36 + 21 := by decide
example : cuotaCosechero 8 false = euros 18 + 10 := by decide

/-- [LIE 41] A partir de 16 litros la cuota del cosechero no crece: el exceso no se beneficia del
tipo reducido. -/
theorem el_limite_del_cosechero_no_se_supera (litrosDeAlcoholPuro : Nat)
    (h : limiteCosecheroLitros < litrosDeAlcoholPuro) (canarias : Bool) :
    cuotaCosechero litrosDeAlcoholPuro canarias = cuotaCosechero limiteCosecheroLitros canarias := by
  unfold cuotaCosechero
  have hmin : minCentimos litrosDeAlcoholPuro limiteCosecheroLitros = limiteCosecheroLitros :=
    ite_eq_right (Nat.not_le.mpr h)
  rw [hmin]
  rfl


/-! ## Impuesto sobre Hidrocarburos: epígrafes y tipos (arts. 46 a 50) -/

/-- [LIE 50.1, tarifa 1.ª] Unidad en la que se expresa cada epígrafe de la tarifa 1.ª. -/
inductive UnidadHidrocarburo where
  /-- Miles de litros. -/
  | milesDeLitros
  /-- Toneladas. -/
  | toneladas
  /-- Gigajulios. -/
  | gigajulios
  deriving Repr, DecidableEq

/-- [LIE 50.1, tarifa 1.ª] Los epígrafes de la tarifa 1.ª que la Ley mantiene vigentes: los
epígrafes 1.16 y 1.17 están suprimidos y los 1.13 a 1.15 gravan los biocarburantes y
biocombustibles ([LIE 50 bis.1]). -/
inductive EpigrafeHidrocarburo where
  /-- [LIE 50.1] Epígrafe 1.1: gasolinas con plomo. -/
  | unoUno
  /-- [LIE 50.1] Epígrafe 1.2.1: gasolinas sin plomo de 98 I.O. o de octanaje superior. -/
  | unoDosUno
  /-- [LIE 50.1] Epígrafe 1.2.2: las demás gasolinas sin plomo. -/
  | unoDosDos
  /-- [LIE 50.1] Epígrafe 1.3: gasóleos para uso general. -/
  | unoTres
  /-- [LIE 50.1] Epígrafe 1.4: gasóleos utilizables como carburante en los usos del art. 54.2 y,
  en general, como combustible. -/
  | unoCuatro
  /-- [LIE 50.1] Epígrafe 1.5: fuelóleos. -/
  | unoCinco
  /-- [LIE 50.1] Epígrafe 1.6: GLP para uso general. -/
  | unoSeis
  /-- [LIE 50.1] Epígrafe 1.8: GLP destinado a usos distintos de los de carburante. -/
  | unoOcho
  /-- [LIE 50.1] Epígrafe 1.9: gas natural para uso general. -/
  | unoNueve
  /-- [LIE 50.1] Epígrafe 1.10.1: gas natural para usos distintos de carburante y en motores
  estacionarios. -/
  | unoDiezUno
  /-- [LIE 50.1] Epígrafe 1.10.2: gas natural para usos con fines profesionales sin cogeneración
  ni generación eléctrica. -/
  | unoDiezDos
  /-- [LIE 50.1] Epígrafe 1.11: queroseno para uso general. -/
  | unoOnce
  /-- [LIE 50.1] Epígrafe 1.12: queroseno destinado a usos distintos de los de carburante. -/
  | unoDoce
  /-- [LIE 50.1] [LIE 50 bis.1] Epígrafe 1.13.a: bioetanol y biometanol mezclados con gasolinas sin
  plomo de 98 I.O. o de octanaje superior. -/
  | unoTreceA
  /-- [LIE 50.1] [LIE 50 bis.1] Epígrafe 1.13.b: bioetanol y biometanol mezclados con las demás
  gasolinas sin plomo o sin mezclar. -/
  | unoTreceB
  /-- [LIE 50.1] [LIE 50 bis.1] Epígrafe 1.14: biodiésel para uso como carburante. -/
  | unoCatorce
  /-- [LIE 50.1] [LIE 50 bis.1] Epígrafe 1.15: biodiésel para uso como carburante en los usos del
  art. 54.2 y, en general, como combustible, y biometanol para uso como combustible. -/
  | unoQuince
  deriving Repr, DecidableEq

/-- [LIE 50.1, tarifa 1.ª] Unidad de cada epígrafe: miles de litros para los carburantes y
combustibles líquidos, toneladas para el fuelóleo y el GLP, gigajulios para el gas natural. -/
def unidadDe : EpigrafeHidrocarburo → UnidadHidrocarburo
  | .unoUno | .unoDosUno | .unoDosDos | .unoTres | .unoCuatro | .unoOnce | .unoDoce
  | .unoTreceA | .unoTreceB | .unoCatorce | .unoQuince => .milesDeLitros
  | .unoCinco | .unoSeis | .unoOcho => .toneladas
  | .unoNueve | .unoDiezUno | .unoDiezDos => .gigajulios

/-- [LIE 50.1, tarifa 1.ª] Tipo general de cada epígrafe, en céntimos por unidad. Los epígrafes
1.6, 1.8, 1.9, 1.10.1, 1.10.2 y 1.12 no tienen tipo especial: su tipo de gravamen es el que figura
aquí. -/
def tipoGeneral : EpigrafeHidrocarburo → Centimos
  | .unoUno => 43379
  | .unoDosUno => 43192
  | .unoDosDos => 40069
  | .unoTres => 30700
  | .unoCuatro => 7871
  | .unoCinco => 1400
  | .unoSeis => 5747
  | .unoOcho => 1500
  | .unoNueve => 115
  | .unoDiezUno => 65
  | .unoDiezDos => 15
  | .unoOnce => 30600
  | .unoDoce => 7871
  | .unoTreceA => 43192
  | .unoTreceB => 40069
  | .unoCatorce => 30700
  | .unoQuince => 7871

/-- [LIE 50.1, tarifa 1.ª] Tipo especial de cada epígrafe, en céntimos por unidad: 72 € por 1.000
litros en gasolinas, gasóleo de uso general, queroseno de uso general y biocarburantes de los
epígrafes 1.13.a, 1.13.b y 1.14; 18 € en los epígrafes 1.4 y 1.15; 3 € por tonelada en el
fuelóleo. -/
def tipoEspecial : EpigrafeHidrocarburo → Centimos
  | .unoUno | .unoDosUno | .unoDosDos | .unoTres | .unoOnce | .unoTreceA | .unoTreceB
  | .unoCatorce => 7200
  | .unoCuatro | .unoQuince => 1800
  | .unoCinco => 300
  | .unoSeis | .unoOcho | .unoNueve | .unoDiezUno | .unoDiezDos | .unoDoce => 0

/-- [LIE 50.1] Tipo de gravamen de cada epígrafe: suma del tipo general y del tipo especial; donde
no hay tipo especial, el tipo es el del epígrafe. -/
def tipoGravamen (e : EpigrafeHidrocarburo) : Centimos := tipoGeneral e + tipoEspecial e

example : tipoGravamen .unoTres = 37900 := by decide
example : tipoGravamen .unoDosDos = 47269 := by decide
example : tipoGravamen .unoCuatro = 9671 := by decide
example : tipoGravamen .unoCinco = 1700 := by decide
example : tipoGravamen .unoNueve = 115 := by decide
example : tipoGravamen .unoDiezDos = 15 := by decide
example : tipoGravamen .unoTreceA = eurosC 503 92 := by decide
example : tipoGravamen .unoTreceB = eurosC 472 69 := by decide
example : tipoGravamen .unoCatorce = euros 379 := by decide
example : tipoGravamen .unoQuince = eurosC 96 71 := by decide

/-- [LIE 50.1] El gasóleo de uso general tributa a 379 € por 1.000 litros y el bonificado del
epígrafe 1.4 a 96,71 €. -/
theorem el_gasoleo_general_supera_al_bonificado :
    tipoGravamen .unoCuatro < tipoGravamen .unoTres := by decide

/-- [LIE 50.1] [LIE 50 bis.1] Los biocarburantes de los epígrafes 1.13 a 1.15 no tienen tipo
propio: el biodiésel para uso como carburante (1.14) paga los mismos 379 € por 1.000 litros que el
gasóleo de uso general (1.3) y el biodiésel para combustible (1.15) los mismos 96,71 € que el
gasóleo bonificado (1.4). -/
theorem el_biodiesel_paga_como_el_gasoleo :
    tipoGravamen .unoCatorce = tipoGravamen .unoTres ∧
      tipoGravamen .unoQuince = tipoGravamen .unoCuatro := by decide

/-- [LIE 50.1] [LIE 50 bis.1] El bioetanol mezclado con gasolina de 98 I.O. (1.13.a) paga lo mismo que
esa gasolina (1.2.1), y el mezclado con las demás gasolinas sin plomo o sin mezclar (1.13.b) lo mismo
que la gasolina del 1.2.2. -/
theorem el_bioetanol_paga_como_la_gasolina :
    tipoGravamen .unoTreceA = tipoGravamen .unoDosUno ∧
      tipoGravamen .unoTreceB = tipoGravamen .unoDosDos := by decide

/-- [LIE 50.1] El gas natural para usos profesionales (1.10.2) paga menos que el de uso general
(1.9), y este menos que el destinado a usos distintos de carburante (1.10.1). -/
theorem el_gas_natural_profesional_es_el_mas_barato :
    tipoGravamen .unoDiezDos < tipoGravamen .unoDiezUno ∧ tipoGravamen .unoDiezUno <
      tipoGravamen .unoNueve := by decide

/-- [LIE 50.1] Cuota de un epígrafe de la tarifa 1.ª: tipo de gravamen por cantidad, con la
cantidad en la unidad del epígrafe. -/
def cuotaHidrocarburos (e : EpigrafeHidrocarburo) (cantidad : Nat) : Centimos :=
  tipoGravamen e * cantidad

example : cuotaHidrocarburos .unoTres 1 = 37900 := by decide
example : cuotaHidrocarburos .unoTres 10 = 379000 := by decide
example : cuotaHidrocarburos .unoDiezDos 1000 = 15000 := by decide

/-- [LIE 50.1] [LIE 50 bis.1] Mil litros de biodiésel para uso como carburante, que es una unidad
del epígrafe 1.14, pagan 379 € (307 € de tipo general y 72 € de tipo especial). -/
theorem mil_litros_de_biodiesel_pagan_379_euros :
    cuotaHidrocarburos .unoCatorce 1 = euros 379 := by decide

/-- [LIE 50.1] Los epígrafes de la tarifa 1.ª que llevan tipo especial son exactamente once. -/
def epigrafesConTipoEspecial : List EpigrafeHidrocarburo :=
  [.unoUno, .unoDosUno, .unoDosDos, .unoTres, .unoCuatro, .unoCinco, .unoOnce, .unoTreceA,
   .unoTreceB, .unoCatorce, .unoQuince]

theorem el_tipo_especial_anade_algo (e : EpigrafeHidrocarburo) (h : e ∈ epigrafesConTipoEspecial) :
    tipoGeneral e < tipoGravamen e := by
  unfold epigrafesConTipoEspecial at h
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-! ## Tarifa 2.ª del Impuesto sobre Hidrocarburos (art. 50.1) -/

/-- [LIE 50.1, tarifa 2.ª] Los epígrafes de la tarifa 2.ª, que no fijan tipo propio: remiten al de
un epígrafe de la tarifa 1.ª. -/
inductive EpigrafeTarifaDos where
  /-- [LIE 50.1, 2.1] Alquitranes de hulla y demás productos del código NC 2706. -/
  | dosUno
  /-- [LIE 50.1, 2.2] Benzoles y demás productos de los códigos NC 2707.10, 2707.20, 2707.30 y
  2707.50. -/
  | dosDos
  /-- [LIE 50.1, 2.3] Aceites de creosota del código NC 2707.91.00. -/
  | dosTres
  /-- [LIE 50.1, 2.4] Aceites brutos y demás productos del código NC 2707 no comprendidos en 2.2 y
  2.3. -/
  | dosCuatro
  /-- [LIE 50.1, 2.5] Aceites crudos condensados de gas natural del código NC 2709 para uso
  general. -/
  | dosCinco
  /-- [LIE 50.1, 2.6] Aceites crudos condensados de gas natural del código NC 2709 para usos
  distintos de carburante. -/
  | dosSeis
  /-- [LIE 50.1, 2.7] Los demás productos del código NC 2709. -/
  | dosSiete
  /-- [LIE 50.1, 2.8] Gasolinas especiales y demás productos de los códigos NC 2710.12.11 a
  2710.12.90. -/
  | dosOcho
  /-- [LIE 50.1, 2.9] Aceites medios distintos de los querosenos de los códigos NC 2710.19.11,
  2710.19.15 y 2710.19.29 para uso general. -/
  | dosNueve
  /-- [LIE 50.1, 2.10] Esos mismos aceites medios para usos distintos de carburante. -/
  | dosDiez
  /-- [LIE 50.1, 2.11] Aceites pesados y preparaciones de los códigos NC 2710.19.71 a
  2710.20.90. -/
  | dosOnce
  /-- [LIE 50.1, 2.12] Hidrocarburos gaseosos del código NC 2711.29.00 y productos del código NC
  2705 para uso general. -/
  | dosDoce
  /-- [LIE 50.1, 2.13.1] Esos productos y el biogás para usos distintos de carburante o en motores
  estacionarios. -/
  | dosTreceUno
  /-- [LIE 50.1, 2.13.2] Esos productos y el biogás para usos con fines profesionales sin
  generación ni cogeneración eléctrica. -/
  | dosTreceDos
  /-- [LIE 50.1, 2.14] Vaselina y demás productos del código NC 2712. -/
  | dosCatorce
  /-- [LIE 50.1, 2.15] Mezclas bituminosas del código NC 2715. -/
  | dosQuince
  /-- [LIE 50.1, 2.16] Hidrocarburos de composición química definida de los códigos NC 2901 y
  2902. -/
  | dosDieciseis
  /-- [LIE 50.1, 2.17] Preparaciones del código NC 3403. -/
  | dosDiecisiete
  /-- [LIE 50.1, 2.18] Preparaciones antidetonantes y aditivos del código NC 3811. -/
  | dosDieciocho
  /-- [LIE 50.1, 2.19] Mezclas de alquilbencenos y de alquilnaftalenos del código NC 3817. -/
  | dosDiecinueve
  /-- [LIE 50.1, 2.20] Desechos de aceites de los códigos NC 2710.91.00 y 2710.99.00. -/
  | dosVeinte
  deriving Repr, DecidableEq

/-- [LIE 50.1, tarifa 2.ª] A qué epígrafe de la tarifa 1.ª remite cada epígrafe de la tarifa 2.ª:
los productos que se gravan como el fuelóleo remiten al 1.5, los que se gravan como la gasolina
con plomo al 1.1, el queroseno de uso general al 1.11, el de otros usos al 1.12 y el gas natural a
los epígrafes 1.9, 1.10.1 y 1.10.2. -/
def remisionTarifaDos : EpigrafeTarifaDos → EpigrafeHidrocarburo
  | .dosUno | .dosTres | .dosCuatro | .dosSiete | .dosOnce | .dosCatorce | .dosQuince
  | .dosDiecisiete | .dosDiecinueve | .dosVeinte => .unoCinco
  | .dosDos | .dosOcho | .dosDieciseis | .dosDieciocho => .unoUno
  | .dosCinco | .dosNueve => .unoOnce
  | .dosSeis | .dosDiez => .unoDoce
  | .dosDoce => .unoNueve
  | .dosTreceUno => .unoDiezUno
  | .dosTreceDos => .unoDiezDos

/-- [LIE 50.1, tarifa 2.ª] Tipo de un epígrafe de la tarifa 2.ª: el del epígrafe de la tarifa 1.ª
al que remite. -/
def tipoGravamenTarifaDos (e : EpigrafeTarifaDos) : Centimos :=
  tipoGravamen (remisionTarifaDos e)

example : tipoGravamenTarifaDos .dosOcho = tipoGravamen .unoUno := by decide
example : tipoGravamenTarifaDos .dosDoce = tipoGravamen .unoNueve := by decide
example : tipoGravamenTarifaDos .dosTreceDos = tipoGravamen .unoDiezDos := by decide
example : tipoGravamenTarifaDos .dosUno = tipoGravamen .unoCinco := by decide

/-- [LIE 50.1, tarifa 2.ª] Todos los epígrafes de la tarifa 2.ª remiten a un epígrafe de la tarifa
1.ª que tiene tipo de gravamen: ninguno queda sin tipo. -/
theorem la_tarifa_dos_siempre_tiene_tipo (e : EpigrafeTarifaDos) :
    0 < tipoGravamenTarifaDos e := by
  cases e <;> decide

/-! ## Exenciones y devoluciones de hidrocarburos (arts. 51, 52 bis y 52 ter) -/

/-- [LIE 51.5] [LIE 51.6] Límite de carburante en depósito portátil exento en la importación: 10
litros por vehículo, y hasta 200 litros cuando se trata de vehículos comerciales y contenedores
especiales. -/
def limiteDepositoPortatil : Nat := 10

/-- [LIE 51.6] Límite en vehículos comerciales y contenedores especiales: 200 litros. -/
def limiteDepositoComercial : Nat := 200

/-- [LIE 51.5] [LIE 51.6] La importación de carburante en depósito portátil está exenta hasta el
límite de 10 litros, o de 200 litros si es vehículo comercial. -/
def exentaLaImportacionDeCarburante (litros : Nat) (vehiculoComercial : Bool) : Bool :=
  if vehiculoComercial then litros ≤ limiteDepositoComercial else litros ≤ limiteDepositoPortatil

example : exentaLaImportacionDeCarburante 10 false = true := by decide
example : exentaLaImportacionDeCarburante 11 false = false := by decide
example : exentaLaImportacionDeCarburante 200 true = true := by decide
example : exentaLaImportacionDeCarburante 201 true = false := by decide

/-- [LIE 51.6] El vehículo comercial admite veinte veces más carburante exento que el turismo. -/
theorem el_comercial_admite_veinte_veces_mas :
    limiteDepositoComercial = 20 * limiteDepositoPortatil := by decide

/-- [LIE 52 bis.2] Los vehículos cuyos titulares tienen derecho a la devolución parcial del
gasóleo de uso profesional. -/
inductive VehiculoDeGasoleoProfesional where
  /-- [LIE 52 bis.2.a] Transporte de mercancías por carretera con peso máximo autorizado de 7,5
  toneladas o más. -/
  | mercancias
  /-- [LIE 52 bis.2.b] Transporte de pasajeros en vehículos de las categorías M2 o M3. -/
  | viajeros
  /-- [LIE 52 bis.2.c] Taxis con licencia municipal y aparato taxímetro. -/
  | taxi
  deriving Repr, DecidableEq

/-- [LIE 52 bis.6.a)] Tipo estatal de la devolución: el importe positivo de restar 306 € del tipo
general del epígrafe 1.3 y 48 € del tipo especial. -/
def tipoEstatalDeDevolucion (tipoGeneralDelEpigrafe tipoEspecialDelEpigrafe : Centimos) : Centimos :=
  restarTruncado tipoGeneralDelEpigrafe 30600 + restarTruncado tipoEspecialDelEpigrafe 4800

/-- [LIE 52 bis.6.a)] Tipo estatal de la devolución con los tipos vigentes del epígrafe 1.3: 1 € del
tipo general y 24 € del tipo especial, 25 € por 1.000 litros. -/
def tipoDeDevolucionDelGasoleoProfesional : Centimos :=
  tipoEstatalDeDevolucion (tipoGeneral .unoTres) (tipoEspecial .unoTres)

example : tipoDeDevolucionDelGasoleoProfesional = euros 25 := by decide

/-- [LIE 52 bis.6] Tipo de la devolución vigente: las llamadas «Téngase en cuenta» del art. 52 bis
dejan el tipo del apartado 6 en cero euros del 22 de marzo al 30 de junio de 2026 (art. 39 del
Real Decreto-ley 7/2026), del 1 de julio al 30 de septiembre de 2026 (art. 8 del Real Decreto-ley
18/2026) y del 1 de octubre al 31 de diciembre de 2026 (art. 16 del Real Decreto-ley 25/2026), de
modo que en esos períodos no rige el tipo del apartado 6.a) sino el cero.
Interpretación: `tipoCeroTemporal` vale `true` por defecto porque la fecha de consolidación del
texto cae dentro del período de tipo cero; por eso el valor por defecto es el tipo vigente y no el
meramente estructural del apartado 6.a).
Caso: 20.000 litros de gasóleo de uso profesional devuelven 500 € con el tipo del apartado 6.a) y
0 € con el tipo cero que rige desde el 1 de julio de 2026.
Fuente: LIE art. 52 bis, notas de vigencia de 1/7/2026 (BOE-A-2026-14112#a8), de 1/10/2026
(BOE-A-2026-20265#a1-8) y de 22/3/2026 (BOE-A-2026-6544#a3-11). -/
def tipoDeDevolucionVigente (tipoCeroTemporal : Bool := true) : Centimos :=
  if tipoCeroTemporal then 0 else tipoDeDevolucionDelGasoleoProfesional

example : tipoDeDevolucionVigente = 0 := by decide
example : tipoDeDevolucionVigente false = euros 25 := by decide

/-- [LIE 52 bis.6.c)] Cuantía máxima de la devolución: 50.000 litros por vehículo y año y 5.000
litros por taxi y año. -/
def limiteAnualDeDevolucion : VehiculoDeGasoleoProfesional → Nat
  | .mercancias | .viajeros => 50000
  | .taxi => 5000

/-- [LIE 52 bis.4] [LIE 52 bis.6] Devolución parcial del gasóleo de uso profesional, con el volumen
en miles de litros, el tope anual por vehículo y el tipo vigente de la nota de vigencia del
artículo. -/
def devolucionDelGasoleoProfesional (v : VehiculoDeGasoleoProfesional) (milesDeLitros : Nat)
    (tipoCeroTemporal : Bool := true) : Centimos :=
  tipoDeDevolucionVigente tipoCeroTemporal *
    minCentimos milesDeLitros (limiteAnualDeDevolucion v / 1000)

example : devolucionDelGasoleoProfesional .mercancias 20 (tipoCeroTemporal := false) = euros 500 :=
  by decide
example : devolucionDelGasoleoProfesional .mercancias 50 (tipoCeroTemporal := false) = euros 1250 :=
  by decide
example : devolucionDelGasoleoProfesional .mercancias 60 (tipoCeroTemporal := false) = euros 1250 :=
  by decide
example : devolucionDelGasoleoProfesional .taxi 5 (tipoCeroTemporal := false) = euros 125 := by decide
example : devolucionDelGasoleoProfesional .taxi 8 (tipoCeroTemporal := false) = euros 125 := by decide
example : devolucionDelGasoleoProfesional .mercancias 20 = 0 := by decide
example : devolucionDelGasoleoProfesional .taxi 5 = 0 := by decide

/-- [LIE 52 bis.6] Con el tipo cero de 2026 la devolución se anula cualquiera que sea el volumen: los
500 € que devolverían 20.000 litros con el tipo del apartado 6.a) quedan en nada. -/
theorem el_tipo_cero_de_2026_anula_la_devolucion :
    devolucionDelGasoleoProfesional .mercancias 20 = 0 ∧
      devolucionDelGasoleoProfesional .mercancias 20 (tipoCeroTemporal := false) = euros 500 :=
  by decide

/-- [LIE 52 bis.6.c)] Por encima del tope anual la devolución ya no crece: 60.000 litros de un
camión devuelven lo mismo que 50.000. -/
theorem el_tope_anual_corta_la_devolucion (milesDeLitros : Nat) (h : 50 < milesDeLitros) :
    devolucionDelGasoleoProfesional .mercancias milesDeLitros (tipoCeroTemporal := false) =
      devolucionDelGasoleoProfesional .mercancias 50 (tipoCeroTemporal := false) := by
  unfold devolucionDelGasoleoProfesional tipoDeDevolucionVigente
  have hmin : minCentimos milesDeLitros 50 = 50 := Nat.min_eq_right (Nat.le_of_lt h)
  rw [show limiteAnualDeDevolucion .mercancias / 1000 = 50 from rfl, hmin]
  rfl

/-- [LIE 52 bis.6.c)] El taxi tiene un tope diez veces menor: 5.000 litros frente a 50.000. -/
theorem el_taxi_tiene_el_tope_diez_veces_menor :
    limiteAnualDeDevolucion .taxi * 10 = limiteAnualDeDevolucion .mercancias := by decide

/-- [LIE 52 ter] Tipo de la devolución por el gasóleo empleado en la agricultura y la ganadería:
63,71 € por 1.000 litros. -/
def tipoDeDevolucionDelGasoleoAgricola : Centimos := 6371

/-- [LIE 52 ter] Devolución del gasóleo agrícola, con el volumen en miles de litros: 63,71 € por
cada 1.000 litros efectivamente empleados en la agricultura, horticultura, ganadería y
silvicultura. -/
def devolucionDelGasoleoAgricola (milesDeLitros : Nat) : Centimos :=
  tipoDeDevolucionDelGasoleoAgricola * milesDeLitros

example : devolucionDelGasoleoAgricola 1 = eurosC 63 71 := by decide
example : devolucionDelGasoleoAgricola 100 = euros 6371 := by decide

/-- [LIE 52 bis.6.a)] [LIE 52 ter] El gasóleo agrícola devuelve más por litro que el profesional:
63,71 € frente a 25 € por 1.000 litros. -/
theorem el_gasoleo_agricola_devuelve_mas :
    tipoDeDevolucionDelGasoleoProfesional < tipoDeDevolucionDelGasoleoAgricola := by decide

/-! ## Impuesto sobre las Labores del Tabaco (arts. 56 a 61) -/

/-- [LIE 60.1] Los cuatro epígrafes de las labores del tabaco. -/
inductive EpigrafeTabaco where
  /-- [LIE 60.1, epígrafe 1] Cigarros y cigarritos. -/
  | cigarros
  /-- [LIE 60.1, epígrafe 2] Cigarrillos. -/
  | cigarrillos
  /-- [LIE 60.1, epígrafe 3] Picadura para liar. -/
  | picadura
  /-- [LIE 60.1, epígrafe 4] Las demás labores del tabaco. -/
  | demasLabores
  deriving Repr, DecidableEq

/-- [LIE 60.1] Tipo proporcional de cada epígrafe, en puntos básicos: 15,8 % para cigarros y
cigarritos, 48,5 % para cigarrillos, 37,68 % para picadura y 34 % para las demás labores. -/
def tipoProporcionalTabaco : EpigrafeTabaco → PuntosBasicos
  | .cigarros => 1580
  | .cigarrillos => 4850
  | .picadura => 3768
  | .demasLabores => 3400

/-- [LIE 60.1] Tipo específico de cada epígrafe: 33,50 € por cada 1.000 cigarrillos y 33,40 € por
kilogramo de picadura. Cigarros y demás labores no tienen tipo específico. -/
def tipoEspecificoTabaco : EpigrafeTabaco → Centimos
  | .cigarrillos => 3350
  | .picadura => 3340
  | .cigarros | .demasLabores => 0

/-- [LIE 60.1] Tipo único mínimo de cada epígrafe: 47 € por cada 1.000 cigarros o cigarritos, 150 €
por cada 1.000 cigarrillos, 112,50 € por kilogramo de picadura y 30 € por kilogramo de las demás
labores. -/
def tipoMinimoTabaco : EpigrafeTabaco → Centimos
  | .cigarros => 4700
  | .cigarrillos => 15000
  | .picadura => 11250
  | .demasLabores => 3000

/-- [LIE 60.1] Cuota de las labores del tabaco: el tipo proporcional sobre el precio de venta al
público más el tipo específico, con el tipo único como mínimo. El precio se recibe en céntimos de
la unidad de medida del epígrafe (1.000 cigarros, 1.000 cigarrillos o un kilogramo). -/
def cuotaTabaco (e : EpigrafeTabaco) (precioDeVentaAlPublico : Centimos) : Centimos :=
  maxCentimos
    (aplicarPuntosBasicos precioDeVentaAlPublico (tipoProporcionalTabaco e) + tipoEspecificoTabaco e)
    (tipoMinimoTabaco e)

example : cuotaTabaco .cigarrillos 25000 = 15475 := by decide
example : cuotaTabaco .cigarrillos 15000 = 15000 := by decide
example : cuotaTabaco .cigarrillos 0 = 15000 := by decide
example : cuotaTabaco .cigarros 50000 = 7900 := by decide
example : cuotaTabaco .cigarros 20000 = 4700 := by decide
example : cuotaTabaco .picadura 40000 = 18412 := by decide
example : cuotaTabaco .picadura 5000 = 11250 := by decide
example : cuotaTabaco .demasLabores 10000 = 3400 := by decide
example : cuotaTabaco .demasLabores 5000 = 3000 := by decide

/-- [LIE 60.1, epígrafe 2] Un precio de venta al público de 5 € por cajetilla de 20 cigarrillos
(250 € por 1.000) da 154,75 € por 1.000 cigarrillos: 48,5 % proporcional más 33,50 €
específicos. -/
theorem los_cigarrillos_a_5_euros :
    cuotaTabaco .cigarrillos 25000 = eurosC 154 75 := by decide

/-- [LIE 60.1, epígrafe 2] Con 3 € por cajetilla (150 € por 1.000) la cuota proporcional más la
específica no llega a 150 €, de modo que se aplica el tipo único mínimo. -/
theorem el_tipo_unico_de_los_cigarrillos_es_150 :
    cuotaTabaco .cigarrillos 15000 = tipoMinimoTabaco .cigarrillos := by decide

/-- [LIE 60.1] A precio de venta al público cero la cuota es el tipo único mínimo en todos los
epígrafes. -/
theorem a_precio_cero_manda_el_tipo_unico (e : EpigrafeTabaco) :
    cuotaTabaco e 0 = tipoMinimoTabaco e := by
  cases e <;> decide

/-- [LIE 60.1] La cuota del tabaco nunca baja del tipo único mínimo. -/
theorem la_cuota_del_tabaco_respeta_el_minimo (e : EpigrafeTabaco)
    (precioDeVentaAlPublico : Centimos) :
    tipoMinimoTabaco e ≤ cuotaTabaco e precioDeVentaAlPublico := by
  unfold cuotaTabaco
  exact le_maxCentimos_der _ _

/-- [LIE 60.1, epígrafe 1] El mínimo de los cigarros (47 € por 1.000) es menor que el de los
cigarrillos (150 €): el legislador grava más el producto popular. -/
theorem el_minimo_de_los_cigarros_es_menor :
    tipoMinimoTabaco .cigarros < tipoMinimoTabaco .cigarrillos := by decide

/-! ## Líquidos para cigarrillos electrónicos (arts. 64 a 64 decies) -/

/-- [LIE 64.1] [LIE 64.2] [LIE 64.4] [LIE 64.5] Los productos objeto del impuesto. -/
inductive ProductoDeNicotina where
  /-- [LIE 64 septies, epígrafe 1] Líquido para cigarrillos electrónicos sin nicotina o con 15
  miligramos o menos por mililitro. -/
  | liquidoHasta15mg
  /-- [LIE 64 septies, epígrafe 2] Líquido para cigarrillos electrónicos con más de 15 miligramos
  de nicotina por mililitro. -/
  | liquidoMasDe15mg
  /-- [LIE 64 septies, epígrafe 3] Bolsas de nicotina. -/
  | bolsasDeNicotina
  /-- [LIE 64 septies, epígrafe 4] Otros productos de nicotina. -/
  | otrosProductos
  deriving Repr, DecidableEq

/-- [LIE 64 septies] Tipo de cada producto: 0,15 € por mililitro de líquido con 15 mg o menos de
nicotina, 0,20 € por mililitro si supera 15 mg, y 0,10 € por gramo de bolsas y de otros productos
de nicotina. En céntimos por mililitro o por gramo. -/
def tipoLiquidos : ProductoDeNicotina → Centimos
  | .liquidoHasta15mg => 15
  | .liquidoMasDe15mg => 20
  | .bolsasDeNicotina => 10
  | .otrosProductos => 10

/-- [LIE 64 septies, epígrafe 2] El umbral de nicotina que separa los dos tipos del líquido: 15
miligramos por mililitro. -/
def umbralDeNicotina : Nat := 15

/-- [LIE 64 septies] Epígrafe del líquido según su concentración de nicotina: hasta 15 mg/ml es el
epígrafe 1 y por encima, el 2. -/
def epigrafeDelLiquido (mgDeNicotinaPorMl : Nat) : ProductoDeNicotina :=
  if mgDeNicotinaPorMl ≤ umbralDeNicotina then .liquidoHasta15mg else .liquidoMasDe15mg

example : epigrafeDelLiquido 15 = .liquidoHasta15mg := by decide
example : epigrafeDelLiquido 16 = .liquidoMasDe15mg := by decide
example : epigrafeDelLiquido 0 = .liquidoHasta15mg := by decide
example : tipoLiquidos .liquidoMasDe15mg = 20 := by decide

/-- [LIE 64 septies] Cuota del impuesto, con la cantidad en mililitros o en gramos según el
producto. -/
def cuotaLiquidos (p : ProductoDeNicotina) (cantidad : Nat) : Centimos := tipoLiquidos p * cantidad

example : cuotaLiquidos .liquidoHasta15mg 10 = euros 1 + 50 := by decide
example : cuotaLiquidos .liquidoMasDe15mg 10 = euros 2 := by decide
example : cuotaLiquidos .bolsasDeNicotina 100 = euros 10 := by decide

/-- [LIE 64 septies] El líquido con más de 15 mg/ml paga un tercio más por mililitro que el que no
supera el umbral. -/
theorem el_liquido_fuerte_paga_mas :
    3 * tipoLiquidos .liquidoHasta15mg = 2 * tipoLiquidos .liquidoMasDe15mg + 5 := by decide

/-- [LIE 64 octies.1.a)] Datos de la franquicia de los viajeros para los productos de nicotina. -/
structure EquipajeDeNicotina where
  /-- Edad del viajero en años. -/
  edad : Nat := 0
  /-- Mililitros de líquido para cigarrillos electrónicos. -/
  mililitros : Nat := 0
  /-- Unidades de bolsas de nicotina. -/
  unidadesDeBolsas : Nat := 0
  /-- Gramos de otros productos de nicotina. -/
  gramosDeOtrosProductos : Nat := 0
  deriving Repr, DecidableEq

/-- [LIE 64 octies.1.a)] La importación o introducción en el equipaje personal está exenta si el
viajero es mayor de diecisiete años y no supera 20 mililitros de líquido, 200 unidades de bolsas de
nicotina ni 200 gramos de otros productos de nicotina. -/
def exentaLaImportacionDeNicotina (e : EquipajeDeNicotina) : Bool :=
  e.edad > 17 && e.mililitros ≤ 20 && e.unidadesDeBolsas ≤ 200 && e.gramosDeOtrosProductos ≤ 200

example : exentaLaImportacionDeNicotina { edad := 18, mililitros := 20 } = true := by decide
example : exentaLaImportacionDeNicotina { edad := 18, mililitros := 21 } = false := by decide
example : exentaLaImportacionDeNicotina { edad := 17, mililitros := 20 } = false := by decide
example : exentaLaImportacionDeNicotina
    { edad := 30, unidadesDeBolsas := 200, gramosDeOtrosProductos := 200 } = true := by decide
example : exentaLaImportacionDeNicotina { edad := 30, unidadesDeBolsas := 201 } = false := by decide

/-- [LIE 64 octies.1.a)] El límite de líquido de la franquicia es de 20 mililitros: 100 vapeos de
0,2 ml. -/
theorem la_franquicia_de_liquido_son_20_mililitros :
    exentaLaImportacionDeNicotina { edad := 30, mililitros := 21 } = false := by decide


/-! ## IEDMT: hecho imponible y no sujeción (art. 65) -/

/-- [LIE 65.1] Las clases de medio de transporte que el art. 65 distingue a efectos del hecho
imponible y del art. 70.1 a efectos de epígrafe. -/
inductive ClaseMedioTransporte where
  /-- [LIE 65.1.a)] Vehículo automóvil de turismo. -/
  | turismo
  /-- [LIE 65.1.a.1.º] Vehículo de la categoría N1. -/
  | camionN1
  /-- [LIE 65.1.a.1.º] Vehículo de las categorías N2 o N3. -/
  | camionN2N3
  /-- [LIE 65.1.a.1.º] Vehículo de las categorías N2 o N3 acondicionado como vivienda. -/
  | comoVivienda
  /-- [LIE 70.1, epígrafe 4.º.d)] Vehículo tipo «quad». -/
  | quad
  /-- [LIE 65.1.a.5.º] Motocicleta o vehículo de tres ruedas que no sea cuatriciclo. -/
  | motocicleta
  /-- [LIE 65.1.b)] Moto náutica (sujeta cualquiera que sea su eslora). -/
  | motoNautica
  /-- [LIE 65.1.b)] Embarcación o buque de recreo o de deportes náuticos. -/
  | embarcacion
  /-- [LIE 65.1.c)] Avión, avioneta o demás aeronaves. -/
  | aeronave
  /-- [LIE 65.1.a.4.º] Ciclomotor de dos o tres ruedas y cuadriciclo ligero. -/
  | ciclomotor
  /-- [LIE 65.1.a.2.º] Vehículo de las categorías M2 o M3. -/
  | autobusM2M3
  /-- [LIE 65.1.a.2.º] Tranvía. -/
  | tranvia
  /-- [LIE 65.1.a.6.º] Vehículo para personas con movilidad reducida. -/
  | paraMovilidadReducida
  /-- [LIE 65.1.a.9.º] [LIE 65.1.a.10.º] Vehículo de las Fuerzas Armadas o de los cuerpos de
  seguridad, ambulancia o de vigilancia y socorro. -/
  | deServicioPublico
  /-- [LIE 65.1.a.3.º] Vehículo de exclusiva aplicación industrial, comercial, agraria, clínica o
  científica, homologado. -/
  | deAplicacionExclusiva
  deriving Repr, DecidableEq

/-- [LIE 65.1] Los datos del medio de transporte que deciden la sujeción y el epígrafe. -/
structure MedioTransporte where
  /-- Clase del medio de transporte. -/
  clase : ClaseMedioTransporte := .turismo
  /-- Emisiones oficiales de CO₂ en gramos por kilómetro; `none` si no se acreditan. -/
  emisiones : Option Nat := none
  /-- El vehículo tiene un solo motor que no sea de combustión interna ([LIE 70.1, epígrafe 1.º.b)]). -/
  electricoPuro : Bool := false
  /-- Potencia CEE en kilovatios. -/
  potenciaCEE : Nat := 0
  /-- Relación potencia/masa en centésimas de kW/kg (0,66 se escribe 66). -/
  relacionPotenciaMasa : Nat := 0
  /-- Cilindrada en centímetros cúbicos. -/
  cilindrada : Nat := 0
  /-- Eslora en metros enteros. -/
  esloraMetros : Nat := 0
  /-- Peso máximo al despegue en kilogramos. -/
  pesoMaximoDespegue : Nat := 0
  /-- Plazas homologadas, incluida la del conductor. -/
  plazas : Nat := 5
  /-- El vehículo está acondicionado para ser utilizado como vivienda ([LIE 66.5.b)]). -/
  comoVivienda : Bool := false
  /-- Es autocaravana ([LIE 66.5.a)]). -/
  autocaravana : Bool := false
  /-- El vehículo N1 se afecta significativamente a una actividad económica ([LIE 65.1.a.1.º]). -/
  afectoSignificativamente : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 65.1.a.1.º] Vehículo de las categorías N1 a N3: no está sujeto, salvo el N1 que no se
afecta significativamente a una actividad económica y salvo que se acondicione como vivienda. -/
def sujetoCamion (m : MedioTransporte) : Bool :=
  match m.clase with
  | .camionN1 => !m.afectoSignificativamente
  | .camionN2N3 => false
  | .comoVivienda => true
  | _ => false

/-- [LIE 65.1] La primera matriculación definitiva en España está sujeta cuando el medio de
transporte es un turismo, un «quad», una moto náutica, una motocicleta de más de 250 cm³ o de más
de 16 kW, una embarcación de más de ocho metros de eslora o una aeronave de más de 1.550 kilogramos
de peso máximo al despegue. -/
def sujetoAIedmt (m : MedioTransporte) : Bool :=
  match m.clase with
  | .turismo => true
  | .camionN1 | .camionN2N3 | .comoVivienda => sujetoCamion m
  | .quad | .motoNautica => true
  | .motocicleta => m.cilindrada > 250 || m.potenciaCEE > 16
  | .embarcacion => m.esloraMetros > 8
  | .aeronave => m.pesoMaximoDespegue > 1550
  | .ciclomotor | .autobusM2M3 | .tranvia | .paraMovilidadReducida | .deServicioPublico
  | .deAplicacionExclusiva => false

example : sujetoAIedmt { } = true := by decide
example : sujetoAIedmt { clase := .embarcacion, esloraMetros := 8 } = false := by decide
example : sujetoAIedmt { clase := .embarcacion, esloraMetros := 9 } = true := by decide
example : sujetoAIedmt { clase := .motoNautica, esloraMetros := 3 } = true := by decide
example : sujetoAIedmt { clase := .aeronave, pesoMaximoDespegue := 1550 } = false := by decide
example : sujetoAIedmt { clase := .aeronave, pesoMaximoDespegue := 1600 } = true := by decide
example : sujetoAIedmt { clase := .motocicleta, cilindrada := 250 } = false := by decide
example : sujetoAIedmt { clase := .motocicleta, cilindrada := 251 } = true := by decide
example : sujetoAIedmt { clase := .motocicleta, potenciaCEE := 16 } = false := by decide
example : sujetoAIedmt { clase := .motocicleta, potenciaCEE := 17 } = true := by decide
example : sujetoAIedmt { clase := .ciclomotor } = false := by decide
example : sujetoAIedmt { clase := .autobusM2M3 } = false := by decide
example : sujetoAIedmt { clase := .paraMovilidadReducida } = false := by decide
example : sujetoAIedmt { clase := .camionN1, afectoSignificativamente := true } = false := by decide
example : sujetoAIedmt { clase := .camionN1 } = true := by decide
example : sujetoAIedmt { clase := .camionN2N3 } = false := by decide
example : sujetoAIedmt { clase := .comoVivienda } = true := by decide

/-- [LIE 65.1.a.5.º] La motocicleta de 250 cm³ o menos no está sujeta: el umbral es «no exceda
de 250 centímetros cúbicos». -/
theorem la_moto_de_250_no_esta_sujeta :
    sujetoAIedmt { clase := .motocicleta, cilindrada := 250 } = false := by decide

/-- [LIE 65.1.b)] La moto náutica está sujeta cualquiera que sea su eslora; una embarcación de la
misma eslora no lo está. -/
theorem la_moto_nautica_esta_sujeta_siempre (eslora : Nat) :
    sujetoAIedmt { clase := .motoNautica, esloraMetros := eslora } = true := by
  simp [sujetoAIedmt]

/-- [LIE 65.1.a.1.º] El camión N2 o N3 no está sujeto, pero sí lo está cuando se acondiciona como
vivienda. -/
theorem el_camion_vivienda_vuelve_a_estar_sujeto :
    sujetoAIedmt { clase := .camionN2N3 } = false ∧ sujetoAIedmt { clase := .comoVivienda } = true :=
  by decide

/-- [LIE 65.1.d)] Plazo para solicitar la matriculación definitiva desde el inicio de la utilización
en España: treinta días, que pasan a sesenta si el medio se trae por traslado de la residencia
habitual. -/
def plazoDeMatriculacion (trasladoDeResidencia : Bool) : Nat :=
  if trasladoDeResidencia then 60 else 30

example : plazoDeMatriculacion false = 30 := by decide
example : plazoDeMatriculacion true = 60 := by decide

/-- [LIE 65.1.d)] Sin traslado de residencia el plazo es de treinta días, no de sesenta. -/
theorem sin_traslado_el_plazo_es_de_30_dias :
    plazoDeMatriculacion false = 30 := by decide

/-- [LIE 65.3] Plazo durante el cual la modificación de las circunstancias obliga a autoliquidar:
cuatro años, que se reducen a dos si la matriculación estuvo exenta por autoescuela o alquiler
([LIE 66.1.b)] y [LIE 66.1.c)]). -/
def aniosParaAutoliquidar (exentaPorAutoescuelaOAlquiler : Bool) : Nat :=
  if exentaPorAutoescuelaOAlquiler then 2 else 4

example : aniosParaAutoliquidar true = 2 := by decide
example : aniosParaAutoliquidar false = 4 := by decide

/-- [LIE 65.3] La exención de autoescuela o de alquiler acorta a dos años el plazo para
autoliquidar; la de taxi no lo acorta. -/
theorem la_autoescuela_acorta_el_plazo :
    aniosParaAutoliquidar true < aniosParaAutoliquidar false := by decide

/-! ## IEDMT: epígrafes y tipos (art. 70) -/

/-- [LIE 70.1] Los nueve epígrafes del impuesto. -/
inductive EpigrafeIedmt where
  /-- [LIE 70.1, epígrafe 1.º] Vehículos de 120 g/km o menos y vehículos de un solo motor no de
  combustión interna. -/
  | uno
  /-- [LIE 70.1, epígrafe 2.º] Vehículos de más de 120 y menos de 160 g/km. -/
  | dos
  /-- [LIE 70.1, epígrafe 3.º] Vehículos de 160 g/km o más y menos de 200 g/km. -/
  | tres
  /-- [LIE 70.1, epígrafe 4.º] Vehículos de 200 g/km o más, emisiones no acreditadas, vehículos
  N2 y N3 acondicionados como vivienda, «quad» y motos náuticas. -/
  | cuatro
  /-- [LIE 70.1, epígrafe 5.º] Embarcaciones y aeronaves y vehículos no comprendidos en otro
  epígrafe. -/
  | cinco
  /-- [LIE 70.1, epígrafe 6.º] Motocicletas de 100 g/km o menos. -/
  | seis
  /-- [LIE 70.1, epígrafe 7.º] Motocicletas de más de 100 y hasta 120 g/km. -/
  | siete
  /-- [LIE 70.1, epígrafe 8.º] Motocicletas de más de 120 y menos de 140 g/km. -/
  | ocho
  /-- [LIE 70.1, epígrafe 9.º] Motocicletas de 140 g/km o más, sin emisiones acreditadas o de
  potencia CEE de 74 kW o más con relación potencia/masa de 0,66 kW/kg o más. -/
  | nueve
  deriving Repr, DecidableEq

/-- [LIE 70.1, epígrafe 9.º.c)] Potencia CEE a partir de la cual la motocicleta va al epígrafe 9.º: 74 kW. -/
def potenciaDeMotocicletaDelEpigrafeNueve : Nat := 74

/-- [LIE 70.1, epígrafe 9.º.c)] Relación potencia/masa a partir de la cual la motocicleta va al epígrafe 9.º:
0,66 kW/kg, en centésimas. -/
def relacionPotenciaMasaDelEpigrafeNueve : Nat := 66

/-- [LIE 70.1] Epígrafe de la motocicleta: manda la potencia cuando alcanza 74 kW con 0,66 kW/kg,
y en los demás casos las emisiones por los tramos de 100, 120 y 140 g/km; sin emisiones
acreditadas, epígrafe 9.º. -/
def epigrafeDeLaMotocicleta (m : MedioTransporte) (c : Criterios := {}) : EpigrafeIedmt :=
  if m.potenciaCEE ≥ potenciaDeMotocicletaDelEpigrafeNueve &&
      m.relacionPotenciaMasa ≥ relacionPotenciaMasaDelEpigrafeNueve then
    if c.motoElectricaPotenteVaAlEpigrafePrimero && m.electricoPuro then .uno else .nueve
  else
    match m.emisiones with
    | none => .nueve
    | some e =>
      if e ≤ 100 then .seis
      else if e ≤ 120 then .siete
      else if e < 140 then .ocho
      else .nueve

/-- [LIE 70.1] Epígrafe de los vehículos que no son motocicletas: los «quad», las motos náuticas y
los N2 y N3 acondicionados como vivienda van al 4.º; las embarcaciones y aeronaves al 5.º; y los
turismos, por sus emisiones, a los epígrafes 1.º a 4.º, con las emisiones no acreditadas en el
4.º. -/
def epigrafeDelVehiculo (m : MedioTransporte) : EpigrafeIedmt :=
  match m.clase with
  | .quad | .motoNautica | .comoVivienda => .cuatro
  | .embarcacion | .aeronave => .cinco
  | .motocicleta => .nueve
  | _ =>
    if m.electricoPuro then .uno
    else
      match m.emisiones with
      | none => .cuatro
      | some e =>
        if e ≤ 120 then .uno
        else if e < 160 then .dos
        else if e < 200 then .tres
        else .cuatro

/-- [LIE 70.1] Epígrafe del medio de transporte. -/
def epigrafeDe (m : MedioTransporte) (c : Criterios := {}) : EpigrafeIedmt :=
  match m.clase with
  | .motocicleta => epigrafeDeLaMotocicleta m c
  | _ => epigrafeDelVehiculo m

example : epigrafeDe { emisiones := some 110 } = .uno := by decide
example : epigrafeDe { emisiones := some 120 } = .uno := by decide
example : epigrafeDe { emisiones := some 121 } = .dos := by decide
example : epigrafeDe { emisiones := some 159 } = .dos := by decide
example : epigrafeDe { emisiones := some 160 } = .tres := by decide
example : epigrafeDe { emisiones := some 199 } = .tres := by decide
example : epigrafeDe { emisiones := some 200 } = .cuatro := by decide
example : epigrafeDe { emisiones := some 350 } = .cuatro := by decide
example : epigrafeDe { } = .cuatro := by decide
example : epigrafeDe { electricoPuro := true, emisiones := some 130 } = .uno := by decide
example : epigrafeDe { clase := .quad, emisiones := some 110 } = .cuatro := by decide
example : epigrafeDe { clase := .motoNautica } = .cuatro := by decide
example : epigrafeDe { clase := .embarcacion, esloraMetros := 12 } = .cinco := by decide
example : epigrafeDe { clase := .aeronave, pesoMaximoDespegue := 2000 } = .cinco := by decide
example : epigrafeDe { clase := .motocicleta, emisiones := some 100 } = .seis := by decide
example : epigrafeDe { clase := .motocicleta, emisiones := some 101 } = .siete := by decide
example : epigrafeDe { clase := .motocicleta, emisiones := some 120 } = .siete := by decide
example : epigrafeDe { clase := .motocicleta, emisiones := some 121 } = .ocho := by decide
example : epigrafeDe { clase := .motocicleta, emisiones := some 139 } = .ocho := by decide
example : epigrafeDe { clase := .motocicleta, emisiones := some 140 } = .nueve := by decide
example : epigrafeDe { clase := .motocicleta } = .nueve := by decide
example : epigrafeDe { clase := .motocicleta, potenciaCEE := 74, relacionPotenciaMasa := 66 } =
    .nueve := by decide
example : epigrafeDe
    { clase := .motocicleta, potenciaCEE := 73, relacionPotenciaMasa := 66,
      emisiones := some 90 } = .seis := by decide

/-- [LIE 70.1, epígrafe 1.º.a)] El umbral de 120 g/km es el que separa el epígrafe 1.º del 2.º: 120 g/km paga
0 % y 121 g/km paga 4,75 %. -/
theorem el_umbral_de_120_gramos :
    epigrafeDe { emisiones := some 120 } = .uno ∧ epigrafeDe { emisiones := some 121 } = .dos :=
  by decide

/-- [LIE 70.1] El umbral de 160 g/km separa el epígrafe 2.º del 3.º y el de 200 g/km el 3.º del
4.º. -/
theorem los_umbrales_de_160_y_200_gramos :
    epigrafeDe { emisiones := some 159 } = .dos ∧ epigrafeDe { emisiones := some 160 } = .tres ∧
      epigrafeDe { emisiones := some 199 } = .tres ∧ epigrafeDe { emisiones := some 200 } =
        .cuatro := by decide

/-- [LIE 70.1, epígrafe 1.º.b)] El vehículo eléctrico puro va al epígrafe 1.º aunque sus emisiones declaradas
sean altas: su tipo es cero. -/
theorem el_electrico_puro_va_al_epigrafe_uno (emisiones : Option Nat) :
    epigrafeDe { electricoPuro := true, emisiones := emisiones } = .uno := by
  unfold epigrafeDe epigrafeDelVehiculo
  simp

/-- [LIE 70.1, epígrafe 1.º.a)] El «quad» está excluido del epígrafe 1.º aunque tenga 110 g/km: va
al 4.º. -/
theorem el_quad_no_se_beneficia_del_epigrafe_uno :
    epigrafeDe { clase := .quad, emisiones := some 110 } = .cuatro := by decide

/-- [LIE 70.1, epígrafe 2.º] La motocicleta también está excluida del epígrafe 2.º: sus tramos son
los de los epígrafes 6.º a 9.º -/
theorem la_moto_no_usa_los_epigrafes_de_turismo :
    epigrafeDe { clase := .motocicleta, emisiones := some 130 } = .ocho := by decide

/-- [LIE 70.1, epígrafe 9.º.c)] Con 74 kW y 0,66 kW/kg la motocicleta va al epígrafe 9.º aunque
declare 60 g/km. -/
theorem la_moto_potente_ignora_sus_emisiones :
    epigrafeDe
    { clase := .motocicleta, emisiones := some 60, potenciaCEE := 74,
      relacionPotenciaMasa := 66 } = .nueve := by decide

/-- Territorio a efectos de los tipos del [LIE 70.2]. -/
inductive TerritorioIedmt where
  /-- [LIE 70.2.b)] Península e Illes Balears. -/
  | peninsulaYBaleares
  /-- [LIE 70.2.b)] Canarias. -/
  | canarias
  /-- [LIE 70.2.c)] Ceuta y Melilla. -/
  | ceutaYMelilla
  deriving Repr, DecidableEq

/-- [LIE 70.2.b)] Tipos de la península e Illes Balears, en puntos básicos: 0 % para los epígrafes
1.º y 6.º, 4,75 % para el 2.º y el 7.º, 9,75 % para el 3.º y el 8.º, 14,75 % para el 4.º y el 9.º y
12 % para el 5.º. -/
def tipoEnPeninsula : EpigrafeIedmt → PuntosBasicos
  | .uno | .seis => 0
  | .dos | .siete => 475
  | .tres | .ocho => 975
  | .cuatro | .nueve => 1475
  | .cinco => 1200

/-- [LIE 70.2.b)] Tipos de Canarias, en puntos básicos: un punto menos que en la península en todos
los epígrafes que tributan. -/
def tipoEnCanarias : EpigrafeIedmt → PuntosBasicos
  | .uno | .seis => 0
  | .dos | .siete => 375
  | .tres | .ocho => 875
  | .cuatro | .nueve => 1375
  | .cinco => 1100

/-- [LIE 70.2] Tipo del IEDMT según el epígrafe y el territorio: los de la península e Illes
Balears, un punto menos en Canarias y cero en Ceuta y Melilla. -/
def tipoIedmt (e : EpigrafeIedmt) (t : TerritorioIedmt) : PuntosBasicos :=
  match t with
  | .peninsulaYBaleares => tipoEnPeninsula e
  | .canarias => tipoEnCanarias e
  | .ceutaYMelilla => 0

example : tipoIedmt .uno .peninsulaYBaleares = 0 := by decide
example : tipoIedmt .dos .peninsulaYBaleares = 475 := by decide
example : tipoIedmt .tres .peninsulaYBaleares = 975 := by decide
example : tipoIedmt .cuatro .peninsulaYBaleares = 1475 := by decide
example : tipoIedmt .cinco .peninsulaYBaleares = 1200 := by decide
example : tipoIedmt .seis .peninsulaYBaleares = 0 := by decide
example : tipoIedmt .siete .peninsulaYBaleares = 475 := by decide
example : tipoIedmt .ocho .peninsulaYBaleares = 975 := by decide
example : tipoIedmt .nueve .peninsulaYBaleares = 1475 := by decide
example : tipoIedmt .cuatro .canarias = 1375 := by decide
example : tipoIedmt .cinco .canarias = 1100 := by decide
example : tipoIedmt .cuatro .ceutaYMelilla = 0 := by decide

/-- [LIE 70.2.b)] Canarias grava menos que la península en todos los epígrafes que tributan. -/
theorem canarias_grava_menos (e : EpigrafeIedmt) (h : tipoEnPeninsula e ≠ 0) :
    tipoEnCanarias e < tipoEnPeninsula e := by
  cases e <;> simp_all [tipoEnPeninsula, tipoEnCanarias] <;> decide

/-- [LIE 70.2.c)] En Ceuta y Melilla el tipo es cero en todos los epígrafes. -/
theorem ceuta_y_melilla_no_grava (e : EpigrafeIedmt) : tipoIedmt e .ceutaYMelilla = 0 := by
  simp [tipoIedmt]

/-- [LIE 70.2.b)] El tipo de Canarias nunca supera al de la península: ninguna cuota empeora por
matricular en Canarias. -/
theorem canarias_no_agrava_la_cuota (base : Centimos) (e : EpigrafeIedmt) :
    aplicarPuntosBasicos base (tipoEnCanarias e) ≤ aplicarPuntosBasicos base (tipoEnPeninsula e) := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base (by cases e <;> decide))

/-- [LIE 70.4] Tramo de años dentro del cual se importa definitivamente en la península o en
Canarias el medio matriculado en Ceuta y Melilla. -/
inductive TramoDeImportacion where
  /-- [LIE 70.4.a)] Dentro del primer año. -/
  | primerAnio
  /-- [LIE 70.4.b)] Dentro del segundo año. -/
  | segundoAnio
  /-- [LIE 70.4.c)] Dentro del tercer o cuarto año. -/
  | tercerOCuartoAnio
  deriving Repr, DecidableEq

/-- [LIE 70.4] Coeficientes aplicables: 1,00, 0,67 y 0,42 según el tramo. -/
def coeficienteDeImportacion : TramoDeImportacion → PuntosBasicos
  | .primerAnio => 10000
  | .segundoAnio => 6700
  | .tercerOCuartoAnio => 4200

example : coeficienteDeImportacion .primerAnio = 10000 := by decide
example : coeficienteDeImportacion .segundoAnio = 6700 := by decide
example : coeficienteDeImportacion .tercerOCuartoAnio = 4200 := by decide

/-- [LIE 70.4] Tipo aplicable al medio matriculado en Ceuta y Melilla que se importa
definitivamente en la península o en Canarias: el del territorio de destino multiplicado por el
coeficiente del tramo. -/
def tipoTrasImportacion (e : EpigrafeIedmt) (t : TerritorioIedmt) (tramo : TramoDeImportacion) :
    PuntosBasicos :=
  aplicarPuntosBasicos (tipoIedmt e t) (coeficienteDeImportacion tramo)

example : tipoTrasImportacion .cuatro .peninsulaYBaleares .segundoAnio = 988 := by decide
example : tipoTrasImportacion .cuatro .peninsulaYBaleares .tercerOCuartoAnio = 619 := by decide
example : tipoTrasImportacion .cuatro .peninsulaYBaleares .primerAnio = 1475 := by decide

/-- [LIE 70.4] El coeficiente del segundo año es menor que el del primero, y el del tercero o
cuarto menor que el del segundo: el tipo baja con el tiempo. -/
theorem el_coeficiente_baja_con_los_anios :
    coeficienteDeImportacion .tercerOCuartoAnio < coeficienteDeImportacion .segundoAnio ∧
      coeficienteDeImportacion .segundoAnio < coeficienteDeImportacion .primerAnio := by decide

/-! ## IEDMT: exenciones y reducciones de la base (art. 66) -/

/-- [LIE 66.1] Las exenciones del impuesto. -/
inductive ExencionIedmt where
  /-- [LIE 66.1.a)] Vehículos automóviles considerados taxis, autotaxis o autoturismos. -/
  | taxi
  /-- [LIE 66.1.b)] Vehículos afectos a la enseñanza de conductores mediante contraprestación. -/
  | autoescuela
  /-- [LIE 66.1.c)] Vehículos afectos a actividades de alquiler. -/
  | alquiler
  /-- [LIE 66.1.d)] Vehículos matriculados a nombre de personas con discapacidad para su uso
  exclusivo. -/
  | minusvalidos
  /-- [LIE 66.1.e)] Vehículos de matrícula diplomática. -/
  | diplomatica
  /-- [LIE 66.1.f)] Vehículos matriculados en otro Estado miembro puestos a disposición de un
  residente por su relación laboral. -/
  | vehiculoDeEmpresaExtranjera
  /-- [LIE 66.1.g)] Embarcaciones afectas al alquiler. -/
  | embarcacionDeAlquiler
  /-- [LIE 66.1.h)] Embarcaciones de escuelas deportivas náuticas reconocidas oficialmente. -/
  | escuelaNautica
  /-- [LIE 66.1.i)] Embarcaciones impulsadas a remo o pala y veleros de categoría olímpica. -/
  | embarcacionARemo
  /-- [LIE 66.1.j)] Aeronaves matriculadas por el Estado, las Comunidades Autónomas, las
  Corporaciones locales o empresas y organismos públicos. -/
  | aeronavePublica
  /-- [LIE 66.1.k)] Aeronaves de escuelas reconocidas oficialmente de aviación civil. -/
  | escuelaAeronautica
  /-- [LIE 66.1.l)] Aeronaves de empresas de navegación aérea que no sean aviación privada de
  recreo. -/
  | empresaDeNavegacionAerea
  /-- [LIE 66.1.m)] Aeronaves matriculadas para cederse en arrendamiento a empresas de navegación
  aérea. -/
  | aeronaveParaArrendamiento
  /-- [LIE 66.1.n)] Medios de transporte que se matriculan por traslado de la residencia habitual
  desde el extranjero. -/
  | trasladoDeResidencia
  /-- [LIE 66.1.ñ)] Medios alquilados a un proveedor de otro Estado miembro por tres meses o
  menos. -/
  | alquilerTemporal
  deriving Repr, DecidableEq

/-- [LIE 66.1] [LIE 66.2] Datos de la exención. -/
structure DatosDeExencion where
  /-- El medio se afecta efectiva y exclusivamente a la actividad ([LIE 66.1.b)] y [LIE 66.1.c)]). -/
  afectacionExclusiva : Bool := false
  /-- Meses de cesión a la misma persona en doce meses consecutivos ([LIE 66.1.c)]). -/
  mesesDeCesion : Nat := 0
  /-- Años transcurridos desde la matriculación anterior en análogas condiciones
  ([LIE 66.1.d.1.º]). -/
  aniosDesdeLaMatriculacionAnterior : Nat := 0
  /-- La matriculación anterior terminó en siniestro total acreditado ([LIE 66.1.d.1.º]). -/
  siniestroTotalAcreditado : Bool := false
  /-- El vehículo no es objeto de una transmisión posterior por actos «inter vivos» durante los
  cuatro años siguientes a la fecha de su matriculación ([LIE 66.1.d.2.º]); `false` = se transmitió
  dentro de ese plazo. -/
  sinTransmisionEnCuatroAnios : Bool := true
  /-- Hay certificación de la minusvalía o invalidez ([LIE 66.2]). -/
  certificadoDeDiscapacidad : Bool := false
  /-- Certificación del Ministerio de Asuntos Exteriores ([LIE 66.2]). -/
  certificadoDeAsuntosExteriores : Bool := false
  /-- Meses de residencia habitual fuera de España antes del traslado ([LIE 66.1.n.1.º]). -/
  mesesDeResidenciaFuera : Nat := 0
  /-- El vehículo no se destina a uso permanente en España ([LIE 66.1.f.2.º]). -/
  usoNoPermanenteEnEspana : Bool := true
  /-- Reconocimiento previo de la Administración tributaria ([LIE 66.2]). -/
  reconocimientoPrevio : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 66.2] Exenciones cuya aplicación exige reconocimiento previo de la Administración
tributaria: las letras a), b), c), d), f), g), h), k), m) y ñ) del [LIE 66.1]. -/
def exigeReconocimientoPrevio : ExencionIedmt → Bool
  | .taxi | .autoescuela | .alquiler | .minusvalidos | .vehiculoDeEmpresaExtranjera
  | .embarcacionDeAlquiler | .escuelaNautica | .escuelaAeronautica | .aeronaveParaArrendamiento
  | .alquilerTemporal => true
  | .diplomatica | .embarcacionARemo | .aeronavePublica | .empresaDeNavegacionAerea
  | .trasladoDeResidencia => false

/-- [LIE 66.1] Condición sustantiva de cada exención. -/
def cumpleLaCondicionDeLaExencion : ExencionIedmt → DatosDeExencion → Bool
  | .taxi, _ => true
  | .autoescuela, d => d.afectacionExclusiva
  | .alquiler, d => d.afectacionExclusiva && d.mesesDeCesion ≤ 3
  | .minusvalidos, d =>
    d.afectacionExclusiva && d.certificadoDeDiscapacidad && d.sinTransmisionEnCuatroAnios &&
      (d.aniosDesdeLaMatriculacionAnterior ≥ 4 || d.siniestroTotalAcreditado)
  | .diplomatica, d => d.certificadoDeAsuntosExteriores
  | .vehiculoDeEmpresaExtranjera, d => d.usoNoPermanenteEnEspana
  | .embarcacionDeAlquiler, d => d.afectacionExclusiva && d.mesesDeCesion ≤ 3
  | .escuelaNautica, d => d.afectacionExclusiva
  | .embarcacionARemo, _ => true
  | .aeronavePublica, _ => true
  | .escuelaAeronautica, d => d.afectacionExclusiva
  | .empresaDeNavegacionAerea, d => d.afectacionExclusiva
  | .aeronaveParaArrendamiento, d => d.afectacionExclusiva
  | .trasladoDeResidencia, d => d.mesesDeResidenciaFuera ≥ 12
  | .alquilerTemporal, d => d.mesesDeCesion ≤ 3

/-- [LIE 66.1] [LIE 66.2] La exención se aplica si se cumple la condición sustantiva y, cuando la
Ley lo exige, media reconocimiento previo de la Administración tributaria. -/
def exentaIedmt (e : ExencionIedmt) (d : DatosDeExencion) : Bool :=
  (!exigeReconocimientoPrevio e || d.reconocimientoPrevio) && cumpleLaCondicionDeLaExencion e d

example : exentaIedmt .taxi { } = false := by decide
example : exentaIedmt .taxi { reconocimientoPrevio := true } = true := by decide
example : exentaIedmt .alquiler
    { afectacionExclusiva := true, mesesDeCesion := 3,
      reconocimientoPrevio := true } = true := by decide
example : exentaIedmt .alquiler
    { afectacionExclusiva := true, mesesDeCesion := 4,
      reconocimientoPrevio := true } = false := by decide
example : exentaIedmt .embarcacionARemo { } = true := by decide
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true,
      certificadoDeDiscapacidad := true, aniosDesdeLaMatriculacionAnterior := 4,
      reconocimientoPrevio := true } = true := by decide
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true,
      certificadoDeDiscapacidad := true, aniosDesdeLaMatriculacionAnterior := 3,
      reconocimientoPrevio := true } = false := by decide
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true,
      certificadoDeDiscapacidad := true, aniosDesdeLaMatriculacionAnterior := 0,
      siniestroTotalAcreditado := true, reconocimientoPrevio := true } = true := by decide
example : exentaIedmt .minusvalidos
    { afectacionExclusiva := true,
      certificadoDeDiscapacidad := true, aniosDesdeLaMatriculacionAnterior := 4,
      sinTransmisionEnCuatroAnios := false, reconocimientoPrevio := true } = false := by decide

/-- [LIE 66.1.d.2.º] [LIE 65.3] El vehículo matriculado a nombre de un minusválido que se transmite
«inter vivos» a los dos años incumple el requisito del número 2.º, que exige no transmitirlo en los
cuatro años siguientes a la matriculación, y obliga a autoliquidar: el plazo del [LIE 65.3] es de
cuatro años para la letra d) del [LIE 66.1] —solo se reduce a dos para la autoescuela y el
alquiler— y la transmisión a los dos años cae dentro. -/
theorem la_transmision_a_los_dos_anios_obliga_a_autoliquidar :
    exentaIedmt .minusvalidos
      { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
        aniosDesdeLaMatriculacionAnterior := 4, sinTransmisionEnCuatroAnios := false,
        reconocimientoPrevio := true } = false ∧ 2 < aniosParaAutoliquidar false := by decide

/-- [LIE 66.1.c)] El alquiler cesado por más de tres meses a la misma persona en doce meses
consecutivos no es actividad de alquiler: no hay exención. -/
theorem el_alquiler_largo_no_esta_exento (meses : Nat) (h : 3 < meses)
    (hAfectacion : Bool) :
    exentaIedmt .alquiler
    { afectacionExclusiva := hAfectacion, mesesDeCesion := meses,
      reconocimientoPrevio := true } = false := by
  simp [exentaIedmt, cumpleLaCondicionDeLaExencion, Nat.not_le.mpr h]

/-- [LIE 66.1.d)] La persona con discapacidad no necesita esperar cuatro años si el vehículo
anterior se perdió en siniestro total acreditado. -/
theorem el_siniestro_total_exime_de_la_espera :
    exentaIedmt .minusvalidos
    { afectacionExclusiva := true, certificadoDeDiscapacidad := true,
      aniosDesdeLaMatriculacionAnterior := 0, siniestroTotalAcreditado := true,
      reconocimientoPrevio := true } = true := by decide

/-- [LIE 66.2] Sin reconocimiento previo no hay exención de taxi, aunque el vehículo sea un taxi. -/
theorem el_taxi_sin_reconocimiento_no_esta_exento :
    exentaIedmt .taxi { } = false := by decide

/-- [LIE 66.4] Datos de la familia numerosa a efectos de la reducción del 50 %. -/
structure DatosDeFamiliaNumerosa where
  /-- La familia está calificada de numerosa conforme a la normativa vigente. -/
  calificada : Bool := false
  /-- La matriculación se hace a nombre del padre o de la madre, o de ambos. -/
  aNombreDeLosPadres : Bool := false
  /-- Años transcurridos desde la matriculación de otro vehículo al amparo de esta reducción. -/
  aniosDesdeLaMatriculacionAnterior : Nat := 0
  /-- El vehículo anterior se perdió en siniestro total acreditado. -/
  siniestroTotalAcreditado : Bool := false
  /-- No hay transmisión inter vivos en los cuatro años siguientes. -/
  sinTransmisionEnCuatroAnios : Bool := true
  /-- Hay reconocimiento previo de la Administración tributaria y certificación de familia
  numerosa. -/
  reconocimientoPrevio : Bool := false
  deriving Repr, DecidableEq

/-- [LIE 66.4] Los cinco requisitos de la reducción del 50 %: familia numerosa, matriculación a
nombre de los padres, cuatro años desde la anterior o siniestro total acreditado, no transmitir en
cuatro años y reconocimiento previo con certificación. -/
def cumpleLosRequisitosDeFamiliaNumerosa (d : DatosDeFamiliaNumerosa) : Bool :=
  d.calificada && d.aNombreDeLosPadres &&
    (d.aniosDesdeLaMatriculacionAnterior ≥ 4 || d.siniestroTotalAcreditado) &&
    d.sinTransmisionEnCuatroAnios && d.reconocimientoPrevio

example : cumpleLosRequisitosDeFamiliaNumerosa
    { calificada := true, aNombreDeLosPadres := true,
      aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } = true := by decide
example : cumpleLosRequisitosDeFamiliaNumerosa
    { calificada := true, aNombreDeLosPadres := true,
      aniosDesdeLaMatriculacionAnterior := 3, reconocimientoPrevio := true } = false := by decide
example : cumpleLosRequisitosDeFamiliaNumerosa
    { calificada := true, aNombreDeLosPadres := true,
      aniosDesdeLaMatriculacionAnterior := 0, siniestroTotalAcreditado := true,
      reconocimientoPrevio := true } = true := by decide
example : cumpleLosRequisitosDeFamiliaNumerosa
    { calificada := true, aNombreDeLosPadres := true,
      aniosDesdeLaMatriculacionAnterior := 4, sinTransmisionEnCuatroAnios := false,
      reconocimientoPrevio := true } = false := by decide

/-- [LIE 66.4] Plazas a las que alcanza la reducción: cinco como mínimo y nueve como máximo,
incluida la del conductor. -/
def plazasMinimasDeLaReduccion : Nat := 5

/-- [LIE 66.4] Plazas máximas de la reducción: nueve, incluida la del conductor. -/
def plazasMaximasDeLaReduccion : Nat := 9

/-- [LIE 66.4] Concurrencia de la reducción del 50 %: entre cinco y nueve plazas, incluida la del
conductor, y los requisitos de la familia numerosa. -/
def hayReduccionDeFamiliaNumerosa (m : MedioTransporte) (d : DatosDeFamiliaNumerosa) : Bool :=
  plazasMinimasDeLaReduccion ≤ m.plazas && m.plazas ≤ plazasMaximasDeLaReduccion &&
    cumpleLosRequisitosDeFamiliaNumerosa d

/-- [LIE 66.4] [LIE 66.5] Reducción de la base imponible: 50 % para el vehículo de cinco a nueve
plazas de familia numerosa y 30 % para autocaravanas y vehículos acondicionados como vivienda. -/
def reduccionDeLaBase (m : MedioTransporte) (d : DatosDeFamiliaNumerosa) : PuntosBasicos :=
  if hayReduccionDeFamiliaNumerosa m d then 5000
  else if m.autocaravana || m.comoVivienda then 3000
  else 0

/-- [LIE 66.4] Con entre cinco y nueve plazas y los requisitos cumplidos concurre la reducción. -/
theorem hay_reduccion_si_cumple (m : MedioTransporte) (d : DatosDeFamiliaNumerosa)
    (hMin : plazasMinimasDeLaReduccion ≤ m.plazas) (hMax : m.plazas ≤ plazasMaximasDeLaReduccion)
    (hReq : cumpleLosRequisitosDeFamiliaNumerosa d = true) :
    hayReduccionDeFamiliaNumerosa m d = true := by
  unfold hayReduccionDeFamiliaNumerosa
  rw [decide_eq_true_eq.mpr hMin, decide_eq_true_eq.mpr hMax, hReq]
  rfl

example : reduccionDeLaBase { plazas := 7 }
    { calificada := true, aNombreDeLosPadres := true,
      aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } = 5000 := by decide
example : reduccionDeLaBase { plazas := 4 }
    { calificada := true, aNombreDeLosPadres := true,
      aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } = 0 := by decide
example : reduccionDeLaBase { plazas := 10 }
    { calificada := true, aNombreDeLosPadres := true,
      aniosDesdeLaMatriculacionAnterior := 4, reconocimientoPrevio := true } = 0 := by decide
example : reduccionDeLaBase { autocaravana := true } { } = 3000 := by decide
example : reduccionDeLaBase { comoVivienda := true } { } = 3000 := by decide
example : reduccionDeLaBase { } { } = 0 := by decide

/-- [LIE 66.4] Con familia numerosa y de cinco a nueve plazas la reducción es del 50 %. -/
theorem la_familia_numerosa_reduce_la_mitad (m : MedioTransporte) (d : DatosDeFamiliaNumerosa)
    (hMin : plazasMinimasDeLaReduccion ≤ m.plazas) (hMax : m.plazas ≤ plazasMaximasDeLaReduccion)
    (hRequisitos : cumpleLosRequisitosDeFamiliaNumerosa d = true) :
    reduccionDeLaBase m d = 5000 := by
  unfold reduccionDeLaBase
  rw [ite_eq_left (hay_reduccion_si_cumple m d hMin hMax hRequisitos)]

/-- [LIE 66.4] Con cuatro plazas no hay reducción de familia numerosa, aunque la familia esté
calificada: la Ley exige cinco plazas como mínimo. -/
theorem cuatro_plazas_no_dan_reduccion (d : DatosDeFamiliaNumerosa) :
    reduccionDeLaBase { plazas := 4 } d = 0 := by
  unfold reduccionDeLaBase hayReduccionDeFamiliaNumerosa plazasMinimasDeLaReduccion
  simp

/-! ## IEDMT: base imponible y cuota (arts. 69, 70 bis y 68) -/

/-- [LIE 69.a)] [LIE 69.b)] El medio de transporte es nuevo o usado. -/
inductive EstadoDelMedio where
  /-- [LIE 69.a)] Nuevo: la base es la del Impuesto sobre el Valor Añadido. -/
  | nuevo
  /-- [LIE 69.b)] Usado: la base es el valor de mercado en la fecha del devengo. -/
  | usado
  deriving Repr, DecidableEq

/-- [LIE 69] Base imponible: en los medios nuevos, la base del Impuesto sobre el Valor Añadido; en
los usados, el valor de mercado. -/
def baseImponibleIedmt (estado : EstadoDelMedio) (baseDelIva valorDeMercado : Centimos) : Centimos :=
  match estado with
  | .nuevo => baseDelIva
  | .usado => valorDeMercado

example : baseImponibleIedmt .nuevo (euros 20000) (euros 12000) = euros 20000 := by decide
example : baseImponibleIedmt .usado (euros 20000) (euros 12000) = euros 12000 := by decide

/-- [LIE 66.4] [LIE 69] Base liquidable del IEDMT: la base imponible menos la reducción del
[LIE 66.4] o del [LIE 66.5]. -/
def baseLiquidableIedmt (base : Centimos) (m : MedioTransporte) (d : DatosDeFamiliaNumerosa) :
    Centimos :=
  restarTruncado base (aplicarPuntosBasicos base (reduccionDeLaBase m d))

/-- [LIE 70 bis.1] Cuota del impuesto: el tipo del epígrafe y del territorio aplicado a la base
liquidable. -/
def cuotaIedmt (m : MedioTransporte) (base : Centimos) (t : TerritorioIedmt)
    (d : DatosDeFamiliaNumerosa) (c : Criterios := {}) : Centimos :=
  aplicarPuntosBasicos (baseLiquidableIedmt base m d) (tipoIedmt (epigrafeDe m c) t)

example : cuotaIedmt { emisiones := some 110 } (euros 20000) .peninsulaYBaleares { } = 0 := by decide
example : cuotaIedmt { emisiones := some 130 } (euros 20000) .peninsulaYBaleares { } = euros 950 :=
  by decide
example : cuotaIedmt { emisiones := some 175 } (euros 20000) .peninsulaYBaleares { } = euros 1950 :=
  by decide
example : cuotaIedmt { emisiones := some 210 } (euros 20000) .peninsulaYBaleares { } = euros 2950 :=
  by decide
example : cuotaIedmt { clase := .embarcacion, esloraMetros := 12 } (euros 50000)
    .peninsulaYBaleares { } = euros 6000 := by decide
example : cuotaIedmt { emisiones := some 200 } (euros 20000) .ceutaYMelilla { } = 0 := by decide
example : cuotaIedmt { emisiones := some 200 } (euros 20000) .canarias { } = euros 2750 := by decide

/-- [LIE 70 bis.1] Un turismo de 130 g/km con base de 20.000 € paga 950 €: el 4,75 % del epígrafe
2.º. -/
theorem el_turismo_de_130_gramos_paga_950 :
    cuotaIedmt { emisiones := some 130 } (euros 20000) .peninsulaYBaleares { } = euros 950 := by
  decide

/-- [LIE 70.1, epígrafe 1.º.a)] [LIE 70.2.b)] Un turismo de 120 g/km o menos no paga nada, cualquiera que sea la
base. -/
theorem el_turismo_de_120_gramos_no_paga (base : Centimos) (emisiones : Nat)
    (h : emisiones ≤ 120) :
    cuotaIedmt { emisiones := some emisiones } base .peninsulaYBaleares { } = 0 := by
  have hep : epigrafeDe { emisiones := some emisiones } = .uno := by
    unfold epigrafeDe epigrafeDelVehiculo
    simp [h]
  unfold cuotaIedmt
  rw [hep]
  simp [tipoIedmt, tipoEnPeninsula, aplicarPuntosBasicos]

/-- [LIE 66.4] La familia numerosa de siete plazas paga la mitad: 130 g/km con base de 25.000 €
pasa de 1.187,50 € a 593,75 €. -/
theorem la_familia_numerosa_paga_la_mitad :
    cuotaIedmt { emisiones := some 130, plazas := 7 } (euros 25000) .peninsulaYBaleares
      { calificada := true, aNombreDeLosPadres := true, aniosDesdeLaMatriculacionAnterior := 4,
        reconocimientoPrevio := true } = euros 593 + 75 := by decide

/-- [LIE 70.1, epígrafe 1.º.b)] [LIE 66.4] La motocicleta eléctrica potente paga el 14,75 % del epígrafe 9.º con
la lectura adoptada y nada con la lectura literal del epígrafe 1.º.b. -/
theorem la_moto_electrica_potente_segun_la_lectura :
    cuotaIedmt
    { clase := .motocicleta, electricoPuro := true, potenciaCEE := 80,
      relacionPotenciaMasa := 70, emisiones := some 60 } (euros 10000) .peninsulaYBaleares { } =
        euros 1475 ∧
      cuotaIedmt
    { clase := .motocicleta, electricoPuro := true, potenciaCEE := 80,
        relacionPotenciaMasa := 70, emisiones := some 60 } (euros 10000) .peninsulaYBaleares { }
          { motoElectricaPotenteVaAlEpigrafePrimero := true } = 0 := by
  decide

/-- [LIE 70.2] La cuota no puede subir por matricular en Canarias: el tipo canario es menor o
igual. -/
theorem la_matriculacion_canaria_no_agrava (m : MedioTransporte) (base : Centimos)
    (d : DatosDeFamiliaNumerosa) (c : Criterios) :
    cuotaIedmt m base .canarias d c ≤ cuotaIedmt m base .peninsulaYBaleares d c := by
  unfold cuotaIedmt
  exact canarias_no_agrava_la_cuota _ _

/-- [LIE 68.1] El impuesto se devenga al presentar la solicitud de primera matriculación
definitiva; en el supuesto del [LIE 65.1.d)] se devenga el día siguiente al fin del plazo. -/
def diaDelDevengo (solicitudPresentada : Bool) (plazoVencido : Bool) : Bool :=
  solicitudPresentada || plazoVencido

example : diaDelDevengo false true = true := by decide
example : diaDelDevengo true false = true := by decide
example : diaDelDevengo false false = false := by decide

/-- [LIE 67] Sujetos pasivos del impuesto. -/
inductive SujetoPasivoIedmt where
  /-- [LIE 67.a)] La persona o entidad a cuyo nombre se efectúa la primera matriculación. -/
  | titularDeLaMatriculacion
  /-- [LIE 67.b)] La persona obligada a matricular del [LIE 65.1.d)]. -/
  | obligadoAMatricular
  /-- [LIE 67.c)] La persona a cuyo nombre está matriculado el medio del [LIE 65.3]. -/
  | titularDeLaMatriculaVigente
  deriving Repr, DecidableEq

/-! ## IEDMT: devoluciones y territorio (arts. 66.3, 73 y 74) -/

/-- [LIE 66.3] Los empresarios dedicados profesionalmente a la reventa tienen derecho a la
devolución de la parte de la cuota correspondiente al valor del medio en el momento del envío
definitivo fuera del territorio, y el importe no puede superar la cuota satisfecha. -/
def devolucionDelRevendedor (cuotaSatisfecha baseDelEnvio : Centimos) (tipo : PuntosBasicos) :
    Centimos :=
  minCentimos (aplicarPuntosBasicos baseDelEnvio tipo) cuotaSatisfecha

example : devolucionDelRevendedor (euros 950) (euros 10000) 475 = euros 475 := by decide
example : devolucionDelRevendedor (euros 300) (euros 10000) 475 = euros 300 := by decide

/-- [LIE 66.3.d)] La devolución del revendedor nunca supera la cuota satisfecha. -/
theorem la_devolucion_no_supera_la_cuota (cuotaSatisfecha baseDelEnvio : Centimos)
    (tipo : PuntosBasicos) :
    devolucionDelRevendedor cuotaSatisfecha baseDelEnvio tipo ≤ cuotaSatisfecha := by
  unfold devolucionDelRevendedor
  exact minCentimos_le_der _ _


/-! ## Impuesto Especial sobre el Carbón (arts. 75 a 88) -/

/-- [LIE 79.3] [LIE 84.1] Los usos del carbón que la Ley distingue: los exentos del [LIE 79.3] y
los que determinan el epígrafe del [LIE 84.1]. -/
inductive UsoDelCarbon where
  /-- [LIE 79.3.b)] Reducción química. -/
  | reduccionQuimica
  /-- [LIE 79.3.b)] Procesos electrolíticos. -/
  | procesosElectroliticos
  /-- [LIE 79.3.b)] Procesos metalúrgicos. -/
  | procesosMetalurgicos
  /-- [LIE 79.3.c)] Procesos mineralógicos. -/
  | procesosMineralogicos
  /-- [LIE 79.3.d)] Combustible en el ámbito del consumo doméstico y residencial. -/
  | domesticoResidencial
  /-- [LIE 79.3.e)] Cualquier uso que no suponga combustión. -/
  | sinCombustion
  /-- [LIE 84.1, epígrafe 1.1] Uso con fines profesionales sin cogeneración ni generación
  eléctrica. -/
  | usoProfesionalSinCogeneracion
  /-- [LIE 84.2] Uso en una planta de cogeneración de energía eléctrica y térmica útil. -/
  | cogeneracion
  /-- [LIE 84.1, epígrafe 1.2] Generación directa o indirecta de energía eléctrica. -/
  | generacionElectrica
  /-- [LIE 84.1, epígrafe 1.2] Cualquier otro uso. -/
  | otrosUsos
  deriving Repr, DecidableEq

/-- [LIE 79.3] Están exentas las operaciones que constituyan puesta a consumo de carbón cuando
impliquen reducción química, procesos electrolíticos y metalúrgicos, procesos mineralógicos,
combustible doméstico y residencial o cualquier uso que no suponga combustión. -/
def exentoDeCarbon : UsoDelCarbon → Bool
  | .reduccionQuimica | .procesosElectroliticos | .procesosMetalurgicos | .procesosMineralogicos
  | .domesticoResidencial | .sinCombustion => true
  | .usoProfesionalSinCogeneracion | .cogeneracion | .generacionElectrica | .otrosUsos => false

example : exentoDeCarbon .domesticoResidencial = true := by decide
example : exentoDeCarbon .cogeneracion = false := by decide
example : exentoDeCarbon .sinCombustion = true := by decide

/-- [LIE 79.1] [LIE 79.2] Destino que el adquirente da al carbón en la primera venta o entrega. -/
inductive DestinoDelAdquirente where
  /-- [LIE 79.1] Reventa en el ámbito territorial de aplicación del impuesto. -/
  | reventaEnElAmbito
  /-- [LIE 79.2] Envío con destino fuera del ámbito territorial de aplicación del impuesto. -/
  | envioFueraDelAmbito
  /-- Consumo propio dentro del ámbito territorial. -/
  | consumoPropio
  deriving Repr, DecidableEq

/-- [LIE 79.1] [LIE 79.2] La primera venta o entrega está exenta si el adquirente es un empresario
que destina el carbón a su reventa en el ámbito territorial o a su envío fuera de él; si lo destina
a su propio consumo, no hay exención. -/
def exentaLaPrimeraVentaDelCarbon (destino : DestinoDelAdquirente) (esEmpresario : Bool) : Bool :=
  esEmpresario && (destino == DestinoDelAdquirente.reventaEnElAmbito ||
    destino == DestinoDelAdquirente.envioFueraDelAmbito)

example : exentaLaPrimeraVentaDelCarbon .reventaEnElAmbito true = true := by decide
example : exentaLaPrimeraVentaDelCarbon .envioFueraDelAmbito true = true := by decide
example : exentaLaPrimeraVentaDelCarbon .consumoPropio true = false := by decide
example : exentaLaPrimeraVentaDelCarbon .reventaEnElAmbito false = false := by decide

/-- [LIE 79.2] Si el carbón adquirido exento para enviarlo fuera se consume en el ámbito territorial,
se considera realizada la primera venta en el momento en que se le da ese destino. -/
theorem el_destino_consumido_deshace_la_exencion :
    exentaLaPrimeraVentaDelCarbon .consumoPropio true = false := by decide

/-- [LIE 79.3.d)] El carbón vendido a consumidores finales no industriales se presume destinado al
consumo doméstico y residencial, que está exento: la presunción se apoya en el tipo de consumidor. -/
def sePresumeConsumoDomestico (consumidorFinalNoIndustrial : Bool) : Bool :=
  consumidorFinalNoIndustrial

example : sePresumeConsumoDomestico true = true := by decide

/-- [LIE 79.3.d)] La presunción de consumo doméstico se apoya en que el adquirente sea consumidor
final no industrial; si no lo es, el uso doméstico habrá de acreditarse. -/
theorem la_presuncion_domestica_exige_consumidor_final :
    sePresumeConsumoDomestico false = false := by decide

/-- [LIE 84.1] Los dos epígrafes del impuesto sobre el carbón. -/
inductive EpigrafeCarbon where
  /-- [LIE 84.1, epígrafe 1.1] Fines profesionales sin cogeneración ni generación eléctrica. -/
  | unoUno
  /-- [LIE 84.1, epígrafe 1.2] Otros usos. -/
  | unoDos
  deriving Repr, DecidableEq

/-- [LIE 84.1] Tipos del carbón: 0,15 € por gigajulio en el epígrafe 1.1 y 0,65 € en el 1.2, en
céntimos por gigajulio. -/
def tipoCarbon : EpigrafeCarbon → Centimos
  | .unoUno => 15
  | .unoDos => 65

example : tipoCarbon .unoUno = eurosC 0 15 := by decide
example : tipoCarbon .unoDos = eurosC 0 65 := by decide

/-- [LIE 84.1] Epígrafe del carbón: solo el uso con fines profesionales que no se destine a
cogeneración ni a generación eléctrica va al epígrafe 1.1. -/
def epigrafeDelCarbon : UsoDelCarbon → EpigrafeCarbon
  | .usoProfesionalSinCogeneracion => .unoUno
  | _ => .unoDos

/-- [LIE 83.1] [LIE 84.1] Cuota del carbón: el tipo del epígrafe por el poder energético en
gigajulios, y cero si el uso está exento. -/
def cuotaDelCarbon (gigajulios : Nat) (uso : UsoDelCarbon) : Centimos :=
  if exentoDeCarbon uso then 0 else tipoCarbon (epigrafeDelCarbon uso) * gigajulios

example : cuotaDelCarbon 100 .usoProfesionalSinCogeneracion = euros 15 := by decide
example : cuotaDelCarbon 100 .otrosUsos = euros 65 := by decide
example : cuotaDelCarbon 100 .domesticoResidencial = 0 := by decide
example : cuotaDelCarbon 100 .procesosMetalurgicos = 0 := by decide
example : cuotaDelCarbon 100 .cogeneracion = euros 65 := by decide

/-- [LIE 79.3] El uso exento no paga cuota alguna, sea cual sea el poder energético. -/
theorem el_uso_exento_del_carbon_no_paga (gigajulios : Nat) (uso : UsoDelCarbon)
    (h : exentoDeCarbon uso = true) : cuotaDelCarbon gigajulios uso = 0 := by
  unfold cuotaDelCarbon
  rw [h]
  rfl

/-- [LIE 84.1] La cogeneración y la generación eléctrica quedan fuera del epígrafe 1.1: aunque el
carbón se use con fines profesionales, tributan al tipo del epígrafe 1.2. -/
theorem el_carbon_de_cogeneracion_paga_el_tipo_general :
    epigrafeDelCarbon .cogeneracion = .unoDos ∧ epigrafeDelCarbon .generacionElectrica = .unoDos :=
  by decide

/-- [LIE 84.1] El carbón de uso profesional sin cogeneración paga menos que el destinado a otros
usos: 0,15 € frente a 0,65 € por gigajulio. -/
theorem el_carbon_profesional_paga_menos : tipoCarbon .unoUno < tipoCarbon .unoDos := by decide

/-- [LIE 77.3] Se presume que el carbón ha sido objeto de puesta a consumo cuando los sujetos
pasivos no justifican el destino dado al carbón producido, importado o adquirido. -/
def sePresumePuestaAConsumo (justificaElDestino : Bool) : Bool := !justificaElDestino

example : sePresumePuestaAConsumo false = true := by decide
example : sePresumePuestaAConsumo true = false := by decide

/-- [LIE 82.1] El impuesto se devenga al poner el carbón a disposición de los adquirentes o, en su
caso, al autoconsumirlo. -/
inductive SupuestoDevengoCarbon where
  /-- [LIE 82.1] Puesta a disposición de los adquirentes. -/
  | puestaADisposicion
  /-- [LIE 82.1] Autoconsumo. -/
  | autoconsumo
  /-- [LIE 82.2] Falta de justificación del destino. -/
  | faltaDeJustificacion
  /-- [LIE 82.3] Destino a consumo del carbón adquirido exento para enviar fuera. -/
  | destinoAConsumoDelExento
  deriving Repr, DecidableEq

/-- [LIE 86.1] El carbón se declara y se ingresa trimestralmente. -/
def mesesDelPeriodoDeDeclaracionDelCarbon : Nat := 3

example : mesesDelPeriodoDeDeclaracionDelCarbon = 3 := by decide

/-! ## Impuesto Especial sobre la Electricidad (arts. 89 a 104) -/

/-- [LIE 98.1] Los usos con reducción del 85 % de la base imponible. -/
inductive UsoConReduccion85 where
  /-- [LIE 98.1.a)] Reducción química y procesos electrolíticos. -/
  | reduccionQuimicaOElectroliticos
  /-- [LIE 98.1.b)] Procesos mineralógicos. -/
  | procesosMineralogicos
  /-- [LIE 98.1.c)] Procesos metalúrgicos. -/
  | procesosMetalurgicos
  /-- [LIE 98.1.d)] Actividades industriales cuyo coste de electricidad supera el 50 % del coste
  de un producto. -/
  | costeElectricidadMasDel50
  /-- [LIE 98.1.e)] Riegos agrícolas. -/
  | riegosAgricolas
  /-- [LIE 98.1.f)] Actividades industriales cuyas compras o consumo de electricidad alcanzan el
  5 % del valor de la producción. -/
  | comprasElectricidadMasDel5
  deriving Repr, DecidableEq

/-- [LIE 98.2] [LIE 98.3] Los usos con reducción del 100 % de la base imponible. -/
inductive UsoConReduccion100 where
  /-- [LIE 98.2] Electricidad suministrada a embarcaciones atracadas en puerto que no sean de
  recreo privado. -/
  | embarcacionesAtracadas
  /-- [LIE 98.3] Electricidad suministrada o consumida en el transporte por ferrocarril. -/
  | ferrocarril
  deriving Repr, DecidableEq

/-- [LIE 99.3] Los usos que la Ley considera industriales a efectos del mínimo por MWh. -/
inductive UsoIndustrial where
  /-- [LIE 99.3.a)] Suministro en alta tensión. -/
  | altaTension
  /-- [LIE 99.3.a)] Suministro en plantas e instalaciones industriales. -/
  | plantaIndustrial
  /-- [LIE 99.3.b)] Suministro en baja tensión con destino a riegos agrícolas. -/
  | bajaTensionRiegoAgricola
  deriving Repr, DecidableEq

/-- [LIE 92] [LIE 97] [LIE 98] Datos de un suministro o consumo de electricidad. -/
structure ConsumoDeElectricidad where
  /-- Potencia total de los generadores, en kilovatios ([LIE 93]). -/
  potenciaTotalKW : Nat := 0
  /-- Base imponible en céntimos: la del Impuesto sobre el Valor Añadido sin las cuotas del propio
  impuesto ([LIE 97]). -/
  baseImponible : Centimos := 0
  /-- Energía suministrada o consumida, en megavatios-hora ([LIE 99.2]). -/
  megavatiosHora : Nat := 0
  /-- Uso con reducción del 85 %, si procede. -/
  uso85 : Option UsoConReduccion85 := none
  /-- Uso con reducción del 100 %, si procede. -/
  uso100 : Option UsoConReduccion100 := none
  /-- Uso industrial a efectos del mínimo del [LIE 99.2]. -/
  usoIndustrial : Option UsoIndustrial := none
  deriving Repr, DecidableEq

/-- [LIE 93] No está sujeto el consumo por los generadores de potencia total no superior a 100
kilovatios de la energía eléctrica producida por ellos mismos. -/
def noSujetaLaElectricidad (potenciaTotalKW : Nat) : Bool := potenciaTotalKW ≤ 100

example : noSujetaLaElectricidad 100 = true := by decide
example : noSujetaLaElectricidad 101 = false := by decide

/-- [LIE 93] Por encima de 100 kW el autoconsumo está sujeto. -/
theorem por_encima_de_100_kw_esta_sujeto (potenciaTotalKW : Nat) (h : 100 < potenciaTotalKW) :
    noSujetaLaElectricidad potenciaTotalKW = false := by
  exact decide_eq_false_iff_not.mpr (Nat.not_le.mpr h)

/-- [LIE 94] Las exenciones del impuesto sobre la electricidad. -/
inductive ExencionElectricidad where
  /-- [LIE 94.1] Relaciones diplomáticas o consulares. -/
  | diplomatica
  /-- [LIE 94.2] Organizaciones internacionales reconocidas en España. -/
  | organizacionesInternacionales
  /-- [LIE 94.3] Fuerzas armadas de un Estado de la OTAN distinto de España. -/
  | fuerzasArmadasOtAn
  /-- [LIE 94.4] Consumo en el marco de un acuerdo con terceros países. -/
  | acuerdoConTerceros
  /-- [LIE 94.5] Instalaciones de tecnología renovable, cogeneración y residuos de potencia
  instalada no superior a 50 MW. -/
  | renovablesCogeneracionResiduos
  /-- [LIE 94.6] Electricidad generada por pilas de combustible. -/
  | pilasDeCombustible
  /-- [LIE 94.7] Electricidad consumida en las instalaciones de producción, transporte y
  distribución. -/
  | instalacionesDelSector
  /-- [LIE 94.8] Electricidad consumida en las embarcaciones por haberse generado a bordo. -/
  | embarcacionesABordo
  /-- [LIE 94.9] Electricidad compensada con la energía horaria excedentaria del autoconsumo. -/
  | autoconsumoConCompensacion
  /-- [LIE 94.10] Fuerzas armadas de otro Estado miembro afectadas a una actividad de la Unión. -/
  | fuerzasArmadasPesd
  deriving Repr, DecidableEq

/-- [LIE 94.5] Potencia instalada máxima de las instalaciones renovables, de cogeneración y de
residuos cuya electricidad consumida está exenta: 50 MW. -/
def potenciaMaximaExentaMW : Nat := 50

/-- [LIE 94] Las exenciones del impuesto: todas alcanzan a la electricidad descrita, salvo la del
[LIE 94.5], que se limita a las instalaciones de 50 MW o menos. -/
def exentaLaElectricidad (e : ExencionElectricidad) (potenciaInstaladaMW : Nat) : Bool :=
  match e with
  | .renovablesCogeneracionResiduos => potenciaInstaladaMW ≤ potenciaMaximaExentaMW
  | _ => true

example : exentaLaElectricidad .diplomatica 0 = true := by decide
example : exentaLaElectricidad .renovablesCogeneracionResiduos 50 = true := by decide
example : exentaLaElectricidad .renovablesCogeneracionResiduos 51 = false := by decide
example : exentaLaElectricidad .pilasDeCombustible 500 = true := by decide

/-- [LIE 94.5] La instalación de 51 MW no está exenta: el límite es de 50 MW. -/
theorem la_instalacion_de_51_mw_no_esta_exenta :
    exentaLaElectricidad .renovablesCogeneracionResiduos 51 = false := by decide

/-- [LIE 98.1] Porcentaje de reducción por el uso del [LIE 98.1]: 85 %. -/
def porcentajeDeReduccion85 : PuntosBasicos := 8500

/-- [LIE 98.2] [LIE 98.3] Porcentaje de reducción por los usos de los apartados 2 y 3: 100 %. -/
def porcentajeDeReduccion100 : PuntosBasicos := 10000

/-- [LIE 98] Porcentaje de reducción aplicable: 100 % en embarcaciones atracadas y ferrocarril,
85 % en los usos del [LIE 98.1] y ninguno en los demás casos. -/
def porcentajeDeReduccion (c : ConsumoDeElectricidad) : PuntosBasicos :=
  match c.uso100, c.uso85 with
  | some _, _ => porcentajeDeReduccion100
  | none, some _ => porcentajeDeReduccion85
  | none, none => 0

example : porcentajeDeReduccion { uso100 := some .ferrocarril } = 10000 := by decide
example : porcentajeDeReduccion { uso85 := some .riegosAgricolas } = 8500 := by decide
example : porcentajeDeReduccion { } = 0 := by decide
example : porcentajeDeReduccion { uso85 := some .riegosAgricolas, uso100 := some .ferrocarril } =
    10000 := by decide

/-- [LIE 98] Base liquidable: la base imponible menos la reducción del [LIE 98]. -/
def baseLiquidableElectricidad (c : ConsumoDeElectricidad) : Centimos :=
  restarTruncado c.baseImponible (aplicarPuntosBasicos c.baseImponible (porcentajeDeReduccion c))

example : baseLiquidableElectricidad { baseImponible := euros 100 } = euros 100 := by decide
example : baseLiquidableElectricidad { baseImponible := euros 100,
                                       uso85 := some .riegosAgricolas } = euros 15 := by decide
example : baseLiquidableElectricidad { baseImponible := euros 100,
                                       uso100 := some .ferrocarril } = 0 := by decide

/-- [LIE 98.1] La reducción del 85 % deja en la base liquidable el 15 % de la base imponible. -/
theorem la_reduccion_del_85_deja_el_15 (base : Centimos) :
    baseLiquidableElectricidad { baseImponible := base, uso85 := some .riegosAgricolas } =
      restarTruncado base (aplicarPuntosBasicos base 8500) := by
  unfold baseLiquidableElectricidad porcentajeDeReduccion porcentajeDeReduccion85
  rfl

/-- Aplicar el 100 % a un importe lo deja igual: `x * 10000 / 10000 = x`. -/
theorem aplicarElTotalNoCambiaElImporte (x : Centimos) : aplicarPuntosBasicos x 10000 = x := by
  unfold aplicarPuntosBasicos
  exact Nat.mul_div_left x (by decide : 0 < 10000)

/-- [LIE 98.2] [LIE 98.3] La reducción del 100 % deja la base liquidable en cero. -/
theorem la_reduccion_del_100_anula_la_base (base : Centimos) (uso : UsoConReduccion100) :
    baseLiquidableElectricidad { baseImponible := base, uso100 := some uso } = 0 := by
  unfold baseLiquidableElectricidad porcentajeDeReduccion porcentajeDeReduccion100 restarTruncado
  rw [aplicarElTotalNoCambiaElImporte]
  exact Nat.sub_self base

/-- [LIE 99.1] El tipo general del impuesto, en diezmillonésimas de punto porcentual: 5,11269632 %
se escribe 511269632 sobre 10¹⁰. -/
def tipoElectricidadEnDiezmillonesimas : Nat := 511269632

/-- [LIE 99.1] Denominador del tipo del impuesto: 10¹⁰. -/
def denominadorDelTipoElectricidad : Nat := 10000000000

/-- [LIE 99.1] [LIE 100] Cuota íntegra según el tipo del [LIE 99.1]: la base liquidable por
5,11269632 %, truncando al céntimo. -/
def cuotaIntegraElectrica (baseLiquidable : Centimos) : Centimos :=
  baseLiquidable * tipoElectricidadEnDiezmillonesimas / denominadorDelTipoElectricidad

example : cuotaIntegraElectrica (euros 1000) = euros 51 + 12 := by decide
example : cuotaIntegraElectrica (euros 100) = 511 := by decide

/-- [LIE 99.3] El suministro se destina a usos industriales cuando se declara un uso de los del
[LIE 99.3]. -/
def esUsoIndustrial (u : Option UsoIndustrial) : Bool := u.isSome

/-- [LIE 99.2.a)] Cuota mínima reducida: 0,50 € por megavatio-hora cuando la electricidad se utiliza
en usos industriales del [LIE 99.3], en embarcaciones atracadas en puerto que no sean de recreo
privado ([LIE 98.2]) o en el transporte por ferrocarril ([LIE 98.3]). Los demás destinos soportan
el mínimo del [LIE 99.2.b)], de 1 € por megavatio-hora.
Caso: 2 MWh suministrados a un buque atracado en puerto, sin declarar uso industrial alguno, pagan
al menos 1 € (2 × 0,50 €) y no los 2 € del mínimo general.
Fuente: LIE art. 99.2.a), que enumera los tres destinos junto al mínimo de 0,5 euros por MWh
(BOE-A-1992-28741, texto consolidado a 30/09/2026). -/
def minimoPorMWh (c : ConsumoDeElectricidad) : Centimos :=
  if esUsoIndustrial c.usoIndustrial || c.uso100.isSome then 50 else 100

/-- [LIE 99.2] Cuota mínima del período: el mínimo por MWh por los megavatios-hora suministrados o
consumidos. -/
def cuotaMinimaElectrica (c : ConsumoDeElectricidad) : Centimos := minimoPorMWh c * c.megavatiosHora

example : cuotaMinimaElectrica { megavatiosHora := 10, usoIndustrial := some .altaTension } =
    euros 5 := by decide
example : cuotaMinimaElectrica { megavatiosHora := 10 } = euros 10 := by decide
example : minimoPorMWh { usoIndustrial := some .altaTension } = 50 := by decide
example : minimoPorMWh { } = 100 := by decide
example : minimoPorMWh { uso100 := some .ferrocarril } = 50 := by decide
example : cuotaMinimaElectrica { megavatiosHora := 2, uso100 := some .embarcacionesAtracadas } =
    euros 1 := by decide

/-- [LIE 99.2.a)] [LIE 99.2.b)] El mínimo industrial es la mitad del mínimo general. -/
theorem el_minimo_industrial_es_la_mitad :
    2 * minimoPorMWh { usoIndustrial := some .altaTension } = minimoPorMWh { } := by decide

/-- [LIE 99.2.a)] [LIE 98.2] [LIE 98.3] El mínimo reducido no depende de que se declare un uso
industrial: el buque atracado y el ferrocarril pagan los mismos 0,50 €/MWh. -/
theorem el_buque_atracado_paga_el_minimo_reducido :
    minimoPorMWh { uso100 := some .embarcacionesAtracadas } = 50 ∧
      minimoPorMWh { uso100 := some .ferrocarril } = 50 := by decide

/-- [LIE 99.4] La cuota mínima no se aplica a los usos de las letras a) a d) del [LIE 98.1]:
reducción química y procesos electrolíticos, procesos mineralógicos, procesos metalúrgicos y
actividades con coste de electricidad superior al 50 %. -/
def exentoDelMinimoPorMWh : UsoConReduccion85 → Bool
  | .reduccionQuimicaOElectroliticos | .procesosMineralogicos | .procesosMetalurgicos
  | .costeElectricidadMasDel50 => true
  | .riegosAgricolas | .comprasElectricidadMasDel5 => false

example : exentoDelMinimoPorMWh .procesosMetalurgicos = true := by decide
example : exentoDelMinimoPorMWh .riegosAgricolas = false := by decide

/-- [LIE 99.2] [LIE 99.4] [LIE 100] Cuota del impuesto: la cuota íntegra, elevada a la cuota
mínima cuando procede. El mínimo no se aplica a los usos del [LIE 99.4] ni —según el criterio
`minimoElectricoPeseALaReduccionDel100`— a la reducción del 100 %. -/
def cuotaElectrica (c : ConsumoDeElectricidad) (cr : Criterios := {}) : Centimos :=
  let integra := cuotaIntegraElectrica (baseLiquidableElectricidad c)
  let minimo := cuotaMinimaElectrica c
  match c.uso85, c.uso100 with
  | some u, none =>
    if exentoDelMinimoPorMWh u then integra else maxCentimos integra minimo
  | none, some _ =>
    if cr.minimoElectricoPeseALaReduccionDel100 then maxCentimos integra minimo else integra
  | _, _ => maxCentimos integra minimo

example : cuotaElectrica { baseImponible := euros 10000, megavatiosHora := 10,
                           usoIndustrial := some .altaTension } = euros 511 + 26 := by decide
example : cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1 } = euros 1 := by decide
example : cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1,
                           uso85 := some .riegosAgricolas, usoIndustrial := some .bajaTensionRiegoAgricola } = 50 :=
  by decide
example : cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1,
                           uso85 := some .procesosMetalurgicos } = 7 := by decide
example : cuotaElectrica { baseImponible := euros 300, megavatiosHora := 2,
                           uso100 := some .embarcacionesAtracadas } = euros 1 := by decide
example : cuotaElectrica { baseImponible := euros 300, megavatiosHora := 2,
                           uso100 := some .embarcacionesAtracadas }
    { minimoElectricoPeseALaReduccionDel100 := false } = 0 := by decide

/-- [LIE 99.4] La electricidad de procesos metalúrgicos no queda sujeta al mínimo: con 10 € de base
y 1 MWh paga 7 céntimos, no los 100 del mínimo general. -/
theorem la_reduccion_quimica_no_paga_el_minimo :
    cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1,
                     uso85 := some .procesosMetalurgicos } = 7 := by decide

/-- [LIE 99.2] [LIE 100] En un uso no exceptuado el mínimo eleva la cuota: con 10 € de base y 1 MWh la
cuota íntegra (7 céntimos) no llega al mínimo de 100 céntimos y se impone el mínimo. -/
theorem el_minimo_eleva_la_cuota :
    cuotaElectrica { baseImponible := euros 10, megavatiosHora := 1 } =
      cuotaMinimaElectrica { baseImponible := euros 10, megavatiosHora := 1 } := by decide

/-- [LIE 98.3] [LIE 99.2.a)] La energía suministrada al ferrocarril tiene base liquidable cero, pero
según el criterio adoptado soporta el mínimo de 0,50 €/MWh: 2 MWh de ferrocarril, sin ningún uso
industrial declarado, dan 1 €. -/
theorem el_ferrocarril_paga_el_minimo :
    cuotaElectrica { baseImponible := euros 300, megavatiosHora := 2, uso100 := some .ferrocarril } =
      euros 1 := by decide

/-- [LIE 98.3] [LIE 99.4] Con la lectura contraria al mínimo, la reducción del 100 % del
ferrocarril deja la cuota en cero. -/
theorem el_ferrocarril_sin_minimo_no_paga :
    cuotaElectrica { baseImponible := euros 300, megavatiosHora := 2, uso100 := some .ferrocarril }
      { minimoElectricoPeseALaReduccionDel100 := false } = 0 := by decide

/-- [LIE 97] Base imponible del impuesto: la del Impuesto sobre el Valor Añadido sin las cuotas del
propio impuesto sobre la electricidad. -/
def baseImponibleElectrica (baseDelIva cuotasDelImpuestoElectrico : Centimos) : Centimos :=
  restarTruncado baseDelIva cuotasDelImpuestoElectrico

example : baseImponibleElectrica (euros 1100) (euros 100) = euros 1000 := by decide

/-- [LIE 103] Las dos sanciones propias del impuesto sobre la electricidad. -/
inductive SancionElectrica where
  /-- [LIE 103.1] No comunicar los datos exactos de una no sujeción, exención o reducción. -/
  | noComunicarLosDatos
  /-- [LIE 103] Incumplir los requisitos del beneficio fiscal aplicado. -/
  | incumplirLosRequisitos
  deriving Repr, DecidableEq

/-- [LIE 103] Porcentaje de cada sanción: 15 % sobre la diferencia de cuotas y 10 % sobre el
beneficio fiscal aplicado. -/
def porcentajeDeLaSancionElectrica : SancionElectrica → PuntosBasicos
  | .noComunicarLosDatos => 1500
  | .incumplirLosRequisitos => 1000

/-- [LIE 103] Multa del impuesto sobre la electricidad sobre la base que corresponda. -/
def multaElectrica (s : SancionElectrica) (base : Centimos) : Centimos :=
  aplicarPuntosBasicos base (porcentajeDeLaSancionElectrica s)

example : multaElectrica .noComunicarLosDatos (euros 10000) = euros 1500 := by decide
example : multaElectrica .incumplirLosRequisitos (euros 10000) = euros 1000 := by decide

/-- [LIE 103] La sanción por no comunicar los datos (15 %) es mayor que la del incumplimiento de
los requisitos (10 %). -/
theorem la_sancion_por_no_comunicar_es_mayor :
    porcentajeDeLaSancionElectrica .incumplirLosRequisitos <
      porcentajeDeLaSancionElectrica .noComunicarLosDatos := by decide

/-- [LIE 102.2] Deben inscribirse en el registro territorial los beneficiarios de las exenciones de
los apartados 5, 6 y 7 del [LIE 94] y de la reducción del [LIE 98.1], además de los obligados a
autoliquidar y de sus representantes. -/
def exigeInscripcionEnElRegistroTerritorial : ExencionElectricidad → Bool
  | .renovablesCogeneracionResiduos | .pilasDeCombustible | .instalacionesDelSector => true
  | .diplomatica | .organizacionesInternacionales | .fuerzasArmadasOtAn | .acuerdoConTerceros
  | .embarcacionesABordo | .autoconsumoConCompensacion | .fuerzasArmadasPesd => false

example : exigeInscripcionEnElRegistroTerritorial .renovablesCogeneracionResiduos = true := by decide
example : exigeInscripcionEnElRegistroTerritorial .diplomatica = false := by decide

/-- [LIE 102.2] La exención de las pilas de combustible exige inscripción en el registro territorial;
la diplomática no. -/
theorem la_exencion_de_pilas_exige_inscripcion :
    exigeInscripcionEnElRegistroTerritorial .pilasDeCombustible = true := by decide

end LeyEspanola.ImpuestosEspeciales.LeyImpuestosEspeciales
