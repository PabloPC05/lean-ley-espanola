import LeyEspanola.LGT.Tipos

/-!
# Título XIV del Código Penal: delitos contra la Hacienda Pública (arts. 305 a 310 bis)

Formaliza los delitos contra la Hacienda Pública del Título XIV del Código Penal (LO 10/1995, de 23
de noviembre) sobre el texto consolidado del BOE guardado en `fuentes/es/BOE-A-1995-25444.md`
(extracto del Título XIV con la redacción vigente de cada artículo, actualización de 9/4/2026). La
tabla de la LGT en `fuentes/FUENTES.md` todavía no recoge esta norma: el fichero se ha bajado de la
API de legislación consolidada del BOE y falta añadir su fila.

Se formaliza:

* La cuantía del delito fiscal: por tributo y período impositivo o de declaración y, si el período
  dura menos de doce meses, por año natural ([CP 305.2]); para la Hacienda de la Unión Europea, por
  año natural ([CP 305.3]).
* Las conductas típicas: las cinco del art. 305.1 y las dos que el art. 305.3 añade solo contra la
  Hacienda de la Unión Europea ([CP 305.1], [CP 305.3]).
* El umbral de 120.000 € del tipo básico contra la Hacienda estatal, autonómica, foral o local
  ([CP 305.1]) y los dos umbrales de 100.000 € y 10.000 € contra la Hacienda de la Unión Europea, con
  su tipo atenuado ([CP 305.3]).
* Que la presentación de declaraciones o autoliquidaciones no excluye la defraudación ([CP 305.1]).
* La anticipación de la perseguibilidad en el seno de una organización o grupo criminal o bajo
  apariencia de actividad económica ([CP 305.2]).
* El tipo agravado del art. 305 bis: cuantía superior a 600.000 €, organización o grupo criminal e
  interposición, fiducia o paraíso fiscal ([CP 305bis.1]), con las restantes previsiones del art. 305
  ([CP 305bis.2]).
* La regularización espontánea, que se refiere a la deuda tributaria regularizada —identificada por
  Hacienda, tributo o concepto y período— y no exime las demás deudas ([CP 305.4]); la liquidación
  separada, con la liquidación no vinculada por la tramitación ordinaria y el cobro no paralizado
  ([CP 305.5]).
* El pago con reconocimiento judicial en dos meses y la rebaja en uno o dos grados ([CP 305.6]).
* La responsabilidad civil con la deuda no liquidada por prescripción ([CP 305.7]).
* El fraude a los presupuestos generales de la Unión Europea, con cada exclusión (arts. 305.3 y 308)
  anudada a la conducta a la que el precepto la liga ([CP 306]).
* El fraude de subvenciones con el umbral de 100.000 €, el tipo atenuado desde 10.000 €, el cómputo
  del total entre Administraciones, el reintegro y la rebaja por reintegro en dos meses o colaboración
  activa ([CP 308.1], [CP 308.2], [CP 308.3], [CP 308.4], [CP 308.5], [CP 308.6], [CP 308.7],
  [CP 308.8]).
* La suspensión de la ejecución de la pena y su revocación, con la comunicación de la resolución a la
  representación procesal y la facultad de denegar la libertad condicional ([CP 308bis.1]), y el
  informe patrimonial previo del art. 125 ([CP 308bis.2]).
* El delito contable: las cuatro conductas típicas, con la ocultación o simulación de la verdadera
  situación de la empresa en la letra b), y el umbral de 240.000 € por ejercicio sin compensación
  entre cargos y abonos ([CP 310]).
* Los marcos penales de todos los tipos, con la prisión en meses y la multa en múltiplos de la cuantía
  ([CP 305.1], [CP 305bis.1], [CP 306], [CP 308.1], [CP 310]) y con la alternatividad de prisión o
  multa en los tipos atenuados ([CP 305.3, párrafo segundo], [CP 306, párrafo segundo], [CP 308.4]),
  más la pena accesoria de pérdida de subvenciones y de beneficios fiscales, que los tipos atenuados
  conservan en seis meses a dos años ([CP 305.3, párrafo segundo], [CP 306], [CP 306, párrafo
  segundo], [CP 308.3], [CP 308.4], [CP 305bis.1]).
* La responsabilidad penal de las personas jurídicas por los delitos de este Título ([CP 310bis]).

No formalizado:

- [CP 307] no formalizado: delito contra la Seguridad Social; el módulo se limita a los delitos contra
  la Hacienda Pública y el propio Código separa las cuotas de la Seguridad Social (art. 307) de los
  tributos, retenciones e ingresos a cuenta (art. 305.1).
- [CP 307bis] no formalizado: tipo agravado del delito contra la Seguridad Social, por el mismo
  motivo.
- [CP 307ter] no formalizado: fraude en la obtención de prestaciones de la Seguridad Social, por el
  mismo motivo.
- [CP 309] no formalizado: el texto consolidado lo reproduce como «(Derogado)» (LO 7/2012), de modo
  que no hay regla que formalizar.
- [CP 305.1] no formalizado: la cláusula «por acción u omisión» no añade un supuesto típico, sino que
  cierra la discusión sobre la comisión omisiva; no hay resultado que comprobar porque ninguna
  conducta del precepto se excluye por el modo de comisión.
- [CP 308.6] no formalizado: el efecto del reintegro sobre «las posibles falsedades instrumentales»
  recae sobre delitos del Título XVIII, fuera de este Título; el módulo formaliza el reintegro y su
  efecto sobre el delito del art. 308, no sobre esos otros delitos.
- [CP 310bis] no formalizado: la remisión a «las penas recogidas en las letras b), c), d), e) y g) del
  apartado 7 del artículo 33» exige el texto del Libro I, que no está en `fuentes/`; se formaliza la
  multa (letras a) a c) del propio artículo) y la pérdida de subvenciones, y la prohibición para
  contratar como facultad.

Simplificaciones:

* Los importes se manejan en céntimos de euro con `Centimos` y `euros` de `LeyEspanola.LGT.Tipos`, y
  las comparaciones con los umbrales son estrictas (`umbral < cuantía`), como el texto («exceda de»,
  «superior a»).
  Caso: 120.000 € justos no son delito contra la Hacienda estatal y 120.001 € sí.
  Fuente: art. 305.1 del Código Penal (BOE-A-1995-25444), «exceda de ciento veinte mil euros».
* El tributo se identifica con un número (`Tributo := Nat`): el Código no enumera tributos y la regla
  del art. 305.2 solo pide computar «por tributo». En los supuestos de la letra b) del mismo apartado
  el identificador es el del concepto liquidable, de modo que dos conceptos de un mismo impuesto no se
  suman.
  Caso: el ITP y AJD grava tres conceptos (transmisiones patrimoniales onerosas, operaciones
  societarias y actos jurídicos documentados): se modelan como los tributos 1, 2 y 3, y dos
  liquidaciones de 80.000 € en dos de ellos no alcanzan el umbral.
  Fuente: art. 305.2, letra b), del Código Penal, que refiere la cuantía «a cada uno de los distintos
  conceptos por los que un hecho imponible sea susceptible de liquidación», y art. 1.1 del texto
  refundido de la Ley del Impuesto sobre Transmisiones Patrimoniales y Actos Jurídicos Documentados
  (RDL 1/1993, `fuentes/es/BOE-A-1993-25359.md`), que enumera esos tres conceptos.
* El período de declaración se reduce a año, mes de inicio y meses que abarca (`Periodo`); el modelo
  no conoce el calendario laboral ni los días inhábiles, que en este Título solo importan para el
  plazo de dos meses, donde se recibe `diasPorMes` como parámetro (30 por defecto).
  Caso: un período trimestral del IVA se representa como `⟨2024, 1, 3⟩` (tres meses desde enero) y el
  año natural como `⟨2024, 1, 12⟩`, sin ningún día concreto.
  Fuente: arts. 305.2 y 305.6 del Código Penal, que hablan de meses y de años naturales sin fijar su
  duración en días.
* La pena se formaliza como un marco (`MarcoPena`) con la prisión en meses y el múltiplo de la multa
  sobre la cuantía defraudada, sin modelar la individualización judicial ni las reglas del art. 66
  del Código Penal. La alternativa entre prisión y multa de los tipos atenuados se guarda en el campo
  `alternativaPrisionOMulta`, y no se elige cuál de las dos penas se impone.
  Caso: el art. 305.1 se representa como prisión de 12 a 60 meses y multa del tanto (1) al séxtuplo
  (6); el art. 305 bis, como prisión de 24 a 72 meses y multa del doble (2) al séxtuplo (6); el tipo
  atenuado del art. 305.3, párrafo segundo, como prisión de 3 a 12 meses «o» multa del tanto (1) al
  triplo (3), sin que `acumulaPrisionYMulta` valga en él.
  Fuente: arts. 305.1, 305 bis.1 y 305.3, párrafo segundo, del Código Penal, con la conjunción «y» en
  los dos primeros y la disyuntiva «o» en el tercero.
* El art. 306 devuelve `none` cuando la conducta está comprendida en el art. 305.3 o en el art. 308,
  que es lo que el propio precepto exceptúa; no dice que no haya delito, sino que no se aplica el
  art. 306 y se califican por el artículo correspondiente. Cada exclusión se aplica a la conducta a la
  que el precepto la anuda y no a las demás.
  Caso: 90.000 € eludidos a la Hacienda de la Unión Europea dan `none` por el art. 306 y tipo atenuado
  por el art. 305.3; los mismos 90.000 € obtenidos falseando las condiciones de la subvención son tipo
  básico por el art. 306, porque esa conducta no lleva salvedad.
  Fuente: art. 306 del Código Penal, «eludiendo, fuera de los casos contemplados en el apartado 3 del
  artículo 305, el pago de cantidades que se deban ingresar o, dando, fuera de los casos contemplados
  en el artículo 308, a los fondos obtenidos una aplicación distinta [...] u obteniendo indebidamente
  fondos falseando las condiciones requeridas para su concesión u ocultando las que la hubieran
  impedido».

Interpretaciones:

* El art. 305 bis.1 encabeza el tipo agravado con «el delito contra la Hacienda Pública» sin decir si
  comprende el tipo atenuado del art. 305.3, párrafo segundo (cuantía entre 10.000 y 100.000 € contra
  la Hacienda de la Unión Europea). Se adopta que no lo comprende, y la bifurcación queda en
  `Criterios.agravanteSobreTipoAtenuado`.
  Caso: 50.000 € contra la Hacienda de la Unión Europea cometidos en el seno de una organización son
  tipo atenuado con la lectura adoptada y agravado con la contraria.
  Fuente: art. 305 bis.1, que habla de «el delito contra la Hacienda Pública» sin distinguir
  cuantías, frente al art. 305.3, párrafo segundo, que castiga esa franja con pena menor de la del
  tipo básico; el art. 305 bis.2 remite a «todas las restantes previsiones» del art. 305, entre ellas
  la del apartado 3.
* El art. 305.2, párrafo segundo, dice que, en el seno de una organización o grupo criminal, el delito
  «será perseguible desde el mismo momento en que se alcance la cantidad fijada en el apartado 1». Se
  adopta que la cifra se computa sumando lo defraudado por el tributo sin esperar al cierre del
  período, que es lo que hace posible perseguir «desde el mismo momento»; la alternativa —meramente
  procesal, con la cuantía todavía por período— queda en
  `Criterios.organizacionAcumulaSinCerrarPeriodo`.
  Caso: tres ejercicios de 45.000 € del mismo tributo cometidos en el seno de una organización: con
  la lectura adoptada se alcanzan 135.000 € y el delito es perseguible desde el tercer ejercicio; con
  la otra lectura ningún ejercicio llega a 120.000 € y no hay delito que perseguir.
  Fuente: art. 305.2, párrafo segundo, del Código Penal, que anticipa la perseguibilidad sin exceptuar
  la regla de cómputo por período de la letra a) del mismo apartado.
* El art. 310, párrafo final, exige que «la cuantía, en más o menos, de los cargos o abonos omitidos o
  falseados exceda, sin compensación aritmética entre ellos, de 240.000 euros por cada ejercicio
  económico». Se adopta que se toma el mayor de los dos lados, sin sumarlos, porque «sin compensación»
  prohíbe netear y sumar ambos lados contaría dos veces la misma operación; la suma queda en
  `Criterios.delitoContableSumaAmbosLados`.
  Caso: cargos omitidos de 200.000 € y abonos omitidos de 200.000 €: con la lectura adoptada no hay
  delito contable (200.000 € < 240.000 €) y con la suma sí (400.000 €).
  Fuente: art. 310, párrafo final, del Código Penal, que habla de «la cuantía, en más o menos, de los
  cargos o abonos» y no de su suma.
* El art. 310 bis, letras a) y b), fija la multa según que «el delito cometido por la persona física
  tenga prevista una pena de prisión de más de dos años» o «de más de cinco años». Se adopta que se
  atiende al máximo del marco penal en abstracto y no a la pena impuesta, porque con la pena impuesta
  una condena de 18 meses por un delito castigado con uno a cinco años dejaría a la persona jurídica
  sin multa, y el precepto presume que la hay; la alternativa queda en
  `Criterios.penaDeLaPersonaFisicaEnAbstracto`.
  Caso: persona física condenada a 18 meses por el art. 305.1: con la lectura adoptada la multa es del
  tanto al doble; con la otra, ninguna.
  Fuente: art. 310 bis, letras a) y b), del Código Penal, que se refieren a la pena «prevista» y no a
  la impuesta, y art. 33.2, que ordena atender a la pena señalada al delito.

Nota: el módulo todavía no está importado desde `LeyEspanola/LGT.lean`, de modo que `lake build
LeyEspanola` no lo compila; se comprueba con `lake env lean LeyEspanola/LGT/DelitosHaciendaPublica.lean`.
-/

namespace LeyEspanola.LGT.DelitosHaciendaPublica

open LeyEspanola.LGT

/-! ## Criterios interpretativos -/

/-- Bifurcaciones interpretativas de este módulo que el texto no resuelve. -/
structure Criterios where
  /-- Art. 305 bis.1: ¿el tipo agravado alcanza al tipo atenuado del art. 305.3, párrafo segundo?
  `false` = no, porque el art. 305 bis.1 habla de «el delito contra la Hacienda Pública» con la
  gravedad del tipo básico (lectura adoptada); `true` = sí, porque el art. 305 bis.2 remite a todas
  las previsiones del art. 305.
  Caso: 50.000 € contra la Hacienda de la Unión Europea en el seno de una organización: con `false`
  son tipo atenuado y con `true`, agravado.
  Fuente: arts. 305 bis.1, 305 bis.2 y 305.3, párrafo segundo, del Código Penal (BOE-A-1995-25444). -/
  agravanteSobreTipoAtenuado : Bool := false

  /-- Art. 305.2, párrafo segundo: en el seno de una organización o grupo criminal, ¿la cantidad se
  computa sumando lo defraudado por el tributo sin esperar al cierre del período (`true`, lectura
  adoptada) o se mantiene el cómputo por período y la regla solo adelanta la perseguibilidad
  (`false`)?
  Caso: tres ejercicios de 45.000 € del mismo tributo: con `true` el delito es perseguible desde el
  tercer ejercicio (135.000 € acumulados) y con `false` no lo es en ninguno.
  Fuente: art. 305.2, párrafo segundo, del Código Penal: «el delito será perseguible desde el mismo
  momento en que se alcance la cantidad fijada en el apartado 1». -/
  organizacionAcumulaSinCerrarPeriodo : Bool := true

  /-- Art. 310, párrafo final: «la cuantía, en más o menos, de los cargos o abonos omitidos o
  falseados [...] sin compensación aritmética entre ellos», ¿es el mayor de los dos lados (`false`,
  lectura adoptada) o su suma (`true`)?
  Caso: cargos de 200.000 € y abonos de 200.000 €: con `false` no hay delito contable y con `true` sí.
  Fuente: art. 310, párrafo final, del Código Penal. -/
  delitoContableSumaAmbosLados : Bool := false

  /-- Art. 310 bis, letras a) y b): «pena de prisión de más de dos años» y «de más de cinco años», ¿se
  refieren al máximo del marco penal en abstracto (`true`, lectura adoptada) o a la pena impuesta a la
  persona física (`false`)?
  Caso: condena de 18 meses por un delito castigado con uno a cinco años: con `true` la multa es del
  tanto al doble y con `false`, ninguna.
  Fuente: art. 310 bis, letras a) y b), y art. 33.2 del Código Penal, que atiende a la pena «señalada
  al delito». -/
  penaDeLaPersonaFisicaEnAbstracto : Bool := true

