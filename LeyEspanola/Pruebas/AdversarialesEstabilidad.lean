import LeyEspanola.Presupuestaria.EstabilidadPresupuestaria

/-!
# Pruebas adversariales de la estabilidad presupuestaria (LO 2/2012)

Casos límite y propiedades de seguridad sobre los límites de deuda, el déficit estructural, la regla
de gasto, el periodo medio de pago y las medidas coercitivas de la **Ley Orgánica 2/2012, de 27 de
abril, de Estabilidad Presupuestaria y Sostenibilidad Financiera** (LOEPSF), escritos contra el texto
del BOE (`fuentes/es/BOE-A-2012-5730.md`) y no contra los `example` del módulo probado
(`LeyEspanola/Presupuestaria/EstabilidadPresupuestaria.lean`).

Cada bloque busca la frontera exacta —el cupo que cabe justo y el punto básico que se pasa, el gasto
computable que llega a la tasa y el euro que la excede, el día 89 y el 90 del depósito— y la
propiedad que debe valer para cualquier dato: que el reparto del art. 13.1 nunca asigne más de lo que
el límite permite, que la Seguridad Social no añada techo de deuda, que ni un céntimo de gasto por
encima de la tasa de referencia pase la regla de gasto, que un periodo medio de pago de un día más
del plazo de morosidad no sea sostenible y que la medida coercitiva no se acuerde sin ninguno de los
hechos del art. 25.1.

Los puntos básicos son `Nat` (100 % = 10 000) y los importes céntimos de euro (`euros n` = `n * 100`),
como en `LeyEspanola.Presupuestaria.Tipos`; los porcentajes se truncan al céntimo inferior, de modo que
la frontera de un punto básico comprueba a la vez la regla y la truncación.

Cobertura: 179 comprobaciones `example ... := by decide`, 55 teoremas de propiedad y dos excepciones
tipo del art. 11.3, en ocho bloques, con los casos negativos aislados: cada uno dice qué condición
falla y cuáles se cumplen.

Los ficheros probados no se editan y estas pruebas se escriben sin Mathlib: donde `omega` no llega
—algunas variables de tipo abreviado (`PuntosBasicos`, `Centimos`, `Saldo`) y los cocientes con
divisor— se usan los lemas de `Nat` (`Nat.div_mul_le_self`, `Nat.add_div`, `Nat.div_le_of_le_mul`) y
de `Int` (`Int.sub_neg_of_lt`).

1. El límite global del 60 por ciento y el reparto 44/13/3 del art. 13.1, con el reparto proporcional
   cuando la normativa europea fija otro límite: 55, 50, 45, 36, 65 y 70 por ciento, la truncación a
   puntos básicos enteros y la ausencia de cupo de la Seguridad Social.
2. El reparto en dinero: los cupos en céntimos, el 13 por ciento del PIB regional de cada Comunidad
   (art. 13.1, párrafo tercero) y el techo conjunto del 60 por ciento del PIB.
3. El techo del endeudamiento neto (art. 13.2) y la única puerta para superarlo (art. 13.3).
4. La autorización por ley del art. 13.4 y la que se tiene en cuenta para autorizar a las
   Corporaciones Locales (art. 13.5).
5. El periodo medio de pago: la sostenibilidad de la deuda comercial (art. 4.2), el plan de tesorería
   del art. 13.6 y las cuatro condiciones de la sostenibilidad financiera.
6. El déficit estructural: el cero, el 0,4 por ciento con reformas y el límite europeo inferior
   (art. 11.2), la excepción del art. 11.3 con mayoría absoluta del Congreso y la minoración del
   límite de la Administración central por el déficit de la Seguridad Social (art. 11.5).
7. La regla de gasto (art. 12.1): el gasto computable del art. 12.2, la tasa de referencia, la senda
   del plan, los cambios normativos del art. 12.4 y el destino a deuda del exceso de ingresos
   (art. 12.5).
8. Las medidas coercitivas (arts. 25 y 26): los cuatro hechos del art. 25.1, el plazo de quince días,
   el depósito del 0,2 por ciento del PIB y el 2,8 por ciento de los ingresos no financieros de las
   entidades locales (DF6), los tres y seis meses del depósito, la comisión de expertos, la ejecución
   forzosa con la mayoría absoluta del Senado del art. 26.1 y la disolución del art. 26.3.

Lo que estas pruebas dejan a la vista y no se corrige aquí, porque el fichero probado no se edita:

* El reparto del art. 13.1 se trunca a puntos básicos enteros y, cuando el límite no es múltiplo de
  60, no agota el techo: con el 55 por ciento quedan 5 499 de 5 500 puntos asignados y con el 50 por
  ciento 4 999 de 5 000. `elRepartoNoPierdeMasDeDosPuntos` acota la merma a dos puntos básicos
  (0,02 por ciento del PIB: en un PIB de un billón de euros, 200 millones) sin que la ley diga a quién
  corresponden.
* La Seguridad Social no tiene cupo propio y `limiteDeDeuda` le aplica el 44 por ciento de la
  Administración central, pero cada techo se mide por separado: si las dos llegasen a su límite, la
  deuda conjunta sería el 88 por ciento del PIB. El módulo no comprueba la suma, que es la lectura
  correcta del art. 13.1 —la deuda de la Seguridad Social «se computa» dentro del cupo de la
  Administración central— y aquí queda como propiedad de la que hay que acordarse al encadenar los dos
  límites.
* `DeficitEstructural.deficit` resta con la resta truncada de `Nat`: unas medidas excepcionales
  mayores que el déficit ajustado del ciclo dan cero y no un superávit estructural.
* La excepción del art. 11.3 exige que la tasa de crecimiento real del PIB sea negativa, de modo que
  un crecimiento del 0 por ciento en una recesión grave no permite acogerse a ella.
* `importeDelDeposito` y `importeDelDepositoDeUnaEntidadLocal` toman bases distintas —el PIB y los
  ingresos no financieros—, de modo que la misma cifra de partida produce depósitos catorce veces
  distintos: es la diferencia que introduce la DF6 para las entidades locales.

Los nombres de las definiciones se citan sin prefijo de módulo: el fichero importa un solo módulo y no
hay colisión con `LeyEspanola.Presupuestaria.Tipos`.
-/

namespace LeyEspanola.Pruebas.AdversarialesEstabilidad

open LeyEspanola
open LeyEspanola.Presupuestaria
open LeyEspanola.Presupuestaria.EstabilidadPresupuestaria

/-! ## 1. El límite global del 60 por ciento y su reparto (art. 13.1) -/

/-- [LOEPSF 13.1] El límite del conjunto de las Administraciones Públicas es el 60 por ciento del PIB
nacional nominal, esto es, 6 000 puntos básicos. -/
example : limiteDeudaGlobal = 6000 := by decide

/-- [LOEPSF 13.1] El reparto del 60 por ciento: 44 puntos para la Administración central. -/
example : cupoDeDeuda limiteDeudaGlobal .administracionCentral = 4400 := by decide

/-- [LOEPSF 13.1] 13 puntos para el conjunto de las Comunidades Autónomas. -/
example : cupoDeDeuda limiteDeudaGlobal .comunidadesAutonomas = 1300 := by decide

/-- [LOEPSF 13.1] 3 puntos para el conjunto de las Corporaciones Locales. -/
example : cupoDeDeuda limiteDeudaGlobal .corporacionesLocales = 300 := by decide

/-- [LOEPSF 13.1] La Seguridad Social no recibe cupo propio: su deuda se computa en el de la
Administración central. -/
example : cupoDeDeuda limiteDeudaGlobal .seguridadSocial = 0 := by decide

/-- [LOEPSF 13.1] Los tres cupos suman exactamente el 60 por ciento del PIB: 44 + 13 + 3. -/
example : cupoDeDeuda limiteDeudaGlobal .administracionCentral +
    cupoDeDeuda limiteDeudaGlobal .comunidadesAutonomas +
    cupoDeDeuda limiteDeudaGlobal .corporacionesLocales = 6000 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el límite europeo del 55 por ciento el reparto mantiene las
proporciones: 4 033 puntos para la Administración central. -/
example : cupoDeDeuda 5500 .administracionCentral = 4033 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el 55 por ciento, 1 191 puntos para las Comunidades
Autónomas. -/
example : cupoDeDeuda 5500 .comunidadesAutonomas = 1191 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el 55 por ciento, 275 puntos para las Corporaciones Locales. -/
example : cupoDeDeuda 5500 .corporacionesLocales = 275 := by decide

/-- Con el 55 por ciento el reparto se queda un punto básico por debajo del techo: 4 033 + 1 191 +
275 = 5 499. -/
example : cupoDeDeuda 5500 .administracionCentral + cupoDeDeuda 5500 .comunidadesAutonomas +
    cupoDeDeuda 5500 .corporacionesLocales = 5499 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el 50 por ciento: 3 666, 1 083 y 250 puntos. -/
example : cupoDeDeuda 5000 .administracionCentral = 3666 ∧
    cupoDeDeuda 5000 .comunidadesAutonomas = 1083 ∧
    cupoDeDeuda 5000 .corporacionesLocales = 250 := by decide

/-- Con el 50 por ciento también se pierde un punto: 4 999. -/
example : cupoDeDeuda 5000 .administracionCentral + cupoDeDeuda 5000 .comunidadesAutonomas +
    cupoDeDeuda 5000 .corporacionesLocales = 4999 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el 45 por ciento el reparto es exacto: 3 300, 975 y 225. -/
example : cupoDeDeuda 4500 .administracionCentral = 3300 ∧
    cupoDeDeuda 4500 .comunidadesAutonomas = 975 ∧
    cupoDeDeuda 4500 .corporacionesLocales = 225 := by decide

/-- Con el 45 por ciento (4 500 = 60 × 75) no se pierde nada. -/
example : cupoDeDeuda 4500 .administracionCentral + cupoDeDeuda 4500 .comunidadesAutonomas +
    cupoDeDeuda 4500 .corporacionesLocales = 4500 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el 36 por ciento: 2 640, 780 y 180 puntos. -/
