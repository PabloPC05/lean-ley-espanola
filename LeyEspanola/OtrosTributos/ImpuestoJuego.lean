import LeyEspanola.OtrosTributos.Tipos

/-!
# Título VII de la Ley 13/2011, de regulación del juego: Impuesto sobre actividades de juego y tasa
# por la gestión administrativa del juego

Se formaliza el Título VII («Régimen Fiscal») de la **Ley 13/2011, de 27 de mayo, de regulación del
juego** —en las citas, [LJ]— sobre el texto consolidado de `fuentes/es/BOE-A-2011-9280.md`. El
Título VII tiene exactamente dos artículos: el 48 crea y regula el Impuesto sobre actividades de
juego y el 49, la tasa por la gestión administrativa del juego.

## Qué se formaliza

Art. 48:
* el hecho imponible del apartado 1 y la no sujeción del apartado 2, con la reserva de los regímenes
  forales de Concierto y Convenio y de los Tratados ([LJ 48.1], [LJ 48.2]), y la regla del párrafo
  segundo, según la cual el operador de lotería queda sujeto por los juegos distintos de la lotería sin
  que esa sujeción levante las reservas del apartado 1;
* el devengo del apartado 3, con la regla del primer día de cada año natural para las autorizaciones
  que se extienden a periodos y la excepción del año en que se obtiene la autorización;
* los contribuyentes del apartado 4 y los responsables solidarios del apartado 5, con sus dos
  condiciones y la constatación de los títulos habilitantes ([LJ 48.4], [LJ 48.5]);
* la base imponible del apartado 6: ingresos brutos de la letra a), ingresos netos de la letra b), la
  regla de las comisiones de las apuestas cruzadas, el valor de mercado de los premios de las
  combinaciones aleatorias y la tarificación adicional de los párrafos cuarto y quinto, con la exclusión
  del impuesto indirecto y la del coste de la llamada cuando resulte de aplicación el art. 16 del Texto
  Refundido de la Ley del Impuesto sobre Sociedades ([LJ 48.6]);
* los tipos del apartado 7: los cinco ordinales del apartado 1 —22, 20, 20 con el 5 de las rifas
  declaradas de utilidad pública o benéfica, 20 y 10 por ciento—, los cinco del apartado 2 para
  Ceuta y Melilla —22, 10, 10 con el 2,5 de las de utilidad pública, 10 y 5 por ciento— con su doble
  condición de residencia fiscal y radicación real, y el incremento máximo del 20 por ciento de los
  tipos del apartado 3 ([LJ 48.7.1], [LJ 48.7.2], [LJ 48.7.3]);
* la liquidación del apartado 8 —autoliquidación trimestral, liquidación administrativa, liquidación
  provisional a cuenta y plazo de veinte días—, la gestión del apartado 9, la modificabilidad por la
  Ley de Presupuestos del apartado 10, la distribución de la recaudación del apartado 11 y la afectación
  que su párrafo tercero hace de la recaudación de las apuestas deportivo-benéficas a las obligaciones de
  las letras b), c) y d) del art. 1 del Real Decreto 419/1991 ([LJ 48.8] a [LJ 48.11]).

Art. 49:
* las fuentes normativas ([LJ 49.1]) y los siete supuestos del hecho imponible ([LJ 49.2]);
* el sujeto pasivo de cada supuesto ([LJ 49.3]) y su devengo, con el 31 de diciembre y la pérdida de
  habilitación ([LJ 49.4]);
* las cuantías —20 €, 38.000 €, 2.500 €, 10.000 € por licencia y 100 € por autorización, 5.000 € y
  0,75 por mil de los ingresos brutos de explotación con el 25 por ciento afectado—, su carácter de
  mínimas en las letras b) y e), la especificación reglamentaria por horas y personal y los ingresos
  brutos de explotación, que son las cantidades dedicadas a la participación en el juego y, solo en las
  apuestas cruzadas, lo ganado por los jugadores ([LJ 49.5]);
* la modificabilidad por la Ley de Presupuestos ([LJ 49.6]), la liquidación reglamentaria ([LJ 49.7])
  y la afectación del rendimiento ([LJ 49.8]).

## Simplificaciones

* Los importes se llevan en céntimos (`Centimos`) y los tipos en puntos básicos (`PuntosBasicos`), de
  modo que el 22 por ciento es 2200 y el 2,5 por ciento es 250; la aplicación del tipo trunca al
  céntimo inferior porque la ley no fija regla de redondeo.
  Caso: una base de 200.000 € al 20 por ciento da 40.000 € exactos; una base de 1.000 € al 0,75 por
  mil da 75 céntimos, sin resto.
  Fuente: [LJ 48.7], [LJ 49.5]; `LeyEspanola/OtrosTributos/Tipos.lean`
  (`aplicarPuntosBasicos`).
* El 0,75 por mil de la letra f) del art. 49.5 no es un número entero de puntos básicos —son 7,5—, de
  modo que se lleva como fracción exacta 75/100000 y no como `PuntosBasicos`.
  Caso: 1.000.000 € de ingresos brutos de explotación devengan 750 €, y 3.000 € devengan 2,25 €,
  que el truncado lleva a 2,25 € exactos porque 225 céntimos es entero.
  Fuente: [LJ 49.5.f)], «0,75 por mil de los ingresos brutos de explotación»;
  `LeyEspanola/OtrosTributos/Tipos.lean`.
* La cantidad dedicada a la participación en el juego cuando el importe se satisface por instrumentos de
  tarificación adicional se obtiene restando del importe satisfecho el impuesto indirecto y, cuando
  resulte de aplicación el art. 16 del Texto Refundido de la Ley del Impuesto sobre Sociedades, también
  el coste de la llamada determinado a valor de mercado: las dos exclusiones se aplican como restas
  sucesivas sobre `Centimos`, que es `Nat`, de modo que la resta se detiene en cero.
  Caso: 1.210 € de tarificación con 210 € de IVA dejan 1.000 € de cantidad dedicada y, si además se
  excluye un coste de llamada de 300 €, 700 €.
  Fuente: [LJ 48.6], párrafos cuarto y quinto.
* Los parámetros que el Título VII remite a la potestad reglamentaria —lugar, forma, plazos e
  impresos de la autoliquidación ([LJ 48.8]); cuantías por horas y personal ([LJ 49.5]);
  procedimiento de liquidación de la tasa ([LJ 49.7]); procedimiento de las operaciones de tesorería
  ([LJ 48.11])— no se inventan: quedan como parámetros de las definiciones o como campos.
  Caso: el módulo dice que la autoliquidación del impuesto es trimestral y que su plazo es el mes
  siguiente al final del trimestre, y no dice qué día vence ni qué impreso se usa.
  Fuente: [LJ 48.8], párrafo tercero; [LJ 49.5], párrafo cuarto; [LJ 49.7]; [LJ 48.11], párrafo
  sexto.
* «Ámbito estatal» es un término que la Ley 13/2011 usa como condición del hecho imponible
  ([LJ 48.1], art. 2.1) y de la distribución de la recaudación ([LJ 48.11]) pero no define en el
  art. 3: se modela como un dato de la actividad, no como un predicado deducido.
  Caso: una apuesta sobre un partido de fútbol organizada desde Madrid y ofrecida solo a residentes
  en Cataluña se modela con `deAmbitoEstatal := false` si así consta, y el modelo no lo deduce.
  Fuente: [LJ 3], que define juego, lotería, apuesta, rifa, concurso, otros juegos, juego presencial,
  juego por medios electrónicos y combinaciones aleatorias, y no «ámbito estatal».
-/
/-!
## Interpretaciones

* El ordinal 2.º del art. 48.7.1 grava al **20 por ciento** las «apuestas deportivas mutuas, de
  contrapartida y cruzadas; apuestas hípicas mutuas y de contrapartida; otras apuestas mutuas, de
  contrapartida y cruzadas». El 15 por ciento que a veces se cita para las apuestas mutuas es el
  tipo de la redacción original de 2011 (ordinales 4.º y 6.º, que gravaban al 15 por ciento las
  apuestas hípicas mutuas y las otras apuestas mutuas sobre la base de la letra a)); el art. 81 de la
  Ley 6/2018 lo sustituyó con efectos de 1 de julio de 2018. Se formaliza el texto consolidado
  vigente.
  Caso: 1.000.000 € de base neta en apuestas mutuas tributan al 20 por ciento —200.000 €— y no al 15
  por ciento, que daría 150.000 €.
  Fuente: [LJ 48.7.1.2º], con la nota de consolidación «Se modifica el apartado 7, con efectos desde
  el 1 de julio de 2018, por el art. 81 de la Ley 6/2018, de 3 de julio» (BOE-A-2018-9268).
* El ordinal 3.º del art. 48.7.1 exceptúa de las rifas al 20 por ciento las «declaradas de utilidad
  pública o benéfica», que tributan al 5 por ciento. La Ley 13/2011 no dice quién declara esa
  utilidad ni con qué forma, de modo que se modela como un dato de la rifa.
  Caso: una rifa declarada de utilidad pública con 10.000 € de base neta tributa 500 €, y la misma
  rifa sin la declaración, 2.000 €.
  Fuente: [LJ 48.7.1.3º], que no remite a ninguna norma de declaración; [LJ 3.d)], que define la rifa
  sin mencionarla.
* El apartado 3 del art. 48.7 permite a las Comunidades Autónomas elevar los tipos «hasta un máximo
  del 20 por ciento de los tipos establecidos»: se lee como un incremento proporcional —un 20 por
  ciento más del tipo, es decir el tipo multiplicado por 1,20— y no como veinte puntos porcentuales.
  Caso: el 22 por ciento de las apuestas deportivas del Estado puede subir como máximo al 26,4 por
  ciento (440 puntos básicos más); con la lectura de veinte puntos subiría al 42 por ciento.
  Fuente: [LJ 48.7.3], «hasta un máximo del 20 por ciento de los tipos establecidos», donde el
  complemento «de los tipos» liga el porcentaje al tipo y no a la base.
* El párrafo cuarto del art. 48.11 limita la distribución a las Comunidades Autónomas a la
  recaudación «de las actividades que se hayan efectuado mediante sistemas de medios electrónicos,
  informáticos o telemáticos, regulados en el artículo 3.h)»: la recaudación de las actividades
  presenciales del art. 3.g) queda en el Estado. La bifurcación opuesta está en
  `Criterios.distribucionSoloDeLaRecaudacionElectronica`.
  Caso: 1.000.000 € recaudados por apuestas presenciales de ámbito estatal no se reparten si la
  lectura es la literal, y sí se reparten —en proporción a las cantidades jugadas por los residentes
  de cada Comunidad— con la lectura amplia.
  Fuente: [LJ 48.11], párrafo primero, donde la oración de relativo «regulados en el artículo 3.h)»
  determina a los medios, y [LJ 3.g)], que define por separado el juego presencial.
* El apartado 5 del art. 49 fija las cuantías de las letras b) y e) como mínimas y, a la vez, permite
  que «por norma reglamentaria se podrán especificar las cuantías exigibles en función del número de
  horas y personal necesario»: el reglamento puede especificar al alza pero no por debajo del mínimo
  legal. La lectura contraria está en `Criterios.reglamentoPuedeBajarDelMinimo`.
  Caso: un dictamen técnico que exige veinte horas y dos personas no puede quedar en 30.000 €,
  por debajo de los 38.000 € legales.
  Fuente: [LJ 49.5], párrafos tercero y cuarto.
* El párrafo segundo de la letra b) del art. 48.6 dice que, en las apuestas cruzadas o en los juegos
  en que el sujeto pasivo no obtiene como ingresos propios los importes jugados, «la base imponible
  se integrará por las comisiones, así como por cualesquiera cantidades por servicios relacionados
  (…) pagadas por los jugadores al sujeto pasivo»: se lee como una regla completa que desplaza el
  «cualquier otro ingreso» del párrafo primero. La lectura acumulativa está en
  `Criterios.apuestasCruzadasSumanLosDemasIngresos`.
  Caso: un operador de apuestas cruzadas con 100.000 € de comisiones y 50.000 € de ingresos
  publicitarios derivados de la organización tiene una base de 100.000 € con la lectura adoptada y de
  150.000 € con la acumulativa; al 20 por ciento, 20.000 € y 30.000 €.
  Fuente: [LJ 48.6.b)], párrafos primero y segundo.

## Lagunas

* Laguna: el art. 49.4 adelanta el devengo de la tasa de la letra f) al día en que el sujeto pasivo
  pierde la habilitación «por causa imputable al sujeto pasivo», pero no dice qué ocurre si la
  pierde por causa que no le es imputable: el precepto no aclara si la tasa se devenga igualmente el
  31 de diciembre, si se devenga al perder la habilitación o si la cuantía se prorratea por el tiempo
  de actividad.
  Caso: un operador al que se le revoca la licencia en junio por una causa ajena a él: el modelo
  mantiene el devengo del 31 de diciembre y no prorratea, porque el texto no lo autoriza.
  Fuente: [LJ 49.4], párrafo segundo, que solo contempla la causa imputable.
