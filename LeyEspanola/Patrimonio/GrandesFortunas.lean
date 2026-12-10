import LeyEspanola.Patrimonio.Tipos

/-!
# ITSGF: Impuesto Temporal de Solidaridad de las Grandes Fortunas (art. 3 de la Ley 38/2022)

Artículo 3, apartados Uno a Veintiocho, de la **Ley 38/2022, de 27 de diciembre**, para el
establecimiento de gravámenes temporales energético y de entidades de crédito y establecimientos
financieros de crédito y por la que se crea el impuesto temporal de solidaridad de las grandes fortunas
(`BOE-A-2022-22684`), con las modificaciones del **Real Decreto-ley 8/2023, de 27 de diciembre**
(`BOE-A-2023-26452`).

Fuente: el texto consolidado oficial de la Ley 38/2022, incorporado al repositorio en
`fuentes/es/BOE-A-2022-22684.md` (última actualización 22/12/2024, art. 3 completo), y el
RDL 8/2023 (`https://www.boe.es/buscar/act.php?id=BOE-A-2023-26452`, art. 17, disposición final
tercera y disposición adicional quinta). El art. 33 de la Ley 19/1991, al que remite el
art. 3.Catorce para la bonificación de Ceuta y Melilla, se cita por
`fuentes/es/BOE-A-1991-14392.md`, que fija el alcance de la bonificación en su párrafo segundo.
`LeyEspanola/Patrimonio/Tipos.lean` usa ya estos dos identificadores. El manifiesto de huellas de
`scripts/norma.py` solo cubre hoy la Constitución (`fuentes/manifiesto/`), así que el desfase de
este texto aún no se comprueba en `scripts/comprobar.sh`.

Se formaliza:
* la naturaleza y el objeto: tributo directo, personal y complementario del Impuesto sobre el Patrimonio
  que grava el patrimonio neto de las personas físicas de cuantía superior a 3.000.000 €, con la
  definición legal de patrimonio neto ([ITSGF 3.Uno]);
* el ámbito territorial: todo el territorio español, sin perjuicio de los regímenes forales de Concierto
  y Convenio y de los tratados, y la prohibición de cesión a las comunidades autónomas
  ([ITSGF 3.Dos.1], [ITSGF 3.Dos.2]);
* el hecho imponible y la presunción de permanencia de los bienes del devengo anterior ([ITSGF 3.Tres]);
* la remisión en bloque de las exenciones al Impuesto sobre el Patrimonio ([ITSGF 3.Cuatro]);
* el sujeto pasivo por remisión a la Ley 19/1991 y la extensión del impuesto en la obligación personal y
  en la real ([ITSGF 3.Cinco]);
* la obligación de nombrar representante de los sujetos pasivos no residentes, con las excepciones del
  Espacio Económico Europeo y de la ausencia tras el devengo, y la comunicación con aceptación
  ([ITSGF 3.Seis]);
* la atribución de los elementos patrimoniales por la titularidad jurídica y la prueba ([ITSGF 3.Siete]);
* la base imponible: valor del patrimonio neto, con las exenciones, la limitación a los bienes situados en
  España en la obligación real y las cargas y deudas ([ITSGF 3.Ocho.1], [ITSGF 3.Ocho.2]);
* la base liquidable con el mínimo exento de 700.000 €, que tras el art. 17 del RDL 8/2023 ya no se limita
  a la obligación personal ([ITSGF 3.Nueve]);
* el devengo el 31 de diciembre de cada año ([ITSGF 3.Diez]);
* la tarifa con sus cuatro tramos exactos (0 % hasta 3.000.000 €, 1,7 %, 2,1 % y 3,5 %), la coherencia de
  las cuotas acumuladas de la tabla y la cuota de cada tramo ([ITSGF 3.Once]);
* el límite de la cuota íntegra del 60 % de la suma de las bases imponibles del IRPF, con la reducción del
  impuesto limitada al 80 % de su cuota y la acumulación de la tributación conjunta ([ITSGF 3.Doce.1],
  [ITSGF 3.Doce.2]);
* la deducción por impuestos satisfechos en el extranjero de la obligación personal ([ITSGF 3.Trece]);
* la bonificación del 75 % de la parte de la cuota correspondiente a bienes de Ceuta y Melilla, con
  el alcance del art. 33.Uno, párrafo segundo, de la Ley 19/1991: no la alcanza el no residente en
  las ciudades salvo por los valores de sociedad allí domiciliada o por el establecimiento
  permanente en ellas ([ITSGF 3.Catorce]);
* la deducción de la cuota del Impuesto sobre el Patrimonio efectivamente satisfecha, la cuota a ingresar y
  la liquidación completa del impuesto, de la tarifa a la cuota a ingresar ([ITSGF 3.Quince]);
* la responsabilidad patrimonial de los bienes gananciales ([ITSGF 3.Dieciséis]);
* las normas generales de gestión, con la competencia estatal, y la autoliquidación con la dación en pago
  de bienes del patrimonio histórico ([ITSGF 3.Diecisiete], [ITSGF 3.Dieciocho.1],
  [ITSGF 3.Dieciocho.2]);
* la obligación de declarar solo cuando la cuota resulte a ingresar, con la excepción —que no altera el
  resultado— de quienes tributan directamente al Estado ([ITSGF 3.Diecinueve]);
* la presentación telemática obligatoria tras el RDL 8/2023 ([ITSGF 3.Veinte]);
* el régimen de infracciones y sanciones de la Ley 58/2003 ([ITSGF 3.Veintiuno]), el orden jurisdiccional
  contencioso-administrativo previa vía económico-administrativa ([ITSGF 3.Veintidós]) y la evaluación de
  resultados al término de la vigencia ([ITSGF 3.Veintitrés]);
* la adaptación del Concierto y del Convenio en sus comisiones ([ITSGF 3.Veinticuatro]), la afectación de la
  recaudación ([ITSGF 3.Veinticinco]), las habilitaciones a la Ley de Presupuestos Generales del Estado
  ([ITSGF 3.Veintiséis]) y al Gobierno ([ITSGF 3.Veintisiete]);
* la vigencia de los dos primeros ejercicios y la prórroga indefinida hasta la revisión de la tributación
  patrimonial en el contexto de la reforma de la financiación autonómica ([ITSGF 3.Veintiocho],
  [RDL 8/2023 DA5.2]).

No formalizado:
- [ITSGF 3.Cuatro] no formalizado en el elenco: el precepto remite a los bienes y derechos exentos del
  Impuesto sobre el Patrimonio (art. 4 de la Ley 19/1991), que no está formalizado en este repositorio;
  aquí la exención entra como dato de cada partida.
- [ITSGF 3.Siete] no formalizado en su detalle: las reglas sobre titularidad de los elementos patrimoniales
  y sobre bienes adquiridos con precio aplazado o reserva de dominio son las de la Ley 19/1991 y aquí solo
  se modela que la atribución exige titularidad jurídica y prueba.
- [ITSGF 3.Ocho.3] no formalizado en su detalle: la valoración de los bienes y derechos sigue el capítulo IV
  de la Ley 19/1991; el modelo recibe los valores ya determinados.
- [ITSGF 3.Dieciocho.2] no formalizado en su detalle: las condiciones de la dación en pago con bienes del
  patrimonio histórico son las del art. 73 de la Ley 16/1985; el modelo solo exige la inscripción en el
  Inventario General de Bienes Muebles o en el Registro General de Bienes de Interés Cultural.
- [ITSGF 3.Veintiséis] no formalizado en su detalle: la habilitación se ejerce por la Ley de Presupuestos
  Generales del Estado dentro del art. 134.7 de la Constitución, que se cita pero no se formaliza aquí.
- [ITSGF 3.Doce.1] no formalizado en las exclusiones: las reglas del art. 31.1.a) y b) de la Ley 19/1991, a
  las que el apartado remite, excluyen del cómputo determinadas partes de la base del ahorro y del Impuesto
  sobre el Patrimonio; aquí la suma de las bases imponibles del IRPF y la cuota del Patrimonio se reciben ya
  depuradas.

Simplificaciones:
* Los importes van en céntimos y los porcentajes truncados al céntimo inferior, como en
  `LeyEspanola.Patrimonio.Tipos`, mientras la tabla del BOE publica cuotas redondeadas.
  Caso: el 1,7 % de 2.347.998,03 € es 39.915,96651 €; el modelo trunca a 39.915,96 € si recalcula el tramo
  desde cero, mientras la tabla publica 39.915,97 €, y `cuotaAcumuladaTramo2_esRedondeo` comprueba que la
  cuota acumulada de la tabla es el redondeo al céntimo de esa cuota exacta. La coherencia de la tabla
  (`tarifaCoherente`) se comprueba con ese mismo redondeo, no con el truncamiento.
  Fuente: [ITSGF 3.Once] (BOE-A-2022-22684), columna «Cuota – Euros» de la tarifa; el truncamiento no altera
  ningún tramo, umbral ni porcentaje del texto.
* La cuota a ingresar se resta en céntimos con truncamiento a cero, de modo que nunca resulta negativa y no
  se modela devolución alguna.
  Caso: cuota tras el límite de 0 € y cuota del Impuesto sobre el Patrimonio satisfecha de 5.000 €: la cuota
  a ingresar es 0 €, y no un saldo a devolver de 5.000 €.
  Fuente: [ITSGF 3.Quince] (BOE-A-2022-22684): «De la cuota resultante de la aplicación de los apartados
  anteriores el sujeto pasivo podrá deducir la cuota del Impuesto sobre el Patrimonio del ejercicio
  efectivamente satisfecha», sin prever devolución.
* El tipo medio efectivo de la deducción por impuestos extranjeros se calcula truncado en puntos básicos (dos
  decimales) en lugar de redondeado.
  Caso: una cuota de 3.055,50 € sobre una base liquidable de 30.000 € da un tipo medio exacto del 10,185 %,
  que el modelo expresa como 10,18 % (1.018 puntos básicos) frente a 10,19 % redondeado.
  Fuente: art. 32.2 de la Ley 19/1991 (BOE-A-1991-14392), al que remite [ITSGF 3.Trece]: «El tipo medio
  efectivo de gravamen se expresará con dos decimales».
* En la obligación real las cargas y deudas se restan del patrimonio situado en España sin prorrateo entre
  bienes españoles y extranjeros, porque el texto no fija regla de reparto.
  Caso: un no residente con 10.000.000 € en España y 10.000.000 € fuera, con 1.000.000 € de deudas, declara
  una base imponible de 9.000.000 €; con un reparto por mitad sería de 9.500.000 €.
  Fuente: [ITSGF 3.Cinco] y [ITSGF 3.Ocho.2] (BOE-A-2022-22684), que solo mandan deducir «las cargas y
  gravámenes de naturaleza real» y «las deudas u obligaciones personales de las que deba responder el sujeto
  pasivo».
* La revisión de la financiación autonómica que cierra la prórroga se recibe como un dato booleano, porque el
  texto no fija cuándo ni con qué norma se produce.
  Caso: con la reforma sin aprobar el impuesto se devenga en 2030; una vez aprobada, no se devenga en 2024 ni
  en ningún ejercicio posterior a 2023.
  Fuente: [RDL 8/2023 DA5.2] (BOE-A-2023-26452): «Se prorroga la aplicación del Impuesto temporal de
  solidaridad de las grandes fortunas […] en tanto no se produzca la revisión de la tributación patrimonial
  en el contexto de la reforma del sistema de financiación autonómica».

Interpretaciones:
* El art. 3.Doce manda reducir «la cuota de este impuesto» sin decir respecto de qué cuota se calcula el
  80 %; se adopta que el límite se aplica a la cuota íntegra del propio impuesto, como hace el art. 31.1.c)
  de la Ley 19/1991 con la cuota del Impuesto sobre el Patrimonio.
  Caso: cuota íntegra del ITSGF de 40.000 € y un exceso de 50.000 € sobre el límite del 60 %: se reducen
  32.000 € (el 80 % de 40.000) y quedan 8.000 €; con la otra lectura se reducirían los 50.000 € y la cuota
  sería cero.
  Fuente: art. 31.1.c) de la Ley 19/1991 (BOE-A-1991-14392): «se reducirá la cuota de este Impuesto hasta
  alcanzar el límite indicado, sin que la reducción pueda exceder del 80 por 100».
* El art. 3.Cinco remite al sujeto pasivo del Impuesto sobre el Patrimonio y el art. 3.Nueve reduce la base
  imponible en 700.000 € sin distinguir la clase de obligación desde el art. 17 del RDL 8/2023, de modo que
  en la obligación real la base imponible son los bienes situados en España y no el patrimonio mundial.
  Caso: un no residente con 5.000.000 € de patrimonio y 2.000.000 € situados en España: con la lectura
  adoptada no realiza el hecho imponible; con la alternativa sí lo realiza y queda sujeto a declaración,
  aunque la cuota sea cero por el mínimo exento y por el primer tramo de la tarifa.
  Fuente: [ITSGF 3.Cinco] y [ITSGF 3.Nueve] (BOE-A-2022-22684), y art. 17 del RDL 8/2023
  (BOE-A-2023-26452), que suprime la mención «en el supuesto de obligación personal».

Duda:
* El art. 3.Cuatro declara exentos los bienes que lo estén en el Impuesto sobre el Patrimonio sin decir si
  también se descuentan al comprobar el umbral de 3.000.000 € del art. 3.Tres; aquí se descuentan, porque el
  umbral se mide sobre el patrimonio computable, que es el que llega a la base imponible.
  Caso: 4.000.000 € de bienes, de los que 1.500.000 € están exentos: con la lectura adoptada el patrimonio
  computable es 2.500.000 € y no hay hecho imponible; con la alternativa lo hay y la base imponible es
  2.500.000 €, de modo que la cuota resultante sería cero por el mínimo exento.
  Fuente: [ITSGF 3.Cuatro] y [ITSGF 3.Tres] (BOE-A-2022-22684).

Laguna:
* El art. 3.Doce.2 ordena prorratear la reducción del límite «en proporción a sus respectivas cuotas íntegras
  en este impuesto» sin regla para el céntimo que el prorrateo entero no reparte; el modelo no fija el
  reparto y no lo usa para ninguna cuantía.
-/

open LeyEspanola.Patrimonio

namespace LeyEspanola.Patrimonio.GrandesFortunas

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 3.Catorce, que bonifica el 75 % de «la parte de la cuota que proporcionalmente corresponda» a los
  bienes de Ceuta y Melilla sin decir sobre qué cuota se calcula esa parte: ¿sobre la cuota resultante de los
  apartados anteriores, ya reducida por el límite del art. 3.Doce y por la deducción del art. 3.Trece
  (lectura adoptada, que es la posición del art. 33.Uno de la Ley 19/1991 dentro del Impuesto sobre el
  Patrimonio), o sobre la cuota íntegra del art. 3.Once? `true` = sobre la cuota resultante de los apartados
  anteriores; `false` = sobre la cuota íntegra.
  Caso: base imponible de 9.000.000 € (cuota íntegra de 101.908,01 €) reducida a 40.000 € por el límite del
  60 %, con la mitad de los bienes computables en Ceuta y Melilla y el sujeto residente en la ciudad: con
  `true` se bonifican 15.000 € (el 75 % de 20.000) y con `false` 38.215,50 € (el 75 % de 50.954), de modo
  que la cuota a ingresar es 25.000 € frente a 1.784,50 €.
  Fuente: [ITSGF 3.Catorce] (BOE-A-2022-22684) y art. 33.Uno de la Ley 19/1991 (BOE-A-1991-14392), al que
  el apartado remite: «se bonificará en el 75 por ciento la parte de la cuota que proporcionalmente
  corresponda a los mencionados bienes o derechos», con la exclusión de los no residentes que añade su
  párrafo segundo. -/
  bonificacionSobreLaCuotaAjustada : Bool := true