example : cupoDeDeuda 3600 .administracionCentral = 2640 ∧
    cupoDeDeuda 3600 .comunidadesAutonomas = 780 ∧
    cupoDeDeuda 3600 .corporacionesLocales = 180 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Un límite europeo más alto también se reparte en las mismas
proporciones: con el 65 por ciento, 4 766, 1 408 y 325. -/
example : cupoDeDeuda 6500 .administracionCentral = 4766 ∧
    cupoDeDeuda 6500 .comunidadesAutonomas = 1408 ∧
    cupoDeDeuda 6500 .corporacionesLocales = 325 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el 70 por ciento: 5 133, 1 516 y 350 puntos. -/
example : cupoDeDeuda 7000 .administracionCentral = 5133 ∧
    cupoDeDeuda 7000 .comunidadesAutonomas = 1516 ∧
    cupoDeDeuda 7000 .corporacionesLocales = 350 := by decide

/-- El reparto se calcula sobre el límite que se reciba: con un límite de 60 puntos básicos (0,6 por
ciento del PIB) los cupos son 44, 13 y 3. -/
example : cupoDeDeuda 60 .administracionCentral = 44 ∧
    cupoDeDeuda 60 .comunidadesAutonomas = 13 ∧
    cupoDeDeuda 60 .corporacionesLocales = 3 := by decide

/-- La truncación se come el reparto entero cuando el límite es de un punto básico: 44/60, 13/60 y
3/60 dan cero y el techo queda sin asignar. -/
example : cupoDeDeuda 1 .administracionCentral = 0 ∧
    cupoDeDeuda 1 .comunidadesAutonomas = 0 ∧
    cupoDeDeuda 1 .corporacionesLocales = 0 := by decide

/-- Con 59 puntos básicos los cupos son 43, 12 y 2: se pierden dos. -/
example : cupoDeDeuda 59 .administracionCentral + cupoDeDeuda 59 .comunidadesAutonomas +
    cupoDeDeuda 59 .corporacionesLocales = 57 := by decide

/-- El reparto de un punto básico porcentual (100 puntos básicos) deja 73, 21 y 5. -/
example : cupoDeDeuda 100 .administracionCentral = 73 ∧
    cupoDeDeuda 100 .comunidadesAutonomas = 21 ∧
    cupoDeDeuda 100 .corporacionesLocales = 5 := by decide

/-- La suma de dos cocientes con el mismo divisor nunca supera el cociente de la suma: es lo que
permite acotar el reparto por arriba sin rehacer la división. -/
theorem sumaDeCocientes (a b n : Nat) (hn : 0 < n) : a / n + b / n ≤ (a + b) / n := by
  rw [Nat.add_div hn]
  split <;> omega

/-- [LOEPSF 13.1] Con cualquier límite de la forma 60 · k el reparto es proporcional: la
Administración central recibe 44 · k puntos básicos. -/
theorem elRepartoCentralEsProporcional (k : Nat) :
    cupoDeDeuda (60 * k) .administracionCentral = 44 * k := by
  show 60 * k * 44 / 60 = 44 * k
  rw [show 60 * k * 44 = 60 * (44 * k) by ac_rfl]
  exact Nat.mul_div_right (44 * k) (by decide : 0 < 60)

/-- [LOEPSF 13.1] Y las Comunidades Autónomas, 13 · k puntos básicos. -/
theorem elRepartoAutonomicoEsProporcional (k : Nat) :
    cupoDeDeuda (60 * k) .comunidadesAutonomas = 13 * k := by
  show 60 * k * 13 / 60 = 13 * k
  rw [show 60 * k * 13 = 60 * (13 * k) by ac_rfl]
  exact Nat.mul_div_right (13 * k) (by decide : 0 < 60)

/-- [LOEPSF 13.1] Y las Corporaciones Locales, 3 · k puntos básicos. -/
theorem elRepartoLocalEsProporcional (k : Nat) :
    cupoDeDeuda (60 * k) .corporacionesLocales = 3 * k := by
  show 60 * k * 3 / 60 = 3 * k
  rw [show 60 * k * 3 = 60 * (3 * k) by ac_rfl]
  exact Nat.mul_div_right (3 * k) (by decide : 0 < 60)

/-- [LOEPSF 13.1] Cuando el límite es múltiplo de 60 el reparto agota el techo: 44 · k + 13 · k +
3 · k = 60 · k. -/
theorem elRepartoProporcionalAgotaElLimite (k : Nat) :
    cupoDeDeuda (60 * k) .administracionCentral +
      cupoDeDeuda (60 * k) .comunidadesAutonomas +
      cupoDeDeuda (60 * k) .corporacionesLocales = 60 * k := by
  rw [elRepartoCentralEsProporcional, elRepartoAutonomicoEsProporcional,
    elRepartoLocalEsProporcional, ← Nat.add_mul, ← Nat.add_mul]

/-- [LOEPSF 13.1] El reparto nunca asigna más de lo que el límite permite: la suma de los tres cupos
no supera el techo, con cualquier límite y no solo con los múltiplos de 60. -/
theorem elRepartoNuncaSuperaElLimite (limite : Nat) :
    cupoDeDeuda limite .administracionCentral + cupoDeDeuda limite .comunidadesAutonomas +
      cupoDeDeuda limite .corporacionesLocales ≤ limite := by
  have h1 : limite * 44 / 60 + limite * 13 / 60 ≤ (limite * 44 + limite * 13) / 60 :=
    sumaDeCocientes _ _ _ (by decide)
  have h2 : (limite * 44 + limite * 13) / 60 + limite * 3 / 60 ≤
      (limite * 44 + limite * 13 + limite * 3) / 60 := sumaDeCocientes _ _ _ (by decide)
  have h3 : (limite * 44 + limite * 13 + limite * 3) / 60 = limite := by
    have hsum : limite * 44 + limite * 13 + limite * 3 = 60 * limite := by omega
    rw [hsum, Nat.mul_div_right limite (by decide : 0 < 60)]
  show limite * 44 / 60 + limite * 13 / 60 + limite * 3 / 60 ≤ limite
  omega

/-- [LOEPSF 13.1] La truncación a puntos básicos enteros no deja sin asignar más de dos puntos del
techo: `limite ≤ suma + 2` para cualquier límite. -/
theorem elRepartoNoPierdeMasDeDosPuntos (limite : Nat) :
    limite ≤ cupoDeDeuda limite .administracionCentral + cupoDeDeuda limite .comunidadesAutonomas +
      cupoDeDeuda limite .corporacionesLocales + 2 := by
  have h1a : 60 * (limite * 44 / 60) + limite * 44 % 60 = limite * 44 := Nat.div_add_mod _ _
  have h1b : limite * 44 % 60 < 60 := Nat.mod_lt _ (by decide)
  have h2a : 60 * (limite * 13 / 60) + limite * 13 % 60 = limite * 13 := Nat.div_add_mod _ _
  have h2b : limite * 13 % 60 < 60 := Nat.mod_lt _ (by decide)
  have h3a : 60 * (limite * 3 / 60) + limite * 3 % 60 = limite * 3 := Nat.div_add_mod _ _
  have h3b : limite * 3 % 60 < 60 := Nat.mod_lt _ (by decide)
  show limite ≤ limite * 44 / 60 + limite * 13 / 60 + limite * 3 / 60 + 2
  omega

/-- [LOEPSF 13.1] Ningún subsector recibe un cupo mayor que el techo global. -/
theorem elCupoDeCadaSubsectorCabeEnElLimite (limite : Nat) (s : Subsector) :
    cupoDeDeuda limite s ≤ limite := by
  cases s
  · show limite * 44 / 60 ≤ limite
    exact Nat.div_le_of_le_mul (by omega)
  · show limite * 13 / 60 ≤ limite
    exact Nat.div_le_of_le_mul (by omega)
  · show limite * 3 / 60 ≤ limite
    exact Nat.div_le_of_le_mul (by omega)
  · show 0 ≤ limite
    exact Nat.zero_le limite

/-- [LOEPSF 13.1, párrafo segundo] Un límite europeo más bajo nunca amplía el cupo de ningún
subsector: el reparto se contrae con el techo. -/
theorem elCupoSeContraeConElLimite {l1 l2 : Nat} (h : l1 ≤ l2) (s : Subsector) :
    cupoDeDeuda l1 s ≤ cupoDeDeuda l2 s := by
  cases s <;> simp only [cupoDeDeuda]
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  · exact Nat.le_refl 0

/-- [LOEPSF 13.1] La Seguridad Social no tiene cupo propio con ningún límite. -/
theorem laSeguridadSocialNoTieneCupoPropio (limite : Nat) :
    cupoDeDeuda limite .seguridadSocial = 0 := rfl

/-! ## 2. El reparto en dinero y el 13 por ciento regional (art. 13.1) -/

/-- [LOEPSF 13.1] Con un PIB de un millón de euros, el límite de la Administración central son
440 000 euros: el 44 por ciento. -/
example : limiteDeDeuda .administracionCentral (euros 1000000) = euros 440000 := by decide

/-- [LOEPSF 13.1] Y el de las Comunidades Autónomas, 130 000 euros. -/
example : limiteDeDeuda .comunidadesAutonomas (euros 1000000) = euros 130000 := by decide

/-- [LOEPSF 13.1] Y el de las Corporaciones Locales, 30 000 euros. -/
example : limiteDeDeuda .corporacionesLocales (euros 1000000) = euros 30000 := by decide

/-- [LOEPSF 13.1] La Seguridad Social tiene el mismo techo que la Administración central: 440 000
euros sobre el mismo PIB. -/
example : limiteDeDeuda .seguridadSocial (euros 1000000) = euros 440000 := by decide

/-- Si las dos llegasen a su techo, la deuda conjunta sería el 88 por ciento del PIB: el modelo mide
cada límite por separado y no comprueba la suma. -/
example : limiteDeDeuda .seguridadSocial (euros 1000000) + limiteDeDeuda .administracionCentral
    (euros 1000000) = euros 880000 := by decide

