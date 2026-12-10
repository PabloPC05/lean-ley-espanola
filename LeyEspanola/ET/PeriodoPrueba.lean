import LeyEspanola.Nucleo.Tiempo

/-!
# Artículo 14 del Estatuto de los Trabajadores: periodo de prueba

Texto de trabajo: `fuentes/es/BOE-A-2015-11430.md` (RDL 2/2015, texto consolidado con la redacción que
el art. 1.6 del RDL 39/2026, de 17 de noviembre, da al art. 14), obtenido con
`python3 scripts/norma.py articulo 14 --norma fuentes/es/BOE-A-2015-11430.md --sigla ET`.

Se formaliza:
* que el pacto de periodo de prueba conste por escrito y no exceda lo que fije el convenio
  ([ET 14.1]);
* los máximos legales en defecto de pacto en convenio: seis meses para técnicos y técnicas tituladas,
  dos meses para las demás personas trabajadoras y tres meses para quien no sea técnico titulado en
  las empresas de menos de veinticinco personas trabajadoras ([ET 14.1]);
* los máximos de los contratos de duración determinada: un mes cuando el contrato se concierta por
  seis meses o más y la parte proporcional en los más cortos ([ET 14.1]);
* la ampliación que el propio convenio puede justificar por la naturaleza del empleo, por el interés
  de la persona trabajadora o por la necesidad de evaluar su idoneidad tras una suspensión
  ([ET 14.1]);
* la obligación recíproca de la empresa y de la persona trabajadora de realizar las experiencias
  objeto de la prueba ([ET 14.1]);
* la nulidad del pacto cuando las mismas funciones ya se desempeñaron en la empresa bajo cualquier
  modalidad de contratación ([ET 14.1]);
* los derechos y obligaciones del puesto durante la prueba, «como si fuera de plantilla», salvo los
  derivados de la resolución, y la facultad de resolver de cualquiera de las partes ([ET 14.2]);
* la nulidad de la resolución a instancia empresarial por embarazo —desde la fecha de inicio del
  embarazo hasta el comienzo de la suspensión del art. 48.4— o maternidad, salvo que concurran
  motivos no relacionados ([ET 14.2]);
* los plenos efectos del contrato transcurrido el periodo sin desistimiento y el cómputo del tiempo
  de la prueba en la antigüedad ([ET 14.3]);
* la interrupción del cómputo por incapacidad temporal, nacimiento, adopción, guarda con fines de
  adopción, acogimiento, riesgo durante el embarazo, riesgo durante la lactancia y violencia de
  género, siempre que las dos partes estén de acuerdo ([ET 14.3]).

No se formalizan el contenido de los convenios colectivos ni la suspensión del art. 48.4: los dos
entran como datos (`Pacto.topeDeConvenio`, `Pacto.ampliacionDeConvenio`, `Situacion.inicioSuspension`)
y lo que se comprueba es lo que el art. 14 hace con ellos.

Nota de redacción: el texto consolidado no es el de 2015. El RDL 39/2026 cambia el párrafo de los
contratos de duración determinada —un mes a partir de seis meses de contrato y reducción proporcional
por debajo, donde la versión anterior daba un mes a los contratos concertados por tiempo no superior a
seis meses— y sustituye el «salvo que se establezca otra cosa en el convenio colectivo» por la
justificación, en el propio convenio, de una duración superior por naturaleza del empleo, interés de
la persona trabajadora o evaluación tras una suspensión. La formalización sigue el texto consolidado,
que es el que manda (`AGENTS.md`, regla 3).
Fuente: `python3 scripts/norma.py articulo 14 --norma fuentes/es/BOE-A-2015-11430.md --sigla ET`, con
la nota editorial «Se modifica por el art. 1.6 del Real Decreto-ley 39/2026, de 17 de noviembre».

Simplificaciones:
* Los meses se convierten en días con un parámetro (`DiasPorMes`), porque el texto no dice si son
  treinta días, el mes de calendario o el mes de que se trate.
  Caso: un máximo de seis meses son 180 días con `DiasPorMes = 30` y 186 con 31; el modelo no elige.
  Fuente: art. 14.1 ET, que cuenta en meses y no fija la equivalencia.
* La parte proporcional de los contratos de menos de seis meses se redondea hacia abajo, que es lo
  que hace la división de `Nat`; el texto no dice qué hacer con la fracción de día.
  Caso: contrato de cinco meses: el máximo es de 25 días con `DiasPorMes = 30`, no 25,5.
  Fuente: art. 14.1 ET («se reducirá en esta misma proporción»).
* El máximo de los contratos de duración determinada no se aplica como tope añadido a los demás: un
  mes siempre es menor que dos, tres y seis, así que el número resultante es el mismo. La formalización
  lo trata como el máximo propio de esos contratos, no como un segundo límite.
  Caso: un técnico titulado con contrato de doce meses tiene un mes de prueba, no seis.
  Fuente: art. 14.1 ET, párrafos segundo y tercero.
* El art. 14.2 excluye «los derivados de la resolución de la relación laboral» sin enumerarlos; el
  modelo distingue solo los dos conjuntos que el texto nombra (derechos del puesto y derechos
  derivados de la resolución) y no concreta cuáles caen en cada uno.
  Caso: la indemnización por extinción no se tiene durante la prueba; el salario y las vacaciones, sí.
  Fuente: art. 14.2 ET, primer párrafo.
* La suspensión del art. 48.4 no se desarrolla: se recibe el día en que comienza y la maternidad como
  situación, sin contar sus veinte o treinta y cuatro semanas.
  Caso: dos desistimientos durante la baja por nacimiento son nulos por maternidad en los dos casos.
  Fuente: art. 48.4 ET, primer párrafo (remisión del art. 14.2).
* La antigüedad se mide en días contados desde el inicio del contrato, que es la unidad de todo el
  módulo; el texto no fija unidad ni efectos económicos.
  Caso: treinta días de prueba dejan treinta días de antigüedad, no cero.
  Fuente: art. 14.3 ET («computándose el tiempo de los servicios prestados en la antigüedad»).

Interpretaciones:
* «se reducirá en esta misma proporción» (14.1): se reduce el máximo de un mes en la proporción que
  la duración del contrato guarda con seis meses.
  Caso: un contrato de tres meses admite medio mes de prueba —15 días con `DiasPorMes = 30`—, no un
  mes entero ni dos.
  Fuente: art. 14.1 ET, párrafo tercero, que toma como referencia los seis meses del párrafo.
