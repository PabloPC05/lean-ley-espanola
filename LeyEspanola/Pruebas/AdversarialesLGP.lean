import LeyEspanola.Presupuestaria.HaciendaYPresupuestos

/-!
# Pruebas adversariales de la Ley General Presupuestaria (Ley 47/2003)

Casos límite, trampas jurídicas y propiedades de seguridad sobre los títulos I y II de la
**Ley 47/2003, de 26 de noviembre, General Presupuestaria**, escritos contra el texto oficial del BOE
(`fuentes/es/BOE-A-2003-21614.md`, consolidado a 24/12/2022) y no contra los `example` del módulo
probado (`LeyEspanola/Presupuestaria/HaciendaYPresupuestos.lean`). Cada bloque busca la frontera
exacta —el compromiso que cabe justo y el que se pasa de un céntimo, la transferencia del capítulo 8
al 8 y la que va del 4 al 2— y la propiedad que debe valer para todo dato: que ninguna anualidad sin
exención supere el crédito inicial, que la exención de la Deuda no sustituya a la regla del
art. 47.1, que la prohibición del art. 52.3 resista a la excepción del apartado 2, que el Fondo no
pase del 2 % y que la prescripción no se deshaga con los años.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos
(`1 % = 100`), como en `LeyEspanola.Presupuestaria.Tipos`. Los porcentajes se truncan al céntimo
inferior, de modo que la frontera de un céntimo comprueba a la vez la regla y la truncación.

Criterio de las fronteras: el art. 47.2 dice «no podrá exceder de la cantidad que resulte de aplicar
[…] los siguientes porcentajes», de forma que el techo queda **dentro** y un céntimo más queda
**fuera**; el art. 52.1.a prohíbe las transferencias «desde créditos para operaciones financieras al
resto de los créditos», de manera que el traspaso del 8 al 8 no es «al resto» y sí cabe; y el
art. 17.2 habla de «cada año o periodo de los que integren el período de cálculo», de modo que un
período parcial toma la parte del interés legal proporcional a sus días.

Cobertura: 143 comprobaciones `example ... := by decide` y 21 teoremas de propiedad en cinco bloques,
con los casos negativos aislados: cada uno dice qué condición falla y cuáles se cumplen.

1. Compromisos de gasto de carácter plurianual: los topes del 70, 60, 50 y 50 % (art. 47.2), el
   máximo de cuatro ejercicios (art. 47.1), la retención adicional del 10 % de los contratos de obra
   y la exención de la carga financiera de la Deuda y de los arrendamientos de inmuebles, que alcanza
   a los porcentajes pero no al número de ejercicios ni al inicio de la ejecución.
2. Transferencias de crédito: 8→8 permitida, capital→corriente prohibida, las secciones
   presupuestarias, los créditos ampliables de la Seguridad Social y la prohibición de subvenciones
   nominativas, que resiste la excepción del apartado 2 (arts. 52.1, 52.2 y 52.3).
3. Fondo de Contingencia: el 2 % sobre la base depurada de la financiación de comunidades autónomas y
   entidades locales (art. 50.1), el acuerdo del Consejo de Ministros (art. 50.2) y las circunstancias
   del art. 59, con la excepción del crédito extraordinario del art. 58.c).
4. Intereses de demora por períodos inferiores al año: la prorrata por días del art. 17.2, el año
   bisiesto, la doble truncación y el día del vencimiento, que no devenga (art. 17.1).
5. Prescripción de los derechos y de las obligaciones: los cuatro años (arts. 15.1 y 25.1), el plazo
   que fija la ley reguladora de cada recurso o la ley especial, la interrupción y el hecho de que la
   prescripción no se deshaga.

Lo que estas pruebas dejan a la vista y no se corrige aquí, porque el fichero probado no se edita:

* `PeriodoDeCalculo` no impone que los días del período quepan en el año: un período de 400 días
  sobre un año de 365 devenga 356 164 céntimos por 100 000 €, más que el interés legal íntegro del
  ejercicio (325 000), y el art. 17.2 no contempla ese caso porque el período de cálculo se
  descompone por ejercicios. El teorema que acota el período parcial a los devengos del año pide esa
  condición como hipótesis.
* Con `diasDelAnio = 0` la división entera de Lean devuelve cero, de modo que el período devenga nada
  en silencio; el texto no admite un año de cero días y el modelo no lo prohíbe.
* `anualidadesCaben` numera los ejercicios desde 1 y solo se invoca así desde
  `CompromisoPlurianual.respetaLosPorcentajes`; llamada con 0, la primera anualidad quedaría sujeta
  al 0 %.

Los nombres de las definiciones se citan sin prefijo de módulo: el fichero importa un solo módulo y
no hay colisión con `LeyEspanola.Presupuestaria.Tipos`.
-/

namespace LeyEspanola.Pruebas.AdversarialesLGP

open LeyEspanola.Presupuestaria

open LeyEspanola.Presupuestaria.HaciendaYPresupuestos

/-! ## 1. Compromisos de gasto de carácter plurianual (art. 47) -/

/-- [LGP 47.2] Compromiso de 100 000 € de crédito inicial con las cuatro anualidades en el techo del
precepto: 70 000, 60 000, 50 000 y 50 000 €. -/
def enElTecho : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 70000, euros 60000, euros 50000, euros 50000] }

/-- [LGP 47.2] Una primera anualidad del 70 % del crédito inicial. -/
def primeraAlSetenta : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 70000] }

/-- [LGP 47.2] La anterior más un céntimo, que ya pasa del 70 %. -/
def primeraUnCentimoDeMas : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 70000 + 1] }

/-- [LGP 47.2] Dos anualidades justo en el 70 y el 60 %. -/
def segundaAlSesenta : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 70000, euros 60000] }

/-- [LGP 47.2] La anterior con un céntimo de más en el segundo ejercicio. -/
def segundaUnCentimoDeMas : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 70000, euros 60000 + 1] }

/-- [LGP 47.2] Tres anualidades justo en el 70, el 60 y el 50 %. -/
def terceraAlCincuenta : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 70000, euros 60000, euros 50000] }

/-- [LGP 47.2] La anterior con un céntimo de más en el tercer ejercicio. -/
def terceraUnCentimoDeMas : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 70000, euros 60000, euros 50000 + 1] }

/-- [LGP 47.2] Cuatro anualidades justo en el techo de cada ejercicio posterior. -/
def cuartaAlCincuenta : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 70000, euros 60000, euros 50000, euros 50000] }

/-- [LGP 47.2] La anterior con un céntimo de más en el cuarto ejercicio. -/
def cuartaUnCentimoDeMas : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 70000, euros 60000, euros 50000, euros 50000 + 1] }

/-- [LGP 47.2] Cinco anualidades en el techo de los cuatro primeros ejercicios más un euro en el
quinto. -/
def quintaAnualidad : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 70000, euros 60000, euros 50000, euros 50000, euros 1] }

/-- [LGP 47.2] Cinco anualidades de cero euros: ningún porcentaje se rebasa y, aun así, sobran
ejercicios. -/
def cincoAnualidadesVacias : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [0, 0, 0, 0, 0] }

/-- [LGP 47.1] Compromiso que se agota en el propio ejercicio, sin anualidades posteriores. -/
def sinAnualidades : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [] }

/-- [LGP 47.1] Compromiso cuya ejecución no se inicia en el propio ejercicio. -/
def queNoSeIniciaEnElEjercicio : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 1000],
    seIniciaEnElEjercicio := false }

/-- [LGP 47.1] Carga financiera de la Deuda que tampoco se inicia en el propio ejercicio. -/
def deudaQueNoSeIniciaEnElEjercicio : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 1000],
    seIniciaEnElEjercicio := false, exentoDeLosPorcentajes := true }

/-- [LGP 47.2] Carga financiera de la Deuda cuya primera anualidad es del 71 %, por encima del techo
del 70 % y exenta por el párrafo cuarto. -/
def cargaFinancieraDeLaDeuda : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 71000],
    exentoDeLosPorcentajes := true }