/-- [LOEPSF 13.1] Con un PIB de un billón de euros, el 44 por ciento son 440 000 millones. -/
example : limiteDeDeuda .administracionCentral (euros 1000000000000) =
    euros 440000000000 := by decide

/-- [LOEPSF 13.1] Con ese mismo PIB, el 13 por ciento son 130 000 millones. -/
example : limiteDeDeuda .comunidadesAutonomas (euros 1000000000000) = euros 130000000000 := by decide

/-- [LOEPSF 13.1] Y el 3 por ciento de las Corporaciones Locales, 30 000 millones. -/
example : limiteDeDeuda .corporacionesLocales (euros 1000000000000) = euros 30000000000 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Con el límite europeo del 55 por ciento y un PIB de un millón de
euros, la Administración central baja a 403 300 euros. -/
example : limiteDeDeuda .administracionCentral (euros 1000000) 5500 = euros 403300 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Y las Comunidades Autónomas a 119 100 euros. -/
example : limiteDeDeuda .comunidadesAutonomas (euros 1000000) 5500 = euros 119100 := by decide

/-- [LOEPSF 13.1, párrafo segundo] Y las Corporaciones Locales a 27 500 euros. -/
example : limiteDeDeuda .corporacionesLocales (euros 1000000) 5500 = euros 27500 := by decide

/-- [LOEPSF 13.1, párrafo tercero] Cada Comunidad Autónoma no puede superar el 13 por ciento de su PIB
regional: con 200 000 euros de PIB regional, 26 000 euros. -/
example : limiteDeDeudaDeCadaComunidad (euros 200000) = euros 26000 := by decide

/-- [LOEPSF 13.1, párrafo tercero] Con un PIB regional de un millón de euros, 130 000 euros. -/
example : limiteDeDeudaDeCadaComunidad (euros 1000000) = euros 130000 := by decide

/-- [LOEPSF 13.1] El reparto se trunca al céntimo: con un PIB de un euro, el 44 por ciento son 44
céntimos y el 3 por ciento, 3 céntimos. -/
example : limiteDeDeuda .administracionCentral (euros 1) = 44 ∧
    limiteDeDeuda .corporacionesLocales (euros 1) = 3 := by decide

/-- [LOEPSF 13.1] La Seguridad Social consume el cupo de la Administración central: su límite es el
mismo que el de ella. -/
theorem laSeguridadSocialConsumeElCupoCentral (pibNacional : Centimos)
    (limite : Nat := limiteDeudaGlobal) :
    limiteDeDeuda .seguridadSocial pibNacional limite =
      limiteDeDeuda .administracionCentral pibNacional limite := rfl

/-- [LOEPSF 13.1, párrafo tercero] El límite de cada Comunidad es el 13 por ciento de su PIB regional,
es decir, la aplicación de 1 300 puntos básicos. -/
theorem elLimiteDeCadaComunidadEsElTrecePorCiento (pibRegional : Centimos) :
    limiteDeDeudaDeCadaComunidad pibRegional = aplicarPuntosBasicos pibRegional 1300 := rfl

/-- [LOEPSF 13.1] Los tres cupos en dinero caben en el PIB: el techo del conjunto nunca se rebasa al
sumar los de los subsectores. -/
theorem losTresCuposCabenEnElPib (pib : Centimos) :
    limiteDeDeuda .administracionCentral pib + limiteDeDeuda .comunidadesAutonomas pib +
      limiteDeDeuda .corporacionesLocales pib ≤ pib := by
  have h1 : pib * 4400 / 10000 + pib * 1300 / 10000 ≤ (pib * 4400 + pib * 1300) / 10000 :=
    sumaDeCocientes _ _ _ (by decide)
  have h2 : (pib * 4400 + pib * 1300) / 10000 + pib * 300 / 10000 ≤
      (pib * 4400 + pib * 1300 + pib * 300) / 10000 := sumaDeCocientes _ _ _ (by decide)
  have h3 : (pib * 4400 + pib * 1300 + pib * 300) / 10000 ≤ pib :=
    Nat.div_le_of_le_mul (by
      rw [← Nat.mul_add, ← Nat.mul_add, Nat.mul_comm pib (4400 + 1300 + 300)]
      exact Nat.mul_le_mul_right pib (by decide))
  simp only [limiteDeDeuda, cupoDeDeuda, limiteDeudaGlobal, aplicarPuntosBasicos,
    show 6000 * 44 / 60 = 4400 by decide, show 6000 * 13 / 60 = 1300 by decide,
    show 6000 * 3 / 60 = 300 by decide]
  calc pib * 4400 / 10000 + pib * 1300 / 10000 + pib * 300 / 10000
      = (pib * 4400 / 10000 + pib * 1300 / 10000) + pib * 300 / 10000 := rfl
    _ ≤ (pib * 4400 + pib * 1300) / 10000 + pib * 300 / 10000 :=
        Nat.add_le_add_right h1 _
    _ ≤ (pib * 4400 + pib * 1300 + pib * 300) / 10000 := h2
    _ ≤ pib := h3

/-- [LOEPSF 13.1] El 44 por ciento en dinero no supera el PIB: el techo de un subsector tampoco puede
rebasar el del conjunto. -/
theorem elLimiteDeLaAdministracionCentralCabeEnElPib (pib : Centimos) :
    limiteDeDeuda .administracionCentral pib ≤ pib := by
  simp only [limiteDeDeuda, cupoDeDeuda, limiteDeudaGlobal, aplicarPuntosBasicos,
    show 6000 * 44 / 60 = 4400 by decide]
  refine Nat.div_le_of_le_mul ?_
  rw [Nat.mul_comm 10000 pib]
  exact Nat.mul_le_mul_left pib (by decide : 4400 ≤ 10000)

/-! ## 3. El techo del endeudamiento neto (arts. 13.2 y 13.3) -/

/-- [LOEPSF 13.2] Una deuda igual al límite todavía permite endeudarse netamente. -/
example : puedeEndeudarseNetamente (euros 440000) (euros 440000) := by decide

/-- [LOEPSF 13.2] Un céntimo por encima del límite ya lo impide. -/
example : ¬ puedeEndeudarseNetamente (euros 440001) (euros 440000) := by decide

/-- [LOEPSF 13.2] Una deuda muy inferior al límite deja margen. -/
example : puedeEndeudarseNetamente (euros 1) (euros 440000) := by decide

/-- [LOEPSF 13.2] Una deuda de cero sobre un límite de cero también cabe. -/
example : puedeEndeudarseNetamente 0 0 := by decide

/-- [LOEPSF 13.2] El techo queda dentro: la frontera del endeudamiento neto es el propio límite. -/
theorem elTechoDelEndeudamientoQuedaDentro (deuda limite : Centimos) :
    puedeEndeudarseNetamente deuda limite ↔ deuda ≤ limite := Iff.rfl

/-- [LOEPSF 13.2] Superar el límite en un céntimo basta para que la operación esté prohibida. -/
theorem elEndeudamientoNetoNoAdmiteUnCentimoMas (limite : Centimos) :
    ¬ puedeEndeudarseNetamente (limite + 1) limite :=
  Nat.not_le.mpr (Nat.lt_succ_self limite)

/-- [LOEPSF 13.3] La recesión grave apreciada por la mayoría absoluta del Congreso, con el PIB
cayendo y plan de reequilibrio, abre la puerta a superar el límite. -/
def excepcionDelArt11_3 : Excepcion :=
  { circunstancia := .recesionEconomicaGrave,
    votacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 },
    crecimientoRealDelPIB := -150, planDeReequilibrio := true,
    sostenibilidadAMedioPlazo := true }

/-- [LOEPSF 13.3] Con esa excepción sí cabe superar el límite de deuda. -/
example : puedeSuperarElLimiteDeDeuda excepcionDelArt11_3 := by decide

/-- [LOEPSF 13.3] Con 175 votos a favor sobre 350 diputados no hay mayoría absoluta y no cabe
superarlo. -/
example : ¬ puedeSuperarElLimiteDeDeuda
    { excepcionDelArt11_3 with
      votacionDelCongreso := { miembros := 350, aFavor := 175, enContra := 175 } } := by decide

/-- [LOEPSF 13.3] Sin plan de reequilibrio tampoco. -/
example : ¬ puedeSuperarElLimiteDeDeuda
    { excepcionDelArt11_3 with planDeReequilibrio := false } := by decide

/-- [LOEPSF 13.3] Una votación incoherente no alcanza la mayoría absoluta: 300 a favor y 100 en contra
sobre 350 diputados. -/
example : ¬ puedeSuperarElLimiteDeDeuda
    { excepcionDelArt11_3 with
      votacionDelCongreso := { miembros := 350, aFavor := 300, enContra := 100 } } := by decide

/-- [LOEPSF 13.3] Superar el límite de deuda exige exactamente lo mismo que el déficit excepcional del
art. 11.3: no hay una puerta propia. -/
theorem superarElLimiteExigeLaExcepcionDelArt11_3 (e : Excepcion) (c : Criterios) :
    puedeSuperarElLimiteDeDeuda e c ↔ procedeDeficitExcepcional e c := Iff.rfl

/-! ## 4. La autorización por ley y la de las Corporaciones Locales (arts. 13.4 y 13.5) -/

/-- [LOEPSF 13.4] El Estado ha de estar autorizado por ley para emitir deuda pública. -/
example : exigeAutorizacionLegalParaEndeudarse .administracionCentral = true := by decide

/-- [LOEPSF 13.4] Las Comunidades Autónomas también. -/
example : exigeAutorizacionLegalParaEndeudarse .comunidadesAutonomas = true := by decide

/-- [LOEPSF 13.4] Las Corporaciones Locales no: su autorización es la del art. 13.5. -/
example : exigeAutorizacionLegalParaEndeudarse .corporacionesLocales = false := by decide

/-- [LOEPSF 13.4] La Seguridad Social tampoco. -/
example : exigeAutorizacionLegalParaEndeudarse .seguridadSocial = false := by decide

/-- [LOEPSF 13.4] La Comunidad Autónoma autorizada por ley puede emitir. -/
example : emisionAutorizada .comunidadesAutonomas true := by decide