* Laguna: el art. 48.3 hace devengar el impuesto el primer día de cada año natural en las
  autorizaciones que se extienden a periodos, pero no dice qué ocurre el año en que la autorización
  se renueva o se prorroga: no distingue entre autorización nueva y renovada.
  Caso: una autorización de 2024 prorrogada en 2027: el modelo trata la prórroga como autorización
  nueva solo si así consta en el dato `anioEnQueSeObtieneLaAutorizacion`, y no lo deduce.
  Fuente: [LJ 48.3], párrafo primero, que habla de «el año en que se obtenga la autorización».

* Laguna: el párrafo segundo del art. 48.2 sujeta «cualesquiera otros juegos distintos de la lotería
  de ámbito estatal» organizados «por los operadores a que se refiere el párrafo anterior», pero el
  párrafo anterior no nombra ningún operador: solo dice «con independencia del operador, público o
  privado». El referente puede ser cualquier operador —lectura adoptada, porque es lo único que el
  párrafo anterior menciona— o solo los operadores designados para la lotería de la disposición
  adicional primera.
  Caso: una rifa de ámbito estatal organizada por un operador privado de apuestas: con la lectura
  adoptada la alcanza el párrafo segundo y, con la restringida, solo la alcanza el apartado 1; en
  ambos casos queda sujeta, de modo que la laguna no altera el resultado del impuesto.
  Fuente: [LJ 48.2], párrafos primero y segundo; [LJ 48.1].

## No formalizado

* [LJ 49.5, párrafo sexto] no formalizado: encomienda tomar «como objetivo conseguir el equilibrio
  entre los ingresos por la tasa y los gastos derivados de la citada actividad realizada por el
  regulador», mandato de orientación sin regla comprobable. Lo que sí se formaliza del apartado 5 es
  la cuantía de cada supuesto, el carácter de mínimas y la especificación reglamentaria.
-/

namespace LeyEspanola.OtrosTributos.ImpuestoJuego

open LeyEspanola.OtrosTributos

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- [LJ 48.6.b)] ¿La base imponible de las apuestas cruzadas suma también el «cualquier otro
  ingreso» del párrafo primero? `false` = no, porque el párrafo segundo dice que «la base imponible
  se integrará por las comisiones, así como por cualesquiera cantidades por servicios relacionados
  (…) pagadas por los jugadores», y esa enumeración agota la base (lectura adoptada); `true` = sí, se
  acumula al párrafo primero.
  Caso: un operador de apuestas cruzadas con 100.000 € de comisiones y 50.000 € de ingresos
  publicitarios derivados de la organización tiene una base de 100.000 € con `false` y de 150.000 €
  con `true`; al 20 por ciento, 20.000 € y 30.000 €.
  Fuente: [LJ 48.6.b)], párrafos primero y segundo. -/
  apuestasCruzadasSumanLosDemasIngresos : Bool := false
  /-- [LJ 49.5] ¿Puede el reglamento especificar por horas y personal una cuantía inferior a la legal
  en las letras b) y e)? `false` = no, porque el precepto dice que esas cuantías «tendrán carácter de
  mínimas» (lectura adoptada); `true` = sí, porque el párrafo siguiente permite especificarlas «en
  función del número de horas y personal necesario» sin decir que respete el mínimo.
  Caso: un dictamen técnico de evaluación de la conformidad que exige veinte horas y dos personas:
  con `false` se exigen 38.000 € y con `true` el reglamento podría fijar 30.000 €.
  Fuente: [LJ 49.5], párrafos tercero y cuarto. -/
  reglamentoPuedeBajarDelMinimo : Bool := false
  /-- [LJ 48.11] ¿Se limita la distribución a las Comunidades Autónomas a la recaudación de las
  actividades realizadas por medios electrónicos, informáticos o telemáticos del art. 3.h)? `true` =
  sí, porque la oración de relativo del párrafo primero determina esos medios y el art. 3.g) define
  por separado el juego presencial (lectura adoptada); `false` = no, se distribuye toda la
  recaudación que corresponda a los residentes de cada Comunidad.
  Caso: 1.000.000 € recaudados por apuestas presenciales de ámbito estatal quedan en el Estado con
  `true` y se reparten entre las Comunidades con `false`.
  Fuente: [LJ 48.11], párrafo primero; [LJ 3.g)] y [LJ 3.h)], que definen por separado el juego
  presencial y el electrónico. -/
  distribucionSoloDeLaRecaudacionElectronica : Bool := true

/-! ## Modalidades de juego y actividades gravadas -/

/-- [LJ 3] Modalidades de juego relevantes para el Título VII. Cada una corresponde a la definición
del art. 3 y a la letra del apartado 6 y al ordinal del apartado 7 del art. 48 que le tocan. -/
inductive Modalidad where
  /-- [LJ 3.b)] Loterías. -/
  | loteria
  /-- [LJ 48.7.1.1º] Apuestas deportivas del Estado sujetas al RD 419/1991. -/
  | apuestasDelEstado
  /-- [LJ 3.c) 1] Apuestas mutuas. -/
  | apuestasMutuas
  /-- [LJ 3.c) 2] Apuestas de contrapartida. -/
  | apuestasDeContrapartida
  /-- [LJ 3.c) 3] Apuestas cruzadas. -/
  | apuestasCruzadas
  /-- [LJ 3.d)] Rifas. -/
  | rifa
  /-- [LJ 3.e)] Concursos. -/
  | concurso
  /-- [LJ 3.f)] Otros juegos. -/
  | otrosJuegos
  /-- [LJ 3.i)] Combinaciones aleatorias con fines publicitarios o promocionales. -/
  | combinacionAleatoriaPublicitaria
  deriving Repr, DecidableEq

/-- Una actividad de juego con los datos que el Título VII necesita. -/
structure Actividad where
  /-- [LJ 3] Modalidad de juego. -/
  modalidad : Modalidad := .apuestasMutuas
  /-- [LJ 48.1] La actividad es de ámbito estatal (condición del hecho imponible del art. 2.1). -/
  deAmbitoEstatal : Bool := true
  /-- [LJ 48.7.1.3º] Rifa declarada de utilidad pública o benéfica. -/
  deUtilidadPublicaOBenefica : Bool := false
  /-- [LJ 48.6.b)] El sujeto pasivo percibe los importes jugados como ingresos propios. -/
  percibeLosImportesJugadosComoIngresosPropios : Bool := true
  /-- [LJ 3.h)] Se realiza por medios electrónicos, informáticos, telemáticos o interactivos. -/
  porMediosElectronicos : Bool := false
  /-- [LJ 48.11] Apuesta mutua deportivo-benéfica o apuesta mutua hípica estatal, cuya recaudación
  corresponde exclusivamente al Estado por el párrafo segundo. -/
  reservadaAlEstado : Bool := false
  /-- [LJ 48.11, párrafo tercero] Apuesta mutua deportiva que se comercializaba por la entidad pública
  empresarial Loterías y Apuestas del Estado hasta la constitución efectiva de la Sociedad Estatal, a la
  que el precepto llama apuesta deportivo-benéfica. Es un dato distinto de `reservadaAlEstado`: la
  reserva del párrafo segundo decide a quién corresponde la recaudación y esta condición, a qué
  obligaciones se afecta. Se modela por su origen, que es como la define el precepto, y no por el ordinal
  del apartado 7 por el que tributa. -/
  esApuestaDeportivoBenefica : Bool := false
  /-- [LJ 48.1] Sujeto al régimen foral de Concierto o Convenio Económico. -/
  sujetoARegimenForal : Bool := false
  /-- [LJ 48.1] Excluida por un Tratado o Convenio Internacional incorporado al ordenamiento. -/
  excluidaPorTratado : Bool := false
  /-- [LJ 48.2] El operador es el operador designado para la lotería de ámbito estatal. -/
  esOperadorDeLoteria : Bool := false
  deriving Repr

/-- El operador, con los dos requisitos que el art. 48.7.2 acumula para los tipos de Ceuta y
Melilla. -/
structure Operador where
  /-- [LJ 48.7.2] Residencia fiscal en Ceuta o Melilla. -/
  residenciaFiscalEnCeutaOMelilla : Bool := false
  /-- [LJ 48.7.2] Realmente radicada en la Ciudad Autónoma. -/
  realmenteRadicadaEnCeutaOMelilla : Bool := false
  deriving Repr

/-- [LJ 48.7] Escala de tipos aplicable. -/
inductive Territorio where
  /-- [LJ 48.7.1] Escala general. -/
  | restoDelEstado
  /-- [LJ 48.7.2] Escala de Ceuta y Melilla. -/
  | ceutaYMelilla
  deriving Repr, DecidableEq

/-! ## Hecho imponible y supuestos de no sujeción (art. 48.1 y 48.2) -/

/-- [LJ 48.1] [LJ 48.2] Está sujeta la autorización, celebración u organización de las actividades de
ámbito estatal del art. 2.1 y de las combinaciones aleatorias del art. 2.2.c), salvo los juegos de
lotería de ámbito estatal, «con independencia del operador, público o privado»; y sin perjuicio de
los regímenes forales y de los Tratados. -/
def Sujeta (a : Actividad) : Prop :=
  a.modalidad ≠ .loteria ∧ a.deAmbitoEstatal = true ∧ a.sujetoARegimenForal = false ∧
    a.excluidaPorTratado = false

instance (a : Actividad) : Decidable (Sujeta a) := by
  unfold Sujeta
  infer_instance

/-- [LJ 48.2] Los juegos de lotería de ámbito estatal no están sujetos. -/
theorem la_loteria_de_ambito_estatal_no_esta_sujeta :
    ¬ Sujeta { modalidad := Modalidad.loteria } := by decide

/-- [LJ 48.2] La no sujeción de la lotería es objetiva: el precepto la establece «con independencia
del operador, público o privado», de modo que vale para cualquier operador. -/
theorem la_no_sujecion_de_la_loteria_no_depende_del_operador (esOperadorDeLoteria : Bool) :
    ¬ Sujeta { modalidad := Modalidad.loteria, esOperadorDeLoteria := esOperadorDeLoteria } := by
  intro h
  exact h.1 rfl

/-- [LJ 48.2] El párrafo segundo sujeta al operador de lotería por los juegos distintos de la lotería
que organice o celebre. El «sin perjuicio» del art. 48.1 no se deroga: los regímenes forales de
Concierto y Convenio y los Tratados siguen desplazando la sujeción. -/
def SujetaPorElParrafoSegundo (a : Actividad) : Prop :=
  a.esOperadorDeLoteria = true ∧ a.modalidad ≠ .loteria ∧ a.deAmbitoEstatal = true ∧
    a.sujetoARegimenForal = false ∧ a.excluidaPorTratado = false

instance (a : Actividad) : Decidable (SujetaPorElParrafoSegundo a) := by
  unfold SujetaPorElParrafoSegundo
  infer_instance

/-- [LJ 48.2] El operador de lotería queda sujeto por una rifa de ámbito estatal que organice. -/
theorem el_operador_de_loteria_esta_sujeto_por_sus_rifas :
    SujetaPorElParrafoSegundo { modalidad := .rifa, esOperadorDeLoteria := true } := by decide

/-- [LJ 48.2] El operador de lotería no queda sujeto por su propia lotería: la excepción alcanza al
juego, no al operador. -/
theorem el_operador_de_loteria_no_esta_sujeto_por_su_loteria :
    ¬ SujetaPorElParrafoSegundo { modalidad := .loteria, esOperadorDeLoteria := true } := by decide

/-- [LJ 48.1] [LJ 48.2] El párrafo segundo no amplía el hecho imponible: como arrastra las reservas del
art. 48.1, todo lo que sujeta ya estaba sujeto por el apartado 1, y los dos predicados no pueden
contradecirse. -/
theorem el_parrafo_segundo_sujeta_lo_que_ya_estaba_sujeto (a : Actividad)
    (h : SujetaPorElParrafoSegundo a) : Sujeta a := by
  simp only [SujetaPorElParrafoSegundo] at h
  obtain ⟨-, hJuego, hAmbito, hForal, hTratado⟩ := h
  exact ⟨hJuego, hAmbito, hForal, hTratado⟩

/-- [LJ 48.1] El régimen foral de Concierto o Convenio desplaza también la sujeción del párrafo segundo
del art. 48.2: una rifa de ámbito estatal organizada por el operador de lotería desde un territorio
foral no queda sujeta por ese párrafo. -/
theorem el_regimen_foral_desplaza_la_sujecion_del_parrafo_segundo :
    ¬ SujetaPorElParrafoSegundo
        { modalidad := .rifa, esOperadorDeLoteria := true, sujetoARegimenForal := true } := by decide