/-! ## Aritmética de céntimos que usan los apartados siguientes -/

/-- El mínimo con el primer operando cero es cero. -/
theorem minCentimos_cero_izquierda (b : Centimos) : minCentimos 0 b = 0 := by
  unfold minCentimos
  split
  · rfl
  · rename_i h
    exact absurd (Nat.zero_le b) h

/-- El mínimo de dos importes es el segundo cuando no excede al primero. -/
theorem minCentimos_eq_right {a b : Centimos} (h : b ≤ a) : minCentimos a b = b := by
  unfold minCentimos
  split
  · rename_i hle
    exact Nat.le_antisymm hle h
  · rfl

/-- La suma del 20 % y del 80 % de un importe no excede el importe: por eso la reducción del límite del
art. 3.Doce deja siempre un suelo del 20 % de la cuota. -/
theorem porcentajeVeinte_add_porcentajeOchenta (c : Centimos) :
    aplicarPorcentaje c 20 + aplicarPorcentaje c 80 ≤ c := by
  unfold aplicarPorcentaje
  have h20 : c * 20 / 100 * 100 ≤ c * 20 := Nat.div_mul_le_self (c * 20) 100
  have h80 : c * 80 / 100 * 100 ≤ c * 80 := Nat.div_mul_le_self (c * 80) 100
  have hsuma : 100 * (c * 20 / 100 + c * 80 / 100) ≤ 100 * c := by
    rw [Nat.mul_add, Nat.mul_comm 100 (c * 20 / 100), Nat.mul_comm 100 (c * 80 / 100)]
    refine Nat.le_trans (Nat.add_le_add h20 h80) (Nat.le_of_eq ?_)
    rw [← Nat.mul_add, Nat.mul_comm 100 c]
  exact Nat.le_of_mul_le_mul_left hsuma (by decide)

example : aplicarPorcentaje (euros 40) 20 + aplicarPorcentaje (euros 40) 80 = euros 40 := by decide
example : minCentimos (euros 100) (euros 200) = euros 100 := by decide
example : minCentimos (euros 300) (euros 200) = euros 200 := by decide

/-! ## Uno. Naturaleza y objeto del Impuesto -/

/-- [ITSGF 3.Uno] Clases de tributo que el precepto distingue al calificar el impuesto. -/
inductive ClaseTributo where
  | directo
  | indirecto
  deriving DecidableEq, Repr

/-- [ITSGF 3.Uno] Clases de sujeto a las que el impuesto puede alcanzar. -/
inductive ClaseSujeto where
  | personaFisica
  | personaJuridica
  deriving DecidableEq, Repr

/-- [ITSGF 3.Uno] Impuestos del sistema a los que el precepto se refiere. -/
inductive Impuesto where
  | rentaPersonasFisicas
  | patrimonio
  | sociedades
  | grandesFortunas
  deriving DecidableEq, Repr

/-- [ITSGF 3.Uno] Objetos de gravamen que el precepto contrapone al patrimonio neto. -/
inductive ObjetoDelImpuesto where
  | patrimonioNeto
  | rentaObtenida
  | consumo
  deriving DecidableEq, Repr

/-- [ITSGF 3.Uno] El impuesto tal como lo describe el precepto: tributo de carácter directo, naturaleza
personal y complementario del Impuesto sobre el Patrimonio que grava el patrimonio neto de las personas
físicas. -/
structure Naturaleza where
  clase : ClaseTributo := .directo
  personal : Bool := true
  complementarioDe : Option Impuesto := some .patrimonio
  sujeto : ClaseSujeto := .personaFisica
  objeto : ObjetoDelImpuesto := .patrimonioNeto
  deriving DecidableEq, Repr

/-- [ITSGF 3.Uno] El impuesto que crea el artículo: directo, personal, complementario del de Patrimonio y
con el patrimonio neto de las personas físicas como objeto. -/
def naturalezaITSGF : Naturaleza := {}

/-- [ITSGF 3.Uno] Un tributo es el del art. 3.Uno cuando es directo, personal, complementario del Impuesto
sobre el Patrimonio y grava el patrimonio neto de personas físicas. -/
def esElImpuestoDelPrecepto (n : Naturaleza) : Prop :=
  n.clase = .directo ∧ n.personal = true ∧ n.complementarioDe = some .patrimonio ∧
    n.sujeto = .personaFisica ∧ n.objeto = .patrimonioNeto

instance (n : Naturaleza) : Decidable (esElImpuestoDelPrecepto n) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : esElImpuestoDelPrecepto naturalezaITSGF := by decide
example : ¬ esElImpuestoDelPrecepto ⟨.indirecto, true, none, .personaJuridica, .consumo⟩ := by decide
example : ¬ esElImpuestoDelPrecepto ⟨.directo, false, some .patrimonio, .personaFisica, .consumo⟩ := by
  decide
example : ¬ esElImpuestoDelPrecepto ⟨.directo, true, some .sociedades, .personaFisica, .consumo⟩ := by
  decide
example : ¬ esElImpuestoDelPrecepto ⟨.directo, true, some .patrimonio, .personaJuridica, .consumo⟩ := by
  decide

/-- [ITSGF 3.Uno] Cuantía del patrimonio neto a partir de la que el impuesto grava: superior a 3.000.000 de
euros. El art. 3.Tres lo repite como hecho imponible. -/
def umbralDelImpuesto : Centimos := euros 3000000

theorem umbralDelImpuesto_valor : umbralDelImpuesto = 300000000 := by decide

/-- [ITSGF 3.Uno] Patrimonio neto de la persona física: el conjunto de bienes y derechos de contenido
económico de que es titular, con deducción de las cargas y gravámenes que disminuyan su valor y de las
deudas y obligaciones personales de las que deba responder. -/
def patrimonioNeto (bienes cargas deudas : Centimos) : Saldo :=
  (bienes : Int) - (cargas : Int) - (deudas : Int)

/-- [ITSGF 3.Uno] El patrimonio neto no excede el valor de los bienes y derechos. -/
theorem patrimonioNeto_le_bienes (bienes cargas deudas : Centimos) :
    patrimonioNeto bienes cargas deudas ≤ (bienes : Int) := by
  unfold patrimonioNeto
  have h1 : (bienes : Int) - (cargas : Int) ≤ (bienes : Int) :=
    Int.sub_le_self _ (Int.natCast_nonneg cargas)
  have h2 : (bienes : Int) - (cargas : Int) - (deudas : Int) ≤ (bienes : Int) - (cargas : Int) :=
    Int.sub_le_self _ (Int.natCast_nonneg deudas)
  exact Int.le_trans h2 h1

/-- [ITSGF 3.Uno] Con las mismas cargas y deudas, más bienes y derechos dan un patrimonio neto mayor o
igual. -/
theorem patrimonioNeto_monotonoEnBienes (bienes cargas deudas bienes' : Centimos) (h : bienes ≤ bienes') :
    patrimonioNeto bienes cargas deudas ≤ patrimonioNeto bienes' cargas deudas := by
  unfold patrimonioNeto
  exact Int.sub_le_sub_right (Int.sub_le_sub_right (Int.ofNat_le.mpr h) _) _

example : patrimonioNeto (euros 1000000) (euros 100000) (euros 50000) = (85000000 : Int) := by decide
example : patrimonioNeto (euros 1000000) 0 (euros 2000000) = (-100000000 : Int) := by decide

/-! ## Dos. Ámbito territorial -/

/-- [ITSGF 3.Dos.1] Territorios a los que el precepto se refiere al fijar el ámbito. -/
inductive Territorio where
  | regimenComun
  | paisVasco
  | navarra
  | extranjero
  deriving DecidableEq, Repr

/-- [ITSGF 3.Dos.1] Norma que rige en cada caso: el impuesto, el régimen foral o el tratado. -/
inductive NormaAplicable where
  | itsgf
  | regimenForal
  | tratadoInternacional
  deriving DecidableEq, Repr

/-- [ITSGF 3.Dos.1] El impuesto se aplica en todo el territorio español, sin perjuicio de los regímenes
tributarios forales de Concierto y Convenio vigentes en los Territorios Históricos del País Vasco y de la
Comunidad Foral de Navarra y de lo dispuesto en los tratados o convenios internacionales. -/
def normaQueRige (hayTratadoInternacional : Bool) (t : Territorio) : NormaAplicable :=
  if hayTratadoInternacional then .tratadoInternacional
  else
    match t with
    | .paisVasco => .regimenForal
    | .navarra => .regimenForal
    | _ => .itsgf

/-- [ITSGF 3.Dos.1] El impuesto se aplica en todo el territorio español: solo queda fuera el extranjero. -/
def seAplicaElImpuesto (t : Territorio) : Bool :=
  match t with
  | .extranjero => false
  | _ => true

example : seAplicaElImpuesto .regimenComun = true := by decide
example : seAplicaElImpuesto .paisVasco = true := by decide
example : seAplicaElImpuesto .extranjero = false := by decide

example : normaQueRige false .regimenComun = .itsgf := by decide
example : normaQueRige false .navarra = .regimenForal := by decide
example : normaQueRige true .navarra = .tratadoInternacional := by decide
example : normaQueRige true .regimenComun = .tratadoInternacional := by decide

/-- [ITSGF 3.Dos.1] Un tratado internacional desplaza al impuesto en cualquier territorio, también en el
régimen común. -/
theorem tratadoDesplazaAlImpuesto (t : Territorio) : normaQueRige true t = .tratadoInternacional := by
  unfold normaQueRige
  rw [ite_eq_left (by trivial)]

/-- [ITSGF 3.Dos] Régimen territorial del impuesto. -/
structure RegimenTerritorial where
  /-- Se aplica en todo el territorio español (art. 3.Dos.1). -/
  todoElTerritorio : Bool := true
  /-- Respeta los regímenes forales de Concierto y Convenio (art. 3.Dos.1). -/
  respetaRegimenesForales : Bool := true
  /-- Respeta los tratados y convenios internacionales (art. 3.Dos.1). -/
  respetaTratados : Bool := true
  /-- Puede cederse a las comunidades autónomas (art. 3.Dos.2). -/
  cedibleACCAA : Bool := false
  deriving DecidableEq, Repr

/-- [ITSGF 3.Dos.1, 3.Dos.2] El régimen territorial del impuesto: todo el territorio, con respeto de los
regímenes forales y de los tratados, y sin cesión a las comunidades autónomas. -/
def regimenITSGF : RegimenTerritorial := {}

/-- [ITSGF 3.Dos.2] El impuesto no podrá ser objeto de cesión a las comunidades autónomas. -/
def esCedibleACCAA (r : RegimenTerritorial) : Bool := r.cedibleACCAA

example : esCedibleACCAA regimenITSGF = false := by decide
example : esCedibleACCAA ⟨true, true, true, true⟩ = true := by decide

theorem impuestoNoCedible : esCedibleACCAA regimenITSGF = false := by decide

/-! ## Tres. Hecho imponible -/

/-- [ITSGF 3.Cinco] Clase de obligación tributaria del sujeto pasivo, que el art. 3.Cinco toma «en los mismos
términos» del art. 5 de la Ley 19/1991: obligación personal del residente habitual en España y obligación
real de cualquier otra persona física por los bienes situados en España. -/
inductive Obligacion where
  | personal
  | real
  deriving DecidableEq, Repr

/-- [ITSGF 3.Tres] Bienes y derechos del sujeto pasivo y su situación, para decidir el hecho imponible y la
base imponible. -/
structure PatrimonioDelSujeto where
  /-- Valor de todos los bienes y derechos de contenido económico de que es titular. -/
  bienesTotales : Centimos := 0
  /-- Cargas y gravámenes de naturaleza real que disminuyen el valor de los bienes. -/
  cargasReales : Centimos := 0
  /-- Deudas u obligaciones personales de las que responde el sujeto pasivo. -/
  deudas : Centimos := 0
  /-- Bienes y derechos exentos conforme al art. 3.Cuatro y a la Ley 19/1991. -/
  bienesExentos : Centimos := 0
  /-- Bienes y derechos situados, ejercitables o cumplibles en España (obligación real). -/
  bienesEnEspana : Centimos := 0
  deriving DecidableEq, Repr

/-- [ITSGF 3.Tres] Patrimonio neto del sujeto pasivo, calculado sobre los bienes y derechos de que es
titular. -/
def patrimonioNetoDe (p : PatrimonioDelSujeto) : Saldo :=
  patrimonioNeto p.bienesTotales p.cargasReales p.deudas

/-- [ITSGF 3.Tres, 3.Ocho.2] Bienes y derechos que se computan: los no exentos y, en la obligación real,
solo los situados en España. -/
def bienesComputables (o : Obligacion) (p : PatrimonioDelSujeto) : Centimos :=
  let noExentos := restarTruncado p.bienesTotales p.bienesExentos
  match o with
  | .personal => noExentos
  | .real => minCentimos noExentos p.bienesEnEspana

/-- [ITSGF 3.Tres] Patrimonio neto que se compara con el umbral de 3.000.000 €: el de los bienes y derechos
computables (descontadas las exenciones del art. 3.Cuatro) menos las cargas y deudas y, en la obligación
real, limitado a los bienes situados en España. -/
def patrimonioParaElUmbral (o : Obligacion) (p : PatrimonioDelSujeto) : Saldo :=
  patrimonioNeto (bienesComputables o p) p.cargasReales p.deudas

/-- [ITSGF 3.Tres] Constituye el hecho imponible la titularidad por el sujeto pasivo, en el momento del
devengo, de un patrimonio neto superior a 3.000.000 de euros. -/
def hechoImponible (o : Obligacion) (p : PatrimonioDelSujeto) : Prop :=
  (umbralDelImpuesto : Int) < patrimonioParaElUmbral o p

instance (o : Obligacion) (p : PatrimonioDelSujeto) : Decidable (hechoImponible o p) :=
  inferInstanceAs (Decidable (_ < _))

example : hechoImponible .personal ⟨euros 4000000, 0, 0, 0, 0⟩ := by decide
example : ¬ hechoImponible .personal ⟨euros 3000000, 0, 0, 0, 0⟩ := by decide
example : ¬ hechoImponible .personal ⟨euros 4000000, 0, euros 1500000, 0, 0⟩ := by decide
example : hechoImponible .personal ⟨euros 4000000, 0, euros 500000, 0, 0⟩ := by decide
example : ¬ hechoImponible .personal ⟨euros 4000000, 0, 0, euros 1500000, 0⟩ := by decide
example : ¬ hechoImponible .real ⟨euros 5000000, 0, 0, 0, euros 2000000⟩ := by decide
example : hechoImponible .real ⟨euros 5000000, 0, 0, 0, euros 4000000⟩ := by decide

