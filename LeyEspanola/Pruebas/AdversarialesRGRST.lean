import LeyEspanola.LGT.ReglamentoSancionador

/-!
# Pruebas adversariales del Reglamento general del régimen sancionador tributario (RD 2063/2004)

Casos límite y propiedades de seguridad sobre `LeyEspanola/LGT/ReglamentoSancionador.lean` en los bloques que
deciden el importe de la sanción y su plazo: el coeficiente con dos decimales del art. 8.3, la ponderación de
incrementos que tributan a tipos distintos, la graduación de los arts. 5 a 12, las reducciones de los arts. 7,
24.3.c) y 28.3 con el art. 188 de la LGT, y la caducidad del art. 211 de la LGT tal como la aplican los arts.
26.4 y 27.1 del reglamento.

Cada caso se escribe contra el texto oficial del BOE (`BOE-A-2004-18398`) y contra el de la LGT
(`BOE-A-2003-23186`), no contra los `example` del módulo probado: se busca la frontera exacta —el empate del
redondeo en medio punto básico y su vecino inmediato, el 20 % justo de operaciones afectadas frente a un
céntimo más, los seis meses justos de plazo de conclusión frente a siete, el sexto mes de plazo de inicio, el
mes de la resolución por conformidad— y la propiedad que vale para todo dato: el coeficiente nunca supera el
100 % si lo sancionable no supera lo regularizado, el redondeo no se aparta medio punto básico del cociente
exacto, la comisión repetida no acumula tramos, el acta con acuerdo deja menos que la conformidad, el 40 % del
pronto pago no alcanza al acta con acuerdo y la caducidad sólo mira el inicio y la extensión.

Los importes van en céntimos de euro (`euros n` = `n * 100`) y los tipos en puntos básicos (`1 % = 100`), como
en `LeyEspanola.LGT.Tipos`.

Criterio de las fronteras: donde el reglamento dice «superior a», «más del» o «exceda de» el límite queda
fuera y entra un céntimo por encima; donde dice «no exceda», «inferior o igual» o «transcurrido» entra el
límite. Cada caso lleva en el comentario la lectura que aplica.

Criterio del redondeo: el art. 8.3 manda expresar el coeficiente «con dos decimales», y el modelo redondea al
punto básico más próximo con el empate al alza. Los casos de empate —un céntimo y tres céntimos sobre 200 €—
fijan esa convención; los que no empatan la contrastan con el truncamiento, que daría un punto básico menos.

Cobertura: 155 `example`, todos resueltos con `decide` —130 de ellos `example ... := by decide` de una sola
línea— y 30 teoremas de regresión, en seis bloques:

1. `art. 8.3` — coeficiente con dos decimales: los tercios, los séptimos, los novenos, el empate en medio punto
   básico y su vecino, el 100 % exacto, los coeficientes superiores al 100 % y el cociente del art. 13.2.b),
   con las cotas que demuestran que el redondeo no se aparta medio punto básico.
2. `art. 8.3, párrafos a) y b)` — ponderación por tipos distintos: el mismo incremento al 30 % y al 19 % dentro
   de una regularización, el incremento de tipo cero, los incrementos hechos en la cuota, el truncamiento de
   `aplicarPB` y la base del art. 8.2 encima del coeficiente.
3. `arts. 5 a 12` — graduación: la comisión repetida como antecedente único, la exclusión de la liquidación
   provisional, el incumplimiento sustancial periodo a periodo y la conformidad tácita o expresa, con las
   incidencias del art. 9 y los coeficientes de los arts. 10 a 12.
4. `arts. 7, 24.3.c) y 28.3` — reducciones: el 30 % de la conformidad y el 65 % del acta con acuerdo, el 40 %
   del art. 188.3 de la LGT sobre lo que queda, su exclusión en el acta con acuerdo y la reducción exigible
   cuando se recurre.
5. `arts. 26.4 y 27.1 con el art. 211 de la LGT` — caducidad: el plazo de seis meses más la extensión del art.
   150.5, el día del intento de notificación que no se descuenta y el plazo de resolución por conformidad.
6. `fronteras` — los umbrales de los bloques anteriores reunidos, para que una corrección futura no desplace
   una frontera sin que salte una prueba.

Fricción: el art. 8.3 manda redondear «con dos decimales» pero no dice qué hacer en el empate. El modelo
redondea al alza (un céntimo sobre 200 € son un punto básico, no cero) y aquí se fija esa convención con dos
casos de empate y su vecino inmediato; la otra lectura —el empate al par, o el truncamiento— daría un punto
básico menos en esos tres casos. No es un defecto del modelo, que documenta la convención, sino el punto donde
una corrección futura cambiaría resultados.
-/

namespace LeyEspanola.Pruebas.AdversarialesRGRST

open LeyEspanola.LGT
open LeyEspanola.LGT.ReglamentoSancionador

open LeyEspanola.LGT.SancionesPrincipiosYCuantificacion
  (ViaReduccion188 Facturacion187 puntosComisionRepetida SancionTras1881 Reduccion1881 Reduccion1883
    SancionAIngresar188 porcentaje1881)

open LeyEspanola.LGT.SancionesTipificacionYProcedimiento (Cronologia plazoConclusionMeses)

/-! ## 1. El coeficiente con dos decimales del art. 8.3

El art. 8.3 pone en el numerador y en el denominador sumas de importes, de modo que el coeficiente es un
cociente que hay que expresar «con dos decimales». El modelo lo lleva a puntos básicos y redondea al más
próximo, con el empate al alza: primero los cocientes exactos, luego los que redondean y los que truncan, y
al final la frontera del empate. -/