/-- [LOEPSF 13.4] Sin autorización legal, la emisión de la Comunidad Autónoma no es conforme. -/
example : ¬ emisionAutorizada .comunidadesAutonomas false := by decide

/-- [LOEPSF 13.4] El Estado sin autorización legal tampoco puede emitir. -/
example : ¬ emisionAutorizada .administracionCentral false := by decide

/-- [LOEPSF 13.4] La Corporación Local no necesita autorización legal previa: la exigencia no le
alcanza. -/
example : emisionAutorizada .corporacionesLocales false := by decide

/-- [LOEPSF 13.4] La exigencia de autorización legal alcanza solo al Estado y a las Comunidades
Autónomas. -/
theorem laAutorizacionLegalSoloAlcanzaAlEstadoYALasComunidades (s : Subsector) :
    exigeAutorizacionLegalParaEndeudarse s = true ↔
      s = .administracionCentral ∨ s = .comunidadesAutonomas := by
  cases s <;> decide

/-- [LOEPSF 13.4] A las Corporaciones Locales no se les puede exigir la autorización legal: cualquier
valor del indicador deja la emisión conforme. -/
theorem laCorporacionLocalNoNecesitaAutorizacionLegal (autorizadoPorLey : Bool) :
    emisionAutorizada .corporacionesLocales autorizadoPorLey := by
  unfold emisionAutorizada exigeAutorizacionLegalParaEndeudarse
  simp

/-- [LOEPSF 13.5] La autorización de la Corporación Local que tiene en cuenta los tres extremos es
conforme. -/
example : autorizacionLocalConforme
    { cumpleElObjetivoDeEstabilidad := true, cumpleElObjetivoDeDeuda := true,
      cumpleLasObligacionesDeLaLey := true } := by decide

/-- [LOEPSF 13.5] Una autorización que prescinde del objetivo de deuda no es conforme. -/
example : ¬ autorizacionLocalConforme
    { cumpleElObjetivoDeEstabilidad := true, cumpleElObjetivoDeDeuda := false,
      cumpleLasObligacionesDeLaLey := true } := by decide

/-- [LOEPSF 13.5] Ni una que prescinde de la estabilidad presupuestaria. -/
example : ¬ autorizacionLocalConforme
    { cumpleElObjetivoDeEstabilidad := false, cumpleElObjetivoDeDeuda := true,
      cumpleLasObligacionesDeLaLey := true } := by decide

/-- [LOEPSF 13.5] Ni una que prescinde del resto de obligaciones de la ley. -/
example : ¬ autorizacionLocalConforme
    { cumpleElObjetivoDeEstabilidad := true, cumpleElObjetivoDeDeuda := true,
      cumpleLasObligacionesDeLaLey := false } := by decide

/-- [LOEPSF 13.5] Los tres extremos son necesarios, no alternativos: basta que falte uno. -/
theorem laAutorizacionLocalExigeLosTresExtremos (a : AutorizacionALasCorporacionesLocales) :
    autorizacionLocalConforme a ↔
      a.cumpleElObjetivoDeEstabilidad = true ∧ a.cumpleElObjetivoDeDeuda = true ∧
        a.cumpleLasObligacionesDeLaLey = true := Iff.rfl

/-! ## 5. El periodo medio de pago y el plan de tesorería (arts. 4.2 y 13.6) -/

/-- [LOEPSF 4.2] Un periodo medio de pago de 30 días, el plazo de la normativa sobre morosidad, es
sostenible. -/
example : sostenibilidadDeudaComercial 30 := by decide

/-- [LOEPSF 4.2] Un día más ya no lo es. -/
example : ¬ sostenibilidadDeudaComercial 31 := by decide

/-- [LOEPSF 4.2] Un periodo medio de pago de cero días es sostenible. -/
example : sostenibilidadDeudaComercial 0 := by decide

/-- [LOEPSF 4.2] El plazo es el que en cada momento fije la normativa sobre morosidad: con un plazo de
60 días, un periodo medio de 45 sí es sostenible. -/
example : sostenibilidadDeudaComercial 45 60 := by decide

/-- [LOEPSF 4.2] Y con ese plazo de 60 días, 61 ya no. -/
example : ¬ sostenibilidadDeudaComercial 61 60 := by decide

/-- Un periodo medio de pago que no supera el plazo es sostenible y uno que lo supera no: la frontera
es exactamente el plazo, sin término medio. -/
theorem elPmpNoSostenibleEsElQueSuperaElPlazo (pmp : Nat) :
    ¬ sostenibilidadDeudaComercial pmp ↔ 30 < pmp := Nat.not_le

/-- [LOEPSF 13.6] Con el periodo medio de pago en plazo, al plan de tesorería le basta prever el pago
a proveedores. -/
example : planDeTesoreriaConforme 30
    { previsionDePagoAProveedores := true, importeMensualDedicado := 0,
      compromisoDeMedidas := false } := by decide

/-- [LOEPSF 13.6] Superado el plazo, el mismo plan ya no es conforme. -/
example : ¬ planDeTesoreriaConforme 31
    { previsionDePagoAProveedores := true, importeMensualDedicado := 0,
      compromisoDeMedidas := false } := by decide

/-- [LOEPSF 13.6] Superado el plazo, el plan ha de incluir importe mensual y compromiso de medidas. -/
example : planDeTesoreriaConforme 31
    { previsionDePagoAProveedores := true, importeMensualDedicado := euros 100,
      compromisoDeMedidas := true } := by decide

/-- [LOEPSF 13.6] Un importe mensual de cero no satisface la exigencia aunque haya compromiso. -/
example : ¬ planDeTesoreriaConforme 31
    { previsionDePagoAProveedores := true, importeMensualDedicado := 0,
      compromisoDeMedidas := true } := by decide

/-- [LOEPSF 13.6] El compromiso de medidas es imprescindible aunque haya importe. -/
example : ¬ planDeTesoreriaConforme 31
    { previsionDePagoAProveedores := true, importeMensualDedicado := euros 100,
      compromisoDeMedidas := false } := by decide

/-- [LOEPSF 13.6] Sin previsión de pago a proveedores no hay plan conforme ni en plazo ni fuera. -/
example : ¬ planDeTesoreriaConforme 30
    { previsionDePagoAProveedores := false, importeMensualDedicado := euros 100,
      compromisoDeMedidas := true } := by decide

/-- [LOEPSF 13.6] La previsión del pago a proveedores es siempre necesaria. -/
theorem elPlanDeTesoreriaSiemprePreveElPagoAProveedores (pmp : Nat) (p : PlanDeTesoreria)
    (plazo : Nat) (h : planDeTesoreriaConforme pmp p plazo) :
    p.previsionDePagoAProveedores = true := h.1

/-- [LOEPSF 13.6] Fuera de plazo, el plan ha de llevar importe mensual positivo y compromiso de
medidas: lo exige la implicación de la definición. -/
theorem fueraDePlazoElPlanHaDeTraerImporteYCompromiso (pmp : Nat) (h : 30 < pmp)
    (p : PlanDeTesoreria) (hp : planDeTesoreriaConforme pmp p) :
    0 < p.importeMensualDedicado ∧ p.compromisoDeMedidas = true := hp.2 h

/-- [LOEPSF 4.2] Una situación financiera sin déficit estructural, con deuda pública dentro del límite
y el periodo medio de pago en plazo es sostenible. -/
example : sostenibilidadFinanciera
    { deficitEstructural := 0, limiteDeDeficit := 0, deudaPublica := euros 440000,
      limiteDeDeuda := euros 440000, periodoMedioDePago := 30 } := by decide

/-- [LOEPSF 4.2] Un punto básico de déficit estructural por encima del límite basta para que no lo
sea. -/
example : ¬ sostenibilidadFinanciera
    { deficitEstructural := 1, limiteDeDeficit := 0, deudaPublica := 0,
      limiteDeDeuda := 0, periodoMedioDePago := 0 } := by decide

/-- [LOEPSF 4.2] Un céntimo de deuda pública por encima del límite también. -/
example : ¬ sostenibilidadFinanciera
    { deficitEstructural := 0, limiteDeDeficit := 0, deudaPublica := euros 440000 + 1,
      limiteDeDeuda := euros 440000, periodoMedioDePago := 0 } := by decide

/-- [LOEPSF 4.2] Y un periodo medio de pago de 31 días, aunque todo lo demás cuadre. -/
example : ¬ sostenibilidadFinanciera
    { deficitEstructural := 0, limiteDeDeficit := 0, deudaPublica := 0,
      limiteDeDeuda := 0, periodoMedioDePago := 31 } := by decide

/-- [LOEPSF 4.3] Y sin prudencia financiera tampoco, con todo lo demás en regla. -/
example : ¬ sostenibilidadFinanciera
    { deficitEstructural := 0, limiteDeDeficit := 0, deudaPublica := 0,
      limiteDeDeuda := 0, periodoMedioDePago := 0, prudenciaFinanciera := false } := by decide

/-- [LOEPSF 4.2] El periodo medio de pago en plazo es condición de la sostenibilidad financiera: quien
la cumple no puede tenerlo fuera del plazo de morosidad. -/
theorem laSostenibilidadFinancieraExigeElPmpEnPlazo {f : SituacionFinanciera}
    (h : sostenibilidadFinanciera f) : f.periodoMedioDePago ≤ f.plazoDeMorosidad := h.2.2.1

/-- [LOEPSF 4.2] Y exige respetar los dos límites: el de déficit y el de deuda pública. -/
theorem laSostenibilidadFinancieraExigeLosDosLimites {f : SituacionFinanciera}
    (h : sostenibilidadFinanciera f) :
    f.deficitEstructural ≤ f.limiteDeDeficit ∧ f.deudaPublica ≤ f.limiteDeDeuda :=
  ⟨h.1, h.2.1⟩

/-! ## 6. El déficit estructural (arts. 11.2, 11.3 y 11.5) -/

/-- [LOEPSF 11.2] Sin reformas estructurales el límite es cero. -/
example : limiteDeficitEstructural false 40 = 0 := by decide

