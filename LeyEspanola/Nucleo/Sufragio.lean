import LeyEspanola.Nucleo.Personas

/-!
# Sufragio

Vocabulario común del derecho de sufragio: los caracteres con que se eligen las Cámaras ([CE 68.1],
[CE 69.2]), el comicio en que se plantea cada elección y el derecho del art. 23 afectado ([CE 13.2]),
y quién es titular de esos derechos cuando está en juego el sufragio de los extranjeros ([CE 13.2]).

Lo usan el Título I, Capítulo primero (art. 13.2) y el Título III, Capítulo primero (arts. 68 y 69).

La bifurcación interpretativa del art. 13.2 —si la reciprocidad es requisito de cada caso o criterio
que la ley pondera— viaja con la definición como parámetro booleano: el módulo que la necesita la
expone en sus propios `Criterios`.
-/

namespace LeyEspanola

/-- [CE 68.1] [CE 69.2] Caracteres del sufragio con que se eligen las Cámaras: universal, libre,
igual, directo y secreto. -/
structure Sufragio where
  universal : Bool := true
  libre : Bool := true
  igual : Bool := true
  directo : Bool := true
  secreto : Bool := true
  deriving Repr, DecidableEq

/-- [CE 68.1] El sufragio es válido si reúne los cinco caracteres. -/
def Sufragio.Valido (s : Sufragio) : Prop :=
  s.universal = true ∧ s.libre = true ∧ s.igual = true ∧ s.directo = true ∧ s.secreto = true

instance (s : Sufragio) : Decidable s.Valido := by
  unfold Sufragio.Valido; infer_instance

/-- [CE 13.2] Comicio en el que se plantea la titularidad del sufragio. La excepción del precepto
sólo alcanza a las elecciones municipales. -/
inductive Comicio where
  | municipales
  | generales
  /-- Elecciones al parlamento de una comunidad autónoma. -/
  | autonomicas
  deriving Repr, DecidableEq

/-- [CE 13.2] Derechos reconocidos en el art. 23: la excepción del precepto alcanza solo al sufragio
activo y pasivo, no al acceso a funciones y cargos públicos del art. 23.2. -/
inductive DerechoDel23 where
  /-- Art. 23.1: sufragio activo. -/
  | sufragioActivo
  /-- Art. 23.1: sufragio pasivo. -/
  | sufragioPasivo
  /-- Art. 23.2: acceder en condiciones de igualdad a las funciones y cargos públicos. -/
  | accesoAFuncionesYCargosPublicos
  deriving Repr, DecidableEq

/-- [CE 13.2] Supuesto de titularidad: quién, en qué comicio, con qué derecho del art. 23 y si
concurren el tratado o la ley y la reciprocidad. -/
structure TitularidadDelSufragio where
  condicion : Condicion
  comicio : Comicio
  derecho : DerechoDel23
  /-- Un tratado atribuye el derecho a los extranjeros. -/
  tratado : Bool
  /-- Una ley lo atribuye. -/
  ley : Bool
  /-- Se atiende a criterios de reciprocidad. -/
  reciprocidad : Bool
  deriving Repr, DecidableEq

/-- [CE 13.2] La excepción del precepto: sufragio activo o pasivo en las elecciones municipales,
establecido por tratado o por ley y, cuando `reciprocidadEsRequisito`, con reciprocidad. -/
def TitularidadDelSufragio.CumpleExcepcionMunicipal (t : TitularidadDelSufragio)
    (reciprocidadEsRequisito : Bool := true) : Prop :=
  t.comicio = .municipales ∧ t.derecho ≠ .accesoAFuncionesYCargosPublicos ∧
    (t.tratado = true ∨ t.ley = true) ∧
      (reciprocidadEsRequisito = false ∨ t.reciprocidad = true)

instance (t : TitularidadDelSufragio) (b : Bool) : Decidable (t.CumpleExcepcionMunicipal b) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- [CE 13.2] Sólo los españoles son titulares de los derechos del art. 23, salvo lo que, atendiendo
a criterios de reciprocidad, establezca un tratado o una ley para el sufragio activo y pasivo en las
elecciones municipales. -/
def TitularidadDelSufragio.EsTitular (t : TitularidadDelSufragio)
    (reciprocidadEsRequisito : Bool := true) : Prop :=
  t.condicion.esEspanol = true ∨ t.CumpleExcepcionMunicipal reciprocidadEsRequisito

instance (t : TitularidadDelSufragio) (b : Bool) : Decidable (t.EsTitular b) :=
  inferInstanceAs (Decidable (_ ∨ _))

end LeyEspanola