/-- [RGRST 8.3] Todo lo regularizado es sancionable: el coeficiente es el 100 %, 10.000 puntos básicos. -/
example : coeficienteConDosDecimales (euros 1000) (euros 1000) = 10000 := by decide
/-- [RGRST 8.3] 250 € sancionables sobre 1.000 € dan el 25 % exacto, sin redondeo que corregir. -/
example : coeficienteConDosDecimales (euros 250) (euros 1000) = 2500 := by decide
/-- [RGRST 8.3] Un céntimo sobre 3 € es un tercio: 33,33 %, que ya es el punto básico más próximo. -/
example : coeficienteConDosDecimales (euros 1) (euros 3) = 3333 := by decide
/-- [RGRST 8.3] Un céntimo sobre 6 € es 16,666… %: redondea a 1.667 y no se trunca en 1.666. -/
example : coeficienteConDosDecimales (euros 1) (euros 6) = 1667 := by decide
/-- [RGRST 8.3] Dos tercios son 6.667 puntos básicos y no los 6.666 del truncamiento. -/
example : coeficienteConDosDecimales (euros 2) (euros 3) = 6667 := by decide
/-- [RGRST 8.3] Cinco sextos son 83,333… %: redondea a 8.333, porque el tercer decimal no llega a 5. -/
example : coeficienteConDosDecimales (euros 5) (euros 6) = 8333 := by decide
/-- [RGRST 8.3] Un séptimo es 14,2857… %: el segundo decimal sube a 1.429 y no queda en 1.428. -/
example : coeficienteConDosDecimales (euros 1) (euros 7) = 1429 := by decide
/-- [RGRST 8.3] Tres séptimos son 42,857… %: 4.286 puntos básicos. -/
example : coeficienteConDosDecimales (euros 3) (euros 7) = 4286 := by decide
/-- [RGRST 8.3] Un noveno es 11,111… %: 1.111 puntos básicos, que el truncamiento no cambia. -/
example : coeficienteConDosDecimales (euros 1) (euros 9) = 1111 := by decide
/-- [RGRST 8.3] Cinco novenos son 55,555… %: redondea a 5.556 y no se trunca en 5.555. -/
example : coeficienteConDosDecimales (euros 5) (euros 9) = 5556 := by decide
/-- [RGRST 8.3] Siete novenos son 77,777… %: 7.778 puntos básicos. -/
example : coeficienteConDosDecimales (euros 7) (euros 9) = 7778 := by decide
/-- [RGRST 8.3] Un octavo es el 12,5 % exacto: 1.250 puntos básicos. -/
example : coeficienteConDosDecimales (euros 1) (euros 8) = 1250 := by decide
/-- [RGRST 8.3] Cinco octavos son el 62,5 % exacto: 6.250 puntos básicos. -/
example : coeficienteConDosDecimales (euros 5) (euros 8) = 6250 := by decide
/-- [RGRST 8.3] 49 € sobre 100 € son el 49 % exacto: 4.900 puntos básicos. -/
example : coeficienteConDosDecimales (euros 49) (euros 100) = 4900 := by decide
/-- [RGRST 8.3] Un céntimo sobre 200 € es medio punto básico: el empate se redondea al alza y da 0,01 %. -/
example : coeficienteConDosDecimales 1 (euros 200) = 1 := by decide
/-- [RGRST 8.3] Tres céntimos sobre 200 € son 1,5 puntos básicos: el empate da 2 y no 1. -/
example : coeficienteConDosDecimales 3 (euros 200) = 2 := by decide
/-- [RGRST 8.3] Un céntimo justo en el empate: 0,5 puntos básicos redondean a 1. -/
example : coeficienteConDosDecimales (euros 1) (euros 200) = 50 := by decide
/-- [RGRST 8.3] Un céntimo sobre 200,01 € queda por debajo del empate: redondea a cero. -/
example : coeficienteConDosDecimales 1 20001 = 0 := by decide
/-- [RGRST 8.3] Dos céntimos sobre 200,01 € ya superan el empate: un punto básico. -/
example : coeficienteConDosDecimales 2 20001 = 1 := by decide
/-- [RGRST 8.3] Cinco céntimos sobre 1 € son el 5 %: 500 puntos básicos. -/
example : coeficienteConDosDecimales 5 (euros 1) = 500 := by decide
/-- [RGRST 8.3] Cuatro euros sobre 1.000 € son el 0,4 %: 40 puntos básicos. -/
example : coeficienteConDosDecimales 400 (euros 1000) = 40 := by decide
/-- [RGRST 8.3] Un euro sobre un millón de euros es 0,0001 %: redondea a cero, no hay punto básico. -/
example : coeficienteConDosDecimales (euros 1) (euros 1000000) = 0 := by decide
/-- [RGRST 8.3] Sin parte sancionable el coeficiente es cero. -/
example : coeficienteConDosDecimales 0 (euros 1000) = 0 := by decide
/-- [RGRST 8.3] Sin total regularizado el coeficiente es cero y no una división imposible. -/
example : coeficienteConDosDecimales (euros 1000) 0 = 0 := by decide
/-- [RGRST 8.3] Sin parte ni total el coeficiente es cero. -/
example : coeficienteConDosDecimales 0 0 = 0 := by decide
/-- [RGRST 8.3] Si lo sancionable supera lo regularizado el coeficiente pasa del 100 %: 100,1 %. -/
example : coeficienteConDosDecimales (euros 1001) (euros 1000) = 10010 := by decide
/-- [RGRST 8.3] El modelo no acota el coeficiente al 100 %: tres veces lo regularizado son el 300 %. -/
example : coeficienteConDosDecimales (euros 3000) (euros 1000) = 30000 := by decide
/-- [RGRST 8.3] Un céntimo menos que todo lo regularizado da el 99,9 %: 9.990 puntos básicos. -/
example : coeficienteConDosDecimales (euros 999) (euros 1000) = 9990 := by decide
/-- [RGRST 8.3] 1.000 € sobre 333 € son 300,3 %: 30.030 puntos básicos. -/
example : coeficienteConDosDecimales (euros 1000) (euros 333) = 30030 := by decide

/-! ### 1.1 El cociente del art. 13.2.b), que sigue la misma regla

El párrafo b) del art. 13.2 usa «el cociente, expresado con dos decimales», entre la renta neta sancionable y
el incremento de cuota íntegra; es el mismo redondeo del art. 8.3, en centésimas. -/

/-- [RGRST 13.2.b)] 350 € sobre 1.000 € es el cociente 0,35: 35 centésimas. -/
example : cocienteEnCentesimas (euros 350) (euros 1000) = 35 := by decide
/-- [RGRST 13.2.b)] 700 € sobre 1.000 € es 0,70: 70 centésimas. -/
example : cocienteEnCentesimas (euros 700) (euros 1000) = 70 := by decide
/-- [RGRST 13.2.b)] Un tercio es 0,3333…: el cociente con dos decimales es 0,33. -/
example : cocienteEnCentesimas (euros 1000) (euros 3000) = 33 := by decide
/-- [RGRST 13.2.b)] Dos tercios son 0,6666…: redondea a 0,67 y no se trunca en 0,66. -/
example : cocienteEnCentesimas (euros 2000) (euros 3000) = 67 := by decide
/-- [RGRST 13.2.b)] Un octavo es 0,125: el tercer decimal sube el segundo y da 0,13. -/
example : cocienteEnCentesimas (euros 1000) (euros 8000) = 13 := by decide
/-- [RGRST 13.2.b)] 0,995 de cociente redondea a 1,00: 100 centésimas. -/
example : cocienteEnCentesimas 199 200 = 100 := by decide
/-- [RGRST 13.2.b)] En el empate, 0,005 sube a 0,01: una centésima. -/
example : cocienteEnCentesimas 1 200 = 1 := by decide
/-- [RGRST 13.2.b)] Sin denominador el cociente es cero. -/
example : cocienteEnCentesimas (euros 1000) 0 = 0 := by decide
/-- [RGRST 13.2.b)] Sobre 1.000 € el cociente de 0,35 son 350 €. -/
example : aplicarCentesimas (euros 1000) 35 = euros 350 := by decide
/-- [RGRST 13.2.b)] Sobre 1.000 € el cociente de un tercio, 0,33, son 330 €. -/
example : aplicarCentesimas (euros 1000) 33 = euros 330 := by decide
/-- [RGRST 13.2.b)] Sobre 1.000 € el cociente de dos tercios, 0,67, son 670 €. -/
example : aplicarCentesimas (euros 1000) 67 = euros 670 := by decide
/-- [RGRST 13.2.b)] El producto trunca al céntimo: 333 céntimos por 0,67 son 223 y no 223,11. -/
example : aplicarCentesimas 333 67 = 223 := by decide
/-- [RGRST 13.2.b)] Un cociente de 1,00 deja el importe intacto. -/
example : aplicarCentesimas 777 100 = 777 := by decide
/-- [RGRST 13.4.a)] Una partida que es la cuarta parte del total pesa el 25 %. -/
example : coeficienteDeImputacion13_4a (euros 250) (euros 1000) = 2500 := by decide
/-- [RGRST 13.4.a)] El coeficiente de imputación redondea igual: un tercio son 3.333 puntos básicos. -/
example : coeficienteDeImputacion13_4a (euros 1) (euros 3) = 3333 := by decide
/-- [RGRST 13.4.a)] De 1.000 € compensados, la cuarta parte son 250 €. -/
example : imputacionAUnaPartida13_4a (euros 1000) (euros 250) (euros 1000) = euros 250 := by decide
/-- [RGRST 13.4.a)] Sobre el tercio del art. 8.3, la imputación trunca: 333,30 € y no 333,33 €. -/
example : imputacionAUnaPartida13_4a (euros 1000) (euros 1) (euros 3) = 33330 := by decide