/-! ## La Hacienda defraudada y los umbrales -/

/-- [CP 305.1] Administraciones defraudadas: la Hacienda estatal, autonómica, foral o local. Se añade
la Hacienda de la Unión Europea, que el art. 305.3 castiga con las mismas penas y otro umbral. -/
inductive Hacienda where
  | estatal
  | autonomica
  | foral
  | local
  /-- [CP 305.3] Hacienda de la Unión Europea. -/
  | unionEuropea
  deriving Repr, DecidableEq, BEq

/-- [CP 305.1], [CP 305.3] Umbral de la cuantía defraudada: 120.000 € contra la Hacienda estatal,
autonómica, foral o local y 100.000 € contra la Hacienda de la Unión Europea. -/
def umbralDelito (h : Hacienda) : Centimos :=
  match h with
  | .estatal | .autonomica | .foral | .local => euros 120000
  | .unionEuropea => euros 100000

/-- [CP 305.3, párrafo segundo] Umbral inferior del tipo atenuado contra la Hacienda de la Unión
Europea: 10.000 €. -/
def umbralTipoAtenuado (h : Hacienda) : Centimos :=
  match h with
  | .estatal | .autonomica | .foral | .local => 0
  | .unionEuropea => euros 10000

/-- [CP 305.3] Solo la Hacienda de la Unión Europea tiene un tipo atenuado entre 10.000 y 100.000 €:
por debajo de su umbral, las demás Haciendas no tienen delito. -/
def tieneBandaAtenuada (h : Hacienda) : Bool :=
  h == .unionEuropea

example : umbralDelito .estatal = euros 120000 := by decide
example : umbralDelito .unionEuropea = euros 100000 := by decide
example : umbralTipoAtenuado .autonomica = 0 := by decide
example : tieneBandaAtenuada .unionEuropea = true := by decide
example : tieneBandaAtenuada .local = false := by decide

/-- [CP 305.1] La cuantía computable excede el umbral del tipo básico. -/
def ExcedeUmbral (h : Hacienda) (c : Centimos) : Prop :=
  umbralDelito h < c

instance (h : Hacienda) (c : Centimos) : Decidable (ExcedeUmbral h c) :=
  inferInstanceAs (Decidable (umbralDelito h < c))

example : ExcedeUmbral .estatal (euros 120001) := by decide
example : ¬ ExcedeUmbral .estatal (euros 120000) := by decide

example : umbralDelito .unionEuropea ≤ umbralDelito .estatal := by decide

/-! ## Calificación -/

/-- Graduación del delito contra la Hacienda Pública en este Título. -/
inductive Calificacion where
  /-- No hay delito. -/
  | noDelictiva
  /-- [CP 305.3, párrafo segundo] Tipo atenuado contra la Hacienda de la Unión Europea. -/
  | atenuada
  /-- [CP 305.1] Tipo básico. -/
  | basica
  /-- [CP 305bis.1] Tipo agravado. -/
  | agravada
  deriving Repr, DecidableEq, BEq

/-- Orden de gravedad de las calificaciones. -/
def Calificacion.rango : Calificacion → Nat
  | .noDelictiva => 0
  | .atenuada => 1
  | .basica => 2
  | .agravada => 3

/-- La más grave de dos calificaciones: la que corresponde al conjunto de defraudaciones acreditadas es
la más grave de las que resulta de cada cuantía computable. -/
def masGrave (a b : Calificacion) : Calificacion :=
  if a.rango ≤ b.rango then b else a

theorem rango_le_masGrave_izquierda (a b : Calificacion) : a.rango ≤ (masGrave a b).rango := by
  unfold masGrave
  split
  · assumption
  · exact Nat.le_refl _

theorem rango_le_masGrave_derecha (a b : Calificacion) : b.rango ≤ (masGrave a b).rango := by
  unfold masGrave
  split
  · exact Nat.le_refl _
  · rename_i h
    omega

example : masGrave .noDelictiva .basica = .basica := by decide
example : masGrave .agravada .basica = .agravada := by decide
example : masGrave .atenuada .atenuada = .atenuada := by decide

/-! ## Las conductas típicas (art. 305.1 y 305.3) -/

/-- [CP 305.1], [CP 305.3] Conductas por las que se defrauda. El art. 305.1 enumera cinco; el art. 305.3
añade dos más, pero estas solo cuando los hechos se cometen contra la Hacienda de la Unión Europea
(«las mismas penas se impondrán a quien cometa las conductas descritas en el apartado 1 y a quien
eluda el pago de cualquier cantidad que deba ingresar o disfrute de manera indebida de un beneficio
obtenido legalmente, cuando los hechos se cometan contra la Hacienda de la Unión Europea»). -/
inductive ConductaFiscal where
  /-- [CP 305.1] Eludir el pago de tributos. -/
  | elusionDeTributos
  /-- [CP 305.1] Eludir el ingreso de cantidades retenidas o que se hubieran debido retener. -/
  | retencionesNoIngresadas
  /-- [CP 305.1] Eludir el ingreso de ingresos a cuenta. -/
  | ingresosACuentaNoIngresados
  /-- [CP 305.1] Obtener indebidamente devoluciones. -/
  | devolucionIndebida
  /-- [CP 305.1] Disfrutar indebidamente de beneficios fiscales. -/
  | beneficioFiscalIndebido
  /-- [CP 305.3] Eludir el pago de cualquier cantidad que deba ingresar; solo contra la Hacienda de la
  Unión Europea. -/
  | elusionDeCualquierCantidadDebida
  /-- [CP 305.3] Disfrutar de manera indebida de un beneficio obtenido legalmente; solo contra la
  Hacienda de la Unión Europea. -/
  | disfruteIndebidoDeBeneficioLegal
  deriving Repr, DecidableEq, BEq

/-- [CP 305.1], [CP 305.3] La conducta es típica frente a la Hacienda defraudada: las cinco del
art. 305.1 lo son frente a todas y las dos del art. 305.3 solo frente a la de la Unión Europea. -/
def conductaTipica (h : Hacienda) (k : ConductaFiscal) : Bool :=
  match k with
  | .elusionDeCualquierCantidadDebida | .disfruteIndebidoDeBeneficioLegal => h == .unionEuropea
  | _ => true

/-- [CP 305.1] Eludir el pago de tributos es típico frente a cualquier Hacienda. -/
example : conductaTipica .estatal .elusionDeTributos = true := by decide

/-- [CP 305.3] Eludir el pago de cualquier cantidad debida solo es típico contra la Hacienda de la
Unión Europea. -/
example : conductaTipica .unionEuropea .elusionDeCualquierCantidadDebida = true := by decide
example : conductaTipica .estatal .elusionDeCualquierCantidadDebida = false := by decide
example : conductaTipica .foral .disfruteIndebidoDeBeneficioLegal = false := by decide

/-- [CP 305.1], [CP 305.3] Las cinco conductas del art. 305.1 son típicas frente a todas las
Haciendas, incluida la de la Unión Europea. -/
theorem lasCincoConductasDel3051SonTipicasEnTodasLasHaciendas (h : Hacienda) :
    conductaTipica h .elusionDeTributos = true ∧
      conductaTipica h .retencionesNoIngresadas = true ∧
      conductaTipica h .ingresosACuentaNoIngresados = true ∧
      conductaTipica h .devolucionIndebida = true ∧
      conductaTipica h .beneficioFiscalIndebido = true := by
  cases h <;> decide

/-! ## La cuantía computable: por tributo y período -/

/-- Período impositivo o de declaración: año natural, mes de inicio y meses que abarca. -/
structure Periodo where
  /-- Año natural en que se devenga el período. -/
  anio : Nat
  /-- Mes de inicio del período (1 = enero). -/
  mesInicio : Nat := 1
  /-- Meses que abarca (12 en los períodos anuales). -/
  meses : Nat := 12
  deriving Repr, DecidableEq, BEq

/-- Identificador del tributo a efectos del cómputo del art. 305.2; en los supuestos de su letra b)
identifica el concepto por el que se liquida el hecho imponible. -/
abbrev Tributo := Nat

/-- [CP 305.1] Una defraudación acreditada: Hacienda defraudada, tributo, período de declaración y
cuantía de la cuota defraudada, de la retención o ingreso a cuenta no ingresado o de la devolución o
beneficio fiscal indebidamente obtenidos o disfrutados. -/
structure Defraudacion where
  /-- Administración defraudada. -/
  hacienda : Hacienda := .estatal
  /-- Tributo o concepto liquidable. -/
  tributo : Tributo := 0
  /-- Período impositivo o de declaración en que se defrauda. -/
  periodo : Periodo := ⟨0, 1, 12⟩
  /-- Cuantía defraudada. -/
  cuantia : Centimos := 0
  /-- [CP 305.1, párrafo segundo] Se presentaron declaraciones o autoliquidaciones: el precepto
  aclara que la mera presentación no excluye la defraudación. -/
  declaracionPresentada : Bool := false
  /-- [CP 305.1], [CP 305.3] Conducta típica por la que se defrauda. -/
  conducta : ConductaFiscal := .elusionDeTributos
  deriving Repr, DecidableEq, BEq

/-- [CP 305.1], [CP 305.3] La defraudación se comete con una conducta típica frente a la Hacienda a la
que se defrauda. -/
def Defraudacion.esTipica (d : Defraudacion) : Bool :=
  conductaTipica d.hacienda d.conducta

/-- [CP 305.2], [CP 305.3] Período al que se refiere la cuantía: el año natural en todo caso para la
Hacienda de la Unión Europea, el año natural para los períodos inferiores a doce meses y el propio
período de declaración en los demás casos. -/
def periodoDeComputoDe (h : Hacienda) (p : Periodo) : Periodo :=
  match h with
  | .estatal | .autonomica | .foral | .local =>
      if p.meses < 12 then ⟨p.anio, 1, 12⟩ else p
  | .unionEuropea => ⟨p.anio, 1, 12⟩

/-- [CP 305.2], [CP 305.3] Período de cómputo de una defraudación acreditada. -/
def periodoDeComputo (d : Defraudacion) : Periodo :=
  periodoDeComputoDe d.hacienda d.periodo

/-- [CP 305.2] Cuantía computable de una defraudación: lo defraudado por ese tributo en su período de
cómputo. Es la base del umbral del art. 305.1 y del de 600.000 € del art. 305 bis.1. Solo computan las
defraudaciones cometidas con una conducta típica frente a esa Hacienda ([CP 305.1], [CP 305.3]). -/
def cuantiaComputable (ds : List Defraudacion) (d : Defraudacion) : Centimos :=
  (ds.filter (fun e => e.esTipica && e.hacienda == d.hacienda && e.tributo == d.tributo &&
      periodoDeComputo e == periodoDeComputo d)).foldl (fun acc e => acc + e.cuantia) 0

/-- [CP 305.1, párrafo segundo] La presentación de declaraciones o autoliquidaciones no altera la
cuantía computable: lo defraudado se computa igual se hayan presentado o no. -/
theorem laDeclaracionNoAlteraLaCuantia (ds : List Defraudacion) (d : Defraudacion) :
    cuantiaComputable ds { d with declaracionPresentada := true } = cuantiaComputable ds d :=
  rfl

/-- [CP 305.2] Un período de doce meses se computa tal cual. -/
example : periodoDeComputo { periodo := ⟨2024, 1, 12⟩ } = ⟨2024, 1, 12⟩ := by decide

/-- [CP 305.2] Un período de tres meses se refiere al año natural. -/
example : periodoDeComputo { periodo := ⟨2024, 4, 3⟩ } = ⟨2024, 1, 12⟩ := by decide

/-- [CP 305.3] Contra la Hacienda de la Unión Europea el cómputo es siempre por año natural, aunque el
período de declaración sea trimestral. -/
example :
    periodoDeComputo { hacienda := .unionEuropea, periodo := ⟨2024, 4, 3⟩ } = ⟨2024, 1, 12⟩ := by
  decide

/-- [CP 305.2] La cuantía se computa por tributo y período: dos trimestres del mismo tributo suman. -/
example :
    cuantiaComputable
      [ { tributo := 1, periodo := ⟨2024, 1, 3⟩, cuantia := euros 70000 },
        { tributo := 1, periodo := ⟨2024, 4, 3⟩, cuantia := euros 70000 } ]
      { tributo := 1, periodo := ⟨2024, 1, 3⟩ } = euros 140000 := by decide

/-- [CP 305.2] Pero los trimestres de años distintos no se suman. -/
example :
    cuantiaComputable
      [ { tributo := 1, periodo := ⟨2023, 1, 3⟩, cuantia := euros 70000 },
        { tributo := 1, periodo := ⟨2024, 4, 3⟩, cuantia := euros 70000 } ]
      { tributo := 1, periodo := ⟨2024, 4, 3⟩ } = euros 70000 := by decide

/-- [CP 305.2] Y los tributos distintos tampoco. -/
example :
    cuantiaComputable
      [ { tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 70000 },
        { tributo := 2, periodo := ⟨2024, 1, 12⟩, cuantia := euros 70000 } ]
      { tributo := 2, periodo := ⟨2024, 1, 12⟩ } = euros 70000 := by decide

/-- [CP 305.1], [CP 305.3] Calificación que corresponde a una cuantía computable: tipo básico si
excede del umbral; tipo atenuado si es de la Unión Europea y excede de 10.000 €. -/
def calificacion (h : Hacienda) (c : Centimos) : Calificacion :=
  if ExcedeUmbral h c then .basica
  else if tieneBandaAtenuada h && decide (umbralTipoAtenuado h < c) then .atenuada
  else .noDelictiva

/-- [CP 305.1], [CP 305.3] El tipo básico es exactamente el exceso del umbral. -/
theorem calificacion_basica_iff (h : Hacienda) (c : Centimos) :
    calificacion h c = .basica ↔ ExcedeUmbral h c := by
  unfold calificacion
  by_cases hlt : ExcedeUmbral h c
  · rw [ite_eq_left hlt]
    exact ⟨fun _ => hlt, fun _ => rfl⟩
  · rw [ite_eq_right hlt]
    constructor
    · intro hc
      split at hc <;> simp at hc
    · intro hc
      exact absurd hc hlt

/-- [CP 305.1] 120.000 € justos no son delito: el texto exige que la cuantía «exceda» de esa cifra. -/
example : calificacion .estatal (euros 120000) = .noDelictiva := by decide

/-- [CP 305.1] Un céntimo por encima del umbral ya es delito. -/
example : calificacion .estatal (euros 120000 + 1) = .basica := by decide

/-- [CP 305.1] Contra las Haciendas autonómica, foral y local el umbral es el mismo. -/
example : calificacion .autonomica (euros 119999) = .noDelictiva := by decide
example : calificacion .foral (euros 120001) = .basica := by decide
example : calificacion .local (euros 120001) = .basica := by decide

/-- [CP 305.3] Contra la Hacienda de la Unión Europea el umbral es de 100.000 €. -/
example : calificacion .unionEuropea (euros 100001) = .basica := by decide