/-- [ITSGF 3.Tres] Si el patrimonio que se compara con el umbral no lo supera, no hay hecho imponible. -/
theorem noHechoImponibleSiNoSuperaElUmbral (o : Obligacion) (p : PatrimonioDelSujeto)
    (h : patrimonioParaElUmbral o p ≤ (umbralDelImpuesto : Int)) : ¬ hechoImponible o p := by
  unfold hechoImponible
  exact Int.not_lt.mpr h

/-- [ITSGF 3.Tres] El umbral exige un patrimonio neto «superior» a 3.000.000 €: el que es exactamente igual
no realiza el hecho imponible. -/
theorem enElUmbralNoHayHechoImponible :
    ¬ hechoImponible .personal ⟨umbralDelImpuesto, 0, 0, 0, 0⟩ := by decide

/-- [ITSGF 3.Tres] Quien no supera el umbral con sus bienes y derechos tampoco lo supera con sus cargas y
deudas: no realiza el hecho imponible. -/
theorem noHechoImponibleConBienesHastaElUmbral (p : PatrimonioDelSujeto)
    (h : p.bienesTotales ≤ umbralDelImpuesto) : ¬ hechoImponible .personal p := by
  refine noHechoImponibleSiNoSuperaElUmbral .personal p ?_
  unfold patrimonioParaElUmbral
  refine Int.le_trans (patrimonioNeto_le_bienes (bienesComputables .personal p) p.cargasReales p.deudas) ?_
  unfold bienesComputables restarTruncado
  exact Int.ofNat_le.mpr (Nat.le_trans (Nat.sub_le _ _) h)

/-- [ITSGF 3.Tres] Las exenciones del art. 3.Cuatro se descuentan también al comprobar el umbral: si los bienes
y derechos no exentos no superan los 3.000.000 €, no hay hecho imponible aunque los bienes totales sí los
superen. -/
theorem lasExencionesBajanElPatrimonioDelUmbral (p : PatrimonioDelSujeto)
    (h : p.bienesTotales ≤ umbralDelImpuesto + p.bienesExentos) : ¬ hechoImponible .personal p := by
  refine noHechoImponibleSiNoSuperaElUmbral .personal p ?_
  unfold patrimonioParaElUmbral
  refine Int.le_trans (patrimonioNeto_le_bienes (bienesComputables .personal p) p.cargasReales p.deudas) ?_
  unfold bienesComputables restarTruncado
  exact Int.ofNat_le.mpr (Nat.sub_le_iff_le_add.mpr h)

/-- [ITSGF 3.Tres] Se presume que forman parte del patrimonio los bienes y derechos que hubieran pertenecido
al sujeto pasivo en el momento del anterior devengo, salvo prueba de transmisión o pérdida patrimonial. -/
def sePresumeDelPatrimonio (estabaEnElDevengoAnterior pruebaDeTransmisionOPerdida : Bool) : Bool :=
  estabaEnElDevengoAnterior && !pruebaDeTransmisionOPerdida

example : sePresumeDelPatrimonio true false = true := by decide
example : sePresumeDelPatrimonio true true = false := by decide
example : sePresumeDelPatrimonio false false = false := by decide

/-- [ITSGF 3.Tres] La prueba de transmisión o de pérdida patrimonial enerva la presunción. -/
theorem laPruebaEnervaLaPresuncion (estabaEnElDevengoAnterior : Bool) :
    sePresumeDelPatrimonio estabaEnElDevengoAnterior true = false := by
  unfold sePresumeDelPatrimonio
  cases estabaEnElDevengoAnterior <;> rfl

/-! ## Cuatro. Bienes y derechos exentos -/

/-- [ITSGF 3.Cuatro] Partida del patrimonio: su valor y si está exenta conforme al Impuesto sobre el
Patrimonio. -- ENLACE: Ley 19/1991 art. 4 (elenco de exenciones), no formalizado en este repositorio -/
structure Partida where
  valor : Centimos := 0
  exenta : Bool := false
  deriving DecidableEq, Repr

/-- [ITSGF 3.Cuatro] Estarán exentos de este impuesto los bienes y derechos exentos del Impuesto sobre el
Patrimonio: las partidas exentas no se computan. -/
def valorComputable (partidas : List Partida) : Centimos :=
  sumaCentimos (partidas.filter (fun p => !p.exenta) |>.map (fun p => p.valor))

example : valorComputable [⟨euros 1000000, true⟩] = 0 := by decide
example : valorComputable [⟨euros 1000000, false⟩] = euros 1000000 := by decide
example : valorComputable [⟨euros 1000000, true⟩, ⟨euros 500000, false⟩] = euros 500000 := by decide

/-- [ITSGF 3.Cuatro] Una partida exenta no altera el valor computable del patrimonio. -/
theorem partidaExenta_noComputa (p : Partida) (ps : List Partida) (h : p.exenta = true) :
    valorComputable (p :: ps) = valorComputable ps := by
  unfold valorComputable
  simp [h]

/-- [ITSGF 3.Cuatro] Si todas las partidas están exentas, el patrimonio computable es cero. -/
theorem todasExentas_valorComputableCero (ps : List Partida) (h : ∀ p ∈ ps, p.exenta = true) :
    valorComputable ps = 0 := by
  unfold valorComputable
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have hp : p.exenta = true := h p (by simp)
    have hps : ∀ q ∈ ps, q.exenta = true := fun q hq => h q (by simp [hq])
    simp [hp, ih hps]

/-! ## Cinco. Sujeto pasivo -/

/-- [ITSGF 3.Cinco] Son sujetos pasivos, en los mismos términos, los que lo sean del Impuesto sobre el
Patrimonio: por obligación personal quienes tienen su residencia habitual en España y por obligación real
cualquier otra persona física. -/
def obligacionDe (residenciaHabitualEnEspana : Bool) : Obligacion :=
  if residenciaHabitualEnEspana then .personal else .real

example : obligacionDe true = .personal := by decide
example : obligacionDe false = .real := by decide

/-- [ITSGF 3.Cinco] La obligación personal es la del residente habitual en España. -/
theorem obligacionDeterminadaPorLaResidencia (r : Bool) : obligacionDe r = .personal ↔ r = true := by
  cases r <;> decide

/-- [ITSGF 3.Cinco] Por obligación personal el impuesto se exige por la totalidad del patrimonio neto; por
obligación real, solo por los bienes y derechos situados, ejercitables o cumplibles en España. -/
def patrimonioSometido (o : Obligacion) (bienesTotales bienesEnEspana : Centimos) : Centimos :=
  match o with
  | .personal => bienesTotales
  | .real => bienesEnEspana

example : patrimonioSometido .personal (euros 5000000) (euros 1000000) = euros 5000000 := by decide
example : patrimonioSometido .real (euros 5000000) (euros 1000000) = euros 1000000 := by decide

/-- [ITSGF 3.Cinco] La obligación real no alcanza más bienes que la personal. -/
theorem obligacionReal_noAlcanzaMasQueLaPersonal (bienesTotales bienesEnEspana : Centimos)
    (h : bienesEnEspana ≤ bienesTotales) :
    patrimonioSometido .real bienesTotales bienesEnEspana ≤
      patrimonioSometido .personal bienesTotales bienesEnEspana := h

/-! ## Seis. Representantes de los sujetos pasivos no residentes en España -/

/-- [ITSGF 3.Seis] Residencia del sujeto pasivo a efectos de la obligación de nombrar representante. -/
inductive Residencia where
  | espana
  | otroEstadoMiembroUE
  | espacioEconomicoEuropeo
  | tercerEstado
  deriving DecidableEq, Repr

/-- [ITSGF 3.Seis] Situación del sujeto pasivo: dónde reside y si su Estado tiene normativa de asistencia
mutua en materia de intercambio de información tributaria y de recaudación. -/
structure SituacionResidencia where
  residencia : Residencia := .espana
  asistenciaMutua : Bool := false
  deriving DecidableEq, Repr

/-- [ITSGF 3.Seis] Un destino es un tercer Estado sin normativa de asistencia mutua cuando no es España ni
otro Estado miembro de la Unión Europea, y tampoco es del Espacio Económico Europeo con esa normativa. -/
def destinoSinAsistenciaMutua (destino : Residencia) (asistenciaMutua : Bool) : Bool :=
  match destino with
  | .espana => false
  | .otroEstadoMiembroUE => false
  | .espacioEconomicoEuropeo => !asistenciaMutua
  | .tercerEstado => true

/-- [ITSGF 3.Seis] Los sujetos pasivos que no sean residentes en otro Estado miembro de la Unión Europea
están obligados a nombrar una persona física o jurídica con residencia en España para que les represente;
no se exige a los residentes en un Estado del Espacio Económico Europeo con normativa de asistencia mutua. -/
def requiereRepresentante (s : SituacionResidencia) : Bool :=
  destinoSinAsistenciaMutua s.residencia s.asistenciaMutua

example : requiereRepresentante ⟨.espana, false⟩ = false := by decide
example : requiereRepresentante ⟨.otroEstadoMiembroUE, false⟩ = false := by decide
example : requiereRepresentante ⟨.espacioEconomicoEuropeo, true⟩ = false := by decide
example : requiereRepresentante ⟨.espacioEconomicoEuropeo, false⟩ = true := by decide
example : requiereRepresentante ⟨.tercerEstado, true⟩ = true := by decide

/-- [ITSGF 3.Seis] Igual obligación incumbe a los sujetos pasivos residentes que se ausenten de España tras
realizar el hecho imponible con destino a un tercer Estado sin normativa de asistencia mutua y antes de
haber presentado la declaración, salvo que su regreso se vaya a producir antes de la finalización del plazo
reglamentario de presentación. -/
def requiereRepresentantePorAusencia (destino : Residencia) (asistenciaMutua declaracionPresentada
    regresoAntesDelPlazo : Bool) : Bool :=
  destinoSinAsistenciaMutua destino asistenciaMutua && !declaracionPresentada && !regresoAntesDelPlazo

example : requiereRepresentantePorAusencia .tercerEstado false false false = true := by decide
example : requiereRepresentantePorAusencia .tercerEstado false true false = false := by decide
example : requiereRepresentantePorAusencia .tercerEstado false false true = false := by decide
example : requiereRepresentantePorAusencia .otroEstadoMiembroUE false false false = false := by decide

/-- [ITSGF 3.Seis] Presentar la declaración antes de ausentarse exime de nombrar representante. -/
theorem declaracionPresentada_eximeDelRepresentante (destino : Residencia) (asistenciaMutua
    regresoAntesDelPlazo : Bool) :
    requiereRepresentantePorAusencia destino asistenciaMutua true regresoAntesDelPlazo = false := by
  unfold requiereRepresentantePorAusencia
  cases destinoSinAsistenciaMutua destino asistenciaMutua <;> simp

/-- [ITSGF 3.Seis] El regreso antes del plazo reglamentario exime de nombrar representante. -/
theorem regresoAntesDelPlazo_eximeDelRepresentante (destino : Residencia) (asistenciaMutua
    declaracionPresentada : Bool) :
    requiereRepresentantePorAusencia destino asistenciaMutua declaracionPresentada true = false := by
  unfold requiereRepresentantePorAusencia
  cases destinoSinAsistenciaMutua destino asistenciaMutua <;> cases declaracionPresentada <;> simp

/-- [ITSGF 3.Seis] La designación se comunica a la oficina territorialmente competente acompañando la expresa
aceptación del representante. -/
def comunicacionValida (aceptacionExpresa : Bool) : Bool := aceptacionExpresa

example : comunicacionValida true = true := by decide
example : comunicacionValida false = false := by decide

theorem sinAceptacionNoHayDesignacion : comunicacionValida false = false := by decide

/-! ## Siete. Titularidad de los elementos patrimoniales -/

/-- [ITSGF 3.Siete] Los bienes y derechos se atribuyen al sujeto pasivo según las normas sobre titularidad
jurídica aplicables en cada caso y en función de las pruebas aportadas por él o de las descubiertas por la
Administración. -/
def seAtribuyeAlSujetoPasivo (titularidadJuridica pruebaAportadaODescubierta : Bool) : Bool :=
  titularidadJuridica && pruebaAportadaODescubierta

example : seAtribuyeAlSujetoPasivo true true = true := by decide
example : seAtribuyeAlSujetoPasivo true false = false := by decide
example : seAtribuyeAlSujetoPasivo false true = false := by decide

/-- [ITSGF 3.Siete] Sin titularidad jurídica no hay atribución, aunque la Administración descubra la prueba.
-/
theorem sinTitularidadJuridicaNoHayAtribucion (prueba : Bool) :
    seAtribuyeAlSujetoPasivo false prueba = false := by
  unfold seAtribuyeAlSujetoPasivo
  rfl

/-! ## Ocho. Base imponible -/

/-- [ITSGF 3.Ocho.1, 3.Ocho.2] Base imponible: el valor del patrimonio neto, es decir, los bienes y derechos
computables menos las cargas y gravámenes de naturaleza real y las deudas y obligaciones personales. -/
def baseImponible (o : Obligacion) (p : PatrimonioDelSujeto) : Centimos :=
  restarTruncado (restarTruncado (bienesComputables o p) p.cargasReales) p.deudas

example : baseImponible .personal ⟨euros 1000000, 0, 0, 0, 0⟩ = euros 1000000 := by decide
example : baseImponible .personal ⟨euros 1000000, euros 100000, euros 50000, 0, 0⟩ = euros 850000 := by
  decide
example : baseImponible .personal ⟨euros 1000000, 0, 0, euros 400000, 0⟩ = euros 600000 := by decide
example : baseImponible .real ⟨euros 5000000, 0, 0, 0, euros 2000000⟩ = euros 2000000 := by decide
example : baseImponible .personal ⟨euros 1000000, euros 2000000, 0, 0, 0⟩ = 0 := by decide

/-- [ITSGF 3.Ocho] La base imponible no excede los bienes y derechos que se computan. -/
theorem baseImponible_le_bienesComputables (o : Obligacion) (p : PatrimonioDelSujeto) :
    baseImponible o p ≤ bienesComputables o p := by
  unfold baseImponible restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- [ITSGF 3.Ocho.2] La base imponible es el valor de los bienes computables menos las cargas reales y las
deudas personales. -/
theorem baseImponible_eq (o : Obligacion) (p : PatrimonioDelSujeto) :
    baseImponible o p = bienesComputables o p - (p.cargasReales + p.deudas) := by
  unfold baseImponible restarTruncado
  rw [Nat.sub_sub]

/-- [ITSGF 3.Ocho.2] Si las cargas y deudas agotan los bienes computables, la base imponible es cero. -/
theorem baseImponible_nula (o : Obligacion) (p : PatrimonioDelSujeto)
    (h : bienesComputables o p ≤ p.cargasReales + p.deudas) : baseImponible o p = 0 := by
  rw [baseImponible_eq]
  exact Nat.sub_eq_zero_of_le h