/-! ### 1.2 Las propiedades del redondeo del art. 8.3

Si el coeficiente sólo se comprobara con casos, una corrección del redondeo en el otro sentido pasaría sin que
nada saltara. Estas cuatro propiedades fijan la semántica: crece con la parte sancionable, no se aparta medio
punto básico del cociente exacto, vale 10.000 cuando la parte es el total y nunca pasa de 10.000 si la parte no
excede el total. -/

/-- [RGRST 8.3] Sin total regularizado el coeficiente es cero para cualquier parte. -/
theorem sin_total_el_coeficiente_es_cero (parte : Centimos) : coeficienteConDosDecimales parte 0 = 0 :=
  rfl

/-- [RGRST 8.3] El coeficiente crece con la parte sancionable: más importe sancionable, con el mismo total,
nunca da un coeficiente menor. -/
theorem crece_con_la_parte (a b total : Centimos) (h : a ≤ b) :
    coeficienteConDosDecimales a total ≤ coeficienteConDosDecimales b total := by
  by_cases ht : total = 0
  · rw [ht]
    simp [coeficienteConDosDecimales]
  · have ha : coeficienteConDosDecimales a total
        = (2 * a * 10000 + total) / (2 * total) := by simp [coeficienteConDosDecimales, ht]
    have hb : coeficienteConDosDecimales b total
        = (2 * b * 10000 + total) / (2 * total) := by simp [coeficienteConDosDecimales, ht]
    rw [ha, hb]
    exact Nat.div_le_div_right
      (Nat.add_le_add_right (Nat.mul_le_mul_right 10000 (Nat.mul_le_mul_left 2 h)) total)

/-- [RGRST 8.3] El redondeo nunca queda por debajo de medio punto básico del cociente exacto: dos veces el
coeficiente por el total no supera dos veces la parte por diez mil más el total. -/
theorem el_redondeo_no_baja_medio_punto (parte total : Centimos) :
    2 * (coeficienteConDosDecimales parte total * total) ≤ 2 * (parte * 10000) + total := by
  by_cases ht : total = 0
  · rw [ht]
    simp [coeficienteConDosDecimales]
  · have hdef : coeficienteConDosDecimales parte total
        = (2 * parte * 10000 + total) / (2 * total) := by simp [coeficienteConDosDecimales, ht]
    rw [hdef]
    have h1 := Nat.div_mul_le_self (2 * parte * 10000 + total) (2 * total)
    rw [Nat.mul_left_comm]
    calc (2 * parte * 10000 + total) / (2 * total) * (2 * total)
        ≤ 2 * parte * 10000 + total := h1
      _ = 2 * (parte * 10000) + total := by rw [Nat.mul_assoc]

/-- [RGRST 8.3] Y nunca queda por encima: dos veces la parte por diez mil no supera dos veces el coeficiente
por el total más el total. Las dos cotas juntas dicen que el coeficiente es el redondeo al más próximo. -/
theorem el_redondeo_no_sube_medio_punto (parte total : Centimos) (h : total ≠ 0) :
    2 * (parte * 10000) ≤ 2 * (coeficienteConDosDecimales parte total * total) + total := by
  by_cases ht : total = 0
  · exact absurd ht h
  · have hdef : coeficienteConDosDecimales parte total
        = (2 * parte * 10000 + total) / (2 * total) := by simp [coeficienteConDosDecimales, ht]
    have hnorm : 2 * parte * 10000 = 2 * (parte * 10000) := by rw [Nat.mul_assoc]
    have hdos : 2 * total = total + total := Nat.two_mul total
    rw [hdef, hnorm, hdos]
    have hpos : 0 < total + total := Nat.add_pos_left (Nat.pos_of_ne_zero ht) total
    have h1 : 2 * (parte * 10000) + total <
        ((2 * (parte * 10000) + total) / (total + total) + 1) * (total + total) :=
      (Nat.div_lt_iff_lt_mul hpos).mp (Nat.lt_succ_self _)
    have h2 : ((2 * (parte * 10000) + total) / (total + total) + 1) * (total + total) =
        2 * ((2 * (parte * 10000) + total) / (total + total) * total) + (total + total) := by
      rw [Nat.add_mul, Nat.one_mul, Nat.mul_add, ← Nat.two_mul]
    rw [h2] at h1
    rw [← Nat.add_assoc] at h1
    exact Nat.le_of_lt (Nat.lt_of_add_lt_add_right h1)

/-- [RGRST 8.3] Si la parte es el total el coeficiente es el 100 % exacto: el redondeo no desplaza el
cociente entero. -/
theorem el_coeficiente_del_todo_es_el_cien_por_cien (n : Centimos) (h : n ≠ 0) :
    coeficienteConDosDecimales n n = 10000 := by
  have hpos : 0 < n := Nat.pos_of_ne_zero h
  have hdef : coeficienteConDosDecimales n n = (2 * n * 10000 + n) / (2 * n) := by
    simp [coeficienteConDosDecimales, h]
  rw [hdef]
  have hnum : 2 * n * 10000 + n = n * 20001 := by
    have h1 : 2 * n * 10000 = n * 20000 := by
      rw [Nat.mul_assoc, Nat.mul_left_comm]
    rw [h1, show n * 20001 = n * 20000 + n from by
      rw [show (20001 : Nat) = 20000 + 1 from rfl, Nat.mul_add, Nat.mul_one]]
  rw [hnum, show 2 * n = n * 2 from by ac_rfl, Nat.mul_div_mul_left 20001 2 hpos]

/-- [RGRST 8.3] Si lo sancionable no excede lo regularizado el coeficiente no pasa del 100 %: la sanción
proporcional nunca se calcula sobre más de lo regularizado. -/
theorem el_coeficiente_no_pasa_del_cien_por_cien (parte total : Centimos) (h : parte ≤ total)
    (ht : total ≠ 0) : coeficienteConDosDecimales parte total ≤ 10000 := by
  have h1 := crece_con_la_parte parte total total h
  rw [el_coeficiente_del_todo_es_el_cien_por_cien total ht] at h1
  exact h1

/-! ## 2. La ponderación por tipos distintos de los párrafos a) y b) del art. 8.3

El precepto pondera «cada incremento» por el tipo de gravamen del tributo o por el tipo medio si la base se
grava por tarifa, de modo que un mismo procedimiento puede ponderar unos incrementos al 30 % y otros al 19 %.
Se comprueba que ponderar por el tipo propio no da lo mismo que aplicar un solo tipo, que el incremento de tipo
cero no pesa, que los incrementos en la cuota no se ponderan y que la base del art. 8.2 arrastra el redondeo del
coeficiente. -/