/-- [CP 305.3, párrafo segundo] 100.000 € justos quedan en el tipo atenuado: el texto habla de no
«superar» los cien mil. -/
example : calificacion .unionEuropea (euros 100000) = .atenuada := by decide

/-- [CP 305.3, párrafo segundo] 10.000 € justos ya no son delito. -/
example : calificacion .unionEuropea (euros 10000) = .noDelictiva := by decide

/-- [CP 305.3, párrafo segundo] 10.001 € sí. -/
example : calificacion .unionEuropea (euros 10001) = .atenuada := by decide

/-- [CP 305.1] Para las Haciendas estatal, autonómica, foral y local no hay banda atenuada: 50.000 € no
son delito. -/
example : calificacion .estatal (euros 50000) = .noDelictiva := by decide

/-! ## El tipo agravado del art. 305 bis y la calificación del conjunto -/

/-- [CP 305bis.1] Circunstancias del tipo agravado que no dependen de la cuantía. -/
structure Circunstancias where
  /-- [CP 305bis.1, letra b)] Defraudación cometida en el seno de una organización o de un grupo
  criminal. -/
  organizacionOGrupoCriminal : Bool := false
  /-- [CP 305bis.1, letra c)] Utilización de personas físicas o jurídicas o entes sin personalidad
  interpuestos, negocios o instrumentos fiduciarios o paraísos fiscales o territorios de nula
  tributación que oculte o dificulte la determinación de la identidad del obligado o del responsable,
  de la cuantía defraudada o de su patrimonio. -/
  interposicionOParaisoFiscal : Bool := false
  /-- [CP 305.2, párrafo segundo] Personas o entidades que actúan bajo la apariencia de una actividad
  económica real sin desarrollarla de forma efectiva. -/
  aparienciaDeActividadEconomica : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 305bis.1, letra a)] Umbral del tipo agravado por la cuantía: 600.000 €. -/
def umbralTipoAgravado : Centimos :=
  euros 600000

/-- [CP 305bis.1, letra a)] La cuantía computable excede de 600.000 €. -/
def ExcedeUmbralAgravado (ds : List Defraudacion) (d : Defraudacion) : Prop :=
  umbralTipoAgravado < cuantiaComputable ds d

instance (ds : List Defraudacion) (d : Defraudacion) : Decidable (ExcedeUmbralAgravado ds d) :=
  inferInstanceAs (Decidable (umbralTipoAgravado < cuantiaComputable ds d))

/-- [CP 305bis.1] Concurre alguna de las circunstancias del tipo agravado. La cuantía se computa con
las reglas del art. 305.2, porque el art. 305 bis.2 remite a todas las previsiones del art. 305. -/
def concurreAgravante (ds : List Defraudacion) (d : Defraudacion) (circs : Circunstancias) : Bool :=
  decide (ExcedeUmbralAgravado ds d) || circs.organizacionOGrupoCriminal ||
    circs.interposicionOParaisoFiscal

/-- [CP 305bis.1] Calificación de una cuantía computable con las agravantes del art. 305 bis: el tipo
agravado presupone el delito del art. 305 y no lo sustituye. Una conducta no típica frente a la
Hacienda defraudada no es delito ([CP 305.1], [CP 305.3]). -/
def calificacionAgravada (c : Criterios) (ds : List Defraudacion) (d : Defraudacion)
    (circs : Circunstancias) : Calificacion :=
  if d.esTipica then
    match calificacion d.hacienda (cuantiaComputable ds d) with
    | .basica => if concurreAgravante ds d circs then .agravada else .basica
    | .atenuada =>
        if c.agravanteSobreTipoAtenuado && concurreAgravante ds d circs then .agravada else .atenuada
    | .noDelictiva => .noDelictiva
    | .agravada => .agravada
  else .noDelictiva

/-- [CP 305bis.2] El tipo agravado exige el delito del art. 305: sin cuantía típica no hay agravación,
por muchas circunstancias que concurran. -/
theorem elTipoAgravadoExigeDelito (c : Criterios) (ds : List Defraudacion) (d : Defraudacion)
    (circs : Circunstancias) (h : calificacionAgravada c ds d circs = .agravada) :
    calificacion d.hacienda (cuantiaComputable ds d) ≠ .noDelictiva := by
  intro hno
  unfold calificacionAgravada at h
  split at h
  · rw [hno] at h
    simp at h
  · simp at h

/-- [CP 305.1], [CP 305.3], [CP 305bis.1] Calificación del conjunto de defraudaciones acreditadas: la
más grave de las que resultan de cada cuantía computable. -/
def calificacionDelitoFiscal (ds : List Defraudacion) (circs : Circunstancias := {})
    (c : Criterios := {}) : Calificacion :=
  ds.foldl (fun acc d => masGrave acc (calificacionAgravada c ds d circs)) .noDelictiva

/-- [CP 305bis.1, letra a)] 600.000 € justos son tipo básico, no agravado. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 600000 }]
      = .basica := by decide

/-- [CP 305bis.1, letra a)] Un céntimo más ya es tipo agravado. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩,
         cuantia := euros 600000 + 1 }] = .agravada := by decide

/-- [CP 305bis.1, letra b)] La organización agrava una defraudación de 200.000 €. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 200000 }]
      { organizacionOGrupoCriminal := true } = .agravada := by decide

/-- [CP 305bis.1, letra c)] El paraíso fiscal también. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 200000 }]
      { interposicionOParaisoFiscal := true } = .agravada := by decide

/-- [CP 305bis.1] frente a [CP 305.3]: 50.000 € contra la Hacienda de la Unión Europea en el seno de
una organización son tipo atenuado con la lectura adoptada. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .unionEuropea, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 50000 }]
      { organizacionOGrupoCriminal := true } = .atenuada := by decide

/-- [CP 305bis.1] Y agravado con la lectura contraria del criterio. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .unionEuropea, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 50000 }]
      { organizacionOGrupoCriminal := true } { agravanteSobreTipoAtenuado := true } = .agravada := by
  decide

/-- [CP 305bis.1] Sin cuantía típica la organización no agrava nada: 50.000 € no son delito. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 50000 }]
      { organizacionOGrupoCriminal := true } = .noDelictiva := by decide

/-- [CP 305.3] Una defraudación atípica no suma a la cuantía computable de otra del mismo tributo y
período: 70.000 € típicos más 70.000 € atípicos no llegan al umbral. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 70000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 70000, conducta := .disfruteIndebidoDeBeneficioLegal } ] =
      .noDelictiva := by
  decide

/-- [CP 305.1], [CP 305.3] Las dos conductas del art. 305.3 solo existen contra la Hacienda de la
Unión Europea: 400.000 € eludidos «de cualquier cantidad que deba ingresar» no son delito contra la
Hacienda estatal y sí contra la de la Unión Europea. -/
theorem lasConductasDel3053NoTipificanFueraDeLaUnionEuropea :
    calificacionDelitoFiscal
        [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000, conducta := .elusionDeCualquierCantidadDebida }] =
      .noDelictiva ∧
      calificacionDelitoFiscal
        [{ hacienda := .unionEuropea, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000, conducta := .elusionDeCualquierCantidadDebida }] =
      .basica := by
  decide

/-- [CP 305bis.1] Los 600.000 € se computan con la regla del art. 305.2: 400.000 € en un tributo y
400.000 € en otro no llegan al umbral agravado, aunque sumen 800.000 €. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 },
        { hacienda := .estatal, tributo := 2, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 } ]
      = .basica := by decide

/-- [CP 305bis.1] Y 700.000 € en un solo tributo y período sí. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 700000 } ]
      = .agravada := by decide

/-! ## Casos del cómputo por tributo y período (art. 305.2) -/

/-- [CP 305.2] Dos defraudaciones de 100.000 € a tributos distintos en el mismo período no alcanzan el
umbral: la cuantía se computa por tributo. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 100000 },
        { hacienda := .estatal, tributo := 2, periodo := ⟨2024, 1, 12⟩, cuantia := euros 100000 } ]
      = .noDelictiva := by decide

/-- [CP 305.2] Las mismas dos cuantías en el mismo tributo y período sí son delito: 200.000 €. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 100000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 100000 } ]
      = .basica := by decide

/-- [CP 305.2] Períodos anuales distintos no se suman: 100.000 € en 2023 y 100.000 € en 2024 no son
delito. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2023, 1, 12⟩, cuantia := euros 100000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 100000 } ]
      = .noDelictiva := by decide

/-- [CP 305.2] Los períodos inferiores a doce meses se refieren al año natural: cuatro trimestres de
31.000 € son 124.000 € y sí son delito. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 3⟩, cuantia := euros 31000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 4, 3⟩, cuantia := euros 31000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 7, 3⟩, cuantia := euros 31000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 10, 3⟩, cuantia := euros 31000 } ]
      = .basica := by decide

/-- [CP 305.2] Cuatro trimestres de 30.000 € son 120.000 € justos y no son delito. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 3⟩, cuantia := euros 30000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 4, 3⟩, cuantia := euros 30000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 7, 3⟩, cuantia := euros 30000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 10, 3⟩, cuantia := euros 30000 } ]
      = .noDelictiva := by decide

/-- [CP 305.3] Contra la Hacienda de la Unión Europea el año natural es el cómputo aunque el período
sea trimestral: tres trimestres de 40.000 € son 120.000 € y exceden de 100.000 €. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .unionEuropea, tributo := 1, periodo := ⟨2024, 1, 3⟩, cuantia := euros 40000 },
        { hacienda := .unionEuropea, tributo := 1, periodo := ⟨2024, 4, 3⟩, cuantia := euros 40000 },
        { hacienda := .unionEuropea, tributo := 1, periodo := ⟨2024, 7, 3⟩, cuantia := euros 40000 } ]
      = .basica := by decide

/-- [CP 305.3] Las mismas tres cuantías contra la Hacienda estatal no llegan a 120.000 €. -/
example :
    calificacionDelitoFiscal
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 3⟩, cuantia := euros 40000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 4, 3⟩, cuantia := euros 40000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 7, 3⟩, cuantia := euros 40000 } ]
      = .noDelictiva := by decide

/-- [CP 305.1] La presentación de la autoliquidación no excluye la defraudación: los mismos 200.000 €
declarados son delito. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 200000,
         declaracionPresentada := true }] = .basica := by decide

/-- [CP 305.1] Y sin declaración, también: la presentación no cambia la calificación. -/
example :
    calificacionDelitoFiscal
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 200000,
         declaracionPresentada := false }] = .basica := by decide

/-! ## La anticipación de la perseguibilidad del art. 305.2 -/

/-- [CP 305.2, párrafo segundo] Cuantía defraudada acumulada por tributo, sin cerrar el período: la que
permite perseguir «desde el mismo momento en que se alcance la cantidad». -/
def cuantiaAcumulada (ds : List Defraudacion) (d : Defraudacion) : Centimos :=
  (ds.filter (fun e => e.esTipica && e.hacienda == d.hacienda && e.tributo == d.tributo)).foldl
    (fun acc e => acc + e.cuantia) 0

/-- [CP 305.2, párrafo segundo] Cuantía con la que se decide la perseguibilidad: acumulada si se adopta
la lectura que anticipa el cómputo, por período si no. -/
def cuantiaParaLaPersecucion (ds : List Defraudacion) (d : Defraudacion)
    (c : Criterios) : Centimos :=
  if c.organizacionAcumulaSinCerrarPeriodo then cuantiaAcumulada ds d
  else cuantiaComputable ds d

/-- [CP 305.2, párrafo segundo] En el seno de una organización o grupo criminal, o bajo apariencia de
actividad económica, el delito es perseguible desde que se alcanza la cantidad del apartado 1. -/
def perseguibleDesdeQueSeAlcanza (ds : List Defraudacion) (circs : Circunstancias)
    (c : Criterios := {}) : Bool :=
  (circs.organizacionOGrupoCriminal || circs.aparienciaDeActividadEconomica) &&
    ds.any (fun d => decide (ExcedeUmbral d.hacienda (cuantiaParaLaPersecucion ds d c)))

/-- [CP 305.2, párrafo segundo] Sin organización ni apariencia de actividad económica no hay
persecución anticipada: el párrafo segundo no adelanta la cuantía. -/
theorem sinOrganizacionNoHayPersecucionAnticipada (ds : List Defraudacion) (c : Criterios) :
    perseguibleDesdeQueSeAlcanza ds {} c = false := by
  unfold perseguibleDesdeQueSeAlcanza
  simp

/-- [CP 305.2, párrafo segundo] Tres ejercicios de 45.000 € del mismo tributo cometidos en el seno de
una organización alcanzan la cantidad del apartado 1 y el delito es perseguible. -/
example :
    perseguibleDesdeQueSeAlcanza
      [ { tributo := 1, periodo := ⟨2022, 1, 12⟩, cuantia := euros 45000 },
        { tributo := 1, periodo := ⟨2023, 1, 12⟩, cuantia := euros 45000 },
        { tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 45000 } ]
      { organizacionOGrupoCriminal := true } = true := by decide

/-- [CP 305.2, párrafo segundo] Con la lectura contraria, ningún ejercicio llega al umbral y no hay
persecución. -/
example :
    perseguibleDesdeQueSeAlcanza
      [ { tributo := 1, periodo := ⟨2022, 1, 12⟩, cuantia := euros 45000 },
        { tributo := 1, periodo := ⟨2023, 1, 12⟩, cuantia := euros 45000 },
        { tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 45000 } ]
      { organizacionOGrupoCriminal := true } { organizacionAcumulaSinCerrarPeriodo := false } =
      false := by decide

/-- [CP 305.2, párrafo segundo] La apariencia de actividad económica produce el mismo efecto que la
organización. -/
example :
    perseguibleDesdeQueSeAlcanza
      [ { tributo := 1, periodo := ⟨2022, 1, 12⟩, cuantia := euros 60000 },
        { tributo := 1, periodo := ⟨2023, 1, 12⟩, cuantia := euros 60000 },
        { tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 60000 } ]
      { aparienciaDeActividadEconomica := true } = true := by decide

/-! ## La regularización espontánea (art. 305.4) -/

/-- [CP 305.4] Datos de la regularización de la situación tributaria. El precepto no regulariza «la
situación» en abstracto: ciñe sus efectos a «las deudas tributarias objeto de la regularización», de
modo que la deuda regularizada se identifica por Hacienda, tributo o concepto liquidable y período. -/
structure Regularizacion where
  /-- Completo reconocimiento y pago de la deuda tributaria. -/
  reconocimientoYPagoCompleto : Bool := false
  /-- Hacienda a la que se debe la deuda regularizada. -/
  hacienda : Hacienda := .estatal
  /-- [CP 305.2, letra b)] Tributo o concepto liquidable de la deuda regularizada. -/
  tributo : Tributo := 0
  /-- Período de la deuda regularizada, con el cómputo del art. 305.2. -/
  periodo : Periodo := ⟨0, 1, 12⟩
  /-- La Administración Tributaria ya notificó el inicio de actuaciones de comprobación o
  investigación tendentes a la determinación de las deudas objeto de regularización. -/
  notificadoInicioDeActuaciones : Bool := false
  /-- El Ministerio Fiscal, el Abogado del Estado o el representante procesal de la Administración
  autonómica, foral o local ya interpuso querella o denuncia. -/
  querellaODenuncia : Bool := false
  /-- El Ministerio Fiscal o el Juez de Instrucción ya realizaron actuaciones que permiten tener
  conocimiento formal de la iniciación de diligencias. -/
  conocimientoFormalDeDiligencias : Bool := false
  /-- [CP 305.4, párrafo segundo] Se satisface la deuda una vez prescrito el derecho de la
  Administración a su determinación en vía administrativa. -/
  derechoPrescrito : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 305.4] La regularización es tempestiva si el pago se hace antes de la notificación del inicio