/-- [LOEPSF 11.2] Con reformas estructurales el límite es el 0,4 por ciento del PIB: 40 puntos
básicos. -/
example : limiteDeficitEstructural true 40 = 40 := by decide

/-- [LOEPSF 11.2] Un límite europeo del 0,39 por ciento (39 puntos básicos) desplaza al 0,4 español. -/
example : limiteDeficitEstructural true 39 = 39 := by decide

/-- [LOEPSF 11.2] Un límite europeo del 0,3 por ciento da 30 puntos. -/
example : limiteDeficitEstructural true 30 = 30 := by decide

/-- [LOEPSF 11.2] Un límite europeo del 1 por ciento no amplía el 0,4 español. -/
example : limiteDeficitEstructural true 100 = 40 := by decide

/-- [LOEPSF 11.2] El déficit estructural descuenta las medidas excepcionales: 50 menos 10 son 40
puntos básicos. -/
example : DeficitEstructural.deficit
    { ajustadoDelCiclo := 50, medidasExcepcionalesYTemporales := 10 } = 40 := by decide

/-- [LOEPSF 11.2] La resta es truncada: unas medidas excepcionales mayores que el déficit ajustado dan
cero y no un superávit estructural. -/
example : DeficitEstructural.deficit
    { ajustadoDelCiclo := 10, medidasExcepcionalesYTemporales := 30 } = 0 := by decide

/-- [LOEPSF 11.2] El déficit estructural descuenta las medidas excepcionales y temporales del déficit
ajustado del ciclo. -/
theorem elDeficitEstructuralDescuentaLasMedidasExcepcionales (d : DeficitEstructural) :
    d.deficit = d.ajustadoDelCiclo - d.medidasExcepcionalesYTemporales := rfl

/-- [LOEPSF 11.2] Sin reformas estructurales el margen es cero con cualquier límite europeo. -/
theorem sinReformasElMargenEsCero (limiteEuropeo : Nat) :
    limiteDeficitEstructural false limiteEuropeo = 0 := by
  unfold limiteDeficitEstructural
  rw [ite_eq_right (by simp)]

/-- [LOEPSF 11.2] Un límite europeo inferior al 0,4 por ciento desplaza el margen español: el techo es
el europeo. -/
theorem elLimiteEuropeoMasBajoDesplazaAlMargenDel04 (limiteEuropeo : Nat)
    (h : limiteEuropeo < 40) : limiteDeficitEstructural true limiteEuropeo = limiteEuropeo := by
  unfold limiteDeficitEstructural
  rw [ite_eq_left (by simp), Nat.min_eq_right (Nat.le_of_lt h)]

/-- [LOEPSF 11.2] Con reformas estructurales y un límite europeo de al menos el 0,4 por ciento caben
40 puntos básicos de déficit estructural. -/
example : cumpleLimiteEstructural 40 true 40 := by decide

/-- [LOEPSF 11.2] Un punto básico más ya no cabe. -/
example : ¬ cumpleLimiteEstructural 41 true 40 := by decide

/-- [LOEPSF 11.2] Sin reformas estructurales no cabe déficit estructural alguno. -/
example : cumpleLimiteEstructural 0 false 40 := by decide

/-- [LOEPSF 11.2] Ni uno solo de un punto básico. -/
example : ¬ cumpleLimiteEstructural 1 false 40 := by decide

/-- [LOEPSF 11.2] Con un límite europeo del 0,3 por ciento, 30 puntos caben y 31 no. -/
example : cumpleLimiteEstructural 30 true 30 ∧ ¬ cumpleLimiteEstructural 31 true 30 := by decide

/-- [LOEPSF 11.2] Con la lectura de que el margen del 0,4 solo se comprueba en el conjunto, ninguna
Administración admite déficit estructural. -/
theorem sinElMargenDistribuidoNoCabeDeficitAlguno (d : Nat) (h : 0 < d) :
    ¬ cumpleLimiteEstructural d true 40
      { elMargenDel04SeDistribuyeEntreAdministraciones := false } := by
  unfold cumpleLimiteEstructural
  rw [ite_eq_right (by simp)]
  show ¬ d ≤ 0
  exact Nat.not_le.mpr h

/-- [LOEPSF 11.2] Dos Administraciones con un 0,3 por ciento cada una respetan su parte, pero el
conjunto suma un 0,6 y supera el 0,4: por eso el límite se comprueba también en el conjunto. -/
example : cumpleLimiteEstructural 30 true 40 ∧ cumpleLimiteEstructural 30 true 40 ∧
    ¬ cumpleLimiteEstructuralDelConjunto 60 true 40 := by decide

/-- [LOEPSF 11.2] El conjunto admite justo el 0,4 por ciento con reformas estructurales. -/
example : cumpleLimiteEstructuralDelConjunto 40 true 40 := by decide

/-- [LOEPSF 11.2] Un punto básico más en el conjunto ya lo supera. -/
example : ¬ cumpleLimiteEstructuralDelConjunto 41 true 40 := by decide

/-- [LOEPSF 11.2] Sin reformas estructurales el conjunto ha de tener déficit estructural cero. -/
example : cumpleLimiteEstructuralDelConjunto 0 false 40 ∧
    ¬ cumpleLimiteEstructuralDelConjunto 1 false 40 := by decide

/-- [LOEPSF 11.2] Con reformas y un límite europeo de al menos el 0,4 por ciento, el conjunto admite
los 40 puntos básicos enteros. -/
theorem elConjuntoAdmiteElMargenEnteroConReformas (l : Nat) (h : 40 ≤ l) :
    cumpleLimiteEstructuralDelConjunto 40 true l := by
  show 40 ≤ limiteDeficitEstructural true l
  unfold limiteDeficitEstructural
  rw [ite_eq_left (by simp), Nat.min_eq_left h]
  exact Nat.le_refl 40

/-- [LOEPSF 11.4, 11.5] Las Corporaciones Locales y la Seguridad Social han de mantener equilibrio o
superávit presupuestario. -/
example : exigeEquilibrioPresupuestario .corporacionesLocales = true ∧
    exigeEquilibrioPresupuestario .seguridadSocial = true := by decide

/-- [LOEPSF 11.2] La Administración central y las Comunidades Autónomas se miden por el déficit
estructural, no por el saldo presupuestario. -/
example : exigeEquilibrioPresupuestario .administracionCentral = false ∧
    exigeEquilibrioPresupuestario .comunidadesAutonomas = false := by decide

/-- [LOEPSF 11.4] El equilibrio presupuestario admite el cero y el superávit. -/
example : mantieneEquilibrioPresupuestario 0 ∧
    mantieneEquilibrioPresupuestario (euros 1000 : Saldo) := by decide

/-- [LOEPSF 11.4] Y no admite un solo céntimo de déficit. -/
example : ¬ mantieneEquilibrioPresupuestario (-1 : Saldo) := by decide

/-- [LOEPSF 11.2] La Administración central sin reformas estructurales cumple con déficit estructural
cero y un límite europeo del 0,4 por ciento. -/
example : cumpleEstabilidad .administracionCentral 0 0 false 40 := by decide

/-- [LOEPSF 11.2] Con reformas estructurales cabe el 0,4 por ciento. -/
example : cumpleEstabilidad .administracionCentral 40 0 true 40 := by decide

/-- [LOEPSF 11.2] Un punto básico más no cabe ni con reformas. -/
example : ¬ cumpleEstabilidad .administracionCentral 41 0 true 40 := by decide

/-- [LOEPSF 11.2] Una Comunidad Autónoma con déficit presupuestario puede cumplir si su déficit
estructural cabe en el límite: el art. 11.2 no le exige equilibrio. -/
example : cumpleEstabilidad .comunidadesAutonomas 40 (-1 : Saldo) true 40 := by decide

/-- [LOEPSF 11.2] Pero no si su déficit estructural supera el límite. -/
example : ¬ cumpleEstabilidad .comunidadesAutonomas 41 (-1 : Saldo) true 40 := by decide

/-- [LOEPSF 11.4] Las Corporaciones Locales incumplen con déficit presupuestario aunque su déficit
estructural esté dentro del margen. -/
example : ¬ cumpleEstabilidad .corporacionesLocales 0 (-1 : Saldo) false 40 := by decide

/-- [LOEPSF 11.5] El Fondo de Reserva no ampara a las Corporaciones Locales. -/
example : ¬ cumpleEstabilidad .corporacionesLocales 0 (-1 : Saldo) false 40 true := by decide

/-- [LOEPSF 11.5] La Seguridad Social con déficit incumple mientras no actúe la excepción del Fondo de
Reserva. -/
example : ¬ cumpleEstabilidad .seguridadSocial 0 (-1 : Saldo) false 40 := by decide

/-- [LOEPSF 11.5] Con la excepción del Fondo de Reserva y el déficit estructural dentro del límite,
cumple. -/
example : cumpleEstabilidad .seguridadSocial 0 (-1 : Saldo) false 40 true := by decide

/-- [LOEPSF 11.5] El Fondo de Reserva no exonera del límite estructural: un punto básico de más lo
incumple. -/
example : ¬ cumpleEstabilidad .seguridadSocial 1 (-1 : Saldo) false 40 true := by decide

/-- [LOEPSF 11.5] La Seguridad Social sin déficit presupuestario cumple sin necesidad del Fondo de
Reserva. -/
example : cumpleEstabilidad .seguridadSocial 0 0 false 40 := by decide

/-- [LOEPSF 11.4] Una Corporación Local con déficit presupuestario incumple por mucha holgura
estructural que tenga y con cualquier límite europeo. -/
theorem laCorporacionLocalConDeficitPresupuestarioIncumple (d l : Nat) (saldo : Saldo) (r : Bool)
    (c : Criterios) (h : saldo < 0) :
    ¬ cumpleEstabilidad .corporacionesLocales d saldo r l false c := by
  have hid : ¬ mantieneEquilibrioPresupuestario saldo := Int.not_le.mpr h
  simp [cumpleEstabilidad, exigeEquilibrioPresupuestario, excepcionDelFondoDeReserva, hid]