/-- [RGRST 8.3] Todo sancionable y un solo tipo: el coeficiente es el 100 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 10000 := by decide
/-- [RGRST 8.3] La mitad sancionable: el 50 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 := by decide
/-- [RGRST 8.3.a) y b)] 30.000 € sancionables al 30 % y 1.000 € no sancionables al 19 % dan 9.000 sobre 9.190:
el 97,93 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 30000, 3000⟩]
        [⟨euros 30000, 3000⟩, ⟨euros 1000, 1900⟩] 0 0 = 9793 := by decide
/-- [RGRST 8.3.a) y b)] Los mismos importes con un solo tipo del 30 % darían 9.000 sobre 9.300, el 96,77 %:
ponderar cada incremento por su tipo cambia el coeficiente. -/
example :
    coeficienteSancionable8_3 [⟨euros 30000, 3000⟩]
        [⟨euros 30000, 3000⟩, ⟨euros 1000, 3000⟩] 0 0 = 9677 := by decide
/-- [RGRST 8.3.a) y b)] 1.000 € al 21 % sancionables con otros 1.000 € al 10 % no sancionables dan 21.000
sobre 31.000: el 67,74 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 1000, 2100⟩]
        [⟨euros 1000, 2100⟩, ⟨euros 1000, 1000⟩] 0 0 = 6774 := by decide
/-- [RGRST 8.3] Un incremento con tipo cero no pondera: los mismos 1.000 € sancionables al 21 % sobre un total
al que se añaden 5.000 € al 0 % siguen dando el 100 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 1000, 2100⟩]
        [⟨euros 1000, 2100⟩, ⟨euros 5000, 0⟩] 0 0 = 10000 := by decide
/-- [RGRST 8.3.a) y b)] Un incremento al 15 % sobre un total que además lleva otro al 40 %: 15.000 sobre
55.000, el 27,27 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 1000, 1500⟩]
        [⟨euros 1000, 1500⟩, ⟨euros 1000, 4000⟩] 0 0 = 2727 := by decide
/-- [RGRST 8.3] Los incrementos hechos directamente en la cuota entran sin ponderar por el tipo: 100 €
sancionables sobre 400 € dan el 25 %. -/
example : coeficienteSancionable8_3 [] [] (euros 100) (euros 400) = 2500 := by decide
/-- [RGRST 8.3] La base y la cuota se suman en el mismo cociente: 1.000 € al 21 % frente a otros 100 € en la
cuota dan 21.000 sobre 31.000. -/
example :
    coeficienteSancionable8_3 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 (euros 100) = 6774 := by decide
/-- [RGRST 8.3] Tres incrementos con tipos distintos dentro de una regularización: 87.000 sobre 114.000, el
76,32 %. -/
example :
    coeficienteSancionable8_3
        [⟨euros 1000, 4000⟩, ⟨euros 2000, 2100⟩, ⟨euros 500, 1000⟩]
        [⟨euros 1000, 4000⟩, ⟨euros 2000, 2100⟩, ⟨euros 500, 1000⟩, ⟨euros 3000, 900⟩] 0 0 = 7632 := by
  decide
/-- [RGRST 8.3] Un incremento de céntimos al 90 % pesa casi lo mismo que mil euros al 0,5 %: el tipo pequeño
no se pierde en la ponderación. -/
example :
    coeficienteSancionable8_3 [⟨euros 1000, 500⟩]
        [⟨euros 1000, 500⟩, ⟨9, 9000⟩] 0 0 = 9984 := by decide
/-- [RGRST 8.3] 300 € al 15 % sobre 1.000 € al 10 %: 4.500 sobre 10.000, el 45 %. -/
example :
    coeficienteSancionable8_3 [⟨euros 300, 1500⟩] [⟨euros 1000, 1000⟩] 0 0 = 4500 := by decide
/-- [RGRST 8.3] Sin incrementos de ningún lado el coeficiente es cero. -/
example : coeficienteSancionable8_3 [] [] 0 0 = 0 := by decide
/-- [RGRST 8.3] Si la única regularización es de cuota, el coeficiente es el cociente de cuotas: el 100 %. -/
example : coeficienteSancionable8_3 [] [] (euros 500) (euros 500) = 10000 := by decide
/-- [RGRST 8.3] Y puede pasar del 100 % si lo sancionable en la cuota supera el total: el 200 %. -/
example : coeficienteSancionable8_3 [] [] (euros 200) (euros 100) = 20000 := by decide
/-- [RGRST 8.3] La ponderación de dos incrementos es la suma de sus ponderaciones: 30.000 € al 30 % y 1.000 €
al 19 % son 919.000 céntimos. -/
example : sumaPonderadaEnLaBase [⟨euros 30000, 3000⟩, ⟨euros 1000, 1900⟩] = euros 9190 := by decide
/-- [RGRST 8.3] Sin incrementos la suma ponderada es cero. -/
example : sumaPonderadaEnLaBase [] = 0 := by decide
/-- [RGRST 8.3] La ponderación trunca al céntimo: 3,33 € al 33,33 % son 110 céntimos. -/
example : sumaPonderadaEnLaBase [⟨333, 3333⟩] = 110 := by decide
/-- [RGRST 8.2] Sobre 40.000 € de cantidad a ingresar, un coeficiente del 97,93 % da 39.172 € de base. -/
example : baseDeLaSancion8_2 (euros 40000) 9793 = euros 39172 := by decide
/-- [RGRST 8.2] Un coeficiente de dos tercios sobre 40.000 € da 26.668 €: el redondeo del art. 8.3 llega a la
base y el truncamiento daría 26.664 €. -/
example : baseDeLaSancion8_2 (euros 40000) 6667 = euros 26668 := by decide
/-- [RGRST 8.2] Un coeficiente del 100 % deja la cantidad a ingresar como base. -/
example : baseDeLaSancion8_2 (euros 40000) 10000 = euros 40000 := by decide
/-- [RGRST 8.2] Un coeficiente de cero deja base cero. -/
example : baseDeLaSancion8_2 (euros 40000) 0 = 0 := by decide
/-- [RGRST 8.2] La base trunca al céntimo: 12,34 € al 33,33 % son 4,11 €. -/
example : baseDeLaSancion8_2 1234 3333 = 411 := by decide

/-- [RGRST 8.3] La suma ponderada de una lista de dos incrementos es la suma de sus ponderaciones. -/
theorem la_ponderacion_es_aditiva (a b : IncrementoEnLaBase) :
    sumaPonderadaEnLaBase [a, b] = aplicarPB a.importe a.tipo + aplicarPB b.importe b.tipo := by
  simp [sumaPonderadaEnLaBase, sumaCentimos]

/-- [RGRST 8.3] Un incremento con tipo cero no aporta nada a la suma ponderada, sea cual sea su importe: el
denominador no se mueve y el coeficiente no baja. -/
theorem el_incremento_de_tipo_cero_no_pondera (importe : Centimos) :
    sumaPonderadaEnLaBase [⟨importe, 0⟩] = 0 := by
  simp [sumaPonderadaEnLaBase, sumaCentimos, aplicarPB]

/-- [RGRST 8.3.a) y b)] La ponderación crece con el tipo: el mismo incremento gravado a un tipo mayor aporta
más al numerador y al denominador. -/
theorem la_ponderacion_crece_con_el_tipo (importe : Centimos) (t t' : PuntosBasicos) (h : t ≤ t') :
    aplicarPB importe t ≤ aplicarPB importe t' := by
  unfold aplicarPB
  exact Nat.div_le_div_right (Nat.mul_le_mul_left importe h)