de actuaciones y, si no las hubo, antes de la querella o denuncia o del conocimiento formal de las
diligencias. -/
def regularizacionTempestiva (r : Regularizacion) : Bool :=
  !r.notificadoInicioDeActuaciones && !r.querellaODenuncia && !r.conocimientoFormalDeDiligencias

/-- [CP 305.4] La regularización excluye la pena si es completa y tempestiva, y también si se paga una
vez prescrito el derecho a determinar la deuda (párrafo segundo). -/
def eximeRegularizacion (r : Regularizacion) : Bool :=
  r.reconocimientoYPagoCompleto && (regularizacionTempestiva r || r.derechoPrescrito)

/-- [CP 305.4] La situación tributaria está regularizada en los términos del precepto. -/
def EximeRegularizacion (r : Regularizacion) : Prop :=
  eximeRegularizacion r = true

instance (r : Regularizacion) : Decidable (EximeRegularizacion r) :=
  inferInstanceAs (Decidable (eximeRegularizacion r = true))

/-- [CP 305.4] El completo reconocimiento y pago antes de cualquier actuación excluye la pena. -/
example : EximeRegularizacion { reconocimientoYPagoCompleto := true } := by decide

/-- [CP 305.4] Notificado el inicio de actuaciones, la regularización ya no excluye la pena. -/
example :
    ¬ (EximeRegularizacion { reconocimientoYPagoCompleto := true, notificadoInicioDeActuaciones := true }) := by
  decide

/-- [CP 305.4] Tampoco si ya se interpuso querella o denuncia. -/
example :
    ¬ (EximeRegularizacion { reconocimientoYPagoCompleto := true, querellaODenuncia := true }) :=
  by decide

/-- [CP 305.4] Tampoco si hay conocimiento formal de las diligencias. -/
example :
    ¬ (EximeRegularizacion { reconocimientoYPagoCompleto := true, conocimientoFormalDeDiligencias := true }) := by
  decide

/-- [CP 305.4, párrafo segundo] El pago de una deuda ya prescrita también regulariza. -/
example :
    EximeRegularizacion { reconocimientoYPagoCompleto := true, derechoPrescrito := true } := by decide

/-- [CP 305.4] Regularizar exige reconocer y pagar la deuda completa. -/
theorem elPagoSinReconocimientoNoRegulariza (r : Regularizacion)
    (h : r.reconocimientoYPagoCompleto = false) : eximeRegularizacion r = false := by
  unfold eximeRegularizacion
  simp [h]

/-- [CP 305.4] La regularización completa y tempestiva excluye la pena. -/
theorem laRegularizacionCompletaExime (r : Regularizacion)
    (hcompleto : r.reconocimientoYPagoCompleto = true)
    (htempestiva : regularizacionTempestiva r = true) : eximeRegularizacion r = true := by
  unfold eximeRegularizacion
  simp [hcompleto, htempestiva]

/-- [CP 305.4] La deuda regularizada es la de esta defraudación: misma Hacienda, mismo tributo o
concepto liquidable y mismo período de cómputo del art. 305.2. -/
def Regularizacion.esLaDeudaDe (r : Regularizacion) (d : Defraudacion) : Bool :=
  r.hacienda == d.hacienda && r.tributo == d.tributo &&
    periodoDeComputoDe r.hacienda r.periodo == periodoDeComputo d

/-- [CP 305.4] Defraudaciones que la regularización no alcanza y siguen calificándose: se excluye solo
la deuda regularizada, y solo si la regularización es completa y tempestiva. -/
def deudasNoRegularizadas (ds : List Defraudacion) (r : Regularizacion) : List Defraudacion :=
  if eximeRegularizacion r then ds.filter (fun d => !r.esLaDeudaDe d) else ds

/-- [CP 305.4] Caso de una sola deuda: o la regularización alcanza a esa deuda o la defraudación se
califica como si no hubiera habido regularización. -/
theorem deudasNoRegularizadas_de_unaDeuda (r : Regularizacion) (d : Defraudacion)
    (hex : eximeRegularizacion r = true) :
    deudasNoRegularizadas [d] r = if r.esLaDeudaDe d then [] else [d] := by
  unfold deudasNoRegularizadas
  rw [ite_eq_left hex]
  cases h : r.esLaDeudaDe d <;> simp [h]

/-- [CP 305.1], [CP 305.4], [CP 305bis.2] Calificación una vez valorada la regularización: la
regularización del art. 305.4 excluye la pena del tipo básico ([CP 305.1]) y también la del agravado,
porque el art. 305 bis.2 remite a todas las restantes previsiones del art. 305. Lo hace solo respecto
de la deuda regularizada: «la deuda tributaria objeto de regularización». -/
def calificacionConRegularizacion (ds : List Defraudacion) (r : Regularizacion)
    (circs : Circunstancias := {}) (c : Criterios := {}) : Calificacion :=
  calificacionDelitoFiscal (deudasNoRegularizadas ds r) circs c

/-- [CP 305.1] 500.000 € defraudados en el seno de una organización son tipo agravado. -/
example :
    calificacionConRegularizacion
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 500000 }] {}
      { organizacionOGrupoCriminal := true } = .agravada := by decide

/-- [CP 305.4] Los mismos hechos, regularizados antes de cualquier actuación, quedan sin pena. -/
example :
    calificacionConRegularizacion
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 500000 }]
      { reconocimientoYPagoCompleto := true, hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩ }
      { organizacionOGrupoCriminal := true } = .noDelictiva := by decide

/-- [CP 305.4] Regularizados después de la querella, siguen siendo tipo agravado. -/
example :
    calificacionConRegularizacion
      [{ hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 500000 }]
      { reconocimientoYPagoCompleto := true, hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩,
        querellaODenuncia := true }
      { organizacionOGrupoCriminal := true } = .agravada := by decide

/-- [CP 305.4] Regularizar el IRPF no exime el delito en el IVA: con el tributo 1 (IRPF) regularizado y
400.000 € defraudados en los tributos 1 y 2 (IRPF e IVA), la defraudación del IVA sigue siendo tipo
básico. -/
example :
    calificacionConRegularizacion
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 },
        { hacienda := .estatal, tributo := 2, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 } ]
      { reconocimientoYPagoCompleto := true, hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩ } =
      .basica := by decide

/-- [CP 305.4] Y al revés: regularizado el tributo 2 (IVA), el delito del tributo 1 (IRPF) sigue en
pie. -/
example :
    calificacionConRegularizacion
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 },
        { hacienda := .estatal, tributo := 2, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 } ]
      { reconocimientoYPagoCompleto := true, hacienda := .estatal, tributo := 2, periodo := ⟨2024, 1, 12⟩ } =
      .basica := by decide

/-- [CP 305.4] Tampoco alcanza a otro período: regularizado el ejercicio 2023, el de 2024 sigue siendo
delito. -/
example :
    calificacionConRegularizacion
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 },
        { hacienda := .estatal, tributo := 1, periodo := ⟨2023, 1, 12⟩, cuantia := euros 400000 } ]
      { reconocimientoYPagoCompleto := true, hacienda := .estatal, tributo := 1, periodo := ⟨2023, 1, 12⟩ } =
      .basica := by decide

/-- [CP 305.4] Ni a otra Hacienda: regularizado el tributo ante la Hacienda estatal, la defraudación a
la Hacienda foral sigue siendo delito. -/
example :
    calificacionConRegularizacion
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 },
        { hacienda := .foral, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 } ]
      { reconocimientoYPagoCompleto := true, hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩ } =
      .basica := by decide

/-- [CP 305.4] Regularizada una sola de las tres deudas acreditadas, las otras dos siguen siendo tipo
básico. -/
example :
    calificacionConRegularizacion
      [ { hacienda := .estatal, tributo := 1, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 },
        { hacienda := .estatal, tributo := 2, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 },
        { hacienda := .estatal, tributo := 3, periodo := ⟨2024, 1, 12⟩, cuantia := euros 400000 } ]
      { reconocimientoYPagoCompleto := true, hacienda := .estatal, tributo := 2, periodo := ⟨2024, 1, 12⟩ } =
      .basica := by decide

/-- [CP 305.1], [CP 305bis.2], [CP 305.4] Regularizada la deuda imputada, el tipo agravado también queda
sin pena: el art. 305 bis.2 remite a todas las restantes previsiones del art. 305. -/
theorem laRegularizacionExcluyeTambienElTipoAgravado (d : Defraudacion) (r : Regularizacion)
    (circs : Circunstancias) (c : Criterios) (hex : eximeRegularizacion r = true)
    (hdeuda : r.esLaDeudaDe d = true) :
    calificacionConRegularizacion [d] r circs c = .noDelictiva := by
  unfold calificacionConRegularizacion
  rw [deudasNoRegularizadas_de_unaDeuda r d hex, hdeuda]
  rfl

/-- [CP 305.4] La regularización de una deuda ajena no altera la calificación de esta: cada deuda se
califica por separado. -/
theorem laRegularizacionAjenaNoAlteraLaCalificacion (d : Defraudacion) (r : Regularizacion)
    (circs : Circunstancias) (c : Criterios) (hex : eximeRegularizacion r = true)
    (hajena : r.esLaDeudaDe d = false) :
    calificacionConRegularizacion [d] r circs c = calificacionDelitoFiscal [d] circs c := by
  unfold calificacionConRegularizacion
  rw [deudasNoRegularizadas_de_unaDeuda r d hex, hajena]
  rfl

/-! ## La liquidación separada y el cobro (art. 305.5) -/

/-- [CP 305.5] Actuación de la Administración Tributaria con indicios de delito contra la Hacienda
Pública. -/
structure IndiciosDeDelito where
  /-- La Administración liquida por separado los conceptos y cuantías vinculados y no vinculados con el
  posible delito. -/
  liquidacionSeparada : Bool := false
  /-- El juez acuerda, de oficio o a instancia de parte, la suspensión de las actuaciones de
  ejecución. -/
  suspensionJudicial : Bool := false
  /-- Se prestó garantía para la suspensión. -/
  garantiaPrestada : Bool := false
  /-- La ejecución podría ocasionar daños irreparables o de muy difícil reparación. -/
  daniosIrreparables : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 305.5] La liquidación de los conceptos vinculados con el posible delito se ajusta a lo que se
decida en el proceso penal. -/
def liquidacionVinculadaAlProcesoPenal (i : IndiciosDeDelito) : Bool :=
  i.liquidacionSeparada

/-- [CP 305.5] El procedimiento penal no paraliza el cobro salvo suspensión judicial, que exige
garantía salvo dispensa total o parcial por daños irreparables. -/
def cobroParalizado (i : IndiciosDeDelito) : Bool :=
  i.suspensionJudicial && (i.garantiaPrestada || i.daniosIrreparables)

/-- [CP 305.5] Sin suspensión judicial, el proceso penal no paraliza el cobro. -/
theorem elProcesoPenalNoParalizaElCobro (garantia daniosIrreparables liquidacion : Bool) :
    cobroParalizado ({ liquidacionSeparada := liquidacion, suspensionJudicial := false, garantiaPrestada := garantia, daniosIrreparables := daniosIrreparables } : IndiciosDeDelito) = false := by
  unfold cobroParalizado
  simp

/-- [CP 305.5] La suspensión exige garantía. -/
example : cobroParalizado { suspensionJudicial := true } = false := by decide

/-- [CP 305.5] Prestada la garantía, el cobro se paraliza. -/
example : cobroParalizado { suspensionJudicial := true, garantiaPrestada := true } = true := by decide

/-- [CP 305.5] Sin garantía solo cabe la dispensa si la ejecución puede causar daños irreparables. -/
example :
    cobroParalizado { suspensionJudicial := true, daniosIrreparables := true } = true := by decide

/-- [CP 305.5] Con indicios y liquidación separada, la liquidación vinculada se ajusta al proceso
penal. -/
example : liquidacionVinculadaAlProcesoPenal { liquidacionSeparada := true } = true := by decide
example : liquidacionVinculadaAlProcesoPenal {} = false := by decide

/-- [CP 305.5, párrafo segundo] La liquidación de los conceptos y cuantías no vinculados con el posible
delito sigue la tramitación ordinaria y se sujeta al régimen de recursos propio de toda liquidación
tributaria; la vinculada, no. -/
def tramitacionOrdinariaConRecursos (vinculadaAlPosibleDelito : Bool) : Bool :=
  !vinculadaAlPosibleDelito

/-- [CP 305.5, párrafo segundo] La liquidación no vinculada con el posible delito se tramita y se
recurre como cualquier liquidación tributaria. -/
example : tramitacionOrdinariaConRecursos false = true := by decide

/-- [CP 305.5, párrafo segundo] La vinculada con el posible delito sigue la tramitación que fije la
normativa tributaria y se ajusta al proceso penal: no la ordinaria. -/
example : tramitacionOrdinariaConRecursos true = false := by decide

/-- [CP 305.5, párrafo segundo] Las dos liquidaciones de la liquidación separada no comparten régimen:
la no vinculada va por la tramitación ordinaria y la vinculada se ajusta al proceso penal. -/
theorem lasDosLiquidacionesNoCompartenRegimen :
    tramitacionOrdinariaConRecursos false = true ∧ liquidacionVinculadaAlProcesoPenal { liquidacionSeparada := true } = true := by
  decide

/-! ## El pago en dos meses y la rebaja de la pena (art. 305.6) -/

/-- [CP 305.6] Pago de la deuda y reconocimiento judicial de los hechos antes de que transcurran dos
meses desde la citación judicial como imputado, o colaboración activa de otro partícipe. -/
structure PagoYReconocimiento where
  /-- Se satisface la deuda tributaria. -/
  satisfaceLaDeuda : Bool := false
  /-- Se reconocen judicialmente los hechos. -/
  reconoceJudicialmenteLosHechos : Bool := false
  /-- Días transcurridos desde la citación judicial como imputado. -/
  diasDesdeLaCitacion : Nat := 0
  /-- [CP 305.6, segundo inciso] Un partícipe distinto del obligado o del autor colabora activamente
  para la obtención de pruebas decisivas, el completo esclarecimiento de los hechos o la averiguación
  del patrimonio. -/
  colaboraActivamente : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 305.6] Días que duran los dos meses del plazo, con la equivalencia mes/día recibida como
parámetro (30 por defecto). -/
def diasDeDosMeses (diasPorMes : Nat := 30) : Nat :=
  2 * diasPorMes

/-- [CP 305.6] Procede la pena inferior en uno o dos grados si, antes de que transcurran dos meses
desde la citación judicial como imputado, se satisface la deuda y se reconocen judicialmente los
hechos, o si otro partícipe colabora activamente. -/
def procedeAtenuante (p : PagoYReconocimiento) (diasPorMes : Nat := 30) : Bool :=
  (p.satisfaceLaDeuda && p.reconoceJudicialmenteLosHechos &&
      decide (p.diasDesdeLaCitacion ≤ diasDeDosMeses diasPorMes)) || p.colaboraActivamente

/-- [CP 305.6] Concurren los presupuestos de la rebaja de la pena. -/
def ProcedeAtenuante (p : PagoYReconocimiento) (diasPorMes : Nat := 30) : Prop :=
  procedeAtenuante p diasPorMes = true

instance (p : PagoYReconocimiento) (diasPorMes : Nat) : Decidable (ProcedeAtenuante p diasPorMes) :=
  inferInstanceAs (Decidable (procedeAtenuante p diasPorMes = true))

/-- [CP 305.6] Grados en que se rebaja la pena. -/
inductive Rebaja where
  /-- Sin rebaja. -/
  | ninguno
  /-- Pena inferior en un grado. -/
  | unGrado
  /-- Pena inferior en dos grados. -/
  | dosGrados
  deriving Repr, DecidableEq, BEq

/-- [CP 305.6] La rebaja es de uno o dos grados; el precepto no excluye el delito. -/
def rebaja (p : PagoYReconocimiento) (dosGrados : Bool := false)
    (diasPorMes : Nat := 30) : Rebaja :=
  if procedeAtenuante p diasPorMes then (if dosGrados then .dosGrados else .unGrado)
  else .ninguno

