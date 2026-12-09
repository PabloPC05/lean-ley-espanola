/-!
# Tipos comunes del IRPF (Ley 35/2006)

Vocabulario aritmético y tributario compartido por los módulos de `LeyEspanola/IRPF/`:

* `Centimos` (`Nat`) y `Saldo` (`Int`): todos los importes monetarios se representan en
  **céntimos de euro** (`1 euro = 100 céntimos`, con constructor auxiliar `euros`) para operar
  con aritmética entera exacta y decidible (`decide`), evitando coma flotante.
* `PuntosBasicos` (`Nat`): tipos impositivos y porcentajes expresados en centésimas de punto
  porcentual (`1 % = 100`, `9,50 % = 950`, `10,05 % = 1005`, `1,10 % = 110`).
* `TramoEscala` y `aplicarEscala`: cálculo progresivo por tramos (arts. 63, 66, 74 y 76 LIRPF).
* Tipos personales y territoriales comunes (`GradoDiscapacidad`, `RegimenTerritorial`,
  `ClaseRenta`, `Fecha`).

Simplificaciones:
* El redondeo al céntimo en operaciones porcentuales usa división entera truncada (`/` en `Nat`),
  igual que la convención de cálculo exacto sin punto flotante; las diferencias de 1 céntimo
  respecto al redondeo al céntimo más próximo del art. 11 de la Ley 46/1998 no alteran los
  umbrales ni los requisitos normativos. El redondeo del art. 11 está disponible aparte, en
  `divRedondeoMitadArriba`, para los repartos en que el céntimo sí se nota; no se aplica por defecto
  porque cambiaría las definiciones y los teoremas ya probados con `/`.
  Caso: un 15 % sobre 333 céntimos (3,33 €) da `333 * 1500 / 10000 = 49` céntimos en división
  entera frente a 50 céntimos con redondeo simétrico.
  Fuente: Ley 46/1998, de 17 de diciembre, sobre introducción del euro, art. 11 (regla de redondeo
  al céntimo más próximo).
-/

namespace LeyEspanola.IRPF

/-- Importe no negativo expresado en céntimos de euro (`1 € = 100`). -/
abbrev Centimos := Nat

/-- Importe con signo expresado en céntimos de euro (rendimientos netos, saldos, cuota diferencial). -/
abbrev Saldo := Int

/-- Porcentaje expresado en puntos básicos (`1 % = 100`, `9,50 % = 950`, `100 % = 10000`). -/
abbrev PuntosBasicos := Nat

/-- Convierte euros enteros a céntimos de euro. -/
def euros (n : Nat) : Centimos := n * 100

/-- Convierte euros con signo a saldo en céntimos de euro. -/
def eurosInt (n : Int) : Saldo := n * 100

/-- Aplica un porcentaje en puntos básicos (`100 % = 10000`) a una base no negativa en céntimos. -/
def aplicarPB (base : Centimos) (pb : PuntosBasicos) : Centimos :=
  (base * pb) / 10000

/-- Aplica un porcentaje entero (`pct` %) a una base no negativa en céntimos. -/
def aplicarPorcentaje (base : Centimos) (pct : Nat) : Centimos :=
  (base * pct) / 100

/-- División de `a` entre `b` redondeando al céntimo más próximo y las mitades hacia arriba: `(2 * a + b) /
(2 * b)`, que es `⌊a / b + 1/2⌋`, el redondeo del art. 11 de la Ley 46/1998, de 17 de diciembre, sobre
introducción del euro. `b = 0` devuelve 0, como `/`.

Cuándo conviene frente a `/` truncado: la división truncada es la convención de todo
`LeyEspanola/IRPF/` y con ella están enunciados `aplicarPB`, `aplicarPorcentaje` y los teoremas y los
casos que los usan, así que sigue siendo la que hay que aplicar cuando lo que se mide son importes
sujetos a umbrales o a requisitos que un céntimo no altera. Esta función es para lo que el precepto
manda redondear de verdad y el céntimo se nota: los repartos entre cotitulares y los prorrateos de la
disposición adicional trigésima tercera y del art. 84.6, y las cuantías que la Administración publica ya
redondeadas. No se usa para reenunciar las definiciones existentes: haría falsos los teoremas que ya
están probados sobre `/`. -/
def divRedondeoMitadArriba (a b : Nat) : Nat :=
  (2 * a + b) / (2 * b)

/-- Parte positiva de un saldo: `max 0 s` como `Centimos`. -/
def partePositiva (s : Saldo) : Centimos :=
  s.toNat

/-- Parte negativa (en valor absoluto) de un saldo: `max 0 (-s)` como `Centimos`. -/
def parteNegativa (s : Saldo) : Centimos :=
  (-s).toNat

/-- Mínimo de dos importes en céntimos. -/
def minCentimos (a b : Centimos) : Centimos :=
  if a ≤ b then a else b

/-- Resta truncada en cero (`a - b` en `Nat`, alias explícito para claridad tributaria). -/
def restarSinNegativo (a b : Centimos) : Centimos :=
  a - b

/-- Un tramo de una tarifa progresiva por escalones (arts. 63, 66, 74, 76 LIRPF).
`hasta` es la base liquidable hasta la que se aplica la cuota íntegra acumulada `cuotaPrevia`,
y `tipoPB` es el tipo marginal en puntos básicos sobre el resto que exceda de `hasta`. -/
structure TramoEscala where
  /-- Base liquidable acumulada al inicio del tramo, en céntimos. -/
  hasta : Centimos
  /-- Cuota íntegra acumulada hasta `hasta`, en céntimos. -/
  cuotaPrevia : Centimos
  /-- Tipo aplicable al resto de base liquidable en este tramo, en puntos básicos (`9,50 % = 950`). -/
  tipoPB : PuntosBasicos
  deriving Repr, DecidableEq