/-- [LGP 47.2] La misma carga financiera imputando al ejercicio siguiente más que el crédito inicial
entero. -/
def cargaFinancieraPorEncimaDelCredito : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 100001],
    exentoDeLosPorcentajes := true }

/-- [LGP 47.2] La misma carga financiera repartida en cinco ejercicios posteriores. -/
def deudaDeCincoEjercicios : CompromisoPlurianual :=
  { creditoInicial := euros 100000,
    anualidades := [euros 1000, euros 1000, euros 1000, euros 1000, euros 1000],
    exentoDeLosPorcentajes := true }

/-- [LGP 47.2] Arrendamiento de inmueble cuya primera anualidad es del 91 %, exento por el párrafo
cuarto. -/
def arrendamientoDeInmueble : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 91000],
    exentoDeLosPorcentajes := true }

/-- [LGP 47.2] El mismo arrendamiento sin acogerse a la exención del párrafo cuarto. -/
def arrendamientoSinExencion : CompromisoPlurianual :=
  { creditoInicial := euros 100000, anualidades := [euros 91000] }

/-- [LGP 47.2] Crédito inicial de 1000,01 € con una anualidad de 700 €: el 70 % se trunca a esa
cifra. -/
def creditoConCentimos : CompromisoPlurianual :=
  { creditoInicial := 100001, anualidades := [70000] }

/-- [LGP 47.2] El mismo crédito con un céntimo más de anualidad, que ya pasa del 70 % real. -/
def creditoConCentimosExcedido : CompromisoPlurianual :=
  { creditoInicial := 100001, anualidades := [70001] }

/-- [LGP 47.2] Compromiso sin crédito inicial: no hay base sobre la que aplicar porcentaje. -/
def creditoInicialNulo : CompromisoPlurianual :=
  { creditoInicial := 0, anualidades := [1] }

/-- [LGP 47.2] Obra de 250 000 € adjudicada sin abono total del precio. -/
def obraDeDoscientosCincuentaMil : ObraPlurianual :=
  { importeDeAdjudicacion := euros 250000 }

/-- [LGP 47.2] La misma obra bajo la modalidad de abono total del precio. -/
def obraConAbonoTotalDelPrecio : ObraPlurianual :=
  { importeDeAdjudicacion := euros 250000, abonoTotalDelPrecio := true }

/-- [LGP 47.2] Un compromiso de cuatro anualidades con los porcentajes máximos es conforme. -/
example : enElTecho.esConforme := by decide

/-- [LGP 47.2] Cada anualidad del techo cabe en su propio porcentaje, ejercicio a ejercicio. -/
example : enElTecho.respetaLosPorcentajes := by decide

/-- [LGP 47.2] Cuatro anualidades posteriores son exactamente el máximo que el precepto admite. -/
example : enElTecho.respetaElNumeroDeEjercicios := by decide

/-- [LGP 47.2] El techo no es acumulado: las cuatro anualidades suman el 230 % del crédito inicial y
el compromiso sigue siendo conforme. -/
example : enElTecho.anualidades.sum = aplicarPorcentaje enElTecho.creditoInicial 230 := by decide

/-- [LGP 47.2] Una primera anualidad del 70 % cabe justo. -/
example : primeraAlSetenta.esConforme := by decide

/-- [LGP 47.2] Un céntimo más en la primera anualidad ya no cabe: el texto dice «no podrá exceder».
-/
example : ¬ primeraUnCentimoDeMas.esConforme := by decide

/-- [LGP 47.2] La segunda anualidad cabe justo en el 60 %. -/
example : segundaAlSesenta.esConforme := by decide

/-- [LGP 47.2] Un céntimo más en la segunda anualidad no cabe, aunque la primera esté en el techo.
-/
example : ¬ segundaUnCentimoDeMas.esConforme := by decide

/-- [LGP 47.2] La tercera anualidad cabe justo en el 50 %. -/
example : terceraAlCincuenta.esConforme := by decide

/-- [LGP 47.2] Un céntimo más en la tercera anualidad no cabe. -/
example : ¬ terceraUnCentimoDeMas.esConforme := by decide

/-- [LGP 47.2] La cuarta anualidad vuelve a tener el 50 %, no un 40 %: cabe justo. -/
example : cuartaAlCincuenta.esConforme := by decide

/-- [LGP 47.2] Un céntimo más en la cuarta anualidad no cabe. -/
example : ¬ cuartaUnCentimoDeMas.esConforme := by decide

/-- [LGP 47.2] Lo que tumba a la cuarta anualidad excedida es el porcentaje del cuarto ejercicio y
no otra cosa: empieza en el propio ejercicio y no pasa del número de ejercicios. -/
example : cuartaUnCentimoDeMas.seIniciaEnElEjercicio = true ∧
    cuartaUnCentimoDeMas.respetaElNumeroDeEjercicios ∧
    ¬ cuartaUnCentimoDeMas.respetaLosPorcentajes := by decide

/-- [LGP 47.2] Un euro de quinta anualidad basta para que el compromiso no sea conforme. -/
example : ¬ quintaAnualidad.esConforme := by decide

/-- [LGP 47.2] Cinco anualidades de cero euros respetan todos los porcentajes: el quinto ejercicio
admite el 0 %. -/
example : anualidadesCaben (euros 100000) [0, 0, 0, 0, 0] 1 = true := by decide

/-- [LGP 47.2] Y, aun así, el compromiso no es conforme: lo que falla es el número de ejercicios, no
el importe. -/
example : ¬ cincoAnualidadesVacias.esConforme := by decide

/-- [LGP 47.2] Y lo que tumba a las cinco anualidades vacías es solo el número de ejercicios:
respetan todos los porcentajes. -/
example : cincoAnualidadesVacias.respetaLosPorcentajes ∧
    ¬ cincoAnualidadesVacias.respetaElNumeroDeEjercicios := by decide

/-- [LGP 47.1] Un compromiso que se agota en el propio ejercicio es conforme. -/
example : sinAnualidades.esConforme := by decide

/-- [LGP 47.1] Un compromiso sin anualidades tampoco tiene ejercicios que contar. -/
example : sinAnualidades.respetaElNumeroDeEjercicios := by decide

/-- [LGP 47.1] Si la ejecución no se inicia en el propio ejercicio no hay compromiso plurianual, por
pequeño que sea el importe. -/
example : ¬ queNoSeIniciaEnElEjercicio.esConforme := by decide

/-- [LGP 47.1] La exención del párrafo cuarto no levanta la exigencia de iniciar la ejecución en el
propio ejercicio: el art. 47.1 la impone aparte de los límites del apartado 2. -/
example : ¬ deudaQueNoSeIniciaEnElEjercicio.esConforme := by decide

/-- [LGP 47.2] La carga financiera de la Deuda no está sujeta a los porcentajes: el 71 % pasa. -/
example : cargaFinancieraDeLaDeuda.esConforme := by decide

/-- [LGP 47.2] Ni siquiera el crédito inicial limita a la Deuda: imputar más que el crédito entero
sigue siendo conforme. -/
example : cargaFinancieraPorEncimaDelCredito.esConforme := by decide

/-- [LGP 47.2] La comprobación de porcentajes, en crudo, sí rechaza ese exceso: lo que salva el
compromiso es la exención, no el cálculo. -/
example : anualidadesCaben (euros 100000) [euros 100001] 1 = false := by decide

/-- [LGP 47.2] La exención no alarga el compromiso: cinco anualidades de la Deuda no son conformes.
-/
example : ¬ deudaDeCincoEjercicios.esConforme := by decide

/-- [LGP 47.2] Los arrendamientos de inmuebles están exentos igual que la carga financiera de la
Deuda: el 91 % pasa. -/
example : arrendamientoDeInmueble.esConforme := by decide

/-- [LGP 47.2] Sin la exención, ese mismo 91 % no cabe en el 70 % del primer ejercicio. -/
example : ¬ arrendamientoSinExencion.esConforme := by decide