* Las bifurcaciones que el texto deja abiertas van en `Criterios`: si la persona en prueba cuenta
  para el umbral de veinticinco, si basta con que concurran motivos ajenos al embarazo para levantar
  la nulidad y si el día en que comienza la suspensión del art. 48.4 sigue dentro de la ventana de
  protección por embarazo.

Fricción: el art. 14.1 dice que la duración «no podrá superar los límites máximos previstos en los
apartados siguientes», pero los límites no están en los apartados 14.2 y 14.3 —que no dan ninguno—
sino en los párrafos siguientes del propio apartado 14.1. El modelo lee «apartados siguientes» como
esos párrafos y, por tanto, la justificación del convenio puede superar todos ellos, incluido el mes
de los contratos de duración determinada.
Caso: un convenio que justifica una prueba de ocho meses para un técnico titulado con contrato de
doce meses: con esta lectura cabe; con la que limita la justificación a los máximos de seis, tres y
dos meses, no.
Fuente: art. 14.1 ET.

Laguna: el art. 14.1 declara nulo el pacto cuando las funciones ya se habían desempeñado, pero no dice
qué ocupa su lugar. El modelo refleja la consecuencia que se sigue del texto —no hay periodo de prueba
válido, así que el contrato produce plenos efectos desde el inicio— sin inventar un plazo sustitutorio.
Caso: un pacto de dos meses con las mismas funciones ya desempeñadas no da dos meses de prueba: no da
ninguno.
Fuente: arts. 14.1 y 14.3 ET.
-/

namespace LeyEspanola.ET.PeriodoPrueba

open LeyEspanola

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 14.1: ¿cuenta la persona que se contrata para el umbral de «empresas de menos de
  veinticinco personas trabajadoras»? `true` = sí, la plantilla es el total con ella dentro (lectura
  adoptada); `false` = no, se miran las que ya estaban.
  Caso: una empresa con veinticuatro personas contrata a una más; con `true` pasa a tener veinticinco
  y el máximo de quien no es técnico titulado baja de tres meses a dos, y con `false` sigue en tres.
  Fuente: art. 14.1 ET (BOE-A-2015-11430), que dice «en las empresas de menos de veinticinco personas
  trabajadoras» sin aclarar si la persona en prueba está incluida. -/
  cuentaLaPersonaEnPruebaEnLaPlantilla : Bool := true
  /-- Art. 14.2: la resolución empresarial es nula por embarazo o maternidad «salvo que concurran
  motivos no relacionados». `true` = basta con que concurran (lectura literal, adoptada); `false` =
  hace falta que sean la causa determinante, de modo que el modelo —que solo registra que concurren—
  no puede levantar la nulidad.
  Caso: la empresa alega bajo rendimiento y consta el embarazo; con `true` la resolución no es nula y
  con `false` sigue siendo nula.
  Fuente: art. 14.2 ET, que se limita a decir «salvo que concurran motivos no relacionados con el
  embarazo o maternidad»; el art. 55.5 ET usa la misma fórmula para el despido («salvo que … se declare
  la procedencia del despido por motivos no relacionados con el embarazo») sin decir tampoco si basta
  su concurrencia. -/
  bastaConMotivosAjenosParaLevantarLaNulidad : Bool := true
  /-- Art. 14.2: la protección por embarazo llega «hasta el comienzo del período de suspensión» del
  art. 48.4. `false` = el día en que la suspensión comienza ya queda fuera de la ventana (lectura
  adoptada, «hasta el comienzo»); `true` = ese día todavía está dentro.
  Caso: la empresa desiste el mismo día en que empieza la suspensión por nacimiento y en el expediente
  no consta la maternidad disfrutándose; con `false` la resolución no es nula por embarazo y con
  `true` sí.
  Fuente: arts. 14.2 y 48.4 ET; el art. 55.5.b ET repite la fórmula «desde la fecha de inicio del
  embarazo hasta el comienzo del periodo de suspensión». -/
  incluyeElDiaDeInicioDeSuspension : Bool := false

/-! ## Empresa, colectivo y modalidad del contrato -/

/-- Días que se toman por mes cuando el modelo mide en días un plazo que el art. 14 da en meses. El
texto no fija la equivalencia, así que es un parámetro y no una constante: lo reciben el cálculo de
los máximos y el de la parte proporcional de los contratos cortos. -/
abbrev DiasPorMes := Nat

/-- Funciones del puesto de trabajo. El art. 14.1 habla de «las mismas funciones» sin definirlas: se
modelan como una etiqueta que compara desempeños. -/
abbrev Funciones := Nat

/-- La empresa a efectos del art. 14.1: su plantilla. -/
structure Empresa where
  /-- Personas trabajadoras, contada la que se contrata si el criterio la incluye. -/
  plantilla : Nat
  deriving Repr

/-- [ET 14.1] ¿Es la empresa «de menos de veinticinco personas trabajadoras»? El criterio decide si
la persona que se contrata suma a la plantilla. -/
def Empresa.Pequena (c : Criterios) (e : Empresa) : Bool :=
  e.plantilla < 25 || (e.plantilla == 25 && !c.cuentaLaPersonaEnPruebaEnLaPlantilla)

/-- [ET 14.1] Colectivo de la persona trabajadora a efectos de los máximos del apartado 1. -/
inductive Colectivo where
  /-- Técnico o técnica titulada: seis meses. -/
  | tecnicoTitulado
  /-- Cualquier otra persona trabajadora: dos meses, o tres en empresas de menos de veinticinco. -/
  | demas
  deriving Repr, DecidableEq

/-- [ET 14.1] Duración del contrato: indefinido o de duración determinada, con su plazo en meses. -/
inductive Modalidad where
  | indefinida
  /-- Contrato de duración determinada concertado por `meses` meses. -/
  | determinada (meses : Nat)
  deriving Repr, DecidableEq

/-- [ET 14.1] Contrato anterior de la misma persona trabajadora en la misma empresa: sirve para la
nulidad del pacto cuando ya desempeñó las mismas funciones «bajo cualquier modalidad de
contratación». -/
structure Desempeno where
  funciones : Funciones
  modalidad : Modalidad
  deriving Repr, DecidableEq