/-- [CP 305.6] Pagar y reconocer el día 60 desde la citación entra en el plazo. -/
example :
    ProcedeAtenuante { satisfaceLaDeuda := true, reconoceJudicialmenteLosHechos := true, diasDesdeLaCitacion := 60 } := by
  decide

/-- [CP 305.6] El día 61 ya no. -/
example :
    ¬ (ProcedeAtenuante { satisfaceLaDeuda := true, reconoceJudicialmenteLosHechos := true, diasDesdeLaCitacion := 61 }) := by
  decide

/-- [CP 305.6] El pago sin reconocimiento judicial no atenúa. -/
example :
    ¬ (ProcedeAtenuante { satisfaceLaDeuda := true, diasDesdeLaCitacion := 10 }) := by decide

/-- [CP 305.6] El reconocimiento sin pago tampoco. -/
example :
    ¬ (ProcedeAtenuante { reconoceJudicialmenteLosHechos := true, diasDesdeLaCitacion := 10 }) := by
  decide

/-- [CP 305.6] La colaboración activa de otro partícipe atenúa aunque no pague ni reconozca. -/
example : ProcedeAtenuante { colaboraActivamente := true, diasDesdeLaCitacion := 400 } := by decide

/-- [CP 305.6] El pago sin reconocimiento no atenúa, sea cual sea el día. -/
theorem elPagoSinReconocimientoNoAtenua (dias diasPorMes : Nat) :
    procedeAtenuante { satisfaceLaDeuda := true, diasDesdeLaCitacion := dias } diasPorMes = false := by
  unfold procedeAtenuante
  simp

/-- [CP 305.6] La rebaja nunca excluye el delito: si procede, lo que hay es una pena inferior en uno o
dos grados. -/
theorem laRebajaNoExime (p : PagoYReconocimiento) (dosGrados : Bool) (diasPorMes : Nat)
    (h : rebaja p dosGrados diasPorMes ≠ .ninguno) : procedeAtenuante p diasPorMes = true := by
  unfold rebaja at h
  split at h
  · assumption
  · exact absurd rfl h

/-- [CP 305.4] frente a [CP 305.6]: el pago posterior a la querella ya no regulariza, pero el mismo pago
tras la citación judicial sigue atenuando. -/
theorem pagoTrasLaQuerellaAtenuaPeroNoRegulariza :
    eximeRegularizacion { reconocimientoYPagoCompleto := true, querellaODenuncia := true } = false ∧
      procedeAtenuante { satisfaceLaDeuda := true, reconoceJudicialmenteLosHechos := true, diasDesdeLaCitacion := 10 } = true := by
  decide

/-- [CP 305.6] Dos meses son 60 días con la equivalencia por defecto y 62 con meses de 31 días. -/
example : diasDeDosMeses = 60 := by decide
example : diasDeDosMeses 31 = 62 := by decide

/-! ## La responsabilidad civil (art. 305.7) -/

/-- [CP 305.7] Vía de ejecución de la multa y de la responsabilidad civil. -/
inductive ViaDeEjecucion where
  /-- Procedimiento administrativo de apremio, con el auxilio de la Administración Tributaria. -/
  | apremioAdministrativo
  deriving Repr, DecidableEq, BEq

/-- [CP 305.7] Responsabilidad civil del delito fiscal: comprende el importe de la deuda tributaria que
la Administración no haya liquidado por prescripción u otra causa legal, con sus intereses de demora. -/
structure ResponsabilidadCivil where
  /-- Deuda tributaria liquidada por la Administración. -/
  deudaLiquidada : Centimos := 0
  /-- Deuda no liquidada por prescripción u otra causa legal. -/
  deudaNoLiquidadaPorPrescripcion : Centimos := 0
  /-- Intereses de demora de la deuda. -/
  interesesDeDemora : Centimos := 0
  /-- Vía de ejecución. -/
  via : ViaDeEjecucion := .apremioAdministrativo
  deriving Repr, DecidableEq, BEq

/-- [CP 305.7] Importe de la responsabilidad civil: la deuda liquidada, la no liquidada por prescripción
y los intereses de demora. -/
def ResponsabilidadCivil.importe (r : ResponsabilidadCivil) : Centimos :=
  r.deudaLiquidada + r.deudaNoLiquidadaPorPrescripcion + r.interesesDeDemora

/-- [CP 305.7] La deuda prescrita entra en la responsabilidad civil: lo que la Administración no puede
liquidar se exige en el proceso penal. -/
theorem laDeudaPrescritaEntraEnLaResponsabilidadCivil (deuda prescrita : Centimos)
    (h : 0 < prescrita) :
    ResponsabilidadCivil.importe { deudaLiquidada := deuda } <
      ResponsabilidadCivil.importe { deudaLiquidada := deuda, deudaNoLiquidadaPorPrescripcion := prescrita } := by
  unfold ResponsabilidadCivil.importe
  simp
  omega

/-- [CP 305.7] La multa y la responsabilidad civil se ejecutan por el procedimiento administrativo de
apremio. -/
theorem laEjecucionEsPorApremio (r : ResponsabilidadCivil) :
    r.via = ViaDeEjecucion.apremioAdministrativo := by
  cases r
  rfl

/-- [CP 305.7] 200.000 € de deuda prescrita más 20.000 € de intereses: la responsabilidad civil
comprende ambas. -/
example :
    ResponsabilidadCivil.importe { deudaNoLiquidadaPorPrescripcion := euros 200000, interesesDeDemora := euros 20000 } = euros 220000 := by
  decide

/-! ## El fraude a los presupuestos generales de la Unión Europea (art. 306) -/

/-- [CP 306] Conductas típicas contra los presupuestos generales de la Unión Europea u otros
administrados por ella. -/
inductive ConductaFondosUE where
  /-- Eludir el pago de cantidades que se deban ingresar. -/
  | elusionDeIngreso
  /-- Dar a los fondos obtenidos una aplicación distinta de aquella a que estaban destinados. -/
  | aplicacionDistintaALaPrevista
  /-- Obtener indebidamente fondos falseando las condiciones o ocultando las que lo hubieran
  impedido. -/
  | obtencionFalseandoLasCondiciones
  deriving Repr, DecidableEq, BEq

/-- [CP 306] Hechos del art. 306: conducta, cuantía defraudada o aplicada indebidamente y exclusión de
los supuestos de los arts. 305.3 y 308, que el propio precepto exceptúa. Las dos exclusiones no valen
para todas las conductas: «eludiendo, fuera de los casos contemplados en el apartado 3 del artículo
305, el pago de cantidades que se deban ingresar o, dando, fuera de los casos contemplados en el
artículo 308, a los fondos obtenidos una aplicación distinta»; la obtención de fondos falseando las
condiciones no lleva exclusión alguna. -/
structure FraudeFondosUE where
  /-- Conducta típica. -/
  conducta : ConductaFondosUE := .elusionDeIngreso
  /-- Cuantía defraudada o aplicada indebidamente. -/
  cuantia : Centimos := 0
  /-- La elusión del pago no está comprendida en el art. 305.3 (Hacienda de la Unión Europea). -/
  fueraDe3053 : Bool := true
  /-- La aplicación distinta no está comprendida en el art. 308 (subvenciones). -/
  fueraDe308 : Bool := true
  deriving Repr, DecidableEq, BEq

/-- [CP 306] La conducta queda fuera del art. 306 por estar comprendida en el art. 305.3 o en el
art. 308, cada exclusión en la conducta a la que el precepto la anuda. -/
def FraudeFondosUE.excluidoPorOtroPrecepto (f : FraudeFondosUE) : Bool :=
  match f.conducta with
  | .elusionDeIngreso => !f.fueraDe3053
  | .aplicacionDistintaALaPrevista => !f.fueraDe308
  | .obtencionFalseandoLasCondiciones => false

/-- [CP 306] Umbral del tipo básico del art. 306: 50.000 €. -/
def umbral306 : Centimos :=
  euros 50000

/-- [CP 306] Umbral del tipo atenuado del art. 306: 4.000 €. -/
def umbral306Atenuado : Centimos :=
  euros 4000

/-- [CP 306] Calificación del art. 306: más de 50.000 € es tipo básico y más de 4.000 € sin superar
los 50.000 €, tipo atenuado; `none` si la conducta se rige por el art. 305.3 o por el art. 308. -/
def calificacion306 (f : FraudeFondosUE) : Option Calificacion :=
  if f.excluidoPorOtroPrecepto then none
  else if umbral306 < f.cuantia then some .basica
  else if umbral306Atenuado < f.cuantia then some .atenuada
  else some .noDelictiva

/-- [CP 306] Fuera de los casos del art. 305.3 y del art. 308, 50.000 € quedan en el tipo atenuado y
50.001 € ya son tipo básico. -/
example : calificacion306 { cuantia := euros 50000 } = some .atenuada := by decide
example : calificacion306 { cuantia := euros 50001 } = some .basica := by decide

/-- [CP 306] Desde 4.000 € hay tipo atenuado. -/
example : calificacion306 { cuantia := euros 4000 } = some .noDelictiva := by decide
example : calificacion306 { cuantia := euros 4001 } = some .atenuada := by decide

/-- [CP 306] La conducta de aplicación distinta a la prevista tiene el mismo régimen. -/
example :
    calificacion306 { conducta := .aplicacionDistintaALaPrevista, cuantia := euros 80000 } =
      some .basica := by decide

/-- [CP 306] Si la elusión del pago entra en el art. 305.3, el art. 306 no se aplica. -/
example : calificacion306 { cuantia := euros 90000, fueraDe3053 := false } = none := by decide

/-- [CP 306] Y si la aplicación distinta entra en el art. 308, tampoco. -/
example :
    calificacion306
      { conducta := .aplicacionDistintaALaPrevista, cuantia := euros 90000, fueraDe308 := false } =
      none := by
  decide

/-- [CP 306] En cambio, la obtención de fondos falseando las condiciones no está excluida por los
arts. 305.3 y 308: el precepto no le pone esa salvedad, de modo que 90.000 € siguen siendo tipo
básico aunque la elusión o la aplicación distinta de esa misma cuantía quedaran fuera. -/
example :
    calificacion306
      { conducta := .obtencionFalseandoLasCondiciones, cuantia := euros 90000, fueraDe3053 := false,
        fueraDe308 := false } = some .basica := by
  decide

/-- [CP 306] El art. 306 no se aplica cuando la elusión del pago tiene otro encaje: `none`. -/
theorem elArticulo306NoSeAplicaFueraDeSuAmbito (f : FraudeFondosUE)
    (hconducta : f.conducta = .elusionDeIngreso) (h : f.fueraDe3053 = false) :
    calificacion306 f = none := by
  have hx : f.excluidoPorOtroPrecepto = true := by
    unfold FraudeFondosUE.excluidoPorOtroPrecepto
    rw [hconducta]
    simp [h]
  unfold calificacion306
  rw [ite_eq_left hx]

/-- [CP 306] Las dos exclusiones del precepto no son intercambiables: la que el art. 305.3 impone a la
elusión del pago no excluye la aplicación distinta ni al revés. -/
theorem cadaExclusionSeAnudaASuConducta :
    calificacion306 { cuantia := euros 90000, fueraDe3053 := false } = none ∧
      calificacion306 { conducta := .aplicacionDistintaALaPrevista, cuantia := euros 90000 } =
        some .basica ∧
      calificacion306 { conducta := .aplicacionDistintaALaPrevista, cuantia := euros 90000, fueraDe308 := false } =
        none ∧
      calificacion306 { cuantia := euros 90000 } = some .basica := by
  decide

/-- [CP 306] frente a [CP 305.3]: 60.000 € defraudados a fondos de la Unión son tipo básico por el
art. 306 y solo atenuado por el art. 305.3. -/
theorem elUmbralDel306EsLaMitadDel3053 :
    calificacion306 { cuantia := euros 60000 } = some .basica ∧
      calificacion .unionEuropea (euros 60000) = .atenuada := by
  decide

/-- [CP 305.3] 90.000 € contra la Hacienda de la Unión Europea, fuera del art. 306, son tipo atenuado. -/
example : calificacion .unionEuropea (euros 90000) = .atenuada := by decide

/-! ## El fraude de subvenciones (art. 308) -/

/-- [CP 308.1, 308.2] Conductas típicas en materia de subvenciones y ayudas públicas. -/
inductive ConductaSubvencion where
  /-- [CP 308.1] Obtener la subvención falseando las condiciones requeridas para su concesión u
  ocultando las que la hubieran impedido. -/
  | obtencionFalseandoLasCondiciones
  /-- [CP 308.2] Aplicar a fines distintos los fondos de una actividad sufragada total o parcialmente
  con fondos públicos. -/
  | aplicacionAFinesDistintos
  deriving Repr, DecidableEq, BEq

/-- [CP 308.5] Cada aportación procede de una Administración Pública; el precepto computa el total «con
independencia de si procede de una o de varias Administraciones Públicas conjuntamente». -/
structure Aportacion where
  /-- Administración que concede la subvención o ayuda. -/
  administracion : Nat := 0
  /-- Importe obtenido, defraudado o aplicado indebidamente. -/
  importe : Centimos := 0
  deriving Repr, DecidableEq, BEq

/-- [CP 308.1, 308.2, 308.6, 308.8] Hechos del fraude de subvenciones. -/
structure FraudeDeSubvencion where
  /-- Conducta típica. -/
  conducta : ConductaSubvencion := .obtencionFalseandoLasCondiciones
  /-- Subvenciones o ayudas obtenidas, con la Administración que las concede. -/
  aportaciones : List Aportacion := []
  /-- [CP 308.2] La actividad en cuyo desarrollo se aplican los fondos está sufragada total o
  parcialmente con fondos de las Administraciones públicas, incluida la Unión Europea. La letra 2 del
  apartado 2 es el presupuesto de esa conducta y no una circunstancia indiferente. -/
  actividadSufragadaConFondosPublicos : Bool := true
  /-- [CP 308.6] Reintegro de las subvenciones o ayudas indebidamente percibidas o aplicadas,
  incrementadas en el interés de demora, antes de la notificación de las actuaciones de comprobación o
  control o de la querella o denuncia. -/
  reintegroPrevioALasActuaciones : Bool := false
  /-- [CP 308.8] Reintegro dentro de los dos meses siguientes a la citación judicial como
  investigado. -/
  reintegroEnDosMeses : Bool := false
  /-- [CP 308.8] Reconocimiento judicial de los hechos. -/
  reconoceJudicialmenteLosHechos : Bool := false
  /-- [CP 308.8] Otro partícipe del delito colabora activamente para la obtención de pruebas decisivas
  para la identificación o captura de otros responsables, para el completo esclarecimiento de los
  hechos delictivos o para la averiguación del patrimonio del obligado o del responsable. -/
  colaboraActivamente : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 308.2] La conducta de aplicación a fines distintos presupone que la actividad esté sufragada
total o parcialmente con fondos públicos; la obtención falseando las condiciones, no. -/
def FraudeDeSubvencion.presupuestoDeLaConducta (f : FraudeDeSubvencion) : Bool :=
  match f.conducta with
  | .obtencionFalseandoLasCondiciones => true
  | .aplicacionAFinesDistintos => f.actividadSufragadaConFondosPublicos

/-- [CP 308.5] Total obtenido, defraudado o aplicado indebidamente, sumando todas las
Administraciones. -/
def FraudeDeSubvencion.total (f : FraudeDeSubvencion) : Centimos :=
  f.aportaciones.foldl (fun acc a => acc + a.importe) 0

/-- [CP 308.6] Importe del reintegro: lo indebidamente percibido o aplicado, incrementado en el interés
de demora aplicable en materia de subvenciones desde que se percibió. -/
def importeDelReintegro (f : FraudeDeSubvencion) (interesDeDemora : Centimos) : Centimos :=
  f.total + interesDeDemora