/-- [LGP 47.2] Los porcentajes son 70, 60, 50 y 50, en ese orden. -/
example : porcentajeMaximoPlurianual 1 = 70 ∧ porcentajeMaximoPlurianual 2 = 60 ∧
    porcentajeMaximoPlurianual 3 = 50 ∧ porcentajeMaximoPlurianual 4 = 50 := by decide

/-- [LGP 47.2] El quinto ejercicio no tiene porcentaje: el techo es cero. -/
example : porcentajeMaximoPlurianual 5 = 0 := by decide

/-- [LGP 47.2] Por eso un euro imputado al quinto ejercicio excede el 0 % que le corresponde. -/
example : anualidadesCaben (euros 100000) [0, 0, 0, 0, euros 1] 1 = false := by decide

/-- [LGP 47.2] El ejercicio inmediato siguiente no es el corriente: la numeración de los porcentajes
empieza en 1 y el índice 0 no es un ejercicio posterior. -/
example : porcentajeMaximoPlurianual 0 = 0 := by decide

/-- [LGP 47.2] Con un crédito inicial de 1000,01 € el 70 % se trunca a 700 €: la anualidad de 700 €
cabe justo. -/
example : creditoConCentimos.esConforme := by decide

/-- [LGP 47.2] Y un céntimo más ya no cabe, porque el techo real es 700 € y no 700,007 €. -/
example : ¬ creditoConCentimosExcedido.esConforme := by decide

/-- [LGP 47.2] Con crédito inicial de cero no hay ningún gasto plurianual admisible. -/
example : ¬ creditoInicialNulo.esConforme := by decide

/-- [LGP 47.2] La retención adicional de los contratos de obra es del 10 %. -/
example : porcentajeRetencionAdicionalDeObra = 10 := by decide

/-- [LGP 47.2] Una obra de 250 000 € adjudicada retiene 25 000 €. -/
example : obraDeDoscientosCincuentaMil.retencionAdicional = euros 25000 := by decide

/-- [LGP 47.2] Bajo la modalidad de abono total del precio no hay retención. -/
example : obraConAbonoTotalDelPrecio.retencionAdicional = 0 := by decide

/-- [LGP 47.2] 60 000 € imputados más 10 000 de retención caben en el 70 % de 100 000: la retención
computa dentro del porcentaje. -/
example : anualidadConRetencionCabe (euros 100000) (euros 60000) (euros 10000) 1 := by decide

/-- [LGP 47.2] 65 000 más 10 000 ya no caben: sumar la retención aparte del porcentaje es leer mal el
párrafo segundo. -/
example : ¬ anualidadConRetencionCabe (euros 100000) (euros 65000) (euros 10000) 1 := by decide

/-- [LGP 47.2] La retención se aplica al ejercicio de fin del plazo contractual cuando el pago de la
certificación final se prevé en él. -/
example : ejercicioDeLaRetencion 2027 false = 2027 := by decide

/-- [LGP 47.2] Y al siguiente cuando el pago de la certificación final se prevé allí. -/
example : ejercicioDeLaRetencion 2027 true = 2028 := by decide

/-- [LGP 47.2] Ningún ejercicio posterior admite más del 70 % del crédito inicial: los porcentajes
son 70, 60, 50 y 50, y más allá del cuarto ejercicio el máximo es cero. -/
theorem el_porcentaje_maximo_no_pasa_del_setenta (n : Nat) :
    porcentajeMaximoPlurianual n ≤ 70 := by
  match n with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | 3 => decide
  | 4 => decide
  | Nat.succ (Nat.succ (Nat.succ (Nat.succ (Nat.succ _)))) => exact Nat.zero_le 70

/-- [LGP 47.2] El techo de los cuatro ejercicios posteriores suma el 230 % del crédito inicial: los
porcentajes se aplican ejercicio a ejercicio y no como un tope acumulado del compromiso entero. -/
theorem el_techo_de_los_cuatro_ejercicios_es_del_doscientos_treinta :
    porcentajeMaximoPlurianual 1 + porcentajeMaximoPlurianual 2 + porcentajeMaximoPlurianual 3 +
      porcentajeMaximoPlurianual 4 = 230 := rfl

/-- [LGP 47.2] Sin anualidades posteriores no hay nada que comprobar: el compromiso que se agota en
el propio ejercicio nunca rebasa los porcentajes. -/
theorem sin_anualidades_no_hay_nada_que_comprobar (c : Centimos) :
    anualidadesCaben c [] 1 = true := rfl

/-- Aplicar un porcentaje crece con el crédito sobre el que se aplica. -/
theorem aplicarPorcentaje_crece_con_el_credito (c c' : Centimos) (p : Porcentaje) (h : c ≤ c') :
    aplicarPorcentaje c p ≤ aplicarPorcentaje c' p := by
  unfold aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right p h)

/-- [LGP 47.2] Un crédito inicial mayor nunca hace incumplir los porcentajes a quien ya los cumplía:
el techo de cada anualidad es proporcional al crédito. -/
theorem crecer_el_credito_no_rompe_las_anualidades (c c' : Centimos) (hc : c ≤ c')
    (anualidades : List Centimos) (n : Nat) (h : anualidadesCaben c anualidades n = true) :
    anualidadesCaben c' anualidades n = true := by
  induction anualidades generalizing n with
  | nil => rfl
  | cons a resto ih =>
      simp only [anualidadesCaben, Bool.and_eq_true] at h ⊢
      refine ⟨?_, ih (n + 1) h.2⟩
      exact decide_eq_true (Nat.le_trans (of_decide_eq_true h.1)
        (aplicarPorcentaje_crece_con_el_credito c c' _ hc))

/-- [LGP 47.2] Ninguna anualidad imputada por un compromiso que respeta los porcentajes supera el
crédito inicial: el techo de cada ejercicio es una fracción de ese crédito. -/
theorem lo_imputado_no_supera_el_credito (c : Centimos) (anualidades : List Centimos) (n : Nat)
    (h : anualidadesCaben c anualidades n = true) : ∀ a ∈ anualidades, a ≤ c := by
  induction anualidades generalizing n with
  | nil =>
      intro a ha
      simp at ha
  | cons b resto ih =>
      intro a ha
      simp only [anualidadesCaben, Bool.and_eq_true] at h
      rcases List.mem_cons.mp ha with rfl | ha'
      · exact Nat.le_trans (of_decide_eq_true h.1)
          (porcentaje_no_supera_el_importe c (porcentajeMaximoPlurianual n)
            (Nat.le_trans (el_porcentaje_maximo_no_pasa_del_setenta n) (by decide)))
      · exact ih (n + 1) h.2 a ha'

/-- [LGP 47.2] La exención del párrafo cuarto alcanza solo a los porcentajes: un compromiso exento
cuyo gasto no se inicia en el propio ejercicio no es conforme, porque el art. 47.1 lo exige aparte.
-/
theorem la_exencion_no_sustituye_al_art_47_1 (p : CompromisoPlurianual)
    (h : p.seIniciaEnElEjercicio = false) : ¬ p.esConforme := by
  intro hc
  unfold CompromisoPlurianual.esConforme at hc
  rw [h] at hc
  exact Bool.noConfusion hc.1

/-- [LGP 47.2] El compromiso conforme que no está exento imputa a cada ejercicio posterior, como
mucho, el crédito inicial: la exención es la única vía para pasar de ahí. -/
theorem el_compromiso_conforme_no_imputa_mas_que_el_credito (p : CompromisoPlurianual)
    (hc : p.esConforme) (hne : p.exentoDeLosPorcentajes = false) :
    ∀ a ∈ p.anualidades, a ≤ p.creditoInicial := by
  rcases hc with ⟨-, -, hporc | hporc⟩
  · rw [hne] at hporc
    exact Bool.noConfusion hporc
  · exact lo_imputado_no_supera_el_credito _ _ _ hporc

/-- [LGP 47.2] El compromiso conforme puede imputar a los ejercicios posteriores más que el crédito
inicial entero: los porcentajes topan cada anualidad, no la suma. Con los cuatro techos se imputan
230 000 €, más del doble del crédito de 100 000 €, y el compromiso sigue siendo conforme. -/
theorem el_compromiso_conforme_puede_pasar_del_credito_inicial :
    enElTecho.esConforme ∧ enElTecho.creditoInicial < enElTecho.anualidades.sum := by decide

/-! ## 2. Transferencias de crédito (art. 52) -/

/-- [LGP 52.1.a] Transferencia del capítulo 8 al capítulo 8 —operaciones financieras a operaciones
financieras— dentro de la misma sección presupuestaria. -/
def delOchoAlOcho : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesFinancieras,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.1.b] La misma transferencia del 8 al 8 entre dos secciones distintas. -/
def delOchoAlOchoEntreSecciones : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesFinancieras,
    seccionOrigen := 12, seccionDestino := 13 }