/-- [LJ 48.1] Lo mismo hace un Tratado o Convenio Internacional incorporado al ordenamiento. -/
theorem el_tratado_desplaza_la_sujecion_del_parrafo_segundo :
    ¬ SujetaPorElParrafoSegundo
        { modalidad := .rifa, esOperadorDeLoteria := true, excluidaPorTratado := true } := by decide

example : Sujeta { modalidad := .rifa, esOperadorDeLoteria := true } := by decide

/-- [LJ 48.1] Una actividad que no es de ámbito estatal queda fuera del hecho imponible, porque el
precepto lo exige expresamente. -/
theorem la_actividad_no_estatal_no_esta_sujeta :
    ¬ Sujeta { modalidad := Modalidad.apuestasMutuas, deAmbitoEstatal := false } := by decide

/-- [LJ 48.1] El régimen foral de Concierto o Convenio desplaza la sujeción, porque el precepto lo
establece «sin perjuicio» de él. -/
theorem el_regimen_foral_desplaza_la_sujecion :
    ¬ Sujeta { modalidad := Modalidad.apuestasMutuas, sujetoARegimenForal := true } := by decide

/-- [LJ 48.1] Lo mismo hace un Tratado o Convenio Internacional incorporado al ordenamiento. -/
theorem el_tratado_desplaza_la_sujecion :
    ¬ Sujeta { modalidad := Modalidad.apuestasMutuas, excluidaPorTratado := true } := by decide

example : Sujeta { modalidad := Modalidad.apuestasDelEstado } := by decide
example : Sujeta { modalidad := Modalidad.combinacionAleatoriaPublicitaria } := by decide
example : ¬ Sujeta { modalidad := Modalidad.combinacionAleatoriaPublicitaria, deAmbitoEstatal := false } :=
  by decide

/-! ## Contribuyentes y responsables solidarios (arts. 48.4 y 48.5) -/

/-- [LJ 48.4] Clases de sujeto que el precepto admite como contribuyente. -/
inductive ClaseDeSujeto where
  /-- Persona física. -/
  | personaFisica
  /-- Persona jurídica. -/
  | personaJuridica
  /-- Entidad del apartado 4 del art. 35 de la Ley 58/2003, General Tributaria. -/
  | entidadDelArticulo35_4
  deriving Repr, DecidableEq

/-- Un candidato a contribuyente. -/
structure Candidato where
  /-- [LJ 48.4] Clase de sujeto. -/
  clase : ClaseDeSujeto := .personaJuridica
  /-- [LJ 48.4] Opera, organiza o desarrolla las actividades gravadas. -/
  operaOrganizaODesarrolla : Bool := false
  deriving Repr

/-- [LJ 48.4] Es contribuyente quien opera, organiza o desarrolla las actividades gravadas, sea
persona física, jurídica o entidad del art. 35.4 de la LGT. -/
def EsContribuyente (c : Candidato) : Prop :=
  c.operaOrganizaODesarrolla = true

instance (c : Candidato) : Decidable (EsContribuyente c) := by
  unfold EsContribuyente
  infer_instance

/-- [LJ 48.4] Quien no opera, organiza ni desarrolla la actividad no es contribuyente, sea cual sea su
clase de sujeto. -/
theorem quien_no_opera_no_es_contribuyente (cl : ClaseDeSujeto) :
    ¬ EsContribuyente { clase := cl } := by
  cases cl <;> decide

example : EsContribuyente { clase := .entidadDelArticulo35_4, operaOrganizaODesarrolla := true } :=
  by decide
example : EsContribuyente { clase := .personaFisica, operaOrganizaODesarrolla := true } := by decide

/-- Un interviniente en la actividad a efectos de la responsabilidad solidaria del art. 48.5. -/
structure Interviniente where
  /-- [LJ 48.5] Ofrece por cualquier medio actividades de juego a personas con residencia fiscal en
  España. -/
  ofreceJuegoAResidentesEnEspana : Bool := false
  /-- [LJ 48.5] Obtiene beneficios por el desarrollo del juego. -/
  obtieneBeneficios : Bool := false
  /-- [LJ 48.5] Es dueño o empresario de infraestructuras o prestador de servicios de la sociedad de
  la información. -/
  esInfraestructuraOServicio : Bool := false
  /-- [LJ 48.5] Debiera razonablemente presumir que las infraestructuras o servicios se utilizan o
  sirven específicamente para la celebración de actividades de juego reguladas. -/
  debieraPresumirElUsoEspecifico : Bool := false
  /-- [LJ 48.5] Ha constatado que los operadores tienen los necesarios títulos habilitantes. -/
  constatoLosTitulosHabilitantes : Bool := false
  deriving Repr

/-- [LJ 48.5] Es responsable solidario quien, sin haber constatado los títulos habilitantes, ofrece
juego a residentes en España u obtiene beneficios por el desarrollo del juego; y, además, el dueño de
infraestructuras o prestador de servicios que debiera razonablemente presumir el uso específico. -/
def EsResponsableSolidario (i : Interviniente) : Prop :=
  i.constatoLosTitulosHabilitantes = false ∧
    (i.ofreceJuegoAResidentesEnEspana = true ∨ i.obtieneBeneficios = true ∨
      (i.esInfraestructuraOServicio = true ∧ i.debieraPresumirElUsoEspecifico = true))

instance (i : Interviniente) : Decidable (EsResponsableSolidario i) := by
  unfold EsResponsableSolidario
  infer_instance

/-- [LJ 48.5] Quien constata los títulos habilitantes no responde, porque el precepto condiciona la
responsabilidad a «no haber constatado» su existencia. -/
theorem quien_constata_los_titulos_no_responde (i : Interviniente)
    (h : i.constatoLosTitulosHabilitantes = true) : ¬ EsResponsableSolidario i := by
  unfold EsResponsableSolidario
  rw [h]
  simp

/-- [LJ 48.5] El prestador de servicios de la sociedad de la información responde solo si debiera
presumir razonablemente el uso específico; el que ofrece juego a residentes, sin embargo, responde
sin necesidad de esa presunción, porque el precepto no se la exige. -/
theorem la_presuncion_solo_se_exige_a_la_infraestructura :
    ¬ EsResponsableSolidario { esInfraestructuraOServicio := true } ∧
      EsResponsableSolidario { ofreceJuegoAResidentesEnEspana := true } := by decide

example : EsResponsableSolidario { obtieneBeneficios := true } := by decide
example :
    EsResponsableSolidario { esInfraestructuraOServicio := true, debieraPresumirElUsoEspecifico := true } :=
  by decide
example : ¬ EsResponsableSolidario { obtieneBeneficios := true, constatoLosTitulosHabilitantes := true } :=
  by decide

/-! ## Devengo (art. 48.3) -/

/-- [LJ 48.3] Momento del devengo del impuesto. -/
inductive Devengo where
  /-- Con la autorización, celebración u organización de la actividad puntual. -/
  | conLaAutorizacionCelebracionUOrganizacion
  /-- El primer día de cada año natural, en las que se extienden a periodos temporales. -/
  | elPrimerDiaDeCadaAnioNatural
  /-- En la fecha de la autorización, el año en que se obtiene. -/
  | enLaFechaDeLaAutorizacion
  deriving Repr, DecidableEq

/-- Una autorización, celebración u organización, con los datos que el Título VII necesita para el
devengo y para la liquidación. -/
structure Ejercicio where
  /-- [LJ 48.3] Se extiende a periodos temporales. -/
  seExtiendeAPeriodos : Bool := false
  /-- [LJ 48.3] Es el año en que se obtiene la autorización. -/
  anioEnQueSeObtieneLaAutorizacion : Bool := false
  /-- [LJ 48.8] El devengo se produce con la celebración u organización de la actividad. -/
  devengaConLaCelebracionUOrganizacion : Bool := false
  /-- [LJ 48.8] Es posible practicar la liquidación definitiva. -/
  esPosibleLaLiquidacionDefinitiva : Bool := true
  deriving Repr

/-- [LJ 48.3] El devengo se produce con la autorización, celebración u organización; si se extiende a
periodos, el primer día de cada año natural, salvo el año en que se obtiene la autorización, en que
se produce en la fecha de la autorización. -/
def devengo (e : Ejercicio) : Devengo :=
  if e.seExtiendeAPeriodos = false then .conLaAutorizacionCelebracionUOrganizacion
  else if e.anioEnQueSeObtieneLaAutorizacion = true then .enLaFechaDeLaAutorizacion
  else .elPrimerDiaDeCadaAnioNatural

/-- [LJ 48.3] La actividad puntual devenga con la autorización, celebración u organización. -/
theorem la_actividad_puntual_devenga_con_la_celebracion :
    devengo {} = .conLaAutorizacionCelebracionUOrganizacion := by decide

/-- [LJ 48.3] La actividad que se extiende a periodos devenga el primer día de cada año natural. -/
theorem la_actividad_periodica_devenga_el_primero_de_enero :
    devengo { seExtiendeAPeriodos := true } = .elPrimerDiaDeCadaAnioNatural := by decide

/-- [LJ 48.3] El año en que se obtiene la autorización devenga en su fecha y no el 1 de enero. -/
theorem el_anio_de_la_autorizacion_devenga_en_su_fecha :
    devengo { seExtiendeAPeriodos := true, anioEnQueSeObtieneLaAutorizacion := true } =
      .enLaFechaDeLaAutorizacion := by decide

/-- [LJ 48.3] La extensión a periodos es lo único que separa el devengo puntual del anual: sin ella,
el año de la autorización no cambia nada. -/
theorem sin_extension_a_periodos_el_anio_de_la_autorizacion_es_irrelevante :
    devengo { anioEnQueSeObtieneLaAutorizacion := true } =
      devengo ({} : Ejercicio) := by decide

/-! ## Base imponible (art. 48.6) -/

/-- [LJ 48.6] Datos económicos de una actividad de juego. -/
structure Ingresos where
  /-- [LJ 48.6.a)] Importe total de las cantidades dedicadas a la participación en el juego. Cuando el
  importe se satisface por instrumentos de tarificación adicional, es el que resulta de
  `cantidadDedicadaALaParticipacion`, ya excluidos el impuesto indirecto y, en su caso, el coste de la
  llamada ([LJ 48.6], párrafos cuarto y quinto). -/
  jugado : Centimos := 0
  /-- [LJ 48.6.a)] Cualquier otro ingreso directamente derivado de la organización o celebración. -/
  otros : Centimos := 0
  /-- [LJ 48.6.b)] Premios satisfechos por el operador a los participantes. -/
  premios : Centimos := 0
  /-- [LJ 48.6.b)] Comisiones y cantidades por servicios relacionados pagadas por los jugadores al
  sujeto pasivo. -/
  comisionesYServicios : Centimos := 0
  /-- [LJ 48.6, párrafo segundo] Valor de mercado de los premios ofrecidos o ventajas concedidas en
  las combinaciones aleatorias. -/
  valorDeMercadoDeLosPremios : Centimos := 0
  /-- [LJ 49.5.f)] Importe de lo ganado por los jugadores, en las apuestas cruzadas. -/
  ganadoPorLosJugadores : Centimos := 0
  deriving Repr

/-- [LJ 48.6.a)] Ingresos brutos: las cantidades dedicadas a la participación más cualquier otro
ingreso directamente derivado de la organización o celebración. -/
def Ingresos.brutos (i : Ingresos) : Centimos :=
  i.jugado + i.otros

/-- [LJ 48.6.b)] Ingresos netos: los brutos menos los premios satisfechos a los participantes.
`Centimos` es `Nat`, de modo que la resta se detiene en cero. -/
def Ingresos.netos (i : Ingresos) : Centimos :=
  i.brutos - i.premios

theorem los_ingresos_netos_no_superan_los_brutos (i : Ingresos) : i.netos ≤ i.brutos := by
  unfold Ingresos.netos
  exact Nat.sub_le _ _

/-- [LJ 48.6.b)] La base se integra por las comisiones y las cantidades por servicios cuando se trata
de apuestas cruzadas o de juegos en los que el sujeto pasivo no obtiene como ingresos propios los
importes jugados. -/
def ReglaDeComisiones (a : Actividad) : Prop :=
  a.modalidad = .apuestasCruzadas ∨ a.percibeLosImportesJugadosComoIngresosPropios = false

instance (a : Actividad) : Decidable (ReglaDeComisiones a) := by
  unfold ReglaDeComisiones
  infer_instance

/-- [LJ 48.6] La base imponible según la modalidad: los ingresos brutos en las apuestas deportivas del
Estado (letra a), el valor de mercado de los premios en las combinaciones aleatorias, las comisiones
en las apuestas cruzadas y los ingresos netos en las demás (letra b). -/
def baseImponible (a : Actividad) (i : Ingresos) (c : Criterios := {}) : Centimos :=
  match a.modalidad with
  | .combinacionAleatoriaPublicitaria => i.valorDeMercadoDeLosPremios
  | .apuestasDelEstado => i.brutos
  | _ =>
    if ReglaDeComisiones a then
      i.comisionesYServicios +
        (if c.apuestasCruzadasSumanLosDemasIngresos = true then i.otros else 0)
    else i.netos