/-- [ET 14.1] La persona trabajadora ya desempeñó esas mismas funciones en la empresa con
anterioridad. La modalidad del desempeño anterior no interviene. -/
def YaDesempeno (funciones : Funciones) (previos : List Desempeno) : Prop :=
  ∃ d ∈ previos, d.funciones = funciones

instance (funciones : Funciones) (previos : List Desempeno) : Decidable (YaDesempeno funciones previos) :=
  inferInstanceAs (Decidable (∃ d ∈ previos, d.funciones = funciones))

/-- El contrato en cuyo seno se pacta el periodo de prueba: la empresa, el colectivo, la modalidad,
las funciones del puesto y los contratos anteriores de la persona trabajadora en esa empresa. -/
structure Contrato where
  empresa : Empresa
  colectivo : Colectivo
  modalidad : Modalidad
  funciones : Funciones
  previos : List Desempeno := []
  deriving Repr

/-- [ET 14.1] El contrato ya desempeñó esas mismas funciones en la empresa: el pacto será nulo. -/
def Contrato.YaDesempenoLasFunciones (ct : Contrato) : Prop :=
  YaDesempeno ct.funciones ct.previos

instance (ct : Contrato) : Decidable ct.YaDesempenoLasFunciones := by
  unfold Contrato.YaDesempenoLasFunciones
  infer_instance

/-! ## Máximos legales del apartado 1 -/

/-- [ET 14.1] Duración máxima del periodo de prueba, en meses, en defecto de pacto en convenio: seis
para técnicos y técnicas tituladas; tres para quien no lo es en las empresas de menos de veinticinco
personas trabajadoras; dos para las demás personas trabajadoras. -/
def Contrato.limiteMeses (c : Criterios) (ct : Contrato) : Nat :=
  match ct.colectivo with
  | .tecnicoTitulado => 6
  | .demas => if ct.empresa.Pequena c then 3 else 2

/-- [ET 14.1] Duración máxima del periodo de prueba, en días, para un contrato de modalidad `m`: los
meses del apartado 1 y, en los de duración determinada, un mes desde seis meses de contrato y la parte
proporcional en los más cortos. -/
def limiteDias (dm : DiasPorMes) (c : Criterios) (ct : Contrato) (m : Modalidad) : Nat :=
  match m with
  | .indefinida => ct.limiteMeses c * dm
  | .determinada meses => if 6 ≤ meses then dm else meses * dm / 6

/-- [ET 14.1] El máximo que corresponde al contrato tal como se ha concertado. -/
def Contrato.limiteLegalDias (dm : DiasPorMes) (c : Criterios) (ct : Contrato) : Nat :=
  limiteDias dm c ct ct.modalidad

/-- Una empresa de cien personas trabajadoras: no es de menos de veinticinco. -/
def empresaGrande : Empresa := ⟨100⟩

/-- Una empresa de veinticuatro personas trabajadoras: sí es de menos de veinticinco. -/
def empresaPequena : Empresa := ⟨24⟩

/-- Un contrato de técnico titulado en una empresa grande. -/
def contratoTecnico : Contrato :=
  { empresa := empresaGrande, colectivo := .tecnicoTitulado, modalidad := .indefinida, funciones := 7 }

/-- El mismo puesto para quien no es técnico titulado. -/
def contratoDemas : Contrato := { contratoTecnico with colectivo := .demas }

example : contratoTecnico.limiteLegalDias 30 {} = 180 := by decide
example : contratoDemas.limiteLegalDias 30 {} = 60 := by decide
example : { contratoDemas with empresa := empresaPequena }.limiteLegalDias 30 {} = 90 := by decide
/-- [ET 14.1] Con veinticinco personas en plantilla la empresa ya no es «de menos de veinticinco». -/
example : { contratoDemas with empresa := ⟨25⟩ }.limiteLegalDias 30 {} = 60 := by decide
/-- [ET 14.1] Con el criterio contrario, esas veinticinco personas sí cuentan y el máximo sigue en
tres meses. -/
example : ({ contratoDemas with empresa := ⟨25⟩ }).limiteLegalDias 30
    { cuentaLaPersonaEnPruebaEnLaPlantilla := false } = 90 := by decide
/-- [ET 14.1] Contrato de duración determinada de seis meses: un mes. -/
example : { contratoDemas with modalidad := .determinada 6 }.limiteLegalDias 30 {} = 30 := by decide
/-- [ET 14.1] Ni el colectivo ni la empresa elevan el máximo de los contratos de duración determinada:
un técnico titulado contratado doce meses tiene un mes. -/
example : { contratoTecnico with modalidad := .determinada 12 }.limiteLegalDias 30 {} = 30 := by decide
/-- [ET 14.1] Contrato de tres meses: medio mes de prueba. -/
example : { contratoDemas with modalidad := .determinada 3 }.limiteLegalDias 30 {} = 15 := by decide
/-- [ET 14.1] Contrato de un mes: cinco días con `DiasPorMes = 30`. -/
example : { contratoDemas with modalidad := .determinada 1 }.limiteLegalDias 30 {} = 5 := by decide
/-- [ET 14.1] Con meses de 31 días los máximos crecen con el calendario, no con la ley. -/
example : contratoTecnico.limiteLegalDias 31 {} = 186 := by decide

/-- [ET 14.1] Todo máximo legal es de al menos un mes: los tres del apartado 1 y el de los contratos
de duración determinada no bajan de ahí. -/
theorem un_mes_cabe_en_cualquier_limite (c : Criterios) (ct : Contrato) :
    1 ≤ ct.limiteMeses c := by
  cases hcol : ct.colectivo with
  | tecnicoTitulado => simp only [Contrato.limiteMeses, hcol]; omega
  | demas => simp only [Contrato.limiteMeses, hcol]; split <;> omega