/-- [LGP 52.1.b] La anterior, con créditos del programa de contratación centralizada. -/
def delOchoAlOchoEntreSeccionesCentralizada : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesFinancieras,
    seccionOrigen := 12, seccionDestino := 13, contratacionCentralizada := true }

/-- [LGP 52.1.a] Transferencia del capítulo 8 al capítulo 2, de operaciones financieras a operaciones
corrientes. -/
def delOchoAlDos : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.1.a] Transferencia del capítulo 8 al capítulo 4, de operaciones financieras a operaciones
de capital. -/
def delOchoAlCuatro : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesDeCapital,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.1.a] Transferencia del capítulo 4 al capítulo 2: de operaciones de capital a operaciones
corrientes. -/
def delCuatroAlDos : Transferencia :=
  { origen := .operacionesDeCapital, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.1.a] La misma transferencia del 4 al 2 entre secciones distintas y con créditos del
programa de contratación centralizada. -/
def delCuatroAlDosCentralizada : Transferencia :=
  { origen := .operacionesDeCapital, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 13, contratacionCentralizada := true }

/-- [LGP 52.1.a] Transferencia del capítulo 4 al capítulo 4, de capital a capital. -/
def delCuatroAlCuatro : Transferencia :=
  { origen := .operacionesDeCapital, destino := .operacionesDeCapital,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.1.a] Transferencia del capítulo 2 al capítulo 2, de corriente a corriente. -/
def delDosAlDos : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.1.a] Transferencia del capítulo 2 al capítulo 4, de corriente a capital. -/
def delDosAlCuatro : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesDeCapital,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.1.a] Transferencia del capítulo 2 al capítulo 8, de corriente a financiera. -/
def delDosAlOcho : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesFinancieras,
    seccionOrigen := 12, seccionDestino := 12 }

/-- [LGP 52.2] Reorganización administrativa que traspasa créditos de capital a corrientes. -/
def capitalACorrientePorReorganizacion : Transferencia :=
  { origen := .operacionesDeCapital, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, reorganizacionOTraspaso := true }

/-- [LGP 52.2] Convenio de colaboración que traspasa créditos del capítulo 8 al resto. -/
def delOchoAlDosPorConvenio : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, convenioDeColaboracion := true }

/-- [LGP 52.2] Transferencia para dar cumplimiento a la Ley del Patrimonio Histórico Español. -/
def delOchoAlDosPorPatrimonioHistorico : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, patrimonioHistorico := true }

/-- [LGP 52.2] Transferencia desde el programa de imprevistos, del capítulo 8 al resto. -/
def delOchoAlDosDesdeImprevistos : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, desdeElProgramaDeImprevistos := true }

/-- [LGP 52.1.c] Transferencia que minora un crédito suplementado en el ejercicio. -/
def queMinoraUnSuplementado : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, origenExtraordinarioOSuplementado := true }

/-- [LGP 52.1.c] La misma, con la excepción del párrafo segundo: créditos ampliables de la Seguridad
Social o sección 06 Deuda Pública. -/
def queMinoraUnSuplementadoAmpliable : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, origenExtraordinarioOSuplementado := true,
    excepcionDelApartado1c := true }

/-- [LGP 52.1.d] En la Seguridad Social, minoración de un crédito ampliable sin financiar otro. -/
def deLaSeguridadSocialSinFinanciarAmpliable : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, seguridadSocialYAmpliable := true }

/-- [LGP 52.1.d] La misma minoración, esta vez para financiar otro crédito ampliable. -/
def deLaSeguridadSocialFinanciandoAmpliable : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, seguridadSocialYAmpliable := true,
    financiaOtroAmpliable := true }

/-- [LGP 52.3] Transferencia que crea un crédito destinado a una subvención nominativa. -/
def conSubvencionNominativa : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, subvencionNominativa := true }

/-- [LGP 52.3] La misma subvención nominativa, conforme con la Ley General de Subvenciones. -/
def conSubvencionNominativaConforme : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 12, subvencionNominativa := true,
    conformeConLaLeyDeSubvenciones := true }

/-- [LGP 52.3] Reorganización administrativa que además crea una subvención nominativa no conforme.
-/
def reorganizacionConSubvencionNominativa : Transferencia :=
  { origen := .operacionesCorrientes, destino := .operacionesCorrientes,
    seccionOrigen := 12, seccionDestino := 13, reorganizacionOTraspaso := true,
    subvencionNominativa := true }

/-- [LGP 52.1.a] [LGP 52.3] Transferencia del capítulo 8 al 8 que crea una subvención nominativa
conforme con la Ley General de Subvenciones. -/
def delOchoAlOchoConSubvencionConforme : Transferencia :=
  { origen := .operacionesFinancieras, destino := .operacionesFinancieras,
    seccionOrigen := 12, seccionDestino := 12, subvencionNominativa := true,
    conformeConLaLeyDeSubvenciones := true }

/-- [LGP 52.1.a] Una transferencia del capítulo 8 al capítulo 8 es válida: el precepto prohíbe las
que van «al resto de los créditos», y esta no va a otra naturaleza económica. -/
example : delOchoAlOcho.esValida := by decide

/-- [LGP 52.1.a] El traspaso entre créditos para operaciones financieras respeta la naturaleza
económica. -/
example : delOchoAlOcho.respetaLaNaturalezaEconomica := by decide

/-- [LGP 52.1.b] Pero sigue sujeto a la regla de las secciones: entre secciones distintas no cabe.
-/
example : ¬ delOchoAlOchoEntreSecciones.esValida := by decide

/-- [LGP 52.1.b] Salvo que sean créditos del programa de contratación centralizada. -/
example : delOchoAlOchoEntreSeccionesCentralizada.esValida := by decide

/-- [LGP 52.1.a] Del capítulo 8 al capítulo 2 no cabe: es pasar de operaciones financieras al resto
de los créditos. -/
example : ¬ delOchoAlDos.esValida := by decide

/-- [LGP 52.1.a] Del capítulo 8 al 4 tampoco: el destino no es operaciones financieras. -/
example : ¬ delOchoAlCuatro.esValida := by decide

/-- [LGP 52.1.a] De capital a corriente está prohibido aunque origen y destino estén en la misma
sección. -/
example : ¬ delCuatroAlDos.esValida := by decide

/-- [LGP 52.1.a] La contratación centralizada no salva el paso de capital a corriente: solo levanta
la restricción de las secciones. -/
example : ¬ delCuatroAlDosCentralizada.esValida := by decide

/-- [LGP 52.1.a] La transferencia del 4 al 2 entre secciones centralizadas respeta la regla de las
secciones y cae solo por la naturaleza económica: el capítulo de destino es corriente. -/
example : delCuatroAlDosCentralizada.respetaLasSecciones ∧
    ¬ delCuatroAlDosCentralizada.respetaLaNaturalezaEconomica := by decide

/-- [LGP 52.1.a] La naturaleza económica de la transferencia del 4 al 2 no se respeta. -/
example : ¬ delCuatroAlDos.respetaLaNaturalezaEconomica := by decide

/-- [LGP 52.1.a] De capital a capital sí cabe. -/
example : delCuatroAlCuatro.esValida := by decide

/-- [LGP 52.1.a] De corriente a corriente, dentro de la misma sección, cabe. -/
example : delDosAlDos.esValida := by decide