/-- [LJ 48.6.a)] En las apuestas deportivas del Estado la base son los ingresos brutos: los premios no
se deducen. -/
theorem las_apuestas_del_estado_tributan_sobre_los_ingresos_brutos :
    baseImponible { modalidad := .apuestasDelEstado } { jugado := 100000, premios := 80000 } = 100000 :=
  by decide

/-- [LJ 48.6.b)] En las apuestas mutuas la base son los ingresos netos: los premios se deducen. -/
theorem las_apuestas_mutuas_tributan_sobre_los_ingresos_netos :
    baseImponible { modalidad := .apuestasMutuas } { jugado := 100000, premios := 80000 } = 20000 :=
  by decide

/-- [LJ 48.6] La base de las apuestas deportivas del Estado y la de las apuestas mutuas difieren en los
premios satisfechos, y solo en ellos. -/
theorem la_diferencia_entre_las_dos_bases_son_los_premios :
    baseImponible { modalidad := .apuestasDelEstado } { jugado := 100000, premios := 80000 } -
        baseImponible { modalidad := .apuestasMutuas } { jugado := 100000, premios := 80000 } =
      80000 := by decide

/-- [LJ 48.6.b)] En las apuestas cruzadas la base son las comisiones y los servicios pagados por los
jugadores, y no el importe jugado. -/
theorem las_apuestas_cruzadas_tributan_sobre_las_comisiones :
    baseImponible { modalidad := .apuestasCruzadas }
        { jugado := 1000000, premios := 950000, comisionesYServicios := 50000 } = 50000 := by decide

/-- [LJ 48.6.b)] La regla de las comisiones no depende de que la apuesta sea cruzada: alcanza a
cualquier juego en que el sujeto pasivo no perciba los importes jugados como ingresos propios. -/
theorem la_regla_de_comisiones_alcanza_a_los_otros_juegos :
    baseImponible { modalidad := .otrosJuegos, percibeLosImportesJugadosComoIngresosPropios := false }
        { jugado := 1000000, premios := 950000, comisionesYServicios := 50000 } = 50000 := by decide

/-- [LJ 48.6.b)] Con la lectura acumulativa, la base de las apuestas cruzadas suma además los otros
ingresos directamente derivados. -/
theorem con_la_lectura_acumulativa_la_base_cruzada_crece :
    baseImponible { modalidad := .apuestasCruzadas }
        { comisionesYServicios := 100000, otros := 50000 }
        { apuestasCruzadasSumanLosDemasIngresos := true } = 150000 := by decide

/-- [LJ 48.6, párrafo segundo] En las combinaciones aleatorias la base es el valor de mercado de los
premios ofrecidos o de las ventajas concedidas, y no lo jugado. -/
theorem las_combinaciones_aleatorias_tributan_sobre_los_premios :
    baseImponible { modalidad := .combinacionAleatoriaPublicitaria }
        { jugado := 1000000, valorDeMercadoDeLosPremios := 300000 } = 300000 := by decide

/-! ### Tarificación adicional (art. 48.6, párrafos cuarto y quinto) -/

/-- [LJ 48.6, párrafo cuarto] [LJ 48.6, párrafo quinto] Cobro del importe satisfecho por el jugador a
través de instrumentos de tarificación adicional, con los datos que el precepto necesita para fijar la
cantidad dedicada a la participación en el juego. -/
structure CobroPorTarificacionAdicional where
  /-- [LJ 48.6, párrafo cuarto] El importe se satisface a través de instrumentos de tarificación
  adicional. -/
  seSatisfacePorTarificacionAdicional : Bool := false
  /-- [LJ 48.6, párrafo cuarto] Importe satisfecho por el jugador —el de la tarificación adicional
  cuando el cobro se hace por esos instrumentos—, impuesto indirecto incluido. -/
  importeSatisfechoPorElJugador : Centimos := 0
  /-- [LJ 48.6, párrafo cuarto] Impuesto indirecto correspondiente, comprendido en ese importe. -/
  impuestoIndirecto : Centimos := 0
  /-- [LJ 48.6, párrafo quinto] Resulta de aplicación el art. 16 del Texto Refundido de la Ley del
  Impuesto sobre Sociedades, aprobado por el Real Decreto Legislativo 4/2004. -/
  resulteAplicableElArticulo16DelTRLIS : Bool := false
  /-- [LJ 48.6, párrafo quinto] Coste de la llamada determinado de acuerdo al valor de mercado. -/
  costeDeLaLlamadaASuValorDeMercado : Centimos := 0
  deriving Repr

/-- [LJ 48.6, párrafo cuarto] El importe se satisface a través de instrumentos de tarificación adicional,
supuesto en que el precepto desplaza la regla general y fija la cantidad dedicada a la participación en
el juego. -/
def EsTarificacionAdicional (t : CobroPorTarificacionAdicional) : Prop :=
  t.seSatisfacePorTarificacionAdicional = true

instance (t : CobroPorTarificacionAdicional) : Decidable (EsTarificacionAdicional t) := by
  unfold EsTarificacionAdicional
  infer_instance

/-- [LJ 48.6, párrafo quinto] Dentro de la tarificación adicional, el coste de la llamada se excluye solo
cuando resulta de aplicación el art. 16 del Texto Refundido de la Ley del Impuesto sobre Sociedades. -/
def ExcluyeElCosteDeLaLlamada (t : CobroPorTarificacionAdicional) : Prop :=
  EsTarificacionAdicional t ∧ t.resulteAplicableElArticulo16DelTRLIS = true

instance (t : CobroPorTarificacionAdicional) : Decidable (ExcluyeElCosteDeLaLlamada t) := by
  unfold ExcluyeElCosteDeLaLlamada
  infer_instance

/-- [LJ 48.6, párrafos cuarto y quinto] Cantidad dedicada a la participación en el juego. Fuera de la
tarificación adicional es el importe satisfecho por el jugador; en la tarificación adicional es el
importe de la tarificación, excluido el impuesto indirecto correspondiente y, cuando resulta de
aplicación el art. 16 del Texto Refundido de la Ley del Impuesto sobre Sociedades, excluido también el
coste de la llamada determinado a valor de mercado, sin computar los impuestos indirectos que recaigan
sobre las operaciones.
Simplificación: las dos exclusiones se aplican como restas sucesivas sobre `Centimos`, que es `Nat`, de
modo que la resta se detiene en cero y el orden de las exclusiones no altera el resultado mientras
ninguna de ellas supere el importe.
Caso: 1.210 € de tarificación con 210 € de IVA dejan 1.000 € de cantidad dedicada; si además se excluye
un coste de llamada de 300 €, 700 €.
Fuente: [LJ 48.6], párrafos cuarto y quinto. -/
def cantidadDedicadaALaParticipacion (t : CobroPorTarificacionAdicional) : Centimos :=
  if EsTarificacionAdicional t then
    t.importeSatisfechoPorElJugador - t.impuestoIndirecto -
      (if t.resulteAplicableElArticulo16DelTRLIS = true then t.costeDeLaLlamadaASuValorDeMercado
       else 0)
  else t.importeSatisfechoPorElJugador

/-- [LJ 48.6, párrafo cuarto] En la tarificación adicional no se computa el impuesto indirecto: de
1.210 € satisfechos con 210 € de IVA, la cantidad dedicada a la participación es 1.000 €. -/
theorem la_tarificacion_adicional_excluye_el_impuesto_indirecto :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 1210,
          impuestoIndirecto := euros 210 } = euros 1000 := by decide

/-- [LJ 48.6, párrafo quinto] Sin el art. 16 del Texto Refundido de la Ley del Impuesto sobre Sociedades
el coste de la llamada no se excluye, aunque conste: solo se descuenta el impuesto indirecto. -/
theorem sin_el_articulo_16_no_se_excluye_el_coste_de_la_llamada :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 1210,
          impuestoIndirecto := euros 210, costeDeLaLlamadaASuValorDeMercado := euros 300 } =
      euros 1000 := by decide

/-- [LJ 48.6, párrafo quinto] Con el art. 16 del Texto Refundido de la Ley del Impuesto sobre Sociedades
se excluye además el coste de la llamada determinado a valor de mercado. -/
theorem con_el_articulo_16_se_excluye_el_coste_de_la_llamada :
    cantidadDedicadaALaParticipacion
        { seSatisfacePorTarificacionAdicional := true, importeSatisfechoPorElJugador := euros 1210,
          impuestoIndirecto := euros 210, resulteAplicableElArticulo16DelTRLIS := true,
          costeDeLaLlamadaASuValorDeMercado := euros 300 } = euros 700 := by decide

/-- [LJ 48.6, párrafos cuarto y quinto] La regla solo alcanza al cobro por tarificación adicional: por
otros medios se computa el importe satisfecho, sin excluir el impuesto indirecto ni el coste de la
llamada. -/
theorem fuera_de_la_tarificacion_adicional_se_computa_lo_satisfecho :
    cantidadDedicadaALaParticipacion
        { importeSatisfechoPorElJugador := euros 1210, impuestoIndirecto := euros 210,
          resulteAplicableElArticulo16DelTRLIS := true,
          costeDeLaLlamadaASuValorDeMercado := euros 300 } = euros 1210 := by decide

/-- [LJ 48.6, párrafo quinto] El coste de la llamada no se excluye en un cobro que no es por
tarificación adicional, aunque resulte de aplicación el art. 16. -/
theorem el_coste_de_la_llamada_solo_se_excluye_en_la_tarificacion_adicional :
    ¬ ExcluyeElCosteDeLaLlamada { resulteAplicableElArticulo16DelTRLIS := true } ∧
      ExcluyeElCosteDeLaLlamada
        { seSatisfacePorTarificacionAdicional := true,
          resulteAplicableElArticulo16DelTRLIS := true } := by decide

/-- [LJ 48.6] La cantidad dedicada por tarificación adicional es la que entra en la base de la letra b):
una rifa cuyos 1.210 € de tarificación incluyen 210 € de IVA tiene 1.000 € de base, y no 1.210 €. -/
example :
    baseImponible { modalidad := .rifa }
        { jugado :=
            cantidadDedicadaALaParticipacion
              { seSatisfacePorTarificacionAdicional := true,
                importeSatisfechoPorElJugador := euros 1210, impuestoIndirecto := euros 210 } } =
      euros 1000 := by
  decide

example :
    EsTarificacionAdicional
      { seSatisfacePorTarificacionAdicional := true } := by decide
example : ¬ EsTarificacionAdicional {} := by decide

/-- [LJ 48.6] La base de una rifa sin premios coincide con sus ingresos brutos: es el caso en que las
dos letras dan el mismo resultado. -/
theorem sin_premios_las_dos_letras_coinciden :
    baseImponible { modalidad := .rifa } { jugado := 250000 } =
      baseImponible { modalidad := .apuestasDelEstado } { jugado := 250000 } := by decide

/-! ## Tipos de gravamen (art. 48.7) -/

/-- [LJ 48.7.2] Los tipos de Ceuta y Melilla exigen residencia fiscal en la Ciudad Autónoma **y**
radicación real en ella: el precepto los acumula con «y». -/
def territorioDelTipo (o : Operador) : Territorio :=
  if o.residenciaFiscalEnCeutaOMelilla = true ∧ o.realmenteRadicadaEnCeutaOMelilla = true then
    .ceutaYMelilla
  else .restoDelEstado

/-- [LJ 48.7.2] Ni la mera residencia fiscal ni la mera radicación bastan: hacen falta las dos. -/
theorem la_mera_residencia_no_reduce_el_tipo :
    territorioDelTipo { residenciaFiscalEnCeutaOMelilla := true } = .restoDelEstado := by decide

theorem la_mera_radicacion_no_reduce_el_tipo :
    territorioDelTipo { realmenteRadicadaEnCeutaOMelilla := true } = .restoDelEstado := by decide

theorem residencia_y_radicacion_reducen_el_tipo :
    territorioDelTipo
        { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true } =
      .ceutaYMelilla := by decide

/-- [LJ 48.7.1] Tipos del apartado 1, en puntos básicos: 22 por ciento para las apuestas deportivas del
Estado sobre la base de la letra a); 20 por ciento para las apuestas mutuas, de contrapartida y
cruzadas, para las rifas —salvo las de utilidad pública o benéfica, al 5—, para los concursos y otros
juegos; y 10 por ciento para las combinaciones aleatorias. -/
def tipoGeneral (a : Actividad) : PuntosBasicos :=
  match a.modalidad with
  | .loteria => 0
  | .apuestasDelEstado => 2200
  | .apuestasMutuas => 2000
  | .apuestasDeContrapartida => 2000
  | .apuestasCruzadas => 2000
  | .rifa => if a.deUtilidadPublicaOBenefica = true then 500 else 2000
  | .concurso => 2000
  | .otrosJuegos => 2000
  | .combinacionAleatoriaPublicitaria => 1000