/-- [RGRST 8.3] Lo mismo en el numerador y en el denominador da el 100 % aunque haya tipos distintos: si el
mismo incremento está en los dos lados, el coeficiente no depende del tipo. -/
theorem lo_mismo_en_el_numerador_y_en_el_denominador (i : IncrementoEnLaBase)
    (h : 0 < aplicarPB i.importe i.tipo) :
    coeficienteSancionable8_3 [i] [i] 0 0 = 10000 := by
  have hs : sumaPonderadaEnLaBase [i] = aplicarPB i.importe i.tipo := by
    simp [sumaPonderadaEnLaBase, sumaCentimos]
  unfold coeficienteSancionable8_3
  rw [hs]
  exact el_coeficiente_del_todo_es_el_cien_por_cien _ (Nat.pos_iff_ne_zero.mp h)

/-- [RGRST 8.3] Si lo sancionable, ya ponderado, no excede lo regularizado, el coeficiente del art. 8.3 no pasa
del 100 %: la cota del redondeo se traslada al cálculo completo con tipos distintos. -/
theorem el_coeficiente_sancionable_no_pasa_del_cien_por_cien
    (sancionablesEnBase totalEnBase : List IncrementoEnLaBase)
    (sancionablesEnCuota totalEnCuota : Centimos)
    (h : sumaPonderadaEnLaBase sancionablesEnBase + sancionablesEnCuota ≤
      sumaPonderadaEnLaBase totalEnBase + totalEnCuota)
    (ht : sumaPonderadaEnLaBase totalEnBase + totalEnCuota ≠ 0) :
    coeficienteSancionable8_3 sancionablesEnBase totalEnBase sancionablesEnCuota totalEnCuota ≤ 10000 :=
  el_coeficiente_no_pasa_del_cien_por_cien _ _ h ht

/-! ## 3. La graduación de los arts. 5 a 12

Art. 5.1: de todas las sanciones firmes por infracciones de la misma naturaleza computa como único antecedente
la más grave. Art. 5.2: la sanción derivada de una liquidación provisional sobre la misma obligación no es
antecedente. Art. 6: el incumplimiento sustancial de la obligación de facturación se aprecia periodo a
periodo. Art. 7: la conformidad se presume en gestión por el silencio y exige acta o manifestación en
inspección. Arts. 9 a 12: la incidencia de las circunstancias se toma la mayor y no se suma. -/

/-- [RGRST 5.1] Sin sanciones anteriores firmes no hay antecedente ni puntos. -/
example : puntosDelAntecedenteUnico5 [] = 0 := by decide
/-- [RGRST 5.1] Una sola sanción anterior leve aporta cinco puntos. -/
example : puntosDelAntecedenteUnico5 [.leve] = 5 := by decide
/-- [RGRST 5.1] Una sola anterior grave aporta quince. -/
example : puntosDelAntecedenteUnico5 [.grave] = 15 := by decide
/-- [RGRST 5.1] Una sola anterior muy grave aporta veinticinco. -/
example : puntosDelAntecedenteUnico5 [.muyGrave] = 25 := by decide
/-- [RGRST 5.1] Una grave y una leve computan como grave: quince puntos y no veinte. -/
example : puntosDelAntecedenteUnico5 [.leve, .grave] = 15 := by decide
/-- [RGRST 5.1] Citadas en el otro orden, las mismas dos sanciones dan los mismos quince puntos. -/
example : puntosDelAntecedenteUnico5 [.grave, .leve] = 15 := by decide
/-- [RGRST 5.1] Una muy grave y una leve computan como muy grave: veinticinco. -/
example : puntosDelAntecedenteUnico5 [.muyGrave, .leve] = 25 := by decide
/-- [RGRST 5.1] Tres sanciones leves no se acumulan: siguen siendo un solo antecedente de cinco puntos. -/
example : puntosDelAntecedenteUnico5 [.leve, .leve, .leve] = 5 := by decide
/-- [RGRST 5.1] De tres sanciones de distinta gravedad computa la más grave: veinticinco puntos y no los
cuarenta y cinco de la suma. -/
example : puntosDelAntecedenteUnico5 [.leve, .grave, .muyGrave] = 25 := by decide
/-- [RGRST 5.1] Sin sanciones anteriores el antecedente único no existe. -/
example : antecedenteUnico5 [] = none := by decide
/-- [RGRST 5.1] Con una grave y una leve el antecedente único es la grave. -/
example : antecedenteUnico5 [.grave, .leve] = some .grave := by decide
/-- [RGRST 5.1] El rango de gravedad sitúa la muy grave por encima de las demás: dos. -/
example : rangoDeGravedad .muyGrave = 2 := by decide
/-- [RGRST 5.2] Provisional y sobre la misma obligación: la sanción anterior no es antecedente. -/
example :
    ConstituyeAntecedente5_2
        { derivadaDeLiquidacionProvisional := true, referidaALaMismaObligacionQueSeRegulariza := true } =
      false := by decide
/-- [RGRST 5.2] Provisional pero sobre otra obligación: sí es antecedente. -/
example : ConstituyeAntecedente5_2 { derivadaDeLiquidacionProvisional := true } = true := by decide
/-- [RGRST 5.2] Definitiva sobre la misma obligación: sí es antecedente. -/
example : ConstituyeAntecedente5_2 { referidaALaMismaObligacionQueSeRegulariza := true } = true := by
  decide
/-- [RGRST 5.2] Sin ninguna de las dos notas la sanción anterior computa. -/
example : ConstituyeAntecedente5_2 {} = true := by decide
/-- [RGRST 6] Un periodo menor con el 30 % de las operaciones afectadas basta para apreciar el criterio aunque
el conjunto no llegue al 20 %. -/
example :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := euros 300, totalOperaciones := euros 1000 },
          { afectadas := 0, totalOperaciones := euros 9000 }] = true := by decide
/-- [RGRST 6] El 20 % exacto de las operaciones no es incumplimiento sustancial. -/
example :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := euros 200, totalOperaciones := euros 1000 }] = false := by decide
/-- [RGRST 6] Un céntimo por encima del 20 % ya lo es. -/
example :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := 20001, totalOperaciones := euros 1000 }] = true := by decide
/-- [RGRST 6] Con la lectura alternativa hace falta el incumplimiento en todos los periodos menores: el mismo
procedimiento ya no lo aprecia. -/
example :
    hayIncumplimientoSustancial6 { elCriterioDeFacturacionSeApreciaEnCadaPeriodoMenor := false }
        [{ afectadas := euros 300, totalOperaciones := euros 1000 },
          { afectadas := 0, totalOperaciones := euros 9000 }] = false := by decide
/-- [RGRST 6] No saber la Administración el importe de las operaciones aprecia el criterio aunque no haya
porcentaje que superar. -/
example :
    hayIncumplimientoSustancial6 {}
        [{ afectadas := 0, totalOperaciones := euros 1000, impideConocerElImporte := true }] = true := by
  decide