/-- [ET 14.1] Ningún contrato de duración determinada admite más prueba que el mismo puesto con
contrato indefinido, por largo que sea el contrato. -/
theorem determinada_no_supera_a_indefinida (dm : DiasPorMes) (c : Criterios) (ct : Contrato)
    (meses : Nat) :
    limiteDias dm c ct (.determinada meses) ≤ limiteDias dm c ct .indefinida := by
  simp only [limiteDias]
  split
  · cases hcol : ct.colectivo with
    | tecnicoTitulado => simp only [Contrato.limiteMeses, hcol]; omega
    | demas => simp only [Contrato.limiteMeses, hcol]; split <;> omega
  · have hm : meses * dm ≤ 6 * dm := Nat.mul_le_mul_right dm (by omega)
    have h1 : meses * dm / 6 ≤ dm := Nat.div_le_of_le_mul hm
    cases hcol : ct.colectivo with
    | tecnicoTitulado => simp only [Contrato.limiteMeses, hcol]; omega
    | demas => simp only [Contrato.limiteMeses, hcol]; split <;> omega

/-- [ET 14.1] Dos meses caben en cualquier máximo legal: el menor de todos es el de dos meses. -/
theorem dos_meses_caben_en_cualquier_limite (c : Criterios) (ct : Contrato) :
    2 ≤ ct.limiteMeses c := by
  cases hcol : ct.colectivo with
  | tecnicoTitulado => simp only [Contrato.limiteMeses, hcol]; omega
  | demas => simp only [Contrato.limiteMeses, hcol]; split <;> omega

/-- [ET 14.1] Un contrato más corto da una prueba estrictamente más corta: por debajo de seis meses,
la reducción proporcional deja el máximo por debajo del mes, y por tanto por debajo del de cualquier
contrato indefinido. -/
theorem el_contrato_corto_acorta_la_prueba (dm : DiasPorMes) (c : Criterios) (ct : Contrato)
    (meses : Nat) (h6 : meses < 6) (hdm : 0 < dm) :
    limiteDias dm c ct (.determinada meses) < limiteDias dm c ct .indefinida := by
  have hmax : 2 ≤ ct.limiteMeses c := dos_meses_caben_en_cualquier_limite c ct
  have hcorto : meses * dm / 6 < 2 * dm := by
    have hm : meses * dm ≤ 6 * dm := Nat.mul_le_mul_right dm (show meses ≤ 6 by omega)
    have h1 : meses * dm / 6 ≤ dm := Nat.div_le_of_le_mul hm
    have h2 : dm < 2 * dm := by
      simpa using Nat.mul_lt_mul_of_pos_right (by decide : 1 < 2) hdm
    exact Nat.lt_of_le_of_lt h1 h2
  simp only [limiteDias]
  split
  · next h => exact absurd h (by omega)
  · next _ =>
    have hbase : 2 * dm ≤ ct.limiteMeses c * dm := Nat.mul_le_mul_right dm hmax
    exact Nat.lt_of_lt_of_le hcorto hbase

/-! ## El pacto: forma escrita, convenio y ampliación -/

/-- [ET 14.1] Motivos por los que el propio convenio colectivo puede justificar una duración superior
a la máxima legal. -/
inductive MotivoAmpliacion where
  /-- Por la naturaleza del empleo. -/
  | naturalezaDelEmpleo
  /-- Por el interés de la persona trabajadora. -/
  | interesDeLaPersonaTrabajadora
  /-- Por la necesidad de evaluar su idoneidad en caso de suspensión de la relación laboral. -/
  | evaluarIdoneidadTrasSuspension
  deriving Repr, DecidableEq

/-- Un periodo de prueba pactado: lo que dice el contrato y lo que, en su caso, añade el convenio. -/
structure Pacto where
  /-- [ET 14.1] El pacto consta por escrito. -/
  porEscrito : Bool
  /-- Duración pactada, en días. -/
  dias : Dia
  /-- Duración máxima que fija el convenio colectivo, si fija alguna ([ET 14.1]: «en los términos
  que, en su caso, se establezcan en los convenios colectivos»). -/
  topeDeConvenio : Option Nat := none
  /-- [ET 14.1] Motivo por el que el propio convenio justifica una duración superior a la máxima
  legal; vacío si no la justifica. -/
  ampliacionDeConvenio : Option MotivoAmpliacion := none
  deriving Repr

/-- [ET 14.2] Día del periodo de prueba: los días van de `0` a `dias - 1` contados desde el inicio
del contrato. -/
def Pacto.EnPeriodo (p : Pacto) (dia : Dia) : Prop :=
  dia < p.dias

instance (p : Pacto) (dia : Dia) : Decidable (p.EnPeriodo dia) :=
  inferInstanceAs (Decidable (_ < _))

/-- [ET 14.1] El pacto respeta la duración que fija el convenio colectivo, si la fija. -/
def Pacto.RespetaElConvenio (p : Pacto) : Prop :=
  match p.topeDeConvenio with
  | none => True
  | some tope => p.dias ≤ tope

instance (p : Pacto) : Decidable p.RespetaElConvenio := by
  unfold Pacto.RespetaElConvenio
  split <;> infer_instance

/-- [ET 14.1] El pacto no supera el máximo legal, salvo que el propio convenio justifique una
duración superior por la naturaleza del empleo, por el interés de la persona trabajadora o por la
necesidad de evaluar su idoneidad tras una suspensión. -/
def Pacto.DentroDeLosLimites (dm : DiasPorMes) (c : Criterios) (ct : Contrato) (p : Pacto) : Prop :=
  p.dias ≤ ct.limiteLegalDias dm c ∨ p.ampliacionDeConvenio.isSome = true

instance (dm : DiasPorMes) (c : Criterios) (ct : Contrato) (p : Pacto) :
    Decidable (p.DentroDeLosLimites dm c ct) :=
  inferInstanceAs (Decidable (_ ∨ _))

/-- [ET 14.1] Un pacto de periodo de prueba es válido si consta por escrito, respeta el convenio, no
supera el máximo legal —o lo supera con la justificación del propio convenio— y la persona trabajadora
no había desempeñado ya esas mismas funciones en la empresa. -/
def Pacto.EsValido (dm : DiasPorMes) (c : Criterios) (ct : Contrato) (p : Pacto) : Prop :=
  p.porEscrito = true ∧ p.RespetaElConvenio ∧ p.DentroDeLosLimites dm c ct ∧
    ¬ ct.YaDesempenoLasFunciones

instance (dm : DiasPorMes) (c : Criterios) (ct : Contrato) (p : Pacto) :
    Decidable (p.EsValido dm c ct) := by
  unfold Pacto.EsValido
  infer_instance