/-- [LGP 52.1.a] De corriente a capital también: la prohibición mira el origen, no el destino. -/
example : delDosAlCuatro.esValida := by decide

/-- [LGP 52.1.a] Y de corriente a financieras, igual: solo se prohíbe salir del capítulo 8, no entrar
en él. -/
example : delDosAlOcho.esValida := by decide

/-- [LGP 52.2] Una reorganización administrativa levanta las restricciones del apartado 1: la
transferencia del 4 al 2 es válida por esa vía. -/
example : capitalACorrientePorReorganizacion.esValida := by decide

/-- [LGP 52.2] Un convenio de colaboración entre departamentos levanta también la prohibición de
pasar del capítulo 8 al resto. -/
example : delOchoAlDosPorConvenio.esValida := by decide

/-- [LGP 52.2] El cumplimiento de la Ley del Patrimonio Histórico Español, igual. -/
example : delOchoAlDosPorPatrimonioHistorico.esValida := by decide

/-- [LGP 52.2] Y la transferencia desde el programa de imprevistos. -/
example : delOchoAlDosDesdeImprevistos.esValida := by decide

/-- [LGP 52.1.c] Minorar un crédito suplementado en el ejercicio está prohibido. -/
example : ¬ queMinoraUnSuplementado.esValida := by decide

/-- [LGP 52.1.c] Salvo que el crédito sea ampliable de la Seguridad Social o de la sección 06 Deuda
Pública: entonces la restricción no afecta. -/
example : queMinoraUnSuplementadoAmpliable.esValida := by decide

/-- [LGP 52.1.d] En la Seguridad Social no se minora un crédito ampliable si no es para financiar
otro ampliable. -/
example : ¬ deLaSeguridadSocialSinFinanciarAmpliable.esValida := by decide

/-- [LGP 52.1.d] Para financiar otro crédito ampliable sí se puede. -/
example : deLaSeguridadSocialFinanciandoAmpliable.esValida := by decide

/-- [LGP 52.3] Crear una subvención nominativa está prohibido «en ningún caso». -/
example : ¬ conSubvencionNominativa.esValida := by decide

/-- [LGP 52.3] Salvo que sea conforme con la Ley General de Subvenciones. -/
example : conSubvencionNominativaConforme.esValida := by decide

/-- [LGP 52.3] Aunque la transferencia esté exceptuada por el apartado 2, si crea una subvención
nominativa no conforme con la Ley General de Subvenciones no es válida. -/
example : ¬ reorganizacionConSubvencionNominativa.esValida := by decide

/-- [LGP 52.2] La reorganización de la transferencia anterior sí la exceptúa del apartado 1: lo que
la invalida es solo el apartado 3. -/
example : reorganizacionConSubvencionNominativa.estaExceptuada := by decide

/-- [LGP 52.3] La subvención nominativa conforme sí cabe en una transferencia del 8 al 8. -/
example : delOchoAlOchoConSubvencionConforme.esValida := by decide

/-- [LGP 52.1.b] Dos créditos de la misma sección respetan la regla de las secciones. -/
example : delOchoAlOcho.respetaLasSecciones := by decide

/-- [LGP 52.1.b] Dos secciones distintas sin contratación centralizada no. -/
example : ¬ delOchoAlOchoEntreSecciones.respetaLasSecciones := by decide

/-- [LGP 52.2] Los cuatro supuestos exceptuados están tasados: una transferencia corriente, sin
reorganización, convenio, patrimonio histórico ni imprevistos, no está exceptuada. -/
example : delOchoAlOcho.estaExceptuada = False := by decide

/-- [LGP 52.1.a] [LGP 52.1.b] [LGP 52.1.c] [LGP 52.1.d] [LGP 52.3] Una transferencia del capítulo 8
al 8, en la misma sección, respeta la naturaleza económica: lo único que puede tumbarla son las otras
tres restricciones del apartado 1 y la prohibición del apartado 3. -/
theorem del_ocho_al_ocho_solo_cae_por_las_otras_restricciones (t : Transferencia)
    (ho : t.origen = .operacionesFinancieras) (hd : t.destino = .operacionesFinancieras)
    (hs : t.respetaLasSecciones) (hm : t.noMinoraExtraordinarios)
    (ha : t.respetaLosAmpliables) (hsub : t.respetaLasSubvencionesNominativas) :
    t.esValida :=
  ⟨Or.inr ⟨entre_operaciones_financieras_respeta t ho hd, hs, hm, ha⟩, hsub⟩

/-- [LGP 52.1.a] De capital a corriente no hay contrato que lo salve: fuera de los supuestos del
apartado 2, la transferencia no es válida por mucho que se cumplan las demás restricciones. -/
theorem de_capital_a_corriente_no_es_valida (t : Transferencia)
    (ho : t.origen = .operacionesDeCapital) (hd : t.destino = .operacionesCorrientes)
    (hsin : ¬ t.estaExceptuada) : ¬ t.esValida := by
  intro hv
  rcases hv.1 with hex | ⟨hnat, -, -, -⟩
  · exact hsin hex
  · exact de_capital_a_corriente_prohibida t ho hd hnat

/-- [LGP 52.2] Cualquiera de los supuestos exceptuados levanta las cuatro restricciones del apartado
1 de una vez, sin exigir que se cumpla ninguna de ellas. -/
theorem el_apartado_2_levanta_las_restricciones_del_apartado_1 (t : Transferencia)
    (h : t.estaExceptuada) (hs : t.respetaLasSubvencionesNominativas) : t.esValida :=
  ⟨Or.inl h, hs⟩

/-- [LGP 52.3] La prohibición de subvenciones nominativas rige «en ningún caso»: solo la levantan los
dos supuestos del propio apartado 3, no la excepción del apartado 2. -/
theorem el_apartado_3_resiste_la_excepcion_del_apartado_2 (t : Transferencia)
    (hn : t.subvencionNominativa = true) (hnc : t.conformeConLaLeyDeSubvenciones = false) :
    ¬ t.esValida :=
  la_subvencion_nominativa_no_admite_excepcion t hn hnc

/-! ## 3. Fondo de Contingencia de ejecución presupuestaria (arts. 50 y 59) -/

/-- [LGP 50.1] [LGP 50.2] Aplicación del Fondo a una ampliación de crédito inaplazable y no
discrecional, acordada por el Consejo de Ministros. -/
def ampliacionPorElFondo : AplicacionDelFondo :=
  { uso := .ampliacionDeCredito, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true }

/-- [LGP 50.1] Aplicación del Fondo a un gasto que deriva de una decisión discrecional. -/
def paraGastoDiscrecional : AplicacionDelFondo :=
  { uso := .ampliacionDeCredito, inaplazableYNoDiscrecional := false,
    acuerdoDelConsejoDeMinistros := true }

/-- [LGP 50.2] Aplicación del Fondo sin acuerdo previo del Consejo de Ministros. -/
def sinAcuerdoDelConsejo : AplicacionDelFondo :=
  { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true }

/-- [LGP 50.1] Aplicación del Fondo a una modificación que no es ninguna de las tres tasadas. -/
def paraOtroUso : AplicacionDelFondo :=
  { uso := .otroUso, inaplazableYNoDiscrecional := true, acuerdoDelConsejoDeMinistros := true }

/-- [LGP 59] Suplemento de crédito para el pago de la Deuda Pública. -/
def suplementoParaLaDeuda : AplicacionDelFondo :=
  { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, exceptuadaPorElArt59 := true }

/-- [LGP 59] Incorporación de crédito que financia a comunidades autónomas y entidades locales por
sus sistemas de financiación. -/
def incorporacionParaLosSistemasDeFinanciacion : AplicacionDelFondo :=
  { uso := .incorporacionDeCredito, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, exceptuadaPorElArt59 := true }

/-- [LGP 59] El crédito extraordinario del art. 58.c) que el art. 59 saca de la exclusión. -/
def creditoExtraordinarioDel58c : AplicacionDelFondo :=
  { uso := .creditoExtraordinarioOSuplemento, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, exceptuadaPorElArt59 := true,
    creditoExtraordinarioDelArt58c := true }