/-- [LOEPSF 11.3] La excepción del art. 11.3 exige la mayoría absoluta de los miembros del Congreso. -/
theorem elDeficitExcepcionalExigeLaMitadMasUnoDelCongreso {e : Excepcion} {c : Criterios}
    (h : procedeDeficitExcepcional e c) :
    2 * e.votacionDelCongreso.aFavor > e.votacionDelCongreso.miembros := h.1.2

/-- [LOEPSF 11.3] La recesión grave con el PIB cayendo, mayoría absoluta y plan de reequilibrio: procede
el déficit excepcional. -/
example : procedeDeficitExcepcional excepcionDelArt11_3 := by decide

/-- [LOEPSF 11.3] Una recesión con el PIB creciendo el 0 por ciento no permite acogerse a la
excepción: la ley exige tasa negativa. -/
example : ¬ procedeDeficitExcepcional
    { excepcionDelArt11_3 with crecimientoRealDelPIB := 0 } := by decide

/-- [LOEPSF 11.3] Un crecimiento positivo tampoco. -/
example : ¬ procedeDeficitExcepcional
    { excepcionDelArt11_3 with crecimientoRealDelPIB := 1 } := by decide

/-- [LOEPSF 11.3] Un PIB que cae una milésima basta: -1 punto básico. -/
example : procedeDeficitExcepcional
    { excepcionDelArt11_3 with crecimientoRealDelPIB := -1 } := by decide

/-- [LOEPSF 11.3] Sin sostenibilidad fiscal a medio plazo no procede la excepción. -/
example : ¬ procedeDeficitExcepcional
    { excepcionDelArt11_3 with sostenibilidadAMedioPlazo := false } := by decide

/-- [LOEPSF 11.3] La misma excepción invocando una catástrofe natural en un ejercicio con el PIB
creciendo el 0,15 por ciento: es la variante que separa las dos lecturas del art. 11.3. -/
def excepcionPorCatastrofeNatural : Excepcion :=
  { circunstancia := .catastrofeNatural,
    votacionDelCongreso := { miembros := 350, aFavor := 176, enContra := 174 },
    crecimientoRealDelPIB := 150, planDeReequilibrio := true,
    sostenibilidadAMedioPlazo := true }

/-- [LOEPSF 11.3] Con la lectura adoptada, la catástrofe natural no exige PIB negativo y la excepción
procede. -/
example : procedeDeficitExcepcional excepcionPorCatastrofeNatural := by decide

/-- [LOEPSF 11.3] Con la lectura que exige PIB negativo en cualquier circunstancia, no procede. -/
example : ¬ procedeDeficitExcepcional excepcionPorCatastrofeNatural
    { pibNegativoExigibleATodasLasCircunstancias := true } := by decide

/-- [LOEPSF 11.3] La excepción alcanza al Estado y a las Comunidades Autónomas. -/
example : puedeAcogerseALaExcepcion .administracionCentral ∧
    puedeAcogerseALaExcepcion .comunidadesAutonomas := by decide

/-- [LOEPSF 11.3] No alcanza a las Corporaciones Locales ni a la Seguridad Social. -/
example : ¬ puedeAcogerseALaExcepcion .corporacionesLocales ∧
    ¬ puedeAcogerseALaExcepcion .seguridadSocial := by decide

/-- [LOEPSF 11.5, párrafo segundo] La minoración del límite de la Administración central por el
déficit de la Seguridad Social: 40 menos 15 deja 25 puntos básicos. -/
example : limiteCentralConDeficitDeLaSeguridadSocial 40 15 = 25 := by decide

/-- [LOEPSF 11.5, párrafo segundo] Si el déficit de la Seguridad Social agota el límite, la
Administración central se queda sin margen. -/
example : limiteCentralConDeficitDeLaSeguridadSocial 40 40 = 0 := by decide

/-- [LOEPSF 11.5, párrafo segundo] La minoración no puede dejar el límite en negativo. -/
example : limiteCentralConDeficitDeLaSeguridadSocial 40 50 = 0 := by decide

/-- [LOEPSF 11.5, párrafo segundo] Sin déficit de la Seguridad Social no hay minoración. -/
example : limiteCentralConDeficitDeLaSeguridadSocial 40 0 = 40 := by decide

/-- [LOEPSF 11.5, párrafo segundo] La minoración nunca amplía el límite de la Administración
central. -/
theorem laMinoracionNoAmpliaElLimiteCentral (limite deficit : Nat) :
    limiteCentralConDeficitDeLaSeguridadSocial limite deficit ≤ limite := Nat.sub_le _ _

/-- [LOEPSF 11.5, párrafo segundo] Si el déficit de la Seguridad Social alcanza el límite, el margen
de la Administración central queda en cero. -/
theorem laMinoracionAgotaElLimiteCuandoElDeficitLlegaAlLimite (limite : Nat) :
    limiteCentralConDeficitDeLaSeguridadSocial limite limite = 0 := Nat.sub_self _

/-! ## 7. La regla de gasto (art. 12) -/

/-- [LOEPSF 12.2] El gasto computable excluye las cuatro partidas del art. 12.2: con 1 000 euros de
empleos no financieros y 200 entre intereses, desempleo, fondos finalistas y transferencias, computan
800. -/
example : gastoComputable
    { total := euros 1000, interesesDeLaDeuda := euros 100, desempleoNoDiscrecional := euros 50,
      fondosFinalistas := euros 20, transferenciasDeLosSistemasDeFinanciacion := euros 30 } =
    euros 800 := by decide

/-- [LOEPSF 12.2] Sin exclusiones el gasto computable es el total. -/
example : gastoComputable
    { total := euros 1000, interesesDeLaDeuda := 0, desempleoNoDiscrecional := 0,
      fondosFinalistas := 0, transferenciasDeLosSistemasDeFinanciacion := 0 } = euros 1000 := by decide

/-- [LOEPSF 12.2] Unas exclusiones mayores que el total dan gasto computable cero, no negativo. -/
example : gastoComputable
    { total := euros 1000, interesesDeLaDeuda := euros 600, desempleoNoDiscrecional := 0,
      fondosFinalistas := euros 600, transferenciasDeLosSistemasDeFinanciacion := 0 } = 0 := by decide

/-- [LOEPSF 12.2] Los intereses de la deuda no computan: 1 000 de empleos con 1 000 de intereses dan
gasto computable cero. -/
example : gastoComputable
    { total := euros 1000, interesesDeLaDeuda := euros 1000, desempleoNoDiscrecional := 0,
      fondosFinalistas := 0, transferenciasDeLosSistemasDeFinanciacion := 0 } = 0 := by decide

/-- [LOEPSF 12.2] El gasto computable nunca supera los empleos no financieros. -/
theorem elGastoComputableNoSuperaElTotal (e : EmpleosNoFinancieros) :
    gastoComputable e ≤ e.total := by
  unfold gastoComputable
  exact Nat.le_trans (Nat.sub_le _ _)
    (Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)))

/-- [LOEPSF 12.1] Con una tasa de referencia del 2,5 por ciento, un gasto computable de 1 000 euros
puede llegar justo a 1 025. -/
example : cumpleReglaDeGasto (euros 1000) (euros 1025) 250 := by decide

/-- [LOEPSF 12.1] Un euro más incumple la regla de gasto. -/
example : ¬ cumpleReglaDeGasto (euros 1000) (euros 1026) 250 := by decide

/-- [LOEPSF 12.1] Un gasto computable que se reduce siempre cumple, con tasa cero. -/
example : cumpleReglaDeGasto (euros 1000) (euros 900) 0 := by decide

/-- [LOEPSF 12.1] Con tasa cero, mantener el gasto cumple. -/
example : cumpleReglaDeGasto (euros 1000) (euros 1000) 0 := by decide

/-- [LOEPSF 12.1] Con tasa cero, un euro más incumple. -/
example : ¬ cumpleReglaDeGasto (euros 1000) (euros 1001) 0 := by decide

/-- [LOEPSF 12.1] Con una tasa del 2,4 por ciento, 1 024 euros caben. -/
example : cumpleReglaDeGasto (euros 1000) (euros 1024) 240 := by decide

/-- [LOEPSF 12.1] Con la misma tasa, 1 025 ya no. -/
example : ¬ cumpleReglaDeGasto (euros 1000) (euros 1025) 240 := by decide

/-- [LOEPSF 12.1] Una tasa del 3 por ciento deja llegar a 1 030. -/
example : cumpleReglaDeGasto (euros 1000) (euros 1030) 300 := by decide

/-- [LOEPSF 12.1] Y no más. -/
example : ¬ cumpleReglaDeGasto (euros 1000) (euros 1031) 300 := by decide

/-- [LOEPSF 12.1] Una tasa del 100 por ciento permite doblar el gasto computable. -/
example : cumpleReglaDeGasto (euros 1000) (euros 2000) 10000 := by decide

/-- [LOEPSF 12.1] Ni un euro más que el doble. -/
example : ¬ cumpleReglaDeGasto (euros 1000) (euros 2001) 10000 := by decide

/-- [LOEPSF 12.1] La truncación al céntimo se come la fracción: con una tasa del 2,5 por ciento sobre
un euro, los 2,5 céntimos de crecimiento se quedan en 2 y el tercero incumple. -/
example : cumpleReglaDeGasto 100 102 250 ∧ ¬ cumpleReglaDeGasto 100 103 250 := by decide

/-- [LOEPSF 12.1] Con tasa cero, la regla de gasto equivale exactamente a no crecer. -/
theorem conTasaCeroElGastoNoCrece (anterior actual : Centimos) :
    cumpleReglaDeGasto anterior actual 0 ↔ actual ≤ anterior := by
  unfold cumpleReglaDeGasto
  constructor
  · intro h
    exact Nat.le_of_mul_le_mul_right (by simpa using h) (by decide : 0 < 10000)
  · intro h
    simpa using Nat.mul_le_mul_right 10000 h