/-- Un pacto de seis meses por escrito en una empresa grande: el máximo del técnico titulado. -/
def pactoDeSeisMeses : Pacto := { porEscrito := true, dias := 180 }

example : pactoDeSeisMeses.EsValido 30 {} contratoTecnico := by decide
/-- [ET 14.1] Sin forma escrita no hay periodo de prueba válido, aunque la duración quepa. -/
example : ¬ ({ pactoDeSeisMeses with porEscrito := false }).EsValido 30 {} contratoTecnico := by decide
example : ¬ ({ pactoDeSeisMeses with dias := 181 }).EsValido 30 {} contratoTecnico := by decide
/-- [ET 14.1] El convenio puede justificar más de seis meses para un técnico titulado. -/
example : ({ pactoDeSeisMeses with dias := 200,
    ampliacionDeConvenio := some .naturalezaDelEmpleo }).EsValido 30 {} contratoTecnico := by decide
/-- [ET 14.1] Sin la justificación en el propio convenio, los doscientos días se pasan del máximo. -/
example : ¬ ({ pactoDeSeisMeses with dias := 200 }).EsValido 30 {} contratoTecnico := by decide
/-- [ET 14.1] El tope del convenio manda aunque la ley diera más. -/
example : ¬ ({ pactoDeSeisMeses with dias := 90, topeDeConvenio := some 60 }).EsValido 30 {}
    contratoTecnico := by decide
/-- [ET 14.1] Con las mismas funciones ya desempeñadas bajo un contrato de duración determinada, el
pacto es nulo aunque sea escrito y corto. -/
example : ¬ ({ pactoDeSeisMeses with dias := 30 }).EsValido 30 {}
    { contratoDemas with previos := [⟨7, .determinada 2⟩] } := by decide

/-- Un `Bool` que es `false` no es `true`. -/
theorem falso_no_es_verdadero (b : Bool) (h : b = false) : ¬ (b = true) := by
  rw [h]
  simp

/-- [ET 14.1] Sin forma escrita no hay pacto válido, sea cual sea su duración. -/
theorem el_pacto_escrito_es_requisito (dm : DiasPorMes) (c : Criterios) (ct : Contrato) (p : Pacto)
    (h : p.porEscrito = false) : ¬ p.EsValido dm c ct := by
  intro hv
  exact falso_no_es_verdadero _ h hv.1

/-- [ET 14.1] Sin justificación del convenio, un pacto que se pasa del máximo legal no es válido. -/
theorem sin_ampliacion_de_convenio_manda_el_maximo_legal (dm : DiasPorMes) (c : Criterios)
    (ct : Contrato) (p : Pacto) (ha : p.ampliacionDeConvenio = none)
    (hd : ct.limiteLegalDias dm c < p.dias) : ¬ p.EsValido dm c ct := by
  rintro ⟨-, -, hlim, -⟩
  rcases hlim with hle | hsome
  · exact absurd (Nat.lt_of_le_of_lt hle hd) (Nat.lt_irrefl _)
  · rw [ha] at hsome
    simp at hsome

/-- [ET 14.1] La nulidad por funciones ya desempeñadas no se cura con la forma: un pacto escrito y
dentro de los máximos sigue siendo nulo. -/
theorem la_nulidad_por_funciones_previas_no_se_cura_por_escrito (dm : DiasPorMes) (c : Criterios)
    (ct : Contrato) (p : Pacto) (h : ct.YaDesempenoLasFunciones) : ¬ p.EsValido dm c ct := by
  intro hv
  exact hv.2.2.2 h

/-- [ET 14.1] La nulidad no mira la modalidad del desempeño anterior: da igual que las mismas
funciones se desempeñaran con un contrato indefinido, de un mes o de dos años; lo que la excluye es
que las funciones fueran otras. -/
theorem la_nulidad_no_mira_la_modalidad_anterior :
    YaDesempeno 7 [⟨7, .indefinida⟩] ∧ YaDesempeno 7 [⟨7, .determinada 1⟩] ∧
      YaDesempeno 7 [⟨7, .determinada 24⟩] ∧ ¬ YaDesempeno 7 [⟨8, .indefinida⟩] := by
  decide

/-! ## Las experiencias objeto de la prueba -/

/-- Cumplimiento de las experiencias objeto de la prueba por cada una de las partes. -/
structure Experiencias where
  empresa : Bool := false
  personaTrabajadora : Bool := false
  deriving Repr

/-- [ET 14.1] La empresa y la persona trabajadora están obligadas a realizar las experiencias objeto
de la prueba: la obligación es recíproca y se incumple si falta cualquiera de las dos. -/
def Experiencias.Cumplida (e : Experiencias) : Prop :=
  e.empresa = true ∧ e.personaTrabajadora = true

instance (e : Experiencias) : Decidable e.Cumplida :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ empresa := true, personaTrabajadora := true } : Experiencias).Cumplida := by decide
/-- [ET 14.1] Que la empresa realice las experiencias no basta. -/
example : ¬ ({ empresa := true, personaTrabajadora := false } : Experiencias).Cumplida := by decide

/-- [ET 14.1] La obligación es recíproca: si falta una de las dos partes, no está cumplida. -/
theorem incumple_si_falta_una_parte (e : Experiencias)
    (h : e.empresa = false ∨ e.personaTrabajadora = false) : ¬ e.Cumplida := by
  rintro ⟨h1, h2⟩
  rcases h with h | h
  · exact falso_no_es_verdadero _ h h1
  · exact falso_no_es_verdadero _ h h2

/-! ## Derechos y obligaciones durante el periodo de prueba (apartado 2) -/

/-- [ET 14.2] Conjuntos de derechos y obligaciones que el apartado 2 distingue. -/
inductive Derecho where
  /-- Los correspondientes al puesto de trabajo, como si se fuera de plantilla. -/
  | delPuesto
  /-- Los derivados de la resolución de la relación laboral, que el texto excluye. -/
  | deLaResolucion
  deriving Repr, DecidableEq

/-- [ET 14.2] Durante el periodo de prueba se tienen los derechos y obligaciones del puesto de trabajo
«como si fuera de plantilla», excepto los derivados de la resolución. -/
def SeReconoce (d : Derecho) : Prop :=
  d = .delPuesto

instance : DecidablePred SeReconoce := fun d => inferInstanceAs (Decidable (d = .delPuesto))