/-- [LGP 59] La incorporación de crédito del art. 58.c), que es el supuesto al que la letra se
refiere. -/
def incorporacionDel58c : AplicacionDelFondo :=
  { uso := .incorporacionDeCredito, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, exceptuadaPorElArt59 := true,
    creditoExtraordinarioDelArt58c := true }

/-- [LGP 59] Modificación corriente —no relativa a la Deuda ni a los sistemas de financiación— a la
que se le marca la letra c) del art. 58. -/
def ampliacionMarcadaComoDel58c : AplicacionDelFondo :=
  { uso := .ampliacionDeCredito, inaplazableYNoDiscrecional := true,
    acuerdoDelConsejoDeMinistros := true, creditoExtraordinarioDelArt58c := true }

/-- [LGP 50.1] El Fondo se dota con el 2 % de los 100 000 € de gastos no financieros sin exclusiones:
2 000 €. -/
example : dotacionDelFondoDeContingencia (euros 100000) 0 = euros 2000 := by decide

/-- [LGP 50.1] Excluidos 20 000 € de financiación de comunidades autónomas y entidades locales, la
base baja a 80 000 y el Fondo a 1 600 €. -/
example : dotacionDelFondoDeContingencia (euros 100000) (euros 20000) = euros 1600 := by decide

/-- [LGP 50.1] Si se excluye toda la base no hay dotación. -/
example : dotacionDelFondoDeContingencia (euros 100000) (euros 100000) = 0 := by decide

/-- [LGP 50.1] El 2 % se trunca al céntimo: sobre 0,49 € de base no hay dotación. -/
example : dotacionDelFondoDeContingencia 49 0 = 0 := by decide

/-- [LGP 50.1] El Fondo nunca pasa del 2 % de lo que queda después de excluir la financiación
territorial. -/
example : dotacionDelFondoDeContingencia (euros 100000) (euros 20000) ≤
    aplicarPorcentaje (euros 100000) 2 := by decide

/-- [LGP 50.1] Excluir la financiación territorial nunca aumenta el Fondo. -/
example : dotacionDelFondoDeContingencia (euros 100000) (euros 20000) ≤
    dotacionDelFondoDeContingencia (euros 100000) 0 := by decide

/-- [LGP 50.1] [LGP 50.2] La ampliación inaplazable y no discrecional, con acuerdo del Consejo de
Ministros, es admisible. -/
example : ampliacionPorElFondo.esAdmisible := by decide

/-- [LGP 50.1] El Fondo no cubre gastos que deriven de decisiones discrecionales. -/
example : ¬ paraGastoDiscrecional.esAdmisible := by decide

/-- [LGP 50.2] Sin acuerdo del Consejo de Ministros no hay aplicación del Fondo, aunque la necesidad
sea inaplazable. -/
example : ¬ sinAcuerdoDelConsejo.esAdmisible := by decide

/-- [LGP 50.1] El Fondo solo financia las tres modificaciones tasadas: una transferencia no es una de
ellas. -/
example : ¬ paraOtroUso.esAdmisible := by decide

/-- [LGP 50.1] Las ampliaciones de crédito del art. 54 son uno de los tres usos. -/
example : ElFondoPuedeFinanciar .ampliacionDeCredito := by decide

/-- [LGP 50.1] Los créditos extraordinarios y suplementos de crédito del art. 55, otro. -/
example : ElFondoPuedeFinanciar .creditoExtraordinarioOSuplemento := by decide

/-- [LGP 50.1] Las incorporaciones de crédito del art. 58, el tercero. -/
example : ElFondoPuedeFinanciar .incorporacionDeCredito := by decide

/-- [LGP 50.1] Cualquier otra modificación queda fuera del Fondo. -/
example : ¬ ElFondoPuedeFinanciar .otroUso := by decide

/-- [LGP 59] Un suplemento para el pago de la Deuda Pública no se financia con cargo al Fondo. -/
example : ¬ suplementoParaLaDeuda.esAdmisible := by decide

/-- [LGP 59] Lo que excluye al suplemento para la Deuda es solo el art. 59: el uso es de los tasados,
la necesidad es inaplazable y no discrecional y hay acuerdo del Consejo de Ministros. -/
example : ElFondoPuedeFinanciar suplementoParaLaDeuda.uso ∧
    suplementoParaLaDeuda.inaplazableYNoDiscrecional = true ∧
    suplementoParaLaDeuda.acuerdoDelConsejoDeMinistros = true ∧
    suplementoParaLaDeuda.estaExcluidaPorElArt59 = true := by decide

/-- [LGP 59] Tampoco la incorporación que financia a comunidades autónomas y entidades locales por
sus sistemas de financiación. -/
example : ¬ incorporacionParaLosSistemasDeFinanciacion.esAdmisible := by decide

/-- [LGP 59] Pero el crédito extraordinario del art. 58.c) vuelve al Fondo: es la excepción que el
propio precepto escribe. -/
example : creditoExtraordinarioDel58c.esAdmisible := by decide

/-- [LGP 59] La excepción del 58.c) alcanza también a la incorporación de crédito, que es el supuesto
de la letra c). -/
example : incorporacionDel58c.esAdmisible := by decide

/-- [LGP 59] La modificación relativa al pago de la Deuda Pública queda excluida de la financiación
por el Fondo. -/
example : suplementoParaLaDeuda.estaExcluidaPorElArt59 = true := by decide

/-- [LGP 59] Salvo que sea el crédito extraordinario del art. 58.c). -/
example : creditoExtraordinarioDel58c.estaExcluidaPorElArt59 = false := by decide

/-- [LGP 59] Una modificación que no está en ninguna de las circunstancias del precepto no queda
excluida aunque se marque como crédito del 58.c). -/
example : ampliacionMarcadaComoDel58c.estaExcluidaPorElArt59 = false := by decide

/-- [LGP 59] La exclusión exige que concurra alguna de las circunstancias del precepto: una
modificación corriente no lo está. -/
example : ampliacionPorElFondo.estaExcluidaPorElArt59 = false := by decide

/-- [LGP 50.1] El porcentaje de dotación del Fondo es el 2 %. -/
example : porcentajeFondoDeContingencia = 2 := by decide

/-- [LGP 50.1] [LGP 59] La dotación del Fondo nunca supera el 2 % de los gastos no financieros de los
que se parte: lo excluido se resta antes de aplicar el porcentaje. -/
theorem el_fondo_nunca_pasa_del_dos_por_ciento (gastos excluidos : Centimos) :
    dotacionDelFondoDeContingencia gastos excluidos ≤ aplicarPorcentaje gastos 2 := by
  unfold dotacionDelFondoDeContingencia porcentajeFondoDeContingencia aplicarPorcentaje
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 2 (Nat.sub_le gastos excluidos))

/-- [LGP 59] La exclusión del art. 59 solo cede ante el crédito extraordinario del art. 58.c): con la
modificación exceptuada y sin esa letra, el Fondo no puede financiarla. -/
theorem la_exclusion_del_art_59_solo_cede_ante_el_58c (a : AplicacionDelFondo)
    (he : a.exceptuadaPorElArt59 = true) (hc : a.creditoExtraordinarioDelArt58c = false) :
    ¬ a.esAdmisible := by
  apply el_art59_excluye_del_fondo
  unfold AplicacionDelFondo.estaExcluidaPorElArt59
  rw [he, hc]
  rfl

/-! ## 4. Intereses de demora por períodos inferiores al año (art. 17.2) -/

/-- Período de cálculo de 194 días de un año de 365 al interés legal del 3,25 %. -/
def periodoDe194Dias : PeriodoDeCalculo := { tipo := 325, dias := 194, diasDelAnio := 365 }

/-- El mismo período de 194 días en un año bisiesto, prorrateado sobre 366. -/
def periodoDe194DiasBisiesto : PeriodoDeCalculo := { tipo := 325, dias := 194, diasDelAnio := 366 }

/-- [LGP 17.1] El día del vencimiento no devenga interés: el apartado 1 lo hace correr desde el día
siguiente. -/
example : ¬ devengaInteresDesdeElVencimiento 0 := by decide