/-- [RGRST 7.1] En gestión el silencio produce conformidad: nadie recurrió ni consta recurso. -/
example : HayConformidad7 {} = true := by decide
/-- [RGRST 7.1] También en comprobación limitada. -/
example : HayConformidad7 { procedimiento := .comprobacionLimitada } = true := by decide
/-- [RGRST 7.1] Recurrir la liquidación destruye la conformidad tácita. -/
example : HayConformidad7 { recursoContraLaLiquidacion := true } = false := by decide
/-- [RGRST 7.1] Basta que conste la interposición al resolver para que no haya conformidad. -/
example : HayConformidad7 { constaInterposicion := true } = false := by decide
/-- [RGRST 7.1] Si se requiere conformidad expresa el silencio no la produce. -/
example : HayConformidad7 { seRequiereConformidadExpresa := true } = false := by decide
/-- [RGRST 7.1] Requerida expresa, la manifestación durante el procedimiento la produce. -/
example : HayConformidad7 { seRequiereConformidadExpresa := true, conformidadExpresa := true } = true := by
  decide
/-- [RGRST 7.2] En inspección el silencio no vale como conformidad. -/
example : HayConformidad7 { procedimiento := .inspeccion } = false := by decide
/-- [RGRST 7.2] En inspección la conformidad se otorga con el acta de conformidad. -/
example : HayConformidad7 { procedimiento := .inspeccion, actaDeConformidad := true } = true := by decide
/-- [RGRST 7.2] También con la conformidad prestada a la rectificación del inspector-jefe. -/
example :
    HayConformidad7
        { procedimiento := .inspeccion, conformidadConLaRectificacionDelInspectorJefe := true } = true := by
  decide
/-- [RGRST 7.2] Y con la conformidad expresa posterior al acta de disconformidad. -/
example :
    HayConformidad7
        { procedimiento := .inspeccion, conformidadExpresaTrasActaDeDisconformidad := true } = true := by
  decide
/-- [RGRST 7.3] En los supuestos del art. 124.1 del Reglamento General de Recaudación la conformidad se exige
expresa. -/
example : requiereConformidadExpresa7_3 true = true := by decide
/-- [RGRST 9.1] Concurriendo un 30 % por ocultación y un 20 % por llevanza incorrecta se toma el 30 %. -/
example : incidenciaAplicable9 3000 2000 0 = 3000 := by decide
/-- [RGRST 9.1] Con las tres circunstancias se toma la mayor: el 90 % de los documentos falsos. -/
example : incidenciaAplicable9 3000 2500 9000 = 9000 := by decide
/-- [RGRST 9.1] Sin circunstancias la incidencia aplicable es cero. -/
example : incidenciaAplicable9 0 0 0 = 0 := by decide
/-- [RGRST 9.1] Con tres incidencias iguales la aplicable es la misma: el 50 %. -/
example : incidenciaAplicable9 5000 5000 5000 = 5000 := by decide
/-- [RGRST 9.1] Un 30 % con un 30 % y un 20 % concurrentes es la incidencia aplicable. -/
example : EsLaIncidenciaAplicable9 3000 3000 2000 := by decide
/-- [RGRST 9.1] Un 30 % con un 50 % concurrente no lo es: hay otra más grave. -/
example : ¬ EsLaIncidenciaAplicable9 3000 5000 2000 := by decide
/-- [RGRST 10.2] Si toda la base sancionable se apreció con ocultación, el coeficiente es el 100 %. -/
example : coeficienteDeIncidencia10_2 [⟨euros 1000, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 10000 := by decide
/-- [RGRST 10.2] Si la ocultación alcanza a la mitad de la base sancionable, el coeficiente es el 50 %. -/
example : coeficienteDeIncidencia10_2 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 := by decide
/-- [RGRST 10.2] La circunstancia apreciada sólo en la cuota da el coeficiente sobre la cuota sancionable. -/
example : coeficienteDeIncidencia10_2 [] [] (euros 200) (euros 800) = 2500 := by decide
/-- [RGRST 10.2.a) y b)] La incidencia también pondera cada incremento por su tipo: 9.000 sobre 9.190. -/
example :
    coeficienteDeIncidencia10_2 [⟨euros 30000, 3000⟩]
        [⟨euros 30000, 3000⟩, ⟨euros 1000, 1900⟩] 0 0 = 9793 := by decide