example : SeReconoce .delPuesto := by decide
example : ¬ SeReconoce .deLaResolucion := by decide

/-- [ET 14.2] La frontera es exactamente esa: se reconoce todo lo del puesto y nada de lo que nace de
la resolución. -/
theorem los_derechos_de_la_resolucion_son_la_unica_excepcion (d : Derecho) :
    SeReconoce d ↔ d ≠ .deLaResolucion := by
  cases d <;> simp [SeReconoce]

/-- [ET 14.2] Parte que puede resolver la relación durante el periodo de prueba. -/
inductive Parte where
  | empresa
  | personaTrabajadora
  deriving Repr, DecidableEq

/-- [ET 14.2] Durante el transcurso del periodo de prueba la relación puede resolverse a instancia de
cualquiera de las dos partes. -/
def PuedeResolver (_parte : Parte) (p : Pacto) (dia : Dia) : Prop :=
  p.EnPeriodo dia

instance (parte : Parte) (p : Pacto) (dia : Dia) : Decidable (PuedeResolver parte p dia) :=
  inferInstanceAs (Decidable (p.EnPeriodo dia))

example : PuedeResolver .empresa { porEscrito := true, dias := 30 } 29 := by decide
example : ¬ PuedeResolver .personaTrabajadora { porEscrito := true, dias := 30 } 30 := by decide

/-- [ET 14.2] La facultad de resolver es de las dos partes: lo que el texto distingue no es quién
puede, sino cuándo la resolución empresarial es nula (apartado siguiente). -/
theorem ambas_partes_pueden_resolver (p : Pacto) (dia : Dia) :
    PuedeResolver .empresa p dia ↔ PuedeResolver .personaTrabajadora p dia :=
  Iff.rfl

/-! ## Nulidad de la resolución a instancia empresarial (apartado 2) -/

/-- Situación de la trabajadora a efectos de la nulidad del apartado 2. -/
structure Situacion where
  /-- Día en que comienza el embarazo; vacío si no hay embarazo. -/
  inicioEmbarazo : Option Dia := none
  /-- Día en que comienza la suspensión del contrato del art. 48.4; vacío si no consta. -/
  inicioSuspension : Option Dia := none
  /-- La trabajadora está en situación de maternidad (la suspensión del art. 48.4, disfrutándose). -/
  maternidad : Bool := false
  /-- Concurren motivos no relacionados con el embarazo ni con la maternidad. -/
  motivosAjenos : Bool := false
  deriving Repr

/-- Último día de la ventana de protección por embarazo: el anterior al comienzo de la suspensión del
art. 48.4 o, si el criterio lo incluye, ese mismo día. -/
def Situacion.finDeLaVentana (s : Situacion) (c : Criterios) : Option Dia :=
  match s.inicioSuspension with
  | none => none
  | some fin => some (fin + if c.incluyeElDiaDeInicioDeSuspension then 1 else 0)

/-- [ET 14.2] Ventana de protección por embarazo: desde la fecha de inicio del embarazo hasta el
comienzo del periodo de suspensión del art. 48.4. -/
def Situacion.EnVentanaDeEmbarazo (s : Situacion) (dia : Dia) (c : Criterios) : Prop :=
  match s.inicioEmbarazo, s.finDeLaVentana c with
  | some inicio, some fin => inicio ≤ dia ∧ dia < fin
  | _, _ => False

instance (s : Situacion) (dia : Dia) (c : Criterios) : Decidable (s.EnVentanaDeEmbarazo dia c) := by
  unfold Situacion.EnVentanaDeEmbarazo
  split <;> infer_instance

/-- [ET 14.2] La resolución a instancia empresarial durante el periodo de prueba es nula por razón de
embarazo —desde la fecha de inicio del embarazo hasta el comienzo de la suspensión del art. 48.4— o
de maternidad, salvo que concurran motivos no relacionados con el embarazo o la maternidad. -/
def Situacion.ResolucionNula (s : Situacion) (dia : Dia) (c : Criterios) : Prop :=
  (s.EnVentanaDeEmbarazo dia c ∨ s.maternidad = true) ∧
    ¬ (s.motivosAjenos = true ∧ c.bastaConMotivosAjenosParaLevantarLaNulidad = true)

instance (s : Situacion) (dia : Dia) (c : Criterios) : Decidable (s.ResolucionNula dia c) := by
  unfold Situacion.ResolucionNula
  infer_instance

/-- Un desistimiento de cualquiera de las partes, con la situación de la trabajadora si la parte es la
empresa. -/
structure Desistimiento where
  parte : Parte := .empresa
  dia : Dia := 0
  situacion : Situacion := {}
  deriving Repr

/-- [ET 14.2] La resolución es nula solo cuando la insta la empresa: la protección por embarazo o
maternidad no alcanza a la persona trabajadora que desiste. -/
def Desistimiento.EsNulo (d : Desistimiento) (c : Criterios) : Prop :=
  d.parte = .empresa ∧ d.situacion.ResolucionNula d.dia c

instance (d : Desistimiento) (c : Criterios) : Decidable (d.EsNulo c) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : ({ dia := 20, situacion := { maternidad := true } } : Desistimiento).EsNulo {} := by decide
/-- [ET 14.2] Si desiste la persona trabajadora, la nulidad no entra en juego. -/
example : ¬ ({ parte := .personaTrabajadora, dia := 20, situacion := { maternidad := true } } :
    Desistimiento).EsNulo {} := by decide
/-- [ET 14.2] Dentro de la ventana del embarazo la resolución es nula. -/
example : ({ dia := 25, situacion := { inicioEmbarazo := some 10, inicioSuspension := some 40 } } :
    Desistimiento).EsNulo {} := by decide
/-- [ET 14.2] El día anterior al inicio del embarazo no está protegido. -/
example : ¬ ({ dia := 9, situacion := { inicioEmbarazo := some 10, inicioSuspension := some 40 } } :
    Desistimiento).EsNulo {} := by decide
/-- [ET 14.2] El día en que comienza la suspensión del art. 48.4 queda fuera de la ventana del
embarazo con la lectura por defecto… -/
example : ¬ ({ dia := 40, situacion := { inicioEmbarazo := some 10, inicioSuspension := some 40 } } :
    Desistimiento).EsNulo {} := by decide