/-- [CP 308.1, 308.2, 308.4] Umbral del tipo básico del fraude de subvenciones: 100.000 €. -/
def umbralSubvenciones : Centimos :=
  euros 100000

/-- [CP 308.4] Umbral del tipo atenuado del fraude de subvenciones: 10.000 €. -/
def umbralSubvencionesAtenuado : Centimos :=
  euros 10000

/-- [CP 308.1], [CP 308.2], [CP 308.4], [CP 308.6] Calificación del fraude de subvenciones: el
reintegro del art. 308.6 excluye el delito; por encima de 100.000 € es tipo básico y por encima de
10.000 € sin superar los 100.000 €, tipo atenuado. La aplicación a fines distintos exige que la
actividad esté sufragada con fondos públicos ([CP 308.2]). -/
def calificacion308 (f : FraudeDeSubvencion) : Calificacion :=
  if !f.presupuestoDeLaConducta then .noDelictiva
  else if f.reintegroPrevioALasActuaciones then .noDelictiva
  else if umbralSubvenciones < f.total then .basica
  else if umbralSubvencionesAtenuado < f.total then .atenuada
  else .noDelictiva

/-- [CP 308.8] El reintegro en los dos meses siguientes a la citación judicial con reconocimiento de
los hechos, o la colaboración activa de otro partícipe, rebajan la pena en uno o dos grados, pero no
excluyen el delito: solo el reintegro del art. 308.6 lo excluye. -/
def rebaja308 (f : FraudeDeSubvencion) (dosGrados : Bool := false) : Rebaja :=
  if (f.reintegroEnDosMeses && f.reconoceJudicialmenteLosHechos) || f.colaboraActivamente then
    match calificacion308 f with
    | .noDelictiva => .ninguno
    | _ => if dosGrados then .dosGrados else .unGrado
  else .ninguno

/-- [CP 308.1] 100.000 € justos quedan en el tipo atenuado y 100.001 € son tipo básico. -/
example : calificacion308 { aportaciones := [⟨1, euros 100000⟩] } = .atenuada := by decide
example : calificacion308 { aportaciones := [⟨1, euros 100001⟩] } = .basica := by decide

/-- [CP 308.4] 10.000 € justos no son delito y 10.001 € son tipo atenuado. -/
example : calificacion308 { aportaciones := [⟨1, euros 10000⟩] } = .noDelictiva := by decide
example : calificacion308 { aportaciones := [⟨1, euros 10001⟩] } = .atenuada := by decide

/-- [CP 308.5] Lo obtenido de varias Administraciones se suma: 60.000 € de cada una son 120.000 € y
tipo básico. -/
example :
    calificacion308 { aportaciones := [⟨1, euros 60000⟩, ⟨2, euros 60000⟩] } = .basica := by decide

/-- [CP 308.5] Una sola de esas dos aportaciones solo llega al tipo atenuado. -/
example : calificacion308 { aportaciones := [⟨1, euros 60000⟩] } = .atenuada := by decide

/-- [CP 308.2] Aplicar a fines distintos 150.000 € de una actividad sufragada con fondos públicos sí es
delito. -/
example :
    calificacion308
      { conducta := .aplicacionAFinesDistintos, aportaciones := [⟨1, euros 150000⟩],
        actividadSufragadaConFondosPublicos := true } = .basica := by
  decide

/-- [CP 308.2] Aplicar esos mismos 150.000 € a fines distintos de los previstos no es delito si la
actividad no estaba sufragada con fondos públicos: la letra 2.ª del apartado 2 lo exige. -/
example :
    calificacion308
      { conducta := .aplicacionAFinesDistintos, aportaciones := [⟨1, euros 150000⟩],
        actividadSufragadaConFondosPublicos := false } = .noDelictiva := by
  decide

/-- [CP 308.1] La obtención falseando las condiciones no exige que la actividad esté sufragada con
fondos públicos: lo que se falsea es la propia condición de la concesión. -/
example :
    calificacion308
      { conducta := .obtencionFalseandoLasCondiciones, aportaciones := [⟨1, euros 150000⟩],
        actividadSufragadaConFondosPublicos := false } = .basica := by
  decide

/-- [CP 308.2] El presupuesto de fondos públicos solo alcanza a la conducta de aplicación a fines
distintos. -/
theorem elPresupuestoDeFondosPublicosSoloAlcanzaALaAplicacion :
    FraudeDeSubvencion.presupuestoDeLaConducta
        { conducta := .aplicacionAFinesDistintos, actividadSufragadaConFondosPublicos := false } = false ∧
      FraudeDeSubvencion.presupuestoDeLaConducta
        { conducta := .obtencionFalseandoLasCondiciones, actividadSufragadaConFondosPublicos := false } = true := by
  decide

/-- [CP 308.6] El reintegro previo excluye el delito aunque la cuantía sea muy superior al umbral. -/
example :
    calificacion308 { aportaciones := [⟨1, euros 500000⟩], reintegroPrevioALasActuaciones := true } =
      .noDelictiva := by decide

/-- [CP 308.6] El reintegro del art. 308.6 excluye el delito. -/
theorem elReintegroPrevioExcluyeElDelito (f : FraudeDeSubvencion)
    (h : f.reintegroPrevioALasActuaciones = true) : calificacion308 f = .noDelictiva := by
  unfold calificacion308
  simp [h]

/-- [CP 308.6] El reintegro no es la devolución de lo percibido: ha de incrementarse en el interés de
demora. -/
theorem elReintegroIncluyeElInteresDeDemora (f : FraudeDeSubvencion) (interes : Centimos)
    (h : 0 < interes) : f.total < importeDelReintegro f interes := by
  unfold importeDelReintegro
  exact Nat.lt_add_of_pos_right h

/-- [CP 308.6] 120.000 € percibidos y 5.000 € de intereses de demora: el reintegro es de 125.000 €. -/
example :
    importeDelReintegro { aportaciones := [⟨1, euros 120000⟩] } (euros 5000) = euros 125000 := by
  decide

/-- [CP 308.8] El reintegro en dos meses con reconocimiento de los hechos rebaja un grado, pero no
excluye el delito. -/
example :
    rebaja308 { aportaciones := [⟨1, euros 500000⟩], reintegroEnDosMeses := true, reconoceJudicialmenteLosHechos := true } = .unGrado := by
  decide

/-- [CP 308.8] Sin reconocimiento judicial de los hechos no hay rebaja. -/
example :
    rebaja308 { aportaciones := [⟨1, euros 500000⟩], reintegroEnDosMeses := true } = .ninguno := by
  decide

/-- [CP 308.8] La colaboración activa de otro partícipe rebaja la pena aunque no haya reintegro en dos
meses ni reconocimiento judicial. -/
example :
    rebaja308 { aportaciones := [⟨1, euros 500000⟩], colaboraActivamente := true } = .unGrado := by
  decide

/-- [CP 308.8] La rebaja del art. 308.8 presupone un delito del art. 308: excluido el delito por el
reintegro del art. 308.6, no hay pena que rebajar. -/
theorem laRebajaDel308PresuponeDelito (f : FraudeDeSubvencion) (dos : Bool)
    (h : rebaja308 f dos ≠ .ninguno) : calificacion308 f ≠ .noDelictiva := by
  intro hcal
  unfold rebaja308 at h
  rw [hcal] at h
  split at h <;> simp at h

/-- [CP 308.8] Sin reintegro en dos meses ni colaboración activa no hay rebaja. -/
theorem sinReintegroEnDosMesesNoHayRebaja (f : FraudeDeSubvencion) (dos : Bool)
    (h : f.reintegroEnDosMeses = false) (hcol : f.colaboraActivamente = false) :
    rebaja308 f dos = .ninguno := by
  unfold rebaja308
  simp [h, hcol]

/-! ## El reintegro administrativo (art. 308.7) -/

/-- [CP 308.7] Reintegro exigido por la Administración mientras se tramita el proceso penal: el importe
se entiende fijado provisionalmente y se ajusta a lo que se resuelva en el proceso. -/
structure ReintegroAdministrativo where
  /-- Importe fijado provisionalmente por la Administración. -/
  importeProvisional : Centimos := 0
  /-- Importe que finalmente se resuelva en el proceso penal. -/
  importeDelProcesoPenal : Option Centimos := none
  /-- El juez acordó la suspensión de las actuaciones de ejecución previa prestación de garantía. -/
  suspensionJudicialConGarantia : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 308.7] Importe exigible: el que fije el proceso penal y, mientras no lo haya, el provisional. -/
def ReintegroAdministrativo.importeExigible (r : ReintegroAdministrativo) : Centimos :=
  match r.importeDelProcesoPenal with
  | some c => c
  | none => r.importeProvisional

/-- [CP 308.7] La acción de cobro solo se suspende por acuerdo judicial previo de garantía. -/
def ReintegroAdministrativo.cobroSuspendido (r : ReintegroAdministrativo) : Bool :=
  r.suspensionJudicialConGarantia

/-- [CP 308.7] El importe exigido se ajusta a lo que se resuelva en el proceso penal. -/
theorem elReintegroSeAjustaAlProcesoPenal (r : ReintegroAdministrativo) (c : Centimos) :
    ReintegroAdministrativo.importeExigible { r with importeDelProcesoPenal := some c } = c :=
  rfl

/-- [CP 308.7] Mientras no haya resolución penal se exige el importe provisional. -/
example :
    ReintegroAdministrativo.importeExigible { importeProvisional := euros 80000 } = euros 80000 := by
  decide

/-- [CP 308.7] Sin acuerdo judicial no se suspende el cobro. -/
example : ReintegroAdministrativo.cobroSuspendido {} = false := by decide
example : ReintegroAdministrativo.cobroSuspendido { suspensionJudicialConGarantia := true } = true := by
  decide

/-! ## La suspensión de la ejecución de la pena (art. 308 bis) -/

/-- [CP 308bis.1] Presupuestos de la suspensión de la ejecución de las penas por los delitos de este
Título. -/
structure SuspensionDeLaPena where
  /-- Se cumplen los requisitos del capítulo III del título III del libro I (art. 80). -/
  requisitosDelArt80 : Bool := false
  /-- El penado ha abonado la deuda tributaria o con la Seguridad Social o ha reintegrado las
  subvenciones o ayudas indebidamente recibidas o utilizadas. -/
  deudaAbonadaOReintegrada : Bool := false
  /-- El penado asume el compromiso de satisfacer la deuda y las responsabilidades civiles y de
  facilitar el decomiso acordado. -/
  compromisoDePagoYDecomiso : Bool := false
  /-- Es razonable esperar que el compromiso se cumplirá. -/
  esperableElCumplimiento : Bool := false
  /-- Consta que el penado facilitó información inexacta o insuficiente sobre su patrimonio. -/
  informacionPatrimonialInexacta : Bool := false
  /-- [CP 308bis.1, regla 2.ª] El penado no dio cumplimiento al compromiso. -/
  incumplioElCompromiso : Bool := false
  /-- El penado tenía capacidad económica para cumplirlo. -/
  teniaCapacidadEconomica : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 308bis.1, regla 1.ª] Procede suspender la ejecución si se cumplen los requisitos del art. 80 y
se ha abonado la deuda o reintegrado la subvención, o si el penado asume un compromiso de pago y
decomiso razonablemente cumplidero; en ningún caso si consta que facilitó información patrimonial
inexacta o insuficiente, porque el precepto lo prohíbe sin limitarlo al supuesto del compromiso. -/
def procedeSuspension (s : SuspensionDeLaPena) : Bool :=
  s.requisitosDelArt80 && !s.informacionPatrimonialInexacta &&
    (s.deudaAbonadaOReintegrada || (s.compromisoDePagoYDecomiso && s.esperableElCumplimiento))

/-- [CP 308bis.1, regla 1.ª] Procede la suspensión de la ejecución de la pena. -/
def ProcedeSuspension (s : SuspensionDeLaPena) : Prop :=
  procedeSuspension s = true

instance (s : SuspensionDeLaPena) : Decidable (ProcedeSuspension s) :=
  inferInstanceAs (Decidable (procedeSuspension s = true))

/-- [CP 308bis.1, regla 2.ª] La suspensión se revoca, además de en los supuestos del art. 86, cuando
el penado no cumple el compromiso teniendo capacidad económica para ello. -/
def revocaLaSuspension (s : SuspensionDeLaPena) : Bool :=
  s.incumplioElCompromiso && s.teniaCapacidadEconomica

/-- [CP 308bis.1, regla 1.ª] Pagada la deuda y cumplidos los requisitos del art. 80, procede la
suspensión. -/
example : ProcedeSuspension { requisitosDelArt80 := true, deudaAbonadaOReintegrada := true } := by
  decide

/-- [CP 308bis.1, regla 1.ª] Sin los requisitos del art. 80 no hay suspensión. -/
example : procedeSuspension { deudaAbonadaOReintegrada := true } = false := by decide

/-- [CP 308bis.1, regla 1.ª] El compromiso permite la suspensión si es razonablemente cumplidero. -/
example :
    ProcedeSuspension { requisitosDelArt80 := true, compromisoDePagoYDecomiso := true, esperableElCumplimiento := true } := by
  decide

/-- [CP 308bis.1, regla 1.ª] Pero no si consta información patrimonial inexacta. -/
example :
    procedeSuspension { requisitosDelArt80 := true, compromisoDePagoYDecomiso := true, esperableElCumplimiento := true, informacionPatrimonialInexacta := true } = false := by
  decide

/-- [CP 308bis.1, regla 1.ª] Sin los requisitos del art. 80 no hay suspensión. -/
theorem sinRequisitosDelArt80NoHaySuspension (s : SuspensionDeLaPena)
    (h : s.requisitosDelArt80 = false) : procedeSuspension s = false := by
  unfold procedeSuspension
  simp [h]

/-- [CP 308bis.1, regla 1.ª] La información patrimonial inexacta o insuficiente impide la suspensión
en todo caso, también cuando la deuda ya está abonada y los requisitos del art. 80 se cumplen. -/
theorem laInformacionPatrimonialInexactaImpideLaSuspension (s : SuspensionDeLaPena)
    (h : s.informacionPatrimonialInexacta = true) : procedeSuspension s = false := by
  unfold procedeSuspension
  simp [h]

/-- [CP 308bis.1, regla 1.ª] Pagada la deuda, la información patrimonial inexacta sigue impidiendo la
suspensión. -/
example :
    procedeSuspension { requisitosDelArt80 := true, deudaAbonadaOReintegrada := true, informacionPatrimonialInexacta := true } = false := by
  decide

/-- [CP 308bis.1, regla 2.ª] Sin capacidad económica no se revoca la suspensión. -/
theorem noSeRevocaSinCapacidadEconomica (s : SuspensionDeLaPena)
    (h : s.teniaCapacidadEconomica = false) : revocaLaSuspension s = false := by
  unfold revocaLaSuspension
  simp [h]

/-- [CP 308bis.1, regla 2.ª] El incumplimiento con capacidad económica revoca la suspensión. -/
example :
    revocaLaSuspension { incumplioElCompromiso := true, teniaCapacidadEconomica := true } = true := by
  decide

/-- [CP 308bis.1, regla 2.ª] Revocada la suspensión, el juez de vigilancia penitenciaria puede denegar
la libertad condicional. La potestad no alcanza a los supuestos en que la suspensión no se revoca. -/
def puedeDenegarLaLibertadCondicional (s : SuspensionDeLaPena) : Bool :=
  revocaLaSuspension s

/-- [CP 308bis.1, regla 2.ª] Revocada por incumplimiento con capacidad económica, cabe denegar la
libertad condicional. -/
example :
    puedeDenegarLaLibertadCondicional { incumplioElCompromiso := true, teniaCapacidadEconomica := true } = true := by
  decide