/-- [LGP 17.1] Desde el día siguiente sí devenga. -/
example : devengaInteresDesdeElVencimiento 1 := by decide

/-- [LGP 17.2] Un año entero al 3,25 % sobre 100 000 € devenga 3 250 €. -/
example : interesDeDemoraEnPeriodos (euros 100000) [periodoDeUnAnio 325] = euros 3250 := by decide

/-- [LGP 17.2] El mismo año, declarado bisiesto, devenga lo mismo: 366 días sobre 366. -/
example : interesDeDemoraEnPeriodos (euros 100000) [periodoDeUnAnio 325 366] = euros 3250 :=
  by decide

/-- [LGP 17.2] 194 días de un año de 365 al 3,25 % sobre 100 000 € devengan 1 727,39 €. -/
example : interesDeDemoraEnPeriodos (euros 100000) [periodoDe194Dias] = 172739 := by decide

/-- [LGP 17.2] Los mismos 194 días de un año bisiesto se prorratean sobre 366 y devengan menos. -/
example : interesDeDemoraEnPeriodos (euros 100000) [periodoDe194DiasBisiesto] = 172267 := by decide

/-- [LGP 17.2] Un solo día al 3,25 % sobre 100 000 € devenga 8,90 €. -/
example : interesDeDemoraEnPeriodos (euros 100000) [{ tipo := 325, dias := 1, diasDelAnio := 365 }] =
    890 := by decide

/-- [LGP 17.2] 364 días devengan un día menos que el año: 3 241,09 €. -/
example : interesDeDemoraEnPeriodos (euros 100000)
    [{ tipo := 325, dias := 364, diasDelAnio := 365 }] = 324109 := by decide

/-- [LGP 17.2] Medio año, 182 días, devenga 1 620,54 €. -/
example : interesDeDemoraEnPeriodos (euros 100000) [{ tipo := 325, dias := 182, diasDelAnio := 365 }] =
    162054 := by decide

/-- [LGP 17.2] Un período de cero días no devenga nada. -/
example : interesDeDemoraEnPeriodos (euros 100000) [{ tipo := 325, dias := 0, diasDelAnio := 365 }] =
    0 := by decide

/-- [LGP 17.2] Un período parcial devenga menos que el año entero al mismo tipo. -/
example : interesDeDemoraEnPeriodos (euros 100000) [periodoDe194Dias] <
    interesDeDemoraEnPeriodos (euros 100000) [periodoDeUnAnio 325] := by decide

/-- [LGP 17.2] El período parcial no devenga más que el interés legal íntegro del ejercicio. -/
example : interesDeDemoraEnPeriodos (euros 100000) [periodoDe194Dias] ≤
    aplicarPuntosBasicos (euros 100000) 325 := by decide

/-- [LGP 17.2] Dos mitades del mismo año no devengan el año entero: la truncación al céntimo de cada
período deja un céntimo por el camino (324 999 por 325 000 céntimos). -/
example : interesDeDemoraEnPeriodos (euros 100000)
    [{ tipo := 325, dias := 182, diasDelAnio := 365 },
     { tipo := 325, dias := 183, diasDelAnio := 365 }] = 324999 := by decide

/-- [LGP 17.2] Un céntimo menos que el año entero, en efecto. -/
example : interesDeDemoraEnPeriodos (euros 100000)
    [{ tipo := 325, dias := 182, diasDelAnio := 365 },
     { tipo := 325, dias := 183, diasDelAnio := 365 }] <
    interesDeDemoraEnPeriodos (euros 100000) [periodoDeUnAnio 325] := by decide

/-- [LGP 17.2] Cada ejercicio del período de cálculo lleva su propio interés legal: 194 días al
3,25 % y 171 al 3,5 % sobre 100 000 € devengan 3 367,11 €. -/
example : interesDeDemoraEnPeriodos (euros 100000)
    [{ tipo := 325, dias := 194, diasDelAnio := 365 },
     { tipo := 350, dias := 171, diasDelAnio := 365 }] = 336711 := by decide

/-- [LGP 17.2] Dos años enteros, al 10 % y al 5 %, devengan 150 € sobre 1 000. -/
example : interesDeDemoraEnPeriodos (euros 1000) [periodoDeUnAnio 1000, periodoDeUnAnio 500] =
    euros 150 := by decide

/-- [LGP 17.2] Un período de un año al 10 % sobre 1 000 € devenga 100 €. -/
example : interesDeDemoraEnPeriodos (euros 1000) [periodoDeUnAnio 1000] = euros 100 := by decide

/-- [LGP 17.2] 91 días al 10 % sobre 1 000 € devengan 24,93 €. -/
example : interesDeDemoraEnPeriodos (euros 1000) [{ tipo := 1000, dias := 91, diasDelAnio := 365 }] =
    2493 := by decide

/-- [LGP 17.2] 100 días al 3,5 % sobre 10 000 € devengan 95,89 €. -/
example : interesDeDemoraEnPeriodos (euros 10000) [{ tipo := 350, dias := 100, diasDelAnio := 365 }] =
    9589 := by decide

/-- [LGP 17.2] 171 días al 3,5 % sobre 10 000 € devengan 163,97 €. -/
example : interesDeDemoraEnPeriodos (euros 10000) [{ tipo := 350, dias := 171, diasDelAnio := 365 }] =
    16397 := by decide

/-- [LGP 17.2] Un año entero al 3,5 % sobre 10 000 € devenga 350 €. -/
example : interesDeDemoraEnPeriodos (euros 10000) [periodoDeUnAnio 350] = euros 350 := by decide

/-- [LGP 17.2] Un tipo del 0 % no devenga nada, por muchos días que tenga el período. -/
example : interesDeDemoraEnPeriodos (euros 1000) [{ tipo := 0, dias := 365, diasDelAnio := 365 }] =
    0 := by decide

/-- [LGP 17.2] `periodoDeUnAnio` construye el año entero: 365 días sobre 365. -/
example : (periodoDeUnAnio 325).dias = 365 ∧ (periodoDeUnAnio 325).diasDelAnio = 365 := by decide

/-- [LGP 17.2] Con el año bisiesto, `periodoDeUnAnio` pone 366 días sobre 366. -/
example : (periodoDeUnAnio 325 366).dias = 366 := by decide

/-- [LGP 17.2] El interés año a año se compone igual: dos ejercicios al 10 % y al 5 % sobre 1 000 €
devengan 150 €. -/
example : interesDeDemora (euros 1000) [1000, 500] = euros 150 := by decide

/-- [LGP 17.2] Un período más largo devenga más, con el mismo tipo y el mismo año de referencia. -/
example : interesDeDemoraEnPeriodos (euros 100000) [{ tipo := 325, dias := 100, diasDelAnio := 365 }] ≤
    interesDeDemoraEnPeriodos (euros 100000)
      [{ tipo := 325, dias := 200, diasDelAnio := 365 }] := by decide

/-- [LGP 17.2] Un período de 400 días sobre un año de 365 devenga más que el interés legal del
ejercicio: el modelo no comprueba que el período quepa en el año y así se ve. -/
example : aplicarPuntosBasicos (euros 100000) 325 <
    interesDeDemoraEnPeriodos (euros 100000)
      [{ tipo := 325, dias := 400, diasDelAnio := 365 }] := by decide

/-- [LGP 17.2] Con `diasDelAnio = 0` la división entera devuelve cero y el período no devenga nada en
silencio: el texto no admite un año de cero días y el modelo no lo prohíbe. -/
example : interesDeDemoraEnPeriodos (euros 100000)
    [{ tipo := 325, dias := 100, diasDelAnio := 0 }] = 0 := by decide

/-- [LGP 17.2] El período que dura el año entero devenga el interés legal del ejercicio, sin
prorrata. -/
theorem el_periodo_de_un_anio_devenga_el_interes_legal (p : PeriodoDeCalculo) (importe : Centimos)
    (h : p.dias = p.diasDelAnio) (hp : 0 < p.diasDelAnio) :
    p.interes importe = aplicarPuntosBasicos importe p.tipo := by
  unfold PeriodoDeCalculo.interes
  rw [h]
  exact Nat.mul_div_left _ hp