/-- …y dentro con la otra lectura del criterio. -/
example : ({ dia := 40, situacion := { inicioEmbarazo := some 10, inicioSuspension := some 40 } } :
    Desistimiento).EsNulo { incluyeElDiaDeInicioDeSuspension := true } := by decide
/-- [ET 14.2] Los motivos ajenos levantan la nulidad con la lectura literal… -/
example : ¬ ({ dia := 100, situacion := { maternidad := true, motivosAjenos := true } } :
    Desistimiento).EsNulo {} := by decide
/-- …y no la levantan con la que exige que sean la causa determinante. -/
example : ({ dia := 100, situacion := { maternidad := true, motivosAjenos := true } } :
    Desistimiento).EsNulo { bastaConMotivosAjenosParaLevantarLaNulidad := false } := by decide

/-- [ET 14.2] Sin motivos ajenos, la resolución por embarazo o maternidad es nula con cualquier
lectura de la excepción: lo que el texto exige es que los motivos concurran. -/
theorem sin_motivos_ajenos_siempre_es_nula (s : Situacion) (dia : Dia) (c : Criterios)
    (h : s.motivosAjenos = false) (hp : s.EnVentanaDeEmbarazo dia c ∨ s.maternidad = true) :
    s.ResolucionNula dia c := by
  refine ⟨hp, ?_⟩
  rintro ⟨hm, -⟩
  rw [h] at hm
  simp at hm

/-- [ET 14.2] La excepción del final del párrafo depende de la lectura: con la literal, el motivo
concurrente levanta la nulidad; con la que exige que sea determinante, la nulidad se mantiene. -/
theorem la_excepcion_depende_de_la_lectura (s : Situacion) (dia : Dia) (hp : s.maternidad = true)
    (ha : s.motivosAjenos = true) :
    ¬ s.ResolucionNula dia {} ∧
      s.ResolucionNula dia { bastaConMotivosAjenosParaLevantarLaNulidad := false } := by
  refine ⟨?_, ?_⟩
  · rintro ⟨-, hex⟩
    exact hex ⟨ha, rfl⟩
  · refine ⟨Or.inr hp, ?_⟩
    rintro ⟨-, hc⟩
    simp at hc

/-- [ET 14.2] La nulidad solo alcanza a la resolución a instancia empresarial. -/
theorem la_nulidad_no_alcanza_a_la_persona_trabajadora (d : Desistimiento) (c : Criterios)
    (h : d.parte = .personaTrabajadora) : ¬ d.EsNulo c := by
  rintro ⟨h1, -⟩
  rw [h] at h1
  cases h1

/-! ## Fin del periodo de prueba y antigüedad (apartado 3) -/

/-- [ET 14.3] Las situaciones que interrumpen el cómputo del periodo de prueba cuando afectan a la
persona trabajadora durante él. -/
inductive SituacionInterruptiva where
  | incapacidadTemporal
  | nacimiento
  | adopcion
  | guardaConFinesDeAdopcion
  | acogimiento
  | riesgoDuranteElEmbarazo
  | riesgoDuranteLaLactancia
  | violenciaDeGenero
  deriving Repr, DecidableEq

/-- [ET 14.3] Las ocho situaciones del apartado 3, en el orden en que las enumera. -/
def situacionesInterruptivas : List SituacionInterruptiva :=
  [.incapacidadTemporal, .nacimiento, .adopcion, .guardaConFinesDeAdopcion, .acogimiento,
   .riesgoDuranteElEmbarazo, .riesgoDuranteLaLactancia, .violenciaDeGenero]

/-- [ET 14.3] Una situación de las enumeradas interrumpe el cómputo del periodo de prueba siempre que
se produzca acuerdo entre ambas partes; sin acuerdo, el periodo sigue corriendo. -/
def InterrumpeElComputo (situaciones : List SituacionInterruptiva) (acuerdo : Bool) : Prop :=
  situaciones ≠ [] ∧ acuerdo = true

instance (situaciones : List SituacionInterruptiva) (acuerdo : Bool) :
    Decidable (InterrumpeElComputo situaciones acuerdo) :=
  inferInstanceAs (Decidable (_ ∧ _))

example : InterrumpeElComputo [.incapacidadTemporal] true := by decide
example : InterrumpeElComputo [.violenciaDeGenero] true := by decide
/-- [ET 14.3] Sin acuerdo no hay interrupción, ni siquiera por violencia de género. -/
example : ¬ InterrumpeElComputo [.violenciaDeGenero] false := by decide
/-- [ET 14.3] Sin una situación de las enumeradas, el acuerdo no interrumpe nada. -/
example : ¬ InterrumpeElComputo [] true := by decide
example : InterrumpeElComputo situacionesInterruptivas true := by decide

/-- [ET 14.3] Las ocho situaciones interrumpen por igual, y ninguna lo hace sin acuerdo. -/
theorem las_ocho_interrumpen_solo_con_acuerdo (s : SituacionInterruptiva) :
    InterrumpeElComputo [s] true ∧ ¬ InterrumpeElComputo [s] false := by
  refine ⟨⟨?_, rfl⟩, ?_⟩
  · simp
  · rintro ⟨-, h⟩
    simp at h

/-- [ET 14.3] La lista del apartado 3 tiene las ocho situaciones que el texto enumera. -/
theorem son_ocho_las_situaciones : situacionesInterruptivas.length = 8 := by decide

/-- El cómputo del periodo de prueba: lo pactado, las situaciones del apartado 3 que lo afectan y si
las partes han llegado a un acuerdo. -/
structure Computo where
  pacto : Pacto
  /-- Situaciones de las enumeradas que afectan a la persona trabajadora durante el periodo. -/
  situaciones : List SituacionInterruptiva := []
  /-- Las dos partes han alcanzado el acuerdo que el apartado 3 exige. -/
  acuerdo : Bool := false
  /-- Días que duran esas situaciones. -/
  diasDeSituacion : Nat := 0
  deriving Repr

/-- [ET 14.3] Hay interrupción del cómputo en este periodo de prueba. -/
def Computo.HayInterrupcion (k : Computo) : Prop :=
  InterrumpeElComputo k.situaciones k.acuerdo

instance (k : Computo) : Decidable k.HayInterrupcion := by
  unfold Computo.HayInterrupcion
  infer_instance