/-! ## Nueve. Base liquidable -/

/-- [ITSGF 3.Nueve] Mínimo exento: 700.000 euros. La cifra es la de la redacción vigente del art. 3.9, dada
por el art. 17 del Real Decreto-ley 8/2023, que suprimió la limitación «en el supuesto de obligación
personal» con efectos desde la entrada en vigor de la Ley 38/2022. -/
def minimoExento : Centimos := euros 700000

theorem minimoExento_valor : minimoExento = 70000000 := by decide

/-- [ITSGF 3.Nueve] Base liquidable: la base imponible se reduce, en concepto de mínimo exento, en
700.000 euros. -/
def baseLiquidable (baseImponibleDelSujeto : Centimos) : Centimos :=
  restarTruncado baseImponibleDelSujeto minimoExento

example : baseLiquidable (euros 1000000) = euros 300000 := by decide
example : baseLiquidable (euros 700000) = 0 := by decide
example : baseLiquidable (euros 500000) = 0 := by decide

/-- [ITSGF 3.Nueve] La base liquidable es cero exactamente cuando la base imponible no supera el mínimo
exento. -/
theorem baseLiquidable_eq_cero_iff (bi : Centimos) : baseLiquidable bi = 0 ↔ bi ≤ minimoExento := by
  unfold baseLiquidable restarTruncado
  exact Nat.sub_eq_zero_iff_le

/-- [ITSGF 3.Nueve] La base liquidable no excede la base imponible. -/
theorem baseLiquidable_le (bi : Centimos) : baseLiquidable bi ≤ bi := by
  unfold baseLiquidable restarTruncado
  exact Nat.sub_le _ _

/-- [ITSGF 3.Nueve] Si la base imponible cubre el mínimo exento, la base liquidable más el mínimo exento es
la base imponible: la reducción es exactamente de 700.000 €. -/
theorem baseLiquidable_add_minimoExento (bi : Centimos) (h : minimoExento ≤ bi) :
    baseLiquidable bi + minimoExento = bi := by
  unfold baseLiquidable restarTruncado
  exact Nat.sub_add_cancel h

/-- [ITSGF 3.Nueve] Base liquidable con la redacción anterior al Real Decreto-ley 8/2023, que reducía la base
imponible «en el supuesto de obligación personal» y no en la obligación real. -/
def baseLiquidableAntesDe2023 (o : Obligacion) (bi : Centimos) : Centimos :=
  match o with
  | .personal => baseLiquidable bi
  | .real => bi

/-- [ITSGF 3.Nueve] Con la redacción anterior, el sujeto por obligación real no reducía nada. -/
theorem baseLiquidableAntesDe2023_obligacionReal (bi : Centimos) :
    baseLiquidableAntesDe2023 .real bi = bi := by
  unfold baseLiquidableAntesDe2023
  rfl

/-- [ITSGF 3.Nueve] El art. 17 del RDL 8/2023 extendió el mínimo exento a la obligación real: el sujeto no
residente deduce ahora los 700.000 € de la base imponible formada por los bienes situados en España. -/
theorem reforma2023_rebajaLaBaseDeLaObligacionReal (bi : Centimos) (h : minimoExento ≤ bi) :
    baseLiquidable bi + minimoExento = baseLiquidableAntesDe2023 .real bi := by
  rw [baseLiquidableAntesDe2023_obligacionReal]
  exact baseLiquidable_add_minimoExento bi h

/-- Mínimo exento del Impuesto sobre el Patrimonio: el que apruebe la comunidad autónoma y, si no regula
ninguno, 700.000 euros. -- ENLACE: Ley 19/1991 art. 28, no formalizado en este repositorio -/
def minimoExentoDelPatrimonio (aprobadoPorLaComunidad : Option Centimos) : Centimos :=
  match aprobadoPorLaComunidad with
  | some m => m
  | none => euros 700000

/-- [ITSGF 3.Nueve] A diferencia del Impuesto sobre el Patrimonio, el mínimo exento del ITSGF no depende de la
comunidad autónoma: dos sujetos con la misma base imponible tienen la misma base liquidable en este
impuesto, aunque en el de Patrimonio difieran por el mínimo autonómico. -/
theorem minimoExentoNoDependeDeLaComunidad :
    baseLiquidable (euros 1000000) = euros 300000
      ∧ restarTruncado (euros 1000000) (minimoExentoDelPatrimonio (some (euros 800000))) = euros 200000 :=
  by decide

/-! ## Diez. Devengo -/

/-- [ITSGF 3.Diez] Fecha del devengo. -/
structure Fecha where
  dia : Nat
  mes : Nat
  deriving DecidableEq, Repr

/-- [ITSGF 3.Diez] El impuesto se devenga el 31 de diciembre de cada año. -/
def fechaDeDevengo : Fecha := ⟨31, 12⟩

/-- [ITSGF 3.Diez] Una fecha es la del devengo si es el 31 de diciembre. -/
def esFechaDeDevengo (f : Fecha) : Bool := f.dia == 31 && f.mes == 12

example : esFechaDeDevengo ⟨31, 12⟩ = true := by decide
example : esFechaDeDevengo ⟨30, 12⟩ = false := by decide
example : esFechaDeDevengo ⟨31, 11⟩ = false := by decide

/-- [ITSGF 3.Diez] El único día del devengo es el 31 de diciembre. -/
theorem esFechaDeDevengo_iff (f : Fecha) : esFechaDeDevengo f = true ↔ f.dia = 31 ∧ f.mes = 12 := by
  obtain ⟨dia, mes⟩ := f
  simp [esFechaDeDevengo, Bool.and_eq_true]

/-- [ITSGF 3.Diez] El impuesto afecta al patrimonio neto del que sea titular el sujeto pasivo el 31 de
diciembre, con independencia de cuándo lo adquiriera o lo transmitiera. -/
def computaEnElDevengo (titularidadEnElDevengo _titularidadEnOtroMomento : Bool) : Bool :=
  titularidadEnElDevengo

example : computaEnElDevengo true false = true := by decide
example : computaEnElDevengo false true = false := by decide

/-- [ITSGF 3.Diez] La titularidad en otro momento no altera el patrimonio gravado. -/
theorem soloCuentaLaTitularidadEnElDevengo (a b : Bool) : computaEnElDevengo a b = a := by
  unfold computaEnElDevengo
  rfl

/-! ## Once. Cuota íntegra y tarifa -/

/-- [ITSGF 3.Once] Tarifa del impuesto, en céntimos y puntos básicos. La tabla del precepto es:

| Base liquidable hasta (€) | Cuota íntegra (€) | Resto base liquidable hasta (€) | Tipo (%) |
| --- | --- | --- | --- |
| 0,00 | 0,00 | 3.000.000,00 | 0,00 |
| 3.000.000,00 | 0,00 | 2.347.998,03 | 1,70 |
| 5.347.998,03 | 39.915,97 | 5.347.998,03 | 2,10 |
| 10.695.996,06 | 152.223,93 | En adelante | 3,50 |

Cada tramo se codifica por la base en la que arranca, la cuota íntegra acumulada hasta ella y el tipo
aplicable al resto; el último se aplica «en adelante». -/
def tarifa : List Tramo :=
  [ ⟨0, 0, 0⟩
  , ⟨euros 3000000, 0, 170⟩
  , ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩
  , ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩
  ]

/-- [ITSGF 3.Once] Bases liquidables en las que arranca cada tramo de la tarifa, en céntimos. -/
def basesDeLaTarifa : List Centimos := tarifa.map (fun t => t.hasta)

/-- [ITSGF 3.Once] Tipos aplicables de la tarifa, en puntos básicos. -/
def tiposDeLaTarifa : List PuntosBasicos := tarifa.map (fun t => t.tipoRestoPB)

/-- [ITSGF 3.Once] Verificación de la tabla: los tipos son el 0 %, el 1,7 %, el 2,1 % y el 3,5 %. -/
theorem tiposDeLaTarifa_valores : tiposDeLaTarifa = [0, 170, 210, 350] := by decide

/-- [ITSGF 3.Once] Verificación de la tabla: los tramos arrancan en 0, 3.000.000, 5.347.998,03 y
10.695.996,06 euros. -/
theorem basesDeLaTarifa_valores :
    basesDeLaTarifa = [0, 300000000, 534799803, 1069599606] := by decide

/-- [ITSGF 3.Once] Cuota íntegra: la base liquidable del impuesto se grava a los tipos de la escala del
precepto. -/
def cuotaIntegra (baseLiquidableDelSujeto : Centimos) : Centimos :=
  aplicarTarifa tarifa baseLiquidableDelSujeto

/-- Redondeo al céntimo más próximo: `exacto` es la cuota exacta en diezmilésimas de céntimo (importe en
céntimos por tipo en puntos básicos) y `declarado` la cuota en céntimos. La tolerancia es de medio céntimo, de
modo que en un empate exacto admite los dos céntimos vecinos; la tabla del art. 3.Once no tiene ninguno. -/
def esRedondeoAlCentimo (exacto : Nat) (declarado : Centimos) : Bool :=
  decide (exacto + 5000 ≥ declarado * 10000 ∧ declarado * 10000 + 5000 ≥ exacto)

/-- Coherencia de una tarifa: el primer tramo arranca en 0 € con cuota 0, las bases de arranque crecen
estrictamente, las cuotas acumuladas no decrecen y cada cuota acumulada es la del tramo anterior más el
redondeo al céntimo del tipo de ese tramo anterior aplicado a la base que cubre; una lista vacía es coherente
por vacuidad. El tipo del último tramo no entra en la comprobación —no hay tramo posterior del que deducir una
cuota— y lo fija `tiposDeLaTarifa_valores`.

Que las cuotas acumuladas no decrezcan no lo escribe el art. 3.Once: lo exige el modelo porque la diferencia se
resta en `Nat`, donde truncaría a cero y una tabla cuya cuota bajase pasaría por coherente si su tipo fuese el
0 %. El texto no puede producir esa tabla —sus tipos son el 0 %, el 1,7 %, el 2,1 % y el 3,5 %—, de modo que la
condición no cambia la comprobación de la tarifa oficial.

No basta con comprobar que `aplicarTarifa tramos t.hasta = t.cuotaAcumulada` en cada tramo `t`: en su base de
arranque la tarifa elige ese mismo tramo con exceso cero y devuelve su propia cuota acumulada
(`aplicarTarifa_ultimo`), de modo que esa comprobación sale `true` en cualquier tramo suelto, declare la cuota
que declare (`comprobacionPorAplicacion_noDistingue`), y no distingue la tarifa del precepto de la mal transcrita
ni de la que tiene la columna de cuotas a cero (`comprobacionPorAplicacion_aceptaLaTarifaMalTranscrita`,
`comprobacionPorAplicacion_aceptaLaTablaSinCuotas`).

Simplificación: cada incremento se compara con el redondeo al céntimo más próximo del cálculo exacto, y no
con el truncamiento de `aplicarPuntosBasicos`, porque la tabla del BOE publica cuotas redondeadas.
Caso: del segundo al tercer tramo la cuota sube 39.915,97 €, redondeo de 2.347.998,03 € × 1,7 % =
39.915,96651 €; con truncamiento el modelo esperaría 39.915,96 € y rechazaría la tabla oficial.
Fuente: [ITSGF 3.Once] (BOE-A-2022-22684), columna «Cuota – Euros» de la tarifa, cuyas cifras son el
redondeo al céntimo de los productos exactos. No la funda el art. 11 de la Ley 46/1998, de 17 de diciembre,
sobre introducción del euro (BOE-A-1998-29216): su apartado primero solo manda redondear al céntimo más
próximo después de una conversión a la unidad euro y su apartado segundo prohíbe que un redondeo intermedio
altere el importe a liquidar como saldo final. -/
def tarifaCoherente (tramos : List Tramo) : Bool :=
  (match tramos with
   | [] => true
   | t :: _ => t.hasta == 0 && t.cuotaAcumulada == 0) &&
    (tramos.zip (tramos.drop 1)).all fun (t, tSig) =>
      decide (t.hasta < tSig.hasta) && decide (t.cuotaAcumulada ≤ tSig.cuotaAcumulada) &&
        esRedondeoAlCentimo ((tSig.hasta - t.hasta) * t.tipoRestoPB)
          (tSig.cuotaAcumulada - t.cuotaAcumulada)

/-- [ITSGF 3.Once] Las cuotas acumuladas de la tabla son coherentes: 39.915,97 € y 152.223,93 € son las que
resultan de acumular, tramo a tramo y redondeando al céntimo, el tipo de cada tramo sobre la base que cubre, y
los dos primeros tramos arrancan en 0 € con cuota 0. -/
theorem tarifa_coherente : tarifaCoherente tarifa = true := by decide

/-- La tarifa con la cuota acumulada del tercer tramo mal transcrita (39.915 € en lugar de 39.915,97 €). -/
def tarifaMalTranscrita : List Tramo :=
  [ ⟨0, 0, 0⟩
  , ⟨euros 3000000, 0, 170⟩
  , ⟨eurosC 5347998 03, euros 39915, 210⟩
  , ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩
  ]

/-- [ITSGF 3.Once] Los 97 céntimos que faltan en la tercera cuota rompen la coherencia: el incremento que
declara la tabla no es el redondeo del 1,7 % de la anchura del segundo tramo. -/
example : tarifaCoherente tarifaMalTranscrita = false := by decide

/-- [ITSGF 3.Once] Un tipo mal transcrito también la rompe: con el 1,6 % en el segundo tramo, la cuota
acumulada del tercero ya no es el redondeo del 1,6 % de la anchura de ese segundo tramo. -/
example : tarifaCoherente
    [⟨0, 0, 0⟩, ⟨euros 3000000, 0, 160⟩, ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩,
      ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩] = false := by decide

/-- La tarifa del precepto con la columna «Cuota – Euros» borrada: las cuatro cuotas acumuladas a cero. -/
def tarifaSinCuotas : List Tramo :=
  [ ⟨0, 0, 0⟩
  , ⟨euros 3000000, 0, 170⟩
  , ⟨eurosC 5347998 03, 0, 210⟩
  , ⟨eurosC 10695996 06, 0, 350⟩
  ]

/-- [ITSGF 3.Once] La tabla sin cuotas no es coherente: la comprobación no se conforma con cualquier lista de
bases crecientes. -/
example : tarifaCoherente tarifaSinCuotas = false := by decide

/-- [ITSGF 3.Once] Dos tramos bien transcritos sí son coherentes: el 0 % hasta los 3.000.000 € del primer
tramo y, a partir de ellos, el 1,7 % del exceso, con la cuota acumulada del segundo tramo a cero. -/
example : tarifaCoherente [⟨0, 0, 0⟩, ⟨euros 3000000, 0, 170⟩] = true := by decide

/-- Una tabla que no arranca en 0 € no es coherente aunque encadene sus cuotas. -/
example : tarifaCoherente
    [⟨euros 3000000, 0, 170⟩, ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩] = false := by decide

/-- Tampoco lo es una con las bases de arranque desordenadas: los dos primeros tramos encadenan bien y el
único defecto es que 2.000.000 € no supera a 3.000.000 €. -/
example : tarifaCoherente
    [⟨0, 0, 0⟩, ⟨euros 3000000, 0, 0⟩, ⟨euros 2000000, 0, 170⟩] = false := by decide