/-- [LJ 48.7.2] Tipos de las operadoras con residencia fiscal en Ceuta y Melilla y realmente radicadas
allí: 22 por ciento para las apuestas deportivas del Estado; 10 por ciento para las apuestas, las
rifas —salvo las de utilidad pública o benéfica, al 2,5—, los concursos y otros juegos; y 5 por
ciento para las combinaciones aleatorias. -/
def tipoCeutaYMelilla (a : Actividad) : PuntosBasicos :=
  match a.modalidad with
  | .loteria => 0
  | .apuestasDelEstado => 2200
  | .apuestasMutuas => 1000
  | .apuestasDeContrapartida => 1000
  | .apuestasCruzadas => 1000
  | .rifa => if a.deUtilidadPublicaOBenefica = true then 250 else 1000
  | .concurso => 1000
  | .otrosJuegos => 1000
  | .combinacionAleatoriaPublicitaria => 500

/-- [LJ 48.7] Tipo aplicable según la escala que corresponda al operador. -/
def tipoDeGravamen (a : Actividad) (o : Operador) : PuntosBasicos :=
  match territorioDelTipo o with
  | .restoDelEstado => tipoGeneral a
  | .ceutaYMelilla => tipoCeutaYMelilla a

/-- [LJ 48.7.1.2º] El tipo de las apuestas mutuas es el 20 por ciento. -/
theorem el_tipo_de_las_apuestas_mutuas_es_el_veinte_por_ciento :
    tipoGeneral { modalidad := .apuestasMutuas } = 2000 := rfl

/-- [LJ 48.7.1.1º] El tipo de las apuestas deportivas del Estado es el 22 por ciento. -/
theorem el_tipo_de_las_apuestas_del_estado_es_el_veintidos_por_ciento :
    tipoGeneral { modalidad := .apuestasDelEstado } = 2200 := rfl

/-- [LJ 48.7.1.5º] Las combinaciones aleatorias tributan a la mitad que los concursos y otros juegos,
porque el ordinal 5.º les da el 10 por ciento. -/
theorem las_combinaciones_aleatorias_tributan_a_la_mitad :
    tipoGeneral { modalidad := .combinacionAleatoriaPublicitaria } * 2 =
      tipoGeneral { modalidad := .concurso } := by decide

/-- [LJ 48.7.1.3º] La declaración de utilidad pública o benéfica solo beneficia a las rifas: un
concurso declarado de utilidad pública sigue al 20 por ciento. -/
theorem la_utilidad_publica_solo_reduce_las_rifas :
    tipoGeneral { modalidad := .concurso, deUtilidadPublicaOBenefica := true } = 2000 ∧
      tipoGeneral { modalidad := .rifa, deUtilidadPublicaOBenefica := true } = 500 := by decide

/-- [LJ 48.7.2.1º] Las apuestas deportivas del Estado no se reducen en Ceuta y Melilla: el ordinal
1.º del apartado 2 repite el 22 por ciento. -/
theorem las_apuestas_del_estado_tributan_igual_en_ceuta_y_melilla :
    tipoCeutaYMelilla { modalidad := .apuestasDelEstado } =
      tipoGeneral { modalidad := .apuestasDelEstado } := by decide

/-- [LJ 48.7.2.2º] Las apuestas se reducen a la mitad en Ceuta y Melilla. -/
theorem las_apuestas_bajan_a_la_mitad_en_ceuta_y_melilla :
    tipoCeutaYMelilla { modalidad := .apuestasMutuas } * 2 =
      tipoGeneral { modalidad := .apuestasMutuas } := by decide

/-- [LJ 48.7.2.3º] La rifa de utilidad pública en Ceuta y Melilla tributa al 2,5 por ciento, que es la
mitad del 5 por ciento general. -/
theorem la_rifa_benefica_baja_a_la_mitad_en_ceuta_y_melilla :
    tipoCeutaYMelilla { modalidad := .rifa, deUtilidadPublicaOBenefica := true } * 2 =
      tipoGeneral { modalidad := .rifa, deUtilidadPublicaOBenefica := true } := by decide

/-- [LJ 48.7] La escala de Ceuta y Melilla no es más gravosa que la general en ninguna modalidad
sujeta. -/
theorem la_escala_de_ceuta_y_melilla_no_es_mas_gravosa (m : Modalidad) (up : Bool) :
    tipoCeutaYMelilla { modalidad := m, deUtilidadPublicaOBenefica := up } ≤
      tipoGeneral { modalidad := m, deUtilidadPublicaOBenefica := up } := by
  cases m <;> cases up <;> decide

/-- [LJ 48.7.3] Incremento máximo que puede aprobar una Comunidad Autónoma: el 20 por ciento del tipo,
en puntos básicos. -/
def incrementoMaximoAutonomico (t : PuntosBasicos) : PuntosBasicos :=
  t * 20 / 100

/-- [LJ 48.7.3] El incremento máximo es exactamente el 20 por ciento —y no veinte puntos— de los cinco
tipos de cada apartado. -/
theorem el_incremento_maximo_es_el_veinte_por_ciento :
    incrementoMaximoAutonomico 2200 = 440 ∧ incrementoMaximoAutonomico 2000 = 400 ∧
      incrementoMaximoAutonomico 1000 = 200 ∧ incrementoMaximoAutonomico 500 = 100 ∧
      incrementoMaximoAutonomico 250 = 50 := by decide

/-- [LJ 48.7.3] El incremento autonómico no disminuye al crecer el tipo. -/
theorem el_incremento_crece_con_el_tipo {t u : PuntosBasicos} (h : t ≤ u) :
    incrementoMaximoAutonomico t ≤ incrementoMaximoAutonomico u := by
  unfold incrementoMaximoAutonomico
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 20 h)

/-- [LJ 48.7.3] La parte proporcional de la base correspondiente a la participación de los residentes
en la Comunidad Autónoma que eleva los tipos. -/
def parteProporcional (base totalJugado jugadoPorResidentes : Centimos) : Centimos :=
  base * jugadoPorResidentes / totalJugado

/-- [LJ 48.7.3] Una Comunidad sin residentes que hayan jugado no tiene parte proporcional, y por tanto
no hay incremento que aplicarle. -/
theorem la_comunidad_sin_residentes_no_tiene_parte (base totalJugado : Centimos) :
    parteProporcional base totalJugado 0 = 0 := by
  unfold parteProporcional
  simp

/-- [LJ 48.7.3] La parte proporcional crece con las cantidades jugadas por los residentes. -/
theorem la_parte_proporcional_crece_con_los_residentes {j j' : Centimos} (h : j ≤ j')
    (base totalJugado : Centimos) :
    parteProporcional base totalJugado j ≤ parteProporcional base totalJugado j' := by
  unfold parteProporcional
  exact Nat.div_le_div_right (Nat.mul_le_mul_left base h)

/-- [LJ 48.7] Cuota íntegra del impuesto, que es cero si la actividad no está sujeta. -/
def cuotaIntegra (a : Actividad) (o : Operador) (i : Ingresos) (c : Criterios := {}) : Centimos :=
  if Sujeta a then aplicarPuntosBasicos (baseImponible a i c) (tipoDeGravamen a o) else 0

/-- [LJ 48.2] La lotería de ámbito estatal no tributa. -/
theorem la_loteria_no_tributa (o : Operador) (i : Ingresos) (c : Criterios) :
    cuotaIntegra { modalidad := Modalidad.loteria } o i c = 0 := by
  unfold cuotaIntegra
  exact ite_eq_right (by decide)

/-- [LJ 48.1] La actividad que no es de ámbito estatal no tributa. -/
theorem la_actividad_no_estatal_no_tributa (o : Operador) (i : Ingresos) (c : Criterios) :
    cuotaIntegra { modalidad := Modalidad.apuestasMutuas, deAmbitoEstatal := false } o i c = 0 := by
  unfold cuotaIntegra
  exact ite_eq_right (by decide)

/-- [LJ 48.7] La cuota íntegra crece con la base imponible. -/
theorem la_cuota_integra_crece_con_la_base {a b : Centimos} (h : a ≤ b) (pb : PuntosBasicos) :
    aplicarPuntosBasicos a pb ≤ aplicarPuntosBasicos b pb := by
  unfold aplicarPuntosBasicos
  exact Nat.div_le_div_right (Nat.mul_le_mul_right pb h)

example : cuotaIntegra { modalidad := .apuestasMutuas } {} { jugado := euros 1000, premios := euros 800 } =
    euros 40 := by decide
example : cuotaIntegra { modalidad := .apuestasDelEstado } {}
    { jugado := euros 1000, premios := euros 800 } = euros 220 := by decide
example : cuotaIntegra { modalidad := .rifa, deUtilidadPublicaOBenefica := true } {}
    { jugado := euros 1000 } = euros 50 := by decide
example : cuotaIntegra { modalidad := .combinacionAleatoriaPublicitaria } {}
    { valorDeMercadoDeLosPremios := euros 1000 } = euros 100 := by decide

/-- [LJ 48.7.3] Cuota con el incremento que una Comunidad Autónoma puede aprobar: el tipo general
sobre toda la base, más el incremento sobre la parte proporcional de los residentes en ella. -/
def cuotaConIncrementoAutonomico (a : Actividad) (o : Operador) (i : Ingresos) (elevado : Bool)
    (jugadoPorResidentesEnLaComunidad : Centimos) (c : Criterios := {}) : Centimos :=
  let base := baseImponible a i c
  let t := tipoDeGravamen a o
  let incremento := if elevado = true then incrementoMaximoAutonomico t else 0
  if Sujeta a then
    aplicarPuntosBasicos base t +
      aplicarPuntosBasicos (parteProporcional base i.jugado jugadoPorResidentesEnLaComunidad) incremento
  else 0

/-- [LJ 48.7.3] Si la Comunidad Autónoma no eleva los tipos, la cuota con incremento es la cuota
íntegra: el incremento no se presume. -/
theorem sin_elevacion_no_hay_incremento (a : Actividad) (o : Operador) (i : Ingresos)
    (j : Centimos) (c : Criterios) :
    cuotaConIncrementoAutonomico a o i false j c = cuotaIntegra a o i c := by
  unfold cuotaConIncrementoAutonomico cuotaIntegra
  simp [aplicarPuntosBasicos]

example : cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
    { jugado := euros 1000, premios := euros 800 } true (euros 1000) = euros 48 := by decide
example : cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
    { jugado := euros 1000, premios := euros 800 } false (euros 1000) = euros 40 := by decide
example : cuotaConIncrementoAutonomico { modalidad := .apuestasMutuas } {}
    { jugado := euros 1000, premios := euros 800 } true (euros 500) = euros 44 := by decide

/-! ## Liquidación y gestión (arts. 48.8, 48.9 y 48.10) -/

/-- [LJ 48.8] Trimestres de un año natural, que son los periodos en que se autoliquida. -/
def periodosDeAutoliquidacion : Nat := 4

/-- [LJ 48.8] Meses del plazo de autoliquidación, que es el mes siguiente al final de cada trimestre. -/
def mesesParaAutoliquidar : Nat := 1

/-- [LJ 48.8] Días para acreditar el importe definitivo de los ingresos, contados desde la
finalización de la actividad. -/
def diasParaAcreditarLosIngresos : Nat := 20

/-- [LJ 48.8] En las actividades que alcanzan a periodos temporales, el obligado declara y autoliquida
trimestralmente. -/
def AutoliquidaTrimestralmente (e : Ejercicio) : Prop :=
  e.seExtiendeAPeriodos = true

instance (e : Ejercicio) : Decidable (AutoliquidaTrimestralmente e) := by
  unfold AutoliquidaTrimestralmente
  infer_instance

/-- [LJ 48.8] En otro caso el impuesto se liquida por la Administración, salvo que el devengo se
produzca con la celebración u organización, o que no sea posible la liquidación definitiva en los
supuestos de autorización, en cuyo caso hay una liquidación provisional a cuenta. -/
def ExigeLiquidacionProvisionalACuenta (e : Ejercicio) : Prop :=
  e.seExtiendeAPeriodos = false ∧
    (e.devengaConLaCelebracionUOrganizacion = true ∨
      e.esPosibleLaLiquidacionDefinitiva = false)

instance (e : Ejercicio) : Decidable (ExigeLiquidacionProvisionalACuenta e) := by
  unfold ExigeLiquidacionProvisionalACuenta
  infer_instance

/-- [LJ 48.8] La actividad periódica se autoliquida y no se liquida por la Administración. -/
theorem la_actividad_periodica_autoliquida :
    AutoliquidaTrimestralmente { seExtiendeAPeriodos := true } ∧
      ¬ ExigeLiquidacionProvisionalACuenta { seExtiendeAPeriodos := true } := by decide