/-- [LOEPSF 12.1] No crecer nunca incumple la regla de gasto, con cualquier tasa de referencia. -/
theorem noCrecerNuncaIncumple (anterior tasa : Nat) :
    cumpleReglaDeGasto anterior anterior tasa := by
  unfold cumpleReglaDeGasto
  exact Nat.mul_le_mul_left anterior (Nat.le_add_right 10000 tasa)

/-- [LOEPSF 12.1] Un gasto computable menor que otro que ya cumplía también cumple. -/
theorem laReglaDeGastoEsMonotonaEnElGasto {anterior actual menor tasa : Centimos}
    (h : menor ≤ actual) (hc : cumpleReglaDeGasto anterior actual tasa) :
    cumpleReglaDeGasto anterior menor tasa := by
  unfold cumpleReglaDeGasto at *
  exact Nat.le_trans (Nat.mul_le_mul_right 10000 h) hc

/-- [LOEPSF 12.1] Un gasto computable del ejercicio anterior mayor da más margen: lo que cumplía con
el gasto anterior sigue cumpliendo con uno mayor. -/
theorem masGastoAnteriorDaMasMargen {anterior mayor actual : Centimos} {tasa : Nat}
    (h : anterior ≤ mayor) (hc : cumpleReglaDeGasto anterior actual tasa) :
    cumpleReglaDeGasto mayor actual tasa := by
  unfold cumpleReglaDeGasto at *
  exact Nat.le_trans hc (Nat.mul_le_mul_right _ h)

/-- [LOEPSF 12.1] Una tasa de referencia mayor admite todo lo que admitía la menor. -/
theorem unaTasaMayorAdmiteMas {anterior actual : Centimos} {t1 t2 : Nat} (h12 : t1 ≤ t2)
    (h : cumpleReglaDeGasto anterior actual t1) : cumpleReglaDeGasto anterior actual t2 := by
  unfold cumpleReglaDeGasto at *
  exact Nat.le_trans h (Nat.mul_le_mul_left anterior (Nat.add_le_add_left h12 10000))

/-- [LOEPSF 12.1, párrafo segundo] Sin desequilibrio estructural ni deuda por encima del objetivo rige
la tasa de referencia. -/
example : tasaAplicable false false 250 300 = 250 := by decide

/-- [LOEPSF 12.1, párrafo segundo] Con desequilibrio estructural rige la senda del plan. -/
example : tasaAplicable true false 250 300 = 300 := by decide

/-- [LOEPSF 12.1, párrafo segundo] Una deuda por encima del objetivo basta por sí sola. -/
example : tasaAplicable false true 250 300 = 300 := by decide

/-- [LOEPSF 12.1, párrafo segundo] Con los dos disparadores también rige el plan. -/
example : tasaAplicable true true 250 300 = 300 := by decide

/-- [LOEPSF 12.1, párrafo segundo] Con cualquiera de los dos disparadores rige la tasa del plan
económico-financiero o del plan de reequilibrio. -/
theorem conCualquierDisparadorRigeLaSendaDelPlan (a b : Bool) (tasaDeReferencia tasaDelPlan : Nat)
    (h : a = true ∨ b = true) : tasaAplicable a b tasaDeReferencia tasaDelPlan = tasaDelPlan := by
  unfold tasaAplicable
  rw [ite_eq_left]
  simp [h]

/-- [LOEPSF 12.3] Una tasa calculada por el Ministerio y publicada en el informe de situación es
conforme. -/
example : tasaDeReferenciaConforme
    { valor := 250, calculadaPorElMinisterioDeEconomia := true,
      publicadaEnElInformeDeSituacion := true } := by decide

/-- [LOEPSF 12.3] Una tasa que no se publica en el informe de situación no es conforme. -/
example : ¬ tasaDeReferenciaConforme
    { valor := 250, calculadaPorElMinisterioDeEconomia := true,
      publicadaEnElInformeDeSituacion := false } := by decide

/-- [LOEPSF 12.3] Ni una que no calcule el Ministerio. -/
example : ¬ tasaDeReferenciaConforme
    { valor := 250, calculadaPorElMinisterioDeEconomia := false,
      publicadaEnElInformeDeSituacion := true } := by decide

/-- [LOEPSF 12.4] El ajuste por una subida permanente de impuestos que recauda 1 000 euros es de
1 000 en el año en que se obtiene. -/
example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := euros 1000, disminucionDeRecaudacion := 0 } true =
    (euros 1000 : Saldo) := by decide

/-- [LOEPSF 12.4] Con la lectura adoptada, el aumento permanente se reconoce también en los ejercicios
posteriores. -/
example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := euros 1000, disminucionDeRecaudacion := 0 } false =
    (euros 1000 : Saldo) := by decide

/-- [LOEPSF 12.4] Con la lectura contraria, fuera del año del cambio no hay ajuste. -/
example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := euros 1000, disminucionDeRecaudacion := 0 } false
    { aumentoDeGastoPorCambioNormativoSeMantiene := false } = 0 := by decide

/-- [LOEPSF 12.4] Una bajada de impuestos que resta 500 euros reduce el nivel de gasto computable en
500. -/
example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := 0, disminucionDeRecaudacion := euros 500 } true =
    (-(euros 500) : Saldo) := by decide

/-- [LOEPSF 12.4] El ajuste es la recaudación neta: 1 000 de subida menos 400 de bajada son 600. -/
example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := euros 1000, disminucionDeRecaudacion := euros 400 } true =
    (euros 600 : Saldo) := by decide

/-- [LOEPSF 12.4] Si la bajada supera la subida, el ajuste es negativo. -/
example : ajustePorCambiosNormativos
    { aumentoPermanenteDeRecaudacion := euros 100, disminucionDeRecaudacion := euros 400 } true =
    (-(euros 300) : Saldo) := by decide

/-- [LOEPSF 12.4] En el año en que se obtiene la recaudación el ajuste es la cuantía neta, decida lo
que decida el criterio sobre los ejercicios posteriores. -/
theorem elAjusteEnElAnioEsLaCuantiaNeta (cambio : CambioNormativo) (c : Criterios) :
    ajustePorCambiosNormativos cambio true c =
      (cambio.aumentoPermanenteDeRecaudacion : Saldo) -
        (cambio.disminucionDeRecaudacion : Saldo) := by
  unfold ajustePorCambiosNormativos
  rw [ite_eq_left (by simp)]

/-- En los enteros del saldo, la resta de dos naturales es negativa cuando el sustraendo es mayor: es
la aritmética con la que se comprueba que un ajuste del art. 12.4 rebaja el nivel de gasto. -/
theorem restaDeNatNegativa {a b : Nat} (h : a < b) : (a : Saldo) - (b : Saldo) < 0 :=
  Int.sub_neg_of_lt (Int.ofNat_lt.mpr h)

/-- [LOEPSF 12.4] Una bajada de recaudación mayor que la subida obliga a disminuir el nivel de gasto
computable: el ajuste es negativo. -/
theorem unaBajadaDeRecaudacionReduceElGastoComputable (cambio : CambioNormativo)
    (h : cambio.aumentoPermanenteDeRecaudacion < cambio.disminucionDeRecaudacion) :
    ajustePorCambiosNormativos cambio true < 0 := by
  rw [elAjusteEnElAnioEsLaCuantiaNeta]
  exact restaDeNatNegativa h

/-- [LOEPSF 12.5] Los ingresos por encima de lo previsto se destinan íntegramente a reducir deuda. -/
example : destinoDelExcesoDeIngresos (euros 1200) = euros 1200 := by decide

/-- [LOEPSF 12.5] Ningún euro del exceso de ingresos se destina a gasto. -/
example : gastoFinanciadoConExcesoDeIngresos = 0 := by decide

/-- [LOEPSF 12.5] Sin exceso de ingresos no hay nada que destinar a deuda. -/
example : destinoDelExcesoDeIngresos 0 = 0 := by decide

/-- [LOEPSF 12.5] El exceso de ingresos no financia gasto: se destina íntegro a la deuda. -/
theorem elExcesoDeIngresosVaALaDeuda (exceso : Centimos) :
    gastoFinanciadoConExcesoDeIngresos = 0 ∧ destinoDelExcesoDeIngresos exceso = exceso :=
  ⟨rfl, rfl⟩

/-! ## 8. Las medidas coercitivas (arts. 25 y 26) -/

/-- [LOEPSF 25.1] La falta de presentación del plan basta para que proceda la medida coercitiva. -/
example : procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := true, faltaDeAprobacionDelPlan := false,
      incumplimientoDelPlan := false, periodoMedioDePagoExcesivo := false } := by decide

/-- [LOEPSF 25.1] También la falta de aprobación. -/
example : procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := false, faltaDeAprobacionDelPlan := true,
      incumplimientoDelPlan := false, periodoMedioDePagoExcesivo := false } := by decide

/-- [LOEPSF 25.1] También el incumplimiento del plan. -/
example : procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := false, faltaDeAprobacionDelPlan := false,
      incumplimientoDelPlan := true, periodoMedioDePagoExcesivo := false } := by decide

/-- [LOEPSF 25.1] Y el periodo medio de pago que supera en más de treinta días el plazo de morosidad
durante dos meses consecutivos. -/
example : procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := false, faltaDeAprobacionDelPlan := false,
      incumplimientoDelPlan := false, periodoMedioDePagoExcesivo := true } := by decide

/-- [LOEPSF 25.1] Sin ninguno de los cuatro hechos no procede. -/
example : ¬ procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := false, faltaDeAprobacionDelPlan := false,
      incumplimientoDelPlan := false, periodoMedioDePagoExcesivo := false } := by decide

/-- [LOEPSF 25.1] Los hechos son alternativos, no acumulativos: dos de ellos también bastan. -/
example : procedeLaMedidaCoercitiva
    { faltaDePresentacionDelPlan := false, faltaDeAprobacionDelPlan := true,
      incumplimientoDelPlan := true, periodoMedioDePagoExcesivo := false } := by decide