/-- La comprobación que `tarifaCoherente` sustituye: aplicar la tarifa hasta la base en la que arranca cada
tramo y compararla con la cuota acumulada que declara. Se conserva solo para dejar probado que no distingue
una tabla de otra. -/
def comprobacionPorAplicacion (tramos : List Tramo) : Bool :=
  tramos.all (fun t => aplicarTarifa tramos t.hasta == t.cuotaAcumulada)

/-- La comprobación por aplicación sale `true` en cualquier tramo suelto, declare la cuota que declare: en su
propia base de arranque la tarifa devuelve esa cuota más su tipo aplicado a un exceso nulo. -/
theorem comprobacionPorAplicacion_noDistingue (t : Tramo) :
    comprobacionPorAplicacion [t] = true := by
  simp only [comprobacionPorAplicacion, List.all_cons, List.all_nil, Bool.and_true, aplicarTarifa,
    aplicarTarifa.aux]
  rw [ite_eq_left (Nat.le_refl t.hasta)]
  simp [aplicarPuntosBasicos]

/-- La comprobación por aplicación acepta igual la tarifa del precepto y la que tiene la tercera cuota mal
transcrita: no distingue una tabla de otra. -/
theorem comprobacionPorAplicacion_aceptaLaTarifaMalTranscrita :
    comprobacionPorAplicacion tarifa = true ∧
      comprobacionPorAplicacion tarifaMalTranscrita = true := by
  decide

/-- La comprobación por aplicación acepta la tarifa con la columna de cuotas borrada, que `tarifaCoherente`
rechaza: sin ella, una tabla con todas las cuotas a cero pasaría por buena. -/
theorem comprobacionPorAplicacion_aceptaLaTablaSinCuotas :
    comprobacionPorAplicacion tarifaSinCuotas = true ∧
      tarifaCoherente tarifaSinCuotas = false := by
  decide

/-- [ITSGF 3.Once] La cuota acumulada del segundo tramo, 39.915,97 €, es el redondeo al céntimo de
2.347.998,03 € × 1,7 % = 39.915,96651 €. -/
theorem cuotaAcumuladaTramo2_esRedondeo :
    esRedondeoAlCentimo ((eurosC 5347998 03 - euros 3000000) * 170) (eurosC 39915 97) = true := by
  decide

/-- [ITSGF 3.Once] La cuota acumulada del tercer tramo, 152.223,93 €, es la del segundo más el redondeo al
céntimo de 5.347.998,03 € × 2,1 % = 112.307,95863 €, es decir, 39.915,97 € + 112.307,96 €. -/
theorem cuotaAcumuladaTramo3_esRedondeo :
    esRedondeoAlCentimo ((eurosC 10695996 06 - eurosC 5347998 03) * 210)
      (eurosC 152223 93 - eurosC 39915 97) = true := by
  decide

/-- La tarifa avanza al tramo siguiente cuando la base alcanza su umbral: el tramo anterior queda agotado. -/
theorem aplicarTarifa_avanza (t tSig : Tramo) (resto : List Tramo) (base : Centimos)
    (h : tSig.hasta ≤ base) :
    aplicarTarifa.aux base (t :: tSig :: resto) = aplicarTarifa.aux base (tSig :: resto) := by
  simp only [aplicarTarifa.aux]
  rw [ite_eq_right (Nat.not_lt.mpr h)]

/-- Cuota de la tarifa cuando el recorrido se detiene en el tramo `t` porque el siguiente no alcanza la base:
la cuota acumulada del tramo más su tipo sobre el exceso. -/
theorem aplicarTarifa_detiene (t tSig : Tramo) (resto : List Tramo) (base : Centimos)
    (hbase : t.hasta ≤ base) (hsig : base < tSig.hasta) :
    aplicarTarifa.aux base (t :: tSig :: resto) =
      t.cuotaAcumulada + aplicarPuntosBasicos (base - t.hasta) t.tipoRestoPB := by
  simp only [aplicarTarifa.aux]
  rw [ite_eq_left hsig]
  split
  · rfl
  · rename_i hc
    exact absurd hbase hc

/-- Cuota de la tarifa cuando la base cae en el último tramo. -/
theorem aplicarTarifa_ultimo (t : Tramo) (base : Centimos) (hbase : t.hasta ≤ base) :
    aplicarTarifa.aux base [t] =
      t.cuotaAcumulada + aplicarPuntosBasicos (base - t.hasta) t.tipoRestoPB := by
  simp only [aplicarTarifa.aux]
  split
  · rfl
  · rename_i hc
    exact absurd hbase hc

/-- [ITSGF 3.Once] Hasta 3.000.000 € de base liquidable el tipo es el 0 % y no hay cuota. -/
theorem cuotaIntegra_sinExcesoSobreElUmbral (base : Centimos) (hbase : base ≤ euros 3000000) :
    cuotaIntegra base = 0 := by
  rcases Nat.lt_or_ge base (euros 3000000) with hlt | hge
  · simp only [cuotaIntegra, tarifa, aplicarTarifa]
    rw [aplicarTarifa_detiene ⟨0, 0, 0⟩ ⟨euros 3000000, 0, 170⟩
      [⟨eurosC 5347998 03, eurosC 39915 97, 210⟩, ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩]
      base (Nat.zero_le base) hlt]
    unfold aplicarPuntosBasicos
    simp
  · rw [Nat.le_antisymm hbase hge]
    decide

/-- [ITSGF 3.Once] En el segundo tramo la cuota es el 1,7 % del exceso sobre 3.000.000 €. -/
theorem cuotaIntegra_enElSegundoTramo (base : Centimos) (h1 : euros 3000000 ≤ base)
    (h2 : base < eurosC 5347998 03) :
    cuotaIntegra base = aplicarPuntosBasicos (base - euros 3000000) 170 := by
  simp only [cuotaIntegra, tarifa, aplicarTarifa]
  rw [aplicarTarifa_avanza ⟨0, 0, 0⟩ ⟨euros 3000000, 0, 170⟩
    [⟨eurosC 5347998 03, eurosC 39915 97, 210⟩, ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩] base h1]
  rw [aplicarTarifa_detiene ⟨euros 3000000, 0, 170⟩ ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩
    [⟨eurosC 10695996 06, eurosC 152223 93, 350⟩] base h1 h2]
  simp

/-- [ITSGF 3.Once] En el tercer tramo la cuota es 39.915,97 € más el 2,1 % del exceso sobre 5.347.998,03 €. -/
theorem cuotaIntegra_enElTercerTramo (base : Centimos) (h1 : eurosC 5347998 03 ≤ base)
    (h2 : base < eurosC 10695996 06) :
    cuotaIntegra base = eurosC 39915 97 + aplicarPuntosBasicos (base - eurosC 5347998 03) 210 := by
  have ht0 : (euros 3000000 : Centimos) ≤ eurosC 5347998 03 := by decide
  simp only [cuotaIntegra, tarifa, aplicarTarifa]
  rw [aplicarTarifa_avanza ⟨0, 0, 0⟩ ⟨euros 3000000, 0, 170⟩
    [⟨eurosC 5347998 03, eurosC 39915 97, 210⟩, ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩] base
    (Nat.le_trans ht0 h1)]
  rw [aplicarTarifa_avanza ⟨euros 3000000, 0, 170⟩ ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩
    [⟨eurosC 10695996 06, eurosC 152223 93, 350⟩] base h1]
  rw [aplicarTarifa_detiene ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩
    ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩ [] base h1 h2]

/-- [ITSGF 3.Once] En el cuarto tramo la cuota es 152.223,93 € más el 3,5 % del exceso sobre
10.695.996,06 €. -/
theorem cuotaIntegra_enElUltimoTramo (base : Centimos) (h1 : eurosC 10695996 06 ≤ base) :
    cuotaIntegra base = eurosC 152223 93 + aplicarPuntosBasicos (base - eurosC 10695996 06) 350 := by
  have ht0 : (euros 3000000 : Centimos) ≤ eurosC 10695996 06 := by decide
  have ht1 : (eurosC 5347998 03 : Centimos) ≤ eurosC 10695996 06 := by decide
  simp only [cuotaIntegra, tarifa, aplicarTarifa]
  rw [aplicarTarifa_avanza ⟨0, 0, 0⟩ ⟨euros 3000000, 0, 170⟩
    [⟨eurosC 5347998 03, eurosC 39915 97, 210⟩, ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩] base
    (Nat.le_trans ht0 h1)]
  rw [aplicarTarifa_avanza ⟨euros 3000000, 0, 170⟩ ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩
    [⟨eurosC 10695996 06, eurosC 152223 93, 350⟩] base (Nat.le_trans ht1 h1)]
  rw [aplicarTarifa_avanza ⟨eurosC 5347998 03, eurosC 39915 97, 210⟩
    ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩ [] base h1]
  rw [aplicarTarifa_ultimo ⟨eurosC 10695996 06, eurosC 152223 93, 350⟩ base h1]

/-- [ITSGF 3.Once] El último tramo de la tarifa es el del 3,5 %: el tipo marginal máximo del impuesto. -/
theorem tipoMarginalMaximoDeLaTarifa : tiposDeLaTarifa = [0, 170, 210, 350] := by decide

example : cuotaIntegra 0 = 0 := by decide
example : cuotaIntegra (euros 1000000) = 0 := by decide
example : cuotaIntegra (euros 3000000) = 0 := by decide
example : cuotaIntegra (euros 4000000) = euros 17000 := by decide
example : cuotaIntegra (euros 12000000) = eurosC 197864 06 := by decide
example : cuotaIntegra (euros 20000000) = eurosC 477864 06 := by decide

/-- [ITSGF 3.Once] Cuota íntegra sobre la base imponible, aplicando antes el mínimo exento del art. 3.Nueve.
-/
def cuotaIntegraDeLaBaseImponible (baseImponibleDelSujeto : Centimos) : Centimos :=
  cuotaIntegra (baseLiquidable baseImponibleDelSujeto)

/-- [ITSGF 3.Nueve, 3.Once] Con el mínimo exento de 700.000 € y el primer tramo al 0 %, una base imponible de
3.700.000 € no devenga cuota. -/
theorem cuotaNulaHastaTresMillonesSetecientosMil :
    cuotaIntegraDeLaBaseImponible (euros 3700000) = 0 := by decide

/-- [ITSGF 3.Nueve, 3.Once] Con una base imponible de 4.000.000 € la cuota es el 1,7 % de 300.000 €. -/
theorem cuotaDeCuatroMillones : cuotaIntegraDeLaBaseImponible (euros 4000000) = euros 5100 := by decide

/-! ## Doce. Límite de la cuota íntegra -/

/-- [ITSGF 3.Doce.1] Límite: la cuota íntegra de este impuesto, conjuntamente con las del Impuesto sobre la
Renta de las Personas Físicas y del Impuesto sobre el Patrimonio, no puede exceder del 60 por 100 de la
suma de las bases imponibles del primero. -/
def limiteDeLaCuotaIntegra (sumaDeBasesImponiblesIRPF : Centimos) : Centimos :=
  aplicarPorcentaje sumaDeBasesImponiblesIRPF 60

/-- [ITSGF 3.Doce.1] Suma de las cuotas de los tres impuestos que no puede exceder del límite. -/
def sumaDeLasTresCuotas (cuotaIRPF cuotaIP cuotaITSGF : Centimos) : Centimos :=
  cuotaIRPF + cuotaIP + cuotaITSGF

/-- [ITSGF 3.Doce.1] Exceso de la suma de las cuotas sobre el límite del 60 %. -/
def exceso (cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF : Centimos) : Centimos :=
  restarTruncado (sumaDeLasTresCuotas cuotaIRPF cuotaIP cuotaITSGF)
    (limiteDeLaCuotaIntegra sumaDeBasesImponiblesIRPF)

/-- [ITSGF 3.Doce.1] La reducción de la cuota de este impuesto no puede exceder del 80 por 100. -/
def reduccionMaxima (cuotaITSGF : Centimos) : Centimos := aplicarPorcentaje cuotaITSGF 80

/-- [ITSGF 3.Doce.1] Reducción que procede: se reduce la cuota de este impuesto hasta alcanzar el límite,
sin que la reducción exceda del 80 % de esa cuota. -/
def reduccionDelLimite (cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF : Centimos) : Centimos :=
  minCentimos (exceso cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF) (reduccionMaxima cuotaITSGF)

/-- [ITSGF 3.Doce.1] Cuota íntegra de este impuesto una vez aplicado el límite del 60 %. -/
def cuotaTrasElLimite (cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF : Centimos) : Centimos :=
  restarTruncado cuotaITSGF (reduccionDelLimite cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF)

example : limiteDeLaCuotaIntegra (euros 100000) = euros 60000 := by decide
example : reduccionDelLimite (euros 30000) (euros 10000) (euros 15000) (euros 100000) = 0 := by decide
example : reduccionDelLimite (euros 30000) (euros 10000) (euros 40000) (euros 100000) = euros 20000 := by
  decide
example : reduccionDelLimite (euros 50000) (euros 20000) (euros 40000) (euros 100000) = euros 32000 := by
  decide
example : cuotaTrasElLimite (euros 50000) (euros 20000) (euros 40000) (euros 100000) = euros 8000 := by
  decide

/-- [ITSGF 3.Doce.1] La reducción del límite nunca excede del 80 % de la cuota íntegra del impuesto: queda
siempre un suelo del 20 %. -/
theorem reduccionDelLimite_noExcedeElOchenta (cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF :
    Centimos) :
    reduccionDelLimite cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF ≤
      reduccionMaxima cuotaITSGF :=
  minCentimos_le_der _ _

/-- [ITSGF 3.Doce.1] La reducción del límite nunca excede del exceso que la motiva. -/
theorem reduccionDelLimite_noExcedeElExceso (cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF :
    Centimos) :
    reduccionDelLimite cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF ≤
      exceso cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF :=
  minCentimos_le_izq _ _

/-- [ITSGF 3.Doce.1] Si la suma de las tres cuotas no supera el 60 % de las bases imponibles del IRPF, no hay
reducción. -/
theorem sinReduccionSiNoSeSuperaElLimite (cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF :
    Centimos)
    (h : sumaDeLasTresCuotas cuotaIRPF cuotaIP cuotaITSGF ≤
      limiteDeLaCuotaIntegra sumaDeBasesImponiblesIRPF) :
    reduccionDelLimite cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF = 0 := by
  unfold reduccionDelLimite exceso restarTruncado
  rw [Nat.sub_eq_zero_of_le h]
  exact minCentimos_cero_izquierda _

/-- [ITSGF 3.Doce.1] Si el exceso sobre el límite alcanza el 80 % de la cuota, la reducción se topa en el
suelo del 20 % de la cuota íntegra. -/
theorem sueloDelVeinte (cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF : Centimos)
    (h : reduccionMaxima cuotaITSGF ≤
      exceso cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF) :
    aplicarPorcentaje cuotaITSGF 20 ≤
      cuotaTrasElLimite cuotaIRPF cuotaIP cuotaITSGF sumaDeBasesImponiblesIRPF := by
  unfold cuotaTrasElLimite reduccionDelLimite
  unfold reduccionMaxima at h ⊢
  rw [minCentimos_eq_right h]
  unfold restarTruncado
  exact Nat.le_sub_of_add_le (porcentajeVeinte_add_porcentajeOchenta cuotaITSGF)