/-- [LJ 48.8] La actividad puntual que devenga con la celebración exige liquidación provisional a
cuenta. -/
theorem la_actividad_puntual_devengada_al_celebrarse_exige_provisional :
    ExigeLiquidacionProvisionalACuenta
      { devengaConLaCelebracionUOrganizacion := true } := by decide

/-- [LJ 48.8] La actividad puntual autorizada, si es posible la liquidación definitiva y el devengo no
se produce con la celebración, no exige provisional: se liquida por la Administración. -/
theorem la_actividad_puntual_autorizada_no_exige_provisional :
    ¬ ExigeLiquidacionProvisionalACuenta {} := by decide

/-- [LJ 48.8] La autorización en la que no es posible la liquidación definitiva exige también la
provisional a cuenta, aunque el devengo no se produzca con la celebración. -/
theorem sin_liquidacion_definitiva_hay_provisional :
    ExigeLiquidacionProvisionalACuenta { esPosibleLaLiquidacionDefinitiva := false } := by decide

/-- [LJ 48.3] [LJ 48.8] Un solo devengo anual convive con cuatro autoliquidaciones: el devengo es
anual y la autoliquidación, trimestral. -/
theorem un_devengo_anual_y_cuatro_autoliquidaciones (e : Ejercicio)
    (h : e.seExtiendeAPeriodos = true) (hAnio : e.anioEnQueSeObtieneLaAutorizacion = false) :
    devengo e = .elPrimerDiaDeCadaAnioNatural ∧ periodosDeAutoliquidacion = 4 := by
  refine ⟨?_, rfl⟩
  simp [devengo, h, hAnio]

/-- [LJ 48.8] El plazo para acreditar los ingresos definitivos es de veinte días. -/
theorem el_plazo_para_acreditar_es_de_veinte_dias : diasParaAcreditarLosIngresos = 20 := rfl

/-- [LJ 48.8] El plazo de autoliquidación es de un mes por cada trimestre, de modo que hay cuatro al
año. -/
theorem hay_cuatro_plazos_de_un_mes_al_anio :
    periodosDeAutoliquidacion = 4 ∧ mesesParaAutoliquidar = 1 := by decide

/-- [LJ 48.9] Funciones cuya titularidad el precepto atribuye a la Agencia Estatal de Administración
Tributaria. -/
inductive Funcion where
  /-- Gestión. -/
  | gestion
  /-- Recaudación. -/
  | recaudacion
  /-- Liquidación. -/
  | liquidacion
  /-- Inspección. -/
  | inspeccion
  deriving Repr, DecidableEq

/-- [LJ 48.9] Funciones cedidas a la Comunidad Autónoma por su Estatuto o por las leyes de cesión de
tributos. -/
structure Cesion where
  /-- Gestión cedida. -/
  gestion : Bool := false
  /-- Recaudación cedida. -/
  recaudacion : Bool := false
  /-- Liquidación cedida. -/
  liquidacion : Bool := false
  /-- Inspección cedida. -/
  inspeccion : Bool := false
  deriving Repr

/-- [LJ 48.9] La Agencia Estatal de Administración Tributaria ejerce cada función salvo que la cesión
alcance a esa función. -/
def LaAgenciaEjerce (f : Funcion) (c : Cesion) : Bool :=
  match f with
  | .gestion => !c.gestion
  | .recaudacion => !c.recaudacion
  | .liquidacion => !c.liquidacion
  | .inspeccion => !c.inspeccion

theorem sin_cesion_la_agencia_ejerce_las_cuatro_funciones :
    LaAgenciaEjerce .gestion {} = true ∧ LaAgenciaEjerce .recaudacion {} = true ∧
      LaAgenciaEjerce .liquidacion {} = true ∧ LaAgenciaEjerce .inspeccion {} = true := by decide

/-- [LJ 48.9] La cesión es función a función: ceder la recaudación no cede la inspección. -/
theorem la_cesion_es_funcion_a_funcion :
    LaAgenciaEjerce .recaudacion { recaudacion := true } = false ∧
      LaAgenciaEjerce .inspeccion { recaudacion := true } = true := by decide

/-- [LJ 48.10] [LJ 49.6] Conceptos del impuesto y de la tasa que una norma puede tocar. -/
inductive Concepto where
  /-- Base imponible del impuesto. -/
  | baseImponibleDelImpuesto
  /-- Tipos de gravamen del impuesto. -/
  | tiposDelImpuesto
  /-- Cuantías de la tasa. -/
  | cuantiasDeLaTasa
  /-- Hecho imponible. -/
  | hechoImponible
  /-- Sujetos pasivos. -/
  | sujetosPasivos
  deriving Repr, DecidableEq

/-- [LJ 48.10] [LJ 49.6] La Ley de Presupuestos puede modificar la base imponible y los tipos del
impuesto y las cuantías de la tasa; el Título VII no la habilita para tocar el hecho imponible ni los
sujetos pasivos. -/
def ModificablePorLaLeyDePresupuestos : Concepto → Bool
  | .baseImponibleDelImpuesto => true
  | .tiposDelImpuesto => true
  | .cuantiasDeLaTasa => true
  | .hechoImponible => false
  | .sujetosPasivos => false

theorem la_ley_de_presupuestos_puede_cambiar_los_tipos :
    ModificablePorLaLeyDePresupuestos .tiposDelImpuesto = true := by decide

/-- [LJ 48.10] La Ley de Presupuestos no puede cambiar el hecho imponible: el precepto solo la habilita
para la base imponible y los tipos. -/
theorem la_ley_de_presupuestos_no_puede_cambiar_el_hecho_imponible :
    ModificablePorLaLeyDePresupuestos .hechoImponible = false := by decide

/-- [LJ 49.6] La Ley de Presupuestos puede modificar las cuantías de la tasa. -/
theorem la_ley_de_presupuestos_puede_cambiar_las_cuantias :
    ModificablePorLaLeyDePresupuestos .cuantiasDeLaTasa = true := by decide

/-! ## Distribución de la recaudación (art. 48.11) -/

/-- [LJ 48.11] Destino de la recaudación del impuesto. -/
inductive Destino where
  /-- Se distribuye a las Comunidades Autónomas. -/
  | comunidadesAutonomas
  /-- Corresponde exclusivamente al Estado. -/
  | exclusivamenteElEstado
  deriving Repr, DecidableEq

/-- [LJ 48.11] Se distribuye a las Comunidades Autónomas la recaudación de las actividades realizadas
por medios electrónicos, informáticos o telemáticos del art. 3.h), en proporción a las cantidades
jugadas por los residentes de cada una; queda en el Estado la de las apuestas mutuas
deportivo-benéficas y las apuestas mutuas hípicas estatales, y la de las actividades presenciales con
la lectura literal del precepto. La afectación del párrafo tercero no se decide aquí: se formaliza en
`AfectadaALasObligacionesDelRealDecreto419`, porque es un destino del gasto y no de la recaudación. -/
def destino (a : Actividad) (c : Criterios := {}) : Destino :=
  if a.reservadaAlEstado = true then .exclusivamenteElEstado
  else if c.distribucionSoloDeLaRecaudacionElectronica = true ∧ a.porMediosElectronicos = false then
    .exclusivamenteElEstado
  else .comunidadesAutonomas

/-- [LJ 48.11] Las apuestas mutuas deportivo-benéficas y las apuestas mutuas hípicas estatales quedan
siempre en el Estado, incluso realizadas por medios electrónicos. -/
theorem las_apuestas_mutuas_beneficas_quedan_en_el_estado :
    destino { modalidad := .apuestasMutuas, reservadaAlEstado := true, porMediosElectronicos := true } =
      .exclusivamenteElEstado := by decide

/-- [LJ 48.11] La actividad presencial no se distribuye con la lectura literal, que es la adoptada por
defecto. -/
theorem la_actividad_presencial_no_se_distribuye :
    destino { modalidad := .apuestasMutuas, porMediosElectronicos := false } =
      .exclusivamenteElEstado := by decide

/-- [LJ 48.11] Con la lectura amplia, la actividad presencial sí se distribuye a las Comunidades. -/
theorem con_la_lectura_amplia_la_actividad_presencial_se_distribuye :
    destino { modalidad := .apuestasMutuas, porMediosElectronicos := false }
        { distribucionSoloDeLaRecaudacionElectronica := false } =
      .comunidadesAutonomas := by decide

/-! ### Afectación de las apuestas deportivo-benéficas (art. 48.11, párrafo tercero) -/

/-- [LJ 48.11, párrafo tercero] Letras del art. 1 del Real Decreto 419/1991, de 27 de marzo. La
Ley 13/2011 no reproduce su contenido, de modo que se modela la referencia y no la obligación. -/
inductive LetraDelArticulo1DelRealDecreto419 where
  /-- Art. 1.a) del Real Decreto 419/1991. -/
  | a
  /-- Art. 1.b) del Real Decreto 419/1991. -/
  | b
  /-- Art. 1.c) del Real Decreto 419/1991. -/
  | c
  /-- Art. 1.d) del Real Decreto 419/1991. -/
  | d
  deriving Repr, DecidableEq

/-- [LJ 48.11, párrafo tercero] Obligaciones a las que se afecta la recaudación: las de las letras b),
c) y d) del art. 1 del Real Decreto 419/1991, y no la de la letra a). -/
def letrasAfectadas : List LetraDelArticulo1DelRealDecreto419 := [.b, .c, .d]

/-- [LJ 48.11, párrafo tercero] Es obligación afectada la que figura en la lista de las letras b), c) y
d) del art. 1 del Real Decreto 419/1991. -/
def EsObligacionAfectada (l : LetraDelArticulo1DelRealDecreto419) : Prop := l ∈ letrasAfectadas

instance (l : LetraDelArticulo1DelRealDecreto419) : Decidable (EsObligacionAfectada l) := by
  unfold EsObligacionAfectada
  infer_instance

/-- [LJ 48.11, párrafo tercero] Tienen la consideración de apuestas mutuas deportivo-benéficas las
apuestas mutuas deportivas que se comercializaban por la entidad pública empresarial Loterías y Apuestas
del Estado hasta el momento de la constitución efectiva de la Sociedad Estatal del mismo nombre. -/
def EsApuestaDeportivoBenefica (a : Actividad) : Prop :=
  a.esApuestaDeportivoBenefica = true

instance (a : Actividad) : Decidable (EsApuestaDeportivoBenefica a) := by
  unfold EsApuestaDeportivoBenefica
  infer_instance

/-- [LJ 48.11, párrafo tercero] La recaudación de las apuestas deportivo-benéficas del supuesto del
apartado 7.1 se afecta a las obligaciones de las letras b), c) y d) del art. 1 del Real Decreto 419/1991
y se aplica al presupuesto de ingresos del Estado. La afectación no resuelve a quién corresponde la
recaudación —eso lo hace el párrafo segundo con `reservadaAlEstado`— ni la excluye: es un destino del
gasto que convive con la distribución.
Interpretación: «en el supuesto contemplado en el apartado 7.1» se lee como las apuestas gravadas por la
escala general y no por la de Ceuta y Melilla del apartado 7.2. La lectura alternativa —el ordinal 1.º de
ese apartado— excluye la misma escala, y como la afectación se modela por el origen de la apuesta y no
por su modalidad, no hace falta decidir entre las dos.
Caso: una apuesta mutua deportivo-benéfica de una operadora con residencia y radicación en Ceuta y
Melilla tributa al 10 por ciento por el apartado 7.2 y no se afecta; la misma apuesta de una operadora
del resto del Estado tributa al 20 por ciento por el apartado 7.1 y sí se afecta.
Fuente: [LJ 48.11], párrafo tercero, que remite al «apartado 7.1 de este artículo», y [LJ 48.7.2], que
establece la escala distinta de Ceuta y Melilla. -/
def AfectadaALasObligacionesDelRealDecreto419 (a : Actividad) (o : Operador) : Prop :=
  EsApuestaDeportivoBenefica a ∧ territorioDelTipo o = .restoDelEstado

instance (a : Actividad) (o : Operador) :
    Decidable (AfectadaALasObligacionesDelRealDecreto419 a o) := by
  unfold AfectadaALasObligacionesDelRealDecreto419
  infer_instance

/-- [LJ 48.11] La afectación del párrafo tercero no sustituye a la reserva del párrafo segundo: la
recaudación de la apuesta mutua deportivo-benéfica corresponde exclusivamente al Estado y, además, se
afecta a las obligaciones de las letras b), c) y d) del art. 1 del Real Decreto 419/1991. -/
theorem la_afectacion_convive_con_la_reserva_del_estado :
    AfectadaALasObligacionesDelRealDecreto419
        { modalidad := .apuestasMutuas, esApuestaDeportivoBenefica := true,
          reservadaAlEstado := true } {} ∧
      destino { modalidad := .apuestasMutuas, esApuestaDeportivoBenefica := true,
                reservadaAlEstado := true } = .exclusivamenteElEstado := by decide