/-- [ET 14.3] Días que dura el periodo de prueba una vez computado: los pactados más los de las
situaciones que lo interrumpen. -/
def Computo.diasDePeriodo (k : Computo) : Nat :=
  if k.HayInterrupcion then k.pacto.dias + k.diasDeSituacion else k.pacto.dias

/-- Un periodo de prueba de treinta días sin incidencias. -/
def computoSinIncidencias : Computo := { pacto := { porEscrito := true, dias := 30 } }

/-- El mismo periodo con un nacimiento de veinte días y acuerdo de las dos partes. -/
def computoConNacimiento : Computo :=
  { computoSinIncidencias with situaciones := [.nacimiento], acuerdo := true, diasDeSituacion := 20 }

example : computoSinIncidencias.diasDePeriodo = 30 := by decide
/-- [ET 14.3] Con acuerdo y una situación de las enumeradas, el periodo se alarga. -/
example : computoConNacimiento.diasDePeriodo = 50 := by decide
/-- [ET 14.3] Sin acuerdo, los días de la situación no descuentan nada. -/
example : ({ computoConNacimiento with acuerdo := false }).diasDePeriodo = 30 := by decide

/-- [ET 14.3] Sin acuerdo no hay interrupción: el cómputo no se alarga, por larga que sea la
incapacidad temporal. -/
theorem sin_acuerdo_el_periodo_no_se_alarga (k : Computo) (h : k.acuerdo = false) :
    k.diasDePeriodo = k.pacto.dias := by
  have hk : ¬ k.HayInterrupcion := fun hh => falso_no_es_verdadero _ h hh.2
  unfold Computo.diasDePeriodo
  split
  · next hh => exact absurd hh hk
  · rfl

/-- [ET 14.3] Con acuerdo, la interrupción retrasa el fin del periodo: mientras dura la situación, el
cómputo no avanza. -/
theorem la_interrupcion_alarga_el_periodo (k : Computo) (h : k.HayInterrupcion)
    (hd : 0 < k.diasDeSituacion) : k.pacto.dias < k.diasDePeriodo := by
  have hperiodo : k.diasDePeriodo = k.pacto.dias + k.diasDeSituacion := by
    unfold Computo.diasDePeriodo
    split
    · next => rfl
    · next hh => exact absurd h hh
  have hsuma : k.pacto.dias + 0 < k.pacto.dias + k.diasDeSituacion :=
    Nat.add_lt_add_left hd _
  rw [hperiodo]
  simpa using hsuma

/-- [ET 14.3] Transcurrido el periodo de prueba sin desistimiento, el contrato produce plenos efectos:
ya no hay desistimiento posible. -/
def PlenosEfectos (p : Pacto) (desistimientos : List Desistimiento) : Prop :=
  ∀ d ∈ desistimientos, ¬ p.EnPeriodo d.dia

instance (p : Pacto) (desistimientos : List Desistimiento) : Decidable (PlenosEfectos p desistimientos) :=
  inferInstanceAs (Decidable (∀ d ∈ desistimientos, ¬ p.EnPeriodo d.dia))

example : PlenosEfectos computoSinIncidencias.pacto [{ dia := 31 }] := by decide
/-- [ET 14.3] Un desistimiento dentro del periodo impide los plenos efectos. -/
example : ¬ PlenosEfectos computoSinIncidencias.pacto [{ dia := 29 }] := by decide

/-- [ET 14.3] Desistir dentro del periodo impide los plenos efectos. -/
theorem desistir_en_el_periodo_evita_los_plenos_efectos (p : Pacto) (d : Desistimiento)
    (h : p.EnPeriodo d.dia) : ¬ PlenosEfectos p [d] := by
  intro hp
  exact hp d (by simp) h

/-- [ET 14.3] Un desistimiento posterior al fin del periodo no evita los plenos efectos: cuando llega,
el contrato ya se ha consolidado. -/
theorem el_desistimiento_fuera_del_periodo_no_evita_los_plenos_efectos (p : Pacto) (d : Desistimiento)
    (h : p.dias ≤ d.dia) : PlenosEfectos p [d] := by
  intro d' hd'
  simp only [List.mem_singleton] at hd'
  subst hd'
  show ¬ (d.dia < p.dias)
  intro hlt
  exact absurd (Nat.lt_of_le_of_lt h hlt) (Nat.lt_irrefl _)

/-- [ET 14.3] Tiempo de servicios prestados, en días, contado desde el inicio del contrato: es la
antigüedad de la persona trabajadora en la empresa. -/
def antiguedad (inicio referencia : Dia) : Nat :=
  referencia - inicio

/-- [ET 14.3] El tiempo del periodo de prueba computa en la antigüedad: quien supera la prueba suma
todos esos días, no los pierde. -/
theorem la_prueba_computa_en_la_antiguedad (inicio : Dia) (dias : Nat) :
    antiguedad inicio (inicio + dias) = dias := by
  unfold antiguedad
  omega

/-- [ET 14.3] La antigüedad no se reinicia al acabar la prueba: la de después es la de la prueba más
la que siga corriendo. -/
theorem la_antiguedad_no_se_reinicia (inicio referencia dias : Dia)
    (h : inicio + dias ≤ referencia) :
    antiguedad inicio referencia = dias + antiguedad (inicio + dias) referencia := by
  unfold antiguedad
  have h1 : referencia = inicio + dias + (referencia - (inicio + dias)) :=
    (Nat.add_sub_of_le h).symm
  rw [h1]
  omega

/-! ## Propuestas para el núcleo -/

/-- `DiasPorMes` (días que se toman por mes al medir en días un plazo que la ley da en meses) lo
necesitan los artículos del ET que cuentan en meses —el 14, el 12.1, el 15 y el 19—: debería subir a
`Nucleo/Tiempo.lean`, junto a `DiasPorAnio`, y no quedarse en este módulo. -/
example : DiasPorMes = Nat := rfl

/-- `Parte` (empresa y persona trabajadora) lo usan todos los preceptos del ET que reparten facultades
o deberes entre los dos lados de la relación laboral; está definido aquí con el alcance mínimo que el
art. 14 necesita. -/
example : Nonempty Parte := ⟨.empresa⟩

end LeyEspanola.ET.PeriodoPrueba