/-- [ITSGF 3.Doce.2] En la tributación conjunta el límite se calcula acumulando las cuotas íntegras
devengadas por todos los miembros de la unidad familiar en el Impuesto sobre el Patrimonio y en este. -/
def sumaDeLasTresCuotasConjunta (cuotaIRPF : Centimos) (cuotasIP cuotasITSGF : List Centimos) : Centimos :=
  cuotaIRPF + sumaCentimos cuotasIP + sumaCentimos cuotasITSGF

/-- [ITSGF 3.Doce.2] Con un solo miembro en la unidad familiar, la suma conjunta coincide con la del
apartado 1. -/
theorem conjunta_unSoloMiembro (cuotaIRPF cuotaIP cuotaITSGF : Centimos) :
    sumaDeLasTresCuotasConjunta cuotaIRPF [cuotaIP] [cuotaITSGF] =
      sumaDeLasTresCuotas cuotaIRPF cuotaIP cuotaITSGF := by
  unfold sumaDeLasTresCuotasConjunta sumaDeLasTresCuotas sumaCentimos
  simp

example : sumaDeLasTresCuotasConjunta (euros 30000) [euros 10000] [euros 40000] = euros 80000 := by
  decide

/-! ## Trece. Impuestos satisfechos en el extranjero -/

/-- [ITSGF 3.Trece] En el caso de obligación personal de contribuir, y sin perjuicio de los tratados, la
deducción por impuestos satisfechos en el extranjero se aplica en los términos del art. 32 de la
Ley 19/1991: la cantidad menor entre lo satisfecho y el tipo medio efectivo aplicado a la parte de base
liquidable gravada en el extranjero. -/
def deduccionPorImpuestosExtranjeros (importeSatisfechoEnElExtranjero baseGravadaEnElExtranjero : Centimos)
    (tipoMedioEfectivoPB : PuntosBasicos) : Centimos :=
  minCentimos importeSatisfechoEnElExtranjero
    (aplicarPuntosBasicos baseGravadaEnElExtranjero tipoMedioEfectivoPB)

/-- [ITSGF 3.Trece] Tipo medio efectivo de gravamen de la Ley 19/1991, en puntos básicos: cien veces el
cociente entre la cuota íntegra y la base liquidable. -/
def tipoMedioEfectivo (cuotaIntegraDelSujeto baseLiquidableDelSujeto : Centimos) : PuntosBasicos :=
  if baseLiquidableDelSujeto = 0 then 0 else cuotaIntegraDelSujeto * 10000 / baseLiquidableDelSujeto

example : deduccionPorImpuestosExtranjeros (euros 4000) (euros 20000) 1000 = euros 2000 := by decide
example : deduccionPorImpuestosExtranjeros (euros 4000) (euros 20000) 500 = euros 1000 := by decide
example : tipoMedioEfectivo (euros 30000) (euros 100000) = 3000 := by decide
example : tipoMedioEfectivo 0 0 = 0 := by decide

/-- [ITSGF 3.Trece] La deducción por impuestos extranjeros no excede de lo efectivamente satisfecho. -/
theorem deduccionExtranjera_noExcedeLoPagado (importe base : Centimos) (tipo : PuntosBasicos) :
    deduccionPorImpuestosExtranjeros importe base tipo ≤ importe :=
  minCentimos_le_izq _ _

/-- [ITSGF 3.Trece] Ni del resultado de aplicar el tipo medio efectivo a la base gravada en el extranjero. -/
theorem deduccionExtranjera_noExcedeLaCuotaExtranjera (importe base : Centimos) (tipo : PuntosBasicos) :
    deduccionPorImpuestosExtranjeros importe base tipo ≤ aplicarPuntosBasicos base tipo :=
  minCentimos_le_der _ _

/-- [ITSGF 3.Trece] Con una base liquidable nula no hay tipo medio efectivo. -/
theorem tipoMedioEfectivo_sinBase (cuotaIntegraDelSujeto : Centimos) :
    tipoMedioEfectivo cuotaIntegraDelSujeto 0 = 0 := by
  unfold tipoMedioEfectivo
  rfl

/-! ## Catorce. Bonificación de la cuota en Ceuta y Melilla -/

/-- [ITSGF 3.Catorce] Parte de la cuota que corresponde proporcionalmente a unos bienes. -/
def parteProporcionalDeLaCuota (cuota valorDeLosBienes valorComputableTotal : Centimos) : Centimos :=
  if valorComputableTotal = 0 then 0 else cuota * valorDeLosBienes / valorComputableTotal

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] Alcance de la bonificación: la parte de la cuota
que corresponde a los bienes situados o que deban ejercitarse o cumplirse en Ceuta y Melilla se
bonifica cuando el sujeto resida en dichas ciudades y, si no reside, solo por los valores
representativos del capital social de entidades jurídicas domiciliadas y con objeto social en ellas
y por los establecimientos permanentes situados en las mismas. -/
def alcanzaLaBonificacion (residenteEnCeutaYMelilla valoresDeSociedadCeuti
    establecimientoPermanenteCeuti : Bool) : Bool :=
  residenteEnCeutaYMelilla || valoresDeSociedadCeuti || establecimientoPermanenteCeuti

/-- [ITSGF 3.Catorce] Si entre los bienes o derechos computados figura alguno situado o que deba
ejercitarse o cumplirse en Ceuta y Melilla, la parte de la cuota que proporcionalmente le
corresponde se bonifica en el 75 % (art. 33 de la Ley 19/1991), siempre que el sujeto alcance la
bonificación conforme a su párrafo segundo. -/
def bonificacionCeutaYMelilla (alcanza : Bool) (cuota valorEnCeutaYMelilla
    valorComputableTotal : Centimos) : Centimos :=
  if alcanza then
    aplicarPorcentaje (parteProporcionalDeLaCuota cuota valorEnCeutaYMelilla valorComputableTotal) 75
  else 0

example : parteProporcionalDeLaCuota (euros 8000) (euros 200000) (euros 1000000) = euros 1600 := by decide
example : parteProporcionalDeLaCuota (euros 8000) 0 (euros 1000000) = 0 := by decide
example : parteProporcionalDeLaCuota (euros 8000) (euros 100) 0 = 0 := by decide
example : bonificacionCeutaYMelilla (alcanzaLaBonificacion true false false) (euros 8000)
    (euros 200000) (euros 1000000) = euros 1200 := by decide

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] Un no residente en Ceuta y Melilla con un inmueble
en la ciudad, sin valores de sociedad ceutí y sin establecimiento permanente en ella, no alcanza la
bonificación: los 1.600 € de cuota que corresponden al inmueble se ingresan íntegros en vez de
bonificarse 1.200 €. -/
example : bonificacionCeutaYMelilla (alcanzaLaBonificacion false false false) (euros 8000)
    (euros 200000) (euros 1000000) = 0 := by decide

/-- [ITSGF 3.Catorce] Si todo el patrimonio computado está en Ceuta y Melilla, el 75 % de la cuota queda
bonificado. -/
theorem bonificacionTotal_cuandoTodoEstaEnCeutaYMelilla (cuota total : Centimos) (h : total ≠ 0) :
    bonificacionCeutaYMelilla true cuota total total = aplicarPorcentaje cuota 75 := by
  unfold bonificacionCeutaYMelilla parteProporcionalDeLaCuota
  rw [ite_eq_left (by decide)]
  rw [ite_eq_right (by simp [h])]
  rw [Nat.mul_div_cancel cuota (Nat.pos_of_ne_zero h)]

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] El residente en Ceuta y Melilla alcanza siempre
la bonificación, sean cuales sean sus valores y establecimientos. -/
theorem elResidenteSiempreAlcanzaLaBonificacion (valoresDeSociedadCeuti
    establecimientoPermanenteCeuti : Bool) :
    alcanzaLaBonificacion true valoresDeSociedadCeuti establecimientoPermanenteCeuti = true := by
  unfold alcanzaLaBonificacion
  rfl

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] El no residente con un inmueble en Ceuta y
Melilla no bonifica nada; sí bonifica si es titular de valores de sociedad domiciliada en la ciudad,
y la cuota le queda como al residente. -/
theorem noResidenteConInmuebleEnCeutaNoBonifica (cuota valorDelInmueble
    valorComputableTotal : Centimos) :
    bonificacionCeutaYMelilla (alcanzaLaBonificacion false false false) cuota valorDelInmueble
        valorComputableTotal =
      0 ∧
      bonificacionCeutaYMelilla (alcanzaLaBonificacion false true false) cuota valorDelInmueble
          valorComputableTotal =
        bonificacionCeutaYMelilla true cuota valorDelInmueble valorComputableTotal := by
  refine ⟨?_, ?_⟩
  · unfold bonificacionCeutaYMelilla alcanzaLaBonificacion
    rfl
  · unfold bonificacionCeutaYMelilla alcanzaLaBonificacion
    rfl

/-! ## Quince. Cuota a ingresar del Impuesto sobre el Patrimonio -/

/-- [ITSGF 3.Quince] La cuota del Impuesto sobre el Patrimonio efectivamente satisfecha es la cuota íntegra
menos las bonificaciones y reducciones que la hayan dejado en cero. -/
def cuotaPatrimonioSatisfecha (cuotaIntegraDelPatrimonio bonificacionesYReducciones : Centimos) : Centimos :=
  restarTruncado cuotaIntegraDelPatrimonio bonificacionesYReducciones

/-- [ITSGF 3.Quince] De la cuota resultante de la aplicación de los apartados anteriores el sujeto pasivo
puede deducir la cuota del Impuesto sobre el Patrimonio del ejercicio efectivamente satisfecha. -/
def cuotaAIngresar (cuotaTrasElLimite deduccionPorImpuestosExtranjeros bonificacionCeutaYMelilla
    cuotaDelPatrimonioSatisfecha : Centimos) : Centimos :=
  restarTruncado
    (restarTruncado (restarTruncado cuotaTrasElLimite deduccionPorImpuestosExtranjeros)
      bonificacionCeutaYMelilla)
    cuotaDelPatrimonioSatisfecha

example : cuotaPatrimonioSatisfecha (euros 20000) (euros 20000) = 0 := by decide
example : cuotaPatrimonioSatisfecha (euros 20000) (euros 5000) = euros 15000 := by decide
example : cuotaAIngresar (euros 8000) 0 0 (euros 3000) = euros 5000 := by decide
example : cuotaAIngresar (euros 8000) (euros 1000) (euros 1200) (euros 3000) = euros 2800 := by decide
example : cuotaAIngresar (euros 8000) 0 0 (euros 20000) = 0 := by decide

/-- [ITSGF 3.Quince] En una comunidad que bonifique todo el Impuesto sobre el Patrimonio no hay nada que
deducir: el ITSGF se paga íntegro. -/
theorem sinDeduccionSiElPatrimonioSeBonificaPorCompleto (cuotaIntegraDelPatrimonio : Centimos) :
    cuotaPatrimonioSatisfecha cuotaIntegraDelPatrimonio cuotaIntegraDelPatrimonio = 0 := by
  unfold cuotaPatrimonioSatisfecha restarTruncado
  exact Nat.sub_self _

/-- [ITSGF 3.Quince] La cuota a ingresar no excede la cuota resultante de los apartados anteriores. -/
theorem cuotaAIngresar_le_cuotaTrasElLimite (cuotaTrasElLimite deduccion bonificacion cuotaDelPatrimonio :
    Centimos) :
    cuotaAIngresar cuotaTrasElLimite deduccion bonificacion cuotaDelPatrimonio ≤ cuotaTrasElLimite := by
  unfold cuotaAIngresar restarTruncado
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _))

/-- [ITSGF 3.Quince] Si la cuota del Impuesto sobre el Patrimonio satisfecha iguala la cuota resultante de
los apartados anteriores, la cuota a ingresar es cero. -/
theorem cuotaAIngresar_nulaSiElPatrimonioLaAbsorbe (cuota : Centimos) :
    cuotaAIngresar cuota 0 0 cuota = 0 := by
  unfold cuotaAIngresar restarTruncado
  simp

/-! ## Liquidación completa: de la base imponible a la cuota a ingresar -/

/-- Datos de la liquidación de un sujeto pasivo por obligación personal, con los importes de los demás
impuestos y de los bienes ya determinados. -/
structure DatosDeLaLiquidacion where
  /-- Base imponible del sujeto (art. 3.Ocho). -/
  baseImponibleDelSujeto : Centimos := 0
  /-- Cuota íntegra del IRPF del sujeto (art. 3.Doce.1). -/
  cuotaIRPF : Centimos := 0
  /-- Cuota del Impuesto sobre el Patrimonio del sujeto (art. 3.Doce.1). -/
  cuotaIP : Centimos := 0
  /-- Suma de las bases imponibles del IRPF (art. 3.Doce.1). -/
  sumaDeBasesImponiblesDelIRPF : Centimos := 0
  /-- Importe satisfecho en el extranjero (art. 3.Trece). -/
  importeSatisfechoEnElExtranjero : Centimos := 0
  /-- Base liquidable gravada en el extranjero (art. 3.Trece). -/
  baseGravadaEnElExtranjero : Centimos := 0
  /-- Valor de los bienes situados en Ceuta y Melilla (art. 3.Catorce). -/
  valorEnCeutaYMelilla : Centimos := 0
  /-- Valor de los bienes computados para la base imponible (art. 3.Catorce). -/
  valorComputableTotal : Centimos := 0
  /-- Cuota del Impuesto sobre el Patrimonio efectivamente satisfecha (art. 3.Quince). -/
  cuotaDelPatrimonioSatisfecha : Centimos := 0
  /-- [ITSGF 3.Catorce] El sujeto reside en Ceuta o Melilla (art. 33.Uno, párrafo segundo, de la Ley
  19/1991). -/
  residenteEnCeutaYMelilla : Bool := false
  /-- [ITSGF 3.Catorce] El sujeto es titular de valores representativos del capital social de
  entidades jurídicas domiciliadas y con objeto social en Ceuta o Melilla (art. 33.Uno, párrafo
  segundo). -/
  valoresDeSociedadCeuti : Bool := false
  /-- [ITSGF 3.Catorce] El sujeto es titular de establecimientos permanentes situados en Ceuta o
  Melilla (art. 33.Uno, párrafo segundo). -/
  establecimientoPermanenteCeuti : Bool := false
  deriving DecidableEq, Repr

/-- [ITSGF 3.Once] Cuota íntegra del sujeto: la tarifa aplicada a su base liquidable. -/
def cuotaIntegraDe (d : DatosDeLaLiquidacion) : Centimos :=
  cuotaIntegraDeLaBaseImponible d.baseImponibleDelSujeto