/-- [CP 308bis.1, regla 2.ª] Sin revocación de la suspensión no hay potestad para denegar la libertad
condicional. -/
example :
    puedeDenegarLaLibertadCondicional { incumplioElCompromiso := true, teniaCapacidadEconomica := false } = false := by
  decide

/-- [CP 308bis.1, regla 2.ª] La libertad condicional no puede denegarse por esta regla si la
suspensión no se ha revocado. -/
theorem sinRevocacionNoSeDeniegaLaLibertadCondicional (s : SuspensionDeLaPena)
    (h : revocaLaSuspension s = false) : puedeDenegarLaLibertadCondicional s = false := by
  unfold puedeDenegarLaLibertadCondicional
  simp [h]

/-- [CP 308bis.1, regla 1.ª] La resolución que concede la suspensión se comunica a la representación
procesal de la Hacienda Pública estatal, autonómica, local o foral, de la Seguridad Social o de la
Administración que hubiera concedido la subvención o ayuda. -/
structure ComunicacionDeLaSuspension where
  /-- Se ha concedido la suspensión de la ejecución de la pena. -/
  concedidaLaSuspension : Bool := false
  /-- La resolución se comunicó a la representación procesal correspondiente. -/
  comunicadaALaRepresentacionProcesal : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 308bis.1, regla 1.ª] Concedida la suspensión, la comunicación de la resolución es debida; si no
se concede, no hay nada que comunicar. -/
def ComunicacionDeLaSuspension.debida (c : ComunicacionDeLaSuspension) : Bool :=
  c.concedidaLaSuspension

/-- [CP 308bis.1, regla 1.ª] Concedida la suspensión, la resolución comunicada cumple la regla. -/
example : ComunicacionDeLaSuspension.debida { concedidaLaSuspension := true } = true := by decide

/-- [CP 308bis.1, regla 1.ª] Si no se concede la suspensión no hay resolución que comunicar. -/
example : ComunicacionDeLaSuspension.debida {} = false := by decide

/-- [CP 308bis.1, regla 1.ª] La comunicación es debida exactamente cuando se concede la suspensión. -/
theorem laComunicacionEsDebidaSiSeConcede (c : ComunicacionDeLaSuspension) :
    ComunicacionDeLaSuspension.debida c = true ↔ c.concedidaLaSuspension = true :=
  Iff.rfl


/-- [CP 308bis.2] Informe patrimonial del art. 125: se oye antes a la representación procesal de la
Hacienda o de la Administración que concedió la subvención y se analiza la capacidad económica y
patrimonial real de los responsables. -/
structure InformePatrimonial where
  /-- Se oyó a la representación procesal de la Hacienda Pública, de la Seguridad Social o de la
  Administración que concedió la subvención. -/
  oidaLaRepresentacionProcesal : Bool := false
  /-- Se analiza la capacidad económica y patrimonial real de los responsables. -/
  analizaLaCapacidadEconomica : Bool := false
  /-- Se incluye una propuesta de fraccionamiento acorde con esa capacidad. -/
  proponeFraccionamiento : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 308bis.2] El informe patrimonial exige haber oído antes a la representación procesal. -/
def InformePatrimonial.valido (i : InformePatrimonial) : Bool :=
  i.oidaLaRepresentacionProcesal && i.analizaLaCapacidadEconomica

/-- [CP 308bis.2] Sin oír a la representación procesal no hay informe patrimonial válido. -/
theorem sinOirALaHaciendaNoHayInformePatrimonial (i : InformePatrimonial)
    (h : i.oidaLaRepresentacionProcesal = false) : i.valido = false := by
  unfold InformePatrimonial.valido
  simp [h]

/-- [CP 308bis.2] Oída la representación y analizada la capacidad económica, el informe es válido. -/
example : InformePatrimonial.valido { oidaLaRepresentacionProcesal := true, analizaLaCapacidadEconomica := true } = true := by
  decide

/-! ## El delito contable (art. 310) -/

/-- [CP 310] Conductas típicas del delito contable. -/
inductive ConductaContable where
  /-- [CP 310, letra a)] Incumplir absolutamente la obligación de llevar contabilidad mercantil, libros
  o registros fiscales en régimen de estimación directa de bases tributarias. -/
  | incumplimientoAbsolutoEnEstimacionDirecta
  /-- [CP 310, letra b)] Llevar contabilidades distintas que, referidas a una misma actividad y
  ejercicio económico, oculten o simulen la verdadera situación de la empresa. -/
  | contabilidadesDistintas
  /-- [CP 310, letra c)] No anotar en los libros obligatorios negocios, actos, operaciones o
  transacciones económicas, o anotarlos con cifras distintas a las verdaderas. -/
  | omisionOAnotacionConCifrasDistintas
  /-- [CP 310, letra d)] Practicar en los libros obligatorios anotaciones contables ficticias. -/
  | anotacionesContablesFicticias
  deriving Repr, DecidableEq, BEq

/-- [CP 310] Hechos del delito contable. -/
structure HechosContables where
  /-- Conducta típica. -/
  conducta : ConductaContable := .omisionOAnotacionConCifrasDistintas
  /-- El sujeto está obligado por ley tributaria a llevar contabilidad mercantil, libros o registros
  fiscales. -/
  obligadoPorLeyTributaria : Bool := true
  /-- [CP 310, letra a)] El incumplimiento absoluto se produce en régimen de estimación directa de
  bases tributarias. -/
  estimacionDirecta : Bool := false
  /-- [CP 310, letra b)] Las contabilidades distintas, referidas a una misma actividad y ejercicio
  económico, ocultan o simulan la verdadera situación de la empresa. La letra b) no tipifica la mera
  duplicidad de libros, sino la que engaña sobre esa situación. -/
  ocultanOSimulanLaSituacion : Bool := false
  /-- [CP 310, párrafo final] Se omitieron las declaraciones tributarias o las presentadas son reflejo
  de la falsa contabilidad. -/
  declaracionesOmitidasOReflejoDeLaFalsaContabilidad : Bool := false
  /-- Cargos omitidos o falseados en el ejercicio económico, en más. -/
  cargos : Centimos := 0
  /-- Abonos omitidos o falseados en el ejercicio económico, en menos. -/
  abonos : Centimos := 0
  /-- [CP 305.4, párrafo tercero] Las irregularidades se refieren exclusivamente a la deuda tributaria
  objeto de una regularización. -/
  relativaALaDeudaRegularizada : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 310] Umbral del delito contable: 240.000 € por cada ejercicio económico. -/
def umbralDelitoContable : Centimos :=
  euros 240000

/-- [CP 310, párrafo final] Cuantía de los cargos o abonos omitidos o falseados, sin compensación
aritmética entre ellos: o el mayor de los dos lados o su suma, según el criterio. -/
def HechosContables.cuantia (h : HechosContables) (c : Criterios := {}) : Centimos :=
  if c.delitoContableSumaAmbosLados then h.cargos + h.abonos else maxCentimos h.cargos h.abonos

/-- [CP 310, párrafo final] La cuantía, sin compensación, excede de 240.000 € en el ejercicio. -/
def HechosContables.cuantiaExcedida (h : HechosContables) (c : Criterios := {}) : Prop :=
  umbralDelitoContable < h.cuantia c

instance (h : HechosContables) (c : Criterios) : Decidable (h.cuantiaExcedida c) :=
  inferInstanceAs (Decidable (umbralDelitoContable < h.cuantia c))

/-- [CP 310] ¿Constituyen los hechos delito contable? La letra a) exige el régimen de estimación
directa, la letra b) que las contabilidades distintas oculten o simulen la verdadera situación de la
empresa y las letras c) y d) que se hayan omitido las declaraciones o que las presentadas sean reflejo
de la falsa contabilidad y que la cuantía, sin compensación, exceda de 240.000 € por ejercicio. -/
def delitoContable (h : HechosContables) (c : Criterios := {}) : Bool :=
  h.obligadoPorLeyTributaria &&
    match h.conducta with
    | .incumplimientoAbsolutoEnEstimacionDirecta => h.estimacionDirecta
    | .contabilidadesDistintas => h.ocultanOSimulanLaSituacion
    | .omisionOAnotacionConCifrasDistintas =>
        h.declaracionesOmitidasOReflejoDeLaFalsaContabilidad && decide (h.cuantiaExcedida c)
    | .anotacionesContablesFicticias =>
        h.declaracionesOmitidasOReflejoDeLaFalsaContabilidad && decide (h.cuantiaExcedida c)

/-- [CP 310] Los hechos constituyen delito contable. -/
def DelitoContable (h : HechosContables) (c : Criterios := {}) : Prop :=
  delitoContable h c = true

instance (h : HechosContables) (c : Criterios) : Decidable (DelitoContable h c) :=
  inferInstanceAs (Decidable (delitoContable h c = true))

/-- [CP 310, letra a)] El incumplimiento absoluto solo es delito en régimen de estimación directa. -/
example :
    delitoContable { conducta := .incumplimientoAbsolutoEnEstimacionDirecta } = false := by decide
example :
    DelitoContable { conducta := .incumplimientoAbsolutoEnEstimacionDirecta, estimacionDirecta := true } := by
  decide

/-- [CP 310, letra b)] Las contabilidades distintas no exigen cuantía mínima, pero sí que oculten o
simulen la verdadera situación de la empresa. -/
example : DelitoContable { conducta := .contabilidadesDistintas, ocultanOSimulanLaSituacion := true } := by
  decide

/-- [CP 310, letra b)] Dos contabilidades que no ocultan ni simulan nada no son delito contable. -/
example : delitoContable { conducta := .contabilidadesDistintas } = false := by decide

/-- [CP 310, letra c)] La omisión de anotaciones exige declaraciones omitidas o falsas. -/
example :
    delitoContable { conducta := .omisionOAnotacionConCifrasDistintas, cargos := euros 300000 } =
      false := by decide

/-- [CP 310, letra c)] Con declaraciones omitidas y 240.000 € justos tampoco hay delito. -/
example :
    delitoContable { conducta := .omisionOAnotacionConCifrasDistintas, declaracionesOmitidasOReflejoDeLaFalsaContabilidad := true, cargos := euros 240000 } = false := by
  decide

/-- [CP 310, letra c)] Con 240.001 € sí. -/
example :
    DelitoContable { conducta := .omisionOAnotacionConCifrasDistintas, declaracionesOmitidasOReflejoDeLaFalsaContabilidad := true, cargos := euros 240001 } := by
  decide

/-- [CP 310, letra d)] Las anotaciones ficticias siguen la misma regla de cuantía. -/
example :
    DelitoContable { conducta := .anotacionesContablesFicticias, declaracionesOmitidasOReflejoDeLaFalsaContabilidad := true, abonos := euros 250000 } := by
  decide

/-- [CP 310, párrafo final] Los cargos y los abonos no se compensan: 200.000 € de cada lado no son
delito contable. -/
example :
    delitoContable { conducta := .omisionOAnotacionConCifrasDistintas, declaracionesOmitidasOReflejoDeLaFalsaContabilidad := true, cargos := euros 200000, abonos := euros 200000 } = false := by
  decide

/-- [CP 310, párrafo final] Con la lectura que los suma, los mismos hechos sí serían delito. -/
example :
    delitoContable { conducta := .omisionOAnotacionConCifrasDistintas, declaracionesOmitidasOReflejoDeLaFalsaContabilidad := true, cargos := euros 200000, abonos := euros 200000 } { delitoContableSumaAmbosLados := true } = true := by
  decide

/-- [CP 310] Sin obligación legal de llevar contabilidad no hay delito contable. -/
example :
    delitoContable { conducta := .contabilidadesDistintas, obligadoPorLeyTributaria := false } =
      false := by decide

/-- [CP 310] La letra c) exige declaraciones omitidas o reflejo de la falsa contabilidad: sin ellas no
hay delito por muchas anotaciones que falten. -/
example :
    delitoContable { conducta := .omisionOAnotacionConCifrasDistintas, cargos := euros 900000 } =
      false := by decide

/-- [CP 310, párrafo final] En las letras c) y d) el delito exige la omisión o falsedad de las
declaraciones y el exceso de 240.000 € en el ejercicio. -/
theorem elDelitoContableExigeCuantia (h : HechosContables) (c : Criterios)
    (hcond : h.conducta = .omisionOAnotacionConCifrasDistintas ∨
      h.conducta = .anotacionesContablesFicticias)
    (hd : delitoContable h c = true) :
    h.declaracionesOmitidasOReflejoDeLaFalsaContabilidad = true ∧
      umbralDelitoContable < h.cuantia c := by
  unfold delitoContable at hd
  rcases hcond with h1 | h1
  · rw [h1] at hd
    simp only [Bool.and_eq_true] at hd
    exact ⟨hd.2.1, of_decide_eq_true hd.2.2⟩
  · rw [h1] at hd
    simp only [Bool.and_eq_true] at hd
    exact ⟨hd.2.1, of_decide_eq_true hd.2.2⟩

/-- [CP 305.4, párrafo tercero] La regularización impide perseguir las irregularidades contables
relativas a la deuda regularizada. -/
def delitoContablePerseguible (h : HechosContables) (r : Regularizacion)
    (c : Criterios := {}) : Bool :=
  delitoContable h c && !(h.relativaALaDeudaRegularizada && eximeRegularizacion r)

/-- [CP 305.4, párrafo tercero] Regularizada la deuda, no se persigue el delito contable relativo a
ella. -/
theorem laRegularizacionCierraElDelitoContable (h : HechosContables) (r : Regularizacion)
    (c : Criterios) (hrel : h.relativaALaDeudaRegularizada = true)
    (hreg : eximeRegularizacion r = true) : delitoContablePerseguible h r c = false := by
  unfold delitoContablePerseguible
  simp [hrel, hreg]

/-- [CP 305.4, párrafo tercero] En cambio, la regularización de una deuda no cubre las irregularidades
contables de otras: el delito contable sigue siendo perseguible. -/
theorem laRegularizacionNoCubreOtrasDeudas (h : HechosContables) (r : Regularizacion)
    (c : Criterios) (hrel : h.relativaALaDeudaRegularizada = false)
    (hdel : delitoContable h c = true) : delitoContablePerseguible h r c = true := by
  unfold delitoContablePerseguible
  simp [hrel, hdel]

/-! ## Los marcos penales -/

/-- Marco penal de un tipo: prisión en meses y múltiplos de la multa sobre la cuantía defraudada. -/
structure MarcoPena where
  /-- Prisión mínima, en meses. -/
  prisionMinimaMeses : Nat := 0
  /-- Prisión máxima, en meses. -/
  prisionMaximaMeses : Nat := 0
  /-- Múltiplo mínimo de la multa sobre la cuantía (0 si la multa no es proporcional). -/
  multaMinima : Nat := 0
  /-- Múltiplo máximo de la multa sobre la cuantía (0 si la multa no es proporcional). -/
  multaMaxima : Nat := 0
  /-- [CP 305.3, párrafo segundo], [CP 306, párrafo segundo], [CP 308.4] Los tipos atenuados imponen
  «una pena de prisión de tres meses a un año **o** multa del tanto al triplo»: las dos penas son
  alternativas y el juez impone una de las dos, no las dos. En los demás marcos de este Título las
  penas se unen con «y» y se acumulan. -/
  alternativaPrisionOMulta : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 305.1], [CP 305bis.1], [CP 306, párrafo primero], [CP 308.1] El marco acumula prisión y multa
proporcional: es lo que hace el «y» del precepto. No lo hace el marco que no lleva multa ([CP 310]) ni
el alternativo ([CP 305.3, párrafo segundo]). -/
def MarcoPena.acumulaPrisionYMulta (m : MarcoPena) : Bool :=
  !m.alternativaPrisionOMulta && 0 < m.multaMaxima

/-- [CP 305.1] Tipo básico del delito fiscal: prisión de uno a cinco años y multa del tanto al
séxtuplo. -/
def pena305 : MarcoPena :=
  ⟨12, 60, 1, 6, false⟩