/-- [LJ 48.11] La afectación no decide la distribución: sin la reserva del párrafo segundo, la misma
apuesta electrónica se distribuye a las Comunidades Autónomas y sigue afectada. -/
theorem la_afectacion_no_decide_la_distribucion :
    AfectadaALasObligacionesDelRealDecreto419
        { modalidad := .apuestasMutuas, esApuestaDeportivoBenefica := true,
          porMediosElectronicos := true } {} ∧
      destino { modalidad := .apuestasMutuas, esApuestaDeportivoBenefica := true,
                porMediosElectronicos := true } = .comunidadesAutonomas := by decide

/-- [LJ 48.11] La afectación no alcanza a las demás apuestas reservadas al Estado: las apuestas mutuas
hípicas estatales no son deportivo-benéficas. -/
theorem la_apuesta_mutua_hipica_estatal_no_se_afecta :
    ¬ AfectadaALasObligacionesDelRealDecreto419
        { modalidad := .apuestasMutuas, reservadaAlEstado := true } {} := by decide

/-- [LJ 48.11] La afectación se limita al supuesto del apartado 7.1: la apuesta deportivo-benéfica que
tributa por la escala de Ceuta y Melilla del apartado 7.2 no se afecta. -/
theorem la_afectacion_no_alcanza_a_ceuta_y_melilla :
    ¬ AfectadaALasObligacionesDelRealDecreto419
        { modalidad := .apuestasMutuas, esApuestaDeportivoBenefica := true }
        { residenciaFiscalEnCeutaOMelilla := true, realmenteRadicadaEnCeutaOMelilla := true } :=
  by decide

/-- [LJ 48.11] La afectación se anuda al origen de la apuesta, que es como la define el precepto, y no al
ordinal del apartado 7 por el que tributa: la misma apuesta deportivo-benéfica queda afectada sea cual
sea su modalidad. -/
theorem la_afectacion_no_depende_de_la_modalidad (m : Modalidad) :
    AfectadaALasObligacionesDelRealDecreto419
      { modalidad := m, esApuestaDeportivoBenefica := true } {} := by
  cases m <;> decide

example : EsObligacionAfectada .b := by decide
example : ¬ EsObligacionAfectada .a := by decide
example : EsObligacionAfectada .c ∧ EsObligacionAfectada .d := by decide

/-- [LJ 48.11] La actividad por medios electrónicos se distribuye a las Comunidades Autónomas en
proporción a las cantidades jugadas por los residentes. -/
def cuotaDeLaComunidad (recaudacion jugadoPorResidentes totalJugado : Centimos) : Centimos :=
  recaudacion * jugadoPorResidentes / totalJugado

/-- [LJ 48.11] Una Comunidad sin residentes que hayan jugado no recibe nada. -/
theorem la_comunidad_sin_jugadores_no_recibe_nada (recaudacion totalJugado : Centimos) :
    cuotaDeLaComunidad recaudacion 0 totalJugado = 0 := by
  unfold cuotaDeLaComunidad
  simp

/-- [LJ 48.11] La cuota de cada Comunidad crece con sus cantidades jugadas. -/
theorem la_cuota_crece_con_las_cantidades_jugadas {j j' : Centimos} (h : j ≤ j')
    (recaudacion totalJugado : Centimos) :
    cuotaDeLaComunidad recaudacion j totalJugado ≤
      cuotaDeLaComunidad recaudacion j' totalJugado := by
  unfold cuotaDeLaComunidad
  exact Nat.div_le_div_right (Nat.mul_le_mul_left recaudacion h)

/-- [LJ 48.11] Pagos trimestrales a las Comunidades Autónomas mediante operaciones de tesorería. -/
def pagosALasComunidadesAlAnio : Nat := 4

theorem los_pagos_a_las_comunidades_son_trimestrales : pagosALasComunidadesAlAnio = 4 := rfl

example : cuotaDeLaComunidad (euros 1000) (euros 100) (euros 1000) = euros 100 := by decide
example : cuotaDeLaComunidad (euros 1000) (euros 250) (euros 1000) = euros 250 := by decide

/-! ## Tasa por la gestión administrativa del juego (art. 49) -/

/-! ### Fuentes normativas (art. 49.1) -/

/-- [LJ 49.1] Normas que pueden regir la tasa. -/
inductive FuenteDeLaTasa where
  /-- La propia Ley 13/2011. -/
  | estaLey
  /-- La Ley 8/1989, de 13 de abril, de Tasas y Precios Públicos. -/
  | leyDeTasasYPreciosPublicos
  /-- Norma reglamentaria de desarrollo. -/
  | reglamentoDeDesarrollo
  deriving Repr, DecidableEq

/-- [LJ 49.1] La tasa se rige por esta Ley y por la Ley 8/1989, de Tasas y Precios Públicos. -/
def fuentesNormativasDeLaTasa : List FuenteDeLaTasa := [.estaLey, .leyDeTasasYPreciosPublicos]

/-- [LJ 49.1] Una norma es fuente normativa de la tasa si figura entre las dos que el precepto
nombra. -/
def EsFuenteNormativaDeLaTasa (f : FuenteDeLaTasa) : Prop :=
  f ∈ fuentesNormativasDeLaTasa

instance (f : FuenteDeLaTasa) : Decidable (EsFuenteNormativaDeLaTasa f) := by
  unfold EsFuenteNormativaDeLaTasa
  infer_instance

theorem la_ley_de_tasas_es_fuente_normativa_de_la_tasa :
    EsFuenteNormativaDeLaTasa .leyDeTasasYPreciosPublicos := by decide

/-- [LJ 49.1] El reglamento desarrolla la tasa pero no es fuente normativa suya en el sentido del
precepto, que solo nombra esta Ley y la Ley 8/1989. -/
theorem el_reglamento_no_es_fuente_normativa_de_la_tasa :
    ¬ EsFuenteNormativaDeLaTasa .reglamentoDeDesarrollo := by decide

/-! ### Hecho imponible (art. 49.2) -/

/-- [LJ 49.2] Los siete supuestos del hecho imponible de la tasa, letras a) a f), con la letra d)
desdoblada en licencia y autorización porque el precepto les da cuantías distintas. -/
inductive Supuesto where
  /-- [LJ 49.2.a)] Emisión de certificaciones registrales. -/
  | certificacionRegistral
  /-- [LJ 49.2.b)] Emisión de dictámenes técnicos de evaluación de la conformidad de sistemas de
  juego. -/
  | dictamenTecnico
  /-- [LJ 49.2.c)] Inscripciones en el Registro General de Licencias de Juego. -/
  | inscripcionEnElRegistro
  /-- [LJ 49.2.d)] Solicitud de licencias. -/
  | licencia
  /-- [LJ 49.2.d)] Solicitud de autorizaciones. -/
  | autorizacion
  /-- [LJ 49.2.e)] Actuaciones inspectoras o de comprobación técnica de carácter obligatorio. -/
  | actuacionInspectoraODeComprobacion
  /-- [LJ 49.2.f)] Actuaciones regulatorias de la Comisión Nacional del Juego sobre las actividades
  de los operadores habilitados sujetas a su supervisión. -/
  | actuacionRegulatoria
  deriving Repr, DecidableEq

/-! ### Sujetos pasivos (art. 49.3) -/

/-- [LJ 49.3] Papel por el que se es sujeto pasivo de la tasa. -/
inductive RolDelObligado where
  /-- Quien solicita la certificación, el dictamen, la inscripción o la licencia o autorización. -/
  | solicitante
  /-- Quien es objeto de las actuaciones inspectoras o de comprobación técnica. -/
  | inspeccionado
  /-- Quien opera, organiza o celebra actividades de juego sujetas a la supervisión. -/
  | operador
  deriving Repr, DecidableEq

/-- [LJ 49.3] El sujeto pasivo es, en la letra f), el operador; en la letra e), aquel a quien se
dirigen las actuaciones; y en los restantes supuestos, la persona que solicita el servicio. -/
def rolQueEsSujetoPasivo : Supuesto → RolDelObligado
  | .certificacionRegistral => .solicitante
  | .dictamenTecnico => .solicitante
  | .inscripcionEnElRegistro => .solicitante
  | .licencia => .solicitante
  | .autorizacion => .solicitante
  | .actuacionInspectoraODeComprobacion => .inspeccionado
  | .actuacionRegulatoria => .operador

/-- [LJ 49.3] Un rol es el del sujeto pasivo de un supuesto si es el que el precepto le asigna. -/
def EsSujetoPasivoDeLaTasa (s : Supuesto) (r : RolDelObligado) : Prop :=
  rolQueEsSujetoPasivo s = r

instance (s : Supuesto) (r : RolDelObligado) : Decidable (EsSujetoPasivoDeLaTasa s r) := by
  unfold EsSujetoPasivoDeLaTasa
  infer_instance

/-- [LJ 49.3] Quien solo solicita un servicio no es sujeto pasivo de la tasa de la letra f), que grava
la actuación regulatoria y recae sobre el operador. -/
theorem el_solicitante_no_es_sujeto_pasivo_de_la_tasa_regulatoria :
    ¬ EsSujetoPasivoDeLaTasa .actuacionRegulatoria .solicitante := by decide

/-- [LJ 49.3] Quien es inspeccionado no es sujeto pasivo de la tasa de la inscripción registral. -/
theorem el_inspeccionado_no_es_sujeto_pasivo_de_la_tasa_de_inscripcion :
    ¬ EsSujetoPasivoDeLaTasa .inscripcionEnElRegistro .inspeccionado := by decide

theorem el_operador_es_sujeto_pasivo_de_la_tasa_regulatoria :
    EsSujetoPasivoDeLaTasa .actuacionRegulatoria .operador := by decide

example : EsSujetoPasivoDeLaTasa .licencia .solicitante := by decide
example : EsSujetoPasivoDeLaTasa .actuacionInspectoraODeComprobacion .inspeccionado := by decide

/-! ### Devengo (art. 49.4) -/

/-- [LJ 49.4] Momento del devengo de la tasa. -/
inductive DevengoDeLaTasa where
  /-- El 31 de diciembre de cada año, en la letra f). -/
  | treintaYUnoDeDiciembre
  /-- El día en que se pierde la habilitación por causa imputable al sujeto pasivo. -/
  | diaEnQueSePierdeLaHabilitacion
  /-- Con la solicitud del servicio, en las letras a) a d). -/
  | conLaSolicitud
  /-- Con la comunicación de las actuaciones inspectoras, en la letra e). -/
  | conLaComunicacionDeLaInspeccion
  deriving Repr, DecidableEq

/-- [LJ 49.4] La tasa de la letra f) devenga el 31 de diciembre de cada año, salvo que el sujeto pasivo
pierda la habilitación antes por causa imputable a él, en cuyo caso devenga ese día; las demás
devengan con la solicitud del servicio y, la de la letra e), con la comunicación de las actuaciones. -/
def devengoDeLaTasa (s : Supuesto) (pierdeLaHabilitacionPorCausaImputable : Bool) : DevengoDeLaTasa :=
  match s with
  | .actuacionRegulatoria =>
    if pierdeLaHabilitacionPorCausaImputable = true then .diaEnQueSePierdeLaHabilitacion
    else .treintaYUnoDeDiciembre
  | .actuacionInspectoraODeComprobacion => .conLaComunicacionDeLaInspeccion
  | _ => .conLaSolicitud

/-- [LJ 49.4] La tasa regulatoria devenga el 31 de diciembre de cada año. -/
theorem la_tasa_regulatoria_devenga_el_treinta_y_uno_de_diciembre :
    devengoDeLaTasa .actuacionRegulatoria false = .treintaYUnoDeDiciembre := by decide

/-- [LJ 49.4] La pérdida de la habilitación por causa imputable adelanta el devengo al día en que se
produce. -/
theorem la_perdida_imputable_adelanta_el_devengo :
    devengoDeLaTasa .actuacionRegulatoria true = .diaEnQueSePierdeLaHabilitacion := by decide

/-- [LJ 49.4] La pérdida de la habilitación no altera el devengo de las demás tasas. -/
theorem la_perdida_de_la_habilitacion_no_altera_las_demas_tasas :
    devengoDeLaTasa .inscripcionEnElRegistro true = .conLaSolicitud := by decide

theorem la_tasa_de_inspeccion_devenga_con_la_comunicacion :
    devengoDeLaTasa .actuacionInspectoraODeComprobacion false =
      .conLaComunicacionDeLaInspeccion := by decide

example : devengoDeLaTasa .certificacionRegistral false = .conLaSolicitud := by decide
example : devengoDeLaTasa .licencia false = .conLaSolicitud := by decide

/-! ### Cuantías (art. 49.5) -/