/-- [RGRST 10.5] Sin presentar la declaración la incidencia de la ocultación es el 100 % sea cual sea la base. -/
example : incidenciaDeLaOcultacion10 true [] [] 0 0 = 10000 := by decide
/-- [RGRST 10.2] Presentada la declaración rige el coeficiente del apartado 2: la mitad de la base, el 50 %. -/
example : incidenciaDeLaOcultacion10 false [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 := by
  decide
/-- [RGRST 11.2] La llevanza incorrecta que alcanza a la cuarta parte de la base da el 25 %. -/
example : incidenciaDeLaLlevanzaIncorrecta11 [⟨euros 250, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 2500 := by
  decide
/-- [RGRST 11.2] El art. 11 no tiene la regla del 100 % del art. 10.5: sin incrementos imputables el
coeficiente es cero. -/
example : incidenciaDeLaLlevanzaIncorrecta11 [] [⟨euros 1000, 2100⟩] 0 0 = 0 := by decide
/-- [RGRST 12.2] Los documentos falsos que originan la mitad de los incrementos dan el 50 %. -/
example : incidenciaDeLosDocumentosFalsos12 [⟨euros 500, 2100⟩] [⟨euros 1000, 2100⟩] 0 0 = 5000 := by
  decide
/-- [RGRST 9.2] El mismo incremento puede computar para varias circunstancias: el modelo no lo excluye. -/
example : seExcluyeElIncrementoYaComputado9_2 = false := by decide
/-- [RGRST 8.2] Las ganancias no justificadas de la disposición adicional primera de la Ley 7/2012 quedan
fuera del coeficiente. -/
example : entraEnElCoeficiente true = false := by decide
/-- [RGRST 10.3] Un ajuste de menos 300 € no entra en el denominador de la incidencia. -/
example : ajusteComputableEnLaIncidencia (-(eurosInt 300)) = 0 := by decide

/-- [RGRST 5.1] El orden en que se citan las dos sanciones anteriores no altera el antecedente único. -/
theorem el_orden_no_altera_el_antecedente (c d : CalificacionInfraccion) :
    antecedenteUnico5 [c, d] = antecedenteUnico5 [d, c] := by
  cases c <;> cases d <;> decide

/-- [RGRST 5.1] Los puntos del antecedente son los de la calificación que el antecedente único identifica: la
repetición no inventa un tramo propio ni acumula los de las sanciones anteriores. -/
theorem los_puntos_son_los_del_antecedente (l : List CalificacionInfraccion) (c : CalificacionInfraccion)
    (h : antecedenteUnico5 l = some c) : puntosDelAntecedenteUnico5 l = puntosComisionRepetida c := by
  unfold puntosDelAntecedenteUnico5
  rw [h]

/-- [RGRST 5.1] Sin antecedente único no hay puntos que computar. -/
theorem sin_antecedente_no_hay_puntos (l : List CalificacionInfraccion) (h : antecedenteUnico5 l = none) :
    puntosDelAntecedenteUnico5 l = 0 := by
  unfold puntosDelAntecedenteUnico5
  rw [h]

/-- [RGRST 5.1] El rango ordena las tres calificaciones del art. 184.1 de la LGT de menor a mayor gravedad, que
es lo que permite decir cuál «ha resultado más grave». -/
theorem el_rango_ordena_las_calificaciones :
    rangoDeGravedad .leve < rangoDeGravedad .grave ∧
      rangoDeGravedad .grave < rangoDeGravedad .muyGrave := by
  refine ⟨by decide, by decide⟩

/-- [RGRST 6] Con un solo periodo menor las dos lecturas del criterio coinciden: tener uno o tenerlos todos es
lo mismo cuando sólo hay uno. -/
theorem con_un_solo_periodo_las_dos_lecturas_coinciden (f : Facturacion187) :
    hayIncumplimientoSustancial6 {} [f] =
      hayIncumplimientoSustancial6
        { elCriterioDeFacturacionSeApreciaEnCadaPeriodoMenor := false } [f] := by
  simp [hayIncumplimientoSustancial6]

/-- [RGRST 7.1] La conformidad en gestión no mira si hubo acta: el acta sólo decide en inspección. -/
theorem la_conformidad_de_gestion_no_mira_el_acta (d : DatosConformidad7) :
    conformidadEnGestion7 d = conformidadEnGestion7 { d with actaDeConformidad := true } := rfl

/-- [RGRST 9.1] La incidencia aplicable no depende del orden en que se enuncien las circunstancias. -/
theorem la_incidencia_aplicable_no_depende_del_orden (a b c : PuntosBasicos) :
    incidenciaAplicable9 a b c = incidenciaAplicable9 b a c := by
  unfold incidenciaAplicable9
  rw [Nat.max_comm a b]

/-- [RGRST 10.2] [RGRST 11.2] [RGRST 12.2] El coeficiente de incidencia es el mismo cálculo para las tres
circunstancias: lo único que cambia es qué incrementos van al numerador. -/
theorem el_coeficiente_de_incidencia_es_el_mismo (b s : List IncrementoEnLaBase) (c t : Centimos) :
    coeficienteDeIncidencia10_2 b s c t = incidenciaDeLaLlevanzaIncorrecta11 b s c t := rfl

/-! ## 4. Las reducciones del art. 188 de la LGT (arts. 7.1, 24.3.c) y 28.3 del reglamento)

El reglamento no fija las reducciones: fija cuándo hay conformidad (art. 7) y cuándo el acta con acuerdo inicia
el procedimiento sancionador (art. 28), y con eso el art. 188.1 de la LGT practica el 30 % o el 65 %. El 40 %
del apartado 3 se calcula sobre lo que queda y no alcanza al acta con acuerdo. -/

/-- [RGRST 7.1] De 1.000 € de sanción, la conformidad reduce el 30 % y deja 700 €. -/
example : sancionConReduccion (euros 1000) true false = euros 700 := by decide
/-- [RGRST 28.3] De 1.000 € de sanción, el acta con acuerdo reduce el 65 % y deja 350 €. -/
example : sancionConReduccion (euros 1000) false true = euros 350 := by decide
/-- [RGRST 28.3] Si concurren las dos vías no se suman: manda el acta con acuerdo y quedan 350 €. -/
example : sancionConReduccion (euros 1000) true true = euros 350 := by decide
/-- [RGRST 7.1] Sin conformidad ni acta con acuerdo no hay reducción. -/
example : sancionConReduccion (euros 1000) false false = euros 1000 := by decide
/-- [RGRST 7.1] Sobre 333 € de sanción la conformidad deja 233,10 €, porque la reducción trunca al céntimo. -/
example : sancionConReduccion 33300 true false = 23310 := by decide
/-- [RGRST 28.3] Sobre 333 € de sanción el acta con acuerdo deja 116,55 €. -/
example : sancionConReduccion 33300 false true = 11655 := by decide
/-- [RGRST 7.1] Sobre un céntimo de sanción la reducción del 30 % es cero y queda el céntimo entero. -/
example : sancionConReduccion 1 true false = 1 := by decide
/-- [RGRST 7.1] Sobre 123,45 € sin reducción la sanción no se toca. -/
example : sancionConReduccion 12345 false false = 12345 := by decide
/-- [RGRST 7.1] De 1.000 € de sanción, la conformidad reduce 300 €. -/
example : Reduccion1881 (euros 1000) .conformidad = euros 300 := by decide
/-- [RGRST 28.3] De 1.000 € de sanción, el acta con acuerdo reduce 650 €. -/
example : Reduccion1881 (euros 1000) .actaConAcuerdo = euros 650 := by decide
/-- [LGT 188.3] [RGRST 7.1] Con la conformidad y el pronto pago, el 40 % se calcula sobre los 700 €: 280 €. -/
example : Reduccion1883 (euros 1000) .conformidad true true = euros 280 := by decide
/-- [LGT 188.3] [RGRST 7.1] De 1.000 € de sanción quedan 420 €: 700 por conformidad y 280 más por el pronto
pago. -/
example : SancionAIngresar188 (euros 1000) .conformidad true true = euros 420 := by decide
/-- [LGT 188.3] [RGRST 7.1] Sin el ingreso en plazo el pronto pago no procede: quedan los 700 €. -/
example : SancionAIngresar188 (euros 1000) .conformidad false true = euros 700 := by decide
/-- [LGT 188.3] [RGRST 24.3.c)] Recurrida la liquidación tampoco: quedan los 700 €. -/
example : SancionAIngresar188 (euros 1000) .conformidad true false = euros 700 := by decide
/-- [LGT 188.3] [RGRST 28.3] En el acta con acuerdo el 40 % no se aplica: quedan los 350 € del 65 %. -/
example : SancionAIngresar188 (euros 1000) .actaConAcuerdo true true = euros 350 := by decide
/-- [LGT 188.3] Una sanción del art. 198, sin reducción del apartado 1, admite el 40 % sobre el importe
íntegro: de 1.000 € quedan 600 €. -/
example : SancionAIngresar188 (euros 1000) .sinReduccion1881 true true = euros 600 := by decide
/-- [LGT 188.3] [RGRST 28.3] El 40 % del pronto pago no alcanza al acta con acuerdo. -/
example : Reduccion1883 (euros 1000) .actaConAcuerdo true true = 0 := by decide
/-- [RGRST 24.3.c)] Recurrir la liquidación hace exigible la reducción practicada. -/
example : seExigeLaReduccionPracticada true = true := by decide
/-- [RGRST 24.3.c)] Sin recurso no hay nada que exigir. -/
example : seExigeLaReduccionPracticada false = false := by decide

/-- [LGT 188.1] La reducción del apartado 1 nunca aumenta la sanción, sea cual sea la vía y el importe. -/
theorem la_reduccion_no_aumenta_la_sancion (s : Centimos) (v : ViaReduccion188) :
    SancionTras1881 s v ≤ s := by
  simp only [SancionTras1881]
  exact Nat.sub_le s _

/-- [LGT 188.1.a)] [LGT 188.1.b)] El acta con acuerdo deja siempre menos sanción que la conformidad: el 65 %
reduce más que el 30 % sobre el mismo importe. -/
theorem el_acta_deja_menos_que_la_conformidad (s : Centimos) :
    SancionTras1881 s .actaConAcuerdo ≤ SancionTras1881 s .conformidad := by
  simp only [SancionTras1881, Reduccion1881, porcentaje1881, aplicarPB]
  have h : s * 3000 / 10000 ≤ s * 6500 / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left s (by decide : 3000 ≤ 6500))
  exact Nat.sub_le_sub_left h s

/-- [LGT 188.3] [RGRST 28.3] El 40 % del pronto pago no alcanza al acta con acuerdo, concurran o no sus
requisitos: la reducción del apartado 3 es cero. -/
theorem el_pronto_pago_no_alcanza_al_acta (s : Centimos) (ingresoTotalEnPlazo noRecurso : Bool) :
    Reduccion1883 s .actaConAcuerdo ingresoTotalEnPlazo noRecurso = 0 := rfl