/-- [CP 305.3, párrafo segundo] Tipo atenuado contra la Hacienda de la Unión Europea: prisión de tres
meses a un año **o** multa del tanto al triplo, sin acumularlas. -/
def pena305Atenuada : MarcoPena :=
  ⟨3, 12, 1, 3, true⟩

/-- [CP 305bis.1] Tipo agravado: prisión de dos a seis años y multa del doble al séxtuplo. -/
def pena305bis : MarcoPena :=
  ⟨24, 72, 2, 6, false⟩

/-- [CP 306] Fraude a los presupuestos de la Unión Europea: prisión de uno a cinco años y multa del
tanto al séxtuplo. -/
def pena306 : MarcoPena :=
  ⟨12, 60, 1, 6, false⟩

/-- [CP 306, párrafo segundo] Tipo atenuado del art. 306: prisión de tres meses a un año **o** multa del
tanto al triplo, sin acumularlas. -/
def pena306Atenuada : MarcoPena :=
  ⟨3, 12, 1, 3, true⟩

/-- [CP 308.1] Fraude de subvenciones: prisión de uno a cinco años y multa del tanto al séxtuplo. -/
def pena308 : MarcoPena :=
  ⟨12, 60, 1, 6, false⟩

/-- [CP 308.4] Tipo atenuado del fraude de subvenciones: prisión de tres meses a un año **o** multa del
tanto al triplo, sin acumularlas. -/
def pena308Atenuada : MarcoPena :=
  ⟨3, 12, 1, 3, true⟩

/-- [CP 310] Delito contable: prisión de cinco a siete meses, sin multa proporcional. -/
def pena310 : MarcoPena :=
  ⟨5, 7, 0, 0, false⟩

/-- [CP 305.1] Pérdida de la posibilidad de obtener subvenciones o ayudas públicas y del derecho a gozar
de beneficios o incentivos fiscales o de la Seguridad Social, en meses: de tres a seis años. -/
def perdidaDeSubvenciones305 : Nat × Nat :=
  ⟨36, 72⟩

/-- [CP 305.3, párrafo segundo] La misma pérdida en el tipo atenuado: de seis meses a dos años. -/
def perdidaDeSubvenciones305Atenuada : Nat × Nat :=
  ⟨6, 24⟩

/-- [CP 305bis.1, párrafo final] La misma pérdida en el tipo agravado: de cuatro a ocho años. -/
def perdidaDeSubvenciones305bis : Nat × Nat :=
  ⟨48, 96⟩

/-- [CP 306] La misma pérdida en el art. 306: de tres a seis años. -/
def perdidaDeSubvenciones306 : Nat × Nat :=
  ⟨36, 72⟩

/-- [CP 306, párrafo segundo] La misma pérdida en el tipo atenuado del art. 306: de seis meses a dos
años. El tipo atenuado reduce la pena pero no la suprime. -/
def perdidaDeSubvenciones306Atenuada : Nat × Nat :=
  ⟨6, 24⟩

/-- [CP 308.3] La misma pérdida en el fraude de subvenciones: de tres a seis años. -/
def perdidaDeSubvenciones308 : Nat × Nat :=
  ⟨36, 72⟩

/-- [CP 308.4] La misma pérdida en el tipo atenuado del fraude de subvenciones: de seis meses a dos
años. -/
def perdidaDeSubvenciones308Atenuada : Nat × Nat :=
  ⟨6, 24⟩

/-- [CP 310bis] La misma pérdida para la persona jurídica: de tres a seis años. -/
def perdidaDeSubvenciones310bis : Nat × Nat :=
  ⟨36, 72⟩

example : pena305.prisionMaximaMeses = 60 := by decide
example : pena305bis.multaMinima = 2 := by decide
example : pena310.prisionMinimaMeses = 5 := by decide

/-- [CP 305.1] El tipo básico acumula prisión y multa del tanto al séxtuplo. -/
example : pena305.acumulaPrisionYMulta = true := by decide

/-- [CP 305.3, párrafo segundo], [CP 306, párrafo segundo], [CP 308.4] Ninguno de los tipos atenuados
acumula las dos penas: son alternativas. -/
example : pena305Atenuada.acumulaPrisionYMulta = false := by decide
example : pena306Atenuada.acumulaPrisionYMulta = false := by decide
example : pena308Atenuada.acumulaPrisionYMulta = false := by decide
example : pena305Atenuada.alternativaPrisionOMulta = true := by decide
example : pena306Atenuada.alternativaPrisionOMulta = true := by decide
example : pena308Atenuada.alternativaPrisionOMulta = true := by decide

/-- [CP 310] El delito contable no lleva multa: tampoco acumula prisión y multa. -/
example : pena310.acumulaPrisionYMulta = false := by decide

/-- [CP 305.1], [CP 305.3, párrafo segundo] La diferencia entre el tipo básico y el atenuado no es solo
de cuantía: el básico suma prisión y multa y el atenuado las ofrece en alternativa. -/
theorem elTipoAtenuadoNoAcumulaPrisionYMulta :
    pena305.acumulaPrisionYMulta = true ∧ pena305Atenuada.acumulaPrisionYMulta = false := by
  decide

/-- [CP 305bis.1] El tipo agravado sube el marco de prisión (de uno a cinco a dos a seis años) y el
mínimo de la multa (del tanto al doble). -/
theorem elTipoAgravadoSubeElMarcoPenal :
    pena305.prisionMaximaMeses < pena305bis.prisionMaximaMeses ∧
      pena305.multaMinima < pena305bis.multaMinima := by
  decide

/-- [CP 305bis.1, párrafo final] El tipo agravado amplía la pérdida de subvenciones de tres a seis
años a cuatro a ocho. -/
theorem elTipoAgravadoAmpliaLaPenalidadAccesoria :
    perdidaDeSubvenciones305.2 < perdidaDeSubvenciones305bis.2 := by
  decide

/-- [CP 305.3, párrafo segundo] El tipo atenuado reduce la pérdida de subvenciones de tres a seis años
a seis meses a dos. -/
theorem elTipoAtenuadoReduceLaPenalidadAccesoria :
    perdidaDeSubvenciones305Atenuada.2 < perdidaDeSubvenciones305.2 := by
  decide

/-- [CP 306, párrafo segundo], [CP 308.4] Los tipos atenuados del art. 306 y del art. 308 conservan la
pena accesoria de pérdida de subvenciones y de beneficios fiscales: seis meses a dos años. -/
theorem elTipoAtenuadoDel306Y308ConservaLaPenalidadAccesoria :
    perdidaDeSubvenciones306Atenuada = ⟨6, 24⟩ ∧ perdidaDeSubvenciones308Atenuada = ⟨6, 24⟩ := by
  decide

/-- [CP 306], [CP 308.4] La pérdida del tipo atenuado es menor que la del tipo básico de su mismo
artículo. -/
theorem laPenalidadAccesoriaDelAtenuadoEsMenor :
    perdidaDeSubvenciones306Atenuada.2 < perdidaDeSubvenciones306.2 ∧
      perdidaDeSubvenciones308Atenuada.2 < perdidaDeSubvenciones308.2 := by
  decide

/-- [CP 305.3, párrafo segundo], [CP 306, párrafo segundo], [CP 308.4] Los tres tipos atenuados de este
Título llevan la misma pena accesoria: seis meses a dos años. -/
theorem losTiposAtenuadosLlevanLaMismaPenalidadAccesoria :
    perdidaDeSubvenciones305Atenuada = perdidaDeSubvenciones306Atenuada ∧
      perdidaDeSubvenciones306Atenuada = perdidaDeSubvenciones308Atenuada := by
  decide

/-! ## La responsabilidad penal de las personas jurídicas (art. 310 bis) -/

/-- [CP 310bis] Multa que el precepto impone a la persona jurídica. -/
inductive MultaPersonaJuridica where
  /-- [CP 310bis, letra a)] Multa del tanto al doble de la cantidad defraudada o indebidamente
  obtenida. -/
  | delTantoAlDoble
  /-- [CP 310bis, letra b)] Multa del doble al cuádruple de la cantidad defraudada o indebidamente
  obtenida. -/
  | delDobleAlCuadruple
  /-- [CP 310bis, letra c)] Multa de seis meses a un año en los supuestos del art. 310. -/
  | seisMesesAUnAnio
  /-- No se impone multa: no hay responsabilidad de la persona jurídica por este Título. -/
  | ninguna
  deriving Repr, DecidableEq, BEq

/-- [CP 310bis] Datos del delito cometido por la persona física a la que se imputa la actuación de la
persona jurídica. -/
structure DelitoDeLaPersonaFisica where
  /-- El delito está comprendido en este Título (arts. 305 a 310). -/
  delTituloXIV : Bool := true
  /-- Máximo del marco de prisión previsto para la persona física, en meses. -/
  penaMaximaEnMeses : Nat := 0
  /-- Prisión efectivamente impuesta a la persona física, en meses. -/
  penaImpuestaEnMeses : Nat := 0
  /-- El delito de la persona física es el del art. 310. -/
  esDelitoDelArt310 : Bool := false
  deriving Repr, DecidableEq, BEq

/-- [CP 310bis] Multa de la persona jurídica: de seis meses a un año en los supuestos del art. 310; en
los demás, del tanto al doble si el delito de la persona física tiene prevista una pena de prisión de
más de dos años y del doble al cuádruple si es de más de cinco. -/
def multaPersonaJuridica (d : DelitoDeLaPersonaFisica) (c : Criterios := {}) : MultaPersonaJuridica :=
  if !d.delTituloXIV then .ninguna
  else if d.esDelitoDelArt310 then .seisMesesAUnAnio
  else
    let pena :=
      if c.penaDeLaPersonaFisicaEnAbstracto then d.penaMaximaEnMeses else d.penaImpuestaEnMeses
    if 60 < pena then .delDobleAlCuadruple else if 24 < pena then .delTantoAlDoble else .ninguna

/-- [CP 310bis] La persona jurídica responde con alguna de las multas del precepto. -/
def RespondeLaPersonaJuridica (d : DelitoDeLaPersonaFisica) (c : Criterios := {}) : Prop :=
  multaPersonaJuridica d c ≠ .ninguna

instance (d : DelitoDeLaPersonaFisica) (c : Criterios) : Decidable (RespondeLaPersonaJuridica d c) :=
  inferInstanceAs (Decidable (multaPersonaJuridica d c ≠ .ninguna))

/-- [CP 305.1] La pena del art. 305.1 (de uno a cinco años) es «de más de dos años» y no «de más de
cinco»: la multa de la persona jurídica es del tanto al doble. -/
example : multaPersonaJuridica { penaMaximaEnMeses := pena305.prisionMaximaMeses } = .delTantoAlDoble := by
  decide

/-- [CP 305bis.1] La del art. 305 bis (de dos a seis años) pasa de cinco: multa del doble al
cuádruple. -/
example : multaPersonaJuridica { penaMaximaEnMeses := pena305bis.prisionMaximaMeses } = .delDobleAlCuadruple := by
  decide

/-- [CP 310bis, letra c)] Los supuestos del art. 310 llevan multa de seis meses a un año. -/
example : multaPersonaJuridica { esDelitoDelArt310 := true, penaMaximaEnMeses := pena310.prisionMaximaMeses } = .seisMesesAUnAnio := by
  decide

/-- [CP 310bis] Dos años justos no son «más de dos años»: no hay multa del tanto al doble. -/
example : multaPersonaJuridica { penaMaximaEnMeses := 24 } = .ninguna := by decide

/-- [CP 310bis] Cinco años justos no son «más de cinco años»: la multa es del tanto al doble. -/
example : multaPersonaJuridica { penaMaximaEnMeses := 60 } = .delTantoAlDoble := by decide

/-- [CP 310bis] La persona jurídica solo responde por los delitos de este Título. -/
theorem laPersonaJuridicaSoloRespondePorEsteTitulo (pena : Nat) (c : Criterios) :
    multaPersonaJuridica { delTituloXIV := false, penaMaximaEnMeses := pena } c = .ninguna := by
  unfold multaPersonaJuridica
  simp

/-- [CP 310bis, letra c)] El delito contable nunca lleva la multa proporcional del tanto al doble ni
la del doble al cuádruple. -/
theorem elDelitoContableLlevaMultaDeCuota (pena : Nat) (c : Criterios) :
    multaPersonaJuridica { esDelitoDelArt310 := true, penaMaximaEnMeses := pena } c =
      .seisMesesAUnAnio := by
  unfold multaPersonaJuridica
  simp

/-- [CP 310bis] La multa de la persona jurídica acompaña al marco penal del delito de la persona
física: tanto al doble por el art. 305.1, del doble al cuádruple por el art. 305 bis.1 y de cuota por
el art. 310. -/
theorem laMultaDel310bisSigueAlMarcoDelDelito :
    multaPersonaJuridica { penaMaximaEnMeses := pena305.prisionMaximaMeses } = .delTantoAlDoble ∧
      multaPersonaJuridica { penaMaximaEnMeses := pena305bis.prisionMaximaMeses } =
        .delDobleAlCuadruple ∧
      multaPersonaJuridica { esDelitoDelArt310 := true } = .seisMesesAUnAnio := by
  decide

/-- [CP 310bis] La lectura que atiende a la pena impuesta deja sin multa a la persona jurídica cuando
la persona física es condenada a 18 meses por un delito castigado con uno a cinco años. -/
example :
    multaPersonaJuridica { penaMaximaEnMeses := pena305.prisionMaximaMeses, penaImpuestaEnMeses := 18 } { penaDeLaPersonaFisicaEnAbstracto := false } = .ninguna := by
  decide

/-- [CP 310bis] Con la lectura adoptada, la pena impuesta a la persona física no altera la multa de la
persona jurídica. -/
theorem laPenaImpuestaNoAlteraLaMulta (d : DelitoDeLaPersonaFisica) (meses : Nat) :
    multaPersonaJuridica { d with penaImpuestaEnMeses := meses } = multaPersonaJuridica d :=
  rfl

/-- [CP 310bis] La persona jurídica responsable responde siempre con alguna multa: no hay supuesto de
responsabilidad sin multa. -/
example : RespondeLaPersonaJuridica { penaMaximaEnMeses := pena305.prisionMaximaMeses } := by decide

/-- [CP 310bis] Sin delito de este Título no responde. -/
example : ¬ (RespondeLaPersonaJuridica { delTituloXIV := false }) := by decide

/-- [CP 310bis] La prohibición para contratar con las Administraciones Públicas es potestativa: se
impone «además de las señaladas», pero como facultad («podrá imponerse»), y solo a la persona jurídica
declarada responsable. -/
def prohibicionParaContratar (responsable : Bool) (acordadaPorElJuez : Bool) : Bool :=
  responsable && acordadaPorElJuez

/-- [CP 310bis] A la persona jurídica responsable puede imponérsele además la prohibición para
contratar. -/
example : prohibicionParaContratar true true = true := by decide

/-- [CP 310bis] Ser responsable no basta: sin acuerdo judicial no hay prohibición para contratar,
porque el precepto la configura como potestad y no como efecto automático. -/
example : prohibicionParaContratar true false = false := by decide

/-- [CP 310bis] Sin responsabilidad de la persona jurídica no cabe la prohibición para contratar. -/
example : prohibicionParaContratar false true = false := by decide

/-- [CP 310bis] La prohibición para contratar siempre acompaña a la responsabilidad de la persona
jurídica y nunca la sustituye: exige las dos cosas. -/
theorem laProhibicionParaContratarEsPotestativa (responsable acordada : Bool)
    (h : prohibicionParaContratar responsable acordada = true) :
    responsable = true ∧ acordada = true := by
  unfold prohibicionParaContratar at h
  rw [Bool.and_eq_true] at h
  exact h