/-- [LJ 49.5] Cuantía legal de cada supuesto, en céntimos; `none` en la letra f), que no tiene importe
fijo sino un porcentaje. -/
def cuantiaLegal : Supuesto → Option Centimos
  | .certificacionRegistral => some (euros 20)
  | .dictamenTecnico => some (euros 38000)
  | .inscripcionEnElRegistro => some (euros 2500)
  | .licencia => some (euros 10000)
  | .autorizacion => some (euros 100)
  | .actuacionInspectoraODeComprobacion => some (euros 5000)
  | .actuacionRegulatoria => none

/-- [LJ 49.5] Solo las cuantías de las letras b) y e) tienen carácter de mínimas. -/
def tieneCuantiaMinima : Supuesto → Bool
  | .dictamenTecnico => true
  | .actuacionInspectoraODeComprobacion => true
  | _ => false

/-- [LJ 49.5] Cuantía exigible cuando el reglamento especifica otra en función de las horas y el
personal: en las letras b) y e) no puede quedar por debajo de la legal. -/
def cuantiaExigible (s : Supuesto) (reglamentaria : Centimos) (c : Criterios := {}) : Centimos :=
  match cuantiaLegal s with
  | none => reglamentaria
  | some legal =>
    if c.reglamentoPuedeBajarDelMinimo = true then reglamentaria
    else if tieneCuantiaMinima s = true then max reglamentaria legal
    else reglamentaria

theorem la_certificacion_registral_cuesta_veinte_euros :
    cuantiaLegal .certificacionRegistral = some (euros 20) := rfl

theorem el_dictamen_tecnico_cuesta_treinta_y_ocho_mil_euros :
    cuantiaLegal .dictamenTecnico = some (euros 38000) := rfl

/-- [LJ 49.5.d)] Una licencia cuesta cien veces una autorización: 10.000 € frente a 100 €. -/
theorem la_licencia_cuesta_cien_veces_la_autorizacion :
    cuantiaLegal .licencia = some (euros 10000) ∧ cuantiaLegal .autorizacion = some (euros 100) :=
  by decide

/-- [LJ 49.5] La letra f) no tiene cuantía fija: es un porcentaje de los ingresos brutos de
explotación. -/
theorem la_letra_f_no_tiene_cuantia_fija : cuantiaLegal .actuacionRegulatoria = none := rfl

/-- [LJ 49.5] Solo las letras b) y e) son mínimas. -/
theorem solo_las_letras_b_y_e_son_minimas :
    tieneCuantiaMinima .dictamenTecnico = true ∧
      tieneCuantiaMinima .actuacionInspectoraODeComprobacion = true ∧
      tieneCuantiaMinima .certificacionRegistral = false ∧
      tieneCuantiaMinima .inscripcionEnElRegistro = false ∧
      tieneCuantiaMinima .licencia = false ∧
      tieneCuantiaMinima .autorizacion = false := by decide

/-- [LJ 49.5] El reglamento no puede rebajar el dictamen técnico por debajo de los 38.000 € legales,
porque el precepto les da carácter de mínimas. -/
theorem los_minimos_no_se_pueden_rebajar :
    cuantiaExigible .dictamenTecnico (euros 30000) = euros 38000 := by decide

/-- [LJ 49.5] Lo mismo vale para las actuaciones inspectoras de la letra e), con su mínimo de 5.000 €.
-/
theorem el_minimo_de_la_inspeccion_no_se_puede_rebajar :
    cuantiaExigible .actuacionInspectoraODeComprobacion (euros 2000) = euros 5000 := by decide

/-- [LJ 49.5] El reglamento sí puede especificar al alza: el mínimo es un suelo, no un techo. -/
theorem el_minimo_admite_especificacion_al_alza :
    cuantiaExigible .dictamenTecnico (euros 40000) = euros 40000 := by decide

/-- [LJ 49.5] En las cuantías que no son mínimas, la especificación reglamentaria por horas y personal
puede quedar por debajo de la cifra legal. -/
theorem las_cuantias_no_minimas_admiten_especificacion_a_la_baja :
    cuantiaExigible .certificacionRegistral (euros 15) = euros 15 := by decide

/-- [LJ 49.5] Con la lectura flexible, el reglamento podría rebajar el dictamen técnico a 30.000 €. -/
theorem con_la_lectura_flexible_el_reglamento_puede_rebajar :
    cuantiaExigible .dictamenTecnico (euros 30000) { reglamentoPuedeBajarDelMinimo := true } =
      euros 30000 := by decide

/-- [LJ 49.5.f)] El 0,75 por mil no es un número entero de puntos básicos —son 7,5—, así que se lleva
en fracción exacta, con numerador y denominador. -/
def tipoDeLaTasaRegulatoria : Nat × Nat := (75, 100000)

/-- Aplica una fracción truncando al céntimo inferior. -/
def aplicarFraccion (importe : Centimos) (num den : Nat) : Centimos :=
  importe * num / den

theorem aplicarFraccion_cero (num den : Nat) : aplicarFraccion 0 num den = 0 := by
  unfold aplicarFraccion
  simp

/-- [LJ 49.5.f)] La tasa de las actuaciones regulatorias es el 0,75 por mil de los ingresos brutos de
explotación. -/
def tasaRegulatoria (ingresosBrutosDeExplotacion : Centimos) : Centimos :=
  aplicarFraccion ingresosBrutosDeExplotacion 75 100000

/-- [LJ 49.5.f)] La tasa regulatoria crece con los ingresos brutos de explotación. -/
theorem la_tasa_regulatoria_crece_con_los_ingresos {a b : Centimos} (h : a ≤ b) :
    tasaRegulatoria a ≤ tasaRegulatoria b := by
  unfold tasaRegulatoria aplicarFraccion
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 75 h)

/-- [LJ 49.5.f)] El 25 por ciento de la tasa se afecta a reforzar los medios de lucha contra el fraude
y a las medidas de juego responsable. -/
def parteAfectada (cuota : Centimos) : Centimos :=
  cuota * 25 / 100

/-- [LJ 49.5.f)] La parte afectada crece con la cuota. -/
theorem la_parte_afectada_crece_con_la_cuota {a b : Centimos} (h : a ≤ b) :
    parteAfectada a ≤ parteAfectada b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right 25 h)

/-- [LJ 49.5, párrafo quinto] Ingresos brutos de explotación del operador: el importe total de las
cantidades dedicadas a la participación en el juego y, «en el caso de apuestas cruzadas», el importe de
lo ganado por los jugadores que participen. La regla de las comisiones del art. 48.6.b) se queda en el
impuesto y no se traslada a la tasa. -/
def ingresosBrutosDeExplotacion (a : Actividad) (i : Ingresos) : Centimos :=
  if a.modalidad = .apuestasCruzadas then i.ganadoPorLosJugadores else i.jugado

/-- [LJ 49.5, párrafo quinto] Solo la apuesta cruzada sustituye las cantidades dedicadas por lo ganado
por los jugadores: en las demás modalidades lo ganado no altera los ingresos brutos de explotación. -/
theorem fuera_de_las_apuestas_cruzadas_lo_ganado_no_altera_la_tasa (a : Actividad)
    (h : a.modalidad ≠ .apuestasCruzadas) (g : Centimos) (i : Ingresos) :
    ingresosBrutosDeExplotacion a { i with ganadoPorLosJugadores := g } =
      ingresosBrutosDeExplotacion a i := by
  unfold ingresosBrutosDeExplotacion
  rw [ite_eq_right h, ite_eq_right h]

/-- [LJ 49.5, párrafo quinto] La tasa no adopta la regla de las comisiones del art. 48.6.b): un concurso
cuyos importes jugados no son ingresos propios del sujeto pasivo tributa sobre las cantidades dedicadas
a la participación —1.000.000 €— y no sobre las comisiones. -/
theorem en_el_concurso_la_tasa_grava_las_cantidades_dedicadas :
    ingresosBrutosDeExplotacion
        { modalidad := .concurso, percibeLosImportesJugadosComoIngresosPropios := false }
        { jugado := euros 1000000, comisionesYServicios := euros 100000 } = euros 1000000 := by decide

/-- [LJ 48.6.b)] [LJ 49.5, párrafo quinto] La base del impuesto y la de la tasa también se separan fuera
de las apuestas cruzadas: en los juegos en que el sujeto pasivo no percibe los importes jugados como
ingresos propios el impuesto grava las comisiones y la tasa, las cantidades dedicadas a la
participación. -/
theorem en_los_juegos_sin_ingresos_propios_la_tasa_grava_lo_jugado :
    ingresosBrutosDeExplotacion
        { modalidad := .concurso, percibeLosImportesJugadosComoIngresosPropios := false }
        { jugado := euros 1000000, comisionesYServicios := euros 100000 } ≠
      baseImponible
        { modalidad := .concurso, percibeLosImportesJugadosComoIngresosPropios := false }
        { jugado := euros 1000000, comisionesYServicios := euros 100000 } := by decide

/-- [LJ 48.6.b)] [LJ 49.5.f)] La base del impuesto y la de la tasa no coinciden en las apuestas
cruzadas: el impuesto grava las comisiones y la tasa, lo ganado por los jugadores. -/
theorem la_tasa_y_el_impuesto_no_tienen_la_misma_base_en_las_apuestas_cruzadas :
    baseImponible { modalidad := .apuestasCruzadas }
        { jugado := 1000000, premios := 950000, comisionesYServicios := 50000,
          ganadoPorLosJugadores := 950000 } ≠
      ingresosBrutosDeExplotacion { modalidad := .apuestasCruzadas }
        { jugado := 1000000, premios := 950000, comisionesYServicios := 50000,
          ganadoPorLosJugadores := 950000 } := by decide

/-- [LJ 49.5.f)] En las demás modalidades la base de la tasa son las cantidades dedicadas a la
participación en el juego, sin deducir premios. -/
theorem la_base_de_la_tasa_no_deduce_premios :
    ingresosBrutosDeExplotacion { modalidad := .apuestasMutuas } { jugado := 1000000, premios := 950000 } =
      1000000 := by decide

example : tasaRegulatoria (euros 1000000) = euros 750 := by decide
example : tasaRegulatoria (euros 3000) = 225 := by decide
example : tasaRegulatoria 0 = 0 := by decide
example : parteAfectada (euros 400) = euros 100 := by decide
example : parteAfectada 0 = 0 := by decide

/-- [LJ 49.5, párrafo quinto] Un concurso con 1.000.000 € dedicados a la participación y 100.000 € de
comisiones paga 750 € de tasa, y no los 75 € que darían las comisiones: lo ganado por los jugadores solo
sustituye a las cantidades dedicadas en las apuestas cruzadas. -/
example :
    tasaRegulatoria
        (ingresosBrutosDeExplotacion
          { modalidad := .concurso, percibeLosImportesJugadosComoIngresosPropios := false }
          { jugado := euros 1000000, comisionesYServicios := euros 100000 }) = euros 750 := by
  decide

/-! ### Liquidación y afectación (arts. 49.7 y 49.8) -/

/-- [LJ 49.7] La tasa se liquida por el procedimiento que apruebe la norma reglamentaria del Ministerio
de Economía y Hacienda. -/
inductive FormaDeLiquidacionDeLaTasa where
  /-- Por el procedimiento reglamentario. -/
  | reglamentaria
  deriving Repr, DecidableEq

theorem la_tasa_se_liquida_reglamentariamente :
    FormaDeLiquidacionDeLaTasa.reglamentaria = .reglamentaria := rfl

/-- [LJ 49.8] Destino del rendimiento de la tasa. -/
inductive DestinoDelRendimiento where
  /-- Las cuentas bancarias habilitadas por la Comisión Nacional del Juego. -/
  | cuentasDeLaComisionNacionalDelJuego
  /-- El Tesoro Público. -/
  | tesoroPublico
  deriving Repr, DecidableEq

/-- [LJ 49.8] El rendimiento se ingresa en las cuentas de la Comisión Nacional del Juego o, en su
caso, en el Tesoro Público. -/
def afectacionDelRendimiento : DestinoDelRendimiento := .cuentasDeLaComisionNacionalDelJuego

theorem el_rendimiento_se_ingresa_en_las_cuentas_de_la_comision :
    afectacionDelRendimiento = .cuentasDeLaComisionNacionalDelJuego := rfl

/-! ## Propuestas para el núcleo

`aplicarFraccion` —el tipo de gravamen expresado como fracción exacta, para los porcentajes que no son
un número entero de puntos básicos, como el 0,75 por mil del art. 49.5.f)— es un lema sobre
`LeyEspanola.OtrosTributos.Centimos` que sirve a cualquier módulo de tributos: su sitio es
`LeyEspanola/OtrosTributos/Tipos.lean`, junto a `aplicarPuntosBasicos`. Se deja aquí porque este
módulo no puede editar `Tipos.lean`.
-/

end LeyEspanola.OtrosTributos.ImpuestoJuego