/-- [LOEPSF 25.1] Basta uno de los cuatro hechos y sin ninguno no hay medida coercitiva. -/
theorem sinNingunoDeLosCuatroHechosNoHayMedidaCoercitiva (h : HechosCoercitivos)
    (h1 : h.faltaDePresentacionDelPlan = false) (h2 : h.faltaDeAprobacionDelPlan = false)
    (h3 : h.incumplimientoDelPlan = false) (h4 : h.periodoMedioDePagoExcesivo = false) :
    ¬ procedeLaMedidaCoercitiva h := by
  unfold procedeLaMedidaCoercitiva
  simp [h1, h2, h3, h4]

/-- [LOEPSF 25.1.a)] El plazo para aprobar la no disponibilidad de créditos y efectuar la retención es
de quince días. -/
example : plazoDeNoDisponibilidad = 15 := by decide

/-- [LOEPSF 25.1.b)] El depósito es el 0,2 por ciento del PIB: con un PIB de un millón de euros,
2 000 euros. -/
example : importeDelDeposito (euros 1000000) = euros 2000 := by decide

/-- [LOEPSF 25.1.b)] Con un PIB de un billón de euros, el depósito son 2 000 millones. -/
example : importeDelDeposito (euros 1000000000000) = euros 2000000000 := by decide

/-- [LOEPSF DF6] Para las entidades locales el depósito es el 2,8 por ciento de sus ingresos no
financieros: con un millón de euros, 28 000. -/
example : importeDelDepositoDeUnaEntidadLocal (euros 1000000) = euros 28000 := by decide

/-- [LOEPSF DF6] La misma cifra de partida da un depósito catorce veces mayor para la entidad local que
para el Estado: 28 000 frente a 2 000 euros. -/
example : importeDelDepositoDeUnaEntidadLocal (euros 1000000) =
    14 * importeDelDeposito (euros 1000000) := by decide

/-- [LOEPSF 25.1.b)] El depósito es el 0,2 por ciento del PIB: 20 puntos básicos. -/
theorem elDepositoEsElCeroDosPorCiento (pibNominal : Centimos) :
    importeDelDeposito pibNominal = pibNominal * 20 / 10000 := rfl

/-- [LOEPSF DF6] El depósito de la entidad local se calcula sobre los ingresos no financieros, no sobre
el PIB: 280 puntos básicos. -/
theorem elDepositoLocalSeCalculaSobreOtraBase (ingresosNoFinancieros : Centimos) :
    importeDelDepositoDeUnaEntidadLocal ingresosNoFinancieros =
      ingresosNoFinancieros * 280 / 10000 := rfl

/-- [LOEPSF 25.1.b)] El depósito devenga intereses el día 89 desde su constitución. -/
example : devengaIntereses 89 := by decide

/-- [LOEPSF 25.1.b)] Transcurridos tres meses (90 días) deja de devengarlos. -/
example : ¬ devengaIntereses 90 := by decide

/-- [LOEPSF 25.1.b)] El mismo día de la constitución ya devenga intereses. -/
example : devengaIntereses 0 := by decide

/-- [LOEPSF 25.1.b)] Persistiendo el incumplimiento, a los seis meses (180 días) el depósito puede
convertirse en multa coercitiva. -/
example : seConvierteEnMultaCoercitiva 180 := by decide

/-- [LOEPSF 25.1.b)] Un día antes todavía no. -/
example : ¬ seConvierteEnMultaCoercitiva 179 := by decide

/-- [LOEPSF 25.1.b)] Los dos plazos de tres meses son consecutivos: a los 90 días deja de devengar
intereses y a los 180 puede convertirse en multa. -/
example : ¬ devengaIntereses 90 ∧ seConvierteEnMultaCoercitiva 180 := by decide

/-- [LOEPSF 25.1.b)] La conversión en multa coercitiva llega cuando el depósito ya no devenga
intereses. -/
theorem laMultaCoercitivaLlegaSinIntereses {dias : Nat}
    (h : seConvierteEnMultaCoercitiva dias) : ¬ devengaIntereses dias := by
  unfold seConvierteEnMultaCoercitiva at h
  unfold devengaIntereses diasPorMes at *
  omega

/-- [LOEPSF 25.1.b)] El depósito devenga intereses exactamente durante los tres primeros meses. -/
theorem elDepositoDevengaInteresesSoloTresMeses (dias : Nat) :
    devengaIntereses dias ↔ dias < 90 := Iff.rfl

/-- [LOEPSF 25.1.a)] Si es necesario para los compromisos de consolidación fiscal con la Unión
Europea, el Estado ejerce las competencias normativas sobre tributos cedidos. -/
example : elEstadoEjerceLasCompetenciasNormativas true := by decide

/-- [LOEPSF 25.1.a)] Si no es necesario, no las ejerce. -/
example : ¬ elEstadoEjerceLasCompetenciasNormativas false := by decide

/-- [LOEPSF 25.2] La comisión de expertos que presenta sus conclusiones en el plazo de una semana y las
publica es conforme. -/
example : comisionDeExpertosConforme
    { diasParaPresentarConclusiones := 7, conclusionesPublicadas := true } := by decide

/-- [LOEPSF 25.2] Un día más de plazo no lo es. -/
example : ¬ comisionDeExpertosConforme
    { diasParaPresentarConclusiones := 8, conclusionesPublicadas := true } := by decide

/-- [LOEPSF 25.2] Presentarlas en plazo sin publicarlas tampoco. -/
example : ¬ comisionDeExpertosConforme
    { diasParaPresentarConclusiones := 7, conclusionesPublicadas := false } := by decide

/-- [LOEPSF 25.2] La semana son siete días naturales: el octavo es tarde. -/
theorem laComisionDeExpertosTieneUnaSemana (c : ComisionDeExpertos) :
    comisionDeExpertosConforme c → c.diasParaPresentarConclusiones ≤ 7 := fun h => h.1

/-- [LOEPSF 26.1] Un Senado de 265 miembros con 133 votos a favor alcanza la mayoría absoluta y, con el
requerimiento previo, procede la ejecución forzosa. -/
example : procedeLaEjecucionForzosa
    { requerimientoAlPresidente := true,
      votacionDelSenado := { miembros := 265, aFavor := 133, enContra := 132 } } := by decide

/-- [LOEPSF 26.1] Con 132 votos a favor no la alcanza. -/
example : ¬ procedeLaEjecucionForzosa
    { requerimientoAlPresidente := true,
      votacionDelSenado := { miembros := 265, aFavor := 132, enContra := 133 } } := by decide

/-- [LOEPSF 26.1] Sin el requerimiento previo al Presidente de la Comunidad no procede, por amplia que
sea la mayoría del Senado. -/
example : ¬ procedeLaEjecucionForzosa
    { requerimientoAlPresidente := false,
      votacionDelSenado := { miembros := 265, aFavor := 265, enContra := 0 } } := by decide

/-- [LOEPSF 26.1] Una votación incoherente del Senado no alcanza la mayoría absoluta: 200 a favor y 100
en contra sobre 265 miembros. -/
example : ¬ procedeLaEjecucionForzosa
    { requerimientoAlPresidente := true,
      votacionDelSenado := { miembros := 265, aFavor := 200, enContra := 100 } } := by decide

/-- [LOEPSF 26.1] Los 176 votos de la mayoría absoluta del Congreso no son los del Senado: con un
Senado de 265 miembros hacen falta 133. -/
example : ¬ procedeLaEjecucionForzosa
    { requerimientoAlPresidente := true,
      votacionDelSenado := { miembros := 265, aFavor := 132, enContra := 0 } } := by decide

/-- [LOEPSF 26.1] La ejecución forzosa exige el requerimiento previo al Presidente de la Comunidad. -/
theorem elRequerimientoEsNecesarioParaLaEjecucionForzosa {e : EjecucionForzosa}
    (h : procedeLaEjecucionForzosa e) : e.requerimientoAlPresidente = true := h.1

/-- [LOEPSF 26.1] Y la mayoría absoluta del Senado, de conformidad con el art. 155 de la
Constitución. -/
theorem laEjecucionForzosaExigeLaMayoriaAbsolutaDelSenado {e : EjecucionForzosa}
    (h : procedeLaEjecucionForzosa e) :
    2 * e.votacionDelSenado.aFavor > e.votacionDelSenado.miembros := h.2.2

/-- [LOEPSF 26.2] Frente a una Corporación Local basta el requerimiento al Presidente: no hay mayoría
absoluta del Senado. -/
example : procedeLaEjecucionForzosaLocal true := by decide

/-- [LOEPSF 26.2] Sin requerimiento tampoco hay ejecución forzosa local. -/
example : ¬ procedeLaEjecucionForzosaLocal false := by decide

/-- [LOEPSF 26.2] La ejecución forzosa local no depende de ninguna votación del Senado: únicamente del
requerimiento. -/
theorem laEjecucionForzosaLocalNoExigeElSenado (requerimiento : Bool) :
    procedeLaEjecucionForzosaLocal requerimiento ↔ requerimiento = true := Iff.rfl

/-- [LOEPSF 26.3] La persistencia en el incumplimiento calificada como gestión gravemente dañosa permite
la disolución de los órganos de la Corporación Local. -/
example : puedeAcordarseLaDisolucion
    { incumplimientoPersistente := true, gestionGravementeDanosa := true } := by decide

/-- [LOEPSF 26.3] Sin la calificación de gestión gravemente dañosa no procede. -/
example : ¬ puedeAcordarseLaDisolucion
    { incumplimientoPersistente := true, gestionGravementeDanosa := false } := by decide

/-- [LOEPSF 26.3] Sin persistencia en el incumplimiento tampoco. -/
example : ¬ puedeAcordarseLaDisolucion
    { incumplimientoPersistente := false, gestionGravementeDanosa := true } := by decide

/-- [LOEPSF 26.3] La disolución exige las dos condiciones a la vez. -/
theorem laDisolucionExigePersistenciaYDanio (d : DisolucionDeLosOrganos) :
    puedeAcordarseLaDisolucion d ↔
      d.incumplimientoPersistente = true ∧ d.gestionGravementeDanosa = true := Iff.rfl

end LeyEspanola.Pruebas.AdversarialesEstabilidad