/-- [LGP 17.2] Prorratear por días es monótono: un período más largo nunca devenga menos que uno más
corto con el mismo tipo y el mismo número de días en el año. -/
theorem un_periodo_mas_largo_devenga_mas (importe : Centimos) (tipo : PuntosBasicos)
    (diasDelAnio d d' : Nat) (h : d ≤ d') :
    ({ tipo := tipo, dias := d, diasDelAnio := diasDelAnio } : PeriodoDeCalculo).interes importe ≤
      ({ tipo := tipo, dias := d', diasDelAnio := diasDelAnio } : PeriodoDeCalculo).interes importe := by
  unfold PeriodoDeCalculo.interes
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-! ## 5. Prescripción de los derechos y de las obligaciones (arts. 15 y 25) -/

/-- Derecho de la Hacienda Pública estatal con `n` años transcurridos desde el dies a quo y, si se
indica, el plazo que fija la ley reguladora del recurso ([LGP 15.1]). -/
def derecho (supuesto : SupuestoDePrescripcion) (n : Nat) (plazo : Option Nat := none) :
    PrescripcionDeDerecho :=
  { supuesto := supuesto, anyosDesdeElDiesAQuo := n, plazoDeLeyEspecial := plazo }

/-- Obligación a cargo de la Hacienda Pública estatal con `n` años transcurridos desde el dies a quo
y, si se indica, el plazo que fija la ley especial ([LGP 25.1]). -/
def obligacion (supuesto : SupuestoDePrescripcionDeObligacion) (n : Nat) (plazo : Option Nat := none) :
    PrescripcionDeObligacion :=
  { supuesto := supuesto, anyosDesdeElDiesAQuo := n, plazoDeLeyEspecial := plazo }

/-- [LGP 15.1] El derecho a reconocer o liquidar créditos prescribe a los cuatro años. -/
example : (derecho .reconocerOLiquidar 4).haPrescrito := by decide

/-- [LGP 15.1.a] A los tres años todavía no ha prescrito. -/
example : ¬ (derecho .reconocerOLiquidar 3).haPrescrito := by decide

/-- [LGP 15.1.b] El derecho al cobro del crédito ya reconocido prescribe igual, a los cuatro años.
-/
example : (derecho .cobroDeCreditoReconocido 4).haPrescrito := by decide

/-- [LGP 15.1.b] Y no prescribe el día en que nace. -/
example : ¬ (derecho .cobroDeCreditoReconocido 0).haPrescrito := by decide

/-- [LGP 15.1] Cien años desde el dies a quo: prescrito, y sin dejar de estarlo por el exceso. -/
example : (derecho .reconocerOLiquidar 100).haPrescrito := by decide

/-- [LGP 15.1] «Salvo lo establecido por las leyes reguladoras de los distintos recursos»: con un
plazo legal de dos años, el derecho prescribe a los dos. -/
example : (derecho .reconocerOLiquidar 2 (some 2)).haPrescrito := by decide

/-- [LGP 15.1] El mismo derecho a los dos años, sin ley especial, todavía no ha prescrito. -/
example : ¬ (derecho .reconocerOLiquidar 2).haPrescrito := by decide

/-- [LGP 15.1] La ley especial también puede alargar: con siete años, a los cinco no ha prescrito.
-/
example : ¬ (derecho .reconocerOLiquidar 5 (some 7)).haPrescrito := by decide

/-- [LGP 15.1] El plazo general de los derechos es de cuatro años. -/
example : anyosDePrescripcionDeDerechos = 4 := by decide

/-- [LGP 15.1] Sin ley especial, el plazo que rige es el general. -/
example : (derecho .reconocerOLiquidar 0).plazo = 4 := by decide

/-- [LGP 15.1] Con ley especial, el plazo que rige es el de la ley. -/
example : (derecho .cobroDeCreditoReconocido 0 (some 2)).plazo = 2 := by decide

/-- [LGP 25.1] La obligación a cargo de la Hacienda Pública prescribe a los cuatro años. -/
example : (obligacion .reconocimientoOLiquidacion 4).haPrescrito := by decide

/-- [LGP 25.1.a] A los tres años no ha prescrito. -/
example : ¬ (obligacion .reconocimientoOLiquidacion 3).haPrescrito := by decide

/-- [LGP 25.1.b] El derecho a exigir el pago de lo ya reconocido prescribe a los cuatro años. -/
example : (obligacion .exigirElPago 4).haPrescrito := by decide

/-- [LGP 25.1.b] A los tres años, no. -/
example : ¬ (obligacion .exigirElPago 3).haPrescrito := by decide

/-- [LGP 25.1] «Salvo lo establecido por leyes especiales»: con diez años, a los diez prescribe. -/
example : (obligacion .exigirElPago 10 (some 10)).haPrescrito := by decide

/-- [LGP 25.1] Y a los nueve, todavía no. -/
example : ¬ (obligacion .exigirElPago 9 (some 10)).haPrescrito := by decide

/-- [LGP 25.1] El plazo general de las obligaciones es de cuatro años. -/
example : anyosDePrescripcionDeObligaciones = 4 := by decide

/-- [LGP 15.1] [LGP 25.1] El mismo año cuenta igual para el derecho y para la obligación: a los
cuatro han prescrito los dos, y a los tres ninguno. -/
example : (derecho .reconocerOLiquidar 4).haPrescrito ∧
    (obligacion .exigirElPago 4).haPrescrito ∧
    ¬ (derecho .reconocerOLiquidar 3).haPrescrito ∧
    ¬ (obligacion .exigirElPago 3).haPrescrito := by decide

/-- [LGP 15.2] El modelo cuenta desde el acto interruptivo: tres años desde la interrupción no
prescriben el derecho, mientras que siete años sin interrupción sí lo prescriben. -/
example : ¬ (derecho .reconocerOLiquidar 3).haPrescrito ∧
    (derecho .reconocerOLiquidar 7).haPrescrito := by decide

/-- [LGP 15.1] La prescripción es irreversible: un derecho ya prescrito no vuelve a estar vivo por
dejar correr más años. -/
theorem la_prescripcion_de_los_derechos_no_se_deshace (supuesto : SupuestoDePrescripcion)
    (plazo : Option Nat) (n m : Nat) (hnm : n ≤ m) (h : (derecho supuesto n plazo).haPrescrito) :
    (derecho supuesto m plazo).haPrescrito := by
  unfold derecho PrescripcionDeDerecho.haPrescrito at h ⊢
  exact Nat.le_trans h hnm

/-- [LGP 25.1] Lo mismo para las obligaciones: transcurrido el plazo, más años no las resucitan. -/
theorem la_prescripcion_de_las_obligaciones_no_se_deshace
    (supuesto : SupuestoDePrescripcionDeObligacion) (plazo : Option Nat) (n m : Nat) (hnm : n ≤ m)
    (h : (obligacion supuesto n plazo).haPrescrito) : (obligacion supuesto m plazo).haPrescrito := by
  unfold obligacion PrescripcionDeObligacion.haPrescrito at h ⊢
  exact Nat.le_trans h hnm

/-- [LGP 15.1] Con el plazo general, la frontera es exactamente el cuarto año: el derecho no
prescribe antes y sí desde el cuarto, sin término medio. -/
theorem el_cuarto_anio_es_la_frontera_de_los_derechos (supuesto : SupuestoDePrescripcion)
    (n : Nat) : (derecho supuesto n).haPrescrito ↔ 4 ≤ n :=
  Iff.rfl

/-- [LGP 25.1] Y con el plazo de las obligaciones, la misma frontera. -/
theorem el_cuarto_anio_es_la_frontera_de_las_obligaciones
    (supuesto : SupuestoDePrescripcionDeObligacion) (n : Nat) :
    (obligacion supuesto n).haPrescrito ↔ 4 ≤ n :=
  Iff.rfl

end LeyEspanola.Pruebas.AdversarialesLGP