/-- [LGT 188.1] [RGRST 7.1] La conformidad y el acta con acuerdo no se suman: si concurren, la sanción es la
del acta. -/
theorem la_conformidad_y_el_acta_no_se_suman (s : Centimos) :
    sancionConReduccion s true true = sancionConReduccion s false true := rfl

/-- [LGT 188.3] La doble reducción no es un 42 % del importe: sobre 77,77 € quedan 32,67 € y el 42 % sería
32,66 €, porque el 40 % se calcula sobre lo que resta después del 30 %. -/
theorem la_doble_reduccion_no_es_el_cuarenta_y_dos_por_ciento :
    SancionAIngresar188 7777 .conformidad true true = 3267 ∧ aplicarPorcentaje 7777 42 = 3266 := by
  refine ⟨by decide, by decide⟩

/-! ## 5. La caducidad y los plazos (arts. 26.4 y 27.1 con el art. 211 de la LGT)

El reglamento no emplea la palabra «caducidad»: el procedimiento sancionador concluye en los seis meses del art.
211.2 de la LGT, más la extensión del art. 150.5, y caduca por el art. 211.4. Lo que el reglamento aparta del
cómputo es el tiempo entre el primer intento de notificación del inicio y la notificación entendida (art. 27.1),
que se comprueba en días de calendario. -/

/-- [LGT 211.2] El plazo de conclusión del procedimiento sancionador son seis meses. -/
example : plazoConclusionMeses = 6 := by decide
/-- [RGRST 26.4] El procedimiento sancionador se inicia en los seis meses del art. 209.2 de la LGT. -/
example : mesesParaIniciarElSancionador26_4 = 6 := by decide
/-- [RGRST 25.7] La resolución por conformidad se dicta en el mes siguiente a la comparecencia. -/
example : mesesParaLaResolucionPorConformidad25_7 = 1 := by decide
/-- [RGRST 23.5] El trámite de alegaciones ante la propuesta de resolución es de quince días. -/
example : diasParaAlegaciones23_5 = 15 := by decide
/-- [RGRST 24.2] La audiencia de la rectificación es de diez días. -/
example : diasParaAlegaciones24_2 = 10 := by decide
/-- [LGT 211.2] [LGT 211.4] El mismo mes del inicio: el procedimiento no ha caducado. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 0 } = false := by decide
/-- [LGT 211.4] A los cinco meses sigue sin caducar. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 5 } = false := by decide
/-- [LGT 211.2] A los seis meses justos, con resolución notificada, tampoco. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 6 } = false := by decide
/-- [LGT 211.4] A los siete meses, sin resolución notificada, el procedimiento ha caducado. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 7 } = true := by decide
/-- [LGT 211.4] A los doce meses también. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 12 } = true := by decide
/-- [LGT 211.2] La extensión del art. 150.5 alarga el plazo: con dos meses más, a los ocho sigue en plazo. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 8, mesesDeExtension := 2 } = false := by decide
/-- [LGT 211.4] Un mes más allá de la extensión: caducado. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 9, mesesDeExtension := 2 } = true := by decide
/-- [LGT 211.2] Con seis meses de extensión, a los doce meses sigue en plazo. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 12, mesesDeExtension := 6 } = false := by decide
/-- [LGT 211.4] Y a los trece, caducado. -/
example : caducaElProcedimiento { mesesDesdeElInicio := 13, mesesDeExtension := 6 } = true := by decide
/-- [RGRST 27.1] Un primer intento el día 10 y la notificación entendida el 17 dejan siete días fuera del
cómputo. -/
example : diasNoComputables27_1 10 17 = 7 := by decide
/-- [RGRST 27.1] Si la notificación se entiende producida el mismo día no hay nada que descontar. -/
example : diasNoComputables27_1 10 10 = 0 := by decide
/-- [RGRST 27.1] El descuento no puede ser negativo: un orden imposible de fechas da cero. -/
example : diasNoComputables27_1 31 1 = 0 := by decide

/-- [LGT 211.4] [RGRST 26.4] La caducidad sólo depende de los meses desde el inicio y de la extensión: los demás
hitos del expediente no la mueven. -/
theorem la_caducidad_solo_mira_el_inicio_y_la_extension (c : Cronologia) :
    caducaElProcedimiento c =
      caducaElProcedimiento
        { c with mesesDesdeLaLiquidacion := 100, mesesDesdeLaSancionPecuniaria := 100 } := rfl

/-- [LGT 211.2] [LGT 211.4] Vencidos el plazo y su extensión sin resolución notificada el procedimiento caduca,
cualesquiera que sean los meses de demora. -/
theorem caduca_si_se_pasa_del_plazo (inicio extension : Nat) (h : plazoConclusionMeses + extension < inicio) :
    caducaElProcedimiento { mesesDesdeElInicio := inicio, mesesDeExtension := extension } = true := by
  unfold caducaElProcedimiento Cronologia.caduca Cronologia.concluidoEnPlazo
  simp [Nat.not_le.mpr h]

/-- [LGT 211.2] Dentro del plazo, con o sin extensión, el procedimiento no ha caducado. -/
theorem no_caduca_dentro_del_plazo (inicio extension : Nat)
    (h : inicio ≤ plazoConclusionMeses + extension) :
    caducaElProcedimiento { mesesDesdeElInicio := inicio, mesesDeExtension := extension } = false := by
  unfold caducaElProcedimiento Cronologia.caduca Cronologia.concluidoEnPlazo
  simp [h]

/-- [RGRST 27.1] El día de la notificación entendida no se descuenta: el tiempo que sale del cómputo es el que
media entre el intento y la notificación, y es cero si coinciden. -/
theorem el_dia_de_la_notificacion_no_se_descuenta (dia : Nat) : diasNoComputables27_1 dia dia = 0 := by
  simp [diasNoComputables27_1]

/-- [RGRST 26.4] [LGT 211.2] El reglamento no añade plazo propio de caducidad: el de inicio del sancionador
coincide con los seis meses de conclusión del art. 211.2 de la LGT, que es el único que corre. -/
theorem el_reglamento_no_tiene_plazo_propio_de_caducidad :
    mesesParaIniciarElSancionador26_4 = plazoConclusionMeses := rfl

/-! ## 6. Fronteras

Los umbrales de los bloques anteriores reunidos, para que una corrección futura no desplace una frontera sin
que salte una prueba. -/

/-- Fronteras: el empate del redondeo en un punto básico, el 20 % exacto que no es incumplimiento sustancial, el
sexto mes que no caduca y el séptimo que sí. -/
theorem fronteras :
    coeficienteConDosDecimales 1 (euros 200) = 1 ∧
      coeficienteConDosDecimales 1 20001 = 0 ∧
        hayIncumplimientoSustancial6 {}
            [{ afectadas := euros 200, totalOperaciones := euros 1000 }] = false ∧
          hayIncumplimientoSustancial6 {}
              [{ afectadas := 20001, totalOperaciones := euros 1000 }] = true ∧
            caducaElProcedimiento { mesesDesdeElInicio := 6 } = false ∧
              caducaElProcedimiento { mesesDesdeElInicio := 7 } = true := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

end LeyEspanola.Pruebas.AdversarialesRGRST