/-- [ITSGF 3.Doce.1] Cuota íntegra del sujeto tras el límite del 60 %. -/
def cuotaTrasElLimiteDe (d : DatosDeLaLiquidacion) : Centimos :=
  cuotaTrasElLimite d.cuotaIRPF d.cuotaIP (cuotaIntegraDe d) d.sumaDeBasesImponiblesDelIRPF

/-- [ITSGF 3.Trece] Deducción por impuestos satisfechos en el extranjero que corresponde al sujeto, con el
tipo medio efectivo de su propia liquidación. -/
def deduccionExtranjeraDe (d : DatosDeLaLiquidacion) : Centimos :=
  deduccionPorImpuestosExtranjeros d.importeSatisfechoEnElExtranjero d.baseGravadaEnElExtranjero
    (tipoMedioEfectivo (cuotaIntegraDe d) (baseLiquidable d.baseImponibleDelSujeto))

/-- [ITSGF 3.Trece] Cuota tras la deducción por impuestos satisfechos en el extranjero. -/
def trasLaDeduccionExtranjera (d : DatosDeLaLiquidacion) : Centimos :=
  restarTruncado (cuotaTrasElLimiteDe d) (deduccionExtranjeraDe d)

/-- [ITSGF 3.Catorce] Cuota sobre la que se calcula la parte proporcional de Ceuta y Melilla, según
`Criterios.bonificacionSobreLaCuotaAjustada`. -/
def cuotaParaLaBonificacion (c : Criterios) (d : DatosDeLaLiquidacion) : Centimos :=
  if c.bonificacionSobreLaCuotaAjustada then trasLaDeduccionExtranjera d else cuotaIntegraDe d

/-- [ITSGF 3.Catorce] Bonificación de la cuota en Ceuta y Melilla de la liquidación, con el alcance
del párrafo segundo del art. 33.Uno de la Ley 19/1991: el no residente en las ciudades solo bonifica
por los valores de sociedad domiciliada allí y por el establecimiento permanente en ellas. -/
def bonificacionDe (c : Criterios) (d : DatosDeLaLiquidacion) : Centimos :=
  bonificacionCeutaYMelilla
    (alcanzaLaBonificacion d.residenteEnCeutaYMelilla d.valoresDeSociedadCeuti
      d.establecimientoPermanenteCeuti)
    (cuotaParaLaBonificacion c d) d.valorEnCeutaYMelilla d.valorComputableTotal

/-- [ITSGF 3.Quince] Cuota a ingresar del sujeto: de la cuota resultante de los apartados anteriores se
deducen la bonificación de Ceuta y Melilla y la cuota del Impuesto sobre el Patrimonio satisfecha. -/
def cuotaAIngresarDe (c : Criterios) (d : DatosDeLaLiquidacion) : Centimos :=
  cuotaAIngresar (cuotaTrasElLimiteDe d) (deduccionExtranjeraDe d) (bonificacionDe c d)
    d.cuotaDelPatrimonioSatisfecha

/-- [ITSGF 3.Diecinueve] ¿La cuota de la liquidación resulta a ingresar? -/
def resultaAIngresar (c : Criterios) (d : DatosDeLaLiquidacion) : Bool :=
  decide (0 < cuotaAIngresarDe c d)

example : cuotaIntegraDe { baseImponibleDelSujeto := euros 4000000 } = euros 5100 := by decide
example : cuotaIntegraDe { baseImponibleDelSujeto := euros 9000000 } = eurosC 101908 01 := by decide
example : cuotaTrasElLimiteDe
    { baseImponibleDelSujeto := euros 9000000, cuotaIRPF := euros 20000,
      sumaDeBasesImponiblesDelIRPF := euros 100000 } = euros 40000 := by decide

/-- Liquidación del ejemplo de Ceuta y Melilla: base imponible de 9.000.000 € (cuota íntegra de
101.908,01 €) reducida a 40.000 € por el límite del 60 %, con la mitad de los bienes computables en
Ceuta y Melilla y el sujeto residente en la ciudad. -/
def liquidacionConBienesEnCeutaYMelilla : DatosDeLaLiquidacion where
  baseImponibleDelSujeto := euros 9000000
  cuotaIRPF := euros 20000
  sumaDeBasesImponiblesDelIRPF := euros 100000
  valorEnCeutaYMelilla := euros 400000
  valorComputableTotal := euros 800000
  residenteEnCeutaYMelilla := true

example : bonificacionDe {} liquidacionConBienesEnCeutaYMelilla = euros 15000 := by decide
example : bonificacionDe ⟨false⟩ liquidacionConBienesEnCeutaYMelilla = eurosC 38215 50 := by decide
example : cuotaAIngresarDe {} liquidacionConBienesEnCeutaYMelilla = euros 25000 := by decide
example : cuotaAIngresarDe ⟨false⟩ liquidacionConBienesEnCeutaYMelilla = eurosC 1784 50 := by decide

/-- El mismo patrimonio con el sujeto no residente en Ceuta y Melilla, sin valores de sociedad ceutí
ni establecimiento permanente en la ciudad: la bonificación desaparece y la cuota a ingresar sube de
25.000 € a 40.000 €. -/
def liquidacionSinResidenciaEnCeutaYMelilla : DatosDeLaLiquidacion :=
  { liquidacionConBienesEnCeutaYMelilla with residenteEnCeutaYMelilla := false }

example : bonificacionDe {} liquidacionSinResidenciaEnCeutaYMelilla = 0 := by decide
example : cuotaAIngresarDe {} liquidacionSinResidenciaEnCeutaYMelilla = euros 40000 := by decide

/-- El no residente vuelve a bonificar cuando es titular de valores de sociedad domiciliada en la
ciudad: la liquidación le queda como al residente. -/
example : bonificacionDe {}
    { liquidacionSinResidenciaEnCeutaYMelilla with valoresDeSociedadCeuti := true } =
    euros 15000 := by decide

example : cuotaAIngresarDe {}
    { baseImponibleDelSujeto := euros 12000000, cuotaIRPF := euros 50000, cuotaIP := euros 20000,
      sumaDeBasesImponiblesDelIRPF := euros 1000000,
      importeSatisfechoEnElExtranjero := euros 20000, baseGravadaEnElExtranjero := euros 100000,
      cuotaDelPatrimonioSatisfecha := euros 20000 } = eurosC 151834 06 := by decide
example : resultaAIngresar {} { baseImponibleDelSujeto := euros 3700000 } = false := by decide
example : resultaAIngresar {} { baseImponibleDelSujeto := euros 4000000 } = true := by decide

/-- [ITSGF 3.Catorce] Sin bienes en Ceuta y Melilla no hay bonificación que aplicar, alcance el
sujeto la bonificación o no la alcance. -/
theorem bonificacionNulaSinBienesEnCeutaYMelilla (alcanza : Bool) (cuota total : Centimos) :
    bonificacionCeutaYMelilla alcanza cuota 0 total = 0 := by
  unfold bonificacionCeutaYMelilla parteProporcionalDeLaCuota aplicarPorcentaje
  split <;> simp

/-- [ITSGF 3.Catorce] Sin bienes en Ceuta y Melilla el criterio de la cuota sobre la que se calcula la parte
proporcional no cambia la cuota a ingresar. -/
theorem elCriterioDeCeutaYMelillaNoCambiaLaCuotaSinBienesAlli (c : Criterios)
    (d : DatosDeLaLiquidacion) (h : d.valorEnCeutaYMelilla = 0) :
    cuotaAIngresarDe c d = cuotaAIngresarDe ⟨false⟩ d := by
  unfold cuotaAIngresarDe bonificacionDe
  rw [h, bonificacionNulaSinBienesEnCeutaYMelilla, bonificacionNulaSinBienesEnCeutaYMelilla]

/-- [ITSGF 3.Catorce] [LIP 33.Uno, párrafo segundo] En la liquidación del no residente en Ceuta y
Melilla sin valores de sociedad ceutí ni establecimiento permanente no hay bonificación, aunque
tenga bienes en la ciudad. -/
theorem liquidacionSinAlcance_noBonifica (c : Criterios) (d : DatosDeLaLiquidacion)
    (hresidencia : d.residenteEnCeutaYMelilla = false)
    (hvalores : d.valoresDeSociedadCeuti = false)
    (hestablecimiento : d.establecimientoPermanenteCeuti = false) :
    bonificacionDe c d = 0 := by
  unfold bonificacionDe alcanzaLaBonificacion
  rw [hresidencia, hvalores, hestablecimiento]
  rfl

/-- [ITSGF 3.Quince] La cuota a ingresar de la liquidación no excede la cuota íntegra del impuesto. -/
theorem cuotaAIngresarDe_noExcedeLaCuotaIntegra (c : Criterios) (d : DatosDeLaLiquidacion) :
    cuotaAIngresarDe c d ≤ cuotaIntegraDe d := by
  unfold cuotaAIngresarDe
  refine Nat.le_trans (cuotaAIngresar_le_cuotaTrasElLimite _ _ _ _) ?_
  unfold cuotaTrasElLimiteDe cuotaTrasElLimite restarTruncado
  exact Nat.sub_le _ _

/-! ## Dieciséis. Responsabilidad patrimonial -/

/-- [ITSGF 3.Dieciséis] Bienes que responden frente a la Hacienda Pública por la deuda del impuesto. -/
inductive BienesResponsables where
  | privativos
  | gananciales
  deriving DecidableEq, Repr

/-- [ITSGF 3.Dieciséis] Las deudas tributarias por este impuesto tienen la consideración de las del
art. 1.365 del Código Civil: los bienes gananciales responden directamente frente a la Hacienda Pública. -/
def bienesQueResponden (conyugesEnSociedadDeGananciales : Bool) : List BienesResponsables :=
  if conyugesEnSociedadDeGananciales then [.privativos, .gananciales] else [.privativos]

example : bienesQueResponden true = [.privativos, .gananciales] := by decide
example : bienesQueResponden false = [.privativos] := by decide

theorem losGanancialesRespondenPorLaDeudaDelImpuesto :
    .gananciales ∈ bienesQueResponden true := by decide

theorem sinSociedadDeGanancialesNoRespondenLosGananciales :
    .gananciales ∉ bienesQueResponden false := by decide

/-- [ITSGF 3.Dieciséis] Los bienes privativos responden en todo caso. -/
theorem losPrivativosRespondenSiempre (g : Bool) : .privativos ∈ bienesQueResponden g := by
  cases g <;> decide

/-! ## Diecisiete. Normas generales de gestión -/

/-- [ITSGF 3.Diecisiete] Administración titular de las competencias sobre el impuesto. -/
inductive Administracion where
  | estado
  | comunidadAutonoma
  deriving DecidableEq, Repr

/-- [ITSGF 3.Diecisiete] Competencias cuya titularidad el precepto atribuye al Estado. -/
inductive Competencia where
  | gestion
  | liquidacion
  | recaudacion
  | inspeccion
  | revision
  deriving DecidableEq, Repr

/-- [ITSGF 3.Diecisiete] La titularidad de las competencias de gestión, liquidación, recaudación, inspección
y revisión corresponde al Estado; la cesión del art. 3.Dos.2 la desplazaría a la comunidad autónoma. -/
def administracionCompetente (r : RegimenTerritorial) (_ : Competencia) : Administracion :=
  if r.cedibleACCAA then .comunidadAutonoma else .estado

example : administracionCompetente regimenITSGF .gestion = .estado := by decide
example : administracionCompetente regimenITSGF .inspeccion = .estado := by decide
example : administracionCompetente ⟨true, true, true, true⟩ .recaudacion = .comunidadAutonoma := by decide

/-- [ITSGF 3.Diecisiete] En el impuesto, que no es cedible, todas las competencias son estatales. -/
theorem todasLasCompetenciasSonEstatales (c : Competencia) :
    administracionCompetente regimenITSGF c = .estado := by
  unfold administracionCompetente
  rfl

/-! ## Dieciocho. Autoliquidación -/

/-- [ITSGF 3.Dieciocho.1] Obligaciones del sujeto pasivo: presentar declaración, practicar autoliquidación y,
en su caso, ingresar la deuda tributaria. -/
structure ObligacionesDelSujeto where
  declarar : Bool := true
  autoliquidar : Bool := true
  ingresarSiHayCuota : Bool := true
  deriving DecidableEq, Repr

/-- [ITSGF 3.Dieciocho.1] Las obligaciones del precepto. -/
def obligacionesITSGF : ObligacionesDelSujeto := {}

example : obligacionesITSGF.declarar = true := by decide
example : obligacionesITSGF.ingresarSiHayCuota = true := by decide

/-- [ITSGF 3.Dieciocho.2] El pago puede realizarse mediante entrega de bienes integrantes del patrimonio
histórico español inscritos en el Inventario General de Bienes Muebles o en el Registro General de Bienes de
Interés Cultural (art. 73 de la Ley 16/1985). -/
def admiteDacionEnPago (inscritoEnInventarioORegistro : Bool) : Bool := inscritoEnInventarioORegistro

example : admiteDacionEnPago true = true := by decide
example : admiteDacionEnPago false = false := by decide

/-- [ITSGF 3.Dieciocho.2] Un bien no inscrito no puede entregarse en pago. -/
theorem bienNoInscritoNoAdmiteDacion : admiteDacionEnPago false = false := by decide

/-! ## Diecinueve. Personas obligadas a presentar declaración -/

/-- [ITSGF 3.Diecinueve] Están obligados a presentar declaración los sujetos pasivos cuya cuota tributaria,
una vez aplicadas las deducciones o bonificaciones, resulte a ingresar. -/
def obligadoPorCuotaAIngresar (cuotaResultaAIngresar : Bool) : Bool := cuotaResultaAIngresar

/-- [ITSGF 3.Diecinueve] No están obligados los sujetos pasivos que tributan directamente al Estado por no
estar cedido el rendimiento del Impuesto sobre el Patrimonio, salvo que la cuota de este impuesto resulte a
ingresar. -/
def exentoDeDeclararPorTributarAlEstado (tributaDirectamenteAlEstado cuotaResultaAIngresar : Bool) : Bool :=
  tributaDirectamenteAlEstado && !cuotaResultaAIngresar

/-- [ITSGF 3.Diecinueve] La obligación de declarar: la del primer párrafo, sin la excepción del segundo. -/
def obligadoADeclarar (tributaDirectamenteAlEstado cuotaResultaAIngresar : Bool) : Bool :=
  obligadoPorCuotaAIngresar cuotaResultaAIngresar &&
    !exentoDeDeclararPorTributarAlEstado tributaDirectamenteAlEstado cuotaResultaAIngresar

example : obligadoADeclarar true true = true := by decide
example : obligadoADeclarar true false = false := by decide
example : obligadoADeclarar false true = true := by decide
example : obligadoADeclarar false false = false := by decide

/-- [ITSGF 3.Diecinueve] La excepción del segundo párrafo no añade ni quita obligados: sin cuota a ingresar
nadie declara y con cuota a ingresar declara todo el mundo, tribute o no directamente al Estado. -/
theorem laExcepcionNoAlteraLaObligacionDeDeclarar (tributaDirectamenteAlEstado cuotaResultaAIngresar : Bool) :
    obligadoADeclarar tributaDirectamenteAlEstado cuotaResultaAIngresar = cuotaResultaAIngresar := by
  unfold obligadoADeclarar obligadoPorCuotaAIngresar exentoDeDeclararPorTributarAlEstado
  cases tributaDirectamenteAlEstado <;> cases cuotaResultaAIngresar <;> rfl