/-- Aplica una escala progresiva ordenada de menor a mayor `hasta` a una base en céntimos.
Busca el tramo más alto cuyo `hasta ≤ base` y suma `cuotaPrevia + aplicarPB (base - hasta) tipoPB`. -/
def aplicarEscala (escala : List TramoEscala) (base : Centimos) : Centimos :=
  let rec go (actual : Option TramoEscala) : List TramoEscala → Centimos
    | [] =>
      match actual with
      | none => 0
      | some t => t.cuotaPrevia + aplicarPB (base - t.hasta) t.tipoPB
    | t :: ts =>
      if t.hasta ≤ base then go (some t) ts
      else
        match actual with
        | none => 0
        | some prev => prev.cuotaPrevia + aplicarPB (base - prev.hasta) prev.tipoPB
  go none escala

/-- Grado de discapacidad relevante en la LIRPF (arts. 19, 53, 60, 81 bis). -/
inductive GradoDiscapacidad where
  /-- Sin discapacidad reconocida o grado inferior al 33 %. -/
  | ninguna
  /-- Grado igual o superior al 33 % e inferior al 65 %, sin necesidad de ayuda de terceras personas
  ni movilidad reducida. -/
  | grado33
  /-- Grado igual o superior al 33 % e inferior al 65 %, con necesidad de ayuda de terceras personas
  o movilidad reducida (art. 60.3 LIRPF). -/
  | grado33MovilidadOAsistencia
  /-- Grado igual o superior al 65 % (o incapacidad declarada judicialmente / curatela representativa,
  art. 60.3 LIRPF). -/
  | grado65OMas
  deriving Repr, DecidableEq

/-- ¿Tiene el sujeto discapacidad reconocida a efectos del IRPF (≥ 33 %)? -/
def GradoDiscapacidad.esDiscapacitado : GradoDiscapacidad → Bool
  | .ninguna => false
  | _ => true

/-- Régimen territorial fiscal dentro de España (art. 4 LIRPF). -/
inductive RegimenTerritorial where
  /-- Territorio común peninsular y Baleares. -/
  | territorioComun
  /-- Canarias (régimen económico y fiscal especial). -/
  | canarias
  /-- Ceuta o Melilla (deducción del art. 68.4 LIRPF). -/
  | ceutaYMelilla
  /-- Territorio foral del País Vasco (Concierto Económico). -/
  | paisVasco
  /-- Comunidad Foral de Navarra (Convenio Económico). -/
  | navarra
  deriving Repr, DecidableEq

/-- Clases de renta del IRPF (art. 44 LIRPF). -/
inductive ClaseRenta where
  /-- Renta general (art. 45 LIRPF). -/
  | general
  /-- Renta del ahorro (art. 46 LIRPF). -/
  | ahorro
  deriving Repr, DecidableEq

/-- Fecha simple (año, mes, día) para plazos, devengo y requisitos transitorios. -/
structure Fecha where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving Repr, DecidableEq

/-- Comparación cronológica `a ≤ b`. -/
def Fecha.le (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia ≤ b.dia)))

/-- Comparación cronológica estricta `a < b`. -/
def Fecha.lt (a b : Fecha) : Bool :=
  a.anio < b.anio ||
    (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia < b.dia)))

/-! ## Comprobaciones básicas -/

example : euros 12450 = 1245000 := by decide
example : aplicarPB (euros 12450) 950 = 118275 := by decide
example : aplicarPorcentaje (euros 1000) 30 = euros 300 := by decide
example : divRedondeoMitadArriba 800 100 = 8 := by decide
example : divRedondeoMitadArriba 333 100 = 3 := by decide
example : divRedondeoMitadArriba 335 100 = 3 := by decide
example : divRedondeoMitadArriba 349 100 = 3 := by decide
example : divRedondeoMitadArriba 350 100 = 4 := by decide
example : divRedondeoMitadArriba 150 100 = 2 := by decide
example : divRedondeoMitadArriba 149 100 = 1 := by decide
example : divRedondeoMitadArriba 0 7 = 0 := by decide
example : divRedondeoMitadArriba 7 0 = 0 := by decide
example : divRedondeoMitadArriba (333 * 1500) 10000 = 50 := by decide
example : aplicarPB 333 1500 = 49 := by decide
example : partePositiva (-500) = 0 := by decide
example : parteNegativa (-500) = 500 := by decide
example : Fecha.le ⟨2012, 12, 31⟩ ⟨2013, 1, 1⟩ = true := by decide
example : Fecha.le ⟨2013, 1, 1⟩ ⟨2012, 12, 31⟩ = false := by decide

/-- `aplicarPB` con tipo 0 % siempre devuelve 0. -/
theorem aplicarPB_cero (base : Centimos) : aplicarPB base 0 = 0 := by
  simp [aplicarPB]

/-- `aplicarPB` sobre base 0 siempre devuelve 0. -/
theorem aplicarPB_base_cero (pb : PuntosBasicos) : aplicarPB 0 pb = 0 := by
  simp [aplicarPB]

/-- `aplicarPB` con tipo 100 % (`10000` pb) devuelve exactamente la base. -/
theorem aplicarPB_cien (base : Centimos) : aplicarPB base 10000 = base := by
  simp [aplicarPB]

/-- `partePositiva` y `parteNegativa` nunca son ambas estrictamente positivas. -/
theorem partePositiva_negativa_excluyentes (s : Saldo) :
    partePositiva s = 0 ∨ parteNegativa s = 0 := by
  unfold partePositiva parteNegativa
  cases s with
  | ofNat n =>
    right
    cases n <;> rfl
  | negSucc n =>
    left
    rfl

end LeyEspanola.IRPF