/-- [ITSGF 3.Diecinueve] Si la liquidación del art. 3.Quince no deja cuota a ingresar, el sujeto pasivo no
está obligado a declarar, tribute o no directamente al Estado. -/
theorem sinCuotaAIngresarNoHayQueDeclarar (c : Criterios) (d : DatosDeLaLiquidacion)
    (tributaDirectamenteAlEstado : Bool) (h : cuotaAIngresarDe c d = 0) :
    obligadoADeclarar tributaDirectamenteAlEstado (resultaAIngresar c d) = false := by
  unfold resultaAIngresar
  rw [h]
  unfold obligadoADeclarar obligadoPorCuotaAIngresar exentoDeDeclararPorTributarAlEstado
  rfl

/-! ## Veinte. Presentación de la declaración -/

/-- [ITSGF 3.Veinte] Vías de presentación de la declaración. -/
inductive ViaDePresentacion where
  | telematica
  | papel
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veinte] La declaración se efectúa en la forma, plazos y modelos que establezca la persona
titular del Ministerio de Hacienda y Función Pública y se presenta por medios telemáticos (redacción dada
por la disposición final tercera del RDL 8/2023). -/
def viasDePresentacionAdmitidas : List ViaDePresentacion := [.telematica]

example : .telematica ∈ viasDePresentacionAdmitidas := by decide
example : .papel ∉ viasDePresentacionAdmitidas := by decide

/-- [ITSGF 3.Veinte] La presentación en papel no está admitida desde el RDL 8/2023. -/
theorem presentacionEnPapelNoAdmitida : .papel ∉ viasDePresentacionAdmitidas := by decide

/-- [ITSGF 3.Veinte] El sujeto pasivo debe cumplimentar todos los datos que le afecten y acompañar los
documentos y justificantes que se establezcan. -/
def declaracionCompleta (todosLosDatos documentosYJustificantes : Bool) : Bool :=
  todosLosDatos && documentosYJustificantes

example : declaracionCompleta true true = true := by decide
example : declaracionCompleta true false = false := by decide

theorem sinJustificantesLaDeclaracionEsIncompleta (todosLosDatos : Bool) :
    declaracionCompleta todosLosDatos false = false := by
  unfold declaracionCompleta
  cases todosLosDatos <;> rfl

/-! ## Veintiuno. Infracciones y sanciones -/

/-- [ITSGF 3.Veintiuno] Régimen aplicable a las infracciones tributarias de este impuesto. -/
inductive RegimenDeInfracciones where
  | propioDelImpuesto
  | leyGeneralTributaria
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veintiuno] Las infracciones tributarias en este impuesto se califican y sancionan con arreglo a
lo dispuesto en la Ley 58/2003, de 17 de diciembre, General Tributaria. -/
def regimenDeInfracciones : RegimenDeInfracciones := .leyGeneralTributaria

theorem noHayRegimenPropioDeInfracciones : regimenDeInfracciones ≠ .propioDelImpuesto := by decide

/-- [ITSGF 3.Veintiuno] El impuesto no tipifica infracciones propias. -/
theorem infraccionesSeRigenPorLaLeyGeneralTributaria :
    regimenDeInfracciones = .leyGeneralTributaria := rfl

/-! ## Veintidós. Orden jurisdiccional -/

/-- [ITSGF 3.Veintidós] Órdenes jurisdiccionales que el precepto contrapone. -/
inductive OrdenJurisdiccional where
  | contenciosoAdministrativo
  | civil
  | penal
  | social
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veintidós] Estado de la vía económico-administrativa. -/
structure SituacionProcesal where
  agotadaLaViaEconomicoAdministrativa : Bool := false
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veintidós] La jurisdicción contencioso-administrativa, previo agotamiento de la vía
económico-administrativa, es la única competente para dirimir las controversias entre la Administración
tributaria y los sujetos pasivos. -/
def ordenCompetente (s : SituacionProcesal) : Option OrdenJurisdiccional :=
  if s.agotadaLaViaEconomicoAdministrativa then some .contenciosoAdministrativo else none

example : ordenCompetente ⟨true⟩ = some .contenciosoAdministrativo := by decide
example : ordenCompetente ⟨false⟩ = none := by decide

/-- [ITSGF 3.Veintidós] Sin agotar la vía económico-administrativa no hay jurisdicción competente todavía. -/
theorem sinViaEconomicoAdministrativaNoHayJurisdiccion : ordenCompetente ⟨false⟩ = none := by decide

/-- [ITSGF 3.Veintidós] Agotada la vía, el orden competente no es el civil. -/
theorem elOrdenCompetenteNoEsElCivil : ordenCompetente ⟨true⟩ ≠ some .civil := by decide

/-! ## Veintitrés. Evaluación de los resultados -/

/-- [ITSGF 3.Veintitrés] Propuestas que el Gobierno puede formular al término del periodo de vigencia. -/
inductive Propuesta where
  | mantenimiento
  | supresion
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veintitrés] Al término del periodo de vigencia el Gobierno evalúa los resultados del impuesto y
propone, en su caso, su mantenimiento o supresión: el texto no prefigura cuál. -/
def propuestasPosibles : List Propuesta := [.mantenimiento, .supresion]

/-- [ITSGF 3.Veintitrés] ¿Procede la evaluación? Solo al término del periodo de vigencia. -/
def procedeEvaluacion (terminoDelPeriodoDeVigencia : Bool) : Bool := terminoDelPeriodoDeVigencia

example : procedeEvaluacion true = true := by decide
example : procedeEvaluacion false = false := by decide
example : .mantenimiento ∈ propuestasPosibles := by decide
example : .supresion ∈ propuestasPosibles := by decide

/-- [ITSGF 3.Veintitrés] El precepto admite las dos propuestas: mantener o suprimir. -/
theorem ambasPropuestasSonPosibles : propuestasPosibles.length = 2 := by decide

/-- [ITSGF 3.Veintitrés] Antes del término de la vigencia no hay evaluación que hacer. -/
theorem sinTerminoDeVigenciaNoHayEvaluacion : procedeEvaluacion false = false := by decide

/-! ## Veinticuatro. Adaptación del Concierto y del Convenio económicos -/

/-- [ITSGF 3.Veinticuatro] Comisiones en las que se acuerda la adaptación de los regímenes forales. -/
inductive ComisionForal where
  | mixtaDelConciertoEconomico
  | delConvenioEconomico
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veinticuatro] La adaptación del Concierto Económico con el País Vasco y del Convenio Económico
con Navarra se acuerda, respectivamente, en la Comisión Mixta del Concierto y en la Comisión del Convenio. -/
def comisionCompetente (t : Territorio) : Option ComisionForal :=
  match t with
  | .paisVasco => some .mixtaDelConciertoEconomico
  | .navarra => some .delConvenioEconomico
  | _ => none

example : comisionCompetente .paisVasco = some .mixtaDelConciertoEconomico := by decide
example : comisionCompetente .navarra = some .delConvenioEconomico := by decide
example : comisionCompetente .regimenComun = none := by decide

/-- [ITSGF 3.Veinticuatro] La adaptación del régimen navarro no se acuerda en la Comisión Mixta del
Concierto. -/
theorem navarraNoSeAdaptaEnLaComisionDelConcierto :
    comisionCompetente .navarra ≠ some .mixtaDelConciertoEconomico := by decide

/-! ## Veinticinco. Afectación de la recaudación -/

/-- [ITSGF 3.Veinticinco] Fines a los que el precepto destina el rendimiento del impuesto. -/
inductive FinDeLaRecaudacion where
  | apoyoALosMasVulnerables
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veinticinco] El rendimiento del impuesto se ingresa en el Tesoro Público y se destina a
financiar políticas de apoyo a los más vulnerables. -/
structure AfectacionDeLaRecaudacion where
  seIngresaEnElTesoroPublico : Bool := true
  fin : List FinDeLaRecaudacion := [.apoyoALosMasVulnerables]
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veinticinco] La afectación del impuesto. -/
def afectacionITSGF : AfectacionDeLaRecaudacion := {}

example : afectacionITSGF.seIngresaEnElTesoroPublico = true := by decide
example : .apoyoALosMasVulnerables ∈ afectacionITSGF.fin := by decide

theorem laRecaudacionVaAlTesoroPublico : afectacionITSGF.seIngresaEnElTesoroPublico = true := by decide

/-! ## Veintiséis. Habilitaciones a la Ley de Presupuestos Generales del Estado -/

/-- [ITSGF 3.Veintiséis] Elementos del impuesto que la Ley de Presupuestos Generales del Estado puede
modificar conforme al art. 134.7 de la Constitución. -/
inductive ElementoModificable where
  | escalaYTipos
  | deduccionesEnLaCuota
  | demasLimitesCuantitativos
  | porcentajesFijos
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veintiséis] Puede modificarse la escala y los tipos del impuesto, las deducciones en la cuota,
los demás límites cuantitativos y porcentajes fijos. -/
def elementosModificablesPorLaLPGE : List ElementoModificable :=
  [.escalaYTipos, .deduccionesEnLaCuota, .demasLimitesCuantitativos, .porcentajesFijos]

/-- [ITSGF 3.Veintiséis] ¿Es modificable por la Ley de Presupuestos Generales del Estado? -/
def modificablePorLaLPGE (e : ElementoModificable) : Bool := e ∈ elementosModificablesPorLaLPGE

example : modificablePorLaLPGE .escalaYTipos = true := by decide
example : modificablePorLaLPGE .demasLimitesCuantitativos = true := by decide

/-- [ITSGF 3.Veintiséis] Los cuatro elementos enumerados son modificables y no hay otros. -/
theorem elementosModificables_completos (e : ElementoModificable) : modificablePorLaLPGE e = true := by
  cases e <;> decide

/-- [ITSGF 3.Veintiséis] El mínimo exento de 700.000 € es un límite cuantitativo fijo del artículo y, por
tanto, modificable por la Ley de Presupuestos Generales del Estado. -/
theorem minimoExentoModificablePorLaLPGE :
    modificablePorLaLPGE .demasLimitesCuantitativos = true := by decide

/-! ## Veintisiete. Habilitación normativa -/

/-- [ITSGF 3.Veintisiete] Se habilita al Gobierno para dictar cuantas disposiciones sean necesarias para el
desarrollo y aplicación del artículo. -/
structure HabilitacionNormativa where
  alGobierno : Bool := true
  paraElDesarrolloYAplicacionDelArticulo : Bool := true
  deriving DecidableEq, Repr

/-- [ITSGF 3.Veintisiete] La habilitación normativa. -/
def habilitacionNormativaITSGF : HabilitacionNormativa := {}

example : habilitacionNormativaITSGF.alGobierno = true := by decide
example : habilitacionNormativaITSGF.paraElDesarrolloYAplicacionDelArticulo = true := by decide

theorem laHabilitacionAlcanzaElDesarrolloYLaAplicacion :
    habilitacionNormativaITSGF.paraElDesarrolloYAplicacionDelArticulo = true := by decide

/-! ## Veintiocho. Vigencia y prórroga -/

/-- [ITSGF 3.Veintiocho] Ejercicios en los que el impuesto se devenga desde su entrada en vigor: los dos
primeros, 2022 y 2023 (entrada en vigor el 29 de diciembre de 2022 y devengo el 31 de diciembre). -/
def ejerciciosIniciales : List Nat := [2022, 2023]

/-- [RDL 8/2023 DA5.2] La prórroga dura «en tanto no se produzca la revisión de la tributación patrimonial en
el contexto de la reforma del sistema de financiación autonómica»: es indefinida hasta entonces. -/
def prorrogado (revisionDeLaFinanciacionAutonomica : Bool) : Bool := !revisionDeLaFinanciacionAutonomica

/-- [ITSGF 3.Veintiocho] El impuesto se devenga en un ejercicio si está en el periodo de vigencia: los dos
primeros ejercicios y, desde 2024, mientras no se produzca la revisión que cierra la prórroga. -/
def enElPeriodoDeVigencia (revisionDeLaFinanciacionAutonomica : Bool) (anio : Nat) : Prop :=
  anio = 2022 ∨ anio = 2023 ∨ (2023 < anio ∧ revisionDeLaFinanciacionAutonomica = false)

instance (revision : Bool) (anio : Nat) : Decidable (enElPeriodoDeVigencia revision anio) :=
  inferInstanceAs (Decidable (_ ∨ _ ∨ _))

example : enElPeriodoDeVigencia false 2022 := by decide
example : enElPeriodoDeVigencia false 2023 := by decide
example : enElPeriodoDeVigencia false 2024 := by decide
example : enElPeriodoDeVigencia false 2030 := by decide
example : ¬ enElPeriodoDeVigencia false 2021 := by decide
example : enElPeriodoDeVigencia true 2023 := by decide
example : ¬ enElPeriodoDeVigencia true 2024 := by decide
example : ¬ enElPeriodoDeVigencia true 2030 := by decide

/-- [ITSGF 3.Veintiocho, RDL 8/2023 DA5.2] Mientras no se revise la financiación autonómica, el impuesto se
devenga en todos los ejercicios posteriores a 2023: la prórroga no tiene término. -/
theorem prorrogaIndefinida (anio : Nat) (h : 2023 < anio) : enElPeriodoDeVigencia false anio :=
  Or.inr (Or.inr ⟨h, rfl⟩)

/-- [ITSGF 3.Veintiocho, RDL 8/2023 DA5.2] Producida la revisión de la tributación patrimonial en el contexto
de la reforma de la financiación autonómica, el impuesto no se devenga en ningún ejercicio posterior a
2023. -/
theorem laRevisionCierraElImpuesto (anio : Nat) (h : 2023 < anio) :
    ¬ enElPeriodoDeVigencia true anio := by
  intro hc
  rcases hc with h1 | h2 | ⟨_, hcierra⟩
  · omega
  · omega
  · simp at hcierra

/-- [ITSGF 3.Veintiocho] El impuesto no se devenga antes de su entrada en vigor. -/
theorem antesDe2022NoHayDevengo (anio : Nat) (h : anio < 2022) :
    ¬ enElPeriodoDeVigencia false anio := by
  intro hc
  rcases hc with h1 | h2 | ⟨hlt, _⟩
  · omega
  · omega
  · omega

/-- [ITSGF 3.Veintiocho] Los ejercicios iniciales del precepto son 2022 y 2023. -/
theorem ejerciciosIniciales_valor : ejerciciosIniciales = [2022, 2023] := by decide

/-- [RDL 8/2023 DA5.2] La prórroga se agota exactamente con la revisión de la financiación autonómica. -/
theorem prorroga_iff (revision : Bool) : prorrogado revision = true ↔ revision = false := by
  unfold prorrogado
  cases revision <;> decide

/-- [RDL 8/2023 DA5.2] Sin revisión, la prórroga está vigente. -/
theorem prorrogaVigenteSinRevision : prorrogado false = true := by decide

end LeyEspanola.Patrimonio.GrandesFortunas
